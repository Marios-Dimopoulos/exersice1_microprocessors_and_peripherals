	.global hash_calculation
	.p2align 2
	.type hash_calculation,%function
		
hash_calculation:
		.fnstart
		push {r4, r5}
		@for loop for finding the length of the string
		mov r1, #0
	hash_find_length:
		ldrb r3, [r0, r1]
		cmp r3, #0
		beq hash_length_found
		add r1, r1, #1
		b hash_find_length
	hash_length_found:
		mov r5, r1
		@~~~~~~~~~~~~~~~~
		
		mov r2, #0 @r2 register is used for index of the for loop
		@For loop for picking and checking each char of the string
	hash_for_loop_start:	
		cmp r2, r5
		bge hash_for_loop_end
		ldrb r3, [r0] @load the char of the string into the r3 register
		
		@block of code that checks if the char is upper Latin
		cmp r3, #65
		blt hash_end_if1
		cmp r3, #90
		bgt hash_end_if1
		
		lsl r3, r3, #1 @i usethe lsl command which performs a bitwise shift. This basicly multiplies the value that the r3 register stores with 2
		add r1, r1, r3 @add the value of the r3 to the r1 register
		b hash_next_char 
	hash_end_if1:
		@~~~~~~~~~~~~~~~~
		@Block of code that checks if the char is small Latin
		cmp r3, #97
		blt hash_end_if2
		cmp r3, #122
		bgt hash_end_if2
		
		and r3, r3, #0xDF @performs an AND bitwise operation of the value that r3 register holds with #0xDF which basically has every bit 1 except the fifth bit which is 0
		add r1, r1, r3 @add the value of the r3 to the r1 register
		b hash_next_char
	hash_end_if2:
		@~~~~~~~~~~~~~~~~
		@Block of code that checks if the char is integer 0-9
		cmp r3, #48
		blt hash_end_if3
		cmp r3, #57
		bgt hash_end_if3
		
		sub r3, r3, #0x30 @i find the index of the value at the lut
		ldr r4, =my_lut @i store at the r4 register the address of the lut
		ldrb r3, [r4, r3] @i load the byte that i want to use into the r3 register
		add r1, r1, r3 @add the value of the r3 to the r1 register
	hash_end_if3:
		@~~~~~~~~~~~~~~~~
	hash_next_char:
		add r2, r2, #1 @i++ (increase the index of the for loop
		add r0, r0, #1 @increase the address that r0 register holds by one byte so i can access the next char of the string
		b hash_for_loop_start
	hash_for_loop_end:
	
		ldr r2, =my_stored_hash @ these two lines of code are for storing the value of r1, to the RAM
		str r1, [r2]		 	
		
		mov r0, r1 @move the outcome of the algorithm to the r0 register, because this is the register used for returning values from functions according to the AAPCS
		pop {r4, r5} @i pop these registers from the stack
		bx lr
		.fnend
		
	.global clearance_level_calculation
	.p2align 2
	.type clearance_level_calculation,%function
		
clearance_level_calculation:
		.fnstart
		mov r1, #0
	clearance_level_for_loop_start:
		cmp r0, #0
		beq clearance_level_for_loop_end
		
		tst r0, #1
		it ne
		addne r1, r1, #1
		lsr r0, r0, #1
		b clearance_level_for_loop_start
	clearance_level_for_loop_end:
		mov r0, #6
		udiv r2, r1, r0
		mul r2, r2, r0
		sub r0, r1, r2
		ldr r1, =my_stored_clearance_level
		str r0, [r1]
		
		bx lr
		.fnend
		
	.global final_pin_calculation
	.p2align 2
	.type final_pin_calculation,%function
final_pin_calculation:
		.fnstart
		push {r4, r5, lr}
		mov r4, r0
		
		cmp r4, #0
		bne final_pin_end_if1
		mov r0, #2
		pop {r4, r5, pc}
	final_pin_end_if1:
		cmp r4, #1
		bne final_pin_end_if2
		mov r0, #1
		pop {r4, r5, pc}
	final_pin_end_if2:
		sub r0, r4, #1
		bl final_pin_calculation
		mov r5, r0
		
		sub r0, r4, #2
		bl final_pin_calculation
		add r0, r5, r0
		
		ldr r1, =my_stored_final_pin
		str r0, [r1]
		
		pop {r4, r5, pc}
		.fnend
		
	.global bonus_function
	.p2align 2
	.type bonus_function,%function
bonus_function:
		.fnstart
		mov r2, #0
	bonus_function_for_loop_start:
		ldrb r1, [r0]
		cmp r1, #0
		beq bonus_function_for_loop_end
		eor r1, r1, #0xAA
		add r2, r2, r1
		add r0, r0, #1
		b bonus_function_for_loop_start
	bonus_function_for_loop_end:
		
		mov r0, r2
		ldr r1, =my_stored_bonus_function_checksum
		str r2, [r1]
		
		bx lr
		.fnend
		
	
		
	.p2align 2
my_lut:
	.byte 2, 3 ,5, 7, 11, 13, 17, 19, 23, 29
	
	.section .data
	.p2align 2
my_stored_hash:
	.word 0
my_stored_clearance_level:
	.word 0
my_stored_final_pin:
	.word 0	
my_stored_bonus_function_checksum:
	.word 0
	