# strata-colab-cli di Android (Termux)

Panduan ini memasang Ubuntu di Termux menggunakan `proot-distro`, lalu memasang
Colab CLI dan kebutuhan skrip di dalam Ubuntu.

## Persiapan

1. Pasang Termux dari F-Droid atau GitHub, lalu buka Termux dan jalankan:

   ```bash
   pkg update
   pkg install git
   ```

2. Clone repo ini atau buka direktori repo yang sudah ada, lalu jalankan:

   ```bash
   bash ./setup-termux.sh
   ```

   Skrip memasang `proot-distro`, menginstal Ubuntu bila belum ada, lalu
   menyiapkan Colab CLI dan kunci SSH di Ubuntu.

3. Masuk ke Ubuntu dan autentikasi akun Google untuk Colab:

   ```bash
   bash ./termux-ubuntu.sh
   cd /opt/strata-colab-cli-termux
   colab usage
   ```

## Menjalankan Strata

Setelah autentikasi, tetap di shell Ubuntu dan gunakan perintah yang sama seperti
di WSL:

```bash
./up.sh
./status.sh
./logs.sh
./down.sh
```

WebUI dan API tersedia di `http://localhost:8080` dan
`http://localhost:8080/v1`. Untuk masuk kembali ke Ubuntu, jalankan
`bash ./termux-ubuntu.sh` dari Termux; direktori repo akan tersedia di
`/opt/strata-colab-cli-termux`.

Pastikan penggunaan jaringan diizinkan untuk Termux. Menjalankan sesi GPU
Colab tetap memakai kuota komputasi Colab; jalankan `./down.sh` setelah selesai.
