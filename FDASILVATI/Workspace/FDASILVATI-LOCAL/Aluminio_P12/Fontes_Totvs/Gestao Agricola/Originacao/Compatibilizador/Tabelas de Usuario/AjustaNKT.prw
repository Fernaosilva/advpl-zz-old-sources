#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaNKT()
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
cAlias := "NKT"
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
	CHAVE     := "NKT_FILIAL+NKT_TRCNUM"
	DESCRICAO := "Codigo"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NKT_FILIAL+NKT_CODCTR"
	DESCRICAO := "Ctr. Compra"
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
Local cModo	:= "C" //"E"
Local cModoUN := "C" //"E"
Local cModoEMP:= "C" //"E"

/*==============================================================================*/
cAlias  := "NKT"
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
	X2_NOME    := "Troca"
	X2_MODO    := cModo
	X2_MODOUN  := cModoUN
	X2_MODOEMP := cModoEMP
	X2_UNICO   := "NKT_FILIAL+NKT_TRCNUM"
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
	Local cUsadochv  := ""
	Local cReservchv := ""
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
	cUsadochv  		:= X3_USADO
	cReservchv 		:= X3_RESERV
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
cAlias := "NKT"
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
	X3_CAMPO   := "NKT_FILIAL"
	X3_TIPO    := TamSx3('F1_FILIAL')[3]
	X3_TAMANHO := TamSx3('F1_FILIAL')[1]
	X3_DECIMAL := TamSx3('F1_FILIAL')[2]	
	X3_PICTURE := fGetSX3('F1_FILIAL','X3_PICTURE')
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
	X3_CAMPO   := "NKT_TRCNUM"
	X3_TIPO    := TamSx3('NJR_CODCTR')[3]
	X3_TAMANHO := TamSx3('NJR_CODCTR')[1]
	X3_DECIMAL := TamSx3('NJR_CODCTR')[2]	
	X3_PICTURE := fGetSX3('NJR_CODCTR','X3_PICTURE')
	X3_TITULO  := "Codigo"
	X3_DESCRIC := "Codigo da Troca"
	X3_F3      := ""
	X3_VALID   := "NaoVazio().And.ExistChav('NKT')"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	//X3_FOLDER  := "1"
	X3_RELACAO := "GETSXENUM('NKT','NKT_TRCNUM')"                                                                                                   
	X3_USADO   := cUsadoChv	
	X3_RESERV  := cReservChv
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKT_DTNEG"
	X3_TIPO    := TamSx3('F1_EMISSAO')[3]
	X3_TAMANHO := TamSx3('F1_EMISSAO')[1]
	X3_DECIMAL := TamSx3('F1_EMISSAO')[2]	
	X3_PICTURE := fGetSX3('F1_EMISSAO','X3_PICTURE')
	X3_TITULO  := "Negociado em"
	X3_DESCRIC := "Dt. Negociacao"
	X3_RELACAO := 'ddatabase'
	X3_F3      := ""
	X3_VALID   := ""
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VISUAL  := "A"
	X3_USADO   := fGetSX3('C6_QTDENT','X3_USADO')
	X3_RESERV  := fGetSX3('C6_QTDENT','X3_RESERV')
	dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKT_TPPARD"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_DECIMAL := 0	
	X3_PICTURE := '@!'
	X3_TITULO  := "Tp. Paridade"
	X3_DESCRIC := "Tp.Parid. P/Calc.Idx.Prc"
	X3_F3      := ""
	X3_VALID   := "PERTENCE('12') .and. fOg300Vld3()"
	X3_CBOX    := "1=Por Prc.Venda;2=Por Unidade"
	X3_RELACAO := '1'
	X3_WHEN	 := 'INCLUI'		
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VISUAL  := "A"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKT_UMPAR"
	X3_TIPO    := "C"
	X3_TAMANHO := 2
	X3_DECIMAL := 0	
	X3_PICTURE := '@!'
	X3_TITULO  := "UM.Paridade"
	X3_DESCRIC := "Un. Medidade de paridade "
	X3_F3      := "SAH"
	X3_VALID   := "EXISTCPO('SAH')"
	X3_CBOX    := ""
	X3_RELACAO := ""
	X3_WHEN	 := "INCLUI .AND. M->NKT_TPPARD == '2'"		
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VISUAL  := "A"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
   X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKT_CODCTR"
	X3_TIPO    := TamSx3('NJR_CODCTR')[3]
	X3_TAMANHO := TamSx3('NJR_CODCTR')[1]
	X3_DECIMAL := TamSx3('NJR_CODCTR')[2]	
	X3_PICTURE := fGetSX3('NJR_CODCTR','X3_PICTURE')
	X3_TITULO  := "Ctr. Compra"
	X3_DESCRIC := "Contrato de Compra"
	X3_F3      := "NJR001"
	X3_VALID   := "ExistCpo('NJR')"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	//X3_FOLDER  := "1"
	X3_VISUAL  := "A"
	X3_USADO   := fGetSx3('D1_COD','X3_USADO')
	X3_RESERV  := fGetSx3('D1_COD','X3_RESERV')
dbUnLock()
/*==============================================================================*/                  
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKT_CODSAF"
	X3_TIPO    := TamSx3('NJU_CODSAF')[3]
	X3_TAMANHO := TamSx3('NJU_CODSAF')[1]
	X3_DECIMAL := TamSx3('NJU_CODSAF')[2]	
	X3_PICTURE := fGetSX3('NJU_CODSAF','X3_PICTURE')
	X3_TITULO  := "Safra	"
	X3_DESCRIC := "Codigo da Safra"
	X3_F3      := "NJU"
	X3_VALID   := "ExistCpo('NJU')"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VISUAL  := "A"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/                  
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKT_MOEDA"
	X3_TIPO    := TamSx3('NJR_MOEDA')[3]
	X3_TAMANHO := TamSx3('NJR_MOEDA')[1]
	X3_DECIMAL := TamSx3('NJR_MOEDA')[2]	
	X3_PICTURE := fGetSX3('NJR_MOEDA','X3_PICTURE')
	X3_TITULO  := "Moeda Troca"
	X3_DESCRIC := "Moeda de Troca"
	X3_F3      := ""
	X3_VALID   := ""
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VISUAL  := "A"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKT_VRVNDP"
	X3_TIPO    := TamSx3('D1_VUNIT')[3]
	X3_TAMANHO := TamSx3('D1_VUNIT')[1]
	X3_DECIMAL := TamSx3('D1_VUNIT')[2]	
	X3_PICTURE := fGetSX3('D1_VUNIT','X3_PICTURE')
	X3_TITULO  := "Vr.Vnd.Prev"
	X3_DESCRIC := "Vr. Venda Previsto"
	X3_F3      := ""
	X3_VALID   := ""
	X3_WHEN	 := 'INCLUI'
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VISUAL  := "A"
	X3_USADO   := UsdVrUnObr
	X3_RESERV  := ResVrUnObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKT_VRPAUT"
	X3_TIPO    := TamSx3('D1_VUNIT')[3]
	X3_TAMANHO := TamSx3('D1_VUNIT')[1]
	X3_DECIMAL := TamSx3('D1_VUNIT')[2]	
	X3_PICTURE := fGetSX3('D1_VUNIT','X3_PICTURE')
	X3_TITULO  := "Vr.Pauta"
	X3_DESCRIC := "Vr. Pauta"
	X3_F3      := ""
	X3_VALID   := ""
	X3_WHEN	 := 'INCLUI'
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VISUAL  := "A"
	X3_USADO   := UsdVrUnObr
	X3_RESERV  := ResVrUnObr
	dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKT_CODCLI"
	X3_TIPO    := TamSx3('ADA_CODCLI')[3]
	X3_TAMANHO := TamSx3('ADA_CODCLI')[1]
	X3_DECIMAL := TamSx3('ADA_CODCLI')[2]	
	X3_PICTURE := fGetSX3('ADA_CODCLI','X3_PICTURE')
	X3_TITULO  := "Cliente"
	X3_DESCRIC := "Codigo do cliente"
	X3_F3      := "SA1"
	X3_VALID   := ""
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VISUAL  := "V"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKT_LOJCLI"
	X3_TIPO    := TamSx3('ADA_LOJCLI')[3]
	X3_TAMANHO := TamSx3('ADA_LOJCLI')[1]
	X3_DECIMAL := TamSx3('ADA_LOJCLI')[2]	
	X3_PICTURE := fGetSX3('ADA_LOJCLI','X3_PICTURE')
	X3_TITULO  := "Loja"
	X3_DESCRIC := "Loja do Cliente"
	X3_F3      := ""
	X3_VALID   := ""
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VISUAL  := "V"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKT_CLINOM"
	X3_TIPO    := TamSx3('ADA_NOMCLI')[3]
	X3_TAMANHO := TamSx3('ADA_NOMCLI')[1]
	X3_DECIMAL := TamSx3('ADA_NOMCLI')[2]	
	X3_PICTURE := fGetSX3('ADA_NOMCLI','X3_PICTURE')
	X3_TITULO  := "Cliente Nome"
	X3_DESCRIC := "Nome do Cliente"
	X3_F3      := ""
	X3_VALID   := ""
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VISUAL  := "V"
	X3_CONTEXT := "V"
	X3_RELACAO := "IF(!INCLUI,POSICIONE('SA1',1,XFILIAL('SA1')+NKT->NKT_CODCLI+NKT->NKT_LOJCLI,'A1_NOME'),' ')"
	X3_INIBRW  := "POSICIONE('SA1',1,XFILIAL('SA1')+NKT->NKT_CODCLI+NKT->NKT_LOJCLI,'A1_NOME')"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKT_CODPRO"
	X3_TIPO    := TamSx3('ADB_CODPRO')[3]
	X3_TAMANHO := TamSx3('ADB_CODPRO')[1]
	X3_DECIMAL := TamSx3('ADB_CODPRO')[2]	
	X3_PICTURE := fGetSX3('ADB_CODPRO','X3_PICTURE')
	X3_TITULO  := "Produto"
	X3_DESCRIC := "Codigo do Produto"
	X3_F3      := ""
	X3_VALID   := ""
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VISUAL  := "V"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKT_UMPRC"
	X3_TIPO    := TamSx3('NJR_UMPRC')[3]
	X3_TAMANHO := TamSx3('NJR_UMPRC')[1]
	X3_DECIMAL := TamSx3('NJR_UMPRC')[2]	
	X3_PICTURE := fGetSX3('NJR_UMPRC','X3_PICTURE')
	X3_TITULO  := "UM. Preço"
	X3_DESCRIC := "Unidade Medida de Preço"
	X3_F3      := ""
	X3_VALID   := ""
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VISUAL  := "V"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKT_DESPRO"
	X3_TIPO    := TamSx3('B1_DESC')[3]
	X3_TAMANHO := TamSx3('B1_DESC')[1]
	X3_DECIMAL := TamSx3('B1_DESC')[2]	
	X3_PICTURE := fGetSX3('B1_DESC','X3_PICTURE')
	X3_TITULO  := "Descricao"
	X3_DESCRIC := "Descricao do Produto"
	X3_RELACAO := "If (Inclui,' ',Posicione('SB1',1,xFilial('SB1')+NKT->NKT_CODPRO,'B1_DESC'))"                                                     
	X3_INIBRW  := "Posicione('SB1',1,xFilial('SB1')+NKT->NKT_CODPRO,'B1_DESC')"                     
	X3_F3      := ""
	X3_VALID   := ""
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VISUAL  := "V"
	X3_CONTEXT := "V"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()

/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKT_QTTRC"
	X3_TIPO    := TamSx3('ADB_TOTAL')[3]
	X3_TAMANHO := TamSx3('ADB_TOTAL')[1]
	X3_DECIMAL := TamSx3('ADB_TOTAL')[2]	
	X3_PICTURE := fGetSX3('ADB_TOTAL','X3_PICTURE')
	X3_TITULO  := "Quantidade"
	X3_DESCRIC := "Qt. produto de troca"
	X3_F3      := ""
	X3_VALID   := ""
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VISUAL  := "V"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()

/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKT_CONDPG"
	X3_TIPO    := TamSx3('ADA_CONDPG')[3]
	X3_TAMANHO := TamSx3('ADA_CONDPG')[1]
	X3_DECIMAL := TamSx3('ADA_CONDPG')[2]	
	X3_PICTURE := fGetSX3('ADA_CONDPG','X3_PICTURE')
	X3_TITULO  := "Cond.Pagto"
	X3_DESCRIC := "Condicao de pagamento"
	X3_F3      := "SE4"
	X3_VALID   := "ExistCpo('SE4').And. MaVldTabPrc(M->NKT_TBPRAT,M->NKT_CONDPG,,M->NKT_DTNEG)"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VISUAL  := "A"
	X3_USADO   := fGetSX3('C6_ITEM','X3_USADO')
	X3_RESERV  := fGetSX3('C6_ITEM','X3_RESERV')
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKT_TBPRAT"
	X3_TIPO    := TamSx3('ADA_TABELA')[3]
	X3_TAMANHO := TamSx3('ADA_TABELA')[1]
	X3_DECIMAL := TamSx3('ADA_TABELA')[2]	
	X3_PICTURE := fGetSX3('ADA_TABELA','X3_PICTURE')
	X3_TITULO  := "Tabela"
	X3_DESCRIC := "Tabela de Preco"
	X3_F3      := "DA0"
	X3_VALID   := "MaVldTabPrc(M->NKT_TBPRAT,M->NKT_CONDPG,,M->NKT_DTNEG )"
	X3_WHEN	 := "INCLUI .AND. M->NKT_TPPARD == '1'"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VISUAL  := "A"
	X3_USADO   := fGetSX3('C6_QTDENT','X3_USADO')
	X3_RESERV  := fGetSX3('C6_QTDENT','X3_RESERV')
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKT_DTVCTO"
	X3_TIPO    := TamSx3('F1_EMISSAO')[3]
	X3_TAMANHO := TamSx3('F1_EMISSAO')[1]
	X3_DECIMAL := TamSx3('F1_EMISSAO')[2]	
	X3_PICTURE := fGetSX3('F1_EMISSAO','X3_PICTURE')
	X3_RELACAO := 'ddatabase'
	X3_TITULO  := "Vencto em"
	X3_DESCRIC := "Dt. Vencto do Ctr. Troca"
	X3_F3      := ""
	X3_VALID   := ""
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VISUAL  := "A"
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


/** {Protheus.doc} AjustaSX7
Função para compatibilizar o dicionario de gatilhos da tabela

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSX7()
Local cAlias := ""
//** Gatilhos internos no fonte
Return( Nil )


/** {Protheus.doc} AjustaSXA
Função para compatibilizar o dicionario de grupos dos campos da tabela

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSXA()
Local cAlias := "NKT"
Local cOrdem := ""
//** Nao Possui dados

Return( Nil )


/** {Protheus.doc} AjustaSXB
Função para compatibilizar o dicionario de consulta padrao da tabela

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function AjustaSXB()
Local cAlias := "NKT"
//** Não Possui Dados **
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