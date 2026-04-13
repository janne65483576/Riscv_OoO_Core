# =====================================
# Simple RV32E Arithmetic Test
# =====================================

# x1 = 5
addi x1, x0, 5

# x2 = 10
addi x2, x0, 10

# x3 = 15  (RAW von x1)
addi x3, x1, 10

# x4 = x1 + x2 = 15
add x4, x1, x2

# x5 = x4 - x1 = 10
sub x5, x4, x1

# Independent (kann OoO laufen)
addi x6, x0, 7
addi x7, x0, 3

# Logical
and x8, x6, x7    # 7 & 3 = 3
or  x9, x6, x7    # 7 | 3 = 7
xor x10, x6, x7   # 7 ^ 3 = 4

# Compare
slt  x11, x1, x2  # 1
sltu x12, x2, x1  # 0

# Kleine Dependency Chain
add x13, x8, x9   # 10
add x14, x13, x10 # 14

# Final Check
add x15, x14, x5  # 24