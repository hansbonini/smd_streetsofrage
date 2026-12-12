; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_00114A: 00114A-00117A (confirmed: executed in the CDL runs)

sub_00114A:
		cmpi.w  #$0002,($B840).w
		bcc.s   loc_001164
		move.w  ($B840).w,d0
		move.b  data_00117A(pc,d0.w),($FF18).w
		move.w  #$0020,($FF00).w
		rts
loc_001164:
		move.b  ($FC08).w,d1
		eori.b  #$78,d1
		bne.s   loc_001174
		move.b  #$01,($FA7B).w
loc_001174:
		addq.w  #$0002,($FB0E).w
		rts
