# Latihan Mandiri: Level 2

## Fitur Utama
* **TileMap Baru:** Menggunakan aset visual lingkungan yang berbeda dari Level 1.
* **Jurang & Objek Jatuh:** Pemain harus menghindari jurang mematikan dan rintangan yang jatuh secara berkala dari atas layar.
* **Spawner Rintangan Horizontal:** Menambahkan *spawner* baru yang memunculkan musuh lalat terbang, menggantikan rintangan ikan di Level 1.

## Proses Pengerjaan
* Menyusun arena menggunakan `TileMap` dan meletakkan `Area2D` di batas bawah level sebagai jurang.
* Membuat *scene* lalat terbang (`Area2D` + `AnimatedSprite2D`) dan objek jatuh yang langsung memicu transisi ke `LoseScreen` saat mengenai pemain.
* Membuat *script* `Spawner` menggunakan fungsi rekursif dengan jeda waktu `await get_tree().create_timer().timeout` untuk memunculkan (instansiasi) objek secara dinamis.
* Menggunakan `randf_range()` pada *spawner* agar posisi munculnya rintangan selalu bervariasi.