#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'GTPA103.CH'


//-------------------------------------------------------------------
/*/{Protheus.doc} GTPA103
Bilhetes em Poder de Terceiro

@sample GTPA103

@author Thiago Henrique dos Santos - Consultir
@since 16/03/2014
@version P12		

@return nil

/*/
//-------------------------------------------------------------------
Function GTPA103()

Local oBrowse := nil
	
oBrowse := FWMBrowse():New()
oBrowse:SetAlias('GIH')
oBrowse:SetDescription(STR0001)	//#"Bilhetes em Poder de Terceiro"

oBrowse:Activate()

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Definição do modelo de Dados

@author Thiago Henrique dos Santos - Consultir
@since 16/03/2014
@version P12

@return oModel Objeto do Model		

/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oModel   := nil
Local oStruGIH := FWFormStruct(1,'GIH')

oModel := MPFormModel():New('GTPA103',,{|| fVldMod(oModel)},{|oModel| fGravaArq(oModel)})

oStruGIH:SetProperty( "GIH_NUMINI", MODEL_FIELD_VALID, {|| fValidGIH(oModel,"GIH_NUMINI" )} )
oStruGIH:SetProperty( "GIH_NUMFIM", MODEL_FIELD_VALID, {|| fValidGIH(oModel,"GIH_NUMFIM" )} )

oModel:AddFields('GIHMASTER',/*cOwner*/,oStruGIH)
oModel:GetModel('GIHMASTER'):SetDescription(STR0001)		//Dados da Localidade

oModel:SetPrimaryKey({"GIH_FILIAL","GIH_NUMTRA"})

Return oModel


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Definição da interface

@author Thiago Henrique dos Santos - Consultir
@since 36/03/2014
@version P12

@return oView  Objeto da View
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel   := FWLoadModel( 'GTPA103' )  
Local oView    := FWFormView():New()
Local oStruGIH := FWFormStruct(2, 'GIH')

oView:SetModel(oModel)
oView:SetDescription(STR0001)	//"Bilhetes em Poder de Terceiro"
oView:AddField('VIEW_GIH' ,oStruGIH,'GIHMASTER')
oView:CreateHorizontalBox('TELA', 100)
oView:SetOwnerView('VIEW_GIH','TELA')

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Definição do Menu

@author Thiago Henrique dos Santos - Consultir
@since 16/04/2014
@version P12

@return aRotina  Array com as opções do menu
	
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aRotina := {}

ADD OPTION aRotina TITLE STR0002 ACTION 'VIEWDEF.GTPA103' OPERATION 2 ACCESS 0 //# "Visualizar"
ADD OPTION aRotina TITLE STR0003 ACTION 'VIEWDEF.GTPA103' OPERATION 3 ACCESS 0 //# "Incluir" 
ADD OPTION aRotina TITLE STR0004 ACTION 'VIEWDEF.GTPA103' OPERATION 5 ACCESS 0 //# "Estornar"

Return aRotina


//-----------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} fVldMod(oModel)
Validação do Modelo
      
@param 	oModel  Modelo 

@return lRet

@author Thiago Henrique dos Santos
@since 23/04/2014
@version P12
/*/
//-----------------------------------------------------------------------------------------------------------------
Static Function fVldMod(oModel)

Local lRet 	   := .T.
Local nOperation := oModel:GetOperation()
Local cMov			:= oModel:GetValue('GIHMASTER','GIH_TPMOV')
Local cCodMtrz 	:= Space(TamSX3("GIH_AGENCI")[1])
Local cAgencia	:= oModel:GetValue('GIHMASTER','GIH_AGENCI')
Local cSerie  	:= oModel:GetValue('GIHMASTER','GIH_SERIE')
Local cNumIni 	:= oModel:GetValue('GIHMASTER','GIH_NUMINI')
Local cNumFim 	:= oModel:GetValue('GIHMASTER','GIH_NUMFIM')
Local dData   	:= oModel:GetValue('GIHMASTER','GIH_DATA')
Local cHora   	:= Alltrim(Time())
Local cNumMov  	:= ""
Local cCodTer	:= oModel:GetValue('GIHMASTER','GIH_CODTER')

If nOperation == MODEL_OPERATION_INSERT

	lRet := TPValidaGII(cMov,cCodMtrz,cAgencia,cSerie,cNumIni,cNumFim,dData,cHora,cNumMov,1, cCodTer)
	
ElseIf nOperation == MODEL_OPERATION_DELETE

	lRet := TPValidaGII(cMov,cCodMtrz,cAgencia,cSerie,cNumIni,cNumFim,dData,cHora,cNumMov,2, cCodTer)
	

Endif



Return lRet


//-----------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} fGravaArq(oModel)
Grava modelo e atualiza saldo de bilhetes
      
@param 	oModel  Modelo a ser gravado


@author Hilton Tessari Brandão - Consultir
@since 23/04/2014
@version P12
/*/
//-----------------------------------------------------------------------------------------------------------------
Static Function fGravaArq(oModel)

Local nOperation := oModel:GetOperation()
Local cMov		:= oModel:GetValue('GIHMASTER','GIH_TPMOV')
Local cCodMtrz 	:= Space(TamSX3("GIH_AGENCI")[1])
Local cAgencia	:= oModel:GetValue('GIHMASTER','GIH_AGENCI')
Local cSerie  	:= oModel:GetValue('GIHMASTER','GIH_SERIE')
Local cNumIni 	:= oModel:GetValue('GIHMASTER','GIH_NUMINI')
Local cNumFim 	:= oModel:GetValue('GIHMASTER','GIH_NUMFIM')
Local dData   	:= oModel:GetValue('GIHMASTER','GIH_DATA')
Local cHora   	:= Alltrim(Time())
Local cNumMov  	:= ""
Local cCodTer	:= oModel:GetValue('GIHMASTER','GIH_CODTER')

FWFormCommit( oModel )

If nOperation == MODEL_OPERATION_INSERT

	TPGravaGII(cMov,cCodMtrz,cAgencia,cSerie,cNumIni,cNumFim,dData,cHora,cNumMov,1,cCodTer)
	
ElseIf nOperation == MODEL_OPERATION_DELETE

	TPGravaGII(cMov,cCodMtrz,cAgencia,cSerie,cNumIni,cNumFim,dData,cHora,cNumMov,2,cCodTer)


Endif


Return .T.


//-----------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} fValidGI8(oModel,cCampo)
Validação de Campos
      
@param 	oModel  Modelo
		cCampo	Campo 

@return lRet

@author Thiago Henrique dos Santos - Consultir
@since 23/04/2014
@version P12
/*/
//-----------------------------------------------------------------------------------------------------------------
Static Function fValidGIH(oModel,cCampo)

Local lRet := .T.

If cCampo == "GIH_NUMINI"

	If !Empty(oModel:GetValue("GIHMASTER","GIH_NUMFIM")) .AND.;
		Val(oModel:GetValue("GIHMASTER","GIH_NUMFIM")) < Val(oModel:GetValue("GIHMASTER","GIH_NUMINI"))
	
		Help( ,, 'Help',"GTPA103",STR0005, 1, 0 )//#"Numero inicial de bilhete não pode ser maior que o número final de bilhete."
		
		lRet :=  .F.
		
	ElseIf !Empty(oModel:GetValue("GIHMASTER","GIH_NUMINI"))
	
		oModel:SetValue("GIHMASTER","GIH_NUMINI",StrZero(Val(oModel:GetValue("GIHMASTER","GIH_NUMINI")),TamSx3("GIH_NUMINI")[1]))	
	
	Endif
	
ElseIf cCampo == "GIH_NUMFIM"

	If !Empty(oModel:GetValue("GIHMASTER","GIH_NUMINI")) .AND.;
		Val(oModel:GetValue("GIHMASTER","GIH_NUMFIM")) < Val(oModel:GetValue("GIHMASTER","GIH_NUMINI"))
	
		Help( ,, 'Help',"GTPA103",STR0005, 1, 0 )//#"Numero inicial de bilhete não pode ser maior que o número final de bilhete."
		lRet :=  .F.
		
	ElseIf !Empty(oModel:GetValue("GIHMASTER","GIH_NUMFIM"))
	
		oModel:SetValue("GIHMASTER","GIH_NUMFIM",StrZero(Val(oModel:GetValue("GIHMASTER","GIH_NUMFIM")),TamSx3("GIH_NUMFIM")[1]))
	
	Endif
	
Endif



Return lRet 