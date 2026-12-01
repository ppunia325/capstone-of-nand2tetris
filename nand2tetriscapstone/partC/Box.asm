// Box.asm for Roll No: 2501420031 (K=31)
// Box starts at row 31 (address 17376)
// Width: 64 pixels (4 words)
// Height: 20 rows

(MAIN)
@KBD
D=M
@SET_BLACK
D;JNE      // If any key is pressed, jump to SET_BLACK

// If no key, fill = 0 (white)
@0
D=A
@fill
M=D
@DRAW
0;JMP

(SET_BLACK)
// If key pressed, fill = -1 (black)
@1
D=-A
@fill
M=D

(DRAW)
// Set starting address (Row 31 = 16384 + 32*31 = 17376)
@17376
D=A
@ptr
M=D

// Set row counter to 20
@20
D=A
@row_count
M=D

(DRAW_ROW)
// Draw 4 words (64 pixels wide)
@fill
D=M
@ptr
A=M
M=D        // Write 1st word

A=A+1
M=D        // Write 2nd word

A=A+1
M=D        // Write 3rd word

A=A+1
M=D        // Write 4th word

// Move pointer to the next row (+32)
@32
D=A
@ptr
M=M+D

// Decrement row counter
@row_count
M=M-1
D=M
@DRAW_ROW
D;JGT      // If row_count > 0, draw next row

@MAIN
0;JMP