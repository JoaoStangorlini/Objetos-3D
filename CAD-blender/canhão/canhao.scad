// ============================================================================
// Canhao Frontal Modular v15.5 — LABDIV V1 (IFUSP) — PARTE 1 DE 2
// ============================================================================
// Novidades v15.5:
//   - Abas frontais (TB e LR) com 1 unica alca centralizada (50 mm) na barra superior
//     da moldura (aplicada na Parte 2, preservando impressao inteira na metade esquerda)
//   - Alca superior de transporte removida (sem furos M4 no teto)
//   - Botoes parte_01 .. parte_46 no Customizador (sem 19) + orientar_para_impressao
//   - Chaves mostrar_cabos_eletricos e mostrar_guias_e_ganchos_cabo
//   - Fans apenas com abertura de ar e 4 furos M4 (sem contorno azul / sem defletor)
//
// IMPORTANTE: NAO espelhe no fatiador os quadrantes anel_*, colar_*, frame_* nem aba_*!
// Para inverter interruptores/fiacao com os pinos de cabo, use versao_espelhada = true.

/* [MODO E VERSAO] */
modo = "montagem"; // ["montagem", "portal_cabo_u", "suporte_soquetes_quad", "anel_traseiro_sup_esq", "anel_traseiro_sup_dir", "anel_traseiro_inf_esq", "anel_traseiro_inf_dir", "anel_camara_sup_esq", "anel_camara_sup_dir", "anel_camara_inf_esq", "anel_camara_inf_dir", "colar_inf_esq", "colar_inf_dir", "colar_sup_esq", "colar_sup_dir", "coifa_exaustao", "grelha_entrada_passiva", "frame_filtro", "frame_filtro_inf_esq", "frame_filtro_inf_dir", "frame_filtro_sup_esq", "frame_filtro_sup_dir", "tampa_slot", "tampa_slot_esq", "tampa_slot_dir", "honeycomb_trilho", "honeycomb_inf_esq", "honeycomb_inf_dir", "honeycomb_sup_esq", "honeycomb_sup_dir", "mascara_optica", "mascara_inf_esq", "mascara_inf_dir", "mascara_sup_esq", "mascara_sup_dir", "dimmer_mecanico", "dimmer_frame_inf_esq", "dimmer_frame_inf_dir", "dimmer_frame_sup_esq", "dimmer_frame_sup_dir", "dimmer_aleta", "dimmer_barra", "suporte_fresnel", "suporte_fresnel_quad", "aba_lr", "aba_lr_esq", "aba_lr_dir", "aba_tb", "aba_tb_esq", "aba_tb_dir", "caixa_interruptor", "gancho_cabo", "bloco_tripe", "cupom"]
versao_espelhada = false; // false = 2x KCD4 Dir (+X) / pinos Esq (-X) | true = inverte lados
modo_ventilacao  = "1_fan_pressao"; // ["1_fan_pressao", "2_fans_push_pull", "passivo"]

/* [ISOLAR PARTES - CANHAO BASE (01 a 31, sem 19)] */
orientar_para_impressao    = false; // false = mostra na posicao real 3D | true = deitada na mesa Z=0 p/ exportar STL
parte_01_traseiro_sup_esq  = false; // 1x - Quadrante traseiro superior esquerdo
parte_02_traseiro_sup_dir  = false; // 1x - Quadrante traseiro superior direito
parte_03_traseiro_inf_esq  = false; // 1x - Quadrante traseiro inferior esquerdo (furos SW se espelhada)
parte_04_traseiro_inf_dir  = false; // 1x - Quadrante traseiro inferior direito (furos SW padrao)
parte_05_camara_sup_esq    = false; // 1x - Quadrante camara superior esquerdo
parte_06_camara_sup_dir    = false; // 1x - Quadrante camara superior direito
parte_07_camara_inf_esq    = false; // 1x - Quadrante camara inferior esquerdo
parte_08_camara_inf_dir    = false; // 1x - Quadrante camara inferior direito
parte_09_colar_sup_esq     = false; // 1x - Quadrante colar frontal superior esquerdo
parte_10_colar_sup_dir     = false; // 1x - Quadrante colar frontal superior direito
parte_11_colar_inf_esq     = false; // 1x - Quadrante colar frontal inferior esquerdo
parte_12_colar_inf_dir     = false; // 1x - Quadrante colar frontal inferior direito
parte_13_trelica_bocais_4x = false; // 4x iguais - Quadrante da trelica X dos bocais
parte_14_coifa_exaustao    = false; // 1x - Coifa superior de exaustao
parte_15_caixa_interruptor = false; // 1x - Alojamento ergonomico 2x KCD4
parte_16_ponte_cabo_u_5x   = false; // 5x iguais - Ponte em U p/ guiar o cabo
parte_17_gancho_cabo_2x    = false; // 2x iguais - Pino enrolador de cabo
parte_18_bloco_tripe       = false; // 1x - Bloco tripe 1/4"-20 UNC
// (parte_19 removida: alca superior de transporte descartada na v15.4)
parte_20_frame_inf_esq     = false; // Frame filtro (usa indice_trilho: 0=SOFT, 1=C1, 2=C2) inf-esq
parte_21_frame_inf_dir     = false; // Frame filtro (usa indice_trilho) inf-dir
parte_22_frame_sup_esq     = false; // Frame filtro (usa indice_trilho) sup-esq
parte_23_frame_sup_dir     = false; // Frame filtro (usa indice_trilho) sup-dir
parte_24_honeycomb_inf_esq = false; // 1x - Honeycomb 9 mm inf-esq
parte_25_honeycomb_inf_dir = false; // 1x - Honeycomb 9 mm inf-dir
parte_26_honeycomb_sup_esq = false; // 1x - Honeycomb 9 mm sup-esq
parte_27_honeycomb_sup_dir = false; // 1x - Honeycomb 9 mm sup-dir
parte_28_aba_tb_esq_2x     = false; // 2x - Aba topo/base metade esquerda (carrega a alca central inteira)
parte_29_aba_tb_dir_2x     = false; // 2x - Aba topo/base metade direita
parte_30_aba_lr_esq_2x     = false; // 2x - Aba lateral metade esquerda (carrega a alca central inteira)
parte_31_aba_lr_dir_2x     = false; // 2x - Aba lateral metade direita

/* [ISOLAR PARTES - CALIBRACAO E OPCIONAIS (32 a 46)] */
parte_32_cupom_calibracao  = false; // 1x - Cupom de teste (imprimir primeiro!)
parte_33_tampa_slot_esq    = false; // Tampa regua T (usa indice_trilho) metade esquerda
parte_34_tampa_slot_dir    = false; // Tampa regua T (usa indice_trilho) metade direita
parte_35_mascara_inf_esq   = false; // Mascara U4 (usa tipo_mascara + indice_trilho) inf-esq
parte_36_mascara_inf_dir   = false; // Mascara U4 inf-dir
parte_37_mascara_sup_esq   = false; // Mascara U4 sup-esq
parte_38_mascara_sup_dir   = false; // Mascara U4 sup-dir
parte_39_dimmer_inf_esq    = false; // 1x - Dimmer U9 frame inf-esq
parte_40_dimmer_inf_dir    = false; // 1x - Dimmer U9 frame inf-dir
parte_41_dimmer_sup_esq    = false; // 1x - Dimmer U9 frame sup-esq
parte_42_dimmer_sup_dir    = false; // 1x - Dimmer U9 frame sup-dir
parte_43_dimmer_aleta_32x  = false; // 32x - Dimmer U9 aleta
parte_44_dimmer_barra_4x   = false; // 4x - Dimmer U9 meia barra articuladora
parte_45_fresnel_quad_4x   = false; // 4x iguais - Suporte lente Fresnel U10 quadrante
parte_46_grelha_passiva_2x = false; // 2x - Grelha entrada passiva (so se modo passivo)

/* [VISUALIZACAO DA MONTAGEM] */
mostrar_textos               = true;  // false = preview ultra-leve
mostrar_lampadas             = true;  // false = oculta as 5 lampadas LED
mostrar_bocais               = true;  // false = oculta os 5 bocais E27 de ceramica e tiras
mostrar_suporte_bocais       = true;  // false = oculta a trelica 3D X dos bocais
mostrar_fundo_traseiro       = true;  // false = oculta o fundo 3D (apenas na montagem)
mostrar_interruptor          = true;  // false = oculta as 2 pecas KCD4 (mostra so o alojamento)
mostrar_cabos_eletricos      = true;  // false = esconde os cabos de eletricidade (preview do fio)
mostrar_guias_e_ganchos_cabo = true;  // false = esconde as 5 pontes U e os 2 pinos guarda-cabo
mostrar_termostato_preview   = true;  // U6: exibe preview do termostato KSD301 (60 C)
mostrar_refletores_preview   = false; // U1: exibe folhas refletoras internas de aluminio/Mylar
mostrar_tirantes             = true;  // exibe os 4 fios retos (topo e base)
mostrar_acesso_aberto        = false; // true = afasta colar +110 mm
mostrar_traseira_aberta      = false; // true = recua modulo traseiro -90 mm
corte_lateral                = false; // true = corta x>0 p/ ver interior

/* [ACESSORIOS FRONTAIS (TRILHOS, MASCARAS, DIMMER, FRESNEL)] */
mostrar_honeycomb_na_montagem = true;  // se mostrar_dimmer_mecanico=true, o dimmer ocupa o slot HC
mostrar_dimmer_mecanico       = false; // U9: troca o honeycomb pelo dimmer mecanico veneziana
dimmer_angulo                 = 35;    // [0:5:80] U9: 0 = fechado (0% luz), 80 = aberto (~88% luz)
mostrar_filtros_rgb           = true;  // exibe os frames C1/C2 (false = tampas regua T)
mostrar_folhas_filtros        = false; // false = SO os frames vazados | true = simula papel/gelatinas
mostrar_mascara_na_montagem   = false; // U4: exibe a mascara selecionada no slot C2
tipo_mascara                  = "show_fisica"; // ["show_fisica", "batman", "fenda_unica", "fenda_dupla", "diafragma", "cruz"]
espelhar_mascara_fresnel      = false; // true = inverte a mascara p/ compensar inversao real da Fresnel
largura_fenda                 = 16.0;  // [4:2:60] mm (fenda unica / dupla)
espacamento_fendas            = 60.0;  // [24:4:140] mm centro-a-centro (fenda dupla)
diametro_diafragma            = 120.0; // [20:10:280] mm (diafragma circular)
mostrar_fresnel_na_montagem   = false; // U10: exibe suporte de lente Fresnel 300x300 mm + hastes
fresnel_dist                  = 180.0; // [40:10:340] mm: distancia focal ajustavel nas hastes de 8 mm

n_slots_cor      = 2;    // K: 2 = SOFT + C1 + C2 + HC (4 trilhos) | 1 = SOFT + C1 + HC
aba_angulo_lr    = 30;   // multiplos de 15 deg: 0, 15, 30, 45, -90...
aba_angulo_tb    = 30;
indice_trilho    = 1;    // frame_filtro / tampa_slot / mascara: 0=SOFT, 1..n_slots_cor=C1..C2

/* [MEDIDAS REAIS DAS LAMPADAS E TOLERANCIAS] */
fonte_bold       = "Liberation Sans:style=Bold";
relevo_h         = 0.60; // E: relevo direto sobre a parede (nao afina t_wall=0.8 mm)
socket_d         = 40.0; // diametro externo do bocal de ceramica (4 cm)
bulb200_d        = 146.0;// Ø146 mm (200W / 18.000 lm)
bulb200_len      = 200.0;// ajuste se a 200W variar na regua
bulb50_d         = 119.0;// Ø119 mm (T120 50W / 4.000 lm)
bulb50_len       = 191.0;// 191 mm total
rosca_embutida   = 0.0;  // use ~25.0 se 191/200 mm ja incluirem a rosca E27
socket_h_tras    = 35.0; // avanco traseiro do bocal + bornes
dt_tol           = 0.22; // folga por lado do rabo-de-andorinha (ajuste apos o cupom)
sw_cut_y         = 22.2; // janela KCD4 largura (ajuste no paquimetro se necessario)
sw_cut_z         = 29.2; // janela KCD4 altura

/* [Hidden] */
// === CONTROLE DE ISOLAMENTO DE PARTES ===
partes_ativas_lista = [
    parte_01_traseiro_sup_esq, parte_02_traseiro_sup_dir,
    parte_03_traseiro_inf_esq, parte_04_traseiro_inf_dir,
    parte_05_camara_sup_esq,   parte_06_camara_sup_dir,
    parte_07_camara_inf_esq,   parte_08_camara_inf_dir,
    parte_09_colar_sup_esq,    parte_10_colar_sup_dir,
    parte_11_colar_inf_esq,    parte_12_colar_inf_dir,
    parte_13_trelica_bocais_4x, parte_14_coifa_exaustao,
    parte_15_caixa_interruptor, parte_16_ponte_cabo_u_5x,
    parte_17_gancho_cabo_2x,   parte_18_bloco_tripe,
    parte_20_frame_inf_esq,    parte_21_frame_inf_dir,
    parte_22_frame_sup_esq,    parte_23_frame_sup_dir,
    parte_24_honeycomb_inf_esq, parte_25_honeycomb_inf_dir,
    parte_26_honeycomb_sup_esq, parte_27_honeycomb_sup_dir,
    parte_28_aba_tb_esq_2x,    parte_29_aba_tb_dir_2x,
    parte_30_aba_lr_esq_2x,    parte_31_aba_lr_dir_2x,
    parte_32_cupom_calibracao,
    parte_33_tampa_slot_esq,   parte_34_tampa_slot_dir,
    parte_35_mascara_inf_esq,  parte_36_mascara_inf_dir,
    parte_37_mascara_sup_esq,  parte_38_mascara_sup_dir,
    parte_39_dimmer_inf_esq,   parte_40_dimmer_inf_dir,
    parte_41_dimmer_sup_esq,   parte_42_dimmer_sup_dir,
    parte_43_dimmer_aleta_32x, parte_44_dimmer_barra_4x,
    parte_45_fresnel_quad_4x,  parte_46_grelha_passiva_2x
];
qtd_partes_ativas  = len([for (p = partes_ativas_lista) if (p) 1]);
alguma_parte_ativa = (qtd_partes_ativas > 0);

// Lados derivados automaticamente de versao_espelhada
lado_interruptor = versao_espelhada ? -1 : 1; // +1 = direita vista de tras (+X) | -1 = esquerda (-X)
lado_enrolador   = -lado_interruptor;
m_lampadas       = 622.0;

// === DIMENSOES GERAIS (C + M + H + X) ===
g_wall          = 8.0;   // C: 8 mm livre ate a parede (6 mm ate o refletor U1)
g_rad           = 8.0;   // C: reduz box_w de 350 -> 340 mm
w_calc          = bulb50_d + 2*g_wall + sqrt(2)*((bulb200_d + bulb50_d)/2 + g_rad);
box_w           = ceil(w_calc / 10) * 10; // 340 mm
box_h           = box_w;
t_wall          = 0.8;   // M: 2 linhas bico 0.4 mm + nervuras externas/internas
flange_h        = 10.5;  // H: orelhas locais nos pontos M4
flange_t        = 3.8;   // H: espessura das orelhas locais M4
ear_len         = 20.0;  // H: comprimento de cada orelha local M4
seal_h          = 4.5;   // H: aba continua baixa de vedacao de luz
seal_t          = 1.6;   // H: espessura do batente de vedacao
ledge_w         = 6.0;

lip_d           = 6.0;
lip_gap         = 0.35;

nut_m4_af       = 7.30;
qr_z_off        = box_h/2 - 42.0;
qr_tab_w        = 22.0;
qr_tab_t        = 4.0;

// === RABO-DE-ANDORINHA (L: PARTICIONAMENTO <= 220x220 MM) ===
dt_w            = 9.0;
dt_neck         = 5.6;
dt_len          = 6.0;

// === SUPORTE 3D EM "X" PURO DOS BOCAIS (I + N) ===
plate_w         = box_w - 0.8;          // 339.2 mm total
phw             = plate_w / 2;          // 169.6 mm por quadrante
sp_t            = 3.6;                  // I: reduzido de 5.0 -> 3.6 mm
sp_fl_h         = 12.0;
sp_fl_t         = 3.2;
sock_air_gap    = 3.0;
sock_hole_d     = socket_d + 2*sock_air_gap; // 46.0 mm
sock_ring_d     = 62.0;
strap_hole_r    = socket_d/2 + 7.5;     // 27.5 mm
strap_diag_xy   = strap_hole_r / sqrt(2);

// === VENTILACAO (B + J + O + U6 — APENAS PASSAGEM DE AR + 4 FUROS M4) ===
usa_fan_tras    = (modo_ventilacao != "passivo");
usa_fan_topo    = (modo_ventilacao == "2_fans_push_pull");
usa_ent_passiva = (modo_ventilacao == "passivo");

fan_lado        = 120.0;
fan_boca_d      = 115.0; // abertura circular de ar p/ fan 120 mm
fan_furos       = 105.0; // 4 furos M4 padrao fan 120 mm (sem contorno azul!)
fan_placa_esp   = 1.5;   // B: fundo 3D fino (1.5 mm) + nervuras internas de 2.4 mm
folga_ar_frente = 25.0;

qw              = box_w / 2; // 170.0 mm
qh              = box_h / 2; // 170.0 mm
fan_z_off       = usa_fan_tras ? -(qh - fan_lado/2 - 20.0) : 0.0; // -90 mm

fan_top_boca_d  = 76.0;
fan_top_furos   = 71.5;  // 4 furos M4 padrao fan 80 mm (quando 2_fans_push_pull)

L_proj          = max(bulb200_len, bulb50_len) - rosca_embutida;
D_tras          = usa_fan_tras ? 65.0 : 55.0; // J: reduzido de 80 -> 65 mm
D_cam           = L_proj + folga_ar_frente;

y_vent_top_cam  = D_cam * 0.54;
coifa_cw        = 104.0;
coifa_cl        = 96.0;
coifa_flange    = 124.0;
coifa_h_chev    = 22.0;  // O: reduzido de 32 -> 22 mm
coifa_h_colar   = 8.0;
coifa_wall      = 1.2;   // O: parede fina 1.2 mm
coifa_fl_t      = 2.0;   // O: flange fina 2.0 mm
in_grelha_w     = 60.0;
in_grelha_l     = 76.0;
in_x_off        = max(70.0, box_w * 0.31);

// U1: Canaletas internas para refletor de aluminio/Mylar
refl_gap        = 1.6;
refl_lip_t      = 1.2;
refl_lip_w      = 4.5;

// U6: Termostato KSD301 (60 C) junto a saida de ar superior
ksd_pitch       = 24.0;
ksd_x_abs       = 72.0;

// === COLAR FRONTAL, FRAMES 2.0 MM C/ FLEXURES E HONEYCOMB (F + G + K + P + T) ===
t_collar        = 1.2;
ce_hw           = qw + t_wall + lip_gap + t_collar; // 172.35 mm
ce_hh           = qh + t_wall + lip_gap + t_collar;
ce_w            = 2 * ce_hw;
ce_h            = 2 * ce_hh;
collar_in_hw    = ce_hw - t_collar; // 171.15 mm
collar_in_hh    = ce_hh - t_collar;

qr_hole_x       = -(ce_hw + 7.0);
qr_outer_x      = -(ce_hw + 13.5);

fin_depth       = 5.5;
esp_frame_fino  = 2.0;
folga_trilho    = 0.8;
slot_fino_w     = esp_frame_fino + folga_trilho; // 2.8 mm
septo_t         = 1.6;
septo_tras      = 6.6;
borda_frente    = 9.0;

hex_abertura    = 15.0;
hex_parede      = 0.45;
hex_prof        = 9.0;
slot_hc_w       = hex_prof + folga_trilho; // 9.8 mm

hc_idx          = 1 + n_slots_cor;
function slot_y_ini(idx) = septo_tras + idx * (slot_fino_w + septo_t);
D_acess         = slot_y_ini(hc_idx) + slot_hc_w + borda_frente;
D_tot           = D_tras + D_cam + D_acess;

y_top_rear_end  = septo_tras - 1.2;
y_top_front_ini = slot_y_ini(hc_idx) + slot_hc_w + 1.2;

slide_w         = box_w - 1.0;
frame_bot_z     = -collar_in_hh + 0.5;
frame_top_z     = ce_hh;
frame_h_tot     = frame_top_z - frame_bot_z;
frame_cz        = (frame_bot_z + frame_top_z) / 2;
cap_w           = box_w + 3.0;
cap_h           = 2.4;
cap_fino_y      = slot_fino_w + 1.2;
cap_hc_y        = slot_hc_w + 1.6;

borda_rim_fino   = 7.5;
borda_rim_top    = 8.5;
borda_shelf_fino = 8.0;
shelf_t          = 1.0;
paper_w          = slide_w - 2 * borda_rim_fino;
paper_bot_z      = frame_bot_z + borda_rim_fino;
paper_top_z      = frame_top_z - borda_rim_top;
paper_h          = paper_top_z - paper_bot_z;
win_w            = paper_w - 2 * borda_shelf_fino;
win_bot_z        = paper_bot_z + borda_shelf_fino;
win_top_z        = paper_top_z - borda_shelf_fino;
win_h            = win_top_z - win_bot_z;

borda_hc        = 4.0;
alca_trilho_w   = 38.0;
alca_trilho_h   = 14.0;
alca_trilho_t   = 2.8;
function alca_x(idx) = (idx - hc_idx/2) * min(54.0, (box_w - 70) / max(1, hc_idx));

// U9: Dimmer mecanico veneziana
dimmer_n_aletas = 16;
dimmer_aleta_w  = 18.0;
dimmer_aleta_t  = 1.1;
dimmer_pitch_z  = (win_h - 6.0) / dimmer_n_aletas;
dimmer_col_w    = (win_w - 10.0) / 2;

// U10: Suporte de Lente de Fresnel 300x300 mm
fresnel_sheet   = 301.0;
fresnel_rod_d   = 8.4;
fresnel_rod_xy  = ce_hw + 5.5;

// === ROSETAS COMPACTAS E ABAS TRAPEZOIDAIS LEVES (A1 + Q + V) ===
n_teeth         = 24;
rosette_r_in    = 4.2;
rosette_r_out   = 9.8;
rosette_tooth_h = 0.9;
rosette_skirt   = 0.3;
rosette_v_frac  = 0.12;
rosette_c_frac  = 0.24;
rosette_phase   = 360 / (2 * n_teeth);
rosette_gap     = 2 * rosette_skirt + (1 + (rosette_c_frac - rosette_v_frac) / (1 - rosette_v_frac - rosette_c_frac)) * rosette_tooth_h;

ear_t           = 3.8;
kn_w            = 4.6;
pin_d           = 4.3;
hinge_pos       = round(box_w * 0.265);
hinge_y_lr      = 12.0;
hinge_y_tb      = 26.0;

aba_t           = 0.9;
aba_frame_w     = 8.0;
aba_frame_t     = 3.0;
aba_taper       = 42.0;
aba_lr_h        = ce_h - 14.0;
aba_lr_len      = box_w / 2 - 4.0;
aba_tb_w        = ce_w - 6.0;
aba_tb_len      = box_h / 2 - 4.0;
alca_aba_w      = 50.0;  // 1 alca centralizada unica (x in [-25, +25])
alca_aba_h_tb   = 15.0;
alca_aba_h_lr   = 9.0;

stay_x          = qw - 3.5;
stay_door_y     = aba_tb_len - 40.0;
stay_top_z_off  = 11.0;
stay_bot_z      = -48.0;

// === 2 PINOS LATERAIS PARA ENROLAR CABOS (S) ===
cleat_y1_cam    = D_cam * 0.22;
cleat_y2_cam    = D_cam * 0.78;
cleat_y1        = D_tras + cleat_y1_cam;
cleat_y2        = D_tras + cleat_y2_cam;
cleat_z         = -26.0;

// === INTERRUPTOR DUPLO KCD4 ERGONOMICO 20 DEG (U2 + R) E 5 PONTES EM "U" ===
sw_tilt_deg     = 20.0;
sw_box_x        = 40.0;
sw_box_y        = 34.0;
sw_box_z        = 78.0;
sw_pitch_z      = 36.0;
sw_wall_front   = 2.4;
sw_wall_side    = 1.6;
sw_bezel_y      = 25.5;
sw_bezel_z      = 31.5;
sw_body_depth   = 21.0;
sw_mount_dy     = 23.0;
sw_mount_dz     = 28.0;
sw_y            = D_tras / 2;
sw_z            = -68.0;
y_cm            = D_tras + L_proj * 0.48;
y_cm_cam        = y_cm - D_tras;

x_wire_bot      = 50.0;
portal_len_y    = 10.0;
portal_hole_dx  = 10.6;

// === ROSCA 1/4"-20 UNC ===
nut14_af        = 11.40;
nut14_h         = 6.00;
bolt14_d        = 6.90;

ext_w           = box_w + 2*t_wall;
ext_h           = box_h + 2*t_wall;
off_lamp        = box_w/2 - bulb50_d/2 - g_wall;
pos_lamps       = [[0,0], [-off_lamp,-off_lamp], [off_lamp,-off_lamp],
                   [-off_lamp,off_lamp], [off_lamp,off_lamp]];

// Alta resolucao ($fn=48) sempre que estiver exportando STL (via modo ou orientar_para_impressao)
$fn = (modo == "montagem" && !(alguma_parte_ativa && orientar_para_impressao)) ? 20 : 48;

echo(str("LABDIV V1 (v15.5) | ", versao_espelhada ? "ESPELHADA (2x KCD4 Esq / Pinos Dir)" : "PADRAO (2x KCD4 Dir / Pinos Esq)",
         " | Caixa: ", box_w, " x ", box_h, " x ", D_tot, " mm | Colar: ", D_acess, " mm"));
if (alguma_parte_ativa)
    echo(str("ISOLAMENTO ATIVO: ", qtd_partes_ativas, " parte(s) marcada(s) | Orientacao: ",
             orientar_para_impressao ? "MESA Z=0 (pronta p/ STL, $fn=48)" : "POSICAO REAL 3D"));
if (alguma_parte_ativa && orientar_para_impressao && qtd_partes_ativas > 1)
    echo("AVISO: Mais de 1 parte marcada com orientar_para_impressao=true; deixe apenas 1 marcada para exportar o STL limpo!");
if (abs(qr_outer_x) > 215 || (ce_hh + 15) > 215 || phw > 215)
    echo("AVISO: uma peca excede 215 mm (limite X/Y da Ender-3 V3 SE = 220 mm)!");
if (max(D_tras + lip_d, D_cam, D_acess + lip_d) > 245)
    echo("AVISO: um anel excede Z=245 mm (limite da Ender-3 V3 SE = 250 mm)!");

// ============================================================================
// HELPERS ESTRUTURAIS (S + L + X)
// ============================================================================
module mirror_xz(sx, sz) {
    if (sx == 1 && sz == 1) mirror([1, 0, 0]) mirror([0, 0, 1]) children();
    else if (sx == 1)       mirror([1, 0, 0]) children();
    else if (sz == 1)       mirror([0, 0, 1]) children();
    else                    children();
}

module alca_u(larg, alt, prof, esp) {
    translate([-larg/2, -prof/2, 0])
        difference() {
            union() {
                cube([esp, prof, alt - esp/2]);
                translate([larg - esp, 0, 0]) cube([esp, prof, alt - esp/2]);
                translate([0, 0, alt - esp]) cube([larg, prof, esp]);
            }
            if (larg >= 34 && prof >= 3.2)
                for (kx = [-larg/4, larg/4])
                    translate([larg/2 + kx, prof/2, alt - esp/2])
                        rotate([90, 0, 0]) cylinder(h = prof + 2, d = min(esp * 0.55, 1.8), center = true, $fn = 12);
        }
}

module segmento_corda(p1, p2, d = 1.8) {
    hull() {
        translate(p1) sphere(d = d, $fn = 10);
        translate(p2) sphere(d = d, $fn = 10);
    }
}

module qr_aba_reta(z_bot, wall_x, bolso_em_z0 = false) {
    proj = wall_x - qr_outer_x;
    difference() {
        translate([qr_outer_x, -qr_z_off, z_bot])
            linear_extrude(height = qr_tab_t)
                polygon([
                    [0, -qr_tab_w/2 + 4], [4, -qr_tab_w/2], [proj + 0.5, -qr_tab_w/2],
                    [proj + 0.5, qr_tab_w/2], [4, qr_tab_w/2], [0, qr_tab_w/2 - 4]
                ]);
        translate([qr_hole_x, -qr_z_off, z_bot - 1])
            cylinder(h = qr_tab_t + 2, d = 4.4);
        if (bolso_em_z0)
            translate([qr_hole_x, -qr_z_off, z_bot - 0.2])
                cylinder(h = 2.2, d = nut_m4_af / cos(30), $fn = 6);
    }
}

module dovetail_2d(eh_femea = false, w = dt_w, neck = dt_neck, len = dt_len, tol = dt_tol) {
    t = eh_femea ? tol : 0;
    y0 = eh_femea ? -0.4 : -0.2;
    polygon([
        [-(neck/2 + t), y0],
        [-(w/2 + t),    len + t],
        [ (w/2 + t),    len + t],
        [ (neck/2 + t), y0]
    ]);
}

module pino_conico_m() {
    cylinder(h = 2.8, d1 = 4.6, d2 = 2.2, $fn = 16);
}
module pino_conico_f() {
    translate([0, 0, -0.2]) cylinder(h = 3.4, d1 = 5.1, d2 = 2.6, $fn = 16);
}

module triangulo_iso_2d(raio = 11.5) {
    offset(r = 1.4, $fn = 16)
        polygon([
            [-raio * 0.96, -raio * 0.62],
            [ raio * 0.96, -raio * 0.62],
            [ 0,            raio * 0.98]
        ]);
}

// ============================================================================
// TEXTOS E AVISOS EM RELEVO DIRETO (E: SEM PLACA BASE MACICA)
// ============================================================================
aviso_w     = 84.0;
aviso_h     = 104.0;
aviso_lat_w = 172.0;
aviso_lat_h = 32.0;
lab_w       = 172.0;
lab_h       = 114.0;

module placa_aviso_topo_relevo() {
    translate([0, 0, -0.05])
        linear_extrude(height = relevo_h + 0.05) {
            difference() {
                square([aviso_w, aviso_h], center = true);
                square([aviso_w - 3.6, aviso_h - 3.6], center = true);
            }
            translate([0, 32]) {
                difference() {
                    triangulo_iso_2d(10.8);
                    offset(r = -2.0, $fn = 16) triangulo_iso_2d(10.8);
                }
                polygon([[-1.0, -1.4], [1.0, -1.4], [1.7, 5.4], [-1.7, 5.4]]);
                translate([0, -4.1]) circle(d = 2.6, $fn = 16);
            }
            translate([0, 14.5])
                text("PERIGO", size = 9.4, font = fonte_bold, halign = "center", valign = "center", $fn = 16);
            translate([0, 5.8])
                square([aviso_w - 12, 1.6], center = true);
            translate([0, -4.0])
                text("NÃO ENCOSTAR", size = 6.5, font = fonte_bold, halign = "center", valign = "center", $fn = 16);
            translate([0, -14.5])
                text("NÃO TAMPAR", size = 7.0, font = fonte_bold, halign = "center", valign = "center", $fn = 16);
            translate([0, -25.0])
                text("SAÍDA DE AR", size = 7.0, font = fonte_bold, halign = "center", valign = "center", $fn = 16);
            translate([0, -36.5])
                text("RISCO TÉRMICO", size = 5.4, font = fonte_bold, halign = "center", valign = "center", $fn = 16);
            translate([0, -44.5])
                text("MANTER LIVRE", size = 5.1, font = fonte_bold, halign = "center", valign = "center", $fn = 16);
        }
}

module placa_aviso_lat_relevo() {
    translate([0, 0, -0.05])
        linear_extrude(height = relevo_h + 0.05) {
            difference() {
                square([aviso_lat_w, aviso_lat_h], center = true);
                square([aviso_lat_w - 3.4, aviso_lat_h - 3.4], center = true);
            }
            for (sx = [-1, 1])
                translate([sx * 70.0, -0.4]) {
                    difference() {
                        triangulo_iso_2d(6.6);
                        offset(r = -1.5, $fn = 14) triangulo_iso_2d(6.6);
                    }
                    polygon([[-0.65, -0.8], [0.65, -0.8], [1.0, 3.4], [-1.0, 3.4]]);
                    translate([0, -2.5]) circle(d = 1.7, $fn = 14);
                }
            translate([0, 5.8])
                text("PERIGO • SAÍDA DE AR", size = 6.2, font = fonte_bold, halign = "center", valign = "center", $fn = 16);
            translate([0, -0.4])
                square([112.0, 1.2], center = true);
            translate([0, -6.8])
                text("NÃO ENCOSTAR • NÃO TAMPAR", size = 5.0, font = fonte_bold, halign = "center", valign = "center", $fn = 16);
        }
}

module placa_labdiv_relevo() {
    linhas = [
        [  8.0, "BIVOLT 100-240V~ | 50/60 Hz",       5.6],
        [ -2.5, "POT.: 400W (1x200 + 4x50W LED)",    5.2],
        [-13.0, "2 ESTÁGIOS: 200W / 200W / 400W",    5.1],
        [-23.5, "CORR.: ~3,5A (127V) | ~2,0A (220V)", 4.8],
        [-34.0, "5x E27 CERÂMICA | CORTE 60°C",      5.0],
        [-44.5, "USO INTERNO | ~2,2 kg | FAN 12V",    5.0]
    ];
    translate([0, 0, -0.05])
        linear_extrude(height = relevo_h + 0.05) {
            difference() {
                square([lab_w, lab_h], center = true);
                square([lab_w - 3.6, lab_h - 3.6], center = true);
            }
            translate([0, 42.5])
                text("CANHÃO DE LUZ", size = 8.8, font = fonte_bold, halign = "center", valign = "center", $fn = 16);
            translate([0, 29.5])
                text("LABDIV V1", size = 10.8, font = fonte_bold, halign = "center", valign = "center", $fn = 16);
            translate([0, 18.8]) {
                translate([-54, 0]) square([42, 1.6], center = true);
                translate([ 54, 0]) square([42, 1.6], center = true);
                text("IFUSP", size = 5.0, font = fonte_bold, halign = "center", valign = "center", $fn = 16);
            }
            for (L = linhas)
                translate([0, L[0]])
                    text(L[1], size = L[2], font = fonte_bold, halign = "center", valign = "center", $fn = 16);
            translate([-72, -44.5]) {
                difference() {
                    triangulo_iso_2d(4.4);
                    offset(r = -1.0, $fn = 12) triangulo_iso_2d(4.4);
                }
                polygon([[-0.45, -0.5], [0.45, -0.5], [0.75, 2.2], [-0.75, 2.2]]);
                translate([0, -1.7]) circle(d = 1.1, $fn = 12);
            }
        }
}

// ============================================================================
// PONTE EM "U" INVERTIDO (5x, SEM SUPORTE)
// ============================================================================
module portal_cabo_u() {
    difference() {
        rotate([90, 0, 0])
            linear_extrude(height = portal_len_y, center = true)
                polygon([
                    [-14.5, 0.0],  [-4.2,  0.0],
                    [ -4.2, 6.2],  [-2.4,  8.0],
                    [  2.4, 8.0],  [ 4.2,  6.2],
                    [  4.2, 0.0],  [14.5,  0.0],
                    [ 14.5, 2.2],  [ 6.0,  2.2],
                    [  6.0, 7.2],  [ 3.0, 10.2],
                    [ -3.0, 10.2], [-6.0,  7.2],
                    [ -6.0, 2.2],  [-14.5, 2.2]
                ]);
        for (sx = [-1, 1])
            translate([sx * portal_hole_dx, 0, -1])
                cylinder(h = 5.0, d = 3.4, $fn = 20);
    }
}

// ============================================================================
// SUPORTE 3D EM "X" PURO DOS 5 BOCAIS (I + N: 4x IGUAIS, +25% FLUXO DE AR)
// ============================================================================
module suporte_soquetes_quad() {
    difference() {
        intersection() {
            translate([-phw, -phw, 0]) cube([phw, phw, sp_fl_h + 1]);
            union() {
                translate([-phw, -phw, 0]) cube([24.0, 24.0, sp_t]);
                translate([-20.0, -phw, 0]) cube([20.0, 12.0, sp_t]);
                translate([-phw, -20.0, 0]) cube([12.0, 20.0, sp_t]);
                hull() {
                    translate([-phw + 9, -phw + 9, 0]) cylinder(h = sp_t, d = 15.0);
                    translate([0, 0, 0])               cylinder(h = sp_t, d = 15.0);
                }
                hull() {
                    translate([-phw + 18, -phw + 18, 0]) cylinder(h = sp_fl_h - 2, d = 3.2);
                    translate([-off_lamp - 24, -off_lamp - 24, 0]) cylinder(h = sp_fl_h - 2, d = 3.2);
                }
                hull() {
                    translate([-off_lamp + 26, -off_lamp + 26, 0]) cylinder(h = sp_fl_h - 2, d = 3.2);
                    translate([-24, -24, 0]) cylinder(h = sp_fl_h - 2, d = 3.2);
                }
                translate([-6.0, -phw, 0]) cube([6.0, phw, sp_t]);
                translate([-sp_fl_t, -phw + 10, 0]) cube([sp_fl_t, phw - 42, sp_fl_h]);
                translate([-phw, -6.0, 0]) cube([phw, 6.0, sp_t]);
                translate([-phw + 10, -sp_fl_t, 0]) cube([phw - 42, sp_fl_t, sp_fl_h]);
                translate([0, 0, 0])                  cylinder(h = sp_t, d = sock_ring_d);
                translate([-off_lamp, -off_lamp, 0])  cylinder(h = sp_t, d = sock_ring_d);
            }
        }
        translate([0, 0, -1])                 cylinder(h = sp_fl_h + 3, d = sock_hole_d);
        translate([-off_lamp, -off_lamp, -1]) cylinder(h = sp_fl_h + 3, d = sock_hole_d);
        for (sx = [-1, 1]) {
            translate([-off_lamp + sx * strap_hole_r, -off_lamp, -1]) cylinder(h = sp_t + 2, d = 4.4);
            translate([-off_lamp + sx * strap_hole_r, -off_lamp, -0.2]) cylinder(h = 2.2, d = nut_m4_af / cos(30), $fn = 6);
        }
        translate([-strap_diag_xy, -strap_diag_xy, -1])   cylinder(h = sp_t + 2, d = 4.4);
        translate([-strap_diag_xy, -strap_diag_xy, -0.2]) cylinder(h = 2.2, d = nut_m4_af / cos(30), $fn = 6);
        for (pos_f = [-46, -134]) {
            translate([-sp_fl_t - 1, pos_f, 8.2]) rotate([0, 90, 0]) cylinder(h = sp_fl_t + 2, d = 4.4);
            translate([-sp_fl_t - 0.2, pos_f, 8.2]) rotate([0, 90, 0]) cylinder(h = 2.2, d = nut_m4_af / cos(30), $fn = 6);
            translate([pos_f, -sp_fl_t - 1, 8.2]) rotate([-90, 0, 0]) cylinder(h = sp_fl_t + 2, d = 4.4);
            translate([pos_f, -sp_fl_t - 0.2, 8.2]) rotate([-90, 0, 0]) cylinder(h = 2.2, d = nut_m4_af / cos(30), $fn = 6);
        }
    }
}

module suporte_soquetes_completo() {
    suporte_soquetes_quad();
    mirror([1, 0, 0]) suporte_soquetes_quad();
    mirror([0, 1, 0]) suporte_soquetes_quad();
    mirror([1, 0, 0]) mirror([0, 1, 0]) suporte_soquetes_quad();
}

// ============================================================================
// VENTILACAO: CHEVRON FINO, COIFA BAIXA (O) E GRELHA PASSIVA
// ============================================================================
module chevron_array(cw, cl, pitch, dx, dz, bt_y) {
    intersection() {
        translate([-cw/2, -cl/2, 0]) cube([cw, cl, 2*dz]);
        rotate([90, 0, 90])
            linear_extrude(height = cw + 2, center = true)
                for (yk = [-cl/2 - dx : pitch : cl/2 + pitch])
                    polygon([
                        [yk, 0], [yk + bt_y, 0], [yk + dx + bt_y, dz],
                        [yk + bt_y, 2*dz], [yk, 2*dz], [yk + dx, dz]
                    ]);
    }
}

module coifa_exaustao(com_fan_80 = usa_fan_topo) {
    tw = coifa_wall;
    ow = coifa_cw + 2*tw;
    ol = coifa_cl + 2*tw;
    difference() {
        union() {
            translate([-coifa_flange/2, -coifa_flange/2, 0]) cube([coifa_flange, coifa_flange, coifa_fl_t]);
            translate([-ow/2, -ol/2, 0]) cube([ow, ol, coifa_h_chev]);
            if (com_fan_80)
                hull() {
                    translate([-ow/2, -ol/2, coifa_h_chev - 0.5]) cube([ow, ol, 0.5]);
                    translate([-44, -44, coifa_h_chev + coifa_h_colar]) cube([88, 88, 2.4]);
                }
        }
        translate([-coifa_cw/2, -coifa_cl/2, -1]) cube([coifa_cw, coifa_cl, coifa_h_chev + 2]);
        if (com_fan_80) {
            hull() {
                translate([-coifa_cw/2, -coifa_cl/2, coifa_h_chev - 0.5]) cube([coifa_cw, coifa_cl, 0.5]);
                translate([0, 0, coifa_h_chev + coifa_h_colar - 0.5]) cylinder(h = 1, d = fan_top_boca_d);
            }
            translate([0, 0, coifa_h_chev + coifa_h_colar - 1]) cylinder(h = 6, d = fan_top_boca_d);
            for (sx = [-1, 1], sy = [-1, 1])
                translate([sx * fan_top_furos/2, sy * fan_top_furos/2, coifa_h_chev + coifa_h_colar - 2])
                    cylinder(h = 8, d = 4.4);
        }
        for (sx = [-1, 1], sy = [-1, 1])
            translate([sx * 54, sy * 54, -1]) cylinder(h = 6, d = 4.4);
    }
    chevron_array(coifa_cw + 1, coifa_cl + 1, 12.0, 11.5, coifa_h_chev/2, 0.85);
}

module grelha_entrada_passiva() {
    tw = 1.4;
    ow = in_grelha_w + 2*tw;
    ol = in_grelha_l + 2*tw;
    fw = in_grelha_w + 14;
    fl = in_grelha_l + 14;
    difference() {
        union() {
            translate([-fw/2, -fl/2, 0]) cube([fw, fl, 2.0]);
            translate([-ow/2, -ol/2, 0]) cube([ow, ol, 16.0]);
        }
        translate([-in_grelha_w/2, -in_grelha_l/2, -1]) cube([in_grelha_w, in_grelha_l, 18.0]);
        for (sx = [-1, 1], sy = [-1, 1])
            translate([sx * (in_grelha_w/2 + 4.0), sy * (in_grelha_l/2 + 4.0), -1])
                cylinder(h = 5, d = 3.4);
    }
    chevron_array(in_grelha_w + 1, in_grelha_l + 1, 9.0, 8.5, 8.0, 0.9);
}

// ============================================================================
// ROSETA DENTADA HIRTH COMPACTA (V)
// ============================================================================
module rosette_teeth(r_in = rosette_r_in, r_out = rosette_r_out,
                     z_val = rosette_skirt, h_tooth = rosette_tooth_h,
                     n_t = n_teeth, v_frac = rosette_v_frac,
                     c_frac = rosette_c_frac, z_buried = -0.2) {
    M = 4 * n_t;
    p = 360 / n_t;
    pts = [
        for (i = [0 : M - 1])
            let (
                t   = floor(i / 4),
                s   = i % 4,
                ang = (t + (s == 0 ? v_frac/2 :
                            s == 1 ? 0.5 - c_frac/2 :
                            s == 2 ? 0.5 + c_frac/2 :
                                     1.0 - v_frac/2)) * p,
                zt  = z_val + ((s == 1 || s == 2) ? h_tooth : 0),
                ca  = cos(ang),
                sa  = sin(ang)
            )
            each [
                [r_out * ca, r_out * sa, z_buried],
                [r_in  * ca, r_in  * sa, z_buried],
                [r_in  * ca, r_in  * sa, zt],
                [r_out * ca, r_out * sa, zt]
            ]
    ];
    faces = [
        for (i = [0 : M - 1])
            let (j = (i + 1) % M)
            each [
                [4*i+0, 4*i+1, 4*j+1], [4*i+0, 4*j+1, 4*j+0],
                [4*i+0, 4*j+0, 4*j+3], [4*i+0, 4*j+3, 4*i+3],
                [4*i+1, 4*i+2, 4*j+2], [4*i+1, 4*j+2, 4*j+1],
                [4*i+3, 4*j+3, 4*j+2], [4*i+3, 4*j+2, 4*i+2]
            ]
    ];
    polyhedron(points = pts, faces = faces, convexity = 6);
}

// ============================================================================
// GEOMETRIA BASE DO QUADRANTE DOS ANEIS (M + H + U1)
// ============================================================================
module quadrante_anel(h_anel, com_batente = false, recorte_tripe = false,
                      eh_traseiro = false, eh_camara = false,
                      recorte_exaustao_topo = false, recorte_entrada_base = false) {
    fl_z0 = eh_camara ? (lip_d + 0.5) : 0;
    fl_z1 = eh_camara ? (h_anel - lip_d - 0.5) : h_anel;
    fl_h  = fl_z1 - fl_z0;

    sk_in  = qw + t_wall + lip_gap;
    sk_out = sk_in + t_wall + 0.4;

    z_ears_v = eh_traseiro ? [16.0, h_anel - 16.0]
             : recorte_exaustao_topo ? [26.0, h_anel - 23.0]
             : [24.0, 148.0, h_anel - 23.0];
    z_ears_h = eh_traseiro ? [16.0, h_anel - 16.0]
             : [24.0, h_anel / 2, h_anel - 23.0];

    difference() {
        union() {
            translate([-qw - t_wall, -qh - t_wall, 0]) cube([qw + t_wall, t_wall, h_anel]);
            translate([-qw - t_wall, -qh, 0])          cube([t_wall, qh, h_anel]);
            linear_extrude(height = h_anel)
                polygon([[-qw, -qh], [-qw + 2.6, -qh], [-qw, -qh + 2.6]]);

            if (eh_camara)
                for (zr = [14.0, h_anel - 14.0]) {
                    translate([-qw - t_wall - 1.4, -qh - t_wall - 1.4, zr - 0.8])
                        cube([qw + t_wall + 1.4, 1.4, 1.6]);
                    translate([-qw - t_wall - 1.4, -qh - t_wall, zr - 0.8])
                        cube([1.4, qh + t_wall, 1.6]);
                }

            translate([-seal_t, -qh - t_wall - seal_h, fl_z0]) cube([seal_t, seal_h, fl_h]);
            translate([-qw - t_wall - seal_h, -seal_t, fl_z0]) cube([seal_h, seal_t, fl_h]);

            for (zf = z_ears_v)
                translate([-flange_t, -qh - t_wall - flange_h, zf - ear_len/2])
                    cube([flange_t, flange_h, ear_len]);
            for (zf = z_ears_h)
                translate([-qw - t_wall - flange_h, -flange_t, zf - ear_len/2])
                    cube([flange_h, flange_t, ear_len]);

            if (com_batente) {
                translate([-qw, -qh, 0])           cube([qw, ledge_w, 3.0]);
                translate([-qw, -qh + ledge_w, 0]) cube([ledge_w, qh - ledge_w, 3.0]);
            }

            if (eh_camara) {
                for (zt = [22.0, h_anel - 22.0]) {
                    translate([-qw + refl_gap, -qh + 10, zt - 5])
                        cube([refl_lip_t, 16, 10]);
                    translate([-qw + refl_gap, -24, zt - 5])
                        cube([refl_lip_t, 16, 10]);
                    translate([-qw + 10, -qh + refl_gap, zt - 5])
                        cube([16, refl_lip_t, 10]);
                    if (!recorte_exaustao_topo)
                        translate([-24, -qh + refl_gap, zt - 5])
                            cube([16, refl_lip_t, 10]);
                    translate([-qw, -qh + 10, zt - 5])   cube([refl_gap + 0.2, 2.0, 10]);
                    translate([-qw, -24, zt - 5])        cube([refl_gap + 0.2, 2.0, 10]);
                    translate([-qw + 10, -qh, zt - 5])   cube([2.0, refl_gap + 0.2, 10]);
                }
            }

            if (eh_traseiro) {
                translate([-sk_out, -sk_out, h_anel - 2.0]) cube([sk_out, sk_out - qh, 2.0]);
                translate([-sk_out, -qh, h_anel - 2.0])     cube([sk_out - qw, qh, 2.0]);
                difference() {
                    union() {
                        translate([-sk_out, -sk_out, h_anel]) cube([sk_out, t_wall + 0.4, lip_d]);
                        translate([-sk_out, -sk_in,  h_anel]) cube([t_wall + 0.4, sk_in,  lip_d]);
                    }
                    translate([-sk_out - 1, -qr_z_off - qr_tab_w/2 - 1, h_anel - 0.5])
                        cube([t_wall + 2.5, qr_tab_w + 2, lip_d + 2]);
                }
                qr_aba_reta(h_anel - qr_tab_t, -qw - t_wall, true);
            }
            if (eh_camara) {
                qr_aba_reta(0, -qw - t_wall, false);
                qr_aba_reta(h_anel - lip_d - qr_tab_t, -qw - t_wall, true);
            }
        }

        for (zf = z_ears_v) {
            translate([-flange_t - 1, -qh - t_wall - flange_h/2, zf])
                rotate([0, 90, 0]) cylinder(h = flange_t + 2, d = 4.4);
            translate([-flange_t - 0.2, -qh - t_wall - flange_h/2, zf])
                rotate([0, 90, 0]) cylinder(h = 2.2, d = nut_m4_af / cos(30), $fn = 6);
        }
        for (zf = z_ears_h) {
            translate([-qw - t_wall - flange_h/2, -flange_t - 1, zf])
                rotate([-90, 0, 0]) cylinder(h = flange_t + 2, d = 4.4);
            translate([-qw - t_wall - flange_h/2, -flange_t - 0.2, zf])
                rotate([-90, 0, 0]) cylinder(h = 2.2, d = nut_m4_af / cos(30), $fn = 6);
        }

        if (recorte_tripe) {
            translate([-flange_t - 1, -qh - t_wall - flange_h - 1, y_cm_cam - 32])
                cube([flange_t + 2, flange_h + 1.1, 64]);
            for (dy = [-21, 21])
                translate([-23, -qh - t_wall - 1, y_cm_cam + dy])
                    rotate([-90, 0, 0]) cylinder(h = t_wall + 3, d = 4.4);
        }
        if (recorte_exaustao_topo) {
            translate([-coifa_cw/2, -qh - t_wall - 1, y_vent_top_cam - coifa_cl/2])
                cube([coifa_cw/2 + 1, t_wall + 2, coifa_cl]);
            translate([-flange_t - 1, -qh - t_wall - flange_h - 1, y_vent_top_cam - coifa_flange/2 - 2])
                cube([flange_t + 2, flange_h + 1.1, coifa_flange + 4]);
            for (dy = [-54, 54])
                translate([-54, -qh - t_wall - 1, y_vent_top_cam + dy])
                    rotate([-90, 0, 0]) cylinder(h = t_wall + 3, d = 4.4);
        }
        if (recorte_entrada_base) {
            translate([-in_x_off - in_grelha_w/2, -qh - t_wall - 1, y_vent_top_cam - in_grelha_l/2])
                cube([in_grelha_w, t_wall + 2, in_grelha_l]);
            for (dx = [-in_grelha_w/2 - 4.0, in_grelha_w/2 + 4.0],
                 dy = [-in_grelha_l/2 - 4.0, in_grelha_l/2 + 4.0])
                translate([-in_x_off + dx, -qh - t_wall - 1, y_vent_top_cam + dy])
                    rotate([-90, 0, 0]) cylinder(h = t_wall + 3, d = 3.4);
        }
    }
}

// ============================================================================
// WRAPPERS EM COORDENADAS DE MONTAGEM (B + E + H + X + U2 + U6)
// ============================================================================
module anel_traseiro_quad(eh_sup, lado_x, com_furos_cabo = false, com_fundo = true) {
    sx    = (lado_x == -1) ? 0 : 1;
    sz    = eh_sup ? 0 : 1;
    rib_h = 9.0;
    rib_t = 3.2;
    z_pin = D_tras / 2;

    union() {
        difference() {
            union() {
                mirror_xz(sx, sz)
                    rotate([-90, 0, 0])
                        quadrante_anel(D_tras, false, false, true, false, false, false);

                if (com_fundo) {
                    mirror_xz(sx, sz)
                        rotate([-90, 0, 0]) {
                            translate([-qw - t_wall, -qh - t_wall, 0])
                                cube([qw + t_wall, qh + t_wall, fan_placa_esp]);
                            translate([-qw + 8, -rib_t, fan_placa_esp - 0.1])
                                cube([qw - 16, rib_t, rib_h + 0.1]);
                        }
                    if (eh_sup) {
                        x_rib = (lado_x == -1) ? -rib_t : 0;
                        if (usa_fan_tras) {
                            translate([x_rib, fan_placa_esp - 0.1, 10.0])
                                cube([rib_t, rib_h + 0.1, qh - 20.0]);
                            translate([0, fan_placa_esp - 0.1, 0])
                                hull() {
                                    translate([lado_x * 16, 0, 16]) cube([1.6, 2.4, 1.6], center = true);
                                    translate([lado_x * (qw - 14), 0, qh - 14]) cube([1.6, 2.4, 1.6], center = true);
                                }
                        } else {
                            translate([x_rib, fan_placa_esp - 0.1, 10.0])
                                cube([rib_t, rib_h + 0.1, 74.0]);
                            translate([x_rib, fan_placa_esp - 0.1, 134.0])
                                cube([rib_t, rib_h + 0.1, qh - 142.0]);
                        }
                    } else if (usa_fan_tras) {
                        translate([lado_x * 96.0 - 0.8, fan_placa_esp - 0.1, -qh + 12])
                            cube([1.6, 2.4, qh - 24]);
                    }
                }
            }

            if (lado_x == 1)
                translate([0, z_pin, (eh_sup ? 1 : -1) * (ext_h/2 + seal_h/2)])
                    rotate([0, 90, 0]) pino_conico_f();
            if (eh_sup)
                translate([lado_x * (ext_w/2 + seal_h/2), z_pin, 0])
                    pino_conico_f();

            if (com_fundo) {
                for (xf = [44.0, 122.0]) {
                    translate([lado_x * xf, fan_placa_esp + rib_h/2, eh_sup ? -1 : -rib_t - 1])
                        cylinder(h = rib_t + 2, d = 4.4, $fn = 20);
                    translate([lado_x * xf, fan_placa_esp + rib_h/2, eh_sup ? (rib_t - 2.0) : (-rib_t - 0.2)])
                        cylinder(h = 2.2, d = nut_m4_af / cos(30), $fn = 6);
                }
                if (eh_sup) {
                    z_vholes = usa_fan_tras ? [44.0, 122.0] : [44.0, 148.0];
                    for (zf = z_vholes) {
                        translate([lado_x == -1 ? -rib_t - 1 : -1, fan_placa_esp + rib_h/2, zf])
                            rotate([0, 90, 0]) cylinder(h = rib_t + 2, d = 4.4, $fn = 20);
                        translate([lado_x == -1 ? (-rib_t - 0.2) : (rib_t - 2.0), fan_placa_esp + rib_h/2, zf])
                            rotate([0, 90, 0]) cylinder(h = 2.2, d = nut_m4_af / cos(30), $fn = 6);
                    }
                }
                if (usa_fan_tras) {
                    if (!eh_sup) {
                        // Abertura de ar Ø115 mm + 4 furos M4 (105x105 mm) p/ fan 120 mm
                        translate([0, -1, fan_z_off])
                            rotate([-90, 0, 0])
                                cylinder(h = fan_placa_esp + 3, d = fan_boca_d, $fn = 64);
                        for (sx_f = [-1, 1], sz_f = [-1, 1])
                            translate([sx_f * fan_furos/2, -1, fan_z_off + sz_f * fan_furos/2])
                                rotate([-90, 0, 0])
                                    cylinder(h = fan_placa_esp + 3, d = 4.5, $fn = 24);
                    }
                } else {
                    for (sz_p = [-1, 1], k = [-2 : 2])
                        translate([0, fan_placa_esp/2, sz_p * (box_h * 0.32) + k * 7])
                            cube([116, fan_placa_esp + 3, 4.0], center = true);
                }
            }

            if (com_furos_cabo) {
                for (dy = [-sw_mount_dy, sw_mount_dy], dz = [-sw_mount_dz, sw_mount_dz])
                    translate([lado_x * ext_w/2, sw_y + dy, sw_z + dz])
                        rotate([0, 90, 0]) cylinder(h = 6, d = 3.4, center = true, $fn = 20);
                translate([lado_x * ext_w/2, sw_y, sw_z])
                    rotate([0, 90, 0]) cylinder(h = 6, d = 16.0, center = true, $fn = 24);
                for (dy = [-portal_hole_dx, portal_hole_dx])
                    translate([lado_x * ext_w/2, sw_y + dy, -142.0])
                        rotate([0, 90, 0]) cylinder(h = 6, d = 3.4, center = true, $fn = 20);
                for (xp = [138.0, 80.0], dy = [-portal_hole_dx, portal_hole_dx])
                    translate([lado_x * xp, sw_y + dy, -ext_h/2 - 1])
                        cylinder(h = 4, d = 3.4, $fn = 20);
            }
        }

        if (lado_x == -1)
            translate([0, z_pin, (eh_sup ? 1 : -1) * (ext_h/2 + seal_h/2)])
                rotate([0, 90, 0]) pino_conico_m();
        if (!eh_sup)
            translate([lado_x * (ext_w/2 + seal_h/2), z_pin, 0])
                pino_conico_m();
    }
}

module anel_camara_quad(eh_sup, lado_x) {
    sx = (lado_x == -1) ? 0 : 1;
    sz = eh_sup ? 0 : 1;
    com_placas_lat      = (eh_sup && mostrar_textos);
    com_placa_aviso_top = (eh_sup && mostrar_textos);
    com_furos_l1l2      = (!eh_sup && lado_x == lado_interruptor);
    com_furos_enrolador = (!eh_sup && lado_x == lado_enrolador);
    com_ksd             = (eh_sup && lado_x == lado_interruptor);

    x_aviso = lado_x * 116.0;
    rot_lat = (lado_x == 1) ? [90, 0, 90] : [90, 0, -90];
    z_lab   = 68.0;
    z_avlat = 148.0;

    pins_v = eh_sup ? [44.0] : [48.0, 175.0];
    pins_h = [68.0, 157.0];

    union() {
        difference() {
            union() {
                mirror_xz(sx, sz)
                    rotate([-90, 0, 0])
                        quadrante_anel(D_cam, true, !eh_sup, false, true, eh_sup, !eh_sup && usa_ent_passiva);

                // U6: Dois chefes internos M3 para termostato KSD301 (60 C)
                if (com_ksd)
                    for (dy = [-ksd_pitch/2, ksd_pitch/2])
                        translate([lado_x * ksd_x_abs, y_vent_top_cam + dy, qh - 4.8])
                            cylinder(h = 5.0, d = 7.6, $fn = 20);
            }

            if (com_ksd)
                for (dy = [-ksd_pitch/2, ksd_pitch/2])
                    translate([lado_x * ksd_x_abs, y_vent_top_cam + dy, qh - 5.2])
                        cylinder(h = 4.6, d = 2.8, $fn = 16);

            if (lado_x == 1)
                for (yp = pins_v)
                    translate([0, yp, (eh_sup ? 1 : -1) * (ext_h/2 + seal_h/2)])
                        rotate([0, 90, 0]) pino_conico_f();
            if (eh_sup)
                for (yp = pins_h)
                    translate([lado_x * (ext_w/2 + seal_h/2), yp, 0])
                        pino_conico_f();

            if (com_furos_l1l2)
                for (yp = [32.0, 84.0], dx = [-portal_hole_dx, portal_hole_dx])
                    translate([lado_x * (x_wire_bot + dx), yp, -ext_h/2 - 1])
                        cylinder(h = 4, d = 3.4, $fn = 20);

            if (com_furos_enrolador)
                for (yp_g = [cleat_y1_cam + 12.0, cleat_y2_cam - 12.0], sz_g = [-7, 7])
                    translate([lado_x * ext_w/2, yp_g, cleat_z + sz_g])
                        rotate([0, 90, 0]) cylinder(h = 6, d = 3.4, center = true, $fn = 20);
        }

        if (lado_x == -1)
            for (yp = pins_v)
                translate([0, yp, (eh_sup ? 1 : -1) * (ext_h/2 + seal_h/2)])
                    rotate([0, 90, 0]) pino_conico_m();
        if (!eh_sup)
            for (yp = pins_h)
                translate([lado_x * (ext_w/2 + seal_h/2), yp, 0])
                    pino_conico_m();

        if (com_placa_aviso_top)
            translate([x_aviso, y_vent_top_cam, ext_h/2]) placa_aviso_topo_relevo();
        if (com_placas_lat) {
            translate([lado_x * ext_w/2, D_cam/2, z_lab])   rotate(rot_lat) placa_labdiv_relevo();
            translate([lado_x * ext_w/2, D_cam/2, z_avlat]) rotate(rot_lat) placa_aviso_lat_relevo();
        }
    }
}

// === FIM DA PARTE 1 (v15.5) — COLE A PARTE 2 (v15.5) IMEDIATAMENTE ABAIXO ===
// ============================================================================
// Canhao Frontal Modular v15.5 — LABDIV V1 (IFUSP) — PARTE 2 DE 2
// Cole imediatamente abaixo da Parte 1 (v15.5) no mesmo arquivo .scad
// Alteracao v15.5: 1 alca centralizada unica (50 mm) nas abas TB e LR,
//                  apoiada na barra superior 3.0 mm e inteira na metade esq.
// ============================================================================

// ============================================================================
// COLAR FRONTAL ENXUTO + ROSETAS COMPACTAS + BUCHAS FRESNEL (F + T + V + U10)
// ============================================================================
module colar_quadrante(eh_superior = false, lado_x = -1) {
    fins = concat(
        [[0, septo_tras]],
        [for (i = [0 : n_slots_cor]) [slot_y_ini(i) + slot_fino_w, septo_t]],
        [[slot_y_ini(hc_idx) + slot_hc_w, borda_frente]]
    );
    sx = (lado_x == -1) ? 0 : 1;
    sz = eh_superior ? 1 : 0;

    hx_tb = lado_x * hinge_pos;
    hz_tb = (eh_superior ? 1 : -1) * (ce_hh - t_collar/2);
    z_tb_min = eh_superior ? collar_in_hh : -ce_hh - 2.6;

    hz_lr = (eh_superior ? 1 : -1) * hinge_pos;
    x_lr_min = (lado_x == -1) ? -ce_hw - 2.6 : collar_in_hw;

    y_fl_front_start = slot_y_ini(hc_idx) + slot_hc_w + 0.6;
    y_fl_front_end   = D_acess + 1.5;

    union() {
        mirror_xz(sx, sz)
            difference() {
                union() {
                    translate([-ce_hw, -lip_d, -ce_hh])        cube([ce_hw, D_acess + lip_d, t_collar]);
                    translate([-ce_hw, -lip_d, -collar_in_hh]) cube([t_collar, D_acess + lip_d, collar_in_hh]);

                    for (f = fins) {
                        translate([-collar_in_hw, f[0], -collar_in_hh])
                            cube([fin_depth, f[1], collar_in_hh]);
                        if (!eh_superior || f[0] == 0)
                            translate([-collar_in_hw, f[0], -collar_in_hh])
                                cube([collar_in_hw, f[1], fin_depth]);
                    }

                    // Reforco local na parede fina 1.2 mm junto as 2 rosetas
                    translate([-hinge_pos - 12, D_acess - 9.0, -ce_hh - 0.8])
                        cube([24, 9.0, t_collar + 1.2]);
                    translate([-ce_hw - 0.8, D_acess - 9.0, -hinge_pos - 12])
                        cube([t_collar + 1.2, 9.0, 24]);

                    if (!eh_superior) {
                        translate([-flange_t, 0, -ce_hh - flange_h])
                            cube([flange_t, D_acess, flange_h]);
                    } else {
                        translate([-flange_t, -lip_d, -ce_hh - flange_h])
                            cube([flange_t, y_top_rear_end + lip_d, flange_h]);
                        translate([-flange_t, y_fl_front_start, -ce_hh - flange_h])
                            cube([flange_t, y_fl_front_end - y_fl_front_start, flange_h]);
                    }
                    translate([-ce_hw - flange_h, 0, -flange_t])
                        cube([flange_h, D_acess, flange_t]);

                    translate([qr_outer_x, -lip_d, -qr_z_off])
                        rotate([-90, 0, 0])
                            linear_extrude(height = qr_tab_t)
                                polygon([
                                    [0, -qr_tab_w/2 + 4], [4, -qr_tab_w/2],
                                    [abs(qr_outer_x) - ce_hw + 0.5, -qr_tab_w/2],
                                    [abs(qr_outer_x) - ce_hw + 0.5,  qr_tab_w/2],
                                    [4,  qr_tab_w/2], [0,  qr_tab_w/2 - 4]
                                ]);

                    // U10: Bucha de canto p/ haste Ø8 mm do suporte de lente Fresnel
                    hull() {
                        translate([-ce_hw, 4.0, -ce_hh]) cube([4.0, D_acess - 6.0, 4.0]);
                        translate([-fresnel_rod_xy, 4.0, -fresnel_rod_xy])
                            rotate([-90, 0, 0]) cylinder(h = D_acess - 6.0, d = fresnel_rod_d + 4.4, $fn = 24);
                    }

                    if (eh_superior) {
                        translate([-(stay_x - 2.2), D_acess - 5.2, -ce_hh - 14.5])
                            cube([3.4, 5.2, 14.9]);
                        translate([-(stay_x + 2.8), D_acess - 2.6, -ce_hh - stay_top_z_off])
                            rotate([0, 90, 0]) cylinder(h = 5.4, d = 4.6, $fn = 24);
                        translate([-(stay_x + 4.6), D_acess - 2.6, -ce_hh - stay_top_z_off])
                            rotate([0, 90, 0]) cylinder(h = 2.0, d = 7.6, $fn = 24);
                    }
                    if (!eh_superior) {
                        translate([-stay_x, D_acess, stay_bot_z])
                            rotate([-45, 0, 0]) {
                                translate([0, 0, -3.2]) cylinder(h = 11.2, d = 4.6, $fn = 24);
                                translate([0, 0,  7.8]) cylinder(h = 2.0,  d = 7.6, $fn = 24);
                            }
                    }
                }

                if (eh_superior) {
                    for (i = [0 : n_slots_cor])
                        translate([-qw - 0.5, slot_y_ini(i), -ce_hh - 1])
                            cube([qw + 1.5, slot_fino_w, t_collar + 2]);
                    translate([-qw - 0.5, slot_y_ini(hc_idx), -ce_hh - 1])
                        cube([qw + 1.5, slot_hc_w, t_collar + 2]);
                }

                translate([-fresnel_rod_xy, 2.0, -fresnel_rod_xy])
                    rotate([-90, 0, 0]) cylinder(h = D_acess, d = fresnel_rod_d, $fn = 24);
                translate([-fresnel_rod_xy, D_acess * 0.55, -fresnel_rod_xy])
                    rotate([0, 45, 0]) rotate([0, -90, 0]) cylinder(h = 14, d = 2.9, $fn = 16);

                y_fl_holes = eh_superior
                             ? [(-lip_d + y_top_rear_end)/2, (y_fl_front_start + y_fl_front_end)/2]
                             : [10.0, D_acess - 10.0];
                for (yf = y_fl_holes) {
                    translate([-flange_t - 1, yf, -ce_hh - flange_h/2])
                        rotate([0, 90, 0]) cylinder(h = flange_t + 2, d = 4.4);
                    translate([-flange_t - 0.2, yf, -ce_hh - flange_h/2])
                        rotate([0, 90, 0]) rotate([0, 0, 30]) cylinder(h = 2.2, d = nut_m4_af / cos(30), $fn = 6);
                }
                for (yf = [10.0, D_acess - 10.0]) {
                    translate([-ce_hw - flange_h/2, yf, -flange_t - 1])
                        rotate([-90, 0, 0]) cylinder(h = flange_t + 2, d = 4.4);
                    translate([-ce_hw - flange_h/2, yf, -flange_t - 0.2])
                        rotate([-90, 0, 0]) cylinder(h = 2.2, d = nut_m4_af / cos(30), $fn = 6);
                }
                translate([qr_hole_x, -lip_d - 1, -qr_z_off])
                    rotate([-90, 0, 0]) cylinder(h = qr_tab_t + 2, d = 4.4);
            }

        difference() {
            union() {
                hull() {
                    translate([hx_tb - ear_t, D_acess - 1.5, z_tb_min])
                        cube([ear_t, 4.0, t_collar + 2.6]);
                    translate([hx_tb - ear_t, D_acess + hinge_y_tb, hz_tb])
                        rotate([0, 90, 0]) cylinder(h = ear_t, r = rosette_r_out);
                }
                translate([hx_tb, D_acess + hinge_y_tb, hz_tb])
                    rotate([0, 90, 0]) rosette_teeth();
            }
            translate([hx_tb - ear_t - 1, D_acess + hinge_y_tb, hz_tb])
                rotate([0, 90, 0]) cylinder(h = ear_t + rosette_skirt + rosette_tooth_h + 3, d = pin_d);
            translate([hx_tb - ear_t - 0.2, D_acess + hinge_y_tb, hz_tb])
                rotate([0, 90, 0]) cylinder(h = 2.0, d = nut_m4_af / cos(30), $fn = 6);
        }

        difference() {
            union() {
                hull() {
                    translate([x_lr_min, D_acess - 1.5, hz_lr])
                        cube([t_collar + 2.6, 4.0, ear_t]);
                    translate([lado_x * ce_hw, D_acess + hinge_y_lr, hz_lr])
                        cylinder(h = ear_t, r = rosette_r_out);
                }
                translate([lado_x * ce_hw, D_acess + hinge_y_lr, hz_lr])
                    rotate([180, 0, 0]) rosette_teeth();
            }
            translate([lado_x * ce_hw, D_acess + hinge_y_lr, hz_lr - rosette_skirt - rosette_tooth_h - 1])
                cylinder(h = ear_t + rosette_skirt + rosette_tooth_h + 3, d = pin_d);
            translate([lado_x * ce_hw, D_acess + hinge_y_lr, hz_lr + ear_t - 1.8])
                cylinder(h = 2.0, d = nut_m4_af / cos(30), $fn = 6);
        }
    }
}

module colar_completo() {
    colar_quadrante(false, -1);
    colar_quadrante(false,  1);
    colar_quadrante(true,  -1);
    colar_quadrante(true,   1);
}

// ============================================================================
// HELPER DE PARTICIONAMENTO EM 4 QUADRANTES COM RABO-DE-ANDORINHA (L)
// ============================================================================
module mascara_quad_xz_2d(qx, qz, xs_dt, zs_dt) {
    x0 = (qx < 0) ? -250 : 0;
    z0 = (qz < 0) ? -250 : 0;
    difference() {
        union() {
            translate([x0, z0]) square([250, 250]);
            if (qx < 0)
                for (zv = zs_dt)
                    if ((qz < 0 && zv < 0) || (qz > 0 && zv > 0))
                        translate([0, zv]) rotate(-90) dovetail_2d(false);
            if (qz < 0)
                for (xv = xs_dt)
                    if ((qx < 0 && xv < 0) || (qx > 0 && xv > 0))
                        translate([xv, 0]) dovetail_2d(false);
        }
        if (qx > 0)
            for (zv = zs_dt)
                if ((qz < 0 && zv < 0) || (qz > 0 && zv > 0))
                    translate([0, zv]) rotate(-90) dovetail_2d(true);
        if (qz > 0)
            for (xv = xs_dt)
                if ((qx < 0 && xv < 0) || (qx > 0 && xv > 0))
                    translate([xv, 0]) dovetail_2d(true);
    }
}

module particionar_em_quadrante(qx, qz, xs_dt, zs_dt) {
    intersection() {
        children();
        translate([0, 80, 0])
            rotate([90, 0, 0])
                linear_extrude(height = 160)
                    mascara_quad_xz_2d(qx, qz, xs_dt, zs_dt);
    }
}

// U5: Alca em U flush na face traseira (y_back) com rotulo em relevo + pontos tateis
module alca_trilho_rotulada(cx, y_back, prof, rotulo = "", n_pontos = 0) {
    bar_h = 5.4;
    h_tot = alca_trilho_h + 2.0;
    translate([cx, y_back, frame_top_z + cap_h]) {
        translate([-alca_trilho_w/2, 0, 0]) {
            cube([alca_trilho_t, prof, h_tot - bar_h + 0.5]);
            translate([alca_trilho_w - alca_trilho_t, 0, 0])
                cube([alca_trilho_t, prof, h_tot - bar_h + 0.5]);
            translate([0, 0, h_tot - bar_h])
                cube([alca_trilho_w, prof, bar_h]);
        }
        if (mostrar_textos && rotulo != "")
            translate([0, prof - 0.05, h_tot - bar_h/2])
                rotate([-90, 0, 0])
                    linear_extrude(height = 0.55)
                        text(rotulo, size = 3.8, font = fonte_bold,
                             halign = "center", valign = "center", $fn = 12);
        if (n_pontos > 0)
            for (k = [0 : n_pontos - 1])
                translate([(k - (n_pontos - 1)/2) * 5.2, prof/2, h_tot - 0.1])
                    cylinder(h = 1.0, d = 2.2, $fn = 12);
    }
}

function rotulo_trilho(idx) =
    (idx == 0) ? "SOFT" :
    (idx == 1) ? "C1" :
    (idx == 2) ? "C2" : "C3";

// ============================================================================
// P: FRAME 2.0 MM VAZADO COM 8 PRESILHAS ELASTICAS INTEGRADAS (FLEXURES XY)
// ============================================================================
module flexure_trava_2d() {
    translate([-10.5, 1.2]) square([21.0, 1.4]);
    translate([  8.8, -0.2]) square([1.7, 2.8]);
}

module flexure_ressalto_3d() {
    hull() {
        translate([4.5, 0.0, 1.05]) cube([4.2, 0.2, 0.1], center = true);
        translate([4.5, -0.85, 1.95]) cube([4.2, 1.0, 0.1], center = true);
    }
}

module frame_filtro(idx = 0) {
    y_back = slot_y_ini(idx) + 0.2;
    cap_y  = 3.6;
    f_pos  = [-72.0, 72.0];

    union() {
        translate([0, y_back + esp_frame_fino, 0])
            rotate([90, 0, 0])
                linear_extrude(height = esp_frame_fino)
                    difference() {
                        translate([-slide_w/2, frame_bot_z]) square([slide_w, frame_h_tot]);
                        translate([-paper_w/2, paper_bot_z]) square([paper_w, paper_h]);
                        for (p = f_pos) {
                            translate([ paper_w/2, p]) rotate(-90) flexure_trava_2d();
                            translate([-paper_w/2, p]) rotate( 90) flexure_trava_2d();
                            translate([p, paper_top_z]) flexure_trava_2d();
                            translate([p, paper_bot_z]) rotate(180) flexure_trava_2d();
                        }
                    }

        translate([0, y_back + shelf_t, 0])
            rotate([90, 0, 0])
                linear_extrude(height = shelf_t)
                    difference() {
                        translate([-paper_w/2 - 0.4, paper_bot_z - 0.4])
                            square([paper_w + 0.8, paper_h + 0.8]);
                        translate([-win_w/2, win_bot_z])
                            square([win_w, win_h]);
                    }

        translate([0, y_back, 0])
            rotate([-90, 0, 0]) {
                for (p = f_pos) {
                    translate([ paper_w/2, -p, 0]) rotate([0, 0, -90]) flexure_ressalto_3d();
                    translate([-paper_w/2, -p, 0]) rotate([0, 0,  90]) flexure_ressalto_3d();
                    translate([p, -paper_top_z, 0]) rotate([0, 0, 180]) flexure_ressalto_3d();
                    translate([p, -paper_bot_z, 0]) flexure_ressalto_3d();
                }
            }

        translate([-cap_w/2, y_back, frame_top_z]) cube([cap_w, cap_y, cap_h]);
        alca_trilho_rotulada(alca_x(idx), y_back, cap_y, rotulo_trilho(idx), idx);
    }
}

module frame_filtro_quad(idx, qx, qz) {
    xs_dt = [-(slide_w/2 + win_w/2)/2, (slide_w/2 + win_w/2)/2];
    zs_dt = [(frame_bot_z + win_bot_z)/2, (win_top_z + frame_top_z)/2];
    particionar_em_quadrante(qx, qz, xs_dt, zs_dt) frame_filtro(idx);
}

// ============================================================================
// W: TAMPA DE SLOT EM REGUA "T" MINIMALISTA (PARTICIONADA EM 2 METADES)
// ============================================================================
module tampa_slot(idx = 1) {
    y_back = slot_y_ini(idx) + 0.2;
    cap_y  = 3.6;
    union() {
        translate([-slide_w/2, y_back + 0.3, collar_in_hh - 1.5])
            cube([slide_w, 1.4, t_collar + 1.5]);
        translate([-cap_w/2, y_back, frame_top_z])
            cube([cap_w, cap_y, 1.6]);
        translate([alca_x(idx) - 12.0, y_back, frame_top_z + 1.6])
            difference() {
                cube([24.0, cap_y, 8.5]);
                translate([12.0, cap_y/2, 4.8])
                    rotate([90, 0, 0]) cylinder(h = cap_y + 2, d = 4.2, center = true, $fn = 16);
            }
    }
}

module tampa_slot_metade(idx, eh_dir = false) {
    y_back = slot_y_ini(idx) + 0.2;
    difference() {
        intersection() {
            tampa_slot(idx);
            translate([eh_dir ? -4.0 : -250.0, -20, -250]) cube([254.0, 120, 500]);
        }
        if (!eh_dir) {
            translate([-4.0, y_back - 1, frame_top_z + 0.8]) cube([10.0, 6.0, 4.0]);
            translate([ 0.0, y_back - 1, collar_in_hh - 3.0]) cube([10.0, 6.0, 4.0]);
        } else {
            translate([-6.0, y_back - 1, collar_in_hh - 3.0]) cube([10.0, 6.0, frame_top_z - collar_in_hh + 3.85]);
        }
    }
}

// ============================================================================
// G + L: HONEYCOMB OTIMIZADO (9 MM / 0.45 MM / 15 MM) PARTICIONADO EM 4x
// ============================================================================
module honeycomb_trilho() {
    y_back = slot_y_ini(hc_idx) + 0.2;
    cap_y  = slot_hc_w + 1.0;
    p      = hex_abertura + hex_parede;
    dx     = p * cos(30);
    dy     = p;
    iw     = slide_w - 2 * borda_hc;
    ih     = frame_h_tot - 2 * borda_hc;
    nx     = ceil((iw / 2) / dx) + 1;
    ny     = ceil((ih / 2) / dy) + 1;
    rib_c  = 7.0;

    union() {
        translate([0, y_back + hex_prof, frame_cz])
            rotate([90, 0, 0])
                linear_extrude(height = hex_prof)
                    union() {
                        difference() {
                            square([slide_w, frame_h_tot], center = true);
                            square([iw, ih], center = true);
                        }
                        square([rib_c, frame_h_tot], center = true);
                        translate([0, -frame_cz]) square([slide_w, rib_c], center = true);
                        intersection() {
                            square([iw, ih], center = true);
                            difference() {
                                square([slide_w, frame_h_tot], center = true);
                                for (ix = [-nx : nx], iy = [-ny : ny]) {
                                    cx = ix * dx;
                                    cy = iy * dy + ((abs(ix) % 2) == 1 ? dy/2 : 0);
                                    if (abs(cx) < iw/2 + p && abs(cy) < ih/2 + p)
                                        translate([cx, cy]) circle(d = hex_abertura / cos(30), $fn = 6);
                                }
                            }
                        }
                    }
        translate([-cap_w/2, y_back, frame_top_z]) cube([cap_w, cap_y, cap_h]);
        alca_trilho_rotulada(alca_x(hc_idx), y_back, min(cap_y, 6.0), "HC", 3);
    }
}

module honeycomb_quad(qx, qz) {
    xs_dt = [-110.0, 110.0];
    zs_dt = [-110.0, 110.0];
    particionar_em_quadrante(qx, qz, xs_dt, zs_dt) honeycomb_trilho();
}

// ============================================================================
// U4: MASCARAS OPTICAS LABDIV (SHOW DE FISICA, BATMAN, FENDAS, DIAFRAGMA, CRUZ)
// ============================================================================
module batman_silhueta_2d() {
    meia_asa = [
        [  0,  20], [  5,  21], [  9,  38], [ 13,  20],
        [ 22,  16], [ 34,  24], [ 46,  44], [ 78,  44],
        [108,  30], [132,   4], [106,  -4], [ 88, -24],
        [ 72, -14], [ 52, -36], [ 30, -22], [ 12, -36],
        [  0, -82]
    ];
    union() {
        polygon(meia_asa);
        mirror([1, 0]) polygon(meia_asa);
    }
}

module padrao_mascara_2d(tipo = tipo_mascara) {
    if (tipo == "show_fisica") {
        difference() {
            union() {
                translate([0,  42])
                    text("SHOW DE", size = 42, font = fonte_bold, halign = "center", valign = "center", $fn = 20);
                translate([0, -40])
                    text("FÍSICA",  size = 54, font = fonte_bold, halign = "center", valign = "center", $fn = 20);
            }
            translate([0,  42]) square([300, 3.4], center = true);
            translate([0, -36]) square([300, 3.4], center = true);
        }
    } else if (tipo == "batman") {
        difference() {
            scale([128.0 / 78.0, 1.0]) circle(r = 78.0, $fn = 64);
            batman_silhueta_2d();
        }
    } else if (tipo == "fenda_unica") {
        square([largura_fenda, win_h - 44.0], center = true);
    } else if (tipo == "fenda_dupla") {
        for (sx = [-1, 1])
            translate([sx * espacamento_fendas/2, 0])
                square([largura_fenda, win_h - 44.0], center = true);
    } else if (tipo == "diafragma") {
        circle(d = min(diametro_diafragma, win_w - 16.0), $fn = 64);
    } else {
        union() {
            square([12.0, win_h - 44.0], center = true);
            square([win_w - 44.0, 12.0], center = true);
        }
    }
}

module mascara_optica(idx = n_slots_cor) {
    y_back  = slot_y_ini(idx) + 0.2;
    cap_y   = 3.6;
    plate_t = 1.2;
    win_cz  = (win_bot_z + win_top_z) / 2;

    union() {
        translate([0, y_back + esp_frame_fino, 0])
            rotate([90, 0, 0])
                linear_extrude(height = esp_frame_fino)
                    difference() {
                        translate([-slide_w/2, frame_bot_z]) square([slide_w, frame_h_tot]);
                        translate([-win_w/2, win_bot_z])     square([win_w, win_h]);
                    }

        translate([0, y_back + plate_t, 0])
            rotate([90, 0, 0])
                linear_extrude(height = plate_t)
                    difference() {
                        translate([-win_w/2 - 1, win_bot_z - 1]) square([win_w + 2, win_h + 2]);
                        translate([0, win_cz])
                            rotate(espelhar_mascara_fresnel ? 180 : 0)
                                padrao_mascara_2d(tipo_mascara);
                    }

        translate([-cap_w/2, y_back, frame_top_z]) cube([cap_w, cap_y, cap_h]);
        alca_trilho_rotulada(alca_x(idx), y_back, cap_y, "MSK", idx);
    }
}

module mascara_quad(idx, qx, qz) {
    xs_dt = [-(slide_w/2 + win_w/2)/2, (slide_w/2 + win_w/2)/2];
    zs_dt = [(frame_bot_z + win_bot_z)/2, (win_top_z + frame_top_z)/2];
    particionar_em_quadrante(qx, qz, xs_dt, zs_dt) mascara_optica(idx);
}

// ============================================================================
// U9: DIMMER MECANICO OPTICO (PERSIANA VENEZIANA NO SLOT FRONTAL HC)
// ============================================================================
dimmer_aleta_len = dimmer_col_w - 1.2;
dimmer_blade_h   = dimmer_pitch_z + 1.2;
dimmer_r_crank   = 5.5;

module dimmer_frame() {
    y_back = slot_y_ini(hc_idx) + 0.2;
    y_pin  = y_back + 2.1;
    cap_y  = slot_hc_w + 1.0;
    mid_w  = 9.0;

    union() {
        difference() {
            translate([0, y_back + hex_prof, 0])
                rotate([90, 0, 0])
                    linear_extrude(height = hex_prof)
                        union() {
                            difference() {
                                translate([-slide_w/2, frame_bot_z]) square([slide_w, frame_h_tot]);
                                translate([-win_w/2, win_bot_z])     square([win_w, win_h]);
                            }
                            translate([-mid_w/2, win_bot_z - 1]) square([mid_w, win_h + 2]);
                        }
            for (k = [0 : dimmer_n_aletas - 1]) {
                zk = win_bot_z + 3.0 + (k + 0.5) * dimmer_pitch_z;
                translate([-slide_w/2 - 1, y_pin, zk])
                    rotate([0, 90, 0]) cylinder(h = slide_w + 2, d = 2.4, $fn = 16);
            }
        }
        translate([-cap_w/2, y_back, frame_top_z]) cube([cap_w, cap_y, cap_h]);
        alca_trilho_rotulada(alca_x(hc_idx), y_back, min(cap_y, 6.0), "DIM", 3);
    }
}

module dimmer_frame_quad(qx, qz) {
    xs_dt = [-(slide_w/2 + win_w/2)/2, (slide_w/2 + win_w/2)/2];
    zs_dt = [(frame_bot_z + win_bot_z)/2, (win_top_z + frame_top_z)/2];
    particionar_em_quadrante(qx, qz, xs_dt, zs_dt) dimmer_frame();
}

module dimmer_aleta() {
    union() {
        translate([0, -dimmer_aleta_t/2, -1.6])
            cube([dimmer_aleta_len, dimmer_aleta_t, dimmer_blade_h]);
        translate([-3.6, 0, 0])
            rotate([0, 90, 0]) cylinder(h = dimmer_aleta_len + 7.2, d = 2.0, $fn = 16);
        translate([2.2, 0, -1.5]) cube([2.2, dimmer_r_crank + 1.5, 3.0]);
        translate([0.0, dimmer_r_crank, 0])
            rotate([0, 90, 0]) cylinder(h = 4.6, d = 2.0, $fn = 16);
    }
}

module dimmer_barra_meia(n_furos = dimmer_n_aletas / 2) {
    len_b = (n_furos - 1) * dimmer_pitch_z + 14.0;
    difference() {
        translate([-2.5, -1.2, -7.0]) cube([5.0, 2.4, len_b]);
        for (k = [0 : n_furos - 1])
            translate([0, 0, k * dimmer_pitch_z])
                rotate([0, 90, 0]) cylinder(h = 8.0, d = 2.4, center = true, $fn = 16);
    }
}

module dimmer_mecanico() {
    y_back = slot_y_ini(hc_idx) + 0.2;
    y_pin  = y_back + 2.1;
    mid_w  = 9.0;

    color([0.15, 0.16, 0.18]) dimmer_frame();

    color([0.28, 0.30, 0.34])
        for (k = [0 : dimmer_n_aletas - 1]) {
            zk = win_bot_z + 3.0 + (k + 0.5) * dimmer_pitch_z;
            translate([mid_w/2 + 0.6, y_pin, zk])
                rotate([-dimmer_angulo, 0, 0]) dimmer_aleta();
            translate([-(mid_w/2 + 0.6), y_pin, zk])
                mirror([1, 0, 0]) rotate([-dimmer_angulo, 0, 0]) dimmer_aleta();
        }

    y_bar = y_pin + dimmer_r_crank * cos(dimmer_angulo);
    z_off = -dimmer_r_crank * sin(dimmer_angulo);
    z0_b  = win_bot_z + 3.0 + 0.5 * dimmer_pitch_z;
    color([0.92, 0.55, 0.12])
        for (sx = [-1, 1]) {
            translate([sx * (mid_w/2 + 0.4), y_bar, z0_b + z_off])
                dimmer_barra_meia(dimmer_n_aletas);
            translate([sx * (mid_w/2 + 0.4), y_bar, z0_b + z_off + (dimmer_n_aletas - 0.5) * dimmer_pitch_z + 8.0])
                cube([5.0, 12.0, 14.0], center = true);
        }
}

// ============================================================================
// U10: SUPORTE DE LENTE FRESNEL 300x300 MM (4 QUADRANTES IDENTICOS!)
// ============================================================================
fresnel_t = 6.0;

module suporte_fresnel_quad() {
    hw_out = ce_hw;
    hw_pkt = fresnel_sheet / 2;
    hw_win = (fresnel_sheet - 12.0)/2;
    m_dt   = -(hw_out + hw_pkt) / 2;

    difference() {
        union() {
            linear_extrude(height = fresnel_t)
                difference() {
                    union() {
                        translate([-hw_out, -hw_out]) square([hw_out, hw_out]);
                        hull() {
                            translate([-hw_out, -hw_out]) square([8.0, 8.0]);
                            translate([-fresnel_rod_xy, -fresnel_rod_xy])
                                circle(d = fresnel_rod_d + 5.6, $fn = 24);
                        }
                        translate([0, m_dt]) rotate(-90) dovetail_2d(false);
                    }
                    translate([-hw_win, -hw_win]) square([hw_win + 1, hw_win + 1]);
                    translate([m_dt, 0]) rotate(180) dovetail_2d(true);
                    translate([-fresnel_rod_xy, -fresnel_rod_xy])
                        circle(d = fresnel_rod_d, $fn = 24);
                }
        }
        translate([-hw_pkt, -hw_pkt, -0.2])
            cube([hw_pkt + 1, hw_pkt + 1, 3.4]);
        translate([-fresnel_rod_xy, -fresnel_rod_xy, fresnel_t/2])
            rotate([0, 0, 45]) rotate([0, -90, 0]) cylinder(h = 14, d = 2.9, $fn = 16);
    }
}

module suporte_fresnel() {
    rotate([-90, 0, 0])
        for (ang = [0, 90, 180, 270])
            rotate([0, 0, ang]) suporte_fresnel_quad();
}

// ============================================================================
// A1 + Q + V + L: ABAS FRONTAIS TRAPEZOIDAIS LEVES (0.9 MM) C/ 1 ALCA CENTRAL
// ============================================================================
module aba_contorno_2d(span, comp, taper_y0, taper_dx) {
    polygon([
        [-span/2, 0],
        [ span/2, 0],
        [ span/2, taper_y0],
        [ span/2 - taper_dx, comp],
        [-span/2 + taper_dx, comp],
        [-span/2, taper_y0]
    ]);
}

module aba_modelo(span, comp, alca_h, com_pino_tirante = false, com_ferragens = true) {
    t_y0 = com_pino_tirante ? (stay_door_y + 10.0) : 22.0;
    t_dx = com_pino_tirante ? 30.0 : aba_taper;
    rib_w = 2.4;

    union() {
        translate([0, 0, -aba_frame_t/2])
            linear_extrude(height = aba_frame_t)
                difference() {
                    union() {
                        difference() {
                            aba_contorno_2d(span, comp, t_y0, t_dx);
                            offset(delta = -aba_frame_w) aba_contorno_2d(span, comp, t_y0, t_dx);
                        }
                        translate([-6.5, 0]) square([13.0, comp]);
                        intersection() {
                            aba_contorno_2d(span, comp, t_y0, t_dx);
                            union() {
                                for (s = [-1, 1])
                                    hull() {
                                        translate([0, 10]) circle(d = rib_w, $fn = 10);
                                        translate([s * (span/2 - t_dx - 6), comp - 6]) circle(d = rib_w, $fn = 10);
                                    }
                            }
                        }
                        if (com_pino_tirante)
                            for (s = [-1, 1])
                                translate([s > 0 ? (stay_x - 10.5) : -(stay_x - 2.5), stay_door_y - 10])
                                    square([8.0, 20.0]);
                    }
                    if (com_pino_tirante)
                        for (s = [-1, 1])
                            translate([s > 0 ? (stay_x - 2.5) : -(span/2 + 1), stay_door_y - 7.5])
                                square([span/2 - stay_x + 3.5, 15.0]);
                }

        if (com_pino_tirante)
            for (s = [-1, 1]) {
                x_base = s * (stay_x - 4.0);
                translate([x_base, stay_door_y, 0])
                    rotate([0, s * 90, 0]) {
                        cylinder(h = 6.5, d = 4.6, $fn = 24);
                        translate([0, 0, 6.3]) cylinder(h = 1.8, d = 7.4, $fn = 24);
                    }
            }

        translate([0, 0, -aba_frame_t/2])
            linear_extrude(height = aba_t)
                offset(delta = -aba_frame_w + 2.0) aba_contorno_2d(span, comp, t_y0, t_dx);

        for (s = [-1, 1]) {
            kx = s * hinge_pos + rosette_gap;
            difference() {
                union() {
                    hull() {
                        translate([kx, 0, 0]) rotate([0, 90, 0]) cylinder(h = kn_w, r = rosette_r_out);
                        translate([kx, 5, -aba_frame_t/2]) cube([kn_w, 6, aba_frame_t]);
                    }
                    translate([kx, 0, 0])
                        rotate([0, -90, 0]) rotate([0, 0, rosette_phase]) rosette_teeth();
                }
                translate([kx - rosette_skirt - rosette_tooth_h - 1, 0, 0])
                    rotate([0, 90, 0]) cylinder(h = kn_w + rosette_skirt + rosette_tooth_h + 3, d = pin_d);
            }
            if (com_ferragens) {
                color([0.78, 0.80, 0.84])
                    translate([s * hinge_pos - ear_t/2 + (rosette_gap + kn_w)/2, 0, 0])
                        rotate([0, 90, 0]) cylinder(h = ear_t + rosette_gap + kn_w + 8, d = 3.8, center = true);
                color([0.62, 0.65, 0.70])
                    translate([kx + kn_w + 2.2, 0, 0]) cube([2.0, 14, 3.6], center = true);
            }
        }

        // 1 unica alca centralizada (50 mm), apoiada direto na barra superior 3.0 mm
        translate([0, comp - aba_frame_w/2, aba_frame_t/2 - 0.1])
            alca_u(alca_aba_w, alca_h, 5.5, 3.6);
    }
}

// L: Metade da aba c/ degrau em x = +27 mm na barra superior p/ imprimir a alca central inteira
module aba_metade(span, comp, alca_h, com_pino_tirante = false, eh_dir = false) {
    y_step = comp - aba_frame_w;
    x_step = alca_aba_w / 2 + 2.0; // 27.0 mm (2.0 mm de barra solida apos a perna da alca)

    intersection() {
        aba_modelo(span, comp, alca_h, com_pino_tirante, false);
        translate([0, 0, -30])
            linear_extrude(height = 60)
                if (!eh_dir) {
                    // Metade esquerda: carrega a alca central inteira + 3 machos rabo-de-andorinha
                    union() {
                        translate([-250, -30]) square([250, 260]);
                        translate([-0.5, y_step]) square([x_step + 0.5, aba_frame_w + 20]);
                        for (yd = [28.0, comp - 34.0])
                            translate([0, yd]) rotate(-90) dovetail_2d(false);
                        translate([x_step, comp - aba_frame_w/2])
                            rotate(-90) dovetail_2d(false, w = 5.2, neck = 3.2, len = 4.2);
                    }
                } else {
                    // Metade direita: recebe o degrau da barra superior + 3 femeas com folga dt_tol
                    difference() {
                        translate([0, -30]) square([250, 260]);
                        translate([-0.5, y_step - dt_tol])
                            square([x_step + dt_tol + 0.5, aba_frame_w + 20]);
                        for (yd = [28.0, comp - 34.0])
                            translate([0, yd]) rotate(-90) dovetail_2d(true);
                        translate([x_step, comp - aba_frame_w/2])
                            rotate(-90) dovetail_2d(true, w = 5.2, neck = 3.2, len = 4.2);
                    }
                }
    }
}

// ============================================================================
// S + R + U2: GUARDA-CABOS, 2x KCD4 ERGONOMICO 20 DEG E BLOCO TRIPE
// ============================================================================
module gancho_cabo(dir_lip = 1) {
    difference() {
        union() {
            rotate([0, 90, 0])
                linear_extrude(height = 3.0)
                    polygon([[-12, -13], [-9, -16], [9, -16], [12, -13],
                             [12, 13], [9, 16], [-9, 16], [-12, 13]]);
            translate([2.8, -7, -6.5]) cube([18.0, 14, 13]);
            translate([20.2, dir_lip > 0 ? -7 : -21, -8.5]) cube([4.2, 28, 17]);
        }
        translate([11.5, 0, 0])
            rotate([90, 0, 0]) cylinder(h = 18, d = 6.5, center = true, $fn = 6);
        for (sz = [-7, 7])
            translate([-1, dir_lip > 0 ? -12 : 12, sz])
                rotate([0, 90, 0]) cylinder(h = 6, d = 3.4);
    }
}

sw_front_cx = 18.0;

module caixa_interruptor_geom(lado = 1) {
    xf = sw_front_cx;
    c = cos(sw_tilt_deg);
    s = sin(sw_tilt_deg);
    hw = sw_box_y / 2;
    pts_ext = [
        [-sw_box_x/2, -hw],
        [-sw_box_x/2,  hw],
        [xf + hw * s,  hw * c],
        [xf - hw * s, -hw * c]
    ];

    union() {
        scale([lado, 1, 1])
            difference() {
                union() {
                    linear_extrude(height = sw_box_z, center = true)
                        polygon(pts_ext);
                    translate([-sw_box_x/2 + 1.5, 0, 0])
                        cube([3.0, sw_box_y + 24.0, sw_box_z], center = true);
                }
                linear_extrude(height = sw_box_z - 2 * sw_wall_side, center = true)
                    difference() {
                        offset(delta = -sw_wall_side) polygon(pts_ext);
                        translate([xf, 0]) rotate(-sw_tilt_deg)
                            translate([-(sw_wall_front - sw_wall_side)/2, 0])
                                square([sw_wall_front + 6.0, sw_box_y + 10], center = true);
                    }
                translate([-sw_box_x/2, 0, 0])
                    cube([6.0, sw_box_y - 2 * sw_wall_side, sw_box_z - 2 * sw_wall_side], center = true);
                for (sz_sw = [-sw_pitch_z/2, sw_pitch_z/2])
                    translate([xf, 0, sz_sw])
                        rotate([0, 0, -sw_tilt_deg])
                            cube([sw_wall_front + 6.0, sw_cut_y, sw_cut_z], center = true);
                translate([0, 0, -sw_box_z/2])
                    cylinder(h = 10, d = 11.0, center = true);
                for (sy = [-1, 1], sz = [-1, 1])
                    translate([-sw_box_x/2 + 1.5, sy * sw_mount_dy, sz * sw_mount_dz])
                        rotate([0, 90, 0]) cylinder(h = 10, d = 3.4, center = true);
            }

        if (mostrar_textos)
            for (item = [[sw_pitch_z/2 + sw_cut_z/2 + 2.4, "200W"],
                         [-sw_pitch_z/2 - sw_cut_z/2 - 2.4, "4x50W"]])
                translate([lado * xf, 0, item[0]])
                    rotate([0, 0, lado == 1 ? -sw_tilt_deg : (180 + sw_tilt_deg)])
                        rotate([90, 0, 90])
                            linear_extrude(height = 0.55)
                                text(item[1], size = 3.2, font = fonte_bold,
                                     halign = "center", valign = "center", $fn = 12);
    }
}

module kcd4_unitario() {
    color([0.11, 0.11, 0.12]) {
        difference() {
            hull() {
                cube([0.2, sw_bezel_y, sw_bezel_z], center = true);
                translate([2.4, 0, 0]) cube([0.2, sw_bezel_y - 1.4, sw_bezel_z - 1.4], center = true);
            }
            translate([1.2, 0, 0]) cube([3.2, sw_cut_y - 2.6, sw_cut_z - 3.6], center = true);
        }
        translate([-sw_body_depth/2, 0, 0])
            cube([sw_body_depth, sw_cut_y - 0.5, sw_cut_z - 0.5], center = true);
        for (sz = [-1, 1], sy = [-5.5, 5.5])
            hull() {
                translate([-sw_body_depth + 4.0, sy, sz * (sw_cut_z/2 - 1.0)])
                    cube([1.6, 3.8, 1.0], center = true);
                translate([-sw_wall_front - 1.0, sy, sz * (sw_cut_z/2 + 1.8)])
                    cube([1.6, 3.8, 1.2], center = true);
            }
        translate([-sw_body_depth - 4.5, 0, 0]) {
            cube([9.0, 1.4, sw_cut_z - 3.0], center = true);
            cube([9.0, sw_cut_y - 4.0, 1.4], center = true);
        }
    }
    color([0.82, 0.84, 0.88])
        for (sy = [-5.2, 5.2], sz = [-6.5, 6.5])
            translate([-sw_body_depth - 4.8, sy, sz])
                cube([9.6, 0.8, 6.3], center = true);
    translate([2.0, 0, 0])
        rotate([0, -13, 0]) {
            color([0.88, 0.08, 0.08, 0.88])
                hull() {
                    translate([-1.5, 0, 0]) cube([2.0, sw_cut_y - 3.2, sw_cut_z - 4.4], center = true);
                    translate([4.6, 0, 1.2]) cube([1.6, sw_cut_y - 5.0, sw_cut_z - 7.0], center = true);
                }
            color([0.96, 0.96, 0.96]) {
                translate([5.45, 0, 6.2]) cube([0.35, 1.2, 5.2], center = true);
                translate([5.45, 0, -4.4])
                    rotate([0, 90, 0])
                        difference() {
                            cylinder(h = 0.35, d = 5.2, center = true, $fn = 20);
                            cylinder(h = 0.8,  d = 3.0, center = true, $fn = 20);
                        }
            }
        }
}

module interruptor_kcd4_duplo(lado = 1) {
    scale([lado, 1, 1])
        for (sz_sw = [-sw_pitch_z/2, sw_pitch_z/2])
            translate([sw_front_cx, 0, sz_sw])
                rotate([0, 0, -sw_tilt_deg]) kcd4_unitario();
}

module bloco_tripe() {
    difference() {
        union() {
            linear_extrude(height = 4.6)
                polygon([
                    [-26, -28], [26, -28], [32, -22], [32, 22],
                    [26,  28], [-26, 28], [-32, 22], [-32, -22]
                ]);
            translate([-13, -13, 0]) cube([26, 26, 13.5]);
        }
        for (sx = [-1, 1])
            translate([sx * 22.5, 0, -1]) cylinder(h = 7, d = 11.0, $fn = 6);
        for (sy = [-1, 1])
            translate([0, sy * 21.0, -1]) cylinder(h = 7, d = 9.0, $fn = 6);
        translate([0, 0, -1]) cylinder(h = 16, d = bolt14_d);
        translate([0, 0, -1]) cylinder(h = nut14_h + 1, d = nut14_af / cos(30), $fn = 6);
        for (x = [-23, 23], y = [-21, 21])
            translate([x, y, -1]) cylinder(h = 8, d = 4.4);
    }
}

// ============================================================================
// CUPOM DE CALIBRACAO v15.5 (JANELA KCD4 + RABO-DE-ANDORINHA + ROSCA + ROSETA)
// ============================================================================
module cupom() {
    union() {
        difference() {
            cube([160, 56, 12]);
            translate([16, 28, -1]) cylinder(h = 14, d = bolt14_d);
            translate([16, 28, 12 - nut14_h]) cylinder(h = nut14_h + 1, d = nut14_af / cos(30), $fn = 6);
            translate([52, 28, -1]) cylinder(h = 14, d = sock_hole_d);
            translate([82, -1, 4]) cube([slot_fino_w, 58, 9]);
            translate([82 + slot_fino_w + septo_t, -1, 4]) cube([slot_fino_w, 58, 9]);
            translate([112, 11, -1]) cylinder(h = 14, d = 4.4);
            translate([112, 11, 9.8]) cylinder(h = 2.5, d = nut_m4_af / cos(30), $fn = 6);
            translate([112, 56, -1]) linear_extrude(height = 14) rotate(180) dovetail_2d(true);
            translate([141, 28, 2.4]) cube([sw_cut_y + 4, sw_cut_z + 4, 11], center = true);
            translate([141, 28, 0])   cube([sw_cut_y, sw_cut_z, 8], center = true);
        }
        difference() {
            union() {
                translate([112, 33, 11.8]) cylinder(h = 0.4, r = rosette_r_out);
                translate([112, 33, 12.0]) rosette_teeth();
            }
            translate([112, 33, -1]) cylinder(h = 16, d = pin_d);
        }
        translate([112, 68, 0]) linear_extrude(height = 2.0) {
            translate([-8, -8]) square([16, 8]);
            dovetail_2d(false);
        }
        translate([180, 28, portal_len_y/2]) rotate([90, 0, 0]) portal_cabo_u();
    }
}

// ============================================================================
// MONTAGEM 3D COMPLETA (SEM ALCA SUPERIOR + SEM CONTORNO AZUL DOS FANS)
// ============================================================================
module cena_montagem() {
    y_exp_frente = mostrar_acesso_aberto   ? 110.0 : 0.0;
    y_exp_tras   = mostrar_traseira_aberta ? -90.0 : 0.0;

    // 1) MODULO TRASEIRO (FUNDO 3D 1.5 MM COM 4 FUROS M4 DO FAN + 2x KCD4 + PONTES U)
    translate([0, y_exp_tras, 0]) {
        color([0.23, 0.24, 0.26]) {
            anel_traseiro_quad(true,  -1, false,                   mostrar_fundo_traseiro);
            anel_traseiro_quad(true,   1, false,                   mostrar_fundo_traseiro);
            anel_traseiro_quad(false, -1, (lado_interruptor == -1), mostrar_fundo_traseiro);
            anel_traseiro_quad(false,  1, (lado_interruptor ==  1), mostrar_fundo_traseiro);
        }

        sw_cx = lado_interruptor * (ext_w/2 + sw_box_x/2);
        color([0.18, 0.19, 0.21])
            translate([sw_cx, sw_y, sw_z])
                caixa_interruptor_geom(lado_interruptor);

        if (mostrar_interruptor)
            translate([sw_cx, sw_y, sw_z])
                interruptor_kcd4_duplo(lado_interruptor);

        if (mostrar_guias_e_ganchos_cabo)
            color([0.14, 0.72, 0.88])
                scale([lado_interruptor, 1, 1]) {
                    translate([ext_w/2, sw_y, -142.0])
                        rotate([0, 90, 0]) rotate([0, 0, 90]) portal_cabo_u();
                    for (xp = [138.0, 80.0])
                        translate([xp, sw_y, -ext_h/2])
                            rotate([180, 0, 0]) rotate([0, 0, 90]) portal_cabo_u();
                }
    }

    // 2) CAMARA CENTRAL (CASCA NERVURADA + REFLETORES U1 + KSD301 U6 + TRELICA X)
    color([0.29, 0.30, 0.33])
        translate([0, D_tras, 0]) {
            anel_camara_quad(true,  -1);
            anel_camara_quad(true,   1);
            anel_camara_quad(false, -1);
            anel_camara_quad(false,  1);
        }

    color([0.22, 0.24, 0.27])
        translate([0, D_tras + y_vent_top_cam, qh + t_wall]) coifa_exaustao(usa_fan_topo);

    if (usa_ent_passiva)
        color([0.22, 0.58, 0.42])
            for (sx = [-1, 1])
                translate([sx * in_x_off, D_tras + y_vent_top_cam, -qh - t_wall])
                    mirror([0, 0, 1]) grelha_entrada_passiva();

    if (mostrar_termostato_preview)
        translate([lado_interruptor * ksd_x_abs, D_tras + y_vent_top_cam, qh - 5.0]) {
            color([0.78, 0.80, 0.84]) cube([14, 30, 1.2], center = true);
            color([0.12, 0.12, 0.14]) translate([0, 0, -5.0]) cylinder(h = 9.0, d = 16.0, $fn = 20);
        }

    if (mostrar_refletores_preview)
        color([0.86, 0.88, 0.92, 0.55])
            translate([0, D_tras + D_cam/2, 0]) {
                for (s = [-1, 1]) {
                    translate([s * (qw - 0.8), 0, 0]) cube([0.6, D_cam - 12, box_h - 14], center = true);
                    translate([0, 0, s * (qh - 0.8)])
                        difference() {
                            cube([box_w - 14, D_cam - 12, 0.6], center = true);
                            if (s == 1)
                                translate([0, y_vent_top_cam - D_cam/2, 0])
                                    cube([coifa_cw + 4, coifa_cl + 4, 2.0], center = true);
                        }
                }
            }

    if (mostrar_suporte_bocais)
        color([0.20, 0.55, 0.72])
            translate([0, D_tras, 0]) rotate([-90, 0, 0]) suporte_soquetes_completo();

    for (i = [0 : len(pos_lamps) - 1]) {
        p = pos_lamps[i];
        if (mostrar_bocais) {
            color([0.94, 0.93, 0.90])
                translate([p[0], D_tras - socket_h_tras, p[1]])
                    rotate([-90, 0, 0]) cylinder(h = socket_h_tras + 8, d = socket_d);
            color([0.75, 0.78, 0.82])
                translate([p[0], D_tras - 14, p[1]])
                    rotate([0, i == 0 ? 45 : 0, 0]) cube([58, 12, 2.0], center = true);
        }
        if (mostrar_lampadas)
            translate([p[0], D_tras - rosca_embutida, p[1]])
                rotate([-90, 0, 0])
                    if (i == 0) {
                        color([0.92, 0.92, 0.92])
                            cylinder(h = bulb200_len * 0.22, d1 = socket_d * 0.9, d2 = bulb200_d);
                        color([0.12, 0.12, 0.14])
                            translate([0, 0, bulb200_len * 0.22])
                                cylinder(h = bulb200_len * 0.40, d = bulb200_d);
                        color([1.0, 0.95, 0.72, 0.85])
                            translate([0, 0, bulb200_len * 0.62])
                                union() {
                                    cylinder(h = bulb200_len * 0.28, d = bulb200_d);
                                    translate([0, 0, bulb200_len * 0.28])
                                        scale([1, 1, (bulb200_len * 0.10) / (bulb200_d / 2)])
                                            sphere(d = bulb200_d);
                                }
                    } else {
                        color([1.0, 0.92, 0.58, 0.80])
                            union() {
                                cylinder(h = bulb50_len - bulb50_d/2, d1 = socket_d * 0.9, d2 = bulb50_d);
                                translate([0, 0, bulb50_len - bulb50_d/2]) sphere(d = bulb50_d);
                            }
                    }
    }

    if (mostrar_guias_e_ganchos_cabo) {
        color([0.92, 0.55, 0.12]) {
            translate([lado_enrolador * (ext_w/2), cleat_y1, cleat_z])
                scale([lado_enrolador, 1, 1]) gancho_cabo(-1);
            translate([lado_enrolador * (ext_w/2), cleat_y2, cleat_z])
                scale([lado_enrolador, 1, 1]) gancho_cabo( 1);
        }
        color([0.14, 0.72, 0.88])
            scale([lado_interruptor, 1, 1])
                for (yp_cam = [32.0, 84.0])
                    translate([x_wire_bot, D_tras + yp_cam, -ext_h/2])
                        rotate([0, 180, 0]) portal_cabo_u();
    }

    color([0.85, 0.50, 0.15])
        translate([0, y_cm, -qh - t_wall]) rotate([180, 0, 0]) bloco_tripe();

    // Cabos eletricos (ocultaveis via mostrar_cabos_eletricos = false)
    if (mostrar_cabos_eletricos) {
        off_c = 4.0;
        color([0.08, 0.08, 0.10])
            scale([lado_interruptor, 1, 1]) {
                segmento_corda([ext_w/2 + sw_box_x/2, sw_y + y_exp_tras, sw_z - sw_box_z/2],
                               [ext_w/2 + off_c, sw_y + y_exp_tras, -142.0], d = 6.2);
                segmento_corda([ext_w/2 + off_c, sw_y + y_exp_tras, -142.0],
                               [ext_w/2 + off_c, sw_y + y_exp_tras, -ext_h/2 - off_c], d = 6.2);
                segmento_corda([ext_w/2 + off_c, sw_y + y_exp_tras, -ext_h/2 - off_c],
                               [x_wire_bot, sw_y + y_exp_tras, -ext_h/2 - off_c], d = 6.2);
                segmento_corda([x_wire_bot, sw_y + y_exp_tras, -ext_h/2 - off_c],
                               [x_wire_bot, D_tras + 88.0, -ext_h/2 - off_c], d = 6.2);
            }
    }

    // 3) BLOCO FRONTAL REMOVIVEL
    translate([0, D_tras + D_cam + y_exp_frente, 0]) {
        color([0.17, 0.18, 0.20]) colar_completo();

        if (mostrar_tirantes) {
            y_d = D_acess + hinge_y_tb + stay_door_y * cos(aba_angulo_tb);
            z_t = (ce_hh - t_collar/2) + stay_door_y * sin(aba_angulo_tb);
            z_b = -(ce_hh - t_collar/2) - stay_door_y * sin(aba_angulo_tb);
            color([0.10, 0.88, 0.72])
                for (s = [-1, 1]) {
                    segmento_corda([s * stay_x, y_d, z_t],
                                   [s * stay_x, D_acess - 2.6, ce_hh + stay_top_z_off]);
                    segmento_corda([s * stay_x, y_d, z_b],
                                   [s * stay_x, D_acess + 4.6, stay_bot_z + 4.6]);
                }
        }

        cores_frame = [[0.85,0.16,0.16], [0.16,0.72,0.24], [0.18,0.38,0.88]];
        cores_gel   = [[0.95,0.15,0.15,0.25], [0.15,0.85,0.25,0.25], [0.20,0.45,0.95,0.25]];
        paper_cz    = (paper_bot_z + paper_top_z) / 2;

        color([0.95, 0.95, 0.98]) frame_filtro(0);
        if (mostrar_folhas_filtros)
            color([0.98, 0.98, 1.0, 0.35])
                translate([0, slot_y_ini(0) + 1.4, paper_cz])
                    cube([paper_w - 2.0, 0.3, paper_h - 2.0], center = true);

        for (i = [1 : n_slots_cor]) {
            if (i == n_slots_cor && mostrar_mascara_na_montagem) {
                color([0.12, 0.12, 0.14]) mascara_optica(i);
            } else if (mostrar_filtros_rgb) {
                color(cores_frame[(i - 1) % 3]) frame_filtro(i);
                if (mostrar_folhas_filtros)
                    color(cores_gel[(i - 1) % 3])
                        translate([0, slot_y_ini(i) + 1.4, paper_cz])
                            cube([paper_w - 2.0, 0.3, paper_h - 2.0], center = true);
            } else {
                color([0.18, 0.18, 0.20]) tampa_slot(i);
            }
        }

        if (mostrar_dimmer_mecanico) {
            dimmer_mecanico();
        } else if (mostrar_honeycomb_na_montagem) {
            color([0.10, 0.10, 0.11]) honeycomb_trilho();
        }

        color([0.15, 0.16, 0.18]) {
            translate([0, D_acess + hinge_y_tb, ce_hh - t_collar/2])
                rotate([aba_angulo_tb, 0, 0]) aba_modelo(aba_tb_w, aba_tb_len, alca_aba_h_tb, true, true);
            translate([0, D_acess + hinge_y_tb, -ce_hh + t_collar/2])
                mirror([0, 0, 1]) rotate([aba_angulo_tb, 0, 0]) aba_modelo(aba_tb_w, aba_tb_len, alca_aba_h_tb, true, true);
            translate([ce_hw, D_acess + hinge_y_lr, 0])
                rotate([0, 0, -aba_angulo_lr]) rotate([0, 90, 0]) aba_modelo(aba_lr_h, aba_lr_len, alca_aba_h_lr, false, true);
            translate([-ce_hw, D_acess + hinge_y_lr, 0])
                mirror([1, 0, 0]) rotate([0, 0, -aba_angulo_lr]) rotate([0, 90, 0]) aba_modelo(aba_lr_h, aba_lr_len, alca_aba_h_lr, false, true);
        }

        if (mostrar_fresnel_na_montagem) {
            rod_len = D_acess + fresnel_dist + 24.0;
            color([0.74, 0.77, 0.82])
                for (sx = [-1, 1], sz = [-1, 1])
                    translate([sx * fresnel_rod_xy, 4.0, sz * fresnel_rod_xy])
                        rotate([-90, 0, 0]) cylinder(h = rod_len, d = 8.0, $fn = 16);
            color([0.18, 0.20, 0.24])
                translate([0, D_acess + fresnel_dist, 0]) suporte_fresnel();
            color([0.65, 0.85, 1.0, 0.32])
                translate([0, D_acess + fresnel_dist + 1.5, 0])
                    cube([300.0, 2.0, 300.0], center = true);
        }
    }
}

// ============================================================================
// ISOLAMENTO DE PARTES PELOS BOTOES DO CUSTOMIZADOR (parte_01 .. parte_46)
// ============================================================================
module cena_partes_isoladas() {
    y_exp_frente = mostrar_acesso_aberto   ? 110.0 : 0.0;
    y_exp_tras   = mostrar_traseira_aberta ? -90.0 : 0.0;
    y_colar      = D_tras + D_cam + y_exp_frente;
    p            = orientar_para_impressao;

    // --- CARCACA TRASEIRA (01..04) ---
    if (parte_01_traseiro_sup_esq)
        if (p) rotate([90, 0, 0]) anel_traseiro_quad(true, -1, false, true);
        else   color([0.23, 0.24, 0.26]) translate([0, y_exp_tras, 0]) anel_traseiro_quad(true, -1, false, mostrar_fundo_traseiro);
    if (parte_02_traseiro_sup_dir)
        if (p) rotate([90, 0, 0]) anel_traseiro_quad(true, 1, false, true);
        else   color([0.23, 0.24, 0.26]) translate([0, y_exp_tras, 0]) anel_traseiro_quad(true, 1, false, mostrar_fundo_traseiro);
    if (parte_03_traseiro_inf_esq)
        if (p) rotate([90, 0, 0]) anel_traseiro_quad(false, -1, (lado_interruptor == -1), true);
        else   color([0.23, 0.24, 0.26]) translate([0, y_exp_tras, 0]) anel_traseiro_quad(false, -1, (lado_interruptor == -1), mostrar_fundo_traseiro);
    if (parte_04_traseiro_inf_dir)
        if (p) rotate([90, 0, 0]) anel_traseiro_quad(false, 1, (lado_interruptor == 1), true);
        else   color([0.23, 0.24, 0.26]) translate([0, y_exp_tras, 0]) anel_traseiro_quad(false, 1, (lado_interruptor == 1), mostrar_fundo_traseiro);

    // --- CARCACA CAMARA CENTRAL (05..08) ---
    if (parte_05_camara_sup_esq)
        if (p) rotate([90, 0, 0]) anel_camara_quad(true, -1);
        else   color([0.29, 0.30, 0.33]) translate([0, D_tras, 0]) anel_camara_quad(true, -1);
    if (parte_06_camara_sup_dir)
        if (p) rotate([90, 0, 0]) anel_camara_quad(true, 1);
        else   color([0.29, 0.30, 0.33]) translate([0, D_tras, 0]) anel_camara_quad(true, 1);
    if (parte_07_camara_inf_esq)
        if (p) rotate([90, 0, 0]) anel_camara_quad(false, -1);
        else   color([0.29, 0.30, 0.33]) translate([0, D_tras, 0]) anel_camara_quad(false, -1);
    if (parte_08_camara_inf_dir)
        if (p) rotate([90, 0, 0]) anel_camara_quad(false, 1);
        else   color([0.29, 0.30, 0.33]) translate([0, D_tras, 0]) anel_camara_quad(false, 1);

    // --- COLAR FRONTAL (09..12) ---
    if (parte_09_colar_sup_esq)
        if (p) translate([0, 0, lip_d]) rotate([90, 0, 0]) colar_quadrante(true, -1);
        else   color([0.17, 0.18, 0.20]) translate([0, y_colar, 0]) colar_quadrante(true, -1);
    if (parte_10_colar_sup_dir)
        if (p) translate([0, 0, lip_d]) rotate([90, 0, 0]) colar_quadrante(true, 1);
        else   color([0.17, 0.18, 0.20]) translate([0, y_colar, 0]) colar_quadrante(true, 1);
    if (parte_11_colar_inf_esq)
        if (p) translate([0, 0, lip_d]) rotate([90, 0, 0]) colar_quadrante(false, -1);
        else   color([0.17, 0.18, 0.20]) translate([0, y_colar, 0]) colar_quadrante(false, -1);
    if (parte_12_colar_inf_dir)
        if (p) translate([0, 0, lip_d]) rotate([90, 0, 0]) colar_quadrante(false, 1);
        else   color([0.17, 0.18, 0.20]) translate([0, y_colar, 0]) colar_quadrante(false, 1);

    // --- NUCLEO, EXAUSTAO, ELETRICA E TRIPE (13..18) ---
    if (parte_13_trelica_bocais_4x)
        if (p) translate([phw/2, phw/2, 0]) suporte_soquetes_quad();
        else   color([0.20, 0.55, 0.72]) translate([0, D_tras, 0]) rotate([-90, 0, 0]) suporte_soquetes_quad();
    if (parte_14_coifa_exaustao)
        if (p) coifa_exaustao(usa_fan_topo);
        else   color([0.22, 0.24, 0.27]) translate([0, D_tras + y_vent_top_cam, qh + t_wall]) coifa_exaustao(usa_fan_topo);
    if (parte_15_caixa_interruptor)
        if (p) translate([0, 0, sw_box_z/2]) caixa_interruptor_geom(lado_interruptor);
        else   color([0.18, 0.19, 0.21]) translate([lado_interruptor * (ext_w/2 + sw_box_x/2), sw_y + y_exp_tras, sw_z]) caixa_interruptor_geom(lado_interruptor);
    if (parte_16_ponte_cabo_u_5x)
        if (p) translate([0, 0, portal_len_y/2]) rotate([90, 0, 0]) portal_cabo_u();
        else   color([0.14, 0.72, 0.88]) scale([lado_interruptor, 1, 1]) {
            translate([ext_w/2, sw_y + y_exp_tras, -142.0]) rotate([0, 90, 0]) rotate([0, 0, 90]) portal_cabo_u();
            for (xp = [138.0, 80.0])
                translate([xp, sw_y + y_exp_tras, -ext_h/2]) rotate([180, 0, 0]) rotate([0, 0, 90]) portal_cabo_u();
            for (yp_cam = [32.0, 84.0])
                translate([x_wire_bot, D_tras + yp_cam, -ext_h/2]) rotate([0, 180, 0]) portal_cabo_u();
        }
    if (parte_17_gancho_cabo_2x)
        if (p) rotate([0, 90, 0]) gancho_cabo(1);
        else   color([0.92, 0.55, 0.12]) {
            translate([lado_enrolador * (ext_w/2), cleat_y1, cleat_z]) scale([lado_enrolador, 1, 1]) gancho_cabo(-1);
            translate([lado_enrolador * (ext_w/2), cleat_y2, cleat_z]) scale([lado_enrolador, 1, 1]) gancho_cabo( 1);
        }
    if (parte_18_bloco_tripe)
        if (p) bloco_tripe();
        else   color([0.85, 0.50, 0.15]) translate([0, y_cm, -qh - t_wall]) rotate([180, 0, 0]) bloco_tripe();

    // --- FRAMES DE FILTRO (20..23) E HONEYCOMB (24..27) ---
    if (parte_20_frame_inf_esq)
        if (p) rotate([90, 0, 0]) translate([0, -(slot_y_ini(indice_trilho) + 0.2), 0]) frame_filtro_quad(indice_trilho, -1, -1);
        else   color([0.85, 0.16, 0.16]) translate([0, y_colar, 0]) frame_filtro_quad(indice_trilho, -1, -1);
    if (parte_21_frame_inf_dir)
        if (p) rotate([90, 0, 0]) translate([0, -(slot_y_ini(indice_trilho) + 0.2), 0]) frame_filtro_quad(indice_trilho, 1, -1);
        else   color([0.85, 0.16, 0.16]) translate([0, y_colar, 0]) frame_filtro_quad(indice_trilho, 1, -1);
    if (parte_22_frame_sup_esq)
        if (p) rotate([90, 0, 0]) translate([0, -(slot_y_ini(indice_trilho) + 0.2), 0]) frame_filtro_quad(indice_trilho, -1, 1);
        else   color([0.85, 0.16, 0.16]) translate([0, y_colar, 0]) frame_filtro_quad(indice_trilho, -1, 1);
    if (parte_23_frame_sup_dir)
        if (p) rotate([90, 0, 0]) translate([0, -(slot_y_ini(indice_trilho) + 0.2), 0]) frame_filtro_quad(indice_trilho, 1, 1);
        else   color([0.85, 0.16, 0.16]) translate([0, y_colar, 0]) frame_filtro_quad(indice_trilho, 1, 1);

    if (parte_24_honeycomb_inf_esq)
        if (p) rotate([90, 0, 0]) translate([0, -(slot_y_ini(hc_idx) + 0.2), 0]) honeycomb_quad(-1, -1);
        else   color([0.10, 0.10, 0.11]) translate([0, y_colar, 0]) honeycomb_quad(-1, -1);
    if (parte_25_honeycomb_inf_dir)
        if (p) rotate([90, 0, 0]) translate([0, -(slot_y_ini(hc_idx) + 0.2), 0]) honeycomb_quad(1, -1);
        else   color([0.10, 0.10, 0.11]) translate([0, y_colar, 0]) honeycomb_quad(1, -1);
    if (parte_26_honeycomb_sup_esq)
        if (p) rotate([90, 0, 0]) translate([0, -(slot_y_ini(hc_idx) + 0.2), 0]) honeycomb_quad(-1, 1);
        else   color([0.10, 0.10, 0.11]) translate([0, y_colar, 0]) honeycomb_quad(-1, 1);
    if (parte_27_honeycomb_sup_dir)
        if (p) rotate([90, 0, 0]) translate([0, -(slot_y_ini(hc_idx) + 0.2), 0]) honeycomb_quad(1, 1);
        else   color([0.10, 0.10, 0.11]) translate([0, y_colar, 0]) honeycomb_quad(1, 1);

    // --- ABAS FRONTAIS EM METADES (28..31) ---
    if (parte_28_aba_tb_esq_2x)
        if (p) translate([0, 0, rosette_r_out]) aba_metade(aba_tb_w, aba_tb_len, alca_aba_h_tb, true, false);
        else   color([0.15, 0.16, 0.18]) translate([0, y_colar + D_acess + hinge_y_tb, ce_hh - t_collar/2])
                   rotate([aba_angulo_tb, 0, 0]) aba_metade(aba_tb_w, aba_tb_len, alca_aba_h_tb, true, false);
    if (parte_29_aba_tb_dir_2x)
        if (p) translate([0, 0, rosette_r_out]) aba_metade(aba_tb_w, aba_tb_len, alca_aba_h_tb, true, true);
        else   color([0.15, 0.16, 0.18]) translate([0, y_colar + D_acess + hinge_y_tb, ce_hh - t_collar/2])
                   rotate([aba_angulo_tb, 0, 0]) aba_metade(aba_tb_w, aba_tb_len, alca_aba_h_tb, true, true);
    if (parte_30_aba_lr_esq_2x)
        if (p) translate([0, 0, rosette_r_out]) aba_metade(aba_lr_h, aba_lr_len, alca_aba_h_lr, false, false);
        else   color([0.15, 0.16, 0.18]) translate([ce_hw, y_colar + D_acess + hinge_y_lr, 0])
                   rotate([0, 0, -aba_angulo_lr]) rotate([0, 90, 0]) aba_metade(aba_lr_h, aba_lr_len, alca_aba_h_lr, false, false);
    if (parte_31_aba_lr_dir_2x)
        if (p) translate([0, 0, rosette_r_out]) aba_metade(aba_lr_h, aba_lr_len, alca_aba_h_lr, false, true);
        else   color([0.15, 0.16, 0.18]) translate([ce_hw, y_colar + D_acess + hinge_y_lr, 0])
                   rotate([0, 0, -aba_angulo_lr]) rotate([0, 90, 0]) aba_metade(aba_lr_h, aba_lr_len, alca_aba_h_lr, false, true);

    // --- CALIBRACAO E OPCIONAIS (32..46) ---
    if (parte_32_cupom_calibracao)
        cupom();
    if (parte_33_tampa_slot_esq)
        if (p) rotate([90, 0, 0]) translate([0, -(slot_y_ini(indice_trilho) + 0.2), 0]) tampa_slot_metade(indice_trilho, false);
        else   color([0.18, 0.18, 0.20]) translate([0, y_colar, 0]) tampa_slot_metade(indice_trilho, false);
    if (parte_34_tampa_slot_dir)
        if (p) rotate([90, 0, 0]) translate([0, -(slot_y_ini(indice_trilho) + 0.2), 0]) tampa_slot_metade(indice_trilho, true);
        else   color([0.18, 0.18, 0.20]) translate([0, y_colar, 0]) tampa_slot_metade(indice_trilho, true);

    if (parte_35_mascara_inf_esq)
        if (p) rotate([90, 0, 0]) translate([0, -(slot_y_ini(indice_trilho) + 0.2), 0]) mascara_quad(indice_trilho, -1, -1);
        else   color([0.12, 0.12, 0.14]) translate([0, y_colar, 0]) mascara_quad(indice_trilho, -1, -1);
    if (parte_36_mascara_inf_dir)
        if (p) rotate([90, 0, 0]) translate([0, -(slot_y_ini(indice_trilho) + 0.2), 0]) mascara_quad(indice_trilho, 1, -1);
        else   color([0.12, 0.12, 0.14]) translate([0, y_colar, 0]) mascara_quad(indice_trilho, 1, -1);
    if (parte_37_mascara_sup_esq)
        if (p) rotate([90, 0, 0]) translate([0, -(slot_y_ini(indice_trilho) + 0.2), 0]) mascara_quad(indice_trilho, -1, 1);
        else   color([0.12, 0.12, 0.14]) translate([0, y_colar, 0]) mascara_quad(indice_trilho, -1, 1);
    if (parte_38_mascara_sup_dir)
        if (p) rotate([90, 0, 0]) translate([0, -(slot_y_ini(indice_trilho) + 0.2), 0]) mascara_quad(indice_trilho, 1, 1);
        else   color([0.12, 0.12, 0.14]) translate([0, y_colar, 0]) mascara_quad(indice_trilho, 1, 1);

    if (parte_39_dimmer_inf_esq)
        if (p) rotate([90, 0, 0]) translate([0, -(slot_y_ini(hc_idx) + 0.2), 0]) dimmer_frame_quad(-1, -1);
        else   color([0.15, 0.16, 0.18]) translate([0, y_colar, 0]) dimmer_frame_quad(-1, -1);
    if (parte_40_dimmer_inf_dir)
        if (p) rotate([90, 0, 0]) translate([0, -(slot_y_ini(hc_idx) + 0.2), 0]) dimmer_frame_quad(1, -1);
        else   color([0.15, 0.16, 0.18]) translate([0, y_colar, 0]) dimmer_frame_quad(1, -1);
    if (parte_41_dimmer_sup_esq)
        if (p) rotate([90, 0, 0]) translate([0, -(slot_y_ini(hc_idx) + 0.2), 0]) dimmer_frame_quad(-1, 1);
        else   color([0.15, 0.16, 0.18]) translate([0, y_colar, 0]) dimmer_frame_quad(-1, 1);
    if (parte_42_dimmer_sup_dir)
        if (p) rotate([90, 0, 0]) translate([0, -(slot_y_ini(hc_idx) + 0.2), 0]) dimmer_frame_quad(1, 1);
        else   color([0.15, 0.16, 0.18]) translate([0, y_colar, 0]) dimmer_frame_quad(1, 1);
    if (parte_43_dimmer_aleta_32x)
        if (p) translate([0, 0, 1.0]) rotate([90, 0, 0]) dimmer_aleta();
        else   color([0.28, 0.30, 0.34])
                   translate([5.1, y_colar + slot_y_ini(hc_idx) + 2.3, win_bot_z + 3.0 + 0.5 * dimmer_pitch_z])
                       rotate([-dimmer_angulo, 0, 0]) dimmer_aleta();
    if (parte_44_dimmer_barra_4x)
        if (p) translate([0, 0, 1.2]) rotate([-90, 0, 0]) dimmer_barra_meia();
        else   color([0.92, 0.55, 0.12])
                   translate([4.9, y_colar + slot_y_ini(hc_idx) + 2.3 + dimmer_r_crank * cos(dimmer_angulo),
                              win_bot_z + 3.0 + 0.5 * dimmer_pitch_z - dimmer_r_crank * sin(dimmer_angulo)])
                       dimmer_barra_meia();
    if (parte_45_fresnel_quad_4x)
        if (p) suporte_fresnel_quad();
        else   color([0.18, 0.20, 0.24]) translate([0, y_colar + D_acess + fresnel_dist, 0])
                   rotate([-90, 0, 0]) suporte_fresnel_quad();
    if (parte_46_grelha_passiva_2x)
        if (p) grelha_entrada_passiva();
        else   color([0.22, 0.58, 0.42]) translate([-in_x_off, D_tras + y_vent_top_cam, -qh - t_wall])
                   mirror([0, 0, 1]) grelha_entrada_passiva();
}

// ============================================================================
// DESPACHO DE MODO (MONTAGEM / ISOLAMENTO DE PARTES / EXPORTACAO DIRETA STL)
// ============================================================================
if (modo == "montagem") {
    if (alguma_parte_ativa) {
        if (corte_lateral && !orientar_para_impressao) {
            difference() {
                cena_partes_isoladas();
                translate([0, -150, -ext_h])
                    cube([ext_w + box_w, D_tot + box_w + 300, ext_h * 2 + box_w]);
            }
        } else {
            cena_partes_isoladas();
        }
    } else {
        difference() {
            cena_montagem();
            if (corte_lateral)
                translate([0, -150, -ext_h])
                    cube([ext_w + box_w, D_tot + box_w + 300, ext_h * 2 + box_w]);
        }
    }
}

// Nucleo eletrico, ventilacao e estrutura
if (modo == "portal_cabo_u")
    translate([0, 0, portal_len_y/2]) rotate([90, 0, 0]) portal_cabo_u();
if (modo == "suporte_soquetes_quad")
    translate([phw/2, phw/2, 0]) suporte_soquetes_quad();

if (modo == "anel_traseiro_sup_esq")
    rotate([90, 0, 0]) anel_traseiro_quad(true,  -1, false, true);
if (modo == "anel_traseiro_sup_dir")
    rotate([90, 0, 0]) anel_traseiro_quad(true,   1, false, true);
if (modo == "anel_traseiro_inf_esq")
    rotate([90, 0, 0]) anel_traseiro_quad(false, -1, (lado_interruptor == -1), true);
if (modo == "anel_traseiro_inf_dir")
    rotate([90, 0, 0]) anel_traseiro_quad(false,  1, (lado_interruptor ==  1), true);

if (modo == "anel_camara_sup_esq")
    rotate([90, 0, 0]) anel_camara_quad(true,  -1);
if (modo == "anel_camara_sup_dir")
    rotate([90, 0, 0]) anel_camara_quad(true,   1);
if (modo == "anel_camara_inf_esq")
    rotate([90, 0, 0]) anel_camara_quad(false, -1);
if (modo == "anel_camara_inf_dir")
    rotate([90, 0, 0]) anel_camara_quad(false,  1);

if (modo == "colar_inf_esq")
    translate([0, 0, lip_d]) rotate([90, 0, 0]) colar_quadrante(false, -1);
if (modo == "colar_inf_dir")
    translate([0, 0, lip_d]) rotate([90, 0, 0]) colar_quadrante(false,  1);
if (modo == "colar_sup_esq")
    translate([0, 0, lip_d]) rotate([90, 0, 0]) colar_quadrante(true,  -1);
if (modo == "colar_sup_dir")
    translate([0, 0, lip_d]) rotate([90, 0, 0]) colar_quadrante(true,   1);

if (modo == "coifa_exaustao")         coifa_exaustao(usa_fan_topo);
if (modo == "grelha_entrada_passiva") grelha_entrada_passiva();

// Frames de filtro 2.0 mm c/ flexures (inteiro + 4 quadrantes <= 220x220 mm)
if (modo == "frame_filtro")
    rotate([90, 0, 0]) translate([0, -(slot_y_ini(indice_trilho) + 0.2), 0]) frame_filtro(indice_trilho);
if (modo == "frame_filtro_inf_esq")
    rotate([90, 0, 0]) translate([0, -(slot_y_ini(indice_trilho) + 0.2), 0]) frame_filtro_quad(indice_trilho, -1, -1);
if (modo == "frame_filtro_inf_dir")
    rotate([90, 0, 0]) translate([0, -(slot_y_ini(indice_trilho) + 0.2), 0]) frame_filtro_quad(indice_trilho,  1, -1);
if (modo == "frame_filtro_sup_esq")
    rotate([90, 0, 0]) translate([0, -(slot_y_ini(indice_trilho) + 0.2), 0]) frame_filtro_quad(indice_trilho, -1,  1);
if (modo == "frame_filtro_sup_dir")
    rotate([90, 0, 0]) translate([0, -(slot_y_ini(indice_trilho) + 0.2), 0]) frame_filtro_quad(indice_trilho,  1,  1);

// Tampas de slot regua T (inteira + 2 metades)
if (modo == "tampa_slot")
    rotate([90, 0, 0]) translate([0, -(slot_y_ini(indice_trilho) + 0.2), 0]) tampa_slot(indice_trilho);
if (modo == "tampa_slot_esq")
    rotate([90, 0, 0]) translate([0, -(slot_y_ini(indice_trilho) + 0.2), 0]) tampa_slot_metade(indice_trilho, false);
if (modo == "tampa_slot_dir")
    rotate([90, 0, 0]) translate([0, -(slot_y_ini(indice_trilho) + 0.2), 0]) tampa_slot_metade(indice_trilho, true);

// Honeycomb 9 mm (inteiro + 4 quadrantes <= 220x220 mm)
if (modo == "honeycomb_trilho")
    rotate([90, 0, 0]) translate([0, -(slot_y_ini(hc_idx) + 0.2), 0]) honeycomb_trilho();
if (modo == "honeycomb_inf_esq")
    rotate([90, 0, 0]) translate([0, -(slot_y_ini(hc_idx) + 0.2), 0]) honeycomb_quad(-1, -1);
if (modo == "honeycomb_inf_dir")
    rotate([90, 0, 0]) translate([0, -(slot_y_ini(hc_idx) + 0.2), 0]) honeycomb_quad( 1, -1);
if (modo == "honeycomb_sup_esq")
    rotate([90, 0, 0]) translate([0, -(slot_y_ini(hc_idx) + 0.2), 0]) honeycomb_quad(-1,  1);
if (modo == "honeycomb_sup_dir")
    rotate([90, 0, 0]) translate([0, -(slot_y_ini(hc_idx) + 0.2), 0]) honeycomb_quad( 1,  1);

// U4: Mascaras opticas (inteira + 4 quadrantes <= 220x220 mm)
if (modo == "mascara_optica")
    rotate([90, 0, 0]) translate([0, -(slot_y_ini(indice_trilho) + 0.2), 0]) mascara_optica(indice_trilho);
if (modo == "mascara_inf_esq")
    rotate([90, 0, 0]) translate([0, -(slot_y_ini(indice_trilho) + 0.2), 0]) mascara_quad(indice_trilho, -1, -1);
if (modo == "mascara_inf_dir")
    rotate([90, 0, 0]) translate([0, -(slot_y_ini(indice_trilho) + 0.2), 0]) mascara_quad(indice_trilho,  1, -1);
if (modo == "mascara_sup_esq")
    rotate([90, 0, 0]) translate([0, -(slot_y_ini(indice_trilho) + 0.2), 0]) mascara_quad(indice_trilho, -1,  1);
if (modo == "mascara_sup_dir")
    rotate([90, 0, 0]) translate([0, -(slot_y_ini(indice_trilho) + 0.2), 0]) mascara_quad(indice_trilho,  1,  1);

// U9: Dimmer mecanico veneziana (montado + 4 quadrantes do frame + aleta + meia barra)
if (modo == "dimmer_mecanico")
    dimmer_mecanico();
if (modo == "dimmer_frame_inf_esq")
    rotate([90, 0, 0]) translate([0, -(slot_y_ini(hc_idx) + 0.2), 0]) dimmer_frame_quad(-1, -1);
if (modo == "dimmer_frame_inf_dir")
    rotate([90, 0, 0]) translate([0, -(slot_y_ini(hc_idx) + 0.2), 0]) dimmer_frame_quad( 1, -1);
if (modo == "dimmer_frame_sup_esq")
    rotate([90, 0, 0]) translate([0, -(slot_y_ini(hc_idx) + 0.2), 0]) dimmer_frame_quad(-1,  1);
if (modo == "dimmer_frame_sup_dir")
    rotate([90, 0, 0]) translate([0, -(slot_y_ini(hc_idx) + 0.2), 0]) dimmer_frame_quad( 1,  1);
if (modo == "dimmer_aleta")
    translate([0, 0, 1.0]) rotate([90, 0, 0]) dimmer_aleta();
if (modo == "dimmer_barra")
    translate([0, 0, 1.2]) rotate([-90, 0, 0]) dimmer_barra_meia();

// U10: Suporte de Lente de Fresnel 300x300 mm (montado + 1 quadrante -> imprimir 4x iguais!)
if (modo == "suporte_fresnel")
    rotate([90, 0, 0]) suporte_fresnel();
if (modo == "suporte_fresnel_quad")
    suporte_fresnel_quad();

// Abas trapezoidais leves (inteiras + metades <= 220x220 mm)
if (modo == "aba_lr")
    translate([0, 0, rosette_r_out]) aba_modelo(aba_lr_h, aba_lr_len, alca_aba_h_lr, false, false);
if (modo == "aba_lr_esq")
    translate([0, 0, rosette_r_out]) aba_metade(aba_lr_h, aba_lr_len, alca_aba_h_lr, false, false);
if (modo == "aba_lr_dir")
    translate([0, 0, rosette_r_out]) aba_metade(aba_lr_h, aba_lr_len, alca_aba_h_lr, false, true);
if (modo == "aba_tb")
    translate([0, 0, rosette_r_out]) aba_modelo(aba_tb_w, aba_tb_len, alca_aba_h_tb, true, false);
if (modo == "aba_tb_esq")
    translate([0, 0, rosette_r_out]) aba_metade(aba_tb_w, aba_tb_len, alca_aba_h_tb, true, false);
if (modo == "aba_tb_dir")
    translate([0, 0, rosette_r_out]) aba_metade(aba_tb_w, aba_tb_len, alca_aba_h_tb, true, true);

// Acessorio eletrico e calibracao
if (modo == "caixa_interruptor")
    translate([0, 0, sw_box_z/2]) caixa_interruptor_geom(lado_interruptor);
if (modo == "gancho_cabo")
    rotate([0, 90, 0]) gancho_cabo(1);
if (modo == "bloco_tripe")
    bloco_tripe();
if (modo == "cupom")
    cupom();