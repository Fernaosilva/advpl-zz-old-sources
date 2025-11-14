#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "GTPA000.CH"

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} GTPA000()
Cadastro de Orgãos Poder Concedente - Órgão -  GI0
 
@sample		GTPA000()
 
@return		oBrowse  Retorna o Cadastro de Órgãos
 
@author		Serviços - Inovação
@since			05/03/2014
@version		P12
/*/
//------------------------------------------------------------------------------------------

Function GTPA000()

Local oBrowse		:= Nil

Private aRotina	:= MenuDef()

oBrowse:=FWMBrowse():New()
oBrowse:SetAlias("GI0")
oBrowse:SetDescription(STR0008)// "Poder Concedente"
oBrowse:Activate()

Return oBrowse

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef()
Definição do modelo de Dados
 
@sample		ModelDef()
 
@return		oModel - Retorna o Modelo de dados
 
@author		Serviços - Inovação
@since			05/03/2014
@version		P12
/*/
//------------------------------------------------------------------------------------------

Static Function ModelDef()

Local oStruGI0	:= FWFormStruct( 1,"GI0")	//Tabela de Poder Concedente
Local oStruGY9	:= FWFormStruct( 1,"GY9")	//Categoria de Linha
Local oStruGYS	:= FWFormStruct( 1,"GYS")	//Coeficientes
Local oModel

oModel := MPFormModel():New('GTPA000', /*bPreValidacao*/, {|| VldMod(oModel)}, /*bCommit*/, /*bCancel*/ )

oModel:AddFields('GI0MASTER',/*cPai*/,oStruGI0)
oModel:SetPrimaryKey({"GI0_FILIAL","GI0_COD"})

//Remove obrigatoriedade dos campos.
oStruGY9:SetProperty( "GY9_CODIGO", MODEL_FIELD_OBRIGAT, .F. )
oStruGY9:SetProperty( "GY9_CODORG", MODEL_FIELD_OBRIGAT, .F. )
oStruGY9:SetProperty( "GY9_CODCAT", MODEL_FIELD_OBRIGAT, .F. )

oStruGYS:SetProperty( "GYS_CODIGO", MODEL_FIELD_OBRIGAT, .F. )
oStruGYS:SetProperty( "GYS_CODORG", MODEL_FIELD_OBRIGAT, .F. )
oStruGYS:SetProperty( "GYS_CODCAT", MODEL_FIELD_OBRIGAT, .F. )


//Defina condicao para edição dos campo
oStruGYS:SetProperty( "GYS_COEFI", MODEL_FIELD_WHEN , {|| FwFldGet("GI0_TPREAJ") == "1" } )
oStruGYS:SetProperty( "GYS_TIPO" , MODEL_FIELD_WHEN , {|| FwFldGet("GI0_TPREAJ") == "1" } )

oStruGYS:SetProperty( "GYS_KMMIN" , MODEL_FIELD_WHEN , {|| FwFldGet("GI0_TPREAJ") == "2" } )
oStruGYS:SetProperty( "GYS_KMMAX" , MODEL_FIELD_WHEN , {|| FwFldGet("GI0_TPREAJ") == "2" } )
oStruGYS:SetProperty( "GYS_VALOR" , MODEL_FIELD_WHEN , {|| FwFldGet("GI0_TPREAJ") == "2" } )


// Adiciona Relacionamento	
oModel:addGrid('GY9DETAIL','GI0MASTER',oStruGY9,/*bLinePre*/,/*bLinePost*/, /*bPreVal*/,/*bPosVld*/,/*BLoad*/)
oModel:addGrid('GYSDETAIL','GY9DETAIL',oStruGYS,/*bLinePre*/,/*bLinePost*/, /*bPreVal*/,/*bPosVld*/,/*BLoad*/)

                                                                                                            
oModel:SetRelation('GY9DETAIL',{{ 'GY9_FILIAL','xFilial( "GY9" )'},{'GY9_CODORG','GI0_COD' }},GY9->(IndexKey(2)))
oModel:SetRelation('GYSDETAIL',{{ 'GYS_FILIAL','xFilial( "GYS" )'},{'GYS_CODCAT','GY9_CODCAT'},{'GYS_CODORG','GI0_COD'}},GYS->(IndexKey(2)))

//Não permite repetir o mesmo campo no grid.
oModel:GetModel('GY9DETAIL'):SetUniqueLine({'GY9_CODCAT'})

//Permite grid sem dados
oModel:GetModel('GY9DETAIL'):SetOptional(.T.)
oModel:GetModel('GYSDETAIL'):SetOptional(.T.)

// Adiciona Descrição
oModel:SetDescription(STR0008) // "Poder Concedente"

Return oModel

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef()
Definição do interface
 
@sample		ViewDef()
 
@return		oView - Retorna a View
 
@author		Serviços - Inovação
@since			05/03/2014
@version		P12
/*/
//------------------------------------------------------------------------------------------

Static Function ViewDef()

Local oModel		:= FWLoadModel('GTPA000')
Local oStruGI0	:= FWFormStruct(2,'GI0')
Local oStruGY9 	:= FWFormStruct(2,'GY9', {|cCampo| AllTrim(cCampo)+ "|" $ "GY9_CODCAT|GY9_DESCRI|"})
Local oStruGYS 	:= FWFormStruct(2,'GYS', {|cCampo| !AllTrim(cCampo)+ "|" $ "GYS_CODIGO|GYS_CODORG|GYS_CODCAT|"})				
Local oView		:= Nil

oView := FWFormView():New()
oView:SetModel(oModel)
oView:SetDescription(STR0008) 

oView:AddField('VIEW_GI0',oStruGI0,'GI0MASTER')
oView:AddGrid('VIEW_GY9' , oStruGY9,'GY9DETAIL')
oView:AddGrid('VIEW_GYS' , oStruGYS,'GYSDETAIL')


// Limpa os campos na troca do tipo de reajuste 
oView:SetFieldAction('GI0_TPREAJ', { |oModel| ClearReaj(oModel), oView:Refresh()})


//Orgão Concedente
oView:CreateHorizontalBox('SUPERIOR',30)
oView:CreateHorizontalBox('INFERIOR',70)

//Categorias e Coeficientes
oView:CreateVerticalBox(   'EMBAIXOESQ', 40, 'INFERIOR'  )
oView:CreateVerticalBox(   'EMBAIXODIR', 60, 'INFERIOR'  )

oView:EnableTitleView("VIEW_GY9","Categorias de Linha")
oView:EnableTitleView("VIEW_GYS","Reajuste") 

oView:SetOwnerView('VIEW_GI0','SUPERIOR')
oView:SetOwnerView('VIEW_GY9','EMBAIXOESQ')
oView:SetOwnerView('VIEW_GYS','EMBAIXODIR')

Return oView

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()
Definição do Menu
 
@sample		MenuDef()
 
@return		aRotina - Array de opções do menu
 
@author		Serviços - Inovação
@since			05/03/2014
@version		P12
/*/
//------------------------------------------------------------------------------------------

Static Function MenuDef()

Local aRotina := {}

ADD OPTION aRotina TITLE STR0006	  ACTION "PesqBrw"         OPERATION 1 ACCESS 0 //"Pesquisar"
ADD OPTION aRotina TITLE STR0001      ACTION 'VIEWDEF.GTPA000' OPERATION 2 ACCESS 0 // #Visualizar
ADD OPTION aRotina TITLE STR0002      ACTION 'VIEWDEF.GTPA000' OPERATION 3 ACCESS 0 // #Incluir
ADD OPTION aRotina TITLE STR0003      ACTION 'VIEWDEF.GTPA000' OPERATION 4 ACCESS 0 // #Alterar
ADD OPTION aRotina TITLE STR0004      ACTION 'VIEWDEF.GTPA000' OPERATION 5 ACCESS 0 // #Excluir

Return aRotina

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} VldMod()
Validação do Modelo
 
@sample		VldMod(oModel)
 
@param			oModel   Modelo de Dados
 
@return		lRet - Valida se já existe Órgão Cadastrado na Tabela de linhas
 
@author		Serviços - Inovação
@since			05/03/2014
@version		P12
/*/
//------------------------------------------------------------------------------------------

Static Function VldMod(oModel)

Local aArea		:= GetArea()
Local aAreaGI2	:= GI2->(GetArea())
Local nOperation	:= oModel:GetOperation()
//----------------------------------------------
Local oGRIDGYS 	:= oModel:GetModel("GYSDETAIL")
Local oGRIDGY9 	:= oModel:GetModel("GY9DETAIL")
Local cTpReaj		:= ""
Local nX, nI		:= 0 
//----------------------------------------------
Local cCod			:= ""
Local lRet			:= .T.


If nOperation == MODEL_OPERATION_INSERT .Or. nOperation == MODEL_OPERATION_UPDATE

	
	//-- Apaga automaticamente as linhas zeradas.
	cTpReaj :=  FwFldGet("GI0_TPREAJ")
	
	For nX := 1 To oGRIDGY9:Length()
	
		oGRIDGY9:GoLine(nX)
	
		For nI := 1 To oGRIDGYS:Length()
			
			oGRIDGYS:GoLine(nI)	
			
			If cTpReaj == "1"		
				If oGRIDGYS:GetValue('GYS_COEFI') == 0 .And. !oGRIDGYS:GetValue('GYS_TIPO') $ "123"
					oGRIDGYS:DeleteLine()
				EndIf			
			ElseIf cTpReaj == "2"	
				If ( oGRIDGYS:GetValue('GYS_KMMIN') + oGRIDGYS:GetValue('GYS_KMMAX') + oGRIDGYS:GetValue('GYS_VALOR') )  = 0
					oGRIDGYS:DeleteLine()
				EndIf				
			EndIf
		Next
	Next	
	
	oGRIDGY9:GoLine(1)
	oGRIDGYS:GoLine(1)		
	
	
	If lRet .And.  nOperation == MODEL_OPERATION_UPDATE
		oModel:SetValue('GI0MASTER','GI0_DTALT',DDATABASE)
	EndIf
	
ElseIf nOperation == MODEL_OPERATION_DELETE
	
	DbSelectArea("GI2")
	GI2->(DbSetOrder(2))	//GI2_FILIAL+GI2_CODORG

	cCod:=oModel:GetValue('GI0MASTER','GI0_COD')
	// Verifica se o Orgão já está cadastrado na Tabela de Linhas	
	If GI2->(DbSeek(xFilial("GI2")+cCod))
		Help( ,, 'Help',"GTPA000", STR0010, 1, 0 )// "Orgão Cadastrado na Tabela de Linhas"
		lRet := .F.
	Else
		lRet := .T.
	EndIf
Else
	lRet := .T.
EndIf

RestArea(aAreaGI2)
RestArea(aArea)

Return lRet
//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ClearReaj()

Limpa os campos da grid Reajuste (Tab Coeficientes)
conforme o tipos de reajuste selecionado.
 
@sample		ClearReaj(oModel)
 
@param			oModel   Modelo de Dados
 
@author		Lucas Brustolin - Inovação
@since			04/02/2015
@version		P12
/*/
//------------------------------------------------------------------------------------------

Static Function ClearReaj(oModel)

Local oGRIDGYS 	:= oModel:GetModel("GYSDETAIL")
Local oGRIDGY9 	:= oModel:GetModel("GY9DETAIL")
Local cTpReaj		:= FwFldGet("GI0_TPREAJ")
Local nX, nI		:= 0 


For nX := 1 To oGRIDGY9:Length()

	oGRIDGY9:GoLine(nX)

	For nI := 1 To oGRIDGYS:Length()
		
		oGRIDGYS:GoLine(nI)	
		
		If cTpReaj == "1"		
			oGRIDGYS:ClearField('GYS_KMMIN')
			oGRIDGYS:ClearField('GYS_KMMAX')
			oGRIDGYS:ClearField('GYS_VALOR')
		ElseIf cTpReaj == "2"
			oGRIDGYS:ClearField('GYS_COEFI')
			oGRIDGYS:ClearField('GYS_TIPO')
		EndIf
	Next

Next	
	
	oGRIDGY9:GoLine(1)
	oGRIDGYS:GoLine(1)	
		
Return

