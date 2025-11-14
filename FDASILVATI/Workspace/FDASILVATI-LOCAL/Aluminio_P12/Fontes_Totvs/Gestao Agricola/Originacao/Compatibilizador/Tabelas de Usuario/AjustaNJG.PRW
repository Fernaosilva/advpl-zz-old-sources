#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaNJG()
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
cAlias := "NJG"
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
	CHAVE     := "NJG_FILIAL+NJG_CODAMO+NJG_ITEM"
	DESCRICAO := "Codigo"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NJG_FILIAL+NJG_CODAMO+NJG_CODDES"
	DESCRICAO := "Codigo+Cod.I.T.D."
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
cAlias  := "NJG"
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
	X2_NOME    := "Itens da Amostra Avulsa"
	X2_MODO    := "E"
	X2_MODOUN  := "E"
	X2_MODOEMP := "E"
	X2_UNICO   := "NJG_FILIAL+NJG_CODAMO+NJG_ITEM"
dbUnLock()
If lApagarMV
	TCDelFile(cTabela)
EndIf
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
cAlias := "NJG"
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
	X3_CAMPO   := "NJG_FILIAL"
	X3_TIPO    := "C"
	X3_TAMANHO := FwSizeFilial()
	X3_TITULO  := "Filial"
	X3_DESCRI  := "Filial"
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
	X3_CAMPO   := "NJG_CODAMO"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Codigo"
	X3_DESCRI  := "Codigo da Amostra"
	X3_F3      := "NJF"
	X3_VALID   := "ExistCpo('NJF')"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoKey
	X3_RESERV  := cReservKey
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJG_ITEM"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "Item"
	X3_DESCRI  := "Item Sequencial"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJG_CODDES"
	X3_TIPO    := "C"
	X3_PROPRI  := "S"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Cod.I.T.D."
	X3_DESCRI  := "Codigo do Desconto"
	X3_F3      := "NNH"
	X3_VALID   := "ExistCpo('NNH')"
	X3_TRIGGER := "S"
	X3_BROWSE  := "S"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJG_DESDES"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "NNH_DESCRI" )[ 1 ]
	X3_PICTURE := "@!"
	X3_TITULO  := "Des.I.T.D."
	X3_DESCRI  := "Descricao do Desconto"
	X3_INIBRW  := "POSICIONE('NNH',1,XFILIAL('NNH')+NJG->NJG_CODDES,'NNH_DESCRI')"
	X3_RELACAO := "IF(!INCLUI,POSICIONE('NNH',1,XFILIAL('NNH')+NJG->NJG_CODDES,'NNH_DESCRI'),' ')"
	X3_VISUAL  := "V"
	X3_CONTEXT := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJG_PERDES"
	X3_TIPO    := "N"
	X3_TAMANHO := 6
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999.99"
	X3_TITULO  := "Percentual"
	X3_DESCRI  := "Percentual de Classificacao"
	X3_VALID   := "M->NJG_PERDES>=0.And.M->NJG_PERDES<=100.And.OGA180ATUG()"
	X3_F3      := "NNKC"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJG_READES"
	X3_TIPO    := "N"
	X3_TAMANHO := 6
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999.99"
	X3_TITULO  := "% Desc"
	X3_DESCRIC := "Percentual de Desconto"
	X3_VALID   := "(M->NJG_PERDES>=0.And.M->NJG_PERDES<=100)"
	X3_TRIGGER := "S"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJG_QTDDES"
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Quantidade"
	X3_DESCRI  := "Quantidade Descontada"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJG_DESRES"
	X3_TIPO    := "C"
	X3_TAMANHO := 40	
	X3_TITULO  := "Des Resultado"
	X3_DESCRIC := "Descrição Resultado"
	X3_VISUAL  := "V"
	X3_CONTEXT := "V"	
	X3_BROWSE  := "S"
	X3_RELACAO := "If(Inclui,' ',Posicione('NNK',1,xFilial('NNK')+NJG->(NJG_CODDES+NJG_ITEM),'NNK_DESRES'))"                                                     
	X3_INIBRW  := "Posicione('NNK',1,xFilial('NNK')+NJG->(NJG_CODDES+M->NJG_ITEM),'NNK_DESRES')"    
	X3_PROPRI  := "S"
	X3_PICTURE	:= "@!"	
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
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
@since: 	08/06/2010
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSX7()
Local cAlias := ""

/*==============================================================================*/
cAlias := "NJG_"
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
	X7_CAMPO   := "NJG_CODDES"
	X7_SEQUENC := "001"
	X7_REGRA   := "NNH->NNH_DESCRI"
	X7_CDOMIN  := "NJG_DESDES"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NNH"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NNH')+M->NJG_CODDES"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJG_PERDES"
	X7_SEQUENC := "001"
	X7_REGRA   := "NNK->NNK_DESRES"
	X7_CDOMIN  := "NJG_DESRES"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NNK"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NNK')+FwFldGet('NJF_TABELA')+M->NJG_CODDES+M->NJG_ITEM"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/

Return( Nil )