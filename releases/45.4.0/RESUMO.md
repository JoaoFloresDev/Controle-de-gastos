# Meus Gastos 45.4.0 (iOS) — o que entra, o que você decide, como enviar

**Estado em 02/10/2026:** versão `45.4.0` criada na ASC (`PREPARE_FOR_SUBMISSION`), com o texto novo de ASO aplicado nos 29 idiomas e conferido por leitura de volta. **Sem build anexado** — o archive foi parado. Nada disso está no ar: a loja continua servindo a 45.3.1.

## O que entra

### Texto da loja (ASO) — detalhe na aba ASO
- **29 idiomas:** keywords limpas de termos que prometiam o que o app não faz (receita, carteira, poupança, banco, livro-caixa de empresa) e de 24 duplicatas; no máximo 3 palavras novas por idioma; **nenhuma posição do top 50 perdida**.
- **Nome mudou em 2 idiomas, só acrescentando palavra:** alemão `Ausgaben - Haushaltsbuch` → `Ausgaben Haushaltsbuch Budget`; japonês `家計簿 - シンプル支出管理` → `家計簿(かけいぼ) - シンプル支出管理`.
- **Subtitle mudou em 2:** alemão (`Finanzen & Fixkosten verwalten`) e coreano (saiu "rastreio de patrimônio", que o app não faz).
- **Japonês e chinês reconstruídos** (2º e 6º países em impressão, campos estavam pela metade): keywords 51→99 e 47→89, só com termo medido no volume oficial da Apple ou no Astro.
- **`casal` continua no pt-BR** (sua decisão de 01/10). A versão sem `casal` está guardada, sem gatilho.
- **`excel` em 15 idiomas**, com a exceção de marca registrada em seu nome.
- **Descriptions corrigidas em 22 idiomas** — só remoção do que era falso ou lixo: o texto de chat colado no fim da description em inglês ("Tentar novamenteO Claude pode cometer erros…"), "100% grátis" em 13 idiomas (o app tem assinatura), promessa de notificação em 7 (o app não tem notificação) e inglês solto no pt-BR.

### Código (commits no repo do app)
- **Funil de compra** (`eb86dbc`, `db13df5`): o cancelamento da compra passa a ser registrado com o motivo e **sem mostrar erro** (no StoreKit 2 ele chega por outro caminho — corrigido depois de reproduzido no simulador); "iniciou compra" só conta quando a folha da Apple abre; toque que não chega na App Store mostra mensagem de erro em 32 idiomas em vez de não fazer nada; o spinner não some no meio da compra.
- **Ativação** (`5dc6232`): conta só gasto lançado pelo usuário (digitado, widget, sugestão confirmada) — antes contava gasto recorrente que o app insere sozinho.
- **Analytics padronizado com o lab** (`25b5725`, `db13df5`): `feature_used` em 10 pontos de uso; paywall com origem real, plano escolhido, paywall fechado, valor e moeda da compra; fim do envio duplicado com nomes antigos; `(not set)` era o registro automático de tela do Firebase, desligado; 19 parâmetros registrados no GA4 (valem a partir de 01/10).
- **Pedido de avaliação** (`8a41cbb`): só o prompt nativo, ao salvar um gasto, sem pré-pergunta.
- **Correções** (`620782e`, `8aff85a`): categoria sem tradução no orçamento, versão de 2024 nos Ajustes, e o ícone na raiz do Info.plist (sem ele o build não aparece na ASC).

## O que você decide antes de enviar
1. **whatsNew vazio nos 29 idiomas** — a Apple recusa o envio sem ele.
2. **Texto promocional:** está vazio nos 29 idiomas da 45.4.0 — existia em 16 na 45.3.1 e não foi herdado (os outros 13 nunca tiveram); 14 deles repetiam "100% grátis". Restaurar literal reintroduz o risco; só `pl` e `ru` estão limpos. Lista em `aso-pipeline/iterations/2026-09-30_iter-04-…/research/promotional_text_not_inherited.json`.
3. **Age rating → pergunta de redes sociais (`socialMedia`)** sem resposta — bloqueia o envio. O app não tem rede social; a resposta provável é "não", mas a declaração é sua.
4. **(opcional) Parar o A/B 9570de85:** mistura arte nova + tradução + ordem, não vai dar resposta legível até 27/11 e roda em cima da janela de medição deste texto.

## Como enviar
1. **Testar no seu iPhone:** abrir o paywall, iniciar uma compra e **cancelar** (não pode aparecer erro); se der, uma compra de sandbox até o fim.
2. **Archive local** — a tag `release/45.4.0` aponta pra `8aff85a`, antes das correções de compra e analytics: tem que ser refeita no commit atual (`db13df5` ou posterior). Build `45.4.0+42`.
3. Esperar o build ficar `VALID`, anexar à versão 45.4.0.
4. Enviar pra review (você).

## O que não foi verificado
- `purchase_success` com `trial`/`value`/`currency` e `purchase_restored`: o simulador cai no login de sandbox — só no device.
- Medição: com 25 instalações/mês na Alemanha o efeito do texto não se separa do ruído; o pipeline mede por **posição** (D14 1ª leitura, D28 fechamento, contados do dia em que a 45.4.0 ficar à venda). Se as impressões caírem num país no D14, `rollback.py` devolve os campos.
- A appInfo é do app, não da plataforma: o nome/subtitle novos do alemão e do japonês valem também pra listagem do **Mac**.
