CC = gcc
ASM = nasm
LD = ld

CFLAGS = -O2 -Wall
LDFLAGS =

SRCDIR = src
BINDIR = bin

ASM_SRC = $(SRCDIR)/game.asm
ASM_OBJ = $(SRCDIR)/game.o
TARGET = $(BINDIR)/strafix

.PHONY: all clean run

all: $(TARGET)

$(BINDIR):
	mkdir -p $(BINDIR)

$(TARGET): $(BINDIR) $(ASM_OBJ)
	$(LD) $(ASM_OBJ) -o $(TARGET)

$(ASM_OBJ): $(ASM_SRC)
	$(ASM) -f elf64 $(ASM_SRC) -o $(ASM_OBJ)

clean:
	rm -f $(ASM_OBJ) $(TARGET)
	rm -rf $(BINDIR)

run: $(TARGET)
	./$(TARGET)
