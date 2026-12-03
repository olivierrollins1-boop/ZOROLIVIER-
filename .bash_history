unzip ~/downloads/olarme.zip -d ~/olarme
pkg install gh
cd ~/olarme
gh auth login -h github.com -p https -w
gh auth setup-git
git log --oneline
git config --global user.name "Olivier"
git config --global user.email "olivier@users.noreply.github.com"
git init
git add -A
git commit -m "Olarme"
gh repo create olarme --private --source=. --push
cd ~/olarme
nano www/index.html
echo '<footer style="text-align: center; padding: 20px; font-size: 14px; color: gray; margin-top: 20px;"><p>Développé par <strong>Olivier Kazadi</strong></p><p>WhatsApp : <a href="https://wa.me/243835215608" style="color: #25D366; text-decoration: none;">+243 835 215 608</a></p></footer>' >> www/index.html
git add -A
git commit -m "Ajout signature Olivier"
git push
