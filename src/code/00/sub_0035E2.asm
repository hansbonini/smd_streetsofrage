; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0035E2: 0035E2-003610 (confirmed: executed in the CDL runs)

sub_0035E2:
		move.b  $000A(a0),d0
		moveq.l #$01,d2
		cmpi.b  #$02,$0050(a0)
		bne.s   loc_0035F2
		moveq.l #$03,d2
loc_0035F2:
		cmp.b   d2,d0
		bne.s   loc_00360E
		move.b  $0047(a0),d1
		eor.b   d1,d0
		beq.s   loc_00360E
		moveq.l #$00,d7
		move.b  $0050(a0),d7
		move.b  data_003610(pc,d7.w),d7
		jmp     (sub_01069E).l
loc_00360E:
		rts
