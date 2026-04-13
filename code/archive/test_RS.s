# -------------------------
# Phase 0: Initialisierung
# -------------------------
addi x1, x0, 1
addi x2, x0, 2
addi x3, x0, 3
addi x4, x0, 4

# -------------------------
# Phase 1: RS füllen (4 Instruktionen)
# -------------------------
add  x5,  x1, x2   # RS1
sub  x6,  x2, x1   # RS2
xor  x7,  x3, x4   # RS3
and  x8,  x4, x1   # RS4

# -------------------------
# Phase 2: Test-Instruktion soll direkt in den gerade freien RS geschrieben werden
# -------------------------
# Diese Instruktion wird im nächsten Zyklus dispatched, sobald RS1 frei wird
or   x9, x1, x2    # Sollte sofort in RS1, wenn Busy korrekt freed durch Commit

# -------------------------
# Phase 3: Prüfen
# -------------------------
add  x10, x5, x6
sub  x11, x7, x8
xor  x12, x9, x10
and  x13, x11, x12

# x0  = 0
# x1  = 1
# x2  = 2
# x3  = 3
# x4  = 4

# x5  = 3
# x6  = 1
# x7  = 7
# x8  = 0

# x9  = 3
# x10 = 4
# x11 = 7
# x12 = 7
# x13 = 7
