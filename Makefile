SRC = worksheet1/src
PROGRAMS = task1 task1_2 task2_1 task2_2 task2_3

.PHONY: all clean

all: $(addprefix $(SRC)/,$(PROGRAMS))

$(SRC)/driver.o: $(SRC)/driver.c
	gcc -m32 -c $< -o $@

$(SRC)/%.o: $(SRC)/%.asm $(SRC)/asm_io.inc
	nasm -I $(SRC)/ -f elf $< -o $@

$(addprefix $(SRC)/,$(PROGRAMS)): $(SRC)/%: $(SRC)/%.o $(SRC)/driver.o $(SRC)/asm_io.o
	gcc -m32 -no-pie -Wl,-z,noexecstack $^ -o $@

clean:
	rm -f $(SRC)/*.o $(addprefix $(SRC)/,$(PROGRAMS))
