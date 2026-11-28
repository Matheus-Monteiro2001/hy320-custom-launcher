# Modificações

As alterações são concentradas no launcher e no tema externo. Não houve root nem gravação de partições ou firmware.

## Launcher

- O manifesto inclui a categoria HOME observada necessária para que o firmware desta unidade resolva o launcher personalizado ao pressionar Home.
- O seletor de fontes permite mapear nomes de entrada a IDs nativos e envia o extra de entrada à atividade explícita do projetor. A configuração usa a atividade HDMI nativa `com.softwinner.awlivetv/.MainActivity` com `input_source=HDMI1`. A atividade abriu, mas a transmissão não foi testada com um sinal HDMI ativo.
- A reprodução de papéis de parede usa crossfade ao trocar a imagem.
- O layout é configurado pelo tema, sem alterar os aplicativos de streaming.

## Tema `hy320-glass`

- Dock translúcido e grade de seis colunas; duas linhas abaixo do dock.
- Atalho para o launcher original, apresentado como “Launcher”. O pacote do launcher original deve permanecer habilitado.
- Lista de fontes configurada para apresentar HDMI 1; as demais posições ficam ocultas.
- Três wallpapers em 16:9, ordem sequencial, intervalo de dois minutos e transição de um segundo. Os arquivos são mantidos nos formatos originais JPEG/PNG.

## Componentes do sistema

`com.htc.eventuploadservice` e `com.htc.storeos` foram reativados após um teste anterior que afetou a conectividade dos aplicativos. Mantenha-os ativos nesta variante. Esta personalização não depende de desativá-los.

## Desempenho

As mudanças são principalmente visuais. Nenhum benchmark antes/depois foi feito; não há alegação de ganho de desempenho.
