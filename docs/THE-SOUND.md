# The sound

The MP3s come from running the game and synthesising what it writes to the sound chip (`tools/sonidos.py`): they are not recorded from an MSX.

| The music | |
|---|---|
| The menu (0xC92C in `juego.asm`) | <audio controls src="audio/musica_menu.mp3"></audio> |

It only plays on the menu: **there is no music while playing**.

| The effects | |
|---|---|
| A shot (0xCF6C) | <audio controls src="audio/disparo.mp3"></audio> |
| An enemy shot (0xCFAD) | <audio controls src="audio/disparo_enemigo.mp3"></audio> |
| A shot against the background (0xCFDA) | <audio controls src="audio/tiro_contra_el_fondo.mp3"></audio> |
| An explosion (0xCFEE) | <audio controls src="audio/explosion.mp3"></audio> |
| Taking a capsule (0xD034) | <audio controls src="audio/coger_capsula.mp3"></audio> |
