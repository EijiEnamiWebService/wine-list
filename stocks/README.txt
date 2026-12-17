株式チャート一覧 v21（iPhone Safari対応）

【修正点】
Safariの一部バージョンで structuredClone がなくJavaScriptが停止し、銘柄タブが表示されない問題を解消しました。
端末幅に応じて表示は自動調整されます。銘柄・EPS・売却ラインなど従来の機能は維持しています。

【GitHub Pagesに公開する】
1. このZIPを解凍します。
2. 既存のGitHub Pages用リポジトリの stocks/ フォルダ内の index.html を新版で置き換えます。
   manifest.webmanifest と sw.js は同梱しています（既存ファイルを同梱版に置き換えても構いません）。
3. iPhone Safariで https://eijienamiwebservice.github.io/wine-list/stocks/?v=21 を開きます。
4. もし画面が以前のままならSafariの「再読み込み」を実行してください。
5. Safariの「共有」→「ホーム画面に追加」でショートカットを作れます。

【PCとiPhoneで異なる設定になる理由】
株価以外の銘柄追加・削除・売却ライン・EPS手入力は各ブラウザの保存領域に記録され、端末間では自動同期されません。
PC側の v21 ページで「銘柄追加・データ管理」→「設定をバックアップ」を実行し、JSONをiPhoneへ渡します。
iPhone側の同じメニューにある「バックアップを復元」からJSONを取り込んでください。
※PCで従来の v19 を別のローカルHTMLファイルとして開いていた場合、保存内容が自動で v21 に移らないことがあります。

【注意】
iPhoneの「ファイル」アプリ内のHTMLプレビューはJavaScriptを正しく実行できないことがあります。Safariで公開URLを開いてください。
GitHub Pagesの公開ファイルに含めた初期登録銘柄は第三者からも閲覧可能です。
売却ライン・手入力EPSは端末内に保存されます。オンライン株価取得には通信環境が必要です。
