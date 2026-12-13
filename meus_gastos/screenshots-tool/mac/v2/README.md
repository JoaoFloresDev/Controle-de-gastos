# Prints da Mac App Store — v2 (45.4.2, dez/2026)

Substitui o set de setembro (janela pequena, headline verb-split). Tudo sem injetar clique/tecla
e SEM tocar no container do app por fora (ler/escrever `~/Library/Containers/...` de outro processo
trava num prompt de privacidade do macOS): o build Debug se semeia sozinho pelo `MG_SHOT_SEED`.

```sh
flutter build macos --debug --no-tree-shake-icons          # via buildq
xcrun swiftc -O winpid.swift -o winpid && xcrun swiftc -O render.swift -o render
./capture_all.sh "<…>/Debug/My expenses.app" "$PWD/raw" pt en es fr de it ja ko zh ar id tr
python3 make_jobs.py "$PWD/raw" "$PWD/out" && ./render out/jobs.json   # 13 locales x 5
python3 sheet.py out pt-BR sheets/pt-BR.png                             # ler cada folha antes de subir
python3 ../upload_prints.py <appStoreVersionId> --root out              # pool + read-back por checksum
```

- Debug hooks (só `kDebugMode`): `MG_SHOT_SEED` (dados), `MG_SHOT_SIZE=1180x740` (janela 2360x1480 px),
  `MG_SHOT_START` (aba), `MG_SHOT_CALENDAR=1`, `MG_SHOT_AMOUNT`/`MG_SHOT_DESC` (formulário preenchido).
- Ordem: Adicionar, Gráficos, Orçamento, Transações, Calendário. Headlines em `headlines.json`
  (fórmula dos líderes ≥ 5k: "Sem susto no fim do mês", "Saiba para onde vai seu dinheiro").
- Valores por moeda: `FACTOR` no `seed.py` (¥ x40, ₩ x300, Rp x3000, TL x10, CN¥ x2).
