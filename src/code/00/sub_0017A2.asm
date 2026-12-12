; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_0017A2: 0017A2-0017DA (confirmed: executed in the CDL runs)

sub_0017A2:
		moveq.l #$03,d0
		move.w  d0,($FF1A).w
		move.w  d0,($FF1C).w
		move.w  ($FFCA).w,d0
		add.w   d0,d0
		addq.w  #$0001,d0
		move.b  d0,($FF20).w
		move.b  d0,($FF23).w
		clr.b   ($FF22).w
		clr.b   ($FF25).w
		clr.b   ($FF21).w
		clr.b   ($FF24).w
		move.w  #$0028,($FF00).w
		moveq.l #$E1,d7
		jmp     (sub_01069E).l
