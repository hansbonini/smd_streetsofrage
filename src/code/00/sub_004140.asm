; Created by tools.project from project.yaml. This unit is yours: edit it,
; then prove the edit with: python -m tools.project.cli build.

; sub_004140: 004140-004192 (confirmed: executed in the CDL runs)

sub_004140:
		lea     $0064(a0),a1
		lea     (BoxTable58).l,a5
		lea     (BoxPairTable).l,a6
		moveq.l #$00,d1
		move.b  $0002(a0),d1
		bne.s   loc_00416C
		cmpa.w  #$B800,a0
		beq.s   loc_004164
		move.l  #$00100010,d1
loc_004164:
		jsr     (sub_01040A).l
		bra.s   loc_00416E
loc_00416C:
		bsr.s   sub_004192
loc_00416E:
		moveq.l #$00,d1
		cmpa.w  #$B800,a0
		beq.s   loc_00417C
		move.l  #$00100010,d1
loc_00417C:
		btst.b  #$01,$004B(a0)
		bne.s   loc_00418C
		moveq.l #$00,d1
		move.b  $0003(a0),d1
		bne.s   sub_004192
loc_00418C:
		jmp     (sub_01040A).l
