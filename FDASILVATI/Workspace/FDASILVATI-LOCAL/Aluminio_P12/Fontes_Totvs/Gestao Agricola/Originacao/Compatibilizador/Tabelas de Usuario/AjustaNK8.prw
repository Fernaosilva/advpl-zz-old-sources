#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaNK8()
/*
---NÃO RETIRAR
*Necessário a inserção desse DUMMY para a versão TDS 11.3, e também para a consulta de funções no RPO. 
*/
Return NIL

/** {Protheus.doc} AjustaSIX
Função para compatibilizar o dicionario de indices da tabela

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	12/07/2010
@Uso: 		SIGAARM - Originação de Grãos
*/

Static Function AjustaSIX()
	Local cAlias := ""
	Local cOrdem := ""

	/*==============================================================================*/
	cAlias := "NK8"
	cOrdem := "0"
	dbGoTop()
	If dbSeek(cAlias)
		While .Not. Eof() .And. INDICE = cAlias
			If PROPRI <> "U"
				If RLock()
					dbDelete()
					dbUnLock()
				EndIf
			EndIf
			dbSkip()
		EndDo
	EndIf
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NK8_FILIAL+NK8_CODCOM+NK8_ITEMCO"
	DESCRICAO := "Componente + Item "
	PROPRI    := "S"
	SHOWPESQ  := "S"
	dbUnLock()
	/*==============================================================================*/

Return( Nil )


/** {Protheus.doc} AjustaSX2
Função para compatibilizar o dicionario de tabelas

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	12/07/2010
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSX2()
	Local cAlias   := ""
	Local cTabela  := ""
	Local cModo    := ""
	Local cModoUn  := ""
	Local cModoEmp := ""

	/*==============================================================================*/
	cAlias   := "NK8"
	cTabela  := cAlias + cGrupo + "0"
	cModo    := "E"
	cModoUn  := "E"
	cModoEmp := "E"
	dbGoTop()
	If dbSeek(cAlias)
		cModo    := X2_MODO
		cModoUn  := X2_MODOUN
		cModoEmp := X2_MODOEMP
		If RLock()
			dbDelete()
			dbUnLock()
		EndIf
	EndIf
	dbAppend()
	X2_CHAVE   := cAlias
	X2_ARQUIVO := cTabela
	X2_NOME    := "Produtos X Componentes de Preco"
	X2_MODO    := cModo
	X2_MODOUN  := cModoUn
	X2_MODOEMP := cModoEmp
	X2_UNICO   := "NK8_FILIAL+NK8_CODCOM+NK8_ITEMCO"
	dbUnLock()
	If lApagarCB; TCDelFile(cTabela); EndIf
	/*==============================================================================*/

Return( Nil )

/** {Protheus.doc} AjustaSX3
Função para compatibilizar o dicionario de campos da tabela

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	12/07/2010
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
	Locate for X3_CAMPO = "A1_BAIRRO"
	cUsadoOpc  := X3_USADO
	cReservOpc := X3_RESERV

	__SetX31Mode( .f. )

	/*==============================================================================*/
	cAlias := "NK8"
	cOrdem := "00"
	dbGoTop()
	If dbSeek(cAlias)
		While .Not. Eof() .And. X3_ARQUIVO = cAlias
			If X3_PROPRI <> "U"
				If RLock()
					dbDelete()
					dbUnLock()
				EndIf
			EndIf
			dbSkip()
		EndDo
	EndIf
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NK8_FILIAL"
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
	X3_CAMPO   := "NK8_CODCOM"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_CONTEXT := "R"
	X3_TITULO  := "Componente"
	X3_DESCRIC := "Codigo do Componente"
	X3_RELACAO := ""
	X3_VALID   := "ExistChav('NK7',M->NK8_CODCOM)"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	//X3_FOLDER  := "1"
	X3_USADO   := cUsadoKey
	X3_RESERV  := cReservKey
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NK8_ITEMCO"
	X3_TIPO    := "C"
	X3_TAMANHO := 4
	X3_PICTURE := "@!"
	X3_CONTEXT := "R"
	X3_TITULO  := "Item"
	X3_DESCRIC := "Item"
	X3_F3      := ""
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	//	X3_FOLDER  := "1"
	X3_USADO   := cUsadoKey
	X3_RESERV  := cReservKey
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NK8_CODIDX"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_CONTEXT := "R"
	X3_TITULO  := "Indice"
	X3_DESCRIC := "Indice"
	X3_F3      := "NK0"
	X3_VALID   := "ExistCpo('NK0')"
	X3_CBOX    := ""
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	//X3_FOLDER  := "1"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NK8_DESCRI"
	X3_TIPO    := "C"
	X3_TAMANHO := 30
	X3_PICTURE := "@!"
	X3_TITULO  := "Descricao"
	X3_DESCRIC := "Descricao do Componente"
	X3_RELACAO := "IF(!INCLUI,POSICIONE('NK0',1,XFILIAL('NK0')+NK8->NK8_CODIDX,'NK0_DESCRI'),' ')"
	X3_INIBRW  := "POSICIONE('NK0',1,XFILIAL('NK0')+NK8->NK8_CODIDX,'NK0_DESCRI')"
	X3_CONTEXT := "V"
	X3_VISUAL  := "V"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NK8_UM1PRO"
	X3_TIPO    := "C"
	X3_TAMANHO := 2
	X3_PICTURE := "@!"
	X3_CONTEXT := "R"
	X3_TITULO  := "Unid.Med."
	X3_DESCRIC := "Unidade de Medida"
	X3_F3      := "SAH"
	X3_VALID   := "ExistCpo('SAH')"
	X3_CBOX    := ""
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	//X3_FOLDER  := "1"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NK8_MOEDA"
	X3_TIPO    := "N"
	X3_TAMANHO := 2
	X3_DECIMAL := 0
	X3_PICTURE := "99"
	X3_TITULO  := "Moeda"
	X3_DESCRIC := "Codigo da Moeda"
	X3_RELACAO := '1'
	X3_VALID   := "OGX010Moed(M->NK8_MOEDA)"
	X3_CBOX    := " "
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	//X3_FOLDER  := "1"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO	:= cAlias
	X3_ORDEM  	:= cOrdem
	X3_CAMPO  	:= "NK8_CODPRO"
	X3_TIPO   	:= "C"
	X3_TAMANHO	:= TamSX3( "B1_COD" )[1]
	X3_PICTURE	:= "@!"
	X3_CONTEXT	:= "R"
	X3_TITULO 	:= "Produto"
	X3_DESCRIC	:= "produto"
	X3_F3	   	:= "SB1"
	X3_VALID  	:= "Vazio() .or. ExistCpo('SB1', M->NK8_CODPRO)"
	X3_CBOX   	:= ""
	X3_VISUAL 	:= "A"
	X3_BROWSE 	:= "S"
	X3_PROPRI 	:= "S"
	//X3_FOLDER  := "1"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NK8_GRPPRO"
	X3_TIPO    := "C"
	X3_TAMANHO := 4
	X3_PICTURE := "@!"
	X3_CONTEXT := "R"
	X3_TITULO  := "Grp.Produto"
	X3_DESCRIC := "Grupo de Produto"
	X3_VALID   := "VAZIO() .OR. ExistCpo('SBM', M->NK8_GRPPRO)"
	X3_F3      := "SBM"
	X3_VISUAL  := "A"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	//X3_FOLDER  := "1"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NK8_DIAINI"
	X3_TIPO    := "C"
	X3_TAMANHO := 2
	X3_DECIMAL	:= 0
	X3_PICTURE := "@99"
	X3_CONTEXT := "R"
	X3_TITULO  := "Dia Inicial"
	X3_DESCRIC := "Dia Inicial"
	X3_VALID   := "Vazio() .or. (VaL(M->NK8_DIAINI) >= 1 .and.  Val(M->NK8_DIAINI) <= 31)                                                                       "
	X3_CBOX    := ""
	X3_VISUAL  := "A"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	//X3_FOLDER  := "1"
	X3_USADO   := cUsadoOPC
	X3_RESERV  := cReservOPC
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NK8_MESINI"
	X3_TIPO    := "C"
	X3_TAMANHO	:= 2
	X3_DECIMAL	:=  0
	X3_PICTURE := "@99"
	X3_CONTEXT := "R"
	X3_TITULO  := "Mes Inicial"
	X3_DESCRIC := "Mes Inicial"
	X3_VALID   := "Vazio() .or. (VAL(M->NK8_MESINI) >= 1 .and. VAL(M->NK8_MESINI)<=12)                                                                       "
	X3_VISUAL  := "A"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	//X3_FOLDER  := "1"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NK8_DIAFIM"
	X3_TIPO    := "C"
	X3_TAMANHO := 2
	X3_DECIMAL	:= 0
	X3_PICTURE := "@99"
	X3_CONTEXT := "R"
	X3_TITULO  := "Dia Final"
	X3_DESCRIC := "Dia Final"
	X3_VALID   := "Vazio() .or. (VAL(M->NK8_DIAFIM) >= 1 .and.  Val(M->NK8_DIAFIM) <= 31)                                                                       "
	X3_CBOX    := ""
	X3_VISUAL  := "A"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	//X3_FOLDER  := "1"
	X3_USADO   := cUsadoOPC
	X3_RESERV  := cReservOPC
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NK8_MESFIM"
	X3_TIPO    := "C"
	X3_TAMANHO	:= 2
	X3_DECIMAL	:=  0
	X3_PICTURE := "@99"
	X3_CONTEXT := "R"
	X3_TITULO  := "Mes Final"
	X3_DESCRIC := "Mes Final"
	X3_VALID   := "Vazio() .or. (VAL(M->NK8_MESFIM) >= 1 .and. VAL(M->NK8_MESFIM) <=12)"
	X3_VISUAL  := "A"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	//X3_FOLDER  := "1"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NK8_ATIVO"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "@!"
	X3_CONTEXT := "R"
	X3_TITULO  := "Ativo?"
	X3_DESCRIC := "Status"
	X3_F3      := ""
	X3_VALID   := "Pertence('S/N')"
	X3_CBOX    := "S=Sim;N=Nao"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	//X3_FOLDER  := "1"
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
Return( Nil )

/** {Protheus.doc} AjustaSX7
Função para compatibilizar o dicionario de gatilhos da tabela

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	12/07/2010
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSX7()
	/*==============================================================================*/
	cAlias := "NK8_"
	dbGoTop()
	While .Not. Eof()
		If cAlias = Substr( X7_CAMPO, 1, 4 )
			If RLock()
				dbDelete()
				dbUnLock()
			EndIf
		EndIf
		dbSkip()
	EndDo
	/*==============================================================================*/
	dbAppend()
	X7_CAMPO   := "NK8_CODIDX"
	X7_SEQUENC := "001"
	X7_REGRA   := "NK0->NK0_DESCRI"
	X7_CDOMIN  := "NK8_DESCRI"
	X7_TIPO    := "X"
	X7_SEEK    := "S"
	X7_ALIAS   := "NK0"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NK0')+M->NK8_CODIDX"
	X7_PROPRI  := "S"
	dbUnLock()
	/*==============================================================================*/
	dbAppend()
	X7_CAMPO   := "NK8_CODIDX"
	X7_SEQUENC := "002"
	X7_REGRA   := "NK0->NK0_UM1PRO"
	X7_CDOMIN  := "NK8_UM1PRO"
	X7_TIPO    := "X"
	X7_SEEK    := "S"
	X7_ALIAS   := "NK0"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NK0')+M->NK8_CODIDX"
	X7_PROPRI  := "S"
	dbUnLock()
	/*==============================================================================*/
	dbAppend()
	X7_CAMPO   := "NK8_CODIDX"
	X7_SEQUENC := "003"
	X7_REGRA   := "NK0->NK0_MOEDA"
	X7_CDOMIN  := "NK8_MOEDA"
	X7_TIPO    := "X"
	X7_SEEK    := "S"
	X7_ALIAS   := "NK0"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NK0')+M->NK8_CODIDX"
	X7_PROPRI  := "S"
	dbUnLock()
	/*==============================================================================*/
Return( Nil )

/** {Protheus.doc} AjustaSXA
Função para compatibilizar o dicionario de grupos dos campos da tabela

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	12/07/2010
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSXA()
	Local cAlias := ""
	Local cOrdem := ""
	/*==============================================================================*/
	cAlias := "NK8"
	cOrdem := "0"
	dbGoTop()
	If dbSeek(cAlias)
		While .Not. Eof() .And. XA_ALIAS = cAlias
			If XA_PROPRI <> "U"
				If RLock()
					dbDelete()
					dbUnLock()
				EndIf
			EndIf
			dbSkip()
		EndDo
	EndIf
	/*==============================================================================*/
/*
	cOrdem := Soma1(cOrdem)
	dbAppend()
	XA_ALIAS   := cAlias
	XA_ORDEM   := cOrdem
	XA_DESCRIC := "Principal"
	XA_PROPRI  := "S"
	dbUnLock()
*/
	/*==============================================================================*/
Return( Nil )


/** {Protheus.doc} AjustaSXB
Função para compatibilizar o dicionario de consulta padrao da tabela

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	12/07/2010
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSXB()
	Local cAlias := ""
	/*==============================================================================*/
	cAlias := "NK8   "
	dbGoTop()
	If dbSeek(cAlias)
		While .Not. Eof() .And. XB_ALIAS = cAlias
			If RLock()
				dbDelete()
				dbUnLock()
			EndIf
			dbSkip()
		EndDo
	EndIf
	/*==============================================================================*/
Return( Nil )