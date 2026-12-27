// =========================================================================
// SUPORTE DE LIVROS - BASES ESTRUTURAIS + 6 STLs 3D (20 x 15 x 10 cm)
// Compatível com OpenSCAD 2021.01+ / 2026.x (Manifold) | Base sem suportes
// =========================================================================

/* [1. Peça para Visualizar / Exportar STL] */
// "montagem_completa" -> inspeção visual (F5) das bases + estátuas/acessórios
// "base_impressao"    -> STL da base pronta p/ fatiar (imprima 2 cópias; uma gira 180°)
peca_para_gerar = "montagem_completa"; // ["montagem_completa", "base_impressao"]

/* [2. Dimensões das Bases (mm)] */
altura_parede    = 200; // Altura da parede vertical contra o livro (20 cm)
profundidade     = 150; // Profundidade frente -> fundo (15 cm)
largura_base_ext = 110; // Plataforma externa para estátua + acessórios (11 cm)
aba_sob_livros   = 100; // Aba fina que entra sob os livros (10 cm)

/* [3. Espessuras Estruturais (mm)] */
esp_base         = 6.0; // Plataforma rígida sob a estátua
esp_parede       = 5.0; // Parede vertical (200 mm de altura)
esp_aba_livros   = 2.4; // Aba sob os livros (6 paredes de 0.4 mm)

/* [4. Ajuste Global de Origem dos STLs] */
// Todos os 6 STLs gerados já estão normalizados com min_z = 0 (apoio direto na base).
origem_no_centro = false;

/* [5. Lado Esquerdo - Enfermeira, Pinça e Tesoura] */
usar_stl_enfermeira = true;
stl_enfermeira      = "enfermeira_3d.stl";
alt_enfermeira      = 188; // Altura final em mm (igual ao 2D Novo conjunto 2)
rot_x_enfermeira    = 0;
rot_z_enfermeira    = 0;
pos_x_enfermeira    = 36;  // Cotovelo esquerdo encosta próximo à parede vertical
pos_y_enfermeira    = 82;
offset_z_enfermeira = 0.0;

usar_stl_pinca      = true;
stl_pinca           = "pinca_3d.stl";
alt_pinca           = 70;
rot_x_pinca         = 0;
rot_z_pinca         = -12;
pos_x_pinca         = 93;
pos_y_pinca         = 44;
offset_z_pinca      = 0.0;

usar_stl_tesoura    = true;
stl_tesoura         = "tesoura_3d.stl";
alt_tesoura         = 72;
rot_x_tesoura       = 0;
rot_z_tesoura       = 16;
pos_x_tesoura       = 24;
pos_y_tesoura       = 32;
offset_z_tesoura    = 0.0;

/* [6. Lado Direito - Médico da Peste, Tórax e Coração] */
usar_stl_peste      = true;
stl_peste           = "peste_3d.stl";
alt_peste           = 188; // Altura final em mm (igual ao 2D Novo conjunto 2)
rot_x_peste         = 0;
rot_z_peste         = 0;
pos_x_peste         = 44.5; // Palmas encostadas na face da parede vertical
pos_y_peste         = 86;
offset_z_peste      = 0.0;

usar_stl_torax      = true;
stl_torax           = "torax_3d.stl";
alt_torax           = 58;
rot_x_torax         = 0;
rot_z_torax         = -16;
pos_x_torax         = 31;
pos_y_torax         = 34;
offset_z_torax      = 0.0;

usar_stl_coracao    = true;
stl_coracao         = "coracao_3d.stl";
alt_coracao         = 44;
rot_x_coracao       = 0;
rot_z_coracao       = 18;
pos_x_coracao       = 86;
pos_y_coracao       = 38;
offset_z_coracao    = 0.0;

/* [7. Preview Visual (não afeta o STL de base_impressao)] */
largura_livros_preview = 260;
mostrar_livros_preview = false;

// =========================================================================
// ROTEADOR DE SAÍDA
// =========================================================================
if (peca_para_gerar == "montagem_completa") {
    montagem_completa();
} else if (peca_para_gerar == "base_impressao") {
    base_para_impressao();
}

// =========================================================================
// CARREGADOR PADRONIZADO DE STL (NORMALIZA ALTURA PARA mm)
// =========================================================================
module peca_stl(arquivo, altura, rot_x = 0, rot_z = 0, origem_centro = true) {
    translate([0, 0, origem_centro ? altura / 2 : 0])
        rotate([0, 0, rot_z])
            resize([0, 0, altura], auto = true)
                rotate([rot_x, 0, 0])
                    import(arquivo, convexity = 10);
}

// =========================================================================
// PERFIL 2D DA BASE (PLANO XZ: X < 0 = PLATAFORMA | X > 0 = ABA LIVROS)
// =========================================================================
module perfil_base_2d() {
    x_min   = -(largura_base_ext + esp_parede);
    x_max   = aba_sob_livros;
    z_ponta = max(0.4, esp_aba_livros - 1.0);

    if (aba_sob_livros > 3) {
        polygon(points = [
            [x_min,              0],
            [x_max,              0],
            [x_max,              z_ponta],
            [x_max - 3.0,        esp_aba_livros],
            [0,                  esp_aba_livros],
            [0,                  altura_parede - 1.0],
            [-1.0,               altura_parede],
            [-esp_parede + 1.0,  altura_parede],
            [-esp_parede,        altura_parede - 1.0],
            [-esp_parede,        esp_base],
            [x_min + 1.0,        esp_base],
            [x_min,              esp_base - 1.0]
        ]);
    } else {
        polygon(points = [
            [x_min,              0],
            [0,                  0],
            [0,                  altura_parede - 1.0],
            [-1.0,               altura_parede],
            [-esp_parede + 1.0,  altura_parede],
            [-esp_parede,        altura_parede - 1.0],
            [-esp_parede,        esp_base],
            [x_min + 1.0,        esp_base],
            [x_min,              esp_base - 1.0]
        ]);
    }
}

// =========================================================================
// BASE NA ORIENTAÇÃO DE USO (LADO -1 = ESQUERDA | LADO +1 = DIREITA)
// =========================================================================
module base_montada(lado = -1) {
    if (lado == -1) {
        translate([0, profundidade, 0])
            rotate([90, 0, 0])
                linear_extrude(height = profundidade)
                    perfil_base_2d();
    } else {
        translate([0, profundidade, 0])
            rotate([0, 0, 180])
                base_montada(-1);
    }
}

// =========================================================================
// BASE DEITADA PARA IMPRESSÃO PLANA (ZERO SUPORTES)
// Dimensões na mesa: X = 200 mm | Y = 215 mm | Z = 150 mm (centrada em XY)
// =========================================================================
module base_para_impressao() {
    x_min = -(largura_base_ext + esp_parede);
    x_max = (aba_sob_livros > 3) ? aba_sob_livros : 0;

    translate([altura_parede / 2, -(x_min + x_max) / 2, 0])
        rotate([0, 0, 90])
            linear_extrude(height = profundidade)
                perfil_base_2d();
}

// =========================================================================
// MONTAGEM COMPLETA (INSPEÇÃO VISUAL NO F5)
// =========================================================================
module montagem_completa() {
    desloc = largura_livros_preview / 2;

    // Lado Esquerdo (Enfermeira + Pinça + Tesoura)
    translate([-desloc, 0, 0]) {
        color("#1E1E1E") base_montada(-1);

        if (usar_stl_enfermeira) {
            color("#5A5A5A")
                translate([-(esp_parede + pos_x_enfermeira), pos_y_enfermeira, esp_base + offset_z_enfermeira])
                    peca_stl(stl_enfermeira, alt_enfermeira, rot_x_enfermeira, rot_z_enfermeira, origem_no_centro);
        }
        if (usar_stl_pinca) {
            color("#6E6E6E")
                translate([-(esp_parede + pos_x_pinca), pos_y_pinca, esp_base + offset_z_pinca])
                    peca_stl(stl_pinca, alt_pinca, rot_x_pinca, rot_z_pinca, origem_no_centro);
        }
        if (usar_stl_tesoura) {
            color("#6E6E6E")
                translate([-(esp_parede + pos_x_tesoura), pos_y_tesoura, esp_base + offset_z_tesoura])
                    peca_stl(stl_tesoura, alt_tesoura, rot_x_tesoura, rot_z_tesoura, origem_no_centro);
        }
    }

    // Lado Direito (Médico da Peste + Tórax + Coração)
    translate([desloc, 0, 0]) {
        color("#1E1E1E") base_montada(1);

        if (usar_stl_peste) {
            color("#5A5A5A")
                translate([esp_parede + pos_x_peste, pos_y_peste, esp_base + offset_z_peste])
                    peca_stl(stl_peste, alt_peste, rot_x_peste, rot_z_peste, origem_no_centro);
        }
        if (usar_stl_torax) {
            color("#6E6E6E")
                translate([esp_parede + pos_x_torax, pos_y_torax, esp_base + offset_z_torax])
                    peca_stl(stl_torax, alt_torax, rot_x_torax, rot_z_torax, origem_no_centro);
        }
        if (usar_stl_coracao) {
            color("#6E6E6E")
                translate([esp_parede + pos_x_coracao, pos_y_coracao, esp_base + offset_z_coracao])
                    peca_stl(stl_coracao, alt_coracao, rot_x_coracao, rot_z_coracao, origem_no_centro);
        }
    }

    if (mostrar_livros_preview) {
        %translate([-desloc + 1, 5, (aba_sob_livros > 3 ? esp_aba_livros : 0)])
            cube([largura_livros_preview - 2, profundidade - 10, altura_parede + 30]);
    }
}