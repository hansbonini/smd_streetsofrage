; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_014DB0: 014DB0-014DF2 (traced: reached by the static sweep)

sub_014DB0:
		subq.w  #$0001,$0054(a0)
		beq.s   loc_014DDA
		tst.b   $005A(a0)
		bne.s   loc_014DD8
		movea.w $005C(a0),a1
		move.w  #$0102,$007C(a1)
		cmpi.w  #$0001,$0054(a0)
		bne.s   loc_014DD8
		movea.w $005C(a0),a1
		move.b  #$0B,$007D(a1)
loc_014DD8:
		rts
loc_014DDA:
		addq.b  #$01,$005A(a0)
		addq.b  #$01,$000A(a0)
		moveq.l #$00,d0
		move.b  $005A(a0),d0
		add.w   d0,d0
		move.w  jtbl_014DF2(pc,d0.w),d0
		jmp     jtbl_014DF2(pc,d0.w)
