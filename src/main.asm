org 0x7C00
bits 16

%define ENDL 0x0D, 0x0A		; endline so i don't gotta remember the hexcodes lol

start:
	jmp main
;
; Prints a string to the screen
; Params:
; 	- ds:si points to string

puts:
	; save registers that we will end up modify
	push si
	push ax

.loop:
	lodsb						; loads byte/character into al then increments si
	or al, al					; verify if the character is null
	jz .done

	mov ah, 0x0E				; call bios interrupt
	mov bh, 0					; set page number to zero
	int 0x10

	jmp .loop

.done:
	pop ax
	pop si
	ret



main:
	; setup data segments
	mov ax, 0 					; you can't write straight to dx or es, so first to ax.
	mov dx, ax
	mov es, ax

	; setup stack
	; the stack is used to save return addresses for functions
	mov ss, ax
	mov sp, 0x7C00 				; grows downwards, so we put it at the start of OS to not overwrite it.
	; print message to si
	mov si, msg_hello
	call puts

    hlt

.halt:
    jmp .halt

msg_hello: db 'Hello world!', ENDL, 0

times 510-($-$$) db 0
dw 0AA55h
