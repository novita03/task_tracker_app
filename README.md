# Task Management App

## Deskripsi

Task Management App adalah aplikasi Flutter sederhana untuk mengelola daftar tugas (Task Management) yang dibangun menggunakan Flutter, Riverpod, dan Supabase.

Aplikasi ini memungkinkan pengguna untuk:

* Melihat daftar task
* Menambah task
* Mengubah task
* Menghapus task
* Mengubah status task (Pending / Done)
* Melihat detail task
* Pull To Refresh
* Infinite Scroll Pagination
* Local Caching

---

# Cara Menjalankan Project

## 1. Clone Repository

```bash
git clone <repository-url>
```

## 2. Install Dependency

```bash
flutter pub get
```

## 3. Konfigurasi Supabase

Isi konfigurasi Supabase pada file yang digunakan untuk inisialisasi aplikasi.

Contoh:

```dart
await Supabase.initialize(
  url: 'YOUR_SUPABASE_URL',
  anonKey: 'YOUR_SUPABASE_ANON_KEY',
);
```

## 4. Jalankan Aplikasi

```bash
flutter run
```

Untuk menjalankan pada device tertentu:

```bash
flutter devices
flutter run -d <device_id>
```

---

# Struktur Project

```text
lib/
│
├── app/
│   ├── app.dart
│   └── router.dart
│
├── core/
│   ├── services/
│   │   ├── supabase_service.dart
│   │   └── task_cache_service.dart
│   │
│   └── widgets/
│       ├── app_loader.dart
│       ├── app_error.dart
│       └── app_empty.dart
│
└── features/
    └── task/
        ├── models/
        │   └── task_model.dart
        │
        ├── repositories/
        │   └── task_repository.dart
        │
        ├── providers/
        │   └── task_provider.dart
        │
        ├── pages/
        │   ├── task_list_page.dart
        │   ├── task_detail_page.dart
        │   ├── add_task_page.dart
        │   └── edit_task_page.dart
│
        └── widgets/
            ├── task_card.dart
            ├── task_form.dart
            ├── task_status_chip.dart
            └── task_tab.dart
```

---

# Struktur Database

Tabel yang digunakan:

| Kolom       | Tipe      |
| ----------- | --------- |
| id          | bigint    |
| title       | text      |
| description | text      |
| is_done     | boolean   |
| created_at  | timestamp |
| updated_at  | timestamp |

---

# Penjelasan Arsitektur

Project ini menggunakan pendekatan **Feature-Based Architecture** yang dipadukan dengan **Repository Pattern**.

Setiap fitur memiliki folder sendiri yang berisi:

* Model
* Repository
* Provider
* Pages
* Widgets

Tujuan pendekatan ini adalah agar project lebih mudah dikembangkan dan dipelihara ketika fitur bertambah banyak.

Alur data aplikasi:

```text
UI
 ↓
Provider (Riverpod)
 ↓
Repository
 ↓
Supabase / Local Cache
```

---

# Penjelasan State Management

Project ini menggunakan **Riverpod AsyncNotifier** sebagai state management.

Contoh:

```dart
final taskProvider =
    AsyncNotifierProvider<
      TaskNotifier,
      List<TaskModel>
    >(
      TaskNotifier.new,
    );
```

Business logic ditempatkan pada Provider sehingga UI hanya bertanggung jawab untuk menampilkan data dan menerima input dari pengguna.

Keuntungan pendekatan ini:

* Memisahkan business logic dan UI
* Mudah dikelola
* Mudah dikembangkan
* Lebih mudah untuk testing

---

# Penjelasan Repository Pattern

Repository digunakan sebagai lapisan yang bertanggung jawab terhadap akses data.

Contoh:

```text
TaskRepository
```

Tugas repository:

* Mengambil data task
* Menambah task
* Mengubah task
* Menghapus task
* Mengubah status task
* Menangani local cache

Dengan cara ini UI tidak berhubungan langsung dengan Supabase.

---

# Navigasi Aplikasi

Navigasi aplikasi menggunakan **Named Route** yang dikelola melalui file:

```text
app/router.dart
```

Contoh penggunaan:

```dart
Navigator.pushNamed(
  context,
  AppRouter.addTask,
);
```

Dengan pendekatan ini seluruh route aplikasi tersimpan di satu tempat sehingga lebih mudah dipelihara.

---

# Implementasi Pagination

Aplikasi menggunakan Infinite Scroll untuk mengurangi jumlah data yang diambil dalam satu request.

Pagination dilakukan menggunakan:

```dart
.range(start, end)
```

pada query Supabase.

Setiap request mengambil:

```text
10 data
```

Keuntungan:

* Loading awal lebih cepat
* Mengurangi penggunaan bandwidth
* Tetap responsif meskipun jumlah data bertambah banyak

---

# Implementasi Local Caching

Aplikasi menggunakan:

```text
SharedPreferences
```

untuk menyimpan data task terakhir yang berhasil diambil dari server.

Alur kerja:

```text
Supabase
 ↓
Simpan ke Cache
 ↓
Tampilkan Data
```

Jika request ke server gagal:

```text
Cache Lokal
 ↓
Tampilkan Data
```

Dengan cara ini pengguna masih dapat melihat data yang sebelumnya pernah dimuat walaupun koneksi internet sedang bermasalah.

---

# Alasan Memilih Teknologi

## Flutter

Dipilih karena memungkinkan pengembangan aplikasi mobile secara cepat dengan satu codebase.

## Riverpod

Dipilih karena:

* Dependency Injection bawaan
* Memisahkan business logic dari UI
* Mudah dikembangkan
* Mudah di-testing

## Supabase

Dipilih karena:

* Menggunakan PostgreSQL
* Setup cepat
* Mudah diintegrasikan dengan Flutter
* Cocok untuk aplikasi CRUD

## SharedPreferences

Dipilih karena:

* Ringan
* Mudah digunakan
* Cukup untuk kebutuhan local cache sederhana

## Repository Pattern

Dipilih untuk memisahkan logic akses data dari UI dan state management sehingga struktur project lebih rapi dan mudah dipelihara.

---

# Fitur Yang Sudah Diimplementasikan

✅ Menampilkan daftar task

✅ Menambah task

✅ Mengubah task

✅ Menghapus task

✅ Mengubah status task

✅ Detail task

✅ Pull To Refresh

✅ Infinite Scroll Pagination

✅ Local Caching

✅ Riverpod State Management

✅ Integrasi Supabase

