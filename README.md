[![CI](https://github.com/<OWNER>/<REPO>/actions/workflows/main.yaml/badge.svg)](https://github.com/<OWNER>/<REPO>/actions/workflows/main.yaml)

# MyPortofolio Mobile
Nama : Nadin Putri Cahyani
NPM : 2506623332
Kelas : PBP E

---
## Tugas 7
### Pertanyaan Reflektif 
1. **Jelaskan apa yang dimaksud dengan widget tree pada Flutter dan bagaimana hubungan induk-anak (parent-child) bekerja antar-widget!**
   - Widget tree adalah struktur hirarki hierarkis di mana antarmuka aplikasi Flutter dibangun dari kumpulan widget yang saling bersarang (nested). Hubungan parent-child bekerja dengan cara widget induk (parent) mengatur tata letak, ukuran, atau batasan (constraints) bagi widget anak (child), sementara widget anak merender elemen visual atau fungsionalitas spesifik yang ada di dalamnya.

2. **Sebutkan semua widget yang kamu gunakan dalam proyek ini dan jelaskan fungsinya masing-masing!**
   - `MaterialApp`: Widget utama yang membungkus aplikasi dan menyediakan konfigurasi dasar seperti tema, judul, dan rute navigasi.
   - `Scaffold`: Menyediakan kerangka visual tata letak standar Material Design (seperti `appBar` dan `body`).
   - `AppBar`: Menampilkan bilah navigasi di bagian atas layar.
   - `SingleChildScrollView`: Memungkinkan konten di dalam body dapat digulir (scroll) untuk mencegah terjadinya overflow layar.
   - `Padding`: Memberikan jarak ruang kosong (padding) di sekeliling widget anaknya.
   - `Column`: Menyusun widget anak secara vertikal (ke bawah).
   - `Row`: Menyusun widget anak secara horizontal (mendatar).
   - `Card`: Wadah dengan efek bayangan (elevasi) untuk membungkus kartu informasi.
   - `Text`: Menampilkan teks di layar.
   - `SizedBox`: Memberikan kotak dengan ukuran tinggi atau lebar tertentu untuk memberi jarak antar widget.
   - `Center`: Memposisikan widget anaknya agar berada di tengah-tengah ruang yang tersedia.
   - `GridView.count`: Menyusun daftar widget dalam bentuk grid atau kisi dengan jumlah kolom tertentu.
   - `Material`: Menyediakan efek visual material design (seperti warna latar dan sudut melengkung).
   - `InkWell`: Menambahkan efek animasi sentuhan interaktif (ripple effect) saat sebuah widget ditekan.
   - `Container`: Kotak serbaguna untuk mengatur ukuran, dekorasi, dan padding komponen.
   - `Icon`: Menampilkan ikon grafis vektor bawaan.

3. **Apa fungsi dari widget MaterialApp? Jelaskan mengapa widget ini umumnya digunakan sebagai root widget pada aplikasi Flutter!**
   - `MaterialApp` berfungsi sebagai fondasi utama aplikasi yang mengatur konfigurasi global seperti pustaka desain Material, manajemen rute (navigation routes), tema warna (`ThemeData`), judul aplikasi, dan pelokalan. Widget ini digunakan sebagai root widget karena menyatukan seluruh komponen material design yang dibutuhkan aplikasi agar dapat berjalan secara konsisten di berbagai platform.

4. **Jelaskan perbedaan antara StatelessWidget dan StatefulWidget! Kapan kita sebaiknya memilih StatelessWidget dan kapan harus menggunakan StatefulWidget?**
   - `StatelessWidget` adalah widget yang bersifat statis (tidak memiliki state yang dapat berubah setelah dirender; tampilannya murni bergantung pada konfigurasi awal). Sebaliknya, `StatefulWidget` dapat melacak dan memutasi perubahan state secara dinamis menggunakan fungsi `setState()`, sehingga antarmuka dapat diperbarui ulang (re-rendered) ketika data berubah. Kita memilih `StatelessWidget` untuk komponen tampilan tetap, dan `StatefulWidget` untuk komponen yang memerlukan interaktivitas dinamis (seperti form input, tombol counter, atau pengambilan data asinkron).

5. **Apa itu BuildContext dan mengapa penting di Flutter? Bagaimana penggunaannya di dalam metode build?**
   - `BuildContext` adalah objek yang mereferensikan lokasi suatu widget di dalam widget tree. `BuildContext` sangat penting karena memungkinkan widget untuk mengetahui posisinya dan mengakses data warisan dari widget induknya (seperti tema aplikasi lewat `Theme.of(context)` atau navigasi lewat `Navigator.of(context)`). Di dalam metode `build`, context diteruskan sebagai parameter untuk membangun elemen turunan yang bergantung pada konfigurasi hierarki di atasnya.

6. **Jelaskan konsep hot reload di Flutter dan apa perbedaannya dengan hot restart! Kapan kita tidak bisa hanya mengandalkan hot reload dan harus melakukan hot restart atau full restart?**
   - Hot reload memasukkan file kode yang telah diubah ke dalam Dart Virtual Machine yang sedang berjalan tanpa mereset status aplikasi (variabel state tetap utuh), sehingga proses pembaruan UI menjadi sangat cepat. Hot restart, di sisi lain, memuat ulang seluruh aplikasi dari awal dan mereset status state ke kondisi nol. Kita tidak bisa mengandalkan hot reload dan harus melakukan hot restart atau full restart ketika terjadi perubahan pada struktur global (seperti inisialisasi variabel di dalam fungsi `main()`, perubahan pada kelas state, penambahan aset baru, atau modifikasi pada konfigurasi native platform).

### AI Disclosure
- Tool yang Digunakan: Google Gemini
- Tautan Log / Sesi percakapan: [Sesi Percakapan Gemini](https://share.gemini.google/4IyTTNW2Asf5)
- Strategi Prompting:
  1. Mengonsultasikan panduan instalasi Dart SDK di Windows melalui beberapa pilihan metode (winget, Chocolatey, atau manual ZIP) serta menentukan opsi paling praktis.
  2. Meminta verifikasi terkait penempatan direktori proyek Flutter di folder lokal profil pengguna serta penanganan peringatan path ganda antara Dart bawaan Flutter dan winget.
  3. Meminta solusi terhadap pesan error Hypervisor driver saat instalasi Android Studio dan langkah pengecekan diagnostik menggunakan `flutter doctor`.
  4. Mendiskusikan struktur impor file antara `main.dart` dan `menu.dart` serta melakukan pembersihan cache terminal dan *reload window* pada VS Code.

- Bagian yang Dibantu AI:
  1. Penjelasan rekomendasi pemilihan instalasi Dart menggunakan `winget` agar lebih praktis bagi pengguna Windows.
  2. Panduan langkah demi langkah untuk memindahkan jalur `flutter\bin` ke posisi teratas pada Environment Variables (PATH) Windows serta cara menyegarkan cache PowerShell.
  3. Solusi penanganan error komponen Android Emulator Hypervisor Driver serta cara mengabaikan peringatan komponen Visual Studio yang tidak wajib untuk pengembangan Android/Web.
  4. Penjelasan alur ketergantungan berkas (entry point) di Flutter di mana `main.dart` mengimpor `menu.dart` untuk merender halaman utama aplikasi.

- Keterbatasan AI & Perbaikan Mandiri:
  1. AI memberikan panduan teoritis dan langkah-langkah administratif sistem operasi, namun eksekusi langsung perubahan Environment Variables, restart terminal, dan verifikasi perangkat menggunakan `flutter devices` dilakukan secara mandiri di komputer lokal.
  2. Pengujian perintah `flutter run -d chrome` serta pengecekan visual aplikasi di peramban Google Chrome dijalankan dan diverifikasi secara langsung oleh pengguna.

---
## Tugas 8
### Pertanyaan Reflektif
1. **Jelaskan perbedaan antara Navigator.push(), Navigator.pushReplacement(), dan Navigator.pop(). Metode apa yang digunakan untuk membuka formulir dari kartu aksi? Jelaskan juga bagaimana opsi Home di drawer membawa pengguna kembali ke halaman utama.**
- Navigator.push() digunakan untuk membuka halaman baru tanpa menghapus halaman sebelumnya dari navigation stack. Jadi, pengguna masih bisa kembali ke halaman sebelumnya menggunakan tombol Back.
- Navigator.pushReplacement() digunakan untuk mengganti halaman yang sedang dibuka dengan halaman baru. Halaman sebelumnya tidak lagi berada di posisi aktif dalam navigation stack.
- Navigator.pop() digunakan untuk menutup halaman yang sedang dibuka dan kembali ke halaman sebelumnya.

Pada aplikasi ini, kartu aksi Add Experience dan Add Project menggunakan Navigator.push() untuk membuka halaman formulir. Dengan begitu, pengguna bisa kembali ke halaman utama setelah selesai mengisi formulir atau menekan tombol Back.

Sementara itu, pada LeftDrawer, opsi Home menggunakan Navigator.pushReplacement() untuk membuka kembali MyHomePage. Dengan cara ini, halaman yang sedang dibuka langsung digantikan oleh halaman utama sehingga pengguna bisa kembali ke halaman Home dari halaman lain.

2. **Bagaimana susunan Scaffold, AppBar, dan Drawer membantu menjaga struktur halaman tetap konsisten? Berikan satu contoh penggunaan warna tema portofolio di lebih dari satu halaman.**
Scaffold digunakan sebagai kerangka utama setiap halaman. Di dalamnya terdapat AppBar sebagai bagian atas halaman, Drawer sebagai menu navigasi, dan body sebagai tempat menampilkan konten utama.

Penggunaan struktur yang sama pada MyHomePage, ProjectFormPage, dan ExperienceFormPage membuat tampilan aplikasi lebih konsisten. Pengguna juga tidak perlu mempelajari ulang letak menu navigasi setiap kali berpindah halaman.

Contohnya, warna utama portofolio diambil menggunakan Theme.of(context).colorScheme.primary. Warna ini digunakan sebagai warna latar AppBar di beberapa halaman dan juga sebagai warna utama tombol Save. Dengan begitu, tampilan setiap halaman tetap memiliki identitas warna yang sama.

3. **Mengapa tata letak tersebut dipilih untuk formulir? Jelaskan peran widget pengatur jarak dan widget penggulir ketika ruang layar terbatas.**
Formulir menggunakan Column karena susunan input lebih mudah dibaca jika ditampilkan secara vertikal, dari satu field ke field berikutnya. Khusus untuk pemilihan tanggal mulai dan selesai, digunakan Row agar kedua input bisa ditampilkan berdampingan.

Widget SizedBox dan Padding digunakan untuk memberikan jarak antarfield maupun antara field dan tombol. Tujuannya supaya formulir tidak terlihat terlalu padat dan setiap bagian lebih mudah dibedakan.

Selain itu, digunakan SingleChildScrollView agar seluruh isi formulir tetap bisa diakses dengan cara menggulir layar. Hal ini penting terutama ketika aplikasi dibuka di layar yang kecil atau ketika keyboard muncul saat pengguna sedang mengisi formulir. Dengan begitu, field maupun tombol Save tetap bisa dijangkau.

4. **Apa peran GlobalKey<FormState>, validator, dan validate() saat tombol Simpan ditekan? Berikan satu contoh nilai yang ditolak oleh validasi dan jelaskan mengapa memilih jenis input atau papan ketik saja belum cukup.**
- GlobalKey<FormState> digunakan untuk mengakses kondisi atau state dari widget Form. Melalui key ini, aplikasi bisa menjalankan proses validasi seluruh input ketika tombol Save ditekan.
- validator berisi aturan untuk memeriksa apakah nilai yang dimasukkan pengguna sudah sesuai dengan ketentuan. Sementara itu, validate() digunakan untuk menjalankan seluruh validator pada field yang ada di dalam formulir.

Contohnya, jika pengguna mengisi bagian Role / Position hanya dengan spasi seperti "   ", input tersebut akan ditolak karena dianggap belum mengisi data yang valid. Contoh lainnya adalah deskripsi yang kurang dari 10 karakter atau tanggal selesai yang lebih awal daripada tanggal mulai.

Pemilihan jenis input dan keyboard saja belum cukup untuk memastikan data yang dimasukkan benar. Misalnya, penggunaan keyboard teks hanya memudahkan pengguna dalam mengetik, tetapi tidak bisa memastikan bahwa input tidak kosong atau hanya berisi spasi. Begitu juga dengan pemilihan tanggal, yang belum tentu mencegah pengguna memilih tanggal selesai sebelum tanggal mulai. Oleh karena itu, tetap diperlukan validasi untuk memastikan data yang disimpan sudah memenuhi ketentuan.

### AI Disclosure
- Tool yang Digunakan: ChatGPT
- Tautan Log / Sesi percakapan: [Sesi Percakapan](https://chatgpt.com/share/6b0438a5-6194-83ec-a075-d88125e1b920)
- Strategi Prompting:
Menggunakan pendekatan diskusi secara bertahap dengan mengajukan pertanyaan mengenai konsep dan implementasi Flutter yang digunakan dalam tugas. Diskusi dimulai dari memahami perbedaan metode navigasi (Navigator.push(), Navigator.pushReplacement(), dan Navigator.pop()), penggunaan Scaffold, AppBar, dan Drawer, hingga menentukan susunan widget yang sesuai untuk formulir. Selanjutnya, diskusi dilanjutkan dengan menanyakan cara menggunakan showDatePicker(), menyimpan tanggal yang dipilih, serta menggabungkan validasi tanggal dengan validasi TextFormField. Ketika ditemukan error saat menjalankan aplikasi, percakapan dilanjutkan dengan membahas kemungkinan penyebab dan langkah untuk memeriksanya.

- Bagian yang Dibantu AI:
Membantu memahami konsep navigasi dan struktur layout Flutter, memberikan arahan dalam menyusun formulir Experience, menjelaskan penggunaan DateTime, showDatePicker(), GlobalKey<FormState>, dan validator, serta membantu menganalisis error No MaterialLocalizations found dan kemungkinan perbaikannya. AI juga membantu memberikan gambaran implementasi kode dan menjelaskan fungsi dari setiap bagian agar lebih mudah dipahami dan disesuaikan dengan proyek yang sedang dikerjakan.

- Keterbatasan AI & Perbaikan Mandiri:
AI terkadang memberikan contoh implementasi yang belum sepenuhnya sesuai dengan struktur proyek yang sudah ada, sehingga kode yang diberikan tidak selalu bisa langsung digunakan. Selain itu, saran perbaikan error masih perlu disesuaikan dengan kondisi proyek. Oleh karena itu, dilakukan pemeriksaan dan penyesuaian kode secara mandiri, terutama pada bagian navigasi, validasi tanggal, dan struktur widget. Error yang muncul saat aplikasi dijalankan juga ditelusuri kembali dengan memeriksa konfigurasi MaterialApp dan localization. Pengujian dilakukan secara langsung untuk memastikan fitur dapat berjalan sesuai kebutuhan tugas.

---
## Tugas 9
### Backend & Deployment
* **Django Backend Repository:** `https://github.com/nadincahyani/myportofolio`
* **Deployed API Base URL:** `https://nadin-putri-myportofolio.pws.cs.ui.ac.id`
* **Endpoint Utama:**
  * `GET /api/v1/projects/`, `POST /api/v1/projects/`, `PUT /api/v1/projects/<id>/`, `DELETE /api/v1/projects/<id>/`
  * `GET /api/v1/experience/`, `POST /api/v1/experience/`, `PUT /api/v1/experience/<id>/`, `DELETE /api/v1/experience/<id>/`
  * `GET /api/v1/education/`
  * `POST /api/v1/auth/token/`, `POST /api/v1/auth/logout/`

### Setup
1. Ambil dependensi dengan `flutter pub get`.
2. Generate berkas `*.g.dart` secara lokal menggunakan `dart run build_runner build --delete-conflicting-outputs`.
3. Jalankan aplikasi dengan mengonfigurasi base URL API lewat `API_BASE_URL`, misalnya:
   ```bash
   flutter run --dart-define=API_BASE_URL=[https://nadin-putri-myportofolio.pws.cs.ui.ac.id](https://nadin-putri-myportofolio.pws.cs.ui.ac.id)

### Pertanyaan Reflektif
1. **Mengapa kita menggunakan `@JsonSerializable(fieldRename: FieldRename.snake)` dan `@JsonKey(includeToJson: false)` alih-alih mengirim objek `Map<String, dynamic>` mentah langsung dari widget? Jelaskan satu bug yang dicegah atau dapat dicegah oleh pendekatan ini pada model bagianmu.**
Kalau merakit Map<String, dynamic> mentah langsung di widget, risiko salah ketik nama key (misalnya tech_stack atau project_image_url) atau lupa menyesuaikan format snake_case DRF bakal lebih besar, apalagi kalau dipakai di banyak tempat. Dengan @JsonSerializable(fieldRename: FieldRename.snake), konversi nama field dari camelCase di Dart ke snake_case di JSON otomatis ditangani oleh json_serializable. Sementara @JsonKey(includeToJson: false) dipakai supaya field yang diatur server seperti id tidak ikut terbawa saat toJson() dipanggil untuk request POST atau PUT.

Contoh bug yang bisa dicegah di model Project (dan model lain): kalau merakit Map manual saat membuat atau mengupdate project, id yang masih null bisa ikut terkirim atau nama field seperti project_image_url bisa typo sehingga bikin validasi di backend DRF gagal. Dengan anotasi tersebut, id otomatis diabaikan saat serialisasi keluar dan nama field selalu sinkron dengan serializer DRF.

2. **Mengapa `Future` yang diteruskan ke `FutureBuilder` harus diinisialisasi di dalam `initState()` alih-alih langsung di dalam `build()`, dan mengapa `ApiClient` sebaiknya melempar `ApiException` daripada mengembalikan `null` pada respons HTTP non-2xx?**
Metode build() di Flutter bisa terpanggil berulang kali saat UI di-rebuild (misalnya karena setState atau perubahan layout). Kalau Future dibuat langsung di dalam build(), setiap kali build() jalan maka request API juga ikut kepanggil ulang dan bikin tampilan list balik lagi ke loading atau ngirim request berlebih. Makanya Future diinisialisasi di initState() (dan cuma diganti lagi pas refresh atau balik dari halaman detail/form yang mengubah data).

Sementara itu, ApiClient lebih baik melempar ApiException daripada mengembalikan null karena kalau cuma null, kita kehilangan info penting seperti status code (400, 401, 404, 500, dll.) dan pesan error dari server. Dengan ApiException, lapisan UI dan autentikasi bisa membedakan jenis error—misalnya kalau statusnya 401, aplikasi bisa langsung logout(), nampilin SnackBar, dan minta login ulang.

3. **Bandingkan `SessionAuthentication` milik Django (dari Tutorial 04/07) dengan `TokenAuthentication` milik DRF (dari Tutorial 10). Mengapa `myportfolio_mobile` menggunakan `TokenAuthentication` sementara `SessionAuthentication` tetap diaktifkan pada backend Django?**
SessionAuthentication mengandalkan session di sisi server dan cookie + mekanisme CSRF yang biasa dipakai di browser/web, sedangkan TokenAuthentication memakai token/key yang dikirim secara eksplisit lewat header Authorization: Token <key> di tiap request tanpa bergantung pada cookie browser.

Di myportfolio_mobile, TokenAuthentication dipakai karena aplikasi mobile lebih cocok kirim kredensial token per request lewat HTTP client (http), bukan mengandalkan cookie sesi browser. Di sisi lain, SessionAuthentication tetap diaktifkan di backend Django supaya akses berbasis web/admin/Browsable API Django tetap bisa berjalan normal pakai sesi.

4. **Jelaskan peran job `build` (`very_good_workflows`) dan `build_apk` dalam pipeline `.github/workflows/main.yaml` milikmu (termasuk pemeriksaan apa saja yang dijalankan `very_good_workflows` di balik layar). Mengapa berkas `*.g.dart` dimasukkan ke `.gitignore` meskipun CI membutuhkannya untuk menganalisis dan membangun aplikasi?**
Job build memakai very_good_workflows (flutter_package.yml@v2) sebagai gerbang pengecekan kualitas kode sebelum bikin APK. Di balik layar, workflow ini menjalankan setup (dart run build_runner build --delete-conflicting-outputs), pengecekan analisis/linting dan format kode ala Very Good (flutter analyze / aturan lint), serta menjalankan test (flutter test dengan mengecualikan **/*.g.dart dan min_coverage: 0). Setelah job build lolos, job build_apk jalan (needs: build) untuk checkout repo, setup Flutter, ambil dependensi, jalanin build_runner, nge-build flutter build apk --release dengan --dart-define=API_BASE_URL=..., lalu mengunggah hasilnya sebagai artefak app-release-apk.

Berkas *.g.dart tetap masuk .gitignore karena isinya kode hasil generate otomatis dari model @JsonSerializable—kalau di-commit ke Git, sering bikin diff panjang atau konflik saat kode model berubah. Baik di lokal maupun di GitHub Actions, file *.g.dart memang dirancang untuk di-generate otomatis lewat build_runner sebelum dianalisis atau di-build.

### AI Disclosure
- Tool yang Digunakan: Google Gemini
- Tautan Log / Sesi percakapan: [Sesi Percakapan Gemini](https://share.gemini.google/pgdmKMpfEiey)
- Strategi Prompting:
  1. Menanyakan penyebab `dateDisplay` tidak tampil pada kartu detail Experience (`Period: Ongoing`) dan hilang saat data diperbarui, serta mencari letak berkas terkait di proyek.
  2. Mendiskusikan fungsi `item_card.dart` pada halaman utama, alasan `SnackBar` tidak muncul saat menekan tombol `Add Experience`, serta perbedaannya dengan `project_card.dart`.
  3. Menanyakan penyebab *warning* `_clearControllers` yang tidak terpakai di `lib/screens/project_form.dart` serta cara menambahkan pesan konfirmasi (`SnackBar`/alert) saat proses *update* data berhasil.

- Bagian yang Dibantu AI:
  1. Identifikasi kemungkinan penyebab `dateDisplay` tidak tampil atau hilang saat edit (logika tampilan `Period` saat `isOngoing` aktif, pengisian nilai awal *controller* di `initState()`, atau pemetaan *field* JSON `date_display`) serta panduan lokasi berkas di `lib/screens/`, `lib/models/`, dan `lib/widgets/`.
  2. Penjelasan bahwa `menu.dart` mengimpor `project_card.dart` (bukan `item_card.dart`) serta adanya `return;` sebelum pemanggilan `SnackBar` pada `item_card.dart`, berikut saran penyatuan kartu aksi dan pengecekan `mounted`.
  3. Penjelasan *warning* `unused_element` pada `_clearControllers` di `project_form.dart` dan pola menampilkan `SnackBar` konfirmasi *update* setelah `await` dan pengecekan `mounted`.

- Keterbatasan AI & Perbaikan Mandiri:
  1. AI tidak dapat mengakses langsung berkas di penyimpanan lokal tanpa kode atau tangkapan layar yang diberikan, sehingga penelusuran berkas dan penyesuaian alur *alert*/konfirmasi *update* dilakukan langsung di proyek pengguna.
  2. Penyesuaian akhir pada tampilan `dateDisplay`, pembersihan kode, dan pengujian alur aplikasi dilakukan secara mandiri oleh pengguna.