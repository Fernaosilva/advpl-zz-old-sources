#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaNNJ()
	/*
	---NÃO RETIRAR
	*Necessário a inserção desse DUMMY para a versão TDS 11.3, e também para a consulta de funções no RPO. 
	*/
Return NIL

/** {Protheus.doc} AjustaSX3
Função para compatibilizar o dicionario de campos da tabela

@param: 	Nil
@author: 	Agroindustria
@since: 	30/06/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSX3()
	Local cUsadoNao  := ""
	Local cReservNao := ""
	Local cUsadoChv  := ""
	Local cReservChv := ""
	Local cUsadoObr  := ""
	Local cReservObr := ""
	Local cUsadoOpc  := ""
	Local cReservOpc := ""
	Local cAlias     := ""
	Local cOrdem     := ""
	Local cCampo     := ""

	Locate for X3_CAMPO = "A1_FILIAL"
	cUsadoNao  := X3_USADO
	cReservNao := X3_RESERV
	Locate for X3_CAMPO = "A1_COD"
	cUsadoChv  := X3_USADO
	cReservChv := X3_RESERV
	Locate for X3_CAMPO = "A1_NOME"
	cUsadoObr  := X3_USADO
	cReservObr := X3_RESERV
	Locate for X3_CAMPO = "A1_BAIRRO"
	cUsadoOpc  := X3_USADO
	cReservOpc := X3_RESERV

	__SetX31Mode( .f. )

	/*==============================================================================*/
	/*Inicio da gravacao dos campos da tabela NNJ*/
	cAlias := "NNJ"
	cOrdem := "00"
	cCampo := "NNJ_PERPAD"
	dbGoTop()
	If dbSeek(cAlias)
		While .Not. Eof() .And. X3_ARQUIVO = cAlias
			If AllTrim(X3_CAMPO) == cCampo
				cOrdem := X3_ORDEM
				If RLock()
					dbDelete()
					dbUnLock()
				EndIf
			Else
				cOrdem := Soma1(cOrdem)
			EndIf
			dbSkip()
		EndDo
	EndIf
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := cCampo
	X3_TIPO    := "N"
	X3_TAMANHO := 5
	X3_DECIMAL := 2
	X3_PICTURE := "@E 99.99"
	X3_TITULO  := "% Padrao"
	X3_DESCRIC := "Percentual Padrao"
	X3_VALID   := "Positivo()"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	dbUnLock()
	/*------------------------------------------------------------------------------*/
	cCampo := "NNJ_MODAL"
	cOrdem := "00"
	dbGoTop()
	If dbSeek(cAlias)
		While .Not. Eof() .And. X3_ARQUIVO = cAlias
			If AllTrim(X3_CAMPO) == cCampo
				cOrdem := X3_ORDEM
				If RLock()
					dbDelete()
					dbUnLock()
				EndIf
			Else
				cOrdem := Soma1(cOrdem)
			EndIf
			dbSkip()
		EndDo
	EndIf
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NNJ_MODAL"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Modalidade"
	X3_DESCRIC := "Modalidade"
	X3_RELACAO := "'1'"
	X3_BROWSE  := "S"
	X3_VALID   := "Pertence('01')"
	X3_CBOX    := "0=Automatica;1=Manual"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	dbUnLock()
	/*------------------------------------------------------------------------------*/
	cCampo := "NNJ_MATRIZ"
	cOrdem := "00"
	dbGoTop()
	If dbSeek(cAlias)
		While .Not. Eof() .And. X3_ARQUIVO = cAlias
			If AllTrim(X3_CAMPO) == cCampo
				cOrdem := X3_ORDEM
				If RLock()
					dbDelete()
					dbUnLock()
				EndIf
			Else
				cOrdem := Soma1(cOrdem)
			EndIf
			dbSkip()
		EndDo
	EndIf
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NNJ_MATRIZ"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Matriz"
	X3_DESCRIC := "Matriz"
	X3_RELACAO := "'0'"
	X3_BROWSE  := "N"
	X3_VALID   := "Pertence('0123')"
	X3_CBOX    := "0=Nao;1=Linha;2=Coluna;3=Resultado"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	dbUnLock()
	/*------------------------------------------------------------------------------*/
	cCampo := "NNJ_OBRGT"
	cOrdem := "00"
	dbGoTop()
	If dbSeek(cAlias)
		While .Not. Eof() .And. X3_ARQUIVO = cAlias
			If AllTrim(X3_CAMPO) == cCampo
				cOrdem := X3_ORDEM
				If RLock()
					dbDelete()
					dbUnLock()
				EndIf
			Else
				cOrdem := Soma1(cOrdem)
			EndIf
			dbSkip()
		EndDo
	EndIf
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NNJ_OBRGT"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Obrigatório"
	X3_DESCRIC := "Desconto Obrigatório"
	X3_RELACAO := "'2'"
	X3_BROWSE  := "S"
	X3_VISUAL  := "A"
	X3_CONTEXT := "R"
	X3_CBOX    := "1=Sim;2=Não"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	dbUnLock()
	/*------------------------------------------------------------------------------*/
	cCampo := "NNJ_TIPRES"
	cOrdem := "00"
	dbGoTop()
	If dbSeek(cAlias)
		While .Not. Eof() .And. X3_ARQUIVO = cAlias
			If AllTrim(X3_CAMPO) == cCampo
				cOrdem := X3_ORDEM
				If RLock()
					dbDelete()
					dbUnLock()
				EndIf
			Else
				cOrdem := Soma1(cOrdem)
			EndIf
			dbSkip()
		EndDo
	EndIf
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NNJ_TIPRES"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Tipo Result."
	X3_DESCRIC := "Tipo do Resultado"
	X3_RELACAO := "'P'"
	X3_BROWSE  := "N"
	X3_VISUAL  := "A"
	X3_CONTEXT := "R"
	X3_CBOX    := "F=Faixa;P=Percentual"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	dbUnLock()
	/*------------------------------------------------------------------------------*/


	TcInternal( 25, 'CLOB' )
	X31UpdTable( cAlias )
	If __GetX31Error()
		Alert( __GetX31Trace() )
	EndIf
	TcInternal( 25, 'OFF' )
	/*==============================================================================*/
Return( Nil )