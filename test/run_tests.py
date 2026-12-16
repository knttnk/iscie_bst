#!/usr/bin/env python3
"""iscie.bst の自動テスト．

    python test/run_tests.py            すべてのテストを実行する
    python test/run_tests.py --update   cases/format.txt を現在の出力で作り直す

必要なものは Python 3.9 以降と upbibtex (TeX Live 2021 以降) だけである．

1. エラーの検査: すべてのエントリー型で，言語とフィールドの有無を変えた文献を処理し，
   エラーや想定外の警告が出ないことを確認する．カスタマイズ用の設定も1つずつ変える．
2. 出力の比較:
   - 著者の人数の設定  人数の設定と著者の数を変えて，省略のしかたが正しいか
   - 雑誌名の略語      iscie.bst の対応表のすべての雑誌が，略語になるか
   - cases/published.*  掲載済みの論文や学会の資料の表記と一致するか
   - cases/format.*     保存してある出力から変わっていないか
"""
import argparse
import difflib
import re
import shutil
import subprocess
import sys
import tempfile
import unicodedata
from pathlib import Path

HERE = Path(__file__).resolve().parent
BST = HERE.parent / "iscie.bst"
CASES = HERE / "cases"

# フィールドが足りない文献で出る，想定どおりの警告
EXPECTED_WARNING = re.compile(
    r"Warning--(empty |there's no year |there is no volume|there's a number but no volume "
    r"|can't use both |to sort, need |all relevant fields are empty "
    r"|type \(e\.g\., 特開\) is needed )"
)


def run_bibtex(bib, keys, bst):
    """upbibtex を実行し，(終了コード, 問題のある行, {キー: 出力}) を返す．"""
    with tempfile.TemporaryDirectory() as tmp:
        tmp = Path(tmp)
        (tmp / "style.bst").write_text(bst, encoding="utf-8", newline="\n")
        (tmp / "refs.bib").write_text(bib, encoding="utf-8", newline="\n")
        cites = "".join(f"\\citation{{{k}}}\n" for k in keys)
        (tmp / "t.aux").write_text(
            f"\\relax\n{cites}\\bibstyle{{style}}\n\\bibdata{{refs}}\n",
            encoding="utf-8", newline="\n")
        p = subprocess.run(["upbibtex", "t"], cwd=tmp, stdout=subprocess.PIPE,
                           stderr=subprocess.STDOUT, timeout=300)
        log = p.stdout.decode("utf-8", "replace").splitlines()
        bbl = (tmp / "t.bbl").read_text(encoding="utf-8")
    ignore = ("This is upBibTeX", "The top-level auxiliary file", "The style file",
              "Database file", "(There w")
    bad = [x for x in log if x.strip() and not x.startswith(ignore)
           and not EXPECTED_WARNING.match(x)]
    bbl = re.sub(r"\n[ \t]+", " ", bbl)  # BibTeX による改行を戻す
    items = {k: re.sub(r" +", " ", v).strip()
             for k, v in re.findall(r"\\bibitem\{(.*?)\}\n(.*)", bbl)}
    return p.returncode, bad, items


def keys_of(bib):
    return re.findall(r"^@\w+\{([^,\s]+)\s*,", bib, re.M)


def read_expected(path):
    text = path.read_text(encoding="utf-8")
    return dict(re.findall(r"^\[(.+?)\]\n(.*)$", text, re.M))


def to_plain(tex):
    """TeX の命令を除き，紙面の文字だけにする．"""
    tex = re.sub(r"\\textit\{((?:[^{}]|\{[^{}]*\})*)\}", r"\1", tex)
    tex = re.sub(r"\\url\{([^{}]*)\}", r"\1", tex)
    return tex.replace("~", " ").replace("--", "–").replace("{", "").replace("}", "")


def normalize(text):
    """全角・半角の違いと空白を無視して比べるための形にする．"""
    return re.sub(r"\s+", "", unicodedata.normalize("NFKC", text))


# ---------------------------------------------------------------- 1. エラーの検査
TYPES = ("article book booklet inbook incollection inproceedings conference manual "
         "mastersthesis misc online patent phdthesis proceedings techreport unpublished").split()
FIELDS = {
    "en": dict(author="Smith, John and Doe, Jane", editor="Roe, Alice and Poe, Bob",
               title="Title Words", journal="Journal Name", booktitle="Book Title",
               publisher="Publisher", school="School", institution="Institution",
               organization="Organization", address="Address", volume="3", number="4",
               pages="10--20", chapter="5", series="Series", edition="2", month="6",
               year="2001", type="Type", howpublished="Howpublished", note="Note",
               url="https://example.com/", doi="10.1000/a", access="2020-01-01",
               eprint="2001.00001", archiveprefix="arXiv", eprinttype="arXiv",
               nationality="Nationality"),
    "ja": dict(author="山田, 太郎 and 佐藤, 花子", editor="鈴木, 一郎 and 高橋, 二郎",
               title="題目", journal="雑誌名", booktitle="書名",
               publisher="出版社", school="大学", institution="研究所",
               organization="団体", address="東京", volume="3", number="4",
               pages="10--20", chapter="5", series="叢書", edition="2", month="6",
               year="2001", type="種別", howpublished="公開方法", note="備考",
               url="https://example.com/", doi="10.1000/a", access="2020年1月1日",
               eprint="2001.00001", archiveprefix="arXiv", eprinttype="arXiv",
               nationality="国名",
               translator="田中, 三郎", kanyaku="伊藤, 四郎",
               jauthor="渡辺, 五郎", jtitle="邦題", jpublisher="訳書出版", jyear="2005"),
}


def entry(kind, key, fields):
    body = ",\n".join(f"  {k} = {{{v}}}" for k, v in fields.items())
    return f"@{kind}{{{key},\n{body}\n}}\n"


def smoke_bib(full=True):
    out = []
    for t in TYPES:
        for lang, f in FIELDS.items():
            base = ("author", "title", "year")
            sets = {
                "full": f,
                "none": {"note": f["note"]},
                "title": {"title": f["title"]},
                "nopeople": {k: v for k, v in f.items() if k not in ("author", "editor")},
            }
            if full:
                sets.update({f"no-{x}": {k: v for k, v in f.items() if k != x} for x in f})
                sets.update({f"only-{x}": {k: v for k, v in f.items() if k in base + (x,)}
                             for x in f})
            out += [entry(t, f"{t}-{lang}-{n}", s) for n, s in sets.items()]
    return "\n".join(out)


def test_smoke(bst):
    bib = smoke_bib()
    keys = keys_of(bib)
    code, bad, items = run_bibtex(bib, keys, bst)
    errors = [f"終了コード {code}"] if code else []
    errors += bad[:10]
    errors += [f"出力がない: {k}" for k in keys if k not in items][:10]
    # 必要なフィールドがそろっている文献で，区切りの重複や欠落がないか
    for k, v in items.items():
        if k.endswith("-full"):
            plain = normalize(to_plain(v).replace("https://", ""))
            if re.search(r"[,;:][,;:]|[,;:]\(\d|\(,|,\)", plain):
                errors.append(f"区切りが重なっている: {k}: {v}")
            names = [x for f, x in FIELDS[k.split("-")[1]].items()
                     if x.isalpha() and f != "nationality"]    # 国名は特許番号と1つの語句になる
            if any(a + b in plain for a in map(normalize, names) for b in map(normalize, names)):
                errors.append(f"区切りがない: {k}: {v}")
    return len(keys), errors


def settings(bst):
    """カスタマイズ用の設定のうち，選択肢がコメントで示されているものを取り出す．"""
    head = bst[:bst.index("カスタマイズのための関数はここまで")]
    for name, body in re.findall(r"FUNCTION \{([\w.]+)\}\n((?:[%{].*\n)+)", head):
        value = r"\{ *(#\d+|\"[^\"]*\") *\}"
        now = re.search("^" + value, body, re.M)
        for alt in re.findall("^% *" + value, body, re.M):
            if now and alt != now.group(1):
                yield name, now.group(1), alt


def set_value(bst, name, now, new):
    bst, count = re.subn(
        r"(FUNCTION \{" + re.escape(name) + r"\}\n(?:%.*\n)*\{ *)" + now,
        lambda m: m.group(1) + new, bst)
    assert count == 1, name
    return bst


def test_settings(bst):
    bib = smoke_bib(full=False)
    keys = keys_of(bib)
    errors, n = [], 0
    for name, now, alt in settings(bst):
        code, bad, _ = run_bibtex(bib, keys, set_value(bst, name, re.escape(now), alt))
        n += 1
        if code or bad:
            errors.append(f"{name} = {alt}: 終了コード {code} {bad[:2]}")
    return n, errors


# ---------------------------------------------------------------- 2. 出力の比較
def set_authors(bst, limit, shown):
    """著者を何人まで全員表示するか (limit) と，省略するときに何人表示するか (shown) を変える．"""
    bst = set_value(bst, "bst.max.author.num", r"#\d+", f"#{limit}")
    return set_value(bst, "bst.max.author.num.display", r"#\d+", f"#{shown}")


def test_authors(bst):
    en = "Aoki Baba Chiba Date Endo Fujii".split()
    ja = "青木 馬場 千葉 伊達 遠藤 藤井".split()

    def join(names, others, is_ja):
        if is_ja:
            return ", ".join(names) + "ほか" * others
        if others:
            return ", ".join(names) + ", et~al."
        return " and ".join([", ".join(names[:-1]), names[-1]] if names[1:] else names)

    errors, n = [], 0
    for limit, shown in ((3, 2), (4, 1), (2, 1), (3, 3), (1, 1), (9999, 2)):
        bib, want = "", {}
        for is_ja in (False, True):
            for count in range(1, 7):
                for others in (False, True):    # .bib に「and others」と書かれているか
                    people = (ja if is_ja else en)[:count]
                    names = people if is_ja else [f"{x[0]}.~{x}" for x in people]
                    cut = count + others > limit
                    text = join(names[:shown] if cut else names, others or cut, is_ja)
                    field = " and ".join([f"{x}, {'某' if is_ja else x[0] + '.'}" for x in people]
                                         + ["others"] * others)
                    key = f"{'ja' if is_ja else 'en'}{count}{'-others' * others}"
                    rest = ("題目", "書名") if is_ja else ("Title", "Book")
                    bib += entry("misc", key, dict(author=field, title=rest[0], year="2001"))
                    want[key] = f"{text}: {rest[0]} (2001)"
                    bib += entry("book", key + "-editor",
                                 dict(editor=field, title=rest[1], publisher="P", year="2001"))
                    if is_ja:
                        want[key + "-editor"] = f"{text} (編): 書名, P (2001)"
                    else:
                        mark = "Eds." if count + others > 1 else "Ed."
                        want[key + "-editor"] = f"{text} ({mark}): \\textit{{Book}}, P (2001)"
        code, bad, items = run_bibtex(bib, list(want), set_authors(bst, limit, shown))
        n += len(want)
        errors += ([f"終了コード {code}"] if code else []) + bad[:5]
        errors += [f"{limit}人まで全員，{shown}人とほか: {k}\n    期待: {w}\n    出力: {items.get(k)}"
                   for k, w in want.items() if items.get(k) != w]
    return n, errors


def test_journals(bst):
    table = re.findall(r'^ +"([^"]+)"\s+"([^"]+)" abbrev$', bst, re.M)
    errors = [f"対応表の雑誌名は，小文字で，記号を除いて書く: {name}" for name, _ in table
              if name != re.sub(r" +", " ", re.sub(r"[{}\\,:()]", "", name.replace("-", " "))).lower()]
    names = [name for name, _ in table]
    errors += [f"対応表の雑誌名が重複している: {x}" for x in {x for x in names if names.count(x) > 1}]
    want = {f"j{i}": abbr for i, (_, abbr) in enumerate(table)}
    bib = "".join(entry("article", f"j{i}", dict(author="Smith, John", title="Title", year="2001",
                                                 journal=name.title(), volume="1"))
                  for i, name in enumerate(names))
    code, bad, items = run_bibtex(bib, list(want), bst)
    errors += ([f"終了コード {code}"] if code else []) + bad[:5]
    errors += [f"{names[int(k[1:])]}\n    期待: {w}\n    出力: {items.get(k)}" for k, w in want.items()
               if items.get(k) != f"J.~Smith: Title; \\textit{{{w}}}, Vol.~1 (2001)"]
    return len(table), errors + ([] if table else ["対応表が見つからない"])


def test_published(bst):
    # 著者の人数と雑誌名の略し方は論文ごとに違うので，.bib に書かれたまま表示して比べる
    bst = set_value(set_authors(bst, 9999, 2), "bst.abbrev.journal", "#1", "#0")
    bib = (CASES / "published.bib").read_text(encoding="utf-8")
    expected = read_expected(CASES / "published.txt")
    code, bad, items = run_bibtex(bib, keys_of(bib), bst)
    errors = ([f"終了コード {code}"] if code else []) + bad
    if set(expected) != set(keys_of(bib)):
        errors.append(f"bib と txt のキーが違う: {set(expected) ^ set(keys_of(bib))}")
    for k, want in expected.items():
        got = to_plain(items.get(k, ""))
        if normalize(got) != normalize(want):
            errors.append(f"{k}\n    掲載: {want}\n    出力: {got}")
    return len(expected), errors


def test_format(bst, update=False):
    bib = (CASES / "format.bib").read_text(encoding="utf-8")
    path = CASES / "format.txt"
    code, bad, items = run_bibtex(bib, keys_of(bib), bst)
    errors = ([f"終了コード {code}"] if code else []) + bad
    if update and not errors:
        path.write_text("\n".join(f"[{k}]\n{v}\n" for k, v in items.items()),
                        encoding="utf-8", newline="\n")
        print(f"更新しました: {path}")
    expected = read_expected(path)
    for k in dict.fromkeys([*expected, *items]):
        want, got = expected.get(k, "(なし)"), items.get(k, "(なし)")
        if want != got:
            diff = "\n".join("    " + x for x in difflib.ndiff([want], [got]))
            errors.append(f"{k}\n{diff}")
    return len(expected), errors


def main():
    if hasattr(sys.stdout, "reconfigure"):
        sys.stdout.reconfigure(encoding="utf-8")
    ap = argparse.ArgumentParser(description="iscie.bst の自動テスト")
    ap.add_argument("--update", action="store_true", help="cases/format.txt を作り直す")
    args = ap.parse_args()
    if not shutil.which("upbibtex"):
        sys.exit("upbibtex が見つかりません．TeX Live をインストールしてください．")
    bst = BST.read_text(encoding="utf-8")
    failed = False
    for title, run in (
        ("エラーの検査（型とフィールド）", lambda: test_smoke(bst)),
        ("エラーの検査（設定の変更）", lambda: test_settings(bst)),
        ("著者の人数の設定", lambda: test_authors(bst)),
        ("雑誌名の略語", lambda: test_journals(bst)),
        ("掲載済みの表記との比較", lambda: test_published(bst)),
        ("保存した出力との比較", lambda: test_format(bst, args.update)),
    ):
        n, errors = run()
        print(f"{'NG' if errors else 'OK'}  {title}: {n}件" + (f"，問題 {len(errors)}件" if errors else ""))
        for e in errors:
            print("  - " + e)
        failed |= bool(errors)
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
