#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaNKH()
/*
---NÃO RETIRAR
*Necessário a inserção desse DUMMY para a versão TDS 11.3, e também para a consulta de funções no RPO. 
*/
Return NIL

/** {Protheus.doc} AjustaSIX
Função para compatibilizar o dicionario de indices da tabela

@param: 	Nil
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		SIGAAGR - Originação de Grãos , em substituição pela tabela NNU
*/
Static Function AjustaSIX()
Local cAlias := ""
Local cOrdem := ""

/*==============================================================================*/
cAlias := "NKH"
cOrdem := "0"
dbGoTop()
If dbSeek(cAlias)
	While .Not. Eof() .And. INDICE = cAlias
		If PROPRI <> "U"
			If RLock()
				dbDelete()
				dbUnLock()
			endif
		EndIf
		dbSkip()
	EndDo
EndIf
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NKH_FILIAL+NKH_CODCTR+NKH_ITEM"
	DESCRICAO := "Codigo+Item"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/

Return( Nil )


/** {Protheus.doc} AjustaSX2
Função para compatibilizar o dicionario de tabelas

@param: 	Nil
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSX2()
Local cAlias  := ""
Local cTabela := ""
Local cModo	:= "E"
Local cModoUN := "E"
Local cModoEMP:= "E"

/*==============================================================================*/
cAlias  := "NKH"
cTabela := cAlias + cGrupo + "0"
dbGoTop()
If dbSeek(cAlias)
	cModo   := X2_MODO
	cModoUN := X2_MODOUN
	cModoEMP:= X2_MODOEMP

	If RLock()
		dbDelete()
		dbUnLock()
	EndIf
EndIf
dbAppend()
	X2_CHAVE   := cAlias
	X2_ARQUIVO := cTabela
	X2_NOME    := "Previsão Fiscal do Contrato"
	X2_MODO    := cModo
	X2_MODOUN  := cModoUN
	X2_MODOEMP := cModoEMP
	X2_UNICO   := "NKH_FILIAL+NKH_CODCTR+NKH_ITEM"
dbUnLock()
If lApagarMV
   	TCDelFile(cTabela)
EndIf
/*==============================================================================*/

Return( Nil )


/** {Protheus.doc} AjustaSX3
Função para compatibilizar o dicionario de campos da tabela

@param: 	Nil
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		SIGAAGR - Originação de Grãos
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
cAlias := "NKH"
cOrdem := "00" 
dbGoTop()
If dbSeek(cAlias)
	While .Not. Eof() .And. X3_ARQUIVO = cAlias
		If X3_PROPRI <> "U"
			If RLock()
				dbDelete()
				dbUnLock()
			Endif
		EndIf
		dbSkip()
	EndDo
EndIf
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKH_FILIAL"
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
	X3_CAMPO   := "NKH_CODCTR"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Codigo"
	X3_DESCRIC := "Codigo do Contrato"
	X3_F3      := "NJR"
	X3_PROPRI  := "S"
	X3_VALID   := "ExistCpo('NJR')"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoKey
	X3_RESERV  := cReservKey
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKH_ITEM"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "Item"
	X3_DESCRIC := "Item da Previsão"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoKey
	X3_RESERV  := cReservKey
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKH_CODIMP"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_TITULO  := "Cod. Imp."
	X3_DESCRIC := "Codigo do Imposto"
	X3_BROWSE  := "S"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKH_DESIMP"
	X3_TIPO    := "C"
	X3_TAMANHO := 20
	X3_TITULO  := "Des. Imp."
	X3_DESCRIC := "Descricao do Imposto"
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
	X3_CAMPO   := "NKH_VLRBAS"
	X3_TIPO    := "N"
	X3_PROPRI  := "S"
	X3_TAMANHO := 14
	X3_DECIMAL := 2
	X3_PICTURE := "@E 99,999,999,999.99"
	X3_TITULO  := "Val. Bas."
	X3_DESCRIC := "Valor da Base do Imposto"
	X3_BROWSE  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKH_VLRALQ"
	X3_TIPO    := "N"
	X3_TAMANHO := 14
	X3_DECIMAL := 2
	X3_PICTURE := "@E 99,999,999,999.99"
	X3_TITULO  := "Val. Aliq."
	X3_DESCRIC := "Valor da Aliquota do Imposto"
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
	X3_CAMPO   := "NKH_VLRIMP"
	X3_TIPO    := "N"
	X3_TAMANHO := 14
	X3_DECIMAL := 2
	X3_PICTURE := "@E 99,999,999,999.99"
	X3_TITULO  := "Val. Imp."
	X3_DESCRIC := "Valor do Imposto"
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


/** {Protheus.doc} AjustaSXA
Função para compatibilizar o dicionario de grupos dos campos da tabela

@param: 	Nil
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSXA()
Local cAlias := ""
Local cOrdem := ""

/*==============================================================================*/
cAlias := "NKH"
cOrdem := "0" 
dbGoTop()
If dbSeek(cAlias)
	While .Not. Eof() .And. XA_ALIAS = cAlias
		If XA_PROPRI <> "U"
			If RLock()
				dbDelete()
				dbUnLock()
			endif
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