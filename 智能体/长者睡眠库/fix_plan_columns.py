# -*- coding: utf-8 -*-
import re

path = r"d:\ai_coding\cursor_code\智能体\长者睡眠库\睡眠方案库.sql"
text = open(path, encoding="utf-8").read()

# Split VALUES rows
start = text.index(") VALUES\n") + len(") VALUES\n")
end = text.rindex(");")
prefix = text[:start]
suffix = text[end:]
body = text[start:end]

rows = []
buf = ""
depth = 0
for line in body.split("\n"):
    line_stripped = line.strip()
    if not line_stripped:
        continue
    buf += line + "\n"
    depth += line.count("(") - line.count(")")
    if depth == 0 and buf.strip().endswith("),"):
        rows.append(buf.strip().rstrip(","))
        buf = ""

COLS = 25

def parse_row(row):
    inner = row[1:-1]
    parts = []
    cur = []
    in_q = False
    i = 0
    while i < len(inner):
        c = inner[i]
        if c == "'" and (i == 0 or inner[i - 1] != "\\"):
            in_q = not in_q
            cur.append(c)
        elif c == "," and not in_q:
            parts.append("".join(cur).strip())
            cur = []
        else:
            cur.append(c)
        i += 1
    if cur:
        parts.append("".join(cur).strip())
    return parts

fixed_rows = []
for row in rows:
    parts = parse_row(row)
    if len(parts) == COLS:
        fixed_rows.append(row)
        continue
    if len(parts) == 24:
        # Insert evidence_level before source_type (index 21)
        ev = parts[20].strip("'")
        st = parts[21].strip("'")
        # If source_type looks like evidence (contains /) keep as is
        if "/" in st or st in ("文献", "指南", "专家规则"):
            parts.insert(21, parts[21])  # duplicate source_type as evidence_level
        elif st == "文献":
            parts.insert(21, "'文献'")
        elif st == "指南":
            parts.insert(21, "'指南'")
        elif st == "专家规则":
            parts.insert(21, "'专家规则'")
        else:
            parts.insert(21, "'指南'")
        new_row = "(" + ", ".join(parts) + ")"
        fixed_rows.append(new_row)
        pid = parts[0]
        print(f"fixed {pid}: 24 -> {len(parse_row(new_row))}")
    else:
        print(f"WARN {parts[0]}: {len(parts)} cols")
        fixed_rows.append(row)

new_body = ",\n".join(fixed_rows) + ";\n"
open(path, "w", encoding="utf-8").write(prefix + new_body + suffix)
print("done", len(fixed_rows), "rows")
