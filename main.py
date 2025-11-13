# This Python file uses the following encoding: utf-8
import sys
from PySide6.QtWidgets import QApplication, QMainWindow, QWidget
from ui_form import Ui_main
from logika_Data_Pemilik import LogikaDataPemilik  # tambahkan ini

class Main(QMainWindow):
    def __init__(self, parent=None):
        super().__init__(parent)
        self.ui = Ui_main()
        self.ui.setupUi(self)

        # Hubungkan menu ke fungsi
        self.ui.actionData_Pemilik.triggered.connect(self.buka_data_pemilik)

    def buka_data_pemilik(self):
        """Buka jendela Data Pemilik"""
        self.form_pemilik = QWidget()  # buat jendela baru
        self.ui_pemilik = LogikaDataPemilik(self.form_pemilik)
        self.form_pemilik.setWindowTitle("Data Pemilik")
        self.form_pemilik.show()

if __name__ == "__main__":
    app = QApplication(sys.argv)
    window = Main()
    window.show()
    sys.exit(app.exec())
