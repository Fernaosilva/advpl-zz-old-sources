#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaNJB()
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
cAlias := "NJB"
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
	CHAVE     := "NJB_FILIAL+NJB_CODRES"
	DESCRICAO := "Codigo"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NJB_FILIAL+NJB_CODCTR"
	DESCRICAO := "Contrato"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NJB_FILIAL+NJB_CODROM+NJB_ITEROM"
	DESCRICAO := "Romaneio+Item"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NJB_FILIAL+NJB_CODENT+NJB_LOJENT+NJB_TIPRES+NJB_CODPRO+NJB_AVALIA"
	DESCRICAO := "Cod.Ent.+Loj.Ent.+Tip.Res.+Cod.Prod.+Aval."
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/

cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NJB_FILIAL+NJB_WRRANT"
	DESCRICAO := "WRRANT"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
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
Local cModo	:= "E"
Local cModoUN := "E"
Local cModoEMP:= "E"


/*==============================================================================*/
cAlias  := "NJB"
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
	X2_NOME    := "Controle de Reserva"
	X2_MODO    := cModo
	X2_MODOUN  := cModoUN
	X2_MODOEMP := cModoEMP
	X2_UNICO   := "NJB_FILIAL+NJB_CODRES"
	X2_MODULO  := 67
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
    Local UsdVrUnObr := ""
    Local ResVrUnObr := ""
    Local UsdVrUnOpc := ""
    Local ResVrUnOpc := ""	
	Local cAlias     := ""
	Local cOrdem     := ""

	Locate for X3_CAMPO = "A1_FILIAL"
	cUsadoNao  		:= X3_USADO
	cReservNao 		:= X3_RESERV
	Locate for X3_CAMPO = "A1_COD"
	cUsadoKey  		:= X3_USADO
	cReservKey 		:= X3_RESERV
	Locate for X3_CAMPO = "A1_NOME"
	cUsadoObr  		:= X3_USADO
	cReservObr 		:= X3_RESERV
	Locate for X3_CAMPO = "A1_BAIRRO"
	cUsadoOpc  		:= X3_USADO
	cReservOpc 		:= X3_RESERV
    Locate for X3_CAMPO = "D1_VUNIT"   // utilizado para vrs. unitarios Obrigatorios Permite alterar tamanho decimal
    UsdVrUnObr  	:= X3_USADO
	ResVrUnObr 		:= X3_RESERV
    Locate for X3_CAMPO = "B1_PRV1"   // utilizado para vrs. unitarios Opcionais Permite alterar tamanho e decimal
    UsdVrUnOpc  	:= X3_USADO
	ResVrUnOpc 		:= X3_RESERV	

__SetX31Mode( .f. )

/*==============================================================================*/
cAlias := "NJB"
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
	X3_CAMPO   := "NJB_FILIAL"
	X3_TIPO    := "C"
	X3_TAMANHO := FwSizeFilial()
	X3_TITULO  := "Filial"
	X3_DESCRIC := "Filial"
	X3_GRPSXG  := "033"
	X3_PROPRI   := "S"
	X3_USADO   := cUsadoNao
	X3_RESERV  := cReservNao
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJB_CODRES"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Codigo"
	X3_DESCRIC := "Codigo do Controle"
	X3_RELACAO := "GetSXENum('NJB','NJB_CODRES')"
	X3_VALID   := "ExistChav('NJB',M->NJB_CODRES)"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI   := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoKey
	X3_RESERV  := cReservKey
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJB_CODCTR"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Contrato"
	X3_DESCRIC := "Codigo do Contrato"
	X3_F3      := "NJR"
	X3_VALID   := "ExistCpo('NJR')"
	X3_TRIGGER := "S"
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
	X3_CAMPO   := "NJB_CODENT"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "NJ0_CODENT" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Cod.Ent."
	X3_DESCRIC := "Codigo da Entidade"
//	X3_F3      := "NJ0"
	X3_BROWSE  := "S"
	X3_VISUAL  := "V"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_GRPSXG  := "001"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJB_LOJENT"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "NJ0_LOJENT" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Loj.Ent."
	X3_DESCRIC := "Loja da Entidade"
	X3_VALID   := "ExistCpo('NJ0',M->NJB_CODENT+M->NJB_LOJENT)"
	X3_TRIGGER := "S"
	X3_BROWSE  := "S"
	X3_VISUAL  := "V"
	X3_PROPRI   := "S"
	X3_FOLDER  := "1"
	X3_GRPSXG  := "002"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()

/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJB_NOMENT"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "A1_NOME" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Nome"
	X3_DESCRIC := "Nome da Entidade"
	X3_INIBRW  := "POSICIONE('NJ0',1,XFILIAL('NJ0')+NJB->(NJB_CODENT+NJB_LOJENT),'NJ0_NOME')"
	X3_RELACAO := "IF(!INCLUI,POSICIONE('NJ0',1,XFILIAL('NJ0')+NJB->(NJB_CODENT+NJB_LOJENT),'NJ0_NOME'),' ')"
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
	X3_CAMPO   := "NJB_NLJENT"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "A1_NREDUZ" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "N. Loja"
	X3_DESCRIC := "Nome da Loja da Entidade"
	X3_INIBRW  := "POSICIONE('NJ0',1,XFILIAL('NJ0')+NJB->(NJB_CODENT+NJB_LOJENT),'NJ0_NOMLOJ')"
	X3_RELACAO := "IF(!INCLUI,POSICIONE('NJ0',1,XFILIAL('NJ0')+NJB->(NJB_CODENT+NJB_LOJENT),'NJ0_NOMLOJ'),' ')"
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
	X3_CAMPO   := "NJB_TIPRES"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_TITULO  := "Tip.Res."
	X3_DESCRIC := "Tipo da Reserva"
	X3_F3      := "NJ2"
	X3_VALID   := "ExistCpo('NJ2') .And. OG200TPWCON()"
	X3_TRIGGER := "S"
	X3_BROWSE  := "S"
	X3_PROPRI   := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJB_TIPDES"
	X3_TIPO    := "C"
	X3_TAMANHO := 30
	X3_PICTURE := "@!"
	X3_TITULO  := "Desc.Res."
	X3_DESCRIC := "Descrição do Tipo da Reserva"
	X3_INIBRW  := "POSICIONE('NJ2',1,XFILIAL('NJ2')+NJB->NJB_TIPRES,'NJ2_DESCRI')"
	X3_RELACAO := "IF(!INCLUI,POSICIONE('NJ2',1,XFILIAL('NJ2')+NJB->NJB_TIPRES,'NJ2_DESCRI'),' ')"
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
	X3_CAMPO   := "NJB_CODTER"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3("NJ0_CODENT")[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Cod.Ter."
	X3_DESCRIC := "Codigo do Terceiro"
	X3_F3      := "NJ0"
	X3_BROWSE  := "S"
	X3_PROPRI   := "S"
	X3_FOLDER  := "1"
	X3_GRPSXG  := "001"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJB_LOJTER"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3("NJ0_LOJENT")[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Loj.Ter."
	X3_DESCRIC := "Loja do Terceiro"
	X3_VALID   := "ExistCpo('NJ0',M->NJB_CODTER+M->NJB_LOJTER)"
	X3_TRIGGER := "S"
	X3_PROPRI   := "S"
	X3_BROWSE  := "S"
	X3_FOLDER  := "1"
	X3_GRPSXG  := "002"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJB_NOMTER"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "A1_NOME" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Nome"
	X3_DESCRIC := "Nome do Terceiro"
	X3_INIBRW  := "POSICIONE('NJ0',1,XFILIAL('NJ0')+NJB->(NJB_CODTER+NJB_LOJTER),'NJ0_NOME')"
	X3_RELACAO := "IF(!INCLUI,POSICIONE('NJ0',1,XFILIAL('NJ0')+NJB->(NJB_CODTER+NJB_LOJTER),'NJ0_NOME'),' ')"
	X3_BROWSE  := "S"
	X3_CONTEXT := "V"	
	X3_VISUAL  := "V"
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
	X3_CAMPO   := "NJB_NLJTER"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "A1_NREDUZ" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "N. Loja"
	X3_DESCRIC := "Nome da Loja do Terceiro"
	X3_INIBRW  := "POSICIONE('NJ0',1,XFILIAL('NJ0')+NJB->(NJB_CODTER+NJB_LOJTER),'NJ0_NOMLOJ')"
	X3_RELACAO := "IF(!INCLUI,POSICIONE('NJ0',1,XFILIAL('NJ0')+NJB->(NJB_CODTER+NJB_LOJTER),'NJ0_NOMLOJ'),' ')"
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
	X3_CAMPO   := "NJB_TABELA"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Tabela"
	X3_DESCRIC := "Tabela de Descontos"
//	X3_F3      := "NNI"
	X3_VALID   := "ExistCpo('NNI',M->NJB_TABELA)"
	X3_VISUAL  := "V"
	X3_FOLDER  := "1"
	X3_PROPRI   := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJB_CODSAF"
	X3_TIPO    := "C"
	X3_TAMANHO := 15
	X3_PICTURE := "@!"
	X3_TITULO  := "Cod. Safra"
	X3_DESCRIC := "Safra da Reserva"
//	X3_F3      := "NJU"
	X3_VALID   := "ExistCpo('NJU')"
	X3_TRIGGER := "S"
	X3_BROWSE  := "S"
	X3_VISUAL  := "V"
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
	X3_CAMPO   := "NJB_CODPRO"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "B1_COD" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Cod.Prod."
	X3_DESCRIC := "Codigo do Produto"
//	X3_F3      := "SB1"
	X3_VALID   := "ExistCpo('SB1')"
	X3_TRIGGER := "S"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S" 
	X3_PROPRI  := "S"
	X3_FOLDER  := "1" 
	X3_GRPSXG  := "030"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJB_DESPRO"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "B1_DESC" )[ 1 ]
	X3_PICTURE := "@!"
	X3_TITULO  := "Des.Prod."
	X3_DESCRIC := "Descricao do Produto"
	X3_INIBRW  := "POSICIONE('SB1',1,XFILIAL('SB1')+NJB->NJB_CODPRO,'B1_DESC')"
	X3_RELACAO := "IF(!INCLUI,POSICIONE('SB1',1,XFILIAL('SB1')+NJB->NJB_CODPRO,'B1_DESC'),' ')"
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
	X3_CAMPO   := "NJB_UM1PRO"
	X3_TIPO    := "C"
	X3_TAMANHO := 2
	X3_PICTURE := "@!"
	X3_TITULO  := "Unid.Med."
	X3_DESCRIC := "Unidade de Medida do Produto"
	X3_F3      := "SAH"
	X3_VALID   := "ExistCpo('SAH')"
	X3_VISUAL  := "V"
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
	X3_CAMPO   := "NJB_CODROM"
	X3_TIPO    := "C"
	X3_TAMANHO := 10
	X3_PICTURE := "@!"
	X3_TITULO  := "Romaneio"
	X3_DESCRIC := "Codigo do Romaneio"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "2"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJB_ITEROM"
	X3_TIPO    := "C"
	X3_TAMANHO := 2
	X3_PICTURE := "@!"
	X3_TITULO  := "Seq.Rom."
	X3_DESCRIC := "Item de Sequencia do Romaneio"
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "2"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJB_ITECLA"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "Seq.Classif."
	X3_DESCRIC := "Item Sequencia Classificação"
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "2"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJB_QTDTOT"
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Qtd.Rom."
	X3_DESCRIC := "Quantidade Total do Produto no Romaneio"
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "2"
	X3_USADO   := cUsadoOPC
	X3_RESERV  := cReservOPC
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJB_QTDCRE"
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Qtd.Cred."
	X3_DESCRIC := "Quantidade Liberada por Crédito"
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "2"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJB_QTDFIN"
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Qtd.Financ."
	X3_DESCRIC := "Quantidade Liberada por Financeiro"
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "2"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
      X3_ARQUIVO := cAlias
      X3_ORDEM   := cOrdem
      X3_CAMPO   := "NJB_PERRET"
      X3_TIPO    := "N"
      X3_TAMANHO := 5
      X3_DECIMAL := 2
      X3_PICTURE := "@E 99.99"
      X3_TITULO  := "% Retenção"
      X3_DESCRIC := "Percentual Retenção"
      X3_VISUAL  := "V"
      X3_BROWSE  := "N"
      X3_PROPRI  := "S"
      X3_FOLDER  := "2"
      X3_USADO   := cUsadoOpc
      X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJB_QTDPRO"
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Qtd.Reserv."
	X3_DESCRIC := "Quantidade do Produto para Reserva"
	X3_WHEN    := "empty(FwFldGet('NJB_CODROM'))"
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
	X3_CAMPO   := "NJB_STATUS"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Status"
	X3_DESCRIC := "Status da Reserva"
	X3_RELACAO := "'0'"
	X3_VALID   := "Pertence('0123')"
	X3_CBOX    := "0=Solicitado;1=Reservado;2=Liberado;3=Cancelado" 
	X3_VISUAL  := 'V'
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
	X3_CAMPO   := "NJB_AVALIA"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Avaliada"
	X3_DESCRIC := "Reserva Avaliada"
	X3_RELACAO := "'1'"
	X3_VALID   := "Pertence('01')"
	X3_CBOX    := "0=Não;1=Sim" 
	X3_VISUAL  := 'V'
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "2"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJB_LIBERA"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Tip.Liber"
	X3_DESCRIC := "Tipo da Liberação"
	X3_RELACAO := "'1'"
	X3_VALID   := "Pertence('123')"
	X3_CBOX    := "1=Manual;2=Crédito;3=Financeiro"         //  1 - Manual    2 - Crédito   3 - Financeiro
	X3_VISUAL  := 'V'
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "2"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()

/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJB_DATA"
	X3_TIPO    := "D"
	X3_TAMANHO := 8
	X3_TITULO  := "Data"
	X3_DESCRIC := "Data da Solicitacao"
	X3_RELACAO := "dDataBase"
	X3_VISUAL  := "V"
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
	X3_CAMPO   := "NJB_DATVEN"
	X3_TIPO    := "D"
	X3_TAMANHO := 8
	X3_TITULO  := "Dt.Venc."
	X3_DESCRIC := "Data de Vencimento"
	X3_VALID   := "M->NJB_DATVEN >= M->NJB_DATA"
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
	X3_CAMPO   := "NJB_DATRES"
	X3_TIPO    := "D"
	X3_TAMANHO := 8
	X3_TITULO  := "Dt.Reserva"
	X3_DESCRIC := "Data da Reserva"
	X3_VISUAL  := "V"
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
	X3_CAMPO   := "NJB_DATLIB"
	X3_TIPO    := "D"
	X3_TAMANHO := 8
	X3_TITULO  := "Dt.Liber."
	X3_DESCRIC := "Data da Liberação"
	X3_VISUAL  := "V"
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
	X3_CAMPO   := "NJB_DATCAN"
	X3_TIPO    := "D"
	X3_TAMANHO := 8
	X3_TITULO  := "Dt.Cancel."
	X3_DESCRIC := "Data do Cancelamento"
	X3_VISUAL  := "V"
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
	X3_CAMPO   := "NJB_OBS"
	X3_TIPO    := "C"
	X3_TAMANHO := 128
	X3_PICTURE := "@!"
	X3_TITULO  := "Observacao"
	X3_DESCRIC := "Observacao da Reserva"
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
	X3_CAMPO   := "NJB_OBSLIB"
	X3_TIPO    := "C"
	X3_TAMANHO := 128
	X3_PICTURE := "@!"
	X3_TITULO  := "Obs.Liber"
	X3_DESCRIC := "Observacao da Liberação"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "2"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJB_WRRANT"
	X3_TIPO    := "C"
	X3_TAMANHO := 10
	X3_PICTURE := "@!"
	X3_TITULO  := "Nr. Warrant"
	X3_DESCRIC := "Número Warrant"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VISUAL	 := "V"	
	X3_RELACAO	 := '' 
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	X3_NIVEL	 := 1
	X3_FOLDER  := '3'
	X3_AGRUP   := '001'
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJB_VLRBAS"
	X3_TIPO    := "N"
	X3_TAMANHO := 14
	X3_DECIMAL	:= 6
	X3_PICTURE := "@E 9,999,999.999999"
	X3_TITULO  := "Valor Base"
	X3_DESCRIC := "Valor Base"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VALID	 := 'Positivo()' 
	X3_USADO   := UsdVrUnOpc
	X3_RESERV  := ResVrUnOpc
	X3_WHEN		:= 'OG200lWarr()'
	X3_NIVEL	 := 1	
	X3_FOLDER  := '3'
	X3_AGRUP   := '001'
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJB_CODEX1"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_DECIMAL	:= 0
	X3_PICTURE := "@!"
	X3_TITULO  := "Cód. Exame1"
	X3_DESCRIC := "Código Exame1"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VALID	 := 'ExistCpo("NNH")' 
	X3_F3	      :=  'NNH'
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	X3_WHEN		:= 'OG200lWarr()'
	X3_NIVEL	 := 1
	X3_TRIGGER := 'S'
	X3_FOLDER  := '3'	
	X3_AGRUP   := '002'
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJB_DESEX1"
	X3_TIPO    := "C"
	X3_TAMANHO := 25
	X3_DECIMAL	:= 0
	X3_PICTURE := "@!"
	X3_TITULO  := "Desc. Exame1"
	X3_DESCRIC := "Descrição Exame1"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VISUAL	 := "V"
	X3_CONTEXT	 := "V"
	X3_RELACAO	 := 'If(INCLUI," ",POSICIONE("NNH",1,XFILIAL("NNH")+NJB->NJB_CODEX1,"NNH_DESCRI"))' 
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	X3_FOLDER  := '3'
	X3_AGRUP   := '002'
dbUnLock()
/*==============================================================================*/    
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJB_PMDEX1"
	X3_TIPO    := "N"
	X3_TAMANHO := 8
	X3_DECIMAL	:= 2
	X3_PICTURE := "@E 99,999.99"
	X3_TITULO  := "% Med.Exame1"
	X3_DESCRIC := "% Média Exame 1"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VALID	 := 'Positivo()' 
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	X3_WHEN		:= 'OG200lWarr()'
	X3_NIVEL	 := 1
	X3_FOLDER  := '3'
	X3_AGRUP   := '002'	
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJB_CODEX2"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_DECIMAL	:= 0
	X3_PICTURE := "@!"
	X3_TITULO  := "Cód. Exame2"
	X3_DESCRIC := "Código Exame2"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VALID	 := 'ExistCpo("NNH")' 
	X3_F3	      :=  'NNH'
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	X3_WHEN		:= 'OG200lWarr()'
	X3_TRIGGER := 'S'
	X3_NIVEL	 := 1	
	X3_FOLDER  := '3'
	X3_AGRUP   := '003'
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJB_DESEX2"
	X3_TIPO    := "C"
	X3_TAMANHO := 25
	X3_DECIMAL	:= 0
	X3_PICTURE := "@!"
	X3_TITULO  := "Desc. Exame2"
	X3_DESCRIC := "Descrição Exame2"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VISUAL	 := "V"
	X3_CONTEXT	 := "V"
	X3_RELACAO	 := 'If(INCLUI," ",POSICIONE("NNH",1,XFILIAL("NNH")+NJB->NJB_CODEX2,"NNH_DESCRI"))' 
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	X3_FOLDER  := '3'
	X3_AGRUP   := '003'
dbUnLock()
/*==============================================================================*/    
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJB_PMDEX2"
	X3_TIPO    := "N"
	X3_TAMANHO := 8
	X3_DECIMAL	:= 2
	X3_PICTURE := "@E 99,999.99"
	X3_TITULO  := "% Med.Exame2"
	X3_DESCRIC := "% Média Exame 2"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VALID	 := 'Positivo()' 
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	X3_WHEN		:= 'OG200lWarr()'
	X3_NIVEL	 := 1
	X3_FOLDER  := '3'
	X3_AGRUP   := '003'	
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJB_CODEX3"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_DECIMAL	:= 0
	X3_PICTURE := "@!"
	X3_TITULO  := "Cód. Exame3"
	X3_DESCRIC := "Código Exame3"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VALID	 := 'ExistCpo("NNH")' 
	X3_F3	      :=  'NNH'
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	X3_WHEN		:= 'OG200lWarr()'
	X3_TRIGGER := 'S'
	X3_NIVEL	 := 1	
	X3_FOLDER  := '3'
	X3_AGRUP   := '004'
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJB_DESEX3"
	X3_TIPO    := "C"
	X3_TAMANHO := 25
	X3_DECIMAL	:= 0
	X3_PICTURE := "@!"
	X3_TITULO  := "Desc. Exame3"
	X3_DESCRIC := "Descrição Exame3"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VISUAL	 := "V"
	X3_CONTEXT	 := "V"
	X3_RELACAO	 := 'If(INCLUI," ",POSICIONE("NNH",1,XFILIAL("NNH")+NJB->NJB_CODEX3,"NNH_DESCRI"))' 
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	X3_FOLDER  := '3'
	X3_AGRUP   := '004'
dbUnLock()
/*==============================================================================*/    
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJB_PMDEX3"
	X3_TIPO    := "N"
	X3_TAMANHO := 8
	X3_DECIMAL	:= 2
	X3_PICTURE := "@E 99,999.99"
	X3_TITULO  := "% Med.Exame3"
	X3_DESCRIC := "% Média Exame 3"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VALID	 := 'Positivo()' 
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	X3_WHEN		:= 'OG200lWarr()'
	X3_NIVEL	 := 1
	X3_FOLDER  := '3'
	X3_AGRUP   := '004'	
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJB_CODEX4"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_DECIMAL	:= 0
	X3_PICTURE := "@!"
	X3_TITULO  := "Cód. Exame4"
	X3_DESCRIC := "Código Exame4"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VALID	 := 'ExistCpo("NNH")' 
	X3_F3	      :=  'NNH'
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	X3_WHEN		:= 'OG200lWarr()'
	X3_TRIGGER := 'S'
	X3_NIVEL	 := 1
	X3_FOLDER  := '3'
	X3_AGRUP   := '005'	
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJB_DESEX4"
	X3_TIPO    := "C"
	X3_TAMANHO := 25
	X3_DECIMAL	:= 0
	X3_PICTURE := "@!"
	X3_TITULO  := "Desc. Exame4"
	X3_DESCRIC := "Descrição Exame4"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VISUAL	 := "V"
	X3_CONTEXT	 := "V"
	X3_RELACAO	 := 'If(INCLUI," ",POSICIONE("NNH",1,XFILIAL("NNH")+NJB->NJB_CODEX4,"NNH_DESCRI"))' 
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	X3_FOLDER  := '3'
	X3_AGRUP   := '005'
dbUnLock()
/*==============================================================================*/    
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJB_PMDEX4"
	X3_TIPO    := "N"
	X3_TAMANHO := 8
	X3_DECIMAL	:= 2
	X3_PICTURE := "@E 99,999.99"
	X3_TITULO  := "% Med.Exame4"
	X3_DESCRIC := "% Média Exame 4"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VALID	 := 'Positivo()' 
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	X3_WHEN		:= 'OG200lWarr()'
	X3_NIVEL	 := 1
	X3_FOLDER  := '3'
	X3_AGRUP   := '005'	
dbUnLock()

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
cAlias := "NJB_"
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
	X7_CAMPO   := "NJB_TIPRES"
	X7_SEQUENC := "001"
	X7_REGRA   := "NJ2->NJ2_DESCRI"
	X7_CDOMIN  := "NJB_TIPDES"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NJ2"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NJ2')+M->NJB_TIPRES"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJB_TIPRES"
	X7_SEQUENC := "002"
	X7_REGRA   := "NJ2->NJ2_CODTER"
	X7_CDOMIN  := "NJB_CODTER"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJB_TIPRES"
	X7_SEQUENC := "003"
	X7_REGRA   := "NJ2->NJ2_LOJTER"
	X7_CDOMIN  := "NJB_LOJTER"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJB_TIPRES"
	X7_SEQUENC := "004"
	X7_REGRA   := "NJ2->NJ2_NOMTER"
	X7_CDOMIN  := "NJB_NOMTER"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJB_TIPRES"
	X7_SEQUENC := "005"
	X7_REGRA   := "NJ2->NJ2_NLJTER"
	X7_CDOMIN  := "NJB_NOMTER"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJB_TIPRES"
	X7_SEQUENC := "006"
	X7_REGRA   := "OG200GT1VLRBAS()"
	X7_CDOMIN  := "NJB_VLRBAS"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJB_LOJENT"
	X7_SEQUENC := "001"
	X7_REGRA   := "NJ0->NJ0_NOME"
	X7_CDOMIN  := "NJB_NOMENT"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NJ0"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NJ0')+M->NJB_CODENT+M->NJB_LOJENT"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJB_LOJENT"
	X7_SEQUENC := "002"
	X7_REGRA   := "NJ0->NJ0_NOMLOJ"
	X7_CDOMIN  := "NJB_NLJENT"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJB_LOJTER"
	X7_SEQUENC := "001"
	X7_REGRA   := "NJ0->NJ0_NOME"
	X7_CDOMIN  := "NJB_NOMTER"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NJ0"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NJ0')+M->NJB_CODTER+M->NJB_LOJTER"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJB_LOJTER"
	X7_SEQUENC := "002"
	X7_REGRA   := "NJ0->NJ0_NOMLOJ"
	X7_CDOMIN  := "NJB_NLJTER"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJB_CODPRO"
	X7_SEQUENC := "001"
	X7_REGRA   := "SB1->B1_DESC"
	X7_CDOMIN  := "NJB_DESPRO"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "SB1"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('SB1')+M->NJB_CODPRO"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJB_CODPRO"
	X7_SEQUENC := "002"
	X7_REGRA   := "SB1->B1_UM"
	X7_CDOMIN  := "NJB_UM1PRO"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJB_CODEX1"
	X7_SEQUENC := "001"
	X7_REGRA   := 'POSICIONE("NNH",1,XFILIAL("NNH")+M->NJB_CODEX1,"NNH_DESCRI")'
	X7_CDOMIN  := "NJB_DESEX1"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJB_CODEX2"
	X7_SEQUENC := "001"
	X7_REGRA   := 'POSICIONE("NNH",1,XFILIAL("NNH")+M->NJB_CODEX2,"NNH_DESCRI")'
	X7_CDOMIN  := "NJB_DESEX2"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()

/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJB_CODEX3"
	X7_SEQUENC := "001"
	X7_REGRA   := 'POSICIONE("NNH",1,XFILIAL("NNH")+M->NJB_CODEX3,"NNH_DESCRI")'
	X7_CDOMIN  := "NJB_DESEX3"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJB_CODEX4"
	X7_SEQUENC := "001"
	X7_REGRA   := 'POSICIONE("NNH",1,XFILIAL("NNH")+M->NJB_CODEX4,"NNH_DESCRI")'
	X7_CDOMIN  := "NJB_DESEX4"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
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

//==============================================================================
/*Inicio da gravacao das pastas da tabela NJB*/
cAlias := "NJB"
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
cOrdem := Soma1(cOrdem)
dbAppend()
	XA_ALIAS   := cAlias
	XA_ORDEM   := cOrdem
	XA_DESCRIC := "Principal"
	XA_PROPRI  := "S"
dbUnLock()
//==============================================================================
cOrdem := Soma1(cOrdem)
dbAppend()
	XA_ALIAS   := cAlias
	XA_ORDEM   := cOrdem
	XA_DESCRIC := "Automática"
	XA_PROPRI  := "S"
dbUnLock()
//==============================================================================
cOrdem := Soma1(cOrdem)
dbAppend()
	XA_ALIAS   := cAlias
	XA_ORDEM   := cOrdem
	XA_DESCRIC := "Warrant"
	XA_PROPRI  := "S"
dbUnLock()
//==============================================================================
cOrdem := Soma1(cOrdem)
dbAppend()
	XA_ALIAS   := cAlias
	XA_ORDEM   := cOrdem
	XA_DESCRIC := "Dados Warrant"
	XA_PROPRI  := "S"
	XA_AGRUP   := "001"
	XA_TIPO    := "2"
dbUnLock()

//==============================================================================
cOrdem := Soma1(cOrdem)
dbAppend()
	XA_ALIAS   := cAlias
	XA_ORDEM   := cOrdem
	XA_DESCRIC := "Exame Classificacao 1"
	XA_PROPRI  := "S"
	XA_AGRUP   := "002"
	XA_TIPO    := "2"
dbUnLock()
//==============================================================================
cOrdem := Soma1(cOrdem)
dbAppend()
	XA_ALIAS   := cAlias
	XA_ORDEM   := cOrdem
	XA_DESCRIC := "Exame Classificacao 2"
	XA_PROPRI  := "S"
	XA_AGRUP   := "003"
	XA_TIPO    := "2"
dbUnLock()
//==============================================================================
cOrdem := Soma1(cOrdem)
dbAppend()
	XA_ALIAS   := cAlias
	XA_ORDEM   := cOrdem
	XA_DESCRIC := "Exame Classificacao 3"
	XA_PROPRI  := "S"
	XA_AGRUP   := "004"
	XA_TIPO    := "2"
dbUnLock()
//==============================================================================
cOrdem := Soma1(cOrdem)
dbAppend()
	XA_ALIAS   := cAlias
	XA_ORDEM   := cOrdem
	XA_DESCRIC := "Exame Classificacao 4"
	XA_PROPRI  := "S"
	XA_AGRUP   := "005"
	XA_TIPO    := "2"
dbUnLock()
Return( Nil )

Static Function AjustaSX9()
Local aSX9 := {{"NJ2"," ","NJB","NJ2_TIPRES","NJB_TIPRES","S","1","N","","S","S","2","2"},;
      			  {"NNH"," ","NJB","NNH_CODIGO","NJB_CODEX1","S","1","N","","S","S","2","2"},;
         		  {"NNH"," ","NJB","NNH_CODIGO","NJB_CODEX2","S","1","N","","S","S","2","2"},;
               {"NNH"," ","NJB","NNH_CODIGO","NJB_CODEX3","S","1","N","","S","S","2","2"},;
               {"NNH"," ","NJB","NNH_CODIGO","NJB_CODEX4","S","1","N","","S","S","2","2"}}
AGRCRIASX9(aSX9)
Return( Nil )
