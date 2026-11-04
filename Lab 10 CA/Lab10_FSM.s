
main:

    # Load the memory mapped  I/O addresses
    addi x20, x0, 0x100       #x20 = LED address
    addi x21, x0, 0x200       #x21 = switch address
    addi x22, x0, 0x300       #x22 = reset address
    addi x2, x0, 0x0F0       #initialize  teh stack pointer

    addi x7, x0, 5
    sw x7, 0(x21)



input_wait:

    lw x5, 0(x21)             #read switch val

    beq x5, x0, input_wait    #if switches = 0 then keep waiting

    addi x10, x5, 0           #pas the switch value in x10

    jal x1, countdown         #call countdown subroutine

    beq x0, x0, input_wait    #after countdown return to waiting




#input: x10 = initial count
#stack saves: x1  = return address and x18 = counter

countdown:

    #make space on stack
    addi x2, x2, -8

    #save the registers
    sw x1, 4(x2)
    sw x18, 0(x2)

    #copy initial value into countr
    addi x18, x10, 0


count_loop:

    #check reset button
    lw x6, 0(x22)

    bne x6, x0, reset_fsm

    #display current counter value
    sw x18, 0(x20)

    #counter reached zero then finish
    beq x18, x0, countdown_done

    #decrement counter
    addi x18, x18, -1

    #repeat countdown
    beq x0, x0, count_loop



reset_fsm:

    #clear LEDs
    sw x0, 0(x20)

    #clear counter
    addi x18, x0, 0

    #return from subroutine
    beq x0, x0, countdown_done




countdown_done:

    #clear LEDs
    sw x0, 0(x20)

    #restore saved registers
    lw x18, 0(x2)
    lw x1, 4(x2)

    #restore stack pointer
    addi x2, x2, 8

    #return to caller
    jalr x0, 0(x1)