# Exécution sous Linux
## Installation des outils
### Dosbox
```bash
sudo apt update
sudo apt install dosbox
```
### Téléchargement de DEBUG.EXE via Softpedia (<a href="https://www.softpedia.com/get/Programming/Debuggers-Decompilers-Dissasemblers/DOS-Debug.shtml">Source ici</a>)
```bash
# telecharger directement sur le site ou via wget
wget https://www.softpedia.com/dyn-postdownload.php?p=123456&t=0&i=1 -O DEBUGX_1.3.2.ZIP

# extraire
unzip DEBUGX_1.3.2.ZIP -d ~/dosprogs

# vérifier les fichiers
cd ~/dosprogs
ls -l DEBUG* # doit contenir DEBUG.COM et DEBUGX.COM
```
### Configuration supplémentaire de Dosbox
```bash
# Editer le fichier de conf de dosbox
nano ~/.dosbox/dosbox*.conf

# Ajouter les lignes suivantes
[autoexec]
mount c ~/dosprogs # monter le dossier au demarrage
c: # deplacement dans le dossier et lancement de DEBUG
DEBUGX.COM  #DEBUGX pour le support 32-bit
```
### Pour lancer Dosbox
```bash
dosbox #le dossier est monté et debug est lancé automatiquement
```
## Code assembleur
Voir <a href="https://github.com/Mahery19/Assembly_project/blob/main/Mamilalaina/code">code</a>
