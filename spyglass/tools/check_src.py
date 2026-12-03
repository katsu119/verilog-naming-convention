#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""gnaming 文本级检查器 (补充 SpyGlass 无法上报的两条规则)

为什么要单独一个脚本:
    本 policy 的主体是 SpyGlass 自定义规则 (veNamesLD + Perl 回调). 但经验证,
    veNamesLD 的 "file" 对象一旦真的报违规, SpyGlass X-2025.06 会在
    "Applying waivers" 阶段 SIGSEGV (FILENAME / C_FILE_NAME 两种 message
    label 都试过). 而文件级检查 (文件名规则, 枚举成员命名) 本来就不需要
    elaboration, 所以放在这个脚本里做, 配置仍读同一个 gnaming.cfg.

检查项:
    GNV_FileName       文件名必须是 lower_snake_case + 规定扩展名
    GNV_EnumValueName  enum 成员必须是 kUpperCamelCase

输出:
    每个违规一行: <rule>\t<severity>\t<file>:<line>\t<message>
    exit 0 = 无违规, 1 = 有违规, 2 = 用法错误
"""

import argparse
import os
import re
import sys

DEFAULTS = {
    "file_regex": r"^[a-z][a-z0-9_]*\.(sv|svh)$",
    "file_regex_v2001": r"^[a-z][a-z0-9_]*\.(v|vh)$",
    "enum_value_regex": r"^k[A-Z][A-Za-z0-9]*$",
    "textcheck_rules": "GNV_FileName GNV_EnumValueName",
}


def load_cfg(path):
    cfg = dict(DEFAULTS)
    if not path or not os.path.isfile(path):
        return cfg
    with open(path, "r", encoding="utf-8", errors="replace") as fh:
        for line in fh:
            line = line.split("#", 1)[0].strip()
            if not line or "=" not in line:
                continue
            k, v = line.split("=", 1)
            cfg[k.strip()] = v.strip()
    return cfg


def read_text(path):
    try:
        with open(path, "r", encoding="utf-8", errors="replace") as fh:
            return fh.read()
    except OSError as exc:
        print("[warn] 无法读取 %s: %s" % (path, exc), file=sys.stderr)
        return ""


def strip_comments(src):
    """去掉 /* */ 与 // 注释, 保留行号 (用空行占位)."""
    src = re.sub(r"/\*.*?\*/", lambda m: "\n" * m.group(0).count("\n"), src,
                 flags=re.S)
    return re.sub(r"//[^\n]*", "", src)


def check_filename(path, cfg, lang):
    base = os.path.basename(path)
    key = "file_regex_v2001" if lang == "v2001" else "file_regex"
    pat = cfg.get(key) or cfg["file_regex"]
    if re.search(pat, base):
        return None
    return ("GNV_FileName", "Guideline",
            "%s:0" % path,
            "File name '%s' does not match %s = %s" % (base, key, pat))


def check_enum_values(path, cfg):
    src = strip_comments(read_text(path))
    if not src:
        return []
    pat = re.compile(cfg["enum_value_regex"])
    out = []
    for m in re.finditer(r"\benum\b[^{;]*\{(.*?)\}", src, flags=re.S):
        body = m.group(1)
        base_line = src[:m.start(1)].count("\n") + 1
        for off, item in enumerate(body.split(",")):
            item = item.strip()
            if not item:
                continue
            mm = re.match(r"[A-Za-z_][A-Za-z0-9_]*", item)
            if not mm:
                continue
            name = mm.group(0)
            if pat.search(name):
                continue
            line = base_line + body[:body.index(item)].count("\n") if item in body else base_line
            out.append(("GNV_EnumValueName", "Rule",
                        "%s:%d" % (path, line),
                        "Enum member '%s' does not follow kUpperCamelCase" % name))
    return out


def main():
    ap = argparse.ArgumentParser(description="gnaming 文本级检查")
    ap.add_argument("-F", "--filelist", required=True)
    ap.add_argument("-c", "--config", default="")
    ap.add_argument("-L", "--lang", default="sv", choices=["sv", "v2001"])
    args = ap.parse_args()

    cfg = load_cfg(args.config)
    enabled = set(cfg.get("textcheck_rules", "").split())

    if not os.path.isfile(args.filelist):
        print("filelist 不存在: %s" % args.filelist, file=sys.stderr)
        return 2

    findings = []
    with open(args.filelist, "r", encoding="utf-8") as fh:
        for line in fh:
            path = line.strip()
            if not path or path.startswith("#"):
                continue
            if "GNV_FileName" in enabled:
                f = check_filename(path, cfg, args.lang)
                if f:
                    findings.append(f)
            if "GNV_EnumValueName" in enabled:
                findings.extend(check_enum_values(path, cfg))

    for rule, sev, loc, msg in findings:
        print("%s\t%s\t%s\t%s" % (rule, sev, loc, msg))

    return 1 if findings else 0


if __name__ == "__main__":
    sys.exit(main())
