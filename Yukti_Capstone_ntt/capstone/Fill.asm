
// Fill.asm
// Reads keyboard input and updates the screen.

(LOOP)
    @KBD
    D=M
    @BLACK
    D;JGT

(WHITE)
    @color
    M=0
    @PAINT
    0;JMP

(BLACK)
    @color
    M=-1

(PAINT)
    @SCREEN
    D=A
    @address
    M=D

    @8192
    D=A
    @count
    M=D

(FILL)
    @color
    D=M
    @address
    A=M
    M=D

    @address
    M=M+1

    @count
    MD=M-1
    @FILL
    D;JGT

    @LOOP
    0;JMP
