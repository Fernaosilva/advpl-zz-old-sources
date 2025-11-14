#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"

// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : MTA103OK
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 09/11/16 | Andre (MRC)       | PE utilizado para bloquear inclusao da NF  | 358797
//          |                   | qdo for devolução e o campo D1_XARMC       |
//          |                   | não estiver preenchido                     |
// ---------+-------------------+--------------------------------------------+---------------
// 31/05/17 | Andre (MRC)       | Ajustado pesquisa para retornar quais notas| 364345
//          |                   | de cliente foram digitadas                 |
// ---------+-------------------+--------------------------------------------+---------------
// 02/08/17 | Amanda (MRC)      | Bloqueia confirmação do documento enquanto | 365017
//          |                   | a data da emissão for diferente da database|
//          |                   |  do sistema                                |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function MTA103OK()

	LOCAL aArea		:= GetArea()
	LOCAL nCont		:= 1
	LOCAL lRet		:= .T.
	LOCAL cGrupo	:= ""
	LOCAL colD1ARMC	:= AScan( aHeader, { |x| AllTrim( x[2] ) == "D1_XARMC"} )
	LOCAL colD1PROD	:= AScan( aHeader, { |x| AllTrim( x[2] ) == "D1_COD"} )
	LOCAL colD1ITEM	:= AScan( aHeader, { |x| AllTrim( x[2] ) == "D1_ITEM"} )
	LOCAL colD1NFOR	:= AScan( aHeader, { |x| AllTrim( x[2] ) == "D1_NFORI"} )
	LOCAL colD1SNFO	:= AScan( aHeader, { |x| AllTrim( x[2] ) == "D1_SERIORI"} )
	LOCAL cQuery	:= ""

	//VERIFICA SE NOTA DE ENTRADA É DE DEVOLUCAO
	If INCLUI .AND. cTipo == "D" .AND. Alltrim( FunName() ) == "MATA103" .AND. cFormul = "N"
		FOR nCont := 1 TO LEN( aCols )
			cGrupo := GetAdvFVal("SB1", "B1_GRUPO", xFilial("SB1") + aCols[ nCont ][ colD1PROD ], 1, "" )
			dbSelectArea("SBM")
			dbSetOrder( 1 )
			If dbSeek( xFilial("SBM") + cGrupo )
				If SBM->BM_A_TIPO $ "L|T"
					If Empty( aCols[ nCont ][ colD1ARMC ] )
						MsgInfo("Nr. ARMC não preenchido para NFe de Devolução na linha: " + aCols[ nCont ][ colD1ITEM ], "Aviso - MTA103OK")
						lRet := .F.
					Else
						dbSelectArea("ZA4")
						dbSetOrder( 1 )
						If dbSeek( xFilial("ZA4") + aCols[ nCont ][ colD1ARMC ] )
							dbSelectArea("ZB8")
							dbSetOrder( 2 )
							If dbSeek( xFilial("ZB8") + aCols[ nCont ][ colD1ARMC ] + cNFISCAL )
								If ZB8->ZB8_OK = "1"
									MsgInfo("NT. Fiscal já informada no Processo de Devolução - ARMC ", "Aviso - MTA103OK")
									lRet := .F.
								Else
									If ZB8->ZB8_NFCLIE != cNFISCAL .AND. ZA4->ZA4_CODCLI != cA100FOR .AND. ZA4->ZA4_LOJCLI != cLOJA
										MsgInfo("NT. Fiscal diferente da informada no Processo de Devolução - ARMC " + CRLF + CRLF + "NF Digitada " + cNFISCAL + CRLF + CRLF + "NF Cliente ARMC " + ZB8->ZB8_NFCLIE, "Aviso - MTA103OK")
										lRet := .F.
									Endif
								Endif
							Else
								MsgInfo("Processo de Devolução Incompleto " + CRLF + CRLF + "Faltando Digitação da Nt Fiscal Cliente", "Aviso - MTA103OK")
								lRet := .F.
							Endif
						Endif
					Endif
				Endif
			Endif
		Next
	Endif

	//Amanda (MRC) - Chamado : 365017
	//Descri: Bloqueia confirmação do documento enquanto a data da emissão for diferente da database do sistema
	If INCLUI .AND. Alltrim( FunName() ) == "MATA103" .AND. cFormul = "S" .AND. DDEMISSAO != dDatabase

		MsgInfo("Não é permitido digitação de Nota Fiscal Formulário Próprio com data de emissão diferente da data do sistema", "Aviso - MTA103OK")
		lRet := .F.

	Endif

	RestArea( aArea )

Return( lRet )