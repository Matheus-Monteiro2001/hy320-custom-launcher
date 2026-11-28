# Solução de problemas

## Connecting

### ADB não conecta

Confirme que computador e projetor estão na mesma rede, que a depuração ADB está habilitada, que `TV_HOST` corresponde ao endereço atual e que você autorizou a chave no projetor. Em algumas versões do Android, a depuração sem fio usa pareamento e uma porta temporária indicada na tela; siga o diálogo do próprio sistema. Não publique o IP nem a chave ADB.

## Home continua no launcher antigo

Abra as configurações de App de tela inicial e escolha o launcher personalizado. Confira também se o firmware oferece a categoria HOME usada por este launcher; outras variantes podem resolver Home de outra forma.

## Aplicativos sem rede

Não desative `com.htc.eventuploadservice` nem `com.htc.storeos` nesta configuração: a tentativa de desativá-los interrompeu a conectividade dos aplicativos na unidade documentada.

## HDMI abre “No signal”

Confirme cabo, fonte externa ligada e saída ativa. O teste registrado abriu a atividade nativa sem sinal conectado. Se a tela continuar sem imagem com uma fonte ativa, anote a variante do firmware e não altere serviços do sistema.

## Wallpapers não aparecem

Confirme que os arquivos JPEG/PNG estão dentro de `themes/hy320-glass/wallpapers/`, aplique o tema novamente e reinicie Home. A coleção aceita `.jpg`, `.jpeg`, `.png` e `.webp`, arquivos de até 10 MiB cada.
