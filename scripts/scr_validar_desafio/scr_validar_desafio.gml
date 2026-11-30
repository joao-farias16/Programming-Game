/// scr_validar_desafio(_desafio, _codigo)

function scr_validar_desafio(_desafio, _codigo)
{
    var codigo = scr_normalizar_codigo(_codigo);

    switch (_desafio)
    {
        //--------------------------------------------------
        // DESAFIO 2 - Fibonacci
        //--------------------------------------------------
        case 2:

            // Deve existir um laço de repetição
			var tem_for = string_pos("for", codigo) > 0;

			// Deve repetir 10 vezes
			var tem_range = string_pos("range(10)", codigo) > 0;

			// Deve imprimir algum valor
			var tem_print = string_pos("print(", codigo) > 0;

			// Deve possuir pelo menos uma soma
			var tem_soma = string_pos("+", codigo) > 0;

			// Deve possuir várias atribuições
			var qtd_igual = 0;
			for (var pos = 1; pos <= string_length(codigo); pos++)
			{
				if (string_char_at(codigo, pos) == "=")
				{
					var ant = "";
					var prox = "";

					if (pos > 1)
						ant = string_char_at(codigo, pos - 1);

					if (pos < string_length(codigo))
						prox = string_char_at(codigo, pos + 1);

					if (ant != ">" &&
						ant != "<" &&
						ant != "!" &&
						prox != "=")
					{
						qtd_igual++;
					}
				}
			}

			// O algoritmo precisa de pelo menos 4 atribuições:
			// duas inicializações + duas atualizações
			var tem_atribuicoes = qtd_igual >= 4;

			return (
				tem_for &&
				tem_range &&
				tem_print &&
				tem_soma &&
				tem_atribuicoes
			);

        //--------------------------------------------------
        // DESAFIO 3
        //--------------------------------------------------
        case 3:
			var tem_lista =
				string_pos("[3,7,2,9,4]", codigo) > 0 ||
				string_pos("[3,7,2,9,4,]", codigo) > 0;

			var tem_for = string_pos("for", codigo) > 0;
			var tem_in = string_pos("in", codigo) > 0;
			var tem_if = string_pos("if", codigo) > 0;
			var tem_print = string_pos("print(", codigo) > 0;

			// Deve existir alguma comparação usando >
			var tem_comparacao = string_pos(">", codigo) > 0;

			// Deve existir mais de uma atribuição
			var qtd_igual = 0;

			for (var pos = 1; pos <= string_length(codigo); pos++)
			{
				if (string_char_at(codigo, pos) == "=")
				{
					var ant = "";
					var prox = "";

					if (pos > 1)
						ant = string_char_at(codigo, pos - 1);

					if (pos < string_length(codigo))
						prox = string_char_at(codigo, pos + 1);

					if (ant != ">" &&
						ant != "<" &&
						ant != "!" &&
						prox != "=")
					{
						qtd_igual++;
					}
				}
			}

			var tem_atribuicoes = qtd_igual >= 2;

			return (
				tem_lista &&
				tem_for &&
				tem_in &&
				tem_if &&
				tem_print &&
				tem_comparacao &&
				tem_atribuicoes
			);

        //--------------------------------------------------
		// DESAFIO 4 - Soma dos Pares
		//--------------------------------------------------
		
		case 4:

		    // Deve existir um laço de repetição
		    var tem_for = string_pos("for", codigo) > 0;

		    // Deve utilizar range
		    var tem_range = string_pos("range(", codigo) > 0;

		    // Deve possuir um if
		    var tem_if = string_pos("if", codigo) > 0;

		    // Deve verificar divisibilidade por 2
		    var tem_modulo = string_pos("%2", codigo) > 0;

		    // Deve verificar se o resto é igual a zero
		    var tem_igualdade = string_pos("==0", codigo) > 0;

		    // Não pode utilizar comparação de desigualdade
		    var tem_diferenca = string_pos("!=", codigo) > 0;

		    // Deve realizar uma soma
		    var tem_soma = string_pos("+", codigo) > 0;

		    // Deve imprimir o resultado
		    var tem_print = string_pos("print(", codigo) > 0;

		    // Deve possuir pelo menos duas atribuições
		    var qtd_igual = 0;

		    for (var pos = 1; pos <= string_length(codigo); pos++)
		    {
		        if (string_char_at(codigo, pos) == "=")
		        {
		            var ant = "";
		            var prox = "";

		            if (pos > 1)
		                ant = string_char_at(codigo, pos - 1);

		            if (pos < string_length(codigo))
		                prox = string_char_at(codigo, pos + 1);

		            if (ant != ">" &&
		                ant != "<" &&
		                ant != "!" &&
		                prox != "=")
		            {
		                qtd_igual++;
		            }
		        }
		    }

		    var tem_atribuicoes = qtd_igual >= 2;

		    return (
		        tem_for &&
		        tem_range &&
		        tem_if &&
		        tem_modulo &&
		        tem_igualdade &&
		        !tem_diferenca &&
		        tem_soma &&
		        tem_print &&
		        tem_atribuicoes
		    );


        //--------------------------------------------------
		// DESAFIO 7 - Vogais e Consoantes
		//--------------------------------------------------
		case 7:

			// Deve utilizar a palavra "python"
			var tem_palavra = string_pos("\"python\"", codigo) > 0 ||
							string_pos("'python'", codigo) > 0;

			// Deve possuir um laço for
			var tem_for = string_pos("for", codigo) > 0;

			// Deve possuir um if
			var tem_if = string_pos("if", codigo) > 0;

			// Deve verificar vogais
			var tem_vogais =
				string_pos("\"aeiou\"", codigo) > 0 ||
				string_pos("'aeiou'", codigo) > 0;

			// Deve incrementar contadores
			var tem_incremento =
				string_pos("+=", codigo) > 0 ||
				string_pos("=+1", codigo) > 0 ||
				string_pos("+1", codigo) > 0;

			// Deve imprimir os resultados
			var tem_print = string_pos("print(", codigo) > 0;

			// Deve possuir pelo menos três atribuições:
			// palavra + contador de vogais + contador de consoantes
			var qtd_igual = 0;

			for (var pos = 1; pos <= string_length(codigo); pos++)
			{
				if (string_char_at(codigo, pos) == "=")
				{
					var ant = "";
					var prox = "";

					if (pos > 1)
						ant = string_char_at(codigo, pos - 1);

					if (pos < string_length(codigo))
						prox = string_char_at(codigo, pos + 1);

					if (ant != ">" &&
						ant != "<" &&
						ant != "!" &&
						prox != "=")
					{
						qtd_igual++;
					}
				}
			}

			var tem_atribuicoes = qtd_igual >= 3;

			return (
				tem_palavra &&
				tem_for &&
				tem_if &&
				tem_vogais &&
				tem_incremento &&
				tem_print &&
				tem_atribuicoes
			);

        //--------------------------------------------------
		// DESAFIO 8 - Tabuada
		//--------------------------------------------------
		case 8:

			// Deve possuir um laço for
			var tem_for = string_pos("for", codigo) > 0;

			// Deve utilizar range
			var tem_range = string_pos("range(", codigo) > 0;

			// Deve utilizar o número 7
			var tem_sete = string_pos("7", codigo) > 0;

			// Deve realizar uma multiplicação
			var tem_multiplicacao = string_pos("*", codigo) > 0;

			// Deve imprimir o resultado
			var tem_print = string_pos("print(", codigo) > 0;

			return (
				tem_for &&
				tem_range &&
				tem_sete &&
				tem_multiplicacao &&
				tem_print
			);
			
		
		//--------------------------------------------------
		// DESAFIO 1 - Palíndromo
		//--------------------------------------------------
		
		case 1:

		    // Deve utilizar a palavra arara como texto
		    var tem_palavra =
		        string_pos("\"arara\"", codigo) > 0 ||
		        string_pos("'arara'", codigo) > 0;

		    // Deve utilizar o fatiamento para inverter a palavra
		    var tem_fatiamento =
		        string_pos("[::-1]", codigo) > 0;

		    // Deve comparar a palavra original com a invertida
		    var tem_comparacao =
		        string_pos("==", codigo) > 0;

		    var tem_if =
		        string_pos("if", codigo) > 0;

		    var tem_print =
		        string_pos("print(", codigo) > 0;

		    return (
		        tem_palavra &&
		        tem_fatiamento &&
		        tem_comparacao &&
		        tem_if &&
		        tem_print
		    );



		//--------------------------------------------------
		// DESAFIO 5 - Contagem Regressiva
		//--------------------------------------------------
		
		case 5:

		    var tem_while =
		        string_pos("while", codigo) > 0;

		    // Deve inicializar o contador em 10
		    var tem_inicio =
		        string_pos("=10", codigo) > 0;

		    // Deve possuir uma condição que permita contar até 1
		    var tem_condicao =
		        string_pos(">=1", codigo) > 0 ||
		        string_pos(">0", codigo) > 0;

		    // Deve decrementar o contador
		    var tem_decremento =
		        string_pos("-=1", codigo) > 0 ||
		        string_pos("-1", codigo) > 0;

		    // Deve possuir pelo menos dois prints
		    var qtd_print = 0;

		    for (var pos = 1; pos <= string_length(codigo) - 5; pos++)
		    {
		        if (string_copy(codigo, pos, 6) == "print(")
		        {
		            qtd_print++;
		        }
		    }

		    var tem_lancamento =
		        string_pos("lancamento", codigo) > 0 ||
		        string_pos("lançamento", codigo) > 0;

		    return (
		        tem_while &&
		        tem_inicio &&
		        tem_condicao &&
		        tem_decremento &&
		        qtd_print >= 2 &&
		        tem_lancamento
		    );



		//--------------------------------------------------
		// DESAFIO 6 - Classificador de Notas
		//--------------------------------------------------
		
		
		case 6:

		    // Deve utilizar a nota 7.5
		    var tem_nota =
		        string_pos("=7.5", codigo) > 0;

		    // Deve possuir if, dois elif e else
		    var tem_if =
		        string_pos("if", codigo) > 0;

		    var tem_else =
		        string_pos("else:", codigo) > 0;

		    var qtd_elif = 0;

		    for (var pos = 1; pos <= string_length(codigo) - 3; pos++)
		    {
		        if (string_copy(codigo, pos, 4) == "elif")
		        {
		            qtd_elif++;
		        }
		    }

		    // Localiza as condições
		    var pos_a = string_pos(">=9:", codigo);
		    var pos_b = string_pos(">=7:", codigo);
		    var pos_c = string_pos(">=5:", codigo);
		    var pos_else = string_pos("else:", codigo);

		    // Localiza as classificações atribuídas
		    var pos_class_a = string_pos("=\"a\"", codigo);
		    var pos_class_b = string_pos("=\"b\"", codigo);
		    var pos_class_c = string_pos("=\"c\"", codigo);
		    var pos_class_d = string_pos("=\"d\"", codigo);

		    // Aceita aspas simples também
		    if (pos_class_a == 0)
		        pos_class_a = string_pos("='a'", codigo);

		    if (pos_class_b == 0)
		        pos_class_b = string_pos("='b'", codigo);

		    if (pos_class_c == 0)
		        pos_class_c = string_pos("='c'", codigo);

		    if (pos_class_d == 0)
		        pos_class_d = string_pos("='d'", codigo);

		    // Verifica se cada classificação corresponde
		    // à sua respectiva condição
		    var classificacao_correta =
		        pos_a > 0 &&
		        pos_b > pos_a &&
		        pos_c > pos_b &&
		        pos_else > pos_c &&

		        pos_class_a > pos_a &&
		        pos_class_a < pos_b &&

		        pos_class_b > pos_b &&
		        pos_class_b < pos_c &&

		        pos_class_c > pos_c &&
		        pos_class_c < pos_else &&

		        pos_class_d > pos_else;

		    var tem_print =
		        string_pos("print(", codigo) > 0;

		    return (
		        tem_nota &&
		        tem_if &&
		        tem_else &&
		        qtd_elif >= 2 &&
		        classificacao_correta &&
		        tem_print
		    );



    }

    return false;
}