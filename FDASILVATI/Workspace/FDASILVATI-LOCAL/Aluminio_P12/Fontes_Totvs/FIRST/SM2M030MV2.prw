#INCLUDE "SM2M030.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "ISAMQRY.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} SM2M030

Pedido de Compras

@author Edson Maricate
@since 22/01/2002
@version 1.0 
/*/
//-------------------------------------------------------------------
Function SM2M030MV2(cAlias, nReg, nOpc)
Local uRet
Local i				:= 0
Local oBrowse

Private aRelImp 	:= MaFisRelImp("MT100", {"SC7", "SC8", "SWN"})
Private aRotina 	:= MenuDef()
Private aColsSDE	:= {}
Private bGDRefresh	:= {|| (oView:Refresh())}		// Efetua o Refresh da GetDados
Private bDoRefresh := {|| }
Private bRefresh   := {|| (A230RefrMVC()), Eval(bDoRefresh)}	//Efetua o Refresh da NF
Private aHeadSDE 	:= CriaAhead("SDE", "DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
Private aColsSWN 	:= {}
Private aHeadSWN 	:= CriaAhead("SWN", "WN_DOC/WN_ITEM/WN_SERIE/WN_PESSOA/WN_TIPODOC")
Private pIgnoreVRa 	:= .T.
Private lPedSelec	:= .F. //Compatibilidade Tracker Doc. Entrada (SM2M040)
Private lReDoAcol	:= .F. //Define a origem dos dados - .T. = Rest, .F. = FIRST

SmImpIntegra()

If !Empty(nOpc)
	uRet := SmExMenu(cAlias, nReg, aRotina[nOpc, 4], aRotina[nOpc, 2], STR0044)
Else
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("SC7")
	oBrowse:SetaRotina(aRotina)
	oBrowse:SetDescription(STR0007)
	
	aLegenda := M2030LEG()
	
	For i := 1 To Len(aLegenda)
		oBrowse:AddLegend(aLegenda[i][1], aLegenda[i][2], aLegenda[i][3])
	Next
	
	// Remove os botões de navegação na edição ou visualização do model
	oBrowse:SetUseCursor(.F.)
	oBrowse:Activate()
EndIf

Return uRet

//-------------------------------------------------------------------
/*/{Protheus.doc} MENUDEF

Cria o Menu da Rotina

@author Allan Constantino Bonfim
@since 14/10/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local lLoadAll   := SmAllMenu()
Local aRet := {}

ADD OPTION aRet	TITLE STR0001	ACTION "AxPesqui"			OPERATION 1 ACCESS 0 //"Pesquisar"
ADD OPTION aRet TITLE STR0002 	ACTION 'VIEWDEF.SM2M030MV2' 	OPERATION 2 ACCESS 0 //"Visualizar"
ADD OPTION aRet TITLE STR0003 	ACTION 'VIEWDEF.SM2M030MV2' 	OPERATION 3 ACCESS 0 //"Incluir"
ADD OPTION aRet TITLE STR0004 	ACTION 'VIEWDEF.SM2M030MV2' 	OPERATION 4 ACCESS 0 //"Alterar"
ADD OPTION aRet TITLE STR0005 	ACTION 'VIEWDEF.SM2M030MV2' 	OPERATION 5 ACCESS 0 //"Excluir"
ADD OPTION aRet TITLE STR0032 	ACTION 'VIEWDEF.SM2M030MV2' 	OPERATION 9 ACCESS 0 //"Copiar"
ADD OPTION aRet TITLE STR0030 	ACTION 'M2030IMP'			OPERATION 8 ACCESS 0 //"Imprimir"
ADD OPTION aRet TITLE STR0044 	ACTION 'M2030LIBE'			OPERATION 4 ACCESS 0 //"Liberar"
ADD OPTION aRet TITLE STR0050 	ACTION 'CSNOTPED("SC7")'	OPERATION 2 ACCESS 0 //"Nf de Entrada"

If lLoadAll .Or. !Empty(GetMV("MV_ARQBALA"))
	ADD OPTION aRet TITLE "Importar arq. balança" ACTION 'SmImpIntegra(.T., 2)' OPERATION 3 ACCESS 0
EndIf

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} MODELDEF

Definição do modelo de Dados

@author thiago.santos
@since 12/08/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MODELDEF()

Local oModel
Local oStruct1	:= FWFormStruct(1, "SC7")
Local oStruct2	:= FWFormStruct(1, "SC8")
Local oStruct3	:= FWFormStruct(1, "SWN")
Local oStruTot 	:= DEFSTRUTOT(1)
Local oStruDes 	:= DEFSTRUDESC(1)

oModel := MPFormModel():New("SM2M030", {|oModel| M2M030PRE(oModel)}, {|oModel| M2M030POS(oModel)}, {|oModel| M2M030GRV(oModel)}, {|oModel| M2M030CAN(oModel)})

oModel:AddFields("SC7MASTER",, oStruct1)
oModel:AddGrid("SC8DETAIL", "SC7MASTER", oStruct2, {|oModelGrid, nLine, cAction| M2M030LPRE(oModelGrid, nLine, cAction)}, {|oModelGrid, nLine| M2M030LPOS(oModelGrid, nLine)}, /*bPreVal*/, /*bPosVal*/, /* BLoad*/ )
oModel:AddGrid("SWNDETAIL", "SC8DETAIL", oStruct3, {|oModelGrid, nLine, cAction| M2M030LPRE(oModelGrid, nLine, cAction)})

// Campos do folder do rodapé Totais
oModel:AddFields("SC7TOTAIS", "SC7MASTER", oStruTot, /*bLinePre*/,  /*bPosValidacao*/, {|| LOADTOTAIS()})

// Campos do folder do rodapé Desconto/Frete/Despesa
oModel:AddFields("SC7DESCON", "SC7MASTER", oStruDes, /*bLinePre*/,  /*bPosValidacao*/, {|| LOADDESCON()})

// Adiciona a descricao do Modelo de Dados
oModel:SetDescription(STR0007) //"Pedido de Compras"
//oModel:GetModel("SC7MASTER"):SetFldNoCopy({"C7_NUMPED", "C7_EMISSAO", "C7_USUARIO"}) //Define quais campos do submodelo não serão copiados no processo de cópia do submodelo.
oModel:GetModel("SC8DETAIL"):SetFldNoCopy({"C8_NUMSC", "C8_ITEMSC", "C8_QUJE", "C8_OBS"}) //Define quais campos do submodelo não serão copiados no processo de cópia do submodelo.

// Adiciona a descricao do Componente do Modelo de Dados
oModel:GetModel("SC7MASTER"):SetDescription(STR0007) //"Pedido de Compras"
oModel:GetModel("SC8DETAIL"):SetDescription(STR0010) //"Pedido de Compras - Itens"
oModel:GetModel("SC7TOTAIS"):SetDescription("Totais") //"Totais"
oModel:GetModel("SC7DESCON"):SetDescription("Descontos/Frete/Despesas") //"Descontos/Frete/Despesas"
oModel:GetModel("SWNDETAIL"):SetDescription(STR0053) //"Descontos/Frete/Despesas"

oModel:SetRelation("SC8DETAIL", {{"C8_FILIAL", "xFilial('SC8')"}, {"C8_NUMPED", "C7_NUMPED"}, {"C8_PESSOA", "C7_PESSOA"}}, SC8->(IndexKey(6))) //C8_FILIAL+C8_NUMPED+C8_PESSOA
//oModel:SetRelation("SC8DETAIL", {{"C8_FILIAL", "xFilial('SC8')"}, {"C8_NUMPED", "C7_NUMPED"}, {"C8_PESSOA", "C7_PESSOA"}}, "C8_FILIAL+C8_NUMPED+C8_PESSOA+C8_ITEM") //C8_FILIAL+C8_NUMPED+C8_PESSOA_C8_ITEM
//oModel:SetRelation("SWNDETAIL", {{"WN_FILIAL", "xFilial('SWN')"}, {"WN_DOC", "PADR(C7_NUMPED, 3)"}, {"WN_PESSOA", "C7_PESSOA"}, {"WN_TIPODOC", "'1'"}, {"WN_ITEM", "C8_ITEM"}}, "WN_FILIAL+WN_DOC+WN_PESSOA+WN_TIPODOC+WN_ITEM") //WN_FILIAL, WN_DOC, WN_SERIE, WN_PESSOA, WN_TIPODOC, WN_ITEM
oModel:SetRelation("SWNDETAIL", {{"WN_FILIAL", "xFilial('SWN')"}, {"WN_DOC", "PADR(C7_NUMPED, LEN(SF1->F1_DOC))"}, {"WN_SERIE", "SPACE(LEN(SF1->F1_SERIE))"}, {"WN_PESSOA", "C7_PESSOA"}, {"WN_TIPODOC", "'1'"}, {"WN_ITEM", "C8_ITEM"}}, SWN->(IndexKey(1))) //WN_FILIAL, WN_DOC, WN_SERIE, WN_PESSOA, WN_TIPODOC, WN_ITEM

oModel:GetModel("SC8DETAIL"):SetNoUpdateLine(IIf (IsInCallStack({"M2030LIBE"}), .T., .F.))
oModel:GetModel("SC8DETAIL"):SetNoInsertLine(IIf (IsInCallStack({"M2030LIBE"}), .T., .F.))
oModel:GetModel("SC8DETAIL"):SetNoDeleteLine(IIf (IsInCallStack({"M2030LIBE"}), .T., .F.))
oModel:GetModel("SC8DETAIL"):SetDelAllLine(IIf (IsInCallStack({"M2030LIBE"}), .F., .T.))

//oModel:GetModel("SWNDETAIL"):SetNoInsertLine(.T.)
	
oModel:GetModel("SC8DETAIL"):SetOptional(.F.)
oModel:GetModel("SWNDETAIL"):SetOptional(.T.)

// Liga o controle de nao repeticao de linha
oModel:GetModel("SC8DETAIL"):SetUniqueLine({"C8_ITEM"})
//oModel:GetModel("SWNDETAIL"):SetUniqueLine({"WN_NDI"})


oModel:SetActivate({|oModel| M2M030ACT(oModel)})

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} DEFSTRUTOT

Estrutura auxiliar para o model Totais

@author Allan Constantino Bonfim
@since 14/10/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DEFSTRUTOT(nOpcDef)

Local aArea    	:= GetArea()
Local bValid   	:= {||}
Local bWhen    	:= {||}
Local bRelac  	:= {||}

Default nOpcDef	:= 1

If nOpcDef == 1
	oStruct := FWFormModelStruct():New()
	
	bValid :=  bValid := {|A,B,C,D| FwInitCpo(A,B,C), lRetorno := .T., FwCloseCpo(A, B, C, lRetorno), lRetorno}
	bWhen  :=  Nil
	
	oStruct:AddField( ;
		"Mercadorias"      	, ;              // [01] Titulo do campo
		"Mercadorias"      	, ;              // [02] ToolTip do campo
		"TOT_VALMER"		, ;              // [03] Id do Field
		"N"            	    , ;              // [04] Tipo do campo
		14             		, ;              // [05] Tamanho do campo
		2                  	, ;              // [06] Decimal do campo
		bValid             	, ;              // [07] Code-block de validação do campo
		Nil               	, ;              // [08] Code-block de validação When do campo
		Nil                	, ;              // [09] Lista de valores permitido do campo
		.F.                	, ;              // [10] Indica se o campo tem preenchimento obrigatório
		Nil                	, ;              // [11] Code-block de inicializacao do campo
		Nil                	, ;              // [12] Indica se trata-se de um campo chave
		.T.                	, ;              // [13] Indica se o campo pode receber valor em uma operação de update.
		.T.)          		                 // [14] Indica se o campo é virtual
	
	oStruct:AddField( ;
		"Despesas (+)"    	, ;              // [01] Titulo do campo
		"Despesas (+)"   	, ;              // [02] ToolTip do campo
		"TOT_DESPES"		, ;              // [03] Id do Field
		"N"            	    , ;              // [04] Tipo do campo
		14             		, ;              // [05] Tamanho do campo
		2                  	, ;              // [06] Decimal do campo
		bValid             	, ;              // [07] Code-block de validação do campo
		Nil               	, ;              // [08] Code-block de validação When do campo
		Nil                	, ;              // [09] Lista de valores permitido do campo
		.F.                	, ;              // [10] Indica se o campo tem preenchimento obrigatório
		Nil                	, ;              // [11] Code-block de inicializacao do campo
		Nil                	, ;              // [12] Indica se trata-se de um campo chave
		.T.                	, ;              // [13] Indica se o campo pode receber valor em uma operação de update.
		.T.)          		                 // [14] Indica se o campo é virtual
		
	oStruct:AddField( ;
		"Frete (+)"      	, ;              // [01] Titulo do campo
		"Frete (+)"      	, ;              // [02] ToolTip do campo
		"TOT_FRETE"			, ;              // [03] Id do Field
		"N"            	    , ;              // [04] Tipo do campo
		14             		, ;              // [05] Tamanho do campo
		2                  	, ;              // [06] Decimal do campo
		bValid             	, ;              // [07] Code-block de validação do campo
		Nil               	, ;              // [08] Code-block de validação When do campo
		Nil                	, ;              // [09] Lista de valores permitido do campo
		.F.                	, ;              // [10] Indica se o campo tem preenchimento obrigatório
		Nil                	, ;              // [11] Code-block de inicializacao do campo
		Nil                	, ;              // [12] Indica se trata-se de um campo chave
		.T.                	, ;              // [13] Indica se o campo pode receber valor em uma operação de update.
		.T.)          		                 // [14] Indica se o campo é virtual
	
	oStruct:AddField( ;
		"Impostos (+)"    	, ;              // [01] Titulo do campo
		"Impostos (+)"   	, ;              // [02] ToolTip do campo
		"TOT_IMPOST"		, ;              // [03] Id do Field
		"N"            	    , ;              // [04] Tipo do campo
		14             		, ;              // [05] Tamanho do campo
		2                  	, ;              // [06] Decimal do campo
		bValid             	, ;              // [07] Code-block de validação do campo
		Nil               	, ;              // [08] Code-block de validação When do campo
		Nil                	, ;              // [09] Lista de valores permitido do campo
		.F.                	, ;              // [10] Indica se o campo tem preenchimento obrigatório
		Nil                	, ;              // [11] Code-block de inicializacao do campo
		Nil                	, ;              // [12] Indica se trata-se de um campo chave
		.T.                	, ;              // [13] Indica se o campo pode receber valor em uma operação de update.
		.T.)          		                 // [14] Indica se o campo é virtual
	
	oStruct:AddField( ;
		"Descontos (-)"    	, ;              // [01] Titulo do campo
		"Descontos (-)"   	, ;              // [02] ToolTip do campo
		"TOT_VALDES"		, ;              // [03] Id do Field
		"N"            	    , ;              // [04] Tipo do campo
		14             		, ;              // [05] Tamanho do campo
		2                  	, ;              // [06] Decimal do campo
		bValid             	, ;              // [07] Code-block de validação do campo
		Nil               	, ;              // [08] Code-block de validação When do campo
		Nil                	, ;              // [09] Lista de valores permitido do campo
		.F.                	, ;              // [10] Indica se o campo tem preenchimento obrigatório
		Nil                	, ;              // [11] Code-block de inicializacao do campo
		Nil                	, ;              // [12] Indica se trata-se de um campo chave
		.T.                	, ;              // [13] Indica se o campo pode receber valor em uma operação de update.
		.T.)          		                 // [14] Indica se o campo é virtual
	
	oStruct:AddField( ;
		"Descontado IRRF"  	, ;              // [01] Titulo do campo
		"Descontado IRRF"  	, ;              // [02] ToolTip do campo
		"TOT_VALDIR"		, ;              // [03] Id do Field
		"N"            	    , ;              // [04] Tipo do campo
		14             		, ;              // [05] Tamanho do campo
		2                  	, ;              // [06] Decimal do campo
		bValid             	, ;              // [07] Code-block de validação do campo
		Nil               	, ;              // [08] Code-block de validação When do campo
		Nil                	, ;              // [09] Lista de valores permitido do campo
		.F.                	, ;              // [10] Indica se o campo tem preenchimento obrigatório
		Nil                	, ;              // [11] Code-block de inicializacao do campo
		Nil                	, ;              // [12] Indica se trata-se de um campo chave
		.T.                	, ;              // [13] Indica se o campo pode receber valor em uma operação de update.
		.T.)          		                 // [14] Indica se o campo é virtual
	
	oStruct:AddField( ;
		"Total do Pedido"  	, ;              // [01] Titulo do campo
		"Total do Pedido"  	, ;              // [02] ToolTip do campo
		"TOT_PEDIDO"		, ;              // [03] Id do Field
		"N"            	    , ;              // [04] Tipo do campo
		14             		, ;              // [05] Tamanho do campo
		2                  	, ;              // [06] Decimal do campo
		bValid             	, ;              // [07] Code-block de validação do campo
		Nil               	, ;              // [08] Code-block de validação When do campo
		Nil                	, ;              // [09] Lista de valores permitido do campo
		.F.                	, ;              // [10] Indica se o campo tem preenchimento obrigatório
		Nil                	, ;              // [11] Code-block de inicializacao do campo
		Nil                	, ;              // [12] Indica se trata-se de um campo chave
		.T.                	, ;              // [13] Indica se o campo pode receber valor em uma operação de update.
		.T.)          		                 // [14] Indica se o campo é virtual

ElseIf nOpcDef == 2

	oStruct   := FWFormViewStruct():New()

	bValid := &('{|| Nil}')
	bRelac := &('{|| Nil}')

	oStruct:AddField( ;
		"TOT_VALMER"	       	, ;              // [01] Campo
		"01"                   	, ;              // [02] Ordem
		"Mercadorias" 	       	, ;              // [03] Titulo
		"Mercadorias"			, ;              // [04] Descricao
		NIL                 	, ;              // [05] Help
		"GET"                  	, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
		"@E 999,999,999.99"    	, ;              // [07] Picture
		                       	, ;              // [08] PictVar
		                       	, ;              // [09] F3
		.F.   	               	, ;              // [10] Editavel
		                       	, ;              // [11] Folder
		                       	, ;              // [12] Group
		                       	, ;              // [13] Lista Combo
		                       	, ;              // [14] Tam Max Combo
		                       	, ;              // [15] Inic. Browse
		.F.)                    	             // [16] Virtual

	oStruct:AddField( ;
		"TOT_DESPES"           	, ;              // [01] Campo
		"02"                   	, ;              // [02] Ordem
		"Despesas (+)" 	      	, ;              // [03] Titulo
		"Despesas (+)"			, ;              // [04] Descricao
		NIL                 	, ;              // [05] Help
		"GET"                  	, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
		"@E 999,999,999.99"    	, ;              // [07] Picture
		                       	, ;              // [08] PictVar
		                       	, ;              // [09] F3
		.F.   	               	, ;              // [10] Editavel
		                       	, ;              // [11] Folder
		                       	, ;              // [12] Group
		                       	, ;              // [13] Lista Combo
		                       	, ;              // [14] Tam Max Combo
		                       	, ;              // [15] Inic. Browse
		.F.)                    	             // [16] Virtual

	oStruct:AddField( ;
		"TOT_FRETE"	           	, ;              // [01] Campo
		"03"                   	, ;              // [02] Ordem
		"Frete (+)"  	      	, ;              // [03] Titulo
		"Frete (+)"				, ;              // [04] Descricao
		NIL                 	, ;              // [05] Help
		"GET"                  	, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
		"@E 999,999,999.99"    	, ;              // [07] Picture
		                       	, ;              // [08] PictVar
		                       	, ;              // [09] F3
		.F.   	               	, ;              // [10] Editavel
		                       	, ;              // [11] Folder
		                       	, ;              // [12] Group
		                       	, ;              // [13] Lista Combo
		                       	, ;              // [14] Tam Max Combo
		                       	, ;              // [15] Inic. Browse
		.F.)                    	             // [16] Virtual

	oStruct:AddField( ;
		"TOT_IMPOST"          	, ;              // [01] Campo
		"04"                   	, ;              // [02] Ordem
		"Imposto (+)" 	      	, ;              // [03] Titulo
		"Imposto (+)"			, ;              // [04] Descricao
		NIL                 	, ;              // [05] Help
		"GET"                  	, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
		"@E 999,999,999.99"    	, ;              // [07] Picture
		                       	, ;              // [08] PictVar
		                       	, ;              // [09] F3
		.F.   	               	, ;              // [10] Editavel
		                       	, ;              // [11] Folder
		                       	, ;              // [12] Group
		                       	, ;              // [13] Lista Combo
		                       	, ;              // [14] Tam Max Combo
		                       	, ;              // [15] Inic. Browse
		.F.)                    	             // [16] Virtual

	oStruct:AddField( ;
		"TOT_VALDES"        	, ;              // [01] Campo
		"05"                   	, ;              // [02] Ordem
		"Descontos (-)"	 	   	, ;              // [03] Titulo
		"Descontos (-)"			, ;              // [04] Descricao
		NIL                 	, ;              // [05] Help
		"GET"                  	, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
		"@E 999,999,999.99"    	, ;              // [07] Picture
		                       	, ;              // [08] PictVar
		                       	, ;              // [09] F3
		.F.   	               	, ;              // [10] Editavel
		                       	, ;              // [11] Folder
		                       	, ;              // [12] Group
		                       	, ;              // [13] Lista Combo
		                       	, ;              // [14] Tam Max Combo
		                       	, ;              // [15] Inic. Browse
		.F.)                    	             // [16] Virtual

	oStruct:AddField( ;
		"TOT_VALDIR"  	       	, ;              // [01] Campo
		"06"                   	, ;              // [02] Ordem
		"Descontado IRRF" 	   	, ;              // [03] Titulo
		"Descontado IRRF"		, ;              // [04] Descricao
		NIL                 	, ;              // [05] Help
		"GET"                  	, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
		"@E 999,999,999.99"    	, ;              // [07] Picture
		                       	, ;              // [08] PictVar
		                       	, ;              // [09] F3
		.F.   	               	, ;              // [10] Editavel
		                       	, ;              // [11] Folder
		                       	, ;              // [12] Group
		                       	, ;              // [13] Lista Combo
		                       	, ;              // [14] Tam Max Combo
		                       	, ;              // [15] Inic. Browse
		.F.)                    	             // [16] Virtual

	oStruct:AddField( ;
		"TOT_PEDIDO"  	       	, ;              // [01] Campo
		"07"                   	, ;              // [02] Ordem
		"Total do Pedido" 	   	, ;              // [03] Titulo
		"Total do Pedido"		, ;              // [04] Descricao
		NIL                 	, ;              // [05] Help
		"GET"                  	, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
		"@E 999,999,999.99"    	, ;              // [07] Picture
		                       	, ;              // [08] PictVar
		                       	, ;              // [09] F3
		.F.   	               	, ;              // [10] Editavel
		                       	, ;              // [11] Folder
		                       	, ;              // [12] Group
		                       	, ;              // [13] Lista Combo
		                       	, ;              // [14] Tam Max Combo
		                       	, ;              // [15] Inic. Browse
		.F.)                    	             // [16] Virtual
	
EndIf
								
RestArea(aArea)

Return oStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} DEFSTRUDESC

Estrutura auxiliar para o model Descontos (Descontos/Fretes/Despesas)

@author Allan Constantino Bonfim
@since 14/10/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DEFSTRUDESC(nOpcDef)

Local aArea    := GetArea()
Local bValid   := {||}
Local bWhen    := {||}
Local bRelac   := {||}

Default nOpcDef	:= 1

If nOpcDef == 1

	oStruct := FWFormModelStruct():New()	
		
	bValid :=  &('{|oModel, cID, xValue| FwInitCpo(oModel, cID, xValue), lRetorno := (Positivo(M->DES_VALDES) .And. FVALDESC() .And. A230VFOLD("NF_DESCONTO", M->DES_VALDES, .T.)), FwCloseCpo(oModel, cID, xValue, lRetorno), lRetorno}')
		
	bWhen  :=  Nil
	
	oStruct:AddField( ;
		"Descontos"      	, ;              // [01] Titulo do campo
		"Descontos"      	, ;              // [02] ToolTip do campo
		"DES_VALDES"		, ;              // [03] Id do Field
		"N"            	    , ;              // [04] Tipo do campo
		14             		, ;              // [05] Tamanho do campo
		2                  	, ;              // [06] Decimal do campo
		bValid             	, ;              // [07] Code-block de validação do campo
		Nil               	, ;              // [08] Code-block de validação When do campo
		Nil                	, ;              // [09] Lista de valores permitido do campo
		.F.                	, ;              // [10] Indica se o campo tem preenchimento obrigatório
		Nil                	, ;              // [11] Code-block de inicializacao do campo
		Nil                	, ;              // [12] Indica se trata-se de um campo chave
		.F.                	, ;              // [13] Indica se o campo pode receber valor em uma operação de update.
		.F.)          		                 // [14] Indica se o campo é virtual

	bValid :=  &('{|oModel, cID, xValue| FwInitCpo(oModel, cID, xValue), lRetorno := (Positivo(M->DES_DESPOU) .And. A230VFOLD("NF_OUTDESP", M->DES_DESPOU, .T.)), FwCloseCpo(oModel, cID, xValue, lRetorno), lRetorno}')
	
	oStruct:AddField( ;
		"Despesas não incidentes"     	 	, ;              // [01] Titulo do campo //"Despesas não incidentes"
		"Despesas não incidentes" 	     	, ;              // [02] ToolTip do campo //"Despesas não incidentes"
		"DES_DESPOU"		, ;              // [03] Id do Field
		"N"            	    , ;              // [04] Tipo do campo
		14             		, ;              // [05] Tamanho do campo
		2                  	, ;              // [06] Decimal do campo
		bValid             	, ;              // [07] Code-block de validação do campo
		Nil               	, ;              // [08] Code-block de validação When do campo
		Nil                	, ;              // [09] Lista de valores permitido do campo
		.F.                	, ;              // [10] Indica se o campo tem preenchimento obrigatório
		Nil                	, ;              // [11] Code-block de inicializacao do campo
		Nil                	, ;              // [12] Indica se trata-se de um campo chave
		.F.                	, ;              // [13] Indica se o campo pode receber valor em uma operação de update.
		.F.)          		                 // [14] Indica se o campo é virtual
	
	bValid :=  &('{|oModel, cID, xValue| FwInitCpo(oModel, cID, xValue), lRetorno := (Positivo(M->DES_FRETE) .And. A230VFOLD("NF_FRETE", M->DES_FRETE, .T.)), FwCloseCpo(oModel, cID, xValue, lRetorno), lRetorno}')
	
	oStruct:AddField( ;
		"Frete"     	 	, ;              // [01] Titulo do campo
		"Frete" 	     	, ;              // [02] ToolTip do campo
		"DES_FRETE"			, ;              // [03] Id do Field
		"N"            	    , ;              // [04] Tipo do campo
		14             		, ;              // [05] Tamanho do campo
		2                  	, ;              // [06] Decimal do campo
		bValid             	, ;              // [07] Code-block de validação do campo
		Nil               	, ;              // [08] Code-block de validação When do campo
		Nil                	, ;              // [09] Lista de valores permitido do campo
		.F.                	, ;              // [10] Indica se o campo tem preenchimento obrigatório
		Nil                	, ;              // [11] Code-block de inicializacao do campo
		Nil                	, ;              // [12] Indica se trata-se de um campo chave
		.F.                	, ;              // [13] Indica se o campo pode receber valor em uma operação de update.
		.F.)          		                 // [14] Indica se o campo é virtual
	
	bValid :=  &('{|oModel, cID, xValue| FwInitCpo(oModel, cID, xValue), lRetorno := (Positivo(M->DES_DESPES) .And. A230VFOLD("NF_DESPESA", M->DES_DESPES, .T.)), FwCloseCpo(oModel, cID, xValue, lRetorno), lRetorno}')
	
	oStruct:AddField( ;
		"Despesas"  	  	, ;              // [01] Titulo do campo
		"Despesas"   		, ;              // [02] ToolTip do campo
		"DES_DESPES"		, ;              // [03] Id do Field
		"N"            	    , ;              // [04] Tipo do campo
		14             		, ;              // [05] Tamanho do campo
		2                  	, ;              // [06] Decimal do campo
		bValid             	, ;              // [07] Code-block de validação do campo
		Nil               	, ;              // [08] Code-block de validação When do campo
		Nil                	, ;              // [09] Lista de valores permitido do campo
		.F.                	, ;              // [10] Indica se o campo tem preenchimento obrigatório
		Nil                	, ;              // [11] Code-block de inicializacao do campo
		Nil                	, ;              // [12] Indica se trata-se de um campo chave
		.F.                	, ;              // [13] Indica se o campo pode receber valor em uma operação de update.
		.F.)          		                 // [14] Indica se o campo é virtual
	
	bValid :=  &('{|oModel, cID, xValue| FwInitCpo(oModel, cID, xValue), lRetorno := (Positivo(M->DES_SEGURO) .And. A230VFOLD("NF_SEGURO", M->DES_SEGURO, .T.)), FwCloseCpo(oModel, cID, xValue, lRetorno), lRetorno}')
	
	oStruct:AddField( ;
		"Seguro"	  	  	, ;              // [01] Titulo do campo
		"Seguro"	   		, ;              // [02] ToolTip do campo
		"DES_SEGURO"		, ;              // [03] Id do Field
		"N"            	    , ;              // [04] Tipo do campo
		14             		, ;              // [05] Tamanho do campo
		2                  	, ;              // [06] Decimal do campo
		bValid             	, ;              // [07] Code-block de validação do campo
		Nil               	, ;              // [08] Code-block de validação When do campo
		Nil                	, ;              // [09] Lista de valores permitido do campo
		.F.                	, ;              // [10] Indica se o campo tem preenchimento obrigatório
		Nil                	, ;              // [11] Code-block de inicializacao do campo
		Nil                	, ;              // [12] Indica se trata-se de um campo chave
		.F.                	, ;              // [13] Indica se o campo pode receber valor em uma operação de update.
		.F.)          		                 // [14] Indica se o campo é virtual
	
	bValid :=  &('{|oModel, cID, xValue| FwInitCpo(oModel, cID, xValue), lRetorno := Positivo(M->DES_TOTDES), FwCloseCpo(oModel, cID, xValue, lRetorno), lRetorno}')
		
	oStruct:AddField( ;
		"Total (Frete+Despesas)", ;              // [01] Titulo do campo
		"Total (Frete+Despesas)", ;              // [02] ToolTip do campo
		"DES_TOTDES"			, ;              // [03] Id do Field
		"N"            	 	   	, ;              // [04] Tipo do campo
		14             			, ;              // [05] Tamanho do campo
		2               	   	, ;              // [06] Decimal do campo
		bValid             		, ;              // [07] Code-block de validação do campo
		Nil               		, ;              // [08] Code-block de validação When do campo
		Nil                		, ;              // [09] Lista de valores permitido do campo
		.F.                		, ;              // [10] Indica se o campo tem preenchimento obrigatório
		Nil                		, ;              // [11] Code-block de inicializacao do campo
		Nil                		, ;              // [12] Indica se trata-se de um campo chave
		.F.                		, ;              // [13] Indica se o campo pode receber valor em uma operação de update.
		.F.)          			                 // [14] Indica se o campo é virtual

	oStruct:AddTrigger("DES_FRETE"	, "DES_TOTDES", {|oModel| .T.}, {|oModel| oModel:GetValue("DES_FRETE") + oModel:GetValue("DES_DESPES") + oModel:GetValue("DES_DESPOU") + oModel:GetValue("DES_SEGURO")})
	oStruct:AddTrigger("DES_DESPES"	, "DES_TOTDES", {|oModel| .T.}, {|oModel| oModel:GetValue("DES_FRETE") + oModel:GetValue("DES_DESPES") + oModel:GetValue("DES_DESPOU") + oModel:GetValue("DES_SEGURO")})
	oStruct:AddTrigger("DES_FRETE"	, "DES_TOTDES", {|oModel| .T.}, {|oModel| oModel:GetValue("DES_FRETE") + oModel:GetValue("DES_DESPES") + oModel:GetValue("DES_DESPOU") + oModel:GetValue("DES_SEGURO")})
	oStruct:AddTrigger("DES_SEGURO"	, "DES_TOTDES", {|oModel| .T.}, {|oModel| oModel:GetValue("DES_FRETE") + oModel:GetValue("DES_DESPES") + oModel:GetValue("DES_DESPOU") + oModel:GetValue("DES_SEGURO")})
								
Else

	oStruct   := FWFormViewStruct():New()

	bValid := &('{|| Nil}')
	bRelac := &('{|| Nil}')
	
	oStruct:AddField( ;
		"DES_VALDES"           	, ;              // [01] Campo
		"01"                   	, ;              // [02] Ordem
		"Descontos"            	, ;              // [03] Titulo
		"Descontos" 			, ;              // [04] Descricao
		NIL                    	, ;              // [05] Help
		"GET"                  	, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
		"@E 999,999,999.99"    	, ;              // [07] Picture
		                       	, ;              // [08] PictVar
		                       	, ;              // [09] F3
		.T. 	               	, ;              // [10] Editavel
		                       	, ;              // [11] Folder
		                       	, ;              // [12] Group
		                       	, ;              // [13] Lista Combo
		                       	, ;              // [14] Tam Max Combo
		                       	, ;              // [15] Inic. Browse
		.F.)                                    // [16] Virtual	

	oStruct:AddField( ;
		"DES_DESPOU"           	, ;              // [01] Campo
		"02"                   	, ;              // [02] Ordem
		"Despesas não incidentes"  	, ;              // [03] Titulo //"Despesas não incidentes"
		"Despesas não incidentes"	, ;              // [04] Descricao //"Despesas não incidentes"
		NIL                    	, ;              // [05] Help
		"GET"                  	, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
		"@E 999,999,999.99"    	, ;              // [07] Picture
		                       	, ;              // [08] PictVar
		                       	, ;              // [09] F3
		.T. 	               	, ;              // [10] Editavel
		                       	, ;              // [11] Folder
		                       	, ;              // [12] Group
		                       	, ;              // [13] Lista Combo
		                       	, ;              // [14] Tam Max Combo
		                       	, ;              // [15] Inic. Browse
		.F.)                                     // [16] Virtual	

	oStruct:AddField( ;
		"DES_FRETE"           	, ;              // [01] Campo
		"03"                   	, ;              // [02] Ordem
		"Frete"     	       	, ;              // [03] Titulo
		"Frete" 				, ;              // [04] Descricao
		NIL                    	, ;              // [05] Help
		"GET"                  	, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
		"@E 999,999,999.99"    	, ;              // [07] Picture
		                       	, ;              // [08] PictVar
		                       	, ;              // [09] F3
		.T. 	               	, ;              // [10] Editavel
		                       	, ;              // [11] Folder
		                       	, ;              // [12] Group
		                       	, ;              // [13] Lista Combo
		                       	, ;              // [14] Tam Max Combo
		                       	, ;              // [15] Inic. Browse
		.F.)                                    // [16] Virtual	

	oStruct:AddField( ;
		"DES_DESPES"           	, ;              // [01] Campo
		"04"                   	, ;              // [02] Ordem
		"Despesas"            	, ;              // [03] Titulo
		"Despesas" 				, ;              // [04] Descricao
		NIL                    	, ;              // [05] Help
		"GET"                  	, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
		"@E 999,999,999.99"    	, ;              // [07] Picture
		                       	, ;              // [08] PictVar
		                       	, ;              // [09] F3
		.T. 	               	, ;              // [10] Editavel
		                       	, ;              // [11] Folder
		                       	, ;              // [12] Group
		                       	, ;              // [13] Lista Combo
		                       	, ;              // [14] Tam Max Combo
		                       	, ;              // [15] Inic. Browse
		.F.)                                    // [16] Virtual	

	oStruct:AddField( ;
		"DES_SEGURO"           	, ;              // [01] Campo
		"05"                   	, ;              // [02] Ordem
		"Seguro"            	, ;              // [03] Titulo
		"Seguro" 				, ;              // [04] Descricao
		NIL                    	, ;              // [05] Help
		"GET"                  	, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
		"@E 999,999,999.99"    	, ;              // [07] Picture
		                       	, ;              // [08] PictVar
		                       	, ;              // [09] F3
		.T. 	               	, ;              // [10] Editavel
		                       	, ;              // [11] Folder
		                       	, ;              // [12] Group
		                       	, ;              // [13] Lista Combo
		                       	, ;              // [14] Tam Max Combo
		                       	, ;              // [15] Inic. Browse
		.F.)                                    // [16] Virtual	

	oStruct:AddField( ;
		"DES_TOTDES"	       	, ;              // [01] Campo
		"06"                   	, ;              // [02] Ordem
		"Total (Frete+Despesas)", ;              // [03] Titulo
		"Total (Frete+Despesas)", ;              // [04] Descricao
		NIL                    	, ;              // [05] Help
		"GET"                  	, ;              // [06] Tipo do campo   COMBO, Get ou CHECK
		"@E 999,999,999.99"    	, ;              // [07] Picture
		                       	, ;              // [08] PictVar
		                       	, ;              // [09] F3
		.F. 	               	, ;              // [10] Editavel
		                       	, ;              // [11] Folder
		                       	, ;              // [12] Group
		                       	, ;              // [13] Lista Combo
		                       	, ;              // [14] Tam Max Combo
		                       	, ;              // [15] Inic. Browse
		.F.)                                    // [16] Virtual
		
EndIf

RestArea( aArea )

Return oStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} LOADTOTAIS

Load do model Totais (SC7TOTAIS)

@author Allan Constantino Bonfim
@since 14/10/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function LOADTOTAIS()

Local aArea		:= GetArea()
Local aRet 		:= {}
Local nValMerc	:= 0
Local nValDesp	:= 0
Local nValFrete	:= 0
Local nValDesc	:= 0
Local nValPedi	:= 0
Local nValImpo	:= 0
Local nValIRRF	:= 0
Local nTotIRRF	:= 0
Local aAreaSC8

DbSelectArea("SC8")

aAreaSC8 := SC8->(GetArea())
	SC8->(DbSetOrder(1)) //C8_FILIAL, C8_NUMPED, C8_ITEM
	If SC8->(SMSeek(xFilial("SC8")+SC7->C7_NUMPED))
		While !SC8->(Eof()) .AND. SC7->C7_NUMPED == SC8->C8_NUMPED
			nValMerc	+= SC8->C8_TOTAL
			nValDesp	+= SC8->C8_DESPESA
			nValFrete	+= SC8->C8_FRETE
			nValDesc	+= SC8->C8_VALDESC
			nValImpo	+= SC8->C8_VALBRUT + SC8->C8_VALDESC - (SC8->C8_TOTAL + SC8->C8_FRETE + SC8->C8_DESPESA)			
			nValPedi 	+= SC8->C8_VALBRUT
			nValIRRF 	+= SC8->C8_VALIRRF			
			SC8->(DbSkip())
		EndDo
	EndIf
RestArea(aAreaSC8)
						
If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"		
	//Apenas subtrai do campo informativo de IRRF se não tiver sido retido do total da nota ainda
	//TODO: Analisar melhor este cálculo
	nTotIRRF	:= nValPedi //- IIF(nValIRRF == 0 .OR. IsIRRET(), 0, nValIRRF)   	
EndIf

If nValImpo < 0
	nValImpo := 0
EndIf

aRet := {{nValMerc, nValDesp, nValFrete, nValImpo, nValDesc, nTotIRRF, nValPedi}, SC7->(Recno())}    
						
RestArea(aArea)

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} LOADDESCON

Load do model SC7DESCON

@author Allan Constantino Bonfim
@since 14/10/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function LOADDESCON()

Local aRet 		:= {}
Local nValDesc	:= 0
Local nValFrete	:= 0
Local nValDesOu	:= 0
Local nValDesp	:= 0
Local nTotDesp	:= 0
Local nSeguro   := 0
Local aAreaSC8

DbSelectArea("SC8")

aAreaSC8 := SC8->(GetArea())
	SC8->(DbSetOrder(6)) //C8_FILIAL, C8_NUMPED, C8_PESSOA
	If SC8->(SMSeek(xFilial("SC8")+SC7->C7_NUMPED+SC7->C7_PESSOA))
		While !SC8->(Eof()) .AND. SC7->C7_NUMPED == SC8->C8_NUMPED .AND. SC7->C7_PESSOA == SC8->C8_PESSOA
			nValDesc	+= SC8->C8_VALDESC
			nValFrete	+= SC8->C8_FRETE
			nValDesp	+= SC8->C8_DESPESA
			nSeguro		+= SC8->C8_SEGURO
			nValDesOu	+= SC8->C8_OUTDESP
			SC8->(DbSkip())
		EndDo
	EndIf
RestArea(aAreaSC8)
					
nTotDesp	:= nValFrete + nValDesp + nValDesOu + nSeguro

aRet   := {{nValDesc, nValDesOu, nValFrete, nValDesp, nSeguro, nTotDesp}, SC7->(Recno())}
			
Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M030ACT

Função para ativar o model

@author Allan Constantino Bonfim
@since 20/10/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M2M030ACT(oModelAct) 

Local lRet       	:= .T.
Local nOperation 	:= oModelAct:GetOperation()
Local oModelCab 	:= oModelAct:GetModel("SC7MASTER")
Local cTipo 		:= "N"
Local nX			:= 0
Local nY			:= 0
Local nValTot		:= 0
Local aPswRet    	:= PswRet()
Local cGrpPeC		:= ""
Local aUsuPeC		:= {}
Local aGrupo		:= {}
Local cAceLib		:= ""

If MaFisFound("NF")
	MaFisEnd()
EndIf

//Se está com novo patch de lib
If FindFunction("FWPoliceLoad")
	aPswRet    := aPswRet[2]
EndIf
cAceLib   := If (Len(aPswRet) >= 5, Substr(aPswRet[5],IIF(FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO",6,7),1),"N")

//LimUsuPc Retorna:
//[1] - Limite Unitário
//[2] - Limite Mensal
//[3] - Valor de PC no mês	
If GetMv("MV_LIMCOM") == "S"
	aUsuPeC := LimUsuPc()
	nValTot += SC7->C7_VALBRUT
EndIf

If !IsAdmin(cUsuario()) .And. Len(aUsuPeC) > 0 .And. aUsuPeC [1][1] == 0
	aGrupo   := PswRet()
	//Se está com novo patch de lib
	If FindFunction("FWPoliceLoad")
		aGrupo    := aGrupo[1]
	EndIf
	
	If GetRemoteType() <> -1 .AND. Len(aGrupo) > 5 //GetRemoteType() - Tratamento para evitar erro na autenticação do Fly
		cGrpPeC := aGrupo[6][6]
	EndIf
	
	If !Empty(cGrpPeC)
		//Limite Diário
		aUsuPeC [1][1]:= Val(SubStr(cGrpPeC, 1, At("|",cGrpPeC)-1))
		//Limite Mensal
		cGrpPeC := SubStr(cGrpPeC, At("|",cGrpPeC)+1, Len(cGrpPeC))
		aUsuPeC [1][2] := Val(SubStr(cGrpPeC, 1, At("|",cGrpPeC)-1))
	EndIf
EndIf


If nOperation == MODEL_OPERATION_INSERT

	oModelCab:LoadValue("C7_STATUS"	, "1")
	oModelCab:LoadValue("C7_EMISSAO", dDatabase)
	If !Type("lReDoAcol") == "L" .And. lReDoAcol
		oModelCab:LoadValue("C7_USUARIO", PADR(cUsuario(), LEN(SC7->C7_USUARIO)))
	EndIf
	
ElseIf nOperation == MODEL_OPERATION_UPDATE
	//Validação dos Status do Pedido
	If lRet .AND. ALLTRIM(SC7->C7_STATUS) == "3" 
		HELP(2, "PEDIDOATENDIDO", STR0057, STR0058) //"Este pedido de compra já foi atendido e não poderá ser alterado."
		lRet := .F.
	EndIf

	If lRet .AND. IsInCallStack({"M2030LIBE"})
		If lRet .AND. ALLTRIM(SC7->C7_STATUS) <> "4"
			HELP(2, "VALIDA", STR0045, STR0021) //"Liberação permitida somente para Pedidos Bloqueados."###"Verifique o pedido selecionado."
			lRet := .F.
		EndIf
		
		If lRet .AND. !IsAdmin(cUsuario()) .AND. cAceLib == "N"
			HELP(2, "SEMACESSO", STR0046, STR0047) //"Usuário sem permissão para Liberar Pedido de Compra."###"Contacte o Administrador do Sistema."
			lRet := .F.
		EndIf
		
		If lRet .AND. GetRemoteType() <> -1 .AND. !IsAdmin(cUsuario()) .AND. Len(aUsuPeC) > 0 .AND. (aUsuPeC[1][3] > aUsuPeC[1][2] .OR. nValTot > aUsuPeC[1][1])
			HELP(2, "SEMLIMITE", STR0055, STR0056)//"Total do Pedido maior que o limite."###"Contate o Admistrador do Sistema."
			lRet := .F.
		EndIf
	EndIf

ElseIf nOperation == MODEL_OPERATION_DELETE

	If lRet .AND. ALLTRIM(SC7->C7_STATUS) $ "2|3"
		HELP(2, "NAODELPC", STR0020, STR0021) //"Este pedido de compras nao podera ser excluido pois ja foi parcialmente ou totalmente atendido."###"Verifique o pedido selecionado."
		lRet := .F.
	EndIf

EndIf

If !Empty(oModelCab:GetValue("C7_PESSOA"))
	If Type("aHeadSDE") <> "A"
		aHeadSDE := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
	EndIf

	If !MaFisFound("NF")
		MaFisIni(oModelCab:GetValue("C7_PESSOA"), "F", cTipo, Nil, aRelImp,, .T.)
	EndIf

	aColsSDE := {}
	nX := 0
	
	DbSelectArea("SDE")	
	SDE->(DbSetOrder(3)) //DE_FILIAL, DE_DOC, DE_SERIE, DE_PESSOA, DE_TIPO, DE_EMISSAO, DE_PARCITE, DE_ORIGEM, DE_FILORIG

	DbSelectArea("SC8")
	DbSetOrder(1) //C8_FILIAL, C8_NUMPED, C8_ITEM
	If SMSeek(xFilial("SC8")+SC7->C7_NUMPED)
		While !SC8->(Eof()) .AND. xFilial("SC8") == SC7->C7_FILIAL .AND. SC8->C8_NUMPED == SC7->C7_NUMPED
			nX ++
			MaFisIniLoad(nX)
			
			For nY := 1 To Len(aRelImp)
				If aRelImp[nY][1] == "SC8"
					MaFisLoad(aRelImp[nY][3], SC8->(FieldGet(FieldPos(aRelImp[nY][2]))), nX)
				EndIf
			Next
			
			MaFisEndLoad(nX, 2)

			cChaveSDE := xFilial("SDE")+SC8->C8_NUMPED+SPACE(6)+SC7->C7_PESSOA+"1"+DTOS(SC7->C7_EMISSAO)+SC8->C8_ITEM+"SM2M030   "+Iif(Len(Alltrim(xFilial("SC7"))) == 4, cFilAnt, "")
			
			If SDE->(SMSeek(cChaveSDE))
				AADD(aColsSDE, {SC8->C8_ITEM, CriaACols("SDE", aHeadSDE, .F., cChaveSDE, 3)})
			EndIf

			SC8->( DbSkip() )
		EndDo		
	EndIf

EndIf
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M030PRE

Pré validação do Model

@author Allan Constantino Bonfim
@since 21/10/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M2M030PRE(oModelAct)

Local aArea      	:= GetArea()
Local nOperation 	:= oModelAct:GetOperation()
Local lRet       	:= .T.
Local oModelCab		:= oModelAct:GetModel("SC7MASTER")
Local oModelGrid	:= oModelAct:GetModel("SC8DETAIL")
Local nLinGrid		:= oModelGrid:GetLine()
Local nX			:= 0

If nOperation == MODEL_OPERATION_UPDATE

	If IsInCallStack({"M2030COPY"})
		If Len(aColsSDE) == 0			
			DbSelectArea("SDE")
			SDE->(DbSetOrder(3))

			For nX := 1 To oModelGrid:Length()
				oModelGrid:GoLine(nX)
			
				If !oModelGrid:IsDeleted()
				
					cChaveSDE := xFilial("SDE")+oModelCab:GetValue("C7_NUMPED")+Space(3)+Space(Len(SDE->DE_SERIE))+oModelCab:GetValue("C7_PESSOA")+"1"+DToS(oModelCab:GetValue("C7_EMISSAO"))+oModelGrid:GetValue("C8_ITEM")+"SM2M030   "+Iif(Len(Alltrim(xFilial("SC7"))) == 4, cFilAnt, "")
					If SDE->(SMSeek(cChaveSDE))
						AADD(aColsSDE, {oModelGrid:GetValue("C8_ITEM"), CriaACols("SDE",aHeadSDE, .F., cChaveSDE,3)})
					EndIf
				EndIf			
			Next
			
			oModelGrid:GoLine(nLinGrid)
		EndIf
		
		aColsSWN := {}
	EndIf
	
	If lRet .AND. IsInCallStack({"M2030LIBE"})
		oModelCab:SetValue("C7_STATUS", "1")
	EndIf
EndIf 
	
RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M030POS

Pós validação do Model

@author Allan Constantino Bonfim
@since 21/10/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M2M030POS(oModelAct)

Local aArea      	:= GetArea()
Local nOperation 	:= oModelAct:GetOperation()
Local oModelGrid	:= oModelAct:GetModel("SC8DETAIL")
Local oModelCab		:= oModelAct:GetModel("SC7MASTER")
Local oModelTot		:= oModelAct:GetModel("SC7TOTAIS")
Local lRet       	:= .T.
Local nLinOk		:= 0
Local nLinAtu		:= oModelGrid:GetLine()
Local aColsTmp  	:= {}
Local aColsSDE1		:= {}
Local cItRat		:= ""
Local nX			:= 0
Local aAreaSC7

If nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE 
	
	If lRet .AND. nOperation == MODEL_OPERATION_INSERT
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Consiste se a chave já existe.                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAreaSC7 := GetArea()
		
			DbSelectArea("SC7")
			SC7->(DbSetOrder(1))
			If SC7->(SMSeek(xFilial("SC7")+oModelCab:GetValue("C7_NUMPED")))
				HELP(2, "JAGRAVADO", STR0048, STR0049) //"Já existe registro com esta informação"###"Troque a chave principal deste registro."
				lRet := .F.
			EndIf
		RestArea(aAreaSC7)
	Endif
		
	If lRet
		lRet := FValPesAti("'"+oModelCab:GetValue("C7_PESSOA")+"'") //Verifica se o cadastro está ativo
	EndIf

	If lRet .And. !Empty(oModelTot:GetValue("TOT_FRETE")) .And. Empty(oModelCab:GetValue("C7_TPFRETE"))
		Help(2, "", STR0061, STR0062)
		lRet := .F.
	EndIf
	
	If lRet
		For nX := 1 to oModelGrid:Length()
			oModelGrid:GoLine(nX)
			
			If !oModelGrid:IsDeleted()
				nLinOk++
				
				If lRet .AND. oModelGrid:GetValue("C8_ICMSRET") < 0
					HELP(2, "ICMSRETNEG", "Valor do ICMS retido negativo", "Verifique os cadastros envolvidos no cálculo de retenção do ICMS solidário" )
					lRet := .F.
					Exit
				EndIf
			
				If lRet .AND. oModelGrid:GetValue("C8_BASEICM") < 0
					HELP(2, "NEGATIVO", STR0065 + Alltrim(oModelGrid:GetValue("C8_CODPROD")) + "Item: " + Alltrim(oModelGrid:GetValue("C8_ITEM")), STR0066)
					lRet := .F.
					Exit
				EndIf		
									   	
			EndIf
			
		Next
		
		oModelGrid:GoLine(nLinAtu)
		
		If lRet .AND. nLinOk == 0
			HELP(2, "NOITENS", STR0028, STR0029)	 //"Nao e possivel gravar um pedido sem itens."###"Selecione pelo menos um produto para efetuar a compra."
		   	lRet := .F.
		EndIf	
	EndIf
	
	If lRet .AND. Len(aColsSDE) > 0 //Array do Rateio
		aColsTmp  := aClone(oModelGrid:aCols)
		aColsSDE1 := aClone(aColsSDE)
				
		//corrige os arrays eliminando as linhas correspondentes aos itens deletados
		CorrArrRat(@aColsTmp, @aColsSDE1)
		
		If  Len(aColsSDE) < Len(aColsTmp)
			For nX := 1 To Len(aColsTmp)					
				If aScan(aColsSDEl, {|x| x[1] == aColsTmp[nX][1]}) == 0
					cItRat += aColsTmp[nX][1] + ", "
				EndIf
			Next
		
			HELP(2, "Rateio", STR0059, STR0060 + SubStr(cItRat, 1, Len(cItRat)-2))//Existem itens no Pedido de Compra que não possuem rateio##É necessário informar o rateio em todos os itens do Pedido de Compra.
			lRet := .F.
		EndIf
	EndIf
	
EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M030LPRE

Pré validação da linha do Grid

@author Allan Constantino Bonfim
@since 20/10/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M2M030LPRE(oModelGrid, nLine, cAction)

Local aArea      	:= GetArea()
Local lRet       	:= .T.
Local nOperation 	:= oModelGrid:GetOperation()
Local nLinAtu		:= oModelGrid:GetLine()
Local lIgnoreRaV 	:= (Type("pIgnoreVRa") = "L" .and. pIgnoreVRa)

If oModelGrid:GetId() == "SC8DETAIL"

	If nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE
	
		If !Empty(oModelGrid:GetValue("C8_CODPROD")) .And. (cAction == 'DELETE' .or. cAction == 'UNDELETE')
			
			lRet := IIF(lIgnoreRaV, .T., VldRatGrid())
			
			If lRet
				If oModelGrid:GetValue("C8_QUJE") > 0
					HELP(2, "NAODEL", STR0022, STR0023) //"Este item nao podera ser deletado pois ja foi parcialmente ou totalmente atendido."###"Verifique o item selecionado."
					lRet := .F.
				EndIf
			EndIf
			
			If lRet
				If MaFisFound("NF")
					If !Empty(MaFisRet(,"NF_FRETE")) .OR. !Empty(MaFisRet(,"NF_DESPESA")) .OR. !Empty(MaFisRet(,"NF_SEGURO"))
						If Empty(oModelGrid:GetValue("C8_CODPROD"))
							lRet := .T.
						Else	
							HELP(2, "NOEXCITEM", STR0067, STR0068)
							lRet := .F.
						EndIf
					EndIf
				EndIf
			EndIf
		
			//daniel
			If lRet
				If !MaFisFound("IT", nLinAtu)
					MaFisAdd("", "", 0, 0, 0, CriaVar("SC6","C6_NFORI"), CriaVar("SC6","C6_SERIORI"),, 0, 0, 0, 0, 0)
				EndIf
				
				MaFisDel(nLinAtu, !oModelGrid:Isdeleted())
				
				If Type("bRefresh") <> "U"
					Eval(bRefresh)
				EndIf		
			EndIf	
		EndIf
		
	Else
		//Caso a ação não seja delete/undelete, então só deve-se validar os campos rateáveis
		//se a operação for SETVALUE, isto é, se um campo estiver sendo modificado
		lRet := IIF (cAction == "SETVALUE" .and. !lIgnoreRaV, VldRatGrid(), .T.)
	
	EndIf

ElseIf oModelGrid:GetId() == "SWNDETAIL"
	
	If oModelGrid:Length() > 0
		If !Empty(M->C7_PESSOA)
			If !ALLTRIM(Posicione('SA1', 1, M->C7_PESSOA, 'A1_EST')) == "EX"
				lRet := .F.
				HELP(2, "", "Somente em notas fiscais de importacao podera ser informado o documento de importacao", "Informe um fornecedor que seja do exterior.")
			EndIf			 
		EndIf
	EndIf
	
	//Compatibilidade para não exigir os campos chaves devido a falha no MVC
	If lRet
		If nOperation == MODEL_OPERATION_INSERT
			oModelGrid:LoadValue("WN_DOC"	, M->C7_NUMPED)
			oModelGrid:LoadValue("WN_PESSOA", M->C7_PESSOA)		
		ElseIf nOperation == MODEL_OPERATION_UPDATE
			If oModelGrid:IsUpdated()
				oModelGrid:LoadValue("WN_DOC"	, SC7->C7_NUMPED)
				oModelGrid:LoadValue("WN_PESSOA", SC7->C7_PESSOA)
				//oModelGrid:LoadValue("WN_ITEM"	, SC8->C8_ITEM)			
			EndIf
		EndIf	
	EndIf
/*	
	If lRet .AND. Type("lReDoAcol") == "L" .AND. lReDoAcol
		If oModelGrid:IsInserted() .OR. oModelGrid:IsDeleted() .OR. oModelGrid:IsUpdated()
			If !EMPTY(oModelGrid:GetValue("WN_NDI"))
				xMaFisRef("IT_VALII", "MT100", oModelGrid:GetValue("WN_VII"), nLinAtu)
			EndIf
		EndIf
	EndIf
	*/	
EndIf
	
If IsInCallStack({"M2M030SCC"})
	lRet := .T.
EndIf

oModelGrid:GoLine(nLinAtu)

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M030LPOS

Pós validação da linha do Grid

@author Allan Constantino Bonfim
@since 20/10/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M2M030LPOS(oModelGrid)

Local aArea      := GetArea()
Local nOperation := oModelGrid:GetOperation()
Local lRet       := .T.

If nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE 
	
	If lRet
		If !oModelGrid:IsDeleted()
			lRet := FValProAti(oModelGrid:GetValue("C8_CODPROD"))
		EndIf
	EndIf
	
	If lRet
		If nOperation == MODEL_OPERATION_UPDATE 
			If MaFisFound("NF")
				If !Empty(MaFisRet(,"NF_FRETE")) .OR. !Empty(MaFisRet(,"NF_DESPESA")) .OR. !Empty(MaFisRet(,"NF_SEGURO"))
					HELP(2, "NOEXCITEM", STR0067, STR0068)
					lRet := .F.
				EndIf
			EndIf
		EndIf
	EndIf
	
ElseIf nOperation == MODEL_OPERATION_DELETE	

	If lRet
		If oModelGrid:GetValue("C8_QUJE") > 0
			HELP(2, "NAODEL", STR0022, STR0023) //"Este item nao podera ser deletado pois ja foi parcialmente ou totalmente atendido."###"Verifique o item selecionado."
			lRet := .F.
		EndIf
	EndIf

EndIf

RestArea( aArea )

If IsInCallStack({"M2M030SCC"})
	lRet := .T.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M030CAN

Cancel do Model

@author Allan Constantino Bonfim
@since 20/10/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M2M030CAN(oModelAct)

MaFisEnd()

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M030GRV

Gravação do Model

@author Allan Constantino Bonfim
@since 21/10/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M2M030GRV(oModelAct)

Local aArea			:= GetArea()
Local aAreaSC8   	:= SC8->(GetArea())
Local nOperation 	:= oModelAct:GetOperation()
Local oModelCab		:= oModelAct:GetModel("SC7MASTER")
Local oModelGrid	:= oModelAct:GetModel("SC8DETAIL")
Local lRet       	:= .T.
Local nX			:= 0
Local aSaveLines 	:= FWSaveRows()
Local aUsuPeC  		:= {}
Local aCotacao 		:= {}
Local aPedido  		:= {}
Local nValTot  		:= 0
Local nRecSC7	 	:= 0

Private lRetGrv		:= .F.

MaFisWrite(1)

Begin Transaction
	
	//Atualiza as informações para gravação do DI
	M2M030GDI(oModelAct)
					
	lRet := FWFormCommit(oModelAct,, {|oModel, cID, cAlias| M30POSGRV(oModel, cID, cAlias)})
	
	If !IsInCallStack({"M2030LIBE"})
		If lRet
			If nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE		
				nRecSC7 := SC7->( Recno())
						
				RecLock("SC7", .F.)
					//Atualiza Cabeçalho	
					MaFisWrite(2, "SC7", Nil) 	//Daniel
				SC7->(MsUnlock())	
		
				DbSelectArea("SC8")
				SC8->(DbSetOrder(1))
			
				For nX := 1 To oModelGrid:Length()	
					oModelGrid:GoLine(nX)
	
					If !oModelGrid:IsDeleted()	
					
						nValTot += oModelGrid:GetValue("C8_TOTAL")
						
						If SC8->(SMSeek(xFilial("SC8")+SC7->C7_NUMPED+oModelGrid:GetValue("C8_ITEM")))
							RecLock("SC8", .F.)
								MaFisWrite(2, "SC8", nX)
							SC8->(MsUnlock())											
						EndIf					
					EndIf
					
					If !Empty(oModelGrid:GetValue("C8_NUMSC"))
						AADD(aPedido, oModelGrid:GetValue("C8_NUMSC"))
					EndIf
				Next		
	
				If GetMv("MV_LIMCOM") == "S"
					aUsuPeC := LimUsuPc()
				EndIf
				//Retorna:
				//[1] - Limite Unitário
				//[2] - Limite Mensal
				//[3] - Valor de PC no mês
	
			ElseIf nOperation == MODEL_OPERATION_DELETE
			
				For nX := 1 To oModelGrid:Length()	
					oModelGrid:GoLine(nX)
		
					If !Empty(oModelGrid:GetValue("C8_NUMSC"))
						AADD(aPedido, oModelGrid:GetValue("C8_NUMSC"))
					EndIf
	
					If !Empty(oModelGrid:GetValue("C8_COTACAO"))
						AADD(aCotacao, {oModelGrid:GetValue("C8_COTACAO"), oModelGrid:GetValue("C8_CODPROD")})
					EndIf
				Next
				
				AbreCot(aCotacao) //Efetua a reabertura das cotações vinculadas ao PC		
			EndIf
				
			MaFisEnd()
		EndIf
	
		StatusPC({oModelCab:GetValue("C7_NUMPED")})
		
		If GetRemoteType() <> -1
			If Len(aUsuPeC) > 0 .And. (aUsuPeC[1][3] > aUsuPeC[1][2] .Or. nValTot > aUsuPeC[1][1])
				DbSelectArea("SC7")
				SC7->(DbSetOrder(1))
				SC7->(SMSeek(xFilial("SC7")+oModelCab:GetValue("C7_NUMPED")))
		
				Reclock("SC7",.F.)
					SC7->C7_STATUS := "4" //Bloqueado
				MsUnlock()
			EndIf
		EndIf
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Analisa a situacao da Solicitacao de Compras		 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		STATUSSC(aPedido)
	
		//Grava o Rateio por Centro de Custo
		If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
			M2M030GRRA(oModelAct) // Grava o Rateio por Centro de Custo
		EndIf
	EndIf
				
End Transaction

If lRetGrv
	SmIntegEst()//Envia Saldo em Estoque dos produtos para PDV
EndIf

FWRestRows(aSaveLines)

RestArea(aAreaSC8)
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M30POSGRV

Pos Gravação do Submodelo do Model

@author Allan Constantino Bonfim
@since 26/10/2015
@version 1.0
/*/
//-------------------------------------------------------------------
STATIC FUNCTION M30POSGRV (oModelGrid, cID, cAlias)

Local aArea			:= GetArea()
Local lRet 			:= .T.
Local nOperation 	:= oModelGrid:GetOperation()

If !IsInCallStack({"M2030LIBE"})

	If cAlias == "SC8" .OR. cID == "SC8DETAIL"

		If nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE		
	
				If oModelGrid:IsDeleted()
					If nOperation == MODEL_OPERATION_UPDATE				
						lRetGrv := M2AvalPC(2, "SC8") .Or. lRetGrv
					EndIf
				Else		
					If !IsInCallStack({"M2030COPY"})
						lRetGrv := M2AvalPC(2, "SC8", SC7->C7_FILENT) .Or. lRetGrv
					EndIf
					lRetGrv := M2AvalPC(1,"SC8") .Or. lRetGrv
				EndIf
					
		ElseIf nOperation == MODEL_OPERATION_DELETE

			lRetGrv := M2AvalPC(2, "SC8") .Or. lRetGrv
				
		EndIf
		
	ElseIf cAlias == "SWN" .OR. cID == "SWNDETAIL"
		
		//Compatibilidade para não exigir os campos chaves devido a falha no MVC		
		SWN->WN_DOC	 	:= SC7->C7_NUMPED 
		SWN->WN_PESSOA 	:= SC7->C7_PESSOA

	EndIf

EndIf

RestArea(aArea)

Return lRet
 
//-------------------------------------------------------------------
/*/{Protheus.doc} VIEWDEF

Definição da View do Pedido de Compras

@author Allan Constantino Bonfim
@since 14/10/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function VIEWDEF()

Local oModel	:= ModelDef("SM2M030")
Local oStruct1	:= FWFormStruct(2, "SC7")
Local oStruct2	:= FWFormStruct(2, "SC8")
Local oStruct3	:= FWFormStruct(2, "SWN")
Local oStruTot 	:= DEFSTRUTOT(2)
Local oStruDes 	:= DEFSTRUDESC(2)
Local oView

If IsInCallStack({"M2030LIBE"})
	oStruct1:SetProperty("*"			, MVC_VIEW_CANCHANGE, .F.)
	oStruct2:SetProperty("*"			, MVC_VIEW_CANCHANGE, .F.)
	oStruTot:SetProperty("*"			, MVC_VIEW_CANCHANGE, .F.)
	oStruDes:SetProperty("*"			, MVC_VIEW_CANCHANGE, .F.)
EndIf	
			
// Campos do folder Totais
oStruTot:AddGroup("GRPTOT1"	, ".", "Totais", 1)
oStruTot:AddGroup("GRPTOT2"	, ".", "Totais", 1)

oStruTot:SetProperty("*"			, MVC_VIEW_GROUP_NUMBER, "GRPTOT1") 
oStruTot:SetProperty("TOT_DESPES"	, MVC_VIEW_GROUP_NUMBER, "GRPTOT2")
oStruTot:SetProperty("TOT_IMPOST"	, MVC_VIEW_GROUP_NUMBER, "GRPTOT2")
oStruTot:SetProperty("TOT_VALDIR"	, MVC_VIEW_GROUP_NUMBER, "GRPTOT2")
oStruTot:SetProperty("TOT_PEDIDO"	, MVC_VIEW_GROUP_NUMBER, "GRPTOT2") 

// Campos do folder desconto/frete/despesa
oStruDes:AddGroup("GRPDESC1", ".", "Frete/Despesa", 1) //"Frete/Despesa"
oStruDes:AddGroup("GRPDESC2", ".", "Desconto", 1) //"Desconto"

oStruDes:SetProperty("*"			, MVC_VIEW_GROUP_NUMBER, "GRPDESC1")
oStruDes:SetProperty("DES_FRETE"	, MVC_VIEW_GROUP_NUMBER, "GRPDESC2")
oStruDes:SetProperty("DES_DESPES"	, MVC_VIEW_GROUP_NUMBER, "GRPDESC2")
oStruDes:SetProperty("DES_TOTDES"	, MVC_VIEW_GROUP_NUMBER, "GRPDESC2")

// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados será utilizado
oView:SetModel(oModel)

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField("VIEW_SC7MASTER", oStruct1, "SC7MASTER")

//Adiciona no nosso View um controle do tipo FormGrid(antiga newgetdados)
oView:AddGrid("VIEW_SC8DETAIL", oStruct2, "SC8DETAIL")
oView:AddIncrementField("VIEW_SC8DETAIL", "C8_ITEM")

//oView:AddGrid("VIEW_SWNDETAIL", oStruct3, "SWNDETAIL")

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField("VIEW_SC7TOTAIS", oStruTot, "SC7TOTAIS")
oView:AddField("VIEW_SC7DESCON", oStruDes, "SC7DESCON")

// Objeto do folder IMPOSTO
oView:AddOtherObject("IMPOSTOS", {|oOwner| IMPOSTOS(oOwner)})

// Criar um "box" horizontal para receber algum elemento da view
oView:CreateHorizontalBox("SUPERIOR", 33) // Box dos Cabeçalho do pedido de venda
oView:CreateHorizontalBox("MEIO"	, 33) // Box dos Itens do pedido e venda
oView:CreateHorizontalBox("BAIXO"	, 34) // Box dos folders do rodapé

// Folders do rodapé da tela do pedido de venda.
oView:CreateFolder("FOLDER1","BAIXO")
oView:AddSheet("FOLDER1", "Totais", "Totais") // Folder Totais
oView:AddSheet("FOLDER1", "Desconto/Frete/Despesas", "Desconto/Frete/Despesas") // Folder Desconto/Frete/Despesas
oView:AddSheet("FOLDER1", "Impostos", "Impostos") // Folder Impostos

// Criação dos box horizontais
oView:CreateHorizontalBox("TOTAIS_PEDIDO"  	, 100,,, "FOLDER1" , "Totais") // Box do folder Totais
oView:CreateHorizontalBox("DESCONTO"		, 100,,, "FOLDER1" , "Desconto/Frete/Despesas") // Box do folder Desconto/Frete/Despesa
oView:CreateHorizontalBox("IMPOSTOS"   		, 100,,, "FOLDER1" , "Impostos") // Box do folder Impostos

// Relaciona o ID da View com o "box" para exibicao
oView:SetOwnerView("VIEW_SC7MASTER"	, "SUPERIOR")  // Cabeçalho do pedido de venda
oView:SetOwnerView("VIEW_SC8DETAIL"	, "MEIO")      // Itens do pedido de venda

// Folders do rodapé da tela
oView:SetOwnerView("VIEW_SC7TOTAIS"	, "TOTAIS_PEDIDO") // Folder Totais
oView:SetOwnerView("VIEW_SC7DESCON"	, "DESCONTO")      // Folder Desconto/Frete/Despesa
oView:SetOwnerView("IMPOSTOS"	    , "IMPOSTOS")      // Folder Impostos

// Valida a ativação da view
oView:SetViewCanActivate({|oModel| M2M030VACT(oModel, oView)})

//oView:SetFieldAction('C7_PESSOA', {|oView, cIDView, cField, xValue| ATUACPO(oView, cIDView, cField, xValue)})

// Força o fechamento da tela ao salvar o model
oView:SetCloseOnOk({|| .T.})

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M030VACT

Valida a ativação da View

@author Allan Constantino Bonfim
@since 15/10/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M2M030VACT(oModelAct, oViewAct)

Local lRet 			:= .T.
Local nOperation 	:= oModelAct:GetOperation()
Local aPswRet    	:= PswRet()
Local cGrpPeC		:= ""
Local nValTot		:= 0
Local cAceLib
Local aUsuPeC
Local aGrupo

//Se está com novo patch de lib
If FindFunction("FWPoliceLoad")
	aPswRet    := aPswRet[2]
EndIf
cAceLib   := If (Len(aPswRet) >= 5, Substr(aPswRet[5],IIF(FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO",6,7),1),"N")

//LimUsuPc Retorna:
//[1] - Limite Unitário
//[2] - Limite Mensal
//[3] - Valor de PC no mês	
If GetMv("MV_LIMCOM") == "S"
	aUsuPeC := LimUsuPc()
	nValTot += SC7->C7_VALBRUT
EndIf

If !IsAdmin(cUsuario()) .And. Len(aUsuPeC) > 0 .And. aUsuPeC [1][1] == 0
	aGrupo   := PswRet()
	//Se está com novo patch de lib
	If FindFunction("FWPoliceLoad")
		aGrupo    := aGrupo[1]
	EndIf
	
	If Len(aGrupo) > 5
		cGrpPeC := aGrupo[6][6]
	EndIf
	
	If !Empty(cGrpPeC)
		//Limite Diário
		aUsuPeC [1][1]:= Val(SubStr(cGrpPeC, 1, At("|",cGrpPeC)-1))
		//Limite Mensal
		cGrpPeC := SubStr(cGrpPeC, At("|",cGrpPeC)+1, Len(cGrpPeC))
		aUsuPeC [1][2] := Val(SubStr(cGrpPeC, 1, At("|",cGrpPeC)-1))
	EndIf
EndIf

If nOperation == MODEL_OPERATION_VIEW

ElseIf nOperation == MODEL_OPERATION_INSERT

ElseIf nOperation == MODEL_OPERATION_UPDATE

	//Validação dos Status do Pedido
	If lRet .AND. ALLTRIM(SC7->C7_STATUS) == "3" 
		HELP(2, "PEDIDOATENDIDO", STR0057, STR0058) //"Este pedido de compra já foi atendido e não poderá ser alterado."
		lRet := .F.
	EndIf

	If lRet .AND. IsInCallStack({"M2030LIBE"})
		If lRet .AND. ALLTRIM(SC7->C7_STATUS) <> "4"
			HELP(2, "VALIDA", STR0045, STR0021) //"Liberação permitida somente para Pedidos Bloqueados."###"Verifique o pedido selecionado."
			lRet := .F.
		EndIf
		
		If lRet .AND. !IsAdmin(cUsuario()) .AND. cAceLib == "N"
			HELP(2, "SEMACESSO", STR0046, STR0047) //"Usuário sem permissão para Liberar Pedido de Compra."###"Contacte o Administrador do Sistema."
			lRet := .F.
		EndIf
		
		If lRet .AND. !IsAdmin(cUsuario()) .AND. Len(aUsuPeC) > 0 .AND. (aUsuPeC[1][3] > aUsuPeC[1][2] .OR. nValTot > aUsuPeC[1][1])
			HELP(2, "SEMLIMITE", STR0055, STR0056)//"Total do Pedido maior que o limite."###"Contate o Admistrador do Sistema."
			lRet := .F.
		EndIf
	EndIf

ElseIf nOperation == MODEL_OPERATION_DELETE

	If lRet .AND. ALLTRIM(SC7->C7_STATUS) $ "2|3"
		HELP(2, "NAODELPC", STR0020, STR0021) //"Este pedido de compras nao podera ser excluido pois ja foi parcialmente ou totalmente atendido."###"Verifique o pedido selecionado."
		lRet := .F.
	EndIf

EndIf

If Len (oViewAct:AUserButtons) > 0
	oViewAct:AUserButtons := {}
EndIf

//Botões
If !IsInCallStack({"M2030LIBE"})

	oViewAct:AddUserButton(STR0054, "PEDIDO2", {|| M2M040DI(oModelAct, (nOperation == MODEL_OPERATION_VIEW .OR. nOperation == MODEL_OPERATION_DELETE), nOperation, "SC7")}, STR0053) //"Incluir DI" ## "DI"
	oViewAct:AddUserButton(STR0038, "ORDEM", {|| M2M030TRK(oViewAct)}, STR0037,, {MODEL_OPERATION_VIEW}) //"System tracker" ## "Tracker"

	If FindFunction("FWGetProduct") .AND. FWGetProduct() $ "RM|UO"
		oViewAct:AddUserButton(STR0040, "CARGA", {|| If(oModelAct:GetModel("SC7MASTER"):VldData(.F.) .AND. M2M030RAOK(), M2M030RATE(oViewAct, (nOperation == MODEL_OPERATION_VIEW .OR. nOperation == MODEL_OPERATION_DELETE .OR. IsInCallStack({"M2030LIBE"})), nOperation), HELP(2,"CABOK", "Os campos obrigatorios do cabecalho nao estao preenchidos corretamente.", "Verifique os campos obrigatorios do cabecalho."))} , STR0039,, {MODEL_OPERATION_INSERT, MODEL_OPERATION_UPDATE}) //"Incluir rateio por item" ## "Rateio"
	EndIf
	
	oViewAct:AddUserButton("Pessoa"	, "POSCLI"	, {|| If(oModelAct:GetModel("SC7MASTER"):VldData(.F.), (oGetDados := oModelAct:GetModel("SC8DETAIL"):ACOLS, ConPessoa(,"E","SC7")), HELP(2,"CABOK", "Os campos obrigatorios do cabecalho nao estao preenchidos corretamente.", "Verifique os campos obrigatorios do cabecalho."))}, "Consulta dados do Fornecedor",, {MODEL_OPERATION_INSERT, MODEL_OPERATION_UPDATE}) //"Consulta dados do Fornecedor" ## "Pessoa"	
	oViewAct:AddUserButton(STR0036	, "SOLICITA", {|| If(oModelAct:GetModel("SC7MASTER"):VldData(.F.), M2M030SC(oModelAct, oViewAct), HELP(2,"CABOK", "Os campos obrigatorios do cabecalho nao estao preenchidos corretamente.", "Verifique os campos obrigatorios do cabecalho."))}, STR0033,, {MODEL_OPERATION_INSERT, MODEL_OPERATION_UPDATE, MODEL_OPERATION_DELETE}) //"Itens Solic. Compras..." ## "Sol./Item"
	oViewAct:AddUserButton(STR0031	, "PEDIDO2"	, {|| If(oModelAct:GetModel("SC7MASTER"):VldData(.F.), M2M030SCC(oViewAct), HELP(2,"CABOK", "Os campos obrigatorios do cabecalho nao estao preenchidos corretamente.", "Verifique os campos obrigatorios do cabecalho."))}, STR0011,, {MODEL_OPERATION_INSERT, MODEL_OPERATION_UPDATE, MODEL_OPERATION_DELETE}) //"Solicitações de Compras..." ## "Solicit."
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A230RefrMVC

Executa o Refresh da Tela

@author Edson Maricate
@since 01/02/2002
@version 1.0 
/*/
//-------------------------------------------------------------------
Function A230RefrMVC(oModel)

Local aArea	     	:= GetArea()
Local nOperation
Local nValIrrf		:= 0

Default oModel     	:= FWModelActive()

nOperation 	:= oModel:GetOperation()

If 	!nOperation = MODEL_OPERATION_DELETE .And. !nOperation = MODEL_OPERATION_VIEW
		// Campos do folder Totais
		oModel:LoadValue("SC7TOTAIS", "TOT_VALMER", MaFisRet(,"NF_VALMERC"))
		oModel:LoadValue("SC7TOTAIS", "TOT_FRETE",  MaFisRet(,"NF_FRETE"))
		oModel:LoadValue("SC7TOTAIS", "TOT_VALDES", MaFisRet(,"NF_DESCONTO"))
		oModel:LoadValue("SC7TOTAIS", "TOT_DESPES", (MaFisRet(,"NF_DESPESA") + MaFisRet(,"NF_OUTDESP")))
		oModel:LoadValue("SC7TOTAIS", "TOT_IMPOST", MaFisRet(,"NF_TOTTAX"))
	
		If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
			nValIrrf := MaFisRet(,"NF_VALIRR")
			//Apenas subtrai do campo informativo de IRRF se não tiver sido retido do total da nota ainda
			If nValIrrf >= oModel:GetValue("SC7TOTAIS", "TOT_PEDIDO") .OR. IsIRRRet(oModel)
				nValIrrf := 0		
			EndIf
		EndIf

		oModel:LoadValue("SC7TOTAIS", "TOT_VALDIR", MaFisRet(,"NF_TOTAL") - nValIrrf)
				
		oModel:LoadValue("SC7TOTAIS", "TOT_PEDIDO", MaFisRet(,"NF_TOTAL"))

		// Campos do folder desconto/frete/despesa
		oModel:LoadValue("SC7DESCON", "DES_VALDES", MaFisRet(,"NF_DESCONTO"))
		oModel:LoadValue("SC7DESCON", "DES_FRETE",  MaFisRet(,"NF_FRETE"))
		oModel:LoadValue("SC7DESCON", "DES_DESPES", MaFisRet(,"NF_DESPESA"))
		oModel:LoadValue("SC7DESCON", "DES_DESPOU", MaFisRet(,"NF_OUTDESP"))
		oModel:LoadValue("SC7DESCON", "DES_TOTDES", (MaFisRet(,"NF_FRETE") + MaFisRet(,"NF_DESPESA") + MaFisRet(,"NF_OUTDESP")))
EndIf

RestArea(aArea)

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} A230VFOLD

Executa o Refresh da Tela

@author Edson Maricate
@since 01/02/2002
@version 1.0 
/*/
//-------------------------------------------------------------------
Function A230VFMVC(cReferencia, xValor, lRefre)

Local aArea	   	:= GetArea()      
Local cModel   	:= ""
Local oModel 	:= FWModelActive()
Local oView 	:= FWViewActive()
Local cPessoa	:= ""
Local oModelAct
Local lCanSum   := MaFisCanSum()

Default lRefre	:= .T.

If	"SM2M030" $ oModel:GetId() 
	cModel     := "SC8DETAIL"
	cPessoa    := M->C7_PESSOA
ElseIf "SM2M040" $ oModel:GetId()
	cModel     := "SD1DETAIL"
	cPessoa    := M->F1_PESSOA
EndIf

oModelAct  := oModel:GetModel(cModel)

If MaFisFound("NF") .And. !(MaFisRet(,cReferencia) == xValor)
	MaFisCanSum(.T.)
	MaFisAlt(cReferencia, xValor)
	MaFisToCols(oModelAct:aHeader, oModelAct:aCols,, "MT100")
	MaFisCanSum(lCanSum)
	If	"SM2M030" $ oModel:GetId() 
		VldItsSC8()
	ElseIf "SM2M040" $ oModel:GetId()
		VldItsSD1()
	EndIf
	
	//---------------------------------------------------------------------
	//Caso tenha sido alterado o desconto, verifica todas as % de desconto
	//---------------------------------------------------------------------
	If(AllTrim(cReferencia) == "NF_DESCONTO")
		DescPercen(oModelAct, cModel)
	EndIf
	
	If lRefre .And. IsInCallStack({"SM2M030", "SM2M030MV2", "SmPEDComMVC", "SM2M030M", "SM2M040"})
		Eval(bRefresh)
		Eval(bGDRefresh)
	EndIf
EndIf

RestArea(aArea)

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} M2AVALPC

Executa a gravacao dos arquivos atualizados pela gravacao do Pedidos de Compras.

@author Edson Maricate
@since 21/02/2002
@version 1.0 
/*/
//-------------------------------------------------------------------
Static Function M2AVALPC(nOpcx, cAlias, cFilOld, lSC4)

Local lRet     	:= .F.
Local nQuantSC	:= 0
Local aArea		:= GetArea()
Local aC4Area	:= SC4->(GetArea())
Local cMsExp

Default cFilOld	:=  SC7->C7_FILENT
Default lSC4	:= .F.

Do Case
	Case nOpcx == 1
	
		If SMSeekSB2((cAlias)->C8_CODPROD, (cAlias)->C8_LOCAL, SC7->C7_FILENT)
			cMsExp := SB2->B2_MSEXP
			
			RecLock("SB2",.F.)
				SB2->B2_SALPC += (cAlias)->C8_QUANT-(cAlias)->C8_QUJE
				SB2->B2_MSEXP := cMsExp
			MsUnlock()
			lRet := .F. //Não afeta o estoque
		EndIf
				
		//Se existe uma cotação para o pedido de compra posiciona na cotação
		If lSC4
			DbSelectArea("SC1")
			DbSetOrder(4) //C1_FILIAL, C1_COTACAO, C1_CODPROD
			
			If SMSeek(xFilial("SC1")+SC4->C4_NUMCOT+SC4->C4_PRODUTO)			
				//Atualiza a SC1
				While !Eof() .And. SC4->C4_NUMCOT == SC1->C1_COTACAO .And. SC4->C4_PRODUTO == SC1->C1_CODPROD
					nQuantSC := MIN(SC8->C8_QUANT, SC1->C1_QUANT-SC1->C1_QUJE)
					
					RecLock("SC1", .F.)
						SC1->C1_QUJE += nQuantSC
					MsUnlock()
					
					SC8->C8_QTDSC := nQuantSC
					
					If SMSeekSB2(SC1->C1_CODPROD, SC1->C1_LOCAL)
						cMsExp := SB2->B2_MSEXP
						RecLock("SB2",.F.)
							SB2->B2_SALSC -= nQuantSC
							SB2->B2_MSEXP := cMsExp
						MsUnlock()
						
						lRet := .F.
					EndIf
					
					SC1->(DbSkip())
				EndDo
			EndIf
		
		Else
		
			DbSelectArea("SC1")
			DbSetOrder(1) //C1_FILIAL, C1_NUMSOL, C1_ITEM, C1_CODPROD
			
			If SMSeek(xFilial("SC1")+(cAlias)->C8_NUMSC+(cAlias)->C8_ITEMSC)
				nQuantSC := MIN(SC1->C1_QUANT - SC1->C1_QUJE, SC8->C8_QUANT)
				
				RecLock("SC1", .F.)				
					SC1->C1_QUJE += nQuantSC
				MsUnlock()
				
				SC8->C8_QTDSC := nQuantSC
				
				If SMSeekSB2(SC1->C1_CODPROD, SC1->C1_LOCAL)
					cMsExp := SB2->B2_MSEXP
					
					RecLock("SB2", .F.)
						SB2->B2_SALSC -= nQuantSC
						SB2->B2_MSEXP := cMsExp
					MsUnlock()
					
					lRet := .F.
				EndIf
			EndIf
		EndIf
		
		RestArea(aC4Area)
		
	Case nOpcx == 2
		
		If SMSeekSB2((cAlias)->C8_CODPROD, (cAlias)->C8_LOCAL, cFilOld)
			cMsExp := SB2->B2_MSEXP
			
			RecLock("SB2",.F.)
				SB2->B2_SALPC -= (cAlias)->C8_QUANT - (cAlias)->C8_QUJE
				SB2->B2_MSEXP := cMsExp
			MsUnlock()
			
			lRet := .F.
		EndIf
		
		DbSelectArea("SC1")
		DbSetOrder(1) //C1_FILIAL, C1_NUMSOL, C1_ITEM, C1_CODPROD
		
		If SMSeek(xFilial("SC1")+(cAlias)->C8_NUMSC+(cAlias)->C8_ITEMSC)
			
			RecLock("SC1",.F.)
				SC1->C1_QUJE -= (cAlias)->C8_QTDSC
			MsUnlock()
			
			If SMSeekSB2(SC1->C1_CODPROD,SC1->C1_LOCAL)
				cMsExp := SB2->B2_MSEXP
				
				RecLock("SB2",.F.)
					SB2->B2_SALSC += (cAlias)->C8_QTDSC
					SB2->B2_MSEXP := cMsExp
				MsUnlock()
				
				lRet := .F.
			EndIf
			
			SC8->C8_QTDSC := 0
		EndIf
		
	Case nOpcx == 3
		/* Nil */
EndCase

RestArea(aArea)

Return lRet

//-----------------------------------------------------------------------
/*/{Protheus.doc} M2M030TRK

Faz o tratamento da chamada do System Tracker 

@author Sergio Silveira
@since 05/06/2003
@version 1.0
/*/
//-----------------------------------------------------------------------
Static Function M2M030TRK(oView) 

Local aArea			:= GetArea()
Local oModel      	:= oView:GetModel()
Local oModelCab   	:= oModel:GetModel("SC7MASTER")
Local oModelGrid   	:= oModel:GetModel("SC8DETAIL")
Local aSaveLines  	:= FWSaveRows()
Local aEnt     		:= {}
Local nLoop    		:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega os itens a serem rastreados         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nLoop := 1 To oModelGrid:Length()
	oModelGrid:GoLine(nLoop)
	AAdd(aEnt, {"SC8", oModelCab:GetValue("C7_NUM") + oModelGrid:GetValue("C8_ITEM")})
Next

MaTrkShow(aEnt)

FWRestRows(aSaveLines)

RestArea(aArea)

Return .T.

//-----------------------------------------------------------------------
/*/{Protheus.doc} M2M030RAOK

Verifica a possibilidade de se utilizar o rateio. 

@author Fluvio
@since 20/06/2008
@version 1.0
/*/
//-----------------------------------------------------------------------
Static Function M2M030RAOK()

lRetorno := .T.

Return lRetorno

//-----------------------------------------------------------------------
/*/{Protheus.doc} M2M030RTMV

Rateio dos itens da Peedido de Compra.   

@author Fluvio
@since 20/06/2008
@version 1.0
/*/
//-----------------------------------------------------------------------
Function M2M030RTMV(oViewAct, l030Visual, nOpc)

Local cStrChave 	:= ""
Local oModel     	:= oViewAct:GetModel()
Local nOperation 	:= oModel:GetOperation()
Local oModelCab 	:= oModel:GetModel("SC7MASTER")
Local oModelGrid 	:= oModel:GetModel("SC8DETAIL")
Local lAltera    	:= (nOperation == MODEL_OPERATION_INSERT .or. nOperation == MODEL_OPERATION_UPDATE)
Local cOrigem 		:= "SM2M030"

Private aCols   := oModelGrid:aCols
Private aHeader := oModelGrid:aHeader
Private N		:= oModelGrid::GetLine()

cStrChave := oModelCab:GetValue("C7_NUMPED") + "/" + oModelCab:GetValue("C7_PESSOA") + "/" + DTOC(oModelCab:GetValue("C7_EMISSAO"))

NfeRatCC(aHeadSDE, aColsSDE, lAltera,, l030Visual, nOpc, cOrigem, cStrChave, .F.)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} IMPOSTOS

Folder Impostos

@author Wilson Jorge Tedokon
@since 16/11/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function IMPOSTOS(oDlg)

Local oView 	 := FWViewActive()
Local oModel 	 := oView:GetModel()
Local oModelSC8  := oModel:GetModel("SC8DETAIL")
Local nOperation := oModel:GetOperation()
Local l010Visual := nOperation == MODEL_OPERATION_VIEW

Private bListRefresh	

bListRefresh := {|| (MaFisToCols(oModelSC8:aHeader, oModelSC8:aCols,,"MT100")), oModel:LoadValue("SC7MASTER", "C7_STATUS", oModel:GetValue("SC7MASTER", "C7_STATUS")), oView:Refresh()}	// Carrega os valores da Funcao fiscal e executa o Refresh

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz o calculo automatico de dimensoes de objetos     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize := MsAdvSize(, .F., 460)

aObjects := {}

AAdd(aObjects, {120, 86,.T. ,.F.})
AAdd(aObjects, { 90, 93,.T. ,.T.})
AAdd(aObjects, {  0, 75,.T. ,.F.})

aInfo	:= {aSize[1], aSize[2], aSize[3], aSize[4], 3, 3}
aPosObj	:= MsObjSize(aInfo, aObjects)

aPosGet := MsObjGetPos(aSize[3] - aSize[1], 310,;
		{{5, 70, 160, 205, 295},;
		{6, 34, 200, 215},;
		{6, 34, 80, 113, 160, 175},;
		{6, 34, 245, 268, 260},;
		{11, 50, 150, 190},;
		{273, 130, 190, 293, 205}})
		
MaFisRodape(1, oDlg,, {5, 4, (aPosObj[1,4] - aPosObj[1,2]) - 10, 53}, bListRefresh, l010Visual)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} FVALDESC

Função para validar o campo desconto da pasta Desconto/Despesa/Frete no rodapé, o mesmo deve ser menor que o valor total da nota 

@author Felipe Santiago
@since 27/09/2011
@version 1.0
/*/
// ----------------------------------------------------------------- - -
Static Function FValDesc()

Local oModel := FWModelActive()
Local lRet   := .T.

lRet := oModel:GetValue("SC7DESCON", "DES_VALDES") < oModel:GetValue("SC7TOTAIS", "TOT_VALMER")

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ValCpoEnt

Função para validar o campo Produto do aCols, onde não é permitido preencher este campo enquanto 
os campos obrigatórios do cabeçalho não estiverem preenchidos.

@author Felipe Santiago
@since 23/01/2012
@version 1.0
/*/
// ----------------------------------------------------------------- - -
/*Function ValCpoEnt()

Local oModel     	:= FWModelActive()
Local lRet      	:= .T.

Do Case
	Case Empty(oModel:GetValue("SC7MASTER", "C7_PESSOA")) // Campo Pessoa
   		HELP(2, "OBRIGAT", "Os campos obrigatorios do cabecalho nao estao preenchidos corretamente.", "Verifique os campos obrigatorios do cabecalho.") //"Os campos obrigatorios do cabecalho nao estao preenchidos corretamente."###"Verifique os campos obrigatorios do cabecalho."
		lRet := .F.
	Case Empty(oModel:GetValue("SC7MASTER", "C7_COND")) // Campo Condicao de Pagamento	
		HELP(2,"OBRIGAT", "Os campos obrigatorios do cabecalho nao estao preenchidos corretamente.", "Verifique os campos obrigatorios do cabecalho.") //"Os campos obrigatorios do cabecalho nao estao preenchidos corretamente."###"Verifique os campos obrigatorios do cabecalho."
		lRet := .F.
EndCase            

Return lRet    
*/
//-----------------------------------------------------------------------
/*/{Protheus.doc} VldItsSC8
Executa processos necessários em todos os itens da SC8 que o smallxfis não trata.
Esta função deve ser chamada caso algo relevante no cabeçalho, como pessoa, seja modificado

@author Bruno Akyo Kubagawa
@since 01/08/2013
@version 1.0 
/*/
//-----------------------------------------------------------------------
Static Function VldItsSC8()

Local nI    	:= 0
Local cTES 		:= ""
Local cCodProd	:= ""
Local cEstado	:= ""
Local cPessoa	:= ""
Local cTpOper	:= ""
Local cCpoPes	:= ""
Local cModelCab	:= ""
Local cModelDet	:= ""
Local cCpoTipo	:= ""
Local oModel   	:= FwModelActive()
Local nLinGrid	:= 1
Local oModelGrid
Local oModelCab

Private aHeader	//:= oGetDados:aHeader 
Private aCols  	//:= oGetDados:aCols

If IsInCallStack({"SM2M030", "SM2M030MVC", "SM2M030MV2"}) .OR. Type("lReDoAcol") == "L" .And. lReDoAcol
	cModelCab  := "SC7MASTER"
	cModelDet  := "SC8DETAIL"
	cCpoPes    := "C7_PESSOA"
	cCpoTipo   := "C8_OPER"
	cPrefix    := "C7"
EndIf

cPessoa 	:= oModel:GetValue(cModelCab, cCpoPes)
oModelCab 	:= oModel:GetModel(cModelCab)
oModelGrid 	:= oModel:GetModel(cModelDet)
aHeader 	:= oModelGrid:aHeader
aCols 		:= oModelGrid:aCols
nLinGrid 	:= oModelGrid:GetLine()

For nI := 1 To oModelGrid:Length()
	oModelGrid:GoLine(nI)
	If !oModelGrid:IsDeleted()
		N 			:= nI
		cTES 		:= oModelGrid:GetValue("C8_TES")
		cCodProd 	:= oModelGrid:GetValue("C8_CODPROD")
		cEstado 	:= MaFisRet(, "NF_UFORIGEM")
		cPessoa 	:= oModelCab:GetValue("C7_PESSOA")
		cTpOper 	:= oModelGrid:GetValue("C8_OPER")
		
		GetOperTES(cCodProd, cEstado, cPessoa, cTpOper, .F., "SC8", "C8_TES", cTES)
	EndIf
Next

oModelGrid:GoLine(nLinGrid)

MaFisToCols(oModelGrid:aHeader, oModelGrid:aCols,, "MT100")

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} ISIRRRET

Retorna se o imposto de renda já foi retido do total do pedido

@author Felipe Leno
@since 15/08/2012
/*/
//-------------------------------------------------------------------	
Static Function ISIRRRET(oModelAct)

Local aArea 	:= GetArea()
Local aAreaSF4 	:= SF4->(GetArea())
Local cCodTes	:= ""
Local nI		:= 0
Local lRet		:= .F.
//Local oModelAct	//:= FwModelActive()
Local oModelGrid//:= oModelAct:GetModel("SC8DETAIL")
Local nLinAtu	//:= oModelGrid:GetLine()


Default oModelAct	:= FwModelActive()

oModelGrid:= oModelAct:GetModel("SC8DETAIL")
nLinAtu	:= oModelGrid:GetLine()

DBSelectArea("SF4")
SF4->(DbSetOrder(1))

For nI:=1 to oModelGrid:Length()
	oModelGrid:GoLine(nI)
	
	//Verifica o código da TES do produto
	cCodTes:= oModelGrid:GetValue("C8_TES")
	If SF4->(SMSeek(xFilial("SF4")+cCodTes))
		//Verifica se há calculo de IR, se houver, valida se retem no total
		If(SF4->F4_CALCIRR == "1") //Se calcula IRR
			If(SF4->F4_RETIRR == "1") //Se retem IRR
				lRet := GetMv("MV_TIPORET") == "1"
			EndIf
			Exit
		EndIf
	EndIf							
Next

oModelGrid:GoLine(nLinAtu)

RestArea(aAreaSF4)
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M030SCC

Rotina de importacao completa da solicitacao de compra 

@author Marcelo Custodio
@since 23/03/2006
/*/
//-------------------------------------------------------------------	
Static Function M2M030SCC(oViewAct)

Local aArea			:= GetArea()
Local aAreaSC1		:= SC1->(GetArea())
Local aCampos		:= {"C1_NUMSOL", "C1_ITEM", "C1_CODPROD", "C1_DESCRI", "C1_QUANT", "C1_OP"}//Campos exibidos
Local bWhile		:= {|| .T.}
Local bIf 			:= {|| .T.}
Local oModelAct		:= oViewAct:GetModel()
Local oModelCab		:= oModelAct:GetModel("SC7MASTER")
Local oModelGrid	:= oModelAct:GetModel("SC8DETAIL")
Local nPosCod		:= ASCAN(oModelGrid:aHeader,{|x| AllTrim(x[2]) == "C8_CODPROD"})
Local nPosQuant		:= ASCAN(oModelGrid:aHeader,{|x| AllTrim(x[2]) == "C8_QUANT"})
Local nPosNmSc		:= ASCAN(oModelGrid:aHeader,{|x| AllTrim(x[2]) == "C8_NUMSC"})
Local nPosItSc		:= ASCAN(oModelGrid:aHeader,{|x| AllTrim(x[2]) == "C8_ITEMSC"})
Local nPosItem		:= ASCAN(oModelGrid:aHeader,{|x| AllTrim(x[2]) == "C8_ITEM"})
Local aHeadCpos		:= {}
Local aArrayF4		:= {}
Local aSavRec		:= {}
Local oWnd			:= GetMainWnd()//Tela principal
Local nItem     	:= 0//Item da getdados
Local nX		    := 0
Local nY		    := 0
Local aNumSC    	:= {}//Numeros das SC selecionadas
Local bLine     	:= ""//Bline dinamico
Local nPosSC    	:= 0
Local nTmItem   	:= FieldDic("C8_ITEM", SD_FSIZE, "SC8")//Tamanho do campo SC8_ITEM
Local oOk			:= LoadBitMap(GetResources(), "LBOK")
Local oNo			:= LoadBitMap(GetResources(), "LBNO")
Local oQual
Local cItemPed

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o Header com os titulos do MsSelect e o bLine   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aHeadCpos, "")

bLine := "{If((aScan(aNumSC, aArrayF4[oQual:nAt, 1]) > 0), oOk, oNo),"

For nX := 1 to Len(aCampos)
	AADD(aHeadCpos, FieldDIC(aCampos[nx], SD_FTITLE, "SC1"))
	bLine += "Transform(aArrayF4[oQual:nAT]["+alltrim(str(nx))+"],'"+ FieldDIC(aCampos[nx], SD_FPICTURE, "SC1" )+"'),"
Next

bLine := Substr(bLine, 1, Len(bLine)-1)+"}"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o arquivo a ser pesquisado                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SC1")
dbSetOrder(1)
SMSeek(xFilial("SC1"))

bWhile  := {|| !EOF() .And. xFilial("SC1") == SC1->C1_FILIAL}
bIf     := {|| C1_QUJE < C1_QUANT}

While Eval(bWhile)
	If Eval(bIf)
		nSaldo	:= M030SALDOSC(nPosCod, nPosNmSc, nPosItSc, nPosQuant, nPosItem, oModelGrid:aCols, 0)//Valida Saldo
		If nSaldo > 0
			AADD(aArrayF4, {SC1->C1_NUMSOL, SC1->C1_ITEM, SC1->C1_CODPROD, SC1->C1_DESCRI, nSaldo, SC1->C1_OP})
			AADD(aSavRec, {RecNo(), SC1->C1_NUMSOL})
		EndIf
	EndIf
	dbSelectArea("SC1")
	dbSkip()
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta tela quando houverem pedidos                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aArrayF4) > 0
	nOpcA := 0
	DEFINE MSDIALOG oDlg TITLE STR0012 From 30,30 To 265,600 OF oWnd PIXEL //"Solicitação de Compras"
	
	oQual := TWBrowse():New(29, 4, 278, 86,, aHeadCpos, {45,30,50,45,200}, oDlg,,,,,,,,,,,, .F.,, .T.,, .F.,,,)
	oQual:SetArray(aArrayF4)
	
	oQual:bLDblClick := {|| (M2M030SELSC(aNumSC, aArrayF4[oQual:nAt, 1]), oQual:Refresh())}
	oQual:bLine      := &("{||" + bLine + "}")
	
	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg, {|| If(Len(aNumSC) > 0, (nOpcA := 1, oDlg:End()), (nOpcA := 2, HELP(2, "NOSOLIC", STR0034)))}, {|| oDlg:End()})
	
	If nOpcA == 1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Varre solicitacoes selecionadas                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nY:=1 to Len(aNumSC)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Encontra primeiro item da solicitacao                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nPosSC := aScan(aSavRec, {|x| x[2] == aNumSC[nY]})
			
			Do Case
				Case oModelGrid:Length() > 1 .And. !Empty(GDFieldGet("C8_CODPROD", Len(oModelGrid:aCols),, oModelGrid:aHeader, oModelGrid:aCols))
					nItem  	:= oModelGrid:Length()
				Case oModelGrid:Length() > 1 .And. Empty(GDFieldGet("C8_CODPROD", Len(oModelGrid:aCols),, oModelGrid:aHeader, oModelGrid:aCols))
					nItem	:= (oModelGrid:Length() -1)
				Case oModelGrid:Length() == 1 .And. !Empty(GDFieldGet("C8_CODPROD", Len(oModelGrid:aCols),, oModelGrid:aHeader, oModelGrid:aCols))
					nItem	:= oModelGrid:Length()
			EndCase
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Varre itens da solicitacao                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			While nPosSC <= Len(aSavRec) .And. aSavRec[nPosSC, 2] == aNumSC[nY]
			
				nItem++//Item da getdados
				
				If nItem == Nil .Or. nItem > oModelGrid:Length() //Verifica existencia do item
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Cria novo item e valida campos                               ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					cItemPed := SOMA1(oModelGrid:GetValue("C8_ITEM"))
					
					If oModelGrid:AddLine() == nItem
						oModelGrid:SetValue("C8_ITEM", cItemPed)
					EndIf					
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Copia item da solicitacao para o pedido                      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("SC1")
				dbGoTo(aSavRec[nPosSC, 1])
				
				M030MovCpo(aArrayF4[nPosSC][5], oModelGrid, nItem)
				nPosSC++
			EndDo
		Next
		
		nItem := 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza getdados                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//		oGetDados:oBrowse:Refresh()
//		oViewAct:Refresh()
		
		//Tratamento para carregar o grid das solicitações e zerar os valores obrigatórios preenchidos anteriormente - validação da linha.
		For nX	:= 1 to oModelGrid:Length()
			oModelGrid:GoLine(nX)
			
			If !EMPTY(oModelGrid:GetValue("C8_NUMSC")) .AND. !EMPTY(oModelGrid:GetValue("C8_ITEMSC"))
				oModelGrid:LoadValue("C8_PRCUNI", 0)
				oModelGrid:LoadValue("C8_TOTAL"	, 0)
				oModelGrid:LoadValue("C8_TES"	, SPACE(LEN(SF4->F4_COD)))
				oModelGrid:LoadValue("C8_CFOP"	, SPACE(LEN(SF4->F4_CF)))	
			EndIf
		Next
		oModelGrid:GoLine(1)		
		oViewAct:Refresh()
	EndIf
Else
	Help(2, "NOSOLIC", STR0035) //"Não há solicitação de compras em aberto"
EndIf

RestArea(aAreaSC1)
RestArea(aArea)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M030SELSC

Realiza a selecao das solicitacoes de compra

@author Marcelo Custodio
@since 23/03/2006
/*/
//-------------------------------------------------------------------	
Static Function M2M030SELSC(aNumSC,cNumSC)

Local nPos := aScan(aNumSC, cNumSC)

If nPos > 0
	aDel(aNumSC, nPos)
	aSize(aNumSC, Len(aNumSC)-1)
Else
	AADD(aNumSC,cNumSC)
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} M030MOVCPO

Move os campos das solicitacoes de compra em aberto. 

@author Marcelo Pimentel
@since 13/02/2002
/*/
//-------------------------------------------------------------------	
Static Function M030MOVCPO(nQuant, oModelGrid, nAtu)

Local aArea		:= GetArea()
Local aAreaSB1	:= SB1->(GetArea())
Local nX		:= 0

Default nQuant	:= 0

SB1->(dbSetOrder(1))
SB1->(SMSeek(xFilial("SB1")+SC1->C1_CODPROD))

For nX := 1 To Len(oModelGrid:aHeader)
		
	Do Case
		Case AllTrim(oModelGrid:aHeader[nX][2]) == "C8_CODPROD"
			oModelGrid:LoadValue("C8_CODPROD", SC1->C1_CODPROD)	
		Case AllTrim(oModelGrid:aHeader[nX][2]) == "C8_NUMSC"
			oModelGrid:LoadValue("C8_NUMSC", SC1->C1_NUMSOL)
		Case AllTrim(oModelGrid:aHeader[nX][2]) == "C8_ITEMSC"
			oModelGrid:LoadValue("C8_ITEMSC", SC1->C1_ITEM)
		Case AllTrim(oModelGrid:aHeader[nX][2]) == "C8_LOCAL"
			oModelGrid:LoadValue("C8_LOCAL", SC1->C1_LOCAL)
		Case AllTrim(oModelGrid:aHeader[nX][2]) == "C8_QUANT"
			If nQuant == 0
				oModelGrid:LoadValue("C8_QUANT", (SC1->C1_QUANT - SC1->C1_QUJE))
			Else
				oModelGrid:LoadValue("C8_QUANT", nQuant)
			EndIf
			
			If IsInCallStack({"M2M030SCC"})	
				oModelGrid:LoadValue("C8_PRCUNI", 0.01)
				oModelGrid:LoadValue("C8_TOTAL"	, (oModelGrid:GetValue("C8_QUANT") * 0.01))
				oModelGrid:LoadValue("C8_TES"	, SF4->F4_COD)
				oModelGrid:LoadValue("C8_CFOP"	, SF4->F4_CF)
			EndIf
			
		Case AllTrim(oModelGrid:aHeader[nX][2]) == "C8_QTDSOL"
			If nQuant == 0
				oModelGrid:LoadValue("C8_QTDSOL", (SC1->C1_QUANT - SC1->C1_QUJE))
			Else
				oModelGrid:LoadValue("C8_QTDSOL", nQuant)
			EndIf			
		Case AllTrim(oModelGrid:aHeader[nX][2]) == "C8_DESCRI"
			If Len(oModelGrid:aCols[nAtu][nX]) > Len(SC1->C1_DESCRI)
				oModelGrid:LoadValue("C8_DESCRI", (SC1->C1_DESCRI + Space(Len(oModelGrid:aCols[nAtu][nX]) - Len(SC1->C1_DESCRI))))
			Else
				oModelGrid:LoadValue("C8_DESCRI", SubStr(SC1->C1_DESCRI, 1, Len(oModelGrid:aCols[nAtu][nX]))) 
			EndIf
		Case AllTrim(oModelGrid:aHeader[nX][2]) == "C8_OBS"
			oModelGrid:LoadValue("C8_OBS", SC1->C1_OBS)
		Case AllTrim(oModelGrid:aHeader[nX][2]) == "C8_CODUM"
			oModelGrid:LoadValue("C8_CODUM", SC1->C1_CODUM)
		Case AllTrim(oModelGrid:aHeader[nX][2]) == "C8_OP"
			oModelGrid:LoadValue("C8_OP", SC1->C1_OP)
		Case AllTrim(oModelGrid:aHeader[nX][2]) == "C8_SEGUM"
			oModelGrid:LoadValue("C8_SEGUM", SC1->C1_SEGUM)
		Case AllTrim(oModelGrid:aHeader[nX][2]) == "C8_UNSVEN"
			oModelGrid:LoadValue("C8_UNSVEN", SMConvUM(SC1->C1_CODPROD, (SC1->C1_QUANT - SC1->C1_QUJE), "2"))			
	EndCase
		
Next nX
          
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza a Funcao Fiscal                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If !MaFisFound("NF")
	MaFisIni(M->C7_PESSOA, "F", "N", Nil, aRelImp,, .T.)//lVisual
EndIf

MaColsToFis(oModelGrid:aHeader, oModelGrid:aCols, nAtu, "MT100", .F.)
MaFisAlt("IT_RECORI", SC1->(Recno()), nAtu)

If Type("bListRefresh") <> "U"
	Eval(bListRefresh)
EndIf
			          
RestArea(aAreaSB1)
RestArea(aArea)

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} M030SALDOSC

Retorna o saldo da solicitacao de Compras

@author Marcelo Pimentel
@since 11/02/2002
/*/
//-------------------------------------------------------------------	
Static Function M030SALDOSC(nPosCod, nPosNumSC, nPosItSC, nPosQtSol, nPosItem, aCols, nAtu)

Local aArea		:= GetArea()
Local nSaldo	:= 0
Local nx

nSaldo	:= SC1->C1_QUANT - SC1->C1_QUJE

For nx := 1 to Len(aCols)
	If 	!aCols[nx][Len(aCols[nx])] .And. !ATail(aCols[nx]) .And. (aCols[nx, nPosCod] == C1_CODPROD).And. ;
		(aCols[nx, nPosNumSC] == C1_NUMSOL) .And. (aCols[nx, nPosItSC] == C1_ITEM)
		
		dbSelectArea("SC8")
		dbSetOrder(1)
		If SMSeek(xFilial("SC8")+M->C7_NUMPED+aCols[nx,nPosItem])
			If aCols[nx,nPosItem] == SC8->C8_ITEM
				nSaldo -= aCols[nx][nPosQtSol] - SC8->C8_QTDSC
			EndIf
		Else
			If nAtu!=nx
				nSaldo -= aCols[nx][nPosQtSol]
			EndIf
		EndIf
	EndIf
Next nX

nSaldo := If(nSaldo > 0, nSaldo , 0)

RestArea(aArea)

Return nSaldo

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M030SC

Monta uma tela com as Solicitacoes de Compras

@author Marcelo Pimentel
@since 11/02/2002
/*/
//-------------------------------------------------------------------
Static Function M2M030SC(oModelAct, oViewAct)

Local aArea			:= GetArea()
Local aAreaSC1		:= SC1->(GetArea())
Local aCampos		:= {"C1_NUMSOL", "C1_ITEM", "C1_CODPROD", "C1_DESCRI", "C1_QUANT", "C1_OP"}
Local aFiltro   	:= {}
Local bWhile    	:= {|| .T.} 
Local bIf       	:= {|| .T.} 
Local oModelCab		:= oModelAct:GetModel("SC7MASTER")
Local oModelGrid	:= oModelAct:GetModel("SC8DETAIL")
Local nPosCod		:= ASCAN(oModelGrid:aHeader,{|x| AllTrim(x[2]) == "C8_CODPROD"})
Local nPosQuant		:= ASCAN(oModelGrid:aHeader,{|x| AllTrim(x[2]) == "C8_QUANT"})
Local nPosNmSc		:= ASCAN(oModelGrid:aHeader,{|x| AllTrim(x[2]) == "C8_NUMSC"})
Local nPosItSc		:= ASCAN(oModelGrid:aHeader,{|x| AllTrim(x[2]) == "C8_ITEMSC"})
Local nPosItem		:= ASCAN(oModelGrid:aHeader,{|x| AllTrim(x[2]) == "C8_ITEM"})
Local nLinAtu		:= oModelGrid:GetLine()
Local aHeadCpos		:= {}
Local aArrayF4		:= {}
Local aSavRec		:= {}
Local aArrayLine	:= {}
Local nSavQual		:= 0
Local oWnd			:= GetMainWnd()
Local nX			:= 0
Local nLoop2 		:= 0
Local nLoop 		:= 0
Local lContinua 	:= .F.
Local oQual

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o Header com os titulos do MsSelect             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nx	:= 1 to Len(aCampos)
	AADD(aHeadCpos, FieldDIC(aCampos[nx],SD_FTITLE, "SC1"))
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o arquivo a ser pesquisado                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(oModelGrid:GetValue("C8_CODPROD"))
	dbSelectArea("SC1")
	dbSetOrder(2)
	SMSeek(xFilial("SC1")+oModelGrid:GetValue("C8_CODPROD"))
	bWhile  := {|| !EOF() .And. oModelGrid:GetValue("C8_CODPROD") == C1_CODPROD}
	bIf     := {|| C1_QUJE < C1_QUANT}
	
	While Eval(bWhile)
		If Eval(bIf)
			nSaldo	:= M030SALDOSC(nPosCod, nPosNmSc, nPosItSc, nPosQuant, nPosItem, oModelGrid:aCols, nLinAtu)
			If nSaldo > 0 .And. Empty(SC1->C1_COTACAO)
				AADD(aArrayF4, {SC1->C1_NUMSOL, SC1->C1_ITEM, SC1->C1_CODPROD, SC1->C1_DESCRI, nSaldo, SC1->C1_OP})
				AADD(aSavRec, RecNo())
			EndIf
		EndIf
		dbSelectArea("SC1")
		dbSkip()
	EndDo
	
	dbSelectArea("SB1")
	dbSetOrder(1)
	SMSeek(xFilial("SB1")+oModelGrid:GetValue("C8_CODPROD"))
	cDescr := Substr(SB1->B1_DESCRI, 1, 15)
		
	If Len(aArrayF4) > 0
		nOpcA := 0
		DEFINE MSDIALOG oDlg TITLE STR0012 From 30,30 To 265,600 OF oWnd PIXEL //"Solicitação de Compras"
		
		@ 15,4 Say STR0013 PIXEL //"Produto"
		@ 14,30 MSGET cDescr WHEN .F. PIXEL
		oQual := TWBrowse():New(29, 4, 278, 86,, aHeadCpos, {45, 30, 50, 45, 200}, oDlg,,,,,,,,,,,, .F.,, .T.,, .F.,,,)
		oQual:SetArray(aArrayF4)
		
		For nLoop := 1 To Len(aArrayF4)
			AAdd(aArrayLine, Array(Len(aArrayF4[nLoop])))
			For nLoop2 := 1 To Len(aArrayF4[nLoop])
				If 	nLoop2 == 5
					aArrayLine[nLoop, nLoop2] := TransForm(aArrayF4[nLoop, nLoop2], FieldDIC("C1_QUANT",SD_FPICTURE, "SC1"))
				Else
					aArrayLine[nLoop, nLoop2] := aArrayF4[nLoop, nLoop2]
				EndIf
			Next nLoop2
		Next nLoop
		
		oQual:bLine := {|| aArrayLine[oQual:nAT]}
		
		ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{|| nOpcA := 1, nSavQual := oQual:nAT, oDlg:End()}, {|| oDlg:End()})
		
		If nOpcA == 1
			dbSelectArea("SC1")
			dbGoTo(aSavRec[nSavQual])
			M030MovCpo(aArrayF4[nSavQual][5], oModelGrid, nLinAtu)
			oViewAct:Refresh()
		EndIf
	Else
		Help(2, "NOSOLIC", STR0014+oModelGrid:GetValue("C8_CODPROD"), STR0015) //"Não há solicitação de compras em aberto para o produto : "###"Verifique o produto."
	EndIf
	lContinua := .T. 
Else
	// Informar ao usuario que precisa informar um produto
	HELP(2, "NOSOLIC", STR0051, STR0052) //"Necessário digitar um código de Produto para realizar a pesquisa."###"Informe um código de produto."
EndIf

RestArea(aAreaSC1)
RestArea(aArea)

Return lContinua

//-------------------------------------------------------------------
/*/{Protheus.doc} M2M030TMVC

Valida o valor total digitado no Pedido de Compras   

@author Edson Maricate 
@since 01/03/2002
/*/
//-------------------------------------------------------------------
Function M2M030TMVC()

Local aArea		:= GetArea()
Local lRet		:= .T.
Local oModelAct := FwModelActive()
Local oModelGrid:= oModelAct:GetModel("SC8DETAIL")
Local nQuant	:= 0
Local nPreco	:= 0
Local nDif		:= 0

lRet := Positivo()

nQuant 	:= oModelGrid:GetValue("C8_QUANT")
nPreco 	:= oModelGrid:GetValue("C8_PRCUNI")
nDif	:= NoRound(nQuant * nPreco, 2) - oModelGrid:GetValue("C8_TOTAL")

If GetMv("MV_ALTTOT") == "2"
	If nDif < 0
		nDif := -(nDif)
	EndIf
	
	If nDif > 0.09
		HELP(2, "TOTAL", STR0026, STR0027) //"Valor total invalido."###"Verifique o valor informado."
		lRet := .F.
	EndIf
Else
	nDif := Abs(NoRound(nQuant * nPreco, 2) - oModelGrid:GetValue("C8_TOTAL"))
EndIf

//DANIEL
If lRet
	MaFisAlt('IT_TES', oModelGrid:GetValue("C8_TES"), oModelGrid:GetLine())
EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} AberCot

Função para deixar as cotações vinculadas ao PC com status "em aberto"

@author Felipe Leno
@since 25/07/2012
@version P11
@param aCotacao, Tipo ARRAY, array com número das cotações e código do produto
/*/
//-------------------------------------------------------------------
Static Function AbreCot(aCotacao)

Local aArea		:= GetArea()
Local aAreaSC4	:= SC4->(GetArea())
Local nI		:= 0
Local cProd		:= ""
Local cNumCot	:= ""

DBSelectArea("SC4")
DBSetOrder(3) //Filial+NumCot+Prod+Forneced

For nI:= 1 To Len(aCotacao)

	cNumCot:= 	aCotacao[nI][1]
	cProd  :=	aCotacao[nI][2]
	
	//Reabre a cotação vencedora e as perdedoras
	If SMSeek(xFilial("SC4")+cNumCot+cProd)
		//Verifica todos os registros de cotação com o mesmo número e produto
		While !EOF() .And. C4_FILIAL==xFilial("SC4") .And. C4_NUMCOT==cNumCot .And. C4_PRODUTO==cProd		
			RecLock("SC4",.F.)
				C4_NUMPED 	:= ""
				C4_ITEMPED	:= ""
			MsUnlock()
			DBSkip()
		EndDo
	EndIf
Next

RestArea(aAreaSC4)
RestArea(aArea)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ATUACPO

Atualização de Campos - View

@author Allan Constantino Bonfim
@since 20/10/2015
@version 1.0
/*/
//-------------------------------------------------------------------
/*Static Function ATUACPO(oViewAct, cIDView, cField, xValue) 

Local oModelAct		:= oViewAct:GetModel()
Local nOperation 	:= oModelAct:GetOperation()

If nOperation == MODEL_OPERATION_INSERT

	Do Case
		Case cField == "C7_PESSOA"	
			If !Empty(xValue)	
				If !MaFisFound("NF")
					MaFisIni(xValue, "F", "N", Nil, aRelImp,, .T.)					
				EndIf
			EndIf
	EndCase		
	
	oViewAct:Refresh()
	
EndIf

Return	
*/

//-------------------------------------------------------------------
/*/{Protheus.doc} ATUASC7

Inicialização dos itens Fiscais

@author Allan Constantino Bonfim
@since 28/10/2015
@version 1.0
/*/
//-------------------------------------------------------------------
/*Function ATUASC7(cCodPessoa) 

Default cCodPessoa := SC7->C7_PESSOA

If Type("aRelImp") <> "A"
	aRelImp := MaFisRelImp("MT100", {"SC7", "SC8", "SWN"})
EndIf

If !MaFisFound("NF")
	MaFisIni(cCodPessoa, "F", "N", Nil, aRelImp,, .T.)					
EndIf

Return .T.
*/
//-------------------------------------------------------------------
/*/{Protheus.doc} M2M030GDI

Grava o Documento de importacao 

@author Allan Constantino Bonfim
@since 20/10/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function M2M030GDI(oModelAct)

Local nOperation 	:= oModelAct:GetOperation()
Local oModelSWN		:= oModelAct:GetModel("SWNDETAIL")
Local oModelCab		:= oModelAct:GetModel("SC7MASTER")
Local oModelGrid	:= oModelAct:GetModel("SC8DETAIL")
Local nX			:= 0
Local nY			:= 0
Local nZ			:= 0
Local nLinGrid 		:= oModelGrid:GetLine()
Local nLinSWN		:= oModelSWN:GetLine()
Local nPosItem		:= ASCAN(oModelSWN:aHeader, {|x| AllTrim(x[2]) == "WN_ITEM"})

If nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE
	
	If Empty(aColsSWN) .And. Type("lReDoAcol") == "L" .And. lReDoAcol
		
		For nX := 1 to oModelGrid:Length()
		
			oModelGrid:GoLine(nX)
			
			//Compatibilidade para não exigir os campos chaves devido a falha no MVC
			If !EMPTY(oModelSWN:GetValue("WN_NDI")) 
				oModelSWN:LoadValue("WN_DOC"	, oModelCab:GetValue("C7_NUMPED"))
				oModelSWN:LoadValue("WN_PESSOA"	, oModelCab:GetValue("C7_PESSOA")) 
			EndIf
		Next
		
		oModelGrid:GoLine(nLinGrid)
		
	ElseIf !Empty(aColsSWN) .And. Type("lReDoAcol") == "L" .And. !lReDoAcol	
		
		If nOperation == MODEL_OPERATION_UPDATE
			For nX := 1 to oModelGrid:Length()
				oModelGrid:Goline(nX)
				For nY := 1 to oModelSWN:Length()
					oModelSWN:Goline(nY)
					
					If !oModelSWN:IsDeleted()
						oModelSWN:DeleteLine()
					EndIf
				Next
			Next
		EndIf
		
		For nX := 1 to oModelGrid:Length()
			
			oModelGrid:GoLine(nX)
			
			If (nZ	:= aScan(aColsSWN, {|x| x[1] == oModelGrid:GetValue("C8_ITEM")})) > 0
				If !EMPTY(aColsSWN[nZ][2][1][ASCAN(aHeadSWN, {|x| ALLTRIM(x[2]) == "WN_NDI"})])
				
					If  nX > oModelSWN:Length()
						oModelSWN:AddLine()
					Else
						oModelSWN:GoLine(nX)
						
						If oModelSWN:IsDeleted()
							oModelSWN:UnDeleteLine()			
						EndIf					
					EndIf
					
					oModelSWN:LoadValue("WN_FILIAL"	, xFilial("SWN"))
					oModelSWN:LoadValue("WN_NDI"	, aColsSWN[nZ][2][1][ASCAN(aHeadSWN, {|x| ALLTRIM(x[2]) == "WN_NDI"})])
					oModelSWN:LoadValue("WN_DOC"	, oModelCab:GetValue("C7_NUMPED")) 
					oModelSWN:LoadValue("WN_SERIE"	, Space(Len(SF1->F1_SERIE)))
					oModelSWN:LoadValue("WN_ITEM"	, oModelGrid:GetValue("C8_ITEM"))
					oModelSWN:LoadValue("WN_PESSOA"	, oModelCab:GetValue("C7_PESSOA"))
					oModelSWN:LoadValue("WN_DTEMI"	, aColsSWN[nZ][2][1][ASCAN(aHeadSWN, {|x| ALLTRIM(x[2]) == "WN_DTEMI"})])
					oModelSWN:LoadValue("WN_LOCEMB"	, aColsSWN[nZ][2][1][ASCAN(aHeadSWN, {|x| ALLTRIM(x[2]) == "WN_LOCEMB"})])
					oModelSWN:LoadValue("WN_UFDESEM", aColsSWN[nZ][2][1][ASCAN(aHeadSWN, {|x| ALLTRIM(x[2]) == "WN_UFDESEM"})])
					oModelSWN:LoadValue("WN_DTDESEM", aColsSWN[nZ][2][1][ASCAN(aHeadSWN, {|x| ALLTRIM(x[2]) == "WN_DTDESEM"})])
					oModelSWN:LoadValue("WN_NADIC"	, aColsSWN[nZ][2][1][ASCAN(aHeadSWN, {|x| ALLTRIM(x[2]) == "WN_NADIC"})])
					oModelSWN:LoadValue("WN_TIPODOC", "1") // 1= Pedido de compras ; 2= Nota fiscal de entrada
					oModelSWN:LoadValue("WN_VDESADU", aColsSWN[nZ][2][1][ASCAN(aHeadSWN, {|x| ALLTRIM(x[2]) == "WN_VDESADU"})])
					oModelSWN:LoadValue("WN_IOF"	, aColsSWN[nZ][2][1][ASCAN(aHeadSWN, {|x| ALLTRIM(x[2]) == "WN_IOF"})])
					oModelSWN:LoadValue("WN_BC"		, aColsSWN[nZ][2][1][ASCAN(aHeadSWN, {|x| ALLTRIM(x[2]) == "WN_BC"})])
					oModelSWN:LoadValue("WN_VII"	, aColsSWN[nZ][2][1][ASCAN(aHeadSWN, {|x| ALLTRIM(x[2]) == "WN_VII"})])
				
				EndIf					
			EndIf
		Next
	
		oModelGrid:GoLine(nLinGrid)
		oModelSWN:GoLine(nLinSWN)		
	EndIf

EndIf

Return

/*/{Protheus.doc} SmIsIRRRet
Retorna se o imposto de renda já foi retido do total do pedido

@author Felipe Leno
@since 01/12/2016
/*/
Function SmIsIRRRet()
Local lRet			:= .F.
Local cSQL          := "SELECT SF4.R_E_C_N_O_ FROM SF4 INNER JOIN SC8 ON " + SmSubRegFil("SF4",, "SC8")

cSQL += " and C8_TES = F4_COD and F4_CALCIRR='1' and F4_RETIRR='1'"
cSQL += " and " + SmSubRegFil("SF4", xFilial("SF4", C7_FILIAL))
cSQL += " and C8_NUMPED = " + Any2DbStr(C7_NUMPED)

If SmSQLExists(cSQL)
	lRet := (GetMv("MV_TIPORET") == "1")
EndIf

Return lRet

Function SmPCSubtitle(cValor)
Local cPrf := FPrefix(cAlias) + "_"
Local cRet := ""

If Empty(cValor)
	cRet := "CASE WHEN "+cPrf+"SALDO = "+cPrf+"VALOR and "+cPrf+"TIPO <> '"+cCompenc+"' and "+cPrf+"SERIE <> 'REN' and "+cPrf+"STATUS <> 'B' THEN 1 "
	cRet += "WHEN "+cPrf+"SALDO = 0 and NOT "+cPrf+"STATUS IN ('4','6') and "+cPrf+"TOTPARC <= 1 THEN 2 "
	cRet += "WHEN "+cPrf+"SALDO != "+cPrf+"VALOR and "+cPrf+"TIPO <> '"+cCompenc+"' and "+cPrf+"SALDO > 0 and "+cPrf+"STATUS <> 'B' THEN 3 "
	cRet += "WHEN "+cPrf+"SERIE = 'REN' and "+cPrf+"SALDO <> 0 THEN 4 "
	cRet += "WHEN "+cPrf+"SALDO = 0 and "+cPrf+"STATUS = '4' THEN 5 "
	cRet += "WHEN "+cPrf+"TIPO = '"+cCompenc+"' and "+cPrf+"SALDO > 0 THEN 6 "
	cRet += "WHEN "+cPrf+"STATUS = 'B' And "+cPrf+"SALDO <> 0 THEN 7 "
	cRet += "WHEN "+cPrf+"TOTPARC > 1 And "+cPrf+"SUBTIT = 0 THEN 8 "
	cRet += "WHEN "+cPrf+"TOTPARC > 1 And "+cPrf+"SUBTIT = 2 THEN 9 "
	cRet += "WHEN "+cPrf+"TOTPARC > 1 And "+cPrf+"SUBTIT = 3 THEN 10 "
	If cAlias == "SE2"
		cRet += "WHEN "+cPrf+"STATUS = '2' THEN 11 "
		cRet += "WHEN "+cPrf+"STATUS = '3' THEN 12 "
	Endif
	cRet += "END"
ElseIf cValor == "1"
	cRet := cPrf+"SALDO = "+cPrf+"VALOR and "+cPrf+"TIPO <> '"+cCompenc+"' and "+cPrf+"SERIE <> 'REN' and "+cPrf+"STATUS <> 'B'"
ElseIf cValor == "2"
	cRet += cPrf+"SALDO = 0 and NOT "+cPrf+"STATUS IN ('4','6') and "+cPrf+"TOTPARC <= 1"
ElseIf cValor == "3"
	cRet += cPrf+"SALDO != "+cPrf+"VALOR and "+cPrf+"TIPO <> '"+cCompenc+"' and "+cPrf+"SALDO > 0 and "+cPrf+"STATUS <> 'B'"
ElseIf cValor == "4"
	cRet += cPrf+"SERIE = 'REN' and "+cPrf+"SALDO <> 0"
ElseIf cValor == "5"
	cRet += cPrf+"SALDO = 0 and "+cPrf+"STATUS = '4'"
ElseIf cValor == "6"
	cRet += cPrf+"TIPO = '"+cCompenc+"' and "+cPrf+"SALDO > 0"
ElseIf cValor == "7"
	cRet += cPrf+"STATUS = 'B' And "+cPrf+"SALDO <> 0"
ElseIf cValor == "8"
	cRet += cPrf+"TOTPARC > 1 And "+cPrf+"SUBTIT = 0"
ElseIf cValor == "9"
	cRet += cPrf+"TOTPARC > 1 And "+cPrf+"SUBTIT = 2"
ElseIf cValor == "10"
	cRet += cPrf+"TOTPARC > 1 And "+cPrf+"SUBTIT = 3"
ElseIf cAlias != "SE2"
	SMTHROW TYPE "INVALIDREQUEST" ERROR "Valor inválido de querystring"
ElseIf cValor == "11"
	cRet += cPrf+"STATUS = '2'"
ElseIf cValor == "12"
	cRet += cPrf+"STATUS = '3'"
Else
	SMTHROW TYPE "INVALIDREQUEST" ERROR "Valor inválido de querystring"
Endif

Return cRet