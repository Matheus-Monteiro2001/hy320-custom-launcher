# Estado de validação

## Instalador independente v1.0.0 (verificação local)

- Script shell analisado com `bash -n`.
- Saída `--help` verificada.
- Conteúdo embutido validado por `--verify`.
- SHA-256 conferido contra `Releases/SHA256SUMS`.
- O instalador não foi executado contra o projetor nesta publicação; nenhum teste de instalação ou operação do pacote foi realizado no aparelho.

## Confirmado nesta unidade

- ADB informou Android 11 / SDK 30.
- O launcher personalizado foi selecionado como tela inicial e o launcher original permaneceu disponível.
- A tela HDMI nativa do projetor abriu pelo item HDMI; mostrou “No signal” durante a verificação. Não houve fonte HDMI ativa para validar a passagem de vídeo.
- O carrossel existente foi configurado para intervalo de 2 minutos e transição de 1 segundo.
- As três imagens de wallpaper deste repositório foram verificadas localmente quanto a formato, dimensões, leitura e integridade dos bytes. Elas não foram testadas na tela do projetor.
- `com.htc.eventuploadservice` e `com.htc.storeos` foram reativados depois de a desativação afetar o acesso de rede dos aplicativos.

## Não validado

- Build limpo a partir deste repositório publicado.
- Exibição das imagens substituídas no projetor.
- HDMI com sinal ativo, desempenho por benchmark, resolução nativa e compatibilidade com outras revisões de hardware/firmware.

Não trate verificações locais como validação em todos os HY320.
