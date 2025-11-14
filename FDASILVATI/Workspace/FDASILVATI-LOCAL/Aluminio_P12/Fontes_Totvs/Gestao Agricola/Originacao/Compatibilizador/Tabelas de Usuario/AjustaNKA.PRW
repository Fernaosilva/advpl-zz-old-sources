#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaNKA()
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
@Uso: 		SIGAARM - Originaç'o de Grãos
*/

Static Function AjustaSIX()
	Local cAlias := ""
	Local cOrdem := ""

	/*==============================================================================*/
	cAlias := "NKA"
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
	CHAVE     := "NKA_FILIAL + NKA_CODCTR + NKA_ITEMFX + NKA_CODCOM + NKA_ITEMCO"
	//CHAVE     := "NKA_FILIAL + NKA_CODCTR + NKA_ITEMFX "
	DESCRICAO := "Contrato + Item Fixacao + Componente + Item Comp. "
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
	cAlias   := "NKA"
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
	X2_NOME    := "Composicao de Preco da Fixacao"
	X2_MODO    := cModo
	X2_MODOUN  := cModoUn
	X2_MODOEMP := cModoEmp
	X2_UNICO   := "NKA_FILIAL + NKA_CODCTR + NKA_ITEMFX + NKA_CODCOM + NKA_ITEMCO"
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
	Local cUsdvRUn	 := ""
	Local cResVrUn 	 := ""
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
	Locate for X3_CAMPO = "D1_VUNIT"   // utilizado para vrs. unitarios
	cUsdvRUn  := X3_USADO
	cResVrUn := X3_RESERV


	__SetX31Mode( .f. )

	/*==============================================================================*/
	cAlias := "NKA"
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
	X3_CAMPO   := "NKA_FILIAL"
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
	X3_CAMPO   := "NKA_CODCTR"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "NJR_CODCTR" )[ 1 ]
	X3_PICTURE := "@!"
	X3_CONTEXT := "R"
	X3_TITULO  := "Contrato"
	X3_DESCRIC := "Nr. do Contrato"
	X3_RELACAO := ""
	X3_VALID   := ""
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
	X3_CAMPO   := "NKA_ITEMFX"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_CONTEXT := "R"
	X3_TITULO  := "Item Fixacao"
	X3_DESCRIC := "Item Fixacao "
	X3_RELACAO := ""
	X3_VALID   := ""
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
	X3_CAMPO   := "NKA_CODCOM"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_CONTEXT := "R"
	X3_TITULO  := "Componente"
	X3_DESCRIC := "Componente"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	//	X3_FOLDER  := "1"
	X3_USADO   := cUsadoKey
	X3_RESERV  := cReservkey
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKA_ITEMCO"
	X3_TIPO    := "C"
	X3_TAMANHO := 4
	X3_PICTURE := "@!"
	X3_CONTEXT := "R"
	X3_TITULO  := "Item Comp."
	X3_DESCRIC := "Item Componente"
	X3_F3      := ""
	X3_VALID   := ""
	X3_CBOX    := "S=Sim;N=Nao"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadokey
	X3_RESERV  := cReservkey
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKA_CODIDX"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_CONTEXT := "R"
	X3_TITULO  := "Indice"
	X3_DESCRIC := "Indice"
	X3_VALID   := ""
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
	X3_CAMPO   := "NKA_DESCRI"
	X3_TIPO    := "C"
	X3_TAMANHO := 30
	X3_PICTURE := "@!"
	X3_CONTEXT := "R"
	X3_TITULO  := "Descricao"
	X3_DESCRIC := "Descricao"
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
	X3_CAMPO   := "NKA_TPVLR"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "@!"
	X3_CONTEXT := "R"
	X3_TITULO  := 'Tipo Valor'
	X3_DESCRIC := "Tipo de Valor"
	X3_VALID   := "Pertence('1/2/3')"
	X3_CBOX    := "1=Componente;2=Margem;3=Total"
	X3_VISUAL  := "V"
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
	X3_CAMPO   := "NKA_MOEDCO"
	X3_TIPO    := "N"
	X3_TAMANHO := 2
	X3_DECIMAL := 0
	X3_PICTURE := "@E 99"
	X3_TITULO  := "Moeda Comp."
	X3_DESCRIC := "Moeda do Componente"
	X3_RELACAO := "1"
	X3_VALID   := "OGX010Moed(M->NKA_MOEDCO)"
	X3_CONTEXT := "R"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	//X3_FOLDER  := "1"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
	dbUnLock()
	cOrdem := Soma1(cOrdem)
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKA_UMCOM"
	X3_TIPO    := "C"
	X3_TAMANHO	:= 2
	X3_DECIMAL	:= 0
	X3_PICTURE := "@!"
	X3_CONTEXT := "R"
	X3_TITULO  := "Un.Med.Comp."
	X3_DESCRIC := "Unidade Medida Componente"
	X3_VALID   := ""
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
	X3_CAMPO   := "NKA_VLRIDX"
	X3_TIPO    := "N"
	X3_TAMANHO	:= 14
	X3_DECIMAL	:= 6
	X3_PICTURE := '@E 9,999,999.999999'
	X3_CONTEXT := "R"
	X3_TITULO  := "Vlr.Indice"
	X3_DESCRIC := "Valor do Indice"
	X3_VALID   := ""
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	//X3_FOLDER  := "1"
	X3_USADO   := cUsdvRUn
	X3_RESERV  := cResVrUn
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKA_VLRCOM"
	X3_TIPO    := "N"
	X3_TAMANHO	:= 14
	X3_DECIMAL	:= 6
	X3_PICTURE := '@E 9,999,999.999999'
	X3_CONTEXT := "R"
	X3_TITULO  := "Vlr.Compon"
	X3_DESCRIC := "Valor Componente"
	X3_VALID   := ""
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	//X3_FOLDER  := "1"
	X3_USADO   := cUsdvRUn
	X3_RESERV  := cResVrUn
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKA_MOEDCT"
	X3_TIPO    := "N"
	X3_TAMANHO := 2
	X3_DECIMAL := 0
	X3_PICTURE := "@E 99"
	X3_TITULO  := "Moeda Ctr."
	X3_DESCRIC := "Moeda do Contrato"
	X3_RELACAO := "1"
	X3_VALID   := "OGX010Moed(M->NKA_MOEDCT)"
	X3_CONTEXT := "R"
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
	X3_CAMPO   := "NKA_UMPRC"
	X3_TIPO    := "C"
	X3_TAMANHO	:= 2
	X3_DECIMAL	:= 0
	X3_PICTURE := "@!"
	X3_CONTEXT := "R"
	X3_TITULO  := "Un.Med.Preco"
	X3_DESCRIC := "Unidade Medida de Preco"
	X3_VALID   := ""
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
	X3_CAMPO   := "NKA_VLRUN1"
	X3_TIPO    := "N"
	X3_TAMANHO	:= 14
	X3_DECIMAL	:= 6
	X3_PICTURE := '@E 9,999,999.999999'
	X3_CONTEXT := "R"
	X3_TITULO  := "Vr.UM.Preco"
	X3_DESCRIC := "Vr. Un. Med. Preco"
	X3_VALID   := ""
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	//X3_FOLDER  := "1"
	X3_USADO   := cUsdvRUn
	X3_RESERV  := cResVrUn
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKA_UMPROD"
	X3_TIPO    := "C"
	X3_TAMANHO	:= 2
	X3_DECIMAL	:= 0
	X3_PICTURE := "@!"
	X3_CONTEXT := "R"
	X3_TITULO  := "Un.Med.Prod."
	X3_DESCRIC := "Unidade Medida Produto"
	X3_VALID   := ""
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
	X3_CAMPO   := "NKA_VLRUN2"
	X3_TIPO    := "N"
	X3_TAMANHO	:= 14
	X3_DECIMAL	:= 6
	X3_PICTURE := '@E 9,999,999.999999'
	X3_CONTEXT := "R"
	X3_TITULO  := "Vr.UM.Prod."
	X3_DESCRIC := "Vr. Un. Med. Produto"
	X3_VALID   := ""
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	//X3_FOLDER  := "1"
	X3_USADO   := cUsdvRUn
	X3_RESERV  := cResVrUn
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKA_TXACOT"
	X3_TIPO    := "N"
	X3_TAMANHO	:= 10
	X3_DECIMAL	:= 6
	X3_PICTURE := '@E 9,999,999.999999'
	X3_CONTEXT := "R"
	X3_TITULO  := "Cotacao"
	X3_DESCRIC := "Txa. de Cotação"
	X3_VALID   := ""
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	//X3_FOLDER  := "1"
	X3_USADO   := cUsdvRUn
	X3_RESERV  := cResVrUn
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
	cAlias := "NKA_"
	dbGoTop()
	While .Not. Eof()
		If cAlias = Substr( X7_CAMPO, 1, 4 )
			If X7_PROPRI <> "U"
				If RLock()
					dbDelete()
					dbUnLock()
				ENDIF
			EndIf
		EndIf
		dbSkip()
	EndDo
	/*==============================================================================*/
	/*
	dbAppend()
	X7_CAMPO   := "NK0_CODPRO"
	X7_SEQUENC := "001"
	X7_REGRA   := "SB1->B1_DESC"
	X7_CDOMIN  := "NK0_DESPRO"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "SB1"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('SB1')+M->NK0_CODPRO"
	X7_PROPRI  := "S"
	dbUnLock()
	*/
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
	cAlias := "NKA"
	cOrdem := "0"
	dbGoTop()
	If dbSeek(cAlias)
		While .Not. Eof() .And. XA_ALIAS = cAlias
			IF XA_PROPRI <> "U"
				If RLock()
					dbDelete()
					dbUnLock()
				ENDIF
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
	cAlias := "NKA   "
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
	/*
	dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "1"
	XB_SEQ    := "01"
	XB_COLUNA := "DB"
	XB_DESCRI := "Cadastro de Indices"
	XB_CONTEM := "NK0"
	dbUnLock()

	dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "2"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := "Codigo"
	XB_CONTEM := ""
	dbUnLock()

	dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "3"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := "Cadastrar Novo"
	XB_CONTEM := "01"
	dbUnLock()

	dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := "Codigo"
	XB_CONTEM := "NK0_INDICE"
	dbUnLock()

	dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "02"
	XB_DESCRI := "Descricao"
	XB_CONTEM := "NK0_DESCRI"
	dbUnLock()

	dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "03"
	XB_DESCRI := "Moeda"
	XB_CONTEM := "NK0_MOEDA"
	dbUnLock()

	dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "5"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := "Codigo"
	XB_CONTEM := "NK0->NK0_INDICE"
	dbUnLock()
	*/
	//==============================================================================

Return( Nil )

