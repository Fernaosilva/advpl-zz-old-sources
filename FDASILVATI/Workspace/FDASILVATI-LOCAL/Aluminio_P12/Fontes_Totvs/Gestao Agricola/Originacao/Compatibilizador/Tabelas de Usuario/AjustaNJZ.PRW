#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaNJZ()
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
cAlias := "NJZ"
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
	CHAVE     := "NJZ_FILIAL+NJZ_CODTAB+NJZ_CODDEL+NJZ_ITEML+NJZ_CODDEC+NJZ_ITEMC"
	DESCRICAO := "Tabela+Cd.Ds.Ln.+It.Ds.Ln..+Cd.Ds.Cl.+It.Ds.Cl."
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NJZ_FILIAL+NJZ_CODTAB+Str(NJZ_VALOR)"
	DESCRICAO := "Tabela+Valor"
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
cAlias   := "NJZ"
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
	X2_NOME    := "Matriz de Descontos"
	X2_MODO    := cModo
	X2_MODOUN  := cModoUn
	X2_MODOEMP := cModoEmp
	X2_UNICO   := "NJZ_FILIAL+NJZ_CODTAB+NJZ_CODDEL+NJZ_ITEML+NJZ_CODDEC+NJZ_ITEMC"
dbUnLock()
If lApagarCB; TCDelFile( cTabela ); EndIf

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
cAlias := "NJZ"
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
	X3_CAMPO   := "NJZ_FILIAL"
	X3_TIPO    := "C"
	X3_TAMANHO := FwSizeFilial()
	X3_TITULO  := "Filial"
	X3_DESCRIC  := "Filial"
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
	X3_CAMPO   := "NJZ_CODTAB"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Tabela"
	X3_DESCRIC  := "Codigo da Tabela"
	X3_F3      := "NNI   "
	X3_VALID   := "ExistCpo('NNI')"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoChv
	X3_RESERV  := cReservChv
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJZ_CODDEL"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Cd.Ds.Ln."
	X3_DESCRIC  := "Codigo do Desconto da Linha"
	X3_F3      := "NNH   "
	X3_VALID   := "ExistCpo('NNH')"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoChv
	X3_RESERV  := cReservChv
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJZ_ITEML"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "It.Ds.Ln."
	X3_DESCRIC  := "Item do Desconto da Linha"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoChv
	X3_RESERV  := cReservChv
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJZ_CODDEC"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Cd.Ds.Cl."
	X3_DESCRIC  := "Codigo do Desconto da Coluna"
	X3_F3      := "NNH   "
	X3_VALID   := "ExistCpo('NNH')"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoChv
	X3_RESERV  := cReservChv
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJZ_ITEMC"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "It.Ds.Cl."
	X3_DESCRIC  := "Item do Desconto da Coluna"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoChv
	X3_RESERV  := cReservChv
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJZ_VALOR"
	X3_TIPO    := "N"
	X3_TAMANHO := 3
	X3_PICTURE := "@E 999"
	X3_TITULO  := "Valor"
	X3_DESCRIC  := "Valor na Matriz"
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
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSXA()
Local cAlias := ""
Local cOrdem := ""

/*==============================================================================*/
cAlias := "NJZ"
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