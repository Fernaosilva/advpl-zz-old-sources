#INCLUDE "Protheus.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function AjustaNJM()
/*
---NÃO RETIRAR
*Necessário a inserção desse DUMMY para a versão TDS 11.3, e também para a consulta de funções no RPO. 
*/
Return NIL

/** {Protheus.doc} AjustaSIX
Função para compatibilizar o dicionario de indices da tabela

@param: 	Nil
@author: 	Inovação - Agroindústria
@since: 	08/06/2010
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSIX()
Local cAlias := ""
Local cOrdem := ""

/*==============================================================================*/
cAlias := "NJM"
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
	CHAVE     := "NJM_FILIAL+NJM_CODROM+NJM_ITEROM"
	DESCRICAO := "Romaneio+Item Rom."
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NJM_FILIAL+NJM_DOCNUM+NJM_DOCSER+NJM_ITEROM"
	DESCRICAO := "Documento+Serie+Item Rom."
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NJM_FILIAL+NJM_PEDIDO"
	DESCRICAO := "Pedido"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NJM_IDMOV+NJM_FILIAL+NJM_CODROM+NJM_ITEROM"
	DESCRICAO := "ID Moviment.+Filial+Romaneio+Item Rom."
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	INDICE    := cAlias
	ORDEM     := cOrdem
	CHAVE     := "NJM_FILIAL+NJM_DOCNUM+NJM_DOCSER+NJM_CODENT+NJM_LOJENT+NJM_CODPRO+NJM_DOCITE+NJM_TPFORM"
	DESCRICAO := "Documento+Serie+Entidade+Loja+Produto+Item Nota+Form Prop"
	PROPRI    := "S"
	SHOWPESQ  := "S"
dbUnLock()
/*==============================================================================*/

Return( Nil )


/** {Protheus.doc} AjustaSX2
Função para compatibilizar o dicionario de tabelas

@param: 	Nil
@author: 	Inovação - Agroindústria
@since: 	08/06/2010
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSX2()
Local cAlias  := ""
Local cTabela := ""
Local cModo	:= "E"
Local cModoUN := "E"
Local cModoEMP:= "E"

/*==============================================================================*/
cAlias  := "NJM"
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
	X2_NOME    := "Dados Fiscais do Romaneio"
	X2_MODO    := cModo
	X2_MODOUN  := cModoUN
	X2_MODOEMP := cModoEMP
	X2_UNICO   := "NJM_FILIAL+NJM_CODROM+NJM_ITEROM"
dbUnLock()
If lApagarMV
	TCDelFile(cTabela)
EndIf
/*==============================================================================*/

Return( Nil )

/** {Protheus.doc} AjustaSX3
Função para compatibilizar o dicionario de campos da tabela

@param: 	Nil
@author: 	Inovação - Agroindústria
@since: 	08/06/2010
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
cAlias := "NJM"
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
	X3_CAMPO   := "NJM_FILIAL"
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
	X3_CAMPO   := "NJM_CODROM"
	X3_TIPO    := "C"
	X3_TAMANHO := 10
	X3_PICTURE := "@!"
	X3_TITULO  := "Cod.Romaneio"
	X3_DESCRIC := "Codigo do Romaneio"
	X3_VISUAL  := "V"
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
	X3_CAMPO   := "NJM_ITEROM"
	X3_TIPO    := "C"
	X3_TAMANHO := 2
	X3_PICTURE := "@!"
	X3_TITULO  := "Item Rom."
	X3_DESCRIC := "Item do Romaneio"
	X3_VISUAL  := "V"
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
	X3_CAMPO   := "NJM_IDMOV"
	X3_TIPO    := "C"
	X3_TAMANHO := 10
	X3_PICTURE := "@!"
	X3_TITULO  := "ID Moviment."
	X3_DESCRIC := "ID da Movimentação"
	X3_F3      := "NKM"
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
	X3_CAMPO   := "NJM_CODENT"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "NJ0_CODENT" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Cod.Entidade"
	X3_DESCRIC := "Codigo da Entidade"
	X3_F3      := "NJ0"
	X3_BROWSE  := "N"
	X3_TRIGGER := "S"
	X3_PROPRI  := "S"
	X3_GRPSXG  := "001"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJM_LOJENT"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "NJ0_LOJENT" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Loj.Entidade"
	X3_DESCRIC := "Loja da Entidade"
	X3_VALID   := "ExistCpo('NJ0',FwFldGet('NJM_CODENT')+FwFldGet('NJM_LOJENT'))"
	X3_TRIGGER := "S"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_GRPSXG  := "002"
	X3_USADO   := cUsadoObr
	X3_RESERV  := cReservObr
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJM_NOMENT"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "A1_NOME" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Nom.Entidade"
	X3_DESCRIC := "Nome da Entidade"
	X3_INIBRW  := "POSICIONE('NJ0',1,XFILIAL('NJ0')+NJM->NJM_CODENT+NJM->NJM_LOJENT,'NJ0_NOME')"
	X3_RELACAO := "IF(!INCLUI,POSICIONE('NJ0',1,XFILIAL('NJ0')+NJM->NJM_CODENT+NJM->NJM_LOJENT,'NJ0_NOME'),' ')"
	X3_CONTEXT := "V"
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
	X3_CAMPO   := "NJM_NLJENT"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "A1_NREDUZ" )[1]
	X3_PICTURE := "@!"
	X3_TITULO  := "Nom.Loj.Ent."
	X3_DESCRIC := "Nome da Loja da Entidade"
	X3_INIBRW  := "POSICIONE('NJ0',1,XFILIAL('NJ0')+NJM->NJM_CODENT+NJM->NJM_LOJENT,'NJ0_NOMLOJ')"
	X3_RELACAO := "IF(!INCLUI,POSICIONE('NJ0',1,XFILIAL('NJ0')+NJM->NJM_CODENT+NJM->NJM_LOJENT,'NJ0_NOMLOJ'),' ')"
	X3_CONTEXT := "V"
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
	X3_CAMPO   := "NJM_CODSAF"
	X3_TIPO    := "C"
	X3_TAMANHO := 15
	X3_PICTURE := "@!"
	X3_TITULO  := "Cod. Safra"
	X3_DESCRIC := "Safra do Romaneio"
	X3_F3      := "NJU"
	X3_VALID   := "ExistCpo('NJU', M->NJM_CODSAF).And.OGA250ACTR()"
	X3_TRIGGER := "S"
	X3_PROPRI  := "S"
	X3_BROWSE  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO 	:= cAlias
	X3_ORDEM   	:= cOrdem
	X3_CAMPO   	:= "NJM_TALHAO"
	X3_TIPO    	:= "C"
	X3_TAMANHO 	:= 10
	X3_PICTURE 	:= "@!"
	X3_TITULO  	:= "Talhão"
	X3_DESCRIC  	:= "Código do talhão"
	X3_BROWSE  	:= "S"
	X3_PROPRI     := "S"
	X3_USADO   	:= cUsadoOpc
	X3_RESERV 	    := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJM_CODPRO"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "B1_COD" )[ 1 ]
	X3_PICTURE := "@!"
	X3_TITULO  := "Cod. Produto"
	X3_DESCRIC := "Codigo do Produto"
	X3_F3      := "SB1"    
	X3_VALID   := "Vazio().Or.ExistCpo('SB1', M->NJM_CODPRO)"
	X3_VISUAL  := ""
	X3_TRIGGER := "S"
	X3_PROPRI  := "S"
	X3_BROWSE  := "N"
	X3_GRPSXG  := "030"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJM_DESPRO"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "B1_DESC" )[ 1 ]
	X3_PICTURE := "@!"
	X3_TITULO  := "Des. Produto"
	X3_DESCRIC := "Descricao do Produto"
	X3_INIBRW  := "POSICIONE('SB1',1,XFILIAL('SB1')+NJM->NJM_CODPRO,'B1_DESC')"
	X3_RELACAO := "IF(!INCLUI,POSICIONE('SB1',1,XFILIAL('SB1')+NJM->NJM_CODPRO,'B1_DESC'),' ')"
	X3_CONTEXT := "V"
	X3_VISUAL  := "V"
	X3_PROPRI  := "S"
	X3_BROWSE  := "N"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservopc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJM_UM1PRO"
	X3_TIPO    := "C"
	X3_TAMANHO := 2
	X3_PICTURE := "@!"
	X3_TITULO  := "Unid.Med."
	X3_DESCRIC := "Unidade de Medida do Produto"
	X3_F3      := "SAH"
	X3_VALID   := "Vazio().Or.ExistCpo('SAH')"
	X3_VISUAL  := "V"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJM_LOCAL"
	X3_TIPO    := "C"
	X3_TAMANHO := TamSX3( "NNR_CODIGO" )[ 1 ]
	X3_PICTURE := "@!"
	X3_TITULO  := "Local"
	X3_DESCRIC := "Codigo do Local"
	X3_F3      := "NNR"    
	X3_VALID   := "Vazio().Or.ExistCpo('NNR', M->NJM_LOCAL)"
	X3_VISUAL  := ""
	X3_TRIGGER := "S"
	X3_PROPRI  := "S"
	X3_BROWSE  := "N"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJM_CODCTR"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Contrato"
	X3_DESCRIC := "Codigo do Contrato"
	X3_F3      := "NJRNJJ"
	X3_VALID   := "OGA330VLD(FwFldGet('NJM_CODCTR'),FwFldGet('NJJ_TIPO')).And.OGA250VCTR()"
	X3_TRIGGER := "S"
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
	X3_CAMPO   := "NJM_DESCTR"
	X3_TIPO    := "C"
	X3_TAMANHO := 40
	X3_PICTURE := "@!"
	X3_TITULO  := "Desc.Contr."
	X3_DESCRIC := "Descricao do Contrato"
	X3_RELACAO := "If (Inclui,' ',Posicione('NJR',1,xFilial('NJR')+NJM->NJM_CODCTR,'NJR_DESCRI'))"
	X3_INIBRW  := "Posicione('NJR',1,xFilial('NJR')+NJM->NJM_CODCTR,'NJR_DESCRI')"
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
	X3_CAMPO   := "NJM_OPEFIS"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_TITULO  := "Oper.Fis."
	X3_DESCRIC := "Codigo Operacao Fiscal"
	X3_F3      := "DJ"
	X3_VALID   := "Vazio().Or.ExistCpo('SX5','DJ'+M->NJM_OPEFIS)"
	X3_TRIGGER := "S"
	X3_PROPRI  := "S"
	X3_BROWSE  := "N"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJM_TES" 
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "TES"
	X3_DESCRIC := "Cod. TES p/ Mov. Estoque"
	X3_F3      := "SF4"
	X3_VALID   := "Vazio().Or.ExistCpo('SF4')"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJM_PERDIV"
	X3_TIPO    := "N"
	X3_TAMANHO := 9
	X3_DECIMAL := 5
	X3_PICTURE := "@E 999.99999"
	X3_TITULO  := "Perc.Div."
	X3_DESCRIC := "Percentual de Divisao"
	X3_VALID   := "Positivo() .And. FwFldGet('NJM_PERDIV') <= 100"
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
	X3_CAMPO   := "NJM_LOTCTL"
	X3_TIPO    := "C"
	X3_TAMANHO := 10
	X3_DECIMAL := 0
	X3_TITULO  := "Lote"
	X3_DESCRIC := "Lote"
	X3_VISUAL  := "R"
	X3_CONTEXT := "A"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
	X3_GRPSXG  := "068"
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJM_QTDFCO"
	X3_TIPO    := "N"
	X3_TAMANHO := 11
	X3_DECIMAL := 4
	X3_PICTURE := "@E 999,999.9999"
	X3_TITULO  := "Qtd. Fisica"
	X3_DESCRIC := "Quantidade FÍSICA"
	X3_VISUAL  := "A"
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
	X3_CAMPO   := "NJM_TPFORM"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "@!"
	X3_TITULO  := "Form.Prop."
	X3_DESCRIC := "Tipo do Formulario"
	X3_RELACAO := "'1'"
	X3_CBOX    := "1=Sim;2=Nao"
	X3_VALID   := "Pertence('12')"
	X3_WHEN    := " "
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJM_DOCSER" 
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "Serie NF"
	X3_DESCRIC := "Serie do Documento Fiscal"
	X3_WHEN    := "FwFldGet('NJM_TPFORM')='2'.Or.FwFldGet('NJJ_TIPENT')='2'"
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
	X3_CAMPO   := "NJM_DOCNUM" 
	X3_TIPO    := "C"
	X3_TAMANHO := 9
	X3_TITULO  := "Numero NF"
	X3_DESCRIC := "Numero do Documento Fiscal"
	X3_WHEN    := "FwFldGet('NJM_TPFORM')='2'.Or.FwFldGet('NJJ_TIPENT')='2'"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_GRPSXG  := "018"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJM_DOCITE"
	X3_TIPO    := "C"
	X3_TAMANHO := 2
	X3_TITULO  := "Item DocFis"
	X3_DESCRIC := "Item do Documento Fiscal"
	X3_BROWSE  := "N"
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
	X3_CAMPO   := "NJM_DOCEMI"
	X3_TIPO    := "D"
	X3_TAMANHO := 8
	X3_TITULO  := "Emissao NF"
	X3_DESCRIC := "Emissao do Documento Fiscal"
	X3_WHEN    := "FwFldGet('NJM_TPFORM')='2'.Or.FwFldGet('NJJ_TIPENT')='2'"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJM_DOCESP"
	X3_TIPO    := "C"
	X3_TAMANHO := 5
	X3_PICTURE := "@!"
	X3_TITULO  := "Especie NF"
	X3_DESCRIC := "Especie do Documento Fiscal"
	X3_F3      := "42"
	X3_VALID   := "Vazio().Or.ExistCpo('SX5','42'+FwFldGet('NJM_DOCESP'))"
	X3_WHEN    := "FwFldGet('NJM_TPFORM')='2'.Or.FwFldGet('NJJ_TIPENT')='2'"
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
	X3_CAMPO   := "NJM_CHVNFE"
	X3_TIPO    := "C"
	X3_TAMANHO := 44
	X3_PICTURE := "@!"
	X3_TITULO  := "Chave NFe"
	X3_DESCRIC := "Chave da NFe SEFAZ"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
//	X3_VALID   := 
	X3_WHEN    := "FwFldGet('NJM_DOCESP')='SPED'"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJM_MSGNFS"
	X3_TIPO    := "C"
	X3_TAMANHO := 60
    X3_PICTURE := "@!"
	X3_TITULO  := "Mens.p/ Nota"
	X3_DESCRIC := "Mensagem do Documento Fiscal"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJM_QTDFIS"
	X3_TIPO    := "N"
	X3_TAMANHO := 11
	X3_DECIMAL := 4
	X3_PICTURE := "@E 999,999.9999"
	X3_TITULO  := "Qtd. Fiscal"
	X3_DESCRIC := "Quantidade Fiscal"
	X3_WHEN    := "FwFldGet('NJM_TPFORM')='2'.Or.FwFldGet('NJJ_TIPENT')='2'"
	X3_TRIGGER := "S"
	X3_PROPRI  := "S"
	X3_BROWSE  := "N"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJM_VLRUNI"
	X3_TIPO    := TamSx3('D1_VUNIT')[3]
	X3_TAMANHO := TamSx3('D1_VUNIT')[1]
	X3_DECIMAL := TamSx3('D1_VUNIT')[2]
	X3_PICTURE := fGetMask('D1_VUNIT')
	X3_TITULO  := "Vlr. Unit."
	X3_DESCRIC := "Valor Unitario"
	X3_WHEN    := "FwFldGet('NJM_TPFORM')='2'.Or.FwFldGet('NJJ_TIPENT')='2'"
	X3_TRIGGER := "S"
	X3_PROPRI  := "S"
	X3_BROWSE  := "N"
	X3_USADO   := UsdVrUnOpc
	X3_RESERV  := ResVrUnOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJM_VLRTOT"
	X3_TIPO    := "N"
	X3_TAMANHO := 14
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Valor Total"
	X3_DESCRIC := "Valor Total"
	X3_WHEN    := "FwFldGet('NJM_TPFORM')='2'.Or.FwFldGet('NJJ_TIPENT')='2'"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJM_FRETE"
	X3_TIPO    := "N"
	X3_TAMANHO := 14
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Valor Frete"
	X3_DESCRIC := "Valor Total Frete"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJM_SEGURO"
	X3_TIPO    := "N"
	X3_TAMANHO := 14
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Valor Seguro"
	X3_DESCRIC := "Valor Total Seguro"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJM_DESPES"
	X3_TIPO    := "N"
	X3_TAMANHO := 14
	X3_DECIMAL := 2
	X3_PICTURE := "@E 999,999,999.99"
	X3_TITULO  := "Valor Despesa"
	X3_DESCRIC := "Valor Total Despesa"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJM_NFPSER" 
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "Ser. NFP"
	X3_DESCRIC := "Serie da NF do Produtor"
	//VALIDAÇÃO COOPERMIL NÃO LEVAR PARA O PRODUTO PADRAO
//	X3_VALID   := "IIf(Substr(FwFldGet('NJM_NFPSER'),1,1)$' 0',.f.,.t.)"
//	X3_WHEN    := "FwFldGet('NJM_TPFORM')='1'" 
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJM_NFPNUM" 
	X3_TIPO    := "C"
	X3_TAMANHO := 9
	X3_PICTURE := "@!"
	X3_TITULO  := "Num. NFP"
	X3_DESCRIC := "Numero da NF do Produtor"
//	X3_WHEN    := "FwFldGet('NJM_TPFORM')='1'"
	X3_BROWSE  := "N"
	X3_PROPRI  := "S"
	X3_GRPSXG  := "018"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJM_TIPO"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Tipo"
	X3_DESCRIC := "Tipo do Controle"
	X3_RELACAO := ""
	X3_VALID   := "ExistCpo('SX5','K5'+M->NJM_TIPO)"
	X3_PROPRI  := "S"
	X3_BROWSE  := "N"
	X3_USADO   := cUsadoNao
	X3_RESERV  := cReservNao
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJM_TRANS"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Transação"
	X3_DESCRIC := "Transação"
	X3_RELACAO := "'1'"
	X3_VALID   := "Pertence('12')"
	X3_CBOX    := "1=Entrega;2=Devolução"
	X3_PROPRI  := "S"
	X3_BROWSE  := "N"
	X3_USADO   := cUsadoNao
	X3_RESERV  := cReservNao
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJM_TIPMOV" 
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "TIP MOV"
	X3_DESCRIC := "TIPO DE MOVIMENTO"
	X3_RELACAO := "'1'"
	X3_VALID   := "Pertence('12')"
	X3_CBOX    := "1=Física;2=Financeira"
	X3_VISUAL  := "V"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoNao
	X3_RESERV  := cReservNao
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJM_CONDPG"
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_PICTURE := "@!"
	X3_TITULO  := "Cond. Pg."
	X3_DESCRIC := "Condicao de Pagamento"
	X3_F3      := "SE4"
	X3_VALID   := "ExistCpo('SE4')"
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
	X3_CAMPO   := "NJM_PEDIDO"
	X3_TIPO    := "C"
	X3_TAMANHO := 6
	X3_PICTURE := "@!"
	X3_TITULO  := "Pedido"
	X3_DESCRIC := "Codigo do Pedido de Venda"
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
	X3_CAMPO   := "NJM_STAFIS"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_TITULO  := "Sts. Fiscal"
	X3_DESCRIC := "Status Fiscal"
	X3_RELACAO := "'1'"
	X3_VALID   := "Pertence('123')"
	X3_CBOX    := "1=Sem Fiscal;2=Com Fiscal;3=Gerencial"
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
	X3_CAMPO   := "NJM_DTRANS"
	X3_TIPO    := "D"
	X3_TAMANHO := 8
	X3_TITULO  := "Data Transac"
	X3_DESCRIC := "Data da Transação"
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
	X3_CAMPO   := "NJM_ITVDAP"
	X3_TIPO    := "C"
	X3_TAMANHO := 1
	X3_PICTURE := "@!"
	X3_TITULO  := "Incent.DAP?"
	X3_DESCRIC := "Possui o Incentivo DAP"
	X3_RELACAO := "'2'"
	X3_CBOX    := "1=Sim;2=Nao"
	X3_VALID   := "Pertence('12')"
	X3_BROWSE  := "S"
	X3_PROPRI  := "S"
	X3_USADO   := cUsadoNao
	X3_RESERV  := cReservNao
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
    X3_ARQUIVO := cAlias
    X3_ORDEM   := cOrdem
    X3_CAMPO   := "NJM_TRSERV"
    X3_TIPO    := "C"
    X3_TAMANHO := 1
    X3_PICTURE := "@!"
    X3_TITULO  := "Transf.Serv.?"
    X3_DESCRIC := "Transfere Serviços?"
    X3_RELACAO := "'0'"
    X3_CBOX    := "0=Não;1=Tarifa Origem;2=Tarifa Destino"
    X3_VALID   := "Pertence('012')"
    X3_BROWSE  := "N"
    X3_PROPRI  := "S"
	X3_USADO   := cUsadoOpc
	X3_RESERV  := cReservOpc
dbUnLock()
/*==============================================================================*/
cOrdem := Soma1(cOrdem)
dbAppend()
	X3_ARQUIVO := cAlias
	X3_ORDEM   := cOrdem
	X3_CAMPO   := "NJM_CODAUT"   //NJP_ITEM
	X3_TIPO    := "C"
	X3_TAMANHO := 3
	X3_TITULO  := "Num.Aut."
	X3_DESCRIC := "Numero Autorizacao"
	X3_F3      := "NJM001"
	X3_VALID   := "Vazio().Or.ExistCpo('NJP',FwFldGet('NJM_CODCTR')+FwFldGet('NJM_CODAUT'))"
	X3_BROWSE  := "S"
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
@author: 	Inovação - Agroindústria
@since: 	08/06/2010
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSX7()
Local cAlias := ""

/*==============================================================================*/
cAlias := "NJM_"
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
	X7_CAMPO   := "NJM_CODENT"
	X7_SEQUENC := "001"
	X7_REGRA   := "NJ0->NJ0_NOME"
	X7_CDOMIN  := "NJM_NOMENT"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NJ0"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NJ0')+FwFldGet('NJM_CODENT')"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJM_CODENT"
	X7_SEQUENC := "002"
	X7_REGRA   := "NJ0->NJ0_NOMLOJ"
	X7_CDOMIN  := "NJM_NLJENT"
	X7_TIPO    := "P"	
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJM_CODENT"
	X7_SEQUENC := "003"
	X7_REGRA   := "Space(TamSX3('NJM_CODCTR')[1])"
	X7_CDOMIN  := "NJM_CODCTR"
	X7_TIPO    := "P"	
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJM_LOJENT"
	X7_SEQUENC := "003"
	X7_REGRA   := "Space(TamSX3('NJM_CODCTR')[1])"
	X7_CDOMIN  := "NJM_CODCTR"
	X7_TIPO    := "P"	
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJM_CODCTR"
	X7_SEQUENC := "001"
	X7_REGRA   := "NJR->NJR_CODENT"
	X7_CDOMIN  := "NJM_CODENT"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NJR"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NJR')+FwFldGet('NJM_CODCTR')"
	X7_PROPRI  := "S"
	X7_CONDIC  := "!Empty(FwFldGet('NJM_CODCTR'))"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJM_CODCTR"
	X7_SEQUENC := "002"
	X7_REGRA   := "NJR->NJR_LOJENT"
	X7_CDOMIN  := "NJM_LOJENT"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NJR"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NJR')+FwFldGet('NJM_CODCTR')"
	X7_PROPRI  := "S"
	X7_CONDIC  := "!Empty(FwFldGet('NJM_CODCTR'))"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJM_CODCTR"
	X7_SEQUENC := "003"
	X7_REGRA   := "NJR->NJR_DESCRI"
	X7_CDOMIN  := "NJM_DESCTR"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NJR"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NJR')+FwFldGet('NJM_CODCTR')"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJM_LOJENT"
	X7_SEQUENC := "001"
	X7_REGRA   := "NJ0->NJ0_NOME"
	X7_CDOMIN  := "NJM_NOMENT"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "NJ0"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('NJ0')+FwFldGet('NJM_CODENT')+FwFldGet('NJM_LOJENT')"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJM_LOJENT"
	X7_SEQUENC := "002"
	X7_REGRA   := "NJ0->NJ0_NOMLOJ"
	X7_CDOMIN  := "NJM_NLJENT"
	X7_TIPO    := "P"	
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJM_LOJENT"
	X7_SEQUENC := "003"
	X7_REGRA   := "Space(TamSX3('NJM_CODCTR')[1])"
	X7_CDOMIN  := "NJM_CODCTR"
	X7_TIPO    := "P"	
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJM_CODPRO"
	X7_SEQUENC := "001"
	X7_REGRA   := "SB1->B1_DESC"
	X7_CDOMIN  := "NJM_DESPRO"
	X7_TIPO    := "P"
	X7_SEEK    := "S"
	X7_ALIAS   := "SB1"
	X7_ORDEM   := 1
	X7_CHAVE   := "xFilial('SB1')+M->NJM_CODPRO"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJM_CODPRO"
	X7_SEQUENC := "002"
	X7_REGRA   := "SB1->B1_UM"
	X7_CDOMIN  := "NJM_UM1PRO"
	X7_TIPO    := "P"
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJM_QTDFIS"
	X7_SEQUENC := "001"
	X7_REGRA   := "FwFldGet('NJM_QTDFIS')*FwFldGet('NJM_VLRUNI')"
	X7_CDOMIN  := "NJM_VLRTOT"
	X7_TIPO    := "P"	
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/
dbAppend()
	X7_CAMPO   := "NJM_VLRUNI"
	X7_SEQUENC := "001"
	X7_REGRA   := "FwFldGet('NJM_QTDFIS')*FwFldGet('NJM_VLRUNI')"
	X7_CDOMIN  := "NJM_VLRTOT"
	X7_TIPO    := "P"	
	X7_SEEK    := "N"
	X7_PROPRI  := "S"
dbUnLock()
/*==============================================================================*/

Return( Nil )


/** {Protheus.doc} AjustaSXB
Função para compatibilizar o dicionario de consulta padrao da tabela

@param: 	Nil
@author: 	Inovação - Agroindústria
@since: 	01/06/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/
Static Function AjustaSXB()
Local cAlias := ""

/*==============================================================================*/
cAlias := "NJM001"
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
	XB_COLUNA := "RE"
	XB_DESCRI := "Autorizacao de Embarque"
	XB_CONTEM := ""
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "2"
	XB_SEQ    := "01"
	XB_COLUNA := "01"
	XB_DESCRI := "Autorizacao de Embarque"
	XB_CONTEM := "OGX012AU(FwFldGet('NJM_CODCTR'))"
dbUnLock()
dbAppend()
	XB_ALIAS  := cAlias
	XB_TIPO   := "5"
	XB_SEQ    := "01"
	XB_CONTEM := "__cCodigo"
dbUnLock()
/*==============================================================================*/

Return( Nil )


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

