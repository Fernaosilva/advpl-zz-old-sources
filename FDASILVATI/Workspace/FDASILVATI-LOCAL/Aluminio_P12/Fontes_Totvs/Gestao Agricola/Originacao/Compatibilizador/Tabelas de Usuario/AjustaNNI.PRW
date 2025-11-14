#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaNNI()
/*
---NÃO RETIRAR
*Necessário a inserção desse DUMMY para a versão TDS 11.3, e também para a consulta de funções no RPO. 
*/
Return NIL
/** {Protheus.doc} AjustaSIX
Função para compatibilizar o dicionario de indices NNI

@param: 	Nil
@author: 	Agroindustria
@since: 	22/09/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSIX()

Local cAlias 	:= ""
Local cOrdem 	:= ""

/*==============================================================================*/
cAlias := "NNI"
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
	CHAVE     := "NNI_FILIAL+NNI_CODIGO"
	DESCRICAO := "Codigo"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NNI_FILIAL+dtos(NNI_DATINI)+dtos(NNI_DATFIM)"     // indice 2
	DESCRICAO := "Data Inicial+Data Final"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NNI_FILIAL+NNI_CODPRO+NNI_TABPDR" // indice 3
	DESCRICAO := "Produto+Padrao"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NNI_FILIAL+NNI_PRODGR+NNI_CODPRO" // indice 4
	DESCRICAO := "Grupo+Produto"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/

Return( Nil )

/*==============================================================================*/

/** {Protheus.doc} AjustaSX3
Função para compatibilizar o dicionario de campos da tabela NNI

@param: 	Nil
@author: 	Agroindustria
@since: 	22/09/2015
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
/*Inicio da gravacao dos campos da tabela NNI*/
cAlias := "NNI"
dbGoTop()
If dbSeek(cAlias)
	While .Not. Eof() .And. X3_ARQUIVO = cAlias
		cCampo := "NNI_CODIGO | NNI_DESCRI | NNI_CODPRO | NNI_DATINI | NNI_DATFIM"
		If AllTrim(X3_CAMPO) $ cCampo
			If RLock()
				X3_USADO   := cUsadoObr
				X3_RESERV  := cReservObr
			EndIf
		EndIf
		cCampo := "NNI_DESPRO | "
		If AllTrim(X3_CAMPO) $ cCampo
			If RLock()
				X3_USADO   := cUsadoOpc
				X3_RESERV  := cReservOpc
			EndIf
		EndIf
		dbSkip()
	EndDo
EndIf

/*------------------------------------------------------------------------------*/
cCampo := "NNI_TABPDR"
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
	X3_CAMPO   := "NNI_TABPDR"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Tab. Desc. Pad."
	X3_DESCRIC := "Tabela Desconto Padrão Produto"
	X3_RELACAO := "'2'"
	X3_BROWSE  := "S"
	X3_VALID   := "Pertence('12')"
	X3_CBOX    := "1=Sim;2=Não"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()

/*------------------------------------------------------------------------------*/
cCampo := "NNI_PRODGR"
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
	X3_CAMPO   := "NNI_PRODGR"
	X3_TIPO    := "C"
	X3_TAMANHO := 4
	X3_TITULO  := "Grupo"
	X3_DESCRIC := "Grupo de Produto"
	X3_BROWSE  := "S"
	X3_VISUAL  := "A"
	X3_CONTEXT := "R"
	X3_VALID   := "ExistCpo('SBM')"
	X3_F3	   := "SBM"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()

/*------------------------------------------------------------------------------*/
cCampo := "NNI_QLDANA"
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
	X3_CAMPO   := "NNI_QLDANA"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "BlQ.Qlidade?"
	X3_DESCRIC := "BlQ.Qlidade?"
	X3_RELACAO := "'1'"
	X3_BROWSE  := "N"
	X3_VISUAL  := "A"
	X3_CONTEXT := "R"
	X3_VALID   := "Pertence('12')"
	X3_CBOX    := "1=Não;2=Entrada;3=Saída;4=Entrada/Saída"	 
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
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
