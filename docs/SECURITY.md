# Segurança e privacidade

O repositório contém o código-fonte e um instalador do launcher deste projeto, não uma imagem completa do dispositivo. O arquivo `.run` contém o APK `com.gathin.tvhome` versão 3.6 (código 15), o tema, wallpapers fornecidos pelo proprietário e metadados de verificação. Ele não inclui APKs/APKMs de streaming ou outros aplicativos de terceiros.

- Não há senha, token, conta, Wi-Fi, endereço do projetor, serial, MAC, Android ID ou chave ADB incluídos.
- O `.gitignore` exclui configurações locais, chaves, APK/APKM/AAB soltos, capturas, logs, backups e artefatos de build. A única exceção é o APK próprio do launcher, embutido no instalador independente publicado em `Releases/`.
- Gere sua própria chave ADB e aceite-a localmente no projetor. Nunca envie `tools/adbkey`, keystore ou `local.properties`.
- Não distribuímos APKs de Netflix, Stremio, Kodi ou outros aplicativos. Instale-os pela Play Store ou fonte oficial dos respectivos desenvolvedores.
- O instalador pede o host/IP e a porta ADB no momento da execução; eles não estão gravados no arquivo. O checksum publicado permite verificar que o download corresponde ao artefato da versão.
- Mantenha o launcher original e serviços do fabricante habilitados; não use instruções genéricas de debloat de outra variante HY320.
- O launcher pode solicitar permissões Android conforme os recursos habilitados. Revise as permissões no aparelho.

## Licenças

O código derivado do CleanYourTV preserva a licença MIT e avisos existentes. Os recursos de fonte e ícones mantêm seus avisos de licença dentro de `launcher/`. As imagens do tema foram fornecidas pelo proprietário, que afirma tê-las criado; estão creditadas em `themes/hy320-glass/wallpapers/CREDITS.md` e não são cobertas pela licença MIT do código.
