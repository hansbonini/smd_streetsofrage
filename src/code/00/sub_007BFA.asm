; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_007BFA: 007BFA-007C36 (traced: reached by the static sweep)

sub_007BFA:
		addi.l  #$00004000,$0024(a0)
		jsr     sub_00B20E(pc)
		cmpi.w  #$00A0,$0018(a0)
		bcs.s   loc_007C34
		tst.b   $0052(a0)
		bne.s   loc_007C1A
		moveq.l #$C6,d7
		jsr     sub_006ACA(pc)
loc_007C1A:
		neg.l   $0024(a0)
		addq.b  #$01,$0052(a0)
		cmpi.b  #$04,$0052(a0)
		bcs.s   loc_007C34
		move.b  #$32,$0050(a0)
		addq.b  #$01,$0030(a0)
loc_007C34:
		rts
