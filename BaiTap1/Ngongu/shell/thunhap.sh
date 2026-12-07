#!/bin/bash

FILE="$HOME/2200612/dulieu/nhanvien.csv"

echo "DANH SACH THU NHAP NHAN VIEN"
echo "----------------------------"

awk -F',' 'NR > 1 {
    tong = $3 + $4
    printf "Nhan vien: %s | Tong tien: %.0f VND\n", $1, tong
}' "$FILE"
