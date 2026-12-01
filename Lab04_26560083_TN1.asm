# Name    : Nguyen Minh Kim Gia Tu
# Student : 26560083
# Purpose : LAB 04 - TN1: times4 calls twice; times4 saves $ra on the stack (fixed version)

.data
msg:    .asciiz "Score out of 100: "
.text
.globl main
main:
addi $a0, $zero, 18     # quiz score out of 25
jal  times4             # $v0 = times4(18)
add  $s0, $v0, $zero    # keep the result
li   $v0, 4
la   $a0, msg
syscall
li   $v0, 1
add  $a0, $s0, $zero
syscall
li   $v0, 10
syscall

# times4(x): returns 4 * x in $v0 by calling twice two times (non-leaf)
times4:
addi $sp, $sp, -4       # make room for one word
sw   $ra, 0($sp)        # save $ra at 0($sp)
jal  twice              # $v0 = 2 * x
add  $a0, $v0, $zero
jal  twice              # $v0 = 4 * x
lw   $ra, 0($sp)        # restore $ra from 0($sp)
addi $sp, $sp, 4        # give the room back
jr   $ra

# twice(x): returns x + x in $v0 (a leaf procedure, needs no save of $ra)
twice:
add  $v0, $a0, $a0
jr   $ra
