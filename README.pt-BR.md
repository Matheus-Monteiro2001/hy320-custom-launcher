# Launcher personalizado para HY320

Personalização reversível do launcher Android TV para a variante do projetor HY320 usada neste projeto. O código parte do [CleanYourTV](https://github.com/Gathin23/cleanyourtv) e mantém o launcher original instalado e disponível.

## O que muda

- Grade de aplicativos com seis colunas e dock translúcido.
- Atalho para abrir o launcher original.
- Carrossel com três papéis de parede criados pelo proprietário, troca a cada dois minutos e transição de um segundo.
- Seletor HDMI encaminhado à atividade HDMI nativa do projetor. A transmissão de vídeo não foi validada com uma fonte HDMI ativa.
- Não grava firmware, não exige root e não inclui aplicativos de terceiros.

## Hardware e validação

A unidade documentada foi observada com Android 11 / SDK 30. O proprietário informou uma entrada HDMI, uma porta USB e uma conexão P2. Existem variantes diferentes vendidas como HY320; consulte [as notas de hardware](docs/HARDWARE.md). O launcher e a atividade HDMI foram usados nessa unidade. Durante a verificação, a atividade HDMI exibiu “No signal”; a exibição das novas imagens foi conferida apenas localmente. Não há benchmark de desempenho.

## Compilar e instalar

Consulte o [tutorial completo](docs/INSTALL.md). Em resumo: instale JDK 17, Android SDK/platform-tools e Python 3; habilite ADB no projetor; crie o ambiente Python; e execute o script com `STOCK_LAUNCHER=none`. O script torna o launcher personalizado o padrão de Home, mas mantém habilitado o pacote original. Troque `TV_HOST` pelo endereço atual do projetor.

```sh
python3 -m venv tools/venv
tools/venv/bin/pip install -r tools/requirements.txt
export TV_HOST="IP_DO_PROJETOR"  # substitua pelo endereço atual na rede local
STOCK_LAUNCHER=none ./launcher/build-and-install.sh
./tools/theme.sh ./themes/hy320-glass
```

As instruções equivalentes para Windows PowerShell estão no [tutorial](docs/INSTALL.md). Os scripts compilam o código-fonte; nenhum APK é distribuído. Leia as etapas de recuperação antes da instalação.

## Estrutura

- `launcher/` — código-fonte Android e Gradle wrapper.
- `tools/` — comunicação ADB e aplicação de temas.
- `themes/hy320-glass/` — layout, temporização e papéis de parede.
- `docs/` — hardware, modificações, instalação, restauração, segurança, validação, problemas conhecidos e fontes dos aplicativos.

## Privacidade e licenças

O repositório não inclui credenciais Wi-Fi, contas, chaves ADB ou de assinatura, IP do projetor, número de série nem APK/APKM. O código do launcher usa licença MIT; os avisos de terceiros foram mantidos. Os três wallpapers estão creditados na pasta, mas não são cobertos pela licença do código. Veja [segurança](docs/SECURITY.md).
