# Extra Class 2 (Day 12) : Automation Reconnaissance with Bash
## Dokumentasi Dan Penjelasan

# Recon Automation
## Proyek otomatisasi proses reconnaissance (subdomain dan pengecekan live host / domain aktif) menggunakan Bash script.

# Struktur Direktori Dan File
- input / domains.txt : Daftar domain yang dijadikan target
- output / all-subdomains.txt : Seluruh subdomain yang di scan dalam target
- output / live.txt : Daftar subdomain yang aktif dalam target subdomain
- scripts / recon-auto.sh : Sript recon secara otomatis / automation beserta deskripsi
- logs / progress.log : log atau catatan dalam menjalankan proses script disertai timestamp
- logs / errors.log : catatan error dalam script melalui stderr
- README.md : Ringkasan penjelasan, dokumentasi / screenshoot, komentar / penjelasan

# Dokumentasi Dan Penjelasan

# Start Recon With Bash

![](Images/start-recon.png)

Menjalankan perintah recon-auto.sh yang sudah diberi akses execute, menajalankan cukup dengan perintah ./

# Domain Target Image

![](Images/cat-domains.png)

Menampilkan nama domain target yang telah kita tuju dengan perintah cat dalam mousepad kali linux

# All subdomain 

![](Images/cat-all-subdomains.png)

Menampilkan seluruh subdomain yang telah kita tulis di mousepad kali linux dengan perintah cat

# Live hosts / domain aktif

![](Images/cat-live-hosts.png)

Menampilkan seluruh live hosts atau domain aktif pada terminal

# Recon automation

![](Images/script.png)

Seluruh script yang tercantum secara singkat pada kali linux, (deskripsi ada pada direktori scripts)

# Progress log

![](Images/cat-progress.png)

Seluruh progress log disertai timestamp atau waktu start recon dan selesai recon

# Errors log

![](Images/cat-errors.png)

Seluruh error log atau stderror pada jalur 2 yang tersimpan di errors log pada saat scan, (tidak ada error dalam scanning saya)
