# Basiswerte
addi x1, x0, 5
addi x2, x0, 10
addi x3, x0, 20
addi x4, x0, 3

add  x5, x1, x2     # RS1
sub  x6, x5, x3     # RS2 (wartet auf x5)
xor  x7, x6, x4     # RS3 (wartet auf x6)
and  x8, x7, x1     # RS4 (wartet auf x7)

or   x9, x8, x2    

add  x10, x9, x1
sub  x11, x10, x2

# x1 = 5
# x2 = 10
# x3 = 20
# x4 = 3

# x5 = 15
# x6 = -5
# x7 = -8
# x8 = 0
# x9 = 10
# x10 = 15
# x11 = 5
