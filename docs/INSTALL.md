# Instalação

## Instalador independente (v1.0.0)

Para usar o pacote pronto sem clonar o repositório ou compilar, baixe `HY320-Launcher-Installer-v1.0.0.run` da pasta `Releases/` ou da [Release v1.0.0](https://github.com/Matheus-Monteiro2001/hy320-custom-launcher/releases/tag/hy320-installer-v1.0.0). Ele inclui o launcher deste projeto (versão 3.6, código 15) e o tema `hy320-glass` com a coleção atual de wallpapers. Não inclui aplicativos de terceiros.

Requisitos do computador: Linux ou macOS, Bash, `adb` (Android platform-tools), `tar` e `sha256sum` ou `shasum`. Requisitos do projetor: Android 8 / SDK 26 ou superior, depuração ADB pela rede habilitada e o componente HDMI nativo `com.softwinner.awlivetv`. O endereço e a porta ADB são solicitados durante a execução; o instalador não os armazena. Windows pode usar o procedimento de compilação abaixo via PowerShell.

```sh
chmod +x HY320-Launcher-Installer-v1.0.0.run
./HY320-Launcher-Installer-v1.0.0.run --verify
./HY320-Launcher-Installer-v1.0.0.run
```

`--verify` apenas verifica os arquivos embutidos e não conecta ao projetor. A instalação é interativa e pede confirmação antes de alterar o aparelho. Ela instala/atualiza `com.gathin.tvhome`, aplica o tema, mantém habilitados o launcher original HTC e os serviços HTC de rede caso existam, define o novo launcher como Home e o inicia. Não instala apps de terceiros, altera Wi-Fi, solicita credenciais de contas, usa root, grava firmware ou reinicia o aparelho. Leia [RESTORE.md](RESTORE.md) antes de continuar.

Validação do pacote 1.0.0: sintaxe do script, saída de ajuda, integridade dos arquivos embutidos e SHA-256 foram verificados localmente. A instalação não foi testada no projetor para esta publicação. Isso não confirma compatibilidade com todas as variantes HY320.

O pacote pronto está disponível em [`Releases/`](../Releases/README.md) e na [Release do GitHub](https://github.com/Matheus-Monteiro2001/hy320-custom-launcher/releases/tag/hy320-installer-v1.0.0).

## Compilação e instalação do código-fonte

Leia antes de alterar o dispositivo. O procedimento abaixo usa ADB pela rede local e compila o launcher do código-fonte. O script deve ser chamado com `STOCK_LAUNCHER=none` para não desativar o launcher original.

## Requisitos

- Linux ou macOS com Python 3, JDK 17, Android SDK e platform-tools (`adb`).
- Rede local acessível entre computador e projetor.
- Opções de desenvolvedor e depuração ADB habilitadas no projetor; aceite a chave RSA exibida no aparelho.
- Espaço suficiente para Gradle e Android SDK baixarem dependências de build.

## Passos

1. Baixe ou clone este repositório e abra o terminal na raiz.
2. No projetor, habilite Opções do desenvolvedor e depuração ADB/rede. Consulte o menu do firmware; os nomes variam. Autorize este computador no diálogo apresentado.
3. Instale as dependências Python:

   ```sh
   python3 -m venv tools/venv
   tools/venv/bin/pip install -r tools/requirements.txt
   ```

4. Substitua `IP_DO_PROJETOR` pelo endereço atual mostrado nas configurações de rede do seu aparelho. Não fixe esse endereço no repositório.

   ```sh
   export TV_HOST="IP_DO_PROJETOR"
   ```

5. Compile e instale sem desativar o launcher original:

   ```sh
   STOCK_LAUNCHER=none ./launcher/build-and-install.sh
   ```

6. O script define o launcher personalizado como tela inicial padrão e mantém habilitado o pacote original. O atalho “Launcher” permite abrir o original.
7. Envie o tema (inclui os wallpapers) e reinicie a tela inicial:

   ```sh
   ./tools/theme.sh ./themes/hy320-glass
   ```

8. Confira o atalho “Launcher”, o dock e o menu HDMI. Para confirmar vídeo HDMI, conecte uma fonte ativa e selecione HDMI 1.

## Windows (PowerShell)

Com Android Studio/SDK instalado, use PowerShell na raiz do repositório:

```powershell
py -3 -m venv tools\venv
tools\venv\Scripts\python.exe -m pip install -r tools\requirements.txt
$env:TV_HOST = "IP_DO_PROJETOR"  # substitua pelo endereço atual
.\launcher\build-and-install.ps1 -TvHost $env:TV_HOST -StockLauncher none
.\tools\theme.ps1 -TvHost $env:TV_HOST .\themes\hy320-glass
```

## Reversão do tema

Para remover o tema sem desinstalar o launcher, com o ADB ainda autorizado:

```sh
./tools/theme.sh --reset
```

No Windows PowerShell: `./tools/theme.ps1 -TvHost $env:TV_HOST -Reset`.

A aplicação do tema substitui os arquivos de tema no diretório externo privado do launcher, sem alterar a partição de sistema. Para voltar completamente ao launcher original, siga [RESTORE.md](RESTORE.md).
