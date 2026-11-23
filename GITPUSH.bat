@echo off
chcp 65001 >nul
setlocal

cd /d "%~dp0"

echo [1/4] Gitリポジトリの状態を確認しています...
git status
if errorlevel 1 (
    echo [エラー] Gitリポジトリではないか、Gitが見つかりません。
    pause
    exit /b 1
)

echo.
set /p COMMIT_MSG="コミットメッセージを入力してください（空欄の場合は自動日時）: "
if "%COMMIT_MSG%"=="" (
    set "COMMIT_MSG=update: %date% %time%"
)

echo.
echo [2/4] 変更ファイルをステージングしています...
git add -A
if errorlevel 1 (
    echo [エラー] git add に失敗しました。
    pause
    exit /b 1
)

echo [3/4] コミットを作成しています...
git commit -m "%COMMIT_MSG%"
if errorlevel 1 (
    echo [情報] コミット対象の変更がないか、コミットに失敗しました。
    pause
    exit /b 1
)

echo [4/4] リモートリポジトリへ push しています...
git push
if errorlevel 1 (
    echo [エラー] git push に失敗しました。認証情報やリモートブランチ、競合状態を確認してください。
    pause
    exit /b 1
)

echo.
echo 完了しました。最新内容がリモートへ push されました。
pause
endlocal