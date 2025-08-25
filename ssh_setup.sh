#!/bin/bash
set -e

read -p "Enter your GitHub email: " GITHUB_EMAIL

mkdir -p ~/.ssh
chmod 700 ~/.ssh

if [ ! -f ~/.ssh/github_rsa ]; then
  ssh-keygen -t rsa -b 4096 -C "$GITHUB_EMAIL" -f ~/.ssh/github_rsa -N ""
fi

eval "$(ssh-agent -s)"
ssh-add ~/.ssh/github_rsa

cat > ~/.ssh/config <<EOL
Host github.com
  HostName github.com
  User git
  IdentityFile ~/.ssh/github_rsa
  IdentitiesOnly yes
EOL

chmod 600 ~/.ssh/config

echo "✅ SSH key generated for $GITHUB_EMAIL"
echo "👉 Add this public key to your GitHub account:"
cat ~/.ssh/github_rsa.pub
