#Include "PROTHEUS.CH"
#Include "FWMVCDEF.CH" 
#Include "TECA740B.CH"

#DEFINE _TFGITEM	1
#DEFINE _TFGPRODUT	2
#DEFINE _TFGDESCRI	3
#DEFINE _TFGUM		4
#DEFINE _TFGQTDVEN	5
#DEFINE _TFGPERINI	6
#DEFINE _TFGPERFIM	7
#DEFINE _TFGTES		8
#DEFINE _TFGCODPAI	9
#DEFINE _TFGPRCVEN	10
#DEFINE _TFGTOTAL	11
#DEFINE _TFGVALDES	12
#DEFINE _TFGDESCON	13
#DEFINE _TFGTOTGER	14
#DEFINE _TFGTXLUCR	15
#DEFINE _TFGLUCRO	16
#DEFINE _TFGADM		17
#DEFINE _TFGTXADM	18
#DEFINE _TFGCOD		19
#DEFINE _TFGTESPED	20

STATIC aLocal 	:= {}
STATIC aRecursos	:= {}
STATIC aMateriais	:= {}
STATIC lOrcPrc 	  := SuperGetMv("MV_ORCPRC",,.F.)

//----------------------------------------------------------
/*/{Protheus.doc} ModelDef()
Model - Cadastro de Cortesia Material de Implantação

@Return 	model
@author 	Serviços
@since 		11/04/2014
/*/
//----------------------------------------------------------
Static Function ModelDef()

Local oModel

Local oStrCabec := FWFormStruct(1,"TFL")
Local oStrTFF	  := FWFormStruct(1,"TFF")
Local oStrTFG	  := FWFormStruct(1,"TFG")
Local aAux		  := {}
Local bCommit   := { |oModel| At740BCommit(oModel) }

oStrTFF:RemoveField('TFF_SUBTOT')
oStrCabec:SetProperty( "TFL_CODPAI", MODEL_FIELD_OBRIGAT, .F. )

//-- Adiciona campos de contrato recorrente.
oStrCabec:AddField(	"Contr. Rec.",;								// 	[01]  C   Titulo do campo
					"Contr. Rec.",;								// 	[02]  C   ToolTip do campo
					 "TFJ_CNTREC",;								// 	[03]  C   Id do Field
					 "C",;										// 	[04]  C   Tipo do campo
					 TamSX3("TFJ_CNTREC")[1],;					// 	[05]  N   Tamanho do campo
					 0,;										// 	[06]  N   Decimal do campo
					 NIL,;										// 	[07]  B   Code-block de validação do campo
					 NIL,;										// 	[08]  B   Code-block de validação When do campo
					 NIL,;										//	[09]  A   Lista de valores permitido do campo
					 .F.,;										//	[10]  L   Indica se o campo tem preenchimento obrigatório
					 {|| "2"},;									//	[11]  B   Code-block de inicializacao do campo
					 NIL,;										//	[12]  L   Indica se trata-se de um campo chave
					 .T.,;										//	[13]  L   Indica se o campo pode receber valor em uma operação de update.
					 .T.)										// 	[14]  L   Indica se o campo é virtual
					 

If !lOrcPrc
	oStrTFF:SetProperty( "TFF_PRCVEN", MODEL_FIELD_OBRIGAT, .F. )
	oStrTFF:SetProperty( "TFF_LOCAL",	MODEL_FIELD_OBRIGAT, .F. )
	oStrTFF:SetProperty( "TFF_CODPAI", MODEL_FIELD_OBRIGAT, .F. )
	
	oStrTFF:SetProperty( "TFF_PRCVEN", MODEL_FIELD_VALID, { || .T. } )
EndIf

oStrTFG:SetProperty( "TFG_LOCAL", MODEL_FIELD_OBRIGAT, .F. )
oStrTFG:SetProperty( "TFG_CODPAI", MODEL_FIELD_OBRIGAT, .F. )
oStrTFG:SetProperty( "TFG_PRCVEN", MODEL_FIELD_OBRIGAT, .F. )

oStrTFG:SetProperty("TFG_PERINI",MODEL_FIELD_VALID,{|oMdlVld|At740VldDt("TFG_GRID","TFG_PERINI","TFG_PERINI","TFG_PERFIM", Nil, .T. )})
oStrTFG:SetProperty("TFG_PERFIM",MODEL_FIELD_VALID,{|oMdlVld|At740VldDt("TFG_GRID","TFG_PERFIM","TFG_PERINI","TFG_PERFIM", Nil, .T. )})

If IsInCallStack("At870GerOrc")
	oStrTFG:SetProperty( "TFG_PRCVEN", MODEL_FIELD_OBRIGAT, .T. )
	oStrTFG:SetProperty("TFG_PRCVEN",MODEL_FIELD_VALID,{|oModel|At740VlVlr("TFG_GRID","TFG_PRCVEN",oModel)})
EndIf

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New("TECA740B", /*bPreValidacao*/, /*bPosValidacao*/, bCommit, /*bCancel*/ )

oModel:AddFields("TFL_CAB",/*cOwner*/,oStrCabec, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )

If !lOrcPrc
	oModel:AddGrid( "TFF_GRID", "TFL_CAB", oStrTFF,/*bLinePre*/,/*bLinePost*/, /*bPreVal*/, /*bPosVal*/)
	oModel:SetRelation( "TFF_GRID", { { "TFF_FILIAL", "xFilial('TFF')" }, { "TFF_CODPAI", "TFL_CODIGO" } }, TFF->(IndexKey(3)) )
	
	oModel:AddGrid( "TFG_GRID", "TFF_GRID", oStrTFG,/*bLinePre*/,/*bLinePost*/, /*bPreVal*/, /*bPosVal*/)
	oModel:SetRelation("TFG_GRID", { { "TFG_FILIAL", "xFilial('TFG')" }, { "TFG_CODPAI", "TFF_COD" }, { "TFG_LOCAL", "TFL_LOCAL" } }, TFG->(IndexKey(1)) )
Else
	oModel:AddGrid( "TFG_GRID", "TFL_CAB", oStrTFG,/*bLinePre*/,/*bLinePost*/, /*bPreVal*/, /*bPosVal*/)
	oModel:SetRelation("TFG_GRID", { { "TFG_FILIAL", "xFilial('TFG')" }, { "TFG_CODPAI", "TFL_CODIGO" }, { "TFG_LOCAL", "TFL_LOCAL" } }, TFG->(IndexKey(1)) )
EndIf	

oModel:SetPrimaryKey( {} )
oModel:SetDescription(STR0001) // "Cortesia de Material de Implantanção"

oModel:GetModel("TFG_GRID"):SetOptional(.T.)

oModel:SetActivate( {|oModel| InitDados( oModel ) } )

Return(oModel) 


//----------------------------------------------------------
/*/{Protheus.doc} ViewDef()
View - Cortesia Material de Implantação

@Return 	view
@author 	Serviços
@since 		11/04/2014
/*/
//----------------------------------------------------------
Static Function ViewDef()

Local oView
Local oModel := FWLoadModel("TECA740B")

Local oStrCabec := FWFormStruct( 2, "TFL", {|cCpo| At740SelFields( "TFL", Alltrim(cCpo) ) .And. ;
														  At740ASelFlds( "TFL", Alltrim(cCpo) ) } )
Local oStrTFF   := FWFormStruct( 2, "TFF", {|cCpo| At740SelFields( "TFF", Alltrim(cCpo) )  .And. ;
														  At740ASelFlds( "TFF", Alltrim(cCpo) ) } )												    
Local oStrTFG   := FWFormStruct( 2, "TFG", {|cCpo| At740SelFields( "TFG", Alltrim(cCpo) ) .And. ;
														  At740ASelFlds( "TFG", Alltrim(cCpo) ) } )													    
													    
oStrCabec:SetProperty("*",MVC_VIEW_CANCHANGE, .F.)
oStrTFF:RemoveField('TFF_SUBTOT')

oView := FWFormView():New()
oView:SetModel( oModel )

oView:SetDescription(STR0001) // "Cortesia de Material de Implantanção"
oView:SetCloseOnOk({|| .T. } )

oView:AddField( "VIEW_CAB" , oStrCabec , "TFL_CAB"  )
If !lOrcPrc
	oStrCabec:SetProperty("*",MVC_VIEW_CANCHANGE, .F.)
	oStrTFF:SetProperty("*",MVC_VIEW_CANCHANGE, .F.)
	oView:AddGrid( "VIEW_TFF"  , oStrTFF   , "TFF_GRID" )
EndIf
oView:AddGrid( "VIEW_TFG"  , oStrTFG   , "TFG_GRID" )

//--------------------------------------
//		Cria os Box's
//--------------------------------------
If !lOrcPrc
	oView:CreateHorizontalBox( "TOP"   , 25 )
	oView:CreateHorizontalBox( "MIDDLE", 35 )
	oView:CreateHorizontalBox( "DOWN"  , 40 )  

	//--------------------------------------
	//		Associa os componentes ao Box
	//--------------------------------------
	oView:SetOwnerView( "VIEW_CAB" , "TOP"   )
	oView:SetOwnerView( "VIEW_TFF", "MIDDLE" )
	oView:SetOwnerView( "VIEW_TFG", "DOWN"	   )

	oView:EnableTitleView( "VIEW_TFF", STR0002 )  // "Recursos Humanos"
	  
Else
	oView:CreateHorizontalBox( "TOP"   , 40 )
	oView:CreateHorizontalBox( "DOWN", 60 )
	
	
	oView:SetOwnerView( "VIEW_CAB" , "TOP"   )	
	oView:SetOwnerView( "VIEW_TFG", "DOWN"	 )
EndIf	

//--------------------------------------
//		Associa os componentes ao Box
//--------------------------------------


oView:EnableTitleView( "VIEW_TFG", STR0003 )  // "Material de Implantação"

// Incrementa automaticamente o campo ao incluir uma nova linha
oView:AddIncrementField( "TFG_GRID", "TFG_ITEM" )

Return(oView)


//----------------------------------------------------------
/*/{Protheus.doc} At740BSetLoc()
Alimenta as informações do array de locais para o carregamento do grid

@sample 	At740BSetLoc()

@param  	oMdlLocal, Objeto, objeto geral do model que será utilizado
			para popular o array
@param  	cLocal, String, local utilizado para a pesquisa

@author 	Serviços
@since 		14/04/2013
/*/
//----------------------------------------------------------
Function At740BSetLoc( oMdlLocal, cLocal )

aLocal := At740ASetLoc( oMdlLocal, .F., cLocal )

Return(Nil)


//----------------------------------------------------------
/*/{Protheus.doc} At740BSetRec()
Alimenta as informações do array de locais para o carregamento do grid

@sample 	At740BSetLoc()

@param  	oMdlLocal, Objeto, objeto geral do model que será utilizado
			para popular o array
@param  	cLocal, String, local utilizado para a pesquisa

@author 	Serviços
@since 		14/04/2013
/*/
//----------------------------------------------------------
Function At740BSetRec( oModel, cLocal )

aRecursos := At740ASetRec( oModel, .F., cLocal )

Return(Nil)


//----------------------------------------------------------
/*/{Protheus.doc} InitDados()
Inicializa as informações da Cortesia Material de Implantação

@sample 	InitDados()

@param  	oModel, Objeto, objeto geral do model que será alterado

@author 	Serviços
@since 		14/04/2013
/*/
//----------------------------------------------------------
Static Function InitDados(oModel)

Local aSaveRows := {}
Local oModelRH  := Nil
Local cGsDsGcn 	:= ""

If oModel:GetOperation() == MODEL_OPERATION_INSERT 
	cGsDsGcn	:= SuperGetMv("MV_GSDSGCN",,"2")
Else
	cGsDsGcn	:= TFJ->TFJ_DSGCN
EndIf

If !lOrcPrc
	oModelRH := oModel:GetModel("TFF_GRID")	

	At740ASetModel( oModel, aLocal, aRecursos, aMateriais )
	oModelRH:SetNoInsertLine(.T.)
	oModelRH:SetNoDeleteLine(.T.)
Else
	At740ASetModel( oModel, aLocal, Nil, aMateriais )	
	
EndIf	

If cGsDsGcn == "1"
	oModel:GetModel('TFG_GRID'):GetStruct():SetProperty('TFG_TESPED',MODEL_FIELD_OBRIGAT,.T.)	
Endif



FwRestRows( aSaveRows )

Return(Nil)


//----------------------------------------------------------
/*/{Protheus.doc} At740BSetMat()
Alimenta as informações do array de locais para o carregamento do grid

@sample 	At740BSetMat()

@param  	oModel, Objeto, objeto geral do model que será utilizado
			para popular o array
@param 		lRot704A, Boolean, verifica se esta sendo executado pela 
			cortesia de RH.			
@param  	cLocal, String, local utilizado para a pesquisa

@author 	Serviços
@since 		14/04/2013
/*/
//----------------------------------------------------------
Function At740BSetMat( oModel, lRot704B, cLocal )

Local oModelLC := oModel:GetModel("TFL_LOC")
Local oModelRH := oModel:GetModel("TFF_RH")

Local oModelMI
Local oModelMC

Local aMat704B := {}

Local nI, nX

Local cGsDsGcn 	:= ""

If oModel:GetOperation() == MODEL_OPERATION_INSERT 
	cGsDsGcn	:= SuperGetMv("MV_GSDSGCN",,"2")
Else
	cGsDsGcn	:= TFJ->TFJ_DSGCN
EndIf

If oModelLC:SeekLine({{ "TFL_LOCAL", cLocal }})
	If !lOrcPrc
		For nI:=1 To oModelRH:Length()
			
			oModelRH:GoLine(nI)
			
			If !oModelRH:IsDeleted()
				aAdd( aMat704B, { oModelRH:GetValue("TFF_ITEM"), oModelRH:GetValue("TFF_PRODUT"), {} } )
				
				If lRot704B
				
					oModelMI := oModel:GetModel("TFG_MI")
				
					For nX:=1 To oModelMI:Length() 
					
						oModelMI:GoLine(nX)		
										
		
						If oModelMI:GetValue("TFG_COBCTR") <> "2" .Or. oModelMI:IsDeleted() 			
							Loop
						EndIf		
		
						aAdd( aMat704B[nI][3], Array(_TFGTESPED) )
		
						aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGITEM ] := oModelMI:GetValue("TFG_ITEM")
						aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGPRODUT ] := oModelMI:GetValue("TFG_PRODUT")
						aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGDESCRI ] := oModelMI:GetValue("TFG_DESCRI")
						aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGUM ] := oModelMI:GetValue("TFG_UM")
						aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGQTDVEN ] := oModelMI:GetValue("TFG_QTDVEN")
						aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGPERINI ] := oModelMI:GetValue("TFG_PERINI")
						aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGPERFIM ] := oModelMI:GetValue("TFG_PERFIM")
						aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGTES ] := oModelMI:GetValue("TFG_TES")
						aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGCODPAI ] := oModelMI:GetValue("TFG_CODPAI")
						
						If IsInCallStack("At870GerOrc")
						
							aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGPRCVEN ] := oModelMI:GetValue("TFG_PRCVEN")
							aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGTOTAL ] := oModelMI:GetValue("TFG_TOTAL")
							aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGVALDES ] := oModelMI:GetValue("TFG_VALDES")
							aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGDESCON ] := oModelMI:GetValue("TFG_DESCON")
							aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGTOTGER ] := oModelMI:GetValue("TFG_TOTGER")
							aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGTXLUCR ] := oModelMI:GetValue("TFG_TXLUCR")
							aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGLUCRO ] := oModelMI:GetValue("TFG_LUCRO")
							aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGADM ] := oModelMI:GetValue("TFG_ADM")
							aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGTXADM ] := oModelMI:GetValue("TFG_TXADM")
		
						EndIf					
						If cGsDsGcn == "1"
							aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGTESPED ] := oModelMI:GetValue("TFG_TESPED")	
						Endif
					Next nX
				
				Else
			
					oModelMC := oModel:GetModel("TFH_MC")
					
					For nX:=1 To oModelMC:Length()
					
						oModelMC:GoLine(nX) 
						
							If oModelMC:GetValue("TFH_COBCTR") <> "2" .Or. oModelMC:IsDeleted()				
							Loop
						EndIf
		
						aAdd( aMat704B[nI][3], Array(_TFGTESPED) )
		
						aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGITEM ] := oModelMC:GetValue("TFH_ITEM")
						aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGPRODUT ] := oModelMC:GetValue("TFH_PRODUT")
						aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGDESCRI ] := oModelMC:GetValue("TFH_DESCRI")
						aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGUM ] := oModelMC:GetValue("TFH_UM")
						aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGQTDVEN ] := oModelMC:GetValue("TFH_QTDVEN")
						aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGPERINI ] := oModelMC:GetValue("TFH_PERINI")
						aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGPERFIM ] := oModelMC:GetValue("TFH_PERFIM")
						aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGTES ] := oModelMC:GetValue("TFH_TES")	
						aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGCODPAI ] := oModelMC:GetValue("TFH_CODPAI")
						
						If IsInCallStack("At870GerOrc")
						
							aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGPRCVEN ] := oModelMC:GetValue("TFH_PRCVEN")
							aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGTOTAL ] := oModelMC:GetValue("TFH_TOTAL")
							aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGVALDES ] := oModelMC:GetValue("TFH_VALDES")
							aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGDESCON ] := oModelMC:GetValue("TFH_DESCON")
							aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGTOTGER ] := oModelMC:GetValue("TFH_TOTGER")
							aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGTXLUCR ] := oModelMC:GetValue("TFH_TXLUCR")
							aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGLUCRO ] := oModelMC:GetValue("TFH_LUCRO")
							aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGADM ] := oModelMC:GetValue("TFH_ADM")
							aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGTXADM ] := oModelMC:GetValue("TFH_TXADM")
											
						EndIf				
						If cGsDsGcn == "1"
							aMat704B[nI][3][Len(aMat704B[nI][3])][ _TFGTESPED ] := oModelMC:GetValue("TFH_TESPED")
						Endif				
					Next nX		
				
				EndIf
						
			EndIf
		Next nI	
	Else
	
		aAdd( aMat704B, { oModelLC:GetValue("TFL_CODIGO"), oModelLC:GetValue("TFL_LOCAL"), {} } )
				
		If lRot704B
				
			oModelMI := oModel:GetModel("TFG_MI")
		
			For nX:=1 To oModelMI:Length() 
			
				oModelMI:GoLine(nX)		
				
			
				If oModelMI:GetValue("TFG_COBCTR") <> "2" .Or. oModelMI:IsDeleted() 			
					Loop
				EndIf		
			
				aAdd( aMat704B[1][3], Array(_TFGTESPED) )
							
				aMat704B[1][3][Len(aMat704B[1][3])][ _TFGITEM ] := oModelMI:GetValue("TFG_ITEM")
				aMat704B[1][3][Len(aMat704B[1][3])][ _TFGPRODUT ] := oModelMI:GetValue("TFG_PRODUT")
				aMat704B[1][3][Len(aMat704B[1][3])][ _TFGDESCRI ] := oModelMI:GetValue("TFG_DESCRI")
				aMat704B[1][3][Len(aMat704B[1][3])][ _TFGUM ] := oModelMI:GetValue("TFG_UM")
				aMat704B[1][3][Len(aMat704B[1][3])][ _TFGQTDVEN ] := oModelMI:GetValue("TFG_QTDVEN")
				aMat704B[1][3][Len(aMat704B[1][3])][ _TFGPERINI ] := oModelMI:GetValue("TFG_PERINI")
				aMat704B[1][3][Len(aMat704B[1][3])][ _TFGPERFIM ] := oModelMI:GetValue("TFG_PERFIM")
				aMat704B[1][3][Len(aMat704B[1][3])][ _TFGTES ] := oModelMI:GetValue("TFG_TES")
				aMat704B[1][3][Len(aMat704B[1][3])][ _TFGCODPAI ] := oModelMI:GetValue("TFG_CODPAI")
				
				If IsInCallStack("At870GerOrc")
				
					aMat704B[1][3][Len(aMat704B[1][3])][ _TFGPRCVEN ] := oModelMI:GetValue("TFG_PRCVEN")
					aMat704B[1][3][Len(aMat704B[1][3])][ _TFGTOTAL ] := oModelMI:GetValue("TFG_TOTAL")
					aMat704B[1][3][Len(aMat704B[1][3])][ _TFGVALDES ] := oModelMI:GetValue("TFG_VALDES")
					aMat704B[1][3][Len(aMat704B[1][3])][ _TFGDESCON ] := oModelMI:GetValue("TFG_DESCON")
					aMat704B[1][3][Len(aMat704B[1][3])][ _TFGTOTGER ] := oModelMI:GetValue("TFG_TOTGER")
					aMat704B[1][3][Len(aMat704B[1][3])][ _TFGTXLUCR ] := oModelMI:GetValue("TFG_TXLUCR")
					aMat704B[1][3][Len(aMat704B[1][3])][ _TFGLUCRO ] := oModelMI:GetValue("TFG_LUCRO")
					aMat704B[1][3][Len(aMat704B[1][3])][ _TFGADM ] := oModelMI:GetValue("TFG_ADM")
					aMat704B[1][3][Len(aMat704B[1][3])][ _TFGTXADM ] := oModelMI:GetValue("TFG_TXADM")

				EndIf		
				If cGsDsGcn == "1"
					aMat704B[1][3][Len(aMat704B[1][3])][ _TFGTESPED ] := oModelMI:GetValue("TFG_TESPED")
				Endif		
							
				
			Next nX
		Else
			oModelMC := oModel:GetModel("TFH_MC")
				
			For nX:=1 To oModelMC:Length()
		
				oModelMC:GoLine(nX) 
				
				If oModelMC:GetValue("TFH_COBCTR") <> "2" .Or. oModelMC:IsDeleted()				
					Loop
				EndIf
			
				aAdd( aMat704B[1][3], Array(_TFGTESPED) )
				
				aMat704B[1][3][Len(aMat704B[1][3])][ _TFGITEM ] := oModelMC:GetValue("TFH_ITEM")
				aMat704B[1][3][Len(aMat704B[1][3])][ _TFGPRODUT ] := oModelMC:GetValue("TFH_PRODUT")
				aMat704B[1][3][Len(aMat704B[1][3])][ _TFGDESCRI ] := oModelMC:GetValue("TFH_DESCRI")
				aMat704B[1][3][Len(aMat704B[1][3])][ _TFGUM ] := oModelMC:GetValue("TFH_UM")
				aMat704B[1][3][Len(aMat704B[1][3])][ _TFGQTDVEN ] := oModelMC:GetValue("TFH_QTDVEN")
				aMat704B[1][3][Len(aMat704B[1][3])][ _TFGPERINI ] := oModelMC:GetValue("TFH_PERINI")
				aMat704B[1][3][Len(aMat704B[1][3])][ _TFGPERFIM ] := oModelMC:GetValue("TFH_PERFIM")
				aMat704B[1][3][Len(aMat704B[1][3])][ _TFGTES ] := oModelMC:GetValue("TFH_TES")	
				aMat704B[1][3][Len(aMat704B[1][3])][ _TFGCODPAI ] := oModelMC:GetValue("TFH_CODPAI")
				
				If IsInCallStack("At870GerOrc")
				
					aMat704B[1][3][Len(aMat704B[1][3])][ _TFGPRCVEN ] := oModelMC:GetValue("TFH_PRCVEN")
					aMat704B[1][3][Len(aMat704B[1][3])][ _TFGTOTAL ] := oModelMC:GetValue("TFH_TOTAL")
					aMat704B[1][3][Len(aMat704B[1][3])][ _TFGVALDES ] := oModelMC:GetValue("TFH_VALDES")
					aMat704B[1][3][Len(aMat704B[1][3])][ _TFGDESCON ] := oModelMC:GetValue("TFH_DESCON")
					aMat704B[1][3][Len(aMat704B[1][3])][ _TFGTOTGER ] := oModelMC:GetValue("TFH_TOTGER")
					aMat704B[1][3][Len(aMat704B[1][3])][ _TFGTXLUCR ] := oModelMC:GetValue("TFH_TXLUCR")
					aMat704B[1][3][Len(aMat704B[1][3])][ _TFGLUCRO ] := oModelMC:GetValue("TFH_LUCRO")
					aMat704B[1][3][Len(aMat704B[1][3])][ _TFGADM ] := oModelMC:GetValue("TFH_ADM")
					aMat704B[1][3][Len(aMat704B[1][3])][ _TFGTXADM ] := oModelMC:GetValue("TFH_TXADM")
									
				EndIf		
				If cGsDsGcn == "1"
					aMat704B[1][3][Len(aMat704B[1][3])][ _TFGTESPED ] := oModelMC:GetValue("TFH_TESPED")
				Endif		
				
			Next nX		
		
		EndIf
	
		
	EndIf	

EndIf

If lRot704B
	aMateriais := aMat704B
EndIf  

Return(aMat704B)


//----------------------------------------------------------
/*/{Protheus.doc} At740BGet()
Retorna as informações do array de locais para o carregamento do grid

@sample 	At740BGet()


@author 	Serviços
@since 		15/04/2013
/*/
//----------------------------------------------------------
Function At740BGet()
Return(aMateriais)


//----------------------------------------------------------
/*/{Protheus.doc} At740BCommit()
Atualiza os models com as informações de local e material de implantação

@sample 	At740BCommit()

@author 	Serviços
@since 		15/04/2013
/*/
//----------------------------------------------------------
Static Function At740BCommit(oModel)

Local oModelRH := Nil
Local oModelMI := oModel:GetModel("TFG_GRID")
Local oModelLC := oModel:GetModel("TFL_CAB")
Local aMatImp  := {}
Local nLenMat  := 0
Local cGsDsGcn 	:= ""

Local nI, nX

If oModel:GetOperation() == MODEL_OPERATION_INSERT 
	cGsDsGcn	:= SuperGetMv("MV_GSDSGCN",,"2")
Else
	cGsDsGcn	:= TFJ->TFJ_DSGCN
EndIf

If !lOrcPrc

	oModelRH := oModel:GetModel("TFF_GRID")
	For nI:=1 To oModelRH:Length()
		
		oModelRH:GoLine(nI)
		
		aAdd( aMatImp, { oModelRH:GetValue("TFF_ITEM"), oModelRH:GetValue("TFF_PRODUT"), {} } )	
				
		For nX:=1 To oModelMI:Length()
		
			oModelMI:GoLine(nX) 
		
			If !oModelMI:IsDeleted()	
	
				aAdd( aMatImp[nI][3], Array(_TFGTESPED) )			
				
				nLenMat := Len(aMatImp[nI][3])
							
				aMatImp[nI][3][nLenMat][ _TFGITEM ] := oModelMI:GetValue("TFG_ITEM")
				aMatImp[nI][3][nLenMat][ _TFGPRODUT ] := oModelMI:GetValue("TFG_PRODUT")
				aMatImp[nI][3][nLenMat][ _TFGDESCRI ] := oModelMI:GetValue("TFG_DESCRI")
				aMatImp[nI][3][nLenMat][ _TFGUM ] := oModelMI:GetValue("TFG_UM")
				aMatImp[nI][3][nLenMat][ _TFGQTDVEN ] := oModelMI:GetValue("TFG_QTDVEN")
				aMatImp[nI][3][nLenMat][ _TFGPERINI ] := oModelMI:GetValue("TFG_PERINI")
				aMatImp[nI][3][nLenMat][ _TFGPERFIM ] := oModelMI:GetValue("TFG_PERFIM")
				aMatImp[nI][3][nLenMat][ _TFGTES ] := oModelMI:GetValue("TFG_TES")
				aMatImp[nI][3][nLenMat][ _TFGCODPAI ] := oModelMI:GetValue("TFG_CODPAI")
				
				If IsInCallStack("At870GerOrc")
				
					aMatImp[nI][3][nLenMat][ _TFGPRCVEN ] := oModelMI:GetValue("TFG_PRCVEN")
					aMatImp[nI][3][nLenMat][ _TFGTOTAL ] := oModelMI:GetValue("TFG_TOTAL")
					aMatImp[nI][3][nLenMat][ _TFGVALDES ] := oModelMI:GetValue("TFG_VALDES")
					aMatImp[nI][3][nLenMat][ _TFGDESCON ] := oModelMI:GetValue("TFG_DESCON")
					aMatImp[nI][3][nLenMat][ _TFGTOTGER ] := oModelMI:GetValue("TFG_TOTGER")
					aMatImp[nI][3][nLenMat][ _TFGTXLUCR ] := oModelMI:GetValue("TFG_TXLUCR")
					aMatImp[nI][3][nLenMat][ _TFGLUCRO ] := oModelMI:GetValue("TFG_LUCRO")
					aMatImp[nI][3][nLenMat][ _TFGADM ] := oModelMI:GetValue("TFG_ADM")
					aMatImp[nI][3][nLenMat][ _TFGTXADM ] := oModelMI:GetValue("TFG_TXADM")
					aMatImp[nI][3][nLenMat][ _TFGCOD ] := oModelMI:GetValue("TFG_COD")
				
				EndIf
	
				If cGsDsGcn == "1"
					aMatImp[nI][3][nLenMat][ _TFGTESPED ] := oModelMI:GetValue("TFG_TESPED")
				Endif
						
			EndIf					
			
		Next nX
		
		
	Next nI
Else
	If !oModelMI:IsEmpty()
		aAdd( aMatImp, { oModelLC:GetValue("TFL_CODIGO"), oModelLC:GetValue("TFL_LOCAL"), {} } )
		
		For nX:=1 To oModelMI:Length()
			
			oModelMI:GoLine(nX) 
		
			If !oModelMI:IsDeleted()
				aAdd( aMatImp[1][3], Array(_TFGTESPED) )
				
				
				nLenMat := Len(aMatImp[1][3])
							
				aMatImp[1][3][nLenMat][ _TFGITEM ] := oModelMI:GetValue("TFG_ITEM")
				aMatImp[1][3][nLenMat][ _TFGPRODUT ] := oModelMI:GetValue("TFG_PRODUT")
				aMatImp[1][3][nLenMat][ _TFGDESCRI ] := oModelMI:GetValue("TFG_DESCRI")
				aMatImp[1][3][nLenMat][ _TFGUM ] := oModelMI:GetValue("TFG_UM")
				aMatImp[1][3][nLenMat][ _TFGQTDVEN ] := oModelMI:GetValue("TFG_QTDVEN")
				aMatImp[1][3][nLenMat][ _TFGPERINI ] := oModelMI:GetValue("TFG_PERINI")
				aMatImp[1][3][nLenMat][ _TFGPERFIM ] := oModelMI:GetValue("TFG_PERFIM")
				aMatImp[1][3][nLenMat][ _TFGTES ] := oModelMI:GetValue("TFG_TES")
				aMatImp[1][3][nLenMat][ _TFGCODPAI ] := oModelMI:GetValue("TFG_CODPAI")
				
				If IsInCallStack("At870GerOrc")
				
					aMatImp[1][3][nLenMat][ _TFGPRCVEN ] := oModelMI:GetValue("TFG_PRCVEN")
					aMatImp[1][3][nLenMat][ _TFGTOTAL ] := oModelMI:GetValue("TFG_TOTAL")
					aMatImp[1][3][nLenMat][ _TFGVALDES ] := oModelMI:GetValue("TFG_VALDES")
					aMatImp[1][3][nLenMat][ _TFGDESCON ] := oModelMI:GetValue("TFG_DESCON")
					aMatImp[1][3][nLenMat][ _TFGTOTGER ] := oModelMI:GetValue("TFG_TOTGER")
					aMatImp[1][3][nLenMat][ _TFGTXLUCR ] := oModelMI:GetValue("TFG_TXLUCR")
					aMatImp[1][3][nLenMat][ _TFGLUCRO ] := oModelMI:GetValue("TFG_LUCRO")
					aMatImp[1][3][nLenMat][ _TFGADM ] := oModelMI:GetValue("TFG_ADM")
					aMatImp[1][3][nLenMat][ _TFGTXADM ] := oModelMI:GetValue("TFG_TXADM")
					aMatImp[1][3][nLenMat][ _TFGCOD ] := oModelMI:GetValue("TFG_COD")
				
				EndIf
				If cGsDsGcn == "1"
					aMatImp[1][3][nLenMat][ _TFGTESPED ] := oModelMI:GetValue("TFG_TESPED")
				Endif
			EndIf					
			
		Next nX
	EndIf	
EndIf	

aMateriais := aMatImp

Return(.T.)  