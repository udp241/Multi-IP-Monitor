CC = gcc
CFLAGS = -O2 -s

ifneq ($(OS),Windows_NT)
ifneq ($(findstring mingw,$(CC)),)
OS = Windows_NT
endif
endif

ifeq ($(OS),Windows_NT)
BIN = cidr.exe
RES = icon.o
LIBS = -static -liphlpapi -lws2_32
WINDRES = $(if $(findstring mingw,$(CC)),$(subst gcc,windres,$(CC)),windres)
RM = cmd /c del
else
BIN = cidr
LIBS = -pthread
endif

$(BIN): cidr.c $(RES)
	$(CC) $(CFLAGS) $^ -o $@ $(LIBS)

icon.o: cidr.rc
	$(WINDRES) $< -o $@

clean:
	$(RM) $(BIN) $(RES)

.PHONY: clean
