; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0064F2: 0064F2-006532 (confirmed: executed in the CDL runs)

sub_0064F2:
		addi.l  #$00008880,$0024(a0)
		jsr     sub_00B20E(pc)
		jsr     sub_00AD2A(pc)
		beq.s   loc_006530
		tst.w   d6
		beq.s   loc_006530
		bset.b  #$00,($FA51).w
		bne.s   loc_00651C
		move.b  #$01,($FA44).w
		move.b  #$74,($FA45).w
loc_00651C:
		move.b  #$01,($FA41).w
		addq.b  #$01,$0030(a0)
		movea.l $0004(a0),a1
		moveq.l #$04,d0
		jmp     sub_00B1A2(pc)
loc_006530:
		rts
