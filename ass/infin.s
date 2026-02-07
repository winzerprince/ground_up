# PURPOSE: This porgram is designed to find the largest element in a set
# 
# VARIABLES: The following registers store the following information 
# %edi - stores the index of the data item being examined
# %ebx - stores the largest item found
# %eax - stores the current data item being examined
#
# The following memory locations are used
# data_items - contains item data. A 0 is used to terminate the data
# 

.section .data

data_items: # These are the data items
  .long 3,67,34,222,45,75,54,34,44,33,22,11,66,0

.section .text

.globl _start

_start:
  movl $0, %edi                   # Move 0 into the index register
  movl data_items(,%edi,4), %eax  # Load the first byte of data
  movl %eax, %ebx                 # Since this is the first item value in %eax is the largest

start_loop:
#  cmpl $0, %eax                   # Check to see if the end is reached
#  je loop_exit                    # If end is reached, jump to the loop_exit section
   incl %edi                       # Load next value
#  movl data_items(,%edi,4), %eax  
#  cmpl %ebx, %eax                 # Compare values
#  jle start_loop                  # Jump to the start of this loop if the new value isn't bigger

#  movl %eax, %ebx                 # Move value as largest so far
  movl $4, %eax
  movl $8, %ebx
  movl %ebx, %ecx
  subl %eax, %ebx

  jmp start_loop

loop_exit:                        # Exit the loop, %ebx is the status code and is the maximum number
  movl $1, %eax                   # 1 is the syscall for exit()
  int $0x80                        # Interupt to let kernel take over and handle syscall
  
