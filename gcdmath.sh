#!/bin/bash

# 安全設定
set -e
set -u

# PATH固定
PATH=/usr/bin:/bin

# 引数が2個か確認
if [ $# -ne 2 ]; then
    echo "Error: 2つの自然数を引数に指定してください"
    exit 1
fi

a=$1
b=$2

# 自然数チェック
if ! [[ $a =~ ^[1-9][0-9]*$ ]]; then
    echo "Error: 1つ目の値が自然数ではありません"
    exit 1
fi

if ! [[ $b =~ ^[1-9][0-9]*$ ]]; then
    echo "Error: 2つ目の値が自然数ではありません"
    exit 1
fi

# ユークリッドの互除法
while [ "$b" -ne 0 ]
do
    temp=$b
    b=$((a % b))
    a=$temp
done

echo "$a"

exit 0
