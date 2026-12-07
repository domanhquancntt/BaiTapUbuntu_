#!/bin/bash

FILE="$HOME/an_2400004/data/khoahoc.csv"

echo "DANH SACH KHOA HOC"
echo "-------------------------"

awk -F',' 'NR > 1 && $4 > 1000000 {
    print $2 " - Hoc phi: " $4 " VND"
    dem++
}
END {
    print "-------------------------"
    print "So khoa hoc co hoc phi tren 1.000.000 VND: " dem+0
}' "$FILE"
