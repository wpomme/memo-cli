# frozen_string_literal: true

module Memo
  module MockSeed
    TEST_MOCK_DIR__FILE_CONTENT = <<~MOCK_DIR__FILE
      ---
      tags: ["モックデータ", "重複", "テストデータ"]
      ---
      ## Mock Dup File
      - モックデータ用のマークダウンファイル
      - ファイル名が他のフォルダのものと重複している
    MOCK_DIR__FILE

    TEST_MOCK_EMPTY_TAGS_FILE_FILE_CONTENT = <<~MOCK_EMPTY_TAGS_FILE_FILE
      ## Mock Empty Tags File
      - モックデータ用のマークダウンファイル
      - フロントマターに記載するタグがない
    MOCK_EMPTY_TAGS_FILE_FILE

    TEST_MOCK_FILE_FILE_CONTENT = <<~MOCK_FILE_FILE
      ---
      tags: ["モックデータ"]
      ---
      ## Mock File
      - モックデータ用のマークダウンファイル
    MOCK_FILE_FILE

    TEST_MOCK_DIR2__FILE_CONTENT = <<~MOCK_DIR2__FILE
      ---
      tags: ["モックデータ", "重複", "テストデータ"]
      ---
      ## Mock Dup File
      - モックデータ用のマークダウンファイル
      - ファイル名が他のフォルダのものと重複している
      - ファイルの内容は異なる
    MOCK_DIR2__FILE

    TEST_MOCK_TOP_FILE_FILE_CONTENT = <<~MOCK_TOP_FILE_FILE
      ---
      tags: ["モックデータ", "トップ階層"]
      ---
      ## Mock Top File
      - モックデータ用のマークダウンファイル
      - メモフォルダの直下にあるファイル
    MOCK_TOP_FILE_FILE

    TEST_MOCK_FOO_FILE_FILE_CONTENT = <<~MOCK_FOO_FILE_FILE
      ---
      tags: ["モックデータ"]
      ---
      ## Mock Foo File
      - モックデータ用のマークダウンファイル
      - mock-without-fileディレクトリにはファイルを入れないこと
    MOCK_FOO_FILE_FILE

    TEST_ANSI_ESCAPE_CODE_AND_SET_COLOR_FILE_CONTENT = <<~ANSI_ESCAPE_CODE_AND_SET_COLOR_FILE
      ---
      tags: ["Terminal", "Charactor"]
      ---
      - ANSI escape code and set color to terminal
          - `RED='\033[31m'`のそれぞれの文字列の意味について
      1. '\033['
          - '\033'は制御文字の一種で、Escapeという名前である。
              - '\n'や'\t'の仲間
          - 表にすると次の通り
              - Octal: 八進数、Hexadecimal: 16進数, Decimal: 10進数
      | Key | Name |
      | ---- | ---- |
      | ^ | ^[ |
      | Octal | \033 |
      | Unicode | \u001b |
      | Hexadecimal | \x1B |
      | Decimal | 27 |
      | Abbr | ESC |

          - ESC に [ を組み合わせるとControl Sequence Introducer (CSI) と呼ばれる制御文字になる
          -> '\033[' -> 'ESC + [' -> CSI

      2. '31' <- 'CSI n m'
          - `CSI n m`という制御シーケンスは、Select Graphic Relation (SGR)と呼ばれる。
          - `n`はセミコロンで繋げることで、複数の値を選択できる

      2.1 SGRのパラメーター
      | 数字 | 名前 |
      | ---- | ---- |
      | 0 | リセット |
      | 1 | 太字 |
      | 3 | イタリック |
      | 4 | アンダーライン |
      | 7 | 文字色と背景色の反転 |
      | 30-37 | 文字色の指定 |
      | 38 | 文字色の拡張 |
      | 39 | 元の文字色にする |
      | 40-47 | 背景色の指定 |
      | 48 | 背景色の拡張 |
      | 49 | 元の背景色にする |

      * 38, 48の後には`5;n`か`2;r;g;b`が来る

      -> 31は文字色の赤を表す

      3. 'm' <- 'CSI n m'という制御シーケンスのうち、mが終端を表す

      4. まとめ
          - 例えば、文字色を緑にしたかったら'\033[32m'と'\033[0m'で挟むと、その間の文字色が緑になる
    ANSI_ESCAPE_CODE_AND_SET_COLOR_FILE

    TEST_CHROME_FILE_CONTENT = <<~CHROME_FILE
      ---
      tags: ["Browser", "Frontend"]
      ---
      ## Chrome

      - 開発コンソールのコマンドパレッドの出し方
          - スクリーンショットを撮るときに使う
          `Cmd + Shift + P`
    CHROME_FILE

    TEST_CLI_CORE_BUILTIN__FILE_CONTENT = <<~CLI_CORE_BUILTIN__FILE
      ---
      tags: ["bash", "CLI", "builtin", "Command inspection"]
      ---
      ## builtin: そのコマンドがbuiltinかどうかを判別する
      - 組み込みだと正常終了し、何も帰ってこない
      - それ以外だと何かが帰ってくる
      - cdがカスタマイズされてないかどうかを調べたりするのに使うらしい
    CLI_CORE_BUILTIN__FILE

    TEST_HASH_FILE_CONTENT = <<~HASH_FILE
      ---
      tags: ["bash", "CLI", "builtin", "Command inspection"]
      ---
      ## hash: bash builtinコマンド
      - その環境で実行できるコマンドと、そのコマンドのパスの一覧が確認できる
      ```bash
      hash | wc -l
      # > 2692

      hash | grep "^ls"
      # > ls=/bin/ls
      # > ...
      # > ...
      ```
    HASH_FILE

    TEST_LS_FILE_CONTENT = <<~LS_FILE
      ---
      tags: ["bash", "CLI", "File and Directory", "表示"]
      ---
      ## ls: list directory contents
      ```bash
      ## 再帰的にファイル名を表示する
      ls -R memo/

      ## memo/フォルダの全てのファイルの詳細を表示する
      ## totalや空行は他のコマンドと組み合わせて消すのが一番良さそう
      ls -Rl memo/

      ## -Tは-lと組み合わせると年数も表示できる
      ls -RlT memo/

      ## さらに-tと組み合わせて、最終更新日時(mtime)が新しい順に表示することができる
      ls -RTlt memo/

      ## なお、-uも付けると、最終アクセス日時(atime)が新しい順に表示することができる
      ### 最終更新時間 -> Last Modified Time, 最終アクセス時間 -> Last Access Time
      ls -RTltu memo/

      ## aliasで定義されているlsの情報を確認
      ## -G: 色付け -F: ファイルの種別によって末尾に色々つける -p: ディレクトリの末尾にスラッシュを付ける
      ## * OSによってオプションの意味が結構変わるコマンドだったような...
      command -v
      > alias ls='ls -GpF'

      ## aliasで定義されているllの情報も確認
      ## -a: ドットファイルも表示する -l: 詳細表示（下記参照）
      command -v ll
      > alias ll='ls -alGpF'

      ## よく使うコマンド
      ### 更新順に表示するとき
      ls -lt

      ### 容量順に表示するときは-Sオプションを使う
      ### さらに、-hで容量に単位がつく
      ### なお、-sオプションは、使用しているブロック数を表示する
      ls -lS
      ```

      ## -lオプションについて

      - `-l`: 詳細表示
         以下のデータを表示する
         file mode, number of links, owner name, group name,
         number of bytes in the file, abbreviated month, day-of-month file was last modified, hour file last modified, minute file last modified,
         and the pathname.
    LS_FILE

    TEST_GROUPS_FILE_CONTENT = <<~GROUPS_FILE
      ---
      tags: ["bash", "CLI", "legacy"]
      ---
      ## groups: グループを表示する
      - idコマンドにより廃止された
      - `id -Gn [user]`と同等である
    GROUPS_FILE

    TEST_LSOF_FILE_CONTENT = <<~LSOF_FILE
      ---
      tags: ["bash", "CLI", "process", "terminate"]
      ---
      ## lsof: list open files - オープン中のファイルについて、その情報を得るためのコマンド

      ### 例: ポート8080によって開かれているファイルの情報を得るには
      ```bash
      lsof -i:8080
      # 次のような値が返ってくる
      # COMMAND   PID USER   FD   TYPE             DEVICE SIZE/OFF NODE NAME
      # node    25789   hy   32u  IPv6 0xc355a48837ad9ec6      0t0  TCP localhost:rwhois (LISTEN)
      ```

      ### 例: 特定のuserが開いているファイルの情報を得るには
      ```bash
      lsof -u <USER>

      ## USERが開いているプロセス名の一覧を取得するには
      lsof -u <USER> | cut -w -f1 | sort | uniq
      ```
    LSOF_FILE

    TEST_FIND_FILE_CONTENT = <<~FIND_FILE
      ---
      tags: ["bash", "CLI", "search", "bulk", "pipe", "recursive"]
      ---
      ## find: フォルダの階層を巡回する

      - 例
      ```bash
      # 名前に"foo"を含むファイルを検索する
      find . -type f -name "*foo*"

      # 実行可能なファイルを検索して、中身の文字数などを確認する
      find . -perm -a+x -type f -exec wc {} ;
      ```

      - オプション
          - `-print0`: 改行の代わりにヌル文字を使って入力文字列を区切る
    FIND_FILE

    TEST_CUT_FILE_CONTENT = <<~CUT_FILE
      ---
      tags: ["bash", "CLI", "text", "filter", "remove"]
      ---
      ## cut: ファイルを適切なところでカットする

      - 例
      ```sh
      # psコマンドの最後の行(COMMAND)を除外する
      ps aux | cut -w -f1-10

      # スネークケースの最初の文字列だけ切り取る
      cut -d'-' -f2-
      ```

      - オプション
          - `-w` : デリミタとしてホワイトスペースを使う
    CUT_FILE

    TEST_ED_FILE_CONTENT = <<~ED_FILE
      ---
      tags: ["bash", "CLI", "text", "legacy"]
      ---
      ## ed: classic text editor

      ## 使い方１
      1. `ed <filename>`でファイルを読み込む
      2. コマンドを打ちながら修正したい行に移動したり修正する
      3. wでsave、qでedをexit、数字を打つとその行に移動して表示する、.を打つと現在の行を表示するなど

      ### 例(WIP)
      ```bash
      ## ファイルを読み込む
      ed foo.txt
      ```
    ED_FILE

    TEST_REV_FILE_CONTENT = <<~REV_FILE
      ---
      tags: ["bash", "CLI", "text", "reverse"]
      ---
      ## rev: 文字列を逆順にして表示する

      ### 例
      ```bash
      cat foo << EOF
      abc
      def
      ghi
      EOF

      rev foo
      # > cba
      # > fed
      # > ihg
      ```

      - tacも参照すること
    REV_FILE

    TEST_TAC_FILE_CONTENT = <<~TAC_FILE
      ---
      tags: ["bash", "CLI", "text", "reverse"]
      ---
      ## rev: ファイルを連結させて最後の行から表示する

      ### 例
      ```bash
      cat foo << EOF
      abc
      def
      ghi
      EOF

      tac foo
      # > ghi
      # > def
      # > abc
      ```

      - revも参照すること
    TAC_FILE

    TEST_UNIQ_FILE_CONTENT = <<~UNIQ_FILE
      ---
      tags: ["bash", "CLI", "text", "set", "edit", "filter", "remove", "集計"]
      ---
      - uniq: 文字の重複排除
          - 他のコマンドとsortと組み合わせて使うことが多い
      ```bash
      # 例: コマンド履歴の集計
      fc -ln 1 | sort | uniq -c | sort
      ```
    UNIQ_FILE

    TEST_XARGS_FILE_CONTENT = <<~XARGS_FILE.freeze
      ---
      tags: ["bash", "CLI", "text", "bulk", "edit", "pipe", "search", "集計"]
      ---
      ## 例
      - -Iコマンド
      ### コマンドに渡す引数の場所を指定する
      ```bash
      echo 01 Black Rain.aiff | tr " " - | xargs -I{} mv 01 Black Rain.aiff {}
      ```

      - -nコマンド
      ### コマンドに渡す引数の数を制御する
      - できるだけ多くの入力文字列を受け入れる
      ```bash
      ls | xargs echo
      ```

      - カレントディレクトリ配下のファイルについて、ファイル名を取得する
      ```bash
      find . -type f | fzf | xargs -n1 basename
      ```

      - 一つのechoコマンドにつき一つの引数を渡す
      ```bash
      ls | xargs -n1 echo
      ```

      - findとの組み合わせ
      拡張子のあるファイルパスを取得して、行数を数える#{'  '}
      findに-print0を指定して、改行の代わりにヌル文字でファイルパスのリストを区切る#{'  '}
      また、xargsに-0を指定して、空白の代わりにヌル文字を入力セパレーターとして認識する#{'  '}
      ```bash
      $ find . -type f -name "*.*" -print0 | xargs -0 wc -l
      ```
    XARGS_FILE

    TEST_IFCONFIG_FILE_CONTENT = <<~IFCONFIG_FILE
      ---
      tags: ["CLI", "Network", "表示"]
      ---
      ## オプション
      - `-l`: 利用可能な全てのインターフェイスのみを表示する

      - 自機IPの調べ方
      ```bash
      # 無線の場合
      ipconfig getifaddr en0

      # 有線の場合
      ipconfig getifaddr en1
      ```

      ## ネットワークインターフェイス
      ### 主なインターフェイス

      | 名前 | 種類 | 説明 |
      |------|------|------|
      | `en0` | Ethernet/Wi-Fi | 通常は Wi-Fi（MacBook系） |
      | `en1` | Ethernet/Wi-Fi | 有線LAN or 2枚目の無線 |
      | `lo0` | Loopback | ループバック（127.0.0.1）、仮想 |
      | `utun0〜` | VPN/Tunnel | VPNや内部トンネル |
      | `bridge0` | Bridge | 仮想ブリッジ（仮想マシン等） |
      | `awdl0` | AirDrop | AirDrop/Handoff用の無線 |

      - ネットワークインターフェイスの一覧
      ```bash
      ipconfig -l
      ```

      - Macなら`networksetup -listallhardwareports`を実行すると全てのネットワークハードウェアの一覧が取得できる
    IFCONFIG_FILE

    TEST_SSH_FILE_CONTENT = <<~SSH_FILE
      ---
      tags: ["CLI", "Network"]
      ---
      ## ssh: sshでログインする
      - 例
      ```bash
      ssh <login name>@<address>
      ```
    SSH_FILE

    TEST_BREW_FILE_CONTENT = <<~BREW_FILE
      ---
      tags: ["CLI", "External Command", "Package Manager", "Mac"]
      ---
      - 自分でインストールしたパッケージを確認するとき
      # TODO: homebrew の設定に関することは docs/setting/homebrew.md に書く
      ```bash
      brew leaves -r
      ```
      - -r, --installed-on-request: 自分で入れたパッケージ
      - -p, --installed-as-dependency: 他と依存関係がないパッケージ

      - パッケージの情報を確認するとき
          - インストールしたパッケージについて、warningが出た場合の対処法などが書いてあったりする
      ```bash
      brew info <package>
      ```
    BREW_FILE

    TEST_DOCKER_FILE_CONTENT = <<~DOCKER_FILE
      ---
      tags: ["CLI", "External Command", "container", "CLI client"]
      ---
      # docker CLI: dockerを操作するためのCLI
      ## 起動しているdocker containerにログイン
      ```
      docker exec -it <NAMES or CONTAINER ID> <Shell to login>
      ```
      # 使用したことのあるコマンド
      ## cp
      ```
      # ホストからコンテナへファイルをコピー
      # 例: ホストのデータをdevコンテナの/homeへコピー
      docker cp ./share_data/world-db dev:/home
      ```

      ## dockerコンテナの整理
      ```bash
      #! /bin/sh
      CONTAINER_ID=$(docker ps -aq)

      for ID in $CONTAINER_ID
      do
          docker stop $ID
          docker rm $ID
      done
      ```
    DOCKER_FILE

    TEST_JQ_FILE_CONTENT = <<~JQ_FILE
      ---
      tags: ["CLI", "External Command", "text", "json", "filter", "pretty", "表示"]
      ---
      - jq: CLI JSON Processor
      ```bash
      # 整形 -> ファイルへ出力
      cat <json-file> | jq > <file-name>.json

      # キーでフィルター
      cat <json-file> | jq '.["<key>"]'

      # 配列から該当のキーの値を取得する
      cat <json-file> | jq '.[]["<key>"]'

      ## key, value, length
      ### keys
      # 配列から該当のキーの値を取得する
      cat <json-file> | jq 'keys'

      # -c を付けると、keyの配列が一行で表示される
      cat <json-file> | jq -c 'keys'

      ### has
      # そのkeyがあればtrue, なければfalseを返す
      cat <json-file> | jq 'has("<key?>")'

      ### value
      # .[] を指定すると、valueの一覧が取得できる
      cat <json-file> | jq '.[]'

      ## その他、型チェックなど
      ## それぞれの値について、型のチェックができる
      ```
    JQ_FILE

    TEST_MYSQL_FILE_CONTENT = <<~MYSQL_FILE
      ---
      tags: ["CLI", "External Command", "DB", "CLI client"]
      ---
      ## mysql-client
      # TODO: mysql のmemo はまた別のところに置く
      #       docs/db/mysql/ など
      ### データベースの探索
      ```
      # データベースの一覧を取得
      show databases;

      # 操作するデータベースを指定
      use <database-name>;

      # テーブルの一覧を取得
      show tables;

      # カラム名を取得
      SHOW columns FROM <table-name>;

      # テーブルのレコード件数を取得
      SELECT count(*) FROM <table-name>;
      ```

      ### ソート
      ```
      SELECT * FROM departments ORDER BY dept_no;
      ```
    MYSQL_FILE

    TEST_ZOXIDE_FILE_CONTENT = <<~ZOXIDE_FILE
      ---
      tags: ["CLI", "External Command", "Modern CLI", "Directory Navigation"]
      ---
      ## zoxide: ナイスなcdコマンド
      ```bash
      ## ドキュメントやヘルプ
      ## z -hやman zだとドキュメントが参照できない
      man zoxide
      zoxide --help

      ## 記憶させたパスの消去
      # zoxide editで記憶させたパスの一覧が表示される
      zoxide edit

      ```
      ## 補足
      - zoxide editで表示されるパス一覧とzoxide query -lで表示されるパスの一覧が一致しない
      - たぶん、query -lの方は、存在しないパスは大体表示しないようにしてるっぽい
          - zoxide query -lから存在しないパスを抜き出そうとしたのだけど...
    ZOXIDE_FILE

    TEST_SQL_FILE_CONTENT = <<~SQL_FILE
      ---
      tags: ["DB", "SQL"]
      ---
      ## SQL: データベースを操作するための言語
      ### 例
      ```sql
      -- テーブルを消去する
      DROP TABLE [IF EXISTS] <table_name>;
      ```

      ### SQLの実行順序
      - FROM, WHERE, GROUP BY, HAVING, SELECT, (ORDER BY)
    SQL_FILE

    TEST_TIMEZONE_FILE_CONTENT = <<~TIMEZONE_FILE
      ---
      tags: ["DB", "SQL", "CLI", "SQLite3", "Timezone"]
      ---
      # Timezone: SQLite3におけるタイムゾーンの扱い
      - 日付型がないそう
      - UTCからローカルの時間に変換する場合は次のコマンドを使用する
      ```sql
      SELECT DATETIME('now', 'localtime')
      ```
    TIMEZONE_FILE

    TEST_BRANCH_FILE_CONTENT = <<~BRANCH_FILE
      ---
      tags: ["CLI", "git", "Branching and Merging"]
      ---
      - branch: ブランチの作成など
      ```bash
      # 基本: ブランチの作成
      git branch <branch>

      # 特定のコミット・ブランチから新しいブランチを作成するが、そのブランチには切り替えない場合
      git branch <branch> <commit>

      # ブランチを新規作成して、そのブランチに切り替えるならgit switchが使える
      git switch -c <branch>
      ```
    BRANCH_FILE

    TEST_CONFIG_FILE_CONTENT = <<~CONFIG_FILE
      ---
      tags: ["CLI", "git", "Setting"]
      ---
      - gitのアカウント情報などの確認
      ```bash
      git config -l
      ```

      - ローカルのgitアカウント作成
      ```bash
      git config --local user.name "<username>"
      git config --local user.email "<email>"
      ```

      ```bash
      # テキストエディタをneovimにする
      git config --global core.editor 'nvim'

      # テキストエディタをVimにする
      git config --global core.editor 'vim -c "set fenc=utf-8"'
      ```
    CONFIG_FILE

    TEST_DIFF_FILE_CONTENT = <<~DIFF_FILE
      ---
      tags: ["CLI", "git", "Basic Snapshotting", "Comparison Version", "Patching"]
      ---
      ## git diff: 差分を取る
      - 例
      ```bash
      # stagedしたファイルのdiff
      git diff --cached

      # ファイル名だけ取得
      git diff --name-only

      # git diff を標準出力に書き出す
      git --no-pager diff

      # なお、`--no-pager`は`git`コマンド全体で使える。
      git --no-pager <subcommand> <options>

      # 直前のコミットとdiffをとる
      # patchファイルを作成するときなどに使う
      git diff HEAD^ HEAD

      # patchファイルを作成
      git diff HEAD^ HEAD > patch.diff
      ```
    DIFF_FILE

    TEST_GIT_FILE_CONTENT = <<~GIT_FILE
      ---
      tags: ["CLI", "git", "documentation"]
      ---
      - git
      ## ドキュメント
      https://git-scm.com/about
          - git用のTUIなどの一覧が載っている
    GIT_FILE

    TEST_LOG_FILE_CONTENT = <<~LOG_FILE
      ---
      tags: ["CLI", "git", "Branching and Merging", "Inspection Version"]
      ---
      - 基本的なログ表示
      ```bash
      git log --oneline
      ```

      - ブランチの分岐を視覚的に表示
      ```bash
      git log --graph --oneline --all
      ```

      - 特定のファイルの変更履歴
          - ファイル名の変更があっても、その前のコミットログまで追うことができる
      ```bash
      git log --follow -- filename
      ```

      - developにはない現在のブランチのみのコミットを表示する
      ```bash
      git log develop..HEAD

      # -p で差分も確認できる
      git log -p develop..HEAD

      # ここからmergeコミットを取り除くには
      git log --no-merges develop..HEAD

      # tig でも同様
      tig -p --no-merges develop..HEAD
      ```
    LOG_FILE

    TEST_CHECKOUT_FILE_CONTENT = <<~CHECKOUT_FILE
      ---
      tags: ["CLI", "git", "Branching and Merging", "legacy"]
      ---
      ## git checkout: git restore + git switchの機能があるgit CLI
      ## `git checkout`から`git switch`, `git restore`へ
      - `git checkout`の役割
          - ブランチの切り替え
          - 新規ブランチの作成
          - ファイルの復元
          - コミットのチェックアウト

          -> これらを`git switch`か`git restore`へ
    CHECKOUT_FILE

    TEST_PUSH_FILE_CONTENT = <<~PUSH_FILE
      ---
      tags: ["CLI", "git", "Sharing and Updating Projects"]
      ---
      - 現在チェックアウトしているブランチをpushする
      ```bash
      # 最もシンプルな方法
      git push origin HEAD
      # 上流ブランチ(upstream)が設定済みならgit push でOK
      git push
      # 最初に-uを付けて上流を設定しておけばいい
      git push -u origin HEAD
      ```

      ## 上流ブランチ(Upstream Branch)
      - ローカルブランチが追跡(トラッキング)しているリモートブランチのこと
      ```bash
      ## 上流ブランチの設定方法
      # -u(--set-upstream)オプションを追加する
      git push -u origin <branch-name>

      ## 現在のブランチが上流ブランチに設定されているかどうかを確認
      git rev-parse --abbrev-ref @{upstream}
      # -> 未設定の場合はエラーになる
      ```
    PUSH_FILE

    TEST_RESET_FILE_CONTENT = <<~RESET_FILE
      ---
      tags: ["CLI", "git", "Basic Snapshotting"]
      ---
      ## git reset
      - resetとrevertの違い
          - reset -> コミットログが残らない
          - revert -> コミットログが残る

      - featureブランチで直前のコミットを取り消す
      ```bash
      git reset --soft HEAD^
      ```
    RESET_FILE

    TEST_REV_PARSE_FILE_CONTENT = <<~REV_PARSE_FILE
      ---
      tags: ["CLI", "git", "Plumbing Commands"]
      ---
      - rev-parse
          - "Pick out and massage parameters"というporcelain command

      - `git rev-parse --show-toplevel`
          - 対象のgitリポジトリの第一階層のディレクトリを取得できるコマンド
          - このコマンドをスクリプトで使用する際の注意点
          1. gitリポジトリ外で実行するとエラーになる
          2. worktree内での実行、シンボリックリンク経由による実行、サブモジュール内での実行

          - 改善版
      ```bash
      # Add Error Handling
      REPO_ROOT=$(git rev-parse --show-toplevel 2>/dev/null) || {
        echo "Error: not inside a git repository" >&2
        exit 1
      }

      TARGET_PATH="$REPO_ROOT/path/to/target"
      ```

      - なお、gitに依存したくない場合はこちら
      ```bash
      SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
      REPO_ROOT="$(cd "$SCRIPT_DIR/path/to/target" && pwd)"
      ```
    REV_PARSE_FILE

    TEST_UPSTREAM_FILE_CONTENT = <<~UPSTREAM_FILE
      ---
      tags: ["git", "Sharing and Updating Projects", "Branching and Merging", "Option"]
      ---
      ## upstream: 追跡ブランチ

      ```bash
      ## git pushするときに-u(--set-upstream) originを付けると、そのブランチは追跡ブランチとなる
      git push -u origin feature/foobar
      # -> 次回以降はgit pushだけでpushできる

      ## 追跡ブランチが設定されているかどうかを確認するには
      git branch -vv
      # -> 三番目の項目に[origin/feature/foobar]などと表示されていれば、そのブランチは追跡ブランチ
      ## コマンドで抽出するなら:
      git branch -vv | grep '[origin/'

      ## 追跡ブランチを取り消すには
      git branch --unset-upstream develop

      ## ただし、git pullするときにorigin developを追加する必要がある
      git pull origin develop
      ```
    UPSTREAM_FILE

    TEST_DATA_EXCHANGER_FILE_CONTENT = <<~DATA_EXCHANGER_FILE
      ---
      tags: ["How to", "Network"]
      ---
      ## 概要
      - パソコン間でファイルの送受信をしたいときなど

      ### 送り手側
      1. ncで送信する
      ``` sh
      # -l でリスナーモードにする
      # ポート番号は任意のものを使用する。一旦8888とする。
      cat file.txt | nc -l 8888

      # 画像などは多分こっちがいい
      nc -l 8888 < file.jpeg
      ```

      2. 送信側IPアドレスを調べる
      ``` sh
      ifconfig | grep "inet "
      ```

      ### 受け手側
      1. ncで受信する
      ``` sh
      nc [送り手川のIPアドレス] 8888 > received.txt
      ```
    DATA_EXCHANGER_FILE

    TEST_LINE_NUMBER_FILE_CONTENT = <<~LINE_NUMBER_FILE
      ---
      tags: ["bash", "CLI", "行数", "表示", "文字列処理", "how-to"]
      ---
      ## Line Number: 行数の表示を行うbashのCLI
      1. 全行に番号を付ける場合`cat -n`
      ```bash
      cat -n foo.txt
      ```

      2. 空行を除いて表示`nl`
      ```bash
      nl foo.txt
      ```

      3. スクロースしながら表示`less -N`
      ```bash
      less -N foo.txt
      ```
    LINE_NUMBER_FILE

    TEST_SERVER_FILE_CONTENT = <<~SERVER_FILE
      ---
      tags: ["How to", "Network"]
      ---
      - server: 簡易的なWebサーバーを起動させる方法
      ```bash
      # ruby
      ruby -rwebrick -e 'WEBrick::HTTPServer.new({:DocumentRoot => "./"}).start'

      # python
      python3 -m http.server 8000
      ```
    SERVER_FILE

    TEST_AWK_FILE_CONTENT = <<~AWK_FILE
      ---
      tags: ["bash", "CLI", "awk", "text", "edit"]
      ---
      ## awkの基本
      パターンにマッチした行に対してアクションを実行する
      ```
      pattern1 { action1 }
      pattern2 { action2 }
      ```

      ## ビルトイン関数
      - substr
      strの一部を抽出する
      ```
      substr(str, start[, length])
      ```

      ## オプション
      - `-v`: awkから参照可能な変数を指定する

      ## セパレーター
      - FS: 入力時のフィールドセパレーター
          - デフォルトは空白文字で、デフォルトだとタブや改行文字もセパレーターとして認識されるとのこと

      - RS: 入力時のレコードセパレーター
          - デフォルトは改行文字


      ## 例
      - 長い行を削除してファイルを表示する
      ```bash
      cat error.log | awk 'length($0) <= 100 { print $0 }'
      ```

      - フィールドセパレーターをタブ文字に指定する
      -
      ```bash
      memo tags -c | awk -v FS="\t" '$1 == 1 { print $2 }'
      ```
    AWK_FILE

    TEST_EBNF_FILE_CONTENT = <<~EBNF_FILE
      ## EBNF: 拡張バッカス・ナウア記法
      ### 概要
      - 文脈自由文法を定義するのに使う
      - 連接、選択、繰り返しと非終端記号・終端記号から成り立つ
          - Sequence, Selection, Repetition(Iteration)

      ### 記号の意味
      - =: 定義
      - ,: 連結
      - |: 選択(区切り)
      - { ... }: 繰り返し(０回以上の繰り返し)
      - ( ... ): グループ化
      - ;: 終端
      - " ... ": 終端記号
      - (* ... *): コメント
      - [ ... ]: オプション (０回または１回の繰り返し)
      - ' ... ': 終端記号(二重引用符と入れ子になった場合に使う)

      ### 例
      - 空白なしの四則演算の場合
      ```ebnf
      expr   = term , { ( "+" | "-" ) , term } ;
      term   = factor , { ( "*" | "/" ) , factor } ;
      factor = number | "(" , expr , ")";

      number = digit , { digit } ;
      digit  = "0" | "1" | "2" | "3" | "4" | "5" | "6" | "7" | "8" | "9" ;
      ```
    EBNF_FILE

    TEST_ARRAY_FILE_CONTENT = <<~ARRAY_FILE
      ---
      tags: ["JavaScript", "配列", "データ構造"]
      ---
      - Array
      ```javascript
      # 配列の最後の値を取得するのにat() が使えるようになった
      arr.at(-1);

      # 配列の内、最後だけを取り除く場合slice() が使える
      arr.slice(0, -1)
      ```
    ARRAY_FILE

    TEST_JSDOC_FILE_CONTENT = <<~JSDOC_FILE.freeze
      ---
      tags: ["JavaScript", "Annotation", "Notation"]
      ---
      ## JSDoc の書き方
      ```javascript
      ## Array
      # ex.1
      /** @type {Array<number>} */

      # ex.2
      /**
       * URL の文字列を処理する
       *#{' '}
       * @param {Array<string>} urls - URL の文字列#{' '}
       */
       const processUrls = (urls) => processedUrls;

       ## string
       ### 先頭のアルファベットは小文字のはず
      /**
       * string か boolean
       *
       * @type {(string | boolean)}
       */
      var sb;
      ```
    JSDOC_FILE

    TEST_NPM_FILE_CONTENT = <<~NPM_FILE
      ---
      tags: ["JavaScript", "Package Manager", "Setting", "CLI"]
      ---
      - npm: パッケージマネージャー
      ```bash
      ## グローバルにインストールしたコマンドの確認
      npm list -g

      ## こちらの方が見やすい場合があるかも
      npm list -g --depth=0

      ## npx: ローカルかリモートのnpmパッケージを実行
      ## -> pnpm dlxと違いローカルのパッケージを使用して実行することもあるみたい
      npx jest
      ```
    NPM_FILE

    TEST_PNPM_FILE_CONTENT = <<~PNPM_FILE
      ---
      tags: ["JavaScript", "Package Manager", "Setting", "CLI"]
      ---
      - pnpm: パッケージマネージャー
      ```bash
      ## exec: プロジェクトのスコープでコマンドを実行
      pnpm exec textlint

      ## 他のコマンドと被らなければexecは省略可能
      pnpm textlint

      ## pnpm dlx (alias pnpx): レジストリから直接取得し、コマンドを実行
      ## dlx => execにするには、該当のパッケージをpnpm addで追加すればよい
      pnpx create-vue my-app
      pnpm dlx create-vue my-app
      # ドキュメントにはpnxのaliasesがpnpm dlx, pnpxとあるが、pnxだけが今の環境だと動かない
      # ref: https://pnpm.io/ja/cli/pnx

      # パッケージのインストール
      # バージョンを正確に指定するには--save-exact, -Eを使う
      pnpm add -E tsx
      # コマンドのグローバルインストールも可能
      pnpm add -g textlint

      # グローバルコマンドのリストを確認
      pnpm list -g

      # そしてアンインストールする場合
      pnpm uninstall -g textlint
      ```

      ## 設定: pnpm-workspace.yaml
      ```yaml
      allowBuilds:
        # JavaScriptのバンドラーを有効にする
        esbuild: true
      # キャレットを付けず、正確なバージョンをpackage.jsonに記載する
      saveExact: true
      # パッケージが公開されてから指定した時間(分)以上経過しないと、そのパッケージをインストールできないようにする。
      # デフォルトは1440分(１日)
      minimumReleaseAge: 1440
      ```
    PNPM_FILE

    TEST_NAMING_CONVENTION_FILE_CONTENT = <<~NAMING_CONVENTION_FILE
      ---
      tags: ["命名規則", "引数"]
      ---
      ## 命名規則
      - プログラミングで大事な命名の、その規則や習慣について

      - 対になっている
          - synonym antonym dictionaryがあったらいいかも
          Entry <-> Collection

      ### 引数の命名規則: arguments
      - argc(Argument Count)
          - 引数の数を表す
          - 慣用上、C, C++などで使われる

      - argv(Argument Vector)
          - 引数の要素(文字列の配列)を表す
          - 慣用上、C, C++などで使われる

      - args(Arguments)
          - 引数全体を表す
          - 慣用上、JavaやPythonで使われる
    NAMING_CONVENTION_FILE

    TEST_LANG_PYTHON__FILE_CONTENT = <<~LANG_PYTHON__FILE
      ---
      tags: ["Python", "for文", "tips"]
      ---
      ## Tips: Pythonの書き方・使い方
      ### for文
      - `for ... in [sequence]`の形式で使う
          - [sequence]は文字列、リスト、タプルなど
      - 数値を伴うfor文は`for ... in range(i, j [, setp])`を使う
          - iが省略された場合は0から始まる
          - jはrangeの中に含まない
              - 従って、`range(5)` => `0, 1, 2, 3, 4`となる
    LANG_PYTHON__FILE

    TEST_ARGUMENTS_FILE_CONTENT = <<~ARGUMENTS_FILE
      ---
      tags: ["Ruby", "引数", "TODO"]
      ---
      ## Arguments: Rubyの引数の取り扱いについて
      - キーワード引数
      ```ruby
      ### 出典: https://www.ruby-lang.org/ja/news/2019/12/12/separation-of-positional-and-keyword-arguments-in-ruby-3-0/#what-is-deprecated
      ## キーワード引数を渡したい場合は次の形式にすべき
      foo(k: expr)
      foo(**expr)

      ## キーワード引数を受け取りたい場合は次の形式にすべき
      def foo(k: default)
      def foo(k:)
      def foo(**kwargs)
      ```
    ARGUMENTS_FILE

    TEST_ASSIGNMENT_FILE_CONTENT = <<~ASSIGNMENT_FILE.freeze
      ---
      tags: ["Ruby", "配列", "演算子式", "初期化"]
      ---
      ## assignment: Rubyの代入式
      - 参照(api-docs): https://docs.ruby-lang.org/en/master/syntax/assignment_rdoc.html#abbreviated-assignment

      ### 初期化子
      ```ruby
      # a が偽か未定義ならば1を代入。
      a ||= 1#{'         '}
      ```
    ASSIGNMENT_FILE

    TEST_BUNDLE_FILE_CONTENT = <<~BUNDLE_FILE
      ---
      tags: ["CLI", "Ruby", "Project Manager", "Dependency Management"]
      ---
      ## bundle: パッケージの依存関係を管理するためのCLIアプリ

      ### コマンドの一覧を見る方法(zsh)
      ```zsh
      # gemと打った後、スペースを一つ入れてTabを押すと、サブコマンドの一覧が見れる
      bundle <TAB>
      ```

      ### プロジェクトの作成
      ```bash
      # Gemfileを作成する
      bundle init

      # 使いたいパッケージを追加する
      bundle add minitest

      # 作成されるGemfileに使いたいパッケージを記載してもいい
      gem "rails", "~>8.1"

      # パッケージをインストールする
      bundle install
      ```

      ### プロジェクトごとに使用するコマンド
      ```bash
      # そのプロジェクトの全てのgemを確認する
      bundle show

      # そのプロジェクトのパッケージを読み込んだ状態でirbにログインする
      bundle exec irb
      ```

      ### rakeとbundle exec rakeの違い
      - `rake` -> システムにインストールされた`rake`を使う
      - `bundle exec rake` -> Gemfile.lockで固定されたバージョンの方の`rake`を使う

      ### bundle gem
      ```bash
      # rubygem を作るための雛形を作成するコマンド
      # <name> -> . とすればカレントディレクトリが指定される
      # Gemfile や README が既にあると、上書きしていいかどうか聞かれる
      bundle gem <name>
      ```

      ### bundler/gem_tasks
      ```ruby
      # Rakefileでbundler/gem_tasksをインポートすると、build, release, installなどが行える
      require "bundler/gem_tasks"
      ```
    BUNDLE_FILE

    TEST_COMPARE_FILE_CONTENT = <<~COMPARE_FILE
      ---
      tags: ["Ruby", "比較"]
      ---
      ## Rubyオブジェクトの比較の仕方
      - 趣旨: 言語やそのオブジェクトによって値の比較方法が特殊だったりするので
          - JavaScriptの===や!= nullとか...言語によるので
          - Rubyの中で特筆すべき比較方法を書いておく場所

      - Setの比較
          - ==について
              1. どちらもSetオブジェクトであること
              2. 要素が同数であること
              3. 全ての要素が等しいこと
    COMPARE_FILE

    TEST_INDEX_FILE_CONTENT = <<~INDEX_FILE
      ---
      tags: ["Ruby", "Idiom"]
      ---
      ## Index in Ruby: Rubyでのインデックスの取り扱い
          - 取り扱いによく迷うので

      ### 方針
      #### each_with_index => with_indexを使う
      - rubocopで修正される
      - with_indexは引数をとって、その引数から数え始めることができる(offset argument)

      ### 例
      ```ruby
      str_arr = ['foo', 'bar', 'baz']

      ## インデックスの開始を１に定めた場合
      str_arr.map.with_index(1) do |s, i|
        p s, i
      end
      # => "foo", 1, "bar", 2, ...
      ```

      ### injectと同時に使用する場合
      - resultか真ん中のオブジェクトに割り当てられる値が何かバグったから違う方法で書いた方がいいかも
          - 書くとしたら`[1, 2, ...].map.with_index.inject(0) { |result, (item, index)| ... }`とする
    INDEX_FILE

    TEST_MODULE_FILE_CONTENT = <<~MODULE_FILE
      ---
      tags: ["Ruby", "TODO"]
      ---
      ## Rubyとモジュール
      - TODO: クラスのときのように一通りまとめてみること

      ## Module#module_function
      - メソッドをモジュール関数にする
      - モジュール関数とは、プライベートメソッドかつモジュールの特異メソッドであるメソッドのことをいう
          - メモ
              - モジュール内にインスタンスメソッドを定義した場合、includeはできるが、FooModule.bar_methodのようなメソッドの指定ができない
              - そのため、モジュールをincludeせずに直接指定してモジュールを利用するには特異メソッドにする必要がある
              - そこでこのmodule_functionを使う
    MODULE_FILE

    TEST_RAKE_FILE_CONTENT = <<~RAKE_FILE
      ---
      tags: ["Ruby", "Task Runner"]
      ---
      - rake: タスクランナー
      ```bash
      # タスクの一覧を表示する
      rake -T
      ```
    RAKE_FILE

    TEST_RUBY_FILE_CONTENT = <<~RUBY_FILE
      ---
      tags: ["Ruby", "CLI", "documentation"]
      ---
      ## Ruby
      - manコマンドでCLIのrubyコマンドの使い方を見ることができる
          - テストで何が行われているかとか、ワンライナーの書き方とかで参考になるかも
      ```bash
      man ruby
      ```
    RUBY_FILE

    TEST_STRING_FILE_CONTENT = <<~STRING_FILE
      ---
      tags: ["Ruby", "string", "Creation", "Concatenation", "データ構造"]
      ---
      # String: 文字列クラスについて

      ## 文字列の結合
      - `+, <<, concat`について、
          - <<, concatは破壊的変更である
              - サイズの大きいデータを生成するときなどに使う
              - `# frozen_string_literal: true`が指定されていると使えない

          1. <<: 文字列を破壊的に連結する
              ```ruby
              str = "foo"
              # => "foo"
              str << "bar"
              # => "foobar"
              ```

          2. concat: 複数の文字列を破壊的に連結する
              ```ruby
              str = "foo"
              # => "foo"
              str.concat "bar", "baz"
              # => "foobarbaz"
              str
              # => "foobarbaz"
              ```

          3. +: 元の文字列からその複製を返す
              - 文字列がfrozenされていても使える
              - パフォーマンスが悪くなるので、サイズの大きい文字列の生成をする際には注意すること
    STRING_FILE

    TEST_TYPE_CHECK_FILE_CONTENT = <<~TYPE_CHECK_FILE
      ---
      tags: ["Ruby", "型検査"]
      ---
      ## Ruby型検査
      - テストコード
      ```ruby
      ## 配列の要素が全て同じなら真が戻り値になる
      ## Array#all?に検査したい型を入れる
      require "minitest/expectations"

      expected = seeds.all?(Memo::Model::Seed)

      _(expected).must_equal(true)
      # => true
      ```
    TYPE_CHECK_FILE

    TEST_TEST_ASSERTION_FILE_CONTENT = <<~TEST_ASSERTION_FILE
      ---
      tags: ["テストコード"]
      ---
      ## テストアサーションについて
      - いつもexpectedとactualを逆に書いている気がする......。
      - 文献がいつもexpectedとactualが逆なような......

      ### 期待値と実際の値
      - expected(期待値): テストを実行する側が、こうあるべきとして定義する値
      - actual(実際の値): テストを実際に実行して得られる値

      ### Ruby
      minitestのassert, specは次の順番でactual, expectedを書く
      ```ruby
      ### assert
      assert_equal expected, actual

      ### expectation
      _(actual).must_equal(expected)
      ```
    TEST_ASSERTION_FILE

    TEST_FORMAT_FILE_CONTENT = <<~FORMAT_FILE
      ---
      tags: ["meta", "format"]
      ---
      ## format: メモフォルダをtextlintでフォーマットするための準備
      ```bash
      # textlintと日本語のスペース関連のプリセットをグローバルにインストール
      pnpm add -g textlint textlint-rule-preset-ja-spacing

      # ファイル名は必ず引用符で括る必要がある(自分の環境だけ？)
      textlint --preset preset-ja-spacing "README.md"
      ```
    FORMAT_FILE

    TEST_BUFFER_FILE_CONTENT = <<~BUFFER_FILE
      ---
      tags: ["neovim", "buffer", "Command Line Mode"]
      ---
      ## buffer

      ### バッファの切り替え
      ```
      # 次のバッファへ
      :bn(:bnext)

      # 前のバッファへ
      :bp(:bprevious)

      # 直前のバッファへ
      :b#

      # バッファの番号を指定して移動する
      :b <number>
      ```

      ### バッファの一覧を確認する
      ```
      :ls
      ```
    BUFFER_FILE

    TEST_COMMENTING_FILE_CONTENT = <<~COMMENTING_FILE
      ---
      tags: ["neovim", "Comment Out", "documentation"]
      ---
      ## commenting: コメントアウトなどの操作
          1. ビジュアルモードでgcと打つと大体コメントアウトできる
          2. ノーマルモードでgccと打つとその行だけコメントアウトできる

      ## ドキュメントの探し方
      ```
      # ドキュメントはcommenting で検索する
      :h commenting
      ```
    COMMENTING_FILE

    TEST_KEYMAP_FILE_CONTENT = <<~KEYMAP_FILE
      ---
      tags: ["neovim", "keymapping"]
      ---
      ## keymap
      - ドキュメント
          - 例えばCTRL-Aなら:h | ^a
              -　または:h | CTRL-A

      ## noremap, silentの意味
      - noremap
          - 他のショートカットキーの設定に連鎖させないようにする
      - silent
          - キーの実行時に、画面下のコマンドラインに実行コマンドやメッセージを表示させない

      # 例
      ```
      -- 次のバッファへ移動 (Tab)
      vim.api.nvim_set_keymap('n', '<Tab>', ':bnext<CR>', { noremap = true, silent = true })
      -- 前のバッファへ移動 (Shift+Tab)
      vim.api.nvim_set_keymap('n', '<S-Tab>', ':bprevious<CR>', { noremap = true, silent = true })
      ```

      ## keymapの重複を調査する
      ```
      # checkhealthを実行すろと、which-keyプラグインの方でkeymapの重複を調べてくれる
      :checkhealth

      # コマンドラインモードでkeymapの詳細を調べる
      :verbose map <your-keybinding>
      # 例
      :verbose map <C-b>
      :verbose nmap <leader>f
      ```
    KEYMAP_FILE

    TEST_LSPCONFIG_FILE_CONTENT = <<~LSPCONFIG_FILE
      ---
      tags: ["neovim", "plugin", "lsp"]
      ---
      ## nvim-lspconfig
      - ドキュメント: https://github.com/neovim/nvim-lspconfig
          - `:help lspconfig-all`で各LSP serverの設定が見れる
    LSPCONFIG_FILE

    TEST_NETRW_FILE_CONTENT = <<~NETRW_FILE
      ---
      tags: ["neovim", "plugin", "builtin"]
      ---
      ## netrw: 組み込みファイラ
      - 起動
      ```
      :Ex
      ```

      - 表示モード切り替え
      <kbd>i</kbd>
          - thin -> long -> wide -> tree
          - * このdotfilesではデフォルトの表示モードをtreeにしてある

      - 新しいタブで開く
      <kbd>t</kbd>
    NETRW_FILE

    TEST_VIM_PACK_FILE_CONTENT = <<~VIM_PACK_FILE
      ---
      tags: ["neovim", "plugin", "builtin", "documentation"]
      ---
      ## vim.pack
      - neovim組み込みのプラグインマネージャー
      - ドキュメント
      :h vim.pack | only
    VIM_PACK_FILE

    TEST_READ_ONLY_FILE_CONTENT = <<~READ_ONLY_FILE
      ---
      tags: ["neovim", "read-only"]
      ---
      ## 閲覧モードなど
      - 編集不許可の`-M`オプションを付けると便利。neovimでも同様。余計なキーを押したときに編集が不可能になる。
      ```
      nvim -M error.log
      ```

      - 読み取り専用にする場合は`-R`オプションを付けるなど。
      ```
      vim -R error.log
      ```
    READ_ONLY_FILE

    TEST_SCRIPT_FILE_CONTENT = <<~SCRIPT_FILE
      ---
      tags: ["neovim"]
      ---
      ## Neovim のスクリプト作成
      ```
      # 組み込み関数のリスト
      :help function-list
      # 組み込み関数の詳細
      :help vimscript-functions

      # 定義へ移動、元のページに戻る
      ## Ctrl+] でそのキーワードの詳細へ移動する
      ## Ctrl+T, Ctrl+O で元の場所に戻る
      ```

      ## スクリプトを実行
      ```
      # コマンドラインモードで%lua と打つと、そのバッファがluaで実行される
      # line() などの組み込みコマンドはvim.fn.line() などとする必要がある
      :%lua

      # または-l オプションを付けて実行する
      nvim -l script.lua

      # スクリプトの作成・デバッグ
      # -u で設定ファイルを指定して読み込む
      nvim -u script.lua <filename>

      # 例
      ## keymap.lua を読み込んで files.js を編集する
      nvim -u keymap.lua files.js
      ```

      - 注意: デフォルトの設定ファイルは読み込まれなくなってしまう
      - swapfileに関する警告が出るので、swapfile = falseを追加しておくといい
      ```lua
      vim.opt.swapfile = false
      ```
    SCRIPT_FILE

    TEST_NEOVIM__FILE_CONTENT = <<~NEOVIM__FILE
      ---
      tags: ["neovim", "Tips", "Motion"]
      ---
      ## tips
      `:messages`で過去のメッセージが見れる

      - カーソルを合わせている単語の定義・実装をポップアップで表示する
          - `Ctrl + k`を押す
          - blink.cmpによるもの

      - グローバル変数vimの中の変数の見方
      :lua vim.print(vim.<variables>)
      # 例: vim.pack のパッケージ一覧の見方(WIP)
      :lua vim.print(vim.pack.get({}, {'name'}))

      - 末尾の半角スペースを消去する
      `%s/ $//g`

      - undo, redo
          - undo: u
          - **redo: <C-R>**


      - word-motion: 単語単位の移動
          - https://vim-jp.org/vimdoc-ja/motion.html#word-motions
          - `w`だけでなく、`W`や`e`でも移動できる

      - object-motion: オブジェクト単位での移動
          - https://vim-jp.org/vimdoc-ja/motion.html#object-motions
          - `)`や`]]`で移動できる

      - 連番の作成
          - ドキュメント: h | ^a
              - help | CTRL-Aと同じ意味
      1. 一行ごとに0を置く
      2. 矩形ビジュアルモード(<C-v>)で、数字を選択する
      3. g<C-a>で連番になる
          - 最初から連番だと、次は二の倍数の連番になる
    NEOVIM__FILE

    TEST_REACT_FILE_CONTENT = <<~REACT_FILE
      ---
      tags: ["Frontend"]
      ---
      ## React: フロントエンドライブラリ・UIフレームワーク
      ### Container / Presentational Component
      - Container Component
          - データ取得・状態管理・ビジネスロジック
          - UIを持たず、Presenterにpropsを渡して描画を委譲する

      - Presentational Component
          - UIを担当する
          - propsでデータとコールバックを受け取り、描画するだけ

      - 組み合わせ方
      ```
      # PresenterにContainer Componentを渡さないこと
      Container
      └─ Presenter
      ```
    REACT_FILE

    TEST_DOCKER_COMPOSE_FILE_CONTENT = <<~DOCKER_COMPOSE_FILE
      ---
      tags: ["Docker"]
      ---
      - docker-compose.yml
      ## 書式
      ```
      ## 左側がホスト側、右側がコンテナ側
      ## ホスト側のディレクトリ・ファイルをコンテナ側にマウントする
          volumes:
            - ./html:/usr/share/nginx/html
      ```
    DOCKER_COMPOSE_FILE

    TEST_EDITORCONFIG_FILE_CONTENT = <<~EDITORCONFIG_FILE
      ---
      tags: ["formatter"]
      ---
      - editorconfig
          - リポジトリのトップに.editorconfigを作成しておけばファイルのフォーマットが簡単にできる
          - サイトURL: https://editorconfig.org/
          - VimとNeovimは標準でサポートされている
    EDITORCONFIG_FILE

    TEST_MISE_FILE_CONTENT = <<~MISE_FILE
      ---
      tags: ["toml", "duplicated filenames", "Tips"]
      ---
      ## mise.md
      ### mise.toml
      - mise.tomlを読み取る順番(抜粋)
          - ~
          - .config/mise.toml        (local)
          - .cinfig/mise/config.toml (dotfiles)
          - ~

      ### install
      ```bash
      # mise install でそれぞれのmise.toml をみてパッケージをインストールする
      mise install
      ```
    MISE_FILE

    TEST_SHELL_BASH__FILE_CONTENT = <<~SHELL_BASH__FILE
      ---
      tags: ["bash", "builtin", "documentation"]
      ---
      ## SHELL BUILTIN COMMANDS: 組み込みコマンド
      - ドキュメント
          - 組み込みコマンドのドキュメントはman bashのSHELL BUILTIN COMMANDSに記載がある
          - 例えば、cd, command, alias
      ```bash
      man bash
      ## ^を付けないと結構いっぱい出てくる
      /^SHELL BUILTIN COMMANDS
      ```

      ## builtinコマンドと外部コマンド
      - bashには組み込みコマンドと外部コマンドがある
      - `ls`などは外部コマンドである。
          - coreutils(GNU/Linux)かmacOSのシステムユーティリティとして提供されている外部コマンド
    SHELL_BASH__FILE

    TEST_EXPANSION_FILE_CONTENT = <<~EXPANSION_FILE
      ---
      tags: ["bash", "expansion"]
      ---
      ## EXPANSION: bashのコマンドや変数の展開
      ### ドキュメント
      EXPANSIONという章がある。次のように検索すればその章に行ける
      ```
      /^EXPANSION
      ```

      ### 展開の一覧(抜粋)
          - コマンド展開: Command Substitution
          - パラメーター展開: Parameter Expansion
          - プロセス置換 (Process Substitution)
          - 算術展開(Arithmetic Expansion)

      ### コマンド展開: Command Substitution
      - 次のようにしてコマンドを展開する
      ```
      $(command)
      # or
      `command`
      ```

      - *補足
      man bashの中で、Substitutionを全部大文字にしてSUBSTITUTIONで検索しても見つからない。

      ### パラメーター展開: Parameter Expansion
      - '$'がパラーメーター展開、コマンド展開、算術展開の橋渡しをする
      - '{}'(ブレース)で囲まなくてもいいけど、他の文字列と混同することを防ぐ役割がある

      ```
      ## man bashの Parameter Expansionの冒頭からの引用
      > The `$' character introduces parameter expansion, command substitution, or arithmetic expansion.
      > The parameter name or symbol to be expanded may be enclosed in braces, which are optional but serve to protect
      > the variable to be expanded from characters immediately following it which could be interpreted as part of the name.
      ```

      ### プロセス置換 (Process Substitution)
      - 構文
          - listの実行結果を、ファイルのように扱うことができる
      ```bash
      <(list)
      ```
      または、
      ```bash
      >(list)
      ```

      #### 例
      - diffなどの、引数としてファイルを要求するコマンドに使用する
      ```bash
      diff <(list) <(list)
      ```

      #### 補足
      プロセス置換は、実行されたコマンドの出力をファイル記述子と関連づける。echoを使うと関連づけられたファイル記述子の番号が確認できる。
      ```bash
      $ echo <(ls)
      ```
      ### 算術展開(Arithmetic Expansion)
      - 簡単な計算をするときに便利
      ```bash
      # ドルマークに普通のカッコを二重にして付ければいい
      $((expression))

      # echoによる算術展開の例
      echo $((124 / 8))
      => 15
      ```
    EXPANSION_FILE

    TEST_PARAMETER_EXPANSION_FILE_CONTENT = <<~PARAMETER_EXPANSION_FILE
      ---
      tags: ["bash", "expansion"]
      ---
      - Parameter Expansion
          - `$`がパラメーターの展開に使われる
    PARAMETER_EXPANSION_FILE

    TEST_OPERATOR_FILE_CONTENT = <<~OPERATOR_FILE
      ---
      tags: ["bash", "documentation", "operator", "syntax"]
      ---
      ## 演算子

      ## ドキュメントの探し方
      ```bash
      # SHELL GRAMMAR
      # => Lists
      # の節にドキュメントがある
      man bash
      /SHELL GRAMMAR
      /  Lists
      ```

      ## 条件付きリスト(conditional list)
      ### &&演算子
      - cd dirが成功した場合にのみ、touch new.txtを実行
      ```bash
      $ cd dir && touch new.txt
      ```

      ## ||演算子
      - cd dirが失敗した場合、エラーコード1で終了する
      ```bash
      $ cd dir || exit 1

      # 例
      ## フォルダがなければ作成する
      [ -d path/to/folder ] || mkdir -p path/to/folder
      ```
    OPERATOR_FILE

    TEST_SHEBANG_FILE_CONTENT = <<~SHEBANG_FILE
      ---
      tags: ["bash", "Notation", "Tips"]
      ---
      # シェバン(shebang)
      ```
      # 例
      ## bash
      #!/usr/bin/env bash

      ## zsh
      #!/usr/bin/env zsh
      ```
    SHEBANG_FILE

    TEST_TEST_FILE_CONTENT = <<~TEST_FILE
      ---
      tags: ["bash", "条件", "documentation"]
      ---
      ## test, [: 値の判定を行うコマンド

      ### ドキュメントの探し方
      ```bash
      man test

      # [ に man を適用してもドキュメントが読める
      man [
      ```
    TEST_FILE

    TEST_ZSH_FILE_CONTENT = <<~ZSH_FILE
      ---
      tags: ["zsh", "documentation", "Tips", "completion"]
      ---
      ## zsh: Mac OSのデフォルトシェル
      - コマンド履歴の検索、補完機能、zshzle(自作の関数とキーボードの操作をバインドすることができるみたい)が重要

      ## 履歴展開 (History Expansion)
      - 最近のstringで始まるコマンドを履歴展開で補完して、実行したい場合
          - `!"string"`まで入力して、`Tab`キーを押すと、該当のコマンドが展開される。該当のコマンドが正しいことを確認して実行ができる。
      ```sh
      $ !string
      ```

      - zsh-completions
          - "zsh compinit: insecure directories"というwarningが出たら次を実行する
          1. `compaudit`を実行
          2. 信頼できないパスの一覧が出る。信頼できれば次を実行する
              - `chmod go-w '/path/to/file'`
              - `chmod -R go-w '/path/to/file'`

      # ディレクトリ移動コマンドとzsh の設定
      - 次の設定をdotfilesに記載してある
      ```zsh
      # cd すると自動でpushd する
      setopt autopushd

      # pushd に同じディレクトリを重複させない
      setopt pushdignoredups
      ```

      - dirs, pushd, popdについて
      ```
      # デフォルトだとディレクトリの遷移が見にくいので-v をalias に設定する
      alias dirs="dirs -v"

      ## 数値の前に+ を付けなければいけないのが面倒...
      # pushd +<number> でdirs -v で指定されたディレクトリに移動する
      pushd +3

      # popd +<number> でdir -v で指定されたディレクトリの履歴を消去する
      popd +3
      ```
    ZSH_FILE

    TEST_EMACS_FILE_CONTENT = <<~EMACS_FILE
      ---
      tags: ["TUI", "Tips"]
      ---
      ## Emacs: エディター
      ### 基本
      - メタキー: optionキーを使う
          - 例: M-v: 前の画面へスクロールする
              - optionキーとvキーを同時に押せばいい
      - 設定上の問題で、ghosttyではメタキーが無効になっている

      - Emacsを終了する
          - C-x C-c
      - コマンドを中断する
          - C-g

      ### 移動
          - (*Vim): Vimの設定ファイルで同様の設定にしているキーバインド
          - (!): 重要
      - 画面のスクロール
          - 次: C-v
          - 前: M-v
      - 段落単位でのの移動(!)
          - 次: M-a
          - 前: M-e
      - 行の移動
          - 次: C-n (*Vim)
          - 前: C-p (*Vim)
      - カーソルの移動
          - 次: C-f
          - 前: C-b
      - 単語単位でのの移動
          - 次: M-f
          - 前: M-b
      - 行頭、行末への移動
          - 行頭: C-a
          - 行末: C-e
      - ファイルの先頭と最後へ移動
          - 先頭: M-< (option + shift + ,)
          - 最後: M-> (option + shift + .)

      ### 移動２
      - カーソルをウィンドウの一番上に移動させる
          - C-u 0 C-l
          - vimだと本来はHで同様の動作ができる
              - Hは行頭へ移動するように変更している

      ## コマンド操作
      - Undo:
          - C-x u
          - C-_ (CTRL + Shift +「ろ」)
          - C-/(効かない！)

      ## 文字列検索
          - C-s (Tmuxのメタキーに設定していて効かない！)

      ## ウィンドウの操作
      - ウィンドウを一つにする: C-x 1

      ## 挿入・削除
      - 挿入はカーソルを移動させて文字を入力すればいい
      - 一文字ずつ削除
          - DEL: 後
          - C-d: 前


      ## 例
      - 改行
      <kbd>C</kbd> + <kbd>o</kbd>
      - 先の行を消す
      <kbd>C</kbd> + <kbd>k</kbd>
      - 前の行を消す
      <kbd>C</kbd> + <kbd>u</kbd>
      - 単語を消す
      <kbd>C</kbd> + <kbd>w</kbd>
      - 一文字を消す
      <kbd>C</kbd> + <kbd>h</kbd>
    EMACS_FILE

    TEST_LAZYGIT_FILE_CONTENT = <<~LAZYGIT_FILE
      ---
      tags: ["TUI", "Terminal", "git"]
      ---
      ## lazygit: git status, git addなどの操作を簡単にするTUI
      ### 基本
      - <space>: stagedとuntrackedをトグルする
      - e: 該当のファイルを編集する
      - q: lazygitを閉じる
      - ?: キーマッピングの一覧を見る
          - <esc>でキーマッピングの画面を閉じる

      - 画面下部の方に主要なキーマッピングが載っているので要確認
    LAZYGIT_FILE

    TEST_TMUX_FILE_CONTENT = <<~TMUX_FILE
      ---
      tags: ["TUI", "Terminal"]
      ---
      ## tmux: Terminal Multiplexer
      ### 例
      - 10番目以降のwindowに移動する
          - 番号を指定して移動する
          `prefix + '`
          - インタラクティブな移動
          `prefix + w`

      - セッション
          - セッションに名前を付けて起動する
              `tmux new -s <session-name>`
          - 指定したセッションを起動する
              `tmux attach -t <target-session>`
          - 次のセッションに移動する
              `prefix )`
          - 前のセッションに移動する
              `prefix (`

              * target-sessionは次の順番で決まる
              1. $ のついたsession ID
              2. セッションの正確な名前
              ...

          - セッションを一時終了する(Detach)
              - `prefix + d`
          - 直前のセッションに戻る(Attach)
              - `tmux a` or `tmux attach`
              1例: 間違ってDetachしたときは`tmux attach`で復元する
              2例: 複数のセッションを起動させるとき、最初のセッションをDetachして、ターミナルで新しいtmuxを起動させる
                  - その際は、tmuxに名前を付けると良さそう
                  - ほとんど不具合を起こさない開発サーバーにtmux1を割り当てて、それ以外をtmux2にするとか?


      - ウィンドウ
          - 全てのウィンドウの一覧を表示
          `tmux list-windows`

          - 現在開いているウィンドウを完全に終了する
          `Ctrl + d`
              - `prefix + d`としてしまうと、セッションがDetachとなるので注意すること

          - ウィンドウを番号指定で閉じる
          `tmux kill-window -t <session-name>:<window-number>`
              - 例: 現在のセッションの５番目のウィンドウを閉じる
              `tmux kill-window -t 5`

          - ウィンドウの名前を変更する
          `prefix + ,`

      - その他
          - tmuxのコマンド一覧
          `tmux list-commands`

      - tmuxのドキュメント
          - tmux attachのドキュメントを探す
          1. `man tmux`
          2. `/attach-session`

          - tmux newのドキュメントを探す
          1. `tmux list-commnads | grep new`
    TMUX_FILE

    TEST_NULL_FILE_CONTENT = <<~NULL_FILE
      ## null: 存在しない・無効であることを示す
      ### 定義
          - ref: https://developer.mozilla.org/ja/docs/Glossary/Null
              > 存在しないまたは無効なオブジェクトやアドレスへの"ポインター参照"を表します。
          - ヌルポインタ: https://ja.wikipedia.org/wiki/%E3%83%8C%E3%83%AB%E3%83%9D%E3%82%A4%E3%83%B3%E3%82%BF
              > 何のオブジェクトも指していないことを表す特別なポインタの値

      ### nullの分類
      - nullには二つの分類がある
          1. 未知(unknown)
          2. 適用不能(Not Applicable, N/A)

      ### 言語別のnull
      - null: Java, JavaScript
      - nil: Ruby, Go, Pasca
      - None: Python
      - (undefined): JavaScript
          - ref: https://developer.mozilla.org/ja/docs/Glossary/Undefined
    NULL_FILE

    TEST_UNIT_TEST_FILE_CONTENT = <<~UNIT_TEST_FILE
      ---
      tags: ["architecture", "metrics", "テスト", "単体テスト"]
      ---
      ## Unit Test: 開発者向けの単体テストの手引き
      1. これだけは開発者がやるべきテスト
          1. 境界値テスト
              - 入力値が0 < x <= 100なら-1, 0, 1, 99, 100, 101あたりのこと
              - 入力値のエッジケースでもある
          2. 状態遷移テスト
              - 状態と遷移の二つを伴う機能の場合は、状態遷移テストが必要
              - 状態遷移マトリックスを使用するとテストがしやすい
          3. 組み合わせテスト
              - 入力値が組み合わさって入力された場合など

      2. そもそも「コードベースの単体テスト」とは
          - 「関数の網羅率を計測しロジックの確からしさを確認するホワイトボックステスト」
          - 具体的には次の三つをテストする
          1. プログラムを実行した場合、システム上異常な振る舞いを行わないこと
              (null pointerや0による徐算など)
          2. 入力値とそれに対応する期待値を出力すること => 同値分析か？
          3. すべての分岐が正しく処理されること(境界値テスト)
    UNIT_TEST_FILE

    TEST_SET_THE_TABLE_FILE_CONTENT = <<~SET_THE_TABLE_FILE
      ---
      tags: ["テスト駆動開発", "AAA"]
      ---
      ## 前準備: 第18章から
      - テストの基本パターン: AAA(Bill Wakeによる命名)
          1. Arrange: 準備
          2. Act: 実行
          3. Assert: アサート

      - Arrangeは重複するコードが多いが、Act, Assertは重複しない場合が多い
          - そこで、setUpメソッドを利用して、テストごとにオブジェクトを作り直す
          - 各テストごとは独立であるべきで、テスト間ごとに依存関係を作ってはならない
    SET_THE_TABLE_FILE

    TEST_CHAT_FILE_CONTENT = <<~CHAT_FILE
      ---
      tags: ["English", "Messages"]
      ---
      ## Chat: 英語でチャットするとき
      ### 読み書きの能力を示す
      1. It's no problem for you to write a review in English
      2. I have a basic command of reading and writing in English.
    CHAT_FILE

    TEST_PHONETIC_FILE_CONTENT = <<~PHONETIC_FILE
      ---
      tags: ["English", "Vocabulary", "phonetic", "keyboard"]
      ---
      ## Phonetic: 発音記号とその打ち方
      - ∫: opt + b
          - 無声後部歯茎摩擦音(むせいこうぶ しけいまさつおん)
          - voiceless postalveolar fricative
      - ú: (opt + e) + u
          - アキュートアクセント、アクサンテギュ
    PHONETIC_FILE

    TEST_REVIEW_FILE_CONTENT = <<~REVIEW_FILE
      ---
      tags: ["English", "Messages"]
      ---
      ## Review: レビューに関するやり取り

      ### レビューを見てもらうとき
      1. Could you review my PR at your Convenience?
      2. Could you take a look at my PR when you get a chance?

      ### 再レビュー
      1. Could you re-review my PR when you get a chance?
      2. Could you re-review my PR and also check this when you get a chance?
          a. これも見てほしい、のニュアンス

      ### 指摘事項の修正
      1. Updated the code based on feedback from AI.

      ### PRの説明
      1. This PR only changes the folder structure for domain/report.
      2. This PR fixes the bug in report list table.
    REVIEW_FILE

    TEST_DIVISION_FILE_CONTENT = <<~DIVISION_FILE
      ---
      tags: ["English", "Vocabulary", "演算"]
      ---
      #### Division: 割り算に関する英語とCSへの応用
          - wikipedia: https://en.wikipedia.org/wiki/Division_(mathematics)
      - divident: 割られる数(What is being divided)
      - divisor: 割る数、除数; 約数
      - quotient: 商 -> / バックスラッシュで求める
      - remainder: 余り、余剰 -> % パーセントで求める
    DIVISION_FILE

    TEST_POEM_FILE_CONTENT = <<~POEM_FILE
      ---
      tags: ["English", "Vocabulary", "poem", "books"]
      ---
      ## Vocabulary about books: 洋書に関する英単語
      ### Sunflower Sutra
      - Allen Ginsberg
      - the banks of the tincan banana dock
          - bank: 土手、堤防、築堤、河岸、ほとり
          - tincan: ブリキ缶、空き缶
          - dock: 波止場、埠頭
      - ?: a Southern Pacific locomotive
      - ?: the box house hills
      - a busted rusty iron pole
          - bust: 破裂する(させる)、壊す、潰す
          - rusty: 錆びた、錆色の
      - bleak and blue and sad-eyed
          - bleak: 荒涼とした
      - gnarl: n - (木の)節、こぶ、vi - ねじる、ねじ曲げる;節ができる
      - Frisco peaks: ユタ州のあたりにある山脈
      - hermit: 隠者、遁世者、世捨て人;(特に初期キリスト教の)隠修士
      - rheum /rú:m/: 粘膜の水性分泌物(涙、唾液、鼻汁など);カタル、感冒;(古)涙
          - rheumy-eyed => 涙目

      ###
      #### Early Shôwa and war in the Pacific
      - simmer: ぐつぐつ煮える、今にも沸騰(爆発)しようとしている、(いらいらなどが)たまる、鬱積する、くすぶる
      - chic /∫í:k/: シック、流行
      - euphemism: 婉曲法
      - prostitute: n - 売春婦、vt - 売春させる
    POEM_FILE

    TEST_PAREN_FILE_CONTENT = <<~PAREN_FILE
      ---
      tags: ["paren", "parentheses", "brackets", "braces", "chevrons"]
      ---
      ## カッコ: カッコの種類とその読み方について
      - * 以下、主にウィキペディアから参照: https://ja.wikipedia.org/wiki/%E6%8B%AC%E5%BC%A7

      ### プログラミングで使用するカッコ
      1. 丸括弧: ()
          - パーレン
          - parentheses(米) <= * 単数系だとparenthesis
              - brackets, round brackets(英)

      2. 角括弧(カクカッコ):[]
          - 配列やリストのイメージが強い
          - square brackets, brackets(英)

      3. 波括弧(ナミカッコ): {}
          - オブジェクトや連想リストのイメージがある
          - braces, curly braces, curly brackets(英)

      4. 山括弧(ヤマカッコ): <>
          - ASCIIの不等号で代用してキーボードから打鍵している
              - Unicode: U+003C, U+003E
                  - 本来の山括弧は、〈〉である。
                  - Unicode: U+3008, U+3009
          - 括るのに使うというより、方向を示すために使う場合が多い印象
          - その他、HTMLのタグなど
          - angle brackets, chevrons

      ### その他のカッコ
      1. 鉤括弧:「」
          - 日本語でしか見たことがないな......。

      2. 隅付き括弧(スミツキカッコ): 【】
          - こちらも日本語だけでしか見たことがない

      3. ギュメ: «»
          - フランス語でしか見たことがない
    PAREN_FILE

    TEST_RUIGO_FILE_CONTENT = <<~RUIGO_FILE
      ---
      tags: ["日本語"]
      ---
      ## 類義: ある言葉について、その言葉と近い意味を持つ言葉のメモ帳
      - 儚い
          - 空しい
    RUIGO_FILE

    TEST_GROUP_FILE_CONTENT = <<~GROUP_FILE
      ---
      tags: ["数学", "代数学", "群", "group"]
      ---
      ## Group: 代数学における群
      ### 同値関係 => 商集合
      - 同値関係: 集合A上の二項関係Rが、反射律、対称律、推移律を満たすとき、RはA上の同値関係という
      - 同値類: 集合A上の同値関係~とAの元aについて、aと同値な元の集合を同値類という
      - 商集合: 同値関係~を持つ集合Aについて、その同値類の集合を商集合といい、A/~で表す

      ### 演算 => 半群
      - 演算: 集合Gについて、直積G*GからGへの写像のことG上の演算という
      - 代数系: 集合Gに演算fが定義されている場合、(G, f)を代数系という
      - 位数: 集合Gの大きさ|G|のことを位数という
      - 半群: 結合法則を満たす代数系のことを半群という。
      - 可換: 交換法則のこと
      - 単位元: 代数系(G, o)のある元eが、任意の元aについて、`e o a = a o e = a`を満たす場合、eをGの単位元という
      - モノイド: 単位元をもつ半群のことをモノイドという

      ### 群
      - 群: 結合法則を満たし、単位元が存在し、任意の元について逆元を持つ代数系のことを群という
          - 半群 ⊂ モノイド ⊂ 群
          - 逆元: a o a^-1 = a^-1 o 1 = eを満たすGの元a^-1のことを逆元という
      - 可換群: 交換法則を満たす群のことを可換群という。アーベル群ともいう
          - 例: 整数全体の集合Z上の足し算について、代数系(Z, +)は可換群となる
          - 例2: Z/6Z
              1. mod6での足し算を考える。例えば、2+4=0, 4+5=3
              2. この演算(Z/6Z, +)は可換群となる => 位数6の有限アーベル群という
      - Zm: 商集合Z/mZをZmと表すことがある

      ### 部分群
      - 部分群: 群(G, o)の部分集合がGの演算oで閉じていて群となっているとき、その集合を部分群という
      - 巡回群: 巡回群と生成元。定義だけだとよく分からない。
          - 例: 群(Z, +)において、元1は生成元となる
              - <= 演算+と元1だけで、他の任意の元を表すことができる
              - <= そのような生成元があるような群を巡回群というと思われる
              - 例2: Z/6Zは位数6の巡回群である

      ### 準同型写像
      - 準同型写像: 次の写像fをG1からG2への群準同型写像という
          1. 群G1 = (G1, o1)から群G2 = (G2, o2)への写像fが、
          2. 任意のG1に含まれるa, bについて、
          3. `f(a o1 b) = f(a) o2 f(b)`を満たすとき
      - 同型写像: 全単射の準同型写像のことをいう

      ### 核と像
      - 核: 群G1からG2への準同型写像fについて、fでG2の単位元にうつされる元の全体をfの核という
          - `Ker f := f^-1(e) = { x ∈ G1 | f(x) = e }`と表せる `Ker f ⊂ G1`である
      - 像: fによるG1の元の像の全体を像とよぶ
          - `Im f := f(G1) { f(x) | x ∈ G1 }`と表せる。`Im f ⊂ G2`である

      - 例: 群G1 = (Z/6Z, +6)と群G2 = (Z/3Z, +3)を考える
          1. 写像fについて、0~2 -> 0~2, 3~5 -> 0~2に写す写像を考える
              a. それぞれの元を3で割った余りである
          2. このとき、f(a+6b) = f(a) +3 f(b)を満たし、fは準同型写像である
          3. 核はKer f = {0, 3}、像はIm f = {0, 1, 2}となる

      ### 準同型定理
      - 余剰群G/Ker f はIm fと同型になる
    GROUP_FILE

    TEST_RING_FILE_CONTENT = <<~RING_FILE
      ---
      tags: ["数学", "代数学", "環", "ring"]
      ---
      ## Group: 代数学における環
      ### 群と環
      - 群は一つの演算、環は二つの演算が対象

      ### 環
      - 環: 次の三つの条件を満たす代数系(R, +, ・)のことをいう
          a. (R, +)は可換群である
          b1. (R, ・)について、0でない単位元がある
          b2. (R, ・)について、結合法則が成り立つ
          c. 二つの演算に対して、分配法則が成り立つ
      - 可換環: 環の条件に次のd.を加えたものをいう
          d. 二つの演算に対して、交換法則が成り立つ
          - 例: 代数系(Z, +, ・)は可換環である
              - 整数環または有理数環と呼ばれるものである。その他、剰余環などがある。
      - 可逆元: 乗法での逆元ab = ba = 1となるようなb := a^-1を可逆元とよぶ
      - 乗法群: 環Rの可逆元全体のことをいう。環Rの可逆元の全体集合は群になるため。R^×またはR^*と表す
      - 零因子: 次の左零因子と右零因子のことをいう
          - 左零因子: ab = 0 (b != 0)なるaのこと
          - 右零因子: ab = 0 (a != 0)なるbのこと
      - 整域: 0以外に零因子を持たない可換環のこと
          - 例1: 整数環(Z, +, ・)は整域である
          - 例2: 環(Z/6Z, +, ・)は聖域ではない
              - `2*3 = 0`となるため
    RING_FILE

    TEST_MOCK_DATA_SEED = [
      {
        target_dir: '/Users/hy/repo/memo-cli/mock-data/',
        absolute_path: '/Users/hy/repo/memo-cli/mock-data/mock-dir/mock-dup-file.md',
        parent_directory: '/Users/hy/repo/memo-cli/mock-data/mock-dir/',
        relative_path: 'mock-dir/',
        filename: 'mock-dup-file',
        file_content: TEST_MOCK_DIR__FILE_CONTENT,
        tags: %w[モックデータ 重複 テストデータ]
      },
      {
        target_dir: '/Users/hy/repo/memo-cli/mock-data/',
        absolute_path: '/Users/hy/repo/memo-cli/mock-data/mock-dir/mock-empty-tags-file.md',
        parent_directory: '/Users/hy/repo/memo-cli/mock-data/mock-dir/',
        relative_path: 'mock-dir/',
        filename: 'mock-empty-tags-file',
        file_content: TEST_MOCK_EMPTY_TAGS_FILE_FILE_CONTENT,
        tags: []
      },
      {
        target_dir: '/Users/hy/repo/memo-cli/mock-data/',
        absolute_path: '/Users/hy/repo/memo-cli/mock-data/mock-dir/mock-file.md',
        parent_directory: '/Users/hy/repo/memo-cli/mock-data/mock-dir/',
        relative_path: 'mock-dir/',
        filename: 'mock-file',
        file_content: TEST_MOCK_FILE_FILE_CONTENT,
        tags: ['モックデータ']
      },
      {
        target_dir: '/Users/hy/repo/memo-cli/mock-data/',
        absolute_path: '/Users/hy/repo/memo-cli/mock-data/mock-dir2/mock-dup-file.md',
        parent_directory: '/Users/hy/repo/memo-cli/mock-data/mock-dir2/',
        relative_path: 'mock-dir2/',
        filename: 'mock-dup-file',
        file_content: TEST_MOCK_DIR2__FILE_CONTENT,
        tags: %w[モックデータ 重複 テストデータ]
      },
      {
        target_dir: '/Users/hy/repo/memo-cli/mock-data/',
        absolute_path: '/Users/hy/repo/memo-cli/mock-data/mock-top-file.md',
        parent_directory: '/Users/hy/repo/memo-cli/mock-data/',
        relative_path: './',
        filename: 'mock-top-file',
        file_content: TEST_MOCK_TOP_FILE_FILE_CONTENT,
        tags: %w[モックデータ トップ階層]
      },
      {
        target_dir: '/Users/hy/repo/memo-cli/mock-data/',
        absolute_path: '/Users/hy/repo/memo-cli/mock-data/mock-without-files/foo-dir/mock-foo-file.md',
        parent_directory: '/Users/hy/repo/memo-cli/mock-data/mock-without-files/foo-dir/',
        relative_path: 'mock-without-files/foo-dir/',
        filename: 'mock-foo-file',
        file_content: TEST_MOCK_FOO_FILE_FILE_CONTENT,
        tags: ['モックデータ']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/ANSI-escape-code-and-set-color.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/',
        relative_path: './',
        filename: 'ANSI-escape-code-and-set-color',
        file_content: TEST_ANSI_ESCAPE_CODE_AND_SET_COLOR_FILE_CONTENT,
        tags: %w[Terminal Charactor]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/chrome.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/',
        relative_path: './',
        filename: 'chrome',
        file_content: TEST_CHROME_FILE_CONTENT,
        tags: %w[Browser Frontend]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/cli/core/builtin/builtin.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/cli/core/builtin/',
        relative_path: 'cli/core/builtin/',
        filename: 'builtin',
        file_content: TEST_CLI_CORE_BUILTIN__FILE_CONTENT,
        tags: ['bash', 'CLI', 'builtin', 'Command inspection']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/cli/core/builtin/hash.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/cli/core/builtin/',
        relative_path: 'cli/core/builtin/',
        filename: 'hash',
        file_content: TEST_HASH_FILE_CONTENT,
        tags: ['bash', 'CLI', 'builtin', 'Command inspection']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/cli/core/file/ls.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/cli/core/file/',
        relative_path: 'cli/core/file/',
        filename: 'ls',
        file_content: TEST_LS_FILE_CONTENT,
        tags: ['bash', 'CLI', 'File and Directory', '表示']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/cli/core/old/groups.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/cli/core/old/',
        relative_path: 'cli/core/old/',
        filename: 'groups',
        file_content: TEST_GROUPS_FILE_CONTENT,
        tags: %w[bash CLI legacy]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/cli/core/process/lsof.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/cli/core/process/',
        relative_path: 'cli/core/process/',
        filename: 'lsof',
        file_content: TEST_LSOF_FILE_CONTENT,
        tags: %w[bash CLI process terminate]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/cli/core/search/find.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/cli/core/search/',
        relative_path: 'cli/core/search/',
        filename: 'find',
        file_content: TEST_FIND_FILE_CONTENT,
        tags: %w[bash CLI search bulk pipe recursive]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/cli/core/text/cut.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/cli/core/text/',
        relative_path: 'cli/core/text/',
        filename: 'cut',
        file_content: TEST_CUT_FILE_CONTENT,
        tags: %w[bash CLI text filter remove]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/cli/core/text/ed.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/cli/core/text/',
        relative_path: 'cli/core/text/',
        filename: 'ed',
        file_content: TEST_ED_FILE_CONTENT,
        tags: %w[bash CLI text legacy]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/cli/core/text/rev.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/cli/core/text/',
        relative_path: 'cli/core/text/',
        filename: 'rev',
        file_content: TEST_REV_FILE_CONTENT,
        tags: %w[bash CLI text reverse]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/cli/core/text/tac.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/cli/core/text/',
        relative_path: 'cli/core/text/',
        filename: 'tac',
        file_content: TEST_TAC_FILE_CONTENT,
        tags: %w[bash CLI text reverse]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/cli/core/text/uniq.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/cli/core/text/',
        relative_path: 'cli/core/text/',
        filename: 'uniq',
        file_content: TEST_UNIQ_FILE_CONTENT,
        tags: %w[bash CLI text set edit filter remove 集計]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/cli/core/text/xargs.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/cli/core/text/',
        relative_path: 'cli/core/text/',
        filename: 'xargs',
        file_content: TEST_XARGS_FILE_CONTENT,
        tags: %w[bash CLI text bulk edit pipe search 集計]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/cli/ifconfig.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/cli/',
        relative_path: 'cli/',
        filename: 'ifconfig',
        file_content: TEST_IFCONFIG_FILE_CONTENT,
        tags: %w[CLI Network 表示]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/cli/ssh.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/cli/',
        relative_path: 'cli/',
        filename: 'ssh',
        file_content: TEST_SSH_FILE_CONTENT,
        tags: %w[CLI Network]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/cli/third-party/brew.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/cli/third-party/',
        relative_path: 'cli/third-party/',
        filename: 'brew',
        file_content: TEST_BREW_FILE_CONTENT,
        tags: ['CLI', 'External Command', 'Package Manager', 'Mac']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/cli/third-party/docker.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/cli/third-party/',
        relative_path: 'cli/third-party/',
        filename: 'docker',
        file_content: TEST_DOCKER_FILE_CONTENT,
        tags: ['CLI', 'External Command', 'container', 'CLI client']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/cli/third-party/jq.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/cli/third-party/',
        relative_path: 'cli/third-party/',
        filename: 'jq',
        file_content: TEST_JQ_FILE_CONTENT,
        tags: ['CLI', 'External Command', 'text', 'json', 'filter', 'pretty', '表示']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/cli/third-party/mysql.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/cli/third-party/',
        relative_path: 'cli/third-party/',
        filename: 'mysql',
        file_content: TEST_MYSQL_FILE_CONTENT,
        tags: ['CLI', 'External Command', 'DB', 'CLI client']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/cli/third-party/zoxide.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/cli/third-party/',
        relative_path: 'cli/third-party/',
        filename: 'zoxide',
        file_content: TEST_ZOXIDE_FILE_CONTENT,
        tags: ['CLI', 'External Command', 'Modern CLI', 'Directory Navigation']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/db/sql.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/db/',
        relative_path: 'db/',
        filename: 'sql',
        file_content: TEST_SQL_FILE_CONTENT,
        tags: %w[DB SQL]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/db/sqlite3/timezone.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/db/sqlite3/',
        relative_path: 'db/sqlite3/',
        filename: 'timezone',
        file_content: TEST_TIMEZONE_FILE_CONTENT,
        tags: %w[DB SQL CLI SQLite3 Timezone]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/git/branch.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/git/',
        relative_path: 'git/',
        filename: 'branch',
        file_content: TEST_BRANCH_FILE_CONTENT,
        tags: ['CLI', 'git', 'Branching and Merging']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/git/config.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/git/',
        relative_path: 'git/',
        filename: 'config',
        file_content: TEST_CONFIG_FILE_CONTENT,
        tags: %w[CLI git Setting]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/git/diff.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/git/',
        relative_path: 'git/',
        filename: 'diff',
        file_content: TEST_DIFF_FILE_CONTENT,
        tags: ['CLI', 'git', 'Basic Snapshotting', 'Comparison Version', 'Patching']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/git/git.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/git/',
        relative_path: 'git/',
        filename: 'git',
        file_content: TEST_GIT_FILE_CONTENT,
        tags: %w[CLI git documentation]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/git/log.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/git/',
        relative_path: 'git/',
        filename: 'log',
        file_content: TEST_LOG_FILE_CONTENT,
        tags: ['CLI', 'git', 'Branching and Merging', 'Inspection Version']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/git/old/checkout.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/git/old/',
        relative_path: 'git/old/',
        filename: 'checkout',
        file_content: TEST_CHECKOUT_FILE_CONTENT,
        tags: ['CLI', 'git', 'Branching and Merging', 'legacy']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/git/push.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/git/',
        relative_path: 'git/',
        filename: 'push',
        file_content: TEST_PUSH_FILE_CONTENT,
        tags: ['CLI', 'git', 'Sharing and Updating Projects']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/git/reset.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/git/',
        relative_path: 'git/',
        filename: 'reset',
        file_content: TEST_RESET_FILE_CONTENT,
        tags: ['CLI', 'git', 'Basic Snapshotting']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/git/rev-parse.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/git/',
        relative_path: 'git/',
        filename: 'rev-parse',
        file_content: TEST_REV_PARSE_FILE_CONTENT,
        tags: ['CLI', 'git', 'Plumbing Commands']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/git/upstream.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/git/',
        relative_path: 'git/',
        filename: 'upstream',
        file_content: TEST_UPSTREAM_FILE_CONTENT,
        tags: ['git', 'Sharing and Updating Projects', 'Branching and Merging', 'Option']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/how-to/data-exchanger.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/how-to/',
        relative_path: 'how-to/',
        filename: 'data-exchanger',
        file_content: TEST_DATA_EXCHANGER_FILE_CONTENT,
        tags: ['How to', 'Network']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/how-to/line-number.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/how-to/',
        relative_path: 'how-to/',
        filename: 'line-number',
        file_content: TEST_LINE_NUMBER_FILE_CONTENT,
        tags: %w[bash CLI 行数 表示 文字列処理 how-to]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/how-to/server.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/how-to/',
        relative_path: 'how-to/',
        filename: 'server',
        file_content: TEST_SERVER_FILE_CONTENT,
        tags: ['How to', 'Network']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/lang/awk/awk.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/lang/awk/',
        relative_path: 'lang/awk/',
        filename: 'awk',
        file_content: TEST_AWK_FILE_CONTENT,
        tags: %w[bash CLI awk text edit]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/lang/ebnf.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/lang/',
        relative_path: 'lang/',
        filename: 'ebnf',
        file_content: TEST_EBNF_FILE_CONTENT,
        tags: []
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/lang/javascript/array.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/lang/javascript/',
        relative_path: 'lang/javascript/',
        filename: 'array',
        file_content: TEST_ARRAY_FILE_CONTENT,
        tags: %w[JavaScript 配列 データ構造]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/lang/javascript/jsdoc.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/lang/javascript/',
        relative_path: 'lang/javascript/',
        filename: 'jsdoc',
        file_content: TEST_JSDOC_FILE_CONTENT,
        tags: %w[JavaScript Annotation Notation]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/lang/javascript/npm.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/lang/javascript/',
        relative_path: 'lang/javascript/',
        filename: 'npm',
        file_content: TEST_NPM_FILE_CONTENT,
        tags: ['JavaScript', 'Package Manager', 'Setting', 'CLI']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/lang/javascript/pnpm.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/lang/javascript/',
        relative_path: 'lang/javascript/',
        filename: 'pnpm',
        file_content: TEST_PNPM_FILE_CONTENT,
        tags: ['JavaScript', 'Package Manager', 'Setting', 'CLI']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/lang/naming-convention.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/lang/',
        relative_path: 'lang/',
        filename: 'naming-convention',
        file_content: TEST_NAMING_CONVENTION_FILE_CONTENT,
        tags: %w[命名規則 引数]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/lang/python/tips.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/lang/python/',
        relative_path: 'lang/python/',
        filename: 'tips',
        file_content: TEST_LANG_PYTHON__FILE_CONTENT,
        tags: %w[Python for文 tips]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/lang/ruby/arguments.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/lang/ruby/',
        relative_path: 'lang/ruby/',
        filename: 'arguments',
        file_content: TEST_ARGUMENTS_FILE_CONTENT,
        tags: %w[Ruby 引数 TODO]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/lang/ruby/assignment.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/lang/ruby/',
        relative_path: 'lang/ruby/',
        filename: 'assignment',
        file_content: TEST_ASSIGNMENT_FILE_CONTENT,
        tags: %w[Ruby 配列 演算子式 初期化]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/lang/ruby/bundle.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/lang/ruby/',
        relative_path: 'lang/ruby/',
        filename: 'bundle',
        file_content: TEST_BUNDLE_FILE_CONTENT,
        tags: ['CLI', 'Ruby', 'Project Manager', 'Dependency Management']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/lang/ruby/compare.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/lang/ruby/',
        relative_path: 'lang/ruby/',
        filename: 'compare',
        file_content: TEST_COMPARE_FILE_CONTENT,
        tags: %w[Ruby 比較]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/lang/ruby/index.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/lang/ruby/',
        relative_path: 'lang/ruby/',
        filename: 'index',
        file_content: TEST_INDEX_FILE_CONTENT,
        tags: %w[Ruby Idiom]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/lang/ruby/module.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/lang/ruby/',
        relative_path: 'lang/ruby/',
        filename: 'module',
        file_content: TEST_MODULE_FILE_CONTENT,
        tags: %w[Ruby TODO]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/lang/ruby/rake.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/lang/ruby/',
        relative_path: 'lang/ruby/',
        filename: 'rake',
        file_content: TEST_RAKE_FILE_CONTENT,
        tags: ['Ruby', 'Task Runner']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/lang/ruby/ruby.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/lang/ruby/',
        relative_path: 'lang/ruby/',
        filename: 'ruby',
        file_content: TEST_RUBY_FILE_CONTENT,
        tags: %w[Ruby CLI documentation]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/lang/ruby/string.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/lang/ruby/',
        relative_path: 'lang/ruby/',
        filename: 'string',
        file_content: TEST_STRING_FILE_CONTENT,
        tags: %w[Ruby string Creation Concatenation データ構造]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/lang/ruby/type-check.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/lang/ruby/',
        relative_path: 'lang/ruby/',
        filename: 'type-check',
        file_content: TEST_TYPE_CHECK_FILE_CONTENT,
        tags: %w[Ruby 型検査]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/lang/test-assertion.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/lang/',
        relative_path: 'lang/',
        filename: 'test-assertion',
        file_content: TEST_TEST_ASSERTION_FILE_CONTENT,
        tags: ['テストコード']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/meta/format.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/meta/',
        relative_path: 'meta/',
        filename: 'format',
        file_content: TEST_FORMAT_FILE_CONTENT,
        tags: %w[meta format]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/neovim/buffer.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/neovim/',
        relative_path: 'neovim/',
        filename: 'buffer',
        file_content: TEST_BUFFER_FILE_CONTENT,
        tags: ['neovim', 'buffer', 'Command Line Mode']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/neovim/commenting.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/neovim/',
        relative_path: 'neovim/',
        filename: 'commenting',
        file_content: TEST_COMMENTING_FILE_CONTENT,
        tags: ['neovim', 'Comment Out', 'documentation']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/neovim/keymap.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/neovim/',
        relative_path: 'neovim/',
        filename: 'keymap',
        file_content: TEST_KEYMAP_FILE_CONTENT,
        tags: %w[neovim keymapping]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/neovim/plugin/lspconfig.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/neovim/plugin/',
        relative_path: 'neovim/plugin/',
        filename: 'lspconfig',
        file_content: TEST_LSPCONFIG_FILE_CONTENT,
        tags: %w[neovim plugin lsp]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/neovim/plugin/netrw.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/neovim/plugin/',
        relative_path: 'neovim/plugin/',
        filename: 'netrw',
        file_content: TEST_NETRW_FILE_CONTENT,
        tags: %w[neovim plugin builtin]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/neovim/plugin/vim-pack.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/neovim/plugin/',
        relative_path: 'neovim/plugin/',
        filename: 'vim-pack',
        file_content: TEST_VIM_PACK_FILE_CONTENT,
        tags: %w[neovim plugin builtin documentation]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/neovim/read-only.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/neovim/',
        relative_path: 'neovim/',
        filename: 'read-only',
        file_content: TEST_READ_ONLY_FILE_CONTENT,
        tags: %w[neovim read-only]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/neovim/script.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/neovim/',
        relative_path: 'neovim/',
        filename: 'script',
        file_content: TEST_SCRIPT_FILE_CONTENT,
        tags: ['neovim']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/neovim/tips.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/neovim/',
        relative_path: 'neovim/',
        filename: 'tips',
        file_content: TEST_NEOVIM__FILE_CONTENT,
        tags: %w[neovim Tips Motion]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/react.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/',
        relative_path: './',
        filename: 'react',
        file_content: TEST_REACT_FILE_CONTENT,
        tags: ['Frontend']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/setting/docker-compose.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/setting/',
        relative_path: 'setting/',
        filename: 'docker-compose',
        file_content: TEST_DOCKER_COMPOSE_FILE_CONTENT,
        tags: ['Docker']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/setting/editorconfig.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/setting/',
        relative_path: 'setting/',
        filename: 'editorconfig',
        file_content: TEST_EDITORCONFIG_FILE_CONTENT,
        tags: ['formatter']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/setting/mise.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/setting/',
        relative_path: 'setting/',
        filename: 'mise',
        file_content: TEST_MISE_FILE_CONTENT,
        tags: ['toml', 'duplicated filenames', 'Tips']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/shell/bash/builtin.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/shell/bash/',
        relative_path: 'shell/bash/',
        filename: 'builtin',
        file_content: TEST_SHELL_BASH__FILE_CONTENT,
        tags: %w[bash builtin documentation]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/shell/bash/expansion/expansion.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/shell/bash/expansion/',
        relative_path: 'shell/bash/expansion/',
        filename: 'expansion',
        file_content: TEST_EXPANSION_FILE_CONTENT,
        tags: %w[bash expansion]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/shell/bash/expansion/parameter-expansion.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/shell/bash/expansion/',
        relative_path: 'shell/bash/expansion/',
        filename: 'parameter-expansion',
        file_content: TEST_PARAMETER_EXPANSION_FILE_CONTENT,
        tags: %w[bash expansion]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/shell/bash/operator.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/shell/bash/',
        relative_path: 'shell/bash/',
        filename: 'operator',
        file_content: TEST_OPERATOR_FILE_CONTENT,
        tags: %w[bash documentation operator syntax]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/shell/bash/shebang.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/shell/bash/',
        relative_path: 'shell/bash/',
        filename: 'shebang',
        file_content: TEST_SHEBANG_FILE_CONTENT,
        tags: %w[bash Notation Tips]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/shell/bash/test.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/shell/bash/',
        relative_path: 'shell/bash/',
        filename: 'test',
        file_content: TEST_TEST_FILE_CONTENT,
        tags: %w[bash 条件 documentation]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/shell/zsh/zsh.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/shell/zsh/',
        relative_path: 'shell/zsh/',
        filename: 'zsh',
        file_content: TEST_ZSH_FILE_CONTENT,
        tags: %w[zsh documentation Tips completion]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/tui/emacs.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/tui/',
        relative_path: 'tui/',
        filename: 'emacs',
        file_content: TEST_EMACS_FILE_CONTENT,
        tags: %w[TUI Tips]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/tui/lazygit.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/tui/',
        relative_path: 'tui/',
        filename: 'lazygit',
        file_content: TEST_LAZYGIT_FILE_CONTENT,
        tags: %w[TUI Terminal git]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/tui/tmux.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/tui/',
        relative_path: 'tui/',
        filename: 'tmux',
        file_content: TEST_TMUX_FILE_CONTENT,
        tags: %w[TUI Terminal]
      },
      {
        target_dir: '/Users/hy/repo/private-memo/memo/',
        absolute_path: '/Users/hy/repo/private-memo/memo/architecture/null.md',
        parent_directory: '/Users/hy/repo/private-memo/memo/architecture/',
        relative_path: 'architecture/',
        filename: 'null',
        file_content: TEST_NULL_FILE_CONTENT,
        tags: []
      },
      {
        target_dir: '/Users/hy/repo/private-memo/memo/',
        absolute_path: '/Users/hy/repo/private-memo/memo/architecture/unit-test.md',
        parent_directory: '/Users/hy/repo/private-memo/memo/architecture/',
        relative_path: 'architecture/',
        filename: 'unit-test',
        file_content: TEST_UNIT_TEST_FILE_CONTENT,
        tags: %w[architecture metrics テスト 単体テスト]
      },
      {
        target_dir: '/Users/hy/repo/private-memo/memo/',
        absolute_path: '/Users/hy/repo/private-memo/memo/books/tdd/set-the-table.md',
        parent_directory: '/Users/hy/repo/private-memo/memo/books/tdd/',
        relative_path: 'books/tdd/',
        filename: 'set-the-table',
        file_content: TEST_SET_THE_TABLE_FILE_CONTENT,
        tags: %w[テスト駆動開発 AAA]
      },
      {
        target_dir: '/Users/hy/repo/private-memo/memo/',
        absolute_path: '/Users/hy/repo/private-memo/memo/english/chat.md',
        parent_directory: '/Users/hy/repo/private-memo/memo/english/',
        relative_path: 'english/',
        filename: 'chat',
        file_content: TEST_CHAT_FILE_CONTENT,
        tags: %w[English Messages]
      },
      {
        target_dir: '/Users/hy/repo/private-memo/memo/',
        absolute_path: '/Users/hy/repo/private-memo/memo/english/phonetic.md',
        parent_directory: '/Users/hy/repo/private-memo/memo/english/',
        relative_path: 'english/',
        filename: 'phonetic',
        file_content: TEST_PHONETIC_FILE_CONTENT,
        tags: %w[English Vocabulary phonetic keyboard]
      },
      {
        target_dir: '/Users/hy/repo/private-memo/memo/',
        absolute_path: '/Users/hy/repo/private-memo/memo/english/review.md',
        parent_directory: '/Users/hy/repo/private-memo/memo/english/',
        relative_path: 'english/',
        filename: 'review',
        file_content: TEST_REVIEW_FILE_CONTENT,
        tags: %w[English Messages]
      },
      {
        target_dir: '/Users/hy/repo/private-memo/memo/',
        absolute_path: '/Users/hy/repo/private-memo/memo/english/vocabulary/division.md',
        parent_directory: '/Users/hy/repo/private-memo/memo/english/vocabulary/',
        relative_path: 'english/vocabulary/',
        filename: 'division',
        file_content: TEST_DIVISION_FILE_CONTENT,
        tags: %w[English Vocabulary 演算]
      },
      {
        target_dir: '/Users/hy/repo/private-memo/memo/',
        absolute_path: '/Users/hy/repo/private-memo/memo/english/vocabulary/poem.md',
        parent_directory: '/Users/hy/repo/private-memo/memo/english/vocabulary/',
        relative_path: 'english/vocabulary/',
        filename: 'poem',
        file_content: TEST_POEM_FILE_CONTENT,
        tags: %w[English Vocabulary poem books]
      },
      {
        target_dir: '/Users/hy/repo/private-memo/memo/',
        absolute_path: '/Users/hy/repo/private-memo/memo/etc/paren.md',
        parent_directory: '/Users/hy/repo/private-memo/memo/etc/',
        relative_path: 'etc/',
        filename: 'paren',
        file_content: TEST_PAREN_FILE_CONTENT,
        tags: %w[paren parentheses brackets braces chevrons]
      },
      {
        target_dir: '/Users/hy/repo/private-memo/memo/',
        absolute_path: '/Users/hy/repo/private-memo/memo/japanese/ruigo.md',
        parent_directory: '/Users/hy/repo/private-memo/memo/japanese/',
        relative_path: 'japanese/',
        filename: 'ruigo',
        file_content: TEST_RUIGO_FILE_CONTENT,
        tags: ['日本語']
      },
      {
        target_dir: '/Users/hy/repo/private-memo/memo/',
        absolute_path: '/Users/hy/repo/private-memo/memo/math/group.md',
        parent_directory: '/Users/hy/repo/private-memo/memo/math/',
        relative_path: 'math/',
        filename: 'group',
        file_content: TEST_GROUP_FILE_CONTENT,
        tags: %w[数学 代数学 群 group]
      },
      {
        target_dir: '/Users/hy/repo/private-memo/memo/',
        absolute_path: '/Users/hy/repo/private-memo/memo/math/ring.md',
        parent_directory: '/Users/hy/repo/private-memo/memo/math/',
        relative_path: 'math/',
        filename: 'ring',
        file_content: TEST_RING_FILE_CONTENT,
        tags: %w[数学 代数学 環 ring]
      }
    ].freeze
  end
end
