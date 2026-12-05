#!/data/data/com.termux/files/usr/bin/bash
# Uploads this folder to your GitHub account; GitHub Actions then builds the kernel.
set -e
cd "$(dirname "$0")"
REPO="${1:-nebula-ksu-build}"

pkg install -y git gh
gh auth status >/dev/null 2>&1 || gh auth login -h github.com -p https -w -s workflow
gh auth setup-git

LOGIN=$(gh api user -q .login)
[ -d .git ] || git init -q -b main
git config user.name "$LOGIN"
git config user.email "$LOGIN@users.noreply.github.com"
git add .github ksu-next-nebula.patch termux.sh
git diff --cached --quiet || git commit -qm "Nebula Prime: KernelSU Next build"
gh repo create "$REPO" --public --source . --push

echo
echo "Build started: https://github.com/$LOGIN/$REPO/actions"
echo "When it is green, run:"
echo "  gh run download -R $LOGIN/$REPO -n kernel -D /sdcard/Download"
