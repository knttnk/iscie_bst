# iscie.bst

ISCIEの[論文誌，学会誌](https://www.iscie.or.jp/pub/journal)に発行するときに， bibtex を使えるようにする目的で作成した非公式のbstファイルです．

使用中に問題を発見した場合は， [GitHub](https://github.com/knttnk/sci_bst) で issue を建ててください．

# Set up

1. bibファイルを用意してください．Google Scholar から取ってきた場合は，書籍も`@article`になっていることがありますので，注意してください．
2. リリースにある iscie.bst というファイルをダウンロードし，テキストエディタで開いてつぎの設定をしてください．
   - 127行目（`bst.sei.mei.order`），あなたが用意した.bibファイルの書き方に応じて設定をします．
     ソースコードに説明がありますので，従ってください．
      ```bst
      FUNCTION {bst.sei.mei.order}
      { #1 }      % (default) → author = {武田, 史郎} or author = {史郎 武田} 
      % { #0 }    % 昔からの普通の書き方 → author = {武田 史郎} or author = {史郎, 武田}
      ```
      このとき，`author = {武田史郎}` のようになっていたり，書き方が統一されていなかったりしたときは，bibファイルを修正してください．
   - 385行目（`bst.max.author.num`）付近，著者を何人まで表示するかを設定します．デフォルトでは，3人までは全員，4人以上は先頭の2人と「ほか」（英文は et al.）を表示します．
      ```bst
      FUNCTION {bst.max.author.num}
      { #3 }    % 全員を表示する人数の上限（#9999 にすると，何人でも全員を表示する）

      FUNCTION {bst.max.author.num.display}
      { #2 }    % 省略するときに表示する人数
      ```
   - その他，58--1185行目にかけて，カスタマイズします．おそらく，デフォルトのままで機能しますので，一度やってみてからカスタイマイズするのも良いと思います．もしカスタマイズの必要があった場合は， issue を建てていただけると助かります．
4. iscie.bst を配置します．フォルダごと提出しなければならない場合など，別PCでも環境を再現したい場合は，texファイルと同じ場所に置いてください．PDFファイルだけを作成したり提出したりしたい場合は，`[home]/texmf/bibtex/bst`に配置すると，毎回この作業をすることなく iscie.bst が使えます．

# Example
`test/test.tex` をご覧ください．

参考文献の書式は，学会の[執筆要項と標準表記法](https://www.iscie.or.jp/pub/journal)，および最近の掲載論文の表記に合わせています．日本語文献の区切りは，掲載論文に合わせて半角にしています．学会のテンプレートのような全角にするときは，`bst.touten.jp` から `bst.kokka.jp` までの5つを，それぞれコメントにある全角の記号に変えてください．

### 雑誌名の略語
IEEE の雑誌名は，正式名で書いても，IEEE が定める略語で表示されます（例: IEEE Transactions on Automatic Control → IEEE Trans. Autom. Control）．学会の標準表記法で，略語で書くことになっているためです．略語にしないときは，`bst.abbrev.journal` を `#0` にしてください．IEEE 以外の雑誌は，bibファイルに書かれたまま表示されます．雑誌の追加や略語の変更は，`iscie.bst` の `abbrev.journal` にある対応表で行えます．

### arXiv
arXiv のサイトや Google Scholar などで取得した bib をそのまま使えます．自分で書く場合は，つぎのように `eprint` に番号を書いてください．雑誌などに掲載済みの論文は，`@article` などで掲載先を書くと，arXiv の番号は表示されません．

```bibtex
@misc{vaswani2017,
  author        = {Vaswani, Ashish and others},
  title         = {Attention is all you need},
  eprint        = {1706.03762},
  archivePrefix = {arXiv},
  year          = {2017}
}
```
→ A. Vaswani, et al.: Attention is all you need; arXiv preprint arXiv:1706.03762 (2017)

### 特許
`@patent` を使い，`number` に番号を書いてください．数字だけを書くと「特許第…号」（英文は Patent …）になります．公開番号などは，`number = {特開2001-123456}` のように種別も書いてください．外国の特許は，`nationality = {米国}`（英文は `nationality = {U.S.}`）のように国を指定できます．`title` は省略できます．

```bibtex
@patent{yamada2001,
  author = {山田, 太郎},
  title  = {発明の名称},
  number = {1234567},
  year   = {2001}
}
```
→ 山田: 発明の名称; 特許第1234567号 (2001)

# Test
`iscie.bst` を変更したときは，つぎのコマンドで，エラーが出ないことと，書式が変わっていないことを確認できます．Python と TeX Live（2021以降）が必要です．GitHub に push したときにも自動で実行されます．

```sh
python test/run_tests.py
```

書式を意図して変更した場合は，`python test/run_tests.py --update` で `test/cases/format.txt` を作り直し，差分を確認してください．

# Trouble shooting
### 日本語論文で，著者の名字が表示されない．
Set upの2をご覧ください．

### Shun-ichi が S.-i. と表記される
ローマ字で「しゅんいち」と「しゅにち」を区別するために`Shun-ichi`と書くことがあります．しかし，.bibファイルでもこう書いてしまうと`S.-i.`と表示されてしまうので，`Shun'ichi`といった表記に変更してください．
