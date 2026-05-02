# Nfinder
​A lightweight command-line tool to identify and list files within a directory that do not contain a specific string or value.

### Requirements
- bash
- findutils
- grep

### Installation
```bash
cd /opt
git clone https://github.com/Blziko/nfinder
chmod +x nfinder/nfinder.sh
ln -sf nfinder/nfinder.sh /usr/bin/nfinder
cd
```

### Usage
```bash
nfinder --find=<text> --target=<directory>
```