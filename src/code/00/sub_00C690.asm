; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00C690: 00C690-00C6E0 (confirmed: executed in the CDL runs)

sub_00C690:
		subq.w  #$0001,$0054(a0)
		beq.s   loc_00C6A8
		subq.w  #$0001,$0056(a0)
		bne.s   loc_00C6A6
		move.w  #$0006,$0056(a0)
		jmp     loc_00C6B2(pc)
loc_00C6A6:
		rts
loc_00C6A8:
		move.b  #$00,($FA0E).w
		jmp     sub_012B02(pc)
loc_00C6B2:
		movea.l $0050(a0),a1
		movea.l a1,a2
		suba.l  #$00001600,a2
loc_00C6BE:
		move.b  (a1),(a2)
		adda.l  #$00000011,a1
		adda.l  #$00000011,a2
		cmpa.l  #$00FF2C00,a1
		ble.s   loc_00C6BE
		suba.l  #$00001600,a1
		move.l  a1,$0050(a0)
		rts
