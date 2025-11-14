#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ MA035VLD ³AUTOR: ³ Felipe Geraldo (MRC)  ³DATA: ³ 08/12/11    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Ponto de entrada para validar se foi informada a quantidade   ³±±
±±³          ³ de latas por camada quando o grupo for referente a latas      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque - Cadastro de Grupos de Produtos - Chamado: 233411    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR     ³  DATA  ³ ALTERACAO OCORRIDA 				             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo    ³23/07/14³PROJETO A018/13 - CHAMADO 268694:             ³±±
±±³                  ³        ³Valida se a inclusao do grupo de PA esta sendo³±±
±±³                  ³        ³ realizada pela filial CEMA Manaus			 ³±±
±±³                  ³        ³Valida se foi informada a qtd total da carga  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³William Rodrigues ³05/12/17³370032 -  Incluido obrigatoriedade            ³±±
±±³                  ³        ³para preencher o campo M3 Camada, quando      ³±±
±±³                  ³        ³grupo for para Produto Acabado e tipo Lata    ³±±
±±³                  ³        ³conforme solicitado chamado 370032 			 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MA035VLD()

	Local _lRet := .T.

	If M->BM_A_TIPO == "L" .AND. M->BM_A_QTDCA <= 0

		_lRet := .F.
		Aviso("Atenção !","Informe a Quantidade de Latas por Camada !",{"Ok"})

	ElseIf Alltrim(M->BM_TIPGRU) == "PA" .AND.  M->BM_A_QTCAR <= 0 //Felipe - 23/07/2014 - Valida se foi informada a qtd da carga

		_lRet := .F.
		Aviso("Atenção !","Informe a Quantidade Total de uma Carga !",{"Ok"})

	// #370032.bn - William Rodrigues
	// Nao permite gravacao do grupo quando grupo for de produto acabado do tipo LATA e o campo M3 Camada estiver ZERADO
	ElseIf Alltrim(M->BM_TIPGRU) == "PA" .AND.   M->BM_A_TIPO == "L" .AND. M->BM_A_M3CAM = 0

		_lRet := .F.
		ApMsgInfo("Todo 'GRUPO' de produto acabado do tipo 'LATA' obrigatoriamente deverá conter " + CRLF ;
		+ "a informação de metragem cúbica, pois esta informação será usada por rotinas " + CRLF ;
		+ "automaticas de processos junto ao módulo do SIGAEIC",;
		+ "Campo 'M3 Camada' não foi preenchido - MA035VLD",{"Ok"})

	// #370032.en
	Else

		//Felipe - 23/07/2014 - Valida se a inclusao do grupo de PA esta sendo realizada pela filial CEMA Manaus
		If Alltrim(M->BM_TIPGRU) == "PA" .AND. SM0->M0_CODIGO + SM0->M0_CODFIL  <> "0101"
			_lRet := .F.
			Aviso("Atenção !","Para manutenção dos grupos de produtos tipo PA, acesse essa rotina através da filial CEMA Manaus!!!",{"Ok"})
		EndIf

	EndIf

Return _lRet