# Contributing

## テスト
`iscie.bst` を変更したときは，つぎのコマンドで，エラーが出ないことと，書式が変わっていないことを確認してください．Python（3.9以降）と TeX Live（2021以降）が必要です．GitHub に push したときと，プルリクエストを作ったときにも，自動で実行されます．

```sh
python test/run_tests.py
```

書式を意図して変更した場合は，`python test/run_tests.py --update` で `test/cases/format.txt` を作り直し，差分を確認してください．
