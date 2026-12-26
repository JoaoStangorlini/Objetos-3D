// =========================================================================
// SUPORTE DE LIVROS - MEDICINA MACABRA (20 x 15 cm + ABA 10 cm)
// Compatível com OpenSCAD 2021.01+ / 2026.11-RC1 (Manifold) | Sem suportes
// =========================================================================

/* [1. Peça para Visualizar / Exportar STL] */
// Use "montagem_completa" APENAS no F5 (Preview).
// Para exportar STL (F6), selecione UMA peça individual por vez:
peca_para_gerar = "montagem_completa"; // ["montagem_completa", "base_esquerda", "arte_esquerda", "base_direita", "arte_direita"]

/* [2. Arquivos SVG e Estilo] */
svg_esquerdo = "enfermeira.svg";
svg_direito  = "peste.svg";

// "nenhum"           -> só os contornos pretos vazados (igual à imagem)
// "placa_retangular" -> fundo sólido atrás (opcional p/ impressão 2 cores)
tipo_fundo = "nenhum"; // ["nenhum", "placa_retangular"]

/* [3. Dimensões das Bases Independentes (mm)] */
largura_arte   = 110;  // Largura da base externa sob cada personagem (11 cm)
altura_arte    = 200;  // Altura da parede vertical que apoia o livro (20 cm)
profundidade   = 150;  // Profundidade da base / largura do livro (15 cm)

// Aba independente sob os livros (10 cm).
// Total em Y da base impressa = largura_arte + esp_parede + aba_sob_livros (215 mm):
aba_sob_livros = 100;  // [0:5:120]
esp_aba_livros = 2.4;  // Espessura da aba sob o livro (6 paredes de 0.4 mm = mais firme p/ Z = 150 mm)

/* [4. Calibração dos SVGs] */
altura_figura_esq = 188;
altura_figura_dir = 188;
largura_est_esq   = 103;
largura_est_dir   = 103;
offset_x_esq      = 0.0;
offset_y_esq      = -0.5;
offset_x_dir      = 0.0;
offset_y_dir      = -0.5;

/* [5. Espessuras e Folga de Encaixe (mm)] */
esp_base         = 5.0;  // Espessura da base sob a personagem
esp_parede       = 5.0;  // Espessura da parede vertical contra o livro (mais rígida p/ 20 cm)
esp_arte_total   = 4.0;  // Espessura dos contornos vazados (rigidez em PLA/PETG)
esp_fundo        = 1.6;  // Usado apenas se tipo_fundo == "placa_retangular"
engrossar_tracos = 0.0;  // Deixe 0 para fidelidade máxima (aumente p/ 0.15 se algum fio sumir no fatiador)
folga_encaixe    = 0.25; // Folga por lado na canaleta (0.20 a 0.30 mm)
prof_slot_base   = 2.8;  // Profundidade da canaleta na base
prof_slot_parede = 2.2;  // Profundidade da canaleta na parede vertical
pos_y_arte       = 40;   // Distância da borda frontal até a arte

/* [6. Preview Visual (não afeta as peças individuais)] */
largura_livros_preview = 260; // Maior que 2 * aba_sob_livros (200 mm) para mostrar as metades separadas
mostrar_livros_preview = false;

// --- Variáveis derivadas ---
altura_util      = altura_arte - esp_base;
margem_slot_ext  = 8.0;
margem_slot_topo = 12.0;
prof_tab_base    = prof_slot_base - 0.3;
prof_tab_parede  = prof_slot_parede - 0.3;

$fn = 16;

// =========================================================================
// ROTEADOR DE SAÍDA
// =========================================================================
if (peca_para_gerar == "montagem_completa") {
    montagem_completa();
} else if (peca_para_gerar == "base_esquerda") {
    base_L_impressao(-1);
} else if (peca_para_gerar == "arte_esquerda") {
    placa_arte(-1);
} else if (peca_para_gerar == "base_direita") {
    base_L_impressao(1);
} else if (peca_para_gerar == "arte_direita") {
    placa_arte(1);
}

// =========================================================================
// MÓDULO: MONTAGEM COMPLETA (APENAS INSPEÇÃO VISUAL NO F5)
// =========================================================================
module montagem_completa() {
    desloc = largura_livros_preview / 2;

    // Lado Esquerdo (Enfermeira) - peça independente
    translate([-desloc, 0, 0]) {
        color("#1A1A1A") base_L_montada(-1);
        color("#111111")
            translate([-esp_parede, pos_y_arte + esp_arte_total, esp_base])
                rotate([90, 0, 0])
                    placa_arte(-1);
    }

    // Lado Direito (Médica da Peste) - peça independente
    translate([desloc, 0, 0]) {
        color("#1A1A1A") base_L_montada(1);
        color("#111111")
            translate([esp_parede, pos_y_arte + esp_arte_total, esp_base])
                rotate([90, 0, 0])
                    placa_arte(1);
    }

    // Livros fantasma (apenas referência visual)
    if (mostrar_livros_preview) {
        %translate([-desloc + 1, 5, (aba_sob_livros > 3 ? esp_aba_livros : 0)])
            cube([largura_livros_preview - 2, profundidade - 10, altura_arte + 30]);
    }
}

// =========================================================================
// MÓDULO: BASE ESTRUTURAL INDEPENDENTE (ORIENTAÇÃO MONTADA)
// =========================================================================
module base_L_montada(lado = -1) {
    if (lado == -1) {
        base_L_montada_esq();
    } else {
        mirror([1, 0, 0]) base_L_montada_esq();
    }
}

module base_L_montada_esq() {
    x_min  = -(largura_arte + esp_parede);
    w_slot = esp_arte_total + 2 * folga_encaixe;
    y0     = pos_y_arte - folga_encaixe;
    y1     = y0 + w_slot;

    difference() {
        // Perfil XZ extrudado ao longo de Y
        translate([0, profundidade, 0])
            rotate([90, 0, 0])
                linear_extrude(height = profundidade)
                    if (aba_sob_livros > 3) {
                        polygon(points = [
                            [x_min,              0],
                            [aba_sob_livros,     0],
                            [aba_sob_livros,     esp_aba_livros - 1.0],
                            [aba_sob_livros - 2, esp_aba_livros],
                            [0,                  esp_aba_livros],
                            [0,                  altura_arte],
                            [-esp_parede,        altura_arte],
                            [-esp_parede,        esp_base],
                            [x_min,              esp_base]
                        ]);
                    } else {
                        // L puro para fora (zero aba embaixo dos livros)
                        polygon(points = [
                            [x_min,       0],
                            [0,           0],
                            [0,           altura_arte],
                            [-esp_parede, altura_arte],
                            [-esp_parede, esp_base],
                            [x_min,       esp_base]
                        ]);
                    }

        // Canaleta 1: Na base horizontal (teto a 45° para imprimir sem suportes)
        slot_x_len = largura_arte - margem_slot_ext + prof_slot_parede;
        translate([x_min + margem_slot_ext, 0, 0])
            rotate([0, 0, 90])
                rotate([90, 0, 0])
                    linear_extrude(height = slot_x_len)
                        polygon(points = [
                            [y0,                      esp_base + 1],
                            [y0,                      esp_base - prof_slot_base],
                            [y1,                      esp_base - prof_slot_base],
                            [y1 + prof_slot_base,     esp_base],
                            [y1 + prof_slot_base + 1, esp_base + 1]
                        ]);

        // Canaleta 2: Na parede vertical (teto a 45° autoportante)
        z_ini_slot = esp_base - prof_slot_base + 0.05;
        z_len_slot = (altura_arte - margem_slot_topo) - z_ini_slot;
        translate([0, 0, z_ini_slot])
            linear_extrude(height = z_len_slot)
                polygon(points = [
                    [-esp_parede - 1,                       y0],
                    [-esp_parede + prof_slot_parede - 0.05, y0],
                    [-esp_parede + prof_slot_parede - 0.05, y1],
                    [-esp_parede,                           y1 + prof_slot_parede - 0.05],
                    [-esp_parede - 1,                       y1 + prof_slot_parede + 1]
                ]);
    }
}

// =========================================================================
// MÓDULO: BASE ROTACIONADA PARA IMPRESSÃO PLANA (ZERO SUPORTES)
// Dimensões na mesa: X = 200 mm | Y = 215 mm | Z = 150 mm
// =========================================================================
module base_L_impressao(lado = -1) {
    translate([altura_arte, 0, 0])
        rotate([0, 0, 90])
            translate([0, altura_arte, 0])
                rotate([90, 0, 0])
                    base_L_montada(lado);
}

// =========================================================================
// MÓDULO: ARTE EM CONTORNOS VAZADOS (IMPRESSA DEITADA NO PLANO XY)
// =========================================================================
module placa_arte(lado = -1) {
    if (tipo_fundo == "nenhum") {
        // União 2D ANTES da extrusão = renderização rápida
        linear_extrude(height = esp_arte_total, convexity = 10)
            union() {
                estrutura_encaixe_2d(lado);
                arte_2d_posicionada(lado);
            }
    } else {
        esp_relevo = esp_arte_total - esp_fundo;
        union() {
            linear_extrude(height = esp_arte_total)
                estrutura_encaixe_2d(lado);

            linear_extrude(height = esp_fundo)
                translate([lado == -1 ? -largura_arte : 0, 0])
                    square([largura_arte, altura_util]);

            translate([0, 0, esp_fundo - 0.05])
                linear_extrude(height = esp_relevo + 0.05, convexity = 10)
                    arte_2d_posicionada(lado);
        }
    }
}

module estrutura_encaixe_2d(lado = -1) {
    comp_tab_base  = largura_arte - margem_slot_ext - 2.0;
    alt_tab_parede = altura_util - margem_slot_topo - 3.0;
    barra_base     = 2.2; // Ancora tênis, pinça, tesoura, caixa torácica e coração
    barra_parede   = 1.6; // Fica rente à parede preta, ancorando as mãos

    if (lado == -1) {
        translate([-largura_arte + 2, 0])
            square([largura_arte - 2, barra_base]);
        translate([-comp_tab_base, -prof_tab_base])
            square([comp_tab_base, prof_tab_base + 0.5]);

        translate([-barra_parede, 0])
            square([barra_parede, alt_tab_parede + 3]);
        translate([-0.5, -prof_tab_base])
            square([prof_tab_parede + 0.5, alt_tab_parede + prof_tab_base]);
    } else {
        square([largura_arte - 2, barra_base]);
        translate([0, -prof_tab_base])
            square([comp_tab_base, prof_tab_base + 0.5]);

        square([barra_parede, alt_tab_parede + 3]);
        translate([-prof_tab_parede, -prof_tab_base])
            square([prof_tab_parede + 0.5, alt_tab_parede + prof_tab_base]);
    }
}

module arte_2d_posicionada(lado = -1) {
    arquivo = (lado == -1) ? svg_esquerdo      : svg_direito;
    alt_fig = (lado == -1) ? altura_figura_esq : altura_figura_dir;
    larg_e  = (lado == -1) ? largura_est_esq   : largura_est_dir;
    ox      = (lado == -1) ? offset_x_esq      : offset_x_dir;
    oy      = (lado == -1) ? offset_y_esq      : offset_y_dir;

    cx = lado * (larg_e / 2);
    cy = alt_fig / 2;

    translate([cx + ox, cy + oy]) {
        if (engrossar_tracos > 0) {
            offset(delta = engrossar_tracos)
                resize([0, alt_fig], auto = true)
                    import(arquivo, center = true, dpi = 96);
        } else {
            resize([0, alt_fig], auto = true)
                import(arquivo, center = true, dpi = 96);
        }
    }
}