#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaNKR()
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
@Uso: 		SIGAAGR - Originação de Grãos
*/

Static Function AjustaSIX()
Local cAlias := ""
Local cOrdem := ""

/*==============================================================================*/
cAlias := "NKR"
cOrdem := "0"
dbGoTop()
If dbSeek(cAlias)
	While .Not. Eof() .And. INDICE = cAlias
		If PROPRI <> "U"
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
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NKR_FILIAL+NKR_CODTSE+NKR_ITETSE+NKR_ITEDES"
	DESCRICAO := "Tabela+Item Serv+Item Classif"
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
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSX2()
Local cAlias   := ""
Local cTabela  := ""
Local cModo    := ""
Local cModoUn  := ""
Local cModoEmp := ""

/*==============================================================================*/
cAlias   := "NKR"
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
	X2_NOME    := "Tarifa Por Classificação"
	X2_MODO    := cModo
	X2_MODOUN  := cModoUn
	X2_MODOEMP := cModoEmp
	X2_UNICO   := "NKR_FILIAL+NKR_CODTSE+NKR_ITETSE+NKR_ITEDES"
dbUnLock()
If lApagarCB; TCDelFile(cTabela); EndIf
/*==============================================================================*/

Return( Nil )

/** {Protheus.doc} AjustaSX3
Função para compatibilizar o dicionario de campos da tabela

@param: 	Nil
@author: 	Bruna Rocio
@since: 	21/10/2014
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
cAlias := "NKR"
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
	X3_CAMPO   := "NKR_FILIAL"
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
	X3_CAMPO   := "NKR_CODTSE"
	X3_TIPO    := "C"
	X3_TAMANHO := 4
	X3_PICTURE := "@!"
	X3_TITULO  := "CODTSE"
	X3_DESCRIC := "Código da Tabela de Serviço"
	X3_RELACAO := "NKQ->NKQ_CODTSE"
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
	X3_CAMPO   := "NKR_ITETSE"
	X3_TIPO    := "C"
	X3_PROPRI  := "S"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "Sequencia"
	X3_DESCRIC := "Sequencia da Tabela de Serviços"
	X3_RELACAO := "NKQ->NKQ_ITETSE"
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoKey
	X3_RESERV  := cReservKey
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKR_ITEDES"
	X3_TIPO    := "C"
	X3_PROPRI  := "S"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "Seq.Ana"
	X3_DESCRIC := "Sequencia Tarifa por Análise"
	X3_VISUAL  := ""
	X3_VALID   := "ExistChav('NKR',M->NKR_CODTSE+M->NKR_ITETSE+M->NKR_ITEDES)"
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
	X3_CAMPO   := "NKR_CODDES"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Desconto"
	X3_DESCRIC := "Codigo do Tipo do Desconto"
	X3_F3      := "NNH"
	X3_VALID   := "ExistCpo('NNH')"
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
	X3_CAMPO   := "NKR_DESDES"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "NNH_DESCRI" )[1]
	X3_VISUAL  := "V"
	X3_CONTEXT := "V"
	X3_INIBRW  := "Posicione('NNH',1,xFilial('NNH')+NKR->NKR_CODDES,'NNH_DESCRI')" 
	X3_RELACAO := "If (Inclui,' ',Posicione('NNH',1,xFilial('NNH')+NKR->NKR_CODDES,'NNH_DESCRI'))"
	X3_PICTURE := "@!"
	X3_TITULO  := "Desc.Desconto"
	X3_DESCRI  := "Descricao do Desconto"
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
	X3_CAMPO   := "NKR_PERINI"
	X3_TIPO    := "N"
	X3_TAMANHO := 6
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999.99"
	X3_TITULO  := "% Inicial"
	X3_DESCRIC := "% Inicial"
	X3_VISUAL  := ""
	X3_BROWSE  := "S"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKR_PERFIM"
	X3_TIPO    := "N"
	X3_TAMANHO := 6
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999.99"
	X3_TITULO  := "% Final"
	X3_DESCRIC := "% Final"
	X3_VISUAL  := ""
	X3_BROWSE  := "S"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKR_VALTAR"
	X3_TIPO    := "N"
	X3_TAMANHO := 15
	X3_DECIMAL := 5
	X3_PICTURE := "@E 999,999,999.99999"
	X3_TITULO  := "Valor Tarifa"
	X3_DESCRIC := "Valor Tarifa"
	X3_WHEN    := "OGA135IWHEN()"
	X3_BROWSE  := "S"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKR_PERRET"
	X3_TIPO    := "N"
	X3_TAMANHO := 9
	X3_DECIMAL := 5
	X3_PICTURE := "@E 999.99999"
	X3_TITULO  := "Perc Ret"
	X3_DESCRIC := "Percentual de Retenção"
	X3_WHEN    := "OGA135IWHEN()"
	X3_BROWSE  := "S"
	X3_FOLDER  := "2"
	X3_PROPRI  := "S"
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
@author: 	Bruna Rocio
@since: 	21/10/2014
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSX7()

Local cAlias  := ""
Local lTabPDR := .t.

/*==============================================================================*/
cAlias := "NKR_"
dbGoTop()
While .Not. Eof()
	If cAlias = Substr( X7_CAMPO, 1, 4 )
		If X7_PROPRI <> "U"
			If RLock()
				dbDelete()
				dbUnLock()
			Endif
		EndIf
	EndIf
	dbSkip()
EndDo
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NKR_CODDES"
	X7_SEQUENC := "001"
	X7_REGRA   := "NNH->NNH_DESCRI"
	X7_CDOMIN  := "NKR_DESDES"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NNH"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NNH')+M->NKR_CODDES"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/

Return( Nil )


/** {Protheus.doc} AjustaSXA
Função para compatibilizar o dicionario de grupos dos campos da tabela

@param: 	Nil
@author: 	Bruna Rocio
@since: 	21/10/2014
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSXA()
Local cAlias := ""
Local cOrdem := ""

/*==============================================================================*/
cAlias := "NKR"
cOrdem := "0" 
dbGoTop()
If dbSeek(cAlias)
	While .Not. Eof() .And. XA_ALIAS = cAlias
		If XA_PROPRI <> "U"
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
@since: 	21/10/2014
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSXB()
Local cAlias := ""

/*==============================================================================*/
cAlias := "NKR   "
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
	XB_DESCRI := "Tarifa por Resultado de Análise"
	XB_CONTEM := "NKR"
dbUnLock()

dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "2"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := "Cod Serv"
	XB_CONTEM := ""
dbUnLock()

dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "2"
	XB_SEQ    := "01"
	XB_COLUNA := "02"
	XB_DESCRI := "Item"
	XB_CONTEM := ""
dbUnLock()

dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "2"
	XB_SEQ    := "01"
	XB_COLUNA := "03"
	XB_DESCRI := "Item Tar"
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
	XB_DESCRI := "Cod Serv"
	XB_CONTEM := "NKR_CODTSE"
dbUnLock()

dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "02"
	XB_DESCRI := "Descricao"
	XB_CONTEM := "NKR_DESTSE"
dbUnLock()

dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "03"
	XB_DESCRI := "Dt Inicial"
	XB_CONTEM := "NKR_DATINI"
dbUnLock()

dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "04"
	XB_DESCRI := "Dt Final"
	XB_CONTEM := "NKR_DATFIM"
dbUnLock()

dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "5"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := ""
	XB_CONTEM := "NKR_CODTSE"
dbUnLock()

dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "5"
	XB_SEQ    := "01"
	XB_COLUNA := "02"
	XB_DESCRI := ""
	XB_CONTEM := "NKR_ITETSE"
dbUnLock()

dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "5"
	XB_SEQ    := "01"
	XB_COLUNA := "03"
	XB_DESCRI := ""
	XB_CONTEM := "NKR_ITEDES"
dbUnLock()
//==============================================================================

Return( Nil )
