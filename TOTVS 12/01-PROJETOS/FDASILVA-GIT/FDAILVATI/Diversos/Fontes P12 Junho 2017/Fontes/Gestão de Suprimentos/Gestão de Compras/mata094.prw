#Include 'Protheus.ch' 
#Include 'FWMVCDef.ch'
#Include 'MATA094.ch'
#Include "GCTXDEF.CH"
 
STATIC cOperID	:= 	"000"	  // Variavel para armazenar a operação que foi executada
STATIC oModelCT	:= NIL
 
#DEFINE OP_LIB	"001" // Liberado
#DEFINE OP_EST	"002" // Estornar
#DEFINE OP_SUP	"003" // Superior
#DEFINE OP_TRA	"004" // Transferir Superior
#DEFINE OP_REJ	"005" // Rejeitado
#DEFINE OP_BLQ	"006" // Bloqueio
#DEFINE OP_VIW	"007" // Visualizacao


//-------------------------------------------------------------------
/*/{Protheus.doc} MATA094()
Aprovação de Documentos
@author Leonardo Quintania
@since 28/01/2013
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function MATA094() 
Local oBrowse  
Local cFiltraSCR
Local ca097User 	:= RetCodUsr()
Local lFiltroUs1	:= .T.
//-------------------------------------------------------------------
// Verifica se o usuario possui direito de liberacao.           
//-------------------------------------------------------------------
dbSelectArea("SAK")
dbSetOrder(2)
If !MsSeek(xFilial("SAK")+RetCodUsr())
	Help(" ",1,"A097APROV") //  Usuário não esta cadastrado como aprovador. O  acesso  e  a utilizacao desta rotina e destinada apenas aos usuários envolvidos no processo de aprovação de Pedido Compras definido pelos grupos de aprovação.
	dbSelectArea("SCR")
	dbSetOrder(1)
Else
	If Pergunte("MTA097",.T.)
	
		//-------------------------------------------------------------------
		// Controle de Aprovacao : CR_STATUS                
		// 01 - Bloqueado p/ sistema (aguardando outros niveis) 
		// 02 - Aguardando Liberacao do usuario                 
		// 03 - Pedido Liberado pelo usuario                    
		// 04 - Pedido Bloqueado pelo usuario                   
		// 05 - Pedido Liberado por outro usuario               
		// 06 - Documento Rejeitado
		//-------------------------------------------------------------------
		dbSelectArea("SCR")
		dbSetOrder(1)
		
		If ExistBlock("MT094LBF")
			lFiltroUs1 := ExecBlock("MT094LBF",.F.,.F.)
			
			If ValType(lFiltroUs1) == "L"     
				If !lFiltroUs1
					cFiltraSCR  := ' CR_USER=="'+ca097User
					cFilQry     := " CR_USER='"+ca097User+"' "
				Endif
			Endif    
 		EndIf
		      
 		If cFiltraSCR == NIL
 		    cFiltraSCR  := 'CR_FILIAL=="'+xFilial("SCR")+'"'+'.And.CR_USER=="'+ca097User 
   	    EndIf		
   	    
   		Do Case
			Case mv_par01 == 1
				cFiltraSCR += '".And.CR_STATUS=="02"'
			Case mv_par01 == 2
				cFiltraSCR += '".And.(CR_STATUS=="03".OR.CR_STATUS=="05")'
			Case mv_par01 == 3
				cFiltraSCR += '"'
			Case mv_par01 == 4
				cFiltraSCR += '".And.CR_STATUS=="04"'
			Case mv_par01 == 5
				cFiltraSCR += '".And.CR_STATUS=="06"'
			OtherWise
				cFiltraSCR += '".And.(CR_STATUS=="01".OR.CR_STATUS=="04")'
		EndCase
		
		oBrowse := FWMBrowse():New()
		oBrowse:SetAlias('SCR')       
		                                   
		// Definição da legenda
		oBrowse:AddLegend( "CR_STATUS=='01'", "BR_AZUL" , STR0001 )//"Blqueado (aguardando outros niveis)"
		oBrowse:AddLegend( "CR_STATUS=='02'", "DISABLE" , STR0002 )//"Aguardando Liberacao do usuario"
		oBrowse:AddLegend( "CR_STATUS=='03'", "ENABLE"  , STR0003 )//"Documento Liberado pelo usuario"
		oBrowse:AddLegend( "CR_STATUS=='04'", "BR_PRETO", STR0004 )//"Documento Bloqueado pelo usuario"
		oBrowse:AddLegend( "CR_STATUS=='05'", "BR_CINZA", STR0005 )//"Documento Liberado por outro usuario"
		oBrowse:AddLegend( "CR_STATUS=='06'", "BR_CANCEL",STR0025 )//"Documento Rejeitado pelo usuário"
		
		oBrowse:SetCacheView(.F.)
		oBrowse:DisableDetails()
		oBrowse:SetDescription(STR0006)  //"Aprovação de Documentos"
		oBrowse:SetFilterDefault(cFiltraSCR)
		obrowse:SetChgAll(.F.)
		obrowse:SetSeeAll(.F.)
		oBrowse:Activate()		
	EndIf
EndIf

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()
Definicao do Menu
@author Leonardo Quintania
@since 28/01/2013
@version 1.0
@return aRotina (vetor com botoes da EnchoiceBar)
/*/
//-------------------------------------------------------------------
Static Function MenuDef()  

Local aRotina := {} //Array utilizado para controlar opcao selecionada
Local aAcoes := {}
Local aOpcVIs	:= {}
Local aOpcSup	:= {}

ADD OPTION aOpcVis Title STR0027	Action 'A94Visual' 			OPERATION 2 ACCESS 0 ID OP_VIW	//"Formulário da aprovação"
ADD OPTION aOpcVis Title STR0010	Action 'A097Visual(,,2)'	OPERATION 2 ACCESS 0     		//"Documento emitido"
ADD OPTION aOpcVis Title STR0011	Action 'A097Consulta'		OPERATION 2 ACCESS 0     		//"Saldo para aprovação"

ADD OPTION aOpcSup Title STR0013	Action 'A94ExSuper'			OPERATION 4 ACCESS 0 ID OP_SUP	//"Aprovar pelo superior"
ADD OPTION aOpcSup Title STR0014	Action 'A94ExTrans'			OPERATION 4 ACCESS 0 ID OP_TRA	//"Transferir para superior"

ADD OPTION aRotina Title STR0008	Action 'A94ExLiber'			OPERATION 4 ACCESS 0 ID OP_LIB	//"Aprovar"
ADD OPTION aRotina Title STR0026	Action 'A094Rejeita'		OPERATION 4 ACCESS 0 ID OP_REJ //"Rejeitar"
ADD OPTION aRotina Title STR0028	Action  aOpcVis				OPERATION 2 ACCESS 0 			//"Visualizar"
ADD OPTION aRotina Title STR0015	Action 'A094Bloqu'			OPERATION 4 ACCESS 0 ID OP_BLQ	//"Bloquear"
ADD OPTION aRotina Title STR0012	Action 'A094VldEst'			OPERATION 5 ACCESS 0 ID OP_EST	//"Estornar"
ADD OPTION aRotina Title STR0009	Action 'A097Ausente'		OPERATION 3 ACCESS 0     		//"Pendências de subordinados"
ADD OPTION aRotina Title STR0013	Action  aOpcSup				OPERATION 4 ACCESS 0 			//"Superior"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada utilizado para inserir novas opcoes no array aRotina  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("MTA094RO")
	If ValType(aAcoes := ExecBlock( "MTA094RO", .F., .F., {aRotina}) ) == "A"
		aRotina:= aAcoes
	EndIf
EndIf

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Definição do modelo de Dados

@author leonardo.quintania

@since 27/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function ModelDef()
Local oModel
Local oStr1 := FWFormStruct(1,'SCR',{|cCampo| AllTrim(cCampo) $ "CR_FILIAL|CR_TIPO|CR_NUM|CR_TOTAL|CR_EMISSAO|CR_DATALIB|CR_OBS|CR_GRUPO|CR_ITGRP|CR_APROV|CR_STATUS"})
Local oStr2 := FWFormStruct(1,'DBL',{|cCampo| !AllTrim(cCampo) $ "DBL_GRUPO|DBL_ITEM"})
Local oStr3 := FWFormStruct(1,'SAK',{|cCampo| AllTrim(cCampo) $ "AK_NOME|AK_LIMMIN|AK_LIMMAX|AK_LIMITE|AK_TIPO"})
Local oStr4 := NIL
Local lAlcSolCtb := SuperGetMv("MV_APRSCEC",.F.,.F.)

If SCR->CR_TIPO $ 'IP|PC'
	oStr4:= FWFormStruct(1,'SC7',{|cCampo| AllTrim(cCampo) $ "C7_ITEM|C7_PRODUTO|C7_DESCRI|C7_UM|C7_SEGUM|C7_QUANT|C7_PRECO|C7_TOTAL|C7_QTSEGUM"})
	oStr4:RemoveField( 'C7_DESC' )
ElseIf SCR->CR_TIPO == 'SA'
	oStr4:= FWFormStruct(1,'SCP',{|cCampo| AllTrim(cCampo) $ "CP_ITEM|CP_PRODUTO|CP_DESCRI|CP_UM|CP_SEGUM|CP_QUANT|CP_QTSEGUM"})
ElseIf SCR->CR_TIPO == 'SC'
	oStr4:= FWFormStruct(1,'SC1',{|cCampo| AllTrim(cCampo) $ "C1_ITEM|C1_PRODUTO|C1_DESCRI|C1_UM|C1_SEGUM|C1_QUANT|C1_QTSEGUM"})
ElseIf SCR->CR_TIPO $ 'IC|IR'
	oStr4:= FWFormStruct(1,'CNB',{|cCampo| AllTrim(cCampo) $ "CNB_ITEM|CNB_PRODUT|CNB_DESCRI|CNB_QUANT|CNB_VLUNIT|CNB_VLTOT|CNB_CC|CNB_CONTA|CNB_ITEMCT|CNB_CLVL"})
ElseIf SCR->CR_TIPO $ 'IM|MD'
	oStr4:= FWFormStruct(1,'CNE',{|cCampo| AllTrim(cCampo) $ "CNE_ITEM|CNE_PRODUT|CNE_QUANT|CNE_VLUNIT|CNE_VLTOT|CNE_CC|CNE_CONTA|CNE_ITEMCT|CNE_CLVL"})
EndIf

If !(SCR->CR_TIPO $ 'SC|SA|CT|RV|MD')
	//-- Campo fornecedor para tipos diferentes de SA e SC
	oStr1:AddField(STR0016															,;	// 	[01]  C   Titulo do campo  
					 STR0016															,;	// 	[02]  C   ToolTip do campo
					 "CR_FORNECE"														,;	// 	[03]  C   Id do Field
					 "C"																,;	// 	[04]  C   Tipo do campo
					 TAMSX3("A2_NOME")[1]											,;	// 	[05]  N   Tamanho do campo
					 0																	,;	// 	[06]  N   Decimal do campo
					 NIL																,;	// 	[07]  B   Code-block de validação do campo
					 NIL																,;	// 	[08]  B   Code-block de validação When do campo
					 NIL																,;	//	[09]  A   Lista de valores permitido do campo
					 .F.																,;	//	[10]  L   Indica se o campo tem preenchimento obrigatório
					 NIL																,;	//	[11]  B   Code-block de inicializacao do campo
					 NIL																,;	//	[12]  L   Indica se trata-se de um campo chave
					 NIL																,;	//	[13]  L   Indica se o campo pode receber valor em uma operação de update.
					 .F.																)	// 	[14]  L   Indica se o campo é virtual	
EndIf

oStr1:AddField("Moeda"																	,;	// 	[01]  C   Titulo do campo
					 "Moeda"															,;	// 	[02]  C   ToolTip do campo
					 "CR_DMOEDA"														,;	// 	[03]  C   Id do Field
					 "C"																,;	// 	[04]  C   Tipo do campo
					 10																	,;	// 	[05]  N   Tamanho do campo
					 0																	,;	// 	[06]  N   Decimal do campo
					 NIL																,;	// 	[07]  B   Code-block de validação do campo
					 {||.F.}																,;	// 	[08]  B   Code-block de validação When do campo
					 NIL																,;	//	[09]  A   Lista de valores permitido do campo
					 .F.																,;	//	[10]  L   Indica se o campo tem preenchimento obrigatório
					 {||SuperGetMv("MV_MOEDA"+AllTrim(Str(SCR->CR_MOEDA,2)))}			,;	//	[11]  B   Code-block de inicializacao do campo
					 NIL																,;	//	[12]  L   Indica se trata-se de um campo chave
					 NIL																,;	//	[13]  L   Indica se o campo pode receber valor em uma operação de update.
					 .T.																)	// 	[14]  L   Indica se o campo é virtual

If SCR->CR_TIPO == "NF"	
		oStr1:AddField(STR0037															,;		 
					 STR0037															,;	// 	[02]  C   ToolTip do campo
					 "CR_TPBLOQ"														,;	// 	[03]  C   Id do Field
					 "C"																,;	// 	[04]  C   Tipo do campo
					 10																	,;	// 	[05]  N   Tamanho do campo
					 0																	,;	// 	[06]  N   Decimal do campo
					 NIL																,;	// 	[07]  B   Code-block de validação do campo
					 NIL																,;	// 	[08]  B   Code-block de validação When do campo
					 NIL																,;	//	[09]  A   Lista de valores permitido do campo
					 .F.																,;	//	[10]  L   Indica se o campo tem preenchimento obrigatório
					 NIL																,;	//	[11]  B   Code-block de inicializacao do campo
					 NIL																,;	//	[12]  L   Indica se trata-se de um campo chave
					 NIL																,;	//	[13]  L   Indica se o campo pode receber valor em uma operação de update.
					 .F.																)	// 	[14]  L   Indica se o campo é virtual					 
EndIf

//-- Campo Saldo na Data
oStr3:AddField(STR0017															,;	// 	[01]  C   Titulo do campo 
				 STR0017															,;	// 	[02]  C   ToolTip do campo 
				 "AK_SLDDATE"														,;	// 	[03]  C   Id do Field
				 "N"																,;	// 	[04]  C   Tipo do campo
				 TAMSX3("AK_LIMITE")[1]											,;	// 	[05]  N   Tamanho do campo
				 0																	,;	// 	[06]  N   Decimal do campo
				 NIL																,;	// 	[07]  B   Code-block de validação do campo
				 NIL																,;	// 	[08]  B   Code-block de validação When do campo
				 NIL																,;	//	[09]  A   Lista de valores permitido do campo
				 .F.																,;	//	[10]  L   Indica se o campo tem preenchimento obrigatório
				 NIL																,;	//	[11]  B   Code-block de inicializacao do campo
				 NIL																,;	//	[12]  L   Indica se trata-se de um campo chave
				 NIL																,;	//	[13]  L   Indica se o campo pode receber valor em uma operação de update.
				 .F.																)	// 	[14]  L   Indica se o campo é virtual

//-- Campo Saldo Após a Liberação
oStr3:AddField(STR0018															,;	// 	[01]  C   Titulo do campo 
				 STR0018															,;	// 	[02]  C   ToolTip do campo
				 "AK_SLDCALC"														,;	// 	[03]  C   Id do Field
				 "N"																,;	// 	[04]  C   Tipo do campo
				 TAMSX3("AK_LIMITE")[1]											,;	// 	[05]  N   Tamanho do campo
				 0																	,;	// 	[06]  N   Decimal do campo
				 NIL																,;	// 	[07]  B   Code-block de validação do campo
				 NIL																,;	// 	[08]  B   Code-block de validação When do campo
				 NIL																,;	//	[09]  A   Lista de valores permitido do campo
				 .F.																,;	//	[10]  L   Indica se o campo tem preenchimento obrigatório
				 NIL																,;	//	[11]  B   Code-block de inicializacao do campo
				 NIL																,;	//	[12]  L   Indica se trata-se de um campo chave
				 NIL																,;	//	[13]  L   Indica se o campo pode receber valor em uma operação de update.
				 .F.																)	// 	[14]  L   Indica se o campo é virtual


oStr3:AddField(  RetTitle("DHL_LIMMIN")																,;	// 	[01]  C   Titulo do campo
				 RetTitle("DHL_LIMMIN")																,;	// 	[02]  C   ToolTip do campo
				 "DHL_LIMMIN"														,;	// 	[03]  C   Id do Field
				 TAMSX3("DHL_LIMMIN")[3]																,;	// 	[04]  C   Tipo do campo
				 TAMSX3("DHL_LIMMIN")[1]											,;	// 	[05]  N   Tamanho do campo
				 TAMSX3("DHL_LIMMIN")[2]																	,;	// 	[06]  N   Decimal do campo
				 NIL																,;	// 	[07]  B   Code-block de validação do campo
				 NIL																,;	// 	[08]  B   Code-block de validação When do campo
				 NIL																,;	//	[09]  A   Lista de valores permitido do campo
				 .F.																,;	//	[10]  L   Indica se o campo tem preenchimento obrigatório
				 {||Posicione("DHL",1,xFilial("DHL") + SAL->AL_PERFIL,"DHL_LIMMIN")}																,;	//	[11]  B   Code-block de inicializacao do campo
				 NIL																,;	//	[12]  L   Indica se trata-se de um campo chave
				 .T.																,;	//	[13]  L   Indica se o campo pode receber valor em uma operação de update.
				 .T.																)	// 	[14]  L   Indica se o campo é virtual

oStr3:AddField(  RetTitle("DHL_LIMMAX")																,;	// 	[01]  C   Titulo do campo
				 RetTitle("DHL_LIMMAX")																,;	// 	[02]  C   ToolTip do campo
				 "DHL_LIMMAX"														,;	// 	[03]  C   Id do Field
				 TAMSX3("DHL_LIMMAX")[3]																,;	// 	[04]  C   Tipo do campo
				 TAMSX3("DHL_LIMMAX")[1]											,;	// 	[05]  N   Tamanho do campo
				 TAMSX3("DHL_LIMMAX")[2]																	,;	// 	[06]  N   Decimal do campo
				 NIL																,;	// 	[07]  B   Code-block de validação do campo
				 NIL																,;	// 	[08]  B   Code-block de validação When do campo
				 NIL																,;	//	[09]  A   Lista de valores permitido do campo
				 .F.																,;	//	[10]  L   Indica se o campo tem preenchimento obrigatório
				 {||Posicione("DHL",1,xFilial("DHL") + SAL->AL_PERFIL,"DHL_LIMMAX")}																,;	//	[11]  B   Code-block de inicializacao do campo
				 NIL																,;	//	[12]  L   Indica se trata-se de um campo chave
				 .T.																,;	//	[13]  L   Indica se o campo pode receber valor em uma operação de update.
				 .T.																)	// 	[14]  L   Indica se o campo é virtual

oStr3:AddField(  RetTitle("DHL_COD")												,;	// 	[01]  C   Titulo do campo
				 RetTitle("DHL_COD")												,;	// 	[02]  C   ToolTip do campo
				 "DHL_COD"														,;	// 	[03]  C   Id do Field
				 TAMSX3("DHL_COD")[3]															,;	// 	[04]  C   Tipo do campo
				 TAMSX3("DHL_COD")[1]											,;	// 	[05]  N   Tamanho do campo
				 TAMSX3("DHL_COD")[2]																,;	// 	[06]  N   Decimal do campo
				 NIL															,;	// 	[07]  B   Code-block de validação do campo
				 NIL															,;	// 	[08]  B   Code-block de validação When do campo
				 NIL															,;	//	[09]  A   Lista de valores permitido do campo
				 .F.															,;	//	[10]  L   Indica se o campo tem preenchimento obrigatório
				 {||Posicione("DHL", 1 , xFilial("DHL") + SAL->AL_PERFIL,"DHL_COD" )}									,;	//	[11]  B   Code-block de inicializacao do campo
				 NIL															,;	//	[12]  L   Indica se trata-se de um campo chave
				 .T.															,;	//	[13]  L   Indica se o campo pode receber valor em uma operação de update.
				 .T.															)	// 	[14]  L   Indica se o campo é virtual

oStr3:AddField(  RetTitle("DHL_DESCRI")												,;	// 	[01]  C   Titulo do campo
				 RetTitle("DHL_DESCRI")													,;	// 	[02]  C   ToolTip do campo
				 "DHL_DESCRI"														,;	// 	[03]  C   Id do Field
				 TAMSX3("DHL_DESCRI")[3]															,;	// 	[04]  C   Tipo do campo
				 TAMSX3("DHL_DESCRI")[1]											,;	// 	[05]  N   Tamanho do campo
				 TAMSX3("DHL_DESCRI")[2]																,;	// 	[06]  N   Decimal do campo
				 NIL															,;	// 	[07]  B   Code-block de validação do campo
				 NIL															,;	// 	[08]  B   Code-block de validação When do campo
				 NIL															,;	//	[09]  A   Lista de valores permitido do campo
				 .F.															,;	//	[10]  L   Indica se o campo tem preenchimento obrigatório
				 {||Posicione("DHL", 1 , xFilial("DHL") + SAL->AL_PERFIL,"DHL_DESCRI" )}									,;	//	[11]  B   Code-block de inicializacao do campo
				 NIL															,;	//	[12]  L   Indica se trata-se de um campo chave
				 .T.															,;	//	[13]  L   Indica se o campo pode receber valor em uma operação de update.
				 .T.															)	// 	[14]  L   Indica se o campo é virtual


oModel := MPFormModel():New('MATA094',/*PreModel*/, {|oModel| A094TudoOk(oModel)}, { |oModel| A094Commit( oModel ) },/*Cancel*/)
oModel:SetDescription(STR0006)

oModel:addFields('FieldSCR',,oStr1)
oModel:addFields('FieldSAK','FieldSCR',oStr3)
If cOperID == OP_REJ
	oStr1:SetProperty( 'CR_OBS' , MODEL_FIELD_OBRIGAT,.T.)
EndIf 

If SCR->CR_TIPO $ 'IP|SA|IC|IM|IR' .Or. (SCR->CR_TIPO == 'SC' .And. lAlcSolCtb)
	oModel:addFields('FieldDBL','FieldSCR',oStr2)
	oModel:addGrid('GridDoc','FieldSCR',oStr4)
	oModel:SetRelation("FieldDBL",{{"DBL_FILIAL",'xFilial("DBL")'},{"DBL_GRUPO","CR_GRUPO"},{"DBL_ITEM","CR_ITGRP"}},DBL->(IndexKey(1)))
	oModel:getModel('GridDoc'):SetOnlyQuery(.T.)
	oModel:getModel('FieldDBL'):SetOnlyQuery(.T.)
	oModel:getModel('FieldDBL'):SetDescription(STR0019)
	oModel:getModel('GridDoc'):SetDescription(STR0020)
ElseIf SCR->CR_TIPO $ 'PC'
	oModel:addGrid('GridDoc','FieldSCR',oStr4)
	oModel:getModel('GridDoc'):SetOnlyQuery(.T.)
	oModel:getModel('GridDoc'):SetDescription(STR0020)
EndIf

If SCR->CR_TIPO $ 'IM'
	oModel:GetModel("GridDoc"):GetStruct():SetProperty("CNE_QUANT",MODEL_FIELD_OBRIGAT,.F.)
ElseIf SCR->CR_TIPO $ 'IC|IR'
	oModel:GetModel("GridDoc"):GetStruct():SetProperty("CNB_QUANT",MODEL_FIELD_OBRIGAT,.F.)
EndIf

oModel:SetPrimaryKey( {} ) //Obrigatorio setar a chave primaria (mesmo que vazia)

oModel:getModel('FieldSAK'):SetOnlyQuery(.T.)
oModel:getModel('FieldSCR'):SetDescription(STR0021)

//--------------------------------------
//		Validacao para nao permitir execucao de registros ja processados
//--------------------------------------
oModel:SetVldActivate( {|oModel| A094VlMod(oModel) } )

//--------------------------------------
//		Realiza carga dos grids antes da exibicao
//--------------------------------------
oModel:SetActivate( { |oModel| A094FilPrd( oModel ) } )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Definição do interface

@author leonardo.quintania

@since 27/08/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel := FWLoadModel("MATA094")
Local oStr1  := FWFormStruct(2,'SCR',{|cCampo| AllTrim(cCampo) $ "CR_NUM|CR_TOTAL|CR_EMISSAO|CR_DATALIB|CR_OBS"})
Local oStr2  := FWFormStruct(2,'DBL',{|cCampo| !AllTrim(cCampo) $ "DBL_GRUPO|DBL_ITEM"})
Local oStr3  := FWFormStruct(2,'SAK',{|cCampo| AllTrim(cCampo) $ "AK_NOME|AK_LIMMIN|AK_LIMMAX|AK_LIMITE|AK_TIPO"})
Local oStr4  := NIL
Local lAlcSolCtb := SuperGetMv("MV_APRSCEC",.F.,.F.)

If SCR->CR_TIPO $ 'IP|PC'
	oStr4:= FWFormStruct(2,'SC7',{|cCampo| AllTrim(cCampo) $ "C7_ITEM|C7_PRODUTO|C7_DESCRI|C7_UM|C7_SEGUM|C7_QUANT|C7_PRECO|C7_TOTAL|C7_QTSEGUM"})
	oStr4:RemoveField( 'C7_DESC' )
ElseIf SCR->CR_TIPO == 'SA'
	oStr4:= FWFormStruct(2,'SCP',{|cCampo| AllTrim(cCampo) $ "CP_ITEM|CP_PRODUTO|CP_DESCRI|CP_UM|CP_SEGUM|CP_QUANT|CP_QTSEGUM"})
ElseIf SCR->CR_TIPO == 'SC'
	oStr4:= FWFormStruct(2,'SC1',{|cCampo| AllTrim(cCampo) $ "C1_ITEM|C1_PRODUTO|C1_DESCRI|C1_UM|C1_SEGUM|C1_QUANT|C1_QTSEGUM"})
ElseIf SCR->CR_TIPO $ 'IC|IR'
	oStr4:= FWFormStruct(2,'CNB',{|cCampo| AllTrim(cCampo) $ "CNB_ITEM|CNB_PRODUT|CNB_DESCRI|CNB_QUANT|CNB_VLUNIT|CNB_VLTOT|CNB_CC|CNB_CONTA|CNB_ITEMCT|CNB_CLVL"})
ElseIf SCR->CR_TIPO $ 'IM'
	oStr4:= FWFormStruct(2,'CNE',{|cCampo| AllTrim(cCampo) $ "CNE_ITEM|CNE_PRODUT|CNE_QUANT|CNE_VLUNIT|CNE_VLTOT|CNE_CC|CNE_CONTA|CNE_ITEMCT|CNE_CLVL"})
EndIf

If !(SCR->CR_TIPO $ 'SC|SA|CT|RV|MD')
	//-- Campo fornecedor para tipos diferentes de SA e SC
	oStr1:AddField("CR_FORNECE"													,;	// [01]  C   Nome do Campo
					"10"																,;	// [02]  C   Ordem
					STR0016															,;	// [03]  C   Titulo do campo//"Descrição"
					STR0016															,;	// [04]  C   Descricao do campo//"Descrição"
					NIL																	,;	// [05]  A   Array com Help
					"C"																	,;	// [06]  C   Tipo do campo
					""																	,;	// [07]  C   Picture
					NIL																	,;	// [08]  B   Bloco de Picture Var
					NIL																	,;	// [09]  C   Consulta F3
					.F.																	,;	// [10]  L   Indica se o campo é alteravel
					NIL																	,;	// [11]  C   Pasta do campo
					NIL																	,;	// [12]  C   Agrupamento do campo
					NIL																	,;	// [13]  A   Lista de valores permitido do campo (Combo)
					NIL																	,;	// [14]  N   Tamanho maximo da maior opção do combo
					NIL																	,;	// [15]  C   Inicializador de Browse
					.T.																	,;	// [16]  L   Indica se o campo é virtual
					NIL																	,;	// [17]  C   Picture Variavel
					NIL																	)	// [18]  L   Indica pulo de linha após o campo
EndIf

oStr1:AddField("CR_DMOEDA"													,;	// [01]  C   Nome do Campo
					"12"																,;	// [02]  C   Ordem
					"Moeda"															,;	// [03]  C   Titulo do campo//"Descrição"
					"Moeda"															,;	// [04]  C   Descricao do campo//"Descrição"
					NIL																	,;	// [05]  A   Array com Help
					"C"																	,;	// [06]  C   Tipo do campo
					"@!"																	,;	// [07]  C   Picture
					NIL																	,;	// [08]  B   Bloco de Picture Var
					NIL																	,;	// [09]  C   Consulta F3
					.F.																	,;	// [10]  L   Indica se o campo é alteravel
					NIL																	,;	// [11]  C   Pasta do campo
					NIL																	,;	// [12]  C   Agrupamento do campo
					NIL																	,;	// [13]  A   Lista de valores permitido do campo (Combo)
					NIL																	,;	// [14]  N   Tamanho maximo da maior opção do combo
					NIL																	,;	// [15]  C   Inicializador de Browse
					.T.																	,;	// [16]  L   Indica se o campo é virtual
					NIL																	,;	// [17]  C   Picture Variavel
					NIL																	)	// [18]  L   Indica pulo de linha após o campo

If SCR->CR_TIPO == "NF"				
		oStr1:AddField(	"CR_TPBLOQ"														,;	// [01]  C   Nome do Campo
					"13"																,;	// [02]  C   Ordem
					STR0037																,;	// [03]  C   Titulo do campo//"Descrição"
					STR0037																,;	// [04]  C   Descricao do campo//"Descrição"
					NIL																	,;	// [05]  A   Array com Help
					"C"																	,;	// [06]  C   Tipo do campo
					""																	,;	// [07]  C   Picture
					NIL																	,;	// [08]  B   Bloco de Picture Var
					NIL																	,;	// [09]  C   Consulta F3
					.F.																	,;	// [10]  L   Indica se o campo é alteravel
					NIL																	,;	// [11]  C   Pasta do campo
					NIL																	,;	// [12]  C   Agrupamento do campo
					NIL																	,;	// [13]  A   Lista de valores permitido do campo (Combo)
					NIL																	,;	// [14]  N   Tamanho maximo da maior opção do combo
					NIL																	,;	// [15]  C   Inicializador de Browse
					.T.																	,;	// [16]  L   Indica se o campo é virtual
					NIL																	,;	// [17]  C   Picture Variavel
					NIL																	)	// [18]  L   Indica pulo de linha após o campo
EndIf

//-- Campo Saldo na Data
oStr3:AddField("AK_SLDDATE"														,;	// [01]  C   Nome do Campo
				"11"																,;	// [02]  C   Ordem
				STR0017															,;	// [03]  C   Titulo do campo
				STR0017															,;	// [04]  C   Descricao do campo
				NIL																	,;	// [05]  A   Array com Help
				"N"																	,;	// [06]  C   Tipo do campo
				PesqPict("SAK","AK_LIMITE")										,;	// [07]  C   Picture
				NIL																	,;	// [08]  B   Bloco de Picture Var
				NIL																	,;	// [09]  C   Consulta F3
				.T.																	,;	// [10]  L   Indica se o campo é alteravel
				NIL																	,;	// [11]  C   Pasta do campo
				NIL																	,;	// [12]  C   Agrupamento do campo
				NIL																	,;	// [13]  A   Lista de valores permitido do campo (Combo)
				NIL																	,;	// [14]  N   Tamanho maximo da maior opção do combo
				NIL																	,;	// [15]  C   Inicializador de Browse
				.F.																	,;	// [16]  L   Indica se o campo é virtual
				NIL																	,;	// [17]  C   Picture Variavel
				NIL																	)	// [18]  L   Indica pulo de linha após o campo

//-- Campo Saldo Após a Liberação
oStr3:AddField("AK_SLDCALC"														,;	// [01]  C   Nome do Campo
				"12"																,;	// [02]  C   Ordem
				STR0018															,;	// [03]  C   Titulo do campo
				STR0018															,;	// [04]  C   Descricao do campo
				NIL																	,;	// [05]  A   Array com Help
				"N"																	,;	// [06]  C   Tipo do campo
				PesqPict("SAK","AK_LIMITE")										,;	// [07]  C   Picture
				NIL																	,;	// [08]  B   Bloco de Picture Var
				NIL																	,;	// [09]  C   Consulta F3
				.T.																	,;	// [10]  L   Indica se o campo é alteravel
				NIL																	,;	// [11]  C   Pasta do campo
				NIL																	,;	// [12]  C   Agrupamento do campo
				NIL																	,;	// [13]  A   Lista de valores permitido do campo (Combo)
				NIL																	,;	// [14]  N   Tamanho maximo da maior opção do combo
				NIL																	,;	// [15]  C   Inicializador de Browse
				.F.																	,;	// [16]  L   Indica se o campo é virtual
				NIL																	,;	// [17]  C   Picture Variavel
				NIL																	)	// [18]  L   Indica pulo de linha após o campo	

oStr3:AddField("DHL_LIMMIN"														,;	// [01]  C   Nome do Campo
				"13"																,;	// [02]  C   Ordem
				RetTitle("DHL_LIMMIN")															,;	// [03]  C   Titulo do campo
				RetTitle("DHL_LIMMIN")															,;	// [04]  C   Descricao do campo
				NIL																	,;	// [05]  A   Array com Help
				TAMSX3("DHL_LIMMIN")[3]																	,;	// [06]  C   Tipo do campo
				PesqPict("DHL","DHL_LIMMAX")										,;	// [07]  C   Picture
				NIL																	,;	// [08]  B   Bloco de Picture Var
				NIL																	,;	// [09]  C   Consulta F3
				.T.																	,;	// [10]  L   Indica se o campo é alteravel
				NIL																	,;	// [11]  C   Pasta do campo
				NIL																	,;	// [12]  C   Agrupamento do campo
				NIL																	,;	// [13]  A   Lista de valores permitido do campo (Combo)
				NIL																	,;	// [14]  N   Tamanho maximo da maior opção do combo
				NIL																	,;	// [15]  C   Inicializador de Browse
				.T.																	,;	// [16]  L   Indica se o campo é virtual
				NIL																	,;	// [17]  C   Picture Variavel
				NIL																	)	// [18]  L   Indica pulo de linha após o campo

oStr3:AddField("DHL_LIMMAX"														,;	// [01]  C   Nome do Campo
				"14"																,;	// [02]  C   Ordem
				RetTitle("DHL_LIMMAX")															,;	// [03]  C   Titulo do campo
				RetTitle("DHL_LIMMAX")															,;	// [04]  C   Descricao do campo
				NIL																	,;	// [05]  A   Array com Help
				TAMSX3("DHL_LIMMAX")[3]																	,;	// [06]  C   Tipo do campo
				PesqPict("DHL","DHL_LIMMAX")										,;	// [07]  C   Picture
				NIL																	,;	// [08]  B   Bloco de Picture Var
				NIL																	,;	// [09]  C   Consulta F3
				.T.																	,;	// [10]  L   Indica se o campo é alteravel
				NIL																	,;	// [11]  C   Pasta do campo
				NIL																	,;	// [12]  C   Agrupamento do campo
				NIL																	,;	// [13]  A   Lista de valores permitido do campo (Combo)
				NIL																	,;	// [14]  N   Tamanho maximo da maior opção do combo
				NIL																	,;	// [15]  C   Inicializador de Browse
				.T.																	,;	// [16]  L   Indica se o campo é virtual
				NIL																	,;	// [17]  C   Picture Variavel
				NIL																	)	// [18]  L   Indica pulo de linha após o campo

oStr3:AddField("DHL_COD"														,;	// [01]  C   Nome do Campo
				"15"																,;	// [02]  C   Ordem
				RetTitle("DHL_COD")															,;	// [03]  C   Titulo do campo
				RetTitle("DHL_COD")															,;	// [04]  C   Descricao do campo
				NIL																	,;	// [05]  A   Array com Help
				TAMSX3("DHL_COD")[3]																	,;	// [06]  C   Tipo do campo
				PesqPict("DHL","DHL_COD")										,;	// [07]  C   Picture
				NIL																	,;	// [08]  B   Bloco de Picture Var
				NIL																	,;	// [09]  C   Consulta F3
				.T.																	,;	// [10]  L   Indica se o campo é alteravel
				NIL																	,;	// [11]  C   Pasta do campo
				NIL																	,;	// [12]  C   Agrupamento do campo
				NIL																	,;	// [13]  A   Lista de valores permitido do campo (Combo)
				NIL																	,;	// [14]  N   Tamanho maximo da maior opção do combo
				NIL																	,;	// [15]  C   Inicializador de Browse
				.T.																	,;	// [16]  L   Indica se o campo é virtual
				NIL																	,;	// [17]  C   Picture Variavel
				NIL																	)	// [18]  L   Indica pulo de linha após o campo

oStr3:AddField("DHL_DESCRI"														,;	// [01]  C   Nome do Campo
				"16"																,;	// [02]  C   Ordem
				RetTitle("DHL_DESCRI")															,;	// [03]  C   Titulo do campo
				RetTitle("DHL_DESCRI")															,;	// [04]  C   Descricao do campo
				NIL																	,;	// [05]  A   Array com Help
				TAMSX3("DHL_DESCRI")[3]																	,;	// [06]  C   Tipo do campo
				PesqPict("DHL","DHL_DESCRI")										,;	// [07]  C   Picture
				NIL																	,;	// [08]  B   Bloco de Picture Var
				NIL																	,;	// [09]  C   Consulta F3
				.T.																	,;	// [10]  L   Indica se o campo é alteravel
				NIL																	,;	// [11]  C   Pasta do campo
				NIL																	,;	// [12]  C   Agrupamento do campo
				NIL																	,;	// [13]  A   Lista de valores permitido do campo (Combo)
				NIL																	,;	// [14]  N   Tamanho maximo da maior opção do combo
				NIL																	,;	// [15]  C   Inicializador de Browse
				.T.																	,;	// [16]  L   Indica se o campo é virtual
				NIL																	,;	// [17]  C   Picture Variavel
				NIL																	)	// [18]  L   Indica pulo de linha após o campo

oView := FWFormView():New()

oView:SetModel(oModel)
oView:AddField('SCRField' , oStr1,'FieldSCR' )
oView:AddField('SAKField' , oStr3,'FieldSAK' )

If SCR->CR_TIPO $ 'IP|SA|IC|IR|IM' .Or. (SCR->CR_TIPO == 'SC' .And. lAlcSolCtb)
	oView:AddField('DBLField' , oStr2,'FieldDBL' )
	oView:AddGrid('GridDoc'   , oStr4,'GridDoc')  
ElseIf SCR->CR_TIPO $ 'PC'
	oView:AddGrid('GridDoc'   , oStr4,'GridDoc')	
EndIf

If SCR->CR_TIPO $ 'IP|SA|IC|IR|IM' .Or. (SCR->CR_TIPO == 'SC' .And. lAlcSolCtb)
	oView:CreateHorizontalBox( 'CimaSCR' , 30)
	oView:CreateHorizontalBox( 'MeioDBL' , 25)
	oView:CreateHorizontalBox( 'MeioSAK' , 20)
	oView:CreateHorizontalBox( 'BaixoDOC', 25)
ElseIf SCR->CR_TIPO $ 'PC'
	oView:CreateHorizontalBox( 'CimaSCR' , 30)
	oView:CreateHorizontalBox( 'MeioSAK' , 20)
	oView:CreateHorizontalBox( 'BaixoDOC', 50)
Else
	oView:CreateHorizontalBox( 'CimaSCR' , 50)
	oView:CreateHorizontalBox( 'MeioSAK' , 50)
EndIf

oView:SetOwnerView('SCRField','CimaSCR')
oView:EnableTitleView('SCRField' , STR0022 )//"Dados do Documento"  

oView:SetOwnerView('SAKField','MeioSAK')
oView:EnableTitleView('SAKField' , STR0023 ) //"Dados do Aprovador" 
oView:SetViewProperty('SAKField' , 'ONLYVIEW' )

If SCR->CR_TIPO $ 'IP|SA|IC|IR|IM' .Or. (SCR->CR_TIPO == 'SC' .And. lAlcSolCtb)
	oView:SetOwnerView('DBLField','MeioDBL')
	oView:EnableTitleView('DBLField' , STR0019 ) //"Dados das Entidades Contábeis"
	oView:SetViewProperty('DBLField' , 'ONLYVIEW' )
	oView:SetOwnerView('GridDoc','BaixoDOC')

	oView:EnableTitleView('GridDoc' , STR0020 ) //"Itens"
	oView:SetViewProperty('GridDoc'  , 'ONLYVIEW' )
ElseIf SCR->CR_TIPO $ 'PC'
	oView:SetOwnerView('GridDoc','BaixoDOC')
	oView:EnableTitleView('GridDoc' , STR0020 ) //"Itens" 
	oView:SetViewProperty('GridDoc'  , 'ONLYVIEW' )
EndIf

oView:SetCloseOnOK({||.T.}) 

If cOperID == OP_VIW
	oView:SetViewProperty("*", "ONLYVIEW")      
EndIf 


Return oView

//--------------------------------------------------------------------
/*/{Protheus.doc} A094FilPrd()
Realiza filtro para carregar os documentos com alcadas
@author Leonardo Quintania
@since 28/01/2013
@version 1.0
@return .T.
/*/
//--------------------------------------------------------------------
Static Function A094FilPrd(oModel)
Local oView 		:= FWViewActive()
Local oFieldSCR 	:= oModel:GetModel("FieldSCR")
Local oFieldSAK 	:= oModel:GetModel("FieldSAK")
Local oModelGrid 	:= oModel:GetModel("GridDoc")
Local cIdOption	:= cOperID
Local cAprovS		:= ""
Local cMed		:= ""
Local nLinha		:= 1
Local aSaldo		:= {}
Local cDocBkp		:= ""
Local lSeek     := .F.
Local cContra		:= ""
Local cRev			:= ""
Local cNum			:= ""
Local cPlan		:= ""
Local cItem		:= ""
Local cItemRa		:= ""
Local cForn		:= ""
Local lAlcSolCtb := SuperGetMv("MV_APRSCEC",.F.,.F.)
Local lQtd		:= .F.
Local lVlr		:= .F.
Local aTolerancia:={}
Local nTolVlr
Local nTolQtd
Local lTolerNeg := GetNewPar("MV_TOLENEG",.F.)
Local nTotalPed
Local nTotalDes
Local lDescTol:= SuperGetMv("MV_DESCTOL",.F.,.F.)

SAK->(dbSetOrder(1))
SAK->(MsSeek(xFilial("SAK")+SCR->CR_APROV))

oFieldSCR:LoadValue("CR_DATALIB"  , dDataBase   ) //Gatilha Data de liberação


If cIdOption == OP_TRA .Or. cIdOption == OP_SUP 
	cAprovS:= SAK->AK_APROSUP
	SAK->(dbSetOrder(1))
	SAK->(MsSeek(xFilial("SAK")+cAprovS))
	aSaldo:= MaSalAlc(cAprovS,MaAlcDtRef(cAprovS,oFieldSCR:GetValue("CR_DATALIB"))) //Calcula saldo na data
	oView:EnableTitleView('SAKField' , STR0024 ) //Dados do Superior
ElseIf cIdOption == OP_LIB .Or. cIdOption == OP_REJ .Or. cIdOption == OP_BLQ .Or. cIdOption == OP_VIW
	aSaldo:= MaSalAlc(SCR->CR_APROV,MaAlcDtRef(SCR->CR_APROV,oFieldSCR:GetValue("CR_DATALIB"))) //Calcula saldo na data
	oView:EnableTitleView('SAKField' , STR0023 ) //Dados do Aprovador
EndIf

oFieldSAK:LoadValue("AK_NOME"		, SAK->AK_NOME   )
oFieldSAK:LoadValue("AK_LIMMIN"		, SAK->AK_LIMMIN )
oFieldSAK:LoadValue("AK_LIMMAX"		, SAK->AK_LIMMAX )
oFieldSAK:LoadValue("AK_LIMITE"		, SAK->AK_LIMITE )
oFieldSAK:LoadValue("AK_TIPO"		, SAK->AK_TIPO   )
oFieldSAK:LoadValue("AK_SLDDATE"  	, aSaldo[1] ) //Calcula saldo na data com os dados do aprovador
oFieldSAK:LoadValue("AK_SLDCALC"  	, oFieldSAK:GetValue("AK_SLDDATE") - SCR->CR_TOTAL ) //Realiza calculo do saldo atual, subtraindo a quantidade do documento

If SCR->CR_TIPO $ 'IP|SA|IC|IR|IM' .Or. (SCR->CR_TIPO == 'SC' .And. lAlcSolCtb)
	//--------------------------------------
	//		Configura modelo 
	//--------------------------------------
	oModelGrid:SetNoInsertLine( .F. )
	oModelGrid:SetNoDeleteLine( .F. )
	
	//--------------------------------------
	//		Procura na tabela de Itens(DBM)
	//--------------------------------------
	BeginSQL Alias "DBMTMP"
		SELECT DBM.DBM_NUM, DBM.DBM_ITEM,DBM.DBM_ITEMRA
	   	FROM %Table:DBM% DBM
	   WHERE DBM.DBM_FILIAL=%xFilial:DBM% AND	DBM.DBM_NUM = %Exp:SCR->CR_NUM% AND ;
	   DBM.DBM_ITGRP = %Exp:SCR->CR_ITGRP% AND ;
	   DBM.DBM_GRUPO = %Exp:SCR->CR_GRUPO% AND ;
	   DBM.DBM_USER = %Exp:SCR->CR_USER% AND ;
	   DBM.DBM_USAPRO = %Exp:SCR->CR_APROV% AND ;
	   DBM.%NotDel%
	EndSQL
ElseIf SCR->CR_TIPO $ 'PC'
	//--------------------------------------
	//		Configura modelo 
	//--------------------------------------
	oModelGrid:SetNoInsertLine( .F. )
	oModelGrid:SetNoDeleteLine( .F. )
	
	//--------------------------------------
	//		Procura na tabela de Itens(DBM)
	//--------------------------------------
	BeginSQL Alias "SC7TMP"
		SELECT SC7.C7_NUM,SC7.C7_ITEM
	   	FROM %Table:SC7% SC7
	   WHERE SC7.C7_FILIAL=%xFilial:SC7% AND	SC7.C7_NUM = %Exp:SCR->CR_NUM% AND ;
	   SC7.%NotDel%
	EndSQL
EndIf

If SCR->CR_TIPO $ 'PC' 
	If SC7->(dbSeek(xFilial("SC7")+ AllTrim(SCR->CR_NUM) ) )
		oFieldSCR:LoadValue("CR_FORNECE"  ,POSICIONE("SA2",1,xFilial("SA2")+SC7->C7_FORNECE+SC7->C7_LOJA ,"A2_NOME"))
		oFieldSCR:LoadValue("CR_TOTAL"  ,xMoeda(SCR->CR_TOTAL,SCR->CR_MOEDA,aSaldo[2],SCR->CR_EMISSAO,TamSX3('CR_TOTAL')[2],SCR->CR_TXMOEDA))
	EndIf
	While !SC7TMP->(EOF())
		cNum	:= AllTrim(SC7TMP->C7_NUM)  
		cItem	:= AllTrim(SC7TMP->C7_ITEM)
		
		If SC7->(dbSeek(xFilial("SC7")+ cNum + cItem ) )
			If nLinha # 1
				oModelGrid:AddLine()
			EndIf
			oModelGrid:GoLine( nLinha )
			oModelGrid:LoadValue("C7_ITEM"		, SC7->C7_ITEM    )
			oModelGrid:LoadValue("C7_PRODUTO" 	, SC7->C7_PRODUTO )
			oModelGrid:LoadValue("C7_DESCRI"	, SC7->C7_DESCRI  )
			oModelGrid:LoadValue("C7_UM"		, SC7->C7_UM      )
			oModelGrid:LoadValue("C7_SEGUM"		, SC7->C7_SEGUM   )
			oModelGrid:LoadValue("C7_PRECO"		, SC7->C7_PRECO   )			
			oFieldSCR:LoadValue("CR_FORNECE"  ,POSICIONE("SA2",1,xFilial("SA2")+SC7->C7_FORNECE+SC7->C7_LOJA ,"A2_NOME"))
			oModelGrid:LoadValue("C7_QUANT"		, SC7->C7_QUANT	)
			oModelGrid:LoadValue("C7_TOTAL"		, SC7->C7_TOTAL	)
			oModelGrid:LoadValue("C7_QTSEGUM"	, SC7->C7_QTSEGUM	)
			cDocBkp:= cNum+cItem
			nLinha++
		EndIf
		SC7TMP->(dbSkip())
	EndDo
ElseIf SCR->CR_TIPO $ "NF"

	BeginSQL Alias "SC7TRB"
		SELECT SUM(C7_TOTAL) AS TOTAL, SUM(C7_VLDESC) AS DESCONTO
	   	FROM %Table:SC7% SC7
	   WHERE SC7.C7_FILIAL=%xFilial:SC7% AND	SC7.C7_NUM = %Exp:SCR->CR_NUM% AND ;
	   SC7.%NotDel%
	EndSQL
	
	nTotalPed := SC7TRB->TOTAL
	nTotalDes := SC7TRB->DESCONTO
	
	If Select("SC7TRB") > 0 
		dbSelectArea("SC7TRB") 
		dbCloseArea() 
    EndIf 

	aTolerancia := MaAvalToler(SD1->D1_FORNECE,SD1->D1_LOJA,SD1->D1_COD)
	nTolVlr	:= aTolerancia[2]/100	//Percentual maximo para tolerancia de valor
	nTolQtd	:= aTolerancia[3]/100	//Percentual maximo para tolerancia de quantidade
	If SF1->(dbSeek(xFilial("SF1")+ AllTrim(SCR->CR_NUM) ) )
		oFieldSCR:LoadValue("CR_FORNECE"  ,POSICIONE("SA2",1,xFilial("SA2")+SF1->F1_FORNECE+SF1->F1_LOJA ,"A2_NOME"))
		If SCR->CR_TOTAL > 0
			oFieldSCR:LoadValue("CR_TOTAL"  ,xMoeda(SCR->CR_TOTAL,SCR->CR_MOEDA,aSaldo[2],SCR->CR_EMISSAO,TamSX3('CR_TOTAL')[2],SCR->CR_TXMOEDA))
		Else
			oFieldSCR:LoadValue("CR_TOTAL"  ,xMoeda(SF1->F1_VALBRUT,SCR->CR_MOEDA,aSaldo[2],SCR->CR_EMISSAO,TamSX3('CR_TOTAL')[2],SCR->CR_TXMOEDA))
		EndIf
		
		If SD1->(dbSeek(xFilial("SD1")+ AllTrim(SCR->CR_NUM) ) )
		If !Empty(SD1->D1_PEDIDO)
			SC7->(dbSeek(xFilial("SC7")+ AllTrim(SD1->D1_PEDIDO)))
			lQtd	:= (SD1->D1_QUANT > (SC7->C7_QUANT+(SC7->C7_QUANT*nTolQtd))) .Or. (lTolerNeg .And. (SD1->D1_QUANT < (SC7->C7_QUANT-(SC7->C7_QUANT*nTolQtd))))
			lVlr	:= (SD1->D1_VUNIT > xMoeda(SC7->C7_PRECO+(SC7->C7_PRECO*nTolVlr),SC7->C7_MOEDA,1,SD1->D1_EMISSAO,TamSX3("D1_VUNIT")[2],SC7->C7_TXMOEDA)) .Or. (lTolerNeg .And. (SD1->D1_VUNIT < xMoeda(SC7->C7_PRECO+(SC7->C7_PRECO*nTolVlr),SC7->C7_MOEDA,1,SD1->D1_EMISSAO,TamSX3("D1_VUNIT")[2],SC7->C7_TXMOEDA))) 
						
				If	lQtd .And. lVlr
						oFieldSCR:LoadValue("CR_TPBLOQ"  ,OemToAnsi(STR0038))
					ElseIf lQtd
						oFieldSCR:LoadValue("CR_TPBLOQ"  ,OemToAnsi(STR0039))
					ElseIf lVlr .Or. (lDescTol .And. SF1->F1_VALBRUT > (nTotalPed-nTotalDes))
						oFieldSCR:LoadValue("CR_TPBLOQ"  ,OemToAnsi(STR0040))
					Else
						oFieldSCR:LoadValue("CR_TPBLOQ"  ,OemToAnsi(STR0041))
				EndIf       
		Else
			oFieldSCR:LoadValue("CR_TPBLOQ"  ,OemToAnsi(STR0042))
		EndIf
		EndIf
	EndIf
EndIf

If SCR->CR_TIPO $ 'CP' //Contrato de Parceria
	If SC3->(dbSeek(xFilial("SC3")+ AllTrim(SCR->CR_NUM) ) )
		oFieldSCR:LoadValue("CR_FORNECE"  ,POSICIONE("SA2",1,xFilial("SA2")+SC3->C3_FORNECE+SC3->C3_LOJA ,"A2_NOME"))
	EndIf
EndIf

If SCR->CR_TIPO $ 'AE' //Autorzação de Entrega
	If SC7->(dbSeek(xFilial("SC7")+ AllTrim(SCR->CR_NUM) ) )
		oFieldSCR:LoadValue("CR_FORNECE"  ,POSICIONE("SA2",1,xFilial("SA2")+SC7->C7_FORNECE+SC7->C7_LOJA ,"A2_NOME"))
	EndIf
EndIf

If SCR->CR_TIPO == 'IP'
		
	While !DBMTMP->(EOF())
		cNum	:= AllTrim(DBMTMP-> DBM_NUM)  
		cItem	:= AllTrim(DBMTMP-> DBM_ITEM)
		cItemRa:= AllTrim(DBMTMP-> DBM_ITEMRA)
		
		If SC7->(dbSeek(xFilial("SC7")+ cNum + cItem ) )
			If cDocBkp <> cNum + cItem
				If nLinha # 1
					oModelGrid:AddLine()
				EndIf
				oModelGrid:GoLine( nLinha )
				oModelGrid:LoadValue("C7_ITEM"		, SC7->C7_ITEM    )
				oModelGrid:LoadValue("C7_PRODUTO" 	, SC7->C7_PRODUTO )
				oModelGrid:LoadValue("C7_DESCRI"	, SC7->C7_DESCRI  )
				oModelGrid:LoadValue("C7_UM"		, SC7->C7_UM      )
				oModelGrid:LoadValue("C7_SEGUM"		, SC7->C7_SEGUM   )
				oModelGrid:LoadValue("C7_PRECO"		, SC7->C7_PRECO   )			
				oFieldSCR:LoadValue("CR_FORNECE"  ,POSICIONE("SA2",1,xFilial("SA2")+SC7->C7_FORNECE+SC7->C7_LOJA ,"A2_NOME"))
				
				SCH->(dbSetOrder(2))
				If SCH->(dbSeek(xFilial("SCH")+ cNum + cItem + cItemRa ) )
					oModelGrid:LoadValue("C7_QUANT"		, SC7->C7_QUANT	* (SCH->CH_PERC/100) )
					oModelGrid:LoadValue("C7_TOTAL"		, SC7->C7_TOTAL	* (SCH->CH_PERC/100) )
					oModelGrid:LoadValue("C7_QTSEGUM"	, SC7->C7_QTSEGUM	* (SCH->CH_PERC/100) )
					cDocBkp:= cNum+cItem
				Else
					oModelGrid:LoadValue("C7_QUANT"		, SC7->C7_QUANT	)
					oModelGrid:LoadValue("C7_TOTAL"		, SC7->C7_TOTAL	)
					oModelGrid:LoadValue("C7_QTSEGUM"	, SC7->C7_QTSEGUM	)
					cDocBkp:= cNum+cItem
				EndIf
				nLinha++
			Else 
				SCH->(dbSetOrder(2))
				If SCH->(dbSeek(xFilial("SCH")+ cNum + cItem + cItemRa ) )
					oModelGrid:LoadValue("C7_QUANT"		, oModelGrid:GetValue("C7_QUANT") 	 + ( SC7->C7_QUANT	*(SCH->CH_PERC/100) ) )
					oModelGrid:LoadValue("C7_TOTAL"		, oModelGrid:GetValue("C7_TOTAL") 	 + ( SC7->C7_TOTAL	*(SCH->CH_PERC/100) ) )
					oModelGrid:LoadValue("C7_QTSEGUM"	, oModelGrid:GetValue("C7_QTSEGUM") + ( SC7->C7_QTSEGUM	*(SCH->CH_PERC/100) ) )
					cDocBkp:= cNum+cItem
				EndIf
			EndIf
		EndIf
		DBMTMP->(dbSkip())
	EndDo

ElseIf SCR->CR_TIPO == 'SA'

	While !DBMTMP->(EOF())
		cNum	:= AllTrim(DBMTMP-> DBM_NUM)  
		cItem	:= AllTrim(DBMTMP-> DBM_ITEM)
		cItemRa:= AllTrim(DBMTMP-> DBM_ITEMRA)
		
		If SCP->(dbSeek(xFilial("SCP")+ cNum + cItem ) )
			If cDocBkp <> cNum + cItem
				If nLinha # 1
					oModelGrid:AddLine()
				EndIf
				oModelGrid:GoLine( nLinha )
				oModelGrid:LoadValue("CP_ITEM"		, SCP->CP_ITEM    )
				oModelGrid:LoadValue("CP_PRODUTO" 	, SCP->CP_PRODUTO )
				oModelGrid:LoadValue("CP_DESCRI"	, SCP->CP_DESCRI  )
				oModelGrid:LoadValue("CP_UM"		, SCP->CP_UM      )
			
				SGS->(dbSetOrder(1))
				If SGS->(dbSeek(xFilial("SGS")+ cNum + cItem + cItemRa ) )
					oModelGrid:LoadValue("CP_QUANT"		, SCP->CP_QUANT	* (SGS->GS_PERC/100) )
					oModelGrid:LoadValue("CP_QTSEGUM"	, SCP->CP_QTSEGUM	* (SGS->GS_PERC/100) )
					cDocBkp:= cNum+cItem
				Else
					oModelGrid:LoadValue("CP_QUANT"		, SCP->CP_QUANT	)
					oModelGrid:LoadValue("CP_QTSEGUM"	, SCP->CP_QTSEGUM	)
					cDocBkp:= cNum+cItem
				EndIf
				nLinha++
			Else 
				SGS->(dbSetOrder(1))
				If SGS->(dbSeek(xFilial("SGS")+ cNum + cItem + cItemRa ) )
					oModelGrid:LoadValue("CP_QUANT"		, oModelGrid:GetValue("CP_QUANT") 	 + ( SCP->CP_QUANT	*(SGS->GS_PERC/100) ) )
					oModelGrid:LoadValue("CP_QTSEGUM"	, oModelGrid:GetValue("CP_QTSEGUM") + ( SCP->CP_QTSEGUM	*(SGS->GS_PERC/100) ) )
					cDocBkp:= cNum+cItem
				EndIf
			EndIf
		EndIf
		DBMTMP->(dbSkip())
	EndDo

ElseIf SCR->CR_TIPO == 'SC' .And. lAlcSolCtb

	While !DBMTMP->(EOF())
		cNum	:= AllTrim(DBMTMP-> DBM_NUM)  
		cItem	:= AllTrim(DBMTMP-> DBM_ITEM)
		cItemRa:= AllTrim(DBMTMP-> DBM_ITEMRA)
		
		If SC1->(dbSeek(xFilial("SC1")+ cNum + cItem ) )
			If cDocBkp <> cNum + cItem
				If nLinha # 1
					oModelGrid:AddLine()
				EndIf
				oModelGrid:GoLine( nLinha )
				oModelGrid:LoadValue("C1_ITEM"		, SC1->C1_ITEM    )
				oModelGrid:LoadValue("C1_PRODUTO" 	, SC1->C1_PRODUTO )
				oModelGrid:LoadValue("C1_DESCRI"	, SC1->C1_DESCRI  )
				oModelGrid:LoadValue("C1_UM"		, SC1->C1_UM      )
			
				SCX->(dbSetOrder(1))
				If SCX->(dbSeek(xFilial("SCX")+ cNum + cItem + cItemRa ) )
					oModelGrid:LoadValue("C1_QUANT"		, SC1->C1_QUANT	* (SCX->CX_PERC/100) )
					oModelGrid:LoadValue("C1_QTSEGUM"	, SC1->C1_QTSEGUM	* (SCX->CX_PERC/100) )
					cDocBkp:= cNum+cItem
				Else
					oModelGrid:LoadValue("C1_QUANT"		, SC1->C1_QUANT	)
					oModelGrid:LoadValue("C1_QTSEGUM"	, SC1->C1_QTSEGUM	)
					cDocBkp:= cNum+cItem
				EndIf
				nLinha++
			Else 
				SCX->(dbSetOrder(1))
				If SCX->(dbSeek(xFilial("SCX")+ cNum + cItem + cItemRa ) )
					oModelGrid:LoadValue("C1_QUANT"		, oModelGrid:GetValue("C1_QUANT") 	 + ( SC1->C1_QUANT	*(SCX->CX_PERC/100) ) )
					oModelGrid:LoadValue("C1_QTSEGUM"	, oModelGrid:GetValue("C1_QTSEGUM") + ( SC1->C1_QTSEGUM	*(SCX->CX_PERC/100) ) )
					cDocBkp:= cNum+cItem
				EndIf
			EndIf
		EndIf
		DBMTMP->(dbSkip())
	EndDo

ElseIf SCR->CR_TIPO $ 'IC|IR'
	While !DBMTMP->(EOF())
		cItem	:= AllTrim(DBMTMP->DBM_ITEM)
		cItemRa:= DBMTMP->DBM_ITEMRA

		If SCR->CR_TIPO = 'IC'
			cNum	:= Left(AllTrim(DBMTMP->DBM_NUM),TAMSX3('CNB_CONTRA')[1])
			cRev	:= PadR(" ",TAMSX3('CNB_REVISA')[1])
			cPlan	:= SubStr(DBMTMP->DBM_NUM,TAMSX3('CNB_CONTRA')[1]+TAMSX3('CNB_REVISA')[1]+1,TAMSX3('CNB_NUMERO')[1])
			cItem	:= AllTrim(DBMTMP->DBM_ITEM)
			CNB->(dbSetOrder(3))
			lSeek	:= CNB->(dbSeek(xFilial("CNB")+cNum+cPlan+cItem))
			lComp	:= cDocBkp <> cNum+cPlan+cItem
		ElseIf SCR->CR_TIPO = 'IR'
			cNum	:= Left(AllTrim(DBMTMP-> DBM_NUM),Len(CNB->CNB_CONTRA)+Len(CNB->CNB_REVISA))
			cRev	:= ""
			cPlan	:= SubStr(DBMTMP->DBM_NUM,Len(CNB->CNB_CONTRA)+Len(CNB->CNB_REVISA)+1,Len(CNB->CNB_NUMERO))
			cItem	:= AllTrim(DBMTMP->DBM_ITEM)
		CNB->(dbSetOrder(1))
			lSeek := CNB->(dbSeek(xFilial("CNB")+cNum+cPlan+cItem))
			lComp	:= cDocBkp <> cNum+cPlan+cItem
EndIf
		If lSeek
			If lComp
				If nLinha # 1
					oModelGrid:AddLine()
				Else
					CNA->(dbSeek(xFilial("CNA")+CNB->(CNB_CONTRA+CNB_REVISA+CNB_NUMERO)))
					If !Empty(CNA->CNA_FORNEC)
						oFieldSCR:LoadValue("CR_FORNECE"  ,POSICIONE("SA2",1,xFilial("SA2")+CNA->(CNA_FORNEC+CNA_LJFORN),"A2_NOME"))
					Else
						oFieldSCR:LoadValue("CR_FORNECE"  ,POSICIONE("SA2",1,xFilial("SA2")+CNA->(CNA_CLIENT+CNA_LOJACL),"A2_NOME"))
					EndIf
				EndIf
				oModelGrid:GoLine( nLinha )
				oModelGrid:LoadValue("CNB_ITEM"		, CNB->CNB_ITEM   )
				oModelGrid:LoadValue("CNB_PRODUT"  , CNB->CNB_PRODUT )
				oModelGrid:LoadValue("CNB_DESCRI"	, CNB->CNB_DESCRI )
				oModelGrid:LoadValue("CNB_VLUNIT"	, CNB->CNB_VLUNIT )

				CNZ->(dbSetOrder(1)) //- CNZ_FILIAL+CNZ_CONTRA+CNZ_REVISA+CNZ_CODPLA+CNZ_ITCONT+CNZ_ITEM
				If CNZ->(dbSeek(xFilial("CNB")+cNum+cRev+cPlan+cItem+cItemRa))
					oModelGrid:LoadValue("CNB_QUANT"	, CNB->CNB_QUANT	* (CNZ->CNZ_PERC/100))
					oModelGrid:LoadValue("CNB_VLTOT"	, CNB->CNB_VLTOT	* (CNZ->CNZ_PERC/100))
					//- Insere na grid valores do rateio do item CNB_CC|CNB_CONTA|CNB_ITEMCT|CNB_CLVL
					oModelGrid:LoadValue("CNB_CC"		, CNZ->CNZ_CC)
					oModelGrid:LoadValue("CNB_CONTA"	, CNZ->CNZ_CONTA)
					oModelGrid:LoadValue("CNB_ITEMCT"	, CNZ->CNZ_ITEMCT)
					oModelGrid:LoadValue("CNB_CLVL"		, CNZ->CNZ_CLVL)
				Else
					oModelGrid:LoadValue("CNB_QUANT"	, CNB->CNB_QUANT	)
					oModelGrid:LoadValue("CNB_VLTOT"	, CNB->CNB_VLTOT	)
				EndIf
				nLinha++
			Else
				CNZ->(dbSetOrder(1))
				If CNZ->(dbSeek(xFilial("CNZ")+cNum+cRev+cPlan+cItem+cItemRa))
					oModelGrid:LoadValue("CNB_QUANT"		, oModelGrid:GetValue("CNB_QUANT") 	 + ( CNB->CNB_QUANT	*(CNZ->CNZ_PERC/100) ) )
					oModelGrid:LoadValue("CNB_VLTOT"		, oModelGrid:GetValue("CNB_VLTOT") 	 + ( CNB->CNB_VLTOT	*(CNZ->CNZ_PERC/100) ) )
				EndIf
			EndIf
					cDocBkp:= cNum+cPlan+cItem
				EndIf
		DBMTMP->(dbSkip())
	EndDo

ElseIf SCR->CR_TIPO $ 'IM'
	While !DBMTMP->(EOF())
		cItem	:= AllTrim(DBMTMP->DBM_ITEM)
		cItemRa:= AllTrim(DBMTMP->DBM_ITEMRA)
		cNum 	:= Left(AllTrim(DBMTMP->DBM_NUM),TAMSX3('CND_NUMMED')[1])
		cPlan	:= SubStr(DBMTMP->DBM_NUM,TAMSX3('CND_NUMMED')[1]+1,TAMSX3('CXN_NUMPLA')[1])
		cItem	:= AllTrim(DBMTMP->DBM_ITEM)

		//- CND_FILIAL+CND_NUMMED
		CND->(dbSetOrder(4))
		CND->(MsSeek(xFilial("CND")+cNum))

		cContra = CND->(CND_CONTRA)
		cRev	 = CnGetRevVg(cContra)

		//-CNE_FILIAL+CNE_CONTRA+CNE_REVISA+CNE_NUMERO+CNE_NUMMED+CNE_ITEM
		CNE->(dbSetOrder(1))
		lSeek := CNE->(MsSeek(xFilial("CND")+cContra+cRev+cPlan+cNum+cItem))
		lComp	:= cDocBkp <> cNum+cPlan+cItem+cItemRa

		If lSeek
			If lComp
				If nLinha # 1
					oModelGrid:AddLine()
				Else
					CXN->(dbSeek(xFilial("CXN")+CNE->(CNE_CONTRA+CNE_REVISA+CNE_NUMMED+CNE_NUMERO)))
					If !Empty(CXN->CXN_FORNEC)
						oFieldSCR:LoadValue("CR_FORNECE"  ,POSICIONE("SA2",1,xFilial("SA2")+CXN->(CXN_FORNEC+CXN_LJFORN),"A2_NOME"))
					Else
						oFieldSCR:LoadValue("CR_FORNECE"  ,POSICIONE("SA2",1,xFilial("SA2")+CNA->(CXN_CLIENT+CXN_LJCLI),"A2_NOME"))
					EndIf
				EndIf
				oModelGrid:GoLine( nLinha )

				oModelGrid:LoadValue("CNE_ITEM"		, CNE->CNE_ITEM   )
				oModelGrid:LoadValue("CNE_PRODUT"  , CNE->CNE_PRODUT )
				oModelGrid:LoadValue("CNE_VLUNIT"	, CNE->CNE_VLUNIT )

				CNZ->(dbSetOrder(2))
				If CNZ->(dbSeek(xFilial("CNZ")+CNE->(CNE_CONTRA+CNE_REVISA+CNE_NUMMED)+cItem+cItemRa))
					oModelGrid:LoadValue("CNE_QUANT", CNE->CNE_QUANT	* (CNZ->CNZ_PERC/100))
					oModelGrid:LoadValue("CNE_VLTOT", CNE->CNE_VLTOT	* (CNZ->CNZ_PERC/100))
					//- Insere na grid valores do rateio do item CNE_CC|CNE_CONTA|CNE_ITEMCT|CNE_CLVL
					oModelGrid:LoadValue("CNE_CC"		, CNZ->CNZ_CC)
					oModelGrid:LoadValue("CNE_CONTA"	, CNZ->CNZ_CONTA)
					oModelGrid:LoadValue("CNE_ITEMCT"	, CNZ->CNZ_ITEMCT)
					oModelGrid:LoadValue("CNE_CLVL"		, CNZ->CNZ_CLVL)

				Else
					CNZ->(dbSetOrder(1))
					If CNZ->(dbSeek(xFilial("CNZ")+CNE->(CNE_CONTRA+CNE_REVISA+CNE_NUMERO)+cItem+cItemRa))
						oModelGrid:LoadValue("CNE_QUANT", CNE->CNE_QUANT	* (CNZ->CNZ_PERC/100))
						oModelGrid:LoadValue("CNE_VLTOT", CNE->CNE_VLTOT	* (CNZ->CNZ_PERC/100))
					Else
						oModelGrid:LoadValue("CNE_QUANT", CNE->CNE_QUANT	)
						oModelGrid:LoadValue("CNE_VLTOT", CNE->CNE_VLTOT	)
					EndIf
				EndIf
				nLinha++
			Else
				CNZ->(dbSetOrder(2))
				If CNZ->(dbSeek(xFilial("CNZ")+CNE->(CNE_CONTRA+CNE_REVISA+CNE_NUMMED)+cItem+cItemRa))
					oModelGrid:LoadValue("CNE_QUANT", oModelGrid:GetValue("CNE_QUANT") + (CNE->CNE_QUANT * (CNZ->CNZ_PERC/100) ) )
					oModelGrid:LoadValue("CNE_VLTOT", oModelGrid:GetValue("CNE_VLTOT") + (CNE->CNE_VLTOT * (CNZ->CNZ_PERC/100) ) )
				Else
					CNZ->(dbSetOrder(1))
					If CNZ->(dbSeek(xFilial("CNZ")+CNE->(CNE_CONTRA+CNE_REVISA+CNE_NUMERO)+cItem+cItemRa))
						oModelGrid:LoadValue("CNE_QUANT", oModelGrid:GetValue("CNE_QUANT") + (CNE->CNE_QUANT * (CNZ->CNZ_PERC/100) ) )
						oModelGrid:LoadValue("CNE_VLTOT", oModelGrid:GetValue("CNE_VLTOT") + (CNE->CNE_VLTOT * (CNZ->CNZ_PERC/100) ) )
					EndIf
				EndIf
			EndIf
			cDocBkp:= cNum+cItem+cItemRa
		EndIf
		DBMTMP->(dbSkip())
	EndDo
EndIf

If SCR->CR_TIPO $ 'IP|SA|IC|IR|IM' .Or. (SCR->CR_TIPO == 'SC' .And. lAlcSolCtb)

	DBMTMP->(dbCloseArea())

	//--------------------------------------
	//		Configura permissao dos modelos
	//--------------------------------------
	oModelGrid:GoLine( 1 )
	oModelGrid:SetNoInsertLine( .T. )
	oModelGrid:SetNoDeleteLine( .T. )
ElseIf SCR->CR_TIPO $ 'PC'
	SC7TMP->(dbCloseArea())
	//--------------------------------------
	//		Configura permissao dos modelos
	//--------------------------------------
	oModelGrid:GoLine( 1 )
	oModelGrid:SetNoInsertLine( .T. )
	oModelGrid:SetNoDeleteLine( .T. )
EndIf

If SCR->CR_TIPO $ 'RV'
	//-- Atalho para config. dos parametros
	//-- mv_par01 - Mostra Lancamentos: S/N
	//-- mv_par02 - Aglut Lancamentos:  S/N
	//-- mv_par03 - Lancamentos Online: S/N
	SetKey(VK_F12,{|| Pergunte("CNT100",.T.)}) 
	Pergunte("CNT100",.F.)  
EndIf

SAL->(dbSetOrder(3))
SAL->(MsSeek(xFilial("SAL")+SCR->(CR_GRUPO+CR_APROV)))

Return .T.

//--------------------------------------------------------------------
/*/{Protheus.doc} A094Commit()
Realiza gravacao manual dos campos de filtros e realiza processamento de calculos
@author Leonardo Quintania
@since 30/08/2013
@version 1.0
@return NIL
/*/
//--------------------------------------------------------------------
Static Function A094Commit(oModel)
Local oView 		:= FWViewActive()
Local cIdOption	:= cOperID
Local cChave	:= ""
Local cNumDoc	:= ""
Local aArea		:= SAK->(GetArea())
Local aAreaCND	:= {}
Local aCabCN120	:= {}
Local aItCN120	:= {}
Local aAglutFlg	:= {}

Local lAprovou	:= .F.
Local lRet		:= .T.
Local lFluig		:= !Empty(AllTrim(GetNewPar("MV_ECMURL",""))) .And. FWWFFluig()
Local lAglFlg		:= SuperGetMV("MV_CNAGFLG",.F.,.F.)	//- Aglutinação de aprovações no Fluig

Local nTamX3		:= 0
Local nI			:= 0

Private aFluigIR		:= {}
Private lMsErroAuto 	:= .F.

BEGIN TRANSACTION
	If FWFormCommit(oModel)

		Do Case
			Case SCR->CR_TIPO == "NF"
				cChave := xFilial("SF1")+Substr(SCR->CR_NUM,1,Len(SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
				dbSelectArea("SF1")
				dbSetOrder(1)
				MsSeek(cChave)

			Case SCR->CR_TIPO == "PC" .Or. SCR->CR_TIPO == "AE"
				cChave := xFilial("SC7")+Substr(SCR->CR_NUM,1,len(SC7->C7_NUM))
				dbSelectArea("SC7")
				dbSetOrder(1)
				MsSeek(cChave)

			Case SCR->CR_TIPO == "CP"
				cChave := xFilial("SC3")+Substr(SCR->CR_NUM,1,len(SC3->C3_NUM))
				dbSelectArea("SC3")
				dbSetOrder(1)
				MsSeek(cChave)
				cGrupo := SC3->C3_APROV

			Case SCR->CR_TIPO == "ST"
				cChave := xFilial("NNS")+Substr(SCR->CR_NUM,1,Len(NNS->NNS_COD))
				dbSelectArea("NNS")
				dbSetOrder(1)
				MsSeek(cChave)

			CASE SCR->CR_TIPO $ "RV|IR|CT|IC"
				cNumDoc := Substr(SCR->CR_NUM,1,TAMSX3('CN9_NUMERO')[1] + TAMSX3('CN9_REVISA')[1])
				cChave 	:= xFilial("CN9")+cNumDoc
				dbSelectArea("CN9")
				dbSetOrder(1)
				MsSeek(cChave)
				cGrupo := CN9->CN9_APROV

			Case SCR->CR_TIPO $ "MD|IM"
				cNumDoc	:= Substr(SCR->CR_NUM,1,TAMSX3('CND_NUMMED')[1])
				cChave := xFilial("CND")+cNumDoc
				dbSelectArea("CND")
				dbSetOrder(4)
				MsSeek(cChave)
				cGrupo := CND->CND_APROV

			Otherwise
				If !Empty(aMTAlcDoc := MTGetAlcPE(SCR->CR_TIPO))
					dbSelectArea(aMTAlcDoc[2])
					dbSetOrder(aMTAlcDoc[3])
					MsSeek(xFilial(aMTAlcDoc[2])+Substr(SCR->CR_NUM,1,Len(&(aMTAlcDoc[4]))))
				EndIf
		EndCase
				
		If cIdOption == OP_LIB //Liberação
			If SCR->CR_TIPO $ "CT|IC|RV|IR|MD|IM"
				lAprovou := GCTAlcEnt(oModelCT,MODEL_OPERATION_UPDATE,4,SCR->CR_TIPO,SCR->CR_NUM,,)

				If lAprovou .AND. SCR->CR_TIPO $ "MD|IM" .AND. MtGLastDBM(SCR->CR_TIPO,SCR->CR_NUM) .AND. SuperGetMV("MV_CNMDEAT",.F.,.F.)
					CN121Encerr(.T.)
				EndIf
			Else
				A097ProcLib(SCR->(Recno()),2,,,,,dDataBase,oModelCT)
			EndIf
		ElseIf cIdOption == OP_REJ //Rejeição
			If SCR->CR_TIPO $ "CT|IC|RV|IR|MD|IM"
				lRet := CnRejDoc(SCR->CR_TIPO)
			Else
				MaAlcDoc({SCR->CR_NUM,SCR->CR_TIPO,,SCR->CR_APROV,,SCR->CR_GRUPO,,,,dDataBase,FwFldGet("CR_OBS")}, dDataBase ,7,,,,,,,cChave)
			EndIf
		ElseIf cIdOption == OP_BLQ //Bloqueio
			A097ProcLib(SCR->(Recno()),6,,,,FwFldGet("CR_OBS"))
		Else
			SAK->(dbSetOrder(1))
			SAK->(MsSeek(xFilial("SAK")+SCR->CR_APROV))
			cAprovS:= SAK->AK_APROSUP

			If cIdOption == OP_SUP  //Superior
				A097ProcSup(SCR->(Recno()),2,SCR->CR_TOTAL,cAprovS,SCR->CR_GRUPO,SCR->CR_OBS,SCR->CR_APROV,SCR->CR_DATALIB)

				If SCR->CR_TIPO == "MD"
					CN121Encerr()
				EndIf
			Else //Transferencia Superior
				A097ProcTf(SCR->(Recno()),2,cAprovS,SCR->CR_OBS,SCR->CR_DATALIB)
			EndIf
		EndIf

	EndIf
	
END TRANSACTION

If lFluig .And. !lAprovou .And. SCR->CR_TIPO $ "RV|IR"
	nTamX3 := TamSX3('CN9_NUMERO')[1]+TamSX3('CN9_REVISA')[1]
	cAprTipRev := ""

	If SCR->(CR_TIPO) != "RV" //- Alçadas para RV (vindo de aprovação de IR)
		CnAlcFlg(Left(SCR->CR_NUM,nTamX3),,"RV")

	Else //- Alçadas para IR (vindo de aprovação de RV)
		If lAglFlg
			CnAlcFlg(Left(SCR->CR_NUM,nTamX3),,"IR")
		Else
			For nI := 1 To Len(aFluigIR)
				MTSoliCAT("IR",aFluigIR[nI],"CN9","CR_NUM")
			Next nI
		EndIf
	Endif
EndIf

RestArea(aArea)

/*/Ponto de Entrada que contém os dados do documento para customizações diversas
dos usuários /*/
If ExistBlock("MT094END")
	ExecBlock("MT094END",.F.,.F.,{FwFldGet("CR_NUM"),FwFldGet("CR_TIPO"),Val(Substr(cIdOption,3,1)),FwFldGet("CR_FILIAL")})
EndIf

Return .T.

//--------------------------------------------------------------------
/*/{Protheus.doc} A094TudoOk()
Efetua validações da aprovação
@author Leonardo Quintania
@since 30/08/2013
@version 1.0
@return NIL
/*/
//--------------------------------------------------------------------
Static Function A094TudoOk(oModel)
Local lRet 		:= .T.
Local cIdOption	:= cOperID
Local aAglutFlg	:= {}
Local aSaldo 	:= {}
Local nSaldo 	:= 0
Local oFieldSAK 	:= oModel:GetModel("FieldSAK")

If SCR->CR_TIPO == "RV"
	If CN9->(MsSeek(xFilial("CN9")+AllTrim(SCR->CR_NUM))) //Posiciona no contrato da aprovação
		//--Popula model da tela de contrato para ser feito validações da aprovação do contrato.
		oModelCT := FWLoadModel(If(CN9->CN9_ESPCTR == "1","CNTA300","CNTA301"))
		oModelCT:SetOperation(MODEL_OPERATION_UPDATE)
		
		A300SATpRv(Cn300RetSt("TIPREV"))		
		oModelCT:Activate()
		
		If lRet:= cn300VlCau()
			CN0->(MsSeek(xFilial("CN0")+CN9->CN9_TIPREV))
			If lRet .And. CN0->CN0_TIPO == DEF_REV_PARAL
				lRet := CN100Doc(CN9->(Recno()),{DEF_SPARA,DEF_SREVS},.F.)
			Else
				lRet := CN100Doc(CN9->(Recno()),{DEF_SREVS},.F.)
			EndIf
		EndIf
		//--Gera Base Instalada e Ordem de Servico³
		If lRet .And. SuperGetMv("MV_CNINTFS",.F.,.F.) .And. CN9->CN9_ESPCTR == '2'
			lRet := CN100BIns(CN9->CN9_NUMERO,CN9->CN9_REVISA,CN9->CN9_DTASSI)
		EndIf
	EndIf
ElseIf SCR->CR_TIPO == "CT"
	//Verifica se existe bloqueio contábil
	If lRet := CtbValiDt(Nil, dDataBase,/*.T.*/ ,Nil ,Nil ,{"COM002"}/*,"Data de apuração bloqueada pelo calendário contábil."*/)
		If!Empty(dDataBloq) .AND. ( dDataBase <= dDataBloq)
			//Help(" ",1,"AF012ABLQM",,"Processo bloqueado pelo Calendário Contábil nesta data ou período. Caso possível altere a data de referência do processo ou contate o responsável pelo Módulo Contábil.",1,0) //"Processo bloqueado pelo Calendário Contábil nesta data ou período. Caso possível altere a data de referência do processo ou contate o responsável pelo Módulo Contábil."
			Help(" ",1,"ATFCTBBLQ") //P: Processo bloqueado pelo Calendário Contábil ou parâmetro de bloqueio nesta data ou período. S: Caso possível altere a data de referência do processo, verifique o parâmetro ou contate o responsável pelo Módulo Contábil.)
			lRet := .F.
		End
	EndIf
ElseIf SCR->CR_TIPO $ "PC|SC|IP|AE"
	SAK->(dbSetOrder(1))
	SAK->(MsSeek(xFilial("SAK")+SCR->CR_APROV))	
	
	dbSelectArea("SCS")
	SCS->(dbSetOrder(2))
	aSaldo 		:= MaSalAlc(SCR->CR_APROV,dDataBase,.T.)
	nSaldo 		:= aSaldo[1]
		
	If nSaldo < SCR->CR_TOTAL .Or. oFieldSAK:GetValue("AK_SLDCALC") < 0 
			
		lRet	:= .F.
		Help("",1,"SLDAPROV")
	EndIf 
EndIf

If lRet .And. SCR->CR_TIPO $ "CT|IC|RV|IR" .AND. SuperGetMv("MV_CNAGFLG",.F.,.F.)
	aAglutFlg := CnVerAgFlg(SCR->CR_TIPO,SCR->CR_NUM,SCR->CR_FLUIG)
	If aAglutFlg[1]
		DO 	CASE
			CASE cIdOption == OP_LIB	//- "Liberar"
				cOption := OemToANSI(STR0008)

			CASE cIdOption == OP_REJ	//- "Rejeitar"
				cOption := OemToANSI(STR0026)

			CASE cIdOption == OP_BLQ	//- "Bloquear"
				cOption := OemToANSI(STR0015)

			CASE cIdOption == OP_SUP //- "Aprovar pelo superior"
				cOption := OemToANSI(STR0013)

			CASE cIdOption == OP_TRA //- "Transferir para superior"
				cOption := OemToANSI(STR0014)
		ENDCASE

		lRet := MSGYESNO(STR0032+" "+cOption+" "+STR0034+" "+aAglutFlg[2]+" "+STR0035+CRLF+STR0036,STR0031)

		If lRet .And. !CnClrAgFlg(SCR->CR_FLUIG)
			lRet := .F.
			Help("",1,"A094AGFLG")
		EndIf
	EndIf
EndIf

// Validacoes bloqueio orcamentario
If lRet .And. SCR->CR_TIPO $ "PC|IP|CP|AE|NF"
	If !(lRet := A094PcoLan())
		Help("",1,"PCOVLDLAN",,'Saldo orçamentário insuficiente para aprovação do documento.',1,0)
	EndIf
EndIf

Return lRet
//--------------------------------------------------------------------
/*/{Protheus.doc} A094VldSup()
Efetua validação quando superior mostrando tela de senha do superior
@author Leonardo Quintania
@since 23/10/2013
@version 1.0
@return NIL
/*/
//--------------------------------------------------------------------
Static Function A094VldSup()
Local lRet			:= .T.
Local cAprovS		:= ""
Local cOriAprov	:= ""
Local aArea		:= SAK->(GetArea())

SAK->(dbSetOrder(1))
SAK->(MsSeek(xFilial("SAK")+SCR->CR_APROV))
cAprovS:= SAK->AK_APROSUP
SAK->(dbSetOrder(1))
SAK->(MsSeek(xFilial("SAK")+cAprovS))
cOriAprov := SAK->AK_USER
lRet := A097Pass(cOriAprov)

RestArea(aArea)

Return lRet

//--------------------------------------------------------------------
/*/{Protheus.doc} A094VlMod()
Efetua validação do modelo de dados
@author Leonardo Quintania
@since 28/08/2013
@version 1.0
@return lRet
/*/
//--------------------------------------------------------------------
Static Function A094VlMod(oModel)
Local lRet 		:= .T.
Local ca094User := RetCodUsr()

If cOperId <> OP_VIW 
	If !Empty(SCR->CR_DATALIB) .And. SCR->CR_STATUS $ "03#05"
		Help(" ",1,"A097LIB")  //Este documento já foi liberado.#### Escolha outro item que não foi liberado.
		lRet := .F.
	ElseIf SCR->CR_STATUS $ "01"
		Help(" ",1,"A097BLQ") // Esta operação não poderá ser realizada pois este registro se encontra bloqueado pelo sistema
		lRet := .F.
	ElseIf SCR->CR_STATUS $ "06"
		Help(" ",1,"A094REJ") // Esta operação não poderá ser realizada pois este registro se encontra rejeitado pelo sistema
		lRet := .F.
	ElseIf AllTrim(SCR->CR_USER) != AllTrim(ca094User)
		Help(" ",1,"A094USR",,"Esta operação não poderá ser realizada pois o usuário aprovador não confere com o registro selecionado.",3,0,,,,,,{"Selecione o registro correspondente ao","usuário aprovador"})
		lRet := .F.
	EndIf
EndIf


Return lRet

//--------------------------------------------------------------------
/*/{Protheus.doc} A094VldEst()
Verifica se o registro pode ser estornado ou não.
@author Leonardo Quintania
@since 30/08/2013
@version 1.0
@return NIL
/*/
//--------------------------------------------------------------------
Function A094VldEst()
Local lRet	:= .T.

If SCR->CR_STATUS $ "02,06"
	Help(" ",1,"A097NOESTOR")  //Não é possivel estornar o documento selecionado.
	lRet := .F.
ElseIf SCR->CR_STATUS $ "04"
	Help(" ",1,"A097BLQ") // Esta operação não poderá ser realizada pois este registro se encontra bloqueado pelo sistema
	lRet := .F.
ElseIf SCR->CR_TIPO $ "CT|IC|RV|IR|MD|IM"
	lRet := GCTEstApr()
Else
	A097Estorna()
EndIf

Return lRet

//--------------------------------------------------------------------
/*/{Protheus.doc} A094Bloqu()
Efetua o bloqueio do para os demais usuarios
@author Leonardo Quintania
@since 30/08/2013
@version 1.0
@return NIL
/*/
//--------------------------------------------------------------------
Function A094Bloqu()
Local lRet := .T.

cOperID:= OP_BLQ

If SCR->CR_STATUS $ "02"
	FWExecView (STR0015, "MATA094", MODEL_OPERATION_UPDATE ,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ , /*bCancel*/ , /*cOperatId*/ ,/*cToolBar*/,/*oModelAct*/)//"Bloqueio"
Else
	Help(" ",1,"A097BLOQ")  //Não é possivel bloquear o documento selecionado.  
	lRet := .F.
EndIf

Return .T.

//--------------------------------------------------------------------
/*/{Protheus.doc} A94ExSuper()
Executa ExecView do MATA094 porque houve a necessidade de validar a chamada quando executava o botão de superior
@author Leonardo Quintania
@since 23/10/2013
@version 1.0
@return NIL
/*/
//--------------------------------------------------------------------
Function A94ExSuper()
Local lRet := .T.

cOperID:= OP_SUP

SAK->(dbSetOrder(1))
SAK->(MsSeek(xFilial("SAK")+SCR->CR_APROV))
If Empty(SAK->AK_APROSUP)
	Help(" ",1,"A097APSUP") //Para utilizar esta opção, o Aprovador deve ter um Aprovador Superior cadastrado.    
	lRet := .F.
Else
	FWExecView (STR0013, "MATA094", MODEL_OPERATION_UPDATE ,/*oDlg*/ , {||.T.},{ || A094VldSup() } ,/*nPercReducao*/ ,/*aEnableButtons*/ , /*bCancel*/ , /*cOperatId*/ ,/*cToolBar*/,/*oModelAct*/)//"Aprovar pelo superior"
EndIf

Return lRet


//--------------------------------------------------------------------
/*/{Protheus.doc} A94ExTrans()
Executa ExecView do MATA094 para o botão Transferencia de superior
@author Leonardo Quintania
@since 23/10/2013
@version 1.0
@return NIL
/*/
//--------------------------------------------------------------------
Function A94ExTrans()
Local lRet := .T.

cOperID:= OP_TRA

SAK->(dbSetOrder(1))
SAK->(MsSeek(xFilial("SAK")+SCR->CR_APROV))
If Empty(SAK->AK_APROSUP)
	Help(" ",1,"A097APSUP") //Para utilizar esta opção, o Aprovador deve ter um Aprovador Superior cadastrado.    
	lRet := .F.
Else
	FWExecView (STR0014, "MATA094", MODEL_OPERATION_UPDATE ,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ , /*bCancel*/ ,/*cOperatId*/,/*cToolBar*/,/*oModelAct*/)//"Transferir para superior
EndIf

Return lRet

//--------------------------------------------------------------------
/*/{Protheus.doc} A94ExLiber()
Executa ExecView do MATA094 para o botão Liberação
@author Leonardo Quintania
@since 23/10/2013
@version 1.0
@return NIL
/*/
//--------------------------------------------------------------------
Function A94ExLiber()
Local lRet := .T.

If ExistBlock("MT094LOK")
	lRet := ExecBlock("MT094LOK",.F.,.F.)
	If ValType(lRet) # 'L'
		lRet := .T.
	Endif
EndIf

If lRet
	cOperID:= OP_LIB
	FWExecView ("Aprovação de Documentos", "MATA094", MODEL_OPERATION_UPDATE ,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ , /*bCancel*/ , /*cOperatId*/ ,/*cToolBar*/,/*oModelAct*/)//"Superior"
Endif

Return lRet

//--------------------------------------------------------------------
/*/{Protheus.doc} A094Rejeita()
Rejeita a solicitação de transferência.
@author Raphael Augustos
@since 17/03/2014
@version 1.0
@return NIL
/*/
//--------------------------------------------------------------------
Function A094Rejeita()
Local lRet := .T.

cOperID := OP_REJ
lRet := A097LibVal("MATA094")

If lRet .And. !(SCR->CR_TIPO $ 'SA|ST|SC|PC|IP|CT|IC|RV|IR|MD|IM')
	lRet := .F.
	Help("",1,"A094TIPO",,I18N(STR0030,{SCR->CR_TIPO}),1,0) //A ação "Rejeitar" não está disponível para documentos do tipo #1.
EndIf

If lRet
	FWExecView (STR0026, "MATA094", MODEL_OPERATION_UPDATE ,/*oDlg*/ , {||.T.},/*bOk*/ ,/*nPercReducao*/ ,/*aEnableButtons*/ , /*bCancel*/ , "004",/*cToolBar*/,/*oModelAct*/)//"Superior"
EndIf

Return

//--------------------------------------------------------------------
/*/{Protheus.doc} A94Visual()
Executa ExecView do MATA094 porque houve a necessidade de validar a chamada quando executava o botão de visualizacao
@author Andre Anjos
@since 23/10/2013
@version 1.0
@return NIL
/*/
//--------------------------------------------------------------------
Function A94Visual()
Local lRet := .T.

cOperID:= OP_VIW

FWExecView (STR0027, "MATA094", MODEL_OPERATION_UPDATE) //"Visualizar"

Return lRet

//--------------------------------------------------------------------
/*/{Protheus.doc} A094PcoLan()
Validacoes de bloqueio orcamentario.
@author Carlos Capeli
@since 28/12/2016
@version 1.0
@return NIL
/*/
//--------------------------------------------------------------------
Static Function A094PcoLan()

Local aArea    := GetArea()
Local aAreaSC7 := SC7->(GetArea())
Local ca094User:= RetCodUsr()
Local cName    := ""
Local lA097PCO := ExistBlock("A097PCO")
Local lLanPCO  := .T.	//-- Podera ser modificada pelo PE A097PCO
Local lRet     := .T.

If lA097PCO
	cName   := UsrRetName(ca094User)
	lLanPCO := ExecBlock("A097PCO",.F.,.F.,{SC7->C7_NUM,cName,lLanPCO})
EndIf

If lLanPCO

	PcoIniLan("000055")
	
	If SCR->CR_TIPO == "PC" .Or. SCR->CR_TIPO == "AE"
		dbSelectArea("SC7")
		DbSetOrder(1)
		DbSeek(xFilial("SC7")+Substr(SCR->CR_NUM,1,len(SC7->C7_NUM)))
	EndIf
	If lRet := PcoVldLan('000055','02','MATA097')
		If SCR->CR_TIPO == "NF"
			dbSelectArea("SF1")
		ElseIf SCR->CR_TIPO == "PC" .Or. SCR->CR_TIPO == "AE" .Or. SCR->CR_TIPO == "IP"
			While lRet .And. !Eof() .And. SC7->C7_FILIAL+Substr(SC7->C7_NUM,1,len(SC7->C7_NUM)) == xFilial("SC7")+Substr(SCR->CR_NUM,1,len(SC7->C7_NUM))
				lRet := PcoVldLan("000055","01","MATA097")
				dbSelectArea("SC7")
				dbSkip()
			EndDo
		ElseIf SCR->CR_TIPO == "CP"
			dbSelectArea("SC3")
		EndIf
	EndIf
	If !lRet
		PcoFreeBlq("000055")
	EndIf
	
	PcoFinLan("000055")

EndIf

RestArea(aAreaSC7)
RestArea(aArea)

Return lRet
