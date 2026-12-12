; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_006312: 006312-006368 (traced: reached by the static sweep)

sub_006312:
		tst.b   $007C(a0)
		bne.s   loc_006328
		addi.l  #$0000A800,$0024(a0)
		jsr     sub_00AD2A(pc)
		beq.w   sub_00B20E
loc_006328:
		bset.b  #$00,$0001(a0)
		move.b  #$06,$0030(a0)
		move.b  #$01,$0056(a0)
		jsr     sub_007EA8(pc)
		bne.s   loc_006364
		move.b  #$0C,$0000(a6)
		move.w  $0010(a0),$0010(a6)
		move.w  $0014(a0),$0014(a6)
		move.w  $0018(a0),$0018(a6)
		move.w  #$0004,$0008(a6)
		move.b  #$04,$0056(a6)
loc_006364:
		jmp     sub_0095E8(pc)
