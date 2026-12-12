; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_009E26: 009E26-009E4C (confirmed: executed in the CDL runs)

sub_009E26:
		lea     ($FF0C).w,a6
		moveq.l #$00,d7
		move.b  $0039(a0),d7
		bclr.l  #$07,d7
		beq.s   loc_009E3A
		lea     ($FF14).w,a6
loc_009E3A:
		jmp     sub_010DA6(pc)
loc_009E3E:
		movea.l a0,a1
		moveq.l #$00,d0
		moveq.l #$1F,d7
loc_009E44:
		move.l  d0,(a1)+
		dbf     d7,loc_009E44
		rts
