## NEXT TODO: 次のバージョンでやること
### DBに関するクラスの整理
- setup.rbのto_schemaをmodel/以下に入れたい
- Database以下の構成
    - setupは1. create/drop tables, 2. Seeder, 3. schemaの三つに分けられる
    - prepare, serupのところのテストコードを追加する

## リファクタリング・更新
- rubocopのメトリクスによるリファクタリングを行う
- memo.rbのrequire_relativeを簡単にする
    - ディレクトリごとにincludeできそう
- 次のクラスのexecuteを特異メソッドにする
    - View, Command, SubCommand, SubCommandParser
- rdocにより生成されるドキュメントを整理する

## テストコード
- 時間がかかっているテストコードなど、上手くいっていないテストコードを選別して改良・削除する

## TODOの解消
- 次のコマンドで引っかかるものなどを解消していく
```bash
git grep 'TODO: '
git grep "skip 'TODO'"
```

## 機能追加
- 各メモファイルのfront matterにcreated_at, updated_atを挿入する
    - bashと組み合わせてスクリプトのように作成してもいい
- Messageモジュールについて、メッセージ内の文字列を他の変数に変換するメソッドを追加する

## タグ系
1. それぞれのタグによって、特定の機能が欲しい
    a. 例えばタグにCLIとついている場合は、それに紐付くCLIの一覧が見れたら嬉しい
2. タグの英語・日本語の対応表があると嬉しい

## DBの更新
1. 最後にDBのデータをUpdateした時点から、ファイルのCreate, Update, Deleteを検知し、それぞれの更新を行う

### 補完(Completion)
- zshでの補完を考える
    - zsh-completionsのコードを参照すること
    - https://github.com/zsh-users/zsh-completions/blob/master/src/_rev

