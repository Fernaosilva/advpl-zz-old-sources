#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaNJR()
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
cAlias := "NJR"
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
	CHAVE     := "NJR_FILIAL+NJR_CODCTR"
	DESCRICAO := "Codigo"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NJR_FILIAL+NJR_CODOPE+NJR_TIPO+NJR_CODCTR"
	DESCRICAO := "Cod.Oper.+Tipo+Codigo"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NJR_FILIAL+NJR_DESCRI"
	DESCRICAO := "Descricao"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NJR_FILIAL+NJR_TIPO+NJR_CODTSE"
	DESCRICAO := "Tipo+Tab.Servico"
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
Local cModo	:= "E" 
Local cModoUN := "E" 
Local cModoEMP:= "E" 

/*==============================================================================*/
cAlias  := "NJR"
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
	X2_NOME    := "Contratos"
	X2_MODO    := cModo
	X2_MODOUN  := cModoUN
	X2_MODOEMP := cModoEMP
	X2_UNICO   := "NJR_FILIAL+NJR_CODCTR"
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
	Local cUsadoChv  := ""
	Local cReservChv := ""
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
	cUsadoCHV  		:= X3_USADO
	cReservcHV 		:= X3_RESERV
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
cAlias := "NJR"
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
	X3_CAMPO   := "NJR_FILIAL"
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
	X3_CAMPO   := "NJR_CODCTR"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Codigo Ctr."
	X3_DESCRIC := "Codigo do Contrato"
	X3_RELACAO := "GetSXENum('NJR','NJR_CODCTR')"
	X3_VALID   := "ExistChav('NJR',M->NJR_CODCTR)"
	X3_VISUAL  := "V"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoChv
	X3_RESERV  := cReservChv
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_ULTALT"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "Ult.Alt."
	X3_DESCRIC := "Ultima Alteração do Contrato"
	X3_RELACAO := "'000'"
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
	X3_CAMPO   := "NJR_DESCRI"
	X3_TIPO    := "C"
	X3_TAMANHO := 40
	X3_PICTURE := "@!"
	X3_TITULO  := "Descricao"
	X3_DESCRIC := "Descricao do Contrato"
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
	X3_CAMPO   := "NJR_TIPO"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Tipo Ctr."
	X3_DESCRIC := "Tipo do Contrato"
	X3_VALID   := "Pertence('1234')"
	X3_CBOX    := "1=Compra;2=Venda;3=Armazenagem De 3;4=Armazenagem Em 3"
	X3_BROWSE  := "N"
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
	X3_CAMPO   := "NJR_DATA"
	X3_TIPO    := "D"
	X3_TAMANHO := 8
	X3_TITULO  := "Data Ctr."
	X3_DESCRIC := "Data do Contrato"
	X3_RELACAO := "dDataBase"
	X3_VISUAL  := "A"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_WHEN    := "M->NJR_STATUS='P'"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_CODENT"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "NJ0_CODENT" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Cod.Entidade"
	X3_DESCRIC := "Codigo da Entidade"
	X3_F3      := "NJ0"
	X3_TRIGGER := "S"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_GRPSXG  := "001"
//	X3_WHEN    := "FWFLDGET('NJR_STATUS')$'P'"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_LOJENT"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "NJ0_LOJENT" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Loj.Entidade"
	X3_DESCRIC := "Loja da Entidade"
	X3_VALID   := "ExistCpo('NJ0',M->NJR_CODENT+M->NJR_LOJENT)"
	X3_TRIGGER := "S"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_GRPSXG  := "002"
//	X3_WHEN    := "FWFLDGET('NJR_STATUS')$'P'"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_NOMENT"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "A1_NOME" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Nom.Entidade"
	X3_DESCRIC := "Nome da Entidade"
	X3_INIBRW  := "POSICIONE('NJ0',1,XFILIAL('NJ0')+NJR->NJR_CODENT+NJR->NJR_LOJENT,'NJ0_NOME')"
	X3_RELACAO := "IF(!INCLUI,POSICIONE('NJ0',1,XFILIAL('NJ0')+NJR->NJR_CODENT+NJR->NJR_LOJENT,'NJ0_NOME'),' ')"
	X3_CONTEXT := "V"
	X3_VISUAL  := "V"
	X3_PROPRI  := "S"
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
	X3_CAMPO   := "NJR_NLJENT"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "A1_NREDUZ" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Nom.Loj.Ent."
	X3_DESCRIC := "Nome da Loja da Entidade"
	X3_INIBRW  := "POSICIONE('NJ0',1,XFILIAL('NJ0')+NJR->NJR_CODENT+NJR->NJR_LOJENT,'NJ0_NOMLOJ')"
	X3_RELACAO := "IF(!INCLUI,POSICIONE('NJ0',1,XFILIAL('NJ0')+NJR->NJR_CODENT+NJR->NJR_LOJENT,'NJ0_NOMLOJ'),' ')"
	X3_CONTEXT := "V"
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
	X3_CAMPO   := "NJR_CODTER"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "NJ0_CODENT" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Cod.Ter."
	X3_DESCRIC := "Codigo da Entidade Terceiro"
	X3_F3      := "NJ0"
	X3_BROWSE  := "N"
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
	X3_CAMPO   := "NJR_LOJTER"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "NJ0_LOJENT" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Loj.Ter."
	X3_DESCRIC := "Loja da Entidade Terceiro"
	X3_VALID   := "ExistCpo('NJ0',M->NJR_CODTER+M->NJR_LOJTER)"
	X3_TRIGGER := "S"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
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
	X3_CAMPO   := "NJR_NOMTER"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "A1_NOME" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Nom.Ter."
	X3_DESCRIC := "Nome da Entidade Terceiro"
	X3_INIBRW  := "POSICIONE('NJ0',1,XFILIAL('NJ0')+NJR->NJR_CODTER+NJR->NJR_LOJTER,'NJ0_NOME')"
	X3_RELACAO := "IF(!INCLUI,POSICIONE('NJ0',1,XFILIAL('NJ0')+NJR->NJR_CODTER+NJR->NJR_LOJTER,'NJ0_NOME'),' ')"
	X3_CONTEXT := "V"
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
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
	X3_CAMPO   := "NJR_NLJTER"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "A1_NREDUZ" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "N.Loj.Ter."
	X3_DESCRIC := "Nome da Loja da Entidade Terceiro"
	X3_INIBRW  := "POSICIONE('NJ0',1,XFILIAL('NJ0')+NJR->NJR_CODTER+NJR->NJR_LOJTER,'NJ0_NOMLOJ')"
	X3_RELACAO := "IF(!INCLUI,POSICIONE('NJ0',1,XFILIAL('NJ0')+NJR->NJR_CODTER+NJR->NJR_LOJTER,'NJ0_NOMLOJ'),' ')"
	X3_CONTEXT := "V"
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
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
	X3_CAMPO   := "NJR_OPETRI"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "@!"
	X3_TITULO  := "Op.Triangular"
	X3_DESCRIC := "Operacao Triangular"
	X3_RELACAO := "'2'"
	X3_CBOX    := "1=Sim;2=Nao"
	X3_VALID   := "Pertence('12')"
	X3_BROWSE  := "N"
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
	X3_CAMPO   := "NJR_OPEFUT"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "@!"
	X3_TITULO  := "Op.Futura"
	X3_DESCRIC := "Operacao Venda Futura"
	X3_RELACAO := "'2'"
	X3_CBOX    := "1=Sim;2=Nao"
	X3_VALID   := "Pertence('12')"
	X3_BROWSE  := "N"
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
	X3_CAMPO   := "NJR_CODOPE"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Operação"
	X3_DESCRIC := "Codigo da Operação"
	X3_F3      := "NNO"
	X3_PROPRI  := "S"
	X3_VALID   := "ExistCpo('NNO')"
	X3_TRIGGER := "S"
	X3_BROWSE  := "N"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_CODSAF"
	X3_TIPO    := "C"
	X3_TAMANHO := 15
	X3_PICTURE := "@!"
	X3_TITULO  := "Cod. Safra"
	X3_DESCRIC := "Codigo da Safra"
	X3_F3      := "NJU"
	X3_VALID   := "ExistCpo('NJU')"
	X3_TRIGGER := "S"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_FOLDER  := "1"
	//X3_WHEN    := "FWFLDGET('NJR_STATUS')$'P'"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO 	:= cAlias
	X3_ORDEM   	:= cOrdem
	X3_CAMPO   	:= "NJR_TALHAO"
	X3_TIPO    	:= "C"
	X3_TAMANHO 	:= 10
	X3_PICTURE 	:= "@!"
	X3_TITULO  	:= "Talhao"
	X3_DESCRIC  	:= "Codigo do talhao"
	X3_BROWSE  	:= "S"
	X3_PROPRI    := "S"
	X3_FOLDER    := "1"
	X3_USADO   	:= cUsadoOpc
	X3_RESERV 	  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_CODPRO"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "B1_COD" )[ 1 ]
	X3_PICTURE := "@!"
	X3_TITULO  := "Cod. Produto"
	X3_DESCRIC := "Codigo do Produto"
	X3_F3      := "SB1"
	X3_VALID   := "" //"ExistCpo('SB1', M->NJR_CODPRO)"
	X3_VISUAL  := "" //"V"
	X3_TRIGGER := "S"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_FOLDER  := "1"
	X3_GRPSXG  := "030"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_DESPRO"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "B1_DESC" )[ 1 ]
	X3_PICTURE := "@!"
	X3_TITULO  := "Des. Produto"
	X3_DESCRIC := "Descricao do Produto"
	X3_RELACAO := "If (Inclui,' ',Posicione('SB1',1,xFilial('SB1')+NJR->NJR_CODPRO,'B1_DESC'))"
	X3_INIBRW  := "Posicione('SB1',1,xFilial('SB1')+NJR->NJR_CODPRO,'B1_DESC')"
	X3_CONTEXT := "V"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservopc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_UM1PRO"
	X3_TIPO    := "C"
	X3_TAMANHO := 2
	X3_PICTURE := "@!"
	X3_TITULO  := "Unid.Med."
	X3_DESCRIC := "Unidade de Medida do Produto"
	X3_F3      := "SAH"
	X3_VALID   := "ExistCpo('SAH')"
	X3_VISUAL  := "V"
	X3_PROPRI  := "S"
	X3_BROWSE  := "N"
	X3_FOLDER  := "2"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_TABELA"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Tabela"
	X3_DESCRIC := "Tabela de Descontos"
	X3_F3      := "NNI"
	X3_VALID   := '' //Validação está no programa ;"ExistCpo('NNI',M->NJR_TABELA)"
	X3_BROWSE  := "N"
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
	X3_CAMPO   := "NJR_CODRPC"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Cod. RPC."
	X3_DESCRIC := "Codigo Contrato RPC"
	X3_VISUAL  := "V"
	X3_PROPRI  := "S"
	X3_BROWSE  := "N"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_OPEFIS"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_TITULO  := "Oper.Fis."
	X3_DESCRIC := "Codigo Operacao Fiscal"
	X3_F3      := "DJ"
	X3_VALID   := "ExistCpo('SX5','DJ'+M->NJR_OPEFIS)"
	X3_TRIGGER := "S"
	X3_PROPRI  := "S"
	X3_BROWSE  := "N"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_TESEST"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "TES"
	X3_DESCRIC := "Cod. TES p/ Mov. Estoque"
	X3_F3      := "SF4"
	X3_VALID   := "Vazio().Or.ExistCpo('SF4')"
	X3_BROWSE  := "N"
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
	X3_CAMPO   := "NJR_TESFIN"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "TES Fin."
	X3_DESCRIC := "Cod. TES p/ Mov. Financeira"
	X3_F3      := "SF4"
	X3_VALID   := "Vazio().Or.ExistCpo('SF4')"
	X3_BROWSE  := "N"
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
	X3_CAMPO   := "NJR_TESQTE"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "TES Qb. Tecn"
	X3_DESCRIC := "Cod. TES Quebra Tecnica"
	X3_F3      := "SF4"
	X3_VALID   := "Vazio().Or.ExistCpo('SF4')"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoOpc	
	X3_RESERV  := cReservOpc //não obrigatorio
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)  
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_TESRSI"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "TES Ret.Simb"
	X3_DESCRIC := "Cod. TES Retorno Simbolic"
	X3_F3      := "SF4"
	X3_VALID   := "Vazio().Or.ExistCpo('SF4')"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc //não obrigatorio
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_TIPEMB"
	X3_TIPO    := "C"
	X3_TAMANHO := 15
	X3_PICTURE := "@!"
	X3_TITULO  := "Tipo Embal."
	X3_DESCRIC := "Tipo de Embalagem"
	X3_VALID   := "Texto()"
	X3_BROWSE  := "N"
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
	X3_CAMPO   := "NJR_MSGNFS"
	X3_TIPO    := "C"
	X3_TAMANHO := 60
    X3_PICTURE := "@!"
	X3_TITULO  := "Msg. p/ NFs"
	X3_DESCRIC := "Mensagem do Documento Fiscal"
	X3_BROWSE  := "N"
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
	X3_CAMPO   := "NJR_OBSADT"
	X3_TIPO    := "M"
	X3_TAMANHO := 10
	X3_TITULO  := "Obs. Adic."
	X3_DESCRIC := "Observacao Adicional"
	X3_BROWSE  := "N"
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
	X3_CAMPO   := "NJR_QTDINI"
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PROPRI  := "S"
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Qtd. Inicial"
	X3_DESCRIC := "Quantidade Inicial"
	X3_VALID   := "Positivo()"
	X3_WHEN    := "M->NJR_STATUS='P'"
	X3_TRIGGER := "S"
	X3_PROPRI  := "S"
	X3_BROWSE  := "N"
	X3_FOLDER  := "2"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_QTDCTR"
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Qtd.Contrat."
	X3_DESCRIC := "Quantidade Contratada"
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
	X3_CAMPO   := "NJR_AUTENT"
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Qt.Autz.Ent."
	X3_DESCRIC := "Qtde Autorizada Entrada"
	X3_VISUAL  := "V"
	X3_PROPRI  := "S"
	X3_BROWSE  := "N"
	X3_FOLDER  := "2"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_AUTSAI"
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Qt.Autz.Sai."
	X3_DESCRIC := "Qtde Autorizada Saida"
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
	X3_CAMPO   := "NJR_QTEEMB"
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Qtd.Ent.Emb."
	X3_DESCRIC := "Qtde Entrada de Embalagem"
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
	X3_FOLDER  := "2"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_QTEFCO"
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Qtd.Ent.Fco."
	X3_DESCRIC := "Qtde de Entrada Fisico"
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
	X3_CAMPO   := "NJR_QTEFIS"
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Qtd.Ent.Fis."
	X3_DESCRIC := "Qtde de Entrada Fiscal"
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
	X3_CAMPO   := "NJR_VLEFIS"
	X3_TIPO    := "N"
	X3_TAMANHO := 14
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Vlr.Ent.Fis."
	X3_DESCRIC := "Valor de Entrada Fiscal"
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
	X3_FOLDER  := "2"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_QTSEMB"
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Qtd.Sai.Emb."
	X3_DESCRIC := "Qtde Saida de Embalagens"
	X3_VISUAL  := "V"
	X3_PROPRI  := "S"
	X3_BROWSE  := "N"
	X3_FOLDER  := "2"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_QTSFCO"
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Qtd.Sai.Fco."
	X3_DESCRIC := "Qtde de Saida Fisico"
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
	X3_CAMPO   := "NJR_QTSFIS"
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Qtd.Sai.Fis."
	X3_DESCRIC := "Qtde de Saida Fiscal"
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
	X3_CAMPO   := "NJR_VLSFIS"
	X3_TIPO    := "N"
	X3_TAMANHO := 14
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Vlr.Sai.Fis."
	X3_DESCRIC := "Valor de Saida Fiscal"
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
	X3_CAMPO   := "NJR_QSLEMB"	//saldo
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Qtd.Sld.Emb."
	X3_DESCRIC := "Qtde Saldo Embalagem"  
	X3_VISUAL  := "V"
	X3_PROPRI  := "S"
	X3_BROWSE  := "N"
	X3_FOLDER  := "2"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_QSLFCO"	//saldo
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Qtd.Sld.Fco."
	X3_DESCRIC := "Qtde de Saldo Fisico"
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
	X3_CAMPO   := "NJR_SLDFIS"	//saldo
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Qtd.Sld.Fis."
	X3_DESCRIC := "Qtde de Saldo Fiscal"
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
	X3_CAMPO   := "NJR_SLDTOT"	//saldo
	X3_TIPO    := "N"
	X3_TAMANHO := 14
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Vlr.Sld.Fis."
	X3_DESCRIC := "Valor do Saldo Fiscal"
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
	X3_CAMPO   := "NJR_QTDRES"	//Quantidade Reserva
	X3_TIPO    := "N"
	X3_TAMANHO := 12
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Qt.Reservada"
	X3_DESCRIC := "Quantidade Reservada"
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
	X3_CAMPO   := "NJR_TIPFIX"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "@!"
	X3_TITULO  := "Tipo Fix."
	X3_DESCRIC := "Tipo de Fixação"
	X3_VALID   := "Pertence('12')"
	X3_RELACAO := "'1'"
	X3_CBOX    := "1=Fixo;2=A Fixar"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "4"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_VLRBAS"
	X3_TIPO    := TamSx3('D1_VUNIT')[3]
	X3_TAMANHO := TamSx3('D1_VUNIT')[1]
	X3_DECIMAL := TamSx3('D1_VUNIT')[2]
	X3_PICTURE := fGetMask('D1_VUNIT')
	X3_TITULO  := "Vlr.Base"
	X3_DESCRIC := "Valor Unitario Base"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "4"
	X3_USADO   := UsdVrUnObr
	X3_RESERV  := ResVrUnObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_MOEDA"
	X3_TIPO    := "N"
	X3_TAMANHO := 2
	X3_DECIMAL := 0
	X3_PICTURE := "@E 99"
	X3_TITULO  := "Moeda"
	X3_DESCRIC := "Codigo da Moeda"
	X3_RELACAO := "1"
	X3_VALID   := "OGX010Moed(M->NJR_MOEDA)"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "4"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_TXMOED"
	X3_TIPO    := "N"
	X3_TAMANHO := 10
	X3_DECIMAL := 6
	X3_PICTURE := "@E 999.999999"
	X3_TITULO  := "Tx. Moeda"
	X3_DESCRIC := "Taxa da Moeda"
	X3_WHEN    := "M->NJR_MOEDA<>1"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "4"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_VLRUNI"
	X3_TIPO    := TamSx3('D1_VUNIT')[3]
	X3_TAMANHO := TamSx3('D1_VUNIT')[1]
	X3_DECIMAL := TamSx3('D1_VUNIT')[2]
	X3_PICTURE := fGetMask('D1_VUNIT')
	X3_TITULO  := "Vlr.Unit."
	X3_DESCRIC := "Valor Unitario"
	X3_TRIGGER := "S"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "4"
	X3_USADO   := UsdVrUnOpc
	X3_RESERV  := ResVrUnObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := 'NJR_UMPRC'
	X3_TIPO    := "C"
	X3_TAMANHO := 2
	X3_DECIMAL := 0
	X3_PICTURE := "@!"
	X3_TITULO  := "UM. Preço"
	X3_DESCRI  := "Unidade de Medido de Preço"
	X3_VALID   := "ExistCpo('SAH')"
	x3_F3	   := "SAH"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_VISUAL  := "V"
	X3_CONTEXT := "R"
	X3_FOLDER  := '4'
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_VLRTOT"
	X3_TIPO    := "N"
	X3_TAMANHO := 14
	X3_DECIMAL := 2
	X3_PICTURE := "@E 99,999,999,999.99"
	X3_TITULO  := "Valor Total"
	X3_DESCRIC := "Valor Total Contrato"
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "4"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_PERCRD"
	X3_TIPO    := "N"
	X3_TAMANHO := 3
	X3_PICTURE := "@E 999"
	X3_TITULO  := "% Lim.Cred."
	X3_DESCRIC := "Percentual de Limite de Credito"
	X3_VALID   := "M->NJR_PERCRD>=0.And.M->NJR_PERCRD<=100"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "4"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_CODIDX"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Indice"
	X3_DESCRIC := "Indice de Mercado"
	X3_F3      := "NK0"
	X3_VALID   := "Vazio().Or.ExistCpo('NK0')"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "4"
	X3_WHEN    := "INCLUI"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_ITVDAP"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "@!"
	X3_TITULO  := "Incent. DAP"
	X3_DESCRIC := "Possui o Incentivo DAP"
	X3_RELACAO := "'2'"
	X3_CBOX    := "1=Sim;2=Nao"
	X3_VALID   := "Pertence('12')"
	X3_BROWSE  := "N"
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
	X3_CAMPO   := "NJR_TPFRET"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "X"
	X3_TITULO  := "Tipo Frete"
	X3_DESCRIC := "Tipo do Frete"
	X3_RELACAO := "'C'"
	X3_CBOX    := "C=CIF;F=FOB;T=Por conta terceiros;S=Sem frete"
	X3_VALID   := "Pertence('CFTS')"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "5"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_CTRLLG"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "@!"
	X3_TITULO  := "Ctrl.Logist."
	X3_DESCRIC := "Controle de Logistica"
	X3_RELACAO := "'2'"
	X3_CBOX    := "1=Sim;2=Nao"
	X3_VALID   := "Pertence('12')"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "5"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_CTRLCD"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Ctrl.Ent/Sai"
	X3_DESCRIC := "Controle Entrada/Saída"
	X3_RELACAO := "'0'"
	X3_VALID   := "Pertence('0123')"
	X3_CBOX    := "0=Nenhum;1=Saída;2=Entrada;3=Entrada/Saída"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "5"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_TRANSF"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Transfer.?"
	X3_DESCRIC := "Contrato de Transferencia"
	X3_RELACAO := "'2'"
	X3_VALID   := "Pertence('12')"
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_CBOX    := "1=Sim;2=Nao"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_MODELO"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Modelo Ctr."
	X3_DESCRIC := "Modelo do contrato"
	X3_RELACAO := "'1'"
	X3_VALID   := "Pertence('123')"
	X3_VISUAL  := "V"
	X3_PROPRI  := "S"
	X3_BROWSE  := "N"
	X3_CBOX    := "1=Pre-Contrato;2=Contrato;3=Automatico"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_MODBAS"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_TITULO  := "Modelo Base"
	X3_DESCRIC := "Modelo base p/ contrato"
	X3_VALID   := "Vazio().Or.ExistCpo('NJX')"
	X3_VISUAL  := "V"
	X3_PROPRI  := "S"
	X3_BROWSE  := "N"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_STSASS"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Sts. Assinat"
	X3_DESCRIC := "Status Assinatura do Contrato"
	X3_RELACAO := "'A'"
	X3_VALID   := "Pertence('AF')"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_CBOX    := "A=Aberto;F=Finalizado"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_STSFIS"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Sts. Fiscal"
	X3_DESCRIC := "Status Fiscal do Contrato"
	X3_RELACAO := "'A'"
	X3_VALID   := "Pertence('AF')"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_CBOX    := "A=Aberto;F=Finalizado"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_STSFIN"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Sts. Financ."
	X3_DESCRIC := "Status Financeiro do Contrato"
	X3_RELACAO := "'A'"
	X3_VALID   := "Pertence('AF')"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_CBOX    := "A=Aberto;F=Finalizado"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_STSEST"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Sts. Estoq."
	X3_DESCRIC := "Status Estoque do Contrato"
	X3_RELACAO := "'A'"
	X3_VALID   := "Pertence('AF')"
	X3_VISUAL  := "V"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_CBOX    := "A=Aberto;F=Finalizado"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_STATUS"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Status Ctr."
	X3_DESCRIC := "Status do Contrato"
	X3_RELACAO := "'P'"
	X3_VALID   := "Pertence('PAIFE')"
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_CBOX    := "P=Previsto;A=Aberto;I=Iniciado;E=Cancelado;F=Finalizado"
	X3_FOLDER  := "1"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
cOrdem := Soma1(cOrdem)
dbAppend()
       X3_ARQUIVO := cAlias
       X3_ORDEM   := cOrdem
       X3_CAMPO   := "NJR_CODTSE"
       X3_TIPO    := "C"
       X3_TAMANHO := 6
       X3_PICTURE := "@!"
       X3_TITULO  := "Tab.Servico"
       X3_DESCRIC := "Codigo Tabela de Servico"
       X3_VALID   := "Vazio().Or.ExistCpo('NKP',M->NJR_CODTSE)"
       X3_F3      := "NKP"
       X3_BROWSE  := "S"
       X3_PROPRI  := "S"
       X3_FOLDER  := "3"
       X3_TRIGGER := "S"
       X3_USADO   := cUsadoOpc
       X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
       X3_ARQUIVO := cAlias
       X3_ORDEM   := cOrdem
       X3_CAMPO   := "NJR_DESTSE"
       X3_TIPO    := "C"
       X3_TAMANHO := 40
       X3_PICTURE := "@!"
       X3_TITULO  := "Desc.Tab.Srv"
       X3_DESCRIC := "Descr. Tabela de Serviços"
       X3_INIBRW  := "POSICIONE('NKP',1,XFILIAL('NKP')+NJR->NJR_CODTSE,'NKP_DESTSE')"
       X3_RELACAO := "IF(!INCLUI,POSICIONE('NKP',1,XFILIAL('NKP')+NJR->NJR_CODTSE,'NKP_DESTSE'),' ')"
       X3_CONTEXT := "V"
		X3_VISUAL  := "V"
       X3_BROWSE  := "N"
       X3_PROPRI  := "S"
       X3_FOLDER  := "3"
       X3_USADO   := cUsadoOpc
       X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
       X3_ARQUIVO := cAlias
       X3_ORDEM   := cOrdem
       X3_CAMPO   := "NJR_MODAL"
       X3_TIPO    := "C"
       X3_TAMANHO := 6
       X3_PICTURE := "@!"
       X3_TITULO  := "Modalidade"
       X3_DESCRIC := "Modalidade do Contrato"
       X3_VALID   := "Vazio().Or.ExistCpo('NK5')"
       X3_F3      := "NK5"
       X3_BROWSE  := "S"
       X3_PROPRI  := "S"
       X3_FOLDER  := "3"
       X3_USADO   := cUsadoOpc
       X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
       X3_ARQUIVO := cAlias
       X3_ORDEM   := cOrdem
       X3_CAMPO   := "NJR_DESMOD"
       X3_TIPO    := "C"
       X3_TAMANHO := 25
       X3_PICTURE := "@!"
       X3_TITULO  := "Desc.Modalid"
       X3_DESCRIC := "Descr. Modalidade Contrato"
       X3_RELACAO := "IF(!INCLUI,POSICIONE('NK5',1,XFILIAL('NK5')+NJR->NJR_MODAL,'NK5_DESMOD'),' ')"
       X3_CONTEXT := "V"       
       X3_VISUAL  := "V"
       X3_BROWSE  := "N"
       X3_PROPRI  := "S"
       X3_FOLDER  := "3"
       X3_USADO   := cUsadoOpc
       X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJR_INSCPO"
	X3_TIPO    := "C"
	X3_TAMANHO := 40
	X3_TITULO  := "Insc. Campo"
	X3_DESCRIC := "Inscrição de Campo"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_FOLDER  := "3"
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
cAlias := "NJR_"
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
	X7_CAMPO   := "NJR_CODENT"
	X7_SEQUENC := "001"
	X7_REGRA   := "NJ0->NJ0_NOME"
	X7_CDOMIN  := "NJR_NOMENT"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NJ0"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NJ0')+M->NJR_CODENT+M->NJR_LOJENT"
	X7_CONDIC  := ".Not.Empty(M->NJR_LOJENT)"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJR_CODENT"
	X7_SEQUENC := "002"
	X7_REGRA   := "NJ0->NJ0_NOMLOJ"
	X7_CDOMIN  := "NJR_NLJENT"
	X7_CONDIC  := ".Not.Empty(M->NJR_LOJENT)"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJR_LOJENT"
	X7_SEQUENC := "001"
	X7_REGRA   := "NJ0->NJ0_NOME"
	X7_CDOMIN  := "NJR_NOMENT"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NJ0"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NJ0')+M->NJR_CODENT+M->NJR_LOJENT"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJR_LOJENT"
	X7_SEQUENC := "002"
	X7_REGRA   := "NJ0->NJ0_NOMLOJ"
	X7_CDOMIN  := "NJR_NLJENT"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJR_LOJENT"
	X7_SEQUENC := "003"
	X7_REGRA   := "'1'"
	X7_CDOMIN  := "NJR_TRANSF"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_CONDIC  := ".Not.Empty(NJ0->NJ0_CODCRP)"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJR_CODTER"
	X7_SEQUENC := "001"
	X7_REGRA   := "NJ0->NJ0_NOME"
	X7_CDOMIN  := "NJR_NOMTER"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NJ0"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NJ0')+M->NJR_CODTER+M->NJR_LOJTER"
	X7_CONDIC  := ".Not.Empty(M->NJR_LOJTER)"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJR_CODTER"
	X7_SEQUENC := "002"
	X7_REGRA   := "NJ0->NJ0_NOMLOJ"
	X7_CDOMIN  := "NJR_NLJTER"
	X7_CONDIC  := ".Not.Empty(M->NJR_LOJTER)"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJR_LOJTER"
	X7_SEQUENC := "001"
	X7_REGRA   := "NJ0->NJ0_NOME"
	X7_CDOMIN  := "NJR_NOMTER"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NJ0"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NJ0')+M->NJR_CODTER+M->NJR_LOJTER"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJR_LOJTER"
	X7_SEQUENC := "002"
	X7_REGRA   := "NJ0->NJ0_NOMLOJ"
	X7_CDOMIN  := "NJR_NLJTER"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJR_CODOPE"
	X7_SEQUENC := "001"
	X7_REGRA   := "M->NJR_CODSAF:=NNO->NNO_CODSAF"
	X7_CDOMIN  := "NJR_CODSAF"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NNO"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NNO')+M->NJR_CODOPE"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJR_CODPRO"
	X7_SEQUENC := "001"
	X7_REGRA   := "SB1->B1_DESC"
	X7_CDOMIN  := "NJR_DESPRO"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "SB1"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('SB1')+M->NJR_CODPRO"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJR_CODPRO"
	X7_SEQUENC := "002"
	X7_REGRA   := "SB1->B1_UM"
	X7_CDOMIN  := "NJR_UM1PRO"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJR_OPEFIS"
	X7_SEQUENC := "001"
	X7_REGRA   := ""
	X7_CDOMIN  := "NJR_TESEST"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJR_QTDINI"
	X7_SEQUENC := "001"
	X7_REGRA   := "M->NJR_QTDINI"
	X7_CDOMIN  := "NJR_QTDCTR"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJR_VLRUNI"
	X7_SEQUENC := "001"
	X7_REGRA   := ""
	X7_CDOMIN  := "NJR_VLRTOT"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
       X7_CAMPO   := "NJR_CODTSE"
       X7_SEQUENC := "001"
       X7_REGRA   := "NKP->NKP_DESTSE"
       X7_CDOMIN  := "NJR_DESTSE"
       X7_TIPO    := "P"
       X7_SEEK    := "S"
       X7_ALIAS   := "NKP"
       X7_ORDEM   := 1
       X7_CHAVE   := "xFilial('NKP')+M->NJR_CODTSE"
       X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
       X7_CAMPO   := "NJR_MODAL"
       X7_SEQUENC := "001"
       X7_REGRA   := "IIF(EMPTY(M->NJR_MODAL),'',NK5->NK5_DESMOD)"
       X7_CDOMIN  := "NJR_DESMOD"
       X7_TIPO    := "P"
       X7_SEEK    := "S"
       X7_ALIAS   := "NK5"
       X7_ORDEM   := 1
       X7_CONDIC  := ".Not.Empty(M->NJR_MODAL)"
       X7_CHAVE   := "xFilial('NK5')+M->NJR_MODAL"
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

/*==============================================================================*/
cAlias := "NJR"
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
cOrdem := Soma1(cOrdem)
dbAppend()
	XA_ALIAS   := cAlias
	XA_ORDEM   := cOrdem
	XA_DESCRIC := "Quantidades"
	XA_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	XA_ALIAS   := cAlias
	XA_ORDEM   := cOrdem
	XA_DESCRIC := "Recebimento"
	XA_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	XA_ALIAS   := cAlias
	XA_ORDEM   := cOrdem
	XA_DESCRIC := "Financeiro"
	XA_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	XA_ALIAS   := cAlias
	XA_ORDEM   := cOrdem
	XA_DESCRIC := "Logistica"
	XA_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
//cOrdem := Soma1(cOrdem)
//dbAppend()
//	XA_ALIAS   := cAlias
//	XA_ORDEM   := cOrdem
//	XA_DESCRIC := "Despesas"
//	XA_PROPRI  := "S"
//dbUnLock()
///*==============================================================================*/

Return( Nil )


/** {Protheus.doc} AjustaSXB
Função para compatibilizar o dicionario de consulta padrao da tabela

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSXB()
Local cAlias := ""

/*==============================================================================*/
cAlias := "NJR   "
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
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "1"
	XB_SEQ    := "01"
	XB_COLUNA := "DB"
	XB_DESCRI := "Contratos"
	XB_CONTEM := "NJR"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "2"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := "Codigo"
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
	XB_DESCRI := "Codigo"
	XB_CONTEM := "NJR_CODCTR"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "02"
	XB_DESCRI := "Descricao"
	XB_CONTEM := "NJR_DESCRI"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "03"
	XB_DESCRI := "Nom.Ent."
	XB_CONTEM := "Posicione('NJ0',1,xFilial('NJ0')+NJR->NJR_CODENT+NJR->NJR_LOJENT,'NJ0_NOME')"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "05"
	XB_DESCRI := "Nom.Loj."
	XB_CONTEM := "Posicione('NJ0',1,xFilial('NJ0')+NJR->NJR_CODENT+NJR->NJR_LOJENT,'NJ0_NOMLOJ')"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "5"
	XB_SEQ    := "01"
	XB_DESCRI := "Codigo"
	XB_CONTEM := "NJR->NJR_CODCTR"
dbUnLock()
/*==============================================================================*/

/*==============================================================================*/
cAlias := "NJR001"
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
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "1"
	XB_SEQ    := "01"
	XB_COLUNA := "DB"
	XB_DESCRI := "Contratos"
	XB_CONTEM := "NJR"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "2"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := "Codigo"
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
	XB_DESCRI := "Codigo"
	XB_CONTEM := "NJR_CODCTR"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "02"
	XB_DESCRI := "Descricao"
	XB_CONTEM := "NJR_DESCRI"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "03"
	XB_DESCRI := "Nom.Ent."
	XB_CONTEM := "Posicione('NJ0',1,xFilial('NJ0')+NJR->NJR_CODENT+NJR->NJR_LOJENT,'NJ0_NOME')"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "05"
	XB_DESCRI := "Nom.Loj."
	XB_CONTEM := "Posicione('NJ0',1,xFilial('NJ0')+NJR->NJR_CODENT+NJR->NJR_LOJENT,'NJ0_NOMLOJ')"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "5"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := "Codigo"
	XB_CONTEM := "NJR->NJR_CODCTR"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "6"
	XB_SEQ    := "01"
	XB_CONTEM := "NJR->(NJR_TIPO$'1'.And.NJR_STATUS$'A|I')"
dbUnLock()
/*==============================================================================*/


/*==============================================================================*/
cAlias := "NJR002"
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
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "1"
	XB_SEQ    := "01"
	XB_COLUNA := "DB"
	XB_DESCRI := "Contratos"
	XB_CONTEM := "NJR"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "2"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := "Codigo"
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
	XB_DESCRI := "Codigo"
	XB_CONTEM := "NJR_CODCTR"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "02"
	XB_DESCRI := "Descricao"
	XB_CONTEM := "NJR_DESCRI"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "03"
	XB_DESCRI := "Nom.Ent."
	XB_CONTEM := "Posicione('NJ0',1,xFilial('NJ0')+NJR->NJR_CODENT+NJR->NJR_LOJENT,'NJ0_NOME')"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "05"
	XB_DESCRI := "Nom.Loj."
	XB_CONTEM := "Posicione('NJ0',1,xFilial('NJ0')+NJR->NJR_CODENT+NJR->NJR_LOJENT,'NJ0_NOMLOJ')"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "5"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := "Codigo"
	XB_CONTEM := "NJR->NJR_CODCTR"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "6"
	XB_SEQ    := "01"
	XB_CONTEM := "NJR->(NJR_TIPO$'2'.And.NJR_STATUS$'A|I')"
dbUnLock()
/*==============================================================================*/


/*==============================================================================*/
cAlias := "NJR003"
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
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "1"
	XB_SEQ    := "01"
	XB_COLUNA := "DB"
	XB_DESCRI := "Contratos"
	XB_CONTEM := "NJR"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "2"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := "Codigo"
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
	XB_DESCRI := "Codigo"
	XB_CONTEM := "NJR_CODCTR"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "02"
	XB_DESCRI := "Descricao"
	XB_CONTEM := "NJR_DESCRI"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "03"
	XB_DESCRI := "Nom.Ent."
	XB_CONTEM := "Posicione('NJ0',1,xFilial('NJ0')+NJR->NJR_CODENT+NJR->NJR_LOJENT,'NJ0_NOME')"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "05"
	XB_DESCRI := "Nom.Loj."
	XB_CONTEM := "Posicione('NJ0',1,xFilial('NJ0')+NJR->NJR_CODENT+NJR->NJR_LOJENT,'NJ0_NOMLOJ')"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "5"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := "Codigo"
	XB_CONTEM := "NJR->NJR_CODCTR"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "6"
	XB_SEQ    := "01"
	XB_CONTEM := "NJR->(NJR_TIPO$'3'.And.NJR_STATUS$'A|I')"
dbUnLock()
/*==============================================================================*/



/*==============================================================================*/
cAlias := "NJR004"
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
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "1"
	XB_SEQ    := "01"
	XB_COLUNA := "DB"
	XB_DESCRI := "Contratos"
	XB_CONTEM := "NJR"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "2"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := "Codigo"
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
	XB_DESCRI := "Codigo"
	XB_CONTEM := "NJR_CODCTR"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "02"
	XB_DESCRI := "Descricao"
	XB_CONTEM := "NJR_DESCRI"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "03"
	XB_DESCRI := "Nom.Ent."
	XB_CONTEM := "Posicione('NJ0',1,xFilial('NJ0')+NJR->NJR_CODENT+NJR->NJR_LOJENT,'NJ0_NOME')"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "05"
	XB_DESCRI := "Nom.Loj."
	XB_CONTEM := "Posicione('NJ0',1,xFilial('NJ0')+NJR->NJR_CODENT+NJR->NJR_LOJENT,'NJ0_NOMLOJ')"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "5"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := "Codigo"
	XB_CONTEM := "NJR->NJR_CODCTR"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "6"
	XB_SEQ    := "01"
	XB_CONTEM := "NJR->(NJR_TIPO$'4'.And.NJR_STATUS$'A|I')"
dbUnLock()
/*==============================================================================*/
cAlias := "NJR005" //Emerson 23/10/2014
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
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "1"
	XB_SEQ    := "01"
	XB_COLUNA := "DB"
	XB_DESCRI := "Ctr.Compra Sem Troca"
	XB_CONTEM := "NJR"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "2"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := "Codigo"
	XB_CONTEM := ""
dbUnLock()
/*/
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "3"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := "Cadastrar Novo"
	XB_CONTEM := "01"
dbUnLock()
/*/
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := "Codigo"
	XB_CONTEM := "NJR_CODCTR"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "02"
	XB_DESCRI := "Descricao"
	XB_CONTEM := "NJR_DESCRI"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "03"
	XB_DESCRI := "Nom.Ent."
	XB_CONTEM := "Posicione('NJ0',1,xFilial('NJ0')+NJR->NJR_CODENT+NJR->NJR_LOJENT,'NJ0_NOME')"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "4"
	XB_SEQ    := "01"
	XB_COLUNA := "05"
	XB_DESCRI := "Nom.Loj."
	XB_CONTEM := "Posicione('NJ0',1,xFilial('NJ0')+NJR->NJR_CODENT+NJR->NJR_LOJENT,'NJ0_NOMLOJ')"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "5"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := "Codigo"
	XB_CONTEM := "NJR->NJR_CODCTR"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "6"
	XB_SEQ    := "01"
	XB_CONTEM := 	"NJR->NJR_TIPO == '1' .and. ! NJR->NJR_USADO = .T. .and. NJR->(NJR_CODENT+NJR_LOJENT) == POSICIONE('NJ0', 4, xFilial('NJ0')+M->(ADA_CODCLI+ADA_LOJCLI),'NJ0_CODENT')+POSICIONE('NJ0', 4, xFilial('NJ0')+M->(ADA_CODCLI+ADA_LOJCLI),'NJ0_LOJENT')"
dbUnLock()
/*==============================================================================*/

// -- Retorna a Picture do Campo Tentei PesqPict,X3Picture() e n. funcionaram --//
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

Return( Nil )
