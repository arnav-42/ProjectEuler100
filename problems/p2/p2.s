.text

main:
    li t1, 1 # first fib num
    li t2, 2 # second fib num 
    li t3, 0 # temp third num
    li t4, 0 # sum
    li t5, 0 # t2 even
    li t6, 4000000 #lim

loop:
    bgt t2, t6, done

    andi t5, t2, 1
    xori t5, t5, 1
    mul t5, t5, t2
    
    add t4, t4, t5

    add t3, t1, t2
    mv t1, t2
    mv t2, t3

    j loop

done:
    li a0, 1
    mv a1, t4
    ecall