#Include "PROTHEUS.CH"
#Include "TOPCONN.CH"
#include "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALUEIC03 ³ AUTOR ³ Felipe Geraldo(MRC)   ³ DATA ³ 06/01/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Funcao que verifica e cria automaticamente registros no SA5³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ SIGAEIC - Alumínio - Chamado pelo Ponto Entrada EICPPO02   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Importacao - PROJETO A019/11 - Chamado 235386              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges   ³13/11/14³ Chamado 299057. Retirar as mensagens de aviso³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUEIC03()

Local _aAreaAnt := GetArea()
Local _aAreaWRK := WORK->(GetArea())
Local _aAreaSA5 := SA5->(GetArea())
Local _aAreaSA2 := SA2->(GetArea())
Local _aAreaSB1 := SB1->(GetArea())

Private _oWndFabr
Private _cCodFabr := SPACE(06)
Private _cLojFabr := SPACE(02)
Private _cCodForn := Iif(ALTERA,SA2->A2_COD,M->W2_FORN)  
Private _cLojForn := Iif(ALTERA,SA2->A2_LOJA,"")

If Select("WORK") > 0

	dbSelectArea("WORK")
	dbGoTop()
	If WORK->(!Eof())
		While WORK->(!Eof())
	
			dbSelectArea("SA5")
			dbSetOrder(2)
			/*If dbSeek( xFilial("SA5") + WORK->WKCOD_I + _cCodForn + _cLojForn)
				Aviso( "Aviso" , "Registro já cadastrado na tabela de Produto (" + Alltrim(WORK->WKCOD_I) + ") x Fornecedor (" + _cCodForn + ") !" , {"Ok"} )
			Else*/  // Alex Borges 13/11/2014 - Chamado 299057
			If !dbSeek( xFilial("SA5") + WORK->WKCOD_I + _cCodForn + _cLojForn)
				@ 150,010 to 250,300 DIALOG _oWndFabr TITLE "Produto: " + Alltrim(WORK->WKCOD_I)
				@ 005,010 SAY "Código do Fabricante:"
				@ 005,080 GET _cCodFabr F3 "SA2" Valid ValidSA2("C")
				@ 016,010 SAY "Loja:"
				@ 016,080 GET _cLojFabr Valid ValidSA2("L")
				@ 032,070 BMPBUTTON TYPE 1 ACTION GravaSA5()
				@ 032,100 BMPBUTTON TYPE 2 ACTION Close(_oWndFabr)
				ACTIVATE DIALOG _oWndFabr CENTERED
			EndIf

			WORK->(dbSkip())
		End
    Else
		Aviso( "Aviso" , "Não há itens para cadastramento em Produtos X Fornecedores !" , {"Ok"} )    
    EndIf
Else
	Aviso( "Aviso" , "Não há itens para cadastramento em Produtos X Fornecedores !" , {"Ok"} )
Endif

RestArea(_aAreaSA5)
RestArea(_aAreaSA2)
RestArea(_aAreaSB1)
RestArea(_aAreaWRK)
RestArea(_aAreaAnt)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ValidSA2 ³ Autor ³ Felipe Geraldo        ³ Data ³ 06.01.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida digitacao do fabricante							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ValidSA2(_cTipo)

Local _lRet := .T.

dbSelectArea("SA2")
dbSetOrder(1)

If _cTipo == "C"
	
	If Empty(_cCodFabr)
		Aviso( "Aviso" , "Informe o Código do Fabricante !" , {"Ok"} )
		_lRet := .F.
	Else
		If !dbSeek( xFilial("SA2") + _cCodFabr )
			Aviso( "Aviso" , "Informe um Código de Fabricante já cadastrado ou pressione F3 para consultar!" , {"Ok"} )
			_lRet := .F.
		EndIf
	EndIf
	
Else //_cTipo == "L"

	If Empty(_cLojFabr)
		Aviso( "Aviso" , "Informe a Loja do Fabricante !" , {"Ok"} )
		_lRet := .F.
	Else
		If !dbSeek( xFilial("SA2") + _cCodFabr + _cLojFabr )
			Aviso( "Aviso" , "Informe uma Loja de Fabricante já cadastrada !" , {"Ok"} )
			_lRet := .F.		
		EndIf
	EndIf

EndIf

Return _lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ GravaSA5 ³ Autor ³ Felipe Geraldo        ³ Data ³ 06.01.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava SA5												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GravaSA5()

dbSelectArea("SB1")
dbSetOrder(1)
dbSeek( xFilial("SB1") + WORK->WKCOD_I )

dbSelectArea("SA2")
dbSetOrder(1)
dbSeek( xFilial("SA2") + _cCodForn + _cLojForn )

If Reclock("SA5",.T.)
	SA5->A5_FILIAL  := xFilial("SA5")
	SA5->A5_FORNECE := SA2->A2_COD
	SA5->A5_LOJA    := SA2->A2_LOJA
	SA5->A5_NOMEFOR := SA2->A2_NOME
	SA5->A5_PRODUTO := SB1->B1_COD
	SA5->A5_NOMPROD := SB1->B1_DESC
	SA5->A5_FABR    := _cCodFabr
	SA5->A5_FALOJA  := _cLojFabr
	SA5->(msUnlock())
	//Aviso( "Aviso" , "O Produto " + Alltrim(WORK->WKCOD_I) + " foi cadastrado com sucesso para o Fabricante " + _cCodFabr + " !" , {"Ok"} ) // Alex Borges 13/11/2014 - Chamado 299057
EndIf

Close(_oWndFabr)

Return