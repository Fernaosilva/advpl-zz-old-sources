#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaNJT()
/*
---NÃO RETIRAR
*Necessário a inserção desse DUMMY para a versão TDS 11.3, e também para a consulta de funções no RPO. 
*/
Return NIL

/** {Protheus.doc} AjustaSIX
Função para compatibilizar o dicionario de indices da tabela

@param: 	Nil
@author: 	Fernando Pereira Leite
@since: 	07/11/2013
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSIX()
Local cAlias := ""
Local cOrdem := ""

/*==============================================================================*/
cAlias := "NJT"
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
	CHAVE     := "NJT_FILIAL+NJT_TIPDES"
	DESCRICAO := "Codigo"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/

Return( Nil )


/** {Protheus.doc} AjustaSX2
Função para compatibilizar o dicionario de tabelas

@param: 	Nil
@author: 	Fernando Pereira Leite
@since: 	07/11/2013
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSX2()
Local cAlias   := ""
Local cTabela  := ""
Local cModo    := ""
Local cModoUn  := ""
Local cModoEmp := ""

/*==============================================================================*/
cAlias   := "NJT"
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
	X2_NOME    := "Tipos de Despesas"
	X2_MODO    := cModo
	X2_MODOUN  := cModoUn
	X2_MODOEMP := cModoEmp
	X2_UNICO   := "NJT_FILIAL+NJT_TIPDES"
dbUnLock()
If lApagarCB; TCDelFile(cTabela); EndIf
/*==============================================================================*/

Return( Nil )


/** {Protheus.doc} AjustaSX3
Função para compatibilizar o dicionario de campos da tabela

@param: 	Nil
@author: 	Fernando Pereira Leite
@since: 	07/11/2013
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSX3()
Local cUsadoNao  	:= "" 
Local cReservNao 	:= "" 
Local cUsadoKey  	:= "" 
Local cReservKey 	:= "" 
Local cUsadoObr  	:= "" 
Local cReservObr 	:= "" 
Local cUsadoOpc  	:= "" 
Local cReservOpc 	:= "" 
Local cAlias		:= ""
Local cOrdem		:= "" 

Locate for X3_CAMPO = "A1_FILIAL"
cUsadoNao  := X3_USADO
cReservNao := X3_RESERV
Locate for X3_CAMPO = "A1_COD"
cUsadoKey  := X3_USADO
cReservKey := X3_RESERV
Locate for X3_CAMPO = "A1_NOME"
cUsadoObr  := X3_USADO
cReservObr := X3_RESERV
Locate for X3_CAMPO = "A1_BAIRRO"  //"A1_DDD" - retirado, pois o A1_DDD não permite alterar a sequencia do campo
cUsadoOpc  := X3_USADO
cReservOpc := X3_RESERV

__SetX31Mode( .f. )

/*==============================================================================*/
cAlias := "NJT"
cOrdem := "00" 
dbGoTop()
If dbSeek(cAlias)
	While .Not. Eof() .And. X3_ARQUIVO = cAlias
		IF X3_PROPRI <> "U"
			If RLock()
				dbDelete()
				dbUnLock()
			EndIf
		ENDIF
		dbSkip()
	EndDo
EndIf
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJT_FILIAL"
	X3_TIPO    := "C"
	X3_TAMANHO := FwSizeFilial()
	X3_TITULO  := "Filial"
	X3_DESCRIC := "Filial"
	X3_GRPSXG  := "033"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoNao
	X3_RESERV  := cReservNao
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJT_TIPDES"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "Codigo"
	X3_DESCRIC := "Codigo do Tipo da Despesa"
	X3_VALID   := "ExistChav('NJT',M->NJT_TIPDES)"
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
	X3_CAMPO   := "NJT_DESCRI"
	X3_TIPO    := "C"
	X3_TAMANHO := 40
	X3_PICTURE := "@!"
	X3_TITULO  := "Descricao"
	X3_DESCRIC := "Descricao do Tipo da Despesa"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJT_CODPRO"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "B1_COD" )[ 1 ]
	X3_PICTURE := "@!"
	X3_TITULO  := "Cod.Prod."
	X3_DESCRIC := "Codigo do Produto"
	X3_F3      := "SB1"
	X3_VALID   := "ExistCpo('SB1', M->NJT_CODPRO)"
	X3_GRPSXG	 :="030"
	X3_TRIGGER := "S"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJT_DESPRO"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "B1_DESC" )[ 1 ]
	X3_PICTURE := "@!"
	X3_TITULO  := "Des.Prod."
	X3_DESCRIC := "Descricao do Produto"
	X3_VISUAL  := "V"
	X3_CONTEXT := "V"
	X3_RELACAO := "If(Inclui,' ',Posicione('SB1',1,xFilial('SB1')+NJT->NJT_CODPRO,'B1_DESC'))"                                                     
	X3_INIBRW  := "Posicione('SB1',1,xFilial('SB1')+NJT->NJT_CODPRO,'B1_DESC')"                     
	X3_BROWSE  := "S"
	X3_TRIGGER := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservopc
dbUnLock()
/*==============================================================================*/
TcInternal( 25, 'CLOB' )
X31UpdTable( cAlias )
If __GetX31Error()
	Alert( __GetX31Trace() )
EndIf
TcInternal( 25, 'OFF' )
/*==============================================================================*/

Return( Nil )


/** {Protheus.doc} AjustaSXA
Função para compatibilizar o dicionario de grupos dos campos da tabela

@param: 	Nil
@author: 	Fernando Pereira Leite
@since: 	07/11/2013
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSXA()
Local cAlias := ""
Local cOrdem := ""

/*==============================================================================*/
cAlias := "NJT"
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
@author: 	Fernando Pereira Leite
@since: 	07/11/2013
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSXB()
Local cAlias := ""

/*==============================================================================*/
cAlias := "NJT   "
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
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "1"
	XB_SEQ    := "01"
	XB_COLUNA := "DB"
	XB_DESCRI := "Tipo da Despesa"
	XB_CONTEM := "NJT"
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
	XB_CONTEM := "NJT_TIPDES"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "02"
	XB_DESCRI := "Descricao"
	XB_CONTEM := "NJT_DESCRI"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "5"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := ""
	XB_CONTEM := "NJT->NJT_TIPDES"
dbUnLock()
/*==============================================================================*/

Return( Nil )

/** {Protheus.doc} AjustaSX7
Função para compatibilizar o dicionario de gatilhos da tabela

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSX7()
Local cAlias := ""

/*==============================================================================*/
cAlias := "NJT_"
dbGoTop()
While .Not. Eof()
	If cAlias = Substr( X7_CAMPO, 1, 4 ) 
		If X7_PROPRI <> "U"
			If RLock()
				dbDelete()
				dbUnLock()
			EndIf
		EndIf
	EndIf
	dbSkip()
EndDo
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJT_CODPRO"
	X7_SEQUENC := "001"
	X7_REGRA   := "SB1->B1_DESC"
	X7_CDOMIN  := "NJT_DESPRO"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "SB1"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('SB1')+M->NJT_CODPRO"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/

Return( Nil )
