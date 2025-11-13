# logika_Data_Pemilik.py
from PySide6.QtWidgets import QMessageBox, QTableWidgetItem
from ui_Data_Pemilik import Ui_Form
from DataBase import DataBase

class LogikaDataPemilik(Ui_Form):
    def __init__(self, Form):
        super().setupUi(Form)
        self.db = DataBase()
        self.load_data()

        # Tombol
        self.btnSimpan.clicked.connect(self.simpan)
        self.btnUbah.clicked.connect(self.ubah)
        self.btnHapus.clicked.connect(self.hapus)
        self.btnBersih.clicked.connect(self.bersih)
        self.btnKeluar.clicked.connect(Form.close)

    def load_data(self):
        data = self.db.ambil_semua_pemilik()
        self.tableData.setRowCount(0)
        for row_number, row_data in enumerate(data):
            self.tableData.insertRow(row_number)
            for col, value in enumerate(row_data):
                self.tableData.setItem(row_number, col, QTableWidgetItem(str(value)))
        self.txtJumlah.setText(str(len(data)))

    def simpan(self):
        kd = self.txtID.text().strip()
        nama = self.txtNama.text().strip()
        jk = self.cmbJK.currentText()
        alamat = self.txtAlamat.text().strip()
        telp = self.txtTelp.text().strip()

        if kd == "" or nama == "":
            QMessageBox.warning(None, "Peringatan", "Kode dan Nama wajib diisi!")
            return
        try:
            self.db.tambah_pemilik(kd, nama, jk, alamat, telp)
            QMessageBox.information(None, "Sukses", "Data berhasil disimpan!")
            self.load_data()
            self.bersih()
        except Exception as e:
            QMessageBox.critical(None, "Error", f"Gagal menyimpan data:\n{e}")

    def ubah(self):
        kd = self.txtID.text().strip()
        nama = self.txtNama.text().strip()
        jk = self.cmbJK.currentText()
        alamat = self.txtAlamat.text().strip()
        telp = self.txtTelp.text().strip()
        try:
            self.db.ubah_pemilik(kd, nama, jk, alamat, telp)
            QMessageBox.information(None, "Sukses", "Data berhasil diperbarui!")
            self.load_data()
            self.bersih()
        except Exception as e:
            QMessageBox.critical(None, "Error", f"Gagal mengubah data:\n{e}")

    def hapus(self):
        kd = self.txtID.text().strip()
        if kd == "":
            QMessageBox.warning(None, "Peringatan", "Masukkan ID pemilik yang ingin dihapus!")
            return
        try:
            self.db.hapus_pemilik(kd)
            QMessageBox.information(None, "Sukses", "Data berhasil dihapus!")
            self.load_data()
            self.bersih()
        except Exception as e:
            QMessageBox.critical(None, "Error", f"Gagal menghapus data:\n{e}")

    def bersih(self):
        self.txtID.clear()
        self.txtNama.clear()
        self.txtAlamat.clear()
        self.txtTelp.clear()
        self.cmbJK.setCurrentIndex(0)
