#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaNKO()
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
cAlias := "NKO"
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
	CHAVE     := "NKO_FILIAL+NKO_TRCNUM+NKO_ITEM"
	DESCRICAO := "Troca Nr.+Item"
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
cAlias  := "NKO"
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
	X2_NOME    := "PRODUTOS DA TROCA"
	X2_MODO    := cModo
	X2_MODOUN  := cModoUN
	X2_MODOEMP := cModoEMP
	X2_UNICO   := "NKO_FILIAL+NKO_TRCNUM+NKO_ITEM"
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
cAlias := "NKO"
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
	X3_CAMPO   := "NKO_FILIAL"
	X3_TIPO    := TamSx3('F1_FILIAL')[3]
	X3_TAMANHO := TamSx3('F1_FILIAL')[1]
	X3_DECIMAL := TamSx3('F1_FILIAL')[2]	
	X3_PICTURE := fGetSx3('F1_FILIAL','X3_PICTURE')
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
	X3_CAMPO   := "NKO_TRCNUM"
	X3_TIPO    := TamSx3('NJR_CODCTR')[3]
	X3_TAMANHO := TamSx3('NJR_CODCTR')[1]
	X3_DECIMAL := TamSx3('NJR_CODCTR')[2]	
	X3_PICTURE := fGetSx3('NJR_CODCTR','X3_PICTURE')
	X3_TITULO  := "Codigo"
	X3_DESCRIC := "Codigo da Troca"
	X3_F3      := ""
	X3_VALID   := "NaoVazio().And.ExistChav('NKT')"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	//X3_FOLDER  := "1"
	X3_RELACAO := ""                                                                                                   
	X3_USADO   := cUsadoChv
	X3_RESERV  := cReservChv
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKO_ITEM"
	X3_TIPO    := TamSx3('ADB_ITEM')[3]
	X3_TAMANHO := TamSx3('ADB_ITEM')[1]
	X3_DECIMAL := TamSx3('ADB_ITEM')[2]	
	X3_PICTURE := fGetSx3('ADB_ITEM','X3_PICTURE')
	X3_TITULO  := "Item"
	X3_DESCRIC := "Item da Troca"
	X3_F3      := ""
	X3_VALID   := ""
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VISUAL  := "V"
	//X3_FOLDER  := "1"
	X3_RELACAO := ""                                                                                                   
	X3_USADO   := cUsadoChv
	X3_RESERV  := cReservChv
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKO_CODPRO"
	X3_TIPO    := TamSx3('ADB_CODPRO')[3]
	X3_TAMANHO := TamSx3('ADB_CODPRO')[1]
	X3_DECIMAL := TamSx3('ADB_CODPRO')[2]	
	X3_PICTURE := fGetSx3('ADB_CODPRO','X3_PICTURE')
	X3_TITULO  := "Produto"
	X3_DESCRIC := "Codigo do Produto"
	X3_F3      := "SB1"
	X3_VALID   := "A093Prod().And.ExistCpo('SB1') .And. FOG300VLD4()" //.And.Ft400Multt()"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VISUAL  := "A"
	X3_TRIGGER	:= "S"
	X3_USADO   := fGetSx3('D1_COD','X3_USADO')
	X3_RESERV  := fGetSx3('D1_COD','X3_RESERV')
dbUnLock()
/*==============================================================================*/

cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKO_DESPRO"
	X3_TIPO    := TamSx3('B1_DESC')[3]
	X3_TAMANHO := TamSx3('B1_DESC')[1]
	X3_DECIMAL := TamSx3('B1_DESC')[2]	
	X3_PICTURE := fGetSx3('B1_DESC','X3_PICTURE')
	X3_TITULO  := "Descricao"
	X3_DESCRIC := "Descricao do Produto"
	X3_RELACAO := "If (Inclui,' ',Posicione('SB1',1,xFilial('SB1')+NKO->NKO_CODPRO,'B1_DESC'))"                                                     
	X3_INIBRW  := "Posicione('SB1',1,xFilial('SB1')+NKO->NKO_CODPRO,'B1_DESC')"                     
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
	X3_CAMPO   := "NKO_UM"
	X3_TIPO    := TamSx3('B1_UM')[3]
	X3_TAMANHO := TamSx3('B1_UM')[1]
	X3_DECIMAL := TamSx3('B1_UM')[2]	
	X3_PICTURE := fGetSx3('B1_UM','X3_PICTURE')
	X3_TITULO  := "UM"
	X3_DESCRIC := "Unidade"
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
	X3_CAMPO   := "NKO_QUANT"
	X3_TIPO    := TamSx3('ADB_QUANT')[3]
	X3_TAMANHO := TamSx3('ADB_QUANT')[1]
	X3_DECIMAL := TamSx3('ADB_QUANT')[2]	
	X3_PICTURE := fGetSx3('ADB_QUANT','X3_PICTURE')
	X3_TITULO  := "Quantidade"
	X3_DESCRIC := "Quantidade Contratada"
	X3_F3      := ""
	X3_VALID   := "POSITIVO()"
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
	X3_CAMPO   := "NKO_PARIUM"
	X3_TIPO    := 'N'
	X3_TAMANHO := 8
	X3_DECIMAL := 4	
	X3_PICTURE := "@E 999.9999"
	X3_TITULO  := "Parid. em UM"
	X3_DESCRIC := "Paridade em UM"
	X3_F3      := ""
	X3_VALID   := "POSITIVO()"
	X3_WHEN	 := "M->NKT_TPPARD == '2'"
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
	X3_CAMPO   := "NKO_PRCVEN"
	X3_TIPO    := TamSx3('D1_VUNIT')[3]
	X3_TAMANHO := TamSx3('D1_VUNIT')[1]
	X3_DECIMAL := TamSx3('D1_VUNIT')[2]	
	X3_PICTURE := fGetSx3('D1_VUNIT','X3_PICTURE')
	X3_TITULO  := "Preco Venda"
	X3_DESCRIC := "Preco de Venda"
	X3_F3      := ""
	X3_VALID   := "POSITIVO()"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VISUAL  := "A"
	X3_TRIGGER := "S"
	X3_USADO   := UsdVrUnObr
	X3_RESERV  := ResVrUnObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKO_TOTAL"
	X3_TIPO    := TamSx3('ADB_TOTAL')[3]
	X3_TAMANHO := TamSx3('ADB_TOTAL')[1]
	X3_DECIMAL := TamSx3('ADB_TOTAL')[2]	
	X3_PICTURE := fGetSx3('ADB_TOTAL','X3_PICTURE')
	X3_TITULO  := "Total"
	X3_DESCRIC := "Total de Venda"
	X3_F3      := ""
	X3_VALID   := ""
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VISUAL  := "V"
	X3_TRIGGER := "S"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
//--Atençao este campo precisa ter pelo menos 4 casas decimais para que se possa 
//--fechar arredondamento de qtd entre o Ctr de compra e a qtd. vendida do item.
//-- Portanto o ERP, deve ser ajustado para trabalhar com  4 Casas decimais no vr. unitario
//-- para venda. Segundo o Chamado TSGQ90, os Cpos Abaixo precisam ser alterados todavia 
//--Faltam os Cpos da ADB e tbem todos os cpos do originacao.
//--Cpos a serem alterados segundo o chamado mencionado acima:
//--MV_ARREFAT = "N"/Campo: CK_PRCVEN/Campo: CK_VALOR/Campo: CK_PRUNIT/Campo: C6_VALOR/Campo: C6_PRUNIT
//--Campo: C6_PRCVEN/Campo: C9_PRCVEN/Campo: D2_PRCVEN/Campo: D1_VRUNIT

cOrdem := Soma1(cOrdem)    
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKO_IDXPAR"   
	X3_TIPO    := 'N'
	X3_TAMANHO := 11
	X3_DECIMAL := 4	
	X3_PICTURE := '@E 999,999.9999'
	X3_TITULO  := "Ind.Paridade"
	X3_DESCRIC := "Indice de Paridade"
	X3_F3      := ""
	X3_VALID   := "POSITIVO()"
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
	X3_CAMPO   := "NKO_QTTRC"   
	X3_TIPO    := TamSx3('ADB_TOTAL')[3]
	X3_TAMANHO := TamSx3('ADB_TOTAL')[1]
	X3_DECIMAL := TamSx3('ADB_TOTAL')[2]	
	X3_PICTURE := fGetSx3('ADB_TOTAL','X3_PICTURE')
	X3_TITULO  := "Qtidade [OM]"
	X3_DESCRIC := "Qt.Receber Troca em OM."
	X3_F3      := ""
	X3_VALID   := "POSITIVO()"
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
	X3_CAMPO   := "NKO_TES"
	X3_TIPO    := TamSx3('ADB_TES')[3]
	X3_TAMANHO := TamSx3('ADB_TES')[1]
	X3_DECIMAL := TamSx3('ADB_TES')[2]	
	X3_PICTURE := fGetSx3('ADB_TES','X3_PICTURE')
	X3_TITULO  := "TES"
	X3_DESCRIC := "Tp. Entrada/Saida"
	X3_F3      := "SF4"
	X3_VALID   := "ExistCpo('SF4')"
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
	X3_CAMPO   := "NKO_LOCAL"
	X3_TIPO    := TamSx3('ADB_LOCAL')[3]
	X3_TAMANHO := TamSx3('ADB_LOCAL')[1]
	X3_DECIMAL := TamSx3('ADB_LOCAL')[2]	
	X3_PICTURE := fGetSx3('ADB_LOCAL','X3_PICTURE')
	X3_TITULO  := "Armazem"
	X3_DESCRIC := "Armazem"
	X3_F3      := "NNR"
	X3_VALID   := "ExistCpo('NNR')"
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
	X3_CAMPO   := "NKO_CULTRA"
	X3_TIPO    := TamSx3('B5_CULTRA')[3]
	X3_TAMANHO := TamSx3('B5_CULTRA')[1]
	X3_DECIMAL := TamSx3('B5_CULTRA')[2]	
	X3_PICTURE := fGetSx3('B5_CULTRA','X3_PICTURE')
	X3_TITULO  := "Cultura"
	X3_DESCRIC := "Cultura"
	X3_F3      := "NP3"
	X3_VALID   := "Vazio().Or.ExistCpo('NP3',M->NKO_CULTRA,1) .and. fOg300SeOK('NKO_CULTRA')"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VISUAL  := "A"
	X3_TRIGGER := ""
	X3_USADO   := cUsadoOPC
	X3_RESERV  := cReservOPC
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKO_CTVAR"
	X3_TIPO    := TamSx3('B5_CTVAR')[3]
	X3_TAMANHO := TamSx3('B5_CTVAR')[1]
	X3_DECIMAL := TamSx3('B5_CTVAR')[2]	
	X3_PICTURE := fGetSx3('B5_CTVAR','X3_PICTURE')
	X3_TITULO  := "Cultivar"
	X3_DESCRIC := "Cultivar"
	X3_F3      := "NP4"
	X3_VALID   := "ExistCpo('NP4',M->NKO_CTVAR,1)"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VISUAL  := "A"
	X3_TRIGGER := ""
	X3_USADO   := cUsadoOPC
	X3_RESERV  := cReservOPC
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKO_CATEG"
	X3_TIPO    := TamSx3('B5_CATEG')[3]
	X3_TAMANHO := TamSx3('B5_CATEG')[1]
	X3_DECIMAL := TamSx3('B5_CATEG')[2]	
	X3_PICTURE := fGetSx3('B5_CATEG','X3_PICTURE')
	X3_TITULO  := "Categoria"
	X3_DESCRIC := "Categoria"
	X3_F3      := "K1"
	X3_VALID   := "ExistCpo('SX5','K1'+M->NKO_CATEG,1)"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VISUAL  := "A"
	X3_TRIGGER := ""
	X3_USADO   := cUsadoOPC
	X3_RESERV  := cReservOPC
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKO_PENE"
	X3_TIPO    := TamSx3('B5_PENE')[3]
	X3_TAMANHO := TamSx3('B5_PENE')[1]
	X3_DECIMAL := TamSx3('B5_PENE')[2]	
	X3_PICTURE := fGetSx3('B5_PENE','X3_PICTURE')
	X3_TITULO  := "Peneira"
	X3_DESCRIC := "Peneira
	X3_F3      := "NP7"
	X3_VALID   := "ExistCpo('NP7',M->NKO_PENE,1)"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VISUAL  := "A"
	X3_TRIGGER := ""
	X3_USADO   := cUsadoOPC
	X3_RESERV  := cReservOPC
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)    
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKO_VRPAUT"   
	X3_TIPO    := TamSx3('D1_VUNIT')[3]
	X3_TAMANHO := TamSx3('D1_VUNIT')[1]
	X3_DECIMAL := TamSx3('D1_VUNIT')[2]	
	X3_PICTURE := fGetSx3('D1_VUNIT','X3_PICTURE')
	X3_TITULO  := "Vr.Pauta Un."
	X3_DESCRIC := "Vr. de pauta Un. do Item"
	X3_F3      := ""
	X3_VALID   := "POSITIVO()"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VISUAL  := "V"
	X3_USADO   := UsdVrUnObr
	X3_RESERV  := ResVrUnObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NKO_VVNDTB"
	X3_TIPO    := TamSx3('D1_VUNIT')[3]
	X3_TAMANHO := TamSx3('D1_VUNIT')[1]
	X3_DECIMAL := TamSx3('D1_VUNIT')[2]	
	X3_PICTURE := fGetSx3('D1_VUNIT','X3_PICTURE')
	X3_TITULO  := "Vr.Tabela"
	X3_DESCRIC := "Vr. de Venda na Tabela"
	X3_F3      := ""
	X3_VALID   := "POSITIVO()"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_VISUAL  := "A"
	X3_TRIGGER := ""
	X3_USADO   := UsdVrUnOpc
	X3_RESERV  := ResVrUnOpc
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
Local cAlias := "NKO"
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
Local cAlias := "NKO"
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
Local cAlias := "NKO"
//** Não Possui Dados **
Return( Nil )

/*/
Static Function fGetMask(cCampo)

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
*/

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

