# =====================================
# SHIFT TEST
# =====================================

# Basiswerte
addi x1, x0, 1        # x1 = 1
addi x2, x0, 4        # x2 = 4
addi x3, x0, -8       # x3 = 0xFFFFFFF8 (-8)

# -----------------
# SLLI
# -----------------
slli x4, x1, 3        # 1 << 3 = 8
slli x5, x2, 2        # 4 << 2 = 16

# -----------------
# SRLI
# -----------------
srli x6, x5, 1        # 16 >> 1 = 8
srli x7, x3, 2        # logical shift: large positive

# -----------------
# SRAI
# -----------------
srai x8, x3, 1        # -8 >> 1 = -4
srai x9, x3, 2        # -8 >> 2 = -2

# -----------------
# Register Shifts
# -----------------
addi x10, x0, 2       # shift amount = 2

sll x11, x1, x10      # 1 << 2 = 4
srl x12, x5, x10      # 16 >> 2 = 4
sra x13, x3, x10      # -8 >> 2 = -2

# -----------------
# Dependency Chain
# -----------------
slli x14, x11, 1      # 4 << 1 = 8
srl  x15, x14, x10    # 8 >> 2 = 2

# -----------------
# OoO Independent
# -----------------
addi x6, x0, 7
slli x7, x6, 2        # 7 << 2 = 28
