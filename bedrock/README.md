# Minecraft Bedrock Dedicated Server

Servidor Survival vanilla com suporte a Behavior Packs e Resource Packs.

## Hospedagem
Este repositório guarda a configuração. O host precisa oferecer Linux/Docker, armazenamento persistente e encaminhamento UDP para a porta 19132. GitHub Actions não é hospedagem contínua.

## Executar com Docker
1. Instale Docker Engine e o plugin Docker Compose no host.
2. Copie `.env.example` para `.env` e personalize.
3. Execute `docker compose up -d`.
4. Consulte os logs com `docker compose logs -f`.

A imagem oficial comunitária itzg/minecraft-bedrock-server baixa e executa o Bedrock Dedicated Server. `VERSION=LATEST` acompanha a versão mais recente disponibilizada pela imagem. Para maior previsibilidade, fixe uma versão depois de validar a compatibilidade dos clientes e addons.

## Addons
Coloque os packs em:
- `data/worlds/Bedrock level/behavior_packs/`
- `data/worlds/Bedrock level/resource_packs/`

Ajuste `world_behavior_packs.json` e `world_resource_packs.json` no diretório do mundo usando os UUIDs e versões exatos de cada `manifest.json`. Não invente UUIDs. Teste um pack por vez e mantenha cópia de segurança do mundo.

## Compatibilidade e segurança
- Atualizações do servidor podem exigir atualização dos clientes e addons.
- Não misture packs sem testar dependências e conflitos de identificadores.
- Mantenha whitelist habilitada e não publique credenciais.
- Faça backup antes de qualquer atualização.
