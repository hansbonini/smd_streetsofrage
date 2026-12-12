; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_013B22: 013B22-013B54 (traced: reached by the static sweep)

sub_013B22:
		cmpi.w  #$00B8,$0028(a0)
		bcs.s   loc_013B42
		cmpi.w  #$0188,$0028(a0)
		bcc.s   loc_013B42
		subq.w  #$0001,$0054(a0)
		beq.s   loc_013B42
		jsr     sub_013ED8(pc)
		jmp     (sub_00B20E).l
loc_013B42:
		jsr     sub_0129F8(pc)
		move.w  #$000A,$0054(a0)
		move.b  #$01,$0030(a0)
		rts
