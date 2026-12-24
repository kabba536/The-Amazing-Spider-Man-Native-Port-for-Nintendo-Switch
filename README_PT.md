<p align="center">
  <img src="images/banner.jpg" alt="The Amazing Spider-Man, port nativo para a Nintendo Switch, de Kabba" width="100%">
</p>

<h1 align="center">The Amazing Spider-Man: port nativo para a Nintendo Switch</h1>

<p align="center">
  <b>Port de Kabba (<a href="https://github.com/kabba536">@kabba536</a>)</b> · <a href="README.md">Read in English</a>
</p>

<p align="center">
  <a href="#requisitos"><img src="https://img.shields.io/badge/plataforma-Nintendo_Switch-e60012?style=for-the-badge" alt="Plataforma: Nintendo Switch"></a>
  <a href="https://github.com/kabba536/The-Amazing-Spider-Man-Native-Port-for-Nintendo-Switch/releases/latest"><img src="https://img.shields.io/badge/download-v0.1.0-2ea44f?style=for-the-badge" alt="Download da v0.1.0"></a>
  <a href="source/README.md"><img src="https://img.shields.io/badge/c%C3%B3digo-dispon%C3%ADvel-2ea44f?style=for-the-badge" alt="Código: disponível"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/licen%C3%A7a-GPL--3.0-1f6feb?style=for-the-badge" alt="Licença: GPL-3.0"></a>
</p>

<p align="center">
  <a href="https://github.com/kabba536/The-Amazing-Spider-Man-Native-Port-for-Nintendo-Switch/releases/latest"><b>Download</b></a> ·
  <a href="#instalação">Instalação</a> ·
  <a href="#imagens">Imagens</a> ·
  <a href="#desempenho">Desempenho</a> ·
  <a href="#como-funciona">Como funciona</a> ·
  <a href="#compilar-a-partir-do-código">Compilar</a> ·
  <a href="#plano-de-desenvolvimento">Plano</a> ·
  <a href="#apoiar-o-projeto">Apoiar</a> ·
  <a href="#créditos">Créditos</a>
</p>

---

O **tasmnx** é um port nativo de *The Amazing Spider-Man* para a Nintendo Switch, feito a partir da recompilação estática do executável original da Xbox 360.

Balança por Manhattan diretamente no hardware da Nintendo Switch, com um renderizador nativo, gráficos corrigidos, um menu de opções dentro do jogo e sem precisares de overclock.

Não inclui ficheiros do jogo. Tens de usar a tua própria cópia legal de *The Amazing Spider-Man* para a Xbox 360.

> [!IMPORTANT]
> **O tasmnx v0.1.0, a primeira versão pública, já está disponível: [descarrega-o aqui](https://github.com/kabba536/The-Amazing-Spider-Man-Native-Port-for-Nintendo-Switch/releases/latest).**
>
> - **Jogável numa consola real.** Os menus, os vídeos, os primeiros capítulos da história e o mundo aberto de Manhattan já correm numa Nintendo Switch. A história completa ainda não foi jogada do princípio ao fim.
> - **Mundo aberto a cerca de 24 FPS em média** no modo portátil. O objetivo são 30 FPS estáveis sem overclock, e o trabalho continua.
> - **54 458 variantes de shaders compiladas antecipadamente**, para a consola ter muito menos para compilar enquanto jogas.
> - **Menu próprio dentro do jogo**, que se abre com **L + R + CIMA (D-PAD)**.
> - **Código-fonte disponível** em [`source/`](source/README.md), sob a GPL-3.0.
>
> Não inclui ficheiros do jogo: precisas da tua própria cópia. Descarrega o port só a partir desta página. Quem o oferecer noutro sítio não o faz em meu nome.

https://github.com/user-attachments/assets/56c2b94d-313b-4348-a74c-7dd34d51d1dd

<img src="images/swing_clip.webp" alt="A balançar das ruas até aos telhados de Manhattan, gravado numa Nintendo Switch em modo portátil" width="100%">

<p align="center"><i>Gravado numa Nintendo Switch em modo portátil, versão de desenvolvimento b14.</i></p>

## Imagens

Todas as imagens foram captadas numa Nintendo Switch, em versões de desenvolvimento feitas entre 21 e 23 de dezembro de 2026.

![O Homem-Aranha sobre Manhattan e o Central Park, numa Nintendo Switch](images/manhattan.jpg)

| | |
|---|---|
| ![A balançar sobre a cidade](images/swing.jpg) | ![Um salto entre prédios](images/leap.jpg) |
| ![A balançar sobre um parque](images/park.jpg) | ![A alcançar um helicóptero](images/helicopter.jpg) |
| ![Dentro dos laboratórios da Oscorp](images/oscorp.jpg) | ![De visita ao Dr. Connors](images/cell.jpg) |

A barra no topo de algumas imagens é um monitor do sistema. Mostra os FPS e as velocidades da consola naquele momento.

## Estado

| Área | Estado |
|---|---|
| Arranque, menus e vídeos | **A funcionar** |
| Primeiros capítulos da história e interiores | **Jogáveis**, em testes |
| Mundo aberto (Manhattan) | **Jogável**, cerca de 24 FPS em média no modo portátil |
| Modo dock | **Jogável**, cerca de 20 FPS no mundo aberto, em otimização |
| Áudio | **A funcionar**; os cortes em zonas pesadas não voltaram a aparecer no último teste na consola |
| História completa, do princípio ao fim | Ainda não testada |
| Lançamento público | **[v0.1.0](https://github.com/kabba536/The-Amazing-Spider-Man-Native-Port-for-Nintendo-Switch/releases/latest)** |

## Desempenho

Medido numa Nintendo Switch real com a versão de desenvolvimento b14, a partir dos registos que o port escreve a cada 10 segundos.

| Cena | Modo | Resolução 3D | Média | 10% mais lentos |
|---|---|---|---:|---:|
| Mundo aberto | Portátil | 432 linhas | **24 FPS** | 22 FPS |
| Cenas mais leves, na mesma sessão | Portátil | 432 linhas | **29–30 FPS** | 27 FPS |
| Mundo aberto | Dock | 720 linhas ou mais | **20 FPS** | 16–18 FPS |

"10% mais lentos" é o valor abaixo do qual ficou o décimo mais lento das medições de 10 segundos. Uma gravação da sessão portátil mostra o processador a 1020 MHz e a placa gráfica a 460,8 MHz. Na sessão em dock as velocidades foram alteradas em alguns momentos, por isso essa linha é só uma referência. Os resultados variam com a zona, o trânsito e a velocidade a que se balança.

- **Os 30 FPS são o objetivo de origem.** O jogo da Xbox 360 corre a 30 FPS, e o port também.
- **Resolução.** O jogo da Xbox 360 desenha a imagem 3D a 1120×632. O valor atual em portátil são 456 linhas, ampliadas para o ecrã com FSR. O texto e o HUD continuam nítidos.
- **O que o limita.** Em portátil é sobretudo o processador: o mundo aberto envia perto de 4000 desenhos por imagem, cerca de 1500 só para as sombras. Na dock é a placa gráfica.

### Como o mundo aberto tem melhorado

| Versão | Data | Mudança principal | Mundo aberto, portátil |
|---|---|---|---:|
| b8 | 21 de dezembro | Primeiro conjunto completo de shaders compilados antecipadamente | 11–15 FPS |
| b9 | 21 de dezembro | O perfil de GPU de 460,8 MHz do próprio sistema em portátil, mais shaders | 14–20 FPS |
| b13 | 22 de dezembro | Código otimizado com um perfil gravado no mundo aberto | cerca de 21 FPS |
| b14 | 22 de dezembro | Sombras distantes redesenhadas menos vezes, melhor ordem das tarefas | cerca de 24 FPS |
| b15 | 23 de dezembro | Memória pedida mais cedo, correções nas sombras, no carregamento e na dock | Corre bem na consola, ainda por medir |

São sessões de jogo diferentes, não um teste controlado. O valor da b14 foi medido a 432 linhas e o da b13 a 456.

### Overclock

O overclock é opcional, e o objetivo é não ser preciso.

Em portátil, o tasmnx só escolhe um dos perfis de GPU do próprio sistema, 460,8 MHz. Pode ser desligado, e o port nunca aumenta a velocidade do processador.

Num teste de uma versão anterior (b11), com o processador a 1581 MHz, o mundo aberto correu a cerca de 25–29 FPS. É um único teste numa única consola, não uma recomendação.

## Gráficos e correções visuais

O objetivo é que se pareça com o jogo da Xbox 360. Estes problemas foram encontrados e corrigidos durante o desenvolvimento.

### Luz e cor

- **Interiores quase pretos.** A direção de cada superfície estava a ser lida na escala errada, e as luzes do jogo deixavam valores inválidos. As duas coisas foram corrigidas.
- **Brilho errado.** A curva de gama do próprio jogo passou a ser aplicada.
- **Caras e casacos divididos em dois tons.** Os mapas de relevo do jogo têm um canal com sinal que não estava a ser lido como tal. Agora são convertidos corretamente.

### Sombras

- As sombras do mundo aberto são desenhadas em quatro camadas, da mais próxima à mais distante. As duas mais próximas são desenhadas em todas as imagens. As duas mais distantes são guardadas durante algumas imagens e deslocadas com a câmara, o que poupa cerca de 20% dos desenhos.
- **Faixa escura no fundo do ecrã ao balançar.** Encontrada e corrigida na b15.
- A qualidade das sombras pode ser Alta (como na Xbox 360), Média, Baixa ou Desligada.

### Estabilidade da imagem

- **Imagem a piscar.** O jogo reutiliza os seus índices logo depois de cada desenho, e o renderizador lia-os tarde demais. Corrigido na b13.
- **Suavização de contornos (SMAA)** a funcionar com a imagem de 10 bits do jogo, em portátil e na dock.
- **Ampliação** com FSR, e resolução dinâmica na dock.

## Processador, áudio e estabilidade

- Código ARM64 nativo, sem emular o processador da Xbox 360.
- Otimização guiada por perfil, treinada com sessões de jogo reais na consola.
- Trabalho distribuído pelos quatro núcleos do processador, com parte do áudio no quarto.
- Uma versão otimizada à mão de um dos efeitos de áudio mais pesados do jogo.
- **Cortes de áudio no mundo aberto.** O som estava a ser atendido tarde demais. A prioridade e a reserva de som foram corrigidas na b14.
- **Fecho ao entrar no mundo aberto na dock.** A consola ficava sem memória. Corrigido na b7.
- **Bloqueio no ecrã de carregamento.** Uma falha do próprio jogo podia deixá-lo à espera para sempre, em cerca de 1 em cada 30 arranques da versão de teste para PC. Corrigida na b15. Nunca foi vista na consola.

## Menu do tasmnx

Abre o menu dentro do jogo, a qualquer momento, com:

**L + R + CIMA (D-PAD)**

Inclui:

- Idioma
- Limite de FPS
- Resolução interna, em portátil e na dock
- Resolução dinâmica, em portátil e na dock
- Qualidade das sombras (Alta / Média / Baixa / Desligada)
- Suavização de contornos (Desligada / SMAA / FXAA), em portátil e na dock
- Filtro de ampliação (Nearest / Bilinear / FSR Full / FSR Lite)
- Brilho
- Vibração
- Disposição dos botões e configuração dos comandos
- Mostrar FPS
- Lista de conquistas

O jogo pode ser jogado em inglês, francês, alemão, italiano ou espanhol, e o menu segue o idioma do jogo.

## Ecrã de arranque

O port abre com a sua própria sequência de arranque: os dois logótipos do projeto e depois o aviso legal. Pode ser desligada no ficheiro de configuração.

## Como funciona

O tasmnx não é um emulador.

```mermaid
flowchart LR
    A["O teu disco da Xbox 360"] --> B["Default.xex<br>código PowerPC"]
    A --> C["Pacotes Data<br>13 183 conjuntos de shaders"]
    B -->|"ReXGlue"| D["Código ARM64 nativo"]
    C -->|"XenosRecomp + uam"| E["Shaders nativos da Switch"]
    D --> F(["tasmnx.nro"])
    E --> F
    G["Renderizador reNut<br>sobre deko3d"] --> F
```

1. **O código do jogo.** O executável PowerPC original da Xbox 360 é traduzido antecipadamente para código ARM64 nativo, com uma versão modificada do ReXGlue.
2. **Os gráficos.** As chamadas Direct3D do jogo são intercetadas e desenhadas pelo renderizador reNut sobre o deko3d, que usa diretamente a placa gráfica da consola.
3. **Os shaders.** São lidos 13 183 conjuntos de shaders dos ficheiros do próprio jogo, traduzidos e compilados antecipadamente.
4. **O resto.** Os comandos, o áudio, os vídeos e as gravações correm num sistema nativo, em vez de um sistema emulado.

O objetivo é preservar o jogo original e aproveitar o melhor possível o hardware da Nintendo Switch.

## Requisitos

- Uma Nintendo Switch com custom firmware, como o Atmosphère.
- A tua própria cópia legal de *The Amazing Spider-Man* para a Xbox 360 (título `415608B5`).
- Cerca de 9 GB livres no cartão SD.
- O Homebrew Menu em modo título. O modo applet (pelo Álbum) não tem memória suficiente.

Não é preciso overclock.

## Instalação

1. Descarrega o `tasmnx_0.1.0.zip` da [versão mais recente](https://github.com/kabba536/The-Amazing-Spider-Man-Native-Port-for-Nintendo-Switch/releases/latest) e extrai-o para a raiz do cartão SD. O port fica em:

   ```text
   sdmc:/switch/tasmnx/
   ```

2. Extrai o teu próprio disco do jogo e copia os ficheiros para:

   ```text
   sdmc:/switch/tasmnx/game_root/
   ```

   Esta pasta tem de conter `Default.xex`, `nxeart`, `Data/` e `Video/`.

3. Abre qualquer jogo instalado com o **R** premido para entrares no Homebrew Menu em modo título, e escolhe **The Amazing Spider-Man**. Não o arranques pelo Álbum.

Mantém o `deko3d_shaders.bin` e o `deko3d_shaders.bin.idx` ao lado do `tasmnx.nro`. São os shaders já compilados: sem eles o jogo engasga enquanto a consola os compila.

Por favor, não peças ficheiros do jogo. Este projeto não os fornece nem vai fornecer.

## Compilar a partir do código

O código-fonte do port está em [`source/`](source/README.md): um patch sobre a sua base pública, renut_nx_ultimate_base, e os scripts que compilam tudo com Docker.

```bash
bash source/build_in_docker.sh
```

Precisas da tua própria cópia extraída do jogo: o código e os shaders são traduzidos no teu PC, a partir dos teus ficheiros. Neste repositório não há código nem dados do jogo. Os requisitos e todos os passos estão em [source/README.md](source/README.md) (em inglês).

## Limitações conhecidas

- O mundo aberto ainda está abaixo do objetivo de 30 FPS, e na dock é mais lento do que em portátil.
- Os candeeiros aparecem sem o brilho da lente (lens flare).
- A primeira visita a uma zona nova pode ter soluços se algum dos seus shaders não tiver sido compilado antes.
- A história completa ainda não foi jogada do princípio ao fim na consola.
- Só é suportada a versão da Xbox 360 com o título `415608B5`.

## Plano de desenvolvimento

- [x] Arranque, menus e vídeos numa consola real
- [x] Primeiros capítulos da história
- [x] Mundo aberto de Manhattan
- [x] Luz, brilho e mapas de relevo corrigidos
- [x] Menu próprio dentro do jogo
- [x] Suavização de contornos em portátil e na dock
- [x] Código-fonte publicado
- [x] Primeiro lançamento público (v0.1.0)
- [ ] 30 FPS estáveis no mundo aberto, em portátil, sem overclock
- [ ] Melhor desempenho na dock
- [ ] Brilho de lente nos candeeiros
- [ ] História completa testada do princípio ao fim

## Outro port deste jogo

O [re_tasm-nx](https://github.com/daitama/re_tasm-nx), de daitama, é um port diferente do mesmo jogo para a Switch e foi lançado primeiro, a 22 de dezembro de 2026. São projetos separados que partem da mesma base pública, renut_nx_ultimate_base (GPL-3.0). O meu começou a 20 de dezembro de 2026 e não usa código do re_tasm-nx: ver [AUTHORSHIP.md](AUTHORSHIP.md).

## Perguntas e opiniões

Abre uma issue no GitHub e diz que versão usas, se jogas na dock ou em portátil, e em que parte do jogo aconteceu. O `LEIA-ME.txt`, no pacote, explica como ligar os registos. Não comuniques problemas de versões obtidas noutro sítio: não vêm deste projeto.

Não envies ficheiros do jogo, imagens de disco nem dados pessoais.

## Apoiar o projeto

O tasmnx é um projeto comunitário, gratuito e sem fins comerciais.

Se gostas do trabalho e queres apoiar o desenvolvimento, podes contribuir pelo PayPal:

**[Apoiar o tasmnx pelo PayPal](https://www.paypal.com/pt/digital-wallet/send-receive-money/send-money)**

Destinatário: `kabbapaypal@gmail.com`

Os donativos são opcionais e não compram acesso, funcionalidades nem datas de lançamento. Mais informações em [SUPPORT.md](SUPPORT.md).

## Créditos

**Kabba536**: desenvolvimento do tasmnx, port para a Nintendo Switch, adaptação do renderizador a este jogo, correções visuais, desempenho, opções do menu próprias deste jogo e manutenção do projeto.

Este port assenta no trabalho de:

- **ChanseyIsTheBest**: renut_nx_ultimate_base, a base de onde este port partiu.
- **reNut** e **masterspike52**: o renderizador Direct3D [reNut](https://github.com/masterspike52/reNut).
- **Tom Clay**: [ReXGlue](https://github.com/rexglue/rexglue-sdk), derivado do **Xenia** (Ben Vanik e colaboradores).
- **StevensND**: [nfsmw-nx](https://github.com/StevensND/nfsmw-nx), a camada Nintendo Switch do SDK.
- **hedge-dev**: [XenosRecomp](https://github.com/hedge-dev/XenosRecomp), tradução dos shaders.
- **ibuhs**: [AmazingSpidermaniOS](https://github.com/ibuhs/AmazingSpidermaniOS), notas públicas sobre o comportamento deste jogo.
- **fincs**: deko3d e uam.
- **devkitPro** e **switchbrew**: libnx e as ferramentas de desenvolvimento homebrew.

A lista completa, com a licença de cada projeto, está em [CREDITS.md](CREDITS.md).

## Autoria e código-fonte

O código do port está sob a GNU General Public License v3 (GPL-3.0), tal como a base em que assenta. O texto completo está em [LICENSE](LICENSE) e o código está em [`source/`](source/README.md).

Lê [AUTHORSHIP.md](AUTHORSHIP.md) antes de reutilizares alguma coisa desta página ou do port.

## Aviso legal

*The Amazing Spider-Man*, todos os nomes, personagens, logótipos e marcas relacionados, e o jogo que aparece nas imagens, pertencem aos respetivos donos (Activision, Marvel, Columbia Pictures). Nintendo Switch é uma marca da Nintendo e Xbox 360 é uma marca da Microsoft.

Este é um projeto de fãs independente, não oficial e sem fins comerciais. Não tem ligação, patrocínio nem aprovação da Activision, Beenox, Marvel, Sony Pictures, Nintendo ou Microsoft.

Cada utilizador tem de usar a sua própria cópia legal de *The Amazing Spider-Man*.

---

**The Amazing Spider-Man na Nintendo Switch.**

**Bem-vindo a Manhattan.**

O projeto continua.
