#!/bin/bash

# =========================
# gcdmath.sh テストスクリプト
# =========================

# 正常系テスト
test_success() {
    expected=$1
    shift

    result=$(./gcdmath.sh "$@")

    if [ "$result" = "$expected" ]; then
        echo "SUCCESS : $* => $result"
    else
        echo "FAILED  : $*"
        echo "expected: $expected"
        echo "result  : $result"
        exit 1
    fi
}

# 異常系テスト
test_failure() {
    ./gcdmath.sh "$@" > /dev/null 2>&1

    if [ $? -ne 0 ]; then
        echo "SUCCESS : 異常系 $*"
    else
        echo "FAILED  : 異常系 $*"
        exit 1
    fi
}

# =========================
# 正常系
# =========================

test_success 6 12 18
test_success 1 1 18
test_success 10 10 100
test_success 5 5 5
test_success 100 100 100
test_success 7 7 49
test_success 9 81 9
test_success 1 17 13
test_success 13 169 13
test_success 3 999999 3
test_success 5000 5000 10000

# =========================
# 小数
# =========================

test_failure 3.14 5
test_failure 3 5.1
test_failure 3 5.0
test_failure 3.0 5
test_failure .5 10
test_failure 5 .5
test_failure 1. 2
test_failure 2 1.

# =========================
# 負数
# =========================

test_failure -5 10
test_failure 5 -10
test_failure -5 -10
test_failure --1 5
test_failure 5 --1

# =========================
# 分数
# =========================

test_failure 1/2 10
test_failure 10 1/2
test_failure 10/2 2
test_failure 10 2/2

# =========================
# 文字列
# =========================

test_failure aaa 5
test_failure 5 aaa
test_failure abc def
test_failure a1 5
test_failure 5 b2

# =========================
# 特殊文字
# =========================

test_failure "*" 5
test_failure 5 "*"

test_failure ";" 5
test_failure 5 ";"

test_failure "|" 5
test_failure 5 "|"

test_failure "&" 5
test_failure 5 "&"

test_failure "&&" 5
test_failure 5 "&&"

test_failure "||" 5
test_failure 5 "||"

# =========================
# コマンドインジェクション
# =========================

test_failure '$(whoami)' 5
test_failure 5 '$(whoami)'

test_failure '`whoami`' 5
test_failure 5 '`whoami`'

test_failure '$(id)' 5
test_failure 5 '$(id)'

test_failure '$(sudo whoami)' 5
test_failure 5 '$(sudo whoami)'

test_failure '; sudo su' 5
test_failure 5 '; sudo su'

test_failure '; bash' 5
test_failure 5 '; bash'

test_failure '; sh' 5
test_failure 5 '; sh'

test_failure '$(rm -rf /)' 5
test_failure 5 '$(rm -rf /)'

test_failure '$(cat /etc/passwd)' 5
test_failure 5 '$(cat /etc/passwd)'

test_failure '${HOME}' 5
test_failure 5 '${HOME}'

test_failure '$HOME' 5
test_failure 5 '$HOME'

test_failure '../../etc/passwd' 5
test_failure 5 '../../etc/passwd'

# =========================
# 空文字
# =========================

test_failure "" 5
test_failure 5 ""

# =========================
# 空白
# =========================

test_failure " " 5
test_failure 5 " "

test_failure " 10" 5
test_failure 5 " 10"

test_failure "10 " 5
test_failure 5 "10 "

# =========================
# 0
# =========================

test_failure 0 5
test_failure 5 0
test_failure 0 0

# =========================
# 引数不足・過多
# =========================

test_failure
test_failure 5
test_failure .0
test_failure -1
test_failure .0 5
test_failure 5 .0
test_failure -1 5
test_failure 5 -1

test_failure 1 2 3
test_failure 1 2 3 4
test_failure 1 2 3 4 5 6 7 8 9

# 大量引数
test_failure 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15

# =========================
# 先頭0
# =========================

test_failure 001 5
test_failure 5 001
test_failure 0001 0002

# =========================
# 改行・タブ
# =========================

test_failure $'10\n20' 5
test_failure 5 $'10\n20'

test_failure $'10\t20' 5
test_failure 5 $'10\t20'

# 改行で第3引数混入
test_failure $'10\n30' 20
test_failure 10 $'20\n30'

# タブで第3引数混入
test_failure $'10\t30' 20
test_failure 10 $'20\t30'

# 空白で引数追加狙い
test_failure "10 30" 20
test_failure 10 "20 30"

# =========================
# 極端な数値
# =========================

test_success 1 99991 99989

# 巨大数
test_success 9 999999999999999999 9

# =========================
# 全テスト完了
# =========================

echo "========================="
echo "すべてのテスト成功"
echo "========================="

exit 0
