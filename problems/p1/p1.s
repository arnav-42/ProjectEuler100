.text
main:
    li t0, 3 # multiple of 3 or 5
    li t1, 0 # cumulative sum
    li t2, 0 # ctr
    li t4, 999 # max multiple
    li t5, 7 # pattern length

loop:
    bgt t0, t4, done
    add t1, t1, t0
    rem t3, t2, t5
    addi t2, t2, 1

    beqz t3, add2

    li t6, 1
    beq t3, t6, add1

    li t6, 3
    beq t3, t6, add1

    li t6, 4
    beq t3, t6, add2

    j add3

add2:
    addi t0, t0, 2
    j loop

add1:
    addi t0, t0, 1
    j loop

add3:
    addi t0, t0, 3
    j loop

done:
    li a0, 1
    mv a1, t1
    ecall