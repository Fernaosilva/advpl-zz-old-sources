#INCLUDE "Protheus.ch"
/*
@param : 	Nil
@author: 	Equipe Agroindústria 
@since : 	17/03/2016
@Uso   :	SIGAAGR - Originação de Grãos
*/

Function AjustaNKK()
	/*
	---NÃO RETIRAR
	*Necessário a inserção desse DUMMY para a versão TDS 11.3, e também para a consulta de funções no RPO. 
	*/
Return NIL

/** {Protheus.doc} AjustaSIX
Função para compatibilizar o dicionario de indices da tabela

@param: 	Nil
@author: 	Equipe Agroindústria 
@since : 	17/03/2016
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSIX()
	Local cAlias := ""
	Local cOrdem := ""

	/*==============================================================================*/
	cAlias := "NKK"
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
	CHAVE     := "NKK_FILIAL+NKK_OPOR+NKK_ITOPOR+NKK_ITEM"
	DESCRICAO := "Cod.OP/OR+Item OP/OR+Item"
	PROPRI    := "S"
	SHOWPESQ  := "S"
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NKK_FILIAL+NKK_TABLQD+NKK_CHVTIT"
	DESCRICAO := "Tab. Titulo+Chv.Titulo"
	PROPRI    := "S"
	SHOWPESQ  := "S"
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NKK_FILIAL+NKK_CODROM+NKK_ITEROM"
	DESCRICAO := "Romaneio+Item Rom."
	PROPRI    := "S"
	SHOWPESQ  := "S"
	dbUnLock()
	/*==============================================================================*/

Return( Nil )


/** {Protheus.doc} AjustaSX2
Função para compatibilizar o dicionario de tabelas

@param: 	Nil
@author: 	Equipe Agroindústria 
@since: 	10/06/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSX2()
	Local cAlias  	:= ""
	Local cTabela 	:= ""
	Local cModo		:= "E"
	Local cModoUN 	:= "E"
	Local cModoEMP	:= "E"

	/*==============================================================================*/
	cAlias  := "NKK"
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
	X2_NOME    := "Liquidações da OP/OR"
	X2_MODO    := cModo
	X2_MODOUN  := cModoUN
	X2_MODOEMP := cModoEMP
	X2_UNICO   := "NKK_FILIAL+NKK_OPOR+NKK_ITOPOR+NKK_ITEM"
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
@since: 	10/06/2015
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
	cAlias := "NKK"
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
	X3_CAMPO   := "NKK_FILIAL"
	X3_TIPO    := "C"
	X3_TAMANHO := FwSizeFilial()
	X3_TITULO  := "Filial"
	X3_DESCRIC := "Filial"
	X3_GRPSXG  := "033"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoNao
	X3_RESERV  := cReservNao
	X3_ORTOGRA := "N"
	X3_IDXFLD  := "N"
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKK_OPOR"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Cod.OP/OR"
	X3_DESCRIC := "Código de OP/OR"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_VISUAL  := "A"
	X3_CONTEXT := "R" 
	X3_USADO   := cUsadoChv
	X3_RESERV  := cReservChv
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKK_ITOPOR"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "E2_PARCELA" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Item OP/OR"
	X3_DESCRIC := "Item OP/OR Origem Lqdação"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_VISUAL  := "A"
	X3_CONTEXT := "R" 
	X3_USADO   := cUsadoChv
	X3_RESERV  := cReservChv
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKK_ITEM"
	X3_TIPO    := "C"
	X3_TAMANHO := 4
	X3_PICTURE := "@!"
	X3_TITULO  := "Item"
	X3_DESCRIC := "Sequência Título Lqd"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_VISUAL  := "A"
	X3_CONTEXT := "R" 
	X3_USADO   := cUsadoChv
	X3_RESERV  := cReservChv
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKK_CODROM"
	X3_TIPO    := "C"
	X3_TAMANHO := 10
	X3_PICTURE := "@!"
	X3_TITULO  := "Romaneio"
	X3_DESCRIC := "Romaneio Ref.  Liquição"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_VISUAL  := "A"
	X3_CONTEXT := "R" 
	X3_USADO   := cUsadoChv
	X3_RESERV  := cReservChv
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKK_ITEROM"
	X3_TIPO    := "C"
	X3_TAMANHO := 2
	X3_PICTURE := "@!"
	X3_TITULO  := "Item Rom."
	X3_DESCRIC := "Item do Romaneio"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_VISUAL  := "A"
	X3_CONTEXT := "R" 
	X3_USADO   := cUsadoChv
	X3_RESERV  := cReservChv
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKK_VRLQDF"
	X3_TIPO    := "N"
	X3_TAMANHO := 14
	X3_DECIMAL := 2
	X3_PICTURE := "@E 99,999,999,999.99"
	X3_TITULO  := "Vr.Fixad.Lqd"
	X3_DESCRIC := "Vr.Fixado Liquidado"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_VISUAL  := "A"
	X3_CONTEXT := "R" 
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKK_FRELQD"
	X3_TIPO    := "N"
	X3_TAMANHO := 14
	X3_DECIMAL := 2
	X3_PICTURE := "@E 99,999,999,999.99"
	X3_TITULO  := "Vr.Frete.Lqd"
	X3_DESCRIC := "Vr.Frete Liquidado"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_VISUAL  := "A"
	X3_CONTEXT := "R" 
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKK_SEGLQD"
	X3_TIPO    := "N"
	X3_TAMANHO := 14
	X3_DECIMAL := 2
	X3_PICTURE := "@E 99,999,999,999.99"
	X3_TITULO  := "Vr.Segur.Lqd"
	X3_DESCRIC := "Vr.Seguro Liquidado"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_VISUAL  := "A"
	X3_CONTEXT := "R" 
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKK_DSPLQD"
	X3_TIPO    := "N"
	X3_TAMANHO := 14
	X3_DECIMAL := 2
	X3_PICTURE := "@E 99,999,999,999.99"
	X3_TITULO  := "Vr.Despe.Lqd"
	X3_DESCRIC := "Vr.Despesa Liquidado"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_VISUAL  := "A"
	X3_CONTEXT := "R" 
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKK_SLDTIT"
	X3_TIPO    := "N"
	X3_TAMANHO := 16
	X3_DECIMAL := 2
	X3_PICTURE := "@E 99,999,999,999.99"
	X3_TITULO  := "Sldo Título"
	X3_DESCRIC := "Saldo do Título"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_VISUAL  := "A"
	X3_CONTEXT := "R" 
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKK_SLDFIX"
	X3_TIPO    := "N"
	X3_TAMANHO := 16
	X3_DECIMAL := 2
	X3_PICTURE := "@E 99,999,999,999.99"
	X3_TITULO  := "Sld.Fxdo.Tit"
	X3_DESCRIC := "Sld.Fixado Antes Lqd"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_VISUAL  := "A"
	X3_CONTEXT := "R" 
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKK_SLDFRE"
	X3_TIPO    := "N"
	X3_TAMANHO := 16
	X3_DECIMAL := 2
	X3_PICTURE := "@E 99,999,999,999.99"
	X3_TITULO  := "Sldo Frete"
	X3_DESCRIC := "Sld.Frete Antes Lqd"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_VISUAL  := "A"
	X3_CONTEXT := "R" 
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKK_SLDSEG"
	X3_TIPO    := "N"
	X3_TAMANHO := 16
	X3_DECIMAL := 2
	X3_PICTURE := "@E 99,999,999,999.99"
	X3_TITULO  := "Sldo Seguro"
	X3_DESCRIC := "Sld.Seguro Antes Lqd"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_VISUAL  := "A"
	X3_CONTEXT := "R" 
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKK_SLDDSP"
	X3_TIPO    := "N"
	X3_TAMANHO := 16
	X3_DECIMAL := 2
	X3_PICTURE := "@E 99,999,999,999.99"
	X3_TITULO  := "Sldo Despesa"
	X3_DESCRIC := "Sld.Despesa Antes Lqd"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_VISUAL  := "A"
	X3_CONTEXT := "R" 
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKK_ACRESC"
	X3_TIPO    := "N"
	X3_TAMANHO := 16
	X3_DECIMAL := 2
	X3_PICTURE := "@E 99,999,999,999.99"
	X3_TITULO  := "Acréscimo"
	X3_DESCRIC := "Vr.Acréscimo na Lqd"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_VISUAL  := "A"
	X3_CONTEXT := "R" 
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKK_DECRES"
	X3_TIPO    := "N"
	X3_TAMANHO := 16
	X3_DECIMAL := 2
	X3_PICTURE := "@E 99,999,999,999.99"
	X3_TITULO  := "Decrescimo"
	X3_DESCRIC := "Vr.Decrescimo na Lqd"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_VISUAL  := "A"
	X3_CONTEXT := "R" 
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKK_TABORG"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "Tb.Org.Tít"
	X3_DESCRIC := "Tab.Origem Tít.NNC/NKC"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_VISUAL  := "A"
	X3_CONTEXT := "R" 
	X3_USADO   := cUsadoChv
	X3_RESERV  := cReservChv
	dbUnLock()
/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKK_CPOORG"
	X3_TIPO    := "C"
	X3_TAMANHO := 200
	X3_PICTURE := "@!"
	X3_TITULO  := "Cpo.Org.Tit."
	X3_DESCRIC := "Cpos Ref.Chv.Org.Tít."
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_VISUAL  := "A"
	X3_CONTEXT := "R" 
	X3_USADO   := cUsadoChv
	X3_RESERV  := cReservChv
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKK_CHVORG"
	X3_TIPO    := "C"
	X3_TAMANHO := 200
	X3_PICTURE := "@!"
	X3_TITULO  := "Chv.Org.Tít"
	X3_DESCRIC := "Chv.Tab.Origem Título"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_VISUAL  := "A"
	X3_CONTEXT := "R" 
	X3_USADO   := cUsadoChv
	X3_RESERV  := cReservChv
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKK_TABLQD"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "Tab.Título"
	X3_DESCRIC := "Tab. do Título Liquidado"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_VISUAL  := "A"
	X3_CONTEXT := "R" 
	X3_USADO   := cUsadoChv
	X3_RESERV  := cReservChv
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKK_CPOTIT"
	X3_TIPO    := "C"
	X3_TAMANHO := 200
	X3_PICTURE := "@!"
	X3_TITULO  := "Cpo.Título"
	X3_DESCRIC := "Cpos.Ref.Chv.Tít."
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_VISUAL  := "A"
	X3_CONTEXT := "R" 
	X3_USADO   := cUsadoChv
	X3_RESERV  := cReservChv
	dbUnLock()
	/*==============================================================================*/
	cOrdem := Soma1(cOrdem)
	dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKK_CHVTIT"
	X3_TIPO    := "C"
	X3_TAMANHO := 200
	X3_PICTURE := "@!"
	X3_TITULO  := "Chv.Título"
	X3_DESCRIC := "Chv. do Titulo"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_VISUAL  := "A"
	X3_CONTEXT := "R" 
	X3_USADO   := cUsadoChv
	X3_RESERV  := cReservChv
	dbUnLock()

	TcInternal( 25, "CLOB" )
	X31UpdTable( cAlias )
	If __GetX31Error()
		Alert( __GetX31Trace() )
	EndIf
	TcInternal( 25, "OFF" )
	/*==============================================================================*/

Return( Nil )