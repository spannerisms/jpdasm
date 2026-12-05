TARGET:=	alttp_reasm.sfc

BINDIRS:=	bin/brr	\
			bin/gfx

.PHONY: clean binfiles $(BINDIRS)

all: $(TARGET)

clean:
	@rm -f $(TARGET)
	@for dir in $(BINDIRS); do \
		$(MAKE) -C $$dir clean; \
	done

binfiles: $(BINDIRS)

$(BINDIRS):
	@$(MAKE) -C $@

$(TARGET): binfiles alttp.futaba *.asm
	@rm -f $(TARGET)
	@futaba build alttp.futaba -1