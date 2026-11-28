# Instalação

Leia antes de alterar o dispositivo. O procedimento usa ADB pela rede local e instala um launcher compilado do código-fonte. O script deve ser chamado com `STOCK_LAUNCHER=none` para não desativar o launcher original.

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
