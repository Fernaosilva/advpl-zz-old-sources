#include "Protheus.ch"
#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MT100AGR ³ Autor ³ Felipe Geraldo           ³ Data ³ 26.10.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ponto de entrada para atualizar SDB gerado no SF1100I    	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGACOM                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  ANALISTA  ³  DATA  ³Chamado³          MOTIVO DA ALTERACAO               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Felipe     ³12/09/06³       ³ Utiliza indice via NickName no SDB         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³J.Francisco ³04/05/10³       ³ Alteracao para tratar nota de credito NCC  ³±±
±±³            ³        ³       ³ gerando divergencia no arquivo SZD         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Michele     ³29/06/11³214687 ³ Alteração na gravação da database no campo ³±±
±±³            ³        ³       ³ ZD_DATA para O ZD_DTVENC                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Fernando    ³07/11/12³256491 ³ Substit. da funcao CUSUARIO por CUSERNAME  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Cristiane   ³15/02/13³260059 ³ Alterei a variavel n para _nCRWCont        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Cristiane   ³17/09/13³279979 |Gravar grp de aprovador no campo ZD_A_GAPR  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Andre (MRC) ³09/11/16³       ³ Chamado: 358797 - Substituido parametro    ³±±
±±³            ³        ³       ³ CE_CTRDNCC para CE_GERNCC devido ao projeto³±±
±±³            ³        ³       ³ exigir que o Titulo já entre liberado      ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
USER Function MT100AGR()

	LOCAL _aArea  := GetArea()

	IF INCLUI

		For _nCRWCont := 1 TO LEN( aCols )

			//Alterado por Jose Francisco  - 04/05/2010
			If SF1->F1_TIPO == "D" .AND. SF1->F1_FORMUL <> 'S' .AND. !EMPTY(SF1->F1_DUPL) .AND. _nCRWCont == 1

				//Andre (MRC) 09/11/16
				//	Chamado..: 358797
				//	Descric..: Substituído parâmetro CE_CTRDNCC por CE_GERNCC. Dessa forma não interfere nas demais validações que utilizam o parâmetro CE_CTRDNCC
				//             DE  : If GetNewPar("CE_GERNCC", "N" ) == "S"
				//             PARA: If GetMV("CE_GERNCC")
				If GetMV("CE_GERNCC")

					If SE1->E1_TIPO $ "NCC"
						If RecLock("SZD", .T.)
							SZD->ZD_FILIAL		:= xFilial("SZD")
							SZD->ZD_NUM			:= SE1->E1_NUM
							SZD->ZD_SERIE		:= SE1->E1_PREFIXO
							SZD->ZD_FORNECE		:= SE1->E1_CLIENTE
							SZD->ZD_LOJA		:= SE1->E1_LOJA
							SZD->ZD_PARCELA		:= SE1->E1_PARCELA
							SZD->ZD_TIPO		:= SE1->E1_TIPO
							SZD->ZD_NREDUZ		:= SE1->E1_NOMCLI
							SZD->ZD_DIVERG		:= "6"
							SZD->ZD_VALOR		:= SE1->E1_VALOR

							//SZD->ZD_SOLICIT		:= SubStr(CUSUARIO,7,10)
							SZD->ZD_SOLICIT		:= AllTrim( Substr( cUserName, 01, 10 ) )					//Fernando Avelar - CH 256491 - 07/11/12

							SZD->ZD_DATA		:= dDataBase												//Manter...
							SZD->ZD_DTVENC		:= dDataBase												//MICHELE - 29/06/2011

							//SZD->ZD_USUAR		:= SubStr(CUSUARIO,7,10)
							SZD->ZD_USUAR		:= AllTrim( Substr( cUserName, 01, 10 ) )					//Fernando Avelar - CH 256491 - 07/11/12

							_nPosNFo			:= aScan( aHeader, { |x| AllTrim( Upper( x[2] ) ) == "D1_NFORI" } )

							_cNForig			:= aCols[ _nCRWCont, _nPosNFo]								// Cristiane 15/02/13

							_nPosSRo			:= aScan( aHeader, { |x| AllTrim( Upper( x[2] ) ) == "D1_SERIORI" } )

							_cSrorig			:= aCols[ _nCRWCont,_nPosSRo]								// Cristiane 15/02/13

							SZD->ZD_SOLUCAO		:= "Devolução Efetuada CF.Nota Fiscal : " + _cNForig + "-" + _cSrorig

							SZD->ZD_A_GAPR		:= "000001"													// Cristiane 17/09/2013
							MsUnlock()
						Endif

						If RecLock("SE1", .F.)
							SE1->E1_A_DIVER	:= "S"
							MsUnlock()
						Endif

						ALERT("Foi gerada uma divergencia.")

					Endif
				Endif
			Endif

			_nPosTES	:= aScan( aHeader, { |x| AllTrim( Upper( x[2] ) ) == "D1_TES" } )

			_nTesNFE	:= aCols[ _nCRWCont, _nPosTES]														// Cristiane 15/02/13

			_nPosPro	:= aScan( aHeader, { |x| AllTrim( Upper( x[2] ) ) == "D1_COD" } )

			_nProNFE	:= aCols[ _nCRWCont, _nPosPro]														// Cristiane 15/02/13


			dbSelectArea("SF4")
			dbSetOrder(1)
			dbSeek( xFilial() + _nTesNFE )
			If SF4->F4_NFRET = "S"

				dbSelectArea("SB1")
				dbSetOrder(1)
				dbSeek( xFilial() + _nProNFE )
				If SB1->B1_LOCALIZ = "S"

					dbSelectArea("SDB")

					//Alterado por Felipe - 12/11/2006 - Usa NickName
					dbOrderNickName("SDB_AMZ")

					_cDoc   := SDB->DB_DOC
					_cSerNF := SDB->DB_SERIE
					_cForNF := SDB->DB_CLIFOR
					_cLojNF := SDB->DB_LOJA
					_cProNF := SDB->DB_PRODUTO
					_cHorNF := SDB->DB_HRINI
					_cDatNF := SDB->DB_DATA
					_cOrigX := SDB->DB_X_ORI
					dbSkip()

					If _cDoc = SDB->DB_DOC .AND. Empty( SDB->DB_X_ORI )
						RecLock("SDB",.F.)
						SDB->DB_SERIE  := _cSerNF
						SDB->DB_CLIFOR := _cForNF
						SDB->DB_LOJA   := _cLojNF
						SDB->DB_X_ORI  := _cOrigX
						MsUnlock()
						dbSkip( -3 )
					Endif

				Endif
			Endif
		Next
	Endif

	RestArea( _aArea )

RETURN