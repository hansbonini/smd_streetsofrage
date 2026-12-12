; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_001546: 001546-001564 (confirmed: executed in the CDL runs)

sub_001546:
		cmpi.b  #$01,($FA09).w
		bne.s   loc_00155A
		tst.b   ($FC0A).w
		bne.s   loc_001558
		jmp     loc_001050(pc)
loc_001558:
		rts
loc_00155A:
		tst.b   ($FC0A).w
		beq.s   loc_001558
		jmp     loc_001058(pc)
