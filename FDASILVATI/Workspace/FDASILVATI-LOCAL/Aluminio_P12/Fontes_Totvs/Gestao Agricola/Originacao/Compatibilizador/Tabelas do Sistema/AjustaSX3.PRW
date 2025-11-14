#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/
Function OGAjusSX3()
/*
---NÃO RETIRAR
*Necessário a inserção desse DUMMY para a versão TDS 11.3, e também para a consulta de funções no RPO. 
*/
Return NIL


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
Local cUsadoChv  := ""
Local cReservChv := ""
Local cUsadoObr  := ""
Local cReservObr := ""
Local cUsadoOpc  := ""
Local cReservOpc := "" 
Local cAlias     := ""
Local cOrdem     := ""
Local cCampo	 := ""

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
/*Inicio da gravacao dos campos da tabela SC5*/
cAlias := "SC5"
cOrdem := "00"
cCampo := "C5_CODROM"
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
	X3_ARQUIVO	:= cAlias
	X3_ORDEM	:= cOrdem
	X3_CAMPO	:= cCampo
	X3_TIPO	:= "C"
	X3_TAMANHO	:= 10
	X3_TITULO	:= "Romaneio"
	X3_DESCRI	:= "Codigo do Romaneio"
	X3_BROWSE	:= "N"
	X3_CONTEXT	:= "R"
	X3_USADO  	:= cUsadoOpc
	X3_RESERV 	:= cReservOpc
dbUnLock()
/*------------------------------------------------------------------------------*/
TcInternal( 25, 'CLOB' )
X31UpdTable( cAlias )
If __GetX31Error()
	Alert( __GetX31Trace() )
EndIf
TcInternal( 25, 'OFF' )
/*==============================================================================*/
/*==============================================================================*/
/*Inicio da gravacao dos campos da tabela SC6*/
cAlias := "SC6"
cOrdem := "00"
cCampo := "C6_CTROG"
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
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_TITULO  := "Ctr. Orig."
	X3_DESCRIC := "Contrato Originacao"
	X3_F3      := "NJR001"
	X3_VALID   := "ExistCpo('NJR')"
	X3_BROWSE  := "N"
	X3_CONTEXT := "R"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := "00"
cCampo := "C6_CODROM"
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
	X3_ARQUIVO	:= cAlias
	X3_ORDEM	:= cOrdem
	X3_CAMPO	:= cCampo
	X3_TIPO	:= "C"
	X3_TAMANHO	:= 10
	X3_TITULO	:= "Romaneio"
	X3_DESCRI	:= "Codigo do Romaneio"
	X3_BROWSE	:= "N"
	X3_CONTEXT	:= "R"
	X3_USADO  	:= cUsadoOpc
	X3_RESERV 	:= cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := "00"
cCampo := "C6_ITEROM"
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
	X3_ARQUIVO	:= cAlias
	X3_ORDEM	:= cOrdem
	X3_CAMPO	:= cCampo
	X3_TIPO	:= "C"
	X3_TAMANHO	:= 2
	X3_TITULO	:= "Item.Rom"
	X3_DESCRI	:= "Item do Romaneio"
	X3_BROWSE	:= "N"
	X3_CONTEXT	:= "R"
	X3_USADO  	:= cUsadoOpc
	X3_RESERV 	:= cReservOpc
dbUnLock()
/*------------------------------------------------------------------------------*/
cOrdem := "00"
cCampo := "C6_CODSAF"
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
	X3_TIPO    := "C"
	X3_TAMANHO := 15
	X3_TITULO  := "Cód. Safra"
	X3_DESCRIC := "Safra para o Produto"
	X3_F3      := "NJU"
	X3_VALID   := "Vazio().Or.ExistCpo('NJU')"
	X3_BROWSE  := "N"
	X3_CONTEXT := "R"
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
/*==============================================================================*/
/*Inicio da gravacao dos campos da tabela SD2*/
cAlias := "SD2"
cOrdem := "00"
cCampo := "D2_CTROG"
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
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_TITULO  := "Ctr. Arm."
	X3_DESCRIC := "Contrato do Armazem"
	X3_BROWSE  := "N"
	X3_VISUAL  := "V"
	X3_CONTEXT := "R"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*------------------------------------------------------------------------------*/
cOrdem := "00"
cCampo := "D2_CODROM"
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
	X3_ARQUIVO	:= cAlias
	X3_ORDEM	:= cOrdem
	X3_CAMPO	:= cCampo
	X3_TIPO	:= "C"
	X3_TAMANHO	:= 10
	X3_TITULO	:= "Romaneio"
	X3_DESCRI	:= "Codigo do Romaneio"
	X3_BROWSE	:= "N"
	X3_CONTEXT	:= "R"
	X3_USADO  	:= cUsadoOpc
	X3_RESERV 	:= cReservOpc
dbUnLock()
/*------------------------------------------------------------------------------*/
cOrdem := "00"
cCampo := "D2_ITEROM"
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
	X3_ARQUIVO	:= cAlias
	X3_ORDEM	:= cOrdem
	X3_CAMPO	:= cCampo
	X3_TIPO		:= "C"
	X3_TAMANHO	:= 2
	X3_TITULO	:= "Item.Rom"
	X3_DESCRI	:= "Item do Romaneio"
	X3_BROWSE	:= "N"
	X3_CONTEXT	:= "R"
	X3_USADO  	:= cUsadoOpc
	X3_RESERV 	:= cReservOpc
dbUnLock()
/*------------------------------------------------------------------------------*/
cOrdem := "00"
cCampo := "D2_CODSAF"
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
	X3_TIPO    := "C"
	X3_TAMANHO := 15
	X3_TITULO  := "Cód. Safra"
	X3_DESCRIC := "Safra para o Produto"
	X3_F3      := "NJU"
	X3_VALID   := "Vazio().Or.ExistCpo('NJU')"
	X3_BROWSE  := "N"
	X3_CONTEXT := "R"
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
/*==============================================================================*/
/*Inicio da gravacao dos campos da tabela SF1*/
cAlias := "SF1"
cOrdem := "00"
cCampo := "F1_CODROM"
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
	X3_ARQUIVO	:= cAlias
	X3_ORDEM	:= cOrdem
	X3_CAMPO	:= cCampo
	X3_TIPO	:= "C"
	X3_TAMANHO	:= 10
	X3_TITULO	:= "Romaneio"
	X3_DESCRI	:= "Codigo do Romaneio"
	X3_BROWSE	:= "N"
	X3_CONTEXT	:= "R"
	X3_USADO  	:= cUsadoOpc
	X3_RESERV 	:= cReservOpc
dbUnLock()
/*------------------------------------------------------------------------------*/
TcInternal( 25, 'CLOB' )
X31UpdTable( cAlias )
If __GetX31Error()
	Alert( __GetX31Trace() )
EndIf
TcInternal( 25, 'OFF' )
/*==============================================================================*/
/*==============================================================================*/
/*Inicio da gravacao dos campos da tabela SF2*/
cAlias := "SF2"
cOrdem := "00"
cCampo := "F2_CODROM"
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
	X3_ARQUIVO	:= cAlias
	X3_ORDEM	:= cOrdem
	X3_CAMPO	:= cCampo
	X3_TIPO	:= "C"
	X3_TAMANHO	:= 10
	X3_TITULO	:= "Romaneio"
	X3_DESCRI	:= "Codigo do Romaneio"
	X3_BROWSE	:= "N"
	X3_CONTEXT	:= "R"
	X3_USADO  	:= cUsadoOpc
	X3_RESERV 	:= cReservOpc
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