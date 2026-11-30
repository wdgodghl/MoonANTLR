"""Carry grammar notices into generated source without guessing its license.

Only leading comments and adjacent notice files are read. Different grammars
keep separate license directories, so a split grammar cannot overwrite the
other source's license. Parent directories and unrelated files are not copied.
"""
from pathlib import Path
import re

NOTICE_FILE = re.compile(
    r"(?i)(?:LICEN[CS]E|COPYING|NOTICE)(?:[._-].*)?"
    r"|THIRD[_-]PARTY[_-]NOTICES(?:[._-].*)?"
)


def leading_comments(text):
    text = text.lstrip("\ufeff")
    end = 0
    while True:
        match = re.match(r"\s*(?://[^\r\n]*(?:\r?\n|$)|/\*.*?\*/)", text[end:], re.S)
        if not match:
            return text[:end].strip()
        end += match.end()


def retain_notices(sources, output):
    output = Path(output)
    sections = []
    for source in sorted({Path(p).resolve() for p in sources}, key=lambda p: p.name):
        header = leading_comments(source.read_text(encoding="utf-8"))
        files = sorted(p for p in source.parent.iterdir()
                       if p.is_file() and NOTICE_FILE.fullmatch(p.name))
        if not header and not files:
            continue
        section = f"// Source notices: {source.name}\n"
        if header:
            section += header + "\n"
        for path in files:
            relative = Path("licenses") / source.stem / path.name
            destination = output / relative
            payload = path.read_bytes()
            if destination.exists() and destination.read_bytes() != payload:
                raise ValueError(f"Refusing to overwrite different notice: {relative.as_posix()}")
            destination.parent.mkdir(parents=True, exist_ok=True)
            destination.write_bytes(payload)
            section += f"// License/notice file: {relative.as_posix()}\n"
        sections.append(section)
    return "\n".join(sections)
