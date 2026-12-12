; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_002E32: 002E32-002E5A (confirmed: executed in the CDL runs)

sub_002E32:
		move.w  $0008(a0),d1
		andi.b  #$FC,d1
		cmpi.w  #$0028,d1
		beq.s   loc_002E46
		cmpi.w  #$0030,d1
		bne.s   loc_002E58
loc_002E46:
		move.b  $0060(a0),d1
		beq.s   loc_002E58
		subq.b  #$08,d1
		add.w   d1,d1
		move.w  jtbl_002E5A(pc,d1.w),d1
		jmp     jtbl_002E5A(pc,d1.w)
loc_002E58:
		rts
