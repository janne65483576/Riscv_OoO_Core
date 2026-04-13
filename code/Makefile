# Zielname
TARGET = prog
BUILD_DIR = build

# Toolchain Prefix
PREFIX = riscv64-unknown-elf

# Tools
AS      = $(PREFIX)-as
LD      = $(PREFIX)-ld
OBJCOPY = $(PREFIX)-objcopy

# Flags
ASFLAGS = -march=rv32i
LDFLAGS = -Tlink.ld -nostdlib -m elf32lriscv

# Alle Assembly-Dateien im Projektordner
SRC = $(wildcard *.s)
OBJ = $(patsubst %.s,$(BUILD_DIR)/%.o,$(SRC))

# Standardziel
all: $(BUILD_DIR)/$(TARGET).bin

# Build-Verzeichnis erstellen
$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

# Assemble alle .s-Dateien → .o
$(BUILD_DIR)/%.o: %.s | $(BUILD_DIR)
	$(AS) $(ASFLAGS) -o $@ $<

# Linken
$(BUILD_DIR)/$(TARGET).elf: $(OBJ)
	$(LD) $(LDFLAGS) -o $@ $^

# Binär erstellen
$(BUILD_DIR)/%.bin: $(BUILD_DIR)/%.elf
	$(OBJCOPY) -O binary $< $@

# Aufräumen
clean:
	rm -rf $(BUILD_DIR)


# riscv64-unknown-elf-objdump -d -M numeric prog.elf > prog.asm