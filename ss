Untuk membaca file PDF di Python, kamu bisa menggunakan pustaka `PyPDF2` atau `pdfplumber`. Berikut adalah dua contoh cara membaca file PDF dengan masing-masing pustaka tersebut.

### 1. Menggunakan `PyPDF2`

Pustaka `PyPDF2` digunakan untuk membaca dan mengekstrak teks dari PDF. Kamu bisa menginstalnya dengan:

```bash
pip install PyPDF2
```

Berikut adalah contoh program untuk membaca teks dari file PDF menggunakan `PyPDF2`:

```python
import PyPDF2

# Fungsi untuk membaca file PDF
def baca_pdf(nama_file):
    try:
        # Membuka file PDF
        with open(nama_file, 'rb') as file:
            reader = PyPDF2.PdfReader(file)
            
            # Mengambil jumlah halaman dalam PDF
            jumlah_halaman = len(reader.pages)
            
            # Menampilkan teks dari setiap halaman
            for halaman in range(jumlah_halaman):
                page = reader.pages[halaman]
                teks = page.extract_text()
                print(f"Halaman {halaman + 1}:\n{teks}\n")
    except Exception as e:
        print(f"Terjadi kesalahan: {e}")

# Ganti dengan nama file PDF yang ingin dibaca
baca_pdf("contoh.pdf")
```

### 2. Menggunakan `pdfplumber`

`pdfplumber` lebih baik dalam menangani PDF yang lebih kompleks atau yang memiliki tabel. Kamu bisa menginstalnya dengan:

```bash
pip install pdfplumber
```

Berikut adalah contoh program untuk membaca PDF menggunakan `pdfplumber`:

```python
import pdfplumber

# Fungsi untuk membaca file PDF
def baca_pdf(nama_file):
    try:
        with pdfplumber.open(nama_file) as pdf:
            # Menampilkan teks dari setiap halaman
            for halaman in pdf.pages:
                teks = halaman.extract_text()
                print(teks)
    except Exception as e:
        print(f"Terjadi kesalahan: {e}")

# Ganti dengan nama file PDF yang ingin dibaca
baca_pdf("contoh.pdf")
```

### Penjelasan:

* **`PyPDF2`**: Lebih mudah digunakan, namun tidak selalu akurat untuk PDF yang kompleks atau memiliki format khusus.
* **`pdfplumber`**: Lebih kuat dalam mengekstrak teks dan tabel, terutama jika PDF mengandung gambar atau elemen lain.

Pilih pustaka yang sesuai dengan kebutuhanmu. Kalau kamu ingin mendalami lebih jauh tentang ekstraksi data spesifik seperti tabel, `pdfplumber` bisa jadi pilihan yang lebih baik.
