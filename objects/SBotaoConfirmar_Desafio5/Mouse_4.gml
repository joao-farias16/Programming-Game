if (instance_exists(SAreaResposta_Desafio5)) {
    
    // Se o jogador já acertou e clicar novamente,
    // avança para a tela de níveis
    if (SAreaResposta_Desafio5.estado_atual == ESTADO_FASE.ACERTO) {
        global.desafio5_concluido = true;
		global.niveis_completos++
		
		scr_salvar_jogo();
        
        with (OTransicao) {
            indo = true;
            proxima_sala = Desafio6;
        }
        
    } 
    // Se ainda está testando o código:
    else {
        
        // Verifica a resposta utilizando critérios de validação
		if (scr_validar_desafio(5, SAreaResposta_Desafio5.texto_digitado)) {
            
			tocar_resposta(true);
            SAreaResposta_Desafio5.estado_atual = ESTADO_FASE.ACERTO;
			
			scr_pontos_confirmar_acerto(SAreaResposta_Desafio5, "");
            
        } 
        else {
            
            // Resposta incorreta
			tocar_resposta(false);
            SAreaResposta_Desafio5.estado_atual = ESTADO_FASE.ERRO;
			
			scr_pontos_errar(SAreaResposta_Desafio5, 100);
			
			with (LampadaDesafio5)
			{
				contador_erros++;

				if (contador_erros >= 2 && nivel_dica < 1)
				{
					nivel_dica = 1;

					alpha_dica1 = 0;
					offset_dica1 = 10;
					
					scr_pontos_errar(SAreaResposta_Desafio5, 200);
				}

				else if (contador_erros >= 4 && nivel_dica < 2)
				{
					nivel_dica = 2;

					alpha_dica2 = 0;
					offset_dica2 = 10;
					
					scr_pontos_errar(SAreaResposta_Desafio5, 300);
				}

				else if (contador_erros >= 6 && nivel_dica < 3)
				{
					nivel_dica = 3;

					alpha_dica3 = 0;
					offset_dica3 = 10;
					
					scr_pontos_errar(SAreaResposta_Desafio5, 400);
				}
			}
            
            // Faz a imagem voltar para o estado neutro
            if (instance_exists(Neutro)) {
                Neutro.alarm[0] = 1 * game_get_speed(gamespeed_fps);
            }
            
            // Limpa a área de resposta após um tempo
            SAreaResposta_Desafio5.alarm[0] = 1 * game_get_speed(gamespeed_fps);
        } 
    } 
}