# Small DOS test programs for emu2 / emu2-vm86.
#
#  BENCH.COM [n]  CPU loop timed with the BIOS tick counter
#  VIDEO.COM      direct write to the text video memory, INT 16h
#  CPU386.COM     32-bit registers (fails in the emu2 interpreter)
#  HELLO.EXE      MZ executable

PROGS = BENCH.COM VIDEO.COM CPU386.COM HELLO.EXE

.PHONY: all clean
all: $(PROGS)

%.o: %.S print.inc
	as --32 -o $@ $<

COM_LD = ld -m elf_i386 -Ttext 0x100 -e _start --oformat binary

BENCH.COM: bench.o
	$(COM_LD) -o $@ $<

VIDEO.COM: video.o
	$(COM_LD) -o $@ $<

CPU386.COM: cpu386.o
	$(COM_LD) -o $@ $<

hello.bin: hello.o
	ld -m elf_i386 -Ttext 0 -e _start --oformat binary -o $@ $<

HELLO.EXE: hello.bin mkexe.sh
	./mkexe.sh hello.bin $@

clean:
	rm -f *.o hello.bin $(PROGS)
