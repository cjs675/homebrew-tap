"""Update jobctl from the SHA256SUMS file downloaded alongside its release archives."""

import hashlib
from pathlib import Path
import re
import sys


def update(directory):
    hashes = {}
    for line in (directory / "SHA256SUMS").read_text().splitlines():
        digest, name = line.split()
        if name in hashes:
            raise ValueError(f"Duplicate file: {name}")
        hashes[name] = digest

    # Only read known filenames from a single release. Older releases have
    # four archives, newer ones also ship native Linux packages.
    macos_arm = re.compile(r"jobctl-v(\d+\.\d+\.\d+)-macos-arm64\.tar\.gz")
    match = next(filter(None, map(macos_arm.fullmatch, hashes)), None)
    if not match:
        raise ValueError("Missing macOS ARM64 archive")
    version = match[1]
    archives = [
        f"jobctl-v{version}-{system}-{arch}.tar.gz"
        for system in ("macos", "linux")
        for arch in ("arm64", "x86_64")
    ]
    packages = {
        f"jobctl_{version}-1_amd64.deb",
        f"jobctl_{version}-1_arm64.deb",
        f"jobctl-{version}-1.x86_64.rpm",
        f"jobctl-{version}-1.aarch64.rpm",
        f"jobctl-{version}-1-x86_64.pkg.tar.zst",
    }
    if hashes.keys() not in (set(archives), set(archives) | packages):
        raise ValueError("Missing, unexpected or mixed-version release files")
    for name, digest in hashes.items():
        if hashlib.sha256((directory / name).read_bytes()).hexdigest() != digest:
            raise ValueError(f"Checksum mismatch: {name}")

    formula = Path(__file__).resolve().parents[1] / "Formula/jobctl.rb"
    source = formula.read_text()
    source = re.sub(r'  version "[^"]+"', f'  version "{version}"', source)
    for name in archives:
        digest = hashes[name]
        suffix = name.split("-", 2)[2]
        url = f"https://github.com/cjs675/jobctl/releases/download/v{version}/{name}"
        source, count = re.subn(
            r'url "[^"]+-' + re.escape(suffix) + r'"\n      sha256 "[0-9a-f]+"',
            f'url "{url}"\n      sha256 "{digest}"',
            source,
        )
        if count != 1:
            raise ValueError(f"Missing or repeated target: {suffix}")
    formula.write_text(source)


if __name__ == "__main__":
    update(Path(sys.argv[1]))
