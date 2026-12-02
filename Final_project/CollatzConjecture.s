.text
.globl main

main:
    #initialize stack pointer
    addi sp, x0, 508          

    #set up i/o base address
    addi s1, x0, 512          
    addi s2, x0, 768             

wait_for_input:
    lw   a0, 0(s2)            
    beq  a0, x0, wait_for_input 

    #call collatz function with input n in a0
    jal  ra, collatz

    #ORI

    ori  t0, a0, 256          
    sw   t0, 0(s1)         

done_wait:
    #wait until switches are turned back to 0 to run another number
    lw   t1, 0(s2)
    bne  t1, x0, done_wait
    sw   x0, 0(s1)            
    jal  x0, wait_for_input   


collatz:
    #push return address and current n onto the stack
    addi sp, sp, -8
    sw   ra, 4(sp)
    sw   s0, 0(sp)

    addi s0, a0, 0            

    #display current n 
    sw   s0, 0(s1)
    jal  ra, delay

    #base case: if (n < 2) return 0
    addi t0, x0, 2
    blt  s0, t0, base_case    

    andi t1, s0, 1
    beq  t1, x0, is_even      

is_odd:
    add  t2, s0, s0           
    add  t2, t2, s0          
    addi a0, t2, 1            
    jal  x0, recurse

is_even:
    addi t2, x0, 1
    srl  a0, s0, t2           

recurse:
    jal  ra, collatz          
    addi a0, a0, 1          
    jal  x0, collatz_exit

base_case:
    addi a0, x0, 0            

collatz_exit:
    lw   s0, 0(sp)
    lw   ra, 4(sp)
    addi sp, sp, 8
    jalr x0, 0(ra)

delay:
    addi sp, sp, -8
    sw   t0, 4(sp)
    sw   t1, 0(sp)

    addi t0, x0, 250          
outer_loop:
    addi t1, x0, 1000       
inner_loop:
    addi t1, t1, -1
    bne  t1, x0, inner_loop
    addi t0, t0, -1
    bne  t0, x0, outer_loop

    lw   t1, 0(sp)
    lw   t0, 4(sp)
    addi sp, sp, 8
    jalr x0, 0(ra)