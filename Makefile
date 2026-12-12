CC      := gcc
CFLAGS  := -std=c11 -Wall -Wextra -O2
LDFLAGS :=
TARGET  := ete
SRC     := main.c

HAS_TS := $(shell pkg-config --exists tree-sitter 2>/dev/null && echo 1)
ifeq ($(HAS_TS),1)
	CFLAGS  += -DHAVE_TREESITTER $(shell pkg-config --cflags tree-sitter)
	LDFLAGS += $(shell pkg-config --libs tree-sitter)
endif

.PHONY: all clean

all: $(TARGET)

$(TARGET): $(SRC)
	$(CC) $(CFLAGS) -o $(TARGET) $(SRC) $(LDFLAGS)

clean:
	rm -f $(TARGET)
