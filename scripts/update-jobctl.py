"""Update jobctl from the SHA256SUMS file downloaded alongside its release archives."""

import hashlib
from pathlib import Path
import re
import sys


def update(directory):
    hashes = {}
    for line in (directory / "SHA256SUMS").read_text().splitlines():
        digest, name = line.split()
        if not re.fullmatch(r"jobctl-v\d+\.\d+\.\d+-(macos|linux)-(arm64|x86_64)\.tar\.gz", name):
            raise ValueError(f"Unexpected archive name: {name}")
        if name in hashes or hashlib.sha256((directory / name).read_bytes()).hexdigest() != digest:
            raise ValueError(f"Duplicate or corrupt archive: {name}")
        hashes[name] = digest
    if len(hashes) != 4:
        raise ValueError("Expected exactly four archives")
    version = next(iter(hashes)).split("-")[1][1:]
    formula = Path(__file__).resolve().parents[1] / "Formula/jobctl.rb"
    source = formula.read_text()
    source = re.sub(r'  version "[^"]+"', f'  version "{version}"', source)
    for name, digest in hashes.items():
        suffix = name.split("-", 2)[2]
        if name != f"jobctl-v{version}-{suffix}":
            raise ValueError("Mixed releases")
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
