# Segurança e privacidade

O repositório contém fonte e recursos necessários ao launcher, não uma imagem completa do dispositivo.

- Não há senha, token, conta, Wi-Fi, endereço do projetor, serial, MAC, Android ID ou chave ADB incluídos.
- O `.gitignore` exclui configurações locais, chaves, APK/APKM/AAB, capturas, logs, backups e artefatos de build.
- Gere sua própria chave ADB e aceite-a localmente no projetor. Nunca envie `tools/adbkey`, keystore ou `local.properties`.
- Não distribuímos APKs de Netflix, Stremio, Kodi ou outros aplicativos. Instale-os pela Play Store ou fonte oficial dos respectivos desenvolvedores.
- Mantenha o launcher original e serviços do fabricante habilitados; não use instruções genéricas de debloat de outra variante HY320.
- O launcher pode solicitar permissões Android conforme os recursos habilitados. Revise as permissões no aparelho.

## Licenças

O código derivado do CleanYourTV preserva a licença MIT e avisos existentes. Os recursos de fonte e ícones mantêm seus avisos de licença dentro de `launcher/`. As imagens do tema foram fornecidas pelo proprietário, que afirma tê-las criado; estão creditadas em `themes/hy320-glass/wallpapers/CREDITS.md` e não são cobertas pela licença MIT do código.
