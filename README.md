# Worksheet Pertemuan 6 — State Management & Mobile Application Architecture (Course Explorer v2)

**Identitas Mahasiswa:**
- **Nama:** Liam Arta Febrio
- **NIM:** 2415051087
- **Kelas:** 4 - PTI - IKI
- **Mata Kuliah:** Pemrograman Mobile
- **Repository:** https://github.com/liamarfb/worksheet5

## Arsitektur & Tanggung Jawab Folder (Audit Tahap 16)
Arah dependency: `screens/widgets` → `providers` → `repositories` → `services` → `models` + `assets/data/student_data.json`.

- `lib/models/` — Representasi entitas data terstruktur (`Course` & `Course.fromJson`), bebas ketergantungan UI.
- `lib/services/` — Akses sumber data teknis (`CourseService` membaca `rootBundle.loadString` & `jsonDecode`), bebas widget UI.
- `lib/repositories/` — Abstraksi lapisan data (`CourseRepository`) sehingga `Provider` tidak bergantung langsung pada JSON asset atau API tertentu.
- `lib/providers/` — State holder berbasis `ChangeNotifier` (`CourseProvider`) yang mengelola `courses`, `favorites`, `isLoading`, `error`, dan `notifyListeners()` tanpa menyimpan `BuildContext`.
- `lib/screens/` — Halaman utama UI (`ResponsiveShell`, `HomePage`, `CoursesPage`, `FavoritesPage`, `CourseDetailPage`) yang hanya membaca/memicu state via `Provider`.
- `lib/widgets/` — Komponen UI reusable (`CourseCard`, `StudentHeaderBanner`).
- `lib/ws6_stages/` — Eksperimen bertahap Tahap 1–15 (local/shared state, prop drilling, lifting state, `ValueNotifier`, `ChangeNotifier`, `watch/read/Consumer`, async state, debugging state).
