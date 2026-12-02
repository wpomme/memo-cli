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

    TEST_BUILTIN_FILE_CONTENT = <<~BUILTIN_FILE
      ---
      tags: ["bash", "CLI", "builtin", "Command inspection"]
      ---
      ## builtin: そのコマンドがbuiltinかどうかを判別する
      - 組み込みだと正常終了し、何も帰ってこない
      - それ以外だと何かが帰ってくる
      - cdがカスタマイズされてないかどうかを調べたりするのに使うらしい
    BUILTIN_FILE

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

    TEST_LANG_JAVASCRIPT__FILE_CONTENT = <<~LANG_JAVASCRIPT__FILE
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
    LANG_JAVASCRIPT__FILE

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

    TEST_UV_FILE_CONTENT = <<~UV_FILE
      ---
      tags: ["CLI", "Python", "Package Manager", "Project Manager"]
      ---
      ## uv: Pythonのパッケージ＆プロジェクトマネージャー

      ### インストールなど
      ```bash
      # homebrewでインストール可能
      brew install uv
      ```

      ### プロジェクトの作成・実行
      ```bash
      # helloフォルダが作成され、その中にプロジェクトの雛形が作成される
      uv init hello

      # プロジェクトの実行
      cd hello/
      uv run hello
      ```

      ### パッケージの追加・管理
      ```bash
      # 対象のパッケージをrequestsとする
      # シンプリに追加
      uv add requests

      # バージョン指定
      uv add 'requests==2.31.0'

      # requirements.txtから追加する場合は、-rオプションを指定する
      uv add -r requirements.txt -c constraints.txt

      # 削除
      uv remove requests

      # パッケージのアップデート
      uv lock --upgrade-package requests
      ```
    UV_FILE

    TEST_LANG_RUBY__FILE_CONTENT = <<~LANG_RUBY__FILE
      ---
      tags: ["Ruby", "配列", "Creation", "Concatenation", "データ構造"]
      ---
      # Array: 配列について

      ## 配列の結合
      - `<<, push, concat, +`について
          - <<: 配列の末尾に破壊的に要素を追加する
              ```ruby
              arr = [1,2,3]
              # => [1, 2, 3]
              arr << 4
              # => [1, 2, 3, 4]
              ```

          - push: 指定された要素を順番に配列の末尾に追加する
              - docs: https://docs.ruby-lang.org/ja/latest/method/Array/i/append.html
              ```ruby
              array = [1, 2, 3]
              array.push 4
              array.push [5, 6]
              array.push 7, 8
              # => [1, 2, 3, 4, [5, 6], 7, 8]
              ```

          - concat: 配列の末尾に破壊的に配列を追加する
              ```ruby
              arr = [1, 2, 3]
              # => [1, 2, 3]
              arr.concat([4, 5, 6])
              # => [1, 2, 3, 4, 5, 6]
              ```

          - +: 自分と他の配列同士を繋げた配列を生成して返す
    LANG_RUBY__FILE

    TEST_BIT_FILE_CONTENT = <<~BIT_FILE
      ---
      tags: ["Ruby", "ビット演算"]
      ---
      ## Bit operations in Ruby: Rubyでのビット演算

      ### 基本
      - 二進数の文字列 => 整数: `str.to_i(2)`を使う

      - 整数 => 二進数の文字列: `i.to_s(2)`を使う
    BIT_FILE

    TEST_CLASS_FILE_CONTENT = <<~CLASS_FILE
      ---
      tags: ["Ruby", "memo-summary"]
      ---
      ## Rubyとクラス
      - 用語整理のためにメモを作成

      ## 用語集
      - クラス
      クラスが仕様でオブジェクトなどが実装という理解

      - オブジェクト、インスタンス、レシーバ
          - どれもクラスから作成される実装の方をさすという理解
          - オブジェクトだと意味の範囲が広くなってしまう
          - インスタンスがちょうどいい
          - レシーバは呼び出し、受け取りの文脈で使われるのだろう

      - メソッド、メッセージ
          - オブジェクトの振る舞いのことをさす
          - ざっくり関数だが、さらに広く手続きとも言えるし...
          - 他、メッセージというのも使う。先述のレシーバと組み合わせて使うのだろうか？

      - 属性、アトリビュート、プロパティ
          - オブジェクトに設定あるいは取得できる値のこと

      - インスタンスメソッド
          - 次のようなよく使うメソッドのこと
          - インスタンスメソッドからクラスメソッドを呼び出す場合の例も記載した
      ```ruby
      class Klass
        # クラス変数: クラスメソッドからでも参照できる変数
        # ライブラリの設定情報を入れる場合などに使う。あまり使わない。
        @@config = 'develop'

        def foo
          :foo
        end

        # インスタンスメソッドからクラスメソッドを呼び出す
        def call_class_method
          Klass.bar
        end

        def self.bar(baz)
           # クラスメソッドで@fooのように変数を定義した場合は、クラスインスタンス変数と呼ばれ、インスタンス変数と区別される
           @baz = baz
          :bar
        end

        ## クラスの入れ子はクラスの継承とは違う
        ## 名前空間を作る場合に使うが、モジュールを使う場合の方が多い
        class SubKlass
          def initialize(qux)
            @qux = qux
          end
        end
      end
      ```

      - インスタンス変数
          - `@foo`のこと

      - アクセサメソッド
          - ゲッター・セッターメソッドの総称
          - インスタンス変数を外部から読み書きできるようにするには、`attr_accessor <symbol>`を使う

      - クラスメソッド
          - `def self.foo`のこと
          - そのクラスのインスタンスのデータを使わないでメソッドを定義したい場合に使う

      - 定数
          - 大文字で書く

      - super
          - initializeにsuperと書くと、スーパークラスに引数を全て渡せる
          - また、super()と書くと、スーパークラスには引数が渡らない
    CLASS_FILE

    TEST_GEM_FILE_CONTENT = <<~GEM_FILE
      ---
      tags: ["CLI", "Ruby", "Package Manager"]
      ---
      ## gem: Rubyのパッケージマネージャー
          - プロジェクトごとにパッケージを管理する場合はbundleを使う

      ### コマンドの一覧を見る方法(zsh)
      ```zsh
      # gemと打った後、スペースを一つ入れてTabを押すと、サブコマンドの一覧が見れる
      gem <TAB>
      ```

      #### 実用
      ```bash
      ## パッケージをアップデートする
      gem update

      ## 古いパッケージをクリーンアップする
      gem cleanup
      ```

      - 例
      ```bash
      # RubyGems のリポジトリを調べる
      gem search -r <package>

      ## 例: pryに関係のあるパッケージを調べる
      gem search -r pry

      # gem のサブコマンド一覧を表示する
      gem help commands

      # gem list のhelp を確認する
      gem help list
      ```

      ## Gemfileのバージョン指定
      ```ruby
      ## バージョンを固定する場合
      gem "minitest", "6.0.6"

      ## 指定したバージョン以上を使う
      gem "minitest", ">= 6.0.6"

      ## 6.0.6から6.1.0未満までを使う(悲観的なバージョン指定)
      ## バージョンの桁数によって指定する範囲が変わる
      gem "minitest", "~> 6.0.6"

      ## これなら6.0以上7.0未満となる
      gem "minitest", "~> 6.0"
      ```

      - 自分でインストールしたgemの一覧
          - (1)インストール先を指定して確認するコマンドや、(2)インストール場所ごとに分けて確認するコマンドを組み合わせて確認する。
          1. `gem list -d`
          2. `gem environment`
    GEM_FILE

    TEST_MINITEST_FILE_CONTENT = <<~MINITEST_FILE.freeze
      ---
      tags: ["Ruby", "Testing Framework"]
      ---
      ## minitest: 軽量なテスティングフレームワーク

      - expectedとactualの位置
          - なぜか混同してしまうので
      ```rb
      ## spec形式
      ## この順番！
      _(expected).must_equal(actual)

      ## assertion形式
      assert_equal expected, actual
      ```

      ### teardownでそのテストケースの名前を出力するには
      - teardown内でnameを呼び出せばいい
      ```ruby
      def teardown
          puts "DB: #{name}" unless ~~~
      end
      ```
    MINITEST_FILE

    TEST_PRINT_FILE_CONTENT = <<~PRINT_FILE
      ---
      tags: ["Ruby", "print", "配列", "比較", "標準出力"]
      ---
      ## print: 標準出力への表示、puts, p, ppとの比較

      ### 配列とprint
      ```ruby
      ## 配列を定義する
      arr1 = ["foo", "bar", "baz"]

      ## putsだと改行した文字列として表示される
      puts arr1
      foo
      bar
      baz

      ## printだと配列がそのまま標準出力に書き出される
      ## また、print自体は何も返さない
      print arr1
      ["foo", "bar", "baz"] # => nil

      ## pだと配列をそのまま表示し、p自身も表示したものと同様のものを返す
      p arr1
      ["foo", "bar", "baz"]
      => ["foo", "bar", "baz"]
      ```
    PRINT_FILE

    TEST_RI_FILE_CONTENT = <<~RI_FILE
      ---
      tags: ["Ruby", "CLI", "documentation"]
      ---
      ## ri: RubyのCLIで読めるドキュメンテーションコマンド
      - `ri`だけ打つと対話プロンプトに入る
          - `Array#map`などと打てばドキュメントが読める
          - `ri --no-pager Array`で標準出力にドキュメントが書き出される
    RI_FILE

    TEST_SETUP_FILE_CONTENT = <<~SETUP_FILE
      ---
      tags: ["Ruby", "setup"]
      ---
      ## Ruby Setup: Rubyでアプリを作成する場合
      - 次の通り。
          1. `bundle gem`を使う
              - プロジェクトのフォルダ配下でコマンドを打つなら、引数に`.`を取ればいい
              - (注意!): 既存の.rubocop.ymlなどは上書きされてしまう場合がある

      ### コマンド
      ```bash
      bundle gem .
      ```
    SETUP_FILE

    TEST_STRUCT_FILE_CONTENT = <<~STRUCT_FILE
      ---
      tags: ["Ruby", "連想配列", "構造体", "データ構造", "値オブジェクト"]
      ---
      ## Struct: 構造体を作成するクラス、およびHash, Dataとの比較

      ### Structと、HashとDataとの比較・使い分け
      - Hashは動的、Struct、Dataは静的
          - Hashはキーが事前に決まってない場合に使う
          - Struct, Dataは構造自体は先に決まっているものに使う

      ### その他
      1. Hashの値は数値、文字列、シンボルなどが良く、配列あたりのオブジェクトは望ましくないらしい
      2. それ以上、複雑なデータ構造を作成するならDataやStructを使う
      3. でも、その中間のようなデータ構造はあるよなあ...
    STRUCT_FILE

    TEST_YARD_FILE_CONTENT = <<~YARD_FILE
      ---
      tags: ["Ruby", "Generate documentation"]
      ---
      ## yard: ドキュメント生成のためのライブラリ

      ### 記法
      - 次のドキュメントが参考になる
          - https://rubydoc.info/gems/yard/file/docs/GettingStarted.md#Declaring_Types
      - YARD Type Parserというものもある
          https://yardoc.org/types.html

      #### 例
      - 戻り値がStringかnilの場合: `@return [String, nil]`
      - キーが文字列で値がシンボルか数値の場合: `Hash{String => Symbol, Number}`
    YARD_FILE

    TEST_MARKDOWN_FILE_CONTENT = <<~MARKDOWN_FILE
      ---
      tags: ["記法"]
      ---
      ## Markdown: 軽量なマークアップ言語

      - インデントコードブロック(個人のneovim環境)
          1. 一つ以上改行を入れる
          2. 三つ以上タブを入れるとインデントコードブロックとなる
          3. 言語指定によるシンタックスハイライトはできないと思われる

      - 例

                  ls -l
                  pwd
                  whoami
    MARKDOWN_FILE

    TEST_MEMO_SUMMARY_FILE_CONTENT = <<~MEMO_SUMMARY_FILE
      ---
      tags: ["meta", "summary"]
      ---
      ## summary: メモフォルダの集計情報
      ```bash
      ## 作成したファイルの数
      ## READMEなども含めた数
      find memo -type f | wc -l
      > 92

      ## 作成したファイルの総行数
      ## 最後のtotalに表示される
      find memo -type f | xargs wc -l
      > 1597 total

      ## ファイル名が重複しているものを集計する
      git ls-files | xargs basename | grep -v 'README' | sort | uniq -c | awk '$1 > 1 { print $0 }'
      ## lsやgrepでも集計情報が取得できそう
      ```
    MEMO_SUMMARY_FILE

    TEST_COMMAND_FILE_CONTENT = <<~COMMAND_FILE
      ---
      tags: ["neovim", "Command Line Mode"]
      ---
      ## Command Line Mode: neovimのコマンドラインモード

      ## コマンドの詳細を調べたい場合
      ```
      # コマンドラインモードでkeymapの詳細を調べる
      :verbose command <Command>
      # 例
      :verbose command Git
      ```
    COMMAND_FILE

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

    TEST_TEXT_OBJECTS_FILE_CONTENT = <<~TEXT_OBJECTS_FILE
      ---
      tags: ["neovim", "Normal Mode", "Operator"]
      ---
      ## text objects: テキスト操作のためのコマンド

      ### 例
      #### 単語
          - ヤンク: `yiw` or `yaw`
          - 変更: 'ciw' or 'caw'
          - 削除: 'diw' or 'daw'

      #### 引用符
          - ヤンク: `yi"` or `ya"`
          - 変更: `ci"` or `ca"`
          - 削除: `di"` or `da"`

          - 検索した単語を置き換えるには:
          `cgn`
          => `n`と`.`を組み合わせて検索した単語を順次置き換えられる


      ### オペレーター
      - y: ヤンク
      - c: 変更
      - d: 削除
      - v: 選択

      - オペレータ？
          - gU: この後にオブジェクトが続けば、その範囲のアルファベットが大文字になる

      ### 範囲指定
      - i: inner - 内側
      - a: a/around - 外側

      ### オブジェクト
      - w: word - 一単語
      - s: sentence - 一行の場合が多い
      - 引用符、カッコ: 該当の引用符、カッコを指定する
      - $: 現在のカーソルからその行の行末まで
      - b: block - ブロックという単位を表す。Rubyのブロックと対応していた。
      - gn: 最後に使われた検索パターンを前方検索しマッチしたものを選択してビジュアルモードを開始する
          - n: 検索した単語について前方に移動
          - N: 検索した単語について後方に移動
          - ref: https://vim-jp.org/vimdoc-ja/visual.html#gn
    TEXT_OBJECTS_FILE

    TEST_VIRTUAL_TEXT_FILE_CONTENT = <<~VIRTUAL_TEXT_FILE
      ---
      tags: ["neovim"]
      ---
      ## Virtual Text: 仮想のテキスト表示

      ### yankする方法
      ```
        方法1: :luaでdiagnosticメッセージを取得してレジスタに入れる
        :lua vim.fn.setreg('+', vim.diagnostic.get(0)[1].message)

        カーソル行のdiagnosticを取得する場合：
        :lua local d = vim.diagnostic.get(0, {lnum = vim.fn.line('.')-1}); vim.fn.setreg('+', d[1].message)

        方法2: Floating windowを開いてそこからyank
        :lua vim.diagnostic.open_float()

        方法3: :messages 経由（一時的に表示させる場合）
        1. :lua print(vim.diagnostic.get(0, {lnum = vim.fn.line('.')-1})[1].message)
        2. :messages で履歴を確認してコピー
      ```
    VIRTUAL_TEXT_FILE

    TEST_SESSION_FILE_CONTENT = <<~SESSION_FILE
      ---
      tags: ["Security", "Web", "Session", "Cookie", "考察"]
      ---
      ## Web Session Management: セッション管理
      - MDNのセッション管理が参考になる
          - https://developer.mozilla.org/ja/docs/Web/Security/Authentication/Session_management
          - 集中型セッション管理と分散型セッション管理についての記事

      #### 集中型についての考察
      - セッションデータにおけるKVS導入の是非
          - KVSを使わずにRDBMSにSessionsテーブルを設ける
          - Sessionsテーブルの有効期限が切れたレコードはバッチ処理で削除するかDeletedSessionsに移動する
          - KVSとRDBMSを跨ぐことによるIO処理での遅延を想定
    SESSION_FILE

    TEST_DOCKERFILE_FILE_CONTENT = <<~DOCKERFILE_FILE
      ---
      tags: ["Docker"]
      ---
      ## Dockerfile: Dockerイメージをビルドするための設定ファイル

      ### 例
      ```
      ## 例: 簡単なlinux環境を作成して、ホームディレクトリと一般ユーザーを設定する
      ## busyboxはUNIXのCLIが一通り揃っているdockerイメージ
      FROM busybox:latest

      ## j
      RUN adduser -h /home/hy -u 1000 /bin/sh hy

      WORKDIR /home/hy

      USER hy
      ```
    DOCKERFILE_FILE

    TEST_MAKEFILE_FILE_CONTENT = <<~MAKEFILE_FILE
      ---
      tags: ["Task Runner"]
      ---
      ## Makefile: タスクランナーとファイル操作
      - ドキュメント
          - Webにあるgnuのドキュメントを参照する
              - 誰かが個人的に翻訳して？アップロードしたもののようだ

      ## 文法
      ### 基本
      ```make
      # 基本: ルールとターゲット
      # 次のような定義が基本
      <targets>: <prerequisites>
          <command>
      # <prerequisites>に定められたファイルと最終更新日時を比較することにより、ターゲットの方が古ければコマンドを実行する
      # また、ターゲットに定められたファイルが存在しない場合も、コマンドが実行される
      ```

      ### タスクランナーとして
      ```
      # タスクランナーとして転用
      # .PHONYに実行させたいタスクを入れて、そのタスクをtargetsとして記載する
      # -> ファイル作成のためのMakefileを.PHONYを使ってタスクランナーとして転用している

      # 例
      clean:
          rm *.o

      .PHONY: clean
      ```

      ## Makefileを指定して読み込むには
      `make -f <Makefile>` ## `Makefile.wip`などを読み込みたい場合に使う

      ## Makefileの作り方
      ### デバッグ
      1. `make -n`で実行されるコマンドを出力する
      - 例
      ```make
      make -n clean
      ```
      2. 変数の値を表示するには`$(warning ...)`を使う
      - 例
      ```make
      ## $(warning ...)を使う場合
      $(warning objects: $(objects))

      ## 改行して見やすくするには標準出力にリダイレクトしてtrで整形する
      make 2>&1 | tr " " "\n"

      ## このようにすると、ルール行やターゲット行をコメントアウトしたときに、`make`と打っただけでtestが実行されてしまう場合がある
      ## そのため、$(warning ...)を使うこと
      test:;
          @echo $(objects)
      ```

      ## 命名規則
      - ターゲットと変数は小文字にして、それぞれハイフン、アンダースコアで繋ぐべきとされる
          - Ref: https://www.gnu.org/software/make/manual/html_node/Standard-Targets.html#Standard-Targets
      ```make
      test-files:
          @echo $(current_files)
      ```

      ## 変数を定義するには
      - Makefileのユーティリティ関数を使うこと
      ```make
      current_files = $(wildcard *)
      exclude_files = Makefile
      objects = $(filter-out $(exclude_files), $(current_files))
      targets = $(patsubst %,$(HOME)/.%,$(objects))
      ```

      ## 自動変数
      - 詳細はドキュメントを確認すること
          - https://ftp.gnu.org/old-gnu/Manuals/make-3.79.1/html_chapter/make_toc.html#TOC101
          - どの自動変数もそのディレクトリ名やファイル名だけを取得することが可能
      - $@: ターゲット名を表す
      - $<: 最初の依存するファイル名を表す(The name of the first prerequisite)
      - $?: ターゲットより新しい全ての依存するファイル名を表す

      ## ターゲットごとに適用される依存ファイルを変えたい場合
      ```make
      ## パーセント(%)を使う
      $(HOME)/.%: %
      	cp $< $@
      ```

      ## サブディレクトリごとに存在するMakefileを利用するには
      - Recursive Use of makeを参照すること
          - https://ftp.gnu.org/old-gnu/Manuals/make-3.79.1/html_chapter/make_5.html#SEC50

      ## その他: コマンドエコーを出力しないようにするには
      - makeはコマンドの実行前にそのコマンドをターミナルに出力する
      - その出力を抑えるには、コマンドの前に@をつける
      ```
      $(HOME)/.%: %
      	@echo $< $@
      ```
    MAKEFILE_FILE

    TEST_BASH_FILE_CONTENT = <<~BASH_FILE.freeze
      ---
      tags: ["bash", "documentation", "Tips"]
      ---
      ## bash: GNU Bourne-Again SHell

      ## ドキュメントの探し方
      - manページを確認することが基本: `man bash`
      - 特に重要な章を次にリストアップしておく
      ```plain
      # bashの組み込みコマンドに関する説明が載っている
      # echo, cd, alias, type, command, etc...
      SHELL BUILTIN COMMANDS

      # コマンドや変数の展開について
      EXPANSION
      ```

      ## bashの章を抜き出すコマンド
      ```bash
      ## 章だけを抜き出す
      man bash | perl -ne 'print if /^[A-Z]/'

      ## 章と節を抜き出す
      man bash | perl -ne 'print if /^[A-Z]|^\s{3}[A-Z]/'
      ```

      ## Tips
      Control + l(C-l)で画面にある出力を消去できる#{'  '}
      詳しくはman bashのCommands for Movingを参照#{'  '}
      その他、(M-f)と(M-b)で単語単位で前後に移動できる、など#{'  '}

      ### コマンドを例示するときのドル記号($)とハッシュ(#)の違い
      - $ -> 一般ユーザー
      - # -> rootユーザー

      ## 複数の文字列を変数に入れるとき
      - `read`を使う。`while`やパイプと組み合わせる。
      ```bash
      echo 'aaa bbb ccc' | while read A B C
      do
        echo $A, $B, $C
      done
      # > aaa, bbb, ccc
      ```
    BASH_FILE

    TEST_EXIT_STATUS_FILE_CONTENT = <<~EXIT_STATUS_FILE
      ---
      tags: ["bash", "test", "status"]
      ---
      ## EXIT STATUS: CLIコマンドの終了ステータス

      man bash -> EXIT STATUSの章に載っている
      0 - 正常終了
      1 - 一般エラー
      2 - 誤用法(引数や文法エラー)

      厳密な規約はない

      ## 判定方法
      - $?を使うこと(shell-variables.mdと同じ内容)
          - $?: 直前に実行したコマンドの実行ステータス
      ```bash
      ## これで確認できる
      echo $?
      ```
    EXIT_STATUS_FILE

    TEST_HISTORY_EXPANSION_FILE_CONTENT = <<~HISTORY_EXPANSION_FILE
      ---
      tags: ["bash", "expansion"]
      ---
      ## HISTORY EXPANSION: コマンドの履歴を展開する
      - ドキュメント: HISTORY EXPANSIONという章がある
      ```
      man bash
      /HISTORY EXPANSION
      ```

      ## コマンドの再実行
      - 履歴展開 (History Expansion)
      1. 直前のコマンドを実行する
      ```bash
      $ !!
      ```

      2. インクリメンタルサーチ(Incremental search)
      - シェルプロンプトで`Ctrl - R`を押すと、コマンド履歴から逆順(Reverse)にインクリメンタル検索を実行できる

      3. 最近のstringで始まるコマンドを実行する
      ```bash
      $ !string
      ```
    HISTORY_EXPANSION_FILE

    TEST_FOR_FILE_CONTENT = <<~FOR_FILE
      ---
      tags: ["bash", "syntax", "documentation"]
      ---
      ## bash - for 文
      - 動機: bashだとパイプラインとxargsだけだとfilterのようなものを作成するのが難しかった...
          - xargsの後にbash -c '<command>'とすれば出来そうだったけど

      ```bash
      ##
      ## man bashの中のSHELL GRAMMARという章のCompound Commandsという項に載っている
      ## 次で大体見つかるはず
      man bash
      /^SHELL GRAMMAR

      ## パターン１
      ## for name [ in word ] ; do list ; done
      ## nameがfor文の中で使える変数になる。[ in word ]は色々なパターンがあったと思うが、
      ## ここでは、コマンド置換としている。doの後のlistのところに処理を書いて、doneで終了
      ## 例:
      for DIRS in `find "$HOME/repo/memorandum/memo" -type f`; do
        echo $DIRS
      done
      ```
    FOR_FILE

    TEST_REDIRECTION_FILE_CONTENT = <<~REDIRECTION_FILE
      ---
      tags: ["bash", "Redirection", "I/O", "documentation"]
      ---
      ## Redirection: 標準出力と標準エラー出力の結果を表示しない場合
      - ドキュメント
      ```bash
      man bash
      /^REDIRECTION
      ```

      ### 出力を捨てるとき
      1. 標準出力だけ捨てる
      ```bash
      ls ~/Downloads/ > /dev/null
      ```

      2. 標準エラー出力だけ捨てる
      ```bash
      ls ~/Downloads/do-not-exist-file.txt 2> /dev/null
      echo $? # will return 1

      ## これは普通にlsの実行結果が表示される
      ls ~/Downloads/ 2> /dev/null
      ```

      3. 両方とも捨てる
      ```bash
      ## 従来の方法？
      command -v ls 2>&1 > /dev/null

      ## Bash 4.0だと次の書き方でもOKらしい
      command -v ls &> /dev/null
      ```
    REDIRECTION_FILE

    TEST_SPECIAL_PARAMETERS_FILE_CONTENT = <<~SPECIAL_PARAMETERS_FILE.freeze
      ---
      tags: ["bash", "Notation", "Tips", "documentation"]
      ---
      ## Special Parameters: $?, $!など
      ### ドキュメントの探し方
          - ?, !など、それぞれの記号ごとに、$を付けて展開したときの説明が載っている
      ```bash
      man bash
      /Special Parameters
      ```

      ### 概要
      - Special Parameterは$ を付けて展開する(Parameter Expansion)

      #### 変数の一覧
      - $#: スクリプトや関数に渡された引数の数
          - Ref: Expands to the number of positional parameters in decimal

      - $?: 直前に実行したコマンドの実行結果。0ならTrueである。
          - Ref: Expands to the status of the most recently executed foreground pipeline.

      - $!: 直前に実行したコマンドのプロセスID#{' '}
          - Ref: Expands to the process ID of the most recently executed background (asynchronous) command.
    SPECIAL_PARAMETERS_FILE

    TEST_COMMAND_HISTORY_FILE_CONTENT = <<~COMMAND_HISTORY_FILE
      ---
      tags: ["zsh", "documentation", "command history"]
      ---
      ## Zshのコマンド履歴について
          - fcコマンドを使う
          - コマンド履歴はtmuxだとウィンドウごとである

      ## ドキュメントの探し方
      ```zsh
      man zshbuiltins
      /fc
      ```

      ### Tips
      - /historyで検索すると、"Same as fc -l" と記載がある
          - zshではhistoryコマンドの代わりにfc -lコマンドを使う

      ## fcコマンドの例
      ```zsh
      # 直前のコマンド履歴を見る
      # fc -l

      # 数が指定できる
      # fc -l 500

      # 全ての履歴を番号なしで表示する
      fc -ln 1

      ## コマンド履歴の集計
      fc -ln 1 | sort | uniq -c | sort

      ## コマンドの文字列検索
      fc -lm "git*"
      ```
    COMMAND_HISTORY_FILE

    TEST_TEST_DOUBLE_FILE_CONTENT = <<~TEST_DOUBLE_FILE
      ---
      tags: ["Test", "glossary"]
      ---
      ## Test Double: テストダブル - 実際のコンポーネントを置き換える代替品
          - Imposterとも呼ぶ

      1. Test Stub: スタブ
      2. Test Spy: スパイ
      3. Mock Object: モック
      4. Fake Object: フェイク
      5. Dummy Object: ダミー
    TEST_DOUBLE_FILE

    TEST_GHOSTTY_FILE_CONTENT = <<~GHOSTTY_FILE
      ---
      tags: ["TUI", "Terminal"]
      ---
      ## 例
      - 新規タブを作成
      <kbd>⌘</kbd> + <kbd>T</kbd>

      - タブを移動
          - <kbd>Shift</kbd> + <kbd>⌘</kbd> + <kbd>[</kbd>
          - <kbd>Shift</kbd> + <kbd>⌘</kbd> + <kbd>]</kbd>
    GHOSTTY_FILE

    TEST_TIG_FILE_CONTENT = <<~TIG_FILE
      ---
      tags: ["TUI", "Terminal", "git"]
      ---
      ## Tig: gitの履歴などを確認できるTUI
      ## 操作
      - `O`: 画面を最大にする
          - 差分画面(view-diff)で`O`を押すと画面が最大になる

      ## Viewのスイッチ
      `h`や`d`、`m`を押すとそれぞれに割り当てられたViewに切り替わる。詳細はview-help画面で確認すること
    TIG_FILE

    TEST_CC_FILE_CONTENT = <<~CC_FILE
      ---
      tags: ["architecture", "metrics"]
      ---
      ## CC: Cyclomatic Complexity: 循環的複雑度(あるいはMcCabe)
      ### 定義: M = E - N + 2P
          - M: 循環的複雑度
          - E: グラフのエッジ数 => 概して条件分岐の数のこと
          - N: グラフのノード数 => if文の条件節のところの数か？
          - P: グラフの連結部分 => 最終的な遷移状態の数のことだったかな？

      ### どれくらいが良いのか
      1. Rubocop: デフォルトが7
      2. 高橋寿一: 20以下
      3. 「ソフトウェアアーキテクチャの基礎」: 業界的には10以下で、筆者としては5以下を推奨
      => 言語による部分が大きいかも？　JavaとRubyならJavaの方が高くなるかもしれない。
    CC_FILE

    TEST_PRINCIPLES_FILE_CONTENT = <<~PRINCIPLES_FILE
      ## Principles: プログラミングのアーキテクチャに関する原理原則

      ### コメントに変数のfooなどを書き込むことについて
      - 次の原則に反する場合が多い
          - コメントに実装の詳細を書かない
              - Avoid implementation details in comments.
          - 冗長なコメントを避ける
              - Avoid redundant comments.
          - 自己説明的なコードを優先する
              - Prefer self-documenting code.
          - コメントには、「what」ではなく「why」を書く
              - Comments should explain why, not what.
          - コメントとコードの内容を一致させる
              - Keep comments in sync with the code.
    PRINCIPLES_FILE

    TEST_COMPILER_MEMO_FILE_CONTENT = <<~COMPILER_MEMO_FILE
      ---
      tags: ["コンパイラ"]
      ---
      ##  compiler-memo: 「コンパイラ」(Aho他) についてのメモ書きや演習問題
      Aho. p.55
      次の文法: S -> S S + | S S * | aについて
      a) この文法によって、記号列aa+a*がどのようにして生成されるか
      -)
      S
      -> S S *
      -> S a *
      -> S S + a *
      -> a a + a *

      b)
        S --> S -----> S -> a
           -> S -> a   S -> a
           -> *        +

      Aho. p.219
      文法S => (S)S | eについて、例えばSを(S)Sで置き換えることを、導出するといい、S => (S)Sで表す
      ex) S => (S)S => ((S)S)S => ((S)S)(S)S => ((S)(S)S)(S)S => (()())()

      Aho. p.222
      文脈自由文法: S => S S + | S S * | a
      記号列: aa+a*

      a) 最左導出とb) 最右導出
      ) S => S S * => S S + S * まで導出して
      a) => a S + S * => a a + S * => a a + a *

      これは違う: b) => S S + a * => S a + a * => a a + a *
      正解はb) S => S S * => S a * => S S + a * => S a + a * => a a + a *

      左再帰
      次のような文脈自由文法がある (p.207 - (4.1))
      E => E + T | T
      T => T * F | F
      F => ( E ) | id
      この文法は左再帰である。

      左再帰を含む生成規則A => Aa | bは次のような非左再帰の生成規則によって置き換えられる。
      a) A => Aa | b
      b) A => bR
         R => aR | e

      これを使って(4.1)を次のように書き換える(4.14)
      - 生成規則(Production Rule)
      E  => T E'
      E' => + T E' | e
      T  => F T'
      T' => * F T' | e
      F => ( E ) | id

      FIRST(E') = {+, e}
      FIRST(T') = {*, e}
      FIRST(F) = {(, id}
      FIRST(E) = FIRST(T) = FIRST(F) = {(, id}
      ## FIRST(E) -> FIRST(T E') -> FIRST(T)
      ## FIRST(T) -> FIRST(F T') -> FIRST(F)

      FOLLOW(E) = {), $}
      FOLLOW(T) = FOLLOW(T') = {+, ), $}
      FOLLOW(F) = {+, *, ), $}
    COMPILER_MEMO_FILE

    TEST_CHAPTER_3_FILE_CONTENT = <<~CHAPTER_3_FILE.freeze
      ---
      tags: ["Security", "HTTP"]
      ---
      # 第三章　Webセキュリティの基礎
      ## HTTP

      ### リクエストメッセージ
      ```
      ## 一行目はリクエストラインと呼ばれる
      ### メソッド URL プロトコルバージョン
      GET http://example.jp/31/31-001.php HTTP/1.1
      ## 二行目以降はヘッダと呼ばれる
      host: example.jp
      User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:129.0) Gecko/20100101 Firefox/129.0
      Referer: https://example.jp/31/
      ```

      ### レスポンスメッセージ
      ```
      ## ステータスライン
      ### プロトコルバージョン ステータスコード テキストフレーズ
      HTTP/1.1 200 OK
      ## ヘッダ
      ### 空行が現れるまでヘッダが続く
      Date: Thu, 29 Aug 2024 20:10:30 GMT
      ...
      ## 空行

      ## ボディ
      <body>
      5:10</body>
      ```

      ### POSTメソッドのリクエストメッセージ
      ```
      ## リクエストメッセージの抜粋
      POST http://example.jp/31/31-003.php HTTP/1.1
      Referer: https://example.jp/31/31-002.php
      Content-Type: application/x-www-form-urlencoded
      Content-Length: 63
      host: example.jp
      ## 空行

      ## ボディ
      name=%E6%A9%8B%E6%9C%AC&mail=aaa%40example.com&gender=%E7%94%B7
      ```


      ### hiddenパラメータのメリット
      - hiddenは利用者自身からは書き換えできるが、情報漏洩や第三者からの書き換えに関しては堅牢
      #{'    '}

      ### ステートレスなHTTP認証
      - HTTPには認証機能がサポートされている。これをHTTP認証と呼ぶ。
      - 実装方式により、Basic認証やNTLM認証、Digest認証などがある。
      - HTTPがステートレスなプロトコルであることから、HTTP認証もステートレスである。

      ### Basic認証
      - リクエストメッセージにAuthorizationヘッダを付与する。次の形式である。
          - 一度認証に成功すると、ブラウザが自動的にAuthorizationヘッダを付与する。
          - そのため、見かけ上は認証状態が保たれているように見えるが、実際にはリクエスト毎にIDとパスワードが送出されており、認証状態は保持されていない。
          - このようにBasic認証はステートレスなので、ログアウトという概念もない。
      ```
      Authorization: Basic encode(<username>:<password>)
      ```


      ## クッキーとセッション管理
      - HTTPはステートレスであるため、サーバー側では状態を保持しない。
      - しかし、アプリケーションでは状態を保持したい要求がある。このようにアプリケーションの状態を覚えておくことをセッション管理という。
      - このセッション管理をHTTPで実現するために、クッキーという仕組みが導入されている。

      ### サンプルアプリケーションの例
      - 最初のログイン画面を表示させると次のレスポンスが返ってくる。
      ```
      HTTP/1.1 200 OK
      Content-Length: 279
      Content-Type: text/html; charset=UTF-8
      ## Webサーバーからブラウザに対してクッキー値を覚えるよう命令
      Set-Cookie: PHPSESSID=8cc8e8cd9d99b775b22864e9b3650fc4
      ```

      - ログイン画面の「ログイン」ボタンをクリックすると、次のリクエストがブラウザからサーバーに送信される。
      ```
      POST http://example.jp/31/31-021.php HTTP/1.1
      host: example.jp
      Content-Type: application/x-www-form-urlencoded
      Content-Length: 22
      Referer: https://example.jp/31/31-020.php
      ## 同じサイト(example.jp)にリクエストを送信する際は、覚えたクッキー値を送信する。
      ## 有効期限が設定されていないクッキーは、ブラウザを終了させるまで有効。
      Cookie: PHPSESSID=8cc8e8cd9d99b775b22864e9b3650fc4
      ```

      ### セッションIDに求められる要件
      1. 第三者がセッションIDを推測できないこと
          - 開発ツールの提供するセッション管理機構を利用すること
      #{'    '}
      2. 第三者からセッションIDを強制されないこと
          - 認証後にセッションIDを変更すること
      #{'    '}
      3. 第三者にセッションIDが漏洩しないこと
          - クッキーのDomain属性は原則として設定しない
          - クッキーのHttpOnly属性は基本的に設定する

      ## 受動的攻撃と同一オリジンポリシー

      ### 受動的攻撃
      - Webサイトの利用者に罠を仕掛けるなどの攻撃手法。
          - ブラウザとWebサイトのそれぞれで対策を行う必要がある。

      ### ブラウザのセキュリティ機能 - サンドボックスという考え方
      - JavaScriptのサンドボックス
          - ローカルファイルへのアクセス禁止
          - プリンタなどの資源の利用禁止 (画面表示は可能)
          - ネットワークアクセスの制限 (同一オリジンポリシー)
      - 異なるホストのJavaScriptからのアクセスは拒否される。
      #{'    '}
      #### 同一オリジンである条件
      - URLのホストが一致している
      - スキーム(プロトコル)が一致している
      - ポート番号が一致している

      ### JavaScript以外のクロスドメインアクセス
      - frame要素とiframe要素
          - iframe(frame)要素はクロスドメインのアクセスができる。
      #{'    '}
      - img要素
          - img要素のsrc属性はクロスドメインの指定が可能。
      #{'    '}
      - script要素
          - script要素にsrc属性を指定すると他のサイトからJavaScriptを読み込むことができる。
      #{'    '}
      - CSS
          - CSSはクロスドメインでの読み込みができる。
      #{'    '}
      - form属性のaction要素
          - form属性のaction要素もクロスドメインの指定ができる。また、formの送信はJavaScriptから常に操作できる。これを悪用した攻撃手法がクロスサイト・リクエストフォージェリ(CSRF)
      #{'    '}

      ## CORS(Cross-Origin Resource Sharing)
      - 同一オリジンポリシーの制限を超えて、サイト間でデータのやり取りをするための仕様。
      - シンプルなリクエストの場合は、次のHTTPレスポンスヘッダを付与して送信する。

      ```
      Access-Control-Allow-Origin: http://example.jp
      ```
      - シンプルでないリクエストの場合、ブラウザはプリフライトリクエストというHTTPリクエストを送信する。
      - クッキーなどの認証用のヘッダを伴うクロスオリジンリクエストは、次の両方を満たす必要がある。
          - XMLHttpRequestオブジェクトのwithCredentialsプロパティをtrueにする
          - レスポンスヘッダとしてAccess-Control-Allow-Credentials: trueを返す
    CHAPTER_3_FILE

    TEST_COMMIT_MESSAGES_FILE_CONTENT = <<~COMMIT_MESSAGES_FILE
      ---
      tags: ["English", "Messages", "git"]
      ---
      ## Commit messages: コミットメッセージ向け
      ### エラーの解消
      - Suppressed unused-export warnings

      ### 定数と型を集約化
      - Consolidate constants and types for the report domain

      ### hooksから純粋関数を切り分け
      - Extract pure utility functions from hooks

      ## コミットメッセージ例文集
      - URL: https://gist.github.com/mono0926/e6ffd032c384ee4c1cef5a2aa4f778d7

      ### 追加: Add
      - メソッドや機能、ファイルやオプションを追加したときに使う
      - "Add ~ to/for ~"の形式が多い
      #### 例
      - Add Throws flag and ThrowsLoc to AbstractFunctionDecl
      - Add build script
      - Add a typealias to avoid a build ordering dependency between projects
      - Add a helper method mayHaveOpenedArchetypeOperands to SILInstruction

      ### 切り替え: Use ~ instead of ~
      - 何かを別のものに切り替えた場合は"Use ~ instead of ~"を使うことが多いようだ
      - また、"Change ~ to ~"も使う
      #### 例
      - Use arrays instead of while loops
      - Use weak pointer instead of manual bookkeeping
      - Change all uses of 'CInt' to 'Int32' in the SDK overlay
      - Change Integer#year to return a Fixnum instead of a Float to improve consistency

      ### 対応/制限解除/可能
      - Add support for/Make it possible to/Allowを使う
      #### 例
      - Add support for closure contexts to readMetadataFromInstance()
          - 該当の関数がクロージャのコンテキストを取り扱えるようにした
      - Add support for activating and deactivating package-specific keymaps
      - Add support for launching HTML files directly
      - Make it possible to call `reflect` multiple times
      - Make it possible to set a data type for variables that come out of constants
          - 定数の結果から出てくる変数に型を適用した
      - Allow pane to be shrunk independently of its contents' width
          - ペインをコンテンツ幅と独立して縮小できるようにした

      ### 使用: Use
      - Useを使う。前置詞/接続詞としてfor, in, ifなどを使う
      #### 例
      - Use const for util require
      - Use unique text editor title in window and tab titles
      - Use an empty object if metadata is ~null
      - Use target_link_libraries for fat executable dependencies

      ### 改良
      - Make O CかImproveを使う
      #### 例
      - Make the clone function more generic
      - Make IO faster for v8 compile cache
      - Make model constructor argument to addViewProvider optional
      - Make Browser::Quit more robust
      - Make Menu.getApplicationMenu() public
      - Improve incompatible native module error message
      - Improve readability of multi-line command
      - Improve folds behavior when duplicating lines
      - Improve deprecated message on webPreferences options

      ### 制御/制限/制約
      - Don't ~かAvoidを使う。Don't use ~ が多い
      #### 例
      - Don't bail reading a metadata instance if swift_isaMask isn't available
      - Don't exit until the parent asks for an instance
      - Don't use MatchesExtension for matching filters
      - Don't use ES6 class for AutoUpdater windows class
      - Avoid "distinct" if a subquery has already materialized
      - Avoid infinite recursion when bad values are passed to tz aware fields

      ### Emit
      - データの出力や生成など。
      #### 例
      - Emit field metadata for @objc classes
      - Emit reflection info for protocols

      ### テストの追加: Assert
      - Add assert/assertions/asserts forを使う
      #### 例
      - Add assert for role with app name in label
      - Add assertions for no available bookmark
      - Add asserts for properties
      - Add assert statement for debugging

      ### 除去: 不要コード・ロジック・オブジェクト
      - Removeを使う
      - * trailing: 末尾(の)
      #### 例
      - Remove some dead code
      - Remove unused variables
      - Remove unnecessary line feeds
      - Remove trailing whitespace
      - Remove debug statement
      - Remove redundant mapType{Into,OutOf}Context() calls

      ### 移動: コードの移動
      - Moveを使う
      #### 例
      - Move function signature analysis to a Util
      - Move markInvalidGenericSignature() to a method on TypeChecker

      ### リネーム: 名前の修正
      - "Rename ~ to ~"とする
      #### 例
      - Rename environment -> environmentHelpers
      - Rename watchProjectPath to watchProjectPaths
      - Rename generic arguments
      - fullVersion -> writeFullVersion

      ### 微修正・タイポの修正
      - Fixを使う。その他、Add missing名詞、なども使う。
      #### 例
      - Fix typos
      - Fix a typo
      - Fix a test
      - Fix typo in DevTools Extensions tutorial
      - Fix includes order
      - Fix wrong markdown
      - Add missing return
      - Add missing period in comment

      ### バグ・動作の修正
      WIP
    COMMIT_MESSAGES_FILE

    TEST_PROMPT_AI_FILE_CONTENT = <<~PROMPT_AI_FILE
      ---
      tags: ["English", "AI prompt"]
      ---
      ## Prompt AI: AIとの対話用
      ### 修正依頼
          - エラーがあれば直してほしい
      1. Please fix any errors. -> 少し丁寧
      2. Fix any errors if found. -> 自然

      ### 出力して欲しい・AIが読みやすい形で
          - AIが読みやすいようにpbcopyに渡して
      - Please pipe the output to pbcopy in an AI-readable format.
    PROMPT_AI_FILE

    TEST_VOCABULARY_ABOUT_COMPUTER_FILE_CONTENT = <<~VOCABULARY_ABOUT_COMPUTER_FILE
      ---
      tags: ["English", "Vocabulary"]
      ---
      ## Vocabulary about computer: 計算機科学に関する英単語
      - Instance: 例、実例
          - プログラミングだと具体的なオブジェクトのことをいう

      - 認証と認可
          - Authentication: 認証
              - 利用者が本人であることを確認すること
          - Authorization: 認可
              - 認証された利用者に権限を与えること


      ### 用語集
      - WikipediaのGlossary of computer science
          - https://en.wikipedia.org/wiki/Glossary_of_computer_science
    VOCABULARY_ABOUT_COMPUTER_FILE

    TEST_VOCABULARY_FILE_CONTENT = <<~VOCABULARY_FILE
      ---
      tags: ["English", "Vocabulary"]
      ---
      ## Vocabulary: 英単語帳
      - opaque: 不透明な, not able to be seen through
    VOCABULARY_FILE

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
        file_content: TEST_BUILTIN_FILE_CONTENT,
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
        file_content: TEST_LANG_JAVASCRIPT__FILE_CONTENT,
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
        absolute_path: '/Users/hy/repo/memorandum/memo/lang/python/uv.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/lang/python/',
        relative_path: 'lang/python/',
        filename: 'uv',
        file_content: TEST_UV_FILE_CONTENT,
        tags: ['CLI', 'Python', 'Package Manager', 'Project Manager']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/lang/ruby/array.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/lang/ruby/',
        relative_path: 'lang/ruby/',
        filename: 'array',
        file_content: TEST_LANG_RUBY__FILE_CONTENT,
        tags: %w[Ruby 配列 Creation Concatenation データ構造]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/lang/ruby/bit.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/lang/ruby/',
        relative_path: 'lang/ruby/',
        filename: 'bit',
        file_content: TEST_BIT_FILE_CONTENT,
        tags: %w[Ruby ビット演算]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/lang/ruby/class.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/lang/ruby/',
        relative_path: 'lang/ruby/',
        filename: 'class',
        file_content: TEST_CLASS_FILE_CONTENT,
        tags: %w[Ruby memo-summary]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/lang/ruby/gem.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/lang/ruby/',
        relative_path: 'lang/ruby/',
        filename: 'gem',
        file_content: TEST_GEM_FILE_CONTENT,
        tags: ['CLI', 'Ruby', 'Package Manager']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/lang/ruby/minitest.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/lang/ruby/',
        relative_path: 'lang/ruby/',
        filename: 'minitest',
        file_content: TEST_MINITEST_FILE_CONTENT,
        tags: ['Ruby', 'Testing Framework']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/lang/ruby/print.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/lang/ruby/',
        relative_path: 'lang/ruby/',
        filename: 'print',
        file_content: TEST_PRINT_FILE_CONTENT,
        tags: %w[Ruby print 配列 比較 標準出力]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/lang/ruby/ri.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/lang/ruby/',
        relative_path: 'lang/ruby/',
        filename: 'ri',
        file_content: TEST_RI_FILE_CONTENT,
        tags: %w[Ruby CLI documentation]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/lang/ruby/setup.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/lang/ruby/',
        relative_path: 'lang/ruby/',
        filename: 'setup',
        file_content: TEST_SETUP_FILE_CONTENT,
        tags: %w[Ruby setup]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/lang/ruby/struct.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/lang/ruby/',
        relative_path: 'lang/ruby/',
        filename: 'struct',
        file_content: TEST_STRUCT_FILE_CONTENT,
        tags: %w[Ruby 連想配列 構造体 データ構造 値オブジェクト]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/lang/ruby/yard.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/lang/ruby/',
        relative_path: 'lang/ruby/',
        filename: 'yard',
        file_content: TEST_YARD_FILE_CONTENT,
        tags: ['Ruby', 'Generate documentation']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/markdown.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/',
        relative_path: './',
        filename: 'markdown',
        file_content: TEST_MARKDOWN_FILE_CONTENT,
        tags: ['記法']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/meta/memo-summary.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/meta/',
        relative_path: 'meta/',
        filename: 'memo-summary',
        file_content: TEST_MEMO_SUMMARY_FILE_CONTENT,
        tags: %w[meta summary]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/neovim/command.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/neovim/',
        relative_path: 'neovim/',
        filename: 'command',
        file_content: TEST_COMMAND_FILE_CONTENT,
        tags: ['neovim', 'Command Line Mode']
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
        absolute_path: '/Users/hy/repo/memorandum/memo/neovim/text-objects.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/neovim/',
        relative_path: 'neovim/',
        filename: 'text-objects',
        file_content: TEST_TEXT_OBJECTS_FILE_CONTENT,
        tags: ['neovim', 'Normal Mode', 'Operator']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/neovim/virtual-text.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/neovim/',
        relative_path: 'neovim/',
        filename: 'virtual-text',
        file_content: TEST_VIRTUAL_TEXT_FILE_CONTENT,
        tags: ['neovim']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/security/web/session.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/security/web/',
        relative_path: 'security/web/',
        filename: 'session',
        file_content: TEST_SESSION_FILE_CONTENT,
        tags: %w[Security Web Session Cookie 考察]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/setting/dockerfile.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/setting/',
        relative_path: 'setting/',
        filename: 'dockerfile',
        file_content: TEST_DOCKERFILE_FILE_CONTENT,
        tags: ['Docker']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/setting/makefile.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/setting/',
        relative_path: 'setting/',
        filename: 'makefile',
        file_content: TEST_MAKEFILE_FILE_CONTENT,
        tags: ['Task Runner']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/shell/bash/bash.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/shell/bash/',
        relative_path: 'shell/bash/',
        filename: 'bash',
        file_content: TEST_BASH_FILE_CONTENT,
        tags: %w[bash documentation Tips]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/shell/bash/exit-status.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/shell/bash/',
        relative_path: 'shell/bash/',
        filename: 'exit-status',
        file_content: TEST_EXIT_STATUS_FILE_CONTENT,
        tags: %w[bash test status]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/shell/bash/expansion/history-expansion.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/shell/bash/expansion/',
        relative_path: 'shell/bash/expansion/',
        filename: 'history-expansion',
        file_content: TEST_HISTORY_EXPANSION_FILE_CONTENT,
        tags: %w[bash expansion]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/shell/bash/for.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/shell/bash/',
        relative_path: 'shell/bash/',
        filename: 'for',
        file_content: TEST_FOR_FILE_CONTENT,
        tags: %w[bash syntax documentation]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/shell/bash/redirection.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/shell/bash/',
        relative_path: 'shell/bash/',
        filename: 'redirection',
        file_content: TEST_REDIRECTION_FILE_CONTENT,
        tags: ['bash', 'Redirection', 'I/O', 'documentation']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/shell/bash/special-parameters.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/shell/bash/',
        relative_path: 'shell/bash/',
        filename: 'special-parameters',
        file_content: TEST_SPECIAL_PARAMETERS_FILE_CONTENT,
        tags: %w[bash Notation Tips documentation]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/shell/zsh/command-history.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/shell/zsh/',
        relative_path: 'shell/zsh/',
        filename: 'command-history',
        file_content: TEST_COMMAND_HISTORY_FILE_CONTENT,
        tags: ['zsh', 'documentation', 'command history']
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/test-double.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/',
        relative_path: './',
        filename: 'test-double',
        file_content: TEST_TEST_DOUBLE_FILE_CONTENT,
        tags: %w[Test glossary]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/tui/ghostty.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/tui/',
        relative_path: 'tui/',
        filename: 'ghostty',
        file_content: TEST_GHOSTTY_FILE_CONTENT,
        tags: %w[TUI Terminal]
      },
      {
        target_dir: '/Users/hy/repo/memorandum/memo/',
        absolute_path: '/Users/hy/repo/memorandum/memo/tui/tig.md',
        parent_directory: '/Users/hy/repo/memorandum/memo/tui/',
        relative_path: 'tui/',
        filename: 'tig',
        file_content: TEST_TIG_FILE_CONTENT,
        tags: %w[TUI Terminal git]
      },
      {
        target_dir: '/Users/hy/repo/private-memo/memo/',
        absolute_path: '/Users/hy/repo/private-memo/memo/architecture/cc.md',
        parent_directory: '/Users/hy/repo/private-memo/memo/architecture/',
        relative_path: 'architecture/',
        filename: 'cc',
        file_content: TEST_CC_FILE_CONTENT,
        tags: %w[architecture metrics]
      },
      {
        target_dir: '/Users/hy/repo/private-memo/memo/',
        absolute_path: '/Users/hy/repo/private-memo/memo/architecture/principles.md',
        parent_directory: '/Users/hy/repo/private-memo/memo/architecture/',
        relative_path: 'architecture/',
        filename: 'principles',
        file_content: TEST_PRINCIPLES_FILE_CONTENT,
        tags: []
      },
      {
        target_dir: '/Users/hy/repo/private-memo/memo/',
        absolute_path: '/Users/hy/repo/private-memo/memo/books/compiler/compiler-memo.md',
        parent_directory: '/Users/hy/repo/private-memo/memo/books/compiler/',
        relative_path: 'books/compiler/',
        filename: 'compiler-memo',
        file_content: TEST_COMPILER_MEMO_FILE_CONTENT,
        tags: ['コンパイラ']
      },
      {
        target_dir: '/Users/hy/repo/private-memo/memo/',
        absolute_path: '/Users/hy/repo/private-memo/memo/books/was-book/chapter-3.md',
        parent_directory: '/Users/hy/repo/private-memo/memo/books/was-book/',
        relative_path: 'books/was-book/',
        filename: 'chapter-3',
        file_content: TEST_CHAPTER_3_FILE_CONTENT,
        tags: %w[Security HTTP]
      },
      {
        target_dir: '/Users/hy/repo/private-memo/memo/',
        absolute_path: '/Users/hy/repo/private-memo/memo/english/commit-messages.md',
        parent_directory: '/Users/hy/repo/private-memo/memo/english/',
        relative_path: 'english/',
        filename: 'commit-messages',
        file_content: TEST_COMMIT_MESSAGES_FILE_CONTENT,
        tags: %w[English Messages git]
      },
      {
        target_dir: '/Users/hy/repo/private-memo/memo/',
        absolute_path: '/Users/hy/repo/private-memo/memo/english/prompt-ai.md',
        parent_directory: '/Users/hy/repo/private-memo/memo/english/',
        relative_path: 'english/',
        filename: 'prompt-ai',
        file_content: TEST_PROMPT_AI_FILE_CONTENT,
        tags: ['English', 'AI prompt']
      },
      {
        target_dir: '/Users/hy/repo/private-memo/memo/',
        absolute_path: '/Users/hy/repo/private-memo/memo/english/vocabulary-about-computer.md',
        parent_directory: '/Users/hy/repo/private-memo/memo/english/',
        relative_path: 'english/',
        filename: 'vocabulary-about-computer',
        file_content: TEST_VOCABULARY_ABOUT_COMPUTER_FILE_CONTENT,
        tags: %w[English Vocabulary]
      },
      {
        target_dir: '/Users/hy/repo/private-memo/memo/',
        absolute_path: '/Users/hy/repo/private-memo/memo/english/vocabulary.md',
        parent_directory: '/Users/hy/repo/private-memo/memo/english/',
        relative_path: 'english/',
        filename: 'vocabulary',
        file_content: TEST_VOCABULARY_FILE_CONTENT,
        tags: %w[English Vocabulary]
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
      }
    ].freeze
  end
end
