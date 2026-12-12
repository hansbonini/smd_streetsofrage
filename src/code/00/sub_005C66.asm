; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_005C66: 005C66-005CB4 (confirmed: executed in the CDL runs)

sub_005C66:
		cmpi.b  #$03,$0050(a0)
		bcc.s   loc_005C8A
		cmpi.b  #$01,$0051(a0)
		bne.s   loc_005C84
		addq.b  #$01,$0050(a0)
		move.b  #$04,$0030(a0)
		jmp     sub_005E2E(pc)
loc_005C84:
		clr.b   $0051(a0)
		bra.s   loc_005CA6
loc_005C8A:
		bset.b  #$02,$0001(a0)
		move.b  #$10,$0056(a0)
		move.b  #$05,$0030(a0)
		moveq.l #$14,d0
		movea.l $0004(a0),a1
		jmp     sub_00B1A2(pc)
loc_005CA6:
		jsr     sub_00AD2A(pc)
		add.w   d7,d7
		move.w  jtbl_005CB4(pc,d7.w),d7
		jmp     jtbl_005CB4(pc,d7.w)
