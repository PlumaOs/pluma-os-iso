# Pluma OS 1.0 – projeto da ISO

Sistema baseado no **Debian 13** com o desktop **XFCE**, feito para rodar leve em PCs com pouca memória (4 GB).
Vem com o instalador gráfico **Calamares**, 5 papéis de parede e os programas abaixo.

| Para quê | Programas |
|---|---|
| Internet | Firefox |
| Trabalho | LibreOffice (Writer, Calc, Impress) |
| Filmes, vídeos e músicas | mpv, VLC |
| Edição | Shotcut (vídeo), GIMP (imagem), Audacity (áudio) |
| Jogos | RetroArch (emuladores) |
| Sistema | GParted, Synaptic, zram ativado |

Steam, OBS, Kdenlive e outros programas grandes não vão dentro da ISO.
Depois de instalar, abra o terminal e rode `pluma-extras`.

---

## Como gerar a ISO

### Opção A: num PC com Debian ou Ubuntu (ou numa máquina virtual)

1. Extraia esta pasta e abra o terminal dentro dela.
2. Rode: `sudo bash build.sh`
3. Espere de 30 a 90 minutos. Precisa de internet e de uns 15 GB livres.
4. O resultado é o arquivo `pluma-os-1.0-amd64.iso`.

### Opção B: sem Linux, usando o GitHub (grátis)

1. Crie uma conta em github.com e um repositório novo.
2. Envie todos os arquivos desta pasta para o repositório, incluindo a pasta `.github`.
3. Abra a aba **Actions**, escolha **Gerar ISO do Pluma OS** e clique em **Run workflow**.
4. Quando terminar, baixe a ISO em **Artifacts**.
   O GitHub guarda arquivos por pouco tempo e a ISO é grande (uns 2 GB). Se o limite grátis estourar, use a opção A.

---

## Testar

1. **Máquina virtual (recomendado):** no VirtualBox, crie uma VM Linux Debian 64 bits com 3 GB de RAM, 2 processadores e disco de 30 GB. Inicie pela ISO.
2. **Pen drive:** grave a ISO com o Balena Etcher ou com o Rufus (no modo DD, se ele perguntar).
3. Na área de trabalho, clique em **Instalar Pluma OS**.

Se o PC não iniciar pelo pen drive, entre na BIOS e desligue o **Secure Boot**.

---

## Se der erro

- A ISO é gerada pelo `live-build` e eu não consegui testar o build aqui.
  Se aparecer algo como `Unable to locate package NOME`, apague a linha `NOME` em `config/package-lists/pluma.list.chroot` e rode de novo.
- Para me pedir ajuda, mande as últimas 50 linhas do arquivo `build.log`.

## Para personalizar

- Papéis de parede: `config/includes.chroot/usr/share/backgrounds/pluma/`
- Programas: `config/package-lists/pluma.list.chroot`
- Barra e tema: `config/includes.chroot/etc/skel/.config/xfce4/`
