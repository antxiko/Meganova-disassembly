# The game

![the loading screen](imagenes/carga.png)

*The loading screen (0xB3B0 in `pantalla.asm`): a ship and the Statue of Liberty. Signed, ROBERTO.*

A ship that moves forward by itself, and three stages to cross dodging everything. At the end of the first and the second there is a code, and each stage is loaded separately from the tape.

![the menu](imagenes/menu.png)

## The keys

| | Keyboard | Joystick |
|---|---|---|
| Moving | Q, A, O and P (up, down, left and right) | stick |
| Fire | space | button |
| Pause | RETURN | SHIFT |
| Back to the menu | CTRL | CTRL |

Option 1 lets you choose all seven. You have to let go of the button between shots.

![choosing the keys](imagenes/menu_elegir_teclas.png)

![with joystick](imagenes/menu_joystick.png)

![entering the code](imagenes/menu_pide_codigo.png)

*The code is entered with option 4 and side B in the tape player.*

## The capsules

![a capsule](imagenes/capsula.gif)

There are five in each stage, one of each kind. **When one comes out, even if you do not take it, the place you go back to** on losing a life is noted down.

![the speed](imagenes/capsula_velocidad.gif)

*Speed. It is not lost on dying, and lasts until you go back to the menu.*

![the double shot](imagenes/capsula_disparo_doble.gif)

*The double shot. One shot in two goes twice as fast and passes through whatever it hits.*

![the satellites](imagenes/capsula_satelites.gif)

*The satellites. **With them the enemy shots do nothing**; crashing does.*

![the triple shot](imagenes/capsula_disparo_triple.gif)

*The triple shot, which spreads.*

![a life](imagenes/capsula_vida.gif)

*One more life.*

## The lives

![five lives](imagenes/cinco_vidas.gif)

Five lives. Losing one costs you the weapon and the satellites. Each enemy is worth 50 points, and there is no table of records.
