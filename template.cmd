; The CMD file.
;
; Two parts: 1. Command definition and  2. State entry
; (state entry is after the commands def section)
;
; 1. Command definition
; ---------------------
; Note: The commands are CASE-SENSITIVE, and so are the command names.
; The eight directions are:
;   B, DB, D, DF, F, UF, U, UB     (all CAPS)
;   corresponding to back, down-back, down, downforward, etc.
; The six buttons are:
;   a, b, c, x, y, z               (all lower case)
;   In default key config, abc are are the bottom, and xyz are on the
;   top row. For 2 button characters, we recommend you use a and b.
;   For 6 button characters, use abc for kicks and xyz for punches.
;
; Each [Command] section defines a command that you can use for
; state entry, as well as in the CNS file.
; The command section should look like:
;
;   [Command]
;   name = some_name
;   command = the_command
;   time = time (optional)
;   buffer.time = time (optional)
;
; - some_name
;   A name to give that command. You'll use this name to refer to
;   that command in the state entry, as well as the CNS. It is case-
;   sensitive (QCB_a is NOT the same as Qcb_a or QCB_A).
;
; - command
;   list of buttons or directions, separated by commas. Each of these
;   buttons or directions is referred to as a "symbol".
;   Directions and buttons can be preceded by special characters:
;   slash (/) - means the key must be held down
;          egs. command = /D       ;hold the down direction
;               command = /DB, a   ;hold down-back while you press a
;   tilde (~) - to detect key releases
;          egs. command = ~a       ;release the a button
;               command = ~D, F, a ;release down, press fwd, then a
;          If you want to detect "charge moves", you can specify
;          the time the key must be held down for (in game-ticks)
;          egs. command = ~30a     ;hold a for at least 30 ticks, then release
;   dollar ($) - Direction-only: detect as 4-way
;          egs. command = $D       ;will detect if D, DB or DF is held
;               command = $B       ;will detect if B, DB or UB is held
;   plus (+) - Buttons only: simultaneous press
;          egs. command = a+b      ;press a and b at the same time
;               command = x+y+z    ;press x, y and z at the same time
;   greater-than (>) - means there must be no other keys pressed or released
;                      between the previous and the current symbol.
;          egs. command = a, >~a   ;press a and release it without having hit
;                                  ;or released any other keys in between
;   You can combine the symbols:
;     eg. command = ~30$D, a+b     ;hold D, DB or DF for 30 ticks, release,
;                                  ;then press a and b together
;
;   Note: Successive direction symbols are always expanded in a manner similar
;         to this example:
;           command = F, F
;         is expanded when MUGEN reads it, to become equivalent to:
;           command = F, >~F, >F
;
;   It is recommended that for most "motion" commads, eg. quarter-circle-fwd,
;   you start off with a "release direction". This makes the command easier
;   to do.
;
; - time (optional)
;   Time allowed to do the command, given in game-ticks. The default
;   value for this is set in the [Defaults] section below. A typical
;   value is 15.
;
; - buffer.time (optional)
;   Time that the command will be buffered for. If the command is done
;   successfully, then it will be valid for this time. The simplest
;   case is to set this to 1. That means that the command is valid
;   only in the same tick it is performed. With a higher value, such
;   as 3 or 4, you can get a "looser" feel to the command. The result
;   is that combos can become easier to do because you can perform
;   the command early. Attacks just as you regain control (eg. from
;   getting up) also become easier to do. The side effect of this is
;   that the command is continuously asserted, so it will seem as if
;   you had performed the move rapidly in succession during the valid
;   time. To understand this, try setting buffer.time to 30 and hit
;   a fast attack, such as KFM's light punch.
;   The default value for this is set in the [Defaults] section below.
;   This parameter does not affect hold-only commands (eg. /F). It
;   will be assumed to be 1 for those commands.
;
; If you have two or more commands with the same name, all of them will
; work. You can use it to allow multiple motions for the same move.
;
; Some common commands examples are given below.
;
; [Command] ;Quarter circle forward + x
; name = "QCF_x"
; command = ~D, DF, F, x
;
; [Command] ;Half circle back + a
; name = "HCB_a"
; command = ~F, DF, D, DB, B, a
;
; [Command] ;Two quarter circles forward + y
; name = "2QCF_y"
; command = ~D, DF, F, D, DF, F, y
;
; [Command] ;Tap b rapidly
; name = "5b"
; command = b, b, b, b, b
; time = 30
;
; [Command] ;Charge back, then forward + z
; name = "charge_B_F_z"
; command = ~60$B, F, z
; time = 10
;
; [Command] ;Charge down, then up + c
; name = "charge_D_U_c"
; command = ~60$D, U, c
; time = 10


;-| Button Remapping |-----------------------------------------------------
; This section lets you remap the player's buttons (to easily change the
; button configuration). The format is:
;   old_button = new_button
; If new_button is left blank, the button cannot be pressed.
[Remap]
x = x
y = y
z = z
a = a
b = b
c = c
s = s

;-| Default Values |-------------------------------------------------------
[Defaults]
; Default value for the "time" parameter of a Command. Minimum 1.
command.time = 15

; Default value for the "buffer.time" parameter of a Command. Minimum 1,
; maximum 30.
command.buffer.time = 1

;-------------------------------------------------[AI Activators]----------

[Command]
name = "AI_1"
command = D,D,D,F,F,F,a+b+c+x+y+z
time = 1

[Command]
name = "AI_2"
command = D,D,D,F,F,U,a+b+c+x+y+z
time = 1

[Command]
name = "AI_3"
command = D,D,D,F,F,UF,a+b+c+x+y+z
time = 1

[Command]
name = "AI_4"
command = D,D,D,F,F,D,a+b+c+x+y+z
time = 1

[Command]
name = "AI_5"
command = D,D,D,F,F,DF,a+b+c+x+y+z
time = 1

[Command]
name = "AI_6"
command = D,D,D,F,F,B,a+b+c+x+y+z
time = 1

[Command]
name = "AI_7"
command = D,D,D,F,F,DB,a+b+c+x+y+z
time = 1

[Command]
name = "AI_8"
command = D,D,D,F,F,UB,a+b+c+x+y+z
time = 1

[Command]
name = "AI_9"
command = D,D,D,F,U,F,a+b+c+x+y+z
time = 1

[Command]
name = "AI_10"
command = D,D,D,F,UF,F,a+b+c+x+y+z
time = 1

[Command]
name = "AI_11"
command = D,D,D,F,DF,F,a+b+c+x+y+z
time = 1

[Command]
name = "AI_12"
command = D,D,D,F,D,F,a+b+c+x+y+z
time = 1

[Command]
name = "AI_13"
command = D,D,D,F,DB,F,a+b+c+x+y+z
time = 1

[Command]
name = "AI_14"
command = D,D,D,F,B,F,a+b+c+x+y+z
time = 1

[Command]
name = "AI_15"
command = D,D,D,F,UB,F,a+b+c+x+y+z
time = 1

[Command]
name = "AI_16"
command = D,D,D,F,F,F,a+b+c+x+y,z
time = 1

[Command]
name = "AI_17"
command = D,D,D,F,F,F,a+b+c+x,y,z
time = 1

[Command]
name = "AI_18"
command = D,D,D,F,F,F,a+b+c,x,y,z
time = 1

[Command]
name = "AI_19"
command = D,D,D,F,F,F,a+b,c,x,y,z
;

;-| Super Motions |--------------------------------------------------------
[Command]
name = "GeShikiKakeHouRin"
command = ~D, DF, F, x+y
time = 30

[Command]
name = "GeShikiKakeHouRin"
command = ~D, DF, F, y+z
time = 30

[Command]
name = "GeShikiKakeHouRin"
command = ~D, DF, F, x+z
time = 30

[Command]
name = "BurningShingo"
command = ~B, D, F, x+y
time = 15

[Command]
name = "BurningShingo"
command = ~B, D, F, y+z
time = 15

[Command]
name = "BurningShingo"
command = ~B, D, F, x+z
time = 15

[Command]
name = "BurningShingoMax"
command = ~F, D, B, x+y
time = 15

[Command]
name = "BurningShingoMax"
command = ~F, D, B, y+z
time = 15

[Command]
name = "BurningShingoMax"
command = ~F, D, B, x+z
time = 15

;-| Special Motions |------------------------------------------------------
[command]
name = "ShikiAraKamiMikansei"
command = ~D, DF, F, x
time = 15

[command]
name = "ShikiDokuKamiMikanseii"
command = ~D, DF, F, y
time = 15

[command]
name = "HeavyShikiDokuKamiMikansei"
command = ~D, DF, F, z
time = 15

[Command]
name = "LightShingoKick"
command = ~B, D, F, a
time = 15

[Command]
name = "MediumShingoKick"
command = ~B, D, F, b
time = 15

[Command]
name = "HeavyShingoKick"
command = ~B, D, F, c
time = 15

[command]
name = "ShingoKinseiOreShikiNieTogi"
command = ~D, DF, F, a
time = 15

[command]
name = "ShingoKinseiOreShikiNieTogi"
command = ~D, DF, F, b
time = 15

[command]
name = "ShingoKinseiOreShikiNieTogiV2"
command = ~D, DF, F, c
time = 15

[command]
name = "LightShikiOniYakiMikansei"
command = ~F, DF, F, x
time = 15

[command]
name = "MediumShikiOniYakiMikansei"
command = ~F, DF, F, y
time = 15

[command]
name = "HeavyShikiOniYakiMikansei"
command = ~F, DF, F, z
time = 15

[command]
name = "LightShikiOboroGurumaMikansei"
command = ~D, DB, B, a
time = 15

[command]
name = "MediumShikiOboroGurumaMikansei"
command = ~D, DB, B, b
time = 15

[command]
name = "HeavyShikiOboroGurumaMikansei"
command = ~D, DB, B, c
time = 15

[command]
name = "Hiji Otoshi"
command = ~D, DB, B, x
time = 15

[command]
name = "Hiji Otoshi"
command = ~D, DB, B, y
time = 15

[command]
name = "Hiji Otoshi"
command = ~D, DB, B, z
time = 15

[Command]
name = "GuardCancel"
command = c+z
time = 10
;-| Double Tap |-----------------------------------------------------------
[Command]
name = "FF"     ;Required (do not remove)
command = F, F
time = 10

[Command]
name = "BB"     ;Required (do not remove)
command = B, B
time = 10

;-| 2/3 Button Combination |-----------------------------------------------
[Command]
name = "recovery";Required (do not remove)
command = x+y
time = 1

;-| Dir + Button |---------------------------------------------------------
[Command]
name = "down_a"
command = /$D,a
time = 1

[Command]
name = "down_b"
command = /$D,b
time = 1

;-| Single Button |---------------------------------------------------------
[Command]
name = "a"
command = a
time = 1

[Command]
name = "b"
command = b
time = 1

[Command]
name = "c"
command = c
time = 1

[Command]
name = "x"
command = x
time = 1

[Command]
name = "y"
command = y
time = 1

[Command]
name = "z"
command = z
time = 1

[Command]
name = "s"
command = s
time = 1
;-| Single Dir |------------------------------------------------------------
[Command]
name = "fwd" ;Required (do not remove)
command = $F
time = 1

[Command]
name = "downfwd"
command = $DF
time = 1

[Command]
name = "down" ;Required (do not remove)
command = $D
time = 1

[Command]
name = "downback"
command = $DB
time = 1

[Command]
name = "back" ;Required (do not remove)
command = $B
time = 1

[Command]
name = "upback"
command = $UB
time = 1

[Command]
name = "up" ;Required (do not remove)
command = $U
time = 1

[Command]
name = "upfwd"
command = $UF
time = 1

;-| Hold Button |--------------------------------------------------------------
[Command]
name = "hold_x"
command = /x
time = 1

[Command]
name = "hold_y"
command = /y
time = 1

[Command]
name = "hold_z"
command = /z
time = 1

[Command]
name = "hold_a"
command = /a
time = 1

[Command]
name = "hold_b"
command = /b
time = 1

[Command]
name = "hold_c"
command = /c
time = 1

[Command]
name = "hold_s"
command = /s
time = 1

;-| Hold Dir |--------------------------------------------------------------
[Command]
name = "holdfwd" ;Required (do not remove)
command = /$F
time = 1

[Command]
name = "holddownfwd"
command = /$DF
time = 1

[Command]
name = "holddown" ;Required (do not remove)
command = /$D
time = 1

[Command]
name = "holddownback"
command = /$DB
time = 1

[Command]
name = "holdback" ;Required (do not remove)
command = /$B
time = 1

[Command]
name = "holdupback"
command = /$UB
time = 1

[Command]
name = "holdup" ;Required (do not remove)
command = /$U
time = 1

[Command]
name = "holdupfwd"
command = /$UF
time = 1
;---------------------------------------------------------------------------
; 2. State entry
; --------------
; This is where you define what commands bring you to what states.
;
; Each state entry block looks like:
;   [State -1, Label]           ;Change Label to any name you want to use to
;                               ;identify the state with.
;   type = ChangeState          ;Don't change this
;   value = new_state_number
;   trigger1 = command = command_name
;   . . .  (any additional triggers)
;
; - new_state_number is the number of the state to change to
; - command_name is the name of the command (from the section above)
; - Useful triggers to know:
;   - statetype
;       S, C or A : current state-type of player (stand, crouch, air)
;   - ctrl
;       0 or 1 : 1 if player has control. Unless "interrupting" another
;                move, you'll want ctrl = 1
;   - stateno
;       number of state player is in - useful for "move interrupts"
;   - movecontact
;       0 or 1 : 1 if player's last attack touched the opponent
;                useful for "move interrupts"
;
; Note: The order of state entry is important.
;   State entry with a certain command must come before another state
;   entry with a command that is the subset of the first.  
;   For example, command "fwd_a" must be listed before "a", and
;   "fwd_ab" should come before both of the others.
;
; For reference on triggers, see CNS documentation.
;
; Just for your information (skip if you're not interested):
; This part is an extension of the CNS. "State -1" is a special state
; that is executed once every game-tick, regardless of what other state
; you are in.

[Statedef -1]

[State -1, AI powercharge]
type=changestate
value=930
triggerall = !NumHelper(3301)
triggerall = !NumHelper(3303)
triggerall = !NumHelper(3304)
triggerall = ailevel && NumEnemy && roundstate = 2
trigger1=roundstate=2&&statetype!=A&&power<3000&&ctrl
trigger1=random<50&&!inguarddist&&p2bodydist x>=100

;Combo #1
[State -1,AI Combo Attack]
type = ChangeState
value = 10009
trigger1 = RoundState = 2 && ailevel
trigger1 = Ctrl && statetype = S
trigger1 = (P2BodyDist X = [0,500]) && (Random  = [0,100])
trigger1 = p2statetype != C


;---------------------------------------------
;---------------------------------------------
[State -1, AI Stand Guarding]
type = ChangeState
value = 130
triggerall = stateno != 130
triggerall = fvar(5) = 1
triggerall = ailevel && NumEnemy && roundstate = 2
triggerall = P2Movetype = A
triggerall = p2statetype != C
triggerall = inguarddist
trigger1 = statetype != A && ctrl
;---------------------------------------------
[State -1, AI Crouch Guarding]
type = ChangeState
value = 131
triggerall = stateno != 131
triggerall = fvar(5) = 1
triggerall = ailevel && NumEnemy && roundstate = 2
triggerall = P2Movetype = A
triggerall = p2statetype = C
triggerall = inguarddist
trigger1 = statetype != A && ctrl
;---------------------------------------------
[State -1, AI Air Guarding]
type = ChangeState
value = 132
triggerall = stateno != 132
triggerall = fvar(5) = 1
triggerall = ailevel && NumEnemy && roundstate = 2
triggerall = P2Movetype = A
triggerall = inguarddist
trigger1 = statetype = A && ctrl
;-------------------------------------------------------------------------
[State -1, AI Guard Counter Attack]
type = ChangeState
value = 750
triggerall = ailevel && NumEnemy
triggerall = enemy, stateno = [3000,4999]
triggerall = statetype != A
triggerall = stateno = [150,156]
triggerall = power >= 1000
triggerall = p2bodydist x <= 57
triggerall = p2bodydist Y >= -68
Trigger1 = Random<=ailevel*5.3
;===========================================================================
[State -1, Guard Counter Attack]
type = ChangeState
value = 750
triggerall = !ailevel
triggerall = command = "GuardCancel"
triggerall = statetype != A
triggerall = power >= 1000
trigger1 = stateno = [150,153] 

[State -1, Parry]
type=hitoverride
triggerall = ailevel
triggerall=command="GuardCancel"
triggerall = power>=1000
trigger1 = statetype != A
trigger1 = ctrl
trigger2 = statetype = A
trigger2 = ctrl
attr=SA,AA,AP
stateno=750
slot=0
time=ifelse((stateno=[150,153]),4,8)

;---------------------------------------------------------------------------
[State -1, AI Jump]
type = ChangeState
triggerall = ailevel && NumEnemy && roundstate = 2
triggerall = statetype != A
triggerall = !inguarddist && enemynear, stateno != 6003
triggerall = enemynear, statetype != L
triggerall = enemynear, movetype != A
triggerall = (enemynear, stateno != [1025,1028])
triggerall = ctrl
triggerall = enemynear, numproj <= 0
triggerall = random < ailevel * 60
trigger1 = p2bodydist X = [120,160]
value = ifelse(random<=500,41,42)


[State -1, AI running]
type = ChangeState
triggerall = ailevel && NumEnemy && roundstate = 2
triggerall = statetype != A
triggerall = !inguarddist || var(12)
triggerall = enemynear, movetype != A || var(12)
triggerall = stateno != [100,106]
trigger1 = enemynear, statetype != L || var(12)
triggerall = ctrl
trigger1 = p2bodydist X >= 150
trigger2 = enemynear, movetype = H
trigger2 = enemynear, statetype = A
trigger2 = p2bodydist X >= 70
trigger2 = enemynear, statetype != L
trigger3 = var(12) && (enemynear, stateno != [1025,12028]) || enemynear, stateno = 6003
trigger3 = p2dist X > 5
value = 100


[State -1, AI walking]
type = ChangeState
triggerall = ailevel >= 4 && roundstate = 2
triggerall = statetype != A
triggerall = (stateno != [100,106])
triggerall = stateno != [120,155]
triggerall = stateno != 21
triggerall = random < 15
trigger1 = ctrl
value = 10010
ctrl = 1

;--------------------------------
;AI AIR Combo
[State -1] ; Weak air normals
type = ChangeState
value = 600 + 30 * (P2bodyDist x < 19 || var(3) > 1)
triggerall = !IsHomeTeam || (IsHomeTeam && (matchno*var(11))>random && matchno>1)
triggerall = roundstate = 2
triggerall = ailevel && random > life && time % 4
triggerall = (!movecontact && ctrl)
trigger1 = statetype = A && var(3) < 3
trigger1 = P2BodyDist X <= vel x * 3 + 33 
trigger1 = abs(p2bodydist Y) < abs(const(size.head.pos.y))
trigger2 = stateno= 60 || (stateno= 65 && p2movetype=H)
ignorehitpause=1

[State -1] ; Medium air normals
type = ChangeState
value = 610 + 30 * (var(3) >= 7 || P2bodyDist x > 41)
triggerall = !IsHomeTeam || (IsHomeTeam && (matchno*var(11))>random && matchno>1)
triggerall = ailevel && random > life && time % 4
triggerall = statetype = A && var(3) < 12 && roundstate = 2
triggerall = (!movecontact && ctrl) 
trigger1 = P2BodyDist X <= vel x * 3 + 53
trigger1 = abs(p2bodydist Y) < abs(const(size.head.pos.y))
trigger2 = stateno = 600 || stateno = 630
trigger2 = var(3) >= 3
ignorehitpause=1

[State -1] ; Heavy air normals
type = ChangeState
value = 620 + 30 * (P2bodyDist x < 29)
triggerall = !IsHomeTeam || (IsHomeTeam && (matchno*var(11))>random && matchno>1)
triggerall = ailevel && random > life && time % 4
triggerall = statetype = A && var(3) < 16 && roundstate = 2
triggerall = stateno != 620 && stateno < 650 && (!movecontact && ctrl) 
trigger1 = P2BodyDist X <= 41 + vel x * 3
trigger1 = abs(p2bodydist Y) < abs(const(size.head.pos.y))
trigger2 = var(3) >= 12 && stateno = [600,640]
ignorehitpause=1

;AI Ground Combo 1
[State -1] ; Weak standing normals
type = ChangeState
value = 200 + 30 * (P2StateType != A || var(3) > 1)
triggerall = !IsHomeTeam || (IsHomeTeam && (matchno*var(11))>random && matchno>1)
triggerall = roundstate = 2 && ailevel && time > 7
triggerall = random > life && time % 4 && ctrl
triggerall = const(size.mid.pos.y) > p2bodydist y + enemynear,const(size.head.pos.y)
trigger1 = StateType != A && P2Movetype != A
trigger1 = P2StateType != C && p2bodydist Y > -20
trigger1 = P2BodyDist X <= 43
ignorehitpause=1

[State -1];	fracos abaixados
type = ChangeState
value = 430 - 30 * (P2StateType = A || var(3) > 1)
triggerall = !IsHomeTeam || (IsHomeTeam && (matchno*var(11))>random && matchno>1)
triggerall = ailevel && P2BodyDist X <= 37
triggerall = random > life && time % 4 && ctrl
triggerall = roundstate = 2 && stateno = 100
trigger1 = P2Movetype != A && P2StateType != A
trigger2 = P2Movetype = A && P2StateType = S
trigger2 = P2life < life
ignorehitpause=1

[State -1] ; Medium crouching normals
type = ChangeState
value = 440 - (P2Movetype != A || var(3) >= 7) * 30
triggerall = !IsHomeTeam || (IsHomeTeam && (matchno*var(11))>random && matchno>1)
triggerall = roundstate = 2 && ailevel
triggerall = stateno = 400 || stateno = 430 || stateno = 200 || stateno = 230
trigger1 = movecontact || ctrl
trigger1 = random > life && time % 4 && P2BodyDist X <= 43
trigger2 = P2Dist Y <= -125
trigger3 = stateno = 430 && movehit
ignorehitpause=1

[State -1] ; Medium standing normals
type = ChangeState
value = 240 - 30 * (p2statetype != C || var(3) >= 7 || P2BodyDist X >= 54)
triggerall = !IsHomeTeam || (IsHomeTeam && (matchno*var(11))>random && matchno>1)
triggerall = ailevel && random > life && time % 4
triggerall = statetype != C && roundstate = 2
triggerall = movecontact || ctrl
triggerall = P2BodyDist X <= 53
triggerall = const(size.mid.pos.y) > p2bodydist y + enemynear,const(size.head.pos.y)
trigger1 = stateno = 100
trigger2 = stateno = 400 || stateno = 430
trigger3 = stateno = 200 || stateno = 230
ignorehitpause=1

[State -1] ; Crouching hook
type = ChangeState
value = 420 + (enemynear,statetype=A || P2BodyDist X >= 29) * 30
triggerall = !IsHomeTeam || (IsHomeTeam && (matchno*var(11))>random && matchno>1)
triggerall = roundstate = 2 && StateType != A
triggerall = ailevel && random > life && time % 4
triggerall = movecontact || ctrl
triggerall = P2BodyDist X <= 50
trigger1 = stateno != 420 && var(3) >= 12 && stateno = [400,440]
trigger2 = stateno != 220 && var(3) >= 12 && stateno = [200,240]
ignorehitpause=1

[State -1] ; Heavy standing normals
type = ChangeState
value = 220 + 30 * (P2BodyDist X < 29 && P2Dist y != 0)
triggerall = !IsHomeTeam || (IsHomeTeam && (matchno*var(11))>random && matchno>1)
triggerall = roundstate = 2
triggerall = ailevel && random > life && time % 4
triggerall = movecontact || ctrl
triggerall = P2StateType != C && StateType != A
triggerall = P2BodyDist X <= 72
triggerall = const(size.mid.pos.y) > p2bodydist y + enemynear,const(size.head.pos.y)
trigger1 = stateno != 420 && var(3) >= 12 && stateno = [400,440]
trigger2 = stateno != 220 && var(3) >= 12 && stateno = [200,240]
ignorehitpause=1

[State -1, Light Kung Fu Palm]
type = ChangeState
value = 1000
triggerall = p2bodydist y + 9*enemynear,vel y >= -66
triggerall = p2movetype = A && var(2) && enemynear,time < var(3)-9
triggerall = enemynear,time >= 60-8*ailevel && random <= 75*ailevel
triggerall = p2dist x >= 0 && p2bodydist x <= 52+9*(vel x+enemynear,vel x)
triggerall = var(16) <= -44
triggerall = ailevel != 0 && roundstate = 2
triggerall = 1
trigger1 = var(1) 
trigger2 = stateno = [1250,1270]
trigger2 = movecontact



;Chance
[State -1, Stand LP]
type = ChangeState
value = 200
triggerall = ailevel && roundstate = 2
triggerall = p2bodydist y + 3*enemynear,vel y >= -80
triggerall = p2movetype = A || p2movetype = I
triggerall = p2statetype != L && !enemynear,ctrl && enemynear,animtime < -3
triggerall = !inguarddist || helper(220004),var(1) > 1 && (p2statetype != A || prevstateno = [120,159]) && random%3 < 2
triggerall = random <= 113*ailevel
triggerall = random%2=0 || enemynear,time+enemynear,animtime >= 0 || enemynear,animtime = -4
triggerall = p2dist x >= 0 && p2bodydist x <= 45+3*(vel x+enemynear,vel x)
triggerall = !numhelper(220004) || helper(220004),var(16) <= -71
triggerall = 1
triggerall = 1
trigger1 = Statetype != A
trigger1 = ctrl
trigger2 = stateno > 199
trigger2 = stateno < 499
trigger2 = time > 2



[State -1, Stand MP]
type = ChangeState
value = 210
triggerall = ailevel && roundstate = 2
triggerall = p2bodydist y + 5*enemynear,vel y >= -86
triggerall = p2movetype = A || p2movetype = I
triggerall = p2statetype != L && !enemynear,ctrl && enemynear,animtime < -5
triggerall = !inguarddist || helper(220004),var(1) > 1 && (p2statetype != A || prevstateno = [120,159]) && random%3 < 2
triggerall = random <= 113*ailevel
triggerall = random%2=0 || enemynear,time+enemynear,animtime >= 0 || enemynear,animtime = -6
triggerall = p2bodydist x = [11,63+5*(vel x+enemynear,vel x)]
triggerall = !numhelper(220004) || helper(220004),var(16) <= -60
triggerall = 1
triggerall = 1
trigger1 = Statetype != A
trigger1 = ctrl
trigger2 = stateno > 199
trigger2 = stateno < 499
trigger2 = time > 2



[State -1, Stand HP]
type = ChangeState
value = 220
triggerall = ailevel && roundstate = 2
triggerall = 1
triggerall = p2bodydist y + 4*enemynear,vel y >= -74
triggerall = p2movetype = A || p2movetype = I && p2stateno > 160
triggerall = p2statetype != L && !enemynear,ctrl && enemynear,animtime < -4
triggerall = !inguarddist || helper(220004),var(1) > 1 && (p2statetype != A || prevstateno = [120,159]) && random%3 < 2
triggerall = random <= 113*ailevel
triggerall = random%2=0 || enemynear,time+enemynear,animtime >= 0 || enemynear,animtime = -5
triggerall = p2bodydist x = [11,41+4*(vel x+enemynear,vel x)]
triggerall = !numhelper(220004) || helper(220004),var(16) <= -59
triggerall = 1
triggerall = stateno != 250 && stateno != 220 && stateno != 450 && stateno != 420
trigger1 = Statetype != A
trigger1 = ctrl
trigger2 = stateno > 199
trigger2 = stateno < 499
trigger2 = time > 2



[State -1, Stand LK]
type = ChangeState
value = 230
triggerall = ailevel && roundstate = 2
triggerall = p2bodydist y + 3*enemynear,vel y >= -53
triggerall = p2movetype = A || p2movetype = I
triggerall = p2statetype != L && !enemynear,ctrl && enemynear,animtime < -3
triggerall = !inguarddist || helper(220004),var(1) > 1 && (p2statetype != A || prevstateno = [120,159]) && random%3 < 2
triggerall = random <= 113*ailevel
triggerall = random%2=0 || enemynear,time+enemynear,animtime >= 0 || enemynear,animtime = -4
triggerall = p2dist x >= 0 && p2bodydist x <= 53+3*(vel x+enemynear,vel x)
triggerall = !numhelper(220004) || helper(220004),var(16) <= -23
triggerall = 1
triggerall = 1
trigger1 = Statetype != A
trigger1 = ctrl
trigger2 = stateno > 199
trigger2 = stateno < 499
trigger2 = time > 2



[State -1, Stand MK]
type = ChangeState
value = 240
triggerall = ailevel && roundstate = 2
triggerall = p2bodydist y + 3*enemynear,vel y >= -65
triggerall = p2movetype = A || p2movetype = I
triggerall = p2statetype != L && !enemynear,ctrl && enemynear,animtime < -3
triggerall = !inguarddist || helper(220004),var(1) > 1 && (p2statetype != A || prevstateno = [120,159]) && random%3 < 2
triggerall = random <= 113*ailevel
triggerall = random%2=0 || enemynear,time+enemynear,animtime >= 0 || enemynear,animtime = -4
triggerall = p2dist x >= 0 && p2bodydist x <= 51+3*(vel x+enemynear,vel x)
triggerall = !numhelper(220004) || helper(220004),var(16) <= -50
triggerall = 1
triggerall = 1
trigger1 = Statetype != A
trigger1 = ctrl
trigger2 = stateno > 199
trigger2 = stateno < 499
trigger2 = time > 2



[State -1, Stand HK]
type = ChangeState
value = 250
triggerall = ailevel && roundstate = 2
triggerall = 1
triggerall = p2bodydist y + 12*enemynear,vel y >= -89
triggerall = p2movetype = A || p2movetype = I && p2stateno > 160
triggerall = p2statetype != L && !enemynear,ctrl && enemynear,animtime < -12
triggerall = !inguarddist || helper(220004),var(1) > 1 && (p2statetype != A || prevstateno = [120,159]) && random%3 < 2
triggerall = random <= 113*ailevel
triggerall = random%2=0 || enemynear,time+enemynear,animtime >= 0 || enemynear,animtime = -13
triggerall = p2dist x >= 0 && p2bodydist x <= 33+12*(vel x+enemynear,vel x)
triggerall = !numhelper(220004) || helper(220004),var(16) <= -49
triggerall = 1
triggerall = stateno != 250 && stateno != 220 && stateno != 450 && stateno != 420
trigger1 = Statetype != A
trigger1 = ctrl
trigger2 = stateno > 199
trigger2 = stateno < 499
trigger2 = time > 2



[State -1, Crouch LP]
type = ChangeState
value = 400
triggerall = ailevel && roundstate = 2
triggerall = p2bodydist y + 2*enemynear,vel y >= -48
triggerall = p2movetype = A || p2movetype = I
triggerall = p2statetype != L && !enemynear,ctrl && enemynear,animtime < -2
triggerall = !inguarddist || helper(220004),var(1) > 1 && (p2statetype != A || prevstateno = [120,159]) && random%3 < 2
triggerall = random <= 113*ailevel
triggerall = random%2=0 || enemynear,time+enemynear,animtime >= 0 || enemynear,animtime = -3
triggerall = p2dist x >= 0 && p2bodydist x <= 38+2*(vel x+enemynear,vel x)
triggerall = !numhelper(220004) || helper(220004),var(16) <= -40
triggerall = 1
triggerall = 1
trigger1 = Statetype != A
trigger1 = ctrl
trigger2 = stateno > 199
trigger2 = stateno < 499
trigger2 = time > 2



[State -1, Crouch MP]
type = ChangeState
value = 410
triggerall = ailevel && roundstate = 2
triggerall = p2bodydist y + 3*enemynear,vel y >= -62
triggerall = p2movetype = A || p2movetype = I
triggerall = p2statetype != L && !enemynear,ctrl && enemynear,animtime < -3
triggerall = !inguarddist || helper(220004),var(1) > 1 && (p2statetype != A || prevstateno = [120,159]) && random%3 < 2
triggerall = random <= 113*ailevel
triggerall = random%2=0 || enemynear,time+enemynear,animtime >= 0 || enemynear,animtime = -4
triggerall = p2dist x >= 0 && p2bodydist x <= 29+3*(vel x+enemynear,vel x)
triggerall = !numhelper(220004) || helper(220004),var(16) <= -37
triggerall = 1
triggerall = 1
trigger1 = Statetype != A
trigger1 = ctrl
trigger2 = stateno > 199
trigger2 = stateno < 499
trigger2 = time > 2



[State -1, Crouch HP]
type = ChangeState
value = 420
triggerall = ailevel && roundstate = 2
triggerall = 1
triggerall = p2bodydist y + 9*enemynear,vel y >= -110
triggerall = p2movetype = A || p2movetype = I && p2stateno > 160
triggerall = p2statetype != L && !enemynear,ctrl && enemynear,animtime < -9
triggerall = !inguarddist || helper(220004),var(1) > 1 && (p2statetype != A || prevstateno = [120,159]) && random%3 < 2
triggerall = random <= 113*ailevel
triggerall = random%2=0 || enemynear,time+enemynear,animtime >= 0 || enemynear,animtime = -10
triggerall = p2bodydist x = [14,34+9*(vel x+enemynear,vel x)]
triggerall = !numhelper(220004) || helper(220004),var(16) <= -60
triggerall = 1
triggerall = stateno != 250 && stateno != 220 && stateno != 450 && stateno != 420
trigger1 = Statetype != A
trigger1 = ctrl
trigger2 = stateno > 199
trigger2 = stateno < 499
trigger2 = time > 2



[State -1, Crouch LK]
type = ChangeState
value = 430
triggerall = ailevel && roundstate = 2
triggerall = p2bodydist y + 3*enemynear,vel y >= -24
triggerall = p2movetype = A || p2movetype = I
triggerall = p2statetype != L && !enemynear,ctrl && enemynear,animtime < -3
triggerall = !inguarddist || helper(220004),var(1) > 1 && (p2statetype != A || prevstateno = [120,159]) && random%3 < 2
triggerall = random <= 113*ailevel
triggerall = random%2=0 || enemynear,time+enemynear,animtime >= 0 || enemynear,animtime = -4
triggerall = p2dist x >= 0 && p2bodydist x <= 47+3*(vel x+enemynear,vel x)
triggerall = 1
triggerall = 1
trigger1 = Statetype != A
trigger1 = ctrl
trigger2 = stateno > 199
trigger2 = stateno < 499
trigger2 = time > 2



[State -1, Crouch MK]
type = ChangeState
value = 440
triggerall = ailevel && roundstate = 2
triggerall = p2bodydist y + 4*enemynear,vel y >= -25
triggerall = p2movetype = A || p2movetype = I
triggerall = p2statetype != L && !enemynear,ctrl && enemynear,animtime < -4
triggerall = !inguarddist || helper(220004),var(1) > 1 && (p2statetype != A || prevstateno = [120,159]) && random%3 < 2
triggerall = random <= 113*ailevel
triggerall = random%2=0 || enemynear,time+enemynear,animtime >= 0 || enemynear,animtime = -5
triggerall = p2dist x >= 0 && p2bodydist x <= 60+4*(vel x+enemynear,vel x)
triggerall = 1
triggerall = 1
trigger1 = Statetype != A
trigger1 = ctrl
trigger2 = stateno > 199
trigger2 = stateno < 499
trigger2 = time > 2



[State -1, Crouch HK]
type = ChangeState
value = 450
triggerall = ailevel && roundstate = 2
triggerall = 1
triggerall = p2bodydist y + 7*enemynear,vel y >= -24
triggerall = p2movetype = A || p2movetype = I && p2stateno > 160
triggerall = p2statetype != L && !enemynear,ctrl && enemynear,animtime < -7
triggerall = !inguarddist || helper(220004),var(1) > 1 && (p2statetype != A || prevstateno = [120,159]) && random%3 < 2
triggerall = random <= 113*ailevel
triggerall = random%2=0 || enemynear,time+enemynear,animtime >= 0 || enemynear,animtime = -8
triggerall = p2dist x >= 0 && p2bodydist x <= 47+7*(vel x+enemynear,vel x)
triggerall = 1
triggerall = stateno != 250 && stateno != 220 && stateno != 450 && stateno != 420
trigger1 = Statetype != A
trigger1 = ctrl
trigger2 = stateno > 199
trigger2 = stateno < 499
trigger2 = time > 2




[State -1, Jump LP]
type = ChangeState
value = 600
triggerall = p2bodydist y - 2*(vel y - enemynear,vel y) = [-43,33]
triggerall = p2movetype = A || p2movetype = I
triggerall = p2statetype != L && !enemynear,ctrl && enemynear,animtime < -2
triggerall = !inguarddist || helper(220004),var(1) > 1 && (p2statetype != A || prevstateno = [120,159]) && random%3 < 2
triggerall = random <= 113*ailevel
triggerall = random%2=0 || enemynear,time+enemynear,animtime >= 0 || enemynear,animtime = -3
triggerall = p2dist x >= 0 && p2bodydist x <= 37+2*(vel x+enemynear,vel x)
triggerall = ailevel && roundstate = 2
triggerall = 1
trigger1 = statetype = A
trigger1 = ctrl
trigger2 = stateno > 599
trigger2 = stateno < 699
trigger2 = time > 2
trigger3 = stateno > 1009
trigger3 = stateno < 1019
trigger3 = MoveHit
trigger4 = stateno = [60,65]
trigger4 = time = 1



[State -1, Jump MP]
type = ChangeState
value = 610
triggerall = p2bodydist y - 3*(vel y - enemynear,vel y) = [-54,40]
triggerall = p2movetype = A || p2movetype = I
triggerall = p2statetype != L && !enemynear,ctrl && enemynear,animtime < -3
triggerall = !inguarddist || helper(220004),var(1) > 1 && (p2statetype != A || prevstateno = [120,159]) && random%3 < 2
triggerall = random <= 113*ailevel
triggerall = random%2=0 || enemynear,time+enemynear,animtime >= 0 || enemynear,animtime = -4
triggerall = p2bodydist x = [11,45+3*(vel x+enemynear,vel x)]
triggerall = ailevel && roundstate = 2
triggerall = 1
trigger1 = statetype = A
trigger1 = ctrl
trigger2 = stateno > 599
trigger2 = stateno < 699
trigger2 = time > 2
trigger3 = stateno > 1009
trigger3 = stateno < 1019
trigger3 = MoveHit



[State -1, Jump HP]
type = ChangeState
value = 620
triggerall = ailevel && roundstate = 2
triggerall = p2bodydist y - 5*(vel y - enemynear,vel y) = [-61,40]
triggerall = p2movetype = A || p2movetype = I
triggerall = p2statetype != L && !enemynear,ctrl && enemynear,animtime < -5
triggerall = !inguarddist || helper(220004),var(1) > 1 && (p2statetype != A || prevstateno = [120,159]) && random%3 < 2
triggerall = random <= 113*ailevel
triggerall = random%2=0 || enemynear,time+enemynear,animtime >= 0 || enemynear,animtime = -6
triggerall = p2bodydist x = [11,45+5*(vel x+enemynear,vel x)]
triggerall = 1
triggerall = stateno != 620 && stateno != 650
trigger1 = statetype = A
trigger1 = ctrl
trigger2 = stateno > 599
trigger2 = stateno < 699
trigger2 = time > 2
trigger3 = stateno > 1009
trigger3 = stateno < 1019
trigger3 = MoveHit



[State -1, Jump LK]
type = ChangeState
value = 630
triggerall = p2bodydist y - 2*(vel y - enemynear,vel y) = [-21,53]
triggerall = p2movetype = A || p2movetype = I
triggerall = p2statetype != L && !enemynear,ctrl && enemynear,animtime < -2
triggerall = !inguarddist || helper(220004),var(1) > 1 && (p2statetype != A || prevstateno = [120,159]) && random%3 < 2
triggerall = random <= 113*ailevel
triggerall = random%2=0 || enemynear,time+enemynear,animtime >= 0 || enemynear,animtime = -3
triggerall = p2dist x >= 0 && p2bodydist x <= 23+2*(vel x+enemynear,vel x)
triggerall = ailevel && roundstate = 2
triggerall = 1
trigger1 = statetype = A
trigger1 = ctrl
trigger2 = stateno > 599
trigger2 = stateno < 699
trigger2 = time > 2
trigger3 = stateno > 1009
trigger3 = stateno < 1019
trigger3 = MoveHit



[State -1, Jump MK]
type = ChangeState
value = 640
triggerall = p2bodydist y - 2*(vel y - enemynear,vel y) = [-20,62]
triggerall = p2movetype = A || p2movetype = I
triggerall = p2statetype != L && !enemynear,ctrl && enemynear,animtime < -2
triggerall = !inguarddist || helper(220004),var(1) > 1 && (p2statetype != A || prevstateno = [120,159]) && random%3 < 2
triggerall = random <= 113*ailevel
triggerall = random%2=0 || enemynear,time+enemynear,animtime >= 0 || enemynear,animtime = -3
triggerall = p2dist x >= 0 && p2bodydist x <= 57+2*(vel x+enemynear,vel x)
triggerall = ailevel && roundstate = 2
triggerall = 1
trigger1 = statetype = A
trigger1 = ctrl
trigger2 = stateno > 599
trigger2 = stateno < 699
trigger2 = time > 2
trigger3 = stateno > 1009
trigger3 = stateno < 1019
trigger3 = MoveHit



[State -1, Jump HK]
type = ChangeState
value = 650
triggerall = ailevel && roundstate = 2
triggerall = p2bodydist y - 8*(vel y - enemynear,vel y) = [-116,-38]
triggerall = p2movetype = A || p2movetype = I && p2stateno > 160
triggerall = p2statetype != L && !enemynear,ctrl && enemynear,animtime < -8
triggerall = !inguarddist || helper(220004),var(1) > 1 && (p2statetype != A || prevstateno = [120,159]) && random%3 < 2
triggerall = random <= 113*ailevel
triggerall = random%2=0 || enemynear,time+enemynear,animtime >= 0 || enemynear,animtime = -9
triggerall = p2dist x >= 0 && p2bodydist x <= 37+8*(vel x+enemynear,vel x)
triggerall = pos Y+8*vel y+const(movement.yaccel)*8*9*0.5 < 0
triggerall = 1
triggerall = stateno != 620 && stateno != 650
trigger1 = statetype = A
trigger1 = ctrl
trigger2 = stateno > 599
trigger2 = stateno < 699
trigger2 = time > 2
trigger3 = stateno > 1009
trigger3 = stateno < 1019
trigger3 = MoveHit


;Counter
[State -1, Stand Light Punch]
type = ChangeState
value = 200
triggerall = ailevel && roundstate = 2
triggerall = 1
triggerall = p2bodydist y + 3*enemynear,vel y >= -88
triggerall = p2movetype != H || p2stateno = [120,159]
triggerall = !inguarddist && !helper(9999),inguarddist && p2statetype != L
triggerall = random <= 52*ailevel|| p2statetype = A && random <= 75*ailevel
triggerall = p2dist x >= 0 && p2bodydist x <= 38+3*(vel x+enemynear,vel x)
triggerall = !numhelper(9999) || helper(9999),var(16) <= -79
triggerall = 1
triggerall = 1
trigger1 = statetype != A
trigger1 = ctrl


[State -1, Stand Light Punch]
type = ChangeState
value = 200
triggerall = ailevel && roundstate = 2
triggerAll = ailevel && NumEnemy
triggerAll = RoundState = 2 && StateType != A
triggerAll = !var(16) && (var(15) < 1 || var(20))
triggerall = p2bodydist y + 3*enemynear,vel y >= -88
triggerall = p2movetype != H || p2stateno = [120,159]
triggerall = !inguarddist && !helper(9999),inguarddist && p2statetype != L
triggerall = random <= 52*ailevel|| p2statetype = A && random <= 75*ailevel
triggerall = p2dist x >= 0 && p2bodydist x <= 38+3*(vel x+enemynear,vel x)
triggerall = !numhelper(9999) || helper(9999),var(16) <= -79
triggerAll = (P2BodyDist x = [0,63]) && (P2Dist y = [-87,0]) && P2StateType != C && P2StateType != L
triggerAll = (EnemyNear, const(size.head.pos.y) <= -40) || (EnemyNear, StateType = A)
trigger1 = (ctrl || (StateNo = [100,101])) && Random < (25 * (ailevel ** 2 / 64.0))
trigger2 = (StateNo = [200,499]) && !AnimTime && ctrl
trigger2 = MoveHit && (EnemyNear, GetHitVar(HitTime) >= 3) && Random < (250 * (ailevel ** 2 / 64.0))


[State -1, Stand Medium Punch]
type = ChangeState
value = 210
triggerall = ailevel && roundstate = 2
triggerall = 1
triggerall = 1
triggerall = p2bodydist y + 7*enemynear,vel y >= -106
triggerall = p2movetype != H || p2stateno = [120,159]
triggerall = !inguarddist && !helper(9999),inguarddist && p2statetype != L
triggerall = random <= 22*ailevel|| p2statetype = A && random <= 44*ailevel
triggerall = p2dist x >= 0 && p2bodydist x <= 27+7*(vel x+enemynear,vel x)
triggerall = !numhelper(9999) || helper(9999),var(16) <= -69
triggerall = 1  
triggerall = StateType != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact


[State -1, Stand Medium Punch]
type = ChangeState
value = 210
triggerall = ailevel && roundstate = 2
triggerAll = ailevel && NumEnemy
triggerAll = RoundState = 2 && StateType != A
triggerAll = !var(16) && (var(15) < 1 || var(20))
triggerall = p2bodydist y + 7*enemynear,vel y >= -106
triggerall = p2movetype != H || p2stateno = [120,159]
triggerall = !inguarddist && !helper(9999),inguarddist && p2statetype != L
triggerall = random <= 22*ailevel|| p2statetype = A && random <= 44*ailevel
triggerall = p2dist x >= 0 && p2bodydist x <= 27+7*(vel x+enemynear,vel x)
triggerall = !numhelper(9999) || helper(9999),var(16) <= -69
triggerAll = (P2BodyDist x = [0,80]) && (P2Dist y = [-129,0]) && P2StateType != L
triggerAll = (EnemyNear, const(size.head.pos.y) <= -40) || (EnemyNear, StateType = A)
trigger1 = (ctrl || (StateNo = [100,101])) && Random < (25 * (ailevel ** 2 / 64.0))
trigger2 = (StateNo = [200,499]) && !AnimTime && ctrl
trigger2 = MoveHit && (EnemyNear, GetHitVar(HitTime) >= 3) && Random < (250 * (ailevel ** 2 / 64.0))
trigger3 = var(24)


[State -1, Stand Strong Punch]
type = ChangeState
value = 220
triggerall = ailevel && roundstate = 2
triggerall = 1
triggerall = 1
triggerall = p2bodydist y + 7*enemynear,vel y >= -85
triggerall = p2movetype != H || p2stateno = [120,159]
triggerall = !inguarddist && !helper(9999),inguarddist && p2statetype != L
triggerall = random <= 19*ailevel|| p2statetype = A && random <= 39*ailevel
triggerall = p2dist x >= 0 && p2bodydist x <= 53+7*(vel x+enemynear,vel x)
triggerall = !numhelper(9999) || helper(9999),var(16) <= -77
triggerall = 1 
triggerall = StateType != A
trigger1 = ctrl
trigger2 = stateno = 210 && movecontact


[State -1, Stand Strong Punch]
type = ChangeState
value = 220
triggerall = ailevel && roundstate = 2
triggerAll = ailevel && NumEnemy
triggerAll = RoundState = 2 && StateType != A
triggerAll = !var(16) && (var(15) < 1 || var(20))
triggerall = p2bodydist y + 7*enemynear,vel y >= -85
triggerall = p2movetype != H || p2stateno = [120,159]
triggerall = !inguarddist && !helper(9999),inguarddist && p2statetype != L
triggerall = random <= 19*ailevel|| p2statetype = A && random <= 39*ailevel
triggerall = p2dist x >= 0 && p2bodydist x <= 53+7*(vel x+enemynear,vel x)
triggerall = !numhelper(9999) || helper(9999),var(16) <= -77
triggerAll = (P2BodyDist x = [0,101]) && (P2Dist y = [-111,0]) && P2StateType != L
triggerAll = (EnemyNear, const(size.head.pos.y) <= -40) || (EnemyNear, StateType = A)
trigger1 = (ctrl || (StateNo = [100,101])) && Random < (25 * (ailevel ** 2 / 64.0))
trigger2 = (StateNo = [200,499]) && !AnimTime && ctrl
trigger2 = MoveHit && (EnemyNear, GetHitVar(HitTime) >= 3) && Random < (250 * (ailevel ** 2 / 64.0))


[State -1, Stand Light Kick]
type = ChangeState
value = 230
triggerall = ailevel && roundstate = 2
triggerall = 1
triggerall = 1
triggerall = p2bodydist y + 3*enemynear,vel y >= -36
triggerall = p2movetype != H || p2stateno = [120,159]
triggerall = !inguarddist && !helper(9999),inguarddist && p2statetype != L
triggerall = random <= 52*ailevel|| p2statetype = A && random <= 75*ailevel
triggerall = p2dist x >= 0 && p2bodydist x <= 36+3*(vel x+enemynear,vel x)
triggerall = 1
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact


[State -1, Stand Light Kick]
type = ChangeState
value = 230
triggerall = ailevel && roundstate = 2
triggerAll = ailevel && NumEnemy
triggerAll = RoundState = 2 && StateType != A
triggerAll = !var(16) && (var(15) < 1 || var(20))
triggerall = p2bodydist y + 3*enemynear,vel y >= -36
triggerall = p2movetype != H || p2stateno = [120,159]
triggerall = !inguarddist && !helper(9999),inguarddist && p2statetype != L
triggerall = random <= 52*ailevel|| p2statetype = A && random <= 75*ailevel
triggerall = p2dist x >= 0 && p2bodydist x <= 36+3*(vel x+enemynear,vel x)
triggerAll = (P2BodyDist x = [0,72]) && (P2Dist y = [-23,0]) && P2StateType != L
triggerAll = (EnemyNear, const(size.head.pos.y) <= -40) || (EnemyNear, StateType = A)
trigger1 = (ctrl || (StateNo = [100,101])) && Random < (25 * (ailevel ** 2 / 64.0))
trigger2 = (StateNo = [200,499]) && !AnimTime && ctrl
trigger2 = MoveHit && (EnemyNear, GetHitVar(HitTime) >= 2) && Random < (250 * (ailevel ** 2 / 64.0))


[State -1, Stand Medium Kick]
type = ChangeState
value = 240
triggerall = ailevel && roundstate = 2
triggerall = 1
triggerall = 1
triggerall = p2bodydist y + 7*enemynear,vel y >= -93
triggerall = p2movetype != H || p2stateno = [120,159]
triggerall = !inguarddist && !helper(9999),inguarddist && p2statetype != L
triggerall = random <= 22*ailevel|| p2statetype = A && random <= 44*ailevel
triggerall = p2dist x >= 0 && p2bodydist x <= 39+7*(vel x+enemynear,vel x)
triggerall = !numhelper(9999) || helper(9999),var(16) <= -74
triggerall = 1
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 230 && movecontact


[State -1, Stand Medium Kick]
type = ChangeState
value = 240
triggerall = ailevel && roundstate = 2
triggerAll = ailevel && NumEnemy
triggerAll = RoundState = 2 && StateType != A
triggerAll = !var(16) && (var(15) < 1 || var(20))
triggerall = p2bodydist y + 7*enemynear,vel y >= -93
triggerall = p2movetype != H || p2stateno = [120,159]
triggerall = !inguarddist && !helper(9999),inguarddist && p2statetype != L
triggerall = random <= 22*ailevel|| p2statetype = A && random <= 44*ailevel
triggerall = p2dist x >= 0 && p2bodydist x <= 39+7*(vel x+enemynear,vel x)
triggerall = !numhelper(9999) || helper(9999),var(16) <= -74
triggerAll = (P2BodyDist x = [0,60]) && (P2Dist y = [-115,0]) && P2StateType != L
triggerAll = (EnemyNear, const(size.head.pos.y) <= -40) || (EnemyNear, StateType = A)
trigger1 = (ctrl || (StateNo = [100,101])) && Random < (25 * (ailevel ** 2 / 64.0))
trigger2 = (StateNo = [200,499]) && !AnimTime && ctrl
trigger2 = MoveHit && (EnemyNear, GetHitVar(HitTime) >= 3) && Random < (250 * (ailevel ** 2 / 64.0))


[State -1, Standing Strong Kick]
type = ChangeState
value = 250
triggerall = ailevel && roundstate = 2
triggerall = 1
triggerall = 1
triggerall = p2bodydist y + 7*enemynear,vel y >= -86
triggerall = p2movetype != H || p2stateno = [120,159]
triggerall = !inguarddist && !helper(9999),inguarddist && p2statetype != L
triggerall = random <= 19*ailevel|| p2statetype = A && random <= 39*ailevel
triggerall = p2dist x >= 0 && p2bodydist x <= 48+7*(vel x+enemynear,vel x)
triggerall = !numhelper(9999) || helper(9999),var(16) <= -70
triggerall = 1
triggerall = statetype != A
trigger1= ctrl
trigger2 = stateno = 200 && movecontact
trigger3 = stateno = 210 && movecontact
trigger4 = stateno = 220 && movecontact
trigger5 = stateno = 240 && movecontact


[State -1, Standing Strong Kick]
type = ChangeState
value = 250
triggerall = ailevel && roundstate = 2
triggerAll = ailevel && NumEnemy
triggerAll = RoundState = 2 && StateType != A
triggerAll = !var(16) && (var(15) < 1 || var(20))
triggerall = p2bodydist y + 7*enemynear,vel y >= -86
triggerall = p2movetype != H || p2stateno = [120,159]
triggerall = !inguarddist && !helper(9999),inguarddist && p2statetype != L
triggerall = random <= 19*ailevel|| p2statetype = A && random <= 39*ailevel
triggerall = p2dist x >= 0 && p2bodydist x <= 48+7*(vel x+enemynear,vel x)
triggerall = !numhelper(9999) || helper(9999),var(16) <= -70
triggerAll = (P2BodyDist x = [0,80]) && (P2Dist y = [-120,0]) && P2StateType != L
triggerAll = (EnemyNear, const(size.head.pos.y) <= -40) || (EnemyNear, StateType = A)
trigger1 = (ctrl || (StateNo = [100,101])) && Random < (25 * (ailevel ** 2 / 64.0))
trigger2 = (StateNo = [200,499]) && !AnimTime && ctrl
trigger2 = MoveHit && (EnemyNear, GetHitVar(HitTime) >= 4) && Random < (250 * (ailevel ** 2 / 64.0))



[State -1, Crouching Light Punch]
type = ChangeState
value = 400
triggerall = ailevel && roundstate = 2
triggerall = 1
triggerall = p2bodydist y + 3*enemynear,vel y >= -60
triggerall = p2movetype != H || p2stateno = [120,159]
triggerall = !inguarddist && !helper(9999),inguarddist && p2statetype != L
triggerall = random <= 52*ailevel|| p2statetype = A && random <= 75*ailevel
triggerall = p2dist x >= 0 && p2bodydist x <= 50+3*(vel x+enemynear,vel x)
triggerall = !numhelper(9999) || helper(9999),var(16) <= -51
triggerAll = 1 && 1
triggerAll = StateType != A
trigger1 = ctrl


[State -1, Crouching Light Punch]
type = ChangeState
value = 400
triggerall = ailevel && roundstate = 2
triggerAll = ailevel && NumEnemy
triggerAll = RoundState = 2 && StateType != A
triggerAll = !var(16) && (var(15) < 1 || var(20))
triggerall = p2bodydist y + 3*enemynear,vel y >= -60
triggerall = p2movetype != H || p2stateno = [120,159]
triggerall = !inguarddist && !helper(9999),inguarddist && p2statetype != L
triggerall = random <= 52*ailevel|| p2statetype = A && random <= 75*ailevel
triggerall = p2dist x >= 0 && p2bodydist x <= 50+3*(vel x+enemynear,vel x)
triggerall = !numhelper(9999) || helper(9999),var(16) <= -51
triggerAll = (P2BodyDist x = [0,61]) && (P2Dist y = [-54,0]) && P2StateType != A && P2StateType != L
triggerAll = (EnemyNear, const(size.head.pos.y) <= -40) || (EnemyNear, StateType = A)
trigger1 = (ctrl || (StateNo = [100,101])) && Random < (25 * (ailevel ** 2 / 64.0))
trigger2 = (StateNo = [200,499]) && !AnimTime && ctrl
trigger2 = MoveHit && (EnemyNear, GetHitVar(HitTime) >= 2) && Random < (250 * (ailevel ** 2 / 64.0))


[State -1, Crouching Medium Punch]
type = ChangeState
value = 410
triggerall = ailevel && roundstate = 2
triggerall = 1
triggerall = p2bodydist y + 4*enemynear,vel y >= -57
triggerall = p2movetype != H || p2stateno = [120,159]
triggerall = !inguarddist && !helper(9999),inguarddist && p2statetype != L
triggerall = random <= 28*ailevel|| p2statetype = A && random <= 56*ailevel
triggerall = p2dist x >= 0 && p2bodydist x <= 53+4*(vel x+enemynear,vel x)
triggerall = !numhelper(9999) || helper(9999),var(16) <= -49
triggerAll = 1 && 1
triggerAll = StateType != A
trigger1 = ctrl
trigger2 = stateno = 400 && movecontact


[State -1, Crouching Medium Punch]
type = ChangeState
value = 410
triggerall = ailevel && roundstate = 2
triggerAll = ailevel && NumEnemy
triggerAll = RoundState = 2 && StateType != A
triggerAll = !var(16) && (var(15) < 1 || var(20))
triggerall = p2bodydist y + 4*enemynear,vel y >= -57
triggerall = p2movetype != H || p2stateno = [120,159]
triggerall = !inguarddist && !helper(9999),inguarddist && p2statetype != L
triggerall = random <= 28*ailevel|| p2statetype = A && random <= 56*ailevel
triggerall = p2dist x >= 0 && p2bodydist x <= 53+4*(vel x+enemynear,vel x)
triggerall = !numhelper(9999) || helper(9999),var(16) <= -49
triggerAll = (P2BodyDist x = [0,70]) && (P2Dist y = [-52,0]) && P2StateType != L
triggerAll = (EnemyNear, const(size.head.pos.y) <= -40) || (EnemyNear, StateType = A)
trigger1 = (ctrl || (StateNo = [100,101])) && Random < (25 * (ailevel ** 2 / 64.0))
trigger2 = (StateNo = [200,499]) && !AnimTime && ctrl
trigger2 = MoveHit && (EnemyNear, GetHitVar(HitTime) >= 3) && Random < (250 * (ailevel ** 2 / 64.0))


[State -1, Crouching Strong Punch/Launcher]
type = ChangeState
value = 420
triggerall = ailevel && roundstate = 2
triggerall = 1
triggerall = p2bodydist y + 7*enemynear,vel y >= -119
triggerall = p2movetype != H || p2stateno = [120,159]
triggerall = !inguarddist && !helper(9999),inguarddist && p2statetype != L
triggerall = random <= 18*ailevel
triggerall = p2dist x >= 0 && p2bodydist x <= 37+7*(vel x+enemynear,vel x)
triggerall = !numhelper(9999) || helper(9999),var(16) <= -41
triggerAll = 1 && 1
triggerAll = StateType != A
trigger1 = ctrl || (StateNo = [100,101])
trigger2  = stateno = 200 && movecontact
trigger3  = stateno = 210 && movecontact
trigger4  = stateno = 220 && movecontact
trigger5  = stateno = 225 && movecontact
trigger6  = stateno = 230 && movecontact
trigger7  = stateno = 240 && movecontact
trigger8  = stateno = 250 && movecontact
trigger9  = stateno = 255 && movecontact
trigger10 = stateno = 400 && movecontact
trigger11 = stateno = 410 && movecontact
trigger12 = stateno = 430 && movecontact
trigger13 = stateno = 440 && movecontact
trigger14 = stateno = 450 && movecontact


[State -1, Crouching Strong Punch]
type = ChangeState
value = 420
triggerall = ailevel && roundstate = 2
triggerAll = ailevel && NumEnemy
triggerAll = RoundState = 2 && Statetype != A
triggerAll = !var(16) && (var(15) < 1 || var(20))
triggerall = p2bodydist y + 7*enemynear,vel y >= -119
triggerall = p2movetype != H || p2stateno = [120,159]
triggerall = !inguarddist && !helper(9999),inguarddist && p2statetype != L
triggerall = random <= 18*ailevel
triggerall = p2dist x >= 0 && p2bodydist x <= 37+7*(vel x+enemynear,vel x)
triggerall = !numhelper(9999) || helper(9999),var(16) <= -41
triggerAll = (P2BodyDist x = [0,50]) && (P2Dist y = [-132,0]) && P2StateType != L
triggerAll = (EnemyNear, const(size.head.pos.y) <= -40) || (EnemyNear, StateType = A)
trigger1 = (ctrl || (StateNo = [100,101])) && Random < (25 * (ailevel ** 2 / 64.0))
trigger2 = (StateNo = [200,499]) && !AnimTime && ctrl
trigger2 = MoveHit && (EnemyNear, GetHitVar(HitTime) >= 4) && Random < (250 * (ailevel ** 2 / 64.0))


[State -1, Crouching Light Kick]
type = ChangeState
value = 430
triggerall = ailevel && roundstate = 2
triggerall = 1
triggerall = p2bodydist y + 3*enemynear,vel y >= -16
triggerall = p2movetype != H || p2stateno = [120,159]
triggerall = !inguarddist && !helper(9999),inguarddist && p2statetype != L
triggerall = random <= 52*ailevel|| p2statetype = A && random <= 75*ailevel
triggerall = p2dist x >= 0 && p2bodydist x <= 64+3*(vel x+enemynear,vel x)
triggerAll = 1 && 1
triggerAll = StateType != A
trigger1 = ctrl
trigger2 = stateno = 400 && movecontact
trigger3 = stateno = 410 && movecontact
trigger4 = stateno = 420 && movecontact


[State -1, Crouching Light Kick]
type = ChangeState
value = 430
triggerall = ailevel && roundstate = 2
triggerAll = ailevel && NumEnemy
triggerAll = RoundState = 2 && StateType != A
triggerall = p2bodydist y + 3*enemynear,vel y >= -16
triggerall = p2movetype != H || p2stateno = [120,159]
triggerall = !inguarddist && !helper(9999),inguarddist && p2statetype != L
triggerall = random <= 52*ailevel|| p2statetype = A && random <= 75*ailevel
triggerall = p2dist x >= 0 && p2bodydist x <= 64+3*(vel x+enemynear,vel x)
triggerAll = !var(16) && (var(15) < 1 || var(20))
triggerAll = (P2BodyDist x = [0,90]) && (P2Dist y = [-27,0]) && P2StateType != A && P2StateType != L
trigger1 = (ctrl || (StateNo = [100, 101])) && Random < (25 * (ailevel ** 2 / 64.0))
trigger2 = (StateNo = [200, 499]) && !AnimTime && ctrl
trigger2 = MoveHit && (EnemyNear, GetHitVar(HitTime) >= 3) && Random < (250 * (ailevel ** 2 / 64.0))


[State -1, Crouching Medium Kick]
type = ChangeState
value = 440
triggerall = ailevel && roundstate = 2
triggerall = 1
triggerall = p2bodydist y + 5*enemynear,vel y >= -20
triggerall = p2movetype != H || p2stateno = [120,159]
triggerall = !inguarddist && !helper(9999),inguarddist && p2statetype != L
triggerall = random <= 26*ailevel|| p2statetype = A && random <= 52*ailevel
triggerall = p2dist x >= 0 && p2bodydist x <= 53+5*(vel x+enemynear,vel x)
triggerAll = 1 && 1
triggerAll = StateType != A
trigger1 = ctrl
trigger2 = stateno = 400 && movecontact
trigger3 = stateno = 410 && movecontact
trigger4 = stateno = 420 && movecontact
trigger5 = stateno = 430 && movecontact


[State -1, Crouching Medium Kick]
type = ChangeState
value = 440
triggerall = ailevel && roundstate = 2
triggerAll = ailevel && NumEnemy
triggerAll = RoundState = 2 && StateType != A
triggerall = p2bodydist y + 5*enemynear,vel y >= -20
triggerall = p2movetype != H || p2stateno = [120,159]
triggerall = !inguarddist && !helper(9999),inguarddist && p2statetype != L
triggerall = random <= 26*ailevel|| p2statetype = A && random <= 52*ailevel
triggerall = p2dist x >= 0 && p2bodydist x <= 53+5*(vel x+enemynear,vel x)
triggerAll = !var(16) && (var(15) < 1 || var(20))
triggerAll = (P2BodyDist x = [0,111]) && (P2Dist y = [-33,0]) && P2StateType != A && P2StateType != L
trigger1 = (ctrl || (StateNo = [100,101])) && Random < (25 * (ailevel ** 2 / 64.0))
trigger2 = (StateNo = [200,499]) && !AnimTime && ctrl
trigger2 = MoveHit && (EnemyNear, GetHitVar(HitTime) >= 3) && Random < (250 * (ailevel ** 2 / 64.0))


[State -1, Crouching Strong Kick]
type = ChangeState
value = 450
triggerall = ailevel && roundstate = 2
triggerall = 1
triggerall = p2bodydist y + 6*enemynear,vel y >= -29
triggerall = p2movetype != H || p2stateno = [120,159]
triggerall = !inguarddist && !helper(9999),inguarddist && p2statetype != L
triggerall = random <= 20*ailevel|| p2statetype = A && random <= 41*ailevel
triggerall = p2dist x >= 0 && p2bodydist x <= 58+6*(vel x+enemynear,vel x)
triggerAll = 1 && 1
triggerAll = StateType != A
trigger1 = ctrl
trigger2 = stateno = 400 && movecontact
trigger3 = stateno = 410 && movecontact
trigger4 = stateno = 430 && movecontact
trigger5 = stateno = 440 && movecontact


[State -1, Crouching Strong Kick]
type = ChangeState
value = 450
triggerall = ailevel && roundstate = 2
triggerAll = ailevel && NumEnemy
triggerAll = RoundState = 2 && StateType != A
triggerAll = !var(16) && (var(15) < 1 || var(20))
triggerall = p2bodydist y + 6*enemynear,vel y >= -29
triggerall = p2movetype != H || p2stateno = [120,159]
triggerall = !inguarddist && !helper(9999),inguarddist && p2statetype != L
triggerall = random <= 20*ailevel|| p2statetype = A && random <= 41*ailevel
triggerall = p2dist x >= 0 && p2bodydist x <= 58+6*(vel x+enemynear,vel x)
triggerAll = (P2BodyDist x = [0,97]) && (P2Dist y = [-33,0]) && P2StateType != A && P2StateType != L
triggerAll = (P2Statetype != A || (P2Statetype != A && P2MoveType = H))
trigger1 = (ctrl || (StateNo = [100,101])) && Random < (25 * (ailevel ** 2 / 64.0))
trigger2 = (StateNo = [200,499]) && !AnimTime && ctrl
trigger2 = MoveHit && (EnemyNear, GetHitVar(HitTime) >= 6) && Random < (250 * (ailevel ** 2 / 64.0))



[State -1, AI Standing Strong Kick]
type = ChangeState
value = 250
triggerall = ailevel > 0 && p2statetype != L
trigger1 = stateno = 210 || stateno = 240 || stateno = 410 || stateno = 420 || stateno = 400 || stateno = 430
trigger1 = p2bodydist x <= 55
trigger1 = movehit
trigger1 = random < 700
trigger2 = p2bodydist x <=55
trigger2 = p2bodydist y = [-70,5]
trigger2 = statetype != A
trigger2 = ctrl
trigger2 = random < 30

[State -1,AI Crouch Weak Kick]
type = ChangeState
value = 430
triggerall = ailevel > 0
triggerall = p2statetype != A
trigger1 = p2bodydist x <= 40
trigger1 = statetype != A
trigger1 = ctrl
trigger1 = random < 100
trigger2 = moveguarded && stateno = 230
trigger2 = random < 500

[State -1, AI Crouch Light Punch]
type = ChangeState
value = 400
triggerall = ailevel > 0;
triggerall = p2statetype != A && p2statetype != L
trigger1 = p2bodydist x <= 40
trigger1 = p2bodydist y = 0
trigger1 = statetype != A
trigger1 = ctrl
trigger1 = random < 200 
trigger1 = pos y = 0

[State -1, AI Stand Light Kick]
type = ChangeState
value = 230
triggerall = ailevel > 0
triggerall = p2statetype != L && p2statetype != C
trigger1 = p2bodydist x <= 40
trigger1 = p2bodydist y = [-5,5]
trigger1 = statetype != A
trigger1 = ctrl
trigger1 = p2statetype = S
trigger1 = random < 300


[State -1,AI Crouch Medium Kick]
type = ChangeState
value = 440
triggerall = ailevel > 0 && p2statetype != A
trigger1 = stateno = 430 || stateno = 400
trigger1 = movehit
trigger1 = random < 700
trigger2 = stateno = 200
trigger2 = movehit && random <=400 && p2statetype != A
trigger3 = P2statetype = S
trigger3 = p2bodydist x <= 40
trigger3 = p2bodydist y = [-5,5]
trigger3 = statetype != A
trigger3 = ctrl
trigger4 = stateno = 230 || stateno = 200
trigger4 = movehit
trigger4 = random < 500
trigger4 = p2bodydist y = [-2,2]

[State -1,AI Crouch Strong Kick]
type = ChangeState
value = 450
triggerall = ailevel > 0
triggerall = p2bodydist x = [-2,80]
triggerall = P2MoveType != A
trigger1 = stateno = 440 || stateno = 410
trigger1 = movehit
trigger1 = random < 70
trigger2 = stateno = 405
trigger2 = movehit
trigger2 = random < 300


[State -1,AI Crouch Medium Punch]
type = ChangeState
value = 410
triggerall = ailevel > 0
triggerall = p2bodydist x <= 50
triggerall = p2statetype != A && p2statetype != L 
trigger1 = stateno = 400
trigger1 = movehit
trigger1 = random < 500

[State -1,AI Crouch Strong Punch]
type = ChangeState
value = 420
triggerall = ailevel > 0 && p2statetype != A
trigger1 = p2bodydist x <= 60
trigger1 = stateno = 440
trigger1 = movehit
trigger1 = random < 100 
trigger2 = stateno = 410
trigger2 = movehit
trigger2 = random < 100
trigger3 = stateno = 210 || stateno = 240 || stateno = 211 || stateno = 241
trigger3 = movehit
trigger3 = random < 100 

[State -1, AI Stand Light Punch]
type = ChangeState
value = 200
triggerall = ailevel > 0
triggerall = p2statetype = A
trigger1 = p2bodydist x <=55
trigger1 = p2bodydist y = [-70,5]
trigger1 = statetype != A
trigger1 = ctrl
trigger1 = random < 500

[State -1,AI Stand Medium Punch]
type = ChangeState
value = 210
triggerall = ailevel > 0 && p2statetype != C && p2statetype != L
trigger1 = stateno = 200 || stateno = 400
trigger1 = movehit

[State -1,AI Stand Strong Punch]
type = ChangeState
value = 220
triggerall = ailevel > 0 && p2statetype != C && p2statetype != L
trigger1 = stateno = 210 || stateno = 240 || stateno = 211 || stateno = 241
trigger1 = movehit
trigger1 = random < 500
trigger1 = p2bodydist x <= 40


[State -1,AI Stand Medium Kick]
type = ChangeState
value = 240
triggerall = ailevel > 0&& p2statetype != C && p2statetype != L
trigger1 = stateno = 230 || stateno = 200
trigger1 = movehit
trigger1 = random < 500
trigger2 = stateno = 400 || stateno = 430
trigger2 = movehit
trigger2 = random < 500



[State 0]
type = ChangeState
triggerall = ailevel != 0 && roundstate =2
triggerall = Ctrl
triggerall = statetype = A   
triggerall = p2bodydist X <= 1
triggerall = p2dist y = [-30,0]  
trigger1 = AIlevel > 1 
trigger1 = random <= 50 
trigger2 = AIlevel > 3
trigger2 = random <= 300 
trigger3 = AIlevel > 6 
trigger3 = random <= 500  
trigger4 = AIlevel > 8                 
trigger4 = random <= 900                                                           
value = 600 

[State 0]
type = ChangeState
triggerall = (roundstate = 2) && (ailevel != 0) 
triggerall = AILevel >= 5
triggerall = statetype = A
trigger1 = stateno = 600 || stateno = 630 
trigger1 = movecontact
trigger1 = random <= 200
value = 610


[State 0]
type = ChangeState
triggerall = ailevel != 0 && roundstate =2
triggerall = Ctrl
triggerall = statetype = A   
triggerall = p2bodydist X <= 100
triggerall = p2dist y = [-30,0]  
trigger1 = AIlevel > 1 
trigger1 = random <= 50 
trigger2 = AIlevel > 3
trigger2 = random <= 300 
trigger3 = AIlevel > 6 
trigger3 = random <= 500  
trigger4 = AIlevel > 8                 
trigger4 = random <= 900                                                           
value = 620 

[State 0]
type = ChangeState
triggerall = (roundstate = 2) && (ailevel != 0) 
triggerall = AILevel >= 5
triggerall = statetype = A
trigger1 = stateno = 610 || stateno = 640 
trigger1 = movecontact
trigger1 = random <= 200
value = 620

[State 0]
type = ChangeState
triggerall = ailevel != 0 && roundstate =2
triggerall = Ctrl
triggerall = statetype = A   
triggerall = p2bodydist X <= 100
triggerall = p2dist y = [-30,0]  
trigger1 = AIlevel > 1 
trigger1 = random <= 50 
trigger2 = AIlevel > 3
trigger2 = random <= 300 
trigger3 = AIlevel > 6 
trigger3 = random <= 500  
trigger4 = AIlevel > 8                 
trigger4 = random <= 900                                                           
value = 640 

[State 0]
type = ChangeState
triggerall = (roundstate = 2) && (ailevel != 0) 
triggerall = AILevel >= 5
triggerall = statetype = A
trigger1 = stateno = 600 || stateno = 630 
trigger1 = movecontact
trigger1 = random <= 200
value = 640


[State -1,AI Jump Light Punch]
type = ChangeState
value = 600
triggerall = roundstate = 2 && ailevel
triggerall = P2statetype = A
Triggerall = AILevel >=4
trigger1 = p2bodydist x <= 45
trigger1 = statetype = A && ctrl
trigger2 = (stateno = [60,65])
trigger2 = time > 4


[State -1,AI Jump Medium Punch]
type = ChangeState
value = 610
triggerall = roundstate = 2 && ailevel
triggerall = P2statetype = A
triggerall = p2bodydist x <= 50
trigger1 = statetype = A && ctrl
trigger2 = stateno = 630 && movecontact


[State -1,AI Jump Strong Punch]
type = ChangeState
value = 620
triggerall = roundstate = 2 && ailevel
Triggerall = AILevel >=4
triggerall = random < AILevel* 100
triggerall = p2bodydist x <= 60
triggerall = P2statetype = A
trigger1 = statetype = A && ctrl
trigger2 = stateno = 640 && movecontact


[State -1,AI Jump Light Kick]
type = ChangeState
value = 630
triggerall = roundstate = 2 && ailevel
triggerall = P2statetype = A
triggerall = p2bodydist x <= 50
trigger1 = statetype = A && ctrl
trigger2 = stateno = 600 && movecontact


[State -1,AI Jump Medium Kick]
type = ChangeState
value = 640
triggerall = roundstate = 2 && ailevel
triggerall = P2statetype = A
triggerall = p2bodydist x <= 50
trigger1 = statetype = A && ctrl
trigger2 = stateno = 610 && movecontact



[State -1,AI Jump Strong Kick]
type = ChangeState
value = 650
triggerall = roundstate = 2 && ailevel
triggerall = P2statetype = A
triggerall = p2bodydist x <= 60
Triggerall = AILevel >=4
triggerall = random < AILevel* 100
trigger1 = statetype = A && ctrl
trigger2 = stateno = 640 && movecontact



;---------------------------------------------------------------------------
[State -1, Fall Recovery]
type = changestate
value = 5210
triggerall = ailevel
triggerall= numenemy
triggerall= roundstate = 2 && alive
triggerall= stateno = 5050 && canrecover
triggerall = vel y > 0 && pos y < -20
trigger1 = random <= 999

[State -1, Fall Recovery]
type = changestate
value = 5200
triggerall = ailevel
triggerall= numenemy
triggerall= roundstate = 2 && alive
triggerall= stateno = 5050 && gethitvar(fall.recover)
trigger1 = vel y > 0 && pos y >= -5

;-------------------------------------------------------------------

[State -1, AI Helper Check]
type = ChangeState
trigger1 = IsHelper(9741)
value = 9741

[State -1, AI Helper Check 2]
type = ChangeState
trigger1 = IsHelper(9742)
value = 9742

;===========================================================================
;---------------------------------------------------------------------------
[State -1, Ge Shiki Kake Hou Rin]
type = ChangeState
value = 2000
triggerall = Power >= 1000
triggerall = ailevel && NumEnemy && random = [0,15]
triggerall = statetype = S
trigger1 = ctrl
trigger2 = stateno = 200
trigger3 = stateno = 210
trigger4 = stateno = 220
trigger5 = stateno = 230
trigger6 = stateno = 240
trigger7 = stateno = 250
trigger8 = stateno = 400
trigger9 = stateno = 410
trigger10 = stateno = 420
trigger11 = stateno = 430
trigger12 = stateno = 440
trigger13 = stateno = 450

[State -1, Burning Shingo]
type = ChangeState
value = 2100
triggerall = Power >= 1000
triggerall = ailevel && NumEnemy && random = [0,15]
triggerall = statetype = S
trigger1 = ctrl
trigger2 = stateno = 200
trigger3 = stateno = 210
trigger4 = stateno = 220
trigger5 = stateno = 230
trigger6 = stateno = 240
trigger7 = stateno = 250
trigger8 = stateno = 400
trigger9 = stateno = 410
trigger10 = stateno = 420
trigger11 = stateno = 430
trigger12 = stateno = 440
trigger13 = stateno = 450

[State -1, Burning Shingo]
type = ChangeState
value = 2200
triggerall = Power >= 3000
triggerall = ailevel && NumEnemy && random = [0,15]
triggerall = statetype = S
trigger1 = ctrl
trigger2 = stateno = 200
trigger3 = stateno = 210
trigger4 = stateno = 220
trigger5 = stateno = 230
trigger6 = stateno = 240
trigger7 = stateno = 250
trigger8 = stateno = 400
trigger9 = stateno = 410
trigger10 = stateno = 420
trigger11 = stateno = 430
trigger12 = stateno = 440
trigger13 = stateno = 450
;===========================================================================
;---------------------------------------------------------------------------
[State -1, Shiki Ara Kami Mikansei]
type = ChangeState
value = 1000
triggerall = ailevel && NumEnemy && random = [7,8]
triggerall = statetype = S
trigger1 = ctrl
trigger2 = stateno = 200
trigger3 = stateno = 210
trigger4 = stateno = 220
trigger5 = stateno = 230
trigger6 = stateno = 240
trigger7 = stateno = 250
trigger8 = stateno = 400
trigger9 = stateno = 410
trigger10 = stateno = 420
trigger11 = stateno = 430
trigger12 = stateno = 440
trigger13 = stateno = 450

[State -1, Medium Shiki Ara Kami Mikansei]
type = ChangeState
value = 1010
triggerall = ailevel && NumEnemy && random = [7,8]
triggerall = statetype = S
trigger1 = ctrl
trigger2 = stateno = 200
trigger3 = stateno = 210
trigger4 = stateno = 220
trigger5 = stateno = 230
trigger6 = stateno = 240
trigger7 = stateno = 250
trigger8 = stateno = 400
trigger9 = stateno = 410
trigger10 = stateno = 420
trigger11 = stateno = 430
trigger12 = stateno = 440
trigger13 = stateno = 450

[State -1, Heavy Shiki Doku Kami Mikansei]
type = ChangeState
value = 1020
triggerall = ailevel && NumEnemy && random = [7,8]
triggerall = statetype = S
trigger1 = ctrl
trigger2 = stateno = 200
trigger3 = stateno = 210
trigger4 = stateno = 220
trigger5 = stateno = 230
trigger6 = stateno = 240
trigger7 = stateno = 250
trigger8 = stateno = 400
trigger9 = stateno = 410
trigger10 = stateno = 420
trigger11 = stateno = 430
trigger12 = stateno = 440
trigger13 = stateno = 450

[State -1, Light Shingo Kick]
type = ChangeState
value = 1030
triggerall = ailevel && NumEnemy && random = [12,16]
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200
trigger3 = stateno = 210
trigger4 = stateno = 220
trigger5 = stateno = 230
trigger6 = stateno = 240
trigger7 = stateno = 250
trigger8 = stateno = 400
trigger9 = stateno = 410
trigger10 = stateno = 420
trigger11 = stateno = 430
trigger12 = stateno = 440
trigger13 = stateno = 450

[State -1, Medium Shingo Kick]
type = ChangeState
value = 1033
triggerall = ailevel && NumEnemy && random = [12,16]
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200
trigger3 = stateno = 210
trigger4 = stateno = 220
trigger5 = stateno = 230
trigger6 = stateno = 240
trigger7 = stateno = 250
trigger8 = stateno = 400
trigger9 = stateno = 410
trigger10 = stateno = 420
trigger11 = stateno = 430
trigger12 = stateno = 440
trigger13 = stateno = 450

[State -1, Heavy Shingo Kick]
type = ChangeState
value = 1036
triggerall = ailevel && NumEnemy && random = [12,16]
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200
trigger3 = stateno = 210
trigger4 = stateno = 220
trigger5 = stateno = 230
trigger6 = stateno = 240
trigger7 = stateno = 250
trigger8 = stateno = 400
trigger9 = stateno = 410
trigger10 = stateno = 420
trigger11 = stateno = 430
trigger12 = stateno = 440
trigger13 = stateno = 450

[State -1,  Shingo Kinsei Ore Shiki Nie Togi]
type = ChangeState
value = 1040
triggerall = ailevel && NumEnemy && random = [5,19]
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200
trigger3 = stateno = 210
trigger4 = stateno = 220
trigger5 = stateno = 230
trigger6 = stateno = 240
trigger7 = stateno = 250
trigger8 = stateno = 400
trigger9 = stateno = 410
trigger10 = stateno = 420
trigger11 = stateno = 430
trigger12 = stateno = 440
trigger13 = stateno = 450

[State -1, Shingo Kinsei Ore Shiki Nie Togi V2]
type = ChangeState
value = 1044
triggerall = ailevel && NumEnemy && random = [5,29]
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200
trigger3 = stateno = 210
trigger4 = stateno = 220
trigger5 = stateno = 230
trigger6 = stateno = 240
trigger7 = stateno = 250
trigger8 = stateno = 400
trigger9 = stateno = 410
trigger10 = stateno = 420
trigger11 = stateno = 430
trigger12 = stateno = 440
trigger13 = stateno = 450

[State -1, Light Shiki Oni Yaki Mikansei]
type = ChangeState
value = 1050
triggerall = ailevel && NumEnemy && random = [5,13]
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200
trigger3 = stateno = 210
trigger4 = stateno = 220
trigger5 = stateno = 230
trigger6 = stateno = 240
trigger7 = stateno = 250
trigger8 = stateno = 400
trigger9 = stateno = 410
trigger10 = stateno = 420
trigger11 = stateno = 430
trigger12 = stateno = 440
trigger13 = stateno = 450

[State -1, Medium Shiki Oni Yaki Mikansei]
type = ChangeState
value = 1053
triggerall = ailevel && NumEnemy && random = [5,15]
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200
trigger3 = stateno = 210
trigger4 = stateno = 220
trigger5 = stateno = 230
trigger6 = stateno = 240
trigger7 = stateno = 250
trigger8 = stateno = 400
trigger9 = stateno = 410
trigger10 = stateno = 420
trigger11 = stateno = 430
trigger12 = stateno = 440
trigger13 = stateno = 450

[State -1, Heavy Shiki Oni Yaki Mikansei]
type = ChangeState
value = 1056
triggerall = ailevel && NumEnemy && random = [12,14]
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200
trigger3 = stateno = 210
trigger4 = stateno = 220
trigger5 = stateno = 230
trigger6 = stateno = 240
trigger7 = stateno = 250
trigger8 = stateno = 400
trigger9 = stateno = 410
trigger10 = stateno = 420
trigger11 = stateno = 430
trigger12 = stateno = 440
trigger13 = stateno = 450

[State -1, Light Shiki Oboro Guruma Mikansei]
type = ChangeState
value = 1060
triggerall = ailevel && NumEnemy && random = [4,15]
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200
trigger3 = stateno = 210
trigger4 = stateno = 220
trigger5 = stateno = 230
trigger6 = stateno = 240
trigger7 = stateno = 250
trigger8 = stateno = 400
trigger9 = stateno = 410
trigger10 = stateno = 420
trigger11 = stateno = 430
trigger12 = stateno = 440
trigger13 = stateno = 450

[State -1, Medium Shiki Oboro Guruma Mikansei]
type = ChangeState
value = 1063
triggerall = ailevel && NumEnemy && random = [3,15]
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200
trigger3 = stateno = 210
trigger4 = stateno = 220
trigger5 = stateno = 230
trigger6 = stateno = 240
trigger7 = stateno = 250
trigger8 = stateno = 400
trigger9 = stateno = 410
trigger10 = stateno = 420
trigger11 = stateno = 430
trigger12 = stateno = 440
trigger13 = stateno = 450

[State -1, Heavy Shiki Oboro Guruma Mikansei]
type = ChangeState
value = 1068
triggerall = ailevel && NumEnemy && random = [15,16]
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200
trigger3 = stateno = 210
trigger4 = stateno = 220
trigger5 = stateno = 230
trigger6 = stateno = 240
trigger7 = stateno = 250
trigger8 = stateno = 400
trigger9 = stateno = 410
trigger10 = stateno = 420
trigger11 = stateno = 430
trigger12 = stateno = 440
trigger13 = stateno = 450

[State -1, Hiji Otoshi]
type = ChangeState
value = 1080
triggerall = ailevel && NumEnemy && random = [17,25]
triggerall = statetype = S
trigger1 = ctrl
trigger2 = stateno = 200
trigger3 = stateno = 210
trigger4 = stateno = 220
trigger5 = stateno = 230
trigger6 = stateno = 240
trigger7 = stateno = 250
trigger8 = stateno = 400
trigger9 = stateno = 410
trigger10 = stateno = 420
trigger11 = stateno = 430
trigger12 = stateno = 440
trigger13 = stateno = 450
;---------------------------------------------------------------------------
;-------------------------------------------------------------------------------------------
;-------------------------------------------------------------------------------------------
;==<STANDING NORMALS>==
;===========================================================================
;This is not a move, but it sets up var(1) to be 1 if conditions are right
;for a combo into a special move (used below).
;Since a lot of special moves rely on the same conditions, this reduces
;redundant logic.
[State -1, Combo condition Reset]
type = VarSet
trigger1 = 1
var(9) = 0

[State -1, Combo condition Check]
type = VarSet
trigger1 = statetype != A
trigger1 = ctrl
trigger2 = (stateno = [200,299]) || (stateno = [400,499])
trigger2 = stateno != 450 
trigger2 = stateno != 252 && stateno != [201,203];Except for sweep kick
trigger2 = movecontact
var(9) = 1

[State -1, Combo condition Reset]
type = VarSet
trigger1 = 1
var(6) = 0

[State -1, Combo condition Check]
type = VarSet
trigger1 = statetype = A
trigger1 = ctrl
trigger2 = (stateno = [600,619]) || (stateno = [630,699])
trigger2 = stateno != 620 ;Except for sweep kick
trigger2 = movecontact
var(6) = 1
;===========================================================================
;---------------------------------------------------------------------------

;===========================================================================
;---------------------------------------------------------------------------
; Run Fwd
[State -1, Run Fwd]
type = ChangeState
value = 100
trigger1 = command = "FF"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
; Run Back
[State -1, Run Back]
type = ChangeState
value = 105
trigger1 = command = "BB"
trigger1 = statetype = S
trigger1 = ctrl
;---------------------------------------------------------------------------

;Taunt
[State -1, Taunt]
type = ChangeState
value = 195
triggerall = !ailevel
triggerall = command = "s"
trigger1 = statetype != A
trigger1 = ctrl

[state -1]
type = changestate
TriggerAll=RoundState=3 && stateno != 195 && prevstateno != 195
triggerall = win
Trigger1=(statetype = s) && ctrl
triggerall = ailevel
value = 195

;===========================================================================
;---------------------------------------------------------------------------
[State -1, Ge Shiki Kake Hou Rin]
type = ChangeState
value = 2000
triggerall = Power >= 1000
triggerall = command = "GeShikiKakeHouRin"
triggerall = statetype = S
trigger1 = ctrl
trigger2 = stateno = 200
trigger3 = stateno = 210
trigger4 = stateno = 220
trigger5 = stateno = 230
trigger6 = stateno = 240
trigger7 = stateno = 250
trigger8 = stateno = 400
trigger9 = stateno = 410
trigger10 = stateno = 420
trigger11 = stateno = 430
trigger12 = stateno = 440
trigger13 = stateno = 450

[State -1, Burning Shingo]
type = ChangeState
value = 2100
triggerall = Power >= 1000
triggerall = command = "BurningShingo"
triggerall = statetype = S
trigger1 = ctrl
trigger2 = stateno = 200
trigger3 = stateno = 210
trigger4 = stateno = 220
trigger5 = stateno = 230
trigger6 = stateno = 240
trigger7 = stateno = 250
trigger8 = stateno = 400
trigger9 = stateno = 410
trigger10 = stateno = 420
trigger11 = stateno = 430
trigger12 = stateno = 440
trigger13 = stateno = 450

[State -1, Burning Shingo]
type = ChangeState
value = 2200
triggerall = Power >= 3000
triggerall = command = "BurningShingoMax"
triggerall = statetype = S
trigger1 = ctrl
trigger2 = stateno = 200
trigger3 = stateno = 210
trigger4 = stateno = 220
trigger5 = stateno = 230
trigger6 = stateno = 240
trigger7 = stateno = 250
trigger8 = stateno = 400
trigger9 = stateno = 410
trigger10 = stateno = 420
trigger11 = stateno = 430
trigger12 = stateno = 440
trigger13 = stateno = 450
;===========================================================================
;---------------------------------------------------------------------------
[State -1, Shiki Ara Kami Mikansei]
type = ChangeState
value = 1000
triggerall = command = "ShikiAraKamiMikansei"
triggerall = statetype = S
trigger1 = ctrl
trigger2 = stateno = 200
trigger3 = stateno = 210
trigger4 = stateno = 220
trigger5 = stateno = 230
trigger6 = stateno = 240
trigger7 = stateno = 250
trigger8 = stateno = 400
trigger9 = stateno = 410
trigger10 = stateno = 420
trigger11 = stateno = 430
trigger12 = stateno = 440
trigger13 = stateno = 450

[State -1, Medium Shiki Ara Kami Mikansei]
type = ChangeState
value = 1010
triggerall = command = "ShikiDokuKamiMikanseii"
triggerall = statetype = S
trigger1 = ctrl
trigger2 = stateno = 200
trigger3 = stateno = 210
trigger4 = stateno = 220
trigger5 = stateno = 230
trigger6 = stateno = 240
trigger7 = stateno = 250
trigger8 = stateno = 400
trigger9 = stateno = 410
trigger10 = stateno = 420
trigger11 = stateno = 430
trigger12 = stateno = 440
trigger13 = stateno = 450

[State -1, Heavy Shiki Doku Kami Mikansei]
type = ChangeState
value = 1020
triggerall = command = "HeavyShikiDokuKamiMikansei"
triggerall = statetype = S
trigger1 = ctrl
trigger2 = stateno = 200
trigger3 = stateno = 210
trigger4 = stateno = 220
trigger5 = stateno = 230
trigger6 = stateno = 240
trigger7 = stateno = 250
trigger8 = stateno = 400
trigger9 = stateno = 410
trigger10 = stateno = 420
trigger11 = stateno = 430
trigger12 = stateno = 440
trigger13 = stateno = 450

[State -1, Light Shingo Kick]
type = ChangeState
value = 1030
triggerall = command = "LightShingoKick"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200
trigger3 = stateno = 210
trigger4 = stateno = 220
trigger5 = stateno = 230
trigger6 = stateno = 240
trigger7 = stateno = 250
trigger8 = stateno = 400
trigger9 = stateno = 410
trigger10 = stateno = 420
trigger11 = stateno = 430
trigger12 = stateno = 440
trigger13 = stateno = 450

[State -1, Medium Shingo Kick]
type = ChangeState
value = 1033
triggerall = command = "MediumShingoKick"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200
trigger3 = stateno = 210
trigger4 = stateno = 220
trigger5 = stateno = 230
trigger6 = stateno = 240
trigger7 = stateno = 250
trigger8 = stateno = 400
trigger9 = stateno = 410
trigger10 = stateno = 420
trigger11 = stateno = 430
trigger12 = stateno = 440
trigger13 = stateno = 450

[State -1, Heavy Shingo Kick]
type = ChangeState
value = 1036
triggerall = command = "HeavyShingoKick"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200
trigger3 = stateno = 210
trigger4 = stateno = 220
trigger5 = stateno = 230
trigger6 = stateno = 240
trigger7 = stateno = 250
trigger8 = stateno = 400
trigger9 = stateno = 410
trigger10 = stateno = 420
trigger11 = stateno = 430
trigger12 = stateno = 440
trigger13 = stateno = 450

[State -1,  Shingo Kinsei Ore Shiki Nie Togi]
type = ChangeState
value = 1040
triggerall = command = "ShingoKinseiOreShikiNieTogi"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200
trigger3 = stateno = 210
trigger4 = stateno = 220
trigger5 = stateno = 230
trigger6 = stateno = 240
trigger7 = stateno = 250
trigger8 = stateno = 400
trigger9 = stateno = 410
trigger10 = stateno = 420
trigger11 = stateno = 430
trigger12 = stateno = 440
trigger13 = stateno = 450

[State -1, Shingo Kinsei Ore Shiki Nie Togi V2]
type = ChangeState
value = 1044
triggerall = command = "ShingoKinseiOreShikiNieTogiV2"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200
trigger3 = stateno = 210
trigger4 = stateno = 220
trigger5 = stateno = 230
trigger6 = stateno = 240
trigger7 = stateno = 250
trigger8 = stateno = 400
trigger9 = stateno = 410
trigger10 = stateno = 420
trigger11 = stateno = 430
trigger12 = stateno = 440
trigger13 = stateno = 450

[State -1, Light Shiki Oni Yaki Mikansei]
type = ChangeState
value = 1050
triggerall = command = "LightShikiOniYakiMikansei"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200
trigger3 = stateno = 210
trigger4 = stateno = 220
trigger5 = stateno = 230
trigger6 = stateno = 240
trigger7 = stateno = 250
trigger8 = stateno = 400
trigger9 = stateno = 410
trigger10 = stateno = 420
trigger11 = stateno = 430
trigger12 = stateno = 440
trigger13 = stateno = 450

[State -1, Medium Shiki Oni Yaki Mikansei]
type = ChangeState
value = 1053
triggerall = command = "MediumShikiOniYakiMikansei"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200
trigger3 = stateno = 210
trigger4 = stateno = 220
trigger5 = stateno = 230
trigger6 = stateno = 240
trigger7 = stateno = 250
trigger8 = stateno = 400
trigger9 = stateno = 410
trigger10 = stateno = 420
trigger11 = stateno = 430
trigger12 = stateno = 440
trigger13 = stateno = 450

[State -1, Heavy Shiki Oni Yaki Mikansei]
type = ChangeState
value = 1056
triggerall = command = "HeavyShikiOniYakiMikansei"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200
trigger3 = stateno = 210
trigger4 = stateno = 220
trigger5 = stateno = 230
trigger6 = stateno = 240
trigger7 = stateno = 250
trigger8 = stateno = 400
trigger9 = stateno = 410
trigger10 = stateno = 420
trigger11 = stateno = 430
trigger12 = stateno = 440
trigger13 = stateno = 450

[State -1, Light Shiki Oboro Guruma Mikansei]
type = ChangeState
value = 1060
triggerall = command = "LightShikiOboroGurumaMikansei"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200
trigger3 = stateno = 210
trigger4 = stateno = 220
trigger5 = stateno = 230
trigger6 = stateno = 240
trigger7 = stateno = 250
trigger8 = stateno = 400
trigger9 = stateno = 410
trigger10 = stateno = 420
trigger11 = stateno = 430
trigger12 = stateno = 440
trigger13 = stateno = 450

[State -1, Medium Shiki Oboro Guruma Mikansei]
type = ChangeState
value = 1063
triggerall = command = "MediumShikiOboroGurumaMikansei"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200
trigger3 = stateno = 210
trigger4 = stateno = 220
trigger5 = stateno = 230
trigger6 = stateno = 240
trigger7 = stateno = 250
trigger8 = stateno = 400
trigger9 = stateno = 410
trigger10 = stateno = 420
trigger11 = stateno = 430
trigger12 = stateno = 440
trigger13 = stateno = 450

[State -1, Heavy Shiki Oboro Guruma Mikansei]
type = ChangeState
value = 1068
triggerall = command = "HeavyShikiOboroGurumaMikansei"
triggerall = statetype != A
trigger1 = ctrl
trigger2 = stateno = 200
trigger3 = stateno = 210
trigger4 = stateno = 220
trigger5 = stateno = 230
trigger6 = stateno = 240
trigger7 = stateno = 250
trigger8 = stateno = 400
trigger9 = stateno = 410
trigger10 = stateno = 420
trigger11 = stateno = 430
trigger12 = stateno = 440
trigger13 = stateno = 450

[State -1, Hiji Otoshi]
type = ChangeState
value = 1080
triggerall = command = "Hiji Otoshi"
triggerall = statetype = S
trigger1 = ctrl
trigger2 = stateno = 200
trigger3 = stateno = 210
trigger4 = stateno = 220
trigger5 = stateno = 230
trigger6 = stateno = 240
trigger7 = stateno = 250
trigger8 = stateno = 400
trigger9 = stateno = 410
trigger10 = stateno = 420
trigger11 = stateno = 430
trigger12 = stateno = 440
trigger13 = stateno = 450
;===========================================================================
;This is not a move, but it sets up var(1) to be 1 if conditions are right
;for a combo into a special move (used below).
;Since a lot of special moves rely on the same conditions, this reduces
;redundant logic.
[State -1, Combo condition Reset]
type = VarSet
trigger1 = 1
var(1) = 0

[State -1, Combo condition Check]
type = VarSet
trigger1 = statetype != A
trigger1 = ctrl
trigger2 = (stateno = [200,299]) || (stateno = [400,499])
trigger2 = stateno != 440 ;Except for sweep kick
trigger2 = movecontact
trigger3 = stateno = 1310 || stateno = 1330 ;From blocking
var(1) = 1



;===========================================================================
;---------------------------------------------------------------------------
;Run Fwd
[State -1, Run Fwd]
type = ChangeState
value = 100
trigger1 = command = "FF"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
;Run Back
[State -1, Run Back]
type = ChangeState
value = 105
trigger1 = command = "BB"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------------------------------------
; Stand Light Punch
[State -1, Stand Light Punch]
type = ChangeState
value = 200
triggerall = command = "x"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = stateno = 210 && movecontact = 1
trigger3 = stateno = 220 && movecontact = 1
trigger4 = stateno = 230 && movecontact = 1
trigger5 = stateno = 240 && movecontact = 1
trigger6 = stateno = 250 && movecontact = 1
trigger7 = stateno = 251 && movecontact = 1
;---------------------------------------------------------------------------
; Stand Medium Punch
[State -1, Stand Medium Punch]
type = ChangeState
value = 210
triggerall = command = "y"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact = 1
trigger3 = stateno = 220 && movecontact = 1
trigger4 = stateno = 230 && movecontact = 1
trigger5 = stateno = 240 && movecontact = 1
trigger6 = stateno = 250 && movecontact = 1
trigger7 = stateno = 251 && movecontact = 1
;---------------------------------------------------------------------------
; Stand Strong Punch
[State -1, Stand Strong Punch]
type = ChangeState
value = 220
triggerall = command = "z"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact = 1
trigger3 = stateno = 210 && movecontact = 1
trigger4 = stateno = 230 && movecontact = 1
trigger5 = stateno = 240 && movecontact = 1
trigger6 = stateno = 250 && movecontact = 1
trigger7 = stateno = 251 && movecontact = 1
;---------------------------------------------------------------------------
; Stand Light Kick
[State -1, Stand Light Kick]
type = ChangeState
value = 230
triggerall = command = "a"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact = 1
trigger3 = stateno = 210 && movecontact = 1
trigger4 = stateno = 220 && movecontact = 1
trigger5 = stateno = 240 && movecontact = 1
trigger6 = stateno = 250 && movecontact = 1
trigger7 = stateno = 251 && movecontact = 1
;---------------------------------------------------------------------------
; Standing Medium Kick
[State -1, Standing Medium Kick]
type = ChangeState
value = 240
triggerall = command = "b"
triggerall = command != "holdfwd"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact = 1
trigger3 = stateno = 210 && movecontact = 1
trigger4 = stateno = 220 && movecontact = 1
trigger5 = stateno = 230 && movecontact = 1
trigger6 = stateno = 250 && movecontact = 1
trigger7 = stateno = 251 && movecontact = 1
;---------------------------------------------------------------------------
; Standing Strong Kick
[State -1, Standing Strong Kick]
type = ChangeState
value = 250
triggerall = command = "c"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact = 1
trigger3 = stateno = 210 && movecontact = 1
trigger4 = stateno = 220 && movecontact = 1
trigger5 = stateno = 230 && movecontact = 1
trigger6 = stateno = 240 && movecontact = 1
trigger7 = stateno = 251 && movecontact = 1
;---------------------------------------------------------------------------
; Ge Shiki Gou Fu Nage Fukanzen
[State -1,  Ge Shiki Gou Fu Nage Fukanzen]
type = ChangeState
value = 251
triggerall = command = "holdfwd" && command = "b"
triggerall = command != "holddown"
trigger1 = statetype = S
trigger1 = ctrl
trigger2 = stateno = 200 && movecontact = 1
trigger3 = stateno = 210 && movecontact = 1
trigger4 = stateno = 220 && movecontact = 1
trigger5 = stateno = 230 && movecontact = 1
trigger6 = stateno = 240 && movecontact = 1
trigger7 = stateno = 250 && movecontact = 1
;---------------------------------------------------------------------------
; Crouching Light Punch
[State -1, Crouching Light Punch]
type = ChangeState
value = 400
triggerall = command = "x"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl
trigger2 = stateno = 410 && movecontact = 1
trigger3 = stateno = 420 && movecontact = 1
trigger4 = stateno = 430 && movecontact = 1
trigger5 = stateno = 440 && movecontact = 1
trigger6 = stateno = 450 && movecontact = 1
;---------------------------------------------------------------------------
; Crouching Medium Punch
[State -1, Crouching Medium Punch]
type = ChangeState
value = 410
triggerall = command = "y"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl
trigger2 = stateno = 400 && movecontact = 1
trigger3 = stateno = 420 && movecontact = 1
trigger4 = stateno = 430 && movecontact = 1
trigger5 = stateno = 440 && movecontact = 1
trigger6 = stateno = 450 && movecontact = 1
;---------------------------------------------------------------------------
; Crouching Strong Punch
[State -1, Crouching Strong Punch]
type = ChangeState
value = 420
triggerall = command = "z"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl
trigger2 = stateno = 400 && movecontact = 1
trigger3 = stateno = 410 && movecontact = 1
trigger4 = stateno = 430 && movecontact = 1
trigger5 = stateno = 440 && movecontact = 1
trigger6 = stateno = 450 && movecontact = 1
;---------------------------------------------------------------------------
; Crouching Light Kick
[State -1, Crouching Light Kick]
type = ChangeState
value = 430
triggerall = command = "a"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl
trigger2 = stateno = 400 && movecontact = 1
trigger3 = stateno = 410 && movecontact = 1
trigger4 = stateno = 420 && movecontact = 1
trigger5 = stateno = 440 && movecontact = 1
trigger6 = stateno = 450 && movecontact = 1
;---------------------------------------------------------------------------
; Crouching Medium Kick
[State -1, Crouching Medium Kick]
type = ChangeState
value = 440
triggerall = command = "b"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl
trigger2 = stateno = 400 && movecontact = 1
trigger3 = stateno = 410 && movecontact = 1
trigger4 = stateno = 420 && movecontact = 1
trigger5 = stateno = 430 && movecontact = 1
trigger6 = stateno = 450 && movecontact = 1
;---------------------------------------------------------------------------
; Crouching Strong Kick
[State -1, Crouching Strong Kick]
type = ChangeState
value = 450
triggerall = command = "c"
triggerall = command = "holddown"
trigger1 = statetype = C
trigger1 = ctrl
trigger2 = stateno = 400 && movecontact = 1
trigger3 = stateno = 410 && movecontact = 1
trigger4 = stateno = 420 && movecontact = 1
trigger5 = stateno = 430 && movecontact = 1
trigger6 = stateno = 440 && movecontact = 1
;---------------------------------------------------------------------------
; Jump Light Punch
[State -1, Jump Light Punch]
type = ChangeState
value = 600
triggerall = command = "x"
trigger1 = statetype = A
trigger1 = ctrl
trigger2 = stateno = 610
trigger2 = movecontact
trigger3 = stateno = 620
trigger3 = movecontact
trigger4 = stateno = 630
trigger4 = movecontact
trigger5 = stateno = 640
trigger5 = movecontact
trigger6 = stateno = 650
trigger6 = movecontact
;---------------------------------------------------------------------------
; Jump Medium Punch
[State -1, Jump Medium Punch]
type = ChangeState
value = 610
triggerall = command = "y"
trigger1 = statetype = A
trigger1 = ctrl
trigger2 = stateno = 600
trigger2 = movecontact
trigger3 = stateno = 620
trigger3 = movecontact
trigger4 = stateno = 630
trigger4 = movecontact
trigger5 = stateno = 640
trigger5 = movecontact
trigger6 = stateno = 650
trigger6 = movecontact
;---------------------------------------------------------------------------
; Jump Strong Punch
[State -1, Jump Strong Punch]
type = ChangeState
value = 620
triggerall = command = "z"
trigger1 = statetype = A
trigger1 = ctrl
trigger2 = stateno = 600
trigger2 = movecontact
trigger3 = stateno = 610
trigger3 = movecontact
trigger4 = stateno = 630
trigger4 = movecontact
trigger5 = stateno = 640
trigger5 = movecontact
trigger6 = stateno = 650
trigger6 = movecontact
;---------------------------------------------------------------------------
; Jump Light Kick
[State -1, Jump Light Kick]
type = ChangeState
value = 630
triggerall = command = "a"
trigger1 = statetype = A
trigger1 = ctrl
trigger2 = stateno = 600
trigger2 = movecontact
trigger3 = stateno = 610
trigger3 = movecontact
trigger4 = stateno = 620
trigger4 = movecontact
trigger5 = stateno = 640
trigger5 = movecontact
trigger6 = stateno = 650
trigger6 = movecontact
;---------------------------------------------------------------------------
; Jump Medium Kick
[State -1, Jump Medium Kick]
type = ChangeState
value = 640
triggerall = command = "b"
trigger1 = statetype = A
trigger1 = ctrl
trigger2 = stateno = 600
trigger2 = movecontact
trigger3 = stateno = 610
trigger3 = movecontact
trigger4 = stateno = 620
trigger4 = movecontact
trigger5 = stateno = 630
trigger5 = movecontact
trigger6 = stateno = 650
trigger6 = movecontact
;---------------------------------------------------------------------------
; Jump Strong Kick
[State -1, Jump Strong Kick]
type = ChangeState
value = 650
triggerall = command = "c"
trigger1 = statetype = A
trigger1 = ctrl
trigger2 = stateno = 600
trigger2 = movecontact
trigger3 = stateno = 610
trigger3 = movecontact
trigger4 = stateno = 620
trigger4 = movecontact
trigger5 = stateno = 630
trigger5 = movecontact
trigger6 = stateno = 640
trigger6 = movecontact
;-------------------------------------------------------------------------------
;Terrestre
[State -1, Parry]
type = HitOverride
triggerall = statetype = S && statetype != C && statetype != A
triggerall = command = "fwd" && command != "down" && command != "up" && command != "back"
trigger1 = ctrl || stateno = 700
attr = SCA,NA,SA,HA,NP,SP,HP
slot = 0
stateno = 700
time = 8
forceair = 0


[State -1, Parry]
type=hitoverride
triggerall = RoundState = 2 && ailevel
triggerall = statetype = S && statetype != C && statetype != A
trigger1 = ctrl
attr=SCA,NA,SA,HA,NP,SP,HP
stateno=700
slot=0
time=ifelse((stateno=[150,153]),4,8)


;-------------------------------------------------------------------------------
;Aereo
[State -1, Parry]
type = HitOverride
triggerall = statetype = A  && statetype != S && statetype != C 
triggerall = command = "fwd" && command != "down" && command != "up" && command != "back" 
trigger1 = ctrl || stateno = 701
attr = SCA,NA,SA,HA,NP,SP,HP     
slot = 0
stateno = 701
time = 8
forceair = 0

;Aereo
[State AI Stand-Parry]
type = HitOverride
attr = SCA,NA,SA,HA,NP,SP,HP     
slot = 0
stateno = 701
time = 8
forceair = 0
trigger1 = RoundState = 2 && ailevel
triggerall = statetype = A  && statetype != S && statetype != C 

trigger1 = ctrl || stateno = 701
trigger1 = p2movetype = A
;===========================================================================
[State -1, Guard Counter Attack]
type = ChangeState
value = 750
triggerall = !ailevel
triggerall = command = "GuardCancel"
triggerall = statetype != A
triggerall = power >= 1000
trigger1 = stateno = [150,153] 

[State -1, Parry]
type=hitoverride
triggerall = ailevel<1&&roundstate=2
triggerall=command="GuardCancel"
triggerall = power>=1000
trigger1 = statetype != A
trigger1 = ctrl
trigger2 = statetype = A
trigger2 = ctrl
attr=SA,AA,AP
stateno=750
slot=0
time=ifelse((stateno=[150,153]),4,8)

[State -1, AI Stand Combo]
type = ChangeState
value = 750
triggerall = enemy, stateno = [3000,4999]
triggerall=alive
triggerall = ailevel && NumEnemy
triggerall=power>=1000
triggerall = p2bodydist X = [-250,250]
trigger1 = statetype != A
trigger1=stateno=[5000,5011]

[State -1, AI Stand Combo]
type = ChangeState
value = 750
triggerall = enemy, stateno = [3000,4999]
triggerall=alive
triggerall = ailevel && NumEnemy
triggerall=power>=1000
triggerall = p2bodydist X = [-250,250]
trigger1 = statetype != A
trigger1=stateno=[150,153]

;----------------------------------------------
;---------------------------------------------------------------------------

[State -1, Charge]
type = ChangeState
value = 930
triggerall = !NumHelper(3101)
triggerall = !NumHelper(3102)
triggerall = !NumHelper(3201)
triggerall = !NumHelper(3202)
triggerall = !ailevel
triggerall = power < powermax
trigger1 = command = "hold_b" && command = "hold_y"
trigger1 = statetype = S
trigger1 = ctrl

;---------------------------------------------
;---------------------------------------------
[State -1, AI Stand Guarding]
type = ChangeState
value = 130
triggerall = stateno != 130
triggerall = fvar(5) = 1
triggerall = ailevel != 0 && roundstate = 2
triggerall = P2Movetype = A
triggerall = p2statetype != C
triggerall = inguarddist
trigger1 = statetype != A && ctrl
;---------------------------------------------
[State -1, AI Crouch Guarding]
type = ChangeState
value = 131
triggerall = stateno != 131
triggerall = fvar(5) = 1
triggerall = ailevel != 0 && roundstate = 2
triggerall = P2Movetype = A
triggerall = p2statetype = C
triggerall = inguarddist
trigger1 = statetype != A && ctrl
;---------------------------------------------
[State -1, AI Air Guarding]
type = ChangeState
value = 132
triggerall = stateno != 132
triggerall = fvar(5) = 1
triggerall = ailevel != 0 && roundstate = 2
triggerall = P2Movetype = A
triggerall = inguarddist
trigger1 = statetype = A && ctrl
;-------------------------------------------------------------------------
[State -1, AI Guard Counter Attack]
type = ChangeState
value = 750
triggerall = ailevel > 0 && roundstate = 2
triggerall = enemy, stateno = [3000,4999]
triggerall = statetype != A
triggerall = stateno = [150,156]
triggerall = power >= 1000
triggerall = p2bodydist x <= 57
triggerall = p2bodydist Y >= -68
Trigger1 = Random<=ailevel*5.3
;===========================================================================
[State -1, Guard Counter Attack]
type = ChangeState
value = 750
triggerall = !ailevel
triggerall = command = "GuardCancel"
triggerall = statetype != A
triggerall = power >= 1000
trigger1 = stateno = [150,153] 

[State -1, Parry]
type=hitoverride
triggerall = ailevel<1&&roundstate=2
triggerall=command="GuardCancel"
triggerall = power>=1000
trigger1 = statetype != A
trigger1 = ctrl
trigger2 = statetype = A
trigger2 = ctrl
attr=SA,AA,AP
stateno=750
slot=0
time=ifelse((stateno=[150,153]),4,8)

;---------------------------------------------------------------------------
[State -1, AI Jump]
type = ChangeState
triggerall = ailevel && roundstate = 2
triggerall = statetype != A
triggerall = !inguarddist && enemynear, stateno != 6003
triggerall = enemynear, statetype != L
triggerall = enemynear, movetype != A
triggerall = (enemynear, stateno != [1025,1028])
triggerall = ctrl
triggerall = enemynear, numproj <= 0
triggerall = random < ailevel * 60
trigger1 = p2bodydist X = [120,160]
value = ifelse(random<=500,41,42)


[State -1, AI running]
type = ChangeState
triggerall = ailevel && roundstate = 2
triggerall = statetype != A
triggerall = !inguarddist || var(12)
triggerall = enemynear, movetype != A || var(12)
triggerall = stateno != [100,106]
trigger1 = enemynear, statetype != L || var(12)
triggerall = ctrl
trigger1 = p2bodydist X >= 150
trigger2 = enemynear, movetype = H
trigger2 = enemynear, statetype = A
trigger2 = p2bodydist X >= 70
trigger2 = enemynear, statetype != L
trigger3 = var(12) && (enemynear, stateno != [1025,12028]) || enemynear, stateno = 6003
trigger3 = p2dist X > 5
value = 100


[State -1, AI walking]
type = ChangeState
triggerall = ailevel >= 4 && roundstate = 2
triggerall = statetype != A
triggerall = (stateno != [100,106])
triggerall = stateno != [120,155]
triggerall = stateno != 21
triggerall = random = 29
trigger1 = ctrl
value = 10010
ctrl = 1

;---------------------------------------------------------------------------
[State -1, Fall Recovery]
type = changestate
value = 5210
triggerall = ailevel != 0
triggerall= numenemy
triggerall= roundstate = 2 && alive
triggerall= stateno = 5050 && canrecover
triggerall = vel y > 0 && pos y < -20
trigger1 = random <= 999

[State -1, Fall Recovery]
type = changestate
value = 5200
triggerall = ailevel != 0
triggerall= numenemy
triggerall= roundstate = 2 && alive
triggerall= stateno = 5050 && gethitvar(fall.recover)
trigger1 = vel y > 0 && pos y >= -5

;-------------------------------------------------------------------

[State -1, AI Helper Check]
type = ChangeState
trigger1 = IsHelper(9741)
value = 9741

[State -1, AI Helper Check 2]
type = ChangeState
trigger1 = IsHelper(9742)
value = 9742

[State -1, AI powercharge]
type=changestate
value=930
triggerall = !NumHelper(3101)
triggerall = !NumHelper(3102)
triggerall = !NumHelper(3201)
triggerall = !NumHelper(3202)
triggerall = ailevel && NumEnemy && roundstate = 2
trigger1=roundstate=2&&statetype!=A&&power<3000&&ctrl
trigger1=random<50&&!inguarddist&&p2bodydist x>=100