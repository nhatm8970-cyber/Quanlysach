-- =====================================================
-- DO AN: QUAN LY SACH
-- Mon hoc: Lap trinh hoan thien phan mem
-- Co so du lieu: SQL Server
-- =====================================================

CREATE DATABASE QuanLySach;
GO

USE QuanLySach;
GO

-- 1. Tao bang NguoiDung
CREATE TABLE NguoiDung (
    TenDangNhap VARCHAR(50) PRIMARY KEY,
    MatKhau VARCHAR(50) NOT NULL,
    HoTen NVARCHAR(100)
);
GO

-- 2. Tao bang TacGia
CREATE TABLE TacGia (
    MaTG CHAR(10) PRIMARY KEY,
    TenTG NVARCHAR(100) NOT NULL,
    DiaChi NVARCHAR(200),
    SoDienThoai VARCHAR(15)
);
GO

-- 3. Tao bang TheLoai
CREATE TABLE TheLoai (
    MaTL CHAR(10) PRIMARY KEY,
    TenTL NVARCHAR(100) NOT NULL
);
GO

-- 4. Tao bang NhaXuatBan
CREATE TABLE NhaXuatBan (
    MaNXB CHAR(10) PRIMARY KEY,
    TenNXB NVARCHAR(100) NOT NULL,
    DiaChi NVARCHAR(200),
    SoDienThoai VARCHAR(15)
);
GO

-- 5. Tao bang Sach
CREATE TABLE Sach (
    MaSach CHAR(10) PRIMARY KEY,
    TenSach NVARCHAR(150) NOT NULL,
    MaTG CHAR(10) NOT NULL,
    MaTL CHAR(10) NOT NULL,
    MaNXB CHAR(10) NOT NULL,
    NamXuatBan INT,
    SoLuong INT NOT NULL,
    DonGia FLOAT NOT NULL,
    FOREIGN KEY (MaTG) REFERENCES TacGia(MaTG),
    FOREIGN KEY (MaTL) REFERENCES TheLoai(MaTL),
    FOREIGN KEY (MaNXB) REFERENCES NhaXuatBan(MaNXB)
);
GO

-- 6. Tao bang DocGia
CREATE TABLE DocGia (
    MaDG CHAR(10) PRIMARY KEY,
    HoTen NVARCHAR(100) NOT NULL,
    NgaySinh DATE,
    GioiTinh BIT NOT NULL,
    DiaChi NVARCHAR(200),
    SoDienThoai VARCHAR(15)
);
GO

-- 7. Tao bang PhieuMuon
CREATE TABLE PhieuMuon (
    MaPhieu CHAR(10) PRIMARY KEY,
    MaDG CHAR(10) NOT NULL,
    NgayMuon DATE NOT NULL,
    NgayHenTra DATE NOT NULL,
    FOREIGN KEY (MaDG) REFERENCES DocGia(MaDG)
);
GO

-- 8. Tao bang ChiTietPhieuMuon
CREATE TABLE ChiTietPhieuMuon (
    MaPhieu CHAR(10) NOT NULL,
    MaSach CHAR(10) NOT NULL,
    SoLuong INT NOT NULL,
    NgayTra DATE NULL,
    PRIMARY KEY (MaPhieu, MaSach),
    FOREIGN KEY (MaPhieu) REFERENCES PhieuMuon(MaPhieu),
    FOREIGN KEY (MaSach) REFERENCES Sach(MaSach)
);
GO

-- 9. Cac rang buoc bo sung

-- 9.1. Rang buoc so luong sach
ALTER TABLE Sach
ADD CONSTRAINT CK_Sach_SoLuong
CHECK (SoLuong >= 0);
GO

-- 9.2. Rang buoc don gia
ALTER TABLE Sach
ADD CONSTRAINT CK_Sach_DonGia
CHECK (DonGia > 0);
GO

-- 9.3. Rang buoc nam xuat ban
ALTER TABLE Sach
ADD CONSTRAINT CK_Sach_NamXuatBan
CHECK (NamXuatBan > 0);
GO

-- 9.4. Rang buoc so luong muon
ALTER TABLE ChiTietPhieuMuon
ADD CONSTRAINT CK_PhieuMuon_SoLuong
CHECK (SoLuong > 0);
GO

-- 9.5. Rang buoc ngay hen tra
ALTER TABLE PhieuMuon
ADD CONSTRAINT CK_PhieuMuon_NgayTra
CHECK (NgayHenTra >= NgayMuon);
GO

-- 9.6. Rang buoc UNIQUE cho ten danh muc

ALTER TABLE TheLoai
ADD CONSTRAINT UQ_TheLoai_TenTL UNIQUE (TenTL);
GO

ALTER TABLE TacGia
ADD CONSTRAINT UQ_TacGia_TenTG UNIQUE (TenTG);
GO

ALTER TABLE NhaXuatBan
ADD CONSTRAINT UQ_NXB_TenNXB UNIQUE (TenNXB);
GO

-- Ket thuc thiet ke co so du lieu QuanLySach.
