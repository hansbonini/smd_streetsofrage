; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011F1C: 011F1C-011F4E (traced: reached by the static sweep)

sub_011F1C:
		addq.w  #$0001,($DE04).w
		bset.b  #$04,($B859).w
		bset.b  #$04,($B8D9).w
		andi.b  #$01,($FF18).w
		lea     data_01227E(pc),a1
		btst.b  #$07,($FF44).w
		beq.s   loc_011F42
		lea     data_01256A(pc),a1
loc_011F42:
		jsr     sub_0121B0(pc)
		ori.b   #$02,($FF18).w
		rts
