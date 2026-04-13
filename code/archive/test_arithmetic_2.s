# ==========================================
# RV32E Arithmetic + OoO Stress Test
# ==========================================

# Register Nutzung:
# x1-x15 verfügbar (RV32E)
# x0 = 0

# ------------------------------------------
# Immediate Instructions
# ------------------------------------------

addi x1, x0, 10        # x1 = 10
addi x2, x0, 20        # x2 = 20
addi x3, x1, 5         # x3 = 15   (RAW)
addi x4, x2, -5        # x4 = 15   (RAW)

andi x5, x1, 3         # x5 = 2
ori  x6, x1, 1         # x6 = 11
xori x7, x1, 15        # x7 = 5

slti  x8, x1, 20       # x8 = 1
slti  x9, x1, 5        # x9 = 0
sltiu x10, x1, 20      # x10 = 1
sltiu x11, x1, 5       # x11 = 0


# ------------------------------------------
# Register Arithmetic
# ------------------------------------------

add x12, x1, x2        # 30
sub x13, x2, x1        # 10
and x14, x1, x2        # 0
or  x15, x1, x2        # 30
xor x1,  x1, x2        # overwrite x1 = 30  (WAW hazard test)
slt x2,  x3, x4        # 0
sltu x3, x4, x3        # 0


# ------------------------------------------
# Dependency Chain (Forwarding Stress)
# ------------------------------------------

add x4, x12, x13       # 40
add x5, x4,  x6        # RAW
add x6, x5,  x7        # RAW
add x7, x6,  x8        # RAW
add x8, x7,  x9        # RAW


# ------------------------------------------
# Independent Instructions (OoO Window)
# Diese dürfen parallel ausgeführt werden
# ------------------------------------------

addi x9,  x0, 100
addi x10, x0, 200
add  x11, x9, x10      # 300

andi x12, x9, 7
ori  x13, x10, 3
xor  x14, x9, x10


# ------------------------------------------
# WAW + Register Reuse Stress
# ------------------------------------------

addi x1, x0, 5
addi x1, x1, 10
addi x1, x1, 20
add  x1, x1, x2


# ------------------------------------------
# Mixed RAW / Independent
# ------------------------------------------

add x2, x11, x12
add x3, x2,  x13
add x4, x14, x15
add x5, x3,  x4


# ------------------------------------------
# Long OoO Chain mit Interleaving
# ------------------------------------------

addi x6, x0, 1
addi x7, x0, 2
addi x8, x0, 3

add x9,  x6, x7
add x10, x8, x6
add x11, x9, x10
add x12, x11, x7
add x13, x12, x6


# ------------------------------------------
# Final Known Values (Debug Checkpoint)
# ------------------------------------------

addi x14, x0, 123
addi x15, x0, 456
add  x1,  x14, x15     # 579 expected


x1  = 579
x14 = 123
x15 = 456

# x1  = 579
# x14 = 123
# x15 = 456