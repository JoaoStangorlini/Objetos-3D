// === PARÂMETROS PRINCIPAIS (mm) ===
arquivo_svg       = "desenho.svg";
largura_mm        = 100;    // Largura final da moldura (altura ajusta proporcionalmente)
espessura_desenho = 3.0;    // Altura (Z) do contorno
engrossar_linhas  = 0.0;    // Ex: 0.2 ou 0.3 se alguma linha ficar fina demais no fatiador

// === BASE OPCIONAL (útil para segurar detalhes soltos ou troca de cor por camada) ===
usar_base         = false;  // true = adiciona fundo fechado no formato exato da moldura
espessura_base    = 0.8;    // Altura (Z) da base (ex: 4 camadas de 0.2 mm)

// === CONFIGURAÇÕES INTERNAS ===
$fn = 64;
eps = 0.01;

module desenho_2d() {
    if (engrossar_linhas != 0) {
        offset(r = engrossar_linhas)
            resize([largura_mm, 0], auto = true)
                import(arquivo_svg, center = true, dpi = 96);
    } else {
        resize([largura_mm, 0], auto = true)
            import(arquivo_svg, center = true, dpi = 96);
    }
}

// === GERAÇÃO DO MODELO 3D ===
if (usar_base) {
    union() {
        // Base sólida acompanhando exatamente o contorno externo da moldura
        linear_extrude(height = espessura_base, convexity = 10)
            hull()
                desenho_2d();

        // Contorno em relevo sobre a base
        translate([0, 0, espessura_base - eps])
            linear_extrude(height = espessura_desenho + eps, convexity = 10)
                desenho_2d();
    }
} else {
    // Modelo totalmente vazado (apenas as linhas e a moldura)
    linear_extrude(height = espessura_desenho, convexity = 10)
        desenho_2d();
}