---
name: "legendas"
description: "Usar quando o usuário pedir SRT ou legendas de uma música a partir do áudio e da letra, ou pedir para corrigir um .srt."
---

# Legendas: SRT de música a partir do áudio e da letra

## Antes de começar
Usar com letra própria ou autorizada. Se a legenda não puder sair com o texto completo (ex.: letra protegida de terceiros), dizer isso na primeira resposta e parar. Nunca entregar SRT com marcadores no lugar da letra.

## Entrada
Áudio (mp3 ou wav) e letra. Se faltar um deles, dizer qual e parar.

## Regra central
O áudio manda na estrutura e no tempo. A letra manda na grafia, na pontuação e nos caracteres: copiar cada verso como está no documento, sem normalizar pelo texto do Whisper. Repetições, blocos extras, linhas não cantadas e scat seguem o que toca. Palavra em que a transcrição diverge da letra: manter a letra e listar para conferência de ouvido.

## Passos
1. Converter para wav 16 kHz mono com ffmpeg e passar o array numpy ao faster-whisper (instalar com pip se faltar). Isso evita falhas de leitura do arquivo pelo pacote av.
2. Primeira passada: modelo medium, int8, word_timestamps=True, condition_on_previous_text=False, na faixa inteira.
3. Marcar trechos suspeitos: palavra repetida em massa, "Thanks for watching", buracos longos, probabilidade baixa, vocalizes e scat.
4. Segunda passada só nos suspeitos: recortes de 5 a 25 s, modelo large-v3.
5. Onde o texto não resolve, separar voz de instrumental pelo espectrograma do ffmpeg (showspectrumpic). Voz tende a mostrar vibrato ondulado; instrumento, notas em degraus. Instrumental, risada e foley ficam sem legenda.
6. Montar as cues: 1 verso por cue, máximo 2 linhas, sem sobreposição, fim na última palavra mais 0,2 s.
7. Início de verso: o Whisper costuma esticar a primeira palavra para trás sobre a pausa. Se ela durar mais de 0,7 s e houver pausa antes, trazer o início para perto da segunda palavra. Em música lenta, com palavras longas e contínuas, manter o início medido.
8. Verso que se repete no padrão da canção mas aparece só pela metade vai para a tabela de conferência de ouvido.
9. Versão bilíngue, se pedida: linha 1 no idioma original, linha 2 com a tradução curta.
10. Formato HH:MM:SS,mmm, numeração sequencial, UTF-8 sem BOM. Nome: `<Titulo>_<Idioma>_vN.srt`.
11. Verificar por script: texto de cada cue igual ao do verso na letra (marcação de seção e instrução entre parênteses ficam de fora), tempos crescentes, nenhuma sobreposição, fim dentro da duração do áudio, ffprobe lendo o arquivo.

## Entrega
Arquivo e resposta curta com: número de cues, primeiro e último tempo, divergências entre letra e áudio, palavras para conferir de ouvido e trechos de baixa confiança. Avisar que a sincronia não foi testada sobre o vídeo.
