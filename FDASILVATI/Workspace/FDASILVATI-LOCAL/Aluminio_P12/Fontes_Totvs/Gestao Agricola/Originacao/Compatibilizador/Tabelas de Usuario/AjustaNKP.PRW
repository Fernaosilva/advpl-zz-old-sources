#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaNKP()
/*
---NÃO RETIRAR
*Necessário a inserção desse DUMMY para a versão TDS 11.3, e também para a consulta de funções no RPO. 
*/
Return NIL

/** {Protheus.doc} AjustaSIX
Função para compatibilizar o dicionario de indices da tabela

@param: 	Nil
@author: 	Bruna Rocio
@since: 	21/10/2014
@Uso: 		SIGAARM - Originação de Grãos
*/

Static Function AjustaSIX()
Local cAlias := ""
Local cOrdem := ""

/*==============================================================================*/
cAlias := "NKP"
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
	CHAVE     := "NKP_FILIAL+NKP_CODTSE"
	DESCRICAO := "CODTSE"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/

Return( Nil )


/** {Protheus.doc} AjustaSX2
Função para compatibilizar o dicionario de tabelas

@param: 	Nil
@author: 	Bruna Rocio
@since: 	21/10/2014
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSX2()
Local cAlias   := ""
Local cTabela  := ""
Local cModo    := ""
Local cModoUn  := ""
Local cModoEmp := ""

/*==============================================================================*/
cAlias   := "NKP"
cTabela  := cAlias + cGrupo + "0"
cModo    := "C"
cModoUn  := "C"
cModoEmp := "C"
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
	X2_NOME    := "Tabela de Serviço"
	X2_MODO    := cModo
	X2_MODOUN  := cModoUn
	X2_MODOEMP := cModoEmp
	X2_UNICO   := "NKP_FILIAL+NKP_CODTSE"
dbUnLock()
If lApagarCB; TCDelFile(cTabela); EndIf
/*==============================================================================*/

Return( Nil )

/** {Protheus.doc} AjustaSX3
Função para compatibilizar o dicionario de campos da tabela

@param: 	Nil
@author: 	Bruna Rocio
@since: 	21/10/2014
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
cAlias := "NKP"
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
	X3_CAMPO   := "NKP_FILIAL"
	X3_TIPO    := "C"
	X3_TAMANHO := FwSizeFilial()
	X3_TITULO  := "Filial"
	X3_DESCRIC  := "Filial"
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
	X3_CAMPO   := "NKP_CODTSE"
	X3_TIPO    := "C"
	X3_TAMANHO := 4
	X3_PICTURE := "@!"
	X3_TITULO  := "Tab.Serviço"
	X3_DESCRIC  := "Código da Tabela de Serviço"
	X3_VALID   := "ExistChav('NKP',M->NKP_CODTSE)"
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
	X3_CAMPO   := "NKP_DESTSE"
	X3_TIPO    := "C"
	X3_TAMANHO := 40
	X3_PICTURE := "@!"
	X3_TITULO  := "Descricao"
	X3_DESCRIC  := "Descricao da Tabela de Serviços"
	X3_VISUAL  := ""
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKP_DATINI"
	X3_TIPO    := "D"
	X3_TAMANHO := 8
	X3_TITULO  := "Dt Inicial"
	X3_DESCRIC  := "Data Inicial da Tabela de Serviços"
    X3_RELACAO := "dDataBase"
	X3_VISUAL  := ""
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKP_DATFIM"
	X3_TIPO    := "D"
	X3_TAMANHO := 8
	X3_TITULO  := "Dt Final"
	X3_DESCRIC := "Data Final da Tabela de Serviços"
    X3_RELACAO := "dDataBase"
	X3_VISUAL  := ""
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

Return( Nil )



/** {Protheus.doc} AjustaSX7
Função para compatibilizar o dicionario de gatilhos da tabela

@param: 	Nil
@author: 	Bruna Rocio
@since: 	21/10/2014
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSX7()


Return( Nil )


/** {Protheus.doc} AjustaSXA
Função para compatibilizar o dicionario de grupos dos campos da tabela

@param: 	Nil
@author: 	Bruna Rocio
@since: 	21/10/2014
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSXA()
Local cAlias := ""
Local cOrdem := ""

/*==============================================================================*/
cAlias := "NKP"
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


/** {Protheus.doc} AjustaSXB
Função para compatibilizar o dicionario de consulta padrao da tabela

@param: 	Nil
@author: 	Bruna Rocio
@since: 	22/10/2014
@Uso: 	SIGAARM - Originação de Grãos
*/
Static Function AjustaSXB()
	Local cAlias := ""

	/*==============================================================================*/
	cAlias := "NKP   "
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
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "1"
		XB_SEQ    := "01"
		XB_COLUNA := "DB"
		XB_DESCRI := "Cadastro de Tabelas"
		XB_CONTEM := "NKP"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "2"
		XB_SEQ    := "01"
		XB_COLUNA := "01"
		XB_DESCRI := "Cod Serv"		
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "3"
		XB_SEQ    := "01"
		XB_COLUNA := "01"
		XB_DESCRI := "Cadastra Novo"
		XB_CONTEM := "01"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "01"
		XB_COLUNA := "01"
		XB_DESCRI := "Cod Serv"
		XB_CONTEM := "NKP_CODTSE"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "01"
		XB_COLUNA := "02"
		XB_DESCRI := "Descricao"
		XB_CONTEM := "NKP_DESTSE"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "01"
		XB_COLUNA := "03"
		XB_DESCRI := "Dt Inicial"
		XB_CONTEM := "NKP_DATINI"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "01"
		XB_COLUNA := "04"
		XB_DESCRI := "Dt Final"
		XB_CONTEM := "NKP_DATFIM"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "5"
		XB_SEQ    := "01"
		XB_CONTEM := "NKP_CODTSE"
	dbUnLock()
	/*==============================================================================*/
Return( Nil )

