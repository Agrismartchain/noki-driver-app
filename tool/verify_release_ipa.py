#!/usr/bin/env python3
"""Verify an unsigned iOS release .ipa before uploading it as a CI artifact.

Checks performed directly on the final .ipa (a zip archive):
  1. Confirms the required `Payload/Runner.app/` structure and that it
     contains an `Info.plist` and the `Runner` executable.
  2. Parses `Payload/Runner.app/Info.plist` (binary or XML plist) and
     verifies `CFBundleIdentifier`, `CFBundleShortVersionString` and
     `CFBundleVersion`.
  3. Inspects the Mach-O header of the `Runner` executable (thin or fat)
     and asserts it contains an arm64 (physical-device) slice - rejects an
     x86_64-only simulator build.
  4. Computes the SHA-256 digest and size of the .ipa file.

Standard-library Python 3 only (plistlib handles both binary and XML
plists); no third-party deps, no macOS-only tooling required.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import os
import plistlib
import struct
import sys
import zipfile

MH_MAGIC_64 = 0xFEEDFACF
MH_CIGAM_64 = 0xCFFAEDFE
FAT_MAGIC = 0xCAFEBABE
FAT_CIGAM = 0xBEBAFECA
FAT_MAGIC_64 = 0xCAFEBABF
FAT_CIGAM_64 = 0xBFBAFECA

CPU_TYPE_ARM64 = 0x0100000C
CPU_TYPE_X86_64 = 0x01000007

CPU_TYPE_NAMES = {
    CPU_TYPE_ARM64: "arm64",
    CPU_TYPE_X86_64: "x86_64",
}


def read_ipa_entries(ipa_path: str) -> zipfile.ZipFile:
    return zipfile.ZipFile(ipa_path, "r")


def find_app_root(zf: zipfile.ZipFile) -> str:
    app_dirs = sorted(
        {
            name.split("/")[1]
            for name in zf.namelist()
            if name.startswith("Payload/") and name.count("/") >= 1 and name.split("/")[1].endswith(".app")
        }
    )
    if not app_dirs:
        raise RuntimeError("No Payload/*.app directory found in IPA")
    if len(app_dirs) > 1:
        raise RuntimeError(f"Expected exactly one Payload/*.app, found: {app_dirs}")
    return app_dirs[0]


def read_plist(zf: zipfile.ZipFile, app_root: str) -> dict:
    entry = f"Payload/{app_root}/Info.plist"
    if entry not in zf.namelist():
        raise RuntimeError(f"Missing {entry} inside IPA")
    with zf.open(entry) as fh:
        return plistlib.load(fh)


def read_executable_bytes(zf: zipfile.ZipFile, app_root: str, executable_name: str) -> bytes:
    entry = f"Payload/{app_root}/{executable_name}"
    if entry not in zf.namelist():
        raise RuntimeError(f"Missing main executable {entry} inside IPA")
    with zf.open(entry) as fh:
        return fh.read()


def macho_cpu_types(binary: bytes) -> set[int]:
    if len(binary) < 8:
        raise RuntimeError("Executable too small to be a valid Mach-O binary")

    magic = struct.unpack(">I", binary[0:4])[0]

    if magic in (FAT_MAGIC, FAT_CIGAM, FAT_MAGIC_64, FAT_CIGAM_64):
        big_endian = magic in (FAT_MAGIC, FAT_MAGIC_64)
        is_64 = magic in (FAT_MAGIC_64, FAT_CIGAM_64)
        order = ">" if big_endian else "<"
        nfat_arch = struct.unpack(order + "I", binary[4:8])[0]
        cpu_types: set[int] = set()
        arch_entry_size = 20 if is_64 else 20
        offset = 8
        for _ in range(nfat_arch):
            cputype = struct.unpack(order + "i", binary[offset : offset + 4])[0]
            cpu_types.add(cputype & 0xFFFFFFFF)
            offset += arch_entry_size
        return cpu_types

    magic_le = struct.unpack("<I", binary[0:4])[0]
    if magic_le == MH_MAGIC_64 or magic_le == MH_CIGAM_64:
        order = "<" if magic_le == MH_MAGIC_64 else ">"
        cputype = struct.unpack(order + "I", binary[4:8])[0]
        return {cputype}

    raise RuntimeError(f"Unrecognized Mach-O magic: 0x{magic:08x} / 0x{magic_le:08x}")


def sha256_file(path: str) -> str:
    digest = hashlib.sha256()
    with open(path, "rb") as fh:
        for chunk in iter(lambda: fh.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def main() -> int:
    parser = argparse.ArgumentParser(description="Verify an unsigned iOS release .ipa")
    parser.add_argument("--ipa", required=True, help="Path to the unsigned .ipa file")
    parser.add_argument("--expected-bundle-id", required=True, help="Expected CFBundleIdentifier")
    parser.add_argument("--expected-version-name", default=None, help="Expected CFBundleShortVersionString")
    parser.add_argument("--expected-build-number", default=None, help="Expected CFBundleVersion")
    parser.add_argument("--json-out", default=None, help="Optional path to write verification metadata JSON")
    args = parser.parse_args()

    if not os.path.isfile(args.ipa):
        raise SystemExit(f"ERROR: IPA file not found: {args.ipa}")

    with read_ipa_entries(args.ipa) as zf:
        app_root = find_app_root(zf)
        info = read_plist(zf, app_root)

        bundle_id = info.get("CFBundleIdentifier")
        version_name = info.get("CFBundleShortVersionString")
        build_number = info.get("CFBundleVersion")
        executable_name = info.get("CFBundleExecutable")

        if bundle_id != args.expected_bundle_id:
            raise SystemExit(f"ERROR: Bundle identifier mismatch: expected {args.expected_bundle_id!r}, got {bundle_id!r}")
        if not version_name:
            raise SystemExit("ERROR: CFBundleShortVersionString is missing in Info.plist")
        if not build_number:
            raise SystemExit("ERROR: CFBundleVersion is missing in Info.plist")
        if args.expected_version_name and version_name != args.expected_version_name:
            raise SystemExit(f"ERROR: versionName mismatch: expected {args.expected_version_name!r}, got {version_name!r}")
        if args.expected_build_number and str(build_number) != str(args.expected_build_number):
            raise SystemExit(f"ERROR: build number mismatch: expected {args.expected_build_number!r}, got {build_number!r}")
        if not executable_name:
            raise SystemExit("ERROR: CFBundleExecutable is missing in Info.plist")

        binary = read_executable_bytes(zf, app_root, executable_name)

    cpu_types = macho_cpu_types(binary)
    arch_names = {CPU_TYPE_NAMES.get(ct, f"0x{ct:08x}") for ct in cpu_types}

    if CPU_TYPE_ARM64 not in cpu_types:
        raise SystemExit(
            f"ERROR: No arm64 slice found in {executable_name} (found: {sorted(arch_names)}). "
            "A simulator-only (x86_64) build cannot run on a physical iPhone."
        )

    file_sha256 = sha256_file(args.ipa)
    file_size = os.path.getsize(args.ipa)

    result = {
        "ipaFile": os.path.basename(args.ipa),
        "sizeBytes": file_size,
        "sha256": file_sha256,
        "bundleIdentifier": bundle_id,
        "versionName": version_name,
        "buildNumber": str(build_number),
        "executable": executable_name,
        "architectures": sorted(arch_names),
        "signed": False,
    }

    if args.json_out:
        with open(args.json_out, "w", encoding="utf-8") as fh:
            json.dump(result, fh, indent=2)
            fh.write("\n")

    print(json.dumps(result, indent=2))
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except Exception as exc:  # noqa: BLE001
        print(f"ERROR: {exc}", file=sys.stderr)
        sys.exit(1)
