# Restaurar o launcher original

O script de instalação deve ser executado com `STOCK_LAUNCHER=none`; isso preserva o pacote do launcher original.

1. Abra as configurações do projetor e escolha o launcher original em Aplicativos → Apps padrão → App de tela inicial (os nomes podem variar por firmware).
2. Confirme que Home abre a tela original e que os aplicativos continuam acessíveis.
3. Opcionalmente, remova o tema com `./tools/theme.sh --reset` antes de desinstalar o launcher personalizado.
4. Para remover o launcher personalizado, use Configurações → Apps → `com.gathin.tvhome` → Desinstalar. Se a opção não estiver disponível, não force comandos de remoção de pacotes do sistema; consulte o mantenedor do firmware.
5. Reinicie o projetor e confirme que a tela inicial original abre.

Não execute `pm disable` contra o launcher original nem remova serviços do fabricante. Esta documentação não cobre restauração de firmware ou recuperação de um aparelho que não inicia.
