# MCPs e Eficiência — Objetos 3d

Use sempre os MCPs ativos deste projeto para economizar tokens e aumentar a eficiência:

- **Blender (`blender_blender`) e CAD (`cad_cad`)**: use sempre as ferramentas MCP nativas para modelagem, inspeção, consultas B-Rep (`gemcad_query_model_db`), visualização (`gemcad_viewer_open`) e renders, em vez de scripts ad-hoc ou leituras extensas.
- **Tokless (`codegraph`, `context-mode`, `projectmem`)**: use `codegraph_explore` para código/scripts, `ctx_execute`/`ctx_batch` para saídas longas e `projectmem` para registrar decisões, bugs e calibrações.
- **MarkItDown (`markitdown`)**: use sempre para converter PDF/DOCX/XLSX/PPTX/HTML (datasheets, manuais, BOMs) em Markdown limpo antes de analisar.
- Não acione plugins fora do escopo deste projeto (`supabase`, `gdocs`, `gdrive`).

## Impressora 3D e Restrições FDM
- **Impressora:** Creality Ender 3 V3 SE
- **Volume útil:** `220 × 220 × 250 mm` (reservar margem de segurança → peças ≤ `210 × 210 × 240 mm`, evitar abas coladas na borda)
- **Bico padrão:** `0.4 mm` (largura de linha `0.42–0.45 mm`, altura de camada `0.20 mm` estrutural / `0.16 mm` detalhes)
- **Folgas FDM padrão:** encaixe deslizante `0.35–0.50 mm` por lado, folga para parafusos M3 `Ø 3.4 mm` passante / `Ø 4.2 mm` para insert latão M3, paredes mínimas `1.6 mm` (estético) e `3.2–4.0 mm` (estrutural).
- **Design modular:** priorizar peças que imprimam planas sem suportes ou com chanfros/pontes ≤ 45°, usando fixação por parafusos M3/encaixes quando o conjunto se aproximar do limite de `220 mm`.

## Fluxo de Visualização 3D
- **Sempre após editar um modelo 3D (`.blend`, `.scad`, `.stl`, `.glb`):** incluir no final da resposta o comando exato de terminal para abrir direto no Blender (`blender "<caminho_absoluto>.blend"`) em vez de depender apenas do preview/sidecar do IDE.
- Ao salvar arquivos `.blend`, configurar a viewport 3D para abrir em `MATERIAL` (colorido) para visualização imediata.
- Não misturar imagens de conceito gerado por IA com galerias de renders reais do modelo CAD.
