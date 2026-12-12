; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_015A64: 015A64-015A7E (traced: reached by the static sweep)

sub_015A64:
		cmpi.w  #$0060,$0050(a0)
		bcc.s   loc_015A7C
		clr.b   $0078(a0)
		move.b  #$02,$0067(a0)
		moveq.l #$40,d0
		jmp     loc_015884(pc)
loc_015A7C:
		rts
