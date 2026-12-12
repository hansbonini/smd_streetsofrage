; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_001738: 001738-00175A (confirmed: executed in the CDL runs)

sub_001738:
		jsr     (sub_0105CC).l
		bne.s   loc_001758
		addq.w  #$0002,($F904).w
		move.b  #$01,($B95C).w
		cmpi.b  #$03,($FF18).w
		bne.s   loc_001758
		move.b  #$01,($BA5C).w
loc_001758:
		rts
