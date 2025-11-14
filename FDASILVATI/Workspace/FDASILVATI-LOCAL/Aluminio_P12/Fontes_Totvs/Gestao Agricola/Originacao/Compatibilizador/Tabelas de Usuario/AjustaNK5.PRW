#include "protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaNK5()
/*
---NÃO RETIRAR
*Necessário a inserção desse DUMMY para a versão TDS 11.3, e também para a consulta de funções no RPO. 
*/
Return NIL

/** {Protheus.doc} AjustaSIX
Função para compatibilizar o dicionario de indices da tabela

@param: 	Nil
@author: 	Bruna Rocio
@since: 	02/10/2014
@Uso: 		SIGAARM - Originação de Grãos 
*/
Static Function AjustaSIX()
Local cAlias := ""
Local cOrdem := ""

/*==============================================================================*/
cAlias := "NK5"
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
	CHAVE     := "NK5_FILIAL+NK5_CODIGO"
	DESCRICAO := "Codigo"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/

Return( Nil )


/** {Protheus.doc} AjustaSX2
Função para compatibilizar o dicionario de tabelas

@param: 	Nil
@author: 	Bruna Rocio
@since: 	02/10/2014
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSX2()
Local cAlias  := ""
Local cTabela := ""

/*==============================================================================*/
cAlias  := "NK5"
cTabela := cAlias+cGrupo+"0"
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
	X2_NOME    := "Modalidade"
	X2_MODO    := "E"
	X2_MODOUN  := "E"
	X2_MODOEMP := "E"
	X2_UNICO   := "NK5_FILIAL+NK5_CODIGO"
dbUnLock()
If lApagarMV
	TCDelFile(cTabela)
EndIf
/*==============================================================================*/

Return( Nil )


/** {Protheus.doc} AjustaSX3
Função para compatibilizar o dicionario de campos da tabela

@param: 	Nil
@author: 	Bruna Rocio
@since: 	02/10/2014
@Uso: 		SIGAARM - Originação de Grãos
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

Locate for X3_CAMPO = "A1_FILIAL"
cUsadoNao  := X3_USADO
cReservNao := X3_RESERV
Locate for X3_CAMPO = "A1_COD"
cUsadoChv  := X3_USADO
cReservChv := X3_RESERV
Locate for X3_CAMPO = "A1_NOME"
cUsadoObr  := X3_USADO
cReservObr := X3_RESERV
Locate for X3_CAMPO = "A1_DDD"
cUsadoOpc  := X3_USADO
cReservOpc := X3_RESERV

__SetX31Mode( .f. )

/*==============================================================================*/
cAlias := "NK5"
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
	X3_CAMPO   := "NK5_FILIAL"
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
	X3_CAMPO   := "NK5_CODIGO"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Codigo"
	X3_DESCRIC := "Codigo Modalidade"
	X3_VALID   := "ExistChav('NK5',M->NK5_CODIGO)"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoChv
	X3_RESERV  := cReservChv
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NK5_DESMOD"
	X3_TIPO    := "C"
	X3_TAMANHO := 25
	X3_PICTURE := "@!"
	X3_TITULO  := "Modalidade"
	X3_DESCRIC := "Descricao da Modalidade"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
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
@since: 	02/10/2014
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSX7()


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
	cAlias := "NK5   "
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
		XB_DESCRI := "Modalidade"
		XB_CONTEM := "NK5"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "2"
		XB_SEQ    := "01"
		XB_COLUNA := "01"
		XB_DESCRI := "Codigo"		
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
		XB_DESCRI := "Cod Modal"
		XB_CONTEM := "NK5_CODIGO"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "4"
		XB_SEQ    := "01"
		XB_COLUNA := "02"
		XB_DESCRI := "Modalidade"
		XB_CONTEM := "NK5_DESMOD"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "5"
		XB_SEQ    := "01"
		XB_CONTEM := "NK5_CODIGO"
	dbUnLock()
	dbAppend()
		XB_ALIAS  := cAlias
		XB_TIPO   := "5"
		XB_SEQ    := "02"
		XB_CONTEM := "NK5_DESMOD"
	dbUnLock()
	/*==============================================================================*/
Return( Nil )


