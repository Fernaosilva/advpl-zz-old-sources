#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaDXW()
/*
---NÃO RETIRAR
*Necessário a inserção desse DUMMY para a versão TDS 11.3, e também para a consulta de funções no RPO. 
*/
Return NIL
/** {Protheus.doc} AjustaSIX
Função para compatibilizar o dicionario de indices da tabela

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSIX()
	Local cAlias := ""
	Local cOrdem := ""

	/*==============================================================================*/
	cAlias := "DXW"
	cOrdem := "0"
	dbGoTop()
	If dbSeek(cAlias)
		While .Not. Eof() .And. INDICE = cAlias
			If RLock()
				dbDelete()
				dbUnLock()
			EndIf
			dbSkip()
		EndDo
	EndIf
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		INDICE    := cAlias
		ORDEM     := cOrdem
		CHAVE     := "DXW_FILIAL+DXW_CODFIX+DXW_ITEM"
		DESCRICAO := "Codigo+Item"
		PROPRI    := "S"
		SHOWPESQ  := "S"
	dbUnLock()
	/*==============================================================================*/
Return( Nil )


/** {Protheus.doc} AjustaSX2
Função para compatibilizar o dicionario de tabelas

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSX2()
	Local cAlias  := ""
	Local cTabela := ""

	/*==============================================================================*/
	cAlias  := "DXW"
	cTabela := cAlias + cGrupo + "0"
	dbGoTop()
	If dbSeek(cAlias)
		If RLock()
			dbDelete()
			dbUnLock()
		EndIf
	EndIf
	dbAppend()
		X2_CHAVE   := cAlias
		X2_ARQUIVO := cTabela
		X2_NOME    := "Fixação x Documento Fiscal"
		X2_MODO    := "E"
		X2_MODOUN  := "E"
		X2_MODOEMP := "E"
		X2_UNICO   := "DXW_FILIAL+DXW_CODFIX+DXW_ITEM+DXW_CODROM+DXW_ITEROM"
	dbUnLock()
	If lApagarMV
		TCDelFile(cTabela)
	EndIf
	/*==============================================================================*/
Return( Nil )


/** {Protheus.doc} AjustaSX3
Função para compatibilizar o dicionario de campos da tabela

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSX3()
	Local cUsadoNao  := ""
	Local cReservNao := ""
	Local cUsadoKey  := ""
	Local cReservKey := ""
	Local cUsadoObr  := ""
	Local cReservObr := ""
	Local cUsadoOpc  := ""
	Local cReservOpc := ""
	Local cAlias     := ""
	Local cOrdem     := ""

	Locate for X3_CAMPO = "A1_FILIAL"
		cUsadoNao  := X3_USADO
		cReservNao := X3_RESERV
	Locate for X3_CAMPO = "A1_COD"
		cUsadoKey  := X3_USADO
		cReservKey := X3_RESERV
	Locate for X3_CAMPO = "A1_NOME"
		cUsadoObr  := X3_USADO
		cReservObr := X3_RESERV
	Locate for X3_CAMPO = "A1_DDD"
		cUsadoOpc  := X3_USADO
		cReservOpc := X3_RESERV

	__SetX31Mode( .f. )

	/*==============================================================================*/
	cAlias := "DXW"
	cOrdem := "00"
	dbGoTop()
	If dbSeek(cAlias)
		While .Not. Eof() .And. X3_ARQUIVO = cAlias
			If RLock()
				dbDelete()
				dbUnLock()
			EndIf
			dbSkip()
		EndDo
	EndIf
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO := cAlias
		X3_ORDEM   := cOrdem
		X3_CAMPO   := "DXW_FILIAL"
		X3_TIPO    := "C"
		X3_TAMANHO := FwSizeFilial()
		X3_TITULO  := "Filial"
		X3_DESCRIC := "Filial"
		X3_GRPSXG  := "033"
		X3_USADO   := cUsadoNao
		X3_RESERV  := cReservNao
		X3_PROPRI  := "S"
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO := cAlias
		X3_ORDEM   := cOrdem
		X3_CAMPO   := "DXW_CODFIX"
		X3_TIPO    := "C"
		X3_TAMANHO := 6
		X3_PICTURE := "@!"
		X3_TITULO  := "Codigo"
		X3_DESCRIC := "Codigo do Contrato"
		X3_F3      := "NJR"
		X3_VALID   := "ExistCpo('NJR')"
		X3_BROWSE  := "S"
		X3_PROPRI  := "S"
		X3_FOLDER  := "1"
		X3_USADO   := cUsadoKey
		X3_RESERV  := cReservKey
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO := cAlias
		X3_ORDEM   := cOrdem
		X3_CAMPO   := "DXW_ITEM"
		X3_TIPO    := "C"
		X3_TAMANHO := 3
		X3_PICTURE := "@!"
		X3_TITULO  := "Fixacao"
		X3_DESCRIC := "Fixacao do Contrato"
		X3_F3      := "NN8"
		X3_VALID   := "ExistCpo('NN8',M->DXW_CODFIX+M->DXW_ITEM)"
		X3_BROWSE  := "S"
		X3_PROPRI  := "S"
		X3_FOLDER  := "1"
		X3_USADO   := cUsadoKey
		X3_RESERV  := cReservKey
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO := cAlias
		X3_ORDEM   := cOrdem
		X3_CAMPO   := "DXW_CODROM"
		X3_TIPO    := "C"
		X3_TAMANHO := 6
		X3_PICTURE := "@!"
		X3_TITULO  := "Romaneio"
		X3_DESCRIC := "Romaneio"
		X3_F3      := "NJJ"
		X3_VALID   := "ExistCpo('NJJ')"
		X3_BROWSE  := "S"
		X3_PROPRI  := "S"
		X3_FOLDER  := "1"
		X3_USADO   := cUsadoKey
		X3_RESERV  := cReservKey
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO := cAlias
		X3_ORDEM   := cOrdem
		X3_CAMPO   := "DXW_ITEROM"
		X3_TIPO    := "C"
		X3_TAMANHO := 3
		X3_PICTURE := "@!"
		X3_TITULO  := "Item Rom."
		X3_DESCRIC := "Item do Romaneio"
		X3_F3      := "NJM"
		X3_VALID   := "ExistCpo('NJM',M->DXW_CODROM+M->DXW_ITEROM)"
		X3_BROWSE  := "S"
		X3_PROPRI  := "S"
		X3_FOLDER  := "1"
		X3_USADO   := cUsadoKey
		X3_RESERV  := cReservKey
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		X3_ARQUIVO := cAlias
		X3_ORDEM   := cOrdem
		X3_CAMPO   := "DXW_QTDFIX"
		X3_TIPO    := "N"
		X3_TAMANHO := 12
		X3_DECIMAL := 2
		X3_PICTURE := "@E 999,999,999.99"
		X3_TITULO  := "Qtd.Fix."
		X3_DESCRIC := "Quantidade Fixada"
		X3_BROWSE  := "S"
		X3_PROPRI  := "S"
		X3_FOLDER  := "1"
		X3_USADO   := cUsadoObr
		X3_RESERV  := cReservObr
	dbUnLock()
	/*==============================================================================*/
	TcInternal( 25, "CLOB" )
		X31UpdTable( cAlias )
		If __GetX31Error()
			Alert( __GetX31Trace() )
		EndIf
	TcInternal( 25, "OFF" )
	/*==============================================================================*/
Return( .t. )


/** {Protheus.doc} AjustaSXA
Função para compatibilizar o dicionario de grupos dos campos da tabela

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSXA()
	Local cAlias := ""
	Local cOrdem := ""

	/*==============================================================================*/
	cAlias := "DXW"
	cOrdem := "0"
	dbGoTop()
	If dbSeek(cAlias)
		While .Not. Eof() .And. XA_ALIAS = cAlias
			If RLock()
				dbDelete()
				dbUnLock()
			EndIf
			dbSkip()
		EndDo
	EndIf
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
		XA_ALIAS   := cAlias
		XA_ORDEM   := cOrdem
		XA_DESCRIC := "Principal"
		XA_PROPRI  := "S"
	dbUnLock()
	/*==============================================================================*/
Return( Nil )