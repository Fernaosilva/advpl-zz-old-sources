#Include "PROTHEUS.CH"
#Include "FWMVCDEF.CH"
#Include "TECA740A.CH" 

#DEFINE _TFLLOCAL	1
#DEFINE _TFLDESLOC	2
#DEFINE _TFLMUNIC	3
#DEFINE _TFLESTADO	4
#DEFINE _TFLDTINI	5	
#DEFINE _TFLDTFIM	6
#DEFINE _TFLPEDTIT	7
#DEFINE _TFJCNTREC	8

#DEFINE _TFFITEM	1
#DEFINE _TFFPRODUT	2
#DEFINE _TFFDESCRI	3
#DEFINE _TFFUM		4
#DEFINE _TFFQTDVEN	5
#DEFINE _TFFPERINI	6
#DEFINE _TFFPERFIM	7
#DEFINE _TFFHORAIN	8
#DEFINE _TFFHORAFI	9	
#DEFINE _TFFFUNCAO	10
#DEFINE _TFFDFUNC	11	
#DEFINE _TFFTURNO	12
#DEFINE _TFFDTURNO	13
#DEFINE _TFFCARGO	14
#DEFINE _TFFDCARGO	15
#DEFINE _TFFCALCMD	16
#DEFINE _TFFNARMA	17
#DEFINE _TFFNCOLE	18
#DEFINE _TFFPRCVEN	19
#DEFINE _TFFDESCON	20
#DEFINE _TFFVALDES	21
#DEFINE _TFFPRCVEN	22
#DEFINE _TFFLUCRO	23
#DEFINE _TFFTXLUCR	24
#DEFINE _TFFADM		25
#DEFINE _TFFTXADM	26
#DEFINE _TFFSUBTOT	27	
#DEFINE _TFFTOTMI	28
#DEFINE _TFFTOTMC	29
#DEFINE _TFFTOTAL	30
#DEFINE _TFFESCALA	31
#DEFINE _TFFCALEND	32
#DEFINE _TFFSEQTRN	33
#DEFINE _TFFCNTREC 	34
#DEFINE _TFFTESPED 	35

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
#DEFINE _TFGTESPED	20

STATIC aLocal := {}
STATIC aRecursos := {}

//----------------------------------------------------------
/*/{Protheus.doc} ModelDef()
Model - Cortesia Recursos Humanos

@Return 	model
@author 	Serviços
@since 		10/04/2014
/*/
//----------------------------------------------------------
Static Function ModelDef()

Local oModel

Local oStrCabec := FWFormStruct(1,"TFL")
Local oStrGrid  := FWFormStruct(1,"TFF")
Local aAux		  := {}
Local bCommit   := { |oModel| At740ACommit(oModel) }

oStrCabec:SetProperty( "TFL_CODPAI", MODEL_FIELD_OBRIGAT, .F. )
oStrGrid:RemoveField('TFF_SUBTOT')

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
					 
oStrGrid:SetProperty("TFF_PERINI",MODEL_FIELD_VALID,{|oMdlVld|At740VldDt("TFF_GRID","TFF_PERINI","TFF_PERINI","TFF_PERFIM", Nil, .T. )})
oStrGrid:SetProperty("TFF_PERFIM",MODEL_FIELD_VALID,{|oMdlVld|At740VldDt("TFF_GRID","TFF_PERFIM","TFF_PERINI","TFF_PERFIM", NIL, .T. )})

oStrGrid:SetProperty( "TFF_PRCVEN", MODEL_FIELD_OBRIGAT, .F. )

If IsInCallStack("At870GerOrc")

	oStrGrid:SetProperty( "TFF_PRCVEN", MODEL_FIELD_OBRIGAT, .T. )
	
	xAux := FwStruTrigger( 'TFF_SUBTOT', 'TFF_TOTAL', 'At740AInPad()',.F.)
	oStrGrid:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])
	
	xAux := FwStruTrigger( 'TFF_TXLUCR', 'TFF_TOTAL', 'At740InPad()',.F.)
	oStrGrid:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])	
		
	xAux := FwStruTrigger( 'TFF_TXADM', 'TFF_TOTAL', 'At740InPad()',.F.)
	oStrGrid:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

	oStrGrid:SetProperty('TFF_PRCVEN',MODEL_FIELD_VALID,{|oModel|At740VlVlr("TFF_GRID","TFF_PRCVEN",oModel)})

Else
	oStrGrid:SetProperty( "TFF_PRCVEN", MODEL_FIELD_OBRIGAT, .F. )
EndIf

oStrGrid:SetProperty( "TFF_LOCAL",	MODEL_FIELD_OBRIGAT, .F. )
oStrGrid:SetProperty( "TFF_CODPAI", MODEL_FIELD_OBRIGAT, .F. )
//oStrGrid:SetProperty( "TFF_TESPED", MODEL_FIELD_OBRIGAT, .T. )

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New("TECA740A", /*bPreValidacao*/, /*bPosValidacao*/, bCommit, /*bCancel*/ )

oModel:AddFields("TFL_CAB",/*cOwner*/,oStrCabec, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )

oModel:AddGrid( "TFF_GRID", "TFL_CAB", oStrGrid,/*bLinePre*/,/*bLinePost*/, /*bPreVal*/, /*bPosVal*/)
oModel:SetRelation( "TFF_GRID", { { "TFF_FILIAL", "xFilial('TFF')" }, { "TFF_CODPAI", "TFL_CODIGO" } }, TFF->(IndexKey(3)) )

oModel:GetModel("TFF_GRID"):SetOptional(.T.)

oModel:SetPrimaryKey( {} )
oModel:SetDescription(STR0001) // "Cortesia de Recursos Humanos"

oModel:SetActivate( {|oModel| InitDados( oModel ) } )
 									  
Return(oModel)


//----------------------------------------------------------
/*/{Protheus.doc} ViewDef()
View - Cortesia Recursos Humanos

@Return 	view
@author 	Serviços
@since 		10/04/2014
/*/
//----------------------------------------------------------
Static Function ViewDef()

Local oView
Local oModel := FWLoadModel("TECA740A")

Local oStrCabec := FWFormStruct( 2, "TFL", {|cCpo| At740SelFields( "TFL", Alltrim(cCpo) ) .And. ;
														  At740ASelFlds( "TFL", Alltrim(cCpo) ) } )
Local oStrGrid  := FWFormStruct( 2, "TFF", {|cCpo| At740SelFields( "TFF", Alltrim(cCpo) ) .And. ;
														  At740ASelFlds( "TFF", Alltrim(cCpo) ) } )
													    
oStrCabec:SetProperty("*",MVC_VIEW_CANCHANGE, .F.)
oStrGrid:RemoveField('TFF_SUBTOT')

oView := FWFormView():New()
oView:SetModel( oModel )

oView:SetDescription(STR0001) // "Cortesia de Recursos Humanos"
oView:SetCloseOnOk({|| .T. } )

oView:AddField( "VIEW_CAB"  , oStrCabec , "TFL_CAB"  )
oView:AddGrid( "VIEW_GRID" , oStrGrid  , "TFF_GRID" )

oStrGrid:RemoveField("TFF_REFVLR")


//--------------------------------------
//		Cria os Box's
//--------------------------------------
oView:CreateHorizontalBox( "TOP"   , 25 )
oView:CreateHorizontalBox( "DOWN"	, 75 )  

//--------------------------------------
//		Associa os componentes ao Box
//--------------------------------------
oView:SetOwnerView( "VIEW_CAB" , "TOP" 	)
oView:SetOwnerView( "VIEW_GRID", "DOWN" 	)

oView:EnableTitleView( "VIEW_GRID", STR0002 )  // "Recursos Humanos"

// Incrementa automaticamente o campo ao incluir uma nova linha
oView:AddIncrementField( "TFF_GRID", "TFF_ITEM" )

Return(oView)


//----------------------------------------------------------
/*/{Protheus.doc} InitDados()
Inicializa as informações da Cortesia Recursos Humanos

@sample 	InitDados()

@param  	oModel, Objeto, objeto geral do model que será alterado

@author 	Serviços
@since 		14/04/2013
/*/
//----------------------------------------------------------
Static Function InitDados(oModel)

Local aSaveRows := {}
Local cGsDsGcn 	:= ""

If oModel:GetOperation() == MODEL_OPERATION_INSERT 
	cGsDsGcn	:= SuperGetMv("MV_GSDSGCN",,"2")
Else
	cGsDsGcn	:= TFJ->TFJ_DSGCN
EndIf

At740ASetModel( oModel, aLocal, aRecursos )

If cGsDsGcn == "1"
	oModel:GetModel('TFF_GRID'):GetStruct():SetProperty('TFF_TESPED',MODEL_FIELD_OBRIGAT,.T.)	
Endif

FwRestRows( aSaveRows )

Return(Nil)


//----------------------------------------------------------
/*/{Protheus.doc} At740ASetLoc()
Alimenta as informações do array de locais para o carregamento do grid

@sample 	At740ASetLoc()

@param  	oMdlLocal, Objeto, objeto geral do model que será utilizado
			para popular o array
@param 		lRot704A, Boolean, verifica se esta sendo executado pela 
			cortesia de RH.			
@param  	cLocal, String, local utilizado para a pesquisa

@author 	Serviços
@since 		14/04/2013
/*/
//----------------------------------------------------------
Function At740ASetLoc( oMdlLocal, lRot704A, cLocal )

 Local aLocal704A := {}
Local aLenLocal	:= 0

If oMdlLocal:SeekLine({{ "TFL_LOCAL", cLocal }})

	aAdd( aLocal704A, Array(_TFJCNTREC) )	
	
	aLenLocal := Len(aLocal704A)
		
	aLocal704A[aLenLocal][_TFLLOCAL ]  := oMdlLocal:GetValue("TFL_LOCAL") 
	aLocal704A[aLenLocal][_TFLDESLOC ] := oMdlLocal:GetValue("TFL_DESLOC") 
	aLocal704A[aLenLocal][_TFLMUNIC ]  := oMdlLocal:GetValue("TFL_MUNIC") 
	aLocal704A[aLenLocal][_TFLESTADO ] := oMdlLocal:GetValue("TFL_ESTADO") 
	aLocal704A[aLenLocal][_TFLDTINI ]  := oMdlLocal:GetValue("TFL_DTINI") 
	aLocal704A[aLenLocal][_TFLDTFIM ]  := oMdlLocal:GetValue("TFL_DTFIM") 
	aLocal704A[aLenLocal][_TFLPEDTIT]  := oMdlLocal:GetValue("TFL_PEDTIT")
	aLocal704A[aLenLocal][_TFJCNTREC]  := oMdlLocal:GetModel():GetModel("TFJ_REFER"):GetValue("TFJ_CNTREC")
EndIf

If lRot704A
	aLocal := aLocal704A
EndIf		  

Return(aLocal704A)


//----------------------------------------------------------
/*/{Protheus.doc} At740ASetRec()
Alimenta as informações do array de locais para o carregamento do grid

@sample 	At740ASetRec()

@param  	oModel, Objeto, objeto geral do model que será utilizado
			para popular o array
@param 		lRot704A, Boolean, verifica se esta sendo executado pela 
			cortesia de RH.			
@param  	cLocal, String, local utilizado para a pesquisa

@author 	Serviços
@since 		14/04/2013
/*/
//----------------------------------------------------------
Function At740ASetRec( oModel, lRot704A, cLocal )

Local oModelLC := oModel:GetModel("TFL_LOC")
Local oModelRH := oModel:GetModel("TFF_RH")
Local aRec704A := {}
Local nLenRec  := 0
Local cGsDsGcn := ""
Local nI

If oModel:GetOperation() == MODEL_OPERATION_INSERT 
	cGsDsGcn	:= SuperGetMv("MV_GSDSGCN",,"2")
Else
	cGsDsGcn	:= TFJ->TFJ_DSGCN
EndIf

If oModelLC:SeekLine({{ "TFL_LOCAL", cLocal }})

	For nI:=1 To oModelRH:Length()
		
		oModelRH:GoLine(nI)
		
		If oModelRH:IsDeleted()
			Loop
		EndIf
		
		If lRot704A .Or. IsInCallStack("At870GerOrc") 
			If oModelRH:GetValue("TFF_COBCTR") <> "2"				
				Loop
			EndIf
		EndIf
	
		aAdd( aRec704A, Array(_TFFTESPED) )		
	
		nLenRec := Len(aRec704A) 
					
		aRec704A[nLenRec][_TFFITEM ] := oModelRH:GetValue("TFF_ITEM")
		aRec704A[nLenRec][_TFFPRODUT ] := oModelRH:GetValue("TFF_PRODUT")
		aRec704A[nLenRec][_TFFDESCRI ] := oModelRH:GetValue("TFF_DESCRI")
		aRec704A[nLenRec][_TFFUM ] := oModelRH:GetValue("TFF_UM")
		aRec704A[nLenRec][_TFFQTDVEN ] := oModelRH:GetValue("TFF_QTDVEN")
		aRec704A[nLenRec][_TFFPERINI ] := oModelRH:GetValue("TFF_PERINI")
		aRec704A[nLenRec][_TFFPERFIM ] := oModelRH:GetValue("TFF_PERFIM")
		aRec704A[nLenRec][_TFFHORAIN ] := oModelRH:GetValue("TFF_HORAIN")
		aRec704A[nLenRec][_TFFHORAFI ] := oModelRH:GetValue("TFF_HORAFI")
		aRec704A[nLenRec][_TFFFUNCAO ] := oModelRH:GetValue("TFF_FUNCAO")
		aRec704A[nLenRec][_TFFDFUNC ] := oModelRH:GetValue("TFF_DFUNC")
		aRec704A[nLenRec][_TFFTURNO ] := oModelRH:GetValue("TFF_TURNO")
		aRec704A[nLenRec][_TFFDTURNO ] := oModelRH:GetValue("TFF_DTURNO")
		aRec704A[nLenRec][_TFFCARGO ] := oModelRH:GetValue("TFF_CARGO")
		aRec704A[nLenRec][_TFFDCARGO ] := oModelRH:GetValue("TFF_DCARGO")
		aRec704A[nLenRec][_TFFCALCMD ] := oModelRH:GetValue("TFF_CALCMD")
		aRec704A[nLenRec][_TFFNARMA ] := oModelRH:GetValue("TFF_NARMA")
		aRec704A[nLenRec][_TFFNCOLE ] := oModelRH:GetValue("TFF_NCOLE")
		aRec704A[nLenRec][_TFFESCALA ] := oModelRH:GetValue("TFF_ESCALA")
		aRec704A[nLenRec][_TFFCALEND ] := oModelRH:GetValue("TFF_CALEND")
		aRec704A[nLenRec][_TFFSEQTRN ] := oModelRH:GetValue("TFF_SEQTRN")
		aRec704A[nLenRec][_TFFCNTREC ] := oModelRH:GetModel():GetModel("TFJ_REFER"):GetValue("TFJ_CNTREC")

		If IsInCallStack("At870GerOrc")
			aRec704A[nLenRec][_TFFPRCVEN ] := oModelRH:GetValue("TFF_PRCVEN")
			aRec704A[nLenRec][_TFFDESCON ] := oModelRH:GetValue("TFF_DESCON")
			aRec704A[nLenRec][_TFFVALDES ] := oModelRH:GetValue("TFF_VALDES")
			aRec704A[nLenRec][_TFFPRCVEN ] := oModelRH:GetValue("TFF_PRCVEN")
			aRec704A[nLenRec][_TFFLUCRO ] := oModelRH:GetValue("TFF_LUCRO")
			aRec704A[nLenRec][_TFFTXLUCR ] := oModelRH:GetValue("TFF_TXLUCR")
			aRec704A[nLenRec][_TFFADM ] := oModelRH:GetValue("TFF_ADM")
			aRec704A[nLenRec][_TFFTXADM ] := oModelRH:GetValue("TFF_TXADM")
			aRec704A[nLenRec][_TFFTOTMI ] := oModelRH:GetValue("TFF_TOTMI")
			aRec704A[nLenRec][_TFFTOTMC ] := oModelRH:GetValue("TFF_TOTMC")
			aRec704A[nLenRec][_TFFTOTAL ] := oModelRH:GetValue("TFF_TOTAL")
		EndIf	

		If cGsDsGcn == "1"
			aRec704A[nLenRec][_TFFTESPED ] := oModelRH:GetValue("TFF_TESPED")
		Endif
	
	Next nI

EndIf

If lRot704A
	aRecursos := aRec704A
EndIf		  

Return(aRec704A)


//----------------------------------------------------------
/*/{Protheus.doc} At740AGet()
Retorna as informações do array de locais para o carregamento do grid

@sample 	At740AGet()


@author 	Serviços
@since 		14/04/2013
/*/
//----------------------------------------------------------
Function At740AGet()
Return(aRecursos)


//----------------------------------------------------------
/*/{Protheus.doc} At740ASetModel()
Atualiza os models com as informações de local e recursos humanos

@sample 	At740ASetModel()

@param  	oMdlLocal, Objeto, objeto geral do model que será utilizado
			para popular o array
@param 		lRot704A, Boolean, verifica se esta sendo executado pela 
			cortesia de RH.			
@param  	cLocal, String, local utilizado para a pesquisa

@author 	Serviços
@since 		14/04/2013
/*/
//----------------------------------------------------------
Function At740ASetModel( oMdlPri, aLocGrid, aRecHumano, aMatImp, aMatCons )

Local oMdlLocal := oMdlPri:GetModel("TFL_CAB")
Local oModelRH  := oMdlPri:GetModel("TFF_GRID")
Local nPosMat	:= 0
Local oStruct	:= Nil
Local bWhen		:= {|| }
Local cGsDsGcn 	:= ""
Local nOper 	:= oMdlPri:GetOperation() 
Local nI, nX, nY

Local oModelMI
Local oModelMC
Local lOrcPrc 	  := SuperGetMv("MV_ORCPRC",,.F.)
Local aModelDados 	:= {}

Default aRecHumano	:= {}
Default aMatImp	  	:= {}
Default aMatCons	:= {}


If nOper == MODEL_OPERATION_INSERT 
	cGsDsGcn	:= SuperGetMv("MV_GSDSGCN",,"2")
Else
	cGsDsGcn	:= TFJ->TFJ_DSGCN
EndIf

If Len(aLocGrid) > 0

	For nI:=1 To Len(aLocGrid)
		
		If nI > 1
			If nOper <> 1
				oMdlLocal:AddLine()
			Else
				oMdlLocal:AddLine(.T.)
			EndIf
		EndIf
		
			aAdd(aModelDados, {"TFL_LOCAL", 		aLocGrid[nI][_TFLLOCAL ] }	) 
			aAdd(aModelDados, {"TFL_DESLOC", 		aLocGrid[nI][_TFLDESLOC ]}	)
			aAdd(aModelDados, {"TFL_MUNIC", 		aLocGrid[nI][_TFLMUNIC ]} 	)   
			aAdd(aModelDados, {"TFL_ESTADO", 		aLocGrid[nI][_TFLESTADO ]} 	)  
			aAdd(aModelDados, {"TFL_DTINI", 		aLocGrid[nI][_TFLDTINI ]} 	)   
			aAdd(aModelDados, {"TFL_DTFIM", 		aLocGrid[nI][_TFLDTFIM ]} 	)   
			aAdd(aModelDados, {"TFL_PEDTIT", 		aLocGrid[nI][_TFLPEDTIT]} 	)
			aAdd(aModelDados, {"TFJ_CNTREC", 		aLocGrid[nI][_TFJCNTREC]} 	)
			aAdd(aModelDados, {"TFL_LOCAL", 		aLocGrid[nI][_TFLLOCAL ]} 	)   
			aAdd(aModelDados, {"TFL_DESLOC", 		aLocGrid[nI][_TFLDESLOC ]} 	)
			aAdd(aModelDados, {"TFL_MUNIC", 		aLocGrid[nI][_TFLMUNIC ]} 	)   
			aAdd(aModelDados, {"TFL_ESTADO", 		aLocGrid[nI][_TFLESTADO ]} 	)  
			aAdd(aModelDados, {"TFL_DTINI", 		aLocGrid[nI][_TFLDTINI ]} 	)   
			aAdd(aModelDados, {"TFL_DTFIM", 		aLocGrid[nI][_TFLDTFIM ]} 	)   
			aAdd(aModelDados, {"TFL_PEDTIT", 		aLocGrid[nI][_TFLPEDTIT]} 	)
			aAdd(aModelDados, {"TFJ_CNTREC", 		aLocGrid[nI][_TFJCNTREC]}	)
			
			AT740ASetCt(aModelDados, oMdlLocal)
			aModelDados := {}
			
		If !lOrcPrc
			If Len(aRecHumano) > 0
			
				For nX:=1 To Len(aRecHumano)
			
					If nX > 1
						If nOper <> 1
							oModelRH:AddLine()
						Else
							oModelRH:AddLine(.T.)
						EndIf
					EndIf
					
						aAdd(aModelDados, {"TFF_ITEM",		 aRecHumano[nX][_TFFITEM ]} )
						aAdd(aModelDados, {"TFF_PRODUT",	 aRecHumano[nX][_TFFPRODUT ]} )
						aAdd(aModelDados, {"TFF_DESCRI",	 aRecHumano[nX][_TFFDESCRI ]} )
						aAdd(aModelDados, {"TFF_UM", 		 aRecHumano[nX][_TFFUM ]} )
						aAdd(aModelDados, {"TFF_QTDVEN", 	 aRecHumano[nX][_TFFQTDVEN ]} )
						aAdd(aModelDados, {"TFF_PERINI", 	 aRecHumano[nX][_TFFPERINI ]} )
						aAdd(aModelDados, {"TFF_PERFIM", 	 aRecHumano[nX][_TFFPERFIM ]} )
						
						oStruct := oModelRH:GetStruct()
						bWhen 	:= oStruct:GetProperty("TFF_PERFIM",MODEL_FIELD_WHEN)
					
						oStruct:SetProperty("TFF_PERFIM",MODEL_FIELD_WHEN,{|| .T. })
						oStruct:SetProperty("TFF_PERFIM",MODEL_FIELD_WHEN,bWhen)
						
						aAdd(aModelDados, {"TFF_HORAIN", 	aRecHumano[nX][_TFFHORAIN ]} )
						aAdd(aModelDados, {"TFF_HORAFI", 	aRecHumano[nX][_TFFHORAFI ]} )
						aAdd(aModelDados, {"TFF_FUNCAO",	aRecHumano[nX][_TFFFUNCAO ]} )
						aAdd(aModelDados, {"TFF_DFUNC", 	aRecHumano[nX][_TFFDFUNC ]} )
						aAdd(aModelDados, {"TFF_TURNO", 	aRecHumano[nX][_TFFTURNO ]} )
						aAdd(aModelDados, {"TFF_DTURNO",	aRecHumano[nX][_TFFDTURNO ]} )
						aAdd(aModelDados, {"TFF_CARGO", 	aRecHumano[nX][_TFFCARGO ]} )
						aAdd(aModelDados, {"TFF_DCARGO",	aRecHumano[nX][_TFFDCARGO ]} )
						aAdd(aModelDados, {"TFF_CALCMD",	aRecHumano[nX][_TFFCALCMD ]} )
						aAdd(aModelDados, {"TFF_NARMA", 	aRecHumano[nX][_TFFNARMA ]} )
						aAdd(aModelDados, {"TFF_NCOLE", 	aRecHumano[nX][_TFFNCOLE ]} )
						aAdd(aModelDados, {"TFF_COBCTR",	 "2"} )
						aAdd(aModelDados, {"TFF_ESCALA", 	aRecHumano[nX][_TFFESCALA ]} )				
						aAdd(aModelDados, {"TFF_CALEND", 	aRecHumano[nX][_TFFCALEND ]} )
						aAdd(aModelDados, {"TFF_SEQTRN", 	aRecHumano[nX][_TFFSEQTRN ]} )				

					If IsInCallStack("At870GerOrc")
						 oModelRH:SetValue( "TFF_PRCVEN", aRecHumano[nX][_TFFPRCVEN ] )
						 oModelRH:SetValue( "TFF_DESCON", aRecHumano[nX][_TFFDESCON ] )
						 oModelRH:SetValue( "TFF_VALDES", aRecHumano[nX][_TFFVALDES ] )
						 oModelRH:SetValue( "TFF_PRCVEN", aRecHumano[nX][_TFFPRCVEN ] )
						 oModelRH:SetValue( "TFF_LUCRO", aRecHumano[nX][_TFFLUCRO ] )
						 oModelRH:SetValue( "TFF_TXLUCR", aRecHumano[nX][_TFFTXLUCR ] )
						 oModelRH:SetValue( "TFF_ADM", aRecHumano[nX][_TFFADM ] )
						 oModelRH:SetValue( "TFF_TXADM", aRecHumano[nX][_TFFTXADM ] )
						 oModelRH:SetValue( "TFF_TOTMI", aRecHumano[nX][_TFFTOTMI ] )
						 oModelRH:SetValue( "TFF_TOTMC", aRecHumano[nX][_TFFTOTMC ] )
						 oModelRH:SetValue( "TFF_TOTAL", aRecHumano[nX][_TFFTOTAL ] )
					EndIf							
					
					If cGsDsGcn == "1"
							aAdd(aModelDados, {"TFF_TESPED", aRecHumano[nX][_TFFTESPED ]} )
					Endif
											
					AT740ASetCt(aModelDados, oModelRH)
					aModelDados := {}
					
					If Len(aMatImp) > 0
					
						oModelMI := oMdlPri:GetModel("TFG_GRID")
					
						nPosMat := aScan( aMatImp, { |x| x[1] == aRecHumano[nX][_TFFITEM ] .And. ;
															 x[2] == aRecHumano[nX][_TFFPRODUT ] } )
															 
						If nPosMat > 0
						
							For nY:=1 To Len(aMatImp[nPosMat][3])
							
								If nY > 1
									If nOper <> 1
										oModelMI:AddLine()
									Else	
										oModelMI:AddLine(.T.)
									EndIf
								EndIf
								
									aAdd(aModelDados,  {"TFG_ITEM",		 aMatImp[nPosMat][3][nY][ _TFGITEM ]} )
									aAdd(aModelDados,  {"TFG_PRODUT",	 aMatImp[nPosMat][3][nY][ _TFGPRODUT ]} )
									aAdd(aModelDados,  {"TFG_DESCRI",	 aMatImp[nPosMat][3][nY][ _TFGDESCRI ]} )
									aAdd(aModelDados,  {"TFG_UM", 		 aMatImp[nPosMat][3][nY][ _TFGUM ]} )
									aAdd(aModelDados,  {"TFG_QTDVEN",	 aMatImp[nPosMat][3][nY][ _TFGQTDVEN ]} )
									aAdd(aModelDados,  {"TFG_PERINI",	 aMatImp[nPosMat][3][nY][ _TFGPERINI ]} )
									aAdd(aModelDados,  {"TFG_PERFIM", 	 aMatImp[nPosMat][3][nY][ _TFGPERFIM ]})
								
									oStruct := oModelMI:GetStruct()
									bWhen 	:= oStruct:GetProperty("TFG_PERFIM",MODEL_FIELD_WHEN)
									oStruct:SetProperty("TFG_PERFIM",MODEL_FIELD_WHEN,{|| .T. })
									oStruct:SetProperty("TFG_PERFIM",MODEL_FIELD_WHEN,bWhen)
									
									aAdd(aModelDados,  { "TFG_TES",		 aMatImp[nPosMat][3][nY][ _TFGTES ]} )
									aAdd(aModelDados,  { "TFG_CODPAI", 	 aMatImp[nPosMat][3][nY][ _TFGCODPAI ]} )
									aAdd(aModelDados,  { "TFG_COBCTR",	 "2" } )	
								
								If IsInCallStack("At870GerOrc")
									oModelMI:SetValue( "TFG_PRCVEN", aMatImp[nPosMat][3][nY][ _TFGPRCVEN ] )
									oModelMI:SetValue( "TFG_TOTAL", aMatImp[nPosMat][3][nY][ _TFGTOTAL ] )
									oModelMI:SetValue( "TFG_VALDES", aMatImp[nPosMat][3][nY][ _TFGVALDES ] )
									oModelMI:SetValue( "TFG_DESCON", aMatImp[nPosMat][3][nY][ _TFGDESCON ] )
									oModelMI:SetValue( "TFG_TOTGER", aMatImp[nPosMat][3][nY][ _TFGTOTGER ] )
									oModelMI:SetValue( "TFG_TXLUCR", aMatImp[nPosMat][3][nY][ _TFGTXLUCR ] )
									oModelMI:SetValue( "TFG_LUCRO", aMatImp[nPosMat][3][nY][ _TFGLUCRO ] )
									oModelMI:SetValue( "TFG_ADM", aMatImp[nPosMat][3][nY][ _TFGADM ] )
									oModelMI:SetValue( "TFG_TXADM", aMatImp[nPosMat][3][nY][ _TFGTXADM ] )
								EndIf													
	
								If cGsDsGcn == "1"			
									aAdd(aModelDados,  {"TFG_TESPED", 	aMatImp[nPosMat][3][nY][ _TFGTESPED ]} )
								Endif													
							
							AT740ASetCt(aModelDados, oModelMI)
							aModelDados := {}
							Next nY					
							
						EndIf
					
					EndIf
					
					If Len(aMatCons) > 0
					
						oModelMC := oMdlPri:GetModel("TFH_GRID")
					
						nPosMat := aScan( aMatCons, { |x| x[1] == aRecHumano[nX][_TFFITEM ] .And. ;
															 x[2] == aRecHumano[nX][_TFFPRODUT ] } )
															 
						If nPosMat > 0
						
							For nY:=1 To Len(aMatCons[nPosMat][3])
							
								If nY > 1
									If nOper <> 1
										oModelMC:AddLine()
									Else
										oModelMC:AddLine(.T.)
									EndIf
								EndIf
								
								aAdd(aModelDados,  { "TFH_ITEM", aMatCons[nPosMat][3][nY][ _TFGITEM ]} )
								aAdd(aModelDados,  { "TFH_PRODUT", aMatCons[nPosMat][3][nY][ _TFGPRODUT ]} )
								aAdd(aModelDados,  { "TFH_DESCRI", aMatCons[nPosMat][3][nY][ _TFGDESCRI ]} )
								aAdd(aModelDados,  { "TFH_UM", aMatCons[nPosMat][3][nY][ _TFGUM ]} )
								aAdd(aModelDados,  { "TFH_QTDVEN", aMatCons[nPosMat][3][nY][ _TFGQTDVEN ]} )
								aAdd(aModelDados,  { "TFH_PERINI", aMatCons[nPosMat][3][nY][ _TFGPERINI ]} )
	
								oStruct := oModelMC:GetStruct()
								bWhen 	:= oStruct:GetProperty("TFH_PERFIM",MODEL_FIELD_WHEN)
								
								oStruct:SetProperty("TFH_PERFIM",MODEL_FIELD_WHEN,{|| .T. })
								
								aAdd(aModelDados,  { "TFH_PERFIM", aMatCons[nPosMat][3][nY][ _TFGPERFIM ]} )
								oStruct:SetProperty("TFH_PERFIM",MODEL_FIELD_WHEN,bWhen)
	
								aAdd(aModelDados,  { "TFH_TES", aMatCons[nPosMat][3][nY][ _TFGTES ]} )	
								aAdd(aModelDados,  { "TFH_CODPAI", aMatCons[nPosMat][3][nY][ _TFGCODPAI ]} )
								aAdd(aModelDados,  { "TFH_COBCTR", "2"} )				
								
								If IsInCallStack("At870GerOrc")
									oModelMC:SetValue( "TFH_PRCVEN", aMatCons[nPosMat][3][nY][ _TFGPRCVEN ] )
									oModelMC:SetValue( "TFH_TOTAL", aMatCons[nPosMat][3][nY][ _TFGTOTAL ] )
									oModelMC:SetValue( "TFH_VALDES", aMatCons[nPosMat][3][nY][ _TFGVALDES ] )
									oModelMC:SetValue( "TFH_DESCON", aMatCons[nPosMat][3][nY][ _TFGDESCON ] )
									oModelMC:SetValue( "TFH_TOTGER", aMatCons[nPosMat][3][nY][ _TFGTOTGER ] )
									oModelMC:SetValue( "TFH_TXLUCR", aMatCons[nPosMat][3][nY][ _TFGTXLUCR ] )
									oModelMC:SetValue( "TFH_LUCRO", aMatCons[nPosMat][3][nY][ _TFGLUCRO ] )
									oModelMC:SetValue( "TFH_ADM", aMatCons[nPosMat][3][nY][ _TFGADM ] )
									oModelMC:SetValue( "TFH_TXADM", aMatCons[nPosMat][3][nY][ _TFGTXADM ] )
								EndIf
							
								If cGsDsGcn == "1"
									aAdd(aModelDados,  { "TFH_TESPED", aMatCons[nPosMat][3][nY][ _TFGTESPED ]} )
								Endif	
													
							AT740ASetCt(aModelDados, oModelMC)
							aModelDados := {}
							Next nY
						
						EndIf
										
					EndIf  
					
				Next nX
		
				oModelRH:GoLine(1)
				
			EndIf
		Else
			If Len(aRecHumano) > 0
			
				For nX:=1 To Len(aRecHumano)
				
					If nX > 1
						If nOper <> 1
							oModelRH:AddLine()
						Else
							oModelRH:AddLine(.T.)
						EndIf
					EndIf
					
					aAdd(aModelDados,{ "TFF_ITEM", aRecHumano[nX][_TFFITEM ]} )
					aAdd(aModelDados,{ "TFF_PRODUT", aRecHumano[nX][_TFFPRODUT ]} )
					aAdd(aModelDados,{ "TFF_DESCRI", aRecHumano[nX][_TFFDESCRI ]} )
					aAdd(aModelDados,{ "TFF_UM", aRecHumano[nX][_TFFUM ]} )
					aAdd(aModelDados,{ "TFF_QTDVEN", aRecHumano[nX][_TFFQTDVEN ]} )
					aAdd(aModelDados,{ "TFF_PERINI", aRecHumano[nX][_TFFPERINI ]}  )
					
					oStruct := oModelRH:GetStruct()
					bWhen 	:= oStruct:GetProperty("TFF_PERFIM",MODEL_FIELD_WHEN)
					oStruct:SetProperty("TFF_PERFIM",MODEL_FIELD_WHEN,{|| .T. })
					
					aAdd(aModelDados,{ "TFF_PERFIM", aRecHumano[nX][_TFFPERFIM ]} )
					
					oStruct:SetProperty("TFF_PERFIM",MODEL_FIELD_WHEN,bWhen)
	
					aAdd(aModelDados,{ "TFF_HORAIN", aRecHumano[nX][_TFFHORAIN ]} )
					aAdd(aModelDados,{ "TFF_HORAFI", aRecHumano[nX][_TFFHORAFI ]} )
					aAdd(aModelDados,{ "TFF_FUNCAO", aRecHumano[nX][_TFFFUNCAO ]} )
					aAdd(aModelDados,{ "TFF_DFUNC", aRecHumano[nX][_TFFDFUNC ]} )
					aAdd(aModelDados,{ "TFF_TURNO", aRecHumano[nX][_TFFTURNO ]} )
					aAdd(aModelDados,{ "TFF_DTURNO", aRecHumano[nX][_TFFDTURNO ]} )
					aAdd(aModelDados,{ "TFF_CARGO", aRecHumano[nX][_TFFCARGO ]} )
					aAdd(aModelDados,{ "TFF_DCARGO", aRecHumano[nX][_TFFDCARGO ]} )
					aAdd(aModelDados,{ "TFF_CALCMD", aRecHumano[nX][_TFFCALCMD ]} )
					aAdd(aModelDados,{ "TFF_NARMA", aRecHumano[nX][_TFFNARMA ]} )
					aAdd(aModelDados,{ "TFF_NCOLE", aRecHumano[nX][_TFFNCOLE ]} )
					aAdd(aModelDados,{ "TFF_COBCTR", "2"} )
					aAdd(aModelDados,{ "TFF_ESCALA", aRecHumano[nX][_TFFESCALA ]} )				
					aAdd(aModelDados,{ "TFF_CALEND", aRecHumano[nX][_TFFCALEND ]} )
					aAdd(aModelDados,{ "TFF_SEQTRN", aRecHumano[nX][_TFFSEQTRN ]} )				
					
					If IsInCallStack("At870GerOrc")
						 oModelRH:SetValue( "TFF_PRCVEN", aRecHumano[nX][_TFFPRCVEN ] )
						 oModelRH:SetValue( "TFF_DESCON", aRecHumano[nX][_TFFDESCON ] )
						 oModelRH:SetValue( "TFF_VALDES", aRecHumano[nX][_TFFVALDES ] )
						 oModelRH:SetValue( "TFF_PRCVEN", aRecHumano[nX][_TFFPRCVEN ] )
						 oModelRH:SetValue( "TFF_LUCRO", aRecHumano[nX][_TFFLUCRO ] )
						 oModelRH:SetValue( "TFF_TXLUCR", aRecHumano[nX][_TFFTXLUCR ] )
						 oModelRH:SetValue( "TFF_ADM", aRecHumano[nX][_TFFADM ] )
						 oModelRH:SetValue( "TFF_TXADM", aRecHumano[nX][_TFFTXADM ] )
						 oModelRH:SetValue( "TFF_TOTMI", aRecHumano[nX][_TFFTOTMI ] )
						 oModelRH:SetValue( "TFF_TOTMC", aRecHumano[nX][_TFFTOTMC ] )
						 oModelRH:SetValue( "TFF_TOTAL", aRecHumano[nX][_TFFTOTAL ] )
					EndIf							
					
					If cGsDsGcn == "1"
						aAdd(aModelDados,{ "TFF_TESPED", aRecHumano[nX][_TFFTESPED ]} )
					Endif
					
					AT740ASetCt(aModelDados, oModelRH)
					aModelDados := {}
										
				Next nX
				oModelRH:GoLine(1)
			EndIf		
	
			If  Len(aMatImp) > 0
				oModelMI := oMdlPri:GetModel("TFG_GRID")
				For nY:=1 To Len(aMatImp[1,3])
	
					If nY > 1
						If nOper <> 1
							oModelMI:AddLine()
						Else
							oModelMI:AddLine(.T.)
						EndIf
					EndIf
						
					aAdd(aModelDados,{ "TFG_ITEM", aMatImp[1][3][nY][ _TFGITEM ]} )
					aAdd(aModelDados,{ "TFG_PRODUT", aMatImp[1][3][nY][ _TFGPRODUT ]} )
					aAdd(aModelDados,{ "TFG_DESCRI", aMatImp[1][3][nY][ _TFGDESCRI ]} )
					aAdd(aModelDados,{ "TFG_UM", aMatImp[1][3][nY][ _TFGUM ]} )
					aAdd(aModelDados,{ "TFG_QTDVEN", aMatImp[1][3][nY][ _TFGQTDVEN ]} )
					aAdd(aModelDados,{ "TFG_PERINI", aMatImp[1][3][nY][ _TFGPERINI ]} )
					aAdd(aModelDados,{ "TFG_PERFIM", aMatImp[1][3][nY][ _TFGPERFIM ]} )
					aAdd(aModelDados,{ "TFG_TES", aMatImp[1][3][nY][ _TFGTES ]} )
					aAdd(aModelDados,{ "TFG_CODPAI", aMatImp[1][3][nY][ _TFGCODPAI ]} )
					aAdd(aModelDados,{ "TFG_COBCTR", "2"} )		
						
					If IsInCallStack("At870GerOrc")
						oModelMI:SetValue( "TFG_PRCVEN", aMatImp[1][3][nY][ _TFGPRCVEN ] )
						oModelMI:SetValue( "TFG_TOTAL", aMatImp[1][3][nY][ _TFGTOTAL ] )
						oModelMI:SetValue( "TFG_VALDES", aMatImp[1][3][nY][ _TFGVALDES ] )
						oModelMI:SetValue( "TFG_DESCON", aMatImp[1][3][nY][ _TFGDESCON ] )
						oModelMI:SetValue( "TFG_TOTGER", aMatImp[1][3][nY][ _TFGTOTGER ] )
						oModelMI:SetValue( "TFG_TXLUCR", aMatImp[1][3][nY][ _TFGTXLUCR ] )
						oModelMI:SetValue( "TFG_LUCRO", aMatImp[1][3][nY][ _TFGLUCRO ] )
						oModelMI:SetValue( "TFG_ADM", aMatImp[1][3][nY][ _TFGADM ] )
						oModelMI:SetValue( "TFG_TXADM", aMatImp[1][3][nY][ _TFGTXADM ] )
					EndIf	
					
					If cGsDsGcn == "1"			
						aAdd(aModelDados,{ "TFG_TESPED", aMatImp[1][3][nY][ _TFGTESPED ]} )
					Endif	
																		
					AT740ASetCt(aModelDados, oModelMI)
					aModelDados := {}
					
				Next nY
			EndIf								
				
			If Len(aMatCons) > 0
				oModelMC := oMdlPri:GetModel("TFH_GRID")
				For nY:=1 To Len(aMatCons[1,3])
				
					If nY > 1
						if nOper <> 1
							oModelMC:AddLine()
						Else
							oModelMC:AddLine(.T.)
						EndIf
					EndIf
						
					aAdd(aModelDados,{ "TFH_ITEM", aMatCons[1][3][nY][ _TFGITEM ]} )
					aAdd(aModelDados,{ "TFH_PRODUT", aMatCons[1][3][nY][ _TFGPRODUT ]} )
					aAdd(aModelDados,{ "TFH_DESCRI", aMatCons[1][3][nY][ _TFGDESCRI ]} )
					aAdd(aModelDados,{ "TFH_UM", aMatCons[1][3][nY][ _TFGUM ]} )
					aAdd(aModelDados,{ "TFH_QTDVEN", aMatCons[1][3][nY][ _TFGQTDVEN ]} )
					aAdd(aModelDados,{ "TFH_PERINI", aMatCons[1][3][nY][ _TFGPERINI ]} )
					aAdd(aModelDados,{ "TFH_PERFIM", aMatCons[1][3][nY][ _TFGPERFIM ]} )
					aAdd(aModelDados,{ "TFH_TES", aMatCons[1][3][nY][ _TFGTES ]} )
					aAdd(aModelDados,{ "TFH_CODPAI", aMatCons[1][3][nY][ _TFGCODPAI ]} )
					aAdd(aModelDados,{ "TFH_COBCTR", "2"} )		
						
					If IsInCallStack("At870GerOrc")
						oModelMC:SetValue( "TFH_PRCVEN", aMatCons[1][3][nY][ _TFGPRCVEN ] )
						oModelMC:SetValue( "TFH_TOTAL", aMatCons[1][3][nY][ _TFGTOTAL ] )
						oModelMC:SetValue( "TFH_VALDES", aMatCons[1][3][nY][ _TFGVALDES ] )
						oModelMC:SetValue( "TFH_DESCON", aMatCons[1][3][nY][ _TFGDESCON ] )
						oModelMC:SetValue( "TFH_TOTGER", aMatCons[1][3][nY][ _TFGTOTGER ] )
						oModelMC:SetValue( "TFH_TXLUCR", aMatCons[1][3][nY][ _TFGTXLUCR ] )
						oModelMC:SetValue( "TFH_LUCRO", aMatCons[1][3][nY][ _TFGLUCRO ] )
						oModelMC:SetValue( "TFH_ADM", aMatCons[1][3][nY][ _TFGADM ] )
						oModelMC:SetValue( "TFH_TXADM", aMatCons[1][3][nY][ _TFGTXADM ] )
					EndIf	
					
					If cGsDsGcn == "1"
						aAdd(aModelDados,{ "TFH_TESPED", aMatCons[1][3][nY][ _TFGTESPED ]} )
					Endif						
																				
				AT740ASetCt(aModelDados, oModelMC)
				aModelDados := {}
				
				Next nY
			EndIf								
		EndIf			
	Next nI	
EndIf

Return(Nil)


//----------------------------------------------------------
/*/{Protheus.doc} At740ACommit()
Atualiza os models com as informações de local e recursos humanos

@sample 	At740ACommit()

@author 	Serviços
@since 		14/04/2013
/*/
//----------------------------------------------------------
Static Function At740ACommit(oModel)

Local oModelRH := oModel:GetModel("TFF_GRID")
Local aRecHum  := {}
Local nLenRec  := 0
Local cGsDsGcn 	:= ""

Local nI

If oModel:GetOperation() == MODEL_OPERATION_INSERT 
	cGsDsGcn	:= SuperGetMv("MV_GSDSGCN",,"2")
Else
	cGsDsGcn	:= TFJ->TFJ_DSGCN
EndIf

For nI:=1 To oModelRH:Length()
	
	oModelRH:GoLine(nI)
			
	If !oModelRH:IsDeleted()

		aAdd( aRecHum, Array(_TFFTESPED) )

		nLenRec := Len(aRecHum)
		 				
		aRecHum[nLenRec][_TFFITEM ] := oModelRH:GetValue("TFF_ITEM")
		aRecHum[nLenRec][_TFFPRODUT ] := oModelRH:GetValue("TFF_PRODUT")
		aRecHum[nLenRec][_TFFDESCRI ] := oModelRH:GetValue("TFF_DESCRI")
		aRecHum[nLenRec][_TFFUM ] := oModelRH:GetValue("TFF_UM")
		aRecHum[nLenRec][_TFFQTDVEN ] := oModelRH:GetValue("TFF_QTDVEN")
		aRecHum[nLenRec][_TFFPERINI ] := oModelRH:GetValue("TFF_PERINI")
		aRecHum[nLenRec][_TFFPERFIM ] := oModelRH:GetValue("TFF_PERFIM")
		aRecHum[nLenRec][_TFFHORAIN ] := oModelRH:GetValue("TFF_HORAIN")
		aRecHum[nLenRec][_TFFHORAFI ] := oModelRH:GetValue("TFF_HORAFI")
		aRecHum[nLenRec][_TFFFUNCAO ] := oModelRH:GetValue("TFF_FUNCAO")
		aRecHum[nLenRec][_TFFDFUNC ] := oModelRH:GetValue("TFF_DFUNC")
		aRecHum[nLenRec][_TFFTURNO ] := oModelRH:GetValue("TFF_TURNO")
		aRecHum[nLenRec][_TFFDTURNO ] := oModelRH:GetValue("TFF_DTURNO")
		aRecHum[nLenRec][_TFFCARGO ] := oModelRH:GetValue("TFF_CARGO")
		aRecHum[nLenRec][_TFFDCARGO ] := oModelRH:GetValue("TFF_DCARGO")
		aRecHum[nLenRec][_TFFCALCMD ] := oModelRH:GetValue("TFF_CALCMD")
		aRecHum[nLenRec][_TFFNARMA ] := oModelRH:GetValue("TFF_NARMA")
		aRecHum[nLenRec][_TFFNCOLE ] := oModelRH:GetValue("TFF_NCOLE")
		aRecHum[nLenRec][_TFFESCALA ] := oModelRH:GetValue("TFF_ESCALA")
		aRecHum[nLenRec][_TFFCALEND ] := oModelRH:GetValue("TFF_CALEND")
		aRecHum[nLenRec][_TFFSEQTRN ] := oModelRH:GetValue("TFF_SEQTRN")
		
		If IsInCallStack("At870GerOrc")
			aRecHum[nLenRec][_TFFPRCVEN ] := oModelRH:GetValue("TFF_PRCVEN")
			aRecHum[nLenRec][_TFFDESCON ] := oModelRH:GetValue("TFF_DESCON")
			aRecHum[nLenRec][_TFFVALDES ] := oModelRH:GetValue("TFF_VALDES")
			aRecHum[nLenRec][_TFFPRCVEN ] := oModelRH:GetValue("TFF_PRCVEN")
			aRecHum[nLenRec][_TFFLUCRO ] := oModelRH:GetValue("TFF_LUCRO")
			aRecHum[nLenRec][_TFFTXLUCR ] := oModelRH:GetValue("TFF_TXLUCR")
			aRecHum[nLenRec][_TFFADM ] := oModelRH:GetValue("TFF_ADM")
			aRecHum[nLenRec][_TFFTXADM ] := oModelRH:GetValue("TFF_TXADM")
			aRecHum[nLenRec][_TFFTOTMI ] := oModelRH:GetValue("TFF_TOTMI")
			aRecHum[nLenRec][_TFFTOTMC ] := oModelRH:GetValue("TFF_TOTMC")
			aRecHum[nLenRec][_TFFTOTAL ] := oModelRH:GetValue("TFF_TOTAL")
		EndIf		
		
		If cGsDsGcn == "1"
			aRecHum[nLenRec][_TFFTESPED ] := oModelRH:GetValue("TFF_TESPED")
		Endif	   	
	EndIf	

Next nI

aRecursos := aRecHum
	  
Return( .T. )


//------------------------------------------------------------------------------
/*/{Protheus.doc} At740ASelFlds
	Filtra os campos de controle da rotina para não serem exibidos na view
	
@sample 	At740ASelFlds()
 
@since		27/11/2013       

@param   	cTab, Caracter, Código da tabela a ter o campo avaliado
@param   	cCpoAval, Caracter, Código do campo a ser avaliado

@version	P12

@return 	lRet, Logico, define se o campo deve ser apresentado na view
/*/
//------------------------------------------------------------------------------
Function At740ASelFlds( cTab, cCpoAval )

Local lRet  := .T.

If ! IsInCallStack("At870GerOrc")
	If !Empty( cTab ) .And. !Empty( cCpoAval )
		
		If cTab == 'TFL'
		
			lRet := !( cCpoAval $ "TFL_TOTRH+TFL_TOTMI+TFL_TOTMC+TFL_TOTLE+TFL_TOTAL" )			
		
		ElseIf cTab == 'TFF'
		
			lRet := !( cCpoAval $ "TFF_PRCVEN+TFF_DESCON+TFF_VALDES+TFF_PRCVEN+TFF_LUCRO+TFF_TXLUCR" )
			lRet := lRet .And. !( cCpoAval $ "TFF_ADM+TFF_TXADM+TFF_COBCTR+TFF_SUBTOT+TFF_TOTMI+TFF_TOTMC+TFF_TOTAL+TFF_VLRMAT" )		
					
		ElseIf cTab == 'TFG'	
						
			lRet := !( cCpoAval $ "TFG_PRCVEN+TFG_TOTAL+TFG_VALDES+TFG_DESCON+TFG_TOTGER+TFG_TXLUCR" )
			lRet := lRet .And. !( cCpoAval $ "TFG_LUCRO+TFG_ADM+TFG_TXADM+TFG_COBCTR+TFG_DPRMES+TFG_RESRET+TFG_VLATIV+TFG_VIDMES" )
		
		ElseIf cTab == 'TFH'	
							
			lRet := !( cCpoAval $ "TFH_PRCVEN+TFH_TOTAL+TFH_VALDES+TFH_DESCON+TFH_TOTGER+TFH_TXLUCR" )
			lRet := lRet .And. !( cCpoAval $ "TFH_LUCRO+TFH_ADM+TFH_TXADM+TFH_COBCTR+TFH_VIDMES+TFH_DPRMES"	)				

		Else
		
			lRet := .F.
			
		EndIf
	
	Else
		lRet := .F.
	EndIf
EndIf	
	
Return lRet


//------------------------------------------------------------------------------
/*/{Protheus.doc} At740InPad
	
Função para inicializador padrão do total 

@sample 	AtIniPadMvc()

@since		02/10/2013       
@version	P11.90

@return 	nRet, retorna o resultado do cálculo

/*/
//------------------------------------------------------------------------------
Function At740AInPad()

Local aArea	:= GetArea()
Local oModel	:= FwModelActive()
Local oMdlRh	:= oModel:GetModel("TFF_GRID")
Local nTotRh 	:= oMdlRh:GetValue("TFF_SUBTOT")
Local nTotMI	:= oMdlRh:GetValue("TFF_TOTMI")
Local nTotMC	:= oMdlRh:GetValue("TFF_TOTMC")
Local nLucro	:= oMdlRh:GetValue("TFF_TXLUCR")
Local nTxAdm	:= oMdlRh:GetValue("TFF_TXADM")
Local nRet		:= 0

nRet := nTotRh+nTotMI+nTotMC+nLucro+nTxAdm
			
RestArea(aArea)

Return nRet


//------------------------------------------------------------------------------
/*/{Protheus.doc} At740AVerABB
	
Verifica se existe agendamento para o recurso do contrato

@sample 	At740AVerABB( cCodTFF )

@param 		cCodTFF - Codigo do recurso humano do contrato
		
@since		02/10/2013       
@version	P11.90

@return 	nRet, retorna o resultado do cálculo

/*/
//------------------------------------------------------------------------------
Function At740AVerABB( cCodTFF )

Local cRet 	  := .F.
Local cAliasABB := GetNextAlias()

BeginSql Alias cAliasABB

	SELECT 
		ABB.ABB_CODIGO 
	FROM 
		%Table:ABQ% ABQ
	JOIN %Table:ABB% ABB ON 
		ABB.ABB_FILIAL = %xFilial:ABB% AND 
		ABB.ABB_IDCFAL = ABQ.ABQ_CONTRT || ABQ.ABQ_ITEM || ABQ.ABQ_ORIGEM AND
		ABB.%NotDel%
	WHERE 
		ABQ.ABQ_FILIAL = %xFilial:ABQ% AND 
		ABQ.ABQ_CODTFF = %Exp:cCodTFF% AND 
		ABQ.%NotDel%

EndSql

If ((cAliasABB)->(Eof()) .And. (cAliasABB)->(Bof()))	
	lRet := .T. 
EndIf 

(cAliasABB)->(dbCloseArea())

Return(lRet)

/*/{Protheus.doc} AT740ASetCt
	

Função utilizada para garantir que os valores das cortesias de RH, MI, e MC não sejam alteradas em modo de visualização

@sample 	AT740ASetCt( cFieldName, aValue, nOper  )
@param 		aDados - Array com os nomes dos campos e valores
@param		oModel - Modelo de dados utilizado
@since		02/04/2018     
@author		diego.bezerra  

/*/
//------------------------------------------------------------------------------
Function AT740ASetCt (aDados, oModel)

Local nI := 1
Local nOper := oModel:GetOperation()

If nOper <> 1
  For nI:=1 To Len(aDados)
	oModel:SetValue(aDados[nI][1], aDados[nI][2])
  Next nI
Else
  For nI:=1 To Len(aDados)
	oModel:LoadValue(aDados[nI][1], aDados[nI][2])
  Next nI
EndIf

Return


