all: task1 task1_2 task2_array task2_range task2_name

task1:
	nasm -f elf -I src/ src/task1.asm -o src/task1.o
	gcc -m32 src/driver.o src/task1.o src/asm_io.o -o src/task1

task1_2:
	nasm -f elf -I src/ src/task1_2.asm -o src/task1_2.o
	gcc -m32 src/driver.o src/task1_2.o src/asm_io.o -o src/task1_2

task2_array:
	nasm -f elf -I src/ src/task2_array.asm -o src/task2_array.o
	gcc -m32 src/driver.o src/task2_array.o src/asm_io.o -o src/task2_array

task2_range:
	nasm -f elf -I src/ src/task2_range.asm -o src/task2_range.o
	gcc -m32 src/driver.o src/task2_range.o src/asm_io.o -o src/task2_range

task2_name:
	nasm -f elf -I src/ src/task2_name.asm -o src/task2_name.o
	gcc -m32 src/driver.o src/task2_name.o src/asm_io.o -o src/task2_name

clean:
	rm -f src/*.o
	rm -f src/task1
	rm -f src/task1_2
	rm -f src/task2_array
	rm -f src/task2_range
	rm -f src/task2_name