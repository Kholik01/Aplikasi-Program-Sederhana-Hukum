import pymysql

class DataBase:
    def __init__(self):
        try:
            self.conn = pymysql.connect(
                host="localhost",
                user="root",
                password="",       # isi password MySQL kamu kalau ada
                database="hukum"
            )
            self.cursor = self.conn.cursor()
            print("Koneksi database berhasil!")
        except Exception as e:
            print("Gagal konek ke database:", e)

    def ambil_semua_pemilik(self):
        """Ambil semua data dari tabel pemilik"""
        self.cursor.execute("SELECT * FROM pemilik")
        return self.cursor.fetchall()

    def tambah_pemilik(self, kd, nama, jk, alamat, telp):
        sql = "INSERT INTO pemilik (kd_pemilik, nm_pemilik, jk, almt_pemilik, no_tlp) VALUES (%s, %s, %s, %s, %s)"
        self.cursor.execute(sql, (kd, nama, jk, alamat, telp))
        self.conn.commit()

    def ubah_pemilik(self, kd, nama, jk, alamat, telp):
        sql = "UPDATE pemilik SET nm_pemilik=%s, jk=%s, almt_pemilik=%s, no_tlp=%s WHERE kd_pemilik=%s"
        self.cursor.execute(sql, (nama, jk, alamat, telp, kd))
        self.conn.commit()

    def hapus_pemilik(self, kd):
        sql = "DELETE FROM pemilik WHERE kd_pemilik=%s"
        self.cursor.execute(sql, (kd,))
        self.conn.commit()

    def __del__(self):
        self.conn.close()
