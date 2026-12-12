; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011ED0: 011ED0-011F10 (traced: reached by the static sweep)

sub_011ED0:
		subq.w  #$0001,($DE06).w
		move.w  ($DE06).w,d0
		cmpi.w  #$0006,d0
		bcc.s   loc_011EF4
		move.w  #$9200,d1
		addq.w  #$0004,d0
		add.w   d1,d0
		move.w  d0,($00C00004).l
		move.w  #$0001,($DE02).w
		rts
loc_011EF4:
		addq.w  #$0001,($DE04).w
		lea     ($B800).w,a1
		cmpi.b  #$01,($FF18).w
		beq.s   loc_011F08
		lea     ($B880).w,a1
loc_011F08:
		bclr.b  #$04,$0059(a1)
		rts
