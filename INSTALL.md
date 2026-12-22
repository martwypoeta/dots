# Installing on a fresh mac

**1. Install nix**

```bash
curl --proto '=https' --tlsv1.2 -L https://nixos.org/nix/install | sh
```

**2. Clone**

```bash
mkdir -p ~/Code
git clone https://github.com/martwypoeta/dots.git ~/Code/dots
```

**3. First switch**

```bash
sudo nix --extra-experimental-features "nix-command flakes" run nix-darwin/master#darwin-rebuild -- switch --flake ~/Code/dots#olek
```

**4. gpg and github**

Plug in the usb stick, then:

```bash
gpg --import /Volumes/Files/martwypoeta-secret.asc
gh auth login
```
