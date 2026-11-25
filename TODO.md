## TODO
### gemspec
    - gemとして公開する必要がない。gemspecについて調査しておくこと

### 残タスク
- E2Eテストと入力値に関するテストは実施して、残りは次に回す
    - その際に、rake e2eも堅牢にする
    - その他、APIドキュメントを充実させるなど
        - 契約プログラミングを取り入れる

- TODO, skipを確認して、必要なら修正する
    - 次のコマンドで引っかかるものが対象
```bash
git grep 'TODO: '
git grep "skip 'TODO'"
```

- Rdocかyardの導入、coverageの取得
    - coverage: https://docs.ruby-lang.org/ja/latest/library/coverage.html
    - simpleCov: https://github.com/simplecov-ruby/simplecov
- test/helperを分割する
    - 少なくとも、require部分とhooks部分に分ける
- git push前のhooksを作成する

- その他、細々としたタスク
    - メソッドの可視性の調査 => 変更、オブジェクトについて、必要なものはfreezeする
    - Minitest::Testを継承しているクラス名がタイポしていないかどうかを確認する

### 残タスク・テストコードの進捗表(残り)
- loader
    - [ ]: directory_loader
    - [ ]: file_loader
- SubCommandParser
    - [ ]: help
    - [ ]: list
    - [i]: tags => あと二つ
- View
    - [i]: read => あと一つ
