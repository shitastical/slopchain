# Rebuild the GoldHEN 2.4b18.14 kpayload image from lifted source.
AS      := as
LD      := ld
OBJCOPY := objcopy
SRC     := $(sort $(wildcard *.S))
OBJ     := $(SRC:.S=.o)

all: payload.bin

%.o: %.S
	$(AS) --64 -o $@ $<

payload.elf: $(OBJ) link.ld
	$(LD) -T link.ld -o $@ $(OBJ)

payload.bin: payload.elf
	$(OBJCOPY) -O binary --only-section=.payload $< $@

clean:
	rm -f $(OBJ) payload.elf payload.bin

.PHONY: all clean
