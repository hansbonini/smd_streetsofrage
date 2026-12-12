; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013CAE: 013CAE-013CFA (traced: reached by the static sweep)

sub_013CAE:
		subq.w  #$0001,$0056(a0)
		bne.s   loc_013CE0
		move.w  #$0002,$0056(a0)
		subq.w  #$0001,$0054(a0)
		beq.s   loc_013CE8
		addq.b  #$01,$000A(a0)
		cmpi.b  #$0C,$000A(a0)
		blt.s   loc_013CE0
		move.w  #$22EC,$000E(a0)
		btst.b  #$00,$000A(a0)
		beq.s   loc_013CE0
		move.w  #$225C,$000E(a0)
loc_013CE0:
		jsr     sub_013CFA(pc)
		jmp     sub_013ED8(pc)
loc_013CE8:
		jsr     sub_01406E(pc)
		move.b  #$00,$005B(a0)
		move.b  #$04,$0030(a0)
		rts
