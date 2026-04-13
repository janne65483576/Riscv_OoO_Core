# -------------------------
# Initialisierung
# -------------------------

addi x1,  x0, 5
addi x2,  x0, 9
addi x3,  x0, 13
addi x4,  x0, 2
addi x5,  x0, 7
addi x6,  x0, 11

# -------------------------
# Phase 1 — RS füllen + Ketten
# -------------------------

add  x7,  x1, x2
sub  x8,  x7, x3
xor  x9,  x8, x4
and  x10, x9, x5
or   x11, x10, x6
add  x12, x11, x1
sub  x13, x12, x2
xor  x14, x13, x3
and  x15, x14, x4

# -------------------------
# Phase 2 — unabhängige + abhängige Mischung
# -------------------------

add  x7,  x5, x6
add  x8,  x1, x3
sub  x9,  x7, x8
xor  x10, x9, x2
and  x11, x10, x4
or   x12, x11, x5

# -------------------------
# Phase 3 — lange Dependency Chain
# -------------------------

add  x13, x1, x2
add  x13, x13, x3
add  x13, x13, x4
add  x13, x13, x5
add  x13, x13, x6

# # -------------------------
# # Phase 4 — Mehrfach RAW Hazards
# # -------------------------

sub  x14, x13, x1
sub  x14, x14, x2
sub  x14, x14, x3
sub  x14, x14, x4

# # -------------------------
# # Phase 5 — Parallel Chains
# # -------------------------

add  x7,  x1, x2
add  x8,  x3, x4
add  x9,  x5, x6

sub  x10, x7, x8
xor  x11, x9, x10
and  x12, x11, x7
or   x13, x12, x8

# -------------------------
# Phase 6 — ROB Druck + Rename Stress
# -------------------------

add  x1,  x1, x2
add  x1,  x1, x3
add  x1,  x1, x4
add  x1,  x1, x5
add  x1,  x1, x6

sub  x2,  x1, x3
xor  x3,  x2, x4
and  x4,  x3, x5
or   x5,  x4, x6

# # -------------------------
# # Phase 7 — Finale Mischung
# # -------------------------

add  x6,  x1, x2
sub  x7,  x6, x3
xor  x8,  x7, x4
and  x9,  x8, x5
or   x10, x9, x6
add  x11, x10, x7
sub  x12, x11, x8
xor  x13, x12, x9
and  x14, x13, x10
or   x15, x14, x11

# x0  = 0
# x1  = 47
# x2  = 34
# x3  = 32
# x4  = 0
# x5  = 11
# x6  = 81
# x7  = 49
# x8  = 49
# x9  = 1
# x10 = 81
# x11 = 130
# x12 = 81
# x13 = 80
# x14 = 80
# x15 = 210