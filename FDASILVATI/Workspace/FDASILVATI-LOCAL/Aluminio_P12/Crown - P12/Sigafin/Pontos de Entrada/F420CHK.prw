#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³F420CHK   ³AUTOR: ³Marcos Cesar           ³DATA: ³ 21/02/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Ponto de entrada para bloquear o re-envio de border“ ao    ³±±
±±³          ³ banco.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Financeiro - Border“ a pagar - CROWN Embalagens            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³CHAMADO³ ALTERACAO OCORRIDA 	              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³01/04/16³346263 ³ PROJETO A021/14 - INTEGRACAO FINNET  ³±±
±±³               ³        ³       ³ Nao gera arquivo se o bordero estiver³±±
±±³               ³        ³       ³ bloqueado				  			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³27/04/16³346263 ³ PROJETO A021/14 - INTEGRACAO FINNET  ³±±
±±³               ³        ³       ³ Nao gera arquivo se o menor vencto   ³±±
±±³               ³        ³       ³ for menos que o parametrizado		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcos Vieira  ³23/05/16³346263 ³ PROJETO A021/14 - INTEGRACAO FINNET  ³±±
±±³               ³        ³       ³ Nao gerar arquivo se tipo de pgto 22 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Andre (MRC     ³25/11/16³357464 ³ PROJETO A021/14 - INTEGRACAO FINNET  ³±±
±±³               ³        ³       ³Retirada de validação e transferida   ³±±
±±³               ³        ³       ³p/ fonte FA420CRI                     ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

USER FUNCTION F420CHK()

Local _nRetBlq   := 1


//DESABILITADO TODO O CODIGO ABAIXO DEIXANDO SOMENTE O RETORNO "1" PARA NÃO APRESENTAR A MENSAGEM
//PADRAO DA GERAÇÃO DO ARQUIVO DO BORDERO. PRECISA ESTAR DESSA FORMA
//CHAMADO : 357464

/*//Declaracao da variaveis utilizadas no programa
Local _aAreaAtu  := GetArea()
Local _aAreaSEA  := SEA->(GetArea())
Local _aAreaSE2  := SE2->(GetArea())
Local _nRetBlq   := 1
Local _nOpcA     := 0
Local _nQtDiaVan := GetNewPar("CE_QDIAVAN",3) //Felipe - Chamado 346263 - 27/14/16 - Qtd dias para o vencimento
Local _dDtVenVan := Date() //Felipe - Chamado 346263 - 27/04/16 - Data inicial do vencto p/ titulos via van
Local cQuery	 := ""

//Felipe - 01/04/16 - Chamado 346263 - Nao gera arquivo se o bordero estiver bloqueado
If SEA->EA_A_APROV == "N"
	_nRetBlq := 3 //Abandona rotina
	MsgInfo( "O bordero " + SEA->EA_NUMBOR + " não foi aprovado e por isso o arquivo não será gerado. Efetuar liberação antes de gerar o arquivo!!!" , "Não Permitido" )
EndIf

//Marcos Vieira - 21/05/16 - Chamado 346263 - Nao gera arquivo se o tipo de pagamento for 22
If SEA->EA_TIPOPAG == "22"
	_nRetBlq := 3 //Abandona rotina
	MsgInfo( "O Tipo de pagamento do bordero " + SEA->EA_NUMBOR + " não permite geração de arquivo." , "Não Permitido" )
EndIf

If SE2->E2_NUMBOR >= MV_PAR01 .AND. SE2->E2_NUMBOR <= MV_PAR02 .AND. _nRetBlq <> 3
	dbSelectArea("SEA")
	If (dbSeek(xFilial("SEA")+SE2->E2_NUMBOR+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+SE2->E2_FORNECE+SE2->E2_LOJA))
		If SEA->EA_TRANSF == "S"
			_nRetBlq := 3   //Abandona rotina
			If nSeq = 1
				MSGSTOP("O BORDERÔ NÚMERO: "+SE2->E2_NUMBOR+" JÁ FOI ENVIADO AO BANCO, NÃO SERÁ POSSÍVEL UM NOVO ENVIO DO MESMO BORDERÔ.")
			EndIf
		EndIf
	EndIf
EndIf

//Felipe - 27/04/16 - Chamado 346263 - Nao permite gerar arquivo caso o menor vencimento seja inferior ao parametrizado
If SEA->EA_TIPOPAG == "21" .AND. _nRetBlq <> 3

	For _nI := 1 To _nQtDiaVan
		_dDtVenVan := _dDtVenVan + 1
		_dDtVenVan := DataValida(_dDtVenVan)
	Next _nI

	dbSelectArea("SE2")
	dbSetOrder(15)
	dbSeek( xFilial("SE2") + SEA->EA_NUMBOR )
	While SE2->(!Eof()) .AND. SE2->E2_FILIAL == xFilial("SE2") .AND. SE2->E2_NUMBOR == SEA->EA_NUMBOR
		If SE2->E2_VENCREA < _dDtVenVan
			MsgInfo( "O título " + Alltrim(SE2->E2_NUM) + " está com vencimento em " + DtoC(SE2->E2_VENCREA) + ", que é menor que o permitido e por isso o arquivo não será gerado!!!" , "Bordero: " + SEA->EA_NUMBOR )
			_nRetBlq := 3
			Exit
		EndIf
		SE2->(dbSkip())
	End

EndIf

//Retorna configuracao anterior
RestArea(_aAreaSE2)
RestArea(_aAreaSEA)
RestArea(_aAreaAtu)
*/

Return(_nRetBlq)