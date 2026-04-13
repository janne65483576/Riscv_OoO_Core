addi x1, x0, 5      # x1 = 5
addi x2, x0, 9      # x2 = 9

add  x1, x1, x2     # x1 = 14   (Rename 1)
add  x1, x1, x2     # x1 = 23   (Rename 2, WAW)

sub  x3, x1, x2     # x3 = 14   (muss neuesten x1 sehen)

add  x4, x3, x1     # x4 = 37   (Forward + RAW Kette)

# x1	23	0x17
# x2	9	0x09
# x3	14	0x0E
# x4	37	0x25