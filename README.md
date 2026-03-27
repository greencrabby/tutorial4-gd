# Tutorial 4
## Implementasi Level 2
### Spawner Level 2
Pada level 2, saya menambahkan tipe enemy baru berupa musuh yang bergerak secara horizontal dari kanan ke kiri layar. Enemy ini bergerak dengan cara mengurangi posisi x setiap frame menggunakan kecepatan tertentu sehingga terlihat seperti terbang melintasi level. Untuk mendeteksi tabrakan dengan player, enemy ini menggunakan `Area2D` dengan `CollisionShape2D`. Ketika player menyentuh enemy tersebut, sistem akan langsung memindahkan scene ke LoseScreen.

Untuk membuat enemy muncul secara dinamis, saya menggunakan sistem spawner yang melakukan instansiasi scene enemy secara berkala. Pada awalnya enemy hanya muncul pada satu ketinggian tertentu, namun kemudian saya memodifikasi sistem tersebut agar posisi spawn bervariasi pada sumbu Y. Dengan variasi posisi Y, enemy yang bergerak dari kanan ke kiri dapat muncul pada beberapa jalur ketinggian yang berbeda. Hal ini membuat gameplay menjadi lebih dinamis dan meningkatkan tingkat kesulitan karena player tidak dapat memprediksi posisi enemy secara pasti.
### Desain Level 2
Desain level 2 dibuat dengan mempertimbangkan pergerakan enemy yang datang dari arah kanan ke kiri. Platform dan ketinggian terrain dibuat bervariasi agar player harus melompat dan berpindah posisi untuk menghindari enemy yang terbang. Beberapa platform juga ditempatkan pada ketinggian yang berbeda sehingga player tidak selalu berada pada satu jalur horizontal yang sama. Dengan variasi ini, player harus lebih memperhatikan posisi enemy yang datang dan menyesuaikan jalur pergerakan untuk menghindarinya.

# Tutorial 6
## Implementasi Retry 
Pada lose screen, saya  menambahkan tombol yang berfungsi untuk kembali ke Main Menu. Sebelumnya, ketika player kalah, game hanya berhenti pada layar tersebut. Dengan adanya tombol ini, player dapat langsung kembali ke menu utama tanpa harus me-restart game secara manual. Ketika tombol ditekan, sistem akan kembali menggunakan fungsi `change_scene_to_file()` untuk berpindah ke scene Main Menu.
## Implementasi Stage Select
Pada scene Stage Select, saya menambahkan tiga tombol utama yaitu:

- Tombol untuk masuk ke Level 1
- Tombol untuk masuk ke Level 2
- Tombol untuk kembali ke Main Menu

Setiap tombol dihubungkan dengan `signal pressed()` yang akan menjalankan fungsi untuk berpindah scene sesuai dengan tujuan masing-masing. Dengan sistem ini, player dapat dengan bebas memilih level yang ingin dimainkan. Pendekatan ini cukup sederhana karena setiap tombol langsung mengarah ke scene tertentu tanpa menggunakan sistem tambahan seperti level locking atau progress tracking.