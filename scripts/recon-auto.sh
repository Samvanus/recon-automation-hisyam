# memanggil bash untuk menjalankan bash
#!/bin/bash

# membuat direktori logs secara otomatis apabila direktori tidak tersedia
mkdir -p logs

# mencatat waktu mulai scan script ke terimnal dan masuk ke file progress.log
echo "$(date) mulai scan" | tee -a logs/progress.log

# melakukan scan ke banyak target melalui syntax $@
for TARGET in "$@"
do
# mencatat target setiap domain yang di scan beserta timestamp
echo "$(date) Scan Target : $TARGET" | tee -a logs/progress.log

# 1. subfinder mencari subdomain secara pasif / pihak ke 3 dan perintah 2>> (stderr) mengarahkan error atau jalur 2 ke errors.log
# 2. anew untuk memfilter subdomain yang sama / duplikat sekaligus menyimpan ke file all-subdamin.txt
# 3. httpx mencari subdomain yang aktif saja beserta status, code dan judul halaman beserta mengarahkan stderr atau jalur 2 ke errors.log
# 4. tee menyimpan hasil dari perintah sebelumnya disimpan secara append tidak overwrite kedalam file live.txt dan progress.log
subfinder -d $TARGET -silent 2>> logs/errors.log | anew all-subdomains.txt | httpx -silent -status-code -title 2>> logs/errors.log | tee -a live.txt logs/progress.log
done

# mencatat timestamp dan memunculkan tulisan scan selesai pada terminal dan juga disimpan ke progress.log
echo "$(date) Scan Selesai" | tee -a logs/progress.log
