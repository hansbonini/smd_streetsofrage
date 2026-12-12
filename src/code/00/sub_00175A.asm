; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00175A: 00175A-001788 (confirmed: executed in the CDL runs)

sub_00175A:
		jsr     sub_0017DA(pc)
		jsr     (sub_00AD8E).l
		moveq.l #$01,d0
		cmpi.b  #$01,($FF18).w
		beq.s   loc_001770
		moveq.l #$02,d0
loc_001770:
		cmp.w   ($F908).w,d0
		bne.s   loc_001786
		addq.w  #$0002,($F904).w
		move.w  #$0040,($FB0C).w
		move.w  #$0012,($F90A).w
loc_001786:
		rts
