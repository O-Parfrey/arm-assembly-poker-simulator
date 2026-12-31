@ lab 5 - poker
@ csci 212
@ determines the type of poker hand

.syntax unified
.arch armv7ve

.data
.align 2

rank_counts:
	.space 13

nothing_msg:
	.asciz "You have nothing."

pair_msg:
	.asciz "You have a pair."

two_pair_msg:
	.asciz "You have two pairs."

three_msg:
	.asciz "You have three of a kind."

straight_msg:
	.asciz "You have a straight."

flush_msg:
	.asciz "You have a flush."

full_house_msg:
	.asciz "You have a full house."

four_msg:
	.asciz "You have four of a kind."

straight_flush_msg:
	.asciz "You have a straight flush."

royal_flush_msg:
	.asciz "You have a royal flush."

.text
.align 2
.global print_poker
.type print_poker, %function


print_poker:
	push {r4-r10, lr}

	@ save the packed hand
	mov r4, r0

	@ load the rank count array
	ldr r5, =rank_counts

	@ clear the rank count array
	mov r6, #0
	mov r0, #0

clear_counts:
	cmp r6, #13
	bge initialize_poker

	strb r0, [r5, r6]
	add r6, r6, #1

	b clear_counts

initialize_poker:
	mov r6, #0 @ card counter
	mov r7, #0 @ rank bitmask
	mov r8, #1 @ flush flag

	@ determine the first  card's suit
	and r0, r4, #63
	mov r1, #13
	udiv r9, r0, r1

count_cards:
	cmp r6, #5
	bge count_matches

	@ extract the next card
	and r10, r4, #63

	@ calculate the suit
	mov r1, #13
	udiv r0, r10, r1

	@ check if the suits match
	cmp r0, r9
	movne r8, #0

	@ calculate the rank
	mov r0, r10
	bl mod

	@ increment the rank count
	ldrb r1, [r5, r0]
	add r1, r1, #1
	strb r1, [r5, r0]

	@ set the corresponding rank bit
	mov r1, #1
	orr r7, r7, r1, lsl r0

	@ Move to the next card
	lsr r4, r4, #6
	add r6, r6, #1

	b count_cards

count_matches:
	mov r6, #0 @ rank counter
	mov r9, #0 @ number of pairs
	mov r10, #0 @ three of a kind
	mov r4, #0 @ four of a kind

match_loop:
	cmp r6, #13
	bge check_straight

	ldrb r0, [r5, r6]

	@ check for a pair
	cmp r0, #2
	addeq r9, r9, #1

	@ check for three of a kind
	cmp r0, #3
	moveq r10, #1

	@ check for four of a kind
	cmp r0, #4
	moveq r4, #1

	add r6, r6, #1

	b match_loop

check_straight:
	mov r5, #0  @straight flag

	@ check for an ace high straight
	ldr r0, =0x1E01
	cmp r7, r0
	beq ace_high

	@ check for five consecutive ranks
	mov r0, #31
	mov r6, #0

straight_loop:
	cmp r6, #9
	bge classify_hand

	cmp r7, r0
	beq straight_found

	lsl r0, r0, #1
	add r6, r6, #1

	b straight_loop

ace_high:
	@ check for a royal flush
	cmp r8, #1
	beq royal_flush

straight_found:
	mov r5, #1

classify_hand:
	@ check for a straight flush
	cmp r5, #1
	bne check_four

	cmp r8, #1
	beq straight_flush

check_four:
	cmp r4, #1
	beq four_kind

	@ check for a full house
	cmp r10, #1
	bne check_flush

	cmp r9, #1
	beq full_house

check_flush:
	cmp r8, #1
	beq flush_hand

	cmp r5, #1
	beq straight_hand

	cmp r10, #1
	beq three_kind

	cmp r9, #2
	beq two_pairs

	cmp r9, #1
	beq one_pair

	ldr r0, =nothing_msg
	b display_result

royal_flush:
	ldr r0, =royal_flush_msg
	b display_result

straight_flush:
	ldr r0, =straight_flush_msg
	b display_result

four_kind:
	ldr r0, =four_msg
	b display_result

full_house:
	ldr r0, =full_house_msg
	b display_result

flush_hand:
	ldr r0, =flush_msg
	b display_result

straight_hand:
	ldr r0, =straight_msg
	b display_result

three_kind:
	ldr r0, =three_msg
	b display_result

two_pairs:
	ldr r0, =two_pair_msg
	b display_result

one_pair:
	ldr r0, =pair_msg

display_result:
	bl puts
	
	pop {r4-r10, pc}

.size print_poker, .-print_poker

.section .note.GNU-stack,"",%progbits
