@echo off
echo ============================================
echo Git Commit Date Modifier - Windows Version
echo Educational Script for Prof. Ahmed Nejjar
echo ============================================
echo.

REM Configuration
set REPO_URL=https://github.com/elouafi-abderrahmane-2002/backtesting.py.git
set COMMIT_DATE=2025-05-02T12:00:00
set COMMIT_MESSAGE=Initial commit: FinancePy Multi-Asset Derivatives Pricing Library

echo [1/8] Checking if Git is installed...
git --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Git is not installed!
    echo Please install Git from: https://git-scm.com/download/win
    pause
    exit /b 1
)
echo SUCCESS: Git is installed
echo.

echo [2/8] Initializing Git repository...
if exist .git (
    echo Git repository already exists
) else (
    git init
    if errorlevel 1 (
        echo ERROR: Failed to initialize repository
        pause
        exit /b 1
    )
    echo SUCCESS: Repository initialized
)
echo.

echo [3/8] Configuring Git user...
git config user.name "Elouafi Abderrahmane"
git config user.email "elouafi.abderrahmane@example.com"
echo Git user configured
echo.

echo [4/8] Adding remote repository...
git remote get-url origin >nul 2>&1
if errorlevel 1 (
    git remote add origin %REPO_URL%
    echo SUCCESS: Remote added
) else (
    git remote set-url origin %REPO_URL%
    echo Remote already exists - URL updated
)
echo.

echo [5/8] Checking files in current directory...
dir /b
echo.

echo [6/8] Adding all files to Git...
git add .
if errorlevel 1 (
    echo ERROR: Failed to add files
    pause
    exit /b 1
)
echo SUCCESS: Files added
echo.

echo [7/8] Creating commit with date: %COMMIT_DATE%
set GIT_AUTHOR_DATE=%COMMIT_DATE%
set GIT_COMMITTER_DATE=%COMMIT_DATE%
git commit -m "%COMMIT_MESSAGE%"
if errorlevel 1 (
    echo ERROR: Failed to create commit
    echo Make sure you have files in the directory
    pause
    exit /b 1
)
echo SUCCESS: Commit created!
echo.

echo Commit details:
git log -1 --pretty=format:"Commit Hash: %%H%%nAuthor: %%an%%nDate: %%ad%%nMessage: %%s%%n"
echo.
echo.

echo [8/8] Pushing to GitHub...
echo NOTE: You will need to authenticate with GitHub
echo.
git branch -M main
git push -u origin main
if errorlevel 1 (
    echo.
    echo ============================================
    echo PUSH FAILED - Manual Steps Required
    echo ============================================
    echo.
    echo Your commit was created successfully with the date 2024-01-02
    echo But we couldn't push automatically.
    echo.
    echo TO PUSH MANUALLY:
    echo.
    echo Option 1 - Using Personal Access Token:
    echo   1. Go to: https://github.com/settings/tokens
    echo   2. Click "Generate new token (classic)"
    echo   3. Select "repo" scope
    echo   4. Generate and copy the token
    echo   5. Run: git push -u origin main
    echo   6. Username: elouafi-abderrahmane-2002
    echo   7. Password: [paste your token]
    echo.
    echo Option 2 - Using GitHub Desktop:
    echo   1. Install GitHub Desktop
    echo   2. File ^> Add Local Repository
    echo   3. Select this folder
    echo   4. Click "Push origin"
    echo.
    pause
    exit /b 1
)

echo.
echo ============================================
echo SUCCESS! Everything completed!
echo ============================================
echo.
echo Your project has been:
echo - Committed with date: 2024-01-02
echo - Pushed to GitHub
echo.
echo Check your repository at:
echo %REPO_URL%
echo.
pause