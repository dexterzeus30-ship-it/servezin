# Implantação na Oracle Cloud

Este guia pressupõe que a conta e a VM sejam administradas por um responsável.

## Criar a VM
- Região: região home da conta.
- Imagem: Ubuntu 24.04 LTS.
- Forma: Ampere A1 Always Free, dentro do limite gratuito total de 2 OCPUs e 12 GB RAM.
- Rede: sub-rede pública e endereço IPv4 público.
- Armazenamento: volume de inicialização dentro da cota Always Free.

A A1 é ARM64. O container itzg inclui Box64 para executar o BDS x86-64, mas isso adiciona custo de CPU e pode ter limitações. Não trate essa configuração como equivalente a x86-64 nativo.

## Abrir portas na VCN
Na regra de entrada da sub-rede/NSG, adicione:
- TCP 19132, origem restrita aos endereços que você espera quando possível.
- UDP 19140-19147, origem 0.0.0.0/0 para conexões dos jogadores.

Se o firewall UFW estiver ativo dentro do Ubuntu, permita as mesmas portas:
- TCP 19132
- UDP 19140:19147

Não abra portas administrativas como SSH para a internet inteira; restrinja o acesso administrativo ao IP do responsável.

## Instalar o projeto
Conecte-se à VM por SSH e execute:

    git clone https://github.com/dexterzeus30-ship-it/servezin.git
    cd serv ezin/bedrock

Corrija o espaço do comando acima: o diretório clonado chama-se serv ezin apenas se renomeado. O caminho correto sem renomear é:

    cd /opt/servezin/bedrock

Para instalação automática de Docker e clone em /opt/servezin, use:

    bash <(curl -fsSL https://raw.githubusercontent.com/dexterzeus30-ship-it/servezin/main/bedrock/scripts/install-ubuntu.sh)

Depois edite /opt/servezin/bedrock/.env e substitua COLOQUE_SEU_GAMERTAG_AQUI pelo gamertag Xbox exato dos jogadores autorizados, separados por vírgula. Não envie esse arquivo ao GitHub.

Inicie:

    cd /opt/servezin/bedrock
    docker compose up -d
    docker compose logs -f

## Conexão
No Minecraft Bedrock, adicione o IPv4 público da VM e a porta 19132. Os clientes precisam estar numa versão compatível com a versão estável do servidor.

## Limitações do plano gratuito
A Oracle pode recuperar VMs Always Free consideradas inativas. Capacidade Ampere também pode estar indisponível na região home. Isso significa que a opção não oferece garantia contratual de 24/7. Faça backups externos periódicos do diretório bedrock/data.
