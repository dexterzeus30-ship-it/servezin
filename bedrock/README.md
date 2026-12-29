# Minecraft Bedrock Dedicated Server

Servidor Survival com poucos addons, priorizando estabilidade e baixo consumo.

## Hospedagem escolhida para teste: Oracle Cloud Always Free

A opção gratuita mais próxima do objetivo 24/7 é uma VM Ampere A1 Always Free com Ubuntu 24.04, até 2 OCPUs e 12 GB de RAM. A conta gratuita também oferece armazenamento em blocos elegível. A disponibilidade de capacidade depende da região.

**Limitações importantes:**
- O BDS oficial para Linux é x86-64; a imagem Docker multi-arquitetura usa Box64 para executar o binário em ARM64. Isso adiciona sobrecarga e não equivale a uma máquina x86 nativa.
- A Oracle pode recuperar instâncias Always Free consideradas inativas. Portanto, nenhum uptime 24/7 é garantido.
- A conta Oracle normalmente exige telefone e cartão para verificação. Como o administrador do projeto é menor de idade, um responsável deve criar e administrar a conta, seguindo os termos da Oracle. Não compartilhe dados de pagamento no GitHub.
- Se o requisito principal for estabilidade absoluta, um host gratuito com suspensão ou uma VM ARM sujeita a recuperação não atende perfeitamente. Um plano pago ou computador x86 próprio seria mais previsível.

## Rede Bedrock atual

Para BDS 26.70+ com NetherNet, o servidor usa por padrão a porta compartilhada configurada em server-port para sinalização TCP e tráfego UDP. Este projeto publica TCP 19132 e UDP 19132. A versão atual do BDS também permite anunciar endereços públicos e mapeamentos quando uma rede realmente exige isso; não fixamos uma faixa UDP extra sem necessidade.

Abra TCP 19132 e UDP 19132 no firewall da VM e nas regras de entrada da VCN da Oracle.

## Preparar
1. Clone este repositório numa VM Ubuntu 24.04 x86-64 ou ARM64.
2. Entre em bedrock/.
3. Copie .env.example para .env.
4. Substitua COLOQUE_SEU_GAMERTAG_AQUI pelo gamertag Xbox exato dos jogadores autorizados, separados por vírgula.
5. Execute docker compose up -d.
6. Veja os logs com docker compose logs -f.

A imagem itzg/minecraft-bedrock-server:stable acompanha a linha estável do container. VERSION=LATEST baixa a versão estável mais recente do BDS quando o container inicia. Atualize os clientes Bedrock para uma versão compatível com o servidor.

## Addons
Coloque primeiro apenas um addon pequeno e compatível em:
- data/worlds/Bedrock level/behavior_packs/
- data/worlds/Bedrock level/resource_packs/

Ative-o em world_behavior_packs.json e world_resource_packs.json usando UUIDs e versões reais do manifest.json. Faça backup antes de cada alteração. Não misture addons sem testar dependências e identificadores.

## Segurança e manutenção
- Mantenha a allowlist ativada.
- Não publique o arquivo .env, o mundo, chaves ou credenciais.
- Faça backup periódico de data/.
- Não atualize o servidor automaticamente enquanto os jogadores estiverem online; faça backup e teste a compatibilidade primeiro.
