# The Amazing Spider-Man: Native Port for Nintendo Switch

**Port by Kabba ([@kabba536](https://github.com/kabba536))** · [Português](#português)

A native Nintendo Switch port of *The Amazing Spider-Man* (Xbox 360, title ID 415608B5). The game's own code is
statically recompiled to run directly on the Switch's processor, and its graphics are drawn through a native renderer.
It is not an emulator.

> [!IMPORTANT]
> This page presents the project and records its authorship. It holds **no game files, no builds and no source code**.
> No version has been released yet. Anyone offering a download of this port elsewhere is not doing so on my behalf.

## Status

In development, tested on a real console.

| Area | State |
|---|---|
| Boot, menus and videos | Working |
| First story missions and indoor areas | Playable, being tested |
| Open world (Manhattan) | Playable, about 24 fps on average in handheld mode; still below the 30 fps target |
| Audio | Working; the cuts under load were not seen again in the latest console test |

The goal is a stable 30 fps in handheld mode without overclocking. That is the current work.

## Features

- In-game options menu (L + R + Up): language, resolution, dynamic resolution, anti-aliasing, frame rate limit,
  brightness and an FPS counter
- Handheld and docked modes
- No overclocking: in handheld mode it only selects one of the system's own GPU profiles (460.8 MHz, can be turned off)

## What you will need

- A Nintendo Switch able to run homebrew
- Your own legally obtained copy of the Xbox 360 game. This project does not provide game files and never will: please
  do not ask for them.

## Another port of this game

[re_tasm-nx](https://github.com/daitama/re_tasm-nx) by daitama is a different Switch port of the same game, and it was
released first, on 22 December 2026. The two are separate projects that start from the same public base,
renut_nx_ultimate_base (GPL-3.0). Mine began on 20 December 2026 and uses none of re_tasm-nx's code: see
[AUTHORSHIP.md](AUTHORSHIP.md).

## Authorship

The Nintendo Switch port and its adaptation to this game are the work of Kabba (kabba536), built on the open-source
projects listed in [CREDITS.md](CREDITS.md). See [AUTHORSHIP.md](AUTHORSHIP.md) before reusing anything from here or
from the port.

## Legal

This is an unofficial, non-commercial fan project. *The Amazing Spider-Man* and all related names, characters, logos and
trademarks belong to their owners (Activision, Marvel, Columbia Pictures). Nintendo Switch is a trademark of Nintendo and
Xbox 360 is a trademark of Microsoft. This project is not affiliated with, endorsed by or sponsored by any of them.

---

## Português

**Port de Kabba ([@kabba536](https://github.com/kabba536))**

Port nativo para a Nintendo Switch de *The Amazing Spider-Man* (Xbox 360, título 415608B5). O código do próprio jogo é
recompilado para correr diretamente no processador da Switch, e os gráficos passam por um renderizador nativo. Não é um
emulador.

> [!IMPORTANT]
> Esta página apresenta o projeto e regista a sua autoria. **Não contém ficheiros do jogo, versões compiladas nem
> código-fonte.** Ainda não foi lançada nenhuma versão. Quem oferecer um download deste port noutro sítio não o faz em meu
> nome.

### Estado

Em desenvolvimento, testado numa consola real.

| Área | Estado |
|---|---|
| Arranque, menus e vídeos | A funcionar |
| Primeiras missões da história e interiores | Jogáveis, em testes |
| Mundo aberto (Manhattan) | Jogável, cerca de 24 fps em média no modo portátil; ainda abaixo do objetivo de 30 fps |
| Áudio | A funcionar; os cortes em zonas pesadas não voltaram a aparecer no último teste na consola |

O objetivo são 30 fps estáveis em modo portátil, sem overclock: o port só escolhe um dos perfis de GPU do próprio sistema
(460,8 MHz, pode ser desligado). É esse o trabalho atual.

### O que vai ser preciso

- Uma Nintendo Switch capaz de correr homebrew
- A tua própria cópia legal do jogo da Xbox 360. Este projeto não fornece ficheiros do jogo: por favor, não os peças.

### Outro port deste jogo

O [re_tasm-nx](https://github.com/daitama/re_tasm-nx), de daitama, é um port diferente do mesmo jogo para a Switch e foi
lançado primeiro, a 22 de dezembro de 2026. São projetos separados que partem da mesma base pública,
renut_nx_ultimate_base (GPL-3.0). O meu começou a 20 de dezembro de 2026 e não usa código do re_tasm-nx: ver
[AUTHORSHIP.md](AUTHORSHIP.md).

### Autoria e avisos

O port para a Nintendo Switch e a adaptação a este jogo são trabalho de Kabba (kabba536), construídos sobre os projetos
de código aberto listados em [CREDITS.md](CREDITS.md). Lê [AUTHORSHIP.md](AUTHORSHIP.md) antes de reutilizar alguma coisa.

Projeto de fãs, não oficial e sem fins comerciais, sem qualquer ligação à Activision, Beenox, Marvel, Sony Pictures,
Nintendo ou Microsoft. As marcas pertencem aos seus donos.
