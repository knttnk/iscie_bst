% iscie.bst
% Author: 田中 健太(Kenta Tanaka) https://github.com/knttnk
% Copyright (C) 2023, all rights reserved.
% Version: 0.4.0
%
% This work has the LPPL maintenance status "maintained".
% The Current Maintainer of this work is Kenta Tanaka.

% The original of this file is jecon.bst (by Shiro Takeda (武田 史郎)).
% This is made for writing ISCIE articles.
% https://www.iscie.or.jp/pub/journal

% If you found any issues, please open an issue at
% https://github.com/knttnk/sci_bst


% version 指定
FUNCTION {iscie.version} { "0.4.0" }

% Debug mode．0 以外を指定すると様々な情報を表示させることが可能．
FUNCTION {iscie.debug}
{ #0 }      % Debug mode off.
% { #1 }    % Debug mode on.

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%    用語

%% 「エントリー」：一つの文献のこと．エントリーのタイプとは article，book 等の
%% 文献の種類のこと．

%% 「フィールド」：エントリー内で指定されている title, author, year 等のこと．

%% 「キーワード」：\cite命令の引数となる各エントリーに指定されている文字列のこ
%% と．

ENTRY
  %%% 文献フィールドの宣言
  { access address author booktitle chapter doi edition editor howpublished
    institution journal key month note number organization pages publisher
    school series title type url volume year yomi language langid
    eprint archiveprefix eprinttype nationality

    % 以下は普通の bst ファイルでは利用されないフィールド
    jauthor jkanyaku jtitle jpublisher jyear jnote
    order absorder translator kanyaku nameorder sortname
  }

  % 以下，エントリー変数の定義．エントリー変数とは，文献エントリー別に異なっ
  % た値を持つ変数のこと．

  %% これは entry 別の整数型変数 (整数型エントリ変数)
  { is.kanji.entry order.cited }

  %% これは entry 別の文字列型変数 (文字列型エントリ変数)
  { label cyear flabel alabel extra.label sort.label sort.label.abb
    sort.name }

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%%    カスタマイズのための関数
%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% 日本語文献の区切りの記号．
%
% ここを変えると，日本語文献の区切りがすべて変わる．最近の掲載論文に合わせて半角に
% してある．学会のテンプレートのように全角にするときは，コメントの方を使う．

% 著者の間や，雑誌名の後など
FUNCTION {bst.touten.jp}
{ ", " }    % (default)
% { "，" }

% 著者の後
FUNCTION {bst.colon.jp}
{ ": " }    % (default)
% { "：" }

% 題目の後
FUNCTION {bst.semicolon.jp}
{ "; " }    % (default)
% { "；" }

% 「編」「訳」などを囲む括弧
FUNCTION {bst.kakko.jp}
{ " (" }    % (default)
% { "（" }

FUNCTION {bst.kokka.jp}
{ ")" }     % (default)
% { "）" }

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Economics の reference では, first author 名は「姓, 名」の順番で表記し、
% second author 以下は「名 姓」とするという場合が多いが、これを変更するための関数。
% Editor にも適用。日本語文献は関係なし。#0 か #1 か #2 を選択可。
%
FUNCTION {bst.author.name}
% { #0 }      % (default)
% { #1 }
{ #2 }

% [#0 のケース] これ普通の経済学風。
% Fujita, Masahisa, Paul R. Krugman, and Anthony J. Venables. 

% [#1 のケース] 全員「姓, 名」のケース。
% Fujita, Masahisa, Krugman, Paul R., and Venables, Anthony J.

% [#2 のケース] 全員「名 姓」のケース。
% Masahisa Fujita, Paul R. Krugman, and Anthony J. Venables.

% Economics の reference では, first author 名は「姓, 名」の順番で表記し、
% second author 以下は「名 姓」とするという場合が多いが、これを変更するための関数。
% Editor にも適用。日本語文献は関係なし。#0 か #1 か #2 を選択可。
%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% bibファイルにおける日本人名の記述方法の選択。
%
% 普通のbibファイルではauthorフィールドで日本人名は「author = {姓 名}」という書
% き方をする。しかし、一部の文献管理ソフト、データベースでは日本人名も外国人名と
% 同様に「author = {姓, 名}」という形式で扱っている。この関数でどちらの形式で扱
% うかを決める。editor、yomi、jauthorにも同じ選択が適用されます。
%
FUNCTION {bst.sei.mei.order}
{ #1 }      % (default) → author = {武田, 史郎} or author = {史郎 武田} 
% { #0 }    % 昔からの普通の書き方 → author = {武田 史郎} or author = {史郎, 武田}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Author (editor) 名の first name を頭文字だけに略す。
%
FUNCTION {bst.first.name.initial}
% { #0 }      % #0 -> 略さない。 (default)
{ #1 }    % #0 以外 -> first name を頭文字に略す。

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Title の先頭文字以外を小文字に変換する (book の tile は除く。元々小文
% 字ならなにも変わらない)。
%
FUNCTION {bst.title.lower.case}
{ #0 }      % #0 なら小文字に変換しない (そのまま)  (default)
% { #1 }    % #0 以外なら、小文字に変換する。

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Title を表示するかしないか．
%
FUNCTION {bst.hide.title}
{ #0 }      % #0 -> 表示する．普通はこちら． (default)
% { #1 }    % #0 以外 -> 隠す (表示しない)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% 同じ年に同じ著者の英語、日本語文献の両方があり、かつ日本語文献の yomi
% に英語文献の著者と同じものが指定してあるときに、両者を混ぜて表示するた
% めのオプション。
% yomiを日本語で書いているなら関係なし．
FUNCTION {bst.mixed.order}
{ #0 }      % #0 -> 混ぜない．普通はこちら． (default)
% { #1 }    % #0 以外 -> 混ぜる。

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% month を表示するか否か。隠す(表示しない)なら 0 以外、隠さない(表示する)なら 
% 0 を指定。隠す場合でも month フィールドの値は並べ替えのキーとしては利用され
% る。これも普通は変更しない．
FUNCTION {bst.hide.month}
{ #1 }    % #0 以外 -> 隠す (表示しない)．普通はこちら． (default)
% { #0 }      % #0 -> 表示する

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% number filed を表示するか否か。隠す(表示しない)なら 0 以外、隠さない(表示す
% る)なら 0 を指定。これも普通は変更しない．
FUNCTION {bst.hide.number}
{ #0 }      % #0 -> 表示する．普通はこちら． (default)
% { #1 }    % #0 以外 -> 隠す (表示しない)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% これの値に 0 以外を指定すると、reference 部分で plain.bst のように文献
% の前に number index ([1]のようなもの)を付けることができる (引用部分は
% author-yearで変わらない)。
%
FUNCTION {bst.use.number.index}
% { #1 }    % #0 以外 -> Use number index  (default)
{ #0 }      % Not use number index

% number index の前に付ける文字列 (bst.use.number.indexに0以外を指定していると
% きのみ有効)．
%
FUNCTION {bst.number.index.pre}
{ "[" }       % (default) 

% number index の後に付ける文字列。 \hskip1.0em は空白の大きさ。空白の長さは自
% 分で調整したほうがよい。 (bst.use.number.indexに0以外を指定しているときのみ
% 有効)．
FUNCTION {bst.number.index.post}
{ "] " }    % (default)

% number index の最大の桁数 (文献が100個以上なら3、100個より少ないなら2、10個よ
% り少なければ1を指定)。とりあえず 3 を指定しておけば問題ないが、3 だとインデン
% トが大き目になる。値は 1, 2, 3 のどれかを指定．
%
FUNCTION {bst.number.index.digit}
{ "1" }       % (default)


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% (u)pbibtex のバージョンの設定
%
% TeX Live 2021 以降の upbibtex を利用 -> #0 を設定（default）
% TeX Live 2020 までの upbibtex を利用 -> #1 を設定
% pbibtex を利用 -> #2 を設定
%
FUNCTION {bst.pbibtex.version}
{ #0 }      % TeX Live 2021 以降の upbibtex を利用（default）
% { #1 }   % TeX Live 2020 までの upbibtex を利用
% { #2 }   % pbibtex を利用

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% year の表示位置を変更。
%
% この関数でyearが表示される位置を変更できます。
%
% #0 ->     yearは author のすぐ後に表示されます。
% 非ゼロ -> article タイプ以外では year は 最後（note フィールドの前）に表示されます。
%
% Article タイプのエントリーでは次のように変わります。
% 
% #1 -> year は最後に表示されます。
% #2 -> year は journal name の後に表示されます。
% #3 -> year は volume の後に表示されます。
%
FUNCTION {bst.year.position}
% { #0 }    % author のすぐ後
{ #1 }      % 最後（note の前） (default).
% { #2 }    % journal name の後（article entryのみ）
% { #3 }    % volume の後（article entryのみ）

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% 0 以外を指定すると新しい年の文献を前にもってくる。
%
% 0 なら普通の並び順。通常は 0 のままでいいでしょう．
%
FUNCTION {bst.reverse.year}
{ #0 }      % 普通の並び順 (古い文献ほど上) (default)
% { #1 }    % 普通とは逆 (新しい文献ほど上)

% 0 以外なら year を優先的なキーとしてソート(並べ替え)をする。
% 
% 普通では古い文献ほど上に並べられるが、bst.reverse.year が非ゼロなら新しい文
% 献ほど上となる。
%
FUNCTION {bst.sort.year}
{ #0 }      % この場合、year は author に次ぐソートのキー (普通のケース) (default)
% { #1 }    % この場合、year は最優先されるソートのキー

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% 引用順で参考文献を並べる設定．
%
% 0 以外を指定すると引用をしたそのままの順で reference に文献を並べる．
%
FUNCTION {bst.no.sort}
% { #0 }    % 文献の順番を普通にソートする．
{ #1 }      % 引用順に並べる．(default)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% 文献の並べ替えのとき文献エントリーのタイプ別 (article, book, incollection 等)
% にまとめるための設定．
%
FUNCTION {bst.sort.entry.type}
{ #0 }      % #0 -> タイプ別にまとめない．(default)
% { #1 }    % まとめる．
%
% この設定は absorder よりも優先します．どういう順番で並べるか (article, book,
% incollection 等をどう並べるか) は bst.sort.entry.type.order という関数の設定
% で決まります．デフォールトでは alphabet 順にしてあります (article, book,
% booklet, comment,..., unpublished 順)．

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% 文献の並べ替えのとき absorder filed の値を利用するか否か。利用するなら
% 0、利用しないなら 0 以外を指定。
%
FUNCTION {bst.notuse.absorder.field}
% { #0 }      % #0 -> 利用する。(default)
{ #1 }    % #0 以外 -> 利用しない。
%
% Reference での文献並べ替えの優先順序については 
% 
% absorder -> author (or yomi) -> year -> order -> month -> title
%
% としてある。

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% 文献の並べ替えのとき order filed の値を利用するか否か。利用するなら
% 0、利用しないなら 0 以外を指定。
FUNCTION {bst.notuse.order.field}
% { #0 }      % #0 -> 利用する。(default)
{ #1 }    % #0 以外 -> 利用しない。

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%    and

%%% 二人の authors, editors の間の文字列
%
% "Mr.A _ Mr.B " の "_" の部分に入る文字列
%
FUNCTION {bst.and}
{ " and " }    % (default)

%%% 三人以上の authors, editors の間の文字列
%
% "Mr.A, Mr.B _ Mr.C" の "_" の部分に入る文字列
%
FUNCTION {bst.ands}
{ " and " }       % (default)

% 複数の authors, editors の間の文字列 (日本語文献用)
%
% "A氏 _ B氏 _ C氏" の "_" の部分に入る文字列
%
FUNCTION {bst.and.jp}
{ bst.touten.jp }    % (default)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%    「引用部分」での author 名の間に入る文字列

%%% 二人の authors, editors の間の文字列
%
% 引用部分の "Mr.A _ Mr.B " の "_" の部分に入る文字列
%
FUNCTION {bst.cite.and}
{ " and " }    % (default)

%%% 三人以上の authors, editors の間の文字列
%
% 引用部分の "Mr.A, Mr.B _ Mr.C" の "_" の部分に入る文字列
%
FUNCTION {bst.cite.ands}
{ " and " }    % (default)

% 複数の authors, editors の間の文字列 (日本語文献用)
%
% 引用部分の "A氏 _ B氏 _ C氏" の "_" の部分に入る文字列
%
FUNCTION {bst.cite.and.jp}
{ bst.touten.jp }    % (default)


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
% 何人以上の著者がいるときに引用部分で et al.で省略するか。3人以上のとき
% に略すときは #3 を指定。
% この設定は本文中のもの。文献一覧での振る舞いを変えたい場合は
% bst.max.author.num, bst.max.author.num.display を変更する。
FUNCTION {bst.and.others.num}
{ #9999 }      % 99人以上なら省略する（実質省略しない）。(default)
% { #4 }

% 参考文献の一覧で、著者（編者）を何人まで表示するか。
%
% 著者が bst.max.author.num 人以下なら、全員を表示する。それより多いときは、先頭の
% bst.max.author.num.display 人だけを表示し、残りを「et al.」「ほか」と省略する。
%
%   bst.max.author.num  bst.max.author.num.display  表示
%          #3                     #2                3人まで全員、4人以上は2人とほか (default)
%          #4                     #1                4人まで全員、5人以上は1人とほか
%          #9999                  #2                何人でも全員
%
% bst.max.author.num.display には、1以上、bst.max.author.num 以下の値を指定する。

% 全員を表示する人数の上限
FUNCTION {bst.max.author.num}
{ #3 }    % (default)

% 省略するときに表示する人数
FUNCTION {bst.max.author.num.display}
{ #2 }    % (default)


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%    author 名を略す際の文字列

%%% 英語用
%
FUNCTION {bst.and.others}
{ ", et~al." }    % (default)

%%% 日本語用
%
FUNCTION {bst.and.others.jp}
{ "ほか" }    % (default)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    author 

% author の前に付ける文字列 (英語文献用)
%
FUNCTION {bst.author.pre}
{ "" }      % (default)

% author の後に付ける文字列 (英語文献用)
%
FUNCTION {bst.author.post}
{ ": " }      % (default)

% author の前に付ける文字列 (日本語文献用)
%
FUNCTION {bst.author.pre.jp}
{ "" }      % (default)

% author の後に付ける文字列 (日本語文献用)
%
FUNCTION {bst.author.post.jp}
{ bst.colon.jp }      % (default)

%%% 日本語文献の author, editor の姓・名の間に入れる文字列 
% (姓名のどちらか一方が一文字のケース)
%
FUNCTION {bst.sei.mei.one.jp}
{ "" }      % (default)
% { "　" }

%%% 日本語文献の author, editor の姓・名の間に入れる文字列 
% (姓・名とも二文字以上のケース)
%
FUNCTION {bst.sei.mei.two.jp}
{ "" }      % (default)
% { " " }


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    year

% year の前に付ける文字列 (英語文献用)
%
FUNCTION {bst.year.pre}
{ " (" }    % (default)

% year の後に付ける文字列 (英語文献用)
%
FUNCTION {bst.year.post}
{ ")" }    % (default)

% year の前に付ける文字列 (日本語文献用)
%
FUNCTION {bst.year.pre.jp}
{ " (" }    % (default)

% year の後に付ける文字列 (日本語文献用)
%
FUNCTION {bst.year.post.jp}
{ ")" }    % (default)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    title (book 以外)

% title の前に付ける文字列 (英語文献用)
%
FUNCTION {bst.title.pre}
{ "" }    % (default)

% title の後に付ける文字列 (英語文献用)
%
FUNCTION {bst.title.post}
{ "; " }    % (default)

% title の前に付ける文字列 (日本語文献用)
%
FUNCTION {bst.title.pre.jp}
{ "" }    % (default)

% title の後に付ける文字列 (日本語文献用)
%
FUNCTION {bst.title.post.jp}
{ bst.semicolon.jp }    % (default)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    book 用 title

% book の title 前に付ける文字列 (英語文献用)
%
FUNCTION {bst.book.pre}
{ "\textit{" }    % (default) 標準表記法: 著書名は斜体

% book の title 後に付ける文字列 (英語文献用)
%
FUNCTION {bst.book.post}
{ "}" }       % (default)

% book の title 前に付ける文字列 (日本語文献用)
%
FUNCTION {bst.book.pre.jp}
{ "" }    % (default)

% book の title 後に付ける文字列 (日本語文献用)
%
FUNCTION {bst.book.post.jp}
{ "" }    % (default)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    booktitle

% booktitle の前に付ける文字列 (英語文献用)
%
FUNCTION {bst.btitle.pre}
{ "\textit{" }    % (default)

% booktitle の後に付ける文字列 (英語文献用)
%
FUNCTION {bst.btitle.post}
{ "}" }       % (default)

% booktitle の前に付ける文字列 (日本語文献用)
%
FUNCTION {bst.btitle.pre.jp}
{ "" }    % (default)

% booktitle の後に付ける文字列 (日本語文献用)
%
FUNCTION {bst.btitle.post.jp}
{ "" }    % (default)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    journal name

% IEEE の雑誌名を，IEEE が定める略語にするか（学会の標準表記法では，略語で書くことになっ
% ている）．
%   IEEE Transactions on Automatic Control -> IEEE Trans. Autom. Control
%
% 対応表は，後の方にある abbrev.journal の関数にある．雑誌の追加や，略語の変更もそこで
% できる．
FUNCTION {bst.abbrev.journal}
{ #1 }      % 略語にする (default)
% { #0 }    % .bib に書かれたままにする

% journal name の前に付ける文字列 (英語文献用)
%
FUNCTION {bst.journal.pre}
{ "\textit{" }    % (default)

% journal name の後に付ける文字列 (英語文献用)
%
FUNCTION {bst.journal.post}
{ "}" }       % (default)

% journal name の前に付ける文字列 (日本語文献用)
%
FUNCTION {bst.journal.pre.jp}
{ "" }    % (default)

% journal name の後に付ける文字列 (日本語文献用)
%
FUNCTION {bst.journal.post.jp}
{ "" }    % (default)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    editor 記号

% 複数 editor を表す文字列 (英語文献用)．括弧は自動的に付きます．
%
FUNCTION {bst.editors}
{ "Eds." }    % (default)

% 一人の editor を表す文字列 (英語文献用)
%
FUNCTION {bst.editor}
{ "Ed." }    % (default)

% editor を表す文字列 (日本語文献用)
%
FUNCTION {bst.editor.jp}
{ "編" }    % (default)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    kanyaku (監訳者)

% kanyaku の前に付ける文字列 (日本語文献用)
%
FUNCTION {bst.kanyaku.pre.jp}
{ bst.touten.jp }    % (default)

% kanyaku の後に付ける文字列 (日本語文献用)
%
FUNCTION {bst.kanyaku.post.jp}
{ bst.kakko.jp "監訳" * bst.kokka.jp * }    % (default)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    translator (翻訳者)

% translator の前に付ける文字列 (日本語文献用)
%
FUNCTION {bst.translator.pre.jp}
{ bst.touten.jp }    % (default)

% translator の後に付ける文字列 (日本語文献用)
%
FUNCTION {bst.translator.post.jp}
{ bst.kakko.jp "訳" * bst.kokka.jp * }    % (default)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    edition

% edition の前に付ける文字列 (英語文献用)
%
FUNCTION {bst.edition.pre}
{ ", " }    % (default)

% edition の後に付ける文字列 (英語文献用)
%
FUNCTION {bst.edition.post}
{ " edition" }      % (default)

% edition の前に付ける文字列 (日本語文献用)
%
FUNCTION {bst.edition.pre.jp}
{ bst.touten.jp "第" * }    % (default)

% edition の前に付ける文字列 (日本語文献用)
%
FUNCTION {bst.edition.post.jp}
{ "版" }    % (default)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    volume

% volume の前に付ける文字列 (英語文献用)
%
FUNCTION {bst.volume.pre}
{ ", Vol.~" }     % (default)

% volume の後に付ける文字列 (英語文献用)
%
FUNCTION {bst.volume.post}
{ "" }      % (default)

% volume の前に付ける文字列 (日本語文献用)
%
FUNCTION {bst.volume.pre.jp}
{ bst.touten.jp "Vol.~" * }    % (default)

% volume の後に付ける文字列 (日本語文献用)
%
FUNCTION {bst.volume.post.jp}
{ "" }    % (default)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    number

% number の前に付ける文字列 (英語文献用)
%
FUNCTION {bst.number.pre}
{ ", No.~" }    % (default)

% number の後に付ける文字列 (英語文献用)
%
FUNCTION {bst.number.post}
{ "" }      % (default)

% number の前に付ける文字列 (日本語文献用)
%
FUNCTION {bst.number.pre.jp}
{ ", No.~" }    % (default)

% number の後に付ける文字列 (日本語文献用)
%
FUNCTION {bst.number.post.jp}
{ "" }    % (default)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    in 

% In (英語文献用)
%
FUNCTION {bst.in}
{ "" }    % (default) ISCIEの論文では "in" を付けない
% { "in " }

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    page

% page の前に付ける文字列 (複数ページ) (英語文献用)
% このあとに自動的に空白が付きます．
% pp. 123--456 の "123--456" の部分が，
% 10文字以下なら "~" が 
% 10文字より大きいなら " " が
% 付きます．
% 例） pp.~1234--1244 / pp. 12345--12355
FUNCTION {bst.pages.pre}
{ ", pp." }    % (default)

% page の前に付ける文字列 (英語文献用)
%
FUNCTION {bst.page.pre}
{ ", p." }    % (default)

% page の後に付ける文字列 (複数ページ) (英語文献用)
%
FUNCTION {bst.pages.post}
{ "" }      % (default)

% page の後に付ける文字列 (英語文献用)
%
FUNCTION {bst.page.post}
{ "" }      % (default)

% % page の前に付ける文字列 (日本語文献用)  % jecon.bst では日本語と英語で区別していた
% %
% FUNCTION {bst.page.pre.jp}
% { "，" }    % (default)

% % page の後に付ける文字列 (日本語文献用)
% %
% FUNCTION {bst.page.post.jp}
% { "頁" }    % (default)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    chapter

% chapter の前に付ける文字列 (英語文献用)
%
FUNCTION {bst.chapter.pre}
{ ", Chap." }     % (default)

% chapter の後に付ける文字列 (英語文献用)
%
FUNCTION {bst.chapter.post}
{ "" }      % (default)

% % chapter の前に付ける文字列 (日本語文献用)  % jecon.bst では日本語と英語で区別していた
% %
% FUNCTION {bst.chapter.pre.jp}
% { "，第" }    % (default)

% % chapter の後に付ける文字列 (日本語文献用)
% %
% FUNCTION {bst.chapter.post.jp}
% { "章" }    % (default)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    month

% month の前に付ける文字列 (英語文献用)
%
FUNCTION {bst.month.pre}
{ ", " }    % (default)

% month の後に付ける文字列 (英語文献用)
%
FUNCTION {bst.month.post}
{ "" }      % (default)

% month の前に付ける文字列 (日本語文献用)
%
FUNCTION {bst.month.pre.jp}
{ ", " }    % (default)

% month の後に付ける文字列 (日本語文献用)
%
FUNCTION {bst.month.post.jp}
{ "" }    % (default)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    address
% 出版社の地名 (book などの address) を表示するか否か．標準表記法では「出版社の地
% 名は入れない」となっている．学位論文と technical report の address は関係なし．
FUNCTION {bst.hide.publisher.address}
{ #1 }      % #0 以外 -> 隠す (表示しない) (default)
% { #0 }    % #0 -> 表示する

% address の前に付ける文字列 (英語文献用)
%
FUNCTION {bst.address.pre}
{ ", " }    % (default)

% address の後に付ける文字列 (英語文献用)
%
FUNCTION {bst.address.post}
{ "" }      % (default)

% address の前に付ける文字列 (日本語文献用)
%
FUNCTION {bst.address.pre.jp}
{ bst.touten.jp }    % (default)

% address の後に付ける文字列 (日本語文献用)
%
FUNCTION {bst.address.post.jp}
{ "" }      % (default)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    publisher

% publisher の前に付ける文字列 (英語文献用)
%
FUNCTION {bst.publisher.pre}
{ ", " }    % (default)

% publisher の後に付ける文字列 (英語文献用)
%
FUNCTION {bst.publisher.post}
{ "" }      % (default)

% publisher の前に付ける文字列 (日本語文献用)
%
FUNCTION {bst.publisher.pre.jp}
{ bst.touten.jp }    % (default)

% publisher の後に付ける文字列 (日本語文献用)
%
FUNCTION {bst.publisher.post.jp}
{ "" }      % (default)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    series

% series の前に付ける文字列 (英語文献用)
%
FUNCTION {bst.series.pre}
{ ", " }    % (default)

% series の後に付ける文字列 (英語文献用)
%
FUNCTION {bst.series.post}
{ "" }      % (default)

% series の前に付ける文字列 (日本語文献用)
%
FUNCTION {bst.series.pre.jp}
{ bst.touten.jp }    % (default)

% series の後に付ける文字列 (日本語文献用)
%
FUNCTION {bst.series.post.jp}
{ "" }      % (default)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    organization

% organization の前に付ける文字列 (英語文献用)
%
FUNCTION {bst.organization.pre}
{ ", " }    % (default)

% organization の後に付ける文字列 (英語文献用)
%
FUNCTION {bst.organization.post}
{ "" }      % (default)
% organization の前に付ける文字列 (日本語文献用)
%
FUNCTION {bst.organization.pre.jp}
{ bst.touten.jp }    % (default)

% organization の後に付ける文字列 (日本語文献用)
%
FUNCTION {bst.organization.post.jp}
{ "" }      % (default)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    school

% school の前に付ける文字列 (英語文献用)
%
FUNCTION {bst.school.pre}
{ ", " }    % (default)

% school の後に付ける文字列 (英語文献用)
%
FUNCTION {bst.school.post}
{ "" }      % (default)

% school の前に付ける文字列 (日本語文献用)
%
FUNCTION {bst.school.pre.jp}
{ bst.touten.jp }    % (default)

% school の後に付ける文字列 (日本語文献用)
%
FUNCTION {bst.school.post.jp}
{ "" }      % (default)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    institution

% institution の前に付ける文字列 (英語文献用)
%
FUNCTION {bst.institution.pre}
{ ", " }    % (default)

% institution の後に付ける文字列 (英語文献用)
%
FUNCTION {bst.institution.post}
{ "" }      % (default)

% institution の前に付ける文字列 (日本語文献用)
%
FUNCTION {bst.institution.pre.jp}
{ bst.touten.jp }    % (default)

% institution の後に付ける文字列 (日本語文献用)
%
FUNCTION {bst.institution.post.jp}
{ "" }      % (default)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    howpublished

% howpublished の前に付ける文字列 (英語文献用)
%
FUNCTION {bst.howpublished.pre}
{ "" }       % (default)

% howpublished の後に付ける文字列 (英語文献用)
%
FUNCTION {bst.howpublished.post}
{ "" }      % (default)

% howpublished の前に付ける文字列 (日本語文献用)
%
FUNCTION {bst.howpublished.pre.jp}
{ "" }    % (default)

% howpublished の後に付ける文字列 (日本語文献用)
%
FUNCTION {bst.howpublished.post.jp}
{ "" }      % (default)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    url

% URLフィールド．非ゼロを指定するとURLが表示される．ゼロのときは非表示．
FUNCTION {bst.show.url}
{ #1 }      % non-#0 -> URLを表示 (default)
% { #0 }    % #0 -> URLを非表示

% URLの前に付ける文字列 (英語文献用)
%
FUNCTION {bst.url.pre}
{ "\url{" }    % (default)

% URLの後に付ける文字列 (英語文献用)
%
FUNCTION {bst.url.post}
{ "}" }       % (default)

% URLの前に付ける文字列 (日本語文献用)
%
FUNCTION {bst.url.pre.jp}
{ "\url{" }    % (default)

% URLの後に付ける文字列 (日本語文献用)
%
FUNCTION {bst.url.post.jp}
{ "}" }       % (default)


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    Access

% Accessフィールド．accessフィールドはURLにアクセスした日付けを指定しておく．こ
% れは普通のbibファイルにはないフィールド．

% accessの前に付ける文字列 (英語文献用)
%
FUNCTION {bst.access.pre}
{ ", accessed on " } % (default)

% accessの後に付ける文字列 (英語文献用)
%
FUNCTION {bst.access.post}
{ "" }      % (default)

% accessの前に付ける文字列 (日本語文献用)
%
FUNCTION {bst.access.pre.jp}
{ bst.kakko.jp "アクセス日: " * } % (default)

% accessの後に付ける文字列 (日本語文献用)
%
FUNCTION {bst.access.post.jp}
{ bst.kokka.jp }    % (default)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    DOI (digital object identifier)

% DOIフィールド．DOIを指定．これも普通のbibファイルにはないフィールド．

% 非ゼロならDOIを表示．ゼロなら非表示．
FUNCTION {bst.show.doi}
{ #1 }      % non-#0 -> Show DOI field (default)
% { #0 }    % #0 -> Not show DOI field.

% DOIの前に付ける文字列 (英語文献用)
%
FUNCTION {bst.doi.pre}
{ "\url{https://doi.org/" }    % (default)

% DOIの後に付ける文字列 (英語文献用)
%
FUNCTION {bst.doi.post}
{ "}" }       % (default)

% DOIの前に付ける文字列 (日本語文献用)
%
FUNCTION {bst.doi.pre.jp}
{ "\url{https://doi.org/" }    % (default)

% DOIの後に付ける文字列 (日本語文献用)
%
FUNCTION {bst.doi.post.jp}
{ "}" }       % (default)

% URL と DOI の表示方法
%
% DOI と URL が両方あるケースの DOI と URL の処理方法
%
% #0 -> 両方表示
% #1 -> URL のみ表示
% #2 -> DOI のみ表示
%
FUNCTION {bst.url.doi}
% { #0 }    % (default) -> 両方表示
% { #1 }    % -> URL のみ表示
{ #2 }      % -> DOI のみ表示

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    eprint (arXiv などのプレプリント)

% eprint フィールド．arXiv の番号などを指定する．@misc，@online，@unpublished と，
% journal がない（または journal が arXiv や CoRR の）@article で表示される．
% 番号を表示するときは，arXiv の URL と DOI は表示しない．

% 非ゼロなら eprint を表示．ゼロなら非表示．
FUNCTION {bst.show.eprint}
{ #1 }      % non-#0 -> eprint を表示 (default)
% { #0 }    % #0 -> eprint を非表示

% arXiv の番号の前に付ける文字列
%
FUNCTION {bst.arxiv.pre}
{ "arXiv preprint arXiv:" }    % (default) -> arXiv preprint arXiv:1706.03762
% { "arXiv:" }                 % -> arXiv:1706.03762

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    特許 (@patent)

% number が数字だけで書かれていて，type の指定がないときに，番号の前後に付ける文
% 字列．nationality フィールドがあれば，さらにその前に付ける．

% 特許番号の前に付ける文字列 (英語文献用)
%
FUNCTION {bst.patent.pre}
{ "Patent~" }    % (default)

% 特許番号の後に付ける文字列 (英語文献用)
%
FUNCTION {bst.patent.post}
{ "" }      % (default)

% 特許番号の前に付ける文字列 (日本語文献用)
%
FUNCTION {bst.patent.pre.jp}
{ "特許第" }    % (default)

% 特許番号の後に付ける文字列 (日本語文献用)
%
FUNCTION {bst.patent.post.jp}
{ "号" }    % (default)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    邦訳書

FUNCTION {bst.hoyakusho.pre.jp}
{ "(" }    % (default)

FUNCTION {bst.hoyakusho.post.jp}
{ ")" }    % (default)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
% 句点の指定．
FUNCTION {bst.kuten.jp}
{ "．" }    % (default)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    
% 0 を指定すれば，page を繋ぐ "-" を "--" に変更する．
FUNCTION {bst.dashify.off}
{ #0 }      % (default)
% { #1 }

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
% 非ゼロを指定すると \harvarditem を出力しない．
FUNCTION {bst.harvarditem.off}
% { #0 }
{ #1 }     % (default)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    \thebibliography環境の定義
%
% thebibliography命令の前や後に何かを入れたいときは変更してください．
%
FUNCTION {bst.thebibliography.begin}
{
  "" write$ newline$
  "\begin{thebibliography}{9}" write$ newline$
  "" write$ newline$
}

FUNCTION {bst.thebibliography.end}
{ 
  "" write$ newline$
  "\end{thebibliography}" write$ newline$
  "" write$ newline$
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    その他の関数

% noteの前に付ける文字列 (英語文献用)
%
FUNCTION {bst.note.pre}
{ ", " }    % (default)

% noteの後に付ける文字列 (英語文献用)
%
FUNCTION {bst.note.post}
{ "" }      % (default)

% noteの前に付ける文字列 (日本語文献用)
%
FUNCTION {bst.note.pre.jp}
{ bst.touten.jp }    % (default)

% noteの後に付ける文字列 (日本語文献用)
%
FUNCTION {bst.note.post.jp}
{ "" }      % (default)

% Technical report を表す文字列 (英語文献用)
%
FUNCTION {bst.techrep}
{ "Technical Report" }    % (default)

% Technical report を表す文字列 (日本語文献用)
%
FUNCTION {bst.techrep.jp}
{ "テクニカル・レポート" }    % (default)

% master thesis を表す文字列 (英語文献用)
%
FUNCTION {bst.mthesis}
{ "Master's thesis" }      % (default)

% master thesis を表す文字列 (日本語文献用)
%
FUNCTION {bst.mthesis.jp}
{ "修士論文" }      % (default)

% phd thesis を表す文字列 (英語文献用)
%
FUNCTION {bst.phdthesis}
{ "Ph.D. dissertation" }    % (default)

% phd thesis を表す文字列 (日本語文献用)
%
FUNCTION {bst.phdthesis.jp}
{ "博士論文" }      % (default)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%
%%    カスタマイズのための関数はここまで。
%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%% 以下は英語文献用

FUNCTION {bst.first}
{ "1st" }

FUNCTION {bst.second}
{ "2nd" }

FUNCTION {bst.third}
{ "3rd" }

FUNCTION {bst.fourth}
{ "4th" }

FUNCTION {bst.fifth}
{ "5th" }

FUNCTION {bst.st}
{ "st" }

FUNCTION {bst.nd}
{ "nd" }

FUNCTION {bst.rd}
{ "rd" }

FUNCTION {bst.th}
{ "th" }

%%%%% memo by Takeda

% "a" 'b := は b という変数に "a" という文字列を代入するということ。

% #0 は整数の 0、#1 は整数の 1．．．を表す。

%%% 関数の書式
%
% FUNCTION {name}
% { 's :=
%
% }
%
% 上は name という関数の定義。呼出し側では
%
% "hoge" name
%
% という形で指定。"hoge" という文字列が、変数 s に代入される。
%
% 引数が二つ以上の関数の定義 --> 関数 chop.word を参照。

%% 変数宣言

%% 文字列型大域変数
STRINGS { s t ss tt sss }
STRINGS { year.num }
STRINGS { preone preten }
STRINGS { last.sort.label next.extra }
STRINGS { hang }
STRINGS { item.type }
STRINGS { tempa tempb tempc }
STRINGS { templang }

%% 整数型大域変数
INTEGERS { nameptr namesleft numnames  alphabet.in.author name.num numtrunc }
INTEGERS { multiresult }
INTEGERS { index }
INTEGERS { len }
INTEGERS { last.extra.num }
INTEGERS { output.state before.all mid.sentence after.sentence after.block int }
INTEGERS { last.period.comma }

%%% 変数の説明

% alabel: 引用部分で利用される author (editor) 名 (省略形)を保持する変数． 
% reference 部分の表示には無関係．

% flabel: 引用部分で利用される author (editor) 名を保持する変数． reference 部
% 分の表示には無関係．

% sort.label: 文献のソートのための author (editor) 名を保持する変数．

% sort.label.abb: 文献のソートのための author (editor) 名を保持する変数．こちら
% は abbreviated name での表現．

% sort.key$: 文献のソート (並べ替え) のために利用される文字列を保持する．
% iscie.debug を非ゼロにすればどのような値が入っているか表示できる (通常は 
% author - year - title - month 等が繋った文字列が指定される)．

% extra.label: 著者名が同じときに年に付けるアルファベット。


%%% 汎用の関数の定義

FUNCTION {not}
{   { #0 }
    { #1 }
  if$
}

FUNCTION {and}
{   'skip$
    { pop$ #0 }
  if$
}

FUNCTION {or}
{   { pop$ #1 }
    'skip$
  if$
}

%%% 変数の値を初期化する関数
FUNCTION {init.state.consts}
{ #0 'before.all :=
  #1 'mid.sentence :=
  #2 'after.sentence :=
  #3 'after.block :=
}

%%% comma を除去し、period を付ける(に変える)関数 (英語文献用)
%
% #-1 #1 substring$ は後ろから一文字目を抜き出す処理をする。
%%%
FUNCTION {add.period.x}
{ duplicate$
  % 後ろから1文字とって比較
  #-1 #1 substring$ "," =
    { #-2 global.max$ substring$ "." * }
    { duplicate$
      % 後ろから2文字とって比較
      #-1 #2 substring$ ". " =
    { #-3 global.max$ substring$ "." * }
    { duplicate$
      #-1 #2 substring$ ". " =
        { #-3 global.max$ substring$ "." * }
        { duplicate$
          #-1 #2 substring$ ",'" =
        { #-3 global.max$ substring$ ".'" * }
        { duplicate$
          #-1 #2 substring$ ".'" =
            { #-3 global.max$ substring$ ".'" * }
            { duplicate$
              #-1 #2 substring$ ".~" =
            { #-3 global.max$ substring$ ".~" * }
            { duplicate$
              #-1 #2 substring$ ",~" =
              { #-3 global.max$ substring$ ".~" * }
              { duplicate$
                % 後ろから3文字とって比較
                #-1 #3 substring$ ",''" =
                  { #-4 global.max$ substring$ ".''" * }
                  { duplicate$
                #-1 #3 substring$ ".''" =
                  { #-4 global.max$ substring$ ".''" * }
                  { add.period$ }
                if$
                  }
                if$
              }
            if$
              }
            if$
          }
        if$
          }
        if$
      }
    if$
      }
     if$
   }
  if$
}

%%% "、" や "，" を除去し、"．" を付ける(に変える)関数 (日本語文献用)
FUNCTION {add.kanji.period.x}
{
  duplicate$
  % 後ろから1文字とって比較
  #-1 #1 substring$ "，" =
    { #-2 global.max$ substring$ bst.kuten.jp * }
    { duplicate$
      % 後ろから1文字とって比較
      #-1 #1 substring$ "、" =
    { #-2 global.max$ substring$ bst.kuten.jp * }
    { duplicate$
      % 後ろから1文字とって比較
      #-1 #1 substring$ "." =
        {#-2 global.max$ substring$ bst.kuten.jp * }
        {#-1 global.max$ substring$ bst.kuten.jp * }
      if$
    }
     if$
   }
  if$
}

%%% 最後の文字が comma かどうかを判定。 comma の場合には last.period.comma に非ゼロ
%%% を代入する。「Inc.」のような略語のピリオドの後では、次の comma を残す。
INTEGERS { comma.period.a.p comma.period.b.p }
STRINGS { pc }
FUNCTION {period.comma.a.p}
{ 'pc :=
  pc #-1 #1 substring$ "," =
  pc #-1 #2 substring$ ", " = or
  pc #-1 #2 substring$ ",'" = or
  pc #-1 #3 substring$ ",''" = or
    { #1 'comma.period.a.p := }
    { #0 'comma.period.a.p := }
  if$
}

FUNCTION {period.comma.b.p}
{ 'pc :=
  bst.pbibtex.version #2 =
    { pc #-1 #3 substring$ ",' " =
      pc #-1 #4 substring$ ",'' " = or
      pc #-1 #2 substring$ ",~" = or
      pc #-1 #1 substring$ "。" = or
      pc #-1 #1 substring$ "．" = or
      pc #-1 #1 substring$ "、" = or
      pc #-1 #1 substring$ "，" = or
    { #1 'comma.period.b.p := }
    { #0 'comma.period.b.p := }
      if$
    }
    { pc #-1 #3 substring$ ",' " =
      pc #-1 #4 substring$ ",'' " = or
      pc #-1 #2 substring$ ",~" = or
      pc #-1 #3 substring$ "。" = or
      pc #-1 #3 substring$ "．" = or
      pc #-1 #3 substring$ "、" = or
      pc #-1 #3 substring$ "，" = or
    { #1 'comma.period.b.p := }
    { #0 'comma.period.b.p := }
      if$
    }
  if$
}

% 直近の field が period or comma で終っているか判断。終っていたら
% last.period.comma に #1 を代入。
FUNCTION {period.comma.p}
{ duplicate$ 't :=
  t period.comma.a.p
  t period.comma.b.p
  comma.period.a.p #1 =
  comma.period.b.p #1 = or
    { #1 'last.period.comma := }
    { #0 'last.period.comma := }
  if$
}

%%% 文字列の最初についている comma or period を除去した文字列を返す。
FUNCTION {remove.pre.comma.period}
{ 's :=
  s empty$
    { "" }
    %% ascii character
    { s #1 #1 substring$ "," =
      s #1 #1 substring$ "." = or
       { s #2 global.max$ substring$ }
       %% multi-byte character
       { bst.pbibtex.version #2 =
       { s #1 #2 substring$ "，" =
         s #1 #2 substring$ "、" = or
         s #1 #2 substring$ "。" = or
         s #1 #2 substring$ "．" = or
          { s #3 global.max$ substring$ }
          's
         if$
       }
       { s #1 #3 substring$ "，" =
         s #1 #3 substring$ "、" = or
         s #1 #3 substring$ "。" = or
         s #1 #3 substring$ "．" = or
          { s #4 global.max$ substring$ }
          's
         if$
       }
     if$
       }
      if$
    }
  if$
}

%
% 
%
FUNCTION {output.nonnull.nocomma}
{ 's :=
  output.state mid.sentence =
    % mid.sentence のとき。 
    { % ついでに直近の field が period or comma で終っているか判断。
      period.comma.p
      % pop して書き込み。
      write$
    }
    % mid.sentence ではないとき
    { output.state after.block =

    % after.block のとき。 period を付加して write。
    { is.kanji.entry
        { add.kanji.period.x write$}
        { add.period.x " " * write$ }
      if$
    }
    % after.block じゃないとき。
    { output.state before.all =
        % before.all のとき。そのまま write。
        'write$
        % before.all じゃないとき。 period を付加して write。
        { is.kanji.entry
        { add.kanji.period.x write$ }
        { add.period$ " " * write$ }
          if$
        }
      if$
    }
      if$
      
      % mid.sentence 以外のときは mid.sentence に状態を変更。
      mid.sentence 'output.state :=
    }
  if$
  % 直近の filed が period or comma で終わっているなら、その後の comma は除去する。
  last.period.comma #0 =
    { s }
    { s remove.pre.comma.period }
  if$
}

FUNCTION {output.nocomma}
{ duplicate$ empty$
    'pop$
    'output.nonnull.nocomma
  if$
}
%%% output.nonnull.nocomma にチェック機能を付加したもの。エントリーが空なら 
%%% warning が出力される。
FUNCTION {output.check.nocomma}
{ 't :=
  duplicate$ empty$
    { pop$ "empty " t * " in " * cite$ * warning$ }
    'output.nonnull.nocomma
  if$
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%% bbl ファイルへの出力の形式

% \harvarditem[Brezis et~al.]{Brezis, Krugman and
%   Tsiddon}{1993}{brezis93:_leapf_inter_compet}
% Brezis, Elise~S., Paul~R. Krugman, and Daniel Tsiddon     (1993) ``Leapfrogging in
%   International Competition: A Theory of Cycles in National Technological
%   Leadership.'', {\em American Economic Review.}, Vol.~83. No.~5. pp.
%   1211--1219.

% \harvarditem[abbreviated citation]{full citation}{year}{keyword} ...
%
% という形式で出力する。

%%% period を付けて、改行する。
FUNCTION {fin.entry}
{ write$
  newline$
}

FUNCTION {new.block}
{ output.state before.all =
    'skip$
    { after.block 'output.state := }
  if$
}

FUNCTION {new.sentence}
{ output.state after.block =
    'skip$
    { output.state before.all =
    'skip$
    { after.sentence 'output.state := }
      if$
    }
  if$
}

FUNCTION {new.block.check}
{ empty$
    'skip$
    'new.block
  if$
}

FUNCTION {field.or.null}
{ duplicate$ empty$
    { pop$ "" }
    'skip$
  if$
}

INTEGERS {l1 l2 f1 f2 kan.p}
STRINGS {kan.fn kan.ln zzz}
FUNCTION {check.kanji.str.sub}
{ 'zzz :=
  zzz #1 "{ll}" format.name$ 'kan.ln :=        % kan.ln    <- 1st author の Last name
  zzz #1 "{ff}" format.name$ 'kan.fn :=        % kan.fn    <- 1st author の first name
  kan.ln #1 #1 substring$ is.kanji.str$ 'l1 :=    % l1        <- Last name の1文字目
  kan.fn #1 #1 substring$ is.kanji.str$ 'f1 :=    % f1        <- First name の1文字目
  kan.ln #-1 #1 substring$ is.kanji.str$ 'l2 := % l2        <- Last name の最後の1文字目
  kan.fn #-1 #1 substring$ is.kanji.str$ 'f2 := % f2        <- First name の最後の1文字目

  l1 #0 = f1 #0 = and l2 #0 = and f2 #0 = and
  % Last name と First name の最初の1文字目、最後の1文字目がどれもアスキーなら 0 
    { #0 'kan.p := }
    { l1 #0 = l2 #0 = and
      f1 #0 = f2 #0 = or and
        { #0 'kan.p := }
    { #1 'kan.p := }
      if$
    }
  if$
  kan.p
}

FUNCTION {check.kanji.str}
{ 'zzz :=
  zzz empty$
    { #1 }
    { bst.pbibtex.version #0 =
      bst.pbibtex.version #2 = or
       { zzz is.kanji.str$ }
       { zzz check.kanji.str.sub }
      if$
    }
  if$
}

%%% booktitle の整形。
FUNCTION {format.btitle}
{ booktitle empty$
    { "" }
    { is.kanji.entry
    { bst.btitle.pre.jp booktitle * bst.btitle.post.jp * }
    { bst.btitle.pre booktitle * bst.btitle.post * }
      if$
    }
  if$
}

%%% 雑誌名の略語．
%
% 照合のために，雑誌名を小文字にし，記号を除く（「-」は空白，「&」は and にする）．
STRINGS { journal.rest journal.key journal.char journal.abbrev }
FUNCTION {set.journal.key}
{ 'journal.rest :=
  "" 'journal.key :=
  { journal.rest empty$ not }
    { journal.rest #1 #1 substring$ 'journal.char :=
      journal.rest #2 global.max$ substring$ 'journal.rest :=
      journal.char "-" =
    { " " 'journal.char := }
    'skip$
      if$
      journal.char "&" =
    { "and" 'journal.char := }
    'skip$
      if$
      journal.char "{" = journal.char "}" = or journal.char "\" = or
      journal.char "," = or journal.char ":" = or
      journal.char "(" = or journal.char ")" = or
      journal.char " " = journal.key #-1 #1 substring$ " " = and or
    'skip$
    { journal.key journal.char * 'journal.key := }
      if$
    }
  while$
  journal.key "l" change.case$ 'journal.key :=
}

% <雑誌名> <略語> abbrev
FUNCTION {abbrev}
{ 'ss :=
  journal.key =
    { ss 'journal.abbrev := }
    'skip$
  if$
}

% 雑誌を追加するときは，同じ形の行を加える．雑誌名は，小文字で，記号を除いて書く
% （「-」は空白，「&」は and にする）．
%
% 略語は，IEEEtran に付属の IEEEabrv.bib (ver. 1.14) に合わせ，その後に創刊された雑誌など
% を加えた．
FUNCTION {abbrev.journal}
{ bst.abbrev.journal #0 = journal is.kanji.str$ or
    { journal }
    { journal 'journal.abbrev :=
      journal set.journal.key
      "ieee aerospace and electronics systems magazine" "IEEE Aerosp. Electron. Syst. Mag." abbrev
      "ieee annals of the history of computing" "IEEE Ann. Hist. Comput." abbrev
      "ieee antennas and propagation magazine" "IEEE Antennas Propag. Mag." abbrev
      "ieee antennas and wireless propagation letters" "IEEE Antennas Wireless Propag. Lett." abbrev
      "ieee assp magazine" "IEEE ASSP Mag." abbrev
      "ieee circuits and devices magazine" "IEEE Circuits Devices Mag." abbrev
      "ieee circuits and systems magazine" "IEEE Circuits Syst. Mag." abbrev
      "ieee communications letters" "IEEE Commun. Lett." abbrev
      "ieee communications magazine" "IEEE Commun. Mag." abbrev
      "ieee communications surveys and tutorials" "IEEE Commun. Surveys Tuts." abbrev
      "ieee computational intelligence magazine" "IEEE Comput. Intell. Mag." abbrev
      "ieee computer architecture letters" "IEEE Comput. Archit. Lett." abbrev
      "ieee computer graphics and applications" "IEEE Comput. Graph. Appl." abbrev
      "ieee computing in science and engineering" "IEEE Comput. Sci. Eng." abbrev
      "ieee control systems" "IEEE Control Syst." abbrev
      "ieee control systems letters" "IEEE Control Syst. Lett." abbrev
      "ieee control systems magazine" "IEEE Control Syst. Mag." abbrev
      "ieee design and test" "IEEE Des. Test" abbrev
      "ieee design and test of computers" "IEEE Des. Test. Comput." abbrev
      "ieee electrical insulation magazine" "IEEE Electr. Insul. Mag." abbrev
      "ieee electrification magazine" "IEEE Electrific. Mag." abbrev
      "ieee electromagnetic compatibility magazine" "IEEE Electromagn. Compat." abbrev
      "ieee electron device letters" "IEEE Electron Device Lett." abbrev
      "ieee electrotechnology review" "IEEE ElectroTechnol. Rev." abbrev
      "ieee embedded systems letters" "IEEE Embedded Syst. Lett." abbrev
      "ieee engineering in medicine and biology magazine" "IEEE Eng. Med. Biol. Mag." abbrev
      "ieee engineering management review" "IEEE Eng. Manag. Rev." abbrev
      "ieee geoscience and remote sensing letters" "IEEE Geosci. Remote Sens. Lett." abbrev
      "ieee geoscience and remote sensing magazine" "IEEE Geosci. Remote Sens. Mag." abbrev
      "ieee industrial electronics magazine" "IEEE Ind. Electron. Mag." abbrev
      "ieee industry applications magazine" "IEEE Ind. Appl. Mag." abbrev
      "ieee instrumentation and measurement magazine" "IEEE Instrum. Meas. Mag." abbrev
      "ieee intelligent systems" "IEEE Intell. Syst." abbrev
      "ieee intelligent transportation systems magazine" "IEEE Intell. Transp. Syst. Mag." abbrev
      "ieee internet computing" "IEEE Internet Comput." abbrev
      "ieee internet of things journal" "IEEE Internet Things J." abbrev
      "ieee it professional" "IEEE IT Prof." abbrev
      "ieee journal of biomedical and health informatics" "IEEE J. Biomed. Health Inform." abbrev
      "ieee journal of emerging and selected topics in industrial electronics"
        "IEEE J. Emerg. Sel. Topics Ind. Electron." abbrev
      "ieee journal of emerging and selected topics in power electronics"
        "IEEE J. Emerg. Sel. Topics Power Electron." abbrev
      "ieee journal of oceanic engineering" "IEEE J. Ocean. Eng." abbrev
      "ieee journal of optical communications and networking" "IEEE J. Opt. Commun. Netw." abbrev
      "ieee journal of photovoltaics" "IEEE J. Photovolt." abbrev
      "ieee journal of product safety engineering" "IEEE J. Product Safety Eng." abbrev
      "ieee journal of quantum electronics" "IEEE J. Quantum Electron." abbrev
      "ieee journal of radio frequency identification" "IEEE J. Radio Freq. Identif." abbrev
      "ieee journal of robotics and automation" "IEEE J. Robot. Autom." abbrev
      "ieee journal of selected topics in applied earth observations and remote sensing"
        "IEEE J. Sel. Topics Appl. Earth Observ. Remote Sens." abbrev
      "ieee journal of selected topics in quantum electronics" "IEEE J. Sel. Topics Quantum Electron." abbrev
      "ieee journal of selected topics in signal processing" "IEEE J. Sel. Topics Signal Process." abbrev
      "ieee journal of solid state circuits" "IEEE J. Solid-State Circuits" abbrev
      "ieee journal of the electron devices society" "IEEE J. Electron Devices Soc." abbrev
      "ieee journal of translational engineering in health and medicine" "IEEE J. Transl. Eng. Health Med." abbrev
      "ieee journal on emerging and selected topics in circuits and systems"
        "IEEE J. Emerg. Sel. Topics Circuits Syst." abbrev
      "ieee journal on exploratory solid state computational devices and circuits"
        "IEEE J. Explor. Solid-State Computat. Devices Circuits" abbrev
      "ieee journal on multiscale and multiphysics computational techniques"
        "IEEE J. Multiscale and Multiphys. Comput. Techn." abbrev
      "ieee journal on selected areas in communications" "IEEE J. Sel. Areas Commun." abbrev
      "ieee journal on selected areas in information theory" "IEEE J. Sel. Areas Inf. Theory" abbrev
      "ieee journal on technology in computer aided design" "IEEE J. Technol. Comput. Aided Design" abbrev
      "ieee magnetics letters" "IEEE Magn. Lett." abbrev
      "ieee microwave and guided wave letters" "IEEE Microw. Guided Wave Lett." abbrev
      "ieee microwave and wireless components letters" "IEEE Microw. Wireless Compon. Lett." abbrev
      "ieee microwave and wireless technology letters" "IEEE Microw. Wireless Technol. Lett." abbrev
      "ieee microwave magazine" "IEEE Microw. Mag." abbrev
      "ieee nanotechnology magazine" "IEEE Nanotechnol. Mag." abbrev
      "ieee network" "IEEE Netw." abbrev
      "ieee networking letters" "IEEE Netw. Lett." abbrev
      "ieee open access journal of power and energy" "IEEE Open Access J. Power Energy" abbrev
      "ieee open journal of antennas and propagation" "IEEE Open J. Antennas Propag." abbrev
      "ieee open journal of circuits and systems" "IEEE Open J. Circuits Syst." abbrev
      "ieee open journal of control systems" "IEEE Open J. Control Syst." abbrev
      "ieee open journal of intelligent transportation systems" "IEEE Open J. Intell. Transp. Syst." abbrev
      "ieee open journal of power electronics" "IEEE Open J. Power Electron." abbrev
      "ieee open journal of signal processing" "IEEE Open J. Signal Process." abbrev
      "ieee open journal of the communications society" "IEEE Open J. Commun. Soc." abbrev
      "ieee open journal of the computer society" "IEEE Open J. Comput. Soc." abbrev
      "ieee open journal of the industrial electronics society" "IEEE Open J. Ind. Electron. Soc." abbrev
      "ieee open journal of vehicular technology" "IEEE Open J. Veh. Technol." abbrev
      "ieee pervasive computing" "IEEE Pervasive Comput." abbrev
      "ieee photonics journal" "IEEE Photon. J." abbrev
      "ieee photonics technology letters" "IEEE Photon. Technol. Lett." abbrev
      "ieee power and energy magazine" "IEEE Power Energy Mag." abbrev
      "ieee power and energy technology systems journal" "IEEE Power Energy Technol. Syst. J." abbrev
      "ieee power electronics letters" "IEEE Power Electron. Lett." abbrev
      "ieee power electronics magazine" "IEEE Power Electron. Mag." abbrev
      "ieee power engineering review" "IEEE Power Eng. Rev." abbrev
      "ieee reviews in biomedical engineering" "IEEE Rev. Biomed. Eng." abbrev
      "ieee robotics and automation letters" "IEEE Robot. Autom. Lett." abbrev
      "ieee robotics and automation magazine" "IEEE Robot. Autom. Mag." abbrev
      "ieee security and privacy" "IEEE Security Privacy" abbrev
      "ieee sensors journal" "IEEE Sensors J." abbrev
      "ieee sensors letters" "IEEE Sens. Lett." abbrev
      "ieee signal processing letters" "IEEE Signal Process. Lett." abbrev
      "ieee signal processing magazine" "IEEE Signal Process. Mag." abbrev
      "ieee software" "IEEE Softw." abbrev
      "ieee solid state circuits letters" "IEEE Solid-State Circuits Lett." abbrev
      "ieee solid state circuits magazine" "IEEE Solid-State Circuits Mag." abbrev
      "ieee spectrum" "IEEE Spectr." abbrev
      "ieee systems journal" "IEEE Syst. J." abbrev
      "ieee systems man and cybernetics magazine" "IEEE Syst., Man, Cybern. Mag." abbrev
      "ieee technology and society magazine" "IEEE Technol. Soc. Mag." abbrev
      "ieee transactions on acoustics speech and signal processing"
        "IEEE Trans. Acoust., Speech, Signal Process." abbrev
      "ieee transactions on advanced packaging" "IEEE Trans. Adv. Packag." abbrev
      "ieee transactions on aerospace and electronic systems" "IEEE Trans. Aerosp. Electron. Syst." abbrev
      "ieee transactions on affective computing" "IEEE Trans. Affect. Comput." abbrev
      "ieee transactions on antennas and propagation" "IEEE Trans. Antennas Propag." abbrev
      "ieee transactions on applied superconductivity" "IEEE Trans. Appl. Supercond." abbrev
      "ieee transactions on artificial intelligence" "IEEE Trans. Artif. Intell." abbrev
      "ieee transactions on audio speech and language processing"
        "IEEE Trans. Audio, Speech, Language Process." abbrev
      "ieee transactions on automatic control" "IEEE Trans. Autom. Control" abbrev
      "ieee transactions on automation science and engineering" "IEEE Trans. Autom. Sci. Eng." abbrev
      "ieee transactions on autonomous mental development" "IEEE Trans. Auton. Mental Develop." abbrev
      "ieee transactions on big data" "IEEE Trans. Big Data" abbrev
      "ieee transactions on biomedical circuits and systems" "IEEE Trans. Biomed. Circuits Syst." abbrev
      "ieee transactions on biomedical engineering" "IEEE Trans. Biomed. Eng." abbrev
      "ieee transactions on biometrics behavior and identity science"
        "IEEE Trans. Biom., Behav., Ident. Sci." abbrev
      "ieee transactions on broadcasting" "IEEE Trans. Broadcast." abbrev
      "ieee transactions on circuits and systems" "IEEE Trans. Circuits Syst." abbrev
      "ieee transactions on circuits and systems for artificial intelligence"
        "IEEE Trans. Circuits Syst. Artif. Intell." abbrev
      "ieee transactions on circuits and systems for video technology"
        "IEEE Trans. Circuits Syst. Video Technol." abbrev
      "ieee transactions on circuits and systems i fundamental theory and applications"
        "IEEE Trans. Circuits Syst. I, Fundam. Theory Appl." abbrev
      "ieee transactions on circuits and systems i regular papers"
        "IEEE Trans. Circuits Syst. I, Reg. Papers" abbrev
      "ieee transactions on circuits and systems ii analog and digital signal processing"
        "IEEE Trans. Circuits Syst. II, Analog Digit. Signal Process." abbrev
      "ieee transactions on circuits and systems ii express briefs"
        "IEEE Trans. Circuits Syst. II, Exp. Briefs" abbrev
      "ieee transactions on circuits and systems part i fundamental theory and applications"
        "IEEE Trans. Circuits Syst. I, Fundam. Theory Appl." abbrev
      "ieee transactions on circuits and systems part i regular papers"
        "IEEE Trans. Circuits Syst. I, Reg. Papers" abbrev
      "ieee transactions on circuits and systems part ii analog and digital signal processing"
        "IEEE Trans. Circuits Syst. II, Analog Digit. Signal Process." abbrev
      "ieee transactions on circuits and systems part ii express briefs"
        "IEEE Trans. Circuits Syst. II, Exp. Briefs" abbrev
      "ieee transactions on cloud computing" "IEEE Trans. Cloud Comput." abbrev
      "ieee transactions on cognitive and developmental systems" "IEEE Trans. Cogn. Develop. Syst." abbrev
      "ieee transactions on cognitive communications and networking" "IEEE Trans. Cogn. Commun. Netw." abbrev
      "ieee transactions on communications" "IEEE Trans. Commun." abbrev
      "ieee transactions on components and packaging technologies" "IEEE Trans. Compon. Packag. Technol." abbrev
      "ieee transactions on components and packaging technology" "IEEE Trans. Compon. Packag. Technol." abbrev
      "ieee transactions on components packaging and manufacturing technology"
        "IEEE Trans. Compon., Packag., Manuf. Technol." abbrev
      "ieee transactions on computational biology and bioinformatics" "IEEE Trans. Comput. Biol. Bioinf." abbrev
      "ieee transactions on computational imaging" "IEEE Trans. Comput. Imag." abbrev
      "ieee transactions on computational intelligence and ai in games"
        "IEEE Trans. Comput. Intell. AI in Games" abbrev
      "ieee transactions on computational social systems" "IEEE Trans. Comput. Social Syst." abbrev
      "ieee transactions on computer aided design of integrated circuits and systems"
        "IEEE Trans. Comput.-Aided Design Integr. Circuits Syst." abbrev
      "ieee transactions on computers" "IEEE Trans. Comput." abbrev
      "ieee transactions on consumer electronics" "IEEE Trans. Consum. Electron." abbrev
      "ieee transactions on control of network systems" "IEEE Trans. Control Netw. Syst." abbrev
      "ieee transactions on control systems technology" "IEEE Trans. Control Syst. Technol." abbrev
      "ieee transactions on cybernetics" "IEEE Trans. Cybern." abbrev
      "ieee transactions on dependable and secure computing" "IEEE Trans. Dependable Secure Comput." abbrev
      "ieee transactions on device and materials reliability" "IEEE Trans. Device Mater. Rel." abbrev
      "ieee transactions on dielectrics and electrical insulation" "IEEE Trans. Dielectr. Electr. Insul." abbrev
      "ieee transactions on education" "IEEE Trans. Educ." abbrev
      "ieee transactions on electrical insulation" "IEEE Trans. Electr. Insul." abbrev
      "ieee transactions on electromagnetic compatibility" "IEEE Trans. Electromagn. Compat." abbrev
      "ieee transactions on electron devices" "IEEE Trans. Electron Devices" abbrev
      "ieee transactions on electronics packaging manufacturing" "IEEE Trans. Electron. Packag. Manuf." abbrev
      "ieee transactions on emerging topics in computational intelligence"
        "IEEE Trans. Emerg. Topics Comput. Intell." abbrev
      "ieee transactions on emerging topics in computing" "IEEE Trans. Emerg. Topics Comput." abbrev
      "ieee transactions on energy conversion" "IEEE Trans. Energy Convers." abbrev
      "ieee transactions on energy markets policy and regulation"
        "IEEE Trans. Energy Markets, Policy, Regulat." abbrev
      "ieee transactions on engineering management" "IEEE Trans. Eng. Manag." abbrev
      "ieee transactions on evolutionary computation" "IEEE Trans. Evol. Comput." abbrev
      "ieee transactions on field robotics" "IEEE Trans. Field Robot." abbrev
      "ieee transactions on fuzzy systems" "IEEE Trans. Fuzzy Syst." abbrev
      "ieee transactions on games" "IEEE Trans. Games" abbrev
      "ieee transactions on geoscience and remote sensing" "IEEE Trans. Geosci. Remote Sens." abbrev
      "ieee transactions on green communications and networking" "IEEE Trans. Green Commun. Netw." abbrev
      "ieee transactions on haptics" "IEEE Trans. Haptics" abbrev
      "ieee transactions on image processing" "IEEE Trans. Image Process." abbrev
      "ieee transactions on industrial cyber physical systems" "IEEE Trans. Ind. Cyber-Phys. Syst." abbrev
      "ieee transactions on industrial electronics" "IEEE Trans. Ind. Electron." abbrev
      "ieee transactions on industrial informatics" "IEEE Trans. Ind. Informat." abbrev
      "ieee transactions on industry applications" "IEEE Trans. Ind. Appl." abbrev
      "ieee transactions on information forensics and security" "IEEE Trans. Inf. Forensics Security" abbrev
      "ieee transactions on information technology in biomedicine" "IEEE Trans. Inf. Technol. Biomed." abbrev
      "ieee transactions on information theory" "IEEE Trans. Inf. Theory" abbrev
      "ieee transactions on instrumentation and measurement" "IEEE Trans. Instrum. Meas." abbrev
      "ieee transactions on intelligent transportation systems" "IEEE Trans. Intell. Transp. Syst." abbrev
      "ieee transactions on intelligent vehicles" "IEEE Trans. Intell. Veh." abbrev
      "ieee transactions on knowledge and data engineering" "IEEE Trans. Knowl. Data Eng." abbrev
      "ieee transactions on learning technologies" "IEEE Trans. Learn. Technol." abbrev
      "ieee transactions on machine learning in communications and networking"
        "IEEE Trans. Mach. Learn. Commun. Netw." abbrev
      "ieee transactions on magnetics" "IEEE Trans. Magn." abbrev
      "ieee transactions on medical imaging" "IEEE Trans. Med. Imag." abbrev
      "ieee transactions on medical robotics and bionics" "IEEE Trans. Med. Robot. Bionics" abbrev
      "ieee transactions on microwave theory and techniques" "IEEE Trans. Microw. Theory Techn." abbrev
      "ieee transactions on mobile computing" "IEEE Trans. Mobile Comput." abbrev
      "ieee transactions on molecular biological and multi scale communications"
        "IEEE Trans. Mol. Biol. Multi-Scale Commun." abbrev
      "ieee transactions on multi scale computing systems" "IEEE Trans. Multi-Scale Comput. Syst." abbrev
      "ieee transactions on multimedia" "IEEE Trans. Multimedia" abbrev
      "ieee transactions on nanobioscience" "IEEE Trans. Nanobiosci." abbrev
      "ieee transactions on nanotechnology" "IEEE Trans. Nanotechnol." abbrev
      "ieee transactions on network and service management" "IEEE Trans. Netw. Service Manag." abbrev
      "ieee transactions on network science and engineering" "IEEE Trans. Netw. Sci. Eng." abbrev
      "ieee transactions on networking" "IEEE Trans. Netw." abbrev
      "ieee transactions on neural networks" "IEEE Trans. Neural Netw." abbrev
      "ieee transactions on neural networks and learning systems" "IEEE Trans. Neural Netw. Learn. Syst." abbrev
      "ieee transactions on neural systems and rehabilitation engineering"
        "IEEE Trans. Neural Syst. Rehabil. Eng." abbrev
      "ieee transactions on nuclear science" "IEEE Trans. Nucl. Sci." abbrev
      "ieee transactions on parallel and distributed systems" "IEEE Trans. Parallel Distrib. Syst." abbrev
      "ieee transactions on pattern analysis and machine intelligence"
        "IEEE Trans. Pattern Anal. Mach. Intell." abbrev
      "ieee transactions on plasma science" "IEEE Trans. Plasma Sci." abbrev
      "ieee transactions on power apparatus and systems" "IEEE Trans. Power App. Syst." abbrev
      "ieee transactions on power delivery" "IEEE Trans. Power Del." abbrev
      "ieee transactions on power electronics" "IEEE Trans. Power Electron." abbrev
      "ieee transactions on power systems" "IEEE Trans. Power Syst." abbrev
      "ieee transactions on professional communication" "IEEE Trans. Prof. Commun." abbrev
      "ieee transactions on quantum engineering" "IEEE Trans. Quantum Eng." abbrev
      "ieee transactions on radiation and plasma medical sciences" "IEEE Trans. Radiat. Plasma Med. Sci." abbrev
      "ieee transactions on rehabilitation engineering" "IEEE Trans. Rehabil. Eng." abbrev
      "ieee transactions on reliability" "IEEE Trans. Rel." abbrev
      "ieee transactions on robotics" "IEEE Trans. Robot." abbrev
      "ieee transactions on robotics and automation" "IEEE Trans. Robot. Autom." abbrev
      "ieee transactions on semiconductor manufacturing" "IEEE Trans. Semicond. Manuf." abbrev
      "ieee transactions on services computing" "IEEE Trans. Services Comput." abbrev
      "ieee transactions on signal and information processing over networks"
        "IEEE Trans. Signal Inf. Process. Netw." abbrev
      "ieee transactions on signal processing" "IEEE Trans. Signal Process." abbrev
      "ieee transactions on smart grid" "IEEE Trans. Smart Grid" abbrev
      "ieee transactions on software engineering" "IEEE Trans. Softw. Eng." abbrev
      "ieee transactions on speech and audio processing" "IEEE Trans. Speech Audio Process." abbrev
      "ieee transactions on sustainable computing" "IEEE Trans. Sustain. Comput." abbrev
      "ieee transactions on sustainable energy" "IEEE Trans. Sustain. Energy" abbrev
      "ieee transactions on systems man and cybernetics" "IEEE Trans. Syst., Man, Cybern." abbrev
      "ieee transactions on systems man and cybernetics part a systems and humans"
        "IEEE Trans. Syst., Man, Cybern. A, Syst., Humans" abbrev
      "ieee transactions on systems man and cybernetics part b cybernetics"
        "IEEE Trans. Syst., Man, Cybern. B, Cybern." abbrev
      "ieee transactions on systems man and cybernetics part c applications and reviews"
        "IEEE Trans. Syst., Man, Cybern. C, Appl. Rev." abbrev
      "ieee transactions on systems man and cybernetics systems" "IEEE Trans. Syst., Man, Cybern., Syst." abbrev
      "ieee transactions on technology and society" "IEEE Trans. Technol. Soc." abbrev
      "ieee transactions on terahertz science and technology" "IEEE Trans. THz Sci. Technol." abbrev
      "ieee transactions on transportation electrification" "IEEE Trans. Transport. Electrific." abbrev
      "ieee transactions on ultrasonics ferroelectrics and frequency control"
        "IEEE Trans. Ultrason., Ferroelectr., Freq. Control" abbrev
      "ieee transactions on vehicular technology" "IEEE Trans. Veh. Technol." abbrev
      "ieee transactions on very large scale integration vlsi systems"
        "IEEE Trans. Very Large Scale Integr. (VLSI) Syst." abbrev
      "ieee transactions on visualization and computer graphics" "IEEE Trans. Vis. Comput. Graphics" abbrev
      "ieee transactions on wireless communications" "IEEE Trans. Wireless Commun." abbrev
      "ieee vehicular technology magazine" "IEEE Veh. Technol. Mag." abbrev
      "ieee wireless communications" "IEEE Wireless Commun." abbrev
      "ieee wireless communications letters" "IEEE Wireless Commun. Lett." abbrev
      "ieee/acm transactions on audio speech and language processing"
        "IEEE/ACM Trans. Audio, Speech, Language Process." abbrev
      "ieee/acm transactions on computational biology and bioinformatics"
        "IEEE/ACM Trans. Comput. Biol. Bioinformatics" abbrev
      "ieee/acm transactions on networking" "IEEE/ACM Trans. Netw." abbrev
      "ieee/asme transactions on mechatronics" "IEEE/ASME Trans. Mechatronics" abbrev
      "ieee/caa journal of automatica sinica" "IEEE/CAA J. Autom. Sinica" abbrev
      "journal of lightwave technology" "J. Lightw. Technol." abbrev
      "journal of microelectromechanical systems" "J. Microelectromech. Syst." abbrev
      "proceedings of the ieee" "Proc. IEEE" abbrev
      journal.abbrev
    }
  if$
}

%%% journal の整形。
FUNCTION {format.journal}
{ journal empty$
    { "" }
    { is.kanji.entry
    { bst.journal.pre.jp abbrev.journal * bst.journal.post.jp * }
    { bst.journal.pre abbrev.journal * bst.journal.post * }
      if$
    }
  if$
}

%%% 以下、author, editor の処理

% 日本語 author 名のときに alphabet が含まれているかどうか判断する関数。含まれ
% ているなら alphabet.in.author に 1 を代入、含まれていないなら 0 を代入。これ
% は Alphabet + 片仮名の外国人名を処理するためのもの。
FUNCTION {set.alphabet.in.author}
{ name.num "{ff}" format.name$ 't :=
  #0 'alphabet.in.author :=
  "" t =
    % first name がないときは 0。
    { #0 'alphabet.in.author := }
    { 
      % 記号除去
      t purify$ 't :=
      % 一文字目だけ取り出す。
      t #1 text.prefix$ 't :=
      % 日本語か alphabet か？
      t is.kanji.str$
    { #0 'alphabet.in.author :=
    }
    { #1 'alphabet.in.author :=
    }
      if$
    }
  if$
}

%%% 文字の数を判断する関数 (日本語用)。
% 日本語の場合 1 文字が 2 文字と判断されることに注意。
FUNCTION {count.number.of.letters}
{ 'sss :=
  bst.pbibtex.version #2 =
     % pbibtex のケース    
     { sss text.length$ #2 =
        % 一文字のケースでは "1" を返す。
        { "1" }
        % 一文字以外のケースでは "0" を返す。
        { "0" }
       if$
     }
     % upbibtex のケース    
     { sss text.length$ #3 =
        % 一文字のケースでは "1" を返す。
        { "1" }
        % 一文字以外のケースでは "0" を返す。
        { "0" }
       if$
     }
   if$
}

%%% name を処理する関数
%
% format.names は authorフィールドの中身などを引数にとる。
%
% 変数
% nameptr: これは著者番号（何番目の著者かを表す）
% numnames: これは著者数
% namesleft: これはまだ処理されていない著者の数
% numtrunc: これには bst.max.author.num.display の値を入れる
% 
FUNCTION {format.names}
{ 's :=

  % nameptr に 1（初期値） を代入
  #1 'nameptr :=
  % numnames に著者数を代入
  s num.names$ 'numnames :=
  numnames 'namesleft :=

  numnames bst.max.author.num >
    % If numnames > bst.max.author.num
    { bst.max.author.num.display 'numtrunc := }
    { #0 'numtrunc := }
  if$

  % namesleft > 0 なら繰り返し (while) --- 繰り返し開始
  { namesleft #0 > }

  { 
    % Block A starts
    s check.kanji.str
      % A-1: 日本語含むケースの処理
      { nameptr 'name.num :=        % name.num は次の行の set.alphabet.in.author で利用。
        s set.alphabet.in.author 
        alphabet.in.author #0 =
          % A-1-1: first nameが日本語のケース（日本人名ということ）
          { bst.sei.mei.order #0 =
              % 姓名が普通の順番（名 → 姓）のケース
              { s nameptr "{ff}" format.name$ 'ss := }
              % 普通と逆順（姓 → 名）のケース
              { s nameptr "{ll}" format.name$ 'ss := }
            if$

            ss 't :=
          }
          % A-1-2: first name が alphabet のケース (つまり、カタカナの外国人名)
          { s nameptr "{ll}" format.name$ #1 text.prefix$ is.kanji.str$ not
            % last name も alphabet なら，英語文献と同じ形式にする
            { bst.first.name.initial #0 =
                { s nameptr "{ff~}{vv~}{ll}{, jj}" format.name$ 't := }
                { s nameptr "{f.~}{vv~}{ll}{, jj}" format.name$ 't := }
              if$
            }
            { nameptr #1 =
            % A-1-2-1: first author のケース (last name - first name の order)
            { bst.author.name #0 =
              bst.author.name #1 = or
                % Last name - first name
                { s nameptr "{ll}" format.name$ 'ss :=
                  s nameptr "{ff}" format.name$ 'tt :=
                  ss bst.touten.jp * tt * 't := }
                % First name - Last name
                { s nameptr "{ff~}{ll}" format.name$ 't := }
              if$
            }
            % A-1-2-2: first author 以外のケース (first name - last name の order)
            { bst.author.name #0 =
              bst.author.name #2 = or
                % First name - Last name
                { s nameptr "{ff~}{ll}" format.name$ 't := }
                % Last name - First name
                { s nameptr "{ll}" format.name$ 'ss :=
                  s nameptr "{ff}" format.name$ 'tt :=
                  ss bst.touten.jp * tt * 't := }
              if$
            }
          if$
            }
          if$
          }
        if$
      }
      % A-2: author に日本語含まないケースの処理
      { nameptr #1 =
        % A-2-1: 一番目の author
        { bst.author.name #0 =
          bst.author.name #1 = or
            { bst.first.name.initial #0 = 
              { s nameptr "{vv~}{ll}{, ff}{, jj}" format.name$ 't := }
              { s nameptr "{vv~}{ll}{, f.}{, jj}" format.name$ 't := }
              if$
            }
            { bst.first.name.initial #0 = 
              { s nameptr "{ff~}{vv~}{ll}{, jj}" format.name$ 't := }
              { s nameptr "{f.~}{vv~}{ll}{, jj}" format.name$ 't := }
              if$
            }
          if$
        }
        % A-2-2: 二番目以降の author
        { bst.author.name #0 =
          bst.author.name #2 = or
            { bst.first.name.initial #0 = 
              { s nameptr "{ff~}{vv~}{ll}{, jj}" format.name$ 't := }
              { s nameptr "{f.~}{vv~}{ll}{, jj}" format.name$ 't := }
            if$
            }
            { bst.first.name.initial #0 = 
              { s nameptr "{vv~}{ll}{, ff}{, jj}" format.name$ 't := }
              { s nameptr "{vv~}{ll}{, f.}{, jj}" format.name$ 't := }
            if$
            }
          if$
        }
      if$
      }
    if$
    % Block A ends

    % Block B starts
    nameptr #1 >

      % B-1: 二番目以降の author のケースでの処理
      {

    nameptr #1 - numtrunc =
          % If nameptr - 1 = numtrunc
      { #1 'namesleft := 
        "others" 't := }
      'skip$
    if$

        namesleft #1 >

          % B-1-1: 最後の著者じゃないケース
          { s check.kanji.str
              { bst.and.jp  * t * }
              { ", " * t * }
            if$
          }

          % B-1-2: 最後の著者のケース
          { t "others" =

              % B-1-2-1: 最後の著者 = others のケース
              { s check.kanji.str
                  { bst.and.others.jp * }
                  { bst.and.others * }
                if$
              }

              % B-1-2-2: 最後の著者が others ではないケース
              { s check.kanji.str
                  { bst.and.jp * t * }
                  { numnames #2 =
                      % author が二人のケース
                      { bst.and * t * }
                      % author が3人以上のケース
                      { bst.ands * t * }
                    if$
                  }
                 if$
              }
            if$
          }
        if$
      }

      % B-2: 一番目の author なら何もなし。
      't
    if$
    nameptr #1 + 'nameptr :=        % nameptr を 1 増やす。
    namesleft #1 - 'namesleft :=        % nameslest を 1 減らす。
  }
  while$  % 繰り返し終わり
}

% remove successive periods (commas) from author
FUNCTION {remove.ss.period.auth}
{ 'tempc :=
  tempc format.names 'tempa :=
  % For debug
  iscie.debug #0 = not % for debug
     { "tempa = \texttt{" tempa * "}\\" * write$ }
     'skip$
  if$

  tempc check.kanji.str
    { bst.author.pre.jp tempa * 'tempa := }
    { bst.author.pre tempa * 'tempa := }
  if$

  tempc check.kanji.str
    { bst.author.post.jp 'tempb := }
    { bst.author.post 'tempb := }
  if$

  tempb #1 #1 substring$ "}" =
    % bst.author.post(.jp) の1文字目が"}"なら、何もしない。
    { tempa tempb * }
    % そうじゃないなら、tempa の最後の一文字と tempb の最初の一文字を比較
    { tempa #-1 #1 substring$ tempb #1 #1 substring$ =
    % 等しければ「tempa + tempb の最初の一文字を除いた文字列」
    { tempa tempb #2 global.max$ substring$ * }
    % 等しくなれば「tempa + tempb」
    { tempa tempb * }
      if$
    }
  if$
}

%%% author の整形
FUNCTION {format.authors}
{ author empty$
    { "" }
    { author remove.ss.period.auth }
  if$
}

%%% 英語文献の編者を表す文字列 (人数に応じて変える)
FUNCTION {editor.mark}
{ editor num.names$ #1 >
    { bst.editors }
    { bst.editor }
  if$
}

%%% editor の整形
FUNCTION {format.editors}
{ editor empty$
    { "" }
    % 「名前 (Eds.): 」「名前 (編): 」の順に付ける．
    { editor check.kanji.str
    { bst.author.pre.jp editor format.names *
      bst.kakko.jp * bst.editor.jp * bst.kokka.jp * bst.author.post.jp * }
    { bst.author.pre editor format.names *
      " (" * editor.mark * ")" * bst.author.post * }
      if$
    }
  if$
}

%%% format.in.ed.booktitle 用
FUNCTION {format.editors.x}
{ editor empty$
    { "" }
    { is.kanji.entry
    { bst.kakko.jp editor format.names *
      bst.kakko.jp * bst.editor.jp * bst.kokka.jp * bst.kokka.jp * }
    { " (" editor format.names * ", " * editor.mark * ")" * }
      if$
    }
  if$
}

%%% 題名の最後のピリオド（句点）を除去する関数．後に「;」などが付くため．
FUNCTION {remove.title.period}
{ 's :=
  s #-1 #1 substring$ "." =
  s #-1 #2 substring$ ".." = not and
    { s #-2 global.max$ substring$ }
    { s #-1 #3 substring$ "。" =
      s #-1 #3 substring$ "．" = or
        { s #-4 global.max$ substring$ }    % UTF-8 の句読点は3バイト
        { s }
      if$
    }
  if$
}

%%% 「?.」、「?,」のようなケースで、period、comma を除去する関数
FUNCTION {remove.irrelevant.period.comma}
{ 's :=
  s empty$
    { "" }
    % 後ろから3文字とって比較
    { s #-1 #3 substring$ "?,'" =
      s #-1 #3 substring$ "?.'" = or
    % 後ろから3文字を除いたものに "'" を付ける．
    { s #-3 global.max$ substring$ "'" * }
    { s #-1 #4 substring$ "?,''" =
      s #-1 #4 substring$ "?.''" = or
        { s #-4 global.max$ substring$ "''" * }
        { s #-1 #2 substring$ "?," =
          s #-1 #2 substring$ "?." = or
        { s #-2 global.max$ substring$ "" * }
        { s #-1 #3 substring$ "?,~" =
          s #-1 #3 substring$ "?.~" = or
            { s #-4 global.max$ substring$ "?~" * }
            { s #-1 #3 substring$ "?, " =
              s #-1 #3 substring$ "?. " = or
            { s #-4 global.max$ substring$ "? " * }
            's
              if$
            }
          if$
        }
          if$
        }
      if$
    }
      if$
    }
  if$
}

%%% 最後についている「, 」、「，」、「、」、「．」、「．」を除去する関数 (邦訳書用)
FUNCTION {remove.irrelevant.kutoten}
{ 's :=
  s #-1 #2 substring$ ", " =
    { s #-3 global.max$ substring$ 's := }
    'skip$
  if$
  s empty$
    { "" }
    { bst.pbibtex.version #2 =
    { s #-1 #1 substring$ "、" =
      s #-1 #1 substring$ "，" = or
      s #-1 #1 substring$ "。" = or
      s #-1 #1 substring$ "．" = or
        { s #-2 global.max$ substring$ "" * }
        { s }
      if$
    }
    { s #-1 #3 substring$ "、" =
      s #-1 #3 substring$ "，" = or
      s #-1 #3 substring$ "。" = or
      s #-1 #3 substring$ "．" = or
         { s #-4 global.max$ substring$ "" * }    % UTF-8 の句読点は3バイト
        { s }
      if$
    }
      if$
    }
  if$
}

%%% 最初に「，，」、「、、」、「，、」、「、，」等が付いていたら一個目を除去した
%%% 文字列を返す。
FUNCTION {remove.irrelevant.pre.kutoten}
{ 's :=
  s empty$
    { "" }
    { bst.pbibtex.version #2 =
    { s #1 #4 substring$ "、、" =
      s #1 #4 substring$ "，，" = or
      s #1 #4 substring$ "，、" = or
      s #1 #4 substring$ "、，" = or
        { s #3 global.max$ substring$ }
        { s }
      if$
    }
    { s #1 #6 substring$ "、、" =
      s #1 #6 substring$ "，，" = or
      s #1 #6 substring$ "，、" = or
      s #1 #6 substring$ "、，" = or
        { s #6 global.max$ substring$ }
        { s }
      if$
    }
      if$
    }
  if$
}

%%% title の整形
FUNCTION {format.title.sub}
{ bst.title.lower.case #0 =
     { bst.title.pre title remove.title.period * bst.title.post * }
     { bst.title.pre title remove.title.period "t" change.case$ * bst.title.post * }
  if$
}

FUNCTION {format.title}
{ title empty$
  bst.hide.title #0 = not or
    { "" }
    { is.kanji.entry
      { bst.title.pre.jp title remove.title.period * bst.title.post.jp * }
      { format.title.sub remove.irrelevant.period.comma }
     if$
    }
  if$
}

%%% book の title の整形。
FUNCTION {format.book}
{ title empty$
    { "" }
    { is.kanji.entry
    { bst.book.pre.jp title remove.title.period * bst.book.post.jp * }
    { bst.book.pre
      % 「Proc. of ... Conf.」のような略語のピリオドは残す．
      type$ "proceedings" =
        { title }
        { title remove.title.period }
      if$
      * bst.book.post * }
      if$
    }
  if$
}

%%% jtitle の整形
FUNCTION {format.jtitle}
{ jtitle empty$
    { "" }
    { bst.book.pre.jp jtitle * bst.book.post.jp * }
  if$
}

% - を -- にする関数 (pages 用)
FUNCTION {n.dashify}
{ 't :=
  ""
  %% while$ の条件 (t が empty でないなら実行)
  { t empty$ not }
  %% 処理
  { t #1 #1 substring$ "-" =
      { t #1 #2 substring$ "--" = not
      { bst.dashify.off
          { "-" * }
          { "--" * }
        if$
        t #2 global.max$ substring$ 't :=
      }
      { { t #1 #1 substring$ "-" = }
        { "-" *
          t #2 global.max$ substring$ 't :=
        }
        while$
      }
    if$
      }
      { t #1 #1 substring$ is.kanji.str$
    { t #1 #2 substring$ *
      t #3 global.max$ substring$ 't :=
    }
     { t #1 #1 substring$ *
      t #2 global.max$ substring$ 't :=
    }
    if$
      }
    if$
  }
  while$
}

%%% year の処理
FUNCTION {format.year}
{ year empty$
    { "there's no year in " cite$ * warning$
      "" }
    { is.kanji.entry
    { bst.year.pre.jp year * extra.label * bst.year.post.jp * }
    { bst.year.pre year * extra.label * bst.year.post * }
      if$
    }
  if$
}

%%% book の page の処理
% FUNCTION {format.book.pages}  % jecon.bst では日本語と英語で区別していた
% { pages empty$
%     { "" }
%     { is.kanji.entry
%     { bst.page.pre.jp pages * bst.page.post.jp * }
%     { bst.pages.pre pages * bst.pages.post * }
%       if$
%     }
%   if$
% }
%%% 10文字以下なら前に tie を付ける．その前の文字列 (bst.pages.pre など) との連結も行う．
FUNCTION {tie.or.space.connect}
{ duplicate$ text.length$ #11 <
    { "~" }
    { " " }
  if$
  swap$ * *
}

FUNCTION {either.or.check}
{ empty$
    'pop$
    { "can't use both " swap$ * " fields in " * cite$ * warning$ }
  if$
}

%%% book の volume の整形
FUNCTION {format.bvolume}
{ volume empty$
    { "" }
    { is.kanji.entry
    { bst.volume.pre.jp volume * bst.volume.post.jp * }
    { bst.volume.pre volume * bst.volume.post * }
      if$
      series empty$
    'skip$
    %% series もあるとき
    { is.kanji.entry
       { bst.series.pre.jp * series * bst.series.post.jp * }
       { " of " * series * bst.series.post * }
      if$
    }
      if$
    }
  if$
}

%%% series の出力
FUNCTION {output.series}
{ series empty$
    { "" }
    { is.kanji.entry
    { bst.series.pre.jp series * bst.series.post.jp * }
    { bst.series.pre series * bst.series.post * }
      if$
    }
 if$
}

%%% number と series を出力
FUNCTION {format.number.series}
{ volume empty$
    { number empty$
      bst.hide.number #0 = not or
    % number is empty
    { series empty$
        { "" }
        % series is not empty.
        { output.series }
      if$
    }
    % number is not empty$
    { series empty$
        { is.kanji.entry
        { bst.number.pre.jp number * bst.number.post.jp * }
        { bst.number.pre number * bst.number.post * }
          if$
        }
        % series is not empty.  日本語と英語で順序逆にする。
        { is.kanji.entry
        { bst.series.pre.jp series * bst.series.post.jp *
          bst.number.pre.jp * number * bst.number.post.jp * }
        { bst.series.pre series * bst.series.post *
          bst.number.pre * number * bst.number.post * }
          if$
        }
      if$
    }
      if$
    }
    { "" }
  if$
}

%%% 数字かどうか判断する
FUNCTION {is.num}
{ chr.to.int$
  duplicate$ "0" chr.to.int$ < not
  swap$ "9" chr.to.int$ > not and
}

FUNCTION {extract.num}
{ duplicate$ 't :=
  "" 's :=
  { t empty$ not }
  { t #1 #1 substring$
    t #2 global.max$ substring$ 't :=
    duplicate$ is.num
      { s swap$ * 's := }
      { pop$ "" 't := }
    if$
  }
  while$
  s empty$
    'skip$
    { pop$ s }
  if$
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%    edition 処理用のプログラム

% 英語の edition は全て 1st, 2nd, 3rd, 4th etc. に変換する。
FUNCTION {eng.ord}
{ duplicate$ "1" swap$ *
  #-2 #1 substring$ "1" =
     { bst.th * }
     { duplicate$ #-1 #1 substring$
       duplicate$ "1" =
     { pop$ bst.st * }
     { duplicate$ "2" =
         { pop$ bst.nd * }
         { "3" =
         { bst.rd * }
         { bst.th * }
           if$
         }
       if$
      }
       if$
     }
   if$
}

% edition が「3」「3rd」「3rd ed.」「3rd edition」のような単純な数字か判断する．
% 「2nd revised」のように他の情報があるときは 0 を返す．
FUNCTION {edition.is.simple}
{ edition extract.num text.length$ 'len :=
  edition "l" change.case$ len #1 + global.max$ substring$ 't :=
  t #1 #2 substring$ 'tt :=
  tt "st" = tt "nd" = or tt "rd" = or tt "th" = or
    { t #3 global.max$ substring$ 't := }
    'skip$
  if$
  t "" = t " ed" = or t " ed." = or t " edition" = or
}

% edition entry の first, second 等を 1st, 2nd に変換する (from jfm.bst)。
FUNCTION {convert.edition}
{ edition.is.simple
    { edition extract.num "l" change.case$ 's := }
    { edition "l" change.case$ 's := }
  if$
  s "first" = s "1" = or
    { bst.first }
    { s "second" = s "2" = or
    { bst.second }
    { s "third" = s "3" = or
        { bst.third }
        { s "fourth" = s "4" = or
        { bst.fourth }
        { s "fifth" = s "5" = or
            { bst.fifth }
            { s #1 #1 substring$ is.num edition.is.simple and
            { s eng.ord }
            { edition }
              if$
            }
          if$
        }
          if$
        }
      if$
    }
      if$
    }
  if$
}

% jan -> January というような変換
FUNCTION {convert.month}
{ 't :=
  t "l" change.case$ 'tt := 
  tt "jan" =
    { "January" }
    { tt "feb" =
    { "February" }
    { tt "mar" =
        { "March" }
        { tt "apr" =
        { "April" }
        { tt "may" =
            { "May" }
            { tt "jun" =
            { "Jun" }
            { tt "jul" =
                { "July" }
                { tt "aug" =
                { "August" }
                { tt "sep" =
                    { "September" }
                    { tt "oct" =
                    { "October" }
                    { tt "nov" =
                        { "November" }
                        { tt "dec" =
                        { "December" }
                        't
                        if$
                        }
                    if$
                    }
                    if$
                    }
                if$
                }
                if$
                }
            if$
            }
            if$
            }
        if$
        }
        if$
        }
    if$
    }
    if$
    }
  if$
}

% 日本語文献の場合には英語の月を数字に変換する。
FUNCTION {convert.month.kanji}
{ 't := 
  t "January" =
    { "1" }
    { t "February" =
    { "2" }
    { t "March" =
        { "3" }
        { t "April" =
        { "4" }
        { t "May" =
            { "5" }
            { t "June" =
            { "6" }
            { t "July" =
                { "7" }
                { t "August" =
                { "8" }
                { t "September" =
                    { "9" }
                    { t "October" =
                    { "10" }
                    { t "November" =
                        { "11" }
                        { t "December" =
                        { "12" }
                        't
                        if$
                        }
                    if$
                    }
                    if$
                    }
                if$
                }
                if$
                }
            if$
            }
            if$
            }
        if$
        }
        if$
        }
    if$
    }
    if$
    }
  if$
}

%%% edition の整形
FUNCTION {format.edition}
{ edition empty$
    { "" }
    { is.kanji.entry
    { edition #1 #1 substring$ is.num
        { bst.edition.pre.jp edition extract.num * bst.edition.post.jp * }
        % 「改訂版」のように数字で始まらないときはそのまま表示する．
        { bst.touten.jp edition * }
      if$
    }
    { convert.edition 'tempa :=
      tempa "l" change.case$ #-1 #7 substring$ "edition" =
      tempa "l" change.case$ #-1 #3 substring$ "ed." = or
        { bst.edition.pre tempa * }
        { bst.edition.pre tempa "l" change.case$ * bst.edition.post * }
      if$
    }
      if$
    }
  if$
}

%%% month の整形。
FUNCTION {format.month}
{ month empty$
  % bst.hide.month が非ゼロなら month は出力せず
  bst.hide.month #0 = not or
    { "" }
    { is.kanji.entry
    { bst.month.pre.jp month convert.month convert.month.kanji * bst.month.post.jp * }
    { bst.month.pre month convert.month * bst.month.post * }
      if$
    }
  if$
}

%%% year と month を一緒に処理するためのもの。
FUNCTION {format.date}
{ is.kanji.entry
   %% 日本語文献 -> 年 - 月
   { format.year format.month * }
   %% 英語 -> 月 - 年
   { format.month format.year * }
  if$
}

%%% 複数のページが指定されているかチェック (1-100等のように)．
FUNCTION { multi.page.check }
{ 't :=
  #0 'multiresult :=
    { multiresult not
      t empty$ not
      and
    }
    { t #1 #1 substring$
      duplicate$ "-" =
      swap$ duplicate$ "," =
      swap$ "+" =
      or or
    { #1 'multiresult := }
    { t #2 global.max$ substring$ 't := }
      if$
    }
  while$
  multiresult
}

%%% pages の整形。
% FUNCTION {format.pages}  % jecon.bst では日本語と英語で区別していた
% { pages empty$
%     { "" }
%     { is.kanji.entry
%     { pages multi.page.check
%       { bst.page.pre.jp pages n.dashify * bst.page.post.jp * }
%       { bst.page.pre.jp pages * bst.page.post.jp * }
%      if$
%     }
%     { pages multi.page.check
%       { bst.pages.pre pages n.dashify tie.or.space.connect * bst.pages.post }
%       { bst.page.pre pages tie.or.space.connect * bst.page.post }
%      if$
%     }
%        if$
%    }
%  if$
% }
FUNCTION {format.pages}
{ pages empty$
    { "" }
    { pages multi.page.check
        { bst.pages.pre pages n.dashify tie.or.space.connect bst.pages.post * }
        { pages #1 #1 substring$ is.num
            { bst.page.pre pages tie.or.space.connect bst.page.post * }
            % e38864 のような論文番号には p. を付けない．
            { ", " pages * }
          if$
        }
      if$
    }
  if$
}

%%% book の page の処理
FUNCTION {format.book.pages}
{ format.pages
}

%%% number を整形
FUNCTION {format.number}
{ number empty$
  % bst.hide.number が非ゼロなら number は出力せず
  bst.hide.number #0 = not or
    { "" }
    { is.kanji.entry
    { bst.number.pre.jp number * bst.number.post.jp * }
    { bst.number.pre number * bst.number.post * }
      if$
    }
  if$
}

%%% volume を整形
FUNCTION {format.volume}
{ volume empty$
    'skip$
    { is.kanji.entry
    { bst.volume.pre.jp volume * bst.volume.post.jp * }
    { bst.volume.pre volume * bst.volume.post * }
      if$
      bst.year.position #3 =
    { format.year * }
    'skip$
      if$
    }
  if$
}

%%% number、page を出力
FUNCTION {format.number.pages}
{ number empty$
    { format.pages }
    { format.number format.pages * }
  if$
}

%%% volume、page を出力
FUNCTION {format.volume.pages}
{ volume empty$
    { format.pages }
    { format.volume format.pages * }
  if$
}

%%% volume、number、page を出力
FUNCTION {format.volume.number.pages}
{ volume empty$
    { number empty$
    { format.pages }
    { format.number format.pages * }
      if$
    }
    { number empty$
    { format.volume format.pages * }
    { format.volume format.number * format.pages * }
      if$
    }
  if$
}

% volume, number, page を一緒に処理する関数。
FUNCTION {format.vol.num.pages}
{ volume empty$
    %% volume is empty.
    { number empty$
    %% number is empty.
    { pages empty$
        % この場合は warning を出す。
        { "there is no volume, number, and pages in " cite$ * warning$ "" } 
        { "" format.pages * }
     if$
    }
    %% number is not empty.
    % この場合は warning を出す。
    { "there's a number but no volume in " cite$ * warning$
      format.number.pages }
     if$
    }
    %% volume is not empty.
    { number empty$
    %% number is empty.
    { format.volume.pages }
    %% number is not empty.
    { format.volume.number.pages }
     if$
    }
  if$
}

%%% chapter の整形。
FUNCTION {format.chapter}
{ chapter empty$
    { "" }
    { type empty$ type$ "techreport" = or    % techreport の type は報告書の種別
    % { is.kanji.entry  % jecon.bst では日本語と英語で区別していた
    %     { bst.chapter.pre.jp chapter * bst.chapter.post.jp * }
    %     { bst.chapter.pre chapter tie.or.space.connect * bst.chapter.post }
    %   if$
    % }
    { bst.chapter.pre chapter tie.or.space.connect bst.chapter.post * }
    { is.kanji.entry
        { bst.touten.jp * type " " * chapter * }
        { ", " * type " " * chapter * }
      if$
    }
      if$
    }
  if$
}

%%% chapter, pages を一緒に処理する関数
FUNCTION {format.chapter.pages}
{ chapter empty$
    { pages empty$
    { "" }
    { "" format.pages * }
      if$
    }
    { pages empty$
    { "" format.chapter * }
    { "" format.chapter * format.pages * }
      if$
    }
  if$
}

%%% editor and booktitle の整形。
FUNCTION {format.in.ed.booktitle}
{ booktitle empty$
    { "" }
    { is.kanji.entry
    { format.btitle remove.pre.comma.period }
    { bst.in format.btitle * }
      if$
      format.editors.x *
    }
  if$
}

%%% translator & kanyaku の整形。
FUNCTION {format.translator}
{ kanyaku empty$
   { translator empty$
      { "" }
      { bst.translator.pre.jp translator format.names * bst.translator.post.jp * }
    if$
   }
   { translator empty$
      { bst.kanyaku.pre.jp kanyaku format.names * bst.kanyaku.post.jp * }
      { bst.kanyaku.pre.jp kanyaku format.names * bst.kanyaku.post.jp * 
    bst.translator.pre.jp * translator format.names * bst.translator.post.jp * }
     if$
   }
  if$
}

%%% howpublished の整形。
FUNCTION {format.howpublished}
{ howpublished empty$
    { "" }
    { is.kanji.entry
    { bst.howpublished.pre.jp howpublished * bst.howpublished.post.jp * }
    { bst.howpublished.pre howpublished * bst.howpublished.post * }
      if$
    }
  if$
}

%%% address の整形。
FUNCTION {format.address}
{ address empty$
    { "" }
    { is.kanji.entry
    { bst.address.pre.jp address * bst.address.post.jp * }
    { bst.address.pre address * bst.address.post * }
      if$
    }
  if$
}

%%% publisher の整形。
FUNCTION {format.publisher}
{ publisher empty$
    { "" }
    { is.kanji.entry 
    { bst.publisher.pre.jp publisher * bst.publisher.post.jp * }
    { bst.publisher.pre publisher * bst.publisher.post * }
      if$
    }
  if$
}

%%% organization の整形。
FUNCTION {format.organization}
{ organization empty$
    { "" }
    { is.kanji.entry
    { bst.organization.pre.jp organization * bst.organization.post.jp * }
    { bst.organization.pre organization * bst.organization.post * }
      if$
    }
  if$
}

%%% 出版社の地名の整形。
FUNCTION {format.publisher.address}
{ bst.hide.publisher.address
    { "" }
    { format.address }
  if$
}

%%% 著者の代わりに表示する organization の整形。
FUNCTION {format.organization.author}
{ organization empty$
    { "" }
    { is.kanji.entry
    { bst.author.pre.jp organization * bst.author.post.jp * }
    { bst.author.pre organization * bst.author.post * }
      if$
    }
  if$
}

%% publisher と address を出力する関数
FUNCTION {output.publisher.address}
{ address empty$
    { format.publisher "publisher" output.check.nocomma }
    % 日本語、英語で publisher と address の順序が逆
    { is.kanji.entry
    { format.publisher "publisher" output.check.nocomma
      format.publisher.address output.nocomma }
    { format.publisher.address output.nocomma
      format.publisher "publisher" output.check.nocomma }
      if$
    }
  if$
}

%% address, organization, publisher を出力する関数
FUNCTION {output.address.organization.publisher}
{ address empty$
    %% address is empty
    { organization empty$
    %% organization is empty
    { publisher empty$
        'skip$
        { format.publisher "publisher" output.check.nocomma }
      if$
    }
    %% organization is not empty
    { publisher empty$
        { format.organization "organization" output.check.nocomma }
        { format.organization "organization" output.check.nocomma
          format.publisher "publisher" output.check.nocomma }
      if$
    }
     if$
    }
    %% address is not empty
    { organization empty$
    %% organization is empty
    { publisher empty$
        %% publisher is empty
        { format.publisher.address output.nocomma }
        %% publisher is not empty
        { is.kanji.entry
        { format.publisher "publisher" output.check.nocomma
          format.publisher.address output.nocomma }
        { format.publisher.address output.nocomma
          format.publisher "publisher" output.check.nocomma }
          if$
        }
     if$
    }
    %% organization is not empty
    { publisher empty$
        %% publisher is empty
        { format.organization "organization" output.check.nocomma
          format.publisher.address output.nocomma }
        %% publisher is not empty
        { is.kanji.entry
        { format.organization "organization" output.check.nocomma
          format.publisher "publisher" output.check.nocomma
          format.publisher.address output.nocomma }
        { format.organization "organization" output.check.nocomma
          format.publisher.address output.nocomma
          format.publisher "publisher" output.check.nocomma }
          if$
        }
     if$
    }
     if$
    }
  if$
}

%%% misc 用
FUNCTION {empty.misc.check}
{ author empty$ title empty$ howpublished empty$
  month empty$ year empty$ note empty$
  and and and and and
  key empty$ not and
    { "all relevant fields are empty in " cite$ * warning$ }
    'skip$
  if$
}

FUNCTION {format.thesis.type}
{ type empty$
    'skip$
    { pop$ type }
  if$
}

FUNCTION {format.tr.number}
{ type empty$
    { is.kanji.entry
    { bst.techrep.jp }
    { bst.techrep }
      if$
    }
    { type }
  if$
  number empty$
  bst.hide.number #0 = not or
    'skip$
    { number tie.or.space.connect }
  if$
}

%%% phdthesis の整形
FUNCTION {format.phd}
{ is.kanji.entry
    { bst.phdthesis.jp }
    { bst.phdthesis }
  if$
}

%%% mastersthesis の整形
FUNCTION {format.mthesis}
{ is.kanji.entry
    { bst.mthesis.jp }
    { bst.mthesis }
   if$
}

%%% school の整形
FUNCTION {format.school}
{ school empty$
    { "" }
    { is.kanji.entry
    { bst.school.pre.jp school * bst.school.post.jp * }
    { bst.school.pre school * bst.school.post * }
      if$
    }
  if$
}

%%% institution の整形
FUNCTION {format.institution}
{ institution empty$
    { "" }
    { is.kanji.entry
    { bst.institution.pre.jp institution * bst.institution.post.jp * }
    { bst.institution.pre institution * bst.institution.post * }
      if$
    }
  if$
}  

%%% hoyakusho の整形
FUNCTION {format.hoyakusho}
{ jauthor empty$
  jkanyaku empty$
  jtitle empty$
  jpublisher empty$
  jyear empty$
  jnote empty$
  and and and and and
    { "" }
    {
      is.kanji.entry
    { bst.touten.jp }
    { ", " }
      if$
      bst.hoyakusho.pre.jp *
      % 空でない項目の後にだけ読点を付け，最後の読点は後で除去する．
      jauthor empty$
    'skip$
    { jauthor format.names * "訳" * bst.touten.jp * }
      if$
      jkanyaku empty$
    'skip$
    { jkanyaku format.names * "監訳" * bst.touten.jp * }
      if$
      jtitle empty$
    'skip$
    { format.jtitle * bst.touten.jp * }
      if$
      jpublisher empty$
    'skip$
    { jpublisher * bst.touten.jp * }
      if$
      jyear empty$
    'skip$
    { jyear * "年" * bst.touten.jp * }
      if$
      jnote empty$
    'skip$
    { jnote * }
      if$
      remove.irrelevant.kutoten bst.hoyakusho.post.jp *
    }
  if$
}

%%% <文字列> <探す文字列> contains.str -> 含まれていれば 1，いなければ 0
FUNCTION {contains.str}
{ 'ss :=
  't :=
  #0 'int :=
  { t empty$ int or not }
    { t #1 ss text.length$ substring$ ss =
    { #1 'int := }
    { t #2 global.max$ substring$ 't := }
      if$
    }
  while$
  int
}

%%% eprint の番号．先頭の「arXiv:」は除く．eprint フィールドがないときは，
%%% volume = {abs/1706.03762} のように書かれた番号を使う (Semantic Scholar などの形式)．
FUNCTION {eprint.number}
{ eprint empty$
    { volume empty$
    { "" }
    { volume #1 #4 substring$ "abs/" =
        { volume #5 global.max$ substring$ }
        { "" }
      if$
    }
      if$
    }
    { eprint #1 #6 substring$ "l" change.case$ "arxiv:" =
    { eprint #7 global.max$ substring$ }
    { eprint }
      if$
    }
  if$
}

%%% eprint の公開元．指定がなければ arXiv とみなす．
FUNCTION {eprint.archive}
{ archiveprefix empty$
    { eprinttype empty$
    { "arXiv" }
    { eprinttype }
      if$
    }
    { archiveprefix }
  if$
}

%%% eprint を表示するか判断する関数
FUNCTION {eprint.is.shown}
{ eprint.number empty$ bst.show.eprint not or
    { #0 }
    % 論文の URL が入っているケースを除く
    { eprint.number #1 #4 substring$ "http" =
    { #0 }
    % howpublished に同じ番号が書かれているケースを除く
    { howpublished empty$
        { #1 }
        { howpublished eprint.number contains.str not }
      if$
    }
      if$
    }
  if$
}

%%% arXiv の番号を表示するか判断する関数
FUNCTION {arxiv.is.shown}
{ eprint.is.shown
    { eprint.archive "l" change.case$ "arxiv" = }
    { #0 }
  if$
}

%%% journal が arXiv か判断する関数．CoRR は arXiv の計算機科学の分野の名前．
FUNCTION {journal.is.arxiv}
{ journal empty$
    { #0 }
    { journal "l" change.case$ 't :=
      t "corr" =
      t #1 #5 substring$ "arxiv" = or
    }
  if$
}

%%% @article の journal の代わりに eprint を表示するか判断する関数
FUNCTION {article.is.eprint}
{ journal empty$
    'eprint.is.shown
    { arxiv.is.shown journal.is.arxiv and }
  if$
}

FUNCTION {format.eprint}
{ eprint.is.shown
    { arxiv.is.shown
    { bst.arxiv.pre eprint.number * }
    { eprint.archive ":" * eprint.number * }
      if$
    }
    { "" }
  if$
}

%%% @article の journal の整形
FUNCTION {format.journal.eprint}
{ article.is.eprint
    'format.eprint
    { journal.is.arxiv
    { journal }    % 雑誌名ではないので，斜体にしない
    'format.journal
      if$
    }
  if$
}

%%% DOI があるか判断する関数．arXiv の番号と重複する DOI は，ないものとして扱う．
FUNCTION {doi.is.available}
{ doi empty$ bst.show.doi not or
    { #0 }
    { arxiv.is.shown
    { doi "10.48550/" contains.str not }
    { #1 }
      if$
    }
  if$
}

%%% URL を表示するか判断する関数
FUNCTION {url.is.shown}
{ url empty$
    { #0 }
    { arxiv.is.shown
    { url "arxiv.org/" contains.str }
    { #0 }
      if$
    { #0 }    % arXiv の番号と重複する URL
    { type$ "online" = bst.show.url or
      % DOI だけを表示するケースを除く
      doi.is.available not bst.url.doi #2 = not or and
    }
      if$
    }
  if$
}

%%% DOI を表示するか判断する関数
FUNCTION {doi.is.shown}
{ doi.is.available
    { url.is.shown not bst.url.doi #1 = not or }
    { #0 }
  if$
}

FUNCTION {format.url}
{ is.kanji.entry
    { bst.url.pre.jp url * bst.url.post.jp * }
    { bst.url.pre url * bst.url.post * }
  if$
}

FUNCTION {format.doi}
{ % doi が URL の形で書かれているときは，そのまま使う．
  doi #1 #4 substring$ "http" =
    { "\url{" doi * "}" * }
    { is.kanji.entry
    { bst.doi.pre.jp doi * bst.doi.post.jp * }
    { bst.doi.pre doi * bst.doi.post * }
      if$
    }
  if$
}

FUNCTION {comma.by.lang}
{ is.kanji.entry
    { bst.touten.jp }
    { ", " }
  if$
}

%%% howpublished の後に eprint を表示する．
FUNCTION {format.howpublished.eprint}
{ howpublished empty$ eprint.is.shown not or
    { "" }
    'comma.by.lang
  if$
  format.eprint *
}

%%% URL と DOI を表示する．howpublished か eprint があるときは，その後に区切りを付ける．
FUNCTION {format.url.doi}
{ howpublished empty$ eprint.is.shown not and
    { "" }
    { url.is.shown doi.is.shown or
    'comma.by.lang
    { "" }
      if$
    }
  if$
  url.is.shown
    { format.url *
      doi.is.shown
    { comma.by.lang * }
    'skip$
      if$
    }
    'skip$
  if$
  doi.is.shown
    { format.doi * }
    'skip$
  if$
}

%%% URL にアクセスした日付．発行年の後に表示する．
FUNCTION {format.access}
{ access empty$ url.is.shown not or
    { "" }
    { is.kanji.entry
    { bst.access.pre.jp access * bst.access.post.jp * }
    { bst.access.pre access * bst.access.post * }
      if$
    }
  if$
}

%%% misc、online、booklet、unpublished の title の処理．後に続く項目がないときは「;」を付けない．
FUNCTION {format.misc.title}
{ title empty$
    { "" }
    { type$ "unpublished" =
    { eprint.is.shown not }
    { howpublished empty$
      type$ "booklet" =
        { address empty$ }
        { type$ "patent" =
        { number empty$ }
        { url.is.shown doi.is.shown or eprint.is.shown or not }
          if$
        }
      if$
      and
    }
      if$
      'int :=
      is.kanji.entry
      { bst.title.pre.jp title remove.title.period *
    int { "" } { bst.title.post.jp } if$ * }
      { bst.title.pre title remove.title.period *
    int { "" } { bst.title.post } if$ * }
     if$
    }
  if$
}

%%% 特許番号．number がなければ howpublished を使う．
FUNCTION {format.patent.number}
{ number empty$
    { format.howpublished }
    { type empty$
    { number #1 #1 substring$ is.num
        % 「2001-123456」のような出願・公開番号には「特許第…号」を付けられない
        { is.kanji.entry
        { number "-" contains.str }
        { #0 }
          if$
            { "type (e.g., 特開) is needed for the patent number in " cite$ * warning$
          number
        }
        { is.kanji.entry
            { bst.patent.pre.jp number * bst.patent.post.jp * }
            { bst.patent.pre number * bst.patent.post * }
          if$
        }
          if$
          #1
        }
        % 「US6285999B1」や「特開2001-123456」のように書かれているときは，そのまま使う
        { number #0 }
      if$
    }
    { is.kanji.entry
        { type number * }
        { type number tie.or.space.connect }
      if$
      #1
    }
      if$
      % 国名を付けるか
      nationality empty$ not and
    { 's :=
      is.kanji.entry
        { nationality s * }
        { nationality " " * s * }
      if$
    }
    'skip$
      if$
    }
  if$
}

FUNCTION {format.note}
{ note empty$
    { "" }
    { is.kanji.entry
    { bst.note.pre.jp note * bst.note.post.jp * }
    { bst.note.pre note * bst.note.post * }
      if$
    }
  if$
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%     \havarditem の出力．

FUNCTION {output.number.index}
{
  bst.use.number.index #0 =
     'skip$
     { index #1 + 'index :=
       "" 'preone :=
       "" 'preten :=
       bst.number.index.digit "1" =
     'skip$
     { bst.number.index.digit "2" =
       { "\hskip0.5em" 'preone := }
       { bst.number.index.digit "3" =
          { "\hskip1em" 'preone :=
        "\hskip0.5em" 'preten := }
          'skip$
         if$
       }
     if$
     }
       if$  
     }
  if$
  newline$
  ""
  % 以下も、number index を付ける場合の処理
  bst.use.number.index #0 =
     'skip$
     { index #10 <
     % number index の桁に応じて前に空白を入れる。
     { preone }
     { index #100 <
         { preten }
         { "" }
       if$
     }
       if$
       bst.number.index.pre * index int.to.str$ * bst.number.index.post * write$
     }
 if$
}

FUNCTION {output.bibitem}
{ #0 'last.period.comma :=    % 前の文献の状態を持ち越さない
  bst.harvarditem.off
    % { before.all 'output.state :=
    %   "" 
    % }
    { newline$
      "\bibitem{" write$
      cite$ write$            % cite$ で keyword がプッシュされる。
      "}" write$
      before.all 'output.state :=
    
      % 以下は、number index を付ける場合の処理
      output.number.index}
    { newline$
      "\harvarditem[" write$
      alabel write$            % alabel が abbreviated citation
      "]{" write$
      flabel write$            % flabel が full citation
      "}{" write$
      cyear write$            % cyear が year
      "}{" write$
      cite$ write$            % cite$ で keyword がプッシュされる。
      "}" write$
      before.all 'output.state :=
    
      % 以下は、number index を付ける場合の処理
      output.number.index
    }
  if$
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%     エントリーのタイプ別の処理

% FUNCTION {article} は article タイプのエントリーを処理するための関数。

FUNCTION {test}
{
  output.bibitem
  author output.nocomma
  year output.nocomma
  fin.entry
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%     article の処理
FUNCTION {article}
{ output.bibitem
  format.authors "author" output.check.nocomma
  bst.year.position #0 =
    { format.year "year" output.check.nocomma }
    'skip$
  if$
  format.title "title" output.check.nocomma

  format.journal.eprint "journal" output.check.nocomma
  bst.year.position #2 =
    { format.date output.nocomma }
    'skip$
  if$
  article.is.eprint
  journal.is.arxiv volume empty$ and number empty$ and pages empty$ and or
    'skip$
    { format.vol.num.pages output.nocomma }
  if$

  bst.year.position #1 =
    { format.date output.nocomma }
    { format.month output.nocomma }
  if$

  % format.url.doi output.nocomma  % ISCIEでは DOI は出力しない
  format.note output.nocomma
  fin.entry
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%     book の処理
FUNCTION {book}
{ output.bibitem
  author empty$
    { format.editors "author and editor" output.check.nocomma }
    { format.authors output.nonnull.nocomma
      "author and editor" editor either.or.check 
    }
  if$
  bst.year.position #0 =
    { format.year "year" output.check.nocomma }
    'skip$
  if$
  format.book "title" output.check.nocomma

  format.translator output.nocomma
  format.edition output.nocomma
  format.bvolume output.nocomma
  format.number.series output.nocomma
  output.publisher.address
  format.book.pages output.nocomma

  bst.year.position #0 = not
    { format.year "year" output.check.nocomma }
    'skip$
  if$
  
  % format.url.doi output.nocomma  % ISCIEでは DOI は出力しない
  format.note output.nocomma
  format.hoyakusho output.nocomma
  fin.entry
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%     booklet の処理
FUNCTION {booklet}
{ output.bibitem
  format.authors output.nocomma
  bst.year.position #0 =
    { format.year output.nocomma }
    'skip$
  if$
  format.misc.title "title" output.check.nocomma
  format.howpublished output.nocomma
  howpublished empty$
    { format.address remove.pre.comma.period output.nocomma }
    { format.address output.nocomma }
  if$
  bst.year.position #0 = not
    { format.year output.nocomma }
    'skip$
  if$

  % format.url.doi output.nocomma  % ISCIEでは DOI は出力しない

  format.note output.nocomma
  fin.entry
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    inbook の処理
FUNCTION {inbook}
{ output.bibitem
  author empty$
    { format.editors "author and editor" output.check.nocomma }
    { format.authors output.nonnull.nocomma
      "author and editor" editor either.or.check
    }
  if$
  bst.year.position #0 =
    { format.year "year" output.check.nocomma }
    'skip$
  if$
  format.book "title" output.check.nocomma
  format.edition output.nocomma

  format.bvolume output.nocomma
  format.number.series output.nocomma
  output.publisher.address
  format.chapter.pages "chapter and pages" output.check.nocomma

  bst.year.position #0 = not
    { format.year "year" output.check.nocomma }
    'skip$
  if$

  % format.url.doi output.nocomma  % ISCIEでは DOI は出力しない

  format.note output.nocomma
  fin.entry
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    incollection の処理
FUNCTION {incollection}
{ output.bibitem
  format.authors "author" output.check.nocomma
  bst.year.position #0 =
    { format.year "year" output.check.nocomma }
    'skip$
  if$
  format.title "title" output.check.nocomma

  format.in.ed.booktitle "booktitle" output.check.nocomma
  format.edition output.nocomma
  format.bvolume output.nocomma
  format.number.series output.nocomma
  output.address.organization.publisher
  format.chapter.pages output.nocomma

  bst.year.position #0 = not
    { format.year "year" output.check.nocomma }
    'skip$
  if$

  % format.url.doi output.nocomma  % ISCIEでは DOI は出力しない

  format.note output.nocomma
  fin.entry
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    inproceedings の処理
FUNCTION {inproceedings}
{ output.bibitem
  format.authors "author" output.check.nocomma
  bst.year.position #0 =
    { format.year "year" output.check.nocomma }
    'skip$
  if$
  format.title "title" output.check.nocomma

  format.in.ed.booktitle "booktitle" output.check.nocomma
  format.bvolume output.nocomma
  format.number.series output.nocomma
  format.pages output.nocomma
  % output.address.organization.publisher

  bst.year.position #0 = not
    { format.date output.nocomma }
    { format.month output.nocomma }
  if$

  % format.url.doi output.nocomma  % ISCIEでは DOI は出力しない

  format.note output.nocomma
  fin.entry
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    conference の処理
FUNCTION {conference}
{ inproceedings }

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    manual の処理
FUNCTION {manual}
{ output.bibitem
  author empty$
    { organization empty$
    'skip$
    { format.organization.author output.nonnull.nocomma }
      if$
    }
    { format.authors output.nonnull.nocomma }
  if$
  bst.year.position #0 =
    { format.year "year" output.check.nocomma }
    'skip$
  if$
  format.book "title" output.check.nocomma
  author empty$
    { format.edition output.nocomma
      publisher empty$
    { format.publisher.address output.nocomma }
    { output.publisher.address }
      if$
    }
    { format.edition output.nocomma
      output.address.organization.publisher }
  if$

  bst.year.position #0 = not
    { format.year "year" output.check.nocomma }
    'skip$
  if$

  % format.url.doi output.nocomma  % ISCIEでは DOI は出力しない

  format.note output.nocomma
  fin.entry
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    mastersthesis の処理
FUNCTION {mastersthesis}
{ output.bibitem
  format.authors "author" output.check.nocomma
  bst.year.position #0 =
    { format.year "year" output.check.nocomma }
    'skip$
  if$
  format.title "title" output.check.nocomma
  format.mthesis format.thesis.type output.nonnull.nocomma
  format.school "school" output.check.nocomma
  format.address output.nocomma

  bst.year.position #0 = not
    { format.year "year" output.check.nocomma }
    'skip$
  if$

  % format.url.doi output.nocomma  % ISCIEでは DOI は出力しない

  format.note output.nocomma
  fin.entry
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    misc の処理
FUNCTION {misc}
{ output.bibitem
  format.authors "author" output.check.nocomma
  bst.year.position #0 =
    { format.year "year" output.check.nocomma }
    'skip$
  if$
  format.misc.title output.nocomma
  format.howpublished output.nocomma

  remove.irrelevant.kutoten

  format.howpublished.eprint output.nocomma
  format.url.doi output.nocomma

  bst.year.position #0 = not
    { format.date output.nocomma }
    { format.month output.nocomma }
  if$
  format.access output.nocomma

  format.note output.nocomma
  fin.entry
  empty.misc.check
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    online の処理
FUNCTION {online}
{ output.bibitem
  format.authors "author" output.check.nocomma
  bst.year.position #0 =
    { format.year "year" output.check.nocomma }
    'skip$
  if$
  format.misc.title output.nocomma
  format.howpublished output.nocomma

  remove.irrelevant.kutoten

  format.howpublished.eprint output.nocomma
  format.url.doi output.nocomma

  bst.year.position #0 = not
    { format.date output.nocomma }
    { format.month output.nocomma }
  if$
  format.access output.nocomma

  format.note output.nocomma
  fin.entry
  empty.misc.check
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    patent の処理
%
% 必須: author, number, year    任意: title, type, nationality, month, note
FUNCTION {patent}
{ output.bibitem
  format.authors "author" output.check.nocomma
  bst.year.position #0 =
    { format.year "year" output.check.nocomma }
    'skip$
  if$
  format.misc.title output.nocomma
  format.patent.number "number" output.check.nocomma

  bst.year.position #0 = not
    { format.date output.nocomma }
    { format.month output.nocomma }
  if$

  format.note output.nocomma
  fin.entry
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    phdthesis の処理
FUNCTION {phdthesis}
{ output.bibitem
  format.authors "author" output.check.nocomma
  bst.year.position #0 =
    { format.year "year" output.check.nocomma }
    'skip$
  if$
  format.title "title" output.check.nocomma
  format.phd
  format.thesis.type output.nonnull.nocomma
  format.school "school" output.check.nocomma
  address empty$
    'skip$
    { format.address output.nocomma }
  if$

  bst.year.position #0 = not
    { format.year "year" output.check.nocomma }
    'skip$
  if$

  % format.url.doi output.nocomma  % ISCIEでは DOI は出力しない

  format.note output.nocomma
  fin.entry
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    proceedings の処理
FUNCTION {proceedings}
{ output.bibitem
  editor empty$
    'skip$    % organization は題名の後に表示する
    { format.editors output.nonnull.nocomma }
  if$
  bst.year.position #0 =
    { format.year "year" output.check.nocomma }
    'skip$
  if$
  title empty$
    { format.btitle "title" output.check.nocomma }
    { format.book output.nonnull.nocomma }
  if$
  format.bvolume output.nocomma
  format.number.series output.nocomma
  output.address.organization.publisher

  bst.year.position #0 = not
    { format.year "year" output.check.nocomma }
    'skip$
  if$

  % format.url.doi output.nocomma  % ISCIEでは DOI は出力しない

  format.note output.nocomma
  fin.entry
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    techreport の処理
FUNCTION {techreport}
{ output.bibitem
  format.authors "author" output.check.nocomma
  bst.year.position #0 =
    { format.year "year" output.check.nocomma }
    'skip$
  if$
  format.title "title" output.check.nocomma
  format.tr.number output.nonnull.nocomma
  format.institution "institution" output.check.nocomma
  format.address output.nocomma
  format.chapter.pages output.nocomma %%% added

  bst.year.position #0 = not
    { format.year "year" output.check.nocomma }
    'skip$
  if$

  % format.url.doi output.nocomma  % ISCIEでは DOI は出力しない

  format.note output.nocomma
  fin.entry
}

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    unpublished の処理
FUNCTION {unpublished}
{ output.bibitem
  format.authors "author" output.check.nocomma
  bst.year.position #0 =
    { format.year "year" output.check.nocomma }
    'skip$
  if$
  format.misc.title "title" output.check.nocomma
  format.eprint output.nocomma

  bst.year.position #0 = not
    { format.date remove.pre.comma.period output.nocomma }
    { month empty$
    'skip$
    { format.month remove.pre.comma.period output.nocomma }
      if$
    }
  if$

  % format.url.doi output.nocomma  % ISCIEでは DOI は出力しない

  format.note output.nocomma
  fin.entry
}

FUNCTION {default.type}
{ misc }

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%    月の略称定義

MACRO {jan} {"January"}
MACRO {feb} {"February"}
MACRO {mar} {"March"}
MACRO {apr} {"April"}
MACRO {may} {"May"}
MACRO {jun} {"June"}
MACRO {jul} {"July"}
MACRO {aug} {"August"}
MACRO {sep} {"September"}
MACRO {oct} {"October"}
MACRO {nov} {"November"}
MACRO {dec} {"December"}

%%% エントリを読み込む
READ

FUNCTION {set.sort.name.mess}
{ iscie.debug #0 = not
    { "\textbf{Iteration of set.sort.name}\\" write$
      newline$ }
    'skip$
 if$
}

%%% author or editor が日本語かどうかを判断するための関数
FUNCTION {set.sort.name}
{ sortname empty$ not 
    { sortname 'sort.name := }
    { yomi empty$ not
      { yomi 'sort.name := }
      'skip$
      if$
    }
  if$
  iscie.debug #0 = not % for debug
     { "\noindent sort.name = \texttt{" sort.name * "}\\" * write$ }
     'skip$
  if$
}

%%% 全てのエントリーに対し実行
EXECUTE {set.sort.name.mess}
ITERATE {set.sort.name}

%%% エントリーが日本語文献か判断するための関数。
FUNCTION {set.is.kanji.entry}
%% まず、langid (or language) フィールドで判断
{ langid empty$
  language empty$ and
    { #0 'is.kanji.entry := }
    { langid empty$
        { language "l" change.case$ 'templang := }
        { langid "l" change.case$ 'templang := }
      if$
      templang "japanese" =
      templang "chinese" = or
      templang "korean" = or
        { #1 'is.kanji.entry := }
        { #0 'is.kanji.entry := }
      if$
    }
  if$
  %% 次にフィールドの値で自動判別
  is.kanji.entry
  bst.pbibtex.version #1 = not and
    'skip$
    { author    field.or.null is.kanji.str$
      title     field.or.null is.kanji.str$ or
      editor    field.or.null is.kanji.str$ or
      journal    field.or.null is.kanji.str$ or
      booktitle field.or.null is.kanji.str$ or
      'is.kanji.entry := }
  if$
}

%%% 全てのエントリーに対し実行
ITERATE {set.is.kanji.entry}

%%% 引用順を保持する変数
INTEGERS { order.num }
FUNCTION {initialize.order.num}
{
  #1 'order.num :=
}
%%% 初期値に1を設定
EXECUTE {initialize.order.num}

%%% 変数 order.cited には引用順の数値が入る．
FUNCTION {set.order.cited}
{
  order.num 'order.cited :=
  #1 order.num + 'order.num :=
}
%%% 全てのエントリーに対し実行
ITERATE {set.order.cited}
  
%%% 記号を除去し、小文字に変換
FUNCTION {sortify}
{ purify$ "l" change.case$ }

%%% 先頭何文字かを除去する。
% s の最初から len 文字を除去
FUNCTION {chop.word}
{ 's :=
  'len :=
  s #1 len substring$ =
    { s len #1 + global.max$ substring$ }
    's
  if$
}

%%% ソート用に名前を加工
FUNCTION {sort.format.names}
{ 's :=
  sort.name empty$
     'skip$
     { sort.name 's := }
  if$
  #1 'nameptr :=
  ""
  s num.names$ 'numnames :=
  numnames 'namesleft :=
    { namesleft #0 > }
    { nameptr #1 >
    { ", " * }
    'skip$
      if$
      s check.kanji.str
     { bst.sei.mei.order #0 =
         { s nameptr "{ff }{ll}" format.name$ 't := }
         { s nameptr "{ll }{ff}" format.name$ 't := }
       if$
     }
     { s nameptr "{ll}{ ff}{ jj}" format.name$ 't := }
      if$
      nameptr #1 =
     { t " 0 " * 't := }
     'skip$
      if$
      nameptr numnames = t "others" = and
    { s check.kanji.str
        { bst.and.others.jp * }
        { bst.and.others * }
      if$
    }
    { t sortify * }
      if$
      nameptr #1 + 'nameptr :=
      namesleft #1 - 'namesleft :=
    }
  while$
}

%%% ソート用に名前を加工
FUNCTION {sort.format.names.abb}
{ 's :=
  sort.name empty$
     'skip$
     { sort.name 's := }
  if$
  s num.names$ 'numnames :=
  numnames bst.and.others.num <
     { s sort.format.names }
     { s check.kanji.str
      % author 名が日本語を含むケース
     { bst.sei.mei.order #0 =
        { s #1 "{ff }{ll}" format.name$ " et al. " * }
        { s #1 "{ll }{ff}" format.name$ " et al. " * }
      if$
    }
     { s #1 "{ll}{ ff}{ jj}" format.name$ " et al. " * }
    if$
  }
  if$
}

%%% Full author name の label の作成
FUNCTION {format.lab.names.full}
{ 's :=
  #1 'nameptr :=
  s num.names$ 'numnames :=
  numnames 'namesleft :=
    { namesleft #0 > }
      { s check.kanji.str
      % author 名に日本語含むケース
      { nameptr 'name.num :=
        s set.alphabet.in.author
        alphabet.in.author #0 =
          % first name も日本語（日本人名のケース）
          { s nameptr "{ll}" format.name$ 't :=
        t "others" =
          'skip$
          { bst.sei.mei.order #0 =
             { s nameptr "{ff}" format.name$ 't := }
             { s nameptr "{ll}" format.name$ 't := }
           if$
          }
        if$
        t empty$
          { s #1 "{ll}" format.name$ 't := }
          'skip$
        if$
          }
          % first name が alphabet のケース（外国人名のケース）
          { s nameptr "{ll}" format.name$ 't := }
        if$
        nameptr #1 >
          { namesleft #1 >
          { bst.cite.and.jp * t * }
          { t "others" =
              { bst.and.others.jp * }
              { bst.cite.and.jp * t * }
            if$
          }
        if$
          }
          't
        if$
        nameptr #1 + 'nameptr :=
        namesleft #1 - 'namesleft :=
      }

      % author 名に日本語含まないケース
      { s nameptr "{vv~}{ll}" format.name$ 't :=
          nameptr #1 >
        { namesleft #1 >
            { ", " * t * }
            { t "others" =
            { bst.and.others * }
            { numnames #2 > 
               { bst.cite.ands * t * }
               { bst.cite.and * t * }
              if$
            }
              if$
            }
          if$
        }
        't
          if$
          nameptr #1 + 'nameptr :=
          namesleft #1 - 'namesleft :=
      }
    if$
      }
    while$
    numnames #1 > #1 #2 = and {", eds" *} {} if$
    numnames #1 = #1 #2 = and {", ed" *} {} if$
}

%%% author name の label の作成 (abbreviated name).
FUNCTION {format.lab.names.abb}
{ 's :=
   s num.names$ 'numnames :=
   numnames bst.and.others.num <
     % author 数が bst.and.others.num より小さいなら full で表示。
     { s format.lab.names.full }
     % author 数が bst.and.others.num 以上なら 1st author のみ表示。あとは略。
     { s check.kanji.str
     % author 名が日本語を含むケース
     { #1 'name.num :=
       s set.alphabet.in.author
       alphabet.in.author #0 =
        % first name も日本語のケース（日本人名のケース）
        
        % 注：日本語の author は "姓 名" の順で指定されるが、bst では
        % 順番通りに姓＝first name、名＝last name として扱われる。
        { bst.sei.mei.order #0 =
        { s #1 "{ff}" format.name$ 't := }
        { s #1 "{ll}" format.name$ 't := }
          if$
          t empty$
        { s #1 "{ll}" format.name$ 't := }
        'skip$
          if$
          t bst.and.others.jp * }

        % first name が alphabet のケース（外国人名のケース）
        { s #1 "{ll}" format.name$ 't := 
          t bst.and.others.jp * }
      if$
     }
     % author名がアルファベットのケース
     { s #1 "{ll}" format.name$ bst.and.others * }
       if$
     }
   if$
}

%%% これは abbreviated author 名
FUNCTION {author.key.label.abb}
{ author empty$
    { key empty$
    { cite$ #1 #3 substring$ }
    { key #3 text.prefix$ }
      if$
    }
    { author format.lab.names.abb }
  if$
}

%%% これは full author 名
FUNCTION {author.key.label.full}
{ author empty$
    { key empty$
    { cite$ #1 #3 substring$ }
    { key #3 text.prefix$ }
      if$
    }
    { author format.lab.names.full }
  if$
}

%%% これは sort 用の author 名
FUNCTION {author.key.label.sort}
{ author empty$
    { key empty$
    { cite$ #1 #3 substring$ }
    { key #3 text.prefix$ }
      if$
    }
    { author sort.format.names }
  if$
}

%%% これは sort 用の名前を作成
FUNCTION {author.editor.key.label.sort}
{ author empty$
    { editor empty$
    { key empty$
        { cite$ #1 #3 substring$ }
        { key #3 text.prefix$ }
      if$
    }
    { sort.name empty$
       { editor sort.format.names }
       { bst.mixed.order #0 = 
          { editor sort.format.names }
          { sort.name sort.format.names }
    if$
      }
      if$
    }
      if$
    }
    { sort.name empty$
       { author sort.format.names }
       { bst.mixed.order #0 = 
      { author sort.format.names }
      { sort.name sort.format.names }
    if$
      }
      if$
    }
  if$
}

%%% これは abbreviated author 名を作成する関数
FUNCTION {author.editor.key.label.abb}
{ author empty$
    { editor empty$
    { key empty$
        { cite$ #1 #3 substring$ }
        { key #3 text.prefix$ }
      if$
    }
    { editor format.lab.names.abb }
      if$
    }
    { author format.lab.names.abb }
  if$
}

%%% これは full author 名
FUNCTION {author.editor.key.label.full}
{ author empty$
    { editor empty$
    { key empty$
        { cite$ #1 #3 substring$ }
        { key #3 text.prefix$ }
      if$
    }
    { editor format.lab.names.full }
      if$
    }
    { author format.lab.names.full }
  if$
}

FUNCTION {author.key.organization.label.full}
{ author empty$
    { key empty$
    { organization empty$
        { cite$ #1 #3 substring$ }
        { "The " #4 organization chop.word #3 text.prefix$ }
      if$
    }
    { key #3 text.prefix$ }
      if$
    }
    { author format.lab.names.full }
  if$
}

FUNCTION {author.key.organization.label.abb}
{ author empty$
    { key empty$
    { organization empty$
        { cite$ #1 #3 substring$ }
        { "The " #4 organization chop.word #3 text.prefix$ }
      if$
    }
    { key #3 text.prefix$ }
      if$
    }
    { author format.lab.names.abb }
  if$
}

FUNCTION {editor.key.organization.label.full}
{ editor empty$
    { key empty$
    { organization empty$
        { cite$ #1 #3 substring$ }
        { "The " #4 organization chop.word #3 text.prefix$ }
      if$
    }
    { key #3 text.prefix$ }
      if$
    }
    { editor format.lab.names.full }
  if$
}

FUNCTION {editor.key.organization.label.abb}
{ editor empty$
    { key empty$
    { organization empty$
        { cite$ #1 #3 substring$ }
        { "The " #4 organization chop.word #3 text.prefix$ }
      if$
    }
    { key #3 text.prefix$ }
      if$
    }
    { editor format.lab.names.abb }
  if$
}

%%% 与えられた数を変換: 0->9, 1->8, 2->7,..., 9->0 という対応関係。
FUNCTION {reverse.num}
{ 's :=
  s "1" =
    { "8" 'year.num := }
    { s "2" =
    { "7" 'year.num := }
    { s "3" =
        { "6" 'year.num := }
        { s "4" =
        { "5" 'year.num := }
        { s "5" =
            { "4" 'year.num := }
            { s "6" =
            { "3" 'year.num := }
            { s "7" =
                { "2" 'year.num := }
                { s "8" =
                { "1" 'year.num := }
                { s "9" =
                    { "0" 'year.num := }
                    { s "0" =
                    { "9" 'year.num := }
                    { "9" 'year.num := }
                    if$
                    }
                if$
                }
                if$
                }
            if$
            }
            if$
            }
        if$
        }
        if$
        }
    if$
    }
    if$
    }
  if$
  year.num
}

%%% year を変換 (大きい数字 -> 小さい数字)
FUNCTION {convert.year}
{ 't := 
  bst.reverse.year #0 =
    % 普通の year の並び順
    { t 'tt := }
    % year の並び順をひっくり返すケース (新しいほど先に表示するケース)。
    { t #1 #1 substring$ reverse.num 
      t #2 #1 substring$ reverse.num *
      t #3 #1 substring$ reverse.num *
      t #4 #1 substring$ reverse.num * 'tt := }
  if$
  tt
}

%%% cyear を計算． cyear は引用部分で表示される年を保持する変数．reference 部
%%% 分の表示には関係ない．また同時にここで sort.label を計算している．
%%% sort.label は文献の sort のために利用される author (editor) 名を保持する変
%%% 数．yomi field がある場合には結局 sort.label の中身は使われない．
FUNCTION {calc.cyear}
{ type$ "book" =
  type$ "inbook" =
  or
    'author.editor.key.label.sort
    { type$ "proceedings" =
    'editor.key.organization.label.full
    { type$ "manual" =
        'author.key.organization.label.full
        'author.key.label.sort
      if$
    }
      if$
    }
  if$
  duplicate$
  year field.or.null 'cyear :=    % year がないエントリーでは空文字列を使う
  " " year field.or.null convert.year * *
  sortify 'sort.label :=
  % For debug
  iscie.debug #0 = not
    { "sort.label = ``\texttt{" write$
      sort.label write$
      "}''\\" write$
      newline$
    }
    'skip$
 if$
}

FUNCTION {calc.sort.label.abb}
{ sort.name empty$
    { author empty$
    { editor empty$
       { "" 's := }    % スタックに残さず，必ず s に代入する
       { editor 's := }
      if$
    }
    { author 's := }
      if$
    }
    { sort.name 's := }
  if$
  s sort.format.names.abb 't := 
  t sortify " " * year field.or.null convert.year * 'sort.label.abb :=
  iscie.debug #0 = not
    { "sort.label.abb = ``\texttt{" write$
      sort.label.abb write$
      "}''\\" write$
      newline$
    }
    'skip$
  if$
}

%%% flabel を計算．flabel は引用部分の著者名を保持する変数．reference 部分には
%%% 関係ない．
FUNCTION {calc.flabel}
{ type$ "book" =
  type$ "inbook" =
  or
    'author.editor.key.label.full
    { type$ "proceedings" =
    'editor.key.organization.label.full
    { type$ "manual" =
        'author.key.organization.label.full
        'author.key.label.full
      if$
    }
      if$
    }
  if$
  'flabel :=
  author empty$
    'skip$
    { author num.names$ 'numnames :=
      numnames bst.max.author.num >
        { alabel 'flabel := }
        'skip$
      if$
    }
  if$
  % For debug
  iscie.debug #0 = not
    { "flabel = ``\texttt{" write$
      flabel write$
      "}''\\" write$
      newline$
    }
    'skip$
 if$
}

%%% alabel を計算．alabel は引用部分の著者名 (短縮形表示) を保持する変数．
%%% reference 部分は関係ない．
FUNCTION {calc.alabel}
{ type$ "book" =
  type$ "inbook" =
  or
    'author.editor.key.label.abb
    { type$ "proceedings" =
    'editor.key.organization.label.abb
    { type$ "manual" =
        'author.key.organization.label.abb
        'author.key.label.abb
      if$
    }
      if$
    }
  if$
  'alabel :=
  % For debug
  iscie.debug #0 = not
    { "alabel = ``\texttt{" write$
      alabel write$
      "}''\\" write$
      newline$
    }
    'skip$
 if$
}

%%% ソート用に title を加工
FUNCTION {sort.format.title}
{ 't :=
  "A " #2
    "An " #3
      "The " #4 t chop.word
    chop.word
  chop.word
  sortify
  #1 global.max$ substring$
}

FUNCTION {author.organization.sort}
{ author empty$
    { organization empty$
    { key empty$
        { "to sort, need author, organization, or key in " cite$ * warning$
          ""
        }
        { key sortify }
      if$
    }
    { "The " #4 organization chop.word sortify }
      if$
    }
    { author sort.format.names }
  if$
}

FUNCTION {editor.organization.sort}
{ editor empty$
    { organization empty$
    { key empty$
        { "to sort, need editor, organization, or key in " cite$ * warning$
          ""
        }
        { key sortify }
      if$
    }
    { "The " #4 organization chop.word sortify }
      if$
    }
    { editor sort.format.names }
  if$
}

%%% 数字が一文字 (つまり, 1,...,9等) ならその前に 00 を，数字が二文字
%%% (10,...,99) なら 0 を付ける．10, 11, 12 の指定が 2, 3, 4,... よりも優先さ
%%% れるのを防ぐため。
FUNCTION {add.zero.to.number}
{ 's :=
    s text.length$ #1 =
      { "00" s * }
      { s text.length$ #2 =
      { "0" s * }
      { s }
    if$
      }
   if$
}

%% entry type に数値を割当てる．数値が小さいほうが bst.sort.entry.type が非ゼ
%% ロのときに先に列挙されることになる．
FUNCTION {bst.sort.entry.type.order}
{ 'item.type :=
  item.type "article" =
     { "01" }
     { item.type "book" =
     { "02" }
     { item.type "booklet" =
         { "03" }
         { item.type "comment" =
         { "04" }
         { item.type "conference" =
             { "05" }
             { item.type "inbook" =
             { "06" }
             { item.type "incollection" =
                 { "07" }
                 { item.type "inproceedings" =
                 { "08" }
                 { item.type "manual" =
                     { "09" }
                     { item.type "masterthesis" =
                     { "10" }
                     { item.type "misc" =
                         { "11" }
                         { item.type "phdthesis" =
                         { "12" }
                         { item.type "proceedings" =
                             { "13" }
                             { item.type "techreport" =
                             { "14" }
                             { item.type "unpublished" =
                                 { "15" }
                                 { "16" }
                               if$
                             }
                               if$
                             }
                           if$
                         }
                           if$
                         }
                       if$
                     }
                       if$
                     }
                 if$
                 }
                 if$
                 }
             if$
             }
             if$
             }
         if$
         }
         if$
         }
     if$
     }
     if$
     }
  if$
}

%%% まず、author -> year -> absorder -> order -> month -> title で sort.key$ を
%%% 作成する。一回目のソートで利用する．
FUNCTION {presort.one}
{ calc.cyear
  pop$
  ""
  sort.label.abb *
  " "
  bst.no.sort #0 = not
    { * order.cited int.to.str$ add.zero.to.number * " " * }
    { * " " * }
  if$
  is.kanji.entry
    { bst.mixed.order #0 =
       { "" }
       { " " }
     if$
    }
    { " " }
  if$
  "" *
  bst.sort.entry.type #0 = not
    { type$ bst.sort.entry.type.order * " " * }
    'skip$
  if$
  absorder empty$
    % absorder が empty のときは 0 のときと一緒 /// (これは数字よりは前)
    { "/// " * }
    { bst.notuse.absorder.field #0 =
       { absorder "999" =
      % 999 のときは zz 
      { "zzz " * }
      { absorder add.zero.to.number "000" =
         % 000 のときは /// (これは数字よりは前)
         { "/// " * }
         { absorder add.zero.to.number * " " * }
        if$
      }
     if$
       }
       % absorder field を参照しない場合は ///
       { "/// " * }
      if$
    }
  if$
  " " *
  order empty$
    % order が empty のときは 0 のときと一緒で /// (これは数字よりは前)
    { "/// " * }
    { bst.notuse.order.field #0 =
       { order "999" =
      % 999 のときは zz 
      { "zzz " * }
      { order add.zero.to.number "000" =
         % 000 のときは /// (これは数字よりは前)
         { "/// " * }
         { order add.zero.to.number * " " * }
        if$
      }
     if$
       }
       % order field を参照しない場合は ///
       { "/// " * }
      if$
    }
  if$
  month empty$
    % month が empty のときは 0 のときと一緒で /// (これは数字よりは前)
    { * "/// " * }
       { month "999" =
      % 999 のときは zz 
      { * month add.zero.to.number * "zzz " * }
      { month add.zero.to.number "000" =
         % 000 のときは /// (これは数字よりは前)
         { * month add.zero.to.number * "/// " * }
         { * month convert.month convert.month.kanji add.zero.to.number * " " * }
        if$
      }
     if$
       }
  if$
  title field.or.null sort.format.title
  *
  #1 entry.max$ substring$
  'sort.key$ :=
  % For debug．デバッグするときにはこの関数で作成される sort.key$の中身を出力
  % する．
  iscie.debug #0 = not
    { "\verb|sort.key$| = ``\texttt{" write$
      sort.key$ write$
      "}''\\" write$
      newline$
    }
    'skip$
  if$
}

%%% これは absorder -> author -> year -> order -> month -> title で sort.key$ を
%%% 作成する。最終的な並べ替えはこちらで指定する sort.key$ でおこなう。
FUNCTION {presort.two}
{ bst.no.sort #0 = not
    %% 並べ替えしない(引用順でそのまま並べる)ケースのための設定．
    { order.cited int.to.str$ add.zero.to.number " " * }
    { "" }
  if$
  bst.sort.year #0 = not
    %% year をキーとして並べるための設定．
    { is.kanji.entry
    %% 日本語文献
    { year field.or.null convert.year * }
    %% 英語文献
    { year field.or.null convert.year * }
      if$
    }
    'skip$
  if$
  bst.sort.entry.type #0 = not
    %% エントリーのタイプ別に分けて並べるための設定．
    { type$ bst.sort.entry.type.order * " " * }
    'skip$
  if$
  absorder empty$
    % absorder が empty のときは 0 のときと一緒 /// (これは数字よりは前)
    { "/// " * }
    { bst.notuse.absorder.field #0 =
       { absorder "999" =
      % 999 のときは zz 
      { "zzz " * }
      { absorder add.zero.to.number "000" =
         % 000 のときは /// (これは数字よりは前)
         { "/// " * }
         { absorder add.zero.to.number * " " * }
        if$
      }
     if$
       }
       % absorder field を参照しない場合は ///
       { "/// " * }
      if$
    }
  if$
  " " *
  sort.label.abb *
  " " *     
  is.kanji.entry
    { bst.mixed.order #0 =
       { "" }
       { " " }
     if$
    }
    { " " }
  if$
  order empty$
    % order が empty のときは 0 のときと一緒で /// (これは数字よりは前)
    { "/// " * }
    { bst.notuse.order.field #0 =
       { order "999" =
      % 999 のときは zz 
      { "zzz " * }
      { order add.zero.to.number "000" =
         % 000 のときは /// (これは数字よりは前)
         { "/// " * }
         { order add.zero.to.number * " " * }
        if$
      }
     if$
       }
       % order field を参照しない場合は ///
       { "/// " * }
      if$
    }
  if$
  month empty$
    % month が empty のときは 0 のときと一緒で /// (これは数字よりは前)
    { * "/// " * }
       { month "999" =
      % 999 のときは zz 
      { * month add.zero.to.number * "zzz " * }
      { month add.zero.to.number "000" =
         % 000 のときは /// (これは数字よりは前)
         { * month add.zero.to.number * "/// " * }
         { * month convert.month convert.month.kanji add.zero.to.number * " " * }
        if$
      }
     if$
       }
  if$
  title field.or.null sort.format.title
  *
  #1 entry.max$ substring$
  'sort.key$ :=
  % For debug．デバッグするときにはこの関数で作成される sort.key$の中身を出力
  % する．
  iscie.debug #0 = not
    { "\verb|sort.key$| = ``\texttt{" write$
      sort.key$ write$
      "+}''\\" write$
      newline$
    }
    'skip$
 if$
}

%%% 以下はデバッグ用のコード
FUNCTION {calc.alabel.mess}
{ iscie.debug #0 = not
    { "\textbf{Iteration of calc.alabel}\\" write$
      newline$ }
    'skip$
 if$
}

FUNCTION {calc.flabel.mess}
{ iscie.debug #0 = not
    { "\textbf{Iteration of calc.flabel}\\" write$
      newline$ }
    'skip$
 if$
}

FUNCTION {calc.sort.label.abb.mess}
{ iscie.debug #0 = not
    { "\textbf{Iteration of calc.sort.label.abb}\\" write$
      newline$ }
    'skip$
 if$
}

FUNCTION {presort.one.mess}
{ iscie.debug #0 = not
    { "\textbf{Iteration of presort.one (ソート1回目)}\\" write$
      newline$ }
    'skip$
 if$
}

FUNCTION {presort.two.mess}
{ iscie.debug #0 = not
    { "\textbf{Iteration of presort.two (ソート2回目)}\\" write$
      newline$ }
    'skip$
 if$
}
%%% デバッグ用コードここまで．

%%% alabel の作成
EXECUTE {calc.alabel.mess}
ITERATE {calc.alabel}

%%% flabel の作成
EXECUTE {calc.flabel.mess}
ITERATE {calc.flabel}

%%%
EXECUTE {calc.sort.label.abb.mess}
ITERATE {calc.sort.label.abb}

%%% presort の実行 
EXECUTE {presort.one.mess}
ITERATE {presort.one}

%%% sort.key$ を利用して文献の並べ替え．一回目の並べ替え．

% これは仮の並び順を決めるためのもので，最終的にはもう一度並べ替えをおこなう．
% 二回並び替えをするのは bst.mixed.order で指定する "同じ年に同じ著者の英語、
% 日本語文献の両方があり、かつ日本語文献の yomi に英語文献の著者と同じものが指
% 定してあるときに、両者を混ぜて表示する"に対応するため．

SORT

% last.sort.label: 一個前の sort.label.abb の値を保持。
FUNCTION {forward.pass}
{ last.sort.label sort.label.abb =
    { last.extra.num #1 + 'last.extra.num :=
      last.extra.num int.to.chr$ 'extra.label :=
    }
    { "a" chr.to.int$ 'last.extra.num :=
     "" 'extra.label :=
      sort.label.abb 'last.sort.label :=
    }
  if$
}

%%% 同じ年、同じ著者の文献が複数あるときの year に a を付けるための関数
FUNCTION {reverse.pass}
% { next.extra "b" =  % iscieではつけないのでコメントアウト
%     { "a" 'extra.label := }
%     'skip$
%   if$
%   extra.label empty$ not
%     { cyear extra.label * }
%     { cyear "" * }
%   if$
%   "" field.or.null *
%   'cyear :=
%   % next.extra に extra.label を代入
%   extra.label 'next.extra :=
% }
{ "" 'extra.label :=
  "" 'next.extra :=
}

%%% 同じ著者の同じ年の文献を数える。
ITERATE {forward.pass}

%%% 同じ著者の同じ年の文献が複数あるとき a を付ける。
REVERSE {reverse.pass}

%%% ２回目の並べ替え．これで最終的に文献の並び順が選択される．
EXECUTE {presort.two.mess}
ITERATE {presort.two}

%%% sort.key$ を利用して文献の並べ替え (２回目)
SORT

FUNCTION{punctuation}
{
  "%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%"     write$ newline$
  "%"                                     write$ newline$
  "%  This bbl file is created by iscie.bst ver." iscie.version *     write$ newline$
  "%  The latest iscie.bst is available at"                 write$ newline$
  "%  <https://github.com/knttnk/sci_bst>"            write$ newline$
  "%"                                     write$ newline$
  "%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%"     write$ newline$
  newline$
}

EXECUTE {punctuation}

FUNCTION {begin.bib}
{ preamble$ empty$
    'skip$
    { preamble$ write$ newline$ }
  if$

  bst.thebibliography.begin

  %% 変数 index を初期化している．
  #0 'index :=
}

FUNCTION {end.bib}
{
  bst.thebibliography.end
 }

EXECUTE {begin.bib}

EXECUTE {init.state.consts}

%% 各エントリーにそのエントリーのタイプを実行する．つまり，article エントリー
%% には article という関数を実行する等．
ITERATE {call.type$}

EXECUTE {end.bib}

% 終．

% --------------------
% Local Variables:
% fill-column: 80
% mode: bst
% coding: utf-8-dos
% End:
