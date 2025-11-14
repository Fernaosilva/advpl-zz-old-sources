#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaNK3()
/*
---NÃO RETIRAR
*Necessário a inserção desse DUMMY para a versão TDS 11.3, e também para a consulta de funções no RPO. 
*/
Return NIL

/** {Protheus.doc} AjustaSIX
Função para compatibilizar o dicionario de indices da tabela

@param: 	Nil
@author: 	Agroindustria
@since: 	30/06/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSIX()
Local cAlias := ""
Local cOrdem := ""

/*==============================================================================*/
cAlias := "NK3"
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
	CHAVE     := "NK3_FILIAL+NK3_CODIGO+NK3_ITEM"
	DESCRICAO := "Ordem trans.+Item Ord.Tra"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/

Return( Nil )


/** {Protheus.doc} AjustaSX2
Função para compatibilizar o dicionario de tabelas

@param: 	Nil
@author: 	Agroindustria
@since: 	30/06/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSX2()
Local cAlias   := ""
Local cTabela  := ""
Local cModo    := ""
Local cModoUn  := ""
Local cModoEmp := ""

/*==============================================================================*/
cAlias   := "NK3"
cTabela  := cAlias + cGrupo + "0"
cModo    := "E"
cModoUn  := "E"
cModoEmp := "E"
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
	X2_NOME    := "ITENS DAS ORDENS DE TRANSITO"
	X2_MODO    := cModo
	X2_MODOUN  := cModoUn
	X2_MODOEMP := cModoEmp
	X2_UNICO   := "NK3_FILIAL+NK3_CODIGO+NK3_ITEM"
dbUnLock()
If lApagarCB; TCDelFile(cTabela); EndIf
/*==============================================================================*/

Return( Nil )


/** {Protheus.doc} AjustaSX3
Função para compatibilizar o dicionario de campos da tabela

@param: 	Nil
@author: 	Agroindustria
@since: 	30/06/2015
@Uso: 		SIGAAGR - Originação de Grãos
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
Locate for X3_CAMPO = "A1_BAIRRO"
cUsadoOpc  := X3_USADO
cReservOpc := X3_RESERV

__SetX31Mode( .f. )

/*==============================================================================*/
cAlias := "NK3"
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
	X3_CAMPO   := "NK3_FILIAL"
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
	X3_CAMPO   := "NK3_CODIGO"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Ordem trans."
	X3_DESCRIC := "Ordem de transito"
	X3_VALID   := ""
	X3_RELACAO := "M->NK2_CODIGO"
	X3_BROWSE  := "S"	
	X3_VISUAL  := "V"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoKey
	X3_RESERV  := cReservKey
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
    X3_ARQUIVO := cAlias
    X3_ORDEM   := cOrdem
    X3_CAMPO   := "NK3_ITEM"
    X3_TIPO    := "C"
    X3_TAMANHO := 3
    X3_PICTURE := "@!"
    X3_TITULO  := "Item Ord.Tra"
    X3_DESCRIC := "Item Ordem de Transito"
    X3_VALID   := ""
    X3_RELACAO := ""
    X3_BROWSE  := "S"   
    X3_VISUAL  := "V"
    X3_PROPRI  := "S"
    X3_USADO   := cUsadoKey
    X3_RESERV  := cReservKey
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NK3_CODPRO"
	X3_TIPO    := "C"
	X3_TAMANHO := 15
	X3_PICTURE := "@!"
	X3_TITULO  := "Cod. Produto"
	X3_DESCRIC := "Codigo do Produto"
	X3_VALID   := "ExistCpo('SB1', M->NK3_CODPRO)"
	X3_RELACAO := ""
	X3_F3      := "SB1"
	X3_TRIGGER := "S"
	X3_BROWSE  := "S"   
	X3_VISUAL  := "A"
	X3_PROPRI  := "S"
	X3_GRPSXG  := "030"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
    X3_ARQUIVO := cAlias
    X3_ORDEM   := cOrdem
    X3_CAMPO   := "NK3_DESPRO"
    X3_TIPO    := "C"
    X3_TAMANHO := TamSX3("B1_DESC")[1]
    X3_PICTURE := "@!"
    X3_TITULO  := "Desc. Produt"
    X3_DESCRIC := "Descricao do Produto"
    X3_VALID   := ""
    X3_RELACAO := "POSICIONE('SB1',1,XFILIAL('SB1')+NK3->NK3_CODPRO,'B1_DESC')"
    X3_INIBRW  := "POSICIONE('SB1',1,XFILIAL('SB1')+NK3->NK3_CODPRO,'B1_DESC')"
    X3_F3      := ""
    X3_TRIGGER := ""
    X3_BROWSE  := "S"   
    X3_VISUAL  := "V"
    X3_CONTEXT := "V"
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
    X3_CAMPO   := "NK3_UM1PRO"
    X3_TIPO    := "C"
    X3_TAMANHO := 2
    X3_PICTURE := "@!"
    X3_TITULO  := "Unid. Medida"
    X3_DESCRIC := "Unidade de Medida"
    X3_VALID   := ""
    X3_RELACAO := ""
    X3_F3      := ""
    X3_TRIGGER := ""
    X3_BROWSE  := "S"   
    X3_VISUAL  := "V"
    X3_PROPRI  := "S"
    X3_USADO   := cUsadoOpc
    X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
    X3_ARQUIVO := cAlias
    X3_ORDEM   := cOrdem
    X3_CAMPO   := "NK3_QUANT"
    X3_TIPO    := "N"
    X3_TAMANHO := 12
    X3_DECIMAL := 2
    X3_PICTURE := "@E 999,999,999.99"
    X3_TITULO  := "Quantidade"
    X3_DESCRIC := "Quantidade"
    X3_VALID   := "Positivo()"
    X3_RELACAO := ""
    X3_F3      := ""
    X3_TRIGGER := ""
    X3_BROWSE  := "S"   
    X3_VISUAL  := "A"
    X3_PROPRI  := "S"
    X3_USADO   := cUsadoObr
    X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
    X3_ARQUIVO := cAlias
    X3_ORDEM   := cOrdem
    X3_CAMPO   := "NK3_PRECO"
	X3_TIPO    := TamSx3('D1_VUNIT')[3]
	X3_TAMANHO := TamSx3('D1_VUNIT')[1]
	X3_DECIMAL := TamSx3('D1_VUNIT')[2]	
	X3_PICTURE := fGetSx3('D1_VUNIT','X3_PICTURE')
    X3_TITULO  := "Preco Unitar"
    X3_DESCRIC := "Preco Unitario"
    X3_VALID   := "Positivo()"
    X3_RELACAO := ""
    X3_F3      := ""
    X3_TRIGGER := ""
    X3_BROWSE  := "S"   
    X3_VISUAL  := "A"
    X3_PROPRI  := "S"
    X3_USADO   := fGetSx3('D1_VUNIT','X3_USADO')
    X3_RESERV  := fGetSx3('D1_VUNIT','X3_RESERV')
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
    X3_ARQUIVO := cAlias
    X3_ORDEM   := cOrdem
    X3_CAMPO   := "NK3_TOTAL"
    X3_TIPO    := "N"
    X3_TAMANHO := 14
    X3_DECIMAL := 2
    X3_PICTURE := "@E 999,999,999.99"
    X3_TITULO  := "Valor Total"
    X3_DESCRIC := "Valor Total"
    X3_VALID   := "Positivo()"
    X3_RELACAO := ""
    X3_F3      := ""
    X3_TRIGGER := ""
    X3_BROWSE  := "S"   
    X3_VISUAL  := "V"
    X3_PROPRI  := "S"
    X3_USADO   := cUsadoOpc
    X3_RESERV  := cReservOpc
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
@author: 	Agroindustria
@since: 	30/06/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSXA()
Local cAlias := ""
Local cOrdem := ""

/*==============================================================================*/
cAlias := "NNQ"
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

/** {Protheus.doc} AjustaSX7
Função para compatibilizar o dicionario de gatilhos da tabela

@param:     Nil
@author:    Inovação - Agroindústria
@since:     08/06/2010
@Uso:       SIGAAGR - Originação de Grãos
*/
Static Function AjustaSX7()
Local cAlias := ""

/*==============================================================================*/
cAlias := "NK3_"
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
    X7_CAMPO   := "NK3_CODPRO"
    X7_SEQUENC := "001"
    X7_REGRA   := "SB1->B1_DESC"
    X7_CDOMIN  := "NK3_DESPRO"
    X7_TIPO    := "P"
    X7_SEEK    := "S"
    X7_ALIAS   := "SB1"
    X7_ORDEM   := 1
    X7_CHAVE   := 'XFILIAL("SB1")+M->NK3_CODPRO'
    X7_PROPRI  := "S"
    X7_CONDIC  := ""
dbUnLock()
/*==============================================================================*/
dbAppend()
    X7_CAMPO   := "NK3_CODPRO"
    X7_SEQUENC := "002"
    X7_REGRA   := "SB1->B1_UM"
    X7_CDOMIN  := "NK3_UM1PRO"
    X7_TIPO    := "P"
    X7_SEEK    := "N"
    X7_ALIAS   := "SB1"
    X7_ORDEM   := 1
    X7_CHAVE   := 'XFILIAL("SB1")+M->NK3_CODPRO'
    X7_PROPRI  := "S"
    X7_CONDIC  := ""
dbUnLock()



Return( Nil )
//Retorna o Vr. de Um campo da SX3,
//do Campo de referencia;
// Ex. preciso retornar o S3_usado do Cpo d1_cod
//Chamada da funcao fGetSx3('D1_COD', 'X3_USADO')

Static Function fgetSX3(cCpoRef, cCpoSX3Ret)
	Local aAreaAtu	:= GetArea()
	Local aAreaSX3 	:= SX3->(GetArea())
	Local xValor

	dbSelectArea("SX3")
	SX3->(dbSetOrder(2))
	IF SX3->(dbSeek( cCpoRef ))
		xValor := &(cCpoSX3Ret)
	EndIF

	RestArea( aAreaSX3 )
	RestArea( aAreaAtu )

Return( xValor )

