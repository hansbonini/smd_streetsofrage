; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_009B36: 009B36-009B80 (confirmed: executed in the CDL runs)

sub_009B36:
		bset.b  #$00,$0031(a0)
		bne.s   loc_009B6E
		bclr.b  #$02,$0001(a0)
		move.w  #$0008,d0
		jsr     sub_00969E(pc)
		move.b  #$00,$004A(a0)
		movea.w $003E(a0),a1
		move.b  $0030(a1),d0
		andi.b  #$FE,d0
		cmpi.b  #$1C,d0
		bne.s   loc_009B6E
		move.b  $0050(a1),d0
		addq.b  #$01,d0
		move.b  d0,$004A(a0)
loc_009B6E:
		moveq.l #$00,d0
		move.b  $004A(a0),d0
		add.w   d0,d0
		lea     jtbl_009B80(pc),a1
		adda.w  $00(a1,d0.w),a1
		jmp     (a1)
