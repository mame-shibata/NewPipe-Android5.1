# NewPipe Android 5.1

NewPipe v0.29.3 をベースに、Android 5.1（API 22）で動作するようビルド設定と依存関係を調整した非公式ポートです。

このプロジェクトは TeamNewPipe の公式配布物ではありません。上流プロジェクトの著作権表示とライセンスを維持した派生プロジェクトです。

## 対応環境

| 項目 | 設定 |
|---|---|
| ベースバージョン | NewPipe 0.29.3 |
| 最小 Android バージョン | Android 5.1（API 22） |
| targetSdk | 35 |
| compileSdk | 37 |
| Android Build Tools | 36.0.0 |
| Gradle Wrapper | 9.4.0 |
| Kotlin | 2.3.20 |
| JDK | 21 |
| NewPipe Extractor | 0.27.1 |

Android 5.1（API 22）の実機でインストール・起動・動画再生を確認しています。すべての端末・サービスでの動作を保証するものではありません。

## ビルド方法

必要な環境は JDK 21、Android SDK Platform 37、Android Build Tools 36.0.0 です。Android SDK の場所は環境変数 ANDROID_HOME またはローカルの local.properties で指定してください。後者は端末ごとに異なるため、Git には登録しません。

```bash
java -version
./gradlew --no-daemon --max-workers=1 :app:assembleDebug
```

APK の出力先：

`app/build/outputs/apk/debug/app-debug.apk`

インストール：

```bash
adb install -r app/build/outputs/apk/debug/app-debug.apk
```

Debug 版のアプリ ID は `org.schabi.newpipe.debug` です。通常版の `org.schabi.newpipe` とは別アプリとしてインストールされます。

## Android 5.1 向けの主な調整

- 最小 SDK を API 22 に設定
- Core Library Desugaring を有効化
- Room のアノテーション処理を KSP から KAPT に変更
- Kotlin 2.3 系と Room のメタデータ処理の互換性を調整
- メモリの少ない環境向けに Gradle の並列処理を制限

詳細は `app/build.gradle.kts`、`gradle/libs.versions.toml`、`gradle.properties` を参照してください。

## ソース一式の取得

GitHub のファイル転送サイズに合わせ、ソースアーカイブを6分割して登録しています。`source-android5.zip.part00` から `source-android5.zip.part05` までの6ファイルをすべて同じディレクトリにダウンロードし、次を実行してください。

```bash
chmod +x join-source-archive.sh
./join-source-archive.sh
```

スクリプトが分割ファイルを結合し、SHA-256 を照合してから `source-android5/` に展開します。

## 注意事項

- 非公式の互換ポートです。TeamNewPipe が Android 5.1 での動作を保証するものではありません。
- 動画サービス側の仕様変更や Extractor の更新により、一部機能が動作しなくなる場合があります。
- APK を配布・インストールする場合は、配布元と署名情報を確認してください。
- SDK のローカル設定、Gradle キャッシュ、ビルド生成物、作業用バックアップは公開ソースに含めません。

## 上流プロジェクト

- [NewPipe](https://github.com/TeamNewPipe/NewPipe)
- [NewPipe Extractor](https://github.com/TeamNewPipe/NewPipeExtractor)
- [公式サイト](https://newpipe.net/)

## ライセンス

NewPipe は GNU General Public License v3.0 またはそれ以降（GPL-3.0-or-later）の下で公開されています。この派生プロジェクトも、リポジトリ内の LICENSE および各ファイルの著作権・ライセンス表示に従います。
