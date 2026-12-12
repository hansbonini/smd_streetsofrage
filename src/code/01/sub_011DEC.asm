; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_011DEC: 011DEC-011E1A (traced: reached by the static sweep)

sub_011DEC:
		addq.w  #$0001,($DE04).w
		lea     ($B800).w,a1
		cmpi.b  #$01,($FF18).w
		beq.s   loc_011E00
		lea     ($B880).w,a1
loc_011E00:
		bset.b  #$04,$0059(a1)
		lea     data_01227E(pc),a1
		btst.b  #$07,($FF44).w
		beq.s   loc_011E16
		lea     data_01256A(pc),a1
loc_011E16:
		jmp     sub_0121B0(pc)
