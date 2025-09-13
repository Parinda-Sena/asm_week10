.data
my_string1: .string ""
my_string2: .string ""
new_line: .string "\n"

.text
main:
#my_num = x18
#my_fib = x19
addi x18, x0, 4 # my_num = 4
# save my_num on the stack
addi sp, sp, -4
sw x18,(0), sp

addi x20, x0, 12 # x20 = 12
addi sp, sp, -4 # allocate 4 bytes on the stack
sw x20, 0(sp) # push 12 (x20) on to the stack
jal fib_iter
add x19, x0, x0 #put result from fib_iter (12) to x19 (my_fib)
addi sp, sp, 4 #delocate 4 bytes on the stack

#restore my_num from the stack
lw x18, 0(sp)
addi sp, sp, 4

addi x18, x18, 1 # my_num ++

#print "my_fib = "
addi  a0, x0 , 4 # put code 4 to a0
la a1, my_string_1 #put address of my_string to in a1
ecall

#print my_fib
addi  a0, x0 , 1 # put code 1 to a0
add a1,x0,x19 # put the value of my_fib in a1
la a1, my_string_1 #put address of my_string to in a1
ecall

fib_iter:
#curr_fib = x18
#next_fib = x19
#new_fib = x20
#n = x21
#i = x22
lw x21,0(sp) #put n in x20
addi x18,x0,0 #curr_fib = 0
addi x19,x0,1 #next_fib = 1
addi x22,x0,21 # i = n
start_loop:
ble x22,x0,exit_loop # if i <= 0 go to
add x20, x18, x19
add x18, x19, x19
add x20, x18, x19
exit_loop:



# exit with code zero
# return 0 in main
addi a0, x0, 10 # put code 10 in a0
add a1, x0, x0 # set a1 to zero
ecall
