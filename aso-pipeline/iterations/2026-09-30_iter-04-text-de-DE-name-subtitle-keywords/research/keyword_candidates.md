# Meus Gastos / My Expenses (6502218501) — iter-04 · name + subtitle + keywords · leitura por posição (gates reprovados, override) · 29 locales (base `en-US` `es-ES` `pt-BR` + top-2 `de-DE` · 2º slot sem tráfego)

> Aprovação da **45.4.0** (`61e6fb32`, PREPARE_FOR_SUBMISSION). Antes = 45.3.1 no ar (`137699c4` / appInfo `1c8c1360`). Depois = lido por GET da 45.4.0 e da appInfo editável `cbd87354` em 02/10/2026. Modo **contido**: nada novo é proposto aqui — o relatório é do que já está na 45.4.0.

## 📄 Resultado final — 29 locales (antes → depois, chars)

| Locale | inst `1*`/90d | Name /30 | Subtitle /30 | Keywords /100 | O que muda |
| --- | --- | --- | --- | --- | --- |
| **de-DE** | 64 | 24 → **29** | 27 → **30** | 97 → **99** | **NAME** · **SUB** · KW: −`konto` −`bilanz` −`fixkosten` (→SUB) · +`widget` +`offline` +`kostenlos` |
| **pt-BR** | 161 | 30 | 28 | 97 → **98** | KW: −`contas` · +`offline` |
| **en-US** | 19 | 30 | 30 | 100 → **80** | KW: −`money` −`savings` −`control` −`personal` −`financial (2ª)` −`easy` · +`category` +`offline` +`spending` |
| **ja** | 27 | 14 → **20** | 13 | 47 → **99** | **NAME** · KW: −`収支` −`節約` −`予算` −`かけいぼ` (→NAME) −`貯金` · +13 tokens (reconstrução) |
| **zh-Hans** | 5 | 11 | 12 | 48 → **89** | KW: −`收支` −`财务` −`钱包` −`理财app` −`月账单` −`省钱` · +15 tokens (reconstrução) |
| **ko** | 2 | 15 | 15 → **13** | 46 → **25** | **SUB** · KW: −10 tokens (`생활비` →SUB) · +`카테고리` +`오프라인` +`그래프` |
| fr-FR | 27 | 25 | 25 | 99 → **75** | KW: −`compte` −`suivi` −`economie` −`salaire` −`facture` −`ecologie` · +`categorie` +`excel` +`widget` |
| tr | 17 | 26 | 25 | 89 → **61** | KW: −8 tokens · +`aylik` +`kategori` +`widget` |
| it | 12 | 26 | 27 | 95 → **73** | KW: −`bilancio` −`risparmio` −`conto` −`denaro` −`budget` −`carta` · +`categoria` +`widget` +`fisse` |
| ar-SA | 10 | 25 | 22 | 77 → **63** | KW: −`ميزانية` −`محفظة` −`حساب` −`راتب` −`فواتير` · +`شهرية` +`فئات` +`يومية` |
| es-MX | 10 | 28 | 28 | 100 → **89** | KW: −`dinero` −`financiero` −`ingreso` −`pagar` −`expensas` · +`categoria` +`recurrentes` +`mensual` |
| id | 10 | 30 | 30 | 92 → **49** | KW: −9 tokens · +`kategori` +`excel` +`offline` |
| vi | 9 | 27 | 28 | 77 → **96** | KW: −`tiền` · 13 sílabas rejuntadas em 6 palavras · +`danh mục` +`widget` +`cố định` |
| es-ES | 8 | 28 | 28 | 100 → **92** | KW: −`dinero` −`financiero` −`ingreso` −`pagar` · +`categoria` +`offline` +`excel` |
| hi | 7 | 26 | 27 | 94 → **98** | KW: −`सेविंग्स` −`खाता` −`बचत` · +`मासिक` +`कैटेगरी` +`फिक्स्ड` |
| ru | 6 | 26 | 29 | 86 → **78** | KW: −`цели` −`планирование` −`кошелек` −`сбережения` · +`категории` +`оффлайн` +`постоянные` |
| nl-NL | 4 | 27 | 28 | 99 → **100** | KW: −`kasboek` −`administratie` · +`widget` +`overzicht` +`vaste` |
| fi | 3 | 27 | 29 | 82 → **98** | KW: −`laskuri` −`pdf` · +`kategoria` +`kuukausi` +`kiinteat` |
| he | 3 | 24 | 23 | 72 → **87** | KW: −`יעדים` · +`אופליין` +`קבועות` +`תקציב` |
| no | 3 | 23 | 25 | 90 → **98** | KW: −`økonomi` −`regnskap` · +`offline` +`manedlig` +`daglige` |
| uk | 3 | 27 | 27 | 92 → **92** | KW: −`гаманець` −`планування` −`цілі` · +`постійні` +`щомісячні` +`excel` |
| ms | 2 | 27 | 28 | 89 → **96** | KW: −`wang` −`simpanan` · +`bulanan` +`tetap` +`widget` |
| pl | 2 | 28 | 28 | 90 → **93** | KW: −`pieniądze` −`planowanie` · +`stale` +`miesieczne` +`widget` |
| hu | 1 | 23 | 21 | 93 → **95** | KW: −`pénz` −`tervező` −`célok` · +`excel` +`havi` +`kategoria` |
| sv | 1 | 28 | 30 | 88 → **93** | KW: −`spara` −`sparande` −`mål` · +`kategori` +`widget` +`dagliga` |
| cs | 0 | 27 | 30 | 88 → **94** | KW: −`úspory` −`cíle` −`platby` · +`excel` +`pravidelne` +`mesicni` |
| da | 0 | 28 | 29 | 94 → **87** | KW: −`regnskab` −`finans` −`planlægning` · +`widget` +`faste` +`offline` |
| el | 0 | 26 | 28 | 88 → **96** | KW: −`ταμείο` −`στόχοι` · +`offline` +`μηνιαια` +`παγια` |
| th | 0 | 26 | 27 | 65 → **67** | KW: −`ออมเงิน` −`ประหยัด` −`บัญชี` · +`หมวดหมู่` +`รายเดือน` +`ประจำ` |

**Posição em jogo (o que o João olha primeiro):**

- **214 posições ≤#50 nos 29 locales; caem 6, todas MISMATCH** — `monatliche bilanz` **#1**, `konto ausgaben` #29, `haushaltskonto` #41 (de-DE) · `tabungan bulanan` #28, `buku kas` #43 (id) · `सेविंग्स` **#6** (hi). Nenhuma posição FIT ou PARTIAL sai.
- **de-DE** (alvo): `ausgaben kategorien` **#2** → #1 · `ausgabenkontrolle` **#6** → top-3 · `budget kategorien` #11 / `budget pro kategorie` #13 / `budget kontrolle` #26 → top-5 · `fixkosten verwalten` **#8** → top-5, até D28.
- **pt-BR** (37% das instalações): **47 de 47** posições ≤#50 seguem cobertas — `casal` e `compartilhados` ficam (decisão do João, 01/10). Única aposta: `offline`.
- **ja / zh-Hans** reconstruídos em 01/10 (aprovado): ja `シンプル支出管理` #23 e o subtitle **#5** intactos, `かけいぼ` (volume oficial 60) sobe pro NAME; zh-Hans `简单家庭账本` **#2**, `家庭账本` #29 intactos, `日常开销记录` #44 → top-10.
- Medição **direcional**: DE tem 25 instalações `1*`/30d (piso 100) e 2 avaliações — os dois gates reprovaram e rodaram sob override do João (30/09). D0 = dia em que a 45.4.0 ficar READY_FOR_SALE.

### Locales — base 3 + top-2 por instalações `1*` 90d (`research/locales.json`)

| papel | locale | países | inst `1*`/90d | share (de 439) |
| --- | --- | --- | --- | --- |
| base | `en-US` (primário) | US + 15 | 19 | 4,3% |
| base | `es-ES` | ES | 8 | 1,8% |
| base | `pt-BR` | BR | 161 | 36,7% |
| **top-2 #1** | `de-DE` | DE 46 · AT 11 · CH 7 | 64 | 14,6% |
| **top-2 #2** | — | — | — | sem tráfego suficiente (`fr-FR` e `ja` empatam em 27, abaixo do piso 30) |

Escopo real = **29 locales** (João, 30/09: "todos os idiomas da loja"). Seção GOLD completa para `de-DE`, `pt-BR`, `en-US`, `ja`, `zh-Hans`, `ko`; compacta para os outros 23. Pop = Astro (5 = desconhecido, nunca volume); **Volume oficial** = Apple Ads insights (`keyword_popularity_<cc>_2026-10-02.json`, `apple_popularity_<locale>_2026-10-01.json`): número = `apple-official`, `< corte oficial` = `apple-below-cutoff` (teto, não zero), `não medido` = sem consulta neste storefront.

---

# 🇩🇪 de-DE — alvo primário (64 inst `1*`/90d · 2 avaliações · 29 posições ≤#50)

## 📐 Diff visual — antes / depois (de-DE)

### Name (MUDA)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| <span style="color:#3b82f6">Ausgaben</span> <span style="color:#dc3545">-</span> <span style="color:#3b82f6">Haushaltsbuch</span> | <span style="color:#3b82f6">Ausgaben</span> <span style="color:#3b82f6">Haushaltsbuch</span> <span style="color:#28a745">Budget</span> |
| 24/30 chars · separador `-` + 2 cabeças | 29/30 chars · `Budget` sobe 3×→7× · `-` sai (tokeniza igual ao espaço) |

### Subtitle (MUDA)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| <span style="color:#dc3545">Budget</span> & <span style="color:#3b82f6">Finanzen</span> <span style="color:#3b82f6">verwalten</span> | <span style="color:#3b82f6">Finanzen</span> & <span style="color:#28a745">Fixkosten</span> <span style="color:#3b82f6">verwalten</span> |
| 27/30 chars · `Budget` aqui a 3× | 30/30 chars · `Fixkosten` sobe 1×→3× · `verwalten` fica (#8/#15/#42) |

### Keywords (MUDA)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| <span style="color:#3b82f6">kosten</span>,<span style="color:#dc3545">konto</span>,<span style="color:#3b82f6">planer</span>,<span style="color:#3b82f6">monatsbudget</span>,<br><span style="color:#dc3545">bilanz</span>,<span style="color:#3b82f6">haushalt</span>,<span style="color:#3b82f6">einkauf</span>,<span style="color:#dc3545">fixkosten</span>,<br><span style="color:#3b82f6">kontrolle</span>,<span style="color:#3b82f6">kategorien</span>,<span style="color:#3b82f6">statistik</span> | <span style="color:#3b82f6">monatsbudget</span>,<span style="color:#3b82f6">kontrolle</span>,<span style="color:#3b82f6">kategorien</span>,<span style="color:#3b82f6">kosten</span>,<br><span style="color:#3b82f6">planer</span>,<span style="color:#3b82f6">statistik</span>,<span style="color:#3b82f6">haushalt</span>,<span style="color:#28a745">widget</span>,<br><span style="color:#28a745">offline</span>,<span style="color:#28a745">kostenlos</span>,<span style="color:#3b82f6">einkauf</span> |
| 97/100 chars · 11 tokens · 100% load-bearing · 2 MISMATCH (`konto`, `bilanz`) | 99/100 chars · 11 tokens · −2 MISMATCH · `fixkosten` foi pro SUB · +3 apostas |

---

## 🏷 NAME — `Ausgaben - Haushaltsbuch` → `Ausgaben Haushaltsbuch Budget` (MUDA)

| Palavra | Pop | Diff | Rank atual | Volume oficial | Decisão |
| --- | --- | --- | --- | --- | --- |
| `Ausgaben` | 48 | 55 | #207 | < corte oficial | **Mantém** (pos. 1) — 10 posições ≤#50, melhor **#2** (`ausgaben kategorien`, `ausgaben statistik`). Solo #207 contra Monee/MoneyStats/Finanzguru (10k-127k avaliações): a cabeça não se compra; a composição é o ativo. |
| `-` | — | — | — | — | **Sai** — a Apple tokeniza em não-alfanumérico; `-` e espaço geram os mesmos tokens. Troca neutra pro índice, libera 2 chars. |
| `Haushaltsbuch` | 61 | 59 | #51 | **56** oficial | **Mantém** — 4 posições ≤#50, melhor **#4** (`haushaltsbuch kategorien`); `haushaltsbuch kostenlos` (volume oficial **59**) está #54. |
| `Budget` | 52 | 58 | OUT | **51** oficial | **Entra (SUB → NAME, 3× → 7×)** — sustenta `budget kategorien` #11, `budget pro kategorie` #13, `budget kontrolle` #26 → alvo top-5 nas três até D28. |

**Veredito:** as duas cabeças ficam na mesma ordem; o NAME ganha `Budget` a 7× sem perder token.

---

## 🏷 SUBTITLE — `Budget & Finanzen verwalten` → `Finanzen & Fixkosten verwalten` (MUDA)

### Análise palavra por palavra do atual

| Palavra | Pop | Diff | Rank atual | Volume oficial | Situação |
| --- | --- | --- | --- | --- | --- |
| `Budget` | 52 | 58 | OUT | **51** oficial | Subiu pro NAME; ficar aqui seria duplicata exata do NAME. |
| `Finanzen` | 58 | 67 | OUT | **56** oficial | 0 posições ≤#50; cola da frase e único lugar onde o conceito vive. |
| `verwalten` | — | — | — | < corte oficial | 3 posições: `fixkosten verwalten` **#8**, `ausgaben verwalten` #15, `kosten verwalten` #42 — protegido. |

### Subtitle: SAIU / ENTROU / MUDOU

**🔴 SAIU:**

| Palavra | Por quê |
| --- | --- |
| `Budget` | Foi pro NAME (7×). As 3 posições que sustenta seguem cobertas, com peso maior. |

**🔄 MUDOU DE LUGAR (keywords → subtitle):**

| Palavra | Pop | Diff | Rank | Antes | Depois | Por quê |
| --- | --- | --- | --- | --- | --- | --- |
| `Fixkosten` | 10 | 42 | #53 | keywords (1×) | subtitle (3×) | 4 posições: `fixkosten verwalten` **#8** → top-5 · `monatliche fixkosten` #12 → top-10 · `fixkosten planer` #31 · `fixkosten app` #41; solo #53 → top-40. É a palavra da UI alemã do app (`fixedExpenses`). |

**🔄 MANTÉM:** `Finanzen` (volume oficial **56**), `verwalten`, `&`.

---

## 🔑 KEYWORDS FIELD

### 🔴 SAIU

| Termo | Pop | Diff | Rank (solo) | Volume oficial | Por quê |
| --- | --- | --- | --- | --- | --- |
| `konto` | 24 | 70 | OUT | < corte oficial | MISMATCH (o app não tem conta/carteira, N18). Cai `konto ausgaben` #29 e `haushaltskonto` #41 — trade-off nomeado. |
| `bilanz` | 11 | 38 | #104 | < corte oficial | MISMATCH (Bilanz = receita × despesa; o app só registra despesa, N3). **Cai `monatliche bilanz` #1** (SERP de 5 resultados, pop no piso) e `bilanz` #104 — trade-off nomeado. |
| `fixkosten` | 10 | 42 | #53 | < corte oficial | Não é perda: subiu pro SUBTITLE (1× → 3×), as 4 posições seguem cobertas. |

### 🟢 ENTROU

| Termo | Pop | Diff | Rank (solo) | Volume oficial | Por quê |
| --- | --- | --- | --- | --- | --- |
| `widget` | — | — | — | **61** oficial (productivity) | Completa `ausgaben widget` (d=13), `haushaltsbuch widget` (d=19), `budget widget` (d=39) com a cabeça no NAME → hoje OUT, alvo top-20 até D28. Mesmo mecanismo já dá **#1** em cs/el/hu. |
| `offline` | — | — | — | **64** oficial (games) | Completa `ausgaben offline` (d=11), `haushaltsbuch offline` (d=13) → hoje OUT, alvo top-20. Volume oficial 64 é da cabeça genérica (gênero Games), não da composição. |
| `kostenlos` | — | — | — | < corte oficial | Alimenta `haushaltsbuch kostenlos` (volume oficial **59**, hoje #54 → alvo #38-45) e `ausgaben kostenlos` (#104 → top-50). Só a 1×: é token, não alegação (core + export são grátis). |

### 🔄 MANTÉM

| Termo | Pop | Diff | Rank (solo) | Volume oficial | Por quê |
| --- | --- | --- | --- | --- | --- |
| `monatsbudget` | 9 | 13 | #28 | < corte oficial | sustenta 7 posições ≤#50 (melhor #11); token protegido, não sai |
| `kontrolle` | — | — | — | < corte oficial | sustenta 5 posições ≤#50 (melhor **#6**); token protegido, não sai |
| `kategorien` | — | — | — | < corte oficial | sustenta 4 posições ≤#50 (melhor **#2**); token protegido, não sai |
| `kosten` | desc. | 62 | OUT | < corte oficial | sustenta 4 posições ≤#50 (melhor #12); token protegido, não sai |
| `planer` | 58 | 59 | OUT | < corte oficial | sustenta 4 posições ≤#50 (melhor #31); token protegido, não sai |
| `statistik` | — | — | — | < corte oficial | sustenta 2 posições ≤#50 (melhor **#2**); token protegido, não sai |
| `haushalt` | 7 | 53 | #63 | < corte oficial | sustenta 3 posições ≤#50 (melhor #35); token protegido, não sai |
| `einkauf` | 22 | 77 | OUT | < corte oficial | sustenta 1 posição ≤#50 (melhor #13); token protegido, não sai |

## 📄 Resultado final (de-DE)

```
NAME (MUDA):
Ausgaben Haushaltsbuch Budget                                         (29/30)

SUBTITLE (MUDA):
Finanzen & Fixkosten verwalten                                        (30/30)

KEYWORDS (MUDA):
monatsbudget,kontrolle,kategorien,kosten,planer,statistik,haushalt,widget,offline,kostenlos,einkauf  (99/100)
```

### Cobertura por cluster (peso composto)

| Cluster | name (×7) | subtitle (×3) | keywords (×1) | Peso |
| --- | --- | --- | --- | --- |
| Ausgaben (cabeça) | Ausgaben | — | kontrolle, kategorien, statistik (composição) | 7× + 1× |
| Haushaltsbuch | Haushaltsbuch | — | haushalt | 7× + 1× |
| Budget | **Budget** (era 3×) | — | monatsbudget | **7× + 1×** (era 3× + 1×) |
| Fixkosten | — | **Fixkosten** (era 1×) | — | **3×** (era 1×) |
| Verwalten / Kosten | — | verwalten | kosten, planer | 3× + 1× |
| Features | — | — | widget, offline, kostenlos | 1× (novo) |

## 🎯 Hipótese formal (de-DE)

> **If** o NAME alemão passar a `Ausgaben Haushaltsbuch Budget` (29/30), o SUBTITLE a `Finanzen & Fixkosten verwalten` (30/30) e o KEYWORDS trocar `konto`/`bilanz` (MISMATCH) por `widget`/`offline`/`kostenlos` (99/100),
>
> **then** até D28: ≥ 6 dos 11 DOMINATE alemães na posição-alvo (conservador) ou ≥ 8 (bold) — `ausgaben kategorien` #2→#1, `ausgabenkontrolle` #6→top-3, `budget kategorien` #11→top-5, `budget pro kategorie` #13→top-5, `budget kontrolle` #26→top-5, `haushaltsbuch monatlich` #33→top-10, `kosten verwalten` #42→top-10, `kosten kontrolle` #48→top-10 — e nenhuma das 26 posições protegidas some,
>
> **because** `Budget` vai de 3× pra 7× nas 3 composições que já rankeia, `Fixkosten` de 1× pra 3× nas 4 dele, e as 3 apostas completam composições cuja cabeça já está no NAME; os únicos chars pagos vieram de 2 tokens MISMATCH.

## ⚠️ Riscos (de-DE)

1. **`monatliche bilanz` #1 some** (e `konto ausgaben` #29, `haushaltskonto` #41). As três são MISMATCH; perda nomeada, não acidente.
2. **`Budget` pode não ganhar nada a 7×** se a Apple já creditava o stem via `monatsbudget`. Oráculo: `budget kategorien` parado em #11 no D14 → `Budget` volta ao subtitle por PATCH.
3. **Separador `-` → espaço**: assumido neutro. Se não for, as 4 posições de `haushaltsbuch` mexem já no D7.
4. **`kostenlos` × paywall**: defensável só como token (core + export grátis). Se a review apontar 2.3.1, sai da lista alemã no mesmo PATCH.
5. A appInfo é do app: aprovada a `cbd87354`, o NAME/SUBTITLE alemão vale também na listagem macOS.

---

# 🇧🇷 pt-BR — 37% das instalações (161 inst `1*`/90d · 18 avaliações · 47 posições ≤#50)

## 📐 Diff visual — antes / depois (pt-BR)

### Name (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Meus Gastos: Contas e Despesas` | `Meus Gastos: Contas e Despesas` |
| 30/30 chars · 4 cabeças · token em 32 das 47 posições | 30/30 chars · igual |

### Subtitle (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Finanças do casal e pessoais` | `Finanças do casal e pessoais` |
| 28/30 chars · `casal` = 21 posições, todas MISMATCH | 28/30 chars · fica por decisão do João (01/10) |

### Keywords (MUDA)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| <span style="color:#3b82f6">compartilhados</span>,<span style="color:#dc3545">contas</span>,<span style="color:#3b82f6">economias</span>,<span style="color:#3b82f6">planilha</span>,<br><span style="color:#3b82f6">orcamento</span>,<span style="color:#3b82f6">diario</span>,<span style="color:#3b82f6">mensais</span>,<span style="color:#3b82f6">categorias</span>,<br><span style="color:#3b82f6">fixas</span>,<span style="color:#3b82f6">resumo</span>,<span style="color:#3b82f6">extrato</span> | <span style="color:#3b82f6">diario</span>,<span style="color:#3b82f6">mensais</span>,<span style="color:#3b82f6">categorias</span>,<span style="color:#3b82f6">extrato</span>,<br><span style="color:#3b82f6">fixas</span>,<span style="color:#3b82f6">resumo</span>,<span style="color:#3b82f6">orcamento</span>,<span style="color:#3b82f6">economias</span>,<br><span style="color:#3b82f6">compartilhados</span>,<span style="color:#3b82f6">planilha</span>,<span style="color:#28a745">offline</span> |
| 97/100 chars · 11 tokens · 1 dup exata do NAME (`contas`) | 98/100 chars · 11 tokens · −dup · +1 aposta (`offline`) · resto reordenado por front-loading |

---

## 🏷 NAME — `Meus Gastos: Contas e Despesas` (mantém)

| Palavra | Pop | Diff | Rank atual | Volume oficial | Decisão |
| --- | --- | --- | --- | --- | --- |
| `Meus` | — | — | — | < corte oficial (via `meus gastos`) | **Mantém** — 1 posição: `meus gastos diarios` **#1**. |
| `Gastos` | 38 | 63 | OUT | < corte oficial | **Mantém** — ENGINE: 18 posições ≤#50, melhor **#1** (`resumo de gastos`, `gastos mensais por categoria`). |
| `Contas` | 55 | 79 | OUT | **52** oficial | **Mantém** — 7 posições, melhor **#1**; volume oficial 52. É o NAME que segura essas posições, por isso a cópia do keywords pôde sair. |
| `Despesas` | 52 | 48 | OUT | < corte oficial | **Mantém** — 9 posições, melhor **#2** (`despesas por categoria`). |

**Veredito:** algum token do NAME entra em 32 das 47 posições ≤#50. Intocado.

---

## 🏷 SUBTITLE — `Finanças do casal e pessoais` (mantém — decisão do João, 01/10)

| Palavra | Pop | Diff | Rank atual | Volume oficial | Decisão |
| --- | --- | --- | --- | --- | --- |
| `Finanças` | 52 | 62 | OUT | < corte oficial | **Mantém** — 4 posições, melhor **#3**; `gastos finanças` #19 (FIT) sobrevive sem o cluster. `finanças pessoais` tem volume oficial **57**. |
| `do` | — | — | — | < corte oficial (via `gastos do casal`) | **Mantém** — 7 posições, melhor **#4**, todas dependentes de `casal`. |
| `casal` | 54 | 55 | OUT | **52** oficial (lifestyle) | **Mantém por decisão** — 21 posições, melhor **#1** (`gastos mensais casal`, `contas mensais casal`); **todas MISMATCH** (o app não tem conta a dois: `CardModel` sem pessoa, Firestore por `userId`). Volume oficial 52, gênero Lifestyle. |
| `pessoais` | desc. | 19 | OUT | < corte oficial | **Mantém** — 2 posições (#3), ambas do cluster. |

**Por que fica:** as 40 posições do cluster (`casal` 21, `compartilhados` 9, `do` 7, `planilha` 3) trazem tráfego hoje, no único locale com massa de avaliação. Custo aceito por escrito: promessa sem feature (risco de nota no BR e App Review 2.3.1).

**Alternativa guardada (não aplicada, sem recomendação):** `proposed/variants/sem-casal/pt-BR/` — SUBTITLE `Finanças pessoais e categorias`, KEYWORDS `diario,mensais,extrato,fixas,resumo,orcamento,economias,controle,recorrentes,offline,excel,grafico`. Gatilhos de reabertura registrados em `meta.json > decisions_by_joao.casal_pt_BR` (nota do BR virar gargalo medido, ou o app ganhar modo casal). Se entrar, entra inteira.

---

## 🔑 KEYWORDS FIELD

### 🔴 SAIU

| Termo | Pop | Diff | Rank (solo) | Volume oficial | Por quê |
| --- | --- | --- | --- | --- | --- |
| `contas` | 55 | 79 | OUT | **52** oficial | Duplicata exata do NAME. As 7 posições (`gastos contas` **#2**, `contas mensais casal` **#1**…) seguem sustentadas pelo NAME a 7×. |

### 🟢 ENTROU

| Termo | Pop | Diff | Rank (solo) | Volume oficial | Por quê |
| --- | --- | --- | --- | --- | --- |
| `offline` | 69 | 64 | OUT | **64** oficial (entertainment) | Completa `financas pessoais offline` (d=5), `controle de gastos offline` (d=23), `gastos offline` (d=33) → hoje OUT, alvo top-20 até D28. Volume oficial 64 é da cabeça genérica (gênero Entertainment). Única aposta: sobravam 3 chars. |

### 🔄 MANTÉM

| Termo | Pop | Diff | Rank (solo) | Volume oficial | Por quê |
| --- | --- | --- | --- | --- | --- |
| `diario` | — | — | — | **59** oficial (productivity) | 4 posições, 3 FIT: `meus gastos diarios` **#1**, `despesas diárias` #13, `diário gastos` #28. Protegido. |
| `mensais` | — | — | — | < corte oficial | sustenta 6 posições ≤#50 (melhor **#1**); token protegido, não sai |
| `categorias` | desc. | 37 | OUT | < corte oficial | sustenta 6 posições ≤#50 (melhor **#1**); token protegido, não sai |
| `extrato` | desc. | 44 | #73 | < corte oficial | sustenta 3 posições ≤#50 (melhor **#2**); token protegido, não sai |
| `fixas` | — | — | — | < corte oficial | sustenta 3 posições ≤#50 (melhor **#3**); token protegido, não sai |
| `resumo` | — | — | — | < corte oficial | sustenta 1 posição ≤#50 (melhor **#1**); token protegido, não sai |
| `orcamento` | — | — | — | < corte oficial | sustenta 4 posições ≤#50 (melhor **#10**); token protegido, não sai |
| `economias` | desc. | 49 | OUT | < corte oficial | 4 posições; a FIT `economias mensais` #17 sobrevive sozinha. Protegido. |
| `compartilhados` | — | — | — | < corte oficial | 9 posições ≤#50 (melhor **#1** `planilha compartilhada`, **#2** `gastos compartilhados`), todas MISMATCH do cluster — fica por decisão do João (01/10). |
| `planilha` | 60 | 62 | OUT | **59** oficial (business) | 3 posições (melhor **#1** `planilha compartilhada`), MISMATCH do cluster; volume oficial **59** (gênero Business) — fica por decisão. |

## 📄 Resultado final (pt-BR)

```
NAME (UNCHANGED):
Meus Gastos: Contas e Despesas                                        (30/30)

SUBTITLE (UNCHANGED):
Finanças do casal e pessoais                                          (28/30)

KEYWORDS (MUDA):
diario,mensais,categorias,extrato,fixas,resumo,orcamento,economias,compartilhados,planilha,offline  (98/100)
```

### Cobertura por cluster

| Cluster | name (×7) | subtitle (×3) | keywords (×1) | Peso |
| --- | --- | --- | --- | --- |
| Gastos / Despesas (cabeça) | Gastos, Despesas | — | diario, mensais, extrato, resumo | 7× + 1× |
| Contas | Contas | — | — (cópia saiu) | 7× |
| Categorias / orçamento | — | — | categorias, orcamento | 1× |
| Fixas | — | — | fixas | 1× |
| Finanças pessoais | — | Finanças, pessoais | economias | 3× + 1× |
| Casal (MISMATCH) | — | casal, do | compartilhados, planilha | 3× + 1× |
| Offline (novo) | — | — | offline | 1× |

## 🎯 Hipótese formal (pt-BR)

> **If** o KEYWORDS trocar só a duplicata `contas` pela aposta `offline` (97 → 98/100), com NAME e SUBTITLE intocados,
>
> **then** as 47 posições ≤#50 seguem de pé no D7/D14 e `offline` indexa em `financas pessoais offline` (OUT → top-20) até D28,
>
> **because** `contas` continua a 7× no NAME e nenhum token protetor saiu.

## ⚠️ Riscos (pt-BR)

1. **Promessa de casal sem feature** (21 posições MISMATCH no SUBTITLE): risco de nota no BR (18 avaliações) e de App Review 2.3.1. Aceito pelo João em 01/10; monitorar média e texto das reviews BR.
2. `offline` (volume oficial 64) mede a cabeça genérica de jogos/entretenimento — a composição de finanças é pop desconhecida. Alvo é posição, não volume.
3. Reordenação por front-loading não muda tokens; nenhuma posição depende da ordem dentro do KEYWORDS.

---

# 🇺🇸 en-US — locale primário (19 inst `1*`/90d · 1 avaliação · 1 posição ≤#50)

## 📐 Diff visual — antes / depois (en-US)

### Name (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `My Expenses: Personal Finances` | `My Expenses: Personal Finances` |
| 30/30 chars · 30/30 · sustenta `my expenses` **#5** | 30/30 chars · igual |

### Subtitle (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Where's My Money? Easy Control` | `Where's My Money? Easy Control` |
| 30/30 chars · 30/30 | 30/30 chars · igual |

### Keywords (MUDA)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| <span style="color:#3b82f6">finance</span>,<span style="color:#3b82f6">financial</span>,<span style="color:#3b82f6">manage</span>,<span style="color:#dc3545">money</span>,<br><span style="color:#3b82f6">budgeting</span>,<span style="color:#dc3545">savings</span>,<span style="color:#dc3545">control</span>,<span style="color:#3b82f6">planning</span>,<br><span style="color:#dc3545">personal</span>,<span style="color:#3b82f6">costs</span>,<span style="color:#3b82f6">save</span>,<span style="color:#3b82f6">financial</span>,<br><span style="color:#dc3545">easy</span> | <span style="color:#28a745">category</span>,<span style="color:#28a745">offline</span>,<span style="color:#28a745">spending</span>,<span style="color:#3b82f6">budgeting</span>,<br><span style="color:#3b82f6">costs</span>,<span style="color:#3b82f6">finance</span>,<span style="color:#3b82f6">financial</span>,<span style="color:#3b82f6">manage</span>,<br><span style="color:#3b82f6">planning</span>,<span style="color:#3b82f6">save</span> |
| 100/100 chars · 13 tokens · 100/100 · 4 dups de NAME/SUB · `financial` 2× · 1 MISMATCH | 80/100 chars · 10 tokens · 0 dups · +3 apostas · 20 chars ociosos (teto de 3 apostas) |

---

## 🏷 NAME — `My Expenses: Personal Finances` (mantém)

| Palavra | Pop | Diff | Rank atual | Volume oficial | Decisão |
| --- | --- | --- | --- | --- | --- |
| `My` | — | — | — | < corte oficial (via `my expenses`) | **Mantém** — metade de `my expenses` **#5**, a única posição ≤#50 do locale. |
| `Expenses` | 7 | 56 | OUT | < corte oficial | **Mantém** — a outra metade de `my expenses` **#5**. |
| `Personal` | 40 | 39 | OUT | < corte oficial | **Mantém** — sem posição própria; a cópia no KEYWORDS era duplicata. |
| `Finances` | 21 | 70 | OUT | não medido | **Mantém** — sem posição ≤#50. |

---

## 🏷 SUBTITLE — `Where's My Money? Easy Control` (mantém)

| Palavra | Pop | Diff | Rank atual | Volume oficial | Decisão |
| --- | --- | --- | --- | --- | --- |
| `Where's` | desc. | 44 | OUT | não medido | Fica — partícula sem intenção própria. |
| `Money` | 64 | 83 | OUT | **64** oficial | Fica — volume oficial **64**; cópia no KEYWORDS era duplicata. |
| `Easy` | 43 | 60 | OUT | < corte oficial | Fica — cópia no KEYWORDS era duplicata. |
| `Control` | 55 | 76 | OUT | **58** oficial (entertainment) | Fica — volume oficial 58 (gênero Entertainment); cópia no KEYWORDS era duplicata. |

---

## 🔑 KEYWORDS FIELD

### 🔴 SAIU

| Termo | Pop | Diff | Rank (solo) | Volume oficial | Por quê |
| --- | --- | --- | --- | --- | --- |
| `money` | 64 | 83 | OUT | **64** oficial | Duplicata exata do SUBTITLE (`Money`, 3×). |
| `savings` | 27 | 72 | OUT | < corte oficial | MISMATCH (N9: a meta do app é teto de gasto, não poupança). |
| `control` | 55 | 76 | OUT | **58** oficial (entertainment) | Duplicata exata do SUBTITLE (`Control`). |
| `personal` | 40 | 39 | OUT | < corte oficial | Duplicata exata do NAME (`Personal`). |
| `financial` | 12 | 85 | OUT | < corte oficial | **2ª ocorrência** — o token estava duas vezes no mesmo campo; a 1ª fica (ver MANTÉM). |
| `easy` | 43 | 60 | OUT | < corte oficial | Duplicata exata do SUBTITLE (`Easy`). |

### 🟢 ENTROU

| Termo | Pop | Diff | Rank (solo) | Volume oficial | Por quê |
| --- | --- | --- | --- | --- | --- |
| `category` | — | — | — | < corte oficial | Completa `spending by category` (d=13), `expenses by category` (d=15), `monthly budget by category` (d=11) → hoje OUT, alvo top-30. |
| `offline` | — | — | — | **62** oficial (games) | Completa `budget planner offline` (d=5), `track expenses offline` (d=17), `expense tracker offline` (d=21) → hoje OUT, alvo top-30. Volume oficial 62 é da cabeça (gênero Games). |
| `spending` | 9 | 56 | OUT | < corte oficial | Completa `spending by category` (d=13), `monthly spending insights` (d=15) → hoje OUT. |

### 🔄 MANTÉM

| Termo | Pop | Diff | Rank (solo) | Volume oficial | Por quê |
| --- | --- | --- | --- | --- | --- |
| `budgeting` | 38 | 68 | OUT | < corte oficial | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `costs` | desc. | 17 | OUT | < corte oficial | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `finance` | 59 | 89 | OUT | **58** oficial | Sem posição ≤#50; volume oficial **58** — head do nicho, fica como feeder. |
| `financial` | 12 | 85 | OUT | < corte oficial | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `manage` | 38 | 57 | OUT | < corte oficial | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `planning` | 39 | 62 | OUT | < corte oficial | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `save` | 39 | 50 | OUT | < corte oficial | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |

## 📄 Resultado final (en-US)

```
NAME (UNCHANGED):
My Expenses: Personal Finances                                        (30/30)

SUBTITLE (UNCHANGED):
Where's My Money? Easy Control                                        (30/30)

KEYWORDS (MUDA):
category,offline,spending,budgeting,costs,finance,financial,manage,planning,save  (80/100)
```

## 🎯 Hipótese formal (en-US)

> **If** o KEYWORDS perder 5 duplicatas + 1 MISMATCH e ganhar `category`/`offline`/`spending` (100 → 80/100), **then** `my expenses` segue **#5** e ao menos uma composição de `category`/`offline` entra no top-50 até D28, **because** a cabeça `expenses` já está no NAME e os chars antes eram repetição pura.

## ⚠️ Riscos (en-US)

1. Base de 19 instalações/90d: qualquer leitura é de posição, nunca de instalação.
2. 20 chars ociosos ficam ociosos nesta versão (teto de 3 apostas; modo contido).
3. O en-US também é lido por 15 outros países sem listing próprio (inclui GB) — mudança aqui chega neles.

---

# 🇯🇵 ja — reconstrução aplicada em 01/10 (27 inst `1*`/90d · 0 avaliações · 3 posições ≤#50)

## 📐 Diff visual — antes / depois (ja)

### Name (MUDA)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| <span style="color:#3b82f6">家計簿</span><span style="color:#3b82f6"> - シンプル支出管理</span> | <span style="color:#3b82f6">家計簿</span><span style="color:#28a745">(かけいぼ)</span><span style="color:#3b82f6"> - シンプル支出管理</span> |
| 14/30 chars · 16 chars livres a 7× | 20/30 chars · `(かけいぼ)` = leitura do kanji, volume oficial **60**; sobe do KEYWORDS (1×→7×) |

### Subtitle (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `節約・予算・お金の見える化` | `節約・予算・お金の見える化` |
| 13/30 chars · sustenta o **#5** | 13/30 chars · igual |

### Keywords (MUDA)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| <span style="color:#3b82f6">支出</span>,<span style="color:#dc3545">収支</span>,<span style="color:#dc3545">節約</span>,<span style="color:#dc3545">予算</span>,<br><span style="color:#3b82f6">お金</span>,<span style="color:#3b82f6">家計</span>,<span style="color:#3b82f6">記録</span>,<span style="color:#3b82f6">簡単</span>,<br><span style="color:#dc3545">かけいぼ</span>,<span style="color:#3b82f6">マネー</span>,<span style="color:#3b82f6">出費</span>,<span style="color:#3b82f6">お小遣い</span>,<br><span style="color:#dc3545">貯金</span>,<span style="color:#3b82f6">生活費</span> | <span style="color:#28a745">支出管理</span>,<span style="color:#28a745">シンプル家計簿</span>,<span style="color:#3b82f6">生活費</span>,<span style="color:#3b82f6">記録</span>,<br><span style="color:#28a745">カテゴリ</span>,<span style="color:#28a745">支出合計</span>,<span style="color:#28a745">定期支出</span>,<span style="color:#28a745">月予算</span>,<br><span style="color:#28a745">月の支出</span>,<span style="color:#28a745">固定費</span>,<span style="color:#28a745">ウィジェット</span>,<span style="color:#28a745">グラフ</span>,<br><span style="color:#28a745">カレンダー</span>,<span style="color:#28a745">オフライン</span>,<span style="color:#28a745">広告なし</span>,<span style="color:#3b82f6">出費</span>,<br><span style="color:#3b82f6">支出</span>,<span style="color:#3b82f6">家計</span>,<span style="color:#3b82f6">簡単</span>,<span style="color:#3b82f6">お小遣い</span>,<br><span style="color:#3b82f6">お金</span>,<span style="color:#3b82f6">マネー</span> |
| 47/100 chars · 14 tokens · 2 dups do SUB · 2 MISMATCH | 99/100 chars · 22 tokens · reconstrução aprovada (`rebuild_overrides`): 13 tokens novos, todos FIT, todos com linha no `apple_popularity_ja` |

---

## 🏷 NAME — `家計簿 - シンプル支出管理` → `家計簿(かけいぼ) - シンプル支出管理` (MUDA)

| Palavra | Pop | Diff | Rank atual | Volume oficial | Decisão |
| --- | --- | --- | --- | --- | --- |
| `家計簿` | 85 | 73 | OUT | **81** oficial | **Mantém** (pos. 1) — head do nicho, volume oficial **81** (rank 9 em Finance). Solo OUT. |
| `かけいぼ` | 64 | 73 | OUT | **60** oficial | **Entra (KEYWORDS → NAME, 1× → 7×)** — volume oficial **60**; padrão dos líderes da SERP (`人気の家計簿(かけいぼ)`). Só acrescenta, ordem mantida. |
| `シンプル支出管理` | desc. | 36 | #23 | < corte oficial | **Mantém** — `シンプル支出管理` #23, contígua. |

**Veredito:** 14 → 20/30. Os outros 10 chars ficam vazios: os oficiais que sobram são PARTIAL (`おこづかい帳` 58) ou MISMATCH (`収支` 60, `貯金` 62).

---

## 🏷 SUBTITLE — `節約・予算・お金の見える化` (mantém)

| Palavra | Pop | Diff | Rank atual | Volume oficial | Decisão |
| --- | --- | --- | --- | --- | --- |
| `節約` | 39 | 51 | OUT | < corte oficial | Fica — parte do subtitle que rankeia **#5** como frase. |
| `予算` | 26 | 50 | OUT | < corte oficial | Fica — idem. |
| `お金` | 58 | 76 | OUT | < corte oficial | Fica — idem; a cópia `お金` do KEYWORDS é suspeita de duplicata (não provada). |

---

## 🔑 KEYWORDS FIELD — reconstrução

### 🔴 SAIU

| Termo | Pop | Diff | Rank (solo) | Volume oficial | Por quê |
| --- | --- | --- | --- | --- | --- |
| `収支` | 67 | 63 | OUT | **60** oficial | MISMATCH (N3: o app não registra receita). Volume oficial 60 — alto, mas promessa errada. |
| `節約` | 39 | 51 | OUT | < corte oficial | Duplicata exata do SUBTITLE; o **#5** vem do subtitle a 3×. |
| `予算` | 26 | 50 | OUT | < corte oficial | Duplicata exata do SUBTITLE. |
| `かけいぼ` | 64 | 73 | OUT | **60** oficial | Não é perda: subiu pro NAME (1× → 7×). |
| `貯金` | 72 | 57 | OUT | **62** oficial | MISMATCH (N9: meta do app é teto de gasto, não poupança). Volume oficial 62. |

### 🟢 ENTROU

| Termo | Pop | Diff | Rank (solo) | Volume oficial | Por quê |
| --- | --- | --- | --- | --- | --- |
| `支出管理` | 57 | 58 | OUT | < corte oficial | Frase-núcleo do app. Estamos #23 em `シンプル支出管理` e OUT na frase curta — o token exato dá entrada própria. |
| `シンプル家計簿` | 59 | 53 | #220 | **54** oficial | Descritor literal do app, frase exata; hoje #220 → alvo top-50. Volume oficial **54**. |
| `カテゴリ` | — | — | — | < corte oficial (via `支出 カテゴリ`) | Completa `支出 カテゴリ` (d=7) e `予算 カテゴリ` (d=5). FIT §1.3. |
| `支出合計` | desc. | 9 | OUT | < corte oficial | Frase exata, d=9. FIT §1.6. |
| `定期支出` | desc. | 11 | OUT | < corte oficial | Frase exata, d=11. FIT §1.7. |
| `月予算` | desc. | 34 | OUT | < corte oficial | Frase exata, d=34. FIT §1.8. |
| `月の支出` | desc. | 34 | OUT | < corte oficial | Frase exata, d=34. FIT §1.6. |
| `固定費` | — | — | — | < corte oficial (via `固定費 管理`) | Completa `固定費 管理` (d=38) e `固定費 アプリ` (d=43); palavra da UI japonesa do app. |
| `ウィジェット` | — | — | — | < corte oficial (via `家計簿 ウィジェット`) | Completa `家計簿 ウィジェット` (d=43), cabeça no NAME. Mecanismo dá **#1** em cs/el/hu. |
| `グラフ` | — | — | — | < corte oficial (via `支出 グラフ`) | Completa `支出 グラフ` (d=54). |
| `カレンダー` | — | — | — | < corte oficial (via `家計簿 カレンダー`) | Completa `家計簿 カレンダー` (d=49). |
| `オフライン` | — | — | — | < corte oficial (via `家計簿 オフライン`) | Completa `家計簿 オフライン` (d=50). Mecanismo dá **#2** em cs/sv. |
| `広告なし` | — | — | — | < corte oficial (via `家計簿 広告なし`) | Completa `家計簿 広告なし` (d=52); o app não tem SDK de anúncio (N15). |

### 🔄 MANTÉM

| Termo | Pop | Diff | Rank (solo) | Volume oficial | Por quê |
| --- | --- | --- | --- | --- | --- |
| `生活費` | 8 | 53 | OUT | < corte oficial | Com `記録` forma `生活費 記録` (#123, d=21, CLIMB). Fica. |
| `記録` | 63 | 63 | OUT | < corte oficial | Par de `生活費` e de `出費` (`出費 記録`). Fica. |
| `出費` | 24 | 56 | #240 | < corte oficial | Alimenta `出費 記録` / `出費 管理`. Fica. |
| `支出` | 30 | 52 | OUT | < corte oficial | sustenta 1 posição ≤#50 (melhor #23); token protegido, não sai |
| `家計` | 26 | 73 | OUT | < corte oficial | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `簡単` | 25 | 66 | OUT | < corte oficial | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `お小遣い` | 59 | 55 | OUT | < corte oficial | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `お金` | 58 | 76 | OUT | < corte oficial | Vivo, PARTIAL; possível duplicata do `お金` do SUBTITLE se a Apple segmentar a frase — suspeita, não provada. |
| `マネー` | 32 | 69 | OUT | < corte oficial | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |

## 📄 Resultado final (ja)

```
NAME (MUDA):
家計簿(かけいぼ) - シンプル支出管理                                        (20/30)

SUBTITLE (UNCHANGED):
節約・予算・お金の見える化                                               (13/30)

KEYWORDS (RECONSTRUÍDO):
支出管理,シンプル家計簿,生活費,記録,カテゴリ,支出合計,定期支出,月予算,月の支出,固定費,ウィジェット,グラフ,カレンダー,オフライン,広告なし,出費,支出,家計,簡単,お小遣い,お金,マネー  (99/100)
```

## 🎯 Hipótese formal (ja)

> **If** `かけいぼ` subir pro NAME e o KEYWORDS ir de 47 para 99/100 com 13 termos FIT medidos, **then** o subtitle **#5**, `シンプル支出管理` #23 e `personal finance` #45 seguem de pé e `シンプル家計簿` sai de #220 para o top-50 até D28, **because** `かけいぼ` (oficial 60) passa a 7× e cada token novo completa uma composição com a cabeça `家計簿`/`支出` já no NAME.

## ⚠️ Riscos (ja)

1. 13 tokens novos de uma vez (teto de 3 liberado pela reconstrução aprovada): atribuição por token fica impossível; a leitura é por composição.
2. `(かけいぼ)` com parênteses no NAME: padrão dos líderes, mas se a review achar repetição, fallback é voltar a `家計簿 - シンプル支出管理` e devolver `かけいぼ` ao KEYWORDS.
3. 0 avaliações no JP: posição frágil, sem sinal comportamental.

---

# 🇨🇳 zh-Hans — reconstrução aplicada em 01/10 (5 inst `1*`/90d · 0 avaliações · 3 posições ≤#50)

## 📐 Diff visual — antes / depois (zh-Hans)

### Name (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `记账 - 简单家庭账本` | `记账 - 简单家庭账本` |
| 11/30 chars · sustenta `简单家庭账本` **#2** | 11/30 chars · igual |

### Subtitle (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `支出管理｜预算追踪｜理财` | `支出管理｜预算追踪｜理财` |
| 12/30 chars | 12/30 chars · igual |

### Keywords (MUDA)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| <span style="color:#3b82f6">个人理财</span>,<span style="color:#3b82f6">消费记录</span>,<span style="color:#3b82f6">家庭账本</span>,<span style="color:#dc3545">收支</span>,<br><span style="color:#dc3545">财务</span>,<span style="color:#dc3545">钱包</span>,<span style="color:#3b82f6">账单</span>,<span style="color:#dc3545">理财app</span>,<br><span style="color:#3b82f6">日常开销</span>,<span style="color:#3b82f6">小账本</span>,<span style="color:#dc3545">月账单</span>,<span style="color:#dc3545">省钱</span> | <span style="color:#3b82f6">日常开销</span>,<span style="color:#28a745">记录</span>,<span style="color:#3b82f6">家庭账本</span>,<span style="color:#28a745">导出</span>,<br><span style="color:#28a745">月度预算</span>,<span style="color:#28a745">离线</span>,<span style="color:#28a745">分类</span>,<span style="color:#28a745">固定支出</span>,<br><span style="color:#28a745">支出图表</span>,<span style="color:#28a745">预算管理</span>,<span style="color:#28a745">支出统计</span>,<span style="color:#3b82f6">小账本</span>,<br><span style="color:#28a745">小组件</span>,<span style="color:#28a745">日历</span>,<span style="color:#28a745">无广告</span>,<span style="color:#28a745">简单记账</span>,<br><span style="color:#28a745">家庭记账</span>,<span style="color:#28a745">日常记账</span>,<span style="color:#3b82f6">消费记录</span>,<span style="color:#3b82f6">账单</span>,<br><span style="color:#3b82f6">个人理财</span> |
| 48/100 chars · 12 tokens · 48/100 · 3 MISMATCH · 1 com token `app` · 1 category-dup | 89/100 chars · 21 tokens · reconstrução aprovada: 15 tokens novos FIT, todos `< corte oficial` (teto, não zero) |

---

## 🏷 NAME — `记账 - 简单家庭账本` (mantém)

| Palavra | Pop | Diff | Rank atual | Volume oficial | Decisão |
| --- | --- | --- | --- | --- | --- |
| `记账` | 76 | 83 | OUT | **75** oficial | **Mantém** — head, volume oficial **75**. Solo OUT (muro de 2,3M avaliações). |
| `简单家庭账本` | desc. | 34 | **#2** | < corte oficial | **Mantém** — **#2** como frase; `家庭账本` #29. |

**Veredito:** o único oficial fora do NAME é `记账本` (62), UNWINNABLE (d=76) e não cabe sem trocar `记账`. Intocado.

---

## 🏷 SUBTITLE — `支出管理｜预算追踪｜理财` (mantém)

| Palavra | Pop | Diff | Rank atual | Volume oficial | Decisão |
| --- | --- | --- | --- | --- | --- |
| `支出管理` | 39 | 11 | OUT | < corte oficial | Fica — FIT, frase exata (d=11). |
| `预算追踪` | desc. | 21 | #106 | < corte oficial | Fica — #106. |
| `理财` | 43 | 74 | OUT | < corte oficial | Fica — PARTIAL (o MISMATCH era `理财app`, que saiu do KEYWORDS). |

---

## 🔑 KEYWORDS FIELD — reconstrução

### 🔴 SAIU

| Termo | Pop | Diff | Rank (solo) | Volume oficial | Por quê |
| --- | --- | --- | --- | --- | --- |
| `收支` | desc. | 61 | OUT | < corte oficial | MISMATCH (N3: sem receita). |
| `财务` | 33 | 74 | OUT | < corte oficial | Nome da categoria Finance em zh — a categoria já indexa (category-dup). PARTIAL, OUT. |
| `钱包` | 72 | 45 | OUT | **72** oficial | MISMATCH (N18: o app não tem carteira). Volume oficial 72 — promessa errada. |
| `理财app` | desc. | 70 | OUT | < corte oficial | MISMATCH (gestão de patrimônio) + contém o token `app`. |
| `月账单` | desc. | 43 | #247 | < corte oficial | PARTIAL redundante com `账单`, só #247. |
| `省钱` | 51 | 75 | OUT | **53** oficial | Volume oficial 53, mas **gênero Shopping** (cupom/desconto). PARTIAL, UNWINNABLE (muro 1,15M); só alimentava `省钱记账` #164. |

### 🟢 ENTROU

| Termo | Pop | Diff | Rank (solo) | Volume oficial | Por quê |
| --- | --- | --- | --- | --- | --- |
| `记录` | — | — | — | < corte oficial (via `消费记录`) | Completa `日常开销记录` **#44** (DOMINATE, d=11) ao lado de `日常开销` → alvo top-10. 2 chars. |
| `导出` | — | — | — | < corte oficial (via `记账 导出 excel`) | Completa `记账 导出 excel` (d=5) com `记账` no NAME. Export é grátis (§1.9). |
| `月度预算` | desc. | 11 | OUT | < corte oficial | Frase exata, d=11. |
| `离线` | — | — | — | < corte oficial (via `记账 离线`) | Completa `记账 离线` (d=13). |
| `分类` | — | — | — | < corte oficial (via `记账 分类`) | Completa `记账 分类` (d=15) e `分类预算` (d=44, via `预算` do SUB). |
| `固定支出` | desc. | 17 | OUT | < corte oficial | Frase exata, d=17. |
| `支出图表` | desc. | 17 | OUT | < corte oficial | Frase exata, d=17. |
| `预算管理` | desc. | 23 | OUT | < corte oficial | Frase exata, d=23. |
| `支出统计` | desc. | 36 | OUT | < corte oficial | Frase exata, d=36. |
| `小组件` | — | — | — | < corte oficial (via `记账 小组件`) | Completa `记账 小组件` (d=47). Mecanismo dá **#1** em cs/el/hu. |
| `日历` | — | — | — | < corte oficial (via `记账 日历`) | Completa `记账 日历` (d=60). |
| `无广告` | — | — | — | < corte oficial (via `记账 无广告`) | Completa `记账 无广告` (d=54); o app não tem anúncio (N15). |
| `简单记账` | 44 | 49 | OUT | < corte oficial | Frase-cabeça do próprio app (Astro 44/d49), hoje OUT → alvo top-50 (muro de 2,3M). |
| `家庭记账` | 28 | 58 | OUT | < corte oficial | Frase-cabeça (Astro 28/d58), hoje OUT. |
| `日常记账` | 25 | 59 | OUT | < corte oficial | Frase-cabeça (Astro 25/d59), vizinha de `日常开销` (#44). |

### 🔄 MANTÉM

| Termo | Pop | Diff | Rank (solo) | Volume oficial | Por quê |
| --- | --- | --- | --- | --- | --- |
| `日常开销` | desc. | 61 | #196 | < corte oficial | Sustenta `日常开销记录` #44. Protegido. |
| `家庭账本` | desc. | 60 | #29 | < corte oficial | Sustenta `简单家庭账本` **#2** e `家庭账本` #29 junto do NAME. Protegido. |
| `小账本` | desc. | 66 | #166 | < corte oficial | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `消费记录` | desc. | 48 | OUT | < corte oficial | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `账单` | 40 | 69 | OUT | < corte oficial | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `个人理财` | desc. | 54 | OUT | < corte oficial | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |

## 📄 Resultado final (zh-Hans)

```
NAME (UNCHANGED):
记账 - 简单家庭账本                                                 (11/30)

SUBTITLE (UNCHANGED):
支出管理｜预算追踪｜理财                                                (12/30)

KEYWORDS (RECONSTRUÍDO):
日常开销,记录,家庭账本,导出,月度预算,离线,分类,固定支出,支出图表,预算管理,支出统计,小账本,小组件,日历,无广告,简单记账,家庭记账,日常记账,消费记录,账单,个人理财  (89/100)
```

## 🎯 Hipótese formal (zh-Hans)

> **If** o KEYWORDS sair de 48 para 89/100 trocando 3 MISMATCH, 1 redundante, 1 category-dup e 1 termo de gênero Shopping por 15 termos FIT, **then** `简单家庭账本` **#2** e `家庭账本` #29 seguem e `日常开销记录` vai de #44 ao top-10 até D28, **because** `记录` completa a frase exata ao lado de `日常开销` e os demais completam composições com `记账` já no NAME.

## ⚠️ Riscos (zh-Hans)

1. 15 tokens novos de uma vez (reconstrução aprovada): leitura por composição, não por token.
2. Todos os novos são `< corte oficial` — volume é teto desconhecido; o alvo é posição.
3. 5 instalações/90d e 0 avaliações: qualquer movimento é ruído até prova de posição.

---

# 🇰🇷 ko — subtitle reescrito (2 inst `1*`/90d · 0 avaliações · 2 posições ≤#50)

## 📐 Diff visual — antes / depois (ko)

### Name (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `가계부 - 간단한 지출 관리` | `가계부 - 간단한 지출 관리` |
| 15/30 chars · sustenta `간단한 가계부` #25 e `절약 가계부` #41 | 15/30 chars · igual |

### Subtitle (MUDA)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| <span style="color:#3b82f6">예산</span>·<span style="color:#dc3545">자산</span> <span style="color:#dc3545">추적</span>·<span style="color:#3b82f6">절약</span> <span style="color:#dc3545">도우미</span> | <span style="color:#3b82f6">예산</span>·<span style="color:#3b82f6">절약</span>·<span style="color:#28a745">생활비</span> <span style="color:#28a745">한눈에</span> |
| 15/30 chars · `자산` promete asset tracking (inexistente) | 13/30 chars · `절약` fica (#41) · `생활비` sobe 1×→3× |

### Keywords (MUDA)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| <span style="color:#3b82f6">머니</span>,<span style="color:#dc3545">지출</span>,<span style="color:#dc3545">예산</span>,<span style="color:#dc3545">절약</span>,<br><span style="color:#dc3545">자산</span>,<span style="color:#dc3545">재테크</span>,<span style="color:#dc3545">수입</span>,<span style="color:#dc3545">통장</span>,<br><span style="color:#dc3545">머니매니저</span>,<span style="color:#3b82f6">용돈</span>,<span style="color:#dc3545">월급</span>,<span style="color:#dc3545">생활비</span>,<br><span style="color:#3b82f6">가족</span>,<span style="color:#3b82f6">장부</span> | <span style="color:#28a745">카테고리</span>,<span style="color:#28a745">오프라인</span>,<span style="color:#28a745">그래프</span>,<span style="color:#3b82f6">머니</span>,<br><span style="color:#3b82f6">용돈</span>,<span style="color:#3b82f6">가족</span>,<span style="color:#3b82f6">장부</span> |
| 46/100 chars · 14 tokens · 46/100 · 4 dups · 5 MISMATCH (1 = marca de concorrente) | 25/100 chars · 7 tokens · −9 · +3 apostas · 75 chars ociosos (locale declarado incompleto) |

---

## 🏷 NAME — `가계부 - 간단한 지출 관리` (mantém)

| Palavra | Pop | Diff | Rank atual | Volume oficial | Decisão |
| --- | --- | --- | --- | --- | --- |
| `가계부` | 84 | 57 | OUT | **79** oficial | **Mantém** — head, volume oficial **79** (rank 13 em Finance); sustenta as 2 posições do locale. |
| `간단한` | desc. | 48 | #186 | < corte oficial (via `간단한 가계부`) | **Mantém** — `간단한 가계부` #25. |
| `지출` | 22 | 54 | #191 | < corte oficial | **Mantém** — a cópia do KEYWORDS era duplicata. |
| `관리` | desc. | 58 | OUT | não medido | **Mantém**. |

---

## 🏷 SUBTITLE — `예산·자산 추적·절약 도우미` → `예산·절약·생활비 한눈에` (MUDA)

### Análise palavra por palavra do atual

| Palavra | Pop | Diff | Rank atual | Volume oficial | Situação |
| --- | --- | --- | --- | --- | --- |
| `예산` | desc. | 49 | OUT | < corte oficial | Fica. |
| `자산` | 17 | 53 | OUT | < corte oficial | MISMATCH (N9/N18: o app não acompanha patrimônio); não protege posição nenhuma. |
| `추적` | desc. | 40 | OUT | não medido | Sem posição; sai com a frase. |
| `절약` | desc. | 40 | OUT | < corte oficial | Sustenta `절약 가계부` #41 — fica. |
| `도우미` | desc. | 48 | OUT | não medido | Filler; sem posição. |

### Subtitle: SAIU / ENTROU / MUDOU

**🔴 SAIU:**

| Palavra | Por quê |
| --- | --- |
| `자산` | Promessa de asset tracking que o app não tem; 0 posições. |
| `추적` | 0 posições. |
| `도우미` | Filler, 0 posições. |

**🟢 ENTROU:**

| Palavra | Pop | Diff | Por quê |
| --- | --- | --- | --- |
| `한눈에` | — | — | Cola de leitura ("num relance"); sem aposta. |

**🔄 MUDOU DE LUGAR (keywords → subtitle):**

| Palavra | Pop | Diff | Rank | Antes | Depois | Por quê |
| --- | --- | --- | --- | --- | --- | --- |
| `생활비` | desc. | 51 | OUT | keywords (1×) | subtitle (3×) | FIT (custo de vida = registro de gasto). Upgrade de peso, não aposta nova. |

---

## 🔑 KEYWORDS FIELD

### 🔴 SAIU

| Termo | Pop | Diff | Rank (solo) | Volume oficial | Por quê |
| --- | --- | --- | --- | --- | --- |
| `지출` | 22 | 54 | #191 | < corte oficial | Duplicata exata do NAME. |
| `예산` | desc. | 49 | OUT | < corte oficial | Duplicata exata do SUBTITLE. |
| `절약` | desc. | 40 | OUT | < corte oficial | Duplicata exata do SUBTITLE (o #41 segue pelo SUBTITLE). |
| `자산` | 17 | 53 | OUT | < corte oficial | Duplicata do SUBTITLE antigo + MISMATCH. |
| `재테크` | desc. | 57 | #195 | < corte oficial | MISMATCH (investimento), só #195. |
| `수입` | desc. | 45 | OUT | < corte oficial | MISMATCH (N3: sem receita). |
| `통장` | desc. | 56 | OUT | < corte oficial | MISMATCH (N18: sem conta bancária). |
| `머니매니저` | desc. | 46 | OUT | < corte oficial | MISMATCH — nome de app concorrente; risco além do ASO. |
| `월급` | 55 | 40 | #140 | **52** oficial (business) | MISMATCH (N3: salário), #140. Volume oficial 52 (gênero Business). |
| `생활비` | desc. | 51 | OUT | < corte oficial | Não é perda: subiu pro SUBTITLE (1× → 3×). |

### 🟢 ENTROU

| Termo | Pop | Diff | Rank (solo) | Volume oficial | Por quê |
| --- | --- | --- | --- | --- | --- |
| `카테고리` | — | — | — | < corte oficial | Completa `카테고리 예산` (d=5) e `카테고리별 지출` (d=5). |
| `오프라인` | — | — | — | < corte oficial | Completa `가계부 오프라인` (d=23), cabeça no NAME. |
| `그래프` | — | — | — | **48** oficial (business) | Completa `지출 그래프` (d=11). Volume oficial 48 é da cabeça (gênero Business). |

### 🔄 MANTÉM

| Termo | Pop | Diff | Rank (solo) | Volume oficial | Por quê |
| --- | --- | --- | --- | --- | --- |
| `머니` | 50 | 48 | OUT | **47** oficial (health) | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `용돈` | desc. | 50 | OUT | < corte oficial | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `가족` | 22 | 53 | OUT | < corte oficial | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `장부` | 22 | 44 | OUT | < corte oficial | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |

## 📄 Resultado final (ko)

```
NAME (UNCHANGED):
가계부 - 간단한 지출 관리                                             (15/30)

SUBTITLE (MUDA):
예산·절약·생활비 한눈에                                               (13/30)

KEYWORDS (MUDA):
카테고리,오프라인,그래프,머니,용돈,가족,장부  (25/100)
```

## 🎯 Hipótese formal (ko)

> **If** o SUBTITLE trocar `자산 추적 … 도우미` por `생활비 한눈에` mantendo `예산`/`절약` e o KEYWORDS perder 4 dups + 5 MISMATCH, **then** `간단한 가계부` #25 e `절약 가계부` #41 seguem de pé e ao menos uma composição de `카테고리`/`오프라인`/`그래프` entra no top-50 até D28, **because** nenhum token protetor saiu e a cabeça `가계부` (oficial 79) está no NAME.

## ⚠️ Riscos (ko)

1. 25/100 chars: o locale sai declarado incompleto — 75 chars ociosos nesta versão (modo contido).
2. 2 instalações/90d: leitura só por posição.

---

# 🇫🇷 fr-FR (27 inst `1*`/90d · 1 avaliações · 5 posições ≤#50)

## 📐 Diff visual — antes / depois (fr-FR)

### Name (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Dépenses - Suivi & Budget` | `Dépenses - Suivi & Budget` |
| 25/30 chars | 25/30 chars · igual |

### Subtitle (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Finances perso & économie` | `Finances perso & économie` |
| 25/30 chars | 25/30 chars · igual |

### Keywords (MUDA)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| <span style="color:#3b82f6">argent</span>,<span style="color:#dc3545">compte</span>,<span style="color:#3b82f6">finance</span>,<span style="color:#3b82f6">gestion</span>,<br><span style="color:#dc3545">suivi</span>,<span style="color:#dc3545">economie</span>,<span style="color:#3b82f6">depense</span>,<span style="color:#3b82f6">planificateur</span>,<br><span style="color:#dc3545">salaire</span>,<span style="color:#dc3545">facture</span>,<span style="color:#dc3545">ecologie</span>,<span style="color:#3b82f6">famille</span> | <span style="color:#28a745">categorie</span>,<span style="color:#28a745">excel</span>,<span style="color:#28a745">widget</span>,<span style="color:#3b82f6">depense</span>,<br><span style="color:#3b82f6">finance</span>,<span style="color:#3b82f6">gestion</span>,<span style="color:#3b82f6">argent</span>,<span style="color:#3b82f6">planificateur</span>,<br><span style="color:#3b82f6">famille</span> |
| 99/100 chars · 12 tokens · 2 dups de NAME/SUB · 4 MISMATCH | 75/100 chars · 9 tokens · 0 dups · +3 apostas · 25 chars livres |

Name e subtitle: **mantém** (nenhuma palavra muda). Volume oficial: não medido neste storefront — Pop é Astro (5 = desconhecido). NAME/SUBTITLE intocados seguram `dépenses suivi` **#3**, `finances perso` **#6**, `budget perso` #15. 25 chars ociosos.

### 🔴 SAIU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `compte` | 47 | 69 | OUT | MISMATCH (N4/N18: sem conta), só #177. |
| `suivi` | desc. | 59 | OUT | Duplicata exata do NAME (`Suivi`); `dépenses suivi` **#3** segue pelo NAME. |
| `economie` | 15 | 43 | OUT | Duplicata do SUBTITLE (`économie`; iOS normaliza o acento). |
| `salaire` | 6 | 53 | #200 | MISMATCH (N3: sem receita), só #200. |
| `facture` | 49 | 55 | OUT | MISMATCH (N8: sem cobrança com vencimento). |
| `ecologie` | 9 | 48 | #171 | MISMATCH (outra categoria de app), só #171. |

### 🟢 ENTROU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `categorie` | — | — | — | Completa `depenses par categorie`, `budget par categorie`, `categories de depenses` (d=5 cada) com `dépenses` no NAME. |
| `excel` | — | — | — | Completa `export depenses excel` (d=5) e `depenses excel` (d=11). Exceção de marca aprovada (`brand_exceptions.json`). |
| `widget` | — | — | — | Completa `depenses widget` (d=5). |

### 🔄 MANTÉM

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `depense` | 20 | 48 | #69 | sustenta 2 posições ≤#50 (melhor **#3**); token protegido, não sai |
| `finance` | 54 | 65 | OUT | sustenta 1 posição ≤#50 (melhor **#6**); token protegido, não sai |
| `gestion` | 34 | 57 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `argent` | 58 | 63 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `planificateur` | 22 | 55 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `famille` | 29 | 60 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |

---

# 🇹🇷 tr (17 inst `1*`/90d · 0 avaliações · 3 posições ≤#50)

## 📐 Diff visual — antes / depois (tr)

### Name (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Harcamalar - Bütçe & Takip` | `Harcamalar - Bütçe & Takip` |
| 26/30 chars | 26/30 chars · igual |

### Subtitle (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Para yönetimi ve tasarruf` | `Para yönetimi ve tasarruf` |
| 25/30 chars | 25/30 chars · igual |

### Keywords (MUDA)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| <span style="color:#dc3545">para</span>,<span style="color:#dc3545">bütçe</span>,<span style="color:#3b82f6">gider</span>,<span style="color:#3b82f6">masraf</span>,<br><span style="color:#dc3545">tasarruf</span>,<span style="color:#dc3545">gelir</span>,<span style="color:#dc3545">kasa</span>,<span style="color:#3b82f6">defter</span>,<br><span style="color:#3b82f6">finans</span>,<span style="color:#3b82f6">kişisel</span>,<span style="color:#dc3545">maaş</span>,<span style="color:#dc3545">bakkal</span>,<br><span style="color:#3b82f6">aile</span>,<span style="color:#dc3545">fatura</span> | <span style="color:#28a745">aylik</span>,<span style="color:#28a745">kategori</span>,<span style="color:#28a745">widget</span>,<span style="color:#3b82f6">gider</span>,<br><span style="color:#3b82f6">masraf</span>,<span style="color:#3b82f6">defter</span>,<span style="color:#3b82f6">finans</span>,<span style="color:#3b82f6">kişisel</span>,<br><span style="color:#3b82f6">aile</span> |
| 89/100 chars · 14 tokens · 3 dups de NAME/SUB · 5 MISMATCH | 61/100 chars · 9 tokens · 0 dups · +3 apostas · 39 chars livres |

Name e subtitle: **mantém** (nenhuma palavra muda). Volume oficial: não medido neste storefront — Pop é Astro (5 = desconhecido). `harcamalar` (NAME) segura as 3 posições ≤#50 (melhor **#2**). 39 chars ociosos — locale declarado incompleto.

### 🔴 SAIU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `para` | 49 | 61 | OUT | Duplicata do SUBTITLE. |
| `bütçe` | 18 | 23 | #154 | Duplicata do NAME. |
| `tasarruf` | desc. | 35 | OUT | Duplicata do SUBTITLE. |
| `gelir` | desc. | 43 | OUT | MISMATCH (N3: sem receita). |
| `kasa` | desc. | 19 | OUT | MISMATCH (N11: caixa de negócio). |
| `maaş` | desc. | 13 | #231 | MISMATCH (N3), só #231. |
| `bakkal` | desc. | 37 | #77 | MISMATCH (lista de compras), só #77. |
| `fatura` | 16 | 50 | OUT | MISMATCH (N8). |

### 🟢 ENTROU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `aylik` | — | — | — | Completa `aylik butce`, `aylik gider takibi`, `aylik harcama takibi` (d=5 cada). |
| `kategori` | — | — | — | Completa `harcama kategorileri`, `kategori bazli butce` (d=5). |
| `widget` | — | — | — | Completa `harcama widget` (d=5). |

### 🔄 MANTÉM

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `gider` | desc. | 42 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `masraf` | desc. | 19 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `defter` | 58 | 35 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `finans` | 56 | 58 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `kişisel` | desc. | 39 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `aile` | 26 | 37 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |

---

# 🇮🇹 it (12 inst `1*`/90d · 0 avaliações · 2 posições ≤#50)

## 📐 Diff visual — antes / depois (it)

### Name (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Spese - Bilancio Personale` | `Spese - Bilancio Personale` |
| 26/30 chars | 26/30 chars · igual |

### Subtitle (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Budget, risparmio e finanze` | `Budget, risparmio e finanze` |
| 27/30 chars | 27/30 chars · igual |

### Keywords (MUDA)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| <span style="color:#3b82f6">soldi</span>,<span style="color:#dc3545">bilancio</span>,<span style="color:#dc3545">risparmio</span>,<span style="color:#dc3545">conto</span>,<br><span style="color:#3b82f6">finanza</span>,<span style="color:#3b82f6">gestione</span>,<span style="color:#3b82f6">monitoraggio</span>,<span style="color:#3b82f6">spesa</span>,<br><span style="color:#dc3545">denaro</span>,<span style="color:#dc3545">budget</span>,<span style="color:#dc3545">carta</span>,<span style="color:#3b82f6">famiglia</span> | <span style="color:#28a745">categoria</span>,<span style="color:#28a745">widget</span>,<span style="color:#28a745">fisse</span>,<span style="color:#3b82f6">monitoraggio</span>,<br><span style="color:#3b82f6">spesa</span>,<span style="color:#3b82f6">gestione</span>,<span style="color:#3b82f6">finanza</span>,<span style="color:#3b82f6">soldi</span>,<br><span style="color:#3b82f6">famiglia</span> |
| 95/100 chars · 12 tokens · 3 dups de NAME/SUB · 3 MISMATCH | 73/100 chars · 9 tokens · 0 dups · +3 apostas · 27 chars livres |

Name e subtitle: **mantém** (nenhuma palavra muda). Volume oficial: não medido neste storefront — Pop é Astro (5 = desconhecido). As 2 posições ≤#50 do italiano vêm do NAME; nenhuma depende do KEYWORDS. 27 chars ociosos.

### 🔴 SAIU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `bilancio` | 6 | 47 | #77 | Só a cópia do KEYWORDS: `bilancio personale` **#5** e `spese bilancio` **#9** vêm do NAME a 7×, que **fica**. |
| `risparmio` | 15 | 54 | OUT | Duplicata do SUBTITLE. |
| `conto` | 16 | 67 | OUT | MISMATCH (N18: sem conta). |
| `denaro` | desc. | 63 | OUT | Redundante com `soldi`; sem posição. |
| `budget` | 57 | 49 | OUT | Duplicata do SUBTITLE. |
| `carta` | 47 | 69 | OUT | MISMATCH (N8: sem cartão). |

### 🟢 ENTROU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `categoria` | — | — | — | Completa `spese per categoria`, `budget per categoria` (d=5). |
| `widget` | — | — | — | Completa `widget spese` (d=11). |
| `fisse` | — | — | — | Completa `spese fisse` (d=5); motor de despesa fixa é real. |

### 🔄 MANTÉM

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `monitoraggio` | desc. | 21 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `spesa` | 41 | 58 | OUT | sustenta 1 posição ≤#50 (melhor **#9**); token protegido, não sai |
| `gestione` | desc. | 54 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `finanza` | 53 | 68 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `soldi` | 52 | 57 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `famiglia` | 51 | 59 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |

---

# 🇸🇦 ar-SA (10 inst `1*`/90d · 0 avaliações · 6 posições ≤#50)

## 📐 Diff visual — antes / depois (ar-SA)

### Name (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `المصروفات - ميزانية وتتبع` | `المصروفات - ميزانية وتتبع` |
| 25/30 chars | 25/30 chars · igual |

### Subtitle (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `إدارة الأموال والتوفير` | `إدارة الأموال والتوفير` |
| 22/30 chars | 22/30 chars · igual |

### Keywords (MUDA)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| <span style="color:#dc3545">ميزانية</span>,<span style="color:#3b82f6">مصاريف</span>,<span style="color:#dc3545">محفظة</span>,<span style="color:#3b82f6">توفير</span>,<br><span style="color:#3b82f6">أموال</span>,<span style="color:#dc3545">حساب</span>,<span style="color:#3b82f6">نفقات</span>,<span style="color:#3b82f6">تخطيط</span>,<br><span style="color:#3b82f6">مالي</span>,<span style="color:#3b82f6">شخصي</span>,<span style="color:#dc3545">راتب</span>,<span style="color:#dc3545">فواتير</span>,<br><span style="color:#3b82f6">عائلة</span> | <span style="color:#28a745">شهرية</span>,<span style="color:#28a745">فئات</span>,<span style="color:#28a745">يومية</span>,<span style="color:#3b82f6">مصاريف</span>,<br><span style="color:#3b82f6">نفقات</span>,<span style="color:#3b82f6">تخطيط</span>,<span style="color:#3b82f6">مالي</span>,<span style="color:#3b82f6">شخصي</span>,<br><span style="color:#3b82f6">توفير</span>,<span style="color:#3b82f6">أموال</span>,<span style="color:#3b82f6">عائلة</span> |
| 77/100 chars · 13 tokens · 1 dup de NAME/SUB · 4 MISMATCH | 63/100 chars · 11 tokens · 0 dups · +3 apostas · 37 chars livres |

Name e subtitle: **mantém** (nenhuma palavra muda). Volume oficial: não medido neste storefront — Pop é Astro (5 = desconhecido). `تخطيط`+`مالي`+`شخصي` sustentam `تخطيط مالي شخصي` **#8**. 37 chars ociosos — incompleto.

### 🔴 SAIU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `ميزانية` | desc. | 23 | OUT | Duplicata do NAME; #3 e #44 seguem pelo NAME. |
| `محفظة` | 53 | 72 | OUT | MISMATCH (N18: carteira). |
| `حساب` | 51 | 46 | OUT | MISMATCH (N18: conta). |
| `راتب` | desc. | 53 | OUT | MISMATCH (N3: salário). |
| `فواتير` | 17 | 9 | OUT | MISMATCH (N8: faturas). |

### 🟢 ENTROU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `شهرية` | — | — | — | Completa `المصروفات الشهرية`, `ميزانية شهرية`, `نفقات شهرية`, `مصاريف شهرية` (d=5-11). |
| `فئات` | — | — | — | Completa `المصروفات حسب الفئة`, `ميزانية حسب الفئة` (d=5). |
| `يومية` | — | — | — | Completa `المصروفات اليومية`, `مصاريف يومية` (d=5). |

### 🔄 MANTÉM

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `مصاريف` | 56 | 40 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `نفقات` | desc. | 9 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `تخطيط` | desc. | 35 | OUT | sustenta 1 posição ≤#50 (melhor **#8**); token protegido, não sai |
| `مالي` | desc. | 51 | OUT | sustenta 1 posição ≤#50 (melhor **#8**); token protegido, não sai |
| `شخصي` | desc. | 9 | OUT | sustenta 1 posição ≤#50 (melhor **#8**); token protegido, não sai |
| `توفير` | desc. | 46 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `أموال` | desc. | 17 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `عائلة` | desc. | 44 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |

---

# 🇲🇽 es-MX (10 inst `1*`/90d · 0 avaliações · 1 posições ≤#50)

## 📐 Diff visual — antes / depois (es-MX)

### Name (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Mis Gastos: Cuentas y Dinero` | `Mis Gastos: Cuentas y Dinero` |
| 28/30 chars | 28/30 chars · igual |

### Subtitle (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Control financiero de gastos` | `Control financiero de gastos` |
| 28/30 chars | 28/30 chars · igual |

### Keywords (MUDA)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| <span style="color:#dc3545">dinero</span>,<span style="color:#3b82f6">presupuesto</span>,<span style="color:#dc3545">financiero</span>,<span style="color:#dc3545">ingreso</span>,<br><span style="color:#3b82f6">ahorrar</span>,<span style="color:#3b82f6">gestión</span>,<span style="color:#3b82f6">familiar</span>,<span style="color:#3b82f6">pago</span>,<br><span style="color:#3b82f6">organizador</span>,<span style="color:#dc3545">pagar</span>,<span style="color:#3b82f6">gasto</span>,<span style="color:#dc3545">expensas</span> | <span style="color:#28a745">categoria</span>,<span style="color:#28a745">recurrentes</span>,<span style="color:#28a745">mensual</span>,<span style="color:#3b82f6">presupuesto</span>,<br><span style="color:#3b82f6">ahorrar</span>,<span style="color:#3b82f6">gestión</span>,<span style="color:#3b82f6">familiar</span>,<span style="color:#3b82f6">pago</span>,<br><span style="color:#3b82f6">organizador</span>,<span style="color:#3b82f6">gasto</span> |
| 100/100 chars · 12 tokens · 2 dups de NAME/SUB · 1 MISMATCH | 89/100 chars · 10 tokens · 0 dups · +3 apostas · 11 chars livres |

Name e subtitle: **mantém** (nenhuma palavra muda). Volume oficial: não medido neste storefront — Pop é Astro (5 = desconhecido). `mis gastos` #37 vem do NAME. Os campos es-MX e es-ES deixam de ser idênticos (storefronts diferentes).

### 🔴 SAIU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `dinero` | 53 | 48 | OUT | Duplicata do NAME. |
| `financiero` | desc. | 41 | OUT | Duplicata do SUBTITLE. |
| `ingreso` | desc. | 17 | OUT | MISMATCH (N3: sem receita). |
| `pagar` | desc. | 61 | OUT | Redundante com `pago`. |
| `expensas` | desc. | 23 | OUT | No MX não rankeia e lê como taxa de condomínio (no es-ES fica, #49). |

### 🟢 ENTROU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `categoria` | — | — | — | Completa `gastos por categoria`, `presupuesto por categoria`, `limite de gastos por categoria` (d=5). |
| `recurrentes` | — | — | — | Completa `gastos recurrentes` (d=5). |
| `mensual` | — | — | — | Completa `resumen mensual de gastos` (d=5). |

### 🔄 MANTÉM

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `presupuesto` | 16 | 46 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `ahorrar` | desc. | 23 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `gestión` | desc. | 17 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `familiar` | desc. | 41 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `pago` | 47 | 76 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `organizador` | 24 | 60 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `gasto` | desc. | 46 | OUT | sustenta 1 posição ≤#50 (melhor #37); token protegido, não sai |

---

# 🇮🇩 id (10 inst `1*`/90d · 0 avaliações · 6 posições ≤#50)

## 📐 Diff visual — antes / depois (id)

### Name (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Pengeluaran - Catatan Anggaran` | `Pengeluaran - Catatan Anggaran` |
| 30/30 chars | 30/30 chars · igual |

### Subtitle (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Atur uang & hemat dengan mudah` | `Atur uang & hemat dengan mudah` |
| 30/30 chars | 30/30 chars · igual |

### Keywords (MUDA)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| <span style="color:#dc3545">uang</span>,<span style="color:#dc3545">anggaran</span>,<span style="color:#dc3545">tabungan</span>,<span style="color:#dc3545">catatan</span>,<br><span style="color:#3b82f6">keuangan</span>,<span style="color:#dc3545">gaji</span>,<span style="color:#dc3545">dompet</span>,<span style="color:#dc3545">buku kas</span>,<br><span style="color:#3b82f6">manajemen</span>,<span style="color:#dc3545">hemat</span>,<span style="color:#3b82f6">bulanan</span>,<span style="color:#dc3545">tagihan</span> | <span style="color:#28a745">kategori</span>,<span style="color:#28a745">excel</span>,<span style="color:#28a745">offline</span>,<span style="color:#3b82f6">bulanan</span>,<br><span style="color:#3b82f6">keuangan</span>,<span style="color:#3b82f6">manajemen</span> |
| 92/100 chars · 12 tokens · 4 dups de NAME/SUB · 5 MISMATCH | 49/100 chars · 6 tokens · 0 dups · +3 apostas · 51 chars livres |

Name e subtitle: **mantém** (nenhuma palavra muda). Volume oficial: não medido neste storefront — Pop é Astro (5 = desconhecido). `bulanan` segura 3 posições (melhor **#5**). 51 chars ociosos — incompleto.

### 🔴 SAIU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `uang` | 57 | 70 | OUT | Duplicata do SUBTITLE; `uang` segue lá. |
| `anggaran` | desc. | 38 | #76 | Duplicata do NAME. |
| `tabungan` | 54 | 50 | #155 | MISMATCH (N9). **Cai `tabungan bulanan` #28** — trade-off nomeado. |
| `catatan` | 62 | 37 | OUT | Duplicata do NAME. |
| `gaji` | desc. | 11 | #241 | MISMATCH (N3), só #241. |
| `dompet` | 53 | 62 | OUT | MISMATCH (N18). |
| `buku kas` | 57 | 35 | #43 | MISMATCH (N11: livro-caixa de negócio). **Cai #43** — trade-off nomeado. |
| `hemat` | desc. | 23 | #171 | Duplicata do SUBTITLE. |
| `tagihan` | desc. | 7 | OUT | MISMATCH (N8). |

### 🟢 ENTROU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `kategori` | — | — | — | Completa `pengeluaran per kategori`, `anggaran per kategori` (d=5). |
| `excel` | — | — | — | Completa `pengeluaran excel` (d=9). Exceção de marca aprovada. |
| `offline` | — | — | — | Completa `pengeluaran offline` (d=13). |

### 🔄 MANTÉM

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `bulanan` | desc. | 9 | #102 | sustenta 3 posições ≤#50 (melhor **#5**); token protegido, não sai |
| `keuangan` | 56 | 61 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `manajemen` | desc. | 17 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |

---

# 🇻🇳 vi (9 inst `1*`/90d · 0 avaliações · 3 posições ≤#50)

## 📐 Diff visual — antes / depois (vi)

### Name (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Quản Lý Chi Tiêu: Tài Chính` | `Quản Lý Chi Tiêu: Tài Chính` |
| 27/30 chars | 27/30 chars · igual |

### Subtitle (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Theo Dõi Chi Phí & Ngân Sách` | `Theo Dõi Chi Phí & Ngân Sách` |
| 28/30 chars | 28/30 chars · igual |

### Keywords (MUDA)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| <span style="color:#dc3545">tiền</span>,<span style="color:#3b82f6">tiết</span>,<span style="color:#3b82f6">kiệm</span>,<span style="color:#3b82f6">kế</span>,<br><span style="color:#3b82f6">hoạch</span>,<span style="color:#3b82f6">sổ</span>,<span style="color:#3b82f6">nhật</span>,<span style="color:#3b82f6">ký</span>,<br><span style="color:#3b82f6">cá</span>,<span style="color:#3b82f6">nhân</span>,<span style="color:#3b82f6">thống</span>,<span style="color:#3b82f6">kê</span>,<br><span style="color:#3b82f6">biểu</span>,<span style="color:#3b82f6">đồ</span>,<span style="color:#3b82f6">excel</span>,<span style="color:#3b82f6">pdf</span>,<br><span style="color:#3b82f6">offline</span> | <span style="color:#28a745">danh mục</span>,<span style="color:#28a745">widget</span>,<span style="color:#28a745">cố định</span>,<span style="color:#3b82f6">tiết kiệm</span>,<br><span style="color:#3b82f6">kế hoạch</span>,<span style="color:#3b82f6">sổ nhật ký</span>,<span style="color:#3b82f6">cá nhân</span>,<span style="color:#3b82f6">thống kê</span>,<br><span style="color:#3b82f6">biểu đồ</span>,<span style="color:#3b82f6">excel</span>,<span style="color:#3b82f6">pdf</span>,<span style="color:#3b82f6">offline</span> |
| 77/100 chars · 17 tokens · 0 dups de NAME/SUB · 0 MISMATCH | 96/100 chars · 12 tokens · 0 dups · +3 apostas · 4 chars livres |

Name e subtitle: **mantém** (nenhuma palavra muda). Volume oficial: não medido neste storefront — Pop é Astro (5 = desconhecido). NAME/SUBTITLE (`chi`, `tiêu`, `lý`) seguram 3 posições; `offline` #11 e `biểu đồ chi tiêu` #12 seguem.

### 🔴 SAIU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `tiền` | 28 | 62 | OUT | Sílaba solta, PARTIAL, sem posição. |

### 🟢 ENTROU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `danh mục` | — | — | — | Completa `chi tiêu theo danh mục` (d=11), `ngân sách theo danh mục` (d=5). |
| `widget` | — | — | — | Nunca vendido em vi; mecanismo **#1** em cs/el/hu. |
| `cố định` | — | — | — | Despesa fixa, real e nunca vendida em vi. |

### 🔄 MANTÉM

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `excel` | 77 | 60 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `pdf` | 66 | 48 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `offline` | 53 | 72 | OUT | sustenta 1 posição ≤#50 (melhor #11); token protegido, não sai |
| `tiết kiệm` | — | — | — | Rejuntado de sílabas soltas (`tiết`,`kiệm`) na palavra real — mesmo conteúdo, token correto. |
| `kế hoạch` | — | — | — | Rejuntado de sílabas soltas (`kế`,`hoạch`) na palavra real — mesmo conteúdo, token correto. |
| `sổ nhật ký` | — | — | — | Rejuntado de sílabas soltas (`sổ`,`nhật`,`ký`) na palavra real — mesmo conteúdo, token correto. |
| `cá nhân` | — | — | — | Rejuntado de sílabas soltas (`cá`,`nhân`) na palavra real — mesmo conteúdo, token correto. |
| `thống kê` | — | — | — | Rejuntado de sílabas soltas (`thống`,`kê`) na palavra real — mesmo conteúdo, token correto. |
| `biểu đồ` | — | — | — | Rejuntado de sílabas soltas (`biểu`,`đồ`) na palavra real — mesmo conteúdo, token correto. |

### 🔁 CASE-FIX / NORMALIZAÇÃO

| Antes (sílabas) | Depois (palavra) |
| --- | --- |
| `tiết,kiệm` | `tiết kiệm` |
| `kế,hoạch` | `kế hoạch` |
| `sổ,nhật,ký` | `sổ nhật ký` |
| `cá,nhân` | `cá nhân` |
| `thống,kê` | `thống kê` |
| `biểu,đồ` | `biểu đồ` |

O campo vivo estava quebrado em sílabas; rejuntar não remove conteúdo e `biểu đồ` como token exato reforça `biểu đồ chi tiêu` #12.

---

# 🇪🇸 es-ES (8 inst `1*`/90d · 0 avaliações · 1 posições ≤#50)

## 📐 Diff visual — antes / depois (es-ES)

### Name (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Mis Gastos: Cuentas y Dinero` | `Mis Gastos: Cuentas y Dinero` |
| 28/30 chars | 28/30 chars · igual |

### Subtitle (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Control financiero de gastos` | `Control financiero de gastos` |
| 28/30 chars | 28/30 chars · igual |

### Keywords (MUDA)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| <span style="color:#dc3545">dinero</span>,<span style="color:#3b82f6">presupuesto</span>,<span style="color:#dc3545">financiero</span>,<span style="color:#dc3545">ingreso</span>,<br><span style="color:#3b82f6">ahorrar</span>,<span style="color:#3b82f6">gestión</span>,<span style="color:#3b82f6">familiar</span>,<span style="color:#3b82f6">pago</span>,<br><span style="color:#3b82f6">organizador</span>,<span style="color:#dc3545">pagar</span>,<span style="color:#3b82f6">gasto</span>,<span style="color:#3b82f6">expensas</span> | <span style="color:#28a745">categoria</span>,<span style="color:#3b82f6">presupuesto</span>,<span style="color:#3b82f6">expensas</span>,<span style="color:#28a745">offline</span>,<br><span style="color:#28a745">excel</span>,<span style="color:#3b82f6">ahorrar</span>,<span style="color:#3b82f6">gestión</span>,<span style="color:#3b82f6">familiar</span>,<br><span style="color:#3b82f6">pago</span>,<span style="color:#3b82f6">organizador</span>,<span style="color:#3b82f6">gasto</span> |
| 100/100 chars · 12 tokens · 2 dups de NAME/SUB · 1 MISMATCH | 92/100 chars · 11 tokens · 0 dups · +3 apostas · 8 chars livres |

Name e subtitle: **mantém** (nenhuma palavra muda). Volume oficial: não medido neste storefront — Pop é Astro (5 = desconhecido). `expensas` segura a única posição ≤#50 (#49) e fica.

### 🔴 SAIU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `dinero` | 51 | 65 | OUT | Duplicata do NAME. |
| `financiero` | 6 | 40 | OUT | Duplicata do SUBTITLE. |
| `ingreso` | desc. | 11 | #147 | MISMATCH (N3), #147. |
| `pagar` | desc. | 67 | OUT | Redundante com `pago`. |

### 🟢 ENTROU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `categoria` | — | — | — | Completa `gastos por categoria`, `presupuesto por categoria` (d=5). |
| `offline` | — | — | — | Completa `finanzas personales offline` (d=9), `gastos offline` (d=13). |
| `excel` | — | — | — | Completa `exportar gastos excel` (d=5). Exceção de marca aprovada. |

### 🔄 MANTÉM

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `presupuesto` | 45 | 43 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `expensas` | desc. | 36 | #49 | sustenta 1 posição ≤#50 (melhor #49); token protegido, não sai |
| `ahorrar` | 44 | 39 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `gestión` | desc. | 23 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `familiar` | 25 | 51 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `pago` | 7 | 70 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `organizador` | 24 | 57 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `gasto` | desc. | 47 | #122 | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |

---

# 🇮🇳 hi (7 inst `1*`/90d · 0 avaliações · 5 posições ≤#50)

## 📐 Diff visual — antes / depois (hi)

### Name (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `मेरा खर्च: डेली बजट ट्रैकर` | `मेरा खर्च: डेली बजट ट्रैकर` |
| 26/30 chars | 26/30 chars · igual |

### Subtitle (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `पैसे का हिसाब रखें आसानी से` | `पैसे का हिसाब रखें आसानी से` |
| 27/30 chars | 27/30 chars · igual |

### Keywords (MUDA)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| <span style="color:#3b82f6">खर्चा</span>,<span style="color:#3b82f6">फाइनेंस</span>,<span style="color:#dc3545">सेविंग्स</span>,<span style="color:#3b82f6">मनी</span>,<br><span style="color:#3b82f6">एक्सपेंस</span>,<span style="color:#3b82f6">डायरी</span>,<span style="color:#dc3545">खाता</span>,<span style="color:#3b82f6">रिपोर्ट</span>,<br><span style="color:#3b82f6">ऑफलाइन</span>,<span style="color:#dc3545">बचत</span>,<span style="color:#3b82f6">पीडीएफ</span>,<span style="color:#3b82f6">एक्सेल</span>,<br><span style="color:#3b82f6">कैलेंडर</span>,<span style="color:#3b82f6">प्लानर</span> | <span style="color:#28a745">मासिक</span>,<span style="color:#28a745">कैटेगरी</span>,<span style="color:#28a745">फिक्स्ड</span>,<span style="color:#3b82f6">एक्सपेंस</span>,<br><span style="color:#3b82f6">खर्चा</span>,<span style="color:#3b82f6">एक्सेल</span>,<span style="color:#3b82f6">फाइनेंस</span>,<span style="color:#3b82f6">रिपोर्ट</span>,<br><span style="color:#3b82f6">ऑफलाइन</span>,<span style="color:#3b82f6">पीडीएफ</span>,<span style="color:#3b82f6">कैलेंडर</span>,<span style="color:#3b82f6">डायरी</span>,<br><span style="color:#3b82f6">प्लानर</span>,<span style="color:#3b82f6">मनी</span> |
| 94/100 chars · 14 tokens · 0 dups de NAME/SUB · 3 MISMATCH | 98/100 chars · 14 tokens · 0 dups · +3 apostas · 2 chars livres |

Name e subtitle: **mantém** (nenhuma palavra muda). Volume oficial: não medido neste storefront — Pop é Astro (5 = desconhecido). `एक्सपेंस` **#3**, `खर्चा` **#2**, `फाइनेंस` #26, `एक्सेल` #43 seguem.

### 🔴 SAIU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `सेविंग्स` | desc. | 5 | **#6** | MISMATCH (N9). **Cai #6** — trade-off nomeado (protege só a si mesma; 7 inst/90d). |
| `खाता` | desc. | 41 | OUT | MISMATCH (N18). |
| `बचत` | desc. | 11 | #177 | MISMATCH (N9), só #177. |

### 🟢 ENTROU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `मासिक` | — | — | — | Completa `मासिक खर्च`, `मासिक बजट` (d=5). |
| `कैटेगरी` | — | — | — | Completa `कैटेगरी बजट` (d=5). |
| `फिक्स्ड` | — | — | — | Completa `फिक्स्ड खर्च` (d=5). |

### 🔄 MANTÉM

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `एक्सपेंस` | desc. | 8 | **#3** | sustenta 1 posição ≤#50 (melhor **#3**); token protegido, não sai |
| `खर्चा` | desc. | 39 | OUT | sustenta 1 posição ≤#50 (melhor **#2**); token protegido, não sai |
| `एक्सेल` | desc. | 21 | #43 | sustenta 1 posição ≤#50 (melhor #43); token protegido, não sai |
| `फाइनेंस` | desc. | 9 | #26 | sustenta 1 posição ≤#50 (melhor #26); token protegido, não sai |
| `रिपोर्ट` | desc. | 15 | #94 | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `ऑफलाइन` | desc. | 42 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `पीडीएफ` | desc. | 19 | #170 | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `कैलेंडर` | desc. | 32 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `डायरी` | desc. | 15 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `प्लानर` | desc. | 37 | #126 | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `मनी` | desc. | 74 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |

---

# 🇷🇺 ru (6 inst `1*`/90d · 0 avaliações · 0 posições ≤#50)

## 📐 Diff visual — antes / depois (ru)

### Name (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Мои расходы: учет финансов` | `Мои расходы: учет финансов` |
| 26/30 chars | 26/30 chars · igual |

### Subtitle (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Контроль трат и личный бюджет` | `Контроль трат и личный бюджет` |
| 29/30 chars | 29/30 chars · igual |

### Keywords (MUDA)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| <span style="color:#3b82f6">деньги</span>,<span style="color:#3b82f6">календарь</span>,<span style="color:#3b82f6">аналитика</span>,<span style="color:#dc3545">цели</span>,<br><span style="color:#3b82f6">экспорт</span>,<span style="color:#dc3545">планирование</span>,<span style="color:#3b82f6">экономия</span>,<span style="color:#dc3545">кошелек</span>,<br><span style="color:#dc3545">сбережения</span>,<span style="color:#3b82f6">отчет</span> | <span style="color:#28a745">категории</span>,<span style="color:#28a745">оффлайн</span>,<span style="color:#28a745">постоянные</span>,<span style="color:#3b82f6">календарь</span>,<br><span style="color:#3b82f6">аналитика</span>,<span style="color:#3b82f6">экспорт</span>,<span style="color:#3b82f6">отчет</span>,<span style="color:#3b82f6">экономия</span>,<br><span style="color:#3b82f6">деньги</span> |
| 86/100 chars · 10 tokens · 0 dups de NAME/SUB · 2 MISMATCH | 78/100 chars · 9 tokens · 0 dups · +3 apostas · 22 chars livres |

Name e subtitle: **mantém** (nenhuma palavra muda). Volume oficial: não medido neste storefront — Pop é Astro (5 = desconhecido). 0 posições ≤#50 no russo — recomposição sem custo de proteção.

### 🔴 SAIU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `цели` | 32 | 39 | OUT | PARTIAL (metas = tetos de gasto, N9), sem posição. |
| `планирование` | 34 | 51 | OUT | PARTIAL, sem posição. |
| `кошелек` | 67 | 53 | OUT | MISMATCH (N18). |
| `сбережения` | desc. | 19 | #177 | MISMATCH (N9), só #177. |

### 🟢 ENTROU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `категории` | — | — | — | Completa `расходы по категориям`, `бюджет по категориям` (d=5). |
| `оффлайн` | — | — | — | Completa `расходы оффлайн` (d=5). |
| `постоянные` | — | — | — | Completa `постоянные расходы` (d=5). |

### 🔄 MANTÉM

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `календарь` | 67 | 58 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `аналитика` | 28 | 23 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `экспорт` | desc. | 19 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `отчет` | desc. | 43 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `экономия` | desc. | 46 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `деньги` | 57 | 53 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |

---

# 🇳🇱 nl-NL (4 inst `1*`/90d · 0 avaliações · 5 posições ≤#50)

## 📐 Diff visual — antes / depois (nl-NL)

### Name (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Mijn Uitgaven: Budgetbeheer` | `Mijn Uitgaven: Budgetbeheer` |
| 27/30 chars | 27/30 chars · igual |

### Subtitle (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Snel geld & budget bijhouden` | `Snel geld & budget bijhouden` |
| 28/30 chars | 28/30 chars · igual |

### Keywords (MUDA)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| <span style="color:#3b82f6">financien</span>,<span style="color:#3b82f6">sparen</span>,<span style="color:#dc3545">kasboek</span>,<span style="color:#3b82f6">kosten</span>,<br><span style="color:#3b82f6">beheer</span>,<span style="color:#dc3545">administratie</span>,<span style="color:#3b82f6">exporteren</span>,<span style="color:#3b82f6">grafiek</span>,<br><span style="color:#3b82f6">categorie</span>,<span style="color:#3b82f6">offline</span>,<span style="color:#3b82f6">pdf</span>,<span style="color:#3b82f6">excel</span> | <span style="color:#28a745">widget</span>,<span style="color:#28a745">overzicht</span>,<span style="color:#28a745">vaste</span>,<span style="color:#3b82f6">grafiek</span>,<br><span style="color:#3b82f6">excel</span>,<span style="color:#3b82f6">offline</span>,<span style="color:#3b82f6">categorie</span>,<span style="color:#3b82f6">kosten</span>,<br><span style="color:#3b82f6">exporteren</span>,<span style="color:#3b82f6">pdf</span>,<span style="color:#3b82f6">financien</span>,<span style="color:#3b82f6">sparen</span>,<br><span style="color:#3b82f6">beheer</span> |
| 99/100 chars · 12 tokens · 0 dups de NAME/SUB · 2 MISMATCH | 100/100 chars · 13 tokens · 0 dups · +3 apostas · 0 chars livres |

Name e subtitle: **mantém** (nenhuma palavra muda). Volume oficial: não medido neste storefront — Pop é Astro (5 = desconhecido). `grafiek` **#6**, `excel` **#7**, `offline` #24 seguem.

### 🔴 SAIU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `kasboek` | 21 | 17 | #116 | MISMATCH (N11), só #116. |
| `administratie` | desc. | 37 | OUT | MISMATCH (N11). |

### 🟢 ENTROU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `widget` | — | — | — | Completa `uitgaven widget` (d=5). |
| `overzicht` | — | — | — | Completa `financien overzicht` (d=5). |
| `vaste` | — | — | — | Despesa fixa, real e nunca vendida em nl. |

### 🔄 MANTÉM

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `grafiek` | desc. | 34 | OUT | sustenta 1 posição ≤#50 (melhor **#6**); token protegido, não sai |
| `excel` | 71 | 55 | OUT | sustenta 1 posição ≤#50 (melhor **#7**); token protegido, não sai |
| `offline` | 56 | 63 | OUT | sustenta 1 posição ≤#50 (melhor #24); token protegido, não sai |
| `categorie` | desc. | 21 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `kosten` | desc. | 42 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `exporteren` | desc. | 5 | #196 | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `pdf` | 64 | 57 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `financien` | desc. | 39 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `sparen` | 17 | 40 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `beheer` | desc. | 23 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |

---

# 🇫🇮 fi (3 inst `1*`/90d · 1 avaliações · 9 posições ≤#50)

## 📐 Diff visual — antes / depois (fi)

### Name (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Omat Menot: Budjetti & Raha` | `Omat Menot: Budjetti & Raha` |
| 27/30 chars | 27/30 chars · igual |

### Subtitle (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Helppo kuluseuranta ja säästö` | `Helppo kuluseuranta ja säästö` |
| 29/30 chars | 29/30 chars · igual |

### Keywords (MUDA)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| <span style="color:#3b82f6">kirjaus</span>,<span style="color:#dc3545">laskuri</span>,<span style="color:#3b82f6">säästäminen</span>,<span style="color:#3b82f6">excel</span>,<br><span style="color:#dc3545">pdf</span>,<span style="color:#3b82f6">kaavio</span>,<span style="color:#3b82f6">widget</span>,<span style="color:#3b82f6">offline</span>,<br><span style="color:#3b82f6">kalenteri</span>,<span style="color:#3b82f6">kustannukset</span> | <span style="color:#28a745">kategoria</span>,<span style="color:#28a745">kuukausi</span>,<span style="color:#28a745">kiinteat</span>,<span style="color:#3b82f6">excel</span>,<br><span style="color:#3b82f6">kaavio</span>,<span style="color:#3b82f6">widget</span>,<span style="color:#3b82f6">offline</span>,<span style="color:#3b82f6">kalenteri</span>,<br><span style="color:#3b82f6">kustannukset</span>,<span style="color:#3b82f6">kirjaus</span>,<span style="color:#3b82f6">säästäminen</span> |
| 82/100 chars · 10 tokens · 0 dups de NAME/SUB · 1 MISMATCH | 98/100 chars · 11 tokens · 0 dups · +3 apostas · 2 chars livres |

Name e subtitle: **mantém** (nenhuma palavra muda). Volume oficial: não medido neste storefront — Pop é Astro (5 = desconhecido). `excel` **#1**, `kaavio` **#2**, `widget`/`offline` **#8** seguem.

### 🔴 SAIU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `laskuri` | desc. | 32 | OUT | MISMATCH (quem busca calculadora quer calculadora). |
| `pdf` | 60 | 47 | OUT | FIT, mas zero composição medida em fi; `excel` carrega o export (`menot excel` **#1**). |

### 🟢 ENTROU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `kategoria` | — | — | — | Completa `menot kategorioittain`, `budjetti kategorioittain` (d=5). |
| `kuukausi` | — | — | — | Completa `budjetti kuukausi`, `kuukausittaiset menot` (d=5). |
| `kiinteat` | — | — | — | Completa `kiinteat kustannukset` (d=5). |

### 🔄 MANTÉM

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `excel` | 65 | 43 | OUT | sustenta 1 posição ≤#50 (melhor **#1**); token protegido, não sai |
| `kaavio` | desc. | 9 | #177 | sustenta 1 posição ≤#50 (melhor **#2**); token protegido, não sai |
| `widget` | 59 | 45 | OUT | sustenta 1 posição ≤#50 (melhor **#8**); token protegido, não sai |
| `offline` | 41 | 50 | OUT | sustenta 1 posição ≤#50 (melhor **#8**); token protegido, não sai |
| `kalenteri` | 67 | 35 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `kustannukset` | desc. | 5 | #24 | sustenta 1 posição ≤#50 (melhor #24); token protegido, não sai |
| `kirjaus` | desc. | 36 | #136 | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `säästäminen` | desc. | 17 | #43 | sustenta 1 posição ≤#50 (melhor #43); token protegido, não sai |

---

# 🇮🇱 he (3 inst `1*`/90d · 0 avaliações · 6 posições ≤#50)

## 📐 Diff visual — antes / depois (he)

### Name (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `ההוצאות שלי: מעקב וניהול` | `ההוצאות שלי: מעקב וניהול` |
| 24/30 chars | 24/30 chars · igual |

### Subtitle (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `איפה הכסף? שליטה בתקציב` | `איפה הכסף? שליטה בתקציב` |
| 23/30 chars | 23/30 chars · igual |

### Keywords (MUDA)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| <span style="color:#3b82f6">חיסכון</span>,<span style="color:#3b82f6">תכנון</span>,<span style="color:#3b82f6">דוח</span>,<span style="color:#3b82f6">אקסל</span>,<br><span style="color:#3b82f6">גרפים</span>,<span style="color:#3b82f6">קטגוריות</span>,<span style="color:#dc3545">יעדים</span>,<span style="color:#3b82f6">אישי</span>,<br><span style="color:#3b82f6">יומי</span>,<span style="color:#3b82f6">חודשי</span>,<span style="color:#3b82f6">כספים</span>,<span style="color:#3b82f6">פיננסים</span> | <span style="color:#28a745">אופליין</span>,<span style="color:#28a745">קבועות</span>,<span style="color:#28a745">תקציב</span>,<span style="color:#3b82f6">קטגוריות</span>,<br><span style="color:#3b82f6">גרפים</span>,<span style="color:#3b82f6">אקסל</span>,<span style="color:#3b82f6">דוח</span>,<span style="color:#3b82f6">חודשי</span>,<br><span style="color:#3b82f6">יומי</span>,<span style="color:#3b82f6">תכנון</span>,<span style="color:#3b82f6">חיסכון</span>,<span style="color:#3b82f6">אישי</span>,<br><span style="color:#3b82f6">כספים</span>,<span style="color:#3b82f6">פיננסים</span> |
| 72/100 chars · 12 tokens · 0 dups de NAME/SUB · 0 MISMATCH | 87/100 chars · 14 tokens · 0 dups · +3 apostas · 13 chars livres |

Name e subtitle: **mantém** (nenhuma palavra muda). Volume oficial: não medido neste storefront — Pop é Astro (5 = desconhecido). `קטגוריות` #18 segue.

### 🔴 SAIU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `יעדים` | desc. | 5 | #153 | PARTIAL (metas = tetos, N9), só #153. |

### 🟢 ENTROU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `אופליין` | — | — | — | Completa `הוצאות אופליין` (d=5). |
| `קבועות` | — | — | — | Completa `הוצאות קבועות` (d=5). |
| `תקציב` | desc. | 17 | OUT | Forma nua (o SUBTITLE só tem `בתקציב`); completa `תקציב לפי קטגוריה`, `ניהול תקציב אישי` (d=5), `תקציב חודשי` (d=7). |

### 🔄 MANTÉM

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `קטגוריות` | desc. | 13 | #18 | sustenta 1 posição ≤#50 (melhor #18); token protegido, não sai |
| `גרפים` | desc. | 5 | #61 | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `אקסל` | 58 | 38 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `דוח` | desc. | 19 | #163 | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `חודשי` | desc. | 15 | #129 | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `יומי` | 31 | 38 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `תכנון` | desc. | 21 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `חיסכון` | desc. | 17 | #247 | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `אישי` | desc. | 17 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `כספים` | desc. | 21 | #171 | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `פיננסים` | desc. | 34 | #121 | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |

---

# 🇳🇴 no (3 inst `1*`/90d · 0 avaliações · 9 posições ≤#50)

## 📐 Diff visual — antes / depois (no)

### Name (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Mine Utgifter: Budsjett` | `Mine Utgifter: Budsjett` |
| 23/30 chars | 23/30 chars · igual |

### Subtitle (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Enkel oversikt og sparing` | `Enkel oversikt og sparing` |
| 25/30 chars | 25/30 chars · igual |

### Keywords (MUDA)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| <span style="color:#dc3545">økonomi</span>,<span style="color:#3b82f6">penger</span>,<span style="color:#dc3545">regnskap</span>,<span style="color:#3b82f6">dagbok</span>,<br><span style="color:#3b82f6">kategori</span>,<span style="color:#3b82f6">excel</span>,<span style="color:#3b82f6">pdf</span>,<span style="color:#3b82f6">faste</span>,<br><span style="color:#3b82f6">widget</span>,<span style="color:#3b82f6">privatøkonomi</span>,<span style="color:#3b82f6">kontroll</span>,<span style="color:#3b82f6">logg</span> | <span style="color:#28a745">offline</span>,<span style="color:#28a745">manedlig</span>,<span style="color:#28a745">daglige</span>,<span style="color:#3b82f6">kategori</span>,<br><span style="color:#3b82f6">excel</span>,<span style="color:#3b82f6">widget</span>,<span style="color:#3b82f6">faste</span>,<span style="color:#3b82f6">pdf</span>,<br><span style="color:#3b82f6">kontroll</span>,<span style="color:#3b82f6">logg</span>,<span style="color:#3b82f6">privatøkonomi</span>,<span style="color:#3b82f6">dagbok</span>,<br><span style="color:#3b82f6">penger</span> |
| 90/100 chars · 12 tokens · 0 dups de NAME/SUB · 1 MISMATCH | 98/100 chars · 13 tokens · 0 dups · +3 apostas · 2 chars livres |

Name e subtitle: **mantém** (nenhuma palavra muda). Volume oficial: não medido neste storefront — Pop é Astro (5 = desconhecido). `excel` **#2**, `widget` **#2**, `faste` **#3**, `kategori` **#5** seguem.

### 🔴 SAIU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `økonomi` | desc. | 39 | OUT | Redundante com `privatøkonomi` (que segura #22). |
| `regnskap` | desc. | 23 | #149 | MISMATCH (N11), só #149. |

### 🟢 ENTROU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `offline` | — | — | — | Completa `utgifter offline` (d=5). |
| `manedlig` | — | — | — | Completa `manedlige utgifter` (d=5). |
| `daglige` | — | — | — | Completa `daglige utgifter` (d=5). |

### 🔄 MANTÉM

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `kategori` | desc. | 9 | #37 | sustenta 2 posições ≤#50 (melhor **#5**); token protegido, não sai |
| `excel` | 69 | 57 | OUT | sustenta 1 posição ≤#50 (melhor **#2**); token protegido, não sai |
| `widget` | 64 | 52 | OUT | sustenta 1 posição ≤#50 (melhor **#2**); token protegido, não sai |
| `faste` | desc. | 34 | OUT | sustenta 1 posição ≤#50 (melhor **#3**); token protegido, não sai |
| `pdf` | 61 | 40 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `kontroll` | desc. | 31 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `logg` | 33 | 11 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `privatøkonomi` | desc. | 32 | #243 | sustenta 1 posição ≤#50 (melhor #22); token protegido, não sai |
| `dagbok` | 60 | 21 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `penger` | desc. | 42 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |

---

# 🇺🇦 uk (3 inst `1*`/90d · 0 avaliações · 8 posições ≤#50)

## 📐 Diff visual — antes / depois (uk)

### Name (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Мої витрати: облік фінансів` | `Мої витрати: облік фінансів` |
| 27/30 chars | 27/30 chars · igual |

### Subtitle (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Зручний бюджет та аналітика` | `Зручний бюджет та аналітика` |
| 27/30 chars | 27/30 chars · igual |

### Keywords (MUDA)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| <span style="color:#3b82f6">гроші</span>,<span style="color:#dc3545">гаманець</span>,<span style="color:#3b82f6">контроль</span>,<span style="color:#dc3545">планування</span>,<br><span style="color:#3b82f6">експорт</span>,<span style="color:#dc3545">цілі</span>,<span style="color:#3b82f6">категорії</span>,<span style="color:#3b82f6">офлайн</span>,<br><span style="color:#3b82f6">звіт</span>,<span style="color:#3b82f6">календар</span>,<span style="color:#3b82f6">записи</span>,<span style="color:#3b82f6">віджет</span> | <span style="color:#28a745">постійні</span>,<span style="color:#28a745">щомісячні</span>,<span style="color:#28a745">excel</span>,<span style="color:#3b82f6">категорії</span>,<br><span style="color:#3b82f6">віджет</span>,<span style="color:#3b82f6">офлайн</span>,<span style="color:#3b82f6">звіт</span>,<span style="color:#3b82f6">календар</span>,<br><span style="color:#3b82f6">контроль</span>,<span style="color:#3b82f6">експорт</span>,<span style="color:#3b82f6">записи</span>,<span style="color:#3b82f6">гроші</span> |
| 92/100 chars · 12 tokens · 0 dups de NAME/SUB · 1 MISMATCH | 92/100 chars · 12 tokens · 0 dups · +3 apostas · 8 chars livres |

Name e subtitle: **mantém** (nenhuma palavra muda). Volume oficial: não medido neste storefront — Pop é Astro (5 = desconhecido). `віджет` #12, `звіт` #17, `офлайн` #20, `календар` #22, `категорії` #29 seguem.

### 🔴 SAIU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `гаманець` | 73 | 53 | OUT | MISMATCH (N18). |
| `планування` | desc. | 34 | #180 | PARTIAL, só #180. |
| `цілі` | desc. | 21 | OUT | PARTIAL (metas = tetos). |

### 🟢 ENTROU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `постійні` | — | — | — | Completa `постійні витрати` (d=5). |
| `щомісячні` | — | — | — | Completa `щомісячні витрати` (d=5). |
| `excel` | — | — | — | Completa `експорт витрат excel` (d=5). Exceção de marca aprovada. |

### 🔄 MANTÉM

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `категорії` | desc. | 13 | #29 | sustenta 1 posição ≤#50 (melhor #29); token protegido, não sai |
| `віджет` | 52 | 39 | OUT | sustenta 1 posição ≤#50 (melhor #12); token protegido, não sai |
| `офлайн` | 25 | 58 | OUT | sustenta 1 posição ≤#50 (melhor #20); token protegido, não sai |
| `звіт` | desc. | 13 | #108 | sustenta 1 posição ≤#50 (melhor #17); token protegido, não sai |
| `календар` | 67 | 48 | OUT | sustenta 1 posição ≤#50 (melhor #22); token protegido, não sai |
| `контроль` | desc. | 33 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `експорт` | desc. | 5 | #120 | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `записи` | desc. | 41 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `гроші` | 55 | 43 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |

---

# 🇲🇾 ms (2 inst `1*`/90d · 0 avaliações · 12 posições ≤#50)

## 📐 Diff visual — antes / depois (ms)

### Name (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Belanja Saya: Urus Kewangan` | `Belanja Saya: Urus Kewangan` |
| 27/30 chars | 27/30 chars · igual |

### Subtitle (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Catat Belanja & Bajet Harian` | `Catat Belanja & Bajet Harian` |
| 28/30 chars | 28/30 chars · igual |

### Keywords (MUDA)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| <span style="color:#3b82f6">duit</span>,<span style="color:#dc3545">wang</span>,<span style="color:#dc3545">simpanan</span>,<span style="color:#3b82f6">laporan</span>,<br><span style="color:#3b82f6">pdf</span>,<span style="color:#3b82f6">excel</span>,<span style="color:#3b82f6">perekod</span>,<span style="color:#3b82f6">penyata</span>,<br><span style="color:#3b82f6">graf</span>,<span style="color:#3b82f6">kalendar</span>,<span style="color:#3b82f6">kategori</span>,<span style="color:#3b82f6">offline</span>,<br><span style="color:#3b82f6">jimat</span> | <span style="color:#28a745">bulanan</span>,<span style="color:#28a745">tetap</span>,<span style="color:#28a745">widget</span>,<span style="color:#3b82f6">graf</span>,<br><span style="color:#3b82f6">excel</span>,<span style="color:#3b82f6">offline</span>,<span style="color:#3b82f6">perekod</span>,<span style="color:#3b82f6">penyata</span>,<br><span style="color:#3b82f6">laporan</span>,<span style="color:#3b82f6">kategori</span>,<span style="color:#3b82f6">kalendar</span>,<span style="color:#3b82f6">pdf</span>,<br><span style="color:#3b82f6">duit</span>,<span style="color:#3b82f6">jimat</span> |
| 89/100 chars · 13 tokens · 0 dups de NAME/SUB · 1 MISMATCH | 96/100 chars · 14 tokens · 0 dups · +3 apostas · 4 chars livres |

Name e subtitle: **mantém** (nenhuma palavra muda). Volume oficial: não medido neste storefront — Pop é Astro (5 = desconhecido). 12 posições ≤#50 seguem — `graf` **#1**, `excel` **#3**, `offline` **#4**, `perekod` **#5**.

### 🔴 SAIU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `wang` | desc. | 47 | OUT | Redundante com `duit`; substring de `Kewangan` (NAME). |
| `simpanan` | desc. | 19 | #154 | MISMATCH (N9), só #154. |

### 🟢 ENTROU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `bulanan` | — | — | — | Completa `bajet bulanan`, `belanja bulanan` (d=5). |
| `tetap` | — | — | — | Completa `perbelanjaan tetap` (d=5). |
| `widget` | — | — | — | Nunca vendido em ms; mecanismo **#1** em cs/el/hu. |

### 🔄 MANTÉM

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `graf` | desc. | 23 | OUT | sustenta 1 posição ≤#50 (melhor **#1**); token protegido, não sai |
| `excel` | 74 | 52 | OUT | sustenta 1 posição ≤#50 (melhor **#3**); token protegido, não sai |
| `offline` | 61 | 59 | OUT | sustenta 1 posição ≤#50 (melhor **#4**); token protegido, não sai |
| `perekod` | desc. | 5 | **#5** | sustenta 1 posição ≤#50 (melhor **#5**); token protegido, não sai |
| `penyata` | desc. | 15 | #16 | sustenta 1 posição ≤#50 (melhor #16); token protegido, não sai |
| `laporan` | desc. | 15 | #144 | sustenta 1 posição ≤#50 (melhor #11); token protegido, não sai |
| `kategori` | desc. | 7 | #21 | sustenta 1 posição ≤#50 (melhor #21); token protegido, não sai |
| `kalendar` | 39 | 39 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `pdf` | 73 | 55 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `duit` | 40 | 44 | #69 | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `jimat` | desc. | 11 | #83 | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |

---

# 🇵🇱 pl (2 inst `1*`/90d · 0 avaliações · 8 posições ≤#50)

## 📐 Diff visual — antes / depois (pl)

### Name (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Moje Wydatki: Domowe Finanse` | `Moje Wydatki: Domowe Finanse` |
| 28/30 chars | 28/30 chars · igual |

### Subtitle (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Kontrola finansów osobistych` | `Kontrola finansów osobistych` |
| 28/30 chars | 28/30 chars · igual |

### Keywords (MUDA)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| <span style="color:#3b82f6">oszczędzanie</span>,<span style="color:#dc3545">pieniądze</span>,<span style="color:#3b82f6">koszty</span>,<span style="color:#3b82f6">kategorie</span>,<br><span style="color:#3b82f6">wykresy</span>,<span style="color:#3b82f6">raporty</span>,<span style="color:#dc3545">planowanie</span>,<span style="color:#3b82f6">excel</span>,<br><span style="color:#3b82f6">pdf</span>,<span style="color:#3b82f6">offline</span>,<span style="color:#3b82f6">zapis</span> | <span style="color:#28a745">stale</span>,<span style="color:#28a745">miesieczne</span>,<span style="color:#28a745">widget</span>,<span style="color:#3b82f6">excel</span>,<br><span style="color:#3b82f6">offline</span>,<span style="color:#3b82f6">kategorie</span>,<span style="color:#3b82f6">wykresy</span>,<span style="color:#3b82f6">raporty</span>,<br><span style="color:#3b82f6">koszty</span>,<span style="color:#3b82f6">zapis</span>,<span style="color:#3b82f6">pdf</span>,<span style="color:#3b82f6">oszczędzanie</span> |
| 90/100 chars · 11 tokens · 0 dups de NAME/SUB · 0 MISMATCH | 93/100 chars · 12 tokens · 0 dups · +3 apostas · 7 chars livres |

Name e subtitle: **mantém** (nenhuma palavra muda). Volume oficial: não medido neste storefront — Pop é Astro (5 = desconhecido). `offline` **#3**, `excel` **#4**, `kategorie` #28 seguem.

### 🔴 SAIU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `pieniądze` | desc. | 36 | OUT | PARTIAL, sem posição. |
| `planowanie` | desc. | 46 | #187 | PARTIAL, só #187. |

### 🟢 ENTROU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `stale` | — | — | — | Completa `stale wydatki` (d=5). |
| `miesieczne` | — | — | — | Completa `miesieczne wydatki` (d=7). |
| `widget` | — | — | — | Nunca vendido em pl; mecanismo **#1** em cs/el/hu. |

### 🔄 MANTÉM

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `excel` | 70 | 41 | OUT | sustenta 1 posição ≤#50 (melhor **#4**); token protegido, não sai |
| `offline` | 59 | 56 | OUT | sustenta 1 posição ≤#50 (melhor **#3**); token protegido, não sai |
| `kategorie` | desc. | 9 | #28 | sustenta 1 posição ≤#50 (melhor #28); token protegido, não sai |
| `wykresy` | desc. | 19 | #66 | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `raporty` | desc. | 13 | #81 | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `koszty` | desc. | 33 | #134 | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `zapis` | desc. | 39 | #131 | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `pdf` | 66 | 50 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `oszczędzanie` | desc. | 21 | #117 | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |

---

# 🇭🇺 hu (1 inst `1*`/90d · 0 avaliações · 6 posições ≤#50)

## 📐 Diff visual — antes / depois (hu)

### Name (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Kiadásaim: Kiadáskövető` | `Kiadásaim: Kiadáskövető` |
| 23/30 chars | 23/30 chars · igual |

### Subtitle (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Egyszerű költségvetés` | `Egyszerű költségvetés` |
| 21/30 chars | 21/30 chars · igual |

### Keywords (MUDA)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| <span style="color:#3b82f6">pénzügy</span>,<span style="color:#dc3545">pénz</span>,<span style="color:#3b82f6">spórolás</span>,<span style="color:#3b82f6">költségek</span>,<br><span style="color:#3b82f6">napló</span>,<span style="color:#dc3545">tervező</span>,<span style="color:#3b82f6">statisztika</span>,<span style="color:#3b82f6">export</span>,<br><span style="color:#dc3545">célok</span>,<span style="color:#3b82f6">offline</span>,<span style="color:#3b82f6">elemzés</span>,<span style="color:#3b82f6">widget</span> | <span style="color:#28a745">excel</span>,<span style="color:#28a745">havi</span>,<span style="color:#28a745">kategoria</span>,<span style="color:#3b82f6">widget</span>,<br><span style="color:#3b82f6">offline</span>,<span style="color:#3b82f6">statisztika</span>,<span style="color:#3b82f6">elemzés</span>,<span style="color:#3b82f6">export</span>,<br><span style="color:#3b82f6">költségek</span>,<span style="color:#3b82f6">spórolás</span>,<span style="color:#3b82f6">napló</span>,<span style="color:#3b82f6">pénzügy</span> |
| 93/100 chars · 12 tokens · 0 dups de NAME/SUB · 0 MISMATCH | 95/100 chars · 12 tokens · 0 dups · +3 apostas · 5 chars livres |

Name e subtitle: **mantém** (nenhuma palavra muda). Volume oficial: não medido neste storefront — Pop é Astro (5 = desconhecido). `widget` **#1**, `spórolás` #44 seguem.

### 🔴 SAIU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `pénz` | desc. | 23 | OUT | PARTIAL, coberto pelo radical de `pénzügy`. |
| `tervező` | desc. | 23 | OUT | PARTIAL, sem posição. |
| `célok` | desc. | 7 | #155 | PARTIAL (metas = tetos), só #155. |

### 🟢 ENTROU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `excel` | — | — | — | Completa `kiadasok excel` (d=5). Exceção de marca aprovada. |
| `havi` | — | — | — | Completa `havi kiadasok`, `koltsegvetes havi` (d=5). |
| `kategoria` | — | — | — | Completa `kiadasok kategoriankent` (d=5). |

### 🔄 MANTÉM

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `widget` | 64 | 47 | OUT | sustenta 1 posição ≤#50 (melhor **#1**); token protegido, não sai |
| `offline` | 56 | 55 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `statisztika` | desc. | 13 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `elemzés` | desc. | 7 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `export` | desc. | 5 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `költségek` | desc. | 7 | #56 | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `spórolás` | desc. | 9 | #44 | sustenta 1 posição ≤#50 (melhor #44); token protegido, não sai |
| `napló` | 58 | 15 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `pénzügy` | desc. | 15 | #128 | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |

---

# 🇸🇪 sv (1 inst `1*`/90d · 0 avaliações · 8 posições ≤#50)

## 📐 Diff visual — antes / depois (sv)

### Name (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Mina Utgifter: Privatekonomi` | `Mina Utgifter: Privatekonomi` |
| 28/30 chars | 28/30 chars · igual |

### Subtitle (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Koll på Pengarna: Enkel Budget` | `Koll på Pengarna: Enkel Budget` |
| 30/30 chars | 30/30 chars · igual |

### Keywords (MUDA)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| <span style="color:#dc3545">spara</span>,<span style="color:#dc3545">sparande</span>,<span style="color:#3b82f6">kostnad</span>,<span style="color:#3b82f6">kostnader</span>,<br><span style="color:#3b82f6">analys</span>,<span style="color:#3b82f6">månad</span>,<span style="color:#3b82f6">rapport</span>,<span style="color:#3b82f6">excel</span>,<br><span style="color:#3b82f6">pdf</span>,<span style="color:#3b82f6">dagbok</span>,<span style="color:#3b82f6">offline</span>,<span style="color:#dc3545">mål</span>,<br><span style="color:#3b82f6">fasta</span> | <span style="color:#28a745">kategori</span>,<span style="color:#28a745">widget</span>,<span style="color:#28a745">dagliga</span>,<span style="color:#3b82f6">excel</span>,<br><span style="color:#3b82f6">offline</span>,<span style="color:#3b82f6">fasta</span>,<span style="color:#3b82f6">kostnader</span>,<span style="color:#3b82f6">kostnad</span>,<br><span style="color:#3b82f6">analys</span>,<span style="color:#3b82f6">rapport</span>,<span style="color:#3b82f6">månad</span>,<span style="color:#3b82f6">dagbok</span>,<br><span style="color:#3b82f6">pdf</span> |
| 88/100 chars · 13 tokens · 0 dups de NAME/SUB · 0 MISMATCH | 93/100 chars · 13 tokens · 0 dups · +3 apostas · 7 chars livres |

Name e subtitle: **mantém** (nenhuma palavra muda). Volume oficial: não medido neste storefront — Pop é Astro (5 = desconhecido). `fasta`, `kostnad`, `excel`, `offline` — todos **#2** — seguem.

### 🔴 SAIU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `spara` | desc. | 60 | OUT | PARTIAL (poupança, N9), sem posição. |
| `sparande` | desc. | 54 | OUT | Par redundante de `spara`, sem posição. |
| `mål` | desc. | 43 | OUT | PARTIAL (metas = tetos). |

### 🟢 ENTROU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `kategori` | — | — | — | Completa `utgifter per kategori`, `budget kategori` (d=5). |
| `widget` | — | — | — | Completa `utgifter widget` (d=5). |
| `dagliga` | — | — | — | Completa `dagliga utgifter` (d=5). |

### 🔄 MANTÉM

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `excel` | 67 | 51 | OUT | sustenta 1 posição ≤#50 (melhor **#2**); token protegido, não sai |
| `offline` | 56 | 60 | OUT | sustenta 1 posição ≤#50 (melhor **#2**); token protegido, não sai |
| `fasta` | desc. | 23 | OUT | sustenta 1 posição ≤#50 (melhor **#2**); token protegido, não sai |
| `kostnader` | desc. | 7 | #112 | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `kostnad` | desc. | 7 | #118 | sustenta 1 posição ≤#50 (melhor **#2**); token protegido, não sai |
| `analys` | desc. | 11 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `rapport` | desc. | 21 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `månad` | desc. | 13 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `dagbok` | 61 | 49 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `pdf` | 66 | 51 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |

---

# 🇨🇿 cs (0 inst `1*`/90d · 0 avaliações · 10 posições ≤#50)

## 📐 Diff visual — antes / depois (cs)

### Name (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Moje Výdaje: Správa Financí` | `Moje Výdaje: Správa Financí` |
| 27/30 chars | 27/30 chars · igual |

### Subtitle (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Peníze pod kontrolou, rozpočet` | `Peníze pod kontrolou, rozpočet` |
| 30/30 chars | 30/30 chars · igual |

### Keywords (MUDA)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| <span style="color:#3b82f6">sledování</span>,<span style="color:#dc3545">úspory</span>,<span style="color:#3b82f6">šetření</span>,<span style="color:#3b82f6">grafy</span>,<br><span style="color:#3b82f6">kategorie</span>,<span style="color:#3b82f6">export</span>,<span style="color:#3b82f6">widget</span>,<span style="color:#3b82f6">offline</span>,<br><span style="color:#dc3545">cíle</span>,<span style="color:#3b82f6">deník</span>,<span style="color:#dc3545">platby</span>,<span style="color:#3b82f6">přehled</span> | <span style="color:#28a745">excel</span>,<span style="color:#28a745">pravidelne</span>,<span style="color:#28a745">mesicni</span>,<span style="color:#3b82f6">widget</span>,<br><span style="color:#3b82f6">offline</span>,<span style="color:#3b82f6">kategorie</span>,<span style="color:#3b82f6">grafy</span>,<span style="color:#3b82f6">přehled</span>,<br><span style="color:#3b82f6">export</span>,<span style="color:#3b82f6">sledování</span>,<span style="color:#3b82f6">šetření</span>,<span style="color:#3b82f6">deník</span> |
| 88/100 chars · 12 tokens · 0 dups de NAME/SUB · 2 MISMATCH | 94/100 chars · 12 tokens · 0 dups · +3 apostas · 6 chars livres |

Name e subtitle: **mantém** (nenhuma palavra muda). Volume oficial: não medido neste storefront — Pop é Astro (5 = desconhecido). `widget` **#1**, `offline` **#2**, `šetření` **#10**, `kategorie` #15 seguem.

### 🔴 SAIU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `úspory` | desc. | 19 | #56 | MISMATCH (N9), só #56. |
| `cíle` | desc. | 11 | #102 | PARTIAL (metas = tetos), só #102. |
| `platby` | desc. | 39 | #75 | MISMATCH (N8), só #75. |

### 🟢 ENTROU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `excel` | — | — | — | Completa `vydaje excel` (d=11). Exceção de marca aprovada. |
| `pravidelne` | — | — | — | Completa `pravidelne vydaje` (d=5). |
| `mesicni` | — | — | — | Completa `mesicni vydaje` (d=7). |

### 🔄 MANTÉM

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `widget` | 61 | 54 | OUT | sustenta 1 posição ≤#50 (melhor **#1**); token protegido, não sai |
| `offline` | 56 | 51 | OUT | sustenta 1 posição ≤#50 (melhor **#2**); token protegido, não sai |
| `kategorie` | desc. | 5 | #15 | sustenta 1 posição ≤#50 (melhor #15); token protegido, não sai |
| `grafy` | 32 | 19 | #135 | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `přehled` | desc. | 11 | #80 | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `export` | desc. | 5 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `sledování` | desc. | 23 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `šetření` | desc. | 7 | **#10** | sustenta 1 posição ≤#50 (melhor **#10**); token protegido, não sai |
| `deník` | 56 | 23 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |

---

# 🇩🇰 da (0 inst `1*`/90d · 0 avaliações · 6 posições ≤#50)

## 📐 Diff visual — antes / depois (da)

### Name (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Mine Udgifter: Privatøkonomi` | `Mine Udgifter: Privatøkonomi` |
| 28/30 chars | 28/30 chars · igual |

### Subtitle (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Enkel udgiftsstyring & budget` | `Enkel udgiftsstyring & budget` |
| 29/30 chars | 29/30 chars · igual |

### Keywords (MUDA)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| <span style="color:#3b82f6">forbrug</span>,<span style="color:#dc3545">regnskab</span>,<span style="color:#3b82f6">penge</span>,<span style="color:#3b82f6">opsparing</span>,<br><span style="color:#3b82f6">oversigt</span>,<span style="color:#3b82f6">kalender</span>,<span style="color:#3b82f6">kontrol</span>,<span style="color:#3b82f6">excel</span>,<br><span style="color:#3b82f6">pdf</span>,<span style="color:#3b82f6">dagbog</span>,<span style="color:#dc3545">finans</span>,<span style="color:#dc3545">planlægning</span> | <span style="color:#28a745">widget</span>,<span style="color:#28a745">faste</span>,<span style="color:#28a745">offline</span>,<span style="color:#3b82f6">excel</span>,<br><span style="color:#3b82f6">kalender</span>,<span style="color:#3b82f6">oversigt</span>,<span style="color:#3b82f6">kontrol</span>,<span style="color:#3b82f6">forbrug</span>,<br><span style="color:#3b82f6">pdf</span>,<span style="color:#3b82f6">dagbog</span>,<span style="color:#3b82f6">penge</span>,<span style="color:#3b82f6">opsparing</span> |
| 94/100 chars · 12 tokens · 0 dups de NAME/SUB · 1 MISMATCH | 87/100 chars · 12 tokens · 0 dups · +3 apostas · 13 chars livres |

Name e subtitle: **mantém** (nenhuma palavra muda). Volume oficial: não medido neste storefront — Pop é Astro (5 = desconhecido). `excel` **#5**, `forbrug` **#7**, `oversigt` **#7** seguem.

### 🔴 SAIU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `regnskab` | desc. | 39 | OUT | MISMATCH (N11). |
| `finans` | 39 | 41 | OUT | PARTIAL amplo, sem posição. |
| `planlægning` | desc. | 41 | OUT | PARTIAL, sem posição. |

### 🟢 ENTROU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `widget` | — | — | — | Completa `udgifter widget` (d=5). |
| `faste` | — | — | — | Completa `faste udgifter` (d=5); mesmo token é **#3** no norueguês. |
| `offline` | — | — | — | Completa `udgifter offline` (d=5). |

### 🔄 MANTÉM

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `excel` | 68 | 49 | OUT | sustenta 1 posição ≤#50 (melhor **#5**); token protegido, não sai |
| `kalender` | 74 | 44 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `oversigt` | desc. | 34 | #120 | sustenta 1 posição ≤#50 (melhor **#7**); token protegido, não sai |
| `kontrol` | desc. | 17 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `forbrug` | desc. | 36 | OUT | sustenta 1 posição ≤#50 (melhor **#7**); token protegido, não sai |
| `pdf` | 61 | 52 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `dagbog` | 61 | 17 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `penge` | desc. | 43 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `opsparing` | desc. | 17 | #216 | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |

---

# 🇬🇷 el (0 inst `1*`/90d · 1 avaliações · 5 posições ≤#50)

## 📐 Diff visual — antes / depois (el)

### Name (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Έξοδα: Διαχείριση Χρημάτων` | `Έξοδα: Διαχείριση Χρημάτων` |
| 26/30 chars | 26/30 chars · igual |

### Subtitle (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `Προϋπολογισμός & Αποταμίευση` | `Προϋπολογισμός & Αποταμίευση` |
| 28/30 chars | 28/30 chars · igual |

### Keywords (MUDA)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| <span style="color:#3b82f6">οικονομία</span>,<span style="color:#3b82f6">οικονομικά</span>,<span style="color:#3b82f6">αγορές</span>,<span style="color:#dc3545">ταμείο</span>,<br><span style="color:#3b82f6">ημερολόγιο</span>,<span style="color:#3b82f6">κατηγορίες</span>,<span style="color:#dc3545">στόχοι</span>,<span style="color:#3b82f6">εξαγωγή</span>,<br><span style="color:#3b82f6">pdf</span>,<span style="color:#3b82f6">excel</span>,<span style="color:#3b82f6">widget</span> | <span style="color:#28a745">offline</span>,<span style="color:#28a745">μηνιαια</span>,<span style="color:#28a745">παγια</span>,<span style="color:#3b82f6">κατηγορίες</span>,<br><span style="color:#3b82f6">excel</span>,<span style="color:#3b82f6">widget</span>,<span style="color:#3b82f6">ημερολόγιο</span>,<span style="color:#3b82f6">εξαγωγή</span>,<br><span style="color:#3b82f6">pdf</span>,<span style="color:#3b82f6">οικονομία</span>,<span style="color:#3b82f6">οικονομικά</span>,<span style="color:#3b82f6">αγορές</span> |
| 88/100 chars · 11 tokens · 0 dups de NAME/SUB · 1 MISMATCH | 96/100 chars · 12 tokens · 0 dups · +3 apostas · 4 chars livres |

Name e subtitle: **mantém** (nenhuma palavra muda). Volume oficial: não medido neste storefront — Pop é Astro (5 = desconhecido). `widget` **#1**, `excel` **#5**, `κατηγορίες` **#10** seguem.

### 🔴 SAIU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `ταμείο` | desc. | 9 | #71 | MISMATCH (N11), só #71. |
| `στόχοι` | desc. | 7 | #126 | PARTIAL (metas = tetos), só #126. |

### 🟢 ENTROU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `offline` | — | — | — | Completa `εξοδα offline` (d=5). |
| `μηνιαια` | — | — | — | Completa `μηνιαια εξοδα`, `προυπολογισμος μηνιαιος` (d=5). |
| `παγια` | — | — | — | Completa `παγια εξοδα` (d=5). |

### 🔄 MANTÉM

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `κατηγορίες` | desc. | 5 | **#10** | sustenta 1 posição ≤#50 (melhor **#10**); token protegido, não sai |
| `excel` | 68 | 47 | OUT | sustenta 1 posição ≤#50 (melhor **#5**); token protegido, não sai |
| `widget` | 58 | 44 | OUT | sustenta 1 posição ≤#50 (melhor **#1**); token protegido, não sai |
| `ημερολόγιο` | desc. | 36 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `εξαγωγή` | desc. | 7 | #154 | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `pdf` | 69 | 52 | OUT | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `οικονομία` | desc. | 30 | #77 | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `οικονομικά` | desc. | 13 | #106 | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `αγορές` | desc. | 53 | #97 | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |

---

# 🇹🇭 th (0 inst `1*`/90d · 0 avaliações · 5 posições ≤#50)

## 📐 Diff visual — antes / depois (th)

### Name (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `My Expenses: บันทึกรายจ่าย` | `My Expenses: บันทึกรายจ่าย` |
| 26/30 chars | 26/30 chars · igual |

### Subtitle (mantém)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| `คุมงบประมาณ จัดการเงินง่ายๆ` | `คุมงบประมาณ จัดการเงินง่ายๆ` |
| 27/30 chars | 27/30 chars · igual |

### Keywords (MUDA)

| Antes (45.3.1, no ar) | Depois (45.4.0) |
| --- | --- |
| <span style="color:#3b82f6">การเงิน</span>,<span style="color:#3b82f6">สมุดบัญชี</span>,<span style="color:#dc3545">ออมเงิน</span>,<span style="color:#dc3545">ประหยัด</span>,<br><span style="color:#dc3545">บัญชี</span>,<span style="color:#3b82f6">วางแผน</span>,<span style="color:#3b82f6">กราฟ</span>,<span style="color:#3b82f6">ส่งออก</span>,<br><span style="color:#3b82f6">รายวัน</span> | <span style="color:#28a745">หมวดหมู่</span>,<span style="color:#28a745">รายเดือน</span>,<span style="color:#28a745">ประจำ</span>,<span style="color:#3b82f6">กราฟ</span>,<br><span style="color:#3b82f6">รายวัน</span>,<span style="color:#3b82f6">ส่งออก</span>,<span style="color:#3b82f6">สมุดบัญชี</span>,<span style="color:#3b82f6">การเงิน</span>,<br><span style="color:#3b82f6">วางแผน</span> |
| 65/100 chars · 9 tokens · 0 dups de NAME/SUB · 1 MISMATCH | 67/100 chars · 9 tokens · 0 dups · +3 apostas · 33 chars livres |

Name e subtitle: **mantém** (nenhuma palavra muda). Volume oficial: não medido neste storefront — Pop é Astro (5 = desconhecido). `กราฟ` #11, `การเงิน` #14, `รายวัน` #28, `สมุดบัญชี` #50 seguem. 33 chars ociosos — incompleto.

### 🔴 SAIU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `ออมเงิน` | 58 | 41 | #135 | PARTIAL (poupança), só #135. |
| `ประหยัด` | desc. | 7 | #230 | PARTIAL, só #230. |
| `บัญชี` | 54 | 59 | #123 | MISMATCH (N18: conta bancária), só #123. |

### 🟢 ENTROU

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `หมวดหมู่` | — | — | — | Completa `รายจ่ายตามหมวดหมู่` (d=5). |
| `รายเดือน` | — | — | — | Completa `รายจ่ายรายเดือน`, `งบประมาณรายเดือน` (d=9). |
| `ประจำ` | — | — | — | Completa `รายจ่ายประจำ` (d=5). |

### 🔄 MANTÉM

| Termo | Pop | Diff | Rank (solo) | Por quê |
| --- | --- | --- | --- | --- |
| `กราฟ` | 46 | 43 | OUT | sustenta 1 posição ≤#50 (melhor #11); token protegido, não sai |
| `รายวัน` | desc. | 17 | OUT | sustenta 1 posição ≤#50 (melhor #28); token protegido, não sai |
| `ส่งออก` | desc. | 5 | #205 | FIT, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |
| `สมุดบัญชี` | desc. | 43 | OUT | sustenta 1 posição ≤#50 (melhor #50); token protegido, não sai |
| `การเงิน` | 58 | 63 | OUT | sustenta 1 posição ≤#50 (melhor #14); token protegido, não sai |
| `วางแผน` | 25 | 41 | OUT | PARTIAL, sem posição ≤#50 — feeder vivo, não-MISMATCH; fica |

---

# 🧾 Fora dos campos de keyword — description na 45.4.0

Não é keyword e não move posição; entra porque é defeito **vivo na 45.3.1** e só some quando a 45.4.0 for aprovada. Conferido por GET em 02/10: nenhuma description da 45.4.0 contém mais o lixo de chat nem "100%".

| Defeito na 45.3.1 (no ar) | Locales | Na 45.4.0 |
| --- | --- | --- |
| Lixo de UI de chat no fim da description (`Tentar novamenteO Claude pode cometer erros…`) | `en-US` (locale primário) | removido |
| "100% grátis" com paywall mensal+anual (risco 2.3.1) | duro: `cs` `el` `fi` `hi` `hu` `nl-NL` `sv` `vi` · brando: `da` `ms` `no` `ru` · `pl` ("całkowicie za darmo") | reescrito: core grátis, backup na nuvem pago |
| Promessa de notificação (o app não tem framework de notificação, N6) | `de-DE` `fr-FR` `it` `ja` `ko` `ar-SA` `zh-Hans` | trocada pelo que o app faz (barra fica vermelha ao passar do teto) |
| Inglês solto ("suas **expenses**", "Organize suas **finance**") | `pt-BR` | corrigido |

---

# 🎯 Hipótese formal da iteração

> **If** a 45.4.0 entrar no ar com: de-DE NAME `Ausgaben Haushaltsbuch Budget` + SUBTITLE `Finanzen & Fixkosten verwalten` + KEYWORDS sem `konto`/`bilanz`; pt-BR com NAME/SUBTITLE intocados (`casal` fica) e só `contas`→`offline` no KEYWORDS; ja e zh-Hans reconstruídos; ko com SUBTITLE `예산·절약·생활비 한눈에`; e os 29 KEYWORDS limpos de duplicatas exatas e tokens MISMATCH,
>
> **then** até D28: ≥ 6 dos 11 DOMINATE alemães na posição-alvo (conservador; bold ≥ 8), as 47 posições do pt-BR de pé, nenhuma posição FIT/PARTIAL perdida em locale nenhum; como secundário direcional, instalações `1*` de 5,7/dia → ≥ 6,2/dia e impressões de busca de ~450/dia → ≥ 500/dia,
>
> **because** o ativo do app são 214 posições ≤#50 em cauda longa de 2 palavras (a cabeça `ausgaben` está #207 contra SERPs de 10k-127k avaliações), cada char novo foi pago por token MISMATCH ou duplicata, e as apostas completam composições cuja cabeça já está no NAME a 7× — mecanismo que já entrega top-10 em 12 storefronts do próprio app.

Baseline: **5,7 instalações `1*`/dia** (256 em 45 dias, Sales Report, conjunto exato `{1,1F,1T,F1}`); 434 updates `7*` no mesmo período, nunca somados. Impressões ~450/dia (13.053 search em 29 dias).

---

# ⚠️ Riscos da iteração

1. **Medição só direcional.** Os dois gates reprovaram e rodaram sob override do João (30/09): piso de tráfego DE 25 inst/30d (piso 100) e rating-first DE 2 avaliações (< 25). `results.final` sai sem intervalo de confiança; a leitura primária é posição dos 11 DOMINATE alemães. *Mitigação:* nenhuma vitória declarada por instalação.
2. **6 posições ≤#50 saem de propósito**, todas MISMATCH: `monatliche bilanz` #1, `konto ausgaben` #29, `haushaltskonto` #41, `tabungan bulanan` #28, `buku kas` #43, `सेविंग्स` #6. *Mitigação:* nomeadas aqui; qualquer outra posição sumindo no D7/D14 é token que saiu por acidente → PATCH.
3. **`casal` vivo no SUBTITLE pt-BR é MISMATCH** (21 posições, sem a feature). Risco de nota no BR e de 2.3.1. *Mitigação:* decisão do João de 01/10; variante sem-casal guardada; gatilhos registrados.
4. **`Bilancio` vivo no NAME italiano é MISMATCH** (só despesa, sem receita) e segura as 2 únicas posições do it (#5, #9). *Mitigação:* fica; a correção de promessa foi feita na description.
5. **`excel` em 15 locales** (marca Microsoft, 5.2.5) — exceção aprovada pelo João em 01/10 (`brand_exceptions.json`). *Mitigação:* se a review reclamar, sai dos 15 e se mede a perda nas composições `* excel` (#1 fi, #2 no/sv, #3 ms, #4 pl, #5 da/el, #7 nl).
6. **ja e zh-Hans com 13 e 15 tokens novos de uma vez** (teto de 3 liberado por reconstrução aprovada) — atribuição por token impossível. *Mitigação:* leitura por composição; as 6 posições ≤#50 dos dois seguem cobertas.
7. **PPO `9570de85` rodando atravessa a janela** (quarentena com override, regra de 04/09: versão nova ganha de PPO). *Mitigação:* o checkpoint registra a sobreposição.
8. **A 45.4.0 não é submetível hoje** (GET 02/10): `whatsNew` vazio nos 29, `promotionalText` vazio nos 29, sem build anexado. Não é risco de keyword, mas segura o D0.

---

# 📅 Cadência

D0 = `live_at` = dia em que a 45.4.0 ficar **READY_FOR_SALE** (nunca o dia do PATCH). Hoje `live_at` é desconhecido: **D7 = live_at + 7** (só re-index: os tokens novos indexaram? sem veredito, sem rollback) · **D14 = live_at + 14** (1ª leitura: `budget kategorien` saiu de #11? `ausgabenkontrolle` ≤ #3? 47 posições pt-BR de pé?) · **D28 = live_at + 28** (final por `pull_analytics.py final --write-meta`).

---

# ✋ Itens `do` pro João

1. **`whatsNew`** dos 29 locales da 45.4.0 (vazio; a ASC recusa o submit sem ele).
2. **`promotionalText`** vazio nos 29 da 45.4.0 — decidir texto (restaurar literal reintroduz "100% grátis" em 14; seguros: `pl`, `ru`). Dados em `research/promotional_text_not_inherited.json`.
3. **Build** anexado à 45.4.0 e **submissão** — ambos só com pedido dele.
4. **Tags US** auditadas à mão na ASC web (sem endpoint) — registrar o que viu em `research/tags_us.md`.
5. **`casal` (SUBTITLE pt-BR, vivo, MISMATCH)** — reabrir a variante sem-casal **se** a média do BR cair com reviews citando conta compartilhada, ou se o app ganhar modo casal. Decisão dele; o relatório só registra o gatilho.
6. **`Bilancio` (NAME it, vivo, MISMATCH)** — revisitar **se** reviews italianas citarem expectativa de balanço receita × despesa. Decisão dele.
7. **Código do app (não é ASO):** paywall cai em inglês em 9 locales (7 chaves faltando); paywall vende export como PRO e export não é gateado, e "sem anúncios" num app sem anúncio; `repeat` traduzido como "Apelante" em espanhol.
