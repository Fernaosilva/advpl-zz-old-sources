#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaNNW()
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
cAlias := "NNW"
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
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NNW_FILIAL+NNW_CODCTR+NNW_SEQ"
	DESCRICAO := "Codigo+Seq."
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
Local cAlias  	:= ""
Local cTabela 	:= ""
Local cModo		:='E'
Local cModoUN		:='E'
Local cModoEMP	:='E'
/*==============================================================================*/
cAlias  := "NNW"
cTabela := cAlias+cGrupo+"0"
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
	X2_NOME    := "Alteração do Contrato"
	X2_MODO    := cModo
	X2_MODOUN  := cModoUN
	X2_MODOEMP := cModoEMP
	X2_UNICO   := "NNW_FILIAL+NNW_CODCTR+NNW_SEQ"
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
cAlias := "NNW"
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
	X3_CAMPO   := "NNW_FILIAL"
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
	X3_CAMPO   := "NNW_CODCTR"
	X3_TIPO    := TamSx3('NJR_CODCTR')[3]
	X3_TAMANHO := TamSx3('NJR_CODCTR')[1]
	X3_PICTURE := fGetMask('NJR_CODCTR')
	X3_TITULO  := "Codigo"
	X3_DESCRIC := "Codigo do Contrato"
	X3_F3      := "NJR"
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
	X3_CAMPO   := "NNW_SEQ"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_PROPRI  := "S"
	X3_TITULO  := "Sequencia"
	X3_DESCRIC := "Sequencia da Alteracao"
	X3_VALID   := "ExistChav('NNW',M->NNW_CODCTR+M->NNW_SEQ)"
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
	X3_CAMPO   := "NNW_TIPO"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Tipo"
	X3_DESCRIC := "Tipo da Alteração"
	X3_VALID   := "Pertence('12')"
	X3_CBOX    := "1=Aditação;2=Supressão"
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
	X3_CAMPO   := "NNW_DATA"
	X3_TIPO    := "D"
	X3_TAMANHO := 8
	X3_TITULO  := "Data"
	X3_DESCRIC := "Data da Alteração"
	X3_RELACAO := "dDataBase"
	X3_VISUAL  := "V"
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
	X3_CAMPO   := "NNW_QTDALT"
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999,999.99"
	X3_TITULO  := "Qtd. Alt."
	X3_DESCRIC := "Quantidade da Alteracao"
	X3_VALID   := "Positivo()"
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
	X3_CAMPO   := "NNW_STATUS"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Status"
	X3_DESCRIC := "Status da Alteração do Contrato"
	X3_RELACAO := "'1'"
	X3_VALID   := "Pertence('12')"
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_CBOX    := "1=Previsto;2=Confirmado"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NNW_CODMTV"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "Motivo"
	X3_DESCRIC := "Código do Motivo"
	X3_F3      := "NNQ"
	X3_VALID   := "ExistCpo('NNQ')"
	X3_BROWSE  := "S"
	X3_FOLDER  := "1"
	X3_PROPRI  := "S"
	X3_TRIGGER := "S"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NNW_DESMTV"
	X3_TIPO    := "C"
	X3_TAMANHO := 40
	X3_PICTURE := "@!"
	X3_TITULO  := "Desc. Motivo"
	X3_DESCRIC := "Descrição do Motivo da Alteração"
	X3_RELACAO := "If (Inclui,' ',Posicione('NNQ',1,xFilial('NNQ')+NNW->(NNW_CODMTV),'NNQ_DESCRI'))" 
	X3_INIBRW  := "Posicione('NNQ',1,xFilial('NNQ')+NNW->(NNW_CODMTV),'NNQ_DESCRI')"
	X3_VISUAL  := "V"
	X3_CONTEXT := "V"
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
	X3_CAMPO   := "NNW_OBSERV"
	X3_TIPO    := "C"
	X3_TAMANHO := 128
	X3_PICTURE := "@!"
	X3_TITULO  := "Observação"
	X3_DESCRIC := "Observação da Alteração"
	X3_BROWSE  := "S"
	X3_PROPRI   := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
    X3_ARQUIVO := cAlias
    X3_ORDEM   := cOrdem
    X3_CAMPO   := "NNW_QUSUAR"   
    X3_TIPO    := "C"
    X3_TAMANHO := 40
    X3_TITULO  := "Usuário"
    X3_DESCRIC := "Nome Usuário"
    X3_PICTURE := "@!"
    X3_FOLDER  := "1"
    X3_BROWSE  := "S"
    X3_VISUAL  := "A"
    X3_CONTEXT := "R"    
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
cAlias := "NNW"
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
cAlias := "NNW_"
dbGoTop()
While .Not. Eof()
	If cAlias = Substr( X7_CAMPO, 1, 4 ) .And. X7_PROPRI <> "U"
		If RLock()
			dbDelete()
			dbUnLock()
		EndIf
	EndIf
	dbSkip()
EndDo
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NNW_CODMTV"
	X7_SEQUENC := "001"
	X7_REGRA   := "NNQ->NNQ_DESCRI"
	X7_CDOMIN  := "NNW_DESMTV"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NNQ"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NNQ')+M->NNW_CODMTV"
	X7_PROPRI  := "S"
dbUnLock()


Static Function fgetMask(cCampo)

	Local aAreaAtu	:= GetArea()
	Local aAreaSX3 	:= SX3->(GetArea())

	Local cPicture	:= ''

	dbSelectArea("SX3")
	SX3->(dbSetOrder(2))
	IF SX3->(dbSeek( cCampo ))
		cPicture := X3_PICTURE
	EndIF

	RestArea( aAreaSX3 )
	RestArea( aAreaAtu )

Return( cPicture )


