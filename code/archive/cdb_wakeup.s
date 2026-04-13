# ==========================================
# Wakeup Broadcast Stress Test
# ==========================================
# Ziel:
# Mehrere RS warten auf dasselbe Ergebnis
# Ein Broadcast muss alle gleichzeitig wecken
# ==========================================

# Basiswerte
addi x1, x0, 5
addi x2, x0, 10
addi x3, x0, 3
addi x4, x0, 7

# Producer (alle warten auf x5 Tag)
add  x5, x1, x2        # x5 = 15

# Mehrere Konsumenten — müssen ALLE gleichzeitig wakeup bekommen
add  x6,  x5, x3       # 18
sub  x7,  x5, x3       # 12
and  x8,  x5, x4       # 7
or   x9,  x5, x4       # 15
xor  x10, x5, x4       # 8

# Zweite Ebene — erzeugt weitere Abhängigkeiten
add  x11, x6, x7       # 30
add  x12, x8, x9       # 22
add  x13, x10, x6      # 26

# Dritte Ebene — mischt alles
add  x14, x11, x12     # 52
add  x15, x13, x14     # 78

# Finale Checks
add  x1, x15, x0       # 78
add  x2, x14, x0       # 52
add  x3, x11, x0       # 30
add  x4, x12, x0       # 22