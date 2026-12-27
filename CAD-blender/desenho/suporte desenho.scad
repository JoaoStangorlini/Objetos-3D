// === SUPORTE MINIMALISTA 60° PARA DESENHO.STL (70 x 70 x 1.40 mm) ===
// Consumo estimado: ~11.5 cm de filamento para o par (ideal para 21 cm restantes)

// --- Parâmetros da peça ---
espessura_peca = 1.40;  // Espessura (Z) do desenho impresso
folga          = 0.30;  // Folga da fenda (0.25 = mais justo | 0.35 = mais solto)
angulo         = 60;    // Inclinação em relação à mesa (graus)

// --- Dimensões de cada pezinho (mm) ---
largura_pe     = 1.8;   // Altura (Z) na mesa (9 camadas de 0.2 mm)
esp_base       = 1.4;   // Espessura da haste no chão
esp_encosto    = 1.5;   // Espessura do encosto traseiro
esp_frente     = 1.4;   // Espessura da aba frontal
alt_encosto    = 13.0;  // Comprimento do apoio traseiro
alt_frente     = 6.0;   // Comprimento da aba frontal (discreta)
comp_tras      = 24.0;  // Pé traseiro (CM da placa cai em ~17.5 mm)
comp_frente    = 4.8;   // Pé frontal

// --- Disposição do par na mesa ---
quantidade     = 2;     // Gera os 2 pezinhos juntos
espaco_entre   = 8.0;   // Folga entre os 2 pezinhos na mesa

// === CÁLCULOS INTERNOS ===
fenda = espessura_peca + folga;
rot   = -(90 - angulo); // -30° inclina a placa a 60° com a horizontal

module perfil_pe() {
    difference() {
        union() {
            // 1. Base horizontal apoiada na mesa (y >= 0)
            translate([-comp_frente, 0])
                square([comp_frente + comp_tras, esp_base]);

            // 2. Estrutura da fenda inclinada a 60°, aparada em y = 0
            intersection() {
                translate([-50, 0])
                    square([100, 100]);

                translate([0, esp_base])
                    rotate([0, 0, rot]) {
                        // Encosto traseiro
                        translate([0, -5])
                            square([esp_encosto, alt_encosto + 5]);
                        // Aba frontal
                        translate([-(fenda + esp_frente), -5])
                            square([esp_frente, alt_frente + 5]);
                        // Fundo da fenda
                        translate([-(fenda + esp_frente), -5])
                            square([fenda + esp_frente + esp_encosto, 5]);
                    }
            }

            // 3. Pequeno reforço triangular atrás da raiz do encosto
            polygon(points = [
                [0.5, 0.5],
                [6.0, 0.5],
                [6.0, esp_base],
                [
                    esp_encosto * cos(90 - angulo) + 4.5 * sin(90 - angulo),
                    esp_base - esp_encosto * sin(90 - angulo) + 4.5 * cos(90 - angulo)
                ],
                [
                    0.2 * cos(90 - angulo) + 4.5 * sin(90 - angulo),
                    esp_base - 0.2 * sin(90 - angulo) + 4.5 * cos(90 - angulo)
                ]
            ]);
        }

        // Recorte exato da fenda de encaixe (1.40 mm + folga)
        translate([0, esp_base])
            rotate([0, 0, rot])
                translate([-fenda, 0])
                    square([fenda, alt_encosto + 10]);
    }
}

// === GERAÇÃO 3D DO PAR ===
for (i = [0 : quantidade - 1]) {
    translate([0, i * (alt_encosto * sin(angulo) + espaco_entre), 0])
        linear_extrude(height = largura_pe, convexity = 4)
            perfil_pe();
}