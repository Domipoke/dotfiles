# Personalizzare Grub

[1]  Controllare di aver installato i seguenti pacchetti

```bash
sudo pacman -Q grub os-prober efibootmgr
```

o installarli con

```bash
sudo pacman -S grub os-prober efibootmgr
```

[2]  Modificare il file di default di grub:

```bash
sudo nano /etc/default/grub
```

    GRUB_DEFAULT=0                  Seleziona l'index di default (0 è il primo)
    GRUB_TIMEOUT=30                 Definisce il timeout di Grub per la selezione automatica. Può essere saltato premendo invio.
    GRUB_DISTRIBUTOR="Arch"         Usato per etichettare correttamente la distribuzione

    GRUB_GFXMODE=1920x1080x32       Se si hanno problemi di risoluzione delle immagini si può specificare la risoluzione
    GRUB_DISABLE_RECOVERY=true      Disabilita le opzioni di recovery

    GRUB_THEME                      Definisce il percorso al tema, questo rappresenta un'altra cartella nella stessa partizione di boot
    GRUB_DISABLE_SUBMENU=y          Disabilita i sottomenu

    GRUB_DISABLE_OS_PROBER=false    Abilita os-prober, il quale permette di ricercare tutti i sistemi operativi presenti sul pc in qualsiasi locazione.
                                    Automatizza la ricerca di windows

[3]  (Opzionale) Cerchiamo un tema da installare
   

Esisono repository utili come la seguente: (https://github.com/jacksaur/Gorgeous-GRUB)[https://github.com/jacksaur/Gorgeous-GRUB]
  
 Ce ne sono tante belle ed è una repository in continuo aggiornamento. Io utilizzo personalmente catpuccino perchè mi piace come palette cromatica.


La seleziono e mi porta alla pagina della distribuzione dove vi è la guida ufficiale che riporto qui: (NOTA. per catpuccino sostituire <flavor> con una delle varianti)
```bash
git clone https://github.com/catppuccin/grub.git && cd grub
sudo cp -r src/* /usr/share/grub/themes/
sudo nano /etc/default/grub # e porre GRUB THEME così:
GRUB_THEME="/usr/share/grub/themes/catppuccin-<flavor>-grub-theme/theme.txt"
```

[4]  (Opzionale) Esistono altre possibilità con Grub che puoi vedere qui:
    - https://github.com/VandalByte/grub-tweaks

[5] (Opzionale) Usare il secure boot

```bash
sudo pacman -S sbctl
```

- Riavviare nel BIOS
- Disativvare il Secure boot
- Pulire tutte le chiavi
- Riaprire Arch
- Verificare con

```bash
sbctl status
```

Dovresti vedere sbctl non installato ("sbctl not installed"), e secure boot disattivato ("secure boot disable")
Dunque crea le chiavi con:

```bash
sbctl create-keys
sbctl enroll-keys -m -f
```

-m serve a far funzionare le applicazioni di microsoft, -f sono chiavi del firmware
Verifica con

```bash
sbctl status
```

Dovresti vedere sbctl installato ("sbctl installed")

Ora è necessario firmare le partizioni. Sarà possibile firmare tutte tranne quelle di windows e microsoft le quali sono già firmate con le loro chiavi (Questo non è un problema).

Con

```bash
sbctl verify
```

listi le efi non firmate dalle tue chiavi, ignora se presenti quelle di Microsoft. Puoi firmare le efi ad esempio con

```bash
sbctl sign -s /boot/vmlinuz-linux
sbctl sign -s /boot/EFI/BOOT/BOOTX64.EFI
```

o più velocemente puoi firmarle tutte con

```bash
sbctl sign-all
```

Dunque verifica con

```bash
sbctl verify
```

NOTA. Se usi grub-install devi rifirmare grub usando sign o sign-all.
NOTA. Di default grub utilizza shim-lock che non trova riscontro se il secure boot è attivo e grub è firmato con key custom come in questo caso.
IMPORTANTE. È necessario rigenerare grub con la flag --disable-shim-lock

```bash
sudo grub-install --target=x86_64-efi --bot-directory=/boot --bootloader-id=GRUB --disable-shim-lock
```

Vai al passo 7

[6] Generare la preconfigurazione di grub. Se fatto il 5, salta il passaggio 6

```bash
sudo grub-install --target=x86_64-efi --boot-directory=/boot --bootloader-id=GRUB
```

[7]. Rimuovi le opzioni del menu
   Il modo più facile di rimuovere le opzioni del menu è quello di rendere i file non eseguibili usando il comando

```bash
sudo chmod -x path/to/file
```

I file che saranno "eseguiti" da grub per la creazione del menu sono collocati in /etc/grub.d/. Nel mio caso i file qui presenti erano:
00_header 10_linux 20_linux_xen 25_bli 30_os-prober 30_uefi-firmware 31_efi_bootnext 40_custom 41_custom

00_header esegue delle operazioni pre creazione del menù
10_linux è quella di arch
20_linux_xen Hypervisor il cui boot precede quello di linux. Non necessario al momento nella mia configurazione.
25_bli non crea un opzione, può essere tenuto
30_os-prober è il programma che cerca windows in modo automatico.
30_uefi-firmware lo mantengo attivo
31_efi_bootnext lo disattivo
40_custom lo disattivo (era una opzione fatta a mano per accedere al windows boot manager)
41_custom carica una configurazione personalizzata se esiste (di base non carica nulla)

Dopo aver disattivato le opzioni che non vogliamo con

```bash
sudo chmod -x /etc/grub.d/file
```





[8] Crea configurazione

Eseguiamo:

```bash
sudo grub-mkconfig -o /boot/grub/grub.cfg
```
