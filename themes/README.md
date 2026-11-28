# Temas e configuração

Um tema contém um `config.json` e pode ter uma imagem única `wallpaper.jpg` e/ou uma coleção em `wallpapers/`. O tema deste projeto está em [`hy320-glass/`](hy320-glass/).

## Coleção de wallpapers

O launcher lê arquivos `.jpg`, `.jpeg`, `.png` e `.webp` na pasta `wallpapers/`, com limite de 10 MiB por arquivo e até 100 imagens. Nomes são ordenados alfabeticamente. O tema HY320 usa ordem sequencial, troca a cada dois minutos e crossfade de um segundo; consulte as chaves `wallpaper_order`, `wallpaper_rotation_minutes` e `wallpaper_transition_ms` em `hy320-glass/config.json`.

As imagens são exibidas em tela cheia com corte central para preencher a tela. Os três arquivos do tema estão em 16:9 e preservam os arquivos fornecidos pelo proprietário sem conversão ou redimensionamento. Os créditos e as condições de reutilização estão em [`hy320-glass/wallpapers/CREDITS.md`](hy320-glass/wallpapers/CREDITS.md).

## Aplicar ou remover

Na raiz do repositório, depois de configurar ADB conforme [`docs/INSTALL.md`](../docs/INSTALL.md):

```sh
./tools/theme.sh ./themes/hy320-glass
./tools/theme.sh --reset
```

No PowerShell, use `tools/theme.ps1 -TvHost $env:TV_HOST .\themes\hy320-glass` ou `tools/theme.ps1 -TvHost $env:TV_HOST -Reset`.
