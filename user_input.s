@ Lab 5 - Poker
@ CSCI 212
@ Collects and packs the user's replacement choices

.syntax unified
.arch armv7ve

.data
.align 2

input_prompt:
    .asciz "Select card to replace, enter 0 to stop: "

input_format:
    .asciz "%d"

invalid_msg:
    .asciz "Invalid selection. Enter 0-5."

duplicate_msg:
    .asciz "You already selected that card."

.align 2

selection:
    .word 0

.text
.align 2
.global user_input
.type user_input, %function

user_input:
    push {r4-r8, lr}

    @ save the address of the packed indices
    mov r4, r0

    mov r5, #0      @ packed indices
    mov r6, #0      @ bit shift amount
    mov r7, #0      @ selected card bitmask

input_loop:
    @ stop if all five cards are selected
    cmp r6, #15
    bge input_done

    @ display the prompt
    ldr r0, =input_prompt
    bl printf

    @ get the user's selection
    ldr r0, =input_format
    ldr r1, =selection
    bl scanf

    @ check for valid integer input
    cmp r0, #1
    bne input_failed

    ldr r0, =selection
    ldr r8, [r0]

    @ check if the user entered zero
    cmp r8, #0
    beq input_done

    @ validate the selection
    cmp r8, #1
    blt invalid_input

    cmp r8, #5
    bgt invalid_input

    @ check if the card was already selected
    mov r0, #1
    lsl r0, r0, r8

    tst r7, r0
    bne duplicate_input

    @ mark the card as selected
    orr r7, r7, r0

    @ pack the selection into three bits
    orr r5, r5, r8, lsl r6

    @ move to the next three-bit position
    add r6, r6, #3

    b input_loop

invalid_input:
    ldr r0, =invalid_msg
    bl puts
    b input_loop

duplicate_input:
    ldr r0, =duplicate_msg
    bl puts
    b input_loop

input_failed:
    @ stop if end of input is reached
    cmp r0, #0
    blt input_done

    @ discard invalid characters
clear_input:
    bl getchar

    cmp r0, #0
    blt input_done

    cmp r0, #10
    bne clear_input

    b invalid_input

input_done:
    @ store the packed replacement indices
    str r5, [r4]

    pop {r4-r8, pc}

.size user_input, .-user_input

.section .note.GNU-stack,"",%progbits
