CC = gcc
CFLAGS = -O2 -s

ifeq ($(OS),Windows_NT)
BIN = cidr.exe
RES = icon.o
LIBS = -static -liphlpapi -lws2_32
RM = cmd /c del
else
BIN = cidr
LIBS = -pthread
endif

$(BIN): cidr.c $(RES)
	$(CC) $(CFLAGS) $^ -o $@ $(LIBS)

icon.o: cidr.rc
	windres $< -o $@

clean:
	$(RM) $(BIN) $(RES)

.PHONY: clean
