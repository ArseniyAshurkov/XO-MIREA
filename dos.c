asm(".section .start,\"x\"\n"
    ".code16gcc\n"
    "cld\n"
    "movl $0xfffc, %esp\n"
    "call play\n"
    "movw $0x4c00, %ax\n"
    "int $0x21\n"
    ".text\n");

asm(".section .game,\"a\"\nmoves:\n.incbin \"moves.bin\"\n.text\n");
extern const unsigned char code[] asm("moves");

void put(char c) {
    unsigned short ax = 0x0200;
    asm volatile("int $0x21" : "+a"(ax) : "d"((unsigned short)c) : "cc");
}

int key(void) {
    unsigned short ax = 0x0100;
    asm volatile("int $0x21" : "+a"(ax) : : "cc");
    return ax & 255;
}

void text(const char *s) {
    while (*s) put(*s++);
}

void show(char board[]) {
    text("\r\n");
    for (int i = 0; i < 9; i++) {
        put(board[i]);
        if (i % 3 == 2) text("\r\n");
        else text(" | ");
    }
}

void play(void) asm("play");
void play(void) {
    char board[] = "123456789";
    int pc = 0;
    text("XO   1-9: move   0: exit\r\n");

    while (1) {
        show(board);
        char op = code[pc];
        if (op == 'D') {
            text("Draw!\r\n");
            return;
        }
        if (op == 'X' || op == 'O') {
            put(op);
            text(" wins!\r\n");
            return;
        }

        char player = op == 'x' ? 'X' : 'O';
        put(player);
        text("> ");
        int cell = key();
        text("\r\n");
        if (cell == '0' || cell == 27) return;
        if (cell == 13 || cell == 10) continue;

        int jump = pc + 1;
        while (code[jump] && code[jump] != cell) jump += 3;
        if (code[jump]) {
            board[cell - '1'] = player;
            pc = code[jump + 1] + 256 * code[jump + 2];
        } else {
            text("Invalid move\r\n");
        }
    }
}

