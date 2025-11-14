#INCLUDE "PROTHEUS.CH"
#INCLUDE "CM110.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "FWMVCDEF.CH"                 
#INCLUDE "FWADAPTEREAI.CH"
#include "TbIconn.ch"
#include "TopConn.ch"

//Controle de Pontos de Entrada
Static lMT110FIL  := ExistBlock("MT110FIL")
Static lMT110COR  := ExistBlock("MT110COR")
Static lMTA110MNU := ExistBlock("MTA110MNU")
Static lMT110MEM  := ExistBlock("MTA110MEM")
//-------------------------------------------------------------------
/*/{Protheus.doc} COMA110
Solicitação de compras
@author Leonardo Bratti
@since 23/09/2017
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Function COMA110(xAutoCab,xAutoItens, nOpcAuto,lWhenGet)	
	Local oBrowse
	// Carregado do ponto de entrada M110STTS - 25/05/11 - FWS
	Local _nTotSC := 0     //_f110TotSC(_cNumSC)
	Local ntotsc1 := 0
	
	DEFAULT lWhenGet	:= .F.
	Private l110Auto	:= (xAutoCab <> Nil .and. (xAutoItens <> Nil .Or. nOpcAuto==5))
	Private lGrade      := MaGrade()
	Private lGatilha    := .T.           
	Private aRotina		:= MenuDef()
	Private bPmsDlgSC
	Private cFieldsSC1 := "C1_NUM|C1_UNIDREQ|C1_CODCOMP|C1_SOLICIT|C1_EMISSAO|C1_FILENT"	
	Private cFieldSC1V := "C1_NUM|C1_UNIDREQ|C1_CODCOMP|C1_SOLICIT|C1_EMISSAO|C1_FILENT"
	Private cCadastro	:= OemtoAnsi(STR0001)
	
	
	PRIVATE oGrade	  := MsMatGrade():New('oGrade',,"C1_QUANT",,"C110GValid()",,;
  						{ 	{"C1_QUANT" ,.T., {{"C1_QTSEGUM",{|| ConvUm(AllTrim(oGrade:GetNameProd(,nLinha,nColuna)),aCols[nLinha][nColuna],0,2) } }} },;
  							{"C1_ITEM",NIL,NIL},;
							{"C1_DATPRF",NIL,NIL},;
  							{"C1_QTSEGUM",.T., {{"C1_QUANT",{|| ConvUm(AllTrim(oGrade:GetNameProd(,nLinha,nColuna)),0,aCols[nLinha][nColuna],1) }}} } })
	
	
	
	If ( AMIIn(02,04,05,06,07,09,10,12,19,34,97,98,44,67,69,72,87) )
		If !( l110Auto )
			SetKey(VK_F12,{|| Pergunte("MTA110",.T.)})
			Pergunte("MTA110",.F.)
		EndIf		
		oBrowse := BrowseDef()	
		oBrowse:Activate()				
	EndIf	   	
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} BrowseDef
Definição do browse
@author Leonardo Bratti
@since 23/09/2017
@version 1.0
@return oBrowse
/*/
//-------------------------------------------------------------------
Static Function BrowseDef()
	Local oBrowse
	Local cFiltro    := ""
	Local aCores     := {}
	Local nX         := 0
	Local lAProvSI   := GetNewPar("MV_APROVSI",.F.)
	Local lPrjCni    := If(FindFunction("ValidaCNI"),ValidaCNI(),.F.)
	Local cTpCto     := iif ( lPrjCni, GETMV("MV_TPSCCT"), '') 
	
	If !( l110Auto )
		SetKey(VK_F12,{|| Pergunte("MTA110",.T.)})
	EndIf
	
	If lMT110FIL
		uFilPE := ExecBlock("lMT110FIL",.F.,.F.) // Ponto de Entrada para Expressao em ADVPL
		If ValType(uFilPE) == "C"
			cFiltro := AllTrim(uFilPE)
		EndIf
	EndIf
	
	If lMT110COR
		aCores := ExecBlock("MT110COR",.F.,.F.)
		If (Valtype(aCores) == "A" .And. Len(aCores) > 0)		
			For nX := 1 To Len(aCores) // Adiciona as legendas no browse.
				oBrowse:AddLegend(aCores[nX][1],aCores[nX][2],aCores[nX][3])
			Next nX
		EndIf
	EndIf
		
	oBrowse := FWMBrowse():New()	
	oBrowse:SetAlias("SC1")		
	
	oBrowse:AddLegend('C1_QUJE == C1_QUANT','DISABLE'                                                                                   , STR0002 )
	oBrowse:AddLegend('C1_QUJE > 0','BR_AMARELO'                                                                                        , STR0003 )
	oBrowse:AddLegend('C1_TPSC != "2" .And. C1_QUJE == 0 .And. C1_COTACAO <> Space(Len(C1_COTACAO)) .And. C1_IMPORT <>"S"','BR_AZUL'    , STR0004 )
	oBrowse:AddLegend('C1_TIPO == 2','BR_BRANCO'                                                                                        , STR0005 )	
	oBrowse:AddLegend('C1_FLAGGCT == "1" .And. C1_QUJE < C1_QUANT','BR_MARROM'                                                          , STR0006 )
	oBrowse:AddLegend('C1_RESIDUO == "S" .And. C1_COMPRAC == "1"',"BR_VIOLETA"                                                          , STR0007 )
	oBrowse:AddLegend('!Empty(C1_RESIDUO)','BR_PRETO'                                                                                   , STR0008 )
	oBrowse:AddLegend('C1_QUJE == 0 .And. C1_APROV $ " ,L" .And. ((C1_COTACAO == Space(Len(C1_COTACAO)) .And. C1_TPSC == "2") .Or. (C1_COTACAO == "ANALIS")) ','LIGHTBLU'  , STR0009)
	oBrowse:AddLegend('C1_TPSC == "2" .And. C1_QUJE == 0 .And. !Empty(SC1->C1_CODED)','PMSEDT4'                                         , STR0010 )
	oBrowse:AddLegend('C1_ACCPROC =="1" .And. C1_PEDIDO == Space(Len(C1_PEDIDO))','PMSEDT3'                                             , STR0011 )
	oBrowse:AddLegend('C1_ACCPROC =="1" .And. C1_PEDIDO == Space(Len(C1_PEDIDO)) .And. C1_COTACAO <> Space(Len(C1_COTACAO)) ','PMSEDT2' , STR0011 )
		
	If !lPrjCni
		oBrowse:AddLegend('C1_QUJE == 0 .And. C1_COTACAO == Space(Len(C1_COTACAO)) .And. C1_APROV $ " ,L"','ENABLE'               		  , STR0012  )
	EndIf
	
	If lAprovSI
		LoadLegSI(oBrowse)		
	Else
		oBrowse:AddLegend('C1_QUJE == 0 .And. C1_COTACAO == Space(Len(C1_COTACAO)) .And. C1_APROV == "R"','BR_LARANJA'                  , STR0013  )
		oBrowse:AddLegend('C1_QUJE == 0 .And. C1_COTACAO == Space(Len(C1_COTACAO)) .And. C1_APROV == "B"','BR_CINZA'                    , STR0014  )
		oBrowse:AddLegend('C1_QUJE == 0 .And. C1_COTACAO <> Space(Len(C1_COTACAO)) .And. C1_IMPORT == "S"','BR_PINK'                    , STR0015  )
	EndIf
	
	oBrowse:SetDescription(STR0001) 
	
	If !Empty(cFiltro)
		oBrowse:SetFilterDefault(cFiltro)
	EndIf
		
Return oBrowse

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()
Definicao do Menu
@author Leonardo Bratti
@since 24/09/2017
@version 1.0
@return aRotina (vetor com botoes da EnchoiceBar)
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
	Local lGspInUseM 	:= If(Type('lGspInUse')=='L', lGspInUse, .F.)
	Local lPrjCni 	:= If(FindFunction("ValidaCNI"),ValidaCNI(),.F.)
	PRIVATE aRotina	:= {}
	
	ADD OPTION aRotina TITLE  STR0016       ACTION 'PesqBrw'           OPERATION 1 ACCESS 0                      //Pesquisar
	ADD OPTION aRotina TITLE  STR0017       ACTION 'VIEWDEF.COMA110'   OPERATION MODEL_OPERATION_VIEW   ACCESS 0 //Visualizar
	ADD OPTION aRotina TITLE  STR0018       ACTION 'VIEWDEF.COMA110'   OPERATION MODEL_OPERATION_INSERT ACCESS 0 //Incluir
	ADD OPTION aRotina TITLE  STR0019       ACTION 'VIEWDEF.COMA110'   OPERATION MODEL_OPERATION_UPDATE ACCESS 0 //Alterar
	ADD OPTION aRotina TITLE  STR0020       ACTION 'C110Excl'          OPERATION MODEL_OPERATION_DELETE ACCESS 0 //Excluir
	ADD OPTION aRotina TITLE  STR0021       ACTION 'VIEWDEF.COMA110'   OPERATION 8 ACCESS 0                      //Imprimir
	ADD OPTION aRotina TITLE  STR0022       ACTION 'VIEWDEF.COMA110'   OPERATION 9 ACCESS 0                      //Copiar
	ADD OPTION aRotina TITLE  STR0023       ACTION 'C110Cancela'       OPERATION 6 ACCESS 0                      //Cancelar SCs
	ADD OPTION aRotina TITLE  STR0024       ACTION 'MAComCent' OPERATION 6 ACCESS 0                      //Compra Centralizada
		
	If !lPrjCni .And. !lGspInUseM
		ADD OPTION aRotina TITLE  STR0025 ACTION 'C110Aprov'     OPERATION MODEL_OPERATION_UPDATE ACCESS 0                         //Aprovação
	EndIf	
	
	If !__lPyme
		ADD OPTION aRotina TITLE  STR0026 ACTION 'MsDocument' OPERATION 4 ACCESS 0                          //Conhecimento
	EndIf	
	
	If lMTA110MNU
		ExecBlock("MTA010MNU",.F.,.F.)
	EndIf
	
Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef()
Definicao do Modelo
@author Leonardo Bratti
@since 24/09/2017
@version 1.0
@return oModel
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
	Local lPrjCni 	:= If(FindFunction("ValidaCNI"),ValidaCNI(),.F.)
	Local oModel
	Local oStruSCXI  := FWFormModelStruct():New()
	Local oStruSCXI2 := FWFormModelStruct():New()
	Local oStruSC1   := FWFormStruct(1, 'SC1',{|cCampo| ALLTRIM(cCampo) $ cFieldsSC1 })
	Local oStruSC1G  := FWFormStruct(1, 'SC1',)
	Local oStruSCX   := FWFormStruct(1, 'SCX',)
	Local oStruAFG   := FWFormStruct(1, 'AFG',)
	Local oStruAFGI  := FWFormModelStruct():New()
	Local aMemUser   := {}
	Local nX 
	Local oEvent    := COMA110EVDEF():New()	
	Local oEventEIC := COMA110EVEIC():New()						
	Local oEventCTB := COMA110EVCTB():New()
	Local oEventRAT := COMA110RAT():New()
	Local oEventPCO := COMA110EVPCO():New()
	Local oEventEST := COMA110EVEST():New()
	Local oEventCNI 
	Local oEventPMS
	Local oEventProj

	oModel := MPFormModel():New('COMA110', ,)
	
	//Ponto de entrada para adicao de campos memo do usuario
	If lMT110MEM  
		If Valtype(	aMemUser := ExecBlock( "MTA110MEM", .F., .F. ) ) == "A"
			For nX := 1 to Len(aMemUser)
				FWMemoVirtual(oStruSC1G, aMemUser)
			Next nX	
		EndIf
	EndIf
	
	oStruSCXI:AddField( ;                       // Ord. Tipo Desc.
                   STR0027,   ;                   // [01] C Titulo do campo
                   STR0028,   ;          // [02] C ToolTip do campo
                   "CI_ITEM", ;               // [03] C identificador (ID) do Field
                   'C' , ;                     // [04] C Tipo do campo
                   TAMSX3("C1_PRODUTO")[1], ;   // [05] N Tamanho do campo
                   0 , ;                        // [06] N Decimal do campo
                   NIL, ;                       // [07] B Code-block de validação do campo
                   {|| .F.}, ;                  // [08] B Code-block de validação When do campo
                   , ;                          // [09] A Lista de valores permitido do campo
                   .F., ;                       // [10] L Indica se o campo tem preenchimento obrigatório
                    Nil, ;          // [11] B Code-block de inicializacao do campo
                   .F., ;                       // [12] L Indica se trata de um campo chave
                   .T., ;                       // [13] L Indica se o campo pode receber valor em uma operação de update.
                   .T. )                        // [14] L Indica se o campo é virtual    
                
   oStruSCXI2:AddField( ;                       // Ord. Tipo Desc.
                   STR0029, ;   // [01] C Titulo do campo
                   STR0029, ;   // [02] C ToolTip do campo
                   "CI_PCARAT", ;              // [03] C identificador (ID) do Field
                   'N' , ;                     // [04] C Tipo do campo
                   TAMSX3("CX_PERC")[1], ;     // [05] N Tamanho do campo
                   2 , ;                       // [06] N Decimal do campo
                   NIL, ;                      // [07] B Code-block de validação do campo
                   {|| .F.}, ;                 // [08] B Code-block de validação When do campo
                   , ;                         // [09] A Lista de valores permitido do campo
                   .F., ;                      // [10] L Indica se o campo tem preenchimento obrigatório
                    Nil, ;                     // [11] B Code-block de inicializacao do campo
                   .F., ;                      // [12] L Indica se trata de um campo chave
                   .T., ;                      // [13] L Indica se o campo pode receber valor em uma operação de update.
                   .T. )                       // [14] L Indica se o campo é virtual
	oStruSCXI2:AddField( ;                       // Ord. Tipo Desc.
                   STR0030, ;   // [01] C Titulo do campo
                   STR0030, ;   // [02] C ToolTip do campo
                   "CI_PCRAT", ;              // [03] C identificador (ID) do Field
                   'N' , ;                     // [04] C Tipo do campo
                   TAMSX3("CX_PERC")[1], ;     // [05] N Tamanho do campo
                   2 , ;                       // [06] N Decimal do campo
                   NIL, ;                      // [07] B Code-block de validação do campo
                   {|| .F.}, ;                 // [08] B Code-block de validação When do campo
                   , ;                         // [09] A Lista de valores permitido do campo
                   .F., ;                      // [10] L Indica se o campo tem preenchimento obrigatório
                    Nil, ;                     // [11] B Code-block de inicializacao do campo
                   .F., ;                      // [12] L Indica se trata de um campo chave
                   .T., ;                      // [13] L Indica se o campo pode receber valor em uma operação de update.
                   .T. )                       // [14] L Indica se o campo é virtual                    

	oStruAFGI:AddField( ;                                        // Ord. Tipo Desc.
                   "Num. SC", ;                                  // [01] C Titulo do campo
                   "Número da solicitação", ;                    // [02] C ToolTip do campo
                   "CI_NUM", ;                                   // [03] C identificador (ID) do Field
                   'C' , ;                                       // [04] C Tipo do campo
                   TAMSX3("C1_NUM")[1]+1+TAMSX3("C1_ITEM")[1], ; // [05] N Tamanho do campo
                   0 , ;                                         // [06] N Decimal do campo
                   NIL, ;                                        // [07] B Code-block de validação do campo
                   {|| .F.}, ;                                   // [08] B Code-block de validação When do campo
                   , ;                                           // [09] A Lista de valores permitido do campo
                   .F., ;                                        // [10] L Indica se o campo tem preenchimento obrigatório
                    Nil, ;                                       // [11] B Code-block de inicializacao do campo
                   .F., ;                                        // [12] L Indica se trata de um campo chave
                   .T., ;                                        // [13] L Indica se o campo pode receber valor em uma operação de update.
                   .T. )                                         // [14] L Indica se o campo é virtual    
                
   oStruAFGI:AddField( ;                          // Ord. Tipo Desc.
                   "Quantidade", ;                // [01] C Titulo do campo
                   "Quantidade da solicitação", ; // [02] C ToolTip do campo
                   "CI_QUANT", ;                  // [03] C identificador (ID) do Field
                   'N' , ;                        // [04] C Tipo do campo
                   TAMSX3("C1_QUANT")[1], ;       // [05] N Tamanho do campo
                   2 , ;                          // [06] N Decimal do campo
                   NIL, ;                         // [07] B Code-block de validação do campo
                   {|| .F.}, ;                    // [08] B Code-block de validação When do campo
                   , ;                            // [09] A Lista de valores permitido do campo
                   .F., ;                         // [10] L Indica se o campo tem preenchimento obrigatório
                    Nil, ;                        // [11] B Code-block de inicializacao do campo
                   .F., ;                         // [12] L Indica se trata de um campo chave
                   .T., ;                         // [13] L Indica se o campo pode receber valor em uma operação de update.
                   .T. )                          // [14] L Indica se o campo é virtual
	
	oModel:AddFields( 'SC1MASTER', /*cOwner*/, oStruSC1  , , )
	oModel:AddGrid( 'SC1DETAIL'  ,'SC1MASTER', oStruSC1G , , , , ,)
	oModel:AddGrid( 'SCXDETAIL'  ,'SC1DETAIL', oStruSCX , , )
	oModel:AddGrid( 'AFGDETAIL'  ,'SC1DETAIL', oStruAFG , , )
	oModel:AddFields( 'SCXMASTER', 'SC1DETAIL', oStruSCXI    , , ,  {||ItemLoad()} )
	oModel:AddFields( 'SCXMASTER1', 'SC1DETAIL', oStruSCXI2  , , ,{||PLoad()} )
	oModel:AddFields( 'AFGMASTER', 'SC1DETAIL', oStruAFGI  , , ,{||PMSLoad()} )

	
	oModel:SetPrimaryKey( {'C1_NUM'} ) 
	oModel:SetRelation("SC1DETAIL", {{"C1_FILIAL",'xFilial("SC1")'},{"C1_NUM","C1_NUM"}},SC1->(IndexKey(1)))
	oModel:SetRelation("SCXDETAIL", {{"CX_FILIAL",'xFilial("SCX")'},{"CX_SOLICIT","C1_NUM"},{"CX_ITEMSOL","C1_ITEM"}},SCX->(IndexKey(1)))
	oModel:SetRelation("AFGDETAIL", {{"AFG_FILIAL",'xFilial("AFG")'}, {"AFG_NUMSC","C1_NUM"}, {"AFG_ITEMSC","C1_ITEM"}},AFG->(IndexKey(2)))
	oModel:GetModel( 'SC1DETAIL' ):SetUseOldGrid( .T. )	
	oModel:GetModel( 'SCXDETAIL' ):SetUseOldGrid( .T. )	
	oModel:GetModel( 'AFGDETAIL' ):SetUseOldGrid( .T. )
	oStruSC1G:SetProperty("C1_PRODUTO" , MODEL_FIELD_VALID, MTBlcVld("SC1", "C1_PRODUTO" , "A093Prod() .And. C110Produto().And. C110VLSOL()",.F.,.F. )) 
	oStruSC1G:SetProperty("C1_QUANT"   , MODEL_FIELD_VALID, MTBlcVld("SC1", "C1_QUANT"	 , "Positivo() .And. C110QtdGra() .And. C110Valid() .And. C110Segum() .And. C110PMSQte()",.F.,.F. ))
	oStruSC1G:SetProperty("C1_QTSEGUM" , MODEL_FIELD_VALID, MTBlcVld("SC1", "C1_QTSEGUM" , "(Positivo() .Or. Vazio()) .And. C110QtdGra() .And. C110Segum() .And. C110PMSQte()",.F.,.F. ))
	oStruSC1G:SetProperty("C1_FILIAL"  , MODEL_FIELD_VALID, MTBlcVld("SC1", "C1_FILIAL"  , "C110DtNec()",.F.,.F. ))
	oStruSC1G:SetProperty("C1_DATPRF"  , MODEL_FIELD_VALID, MTBlcVld("SC1", "C1_DATPRF"  , "C110DtNec() .And. C110QtdGra()",.F.,.F. ))
	oStruSC1G:SetProperty("C1_FORNECE" , MODEL_FIELD_VALID, MTBlcVld("SC1", "C1_FORNECE" , "C110IniLoj()",.F.,.F. ))
	oStruSC1G:SetProperty("C1_LOJA"    , MODEL_FIELD_VALID, MTBlcVld("SC1", "C1_LOJA"    , "C110ChkLoj()",.F.,.F. ))
	oStruSC1G:SetProperty("C1_OP"      , MODEL_FIELD_VALID, MTBlcVld("SC1", "C1_OP"      , "( Vazio() .Or. Existcpo('SC2') ) .And. C110NumOP()",.F.,.F. ))
	oStruSC1:SetProperty("C1_NUM"      , MODEL_FIELD_VALID, MTBlcVld("SC1", "C1_NUM"     , "C110Numero()",.F.,.F. ))	
	oStruSC1:SetProperty("C1_FILENT"   , MODEL_FIELD_VALID, MTBlcVld("SC1",  "C1_FILENT" , "C110FilEnt()",.F.,.F. ))			
	oStruSCX:SetProperty("CX_PERC"     , MODEL_FIELD_VALID, MTBlcVld("SC1",  "CX_PERC"   , "Positivo() .And. AltRatTot()",.F.,.F. ))	
	oStruAFG:SetProperty("AFG_TRT"     , MODEL_FIELD_VALID,{|| C110PmsTrt()})
	oStruAFG:SetProperty("AFG_QUANT"   , MODEL_FIELD_VALID,{|| AFGQtdVld()})
	
	oStruSC1G:SetProperty("C1_NUM"  , MODEL_FIELD_OBRIGAT, .F.)
	oStruSC1G:SetProperty("C1_ITEM" , MODEL_FIELD_OBRIGAT, .F.)
	oStruSC1G:SetProperty('C1_PRECO', MODEL_FIELD_OBRIGAT, .F.)	
	oStruSC1G:SetProperty('C1_TOTAL', MODEL_FIELD_OBRIGAT, .F.)
	oStruSC1G:SetProperty('C1_SIGLA', MODEL_FIELD_OBRIGAT, .F.)	

	oModel:SetDescription(STR0001)
	oModel:getModel('SC1MASTER'):SetDescription(STR0031)
	oModel:getModel('SC1DETAIL'):SetDescription(STR0032)
	oModel:getModel('SCXDETAIL'):SetDescription(STR0033)
	oModel:getModel('SCXMASTER'):SetDescription(STR0034)
	oModel:getModel('SCXMASTER1'):SetDescription(STR0035)
	oModel:getModel('AFGMASTER'):SetDescription('Item do projeto')
	oModel:getModel('AFGDETAIL'):SetDescription('Gerenciamento de Projetos')
	
	oModel:GetModel( 'SCXDETAIL' ):SetOptional(.T.)	
	oModel:GetModel( 'AFGDETAIL' ):SetOptional(.T.)
	
	oModel:InstallEvent("COMA110EVDEF", /*cOwner*/, oEvent)
	oModel:InstallEvent("COMA110RAT", , oEventRAT)
	oModel:InstallEvent("COMA110EVEIC", , oEventEIC)
	oModel:InstallEvent("COMA110EVCTB", , oEventCTB)
	oModel:InstallEvent("COMA110EVPCO", , oEventPCO)
	oModel:InstallEvent("COMA110EVEST", , oEventEST)	
	If lPrjCni
		oEventCNI := COMA110EVCNI():New()
		oModel:InstallEvent("COMA110EVCNI", , oEventCNI)
	EndIf
	If IntePms()
		oEventPMS  := COMA110EVPMS():New()
		oEventProj := COMA110PROJ():New()
		oModel:InstallEvent("COMA110EVPMS", , oEventPMS)
		oModel:InstallEvent("COMA110PROJ", , oEventProj)
	EndIf
	
	oModel:SetActivate({|oModel| IIF(oModel:GetOperation() <> 5 , SetC1Num() , .T.) .And. IIF(oModel:GetOperation() == 4  , IIF(VerifGrade(oModel), AglutGrSC1(oModel) , .T. ) , .T.)})
Return oModel

//--------------------------------------------------------------------
/*/{Protheus.doc} ViewDef()
Definicao da View
@author Leonardo Bratti
@since 25/09/2017
@version 1.0
@return oView
/*/
//--------------------------------------------------------------------
Static Function ViewDef()	
	Local oView
	Local oModel    := FWLoadModel( 'COMA110' )
	Local oStruSC1  := FWFormStruct(2, 'SC1',{|cCampo| ALLTRIM(cCampo) $ cFieldSC1V })
	Local oStruSC1G := FWFormStruct(2, 'SC1')

	oView := FWFormView():New()
	oView:SetModel( oModel )
	
	oView:AddField('VIEW_SC1' ,  oStruSC1 , 'SC1MASTER' )
	oView:AddGrid( 'VIEW_SC1G',  oStruSC1G, 'SC1DETAIL' )
	
	oView:CreateHorizontalBox( 'SUPERIOR', 17 )
	oView:CreateHorizontalBox( 'INFERIOR', 83 )
	
	oView:SetOwnerView( 'VIEW_SC1' , 'SUPERIOR' )
	oView:SetOwnerView( 'VIEW_SC1G', 'INFERIOR' )
	
	
	oView:AddIncrementField( 'VIEW_SC1G', 'C1_ITEM' )	
	
	oView:SetViewCanActivate({|oView| AddButtons(oView)})	
	
	oStruSC1G:SetProperty( 'C1_TIPCLEG' , MVC_VIEW_TITULO , ''    )
	oStruSC1G:SetProperty( 'C1_TIPCLEG' , MVC_VIEW_PICT   , '@BMP')
	
	oStruSC1G:RemoveField( 'C1_ITEMPED' )
	oStruSC1G:RemoveField( 'C1_COTACAO' )
	oStruSC1G:RemoveField( 'C1_PEDIDO'  )
	oStruSC1G:RemoveField( 'C1_SOLICIT' )
	oStruSC1G:RemoveField( 'C1_IDENT'   )
	oStruSC1G:RemoveField( 'C1_QUJE'    )
	oStruSC1G:RemoveField( 'C1_TX'      )
	oStruSC1G:RemoveField( 'C1_OK'      )
	oStruSC1G:RemoveField( 'C1_CODCOMP' )
	oStruSC1G:RemoveField( 'C1_NUM_SI'  )
	oStruSC1G:RemoveField( 'C1_QUJE2'   )
	oStruSC1G:RemoveField( 'C1_GRUPCOM' )
	oStruSC1G:RemoveField( 'C1_USER'    )
	oStruSC1G:RemoveField( 'C1_ORIGEM'  )
	oStruSC1G:RemoveField( 'C1_CODGRP'  )
	oStruSC1G:RemoveField( 'C1_CODITE'  )
	oStruSC1G:RemoveField( 'C1_APROV'   )
	oStruSC1G:RemoveField( 'C1_TIPO'    )
	oStruSC1G:RemoveField( 'C1_MOEDA'   )
	oStruSC1G:RemoveField( 'C1_NOMAPRO' )
	oStruSC1G:RemoveField( 'C1_SIGLA'   )
	oStruSC1G:RemoveField( 'C1_QTDREEM' )
	oStruSC1G:RemoveField( 'C1_NOMCOMP' )
	oStruSC1G:RemoveField( 'C1_ACCNUM'  )
	oStruSC1G:RemoveField( 'C1_ACCITEM' )
	oStruSC1G:RemoveField( 'C1_IDAPS'   )
	oStruSC1G:RemoveField( 'C1_COMPRAC' )
	oStruSC1G:RemoveField( 'C1_USRCODE' )
	oStruSC1G:RemoveField( 'C1_PRDREF'  )
	oStruSC1G:RemoveField( 'C1_FILIAL'  )
	oStruSC1G:RemoveField( 'C1_NUM'     )
	oStruSC1G:RemoveField( 'C1_PRECO'   )
	oStruSC1G:RemoveField( 'C1_TOTAL'   )
	oStruSC1G:RemoveField( 'C1_FILENT'  )
	oStruSC1G:RemoveField( 'C1_LOJFABR' )
	oStruSC1G:RemoveField( 'C1_LOJFABR' )
	oStruSC1G:RemoveField( 'C1_FABRICA' )	
	
Return oView

//--------------------------------------------------------------------
/*/{Protheus.doc} C110Produto()
Realiza a validação do produto
@author Leonardo Bratti
@since 25/09/2017
@version 1.0
@return lRetorno
/*/
//--------------------------------------------------------------------
Function C110Produto(cProduto)

	Local oModel     := FWModelActive()
	Local oModelSC1G := oModel:GetModel("SC1DETAIL")
	Local aArea		:= GetArea()
	Local nX        := 0
	Local nPLoja	:= 0
	Local cDescri	:= ""
	Local lRetorno  := .T.
	Local nPos:=0
	Local lVldContrato:= .T.	
	Local aDadosCfo     := {}
	Local aCTBEnt		:= CTBEntArr()	
	Local lContinua		:= .T.
	Local lReferencia	:= .F.
	Local lDescSubst	:= .F.
	Local lGrade		:= MaGrade()	
	Local cProdRef	  := ""
	Local cCliTab     := ""
	Local cLojaTab    := ""
	Local cCodUser    := RetCodUsr()
	Local cQry:=""
	Local cCtrVal:= .T.
	//Private aCols   := oModelSC1G:GetOldData()[2]
	//Private aHeader := oModelSC1G:GetOldData()[1]
	
	DEFAULT cProduto  := oModelSC1G:getValue("C1_PRODUTO")	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o usuario tem permissao de inclusao. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Inclui		
			lRetorno := MaAvalPerm(1,{M->C1_PRODUTO,"MTA110",3})
			If !lRetorno
				Help(,,1,'SEMPERM')
			EndIf		
	EndIf
		
	lGatilha := If(ValType(lGatilha) == "L",lGatilha,.T.) // .T.=Permite preencher aCols /  .F.=Executando via VldHead() 

	cProdRef := cProduto
		
	If lGrade		
	
		lReferencia := MatGrdPrrf(@cProdRef)
				
		If lGatilha
			oModelSC1G:LoadValue("C1_QUANT",0)		
		 	oGrade:MontaGrade(oModelSC1G:GetLine(),cProdRef,.T.,,lReferencia,.T.)		
			If ( lReferencia )			
				oModelSC1G:LoadValue("C1_GRADE","S")
				lReferencia := .T.
			Else
			 	oGrade:MontaGrade(oModelSC1G:GetLine(),cProdRef,.T.,,lReferencia)
				If	AllTrim(oModelSC1G:GetValue("C1_GRADE")) == "S"
			       oModelSC1G:LoadValue("C1_PRODUTO",Pad(cProdRef, Len(SB1->B1_COD)))
					oModelSC1G:LoadValue("C1_GRADE","N")
					oModelSC1G:LoadValue("C1_ITEMGRD",Space(Len(oModelSC1G:GetValue("C1_ITEMGRD"))))
				EndIf				
			EndIf
		EndIf		
	EndIf
	
	dbSelectArea("SB1")
	dbSetOrder(1)
	MsSeek(xFilial("SB1")+cProdRef,.F.)
	If lGatilha 
		cDescri := IIf( lReferencia , oGrade:GetDescProd(cProdRef), SB1->B1_DESC )
	EndIf

	If SB1->B1_CONTRAT == "S" 
	
	cQry:= "SELECT COUNT(*) QTDSC3 FROM "+RetSqlName("SC3")+" SC3 "
	cQry+= "WHERE SC3.D_E_L_E_T_<>'*'"
	cQry+= "AND C3_PRODUTO = '"+Alltrim(M->C1_PRODUTO)+"' "
	cQry+= "AND C3_QUANT > C3_QUJE"
	
	cAliasQry  := GetNextAlias()
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),cAliasQry,.F.,.T.)
	
		If (cAliasQry)->QTDSC3 > 0
			cCtrVal:= .T.
		Else 
			cCtrVal:= .F.
		EndIf 
	
	EndIf

	Do Case
		Case SB1->(Eof()) .And. !lReferencia
			lRetorno := .F.
			Help(" ",1,"C1_PRODUTO")
		Case SB1->B1_CONTRAT == "S" .and. lVldContrato .And. !lReferencia 
		If cCtrVal
			lRetorno := .F.
			Help(" ",1,"A110CONTR")
		Else
		lRetorno:= .T.
		EndIf
		Case !C110Valid()
			lRetorno := .F.
		Case SB1->B1_SOLICIT =="S" .And. GetMv("MV_RESTSOL")=="S" .And. !A110Restr(cProduto,UsrRetGrp(,cCodUser),cCodUser) .And. !lReferencia
			lRetorno := .F.
	EndCase
	
	If lRetorno
		dbSelectArea("SB1")
		dbSetOrder(1)
		MsSeek(xFilial("SB1")+cProdRef,.F.)
	EndIf
	
	If lRetorno .And. !RegistroOk("SB1")
		lRetorno := .F.
	EndIf
	
	If lRetorno .And. lGatilha
		If ( Alltrim(mv_par01) == "B5_CEME" )
			dbSelectArea("SB5")
			dbSetOrder(1)
			If MsSeek(xFilial("SB5") + cProduto )
				oModelSC1G:LoadValue("C1_DESCRI",SB5->B5_CEME)
			EndIf
		EndIf
		oModelSC1G:LoadValue("C1_DESCRI",PadR(cDescri,Len(SC1->C1_DESCRI))) 
		If ( SB1->B1_MONO=="S" )
				oModelSC1G:LoadValue("C1_FORNECE",SB1->B1_PROC)
				oModelSC1G:LoadValue("C1_LOJA",SB1->B1_LOJPROC)
		EndIf
				
		If !lReferencia
			oModelSC1G:LoadValue("C1_UM",SB1->B1_UM)
		Else
			If MatOrigGrd() == "SBQ"
				oModelSC1G:LoadValue("C1_UM",SB1->BR_UM)
			ElseIf MatOrigGrd() == "SB4"
				oModelSC1G:LoadValue("C1_UM",SB4->B4_UM)
			EndIf
		EndIf
		
		If !lReferencia
			oModelSC1G:LoadValue("C1_SEGUM",SB1->B1_SEGUM)
		Else
			If MatOrigGrd() == "SB4"
				oModelSC1G:LoadValue("C1_SEGUM",SB4->B4_SEGUM)
			EndIf
		EndIf
		C110SegUm()
				
		If !lReferencia
			oModelSC1G:LoadValue("C1_LOCAL",RetFldProd(SB1->B1_COD,"B1_LOCPAD"))
		Else
			If MatOrigGrd() == "SBQ"
				oModelSC1G:LoadValue("C1_LOCAL",SBR->BR_LOCPAD)
			ElseIf MatOrigGrd() == "SB4"
				oModelSC1G:LoadValue("C1_LOCAL",SB4->B4_LOCPAD)
			EndIf
		EndIf
				
		oModelSC1G:LoadValue("C1_CC",SB1->B1_CC)
		oModelSC1G:LoadValue("C1_CONTA",SB1->B1_CONTA)
		oModelSC1G:LoadValue("C1_DESCRI",cDescri)
		oModelSC1G:LoadValue("C1_IMPORT",SB1->B1_IMPORT)
		oModelSC1G:LoadValue("C1_ITEMCTA",SB1->B1_ITEMCC)
		oModelSC1G:LoadValue("C1_CLVL",SB1->B1_CLVL)
		
		For nX := 1 To Len(aCTBEnt)
			oModelSC1G:LoadValue("C1_EC"+aCTBEnt[nX]+"CR",SB1->&("B1_EC"+aCTBEnt[nX]+"CR"))
			oModelSC1G:LoadValue("C1_EC"+aCTBEnt[nX]+"DB",SB1->&("B1_EC"+aCTBEnt[nX]+"DB"))
		Next nX
	EndIf
	cProduto := IIf(cProduto == Nil,&(ReadVar()),cProduto)
	RestArea(aArea)
Return (lRetorno)

//--------------------------------------------------------------------
/*/{Protheus.doc} C110Valid()
Tem como objetivo efetuar a validacao da quantidade
@author Leonardo Bratti
@since 25/09/2017
@version 1.0
@return lRetorno
/*/
//--------------------------------------------------------------------
Function C110Valid()
	Local oModel     := FWModelActive()
	Local oModelSC1G := oModel:GetModel("SC1DETAIL")
	Local aArea     := GetArea()
	Local cProduto	:= ""
	Local nQuant	:= 0
	Local lRetorno  := .T.
	
	If ( oModel:GetOperation() == 4 )
		dbSelectArea("SC1")                                      
		dbSetOrder(2)
			If ( oModelSC1G:GetValue("C1_QUJE") > oModelSC1G:GetValue("C1_QUANT") )
				Help(" ",1,"A110MAIO")
				lRetorno := .F.
			Else
				lRetorno := CanAltSC(oModelSC1G)
			EndIf
	EndIf
Return(lRetorno)

//--------------------------------------------------------------------
/*/{Protheus.doc} C110SegUm()
Valida e trata a segunda UM
@author Leonardo Bratti
@since 25/09/2017
@version 1.0
@return lRetorno
/*/
//--------------------------------------------------------------------
Function C110SegUm()
	Local oModel     := FWModelActive()
	Local oModelSC1G := oModel:GetModel("SC1DETAIL")
	Local cCampo:=Alltrim(ReadVar()),nQuant:=0,cProduto:=""
	Local lMudou:=.F.
	Local cAlias:=Alias(),nOrder:=IndexOrd(),nRecno:=Recno()
	Local nOrdSB1:=SB1->(IndexOrd()),nRecSB1:=SB1->(Recno())	
	Local lRet    := .T.	
	
	// Caso esteja no codigo do produto, obtem o produto
	If cCampo == "M->C1_PRODUTO"
		cProduto:= oModelSC1G:GetValue("C1_PRODUTO")
	Else
		nQuant:=&(ReadVar())
		cProduto:= oModelSC1G:GetValue("C1_PRODUTO")
	Endif
	
	dbSelectArea("SB1")
	dbSetOrder(1)
	If dbSeek(xFilial("SB1")+cProduto)
		// Altera campo da Quantidade na Segunda UM
		If cCampo == "M->C1_QUANT"
				oModelSC1G:LoadValue("C1_QTSEGUM",ConvUm(SB1->B1_COD,nQuant,oModelSC1G:GetValue("C1_QTSEGUM"),2))
				lMudou:=.T.
			// Altera campo da Quantidade na Primeira UM
		ElseIf cCampo == "M->C1_QTSEGUM"
			If (&("M->C1_QTSEGUM") # oModelSC1G:GetValue("C1_QTSEGUM"))
				oModelSC1G:LoadValue("C1_QUANT",ConvUm(SB1->B1_COD,oModelSC1G:GetValue("C1_QUANT"),nQuant,1))
				lMudou:=.T.
			EndIf
			// Altera campo da Quantidade na Segunda UM ou na Primeira UM
		ElseIf cCampo == "M->C1_PRODUTO"
			If !Empty(oModelSC1G:GetValue("C1_QUANT"))
				oModelSC1G:LoadValue("C1_QTSEGUM",ConvUm(SB1->B1_COD,oModelSC1G:GetValue("C1_QUANT"),oModelSC1G:GetValue("C1_QTSEGUM"),2))
			ElseIf !Empty(oModelSC1G:GetValue("C1_QTSEGUM"))
				oModelSC1G:LoadValue("C1_QUANT",ConvUm(SB1->B1_COD,oModelSC1G:GetValue("C1_QUANT"),oModelSC1G:GetValue("C1_QTSEGUM"),1))
				lMudou:=.T.
			EndIf
		EndIf
		// Zera total qdo mudou quantidade
		If lMudou
			oModelSC1G:LoadValue("C1_TOTAL",0)
		EndIf
	EndIF
	If !Empty(cAlias)
		dbSelectArea(cAlias)
		dbSetOrder(nOrder)
		dbGoto(nRecno)
	EndIf
	
	SB1->(dbSetOrder(nOrdSB1))
	SB1->(dbGoto(nRecSB1))

Return .T.

//--------------------------------------------------------------------
/*/{Protheus.doc} C110GValid()
Validacao na digitacao das quantidades na grade
@author Leonardo Bratti
@since 25/09/2017
@version 1.0
@return lRetorno
/*/
//--------------------------------------------------------------------
Function C110GValid()
	Local lRet := .T.
	Local uReadVar := &(ReadVar())
	Local cProduto   := PAD(ograde:GetNameProd(ograde:cprodref,ograde:ogetdados:obrowse:nat,ograde:ogetdados:obrowse:ncolpos),Len(SC1->C1_PRODUTO))

	dbSelectArea("SB1")
	dbSetOrder(1)
	MsSeek(xFilial("SB1")+cProduto)
	
	cDescri := SB1->B1_DESC
	Do Case
		Case !SB1->(Found())
			lRet := .F.
			Help(" ",1,"C1_PRODUTO")
		Case SB1->B1_CONTRAT == "S"
			lRet := .F.
			Help(" ",1,"A110CONTR")
		Case SB1->B1_SOLICIT =="S" .And. GetMv("MV_RESTSOL")=="S" .And. !C110Restr(cProduto,UsrRetGrp(),RetCodUsr())
			lRet := .F.
	EndCase
	
	If lRet
		If oGrade:cCpo == "C1_DATPRF"
			nLinha  := oGrade:oGetdados:oBrowse:Nat
			nColuna := oGrade:oGetdados:oBrowse:nColpos
			nposQuant:=aScan(ograde:acposCtrlGrd,{|x| AllTrim(x[1])=="C1_QUANT"})
			nqtd:=oGrade:aColsGrade[oGrade:nPosLinO, nlinha, ncoluna, nposQuant]
			If nQtd==0
				lRet:=.F.
				Help(' ',1,'A120DATPRF')
			Else
				lRet := A110DtNec()
			EndIf
		ElseIf oGrade:cCpo $ "C1_QUANT/C1_QTSEGUM"
			nLinha    := oGrade:oGetdados:oBrowse:Nat
			nColuna := oGrade:oGetdados:oBrowse:nColpos
			nposDatPrf:=aScan(ograde:acposCtrlGrd,{|x| AllTrim(x[1])=="C1_DATPRF"})
			nposQuant:=aScan(ograde:acposCtrlGrd,{|x| AllTrim(x[1])=="C1_QUANT"})
			
			If Empty(uReadVar)
				oGrade:aColsGrade[oGrade:nPosLinO, nlinha, ncoluna, nposDatPrf] := Ctod("")
			ElseIf Empty(oGrade:aColsGrade[oGrade:nPosLinO, nlinha, ncoluna, nposDatPrf])
				oGrade:aColsGrade[oGrade:nPosLinO, nlinha, ncoluna, nposDatPrf] := CriaVar("C1_DATPRF", .T.)
			EndIf
			If oGrade:cCpo $"C1_QTSEGUM"
			
				oGrade:aColsGrade[oGrade:nPosLinO][nlinha][ncoluna][nposQuant]:= ConvUM(cProduto,0,&(ReadVar()),1)
			
			Endif
		
		EndIf 
		
	Endif
Return(lRet)

//--------------------------------------------------------------------
/*/{Protheus.doc} C110Restr()
Validacao para controle de solicitantes
@author Leonardo Bratti
@since 25/09/2017
@version 1.0
@return lRetorno
/*/
//--------------------------------------------------------------------
Function C110Restr(cProduto,aGrupo,cUser,lHelp)
	Local lRet := .F.
	If PutByAps()
		lRet := .T.
	ElseIf !SuperGetMv("MV_APROVSC",.F.,.F.)
		If l110Auto .And. IsIntegTop(,.T.)
			lRet := .T.
		Else
			lRet := MaVldSolic(cProduto,aGrupo,cUser,lHelp)
		Endif
	Else
		lRet := .T.
	Endif
Return lRet

//--------------------------------------------------------------------
/*/{Protheus.doc} C110QtdGra()
Faz tratamento de grade na digitacao de quantidades 
@author Leonardo Bratti
@since 25/09/2017
@version 1.0
@return lRetorno
/*/
//--------------------------------------------------------------------
Function C110QtdGra()
	Local oModel     := FWModelActive()
	Local oModelSC1G := oModel:GetModel("SC1DETAIL")
	Local cCpoName	:= StrTran(ReadVar(),"M->","")
	Private aCols   := oModelSC1G:GetOldData()[2]
	Private aHeader := oModelSC1G:GetOldData()[1]
	lGatilha := If(ValType(lGatilha) == "L",lGatilha,.T.) // .T.=Permite preencher aCols /  .F.=Executando via VldHead()  
	
	If lGatilha .And. lGrade .And. !Empty(oModelSC1G:GetValue("C1_PRODUTO"))
		oGrade:cProdRef	:= oModelSC1G:GetValue("C1_PRODUTO")
		oGrade:nPosLinO	:= oModelSC1G:GetLine()
		If oGrade:Show(cCpoName)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza a quantidade do acols original                                 ³
			//³ATENCAO: a variavel nQtdInformada foi alimentada dentro do objeto com   ³
			//³         ReadVar(), mas o programador pode alimentala quando desejar.   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DO CASE
				CASE "C1_QUANT" $ cCpoName
					oGrade:nQtdInformada:=oGrade:SomaGrade("C1_QUANT",oGrade:nPosLinO,oGrade:nQtdInformada)
					oModelSC1G:LoadValue("C1_QUANT",oGrade:nQtdInformada)	
					oGrade:nQtdInformada := 0
					oGrade:nQtdInformada := oGrade:SomaGrade("C1_QTSEGUM",oGrade:nPosLinO,oGrade:nQtdInformada)
					oModelSC1G:LoadValue("C1_QTSEGUM",oGrade:nQtdInformada)
					oModelSC1G:LoadValue("C1_DATPRF",DDATABASE)	                         
				CASE "C1_QTSEGUM" $ cCpoName 
			   			oGrade:nQtdInformada:=oGrade:SomaGrade("C1_QTSEGUM",oGrade:nPosLinO,oGrade:nQtdInformada)
			   			oModelSC1G:LoadValue("C1_QTSEGUM",oGrade:nQtdInformada)
						oGrade:nQtdInformada:= 0
						oGrade:nQtdInformada:= oGrade:SomaGrade("C1_QUANT",oGrade:nPosLinO,oGrade:nQtdInformada)
						oModelSC1G:LoadValue("C1_QUANT",oGrade:nQtdInformada)	
						oModelSC1G:LoadValue("C1_DATPRF",DDATABASE)	   
			END CASE
		EndIf
	EndIf
Return( oModel:GetOperation() <> 5  )

//--------------------------------------------------------------------
/*/{Protheus.doc} C110DtNec()
Rotina de validacao da data da necessidade
@author Leonardo Bratti
@since 25/09/2017
@version 1.0
@return lRetorno
/*/
//--------------------------------------------------------------------
Function C110DtNec(dNeces)

Local lRetorno  := .T.
Local lDataNec  := ExistBlock("MT110DTN")
DEFAULT dNeces	:= &(ReadVar())

lGatilha := If(ValType(lGatilha) == "L",lGatilha,.T.) // .F.=Executando via VldHead()

If lGatilha .And. !l110Auto .And. !Empty( dNeces ) .And. dNeces < dDataBase

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada para validar a data da necessidade da SC              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lDataNec 
	 	lRetorno := Execblock("MT110DTN",.F.,.F.)
	Else
	 	lRetorno := ( Aviso(STR0037,STR0036,{STR0038,STR0039},1,,1) == 1 ) 
   	EndIf
EndIf
Return(lRetorno)

//--------------------------------------------------------------------
/*/{Protheus.doc} C110Numero()
Valida o numero da solicitação
@author Leonardo Bratti
@since 25/09/2017
@version 1.0
@return lRetorno
/*/
//--------------------------------------------------------------------
Function C110Numero()
	Local oModel     := FWModelActive()
	Local oModelSC1 := oModel:GetModel("SC1MASTER")
	Local aArea 	:= GetArea()
	Local lRet		:= .T.
	Local lPrjCni := If(FindFunction("ValidaCNI"),ValidaCNI(),.F.)
	Local cFilSC1	:= xFilial("SC1")
	Local cNumSC  := oModelSC1:GetValue("C1_NUM")
	If Empty(cNumSC)		
			Help(" ",1,"VAZIO")
			lRet := .F.
	Else
		dbSelectArea("SC1")
		dbSetOrder(1)
		If MsSeek( cFilSC1+cNumSC)		
				Help(" ",1,"A11001")
				lRet := .F.
		EndIf       
		
		If lPrjCni
			//-- Integracao TOTVS APS
				lRet := TAPSVldNum(cNumSC)
			EndIf
		EndIf
RestArea(aArea)
Return lRet

//--------------------------------------------------------------------
/*/{Protheus.doc} C110FilEnt()
Verifica a existencia da Filial para Entrega da SC em SM0.
@author Leonardo Bratti
@since 27/09/2017
@version 1.0
@return lRetorno
/*/
//--------------------------------------------------------------------
Function C110FilEnt()
	Local oModel     := FWModelActive()
	Local oModelSC1  := oModel:GetModel("SC1MASTER")
	Local aArea	   := GetArea()
	Local lRet 	   := .T.
	Local aAreaSM0   := SM0->(GetArea())
	Local lPrjCni    := If(FindFunction("ValidaCNI"),ValidaCNI(),.F.)
	Local cFilialEnt := oModelSC1:GetValue("C1_FILENT")
	
	lGatilha := If(ValType(lGatilha) == "L",lGatilha,.T.) // .T.=Permite preencher aCols /  .F.=Executando via VldHead() 
	
	if lPrjCni
		Do Case      
			Case !Empty(cFilialEnt) .And. Empty(xFilial("SC7"))  //A filial de entrega deve ser compativel com o modo de compartilhamento do SC7
				Help(" ",1,"FILENTC")
				lRet		:= .T.
			Case Empty(cFilialEnt) .And. Empty(xFilial("SC7")) 
				lRet := .T.
			Case Empty(cFilialEnt).And.!Empty(xFilial("SC7"))
				Help(" ",1,"FILENTE")
				lRet := .F.
			OtherWise
				dbSelectArea("SM0")
				dbSetOrder(1)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Procura pelo Numero da Empresa e Filial para Entrega.        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !MsSeek(SUBS(cNumEmp,1,2)+cFilialEnt)
					Help(" ",1,"C1_FILENT")
					lRet := .F.
				EndIf
				If lRet .And. lGatilha
					If MaFisFound("NF")
						MaFisAlt("NF_UFDEST",SM0->M0_ESTENT)
					EndIf
				EndIf
		EndCase      
	Else
		Do Case
			Case FWModeAccess(aArea[1]) == "E" .And. FWModeAccess("SC7") == "C"  //A filial de entrega deve ser compativel com o modo de compartilhamento do SC7
				Help(" ",1,"FILENTC")
				lRet		:= .T.
			Case FWModeAccess(aArea[1]) == "C" .And. FWModeAccess("SC7") == "C" 
				lRet := .T.
			Case FWModeAccess(aArea[1]) == "C" .And. !FWModeAccess("SC7") == "E"
				Help(" ",1,"FILENTE")
				lRet := .F.
			OtherWise
				dbSelectArea("SM0")
				dbSetOrder(1)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Procura pelo Numero da Empresa e Filial para Entrega.        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !MsSeek(SUBS(cNumEmp,1,2)+cFilialEnt)
					Help(" ",1,"C1_FILENT")
					lRet := .F.
				EndIf
				If lRet .And. lGatilha
					If MaFisFound("NF")
						MaFisAlt("NF_UFDEST",SM0->M0_ESTENT)
					EndIf
				EndIf
		EndCase      
	EndIf
	
	RestArea(aAreaSM0)
	RestArea(aArea)
Return lRet

//--------------------------------------------------------------------
/*/{Protheus.doc} C110Rat()
Tela de rateio da solicitação de compras
@author Leonardo Bratti
@since 27/09/2017
@version 1.0
@return lRetorno
/*/
//--------------------------------------------------------------------
Function C110Rat(oViewPai)
	Local oStruSCXR := FWFormStruct(2,'SCX')
	Local oStruSCXI  := FWFormViewStruct():New()
	Local oStruSCXI2 := FWFormViewStruct():New()
	Local oView := Nil
	Local oExecView := FWViewExec():New()
	Local oModel:= oViewPai:GetModel()
	Local lRet := .T.
	 
	oView := FWFormView():New(oViewPai)
	oView:SetModel(oModel)
	oView:SetOperation(oViewPai:GetOperation())	
	
	oStruSCXI:AddField( ;          // Ord. Tipo Desc.
		                   'CI_ITEM' , ; // [01] C Nome do Campo
		                   '01' , ;    // [02] C Ordem
		                   STR0040 , ;     // [03] C Titulo do campo 
		                   ' ', ;      // [04] C Descrição do campo 
		                   {} , ;      // [05] A Array com Help 
		                   'C' , ;     // [06] C Tipo do campo
		                   '@!' , ;    // [07] C Picture
		                   NIL , ;     // [08] B Bloco de Picture Var
		                   '' , ;      // [09] C Consulta F3
		                   .T. , ;     // [10] L Indica se o campo é evitável
		                   NIL , ;     // [11] C Pasta do campo
		                   NIL , ;     // [12] C Agrupamento do campo
		                   Nil , ;     // [13] A Lista de valores permitido do campo (Combo)
		                   Nil , ;     // [14] N Tamanho Máximo da maior opção do combo
		                   ItemInit() , ;  // [15] C Inicializador de Browse
		                   .T. , ;     // [16] L Indica se o campo é virtual
		                   NIL , ;     // [17] C Picture Variável
							 .F.)	      // [18]  L   Indica pulo de linha após o campo
	
	oStruSCXI2:AddField( ;          // Ord. Tipo Desc.
		                   'CI_PCARAT' , ; // [01] C Nome do Campo
		                   '01' , ;    // [02] C Ordem
		                   STR0041 , ;     // [03] C Titulo do campo 
		                   ' ', ;      // [04] C Descrição do campo 
		                   {} , ;      // [05] A Array com Help 
		                   'N' , ;     // [06] C Tipo do campo
		                   PesqPict("SCX","CX_PERC") , ;    // [07] C Picture
		                   NIL , ;     // [08] B Bloco de Picture Var
		                   '' , ;      // [09] C Consulta F3
		                   .F. , ;     // [10] L Indica se o campo é evitável
		                   NIL , ;     // [11] C Pasta do campo
		                   NIL , ;     // [12] C Agrupamento do campo
		                   Nil , ;     // [13] A Lista de valores permitido do campo (Combo)
		                   Nil , ;     // [14] N Tamanho Máximo da maior opção do combo
							 RatearPC() , ;  // [15] C Inicializador de Browse
		                   .F. , ;     // [16] L Indica se o campo é virtual
		                   NIL , ;     // [17] C Picture Variável
							 .F.)	      // [18]  L   Indica pulo de linha após o campo
							 
	oStruSCXI2:AddField( ;          // Ord. Tipo Desc.
		                   'CI_PCRAT' , ; // [01] C Nome do Campo
		                   '02' , ;    // [02] C Ordem
		                   STR0042 , ;     // [03] C Titulo do campo 
		                   ' ', ;      // [04] C Descrição do campo 
		                   {} , ;      // [05] A Array com Help 
		                   'N' , ;     // [06] C Tipo do campo
		                   PesqPict("SCX","CX_PERC") , ;    // [07] C Picture
		                   NIL , ;     // [08] B Bloco de Picture Var
		                   '' , ;      // [09] C Consulta F3
		                   .F. , ;     // [10] L Indica se o campo é evitável
		                   NIL , ;     // [11] C Pasta do campo
		                   NIL , ;     // [12] C Agrupamento do campo
		                   Nil , ;     // [13] A Lista de valores permitido do campo (Combo)
		                   Nil , ;     // [14] N Tamanho Máximo da maior opção do combo
							 RateadoPC() , ;  // [15] C Inicializador de Browse
		                   .T. , ;     // [16] L Indica se o campo é virtual
		                   NIL , ;     // [17] C Picture Variável
							 .F.)	      // [18]  L   Indica pulo de linha após o campo

							 
	oView:AddField( 'VIEW_SCXI', oStruSCXI,  'SCXMASTER' )
	oView:AddField( 'VIEW_SCXI2', oStruSCXI2,  'SCXMASTER1' )
	oView:AddGrid('VIEW_SCXG' ,oStruSCXR,'SCXDETAIL', , )
	
	oView:CreateHorizontalBox( 'BOXITEM', 14)
	oView:CreateVerticalBox( 'BOXL'       , 60    ,'BOXITEM' )
	oView:CreateVerticalBox( 'BOXM'       , 40    ,'BOXITEM' )
	
	oView:CreateHorizontalBox( 'BOXRAT', 86)
	oView:SetOwnerView('VIEW_SCXG','BOXRAT')
	oView:SetOwnerView('VIEW_SCXI','BOXL')	
	oView:SetOwnerView('VIEW_SCXI2','BOXM')	
	 
	oView:AddIncrementField('VIEW_SCXG' , 'CX_ITEM' )
	oView:EnableTitleView('VIEW_SCXG' , STR0043 )
	
	oStruSCXR:AddGroup( 'GRUPO01', STR0044, '', 2 )
	oStruSCXR:SetProperty( '*' , MVC_VIEW_GROUP_NUMBER, 'GRUPO01' )	
	
	
	oView:SetViewCanActivate({|oView| AddBtnRat(oView)})	
	//aadd(aButtons,{'AUTOM',,"Rateio",OemToAnsi("Escolha de Rateio Pre-Configurado")})
	
	oStruSCXR:RemoveField( 'CX_FILIAL' )
	oStruSCXR:RemoveField( 'CX_SOLICIT' )
	oStruSCXR:RemoveField( 'CX_ITEMSOL' )
	//Proteção para execução com View ativa.
	If oModel != Nil .And. oModel:isActive()
	  oExecView:setModel(oModel)
	  oExecView:setView(oView)
	  oExecView:setTitle(STR0045)
	  oExecView:setOperation(oViewPai:GetOperation())
	  oExecView:setReduction(65)
	  oExecView:SetCloseOnOk({|| ConfirmRat()})
	  oExecView:setButtons({{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.T.,STR0095},{.T.,STR0096},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil}})
	  oExecView:SetCancel({|| CancelRat()})
	  oExecView:openView(.F.)

	  If oExecView:getButtonPress() == VIEW_BUTTON_OK
	    lRet := .T.
	  Endif
	  
	EndIf 
Return lRet

//--------------------------------------------------------------------
/*/{Protheus.doc} ItemInit()
Inicializador do codigo do Item na tela de rateio
@author Leonardo Bratti
@since 29/09/2017
@version 1.0
@return lRetorno
/*/
//--------------------------------------------------------------------
Static Function ItemInit()
	Local oModel     := FWModelActive()
	Local oModelSC1G := oModel:GetModel("SC1DETAIL")
	Local oModelSCXI := oModel:GetModel("SCXMASTER")

	 oModelSCXI:LoadValue("CI_ITEM",oModelSC1G:GetValue("C1_ITEM"))	
Return oModelSC1G:GetValue("C1_ITEM")

//--------------------------------------------------------------------
/*/{Protheus.doc} ItemLoad()
Carrega o codigo do na tela de rateio
@author Leonardo Bratti
@since 29/09/2017
@version 1.0
@return lRetorno
/*/
//--------------------------------------------------------------------
Static Function ItemLoad()
	Local oModel     := FWModelActive()
	Local oModelSC1G := oModel:GetModel("SC1DETAIL")
	Local aLoad := {}
	
	aAdd(aLoad, {oModelSC1G:GetValue("C1_ITEM")}) //dados
	aAdd(aLoad, 1) //recno
		 	
Return aLoad
//--------------------------------------------------------------------
/*/{Protheus.doc} PLoad()
Carrega a quantidade que falta ratear
@author Leonardo Bratti
@since 27/09/2017
@version 1.0
@return lRetorno
/*/
//--------------------------------------------------------------------
Static Function PLoad()
	aLoad := {{0 ,0} , 0} 	
Return aLoad

//--------------------------------------------------------------------
/*/{Protheus.doc} PMSLoad()
Inicializador do modelo de projeto
@author Luiz Henrique Bourscheid
@since 28/11/2017
@version 1.0
@return lRetorno
/*/
//--------------------------------------------------------------------
Static Function PMSLoad()
	aLoad := {{0 ,0} , 0}
Return aLoad

//----------------------------------------------------------------------
/*/{Protheus.doc} C110IniLoj()
Valida loja e fornecedor
@author Leonardo Bratti
@since 02/10/2017
@version 1.0
@return .T.
/*/
//----------------------------------------------------------------------
Function C110IniLoj()
	Local oModel      := FWModelActive()
	Local oModelSC1G  := oModel:GetModel("SC1DETAIL")
	Local cProduto    := oModelSC1G:getValue("C1_PRODUTO")
	Local cForn       := oModelSC1G:getValue("C1_FORNECE")
	Local cLojaM      := oModelSC1G:getValue("C1_LOJA")
	Local aArea       := GetArea()
	Local cLoja		 := Space(2)
	Local lRetorno	 := .T.
	lGatilha := If(ValType(lGatilha) == "L",lGatilha,.T.) // .T.=Permite preencher aCols /  .F.=Executando via VldHead() 
	
	dbSelectArea("SA2")
	If !Empty(cForn)
		If Empty(cLojaM) .And. lGatilha 
	       If xFilial("SA2") == SA2->A2_FILIAL .And. SA2->A2_COD == cForn .And. SA2->A2_MSBLQL <> '1'
		    	cLoja:= SA2->A2_LOJA				    	
		    Else
		    	cLoja:= ""
		    	//Help( , , 'Help', ,"O fornecedor se encontra bloqueado para o uso.", 1, 0 )
		    	lRetorno := ExistCpo("SA2",cForn+SA2->A2_LOJA)
	 	    EndIf		   
			SA2->(dbSetOrder(1))
			SA2->(MsSeek(xFilial("SA2")+cForn+cLoja))
			If SA2->(Found()) .And. SA2->A2_MSBLQL <> '1'
				oModelSC1G:LoadValue("C1_LOJA",SA2->A2_LOJA)
				lRetorno := .T.
			EndIf
		Else
	        If xFilial("SA2") == SA2->A2_FILIAL .And. SA2->A2_COD == cForn 
		    	oModelSC1G:LoadValue("C1_LOJA",SA2->A2_LOJA)
			 EndIf		
			lRetorno := ExistCpo("SA2",cForn+oModelSC1G:getValue("C1_LOJA"))
		Endif
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Faz a Consistencia entre do Fornecedor Canal do Produto               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SB1")
	dbSetOrder(1)
	If !(Empty(cForn)) .And. lRetorno .And. ( MsSeek(xFilial("SB1")+cProduto) )
		If  SB1->B1_MONO=="S" 
			If (SB1->B1_PROC != cForn)
				Help(" ",1,"A110CANAL")
				lRetorno := .F.
			Else
				If ( nPLoja > 0 )
				oModelSC1G:LoadValue("C1_LOJA",SB1->B1_LOJPROC)
				EndIf
			EndIf
		EndIf
	EndIf
	RestArea(aArea)
Return lRetorno   
//----------------------------------------------------------------------
/*/{Protheus.doc} C110ChkLoj()
Rotina de avaliacao do fornecedor canal  
@author Leonardo Bratti
@since 21/07/2017
@version 1.0
@return .T.
/*/
//----------------------------------------------------------------------
Function C110ChkLoj()
	Local oModel      := FWModelActive()
	Local oModelSC1G  := oModel:GetModel("SC1DETAIL")
	Local cProduto    := oModelSC1G:getValue("C1_PRODUTO")
	Local cForn       := oModelSC1G:getValue("C1_FORNECE")
	Local cLojaM      := oModelSC1G:getValue("C1_LOJA")


	Local lRetorno  := .T.
	
	lRetorno := (ExistCpo("SA2",cForn+cLojaM))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Faz a Consistencia entre a Loja do Fornecedor Canal do Produto              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SB1")
	dbSetOrder(1)
	If !(Empty(cForn)) .And. lRetorno .And. ( MsSeek(xFilial("SB1")+cProduto) )
		If ( SB1->B1_MONO=="S" .And. SB1->B1_LOJPROC != cLojaM)
			Help(" ",1,"A110CANAL")
			lRetorno := .F.
		EndIf
	EndIf
	
	Return lRetorno
	

//----------------------------------------------------------------------
/*/{Protheus.doc} AddButtons(oView)
Adiciona botões na view
@author Leonardo Bratti
@since 02/10/2017
@version 1.0
@return .T.
/*/
//----------------------------------------------------------------------

Function AddButtons(oView)
	Local nOp := oView:GetModel():GetOperation()
	
	oView:aUserButtons := {}
	
	If nOp == MODEL_OPERATION_VIEW
		oView:AddUserButton(STR0046,"FILTRO",{|| C110Track()})
	EndIf
	
	If IntePms()	// Se usa PMS integrado com o ERP	
		bPmsDlgSC	 := {||C110PmsDlg(oView, nOp, FwFldGet("C1_NUM"))}
		oView:AddUserButton(STR0047,"FILTRO",{|| Eval(bPmsDlgSC)})
	EndIf
	
	oView:AddUserButton(STR0048,"FILTRO",{|| C110ComView()})
	
	oView:AddUserButton(STR0049,"FILTRO",{|oView| C110Rat(oView)})
	
	If RemoteType() == 1
		oView:AddUserButton(STR0050,"FILTRO",{|| ExptEx()})	
	EndIf
	
	If MtExistDBM('SC',SC1->C1_NUM,,,.F.)
		oView:AddUserButton(STR0051,"FILTRO",{ || LogAprov()})	
	Endif
	
	oView:AddUserButton(STR0052,"FILTRO",{|| C110LegIt()})	
	
Return .T.

//----------------------------------------------------------------------
/*/{Protheus.doc} AddBtnRat(oView)
Adiciona botões na modal de rateio
@author Leonardo Bratti
@since 02/10/2017
@version 1.0
@return .T.
/*/
//----------------------------------------------------------------------

Function AddBtnRat(oView)
	Local nOp := oView:GetModel():GetOperation()
	
	oView:aUserButtons := {}
	
	If nOp == MODEL_OPERATION_UPDATE .Or. nOp == MODEL_OPERATION_INSERT
		oView:AddUserButton(STR0053,"AUTOM",{|| AdmRatExt(oView:GetModel("SCXDETAIL"):GetOldData()[1] ,oView:GetModel("SCXDETAIL"):GetOldData()[2] ,{ |x,y,z,w| C110CarCC(x,y,@z,w) }) })
	//	oView:AddUserButton("Cancelar","FILTRO",{|oView| CancelRat(oView)})
	EndIf
		
Return .T.

//----------------------------------------------------------------------
/*/{Protheus.doc} C110Track()
Cria o tracker para a solicitação de compra
@author Leonardo Bratti
@since 02/10/2017
@version 1.0
@return .T.
/*/
//----------------------------------------------------------------------
Static Function C110Track()
	Local oModel      := FWModelActive()
	Local oModelSC1G  := oModel:GetModel("SC1DETAIL")	
	Local cItem       := oModelSC1G:getValue("C1_ITEM")
	Local cNum        := oModelSC1G:getValue("C1_NUM")
	Local aEnt        := {}
	Local lPrjCni     := If(FindFunction("ValidaCNI"),ValidaCNI(),.F.)
	Local cKey        := xFilial("SC1") + cNum
	Local nLoop       := 0    	
	Private aCols   := oModelSC1G:GetOldData()[2]                
	    
	if lPrjCni
		cKey     := "" 		
		If Empty(xFilial("SC1")) .And. Empty(xFilial("SC7")) .And. Empty(xFilial("SC8")) .And. ExistBlock("TrkFilEn")
			cKey:= cNum
		Else
			cKey:= xFilial("SC1") + cNum
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega os itens para rastreamento          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nLoop := 1 To Len( aCols )
		AAdd( aEnt, { "SC1", cKey + cItem } )
	Next nLoop
	
	MaTrkShow( aEnt )

Return( .T. )

//----------------------------------------------------------------------
/*/{Protheus.doc} C110ComView()
Cria uma tela de consulta de historico dos produtos
@author Leonardo Bratti
@since 02/10/2017
@version 1.0
@return .T.
/*/
//----------------------------------------------------------------------
Static Function C110ComView()
	Local oModel      := FWModelActive()
	Local oModelSC1G  := oModel:GetModel("SC1DETAIL")	
	Local cItem       := oModelSC1G:getValue("C1_PRODUTO")
	
	If !AtIsRotina("MACOMVIEW")
		If !Empty(cItem)
			MaComView(cItem)
		EndIf
	EndIf
Return

//----------------------------------------------------------------------
/*/{Protheus.doc} ExptEx()
Exporta a solitação para o excel
@author Leonardo Bratti
@since 02/10/2017
@version 1.0
@return .T.
/*/
//----------------------------------------------------------------------
Static Function  ExptEx()
	Local oModel      := FWModelActive()
	Local oModelSC1G  := oModel:GetModel("SC1DETAIL")	
	Local cNum        := oModelSC1G:getValue("C1_NUM")
	Local dEmissao    := oModelSC1G:getValue("C1_EMISSAO")
	Local cFilEnt     := oModelSC1G:getValue("C1_FILENT")	
	Local cSolic      := oModelSC1G:getValue("C1_SOLICIT")
	Private aCols   := oModelSC1G:GetOldData()[2]  
	Private aHeader := oModelSC1G:GetOldData()[1]
	
	Eval({|| DlgToExcel({{"CABECALHO","",{RetTitle("C1_NUM") ,RetTitle("C1_SOLICIT"),RetTitle("C1_EMISSAO"),RetTitle("C1_FILENT")},{cNum,cSolic ,dEmissao,cFilEnt}},{"GETDADOS","",aHeader,aCols}})})
Return

//----------------------------------------------------------------------
/*/{Protheus.doc} LogAprov()
Exibe o log de aprovação da DBM
@author Leonardo Bratti
@since 06/10/2017
@version 1.0
@return .T.
/*/
//----------------------------------------------------------------------
Static Function  LogAprov()
	Local oModel      := FWModelActive()
	Local oModelSC1G  := oModel:GetModel("SC1DETAIL")	
	Local aAreaSC1 := SC1->(GetArea())
	Local nOp         := oModel:GetOperation()
	Private n       := oModelSC1G:GetLine()
	Private aCols   := oModelSC1G:GetOldData()[2]  
	Private aHeader := oModelSC1G:GetOldData()[1]	
	// Não retirar o seek a função do frame perde o posicionamento na SC1
	SC1->(dbSeek(xFilial("SC1")+FwFldGet("C1_NUM"))) 
		
	Eval({|| a120Posic("SC1",SC1->(recno()),nOp,"SC")})
	RestArea(aAreaSC1)
Return

//----------------------------------------------------------------------
/*/{Protheus.doc} C110LegIt()
Exibe uma janela contendo a legenda do tipo de compra nos itens
@author Leonardo Bratti
@since 09/10/2017
@version 1.0
@return .T.
/*/
//----------------------------------------------------------------------
Function C110LegIt()
Local cLeg:= ""
Local aCores     := {}

aAdd(aCores,{"BR_BRANCO",STR0054})

DbSelectArea("DHK")
DHK->(DbSetOrder(2))
If DHK->(DbSeek(xFilial("DHK")))
	While !DHK->(Eof())  .And. DHK->DHK_FILIAL == xFilial("DHK")
		If DHK->DHK_ATIVO == '1' .And. !Empty(DHK->DHK_SOLCOM)
			cLeg:= x3CboxToArray("DHK_LEGEND")[1][Val(DHK->DHK_LEGEND)]
			cLeg := "BR_"+SubStr(cLeg,At('-',cLeg)+2)
			// Ajuste para selecionar o bitmap de cor para o MI
			cLeg := C110CLeg(cLeg)
			aAdd(aCores,{cLeg,DHK->DHK_DESCR})
		Endif
		DHK->(DbSkip())
	EndDo
Endif

BrwLegenda(STR0055,STR0056,aCores)

Return
//----------------------------------------------------------------------
/*/{Protheus.doc} C110CLeg()
Função que converte o texto de bitmap da legenda quando o ambiente for MI
@author Leonardo Bratti
@since 09/10/2017
@version 1.0
@return .T.
/*/
//----------------------------------------------------------------------
Function C110CLeg(cBitmap)
Local cTexto := cBitmap

cTexto := STRTRAN(cTexto,"AMARILLO","AMARELO")
cTexto := STRTRAN(cTexto,"PLOMO","CINZA")
cTexto := STRTRAN(cTexto,"NARANJJA","LARANJA")
cTexto := STRTRAN(cTexto,"MARRON","MARROM")
cTexto := STRTRAN(cTexto,"AMARILLO","AMARELO")
cTexto := STRTRAN(cTexto,"ROJO","VERMELHO")
cTexto := STRTRAN(cTexto,"ROSADO","PINK")
cTexto := STRTRAN(cTexto,"NEGRO","PRETO")
cTexto := STRTRAN(cTexto,"YELLOW","AMARELO")
cTexto := STRTRAN(cTexto,"BLUE","AZUL")
cTexto := STRTRAN(cTexto,"GRAY","CINZA")
cTexto := STRTRAN(cTexto,"ORANGE","LARANJA")
cTexto := STRTRAN(cTexto,"BROWN","MARROM")
cTexto := STRTRAN(cTexto,"GREEN","VERDE")
cTexto := STRTRAN(cTexto,"RED","VERMELHO")
cTexto := STRTRAN(cTexto,"BLACK","PRETO")

Return cTexto

//----------------------------------------------------------------------
/*/{Protheus.doc} SetC1Num()
Função que inicializa o numero da solicitação
@author Leonardo Bratti
@since 09/10/2017
@version 1.0
@return .T.
/*/
//----------------------------------------------------------------------
Static Function SetC1Num()
	Local oModel      := FWModelActive()
	Local oModelSC1   := oModel:GetModel("SC1MASTER")	
	Local cNumSC      := oModelSC1:getValue("C1_NUM")
		
	oModelSC1:LoadValue("C1_NUM",cNumSC)

Return .T.

//----------------------------------------------------------------------
/*/{Protheus.doc} AglutGrSC1()
Ajusta a socilitação aglutinando a grade de produtos
@author Leonardo Bratti
@since 21/10/2017
@version 1.0
@return .T.
/*/
//----------------------------------------------------------------------
Function AglutGrSC1(oModel)
	Local lRet 	   := .T.
	Local aColsNew   := {}
	Local oModelSC1G := oModel:getModel("SC1DETAIL")
	Local oModelSCXG := oModel:getModel("SCXDETAIL")
	Local aHeader    := oModelSC1G:aHeader
	Local nX         := 0
	Local nY         := 0
	Local nZ         := 0
	Local aLoad      := {}
	Local nTamAnt    := oModelSC1G:Length()
	Local nTamRat    := 0 
	Local aDadosSCX  := {}
	Local cItemAnt   := ""
	Local cItemNew   := ""
	Local nPRat      := 0
	Local aSaveLines := FWSaveRows()
	

	
	If oModel:GetOperation() == 4
		aColsNew := aColsGrade(oGrade, oModelSC1G:GetOldData()[2], oModelSC1G:GetOldData()[1], "C1_PRODUTO", "C1_ITEM", "C1_ITEMGRD")
		aDados := oModelSC1G:GetData()
		
		For nX := 1 To nTamAnt 
			oModelSC1G:GoLine( nX )	
			cItemNew := oModelSC1G:GetValue("C1_ITEM")			
			If cItemAnt <> cItemNew	.And. !(Empty(oModelSCXG:GetValue("CX_CC")))
				nTamRat  := oModelSCXG:Length()	
				cItemAnt := oModelSC1G:GetValue("C1_ITEM")
				aadd(aDadosSCX ,{cItemAnt , oModelSCXG:GetOldData()[2] })		
			EndIf		
		Next nX
		
		If nTamAnt <> Len(aColsNew)
			For nX := 1 To Len(aColsNew)
				nNewLine := oModelSC1G:AddLine()
				oModelSC1G:GoLine( nNewLine )			
				For nY := 1 To Len(aHeader)
					oModelSC1G:LoadValue(aHeader[nY][2],aColsNew[nX][nY])
				Next nY	
				If nX == 1
					oModelSC1G:LineShift(nX,nNewLine)
					oModelSC1G:GoLine(nNewLine)
					For nY := nTamAnt+1 To 2 Step -1 
						oModelSC1G:GoLine(nY)
						oModelSC1G:DeleteLine(.T.,.T.)				
					Next	
				EndIf				
			Next nX
		Endif		
	
		For nX := 1 To oModelSC1G:Length()
			oModelSC1G:GoLine( nX )
			nPRat := aScan(aDadosSCX,{|x| AllTrim(x[1]) == oModelSC1G:GetValue("C1_ITEM")} )
			If	nPRat > 0 
				For	nY := 1 To Len(aDadosSCX[nPRat][2])
					If nY <> 1
						nNewRat := oModelSCXG:AddLine()
						oModelSCXG:GoLine(nNewRat)
					Else
						oModelSCXG:GoLine(1)	
					EndIf
					For nZ := 1 To Len(oModelSCXG:aHeader)
							oModelSCXG:LoadValue(oModelSCXG:aHeader[nZ][2], aDadosSCX[nPRat][2][nY][nZ])
					Next nZ
				Next nY
			EndIf
		Next nX
	EndIf
	oModelSC1G:GoLine(1)
	FWRestRows( aSaveLines )
Return lRet

//----------------------------------------------------------------------
/*/{Protheus.doc} CanAltSC()
Verifica se a SC pode ser alterada
@author Leonardo Bratti
@since 21/10/2017
@version 1.0
@return .T.
/*/
//----------------------------------------------------------------------
Function CanAltSC(oModelSC1G,nEvento,lHelp,cHelp)
	Local lVldLoja  := AllTrim(Str(SuperGetMv("MV_LJGERSC",,1))) $ "2|3"
	Local lAltSolic := IIF(GetNewPar("MV_ALTSOLI","S")=="S",.T.,.F.)
	Local cCodUser := RetCodUsr()
	Local lRetorno := .T.
	DEFAULT lHelp  := .T.
	DEFAULT cHelp  := ""
	DEFAULT nEvento:= 1
	
	Do Case
	Case SubStr(oModelSC1G:getValue("C1_TX"),1,1)=="R" .And. SubStr(oModelSC1G:getValue("C1_TX"),2,1)<>" "
		lRetorno :=.F.
		If ( lHelp )
			Help(" ",1,"PORTRANS")
		Else
			cHelp := "PORTRANS"
		EndIf
	Case oModelSC1G:getValue("C1_QUJE") >= oModelSC1G:getValue("C1_QUANT") .And. oModelSC1G:getValue("C1_QUJE") > 0
		lRetorno :=.F.
		If ( lHelp )
			Help(" ",1,"A110ALT")
		Else
			cHelp := "A110ALT"
		EndIf
	Case oModelSC1G:getValue("C1_QUJE") > 0 .And. !lAltSolic // Se .F. nao permite que as SC parcialmente entregue sejam alteradas MV_ALTSOLI = N   
		lRetorno :=.F.
		If ( lHelp )
			Help(" ",1,"A110ALT")
		Else
			cHelp := "A110ALT"             
		EndIf
	Case (!Empty(oModelSC1G:getValue("C1_COTACAO")) .And. !SubStr(oModelSC1G:getValue("C1_COTACAO"),1,6)$"IMPORT#XXXXXX") .And. !IsInCallStack("EICSI400") //LGS-25/09/2015
		lRetorno :=.F.
		If ( lHelp )
			Help(" ",1,"A11006")
		Else
			cHelp := "A11006"
		EndIf
	Case nEvento <> 2 .And. (oModelSC1G:getValue("C1_TPOP") == "P" .And. !Empty(oModelSC1G:getValue("C1_OP")))
		lRetorno :=.F.
		If ( lHelp )
			Help("  ",1,"NOPPREVIST")
		Else
			cHelp := "NOPPREVIST"
		EndIf
	Case oModelSC1G:getValue("C1_FLAGGCT") == "1"
		lRetorno := .F.
		If ( lHelp )
			Help( , , 'SIGAGCT', ,STR0057, 1, 0 )
		Else
			cHelp := "SIGAGCT"
		EndIf
	Case oModelSC1G:getValue("C1_TIPO") == 2 .And. !IsInCallStack("MATA113") 
		lRetorno := .F.
		If ( lHelp )
			Help(" ",1,"A113TIPO")
		Else
			cHelp := "A113TIPO"
		EndIf
	Case lVldLoja .And. !Empty(oModelSC1G:getValue("C1_ORCAM"))
		lRetorno := .F.
		If ( lHelp )
			Help( , , 'SIGALOJA', ,STR0058, 1, 0 )
		Else
			cHelp := "SIGALOJA"
		EndIf
	Case !Empty(oModelSC1G:getValue("C1_SCORI"))
		lRetorno := .F.
		If ( lHelp )
			Help( , , 'SIGACOM', ,STR0059, 1, 0 )
		Else
			cHelp := "COMCEN"
		EndIf
	Case !Empty(oModelSC1G:getValue("C1_NUM_SI")) .And. !IsInCallStack("EICSI400") //LGS-25/09/2015
		If ( lHelp )	
			Help(" ",1,"ITEMIMPORT") 
		Else
			cHelp := "ITEMIMPORT"
		EndIf
	EndCase
	
	If lRetorno .And. SuperGetMv("MV_RESTSOL")=="S"
		dbSelectArea("SB1")
		dbSetOrder(1)
		If ( MsSeek(xFilial("SB1")+oModelSC1G:getValue("C1_PRODUTO")) .And. SB1->B1_SOLICIT =="S".And.;
				!A110Restr(oModelSC1G:getValue("C1_PRODUTO"),UsrRetGrp(,cCodUser),cCodUser,lHelp))
			lRetorno := .F.
			cHelp := "A110RESTR"
		EndIf
	EndIf	

Return(lRetorno)

//----------------------------------------------------------------------
/*/{Protheus.doc} VerifGrade()
Verifica se existe grade na solicitação posicionada
@author Leonardo Bratti
@since 31/10/2017
@version 1.0
@return .T.
/*/
//----------------------------------------------------------------------
Function VerifGrade(oModel)
	Local lRet	       := .F.
	Local oModelSC1G	:= oModel:GetModel('SC1DETAIL')
	Local nX			:= 0
	Local aSaveLines := FWSaveRows()
	
	For nX := 1 To oModelSC1G:Length()
		oModelSC1G:GoLine(nX)
		If !(Empty(oModelSC1G:GetValue('C1_ITEMGRD')))
			lRet := .T.
			Exit
		EndIf
	Next nX
	FWRestRows( aSaveLines )
Return lRet

//----------------------------------------------------------------------
/*/{Protheus.doc} RatearPC()
Retorna a quantidade que falta ratear.
@author Leonardo Bratti
@since 31/10/2017
@version 1.0
@return .T.
/*/
//----------------------------------------------------------------------
Function RatearPC()
	Local oModel     := FWModelActive()
	Local oModelSCX  := oModel:GetModel("SCXDETAIL")
	Local oModelSCXI := oModel:GetModel("SCXMASTER1")	
	Local aCols      := oModelSCX:GetOldData()[2]
 	Local nX     := 0
 	Local nPerc  := 0 
 		
	If aCols[1][5] <> 0 
		For nX := 1 To Len(aCols)
			nPerc += aCols[nX][5]			
		Next nX 
	EndIf	  
	oModelSCXI:LoadValue("CI_PCARAT",(100 - nPerc))		
Return CVALTOCHAR(oModelSCXI:GetValue("CI_PCARAT"))

//----------------------------------------------------------------------
/*/{Protheus.doc} RateadoPC()
Retorna a quantidade rateada.
@author Leonardo Bratti
@since 31/10/2017
@version 1.0
@return .T.
/*/
//----------------------------------------------------------------------
Function RateadoPC()
	Local oModel     := FWModelActive()
	Local oModelSCX  := oModel:GetModel("SCXDETAIL")
	Local oModelSCXI := oModel:GetModel("SCXMASTER1")	
	Local aCols      := oModelSCX:GetOldData()[2]
 	Local nX     := 0
 	Local nPerc  := 0 
 		
	If aCols[1][5] <> 0 
		For nX := 1 To Len(aCols)
			nPerc += aCols[nX][5]			
		Next nX 
	EndIf	  
	oModelSCXI:LoadValue("CI_PCRAT",(nPerc))		
Return CVALTOCHAR(oModelSCXI:GetValue("CI_PCRAT"))

//----------------------------------------------------------------------
/*/{Protheus.doc} C110VLSOL()
Função para preparar valiçao do produto X solicitante X entidade contábil
@author Leonardo Bratti
@since 31/10/2017
@version 1.0
@return .T.
/*/
//----------------------------------------------------------------------
Function C110VLSOL()
 	Local oModel     := FWModelActive()
	Local oModelSC1G := oModel:getModel("SC1DETAIL")
	Local oModelSCXG := oModel:getModel("SCXDETAIL")
	Local lRet		   := .T.
	Local lErro 	   := .F.
	Local lAPROVSC   := SuperGetMv("MV_APROVSC",.F.,.F.) .And. SuperGetMv("MV_APRSCEC",.F.,.F.)	
	Local aEC  	   := {}
	Local aCampos    := {}
	Local cProd	   := &(ReadVar())
	Local cItemRat   := ""
	Local nX		   := 0
	Local nY		   := 0
	Local aSaveLines := FWSaveRows()
	
	If lAPROVSC // Solicitação de compra
		aCampos := MTGETFEC("SC1","C1")
		aEC := MTGETVALEC("SC1","C1",oModelSC1G:GetOldData()[1],oModelSC1G:GetOldData()[2],oModelSC1G:GetLine())
	EndIf
	
	If !(Empty(cProd))
		For nX := 1 to len(aCampos)
	 		IF !(empty(aEC[1][nX])) 
	 			If !(MTVLDSOLEC(cProd,aEC[1][nX],aCampos[nX]))
	 				lErro := .T.
	 				oModelSC1G:LoadValue(aCampos[nX] , Criavar(aCampos[nX],.F.))
	 			EndIf 				
	 		EndIf
		Next Nx
	 	If lErro	
	 		Help(' ', 1,'SOLPRODEC')
	 	EndIf
	EndIf
	
	//Zerar variaveis para testar rateio
	lErro 	:= .F.
	aCampos:= {}	

	If lAPROVSC // Solicitação de compra
		If !(Empty(oModelSCXG:GetValue("CX_CC")))
			cItemRat:= FwFldGet("C1_ITEM")
			aCampos := MTGETFEC("SCX","CX")
				
			For nY := 1 to oModelSCXG:length()
				oModelSCXG:Goline(nY)
				If !(oModelSCXG:IsDeleted())
					For nX := 1 to len(aCampos)
						If !(MTVLDSOLEC(cProd, oModelSCXG:GetValue(aCampos[nX]) , aCampos[nX]))
					 		lErro := .T.
					 		exit
					 	EndIF	
				 	Next nX	
				 	If lErro 
						exit
					EndIf
				EndIf			
			Next nY
				
			If lErro
				If oModel:GetOperation() == 3 
					ClearGrid(oModel , "SCXDETAIL")				
					oModelSC1G:LoadValue("C1_RATEIO" , "2")
					Help(' ', 1,'SOLRATEC')
				Else
					Help( , , 'Help', ,STR0060, 1, 0 ) 
			 		lRet := .F.
			 	EndIf
			EndIf			
		EndIf	
	EndIf
	FWRestRows( aSaveLines )
Return lRet


//----------------------------------------------------------------------
/*/{Protheus.doc} C110CarCC()
Carrega as definições de rateio externo
@author Leonardo Bratti
@since 16/11/2017
@version 1.0
@return .T.
/*/
//----------------------------------------------------------------------
Function C110CarCC(aCols, aHeader, cItem, lPrimeiro)
	Local oModel     := FWModelActive()
	Local oModelSC1G := oModel:getModel("SC1DETAIL")
	Local oModelSCXG := oModel:getModel("SCXDETAIL")
	Local aSaveLines := FWSaveRows()
	Local nX         := 0	
	Local lCusto		:= CtbMovSaldo("CTT")
	Local lItem	 	:= CtbMovSaldo("CTD")
	Local lCLVL	 	:= CtbMovSaldo("CTH")
	Local aMT103PRE	:= {}
	Local aEntidades	:= {}
	Local nEnt			:= 0
	Local nDeb			:= 0
	
	If lPrimeiro
		If !(Empty(oModelSCXG:GetValue("CX_CC")))
			If oModel:GetOperation() == 3
				ClearGrid(oModel , "SCXDETAIL")
			Else 
				For nX := 1 To oModelSCXG:length()
					oModelSCXG:GoLine(nX)
					oModelSCXG:DeleteLine()					
				Next nX				
			EndIf
		EndIf			
	Else
		If !(Empty(oModelSCXG:GetValue("CX_CC")))
			nNewLine := oModelSCXG:AddLine()
			oModelSCXG:GoLine( nNewLine )	
		EndIf
		If !Empty(CTJ->CTJ_DEBITO)
			oModelSCXG:LoadValue("CX_CONTA" , CTJ->CTJ_DEBITO)
		Else
			oModelSCXG:LoadValue("CX_CONTA" , CTJ->CTJ_CREDIT)
		Endif
		
		
		If lCusto
			If ! Empty(CTJ->CTJ_CCD)
				oModelSCXG:LoadValue("CX_CC" , CTJ->CTJ_CCD)
			Else
				oModelSCXG:LoadValue("CX_CC" , CTJ->CTJ_CCC)
			Endif
		EndIf
		
		If lItem
			If ! Empty(CTJ->CTJ_ITEMD)
				oModelSCXG:LoadValue("CX_ITEMCTA" , CTJ->CTJ_ITEMD)
			Else
				oModelSCXG:LoadValue("CX_ITEMCTA" ,  CTJ->CTJ_ITEMC)
			Endif
		EndIf
		
		If lClVl
			If ! Empty(CTJ->CTJ_CLVLDB)
				oModelSCXG:LoadValue("CX_CLVL" , CTJ->CTJ_CLVLDB)
			Else
				oModelSCXG:LoadValue("CX_CLVL" , CTJ->CTJ_CLVLCR)
			Endif
		EndIf
		
		oModelSCXG:LoadValue("CX_PERC" , CTJ->CTJ_PERCEN)
			
		aEntidades := CtbEntArr()
		
		For nEnt := 1 to Len(aEntidades)
			For nDeb := 1 to 2
				cCpo := "CX_EC"+aEntidades[nEnt]
				cCTJ := "CTJ_EC"+aEntidades[nEnt]
				
				If nDeb == 1
					cCpo += "DB"
					cCTJ += "DB"
				Else
					cCpo += "CR"
					cCTJ += "CR"
				EndIf
								
				If oModelSCXG:HasField(Alltrim(cCpo)) 
					oModelSCXG:LoadValue(Alltrim(cCpo) ,CTJ->(&(cCTJ)))
				EndIf
				
			Next nDeb
		Next nEnt
		
	EndIf
	FWRestRows( aSaveLines )
Return .T.

//----------------------------------------------------------------------
/*/{Protheus.doc} C110Aprov()
Aprovação simples de solicitação de compras
@author Leonardo Bratti
@since 17/11/2017
@version 1.0
@return .T.
/*/
//----------------------------------------------------------------------
Function C110Aprov()
	Local lShowAprv	:= !ExistSCR('SC',SC1->C1_NUM)
	Local lAProvSI 	:= SuperGetMv("MV_APROVSI",.F.,.F.)
	
	If lShowAprv	
		If SC1->C1_TIPO == 2
			Help(" ",1,"A113TIPO")
			Return
		EndIf		
		If MV_PAR02 == 1
			If SC1->C1_APROV $ 'B,R,L, ' .And. SC1->C1_QUJE == 0  .And. ;
				IIF( lAProvSI ,(Empty(SC1->C1_COTACAO).Or.C1_COTACAO=="IMPORT"),Empty(SC1->C1_COTACAO)) .And. Empty(SC1->C1_RESIDUO)
				FWExecView('Aprovar','CMITAPROV',1,, { || .T. },,,,,,,)						
			Else
				If SC1->C1_QUJE > 0
					Help( , , 'Help', ,STR0061, 1, 0 )
				Else
					Help( , , 'Help', ,STR0062, 1, 0 )
				EndIf
			EndIf
		Else
			FWExecView('Aprovar','CM110APROV',1,, { || .T. },,,,,,,)
		EndIf
	Else
		Help(" ",1,"EXISTSCR")
	EndIf
Return

//----------------------------------------------------------------------
/*/{Protheus.doc} C110Cancela()
Cancelamento de SCs em aberto		 
@author Leonardo Bratti
@since 16/11/2017
@version 1.0
@return .T.
/*/
//----------------------------------------------------------------------
Function C110Cancela()
LOCAL 	lOk,cVar,nX,cX
LOCAL 	cFile, oDlg

If Pergunte("MTA110",.T.)

	DEFINE MSDIALOG oDlg FROM  160,20 TO 302,592 TITLE STR0063 PIXEL	//"Cancelamento das SCs em Aberto"
	@ 10, 6 TO 56,280 LABEL "" OF oDlg PIXEL
	@ 19, 15 SAY OemToAnsi(STR0064) SIZE 268, 8 OF oDlg PIXEL	//"Esta rotina ir  cancelar todas as SC's em aberto desde que n„o tenham sido movimentadas"
	@ 28, 15 SAY OemToAnsi(STR0065) SIZE 268, 8 OF oDlg PIXEL	//"por outros processos."
	DEFINE SBUTTON FROM 57, 196 TYPE 5 ACTION Pergunte("MTA110",.T.) ENABLE OF oDlg
	DEFINE SBUTTON FROM 57, 223 TYPE 1 ACTION (lOk := .T., oDlg:End()) ENABLE OF oDlg
	DEFINE SBUTTON FROM 57, 250 TYPE 2 ACTION oDlg:End() ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg

	If lOk
		Processa({|lEnd| C110Process(@lEnd)},STR0063,STR0066,.F.) //"Cancelamento das SCs em Aberto"###"Cancelando SCs em Aberto..."
	EndIf

EndIf

Pergunte("MTA110",.F.)

Return Nil
//----------------------------------------------------------------------
/*/{Protheus.doc} C110Process()
Cancela SCs em Aberto 
@author Leonardo Bratti
@since 16/11/2017
@version 1.0
@return .T.
/*/
//----------------------------------------------------------------------
Static Function C110Process(lEnd)
	Local cAliasSC1  := ''
	Local aAreaAnt   := GetArea()
	Local aAreaSC1   := SC1->(GetArea())
	Local cQuery     := ''
	
	cAliasSC1 := GetNextAlias()
	cQuery    := " SELECT R_E_C_N_O_ RECNOSC1 "
	cQuery    += " FROM "+RetSqlName ("SC1") + " "
	cQuery    += " WHERE C1_FILIAL = '" + xFilial("SC1") + "' AND "
	cQuery    += " C1_NUM >= '" + mv_par03 + "' AND "
	cQuery    += " C1_NUM <= '" + mv_par04 + "' AND "
	cQuery    += " D_E_L_E_T_ = ' '"   
	cQuery    := ChangeQuery(cQuery)
			
	If Select(cAliasSC1) > 0
		(cAliasSC1)->(dbCloseArea())
	EndIf
			
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSC1,.T.,.T.)
	
	ProcRegua(SC1->(LastRec()),17,06)
	dbGoTop()
	While !Eof() 
		IncProc()
		dbSelectArea("SC1")
		dbSetOrder(1)
		dbGoto((cAliasSC1)->RECNOSC1)
		C110Excl(.T.)
		dbSelectArea(cAliasSC1)
		dbSkip()
	EndDo
	// Encerra area de trabalho
	If Select(cAliasSC1) > 0
		(cAliasSC1)->(dbCloseArea())
	EndIf
	
	RestArea(aAreaSC1)
	RestArea(aAreaAnt)
Return

//----------------------------------------------------------------------
/*/{Protheus.doc} C110Excl(lCancela)
Tem como objetivo permitir a exclusão das SCs
@author Leonardo Bratti
@since 16/11/2017
@version 1.0
@return .T.
/*/
//----------------------------------------------------------------------
Function C110Excl(lCancela)
	Local lRet     := .T.
	Local lComCent := !Empty(SC1->C1_SCORI)
	Local cNumSC   := SC1->C1_NUM
	Local cFilSC1	 := xFilial("SC1")
	Local aArea	 := GetArea()
	Local aArea2	 := {}
	Local aAreaAFG := {}
	Local lPmsInt:= IsIntegTop(,.T.)
	
	
	If lRet .And. !lComCent
		lRet := VldAltSolic()
	EndIf
	
	If lRet
	  	aArea2 := GetArea()
		SC1->(dbSeek(cFilSC1+cNumSC))
		While !SC1->(Eof()) .And. lRet .And. SC1->C1_NUM == cNumSC
			If SC1->C1_ACCPROC == "1"
				Help( , , 'Help', ,STR0067, 1, 0 )
				lRet := .F.    		
	    		Exit
			EndIf
			SC1->(dbSkip())
		End  	
		RestArea(aArea2)
	EndIf
	
	If lRet	
		aArea2 := GetArea()
		SC1->(dbSeek(cFilSC1+cNumSC))
		
		While !SC1->(Eof()) .And. lRet .And. SC1->C1_NUM == cNumSC
			lRet := MaAvalPerm(1,{SC1->C1_PRODUTO,"MTA110",5})
			SC1->(dbSkip())
		EndDo
		
		RestArea(aArea2)		
		If !lRet
			Help(,,1,'SEMPERM')
		EndIf
	EndIf
		
	If lRet
		If lPmsInt
			dbSelectArea ("AFG")
			aAreaAFG  := AFG->(GetArea())
			AFG->(DbSetOrder(2))
			AFG->(DbSeek(xFilial("AFG")+SC1->(C1_NUM+C1_ITEM)))
			If AFG->AFG_VIAINT =="S"	
				Help( , , 'Help', ,STR0068, 1, 0 )
				RestArea(aAreaAFG)
				RestArea(aArea)
				MsUnLockAll()
				Return (.F.)
			EndIf
		EndIf
		
		If AllTrim(SC1->C1_ORIGEM) == "SOLUM"
			Help( , , 'Help', ,STR0068, 1, 0 )
			Return (.F.)
		EndIf		
		
		If Trim(SC1->C1_PRODUTO) $ SC1->C1_OBS .And. "OS" $ SC1->C1_OBS .And. "BEM" $ SC1->C1_OBS;
		 .And. !Empty(Trim(SC1->C1_OP)) .And. "OS" $ SC1->C1_OP
			Help( , , 'Help', ,STR0069, 1, 0 )
			Return (.F.)
		EndIf
		
		If A110ScxEdt()	
			Help( , , 'Help', ,STR0070, 1, 0 )		 
			Return (.F.)
		EndIf	
		
		If lRet .And. !(lCancela)
			FWExecView(STR0020, "COMA110", MODEL_OPERATION_DELETE)
		Else
			RecLock("SC1",.F.)
			SC1->(dbDelete())
			MsUnlock()
		EndIf
		
	EndIf
	
	RestArea(aArea)
Return lRet

//----------------------------------------------------------------------
/*/{Protheus.doc} CancelRat()
Defina as ações do botão cancelar da modal de rateio
@author Leonardo Bratti
@since 30/11/2017
@version 1.0
@return .T.
/*/
//----------------------------------------------------------------------
Function CancelRat(oView)
	Local oModel     := FWModelActive()
	Local oModelSC1G := oModel:getModel("SC1DETAIL")
	Local oModelSCXG := oModel:getModel("SCXDETAIL")
	Local aSaveLines := FWSaveRows()
	Local nX         := 0
	
	If !(Empty(oModelSCXG:GetValue("CX_CC")))
			If oModel:GetOperation() == 3
				ClearGrid(oModel , "SCXDETAIL")
			Else 
				For nX := 1 To oModelSCXG:length()
					oModelSCXG:GoLine(nX)
					oModelSCXG:DeleteLine()					
				Next nX				
			EndIf
	EndIf
	FWRestRows( aSaveLines )
	oView:closeOwner()
Return .T.

//----------------------------------------------------------------------
/*/{Protheus.doc} C110NumOP()
Valida Ordem de Produção
@author Leonardo Magalhães
@since 30/01/2018
@version 1.0
@return lRetorno
/*/
//----------------------------------------------------------------------
Function C110NumOP()
	
	Local oModel      := FWModelActive()
	Local oModelSC1G  := oModel:GetModel("SC1DETAIL")
	Local cNumOP      := oModelSC1G:GetValue("C1_OP")
	Local lRetorno    := .T.

	If !(Empty(cNumOP))
		SC2->(dbSetOrder(1))
		If ( SC2->(MsSeek(xFilial("SC2")+cNumOP)) .And. !Empty(SC2->C2_DATRF) )
			Help(" ",1,"A250ENCERR")
			lRetorno := .F.
		EndIf
	EndIf
	
Return(lRetorno) 