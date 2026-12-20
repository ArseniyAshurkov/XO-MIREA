#include <stdio.h>

void show(char board[]) {
    printf("\n %c | %c | %c\n", board[0], board[1], board[2]);
    printf("---+---+---\n");
    printf(" %c | %c | %c\n", board[3], board[4], board[5]);
    printf("---+---+---\n");
    printf(" %c | %c | %c\n\n", board[6], board[7], board[8]);
}

int main(void) {
    char board[10] = "123456789";
    char player = 'X';
    char result = '-';
    char command[100];

    while (result == '-') {
        show(board);
        printf("%c, choose 1-9 (0 = exit): ", player);
        fflush(stdout);

        int cell = getchar();
        if (cell == EOF) return 0;
        if (cell == '\n') continue;

        int end = getchar();
        if (end != '\n' && end != EOF) {
            while (end != '\n' && end != EOF) end = getchar();
            puts("Enter one digit.");
            continue;
        }

        if (cell == '0') return 0;
        if (cell < '1' || cell > '9') {
            puts("Enter one digit.");
            continue;
        }

        char previous = player;
        snprintf(command, sizeof(command), "lua game.lua %s %c %c", board, player, cell);
        FILE *pipe = popen(command, "r");
        if (pipe == NULL) return 1;

        int count = fscanf(pipe, "%9[123456789XO] %c %c", board, &player, &result);
        if (pclose(pipe) != 0 || count != 3) {
            puts("Check Lua and game.lua.");
            return 1;
        }

        if (player == previous) puts("Cell taken.");
    }

    show(board);
    if (result == 'D') puts("Draw!");
    else printf("%c wins!\n", result);
    return 0;
}

