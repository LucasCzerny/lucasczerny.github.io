from pathlib import Path
import re

SOURCE_DIR = Path("terms")
OUTPUT_FILE = Path("notes.typ")


def pascal_case(text: str) -> str:
    words = re.findall(r"[A-Za-z0-9]+", text)
    return " ".join(word[0].upper() + word[1:] for word in words)


blocks = []
index_lines = []

for category_dir in sorted(SOURCE_DIR.iterdir()):
    if not category_dir.is_dir():
        continue

    category = category_dir.name
    term_files = sorted(category_dir.glob("*.typ"))

    if not term_files:
        continue

    index_lines.append(f"#heading(level: 2)[{pascal_case(category)}]")

    for typ_file in term_files:
        term_title = typ_file.stem
        title = pascal_case(term_title)

        html_path = f"terms/{category}/{term_title}.html"
        include_path = typ_file.as_posix()

        index_lines.append(f'#link("{html_path}")[{title}]')
        blocks.append(
            f'#document("{html_path}", title: [{title}])['
            f'\n\t#html.elem("p", attrs: (class: "backlink-row"))[#link("../../index.html")[← Notes]]'
            f'\n\t#title()\n\t#include "{include_path}"\n\t#include "style.typ"\n]'
        )

index_document = (
    '#document("index.html", title: [Visual Computing Notes])[\n'
    '\t#title()\n\t#include "style.typ"\n'
    + "\n".join(f"\t{line}" for line in index_lines)
    + "\n]"
)

OUTPUT_FILE.write_text(
    index_document + "\n\n" + "\n\n".join(blocks) + "\n",
    encoding="utf-8",
)
