Autor: Jesiel

🌐 NetDiag.ps1: Ferramenta de Diagnóstico de Rede Local
+ Uma ferramenta de linha de comando (CLI) em PowerShell projetada para MSP (Managed Service Providers) e equipes de suporte de TI, que automatiza a coleta de dados de rede e a execução de testes de conectividade comuns em sistemas Windows.

+ O objetivo principal é acelerar a fase inicial de solução de problemas de conectividade do usuário final, fornecendo uma saída de console clara e, opcionalmente, um arquivo de log para documentação de tickets.

✨ Funcionalidades
+ Coleta de Configuração Local: Exibe informações essenciais do ipconfig /all (Endereço IPv4, Servidores DNS, Gateway Padrão).

+ Teste de Conectividade: Executa testes de Ping e TraceRoute contra um host de destino (padrão ou definido pelo usuário).

+ Teste de Porta TCP (Opcional): Permite verificar a acessibilidade de uma porta TCP específica no host de destino (ex: 3389 para RDP, 443 para HTTPS).Modo Rápido: Oferece uma opção para pular o TraceRoute, reduzindo o tempo de execução.Exportação de Log (Opcional): Compila os resultados dos testes principais em um arquivo CSV para fácil anexação a tickets de suporte.

🚀 Como Usar📋 
Pré-requisitosO script requer apenas o PowerShell 3.0 ou superior (presente na maioria das versões modernas do Windows).

🖥️ ExecuçãoPara executar o script, abra o PowerShell, navegue até o diretório onde o arquivo NetDiag.ps1 está salvo e use a sintaxe abaixo:
PowerShell.\NetDiag.ps1 [OPÇÕES]

⚙️ Parâmetros
O script suporta os seguintes parâmetros opcionais: 

Parâmetro,    Tipo,   Descrição,      Exemplo de Uso
-TargetHost,  String, O nome do host ou endereço IP a ser testado. Padrão: 8.8.8.8 (Google DNS).,"-TargetHost ""servidor.local"""

-TestPort,  Int,    O número da porta TCP para verificar a acessibilidade no TargetHost.,-TestPort 443

-QuickMode, Switch, "Um flag que, quando presente, ignora a execução do TraceRoute para diagnósticos mais rápidos.",-QuickMode

-ExportToCSV,Switch,"Um flag que, quando presente, exporta o log de resultados para um arquivo CSV.",-ExportToCSV


💡Exemplos de Uso
1. Diagnóstico PadrãoRoda o diagnóstico completo contra o servidor DNS do Google (8.8.8.8).PowerShell.\NetDiag.ps1
2. Teste de Conectividade do Servidor RDPRoda o diagnóstico contra o servidor principal do cliente (DC-CLIENTE) e verifica se a porta 3389 (RDP) está aberta.PowerShell.\NetDiag.ps1 -TargetHost "DC-CLIENTE" -TestPort 3389
3. Diagnóstico Rápido com Exportação de LogRoda um teste de conectividade rápido (sem TraceRoute) contra um endereço VPN e salva o resultado para documentação.PowerShell.\NetDiag.ps1 -TargetHost "vpn.empresa.com" -QuickMode -ExportToCSV
O arquivo CSV será gerado no mesmo diretório com um nome contendo data e hora, como NetDiag_Result_20251126_103000.csv.

🤝 ContribuiçõesSinta-se à vontade para propor melhorias, adicionar mais testes de diagnóstico (como testes de DNS ou latência) ou corrigir bugs através de Pull Requests!
