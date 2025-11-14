#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "SM1A060.CH"

//==============================================================================
/*/{Protheus.doc} SM1A060MVC
Cadastro de Feriados

@author		Jonatas Martins
@since		04/12/2015
@version	11.8
/*/
//==============================================================================
Function SM1A060MVC()

Local oBrowse := Nil

oBrowse := FWMBrowse():New()

oBrowse:SetAlias("SA7")
oBrowse:SetDescription(STR0003) //"Cadastro de Feriados"
oBrowse:Activate()

Return Nil

//==============================================================================
/*/{Protheus.doc} MenuDef
Monta estrutura de funções do Browse

@return		aRotina, array, Array de Rotinas

@author		Jonatas Martins
@since		04/12/2015
@version	11.8
/*/
//==============================================================================
Static Function MenuDef()

Local aRotina := {}

ADD OPTION aRotina TITLE "Visualizar"	ACTION "VIEWDEF.SM1A060MVC" OPERATION 2 ACCESS 0 //"Visualizar"
ADD OPTION aRotina TITLE "Incluir"		ACTION "VIEWDEF.SM1A060MVC" OPERATION 3 ACCESS 0 //"Incluir" 
ADD OPTION aRotina TITLE "Alterar"		ACTION "VIEWDEF.SM1A060MVC" OPERATION 4 ACCESS 0 //"Alterar"
ADD OPTION aRotina TITLE "Excluir"		ACTION "VIEWDEF.SM1A060MVC" OPERATION 5 ACCESS 0 //"Excluir"
ADD OPTION aRotina TITLE "Imprimir"		ACTION "VIEWDEF.SM1A060MVC" OPERATION 8 ACCESS 0 //"Imprimir" 

Return ( aRotina )

//==============================================================================
/*/{Protheus.doc} ModelDef
Modelo de dados do cadastro de feriados

@return		oModel, objeto, Estrutura do modelo de Dados	

@author		Jonatas Martins
@since		04/12/2015
@version	11.8
/*/
//==============================================================================
Static Function ModelDef()

Local oStructSA7:= FWFormStruct(1,"SA7",/*bAvalCampo*/,/*lViewUsado*/)
Local bPosValid	:= { |oModel| SM1060PVld( oModel ) }
Local oModel	:= Nil

oModel := MPFormModel():New("SM1A060MVC",/*bPreValid*/,bPosValid,/*bCommitMdl*/,/*bCancel*/)
oModel:AddFields("SA7MASTER",/*cOwner*/,oStructSA7,/*bPreValid*/,/*bPosValid*/,/*bCarga*/)

oModel:SetDescription(STR0001)//"Categorias Financeiras"

Return ( oModel )

//==============================================================================
/*/{Protheus.doc} ViewDef
Monta interface do cadastro de feriados

@return		oView, objeto, Estrtura da interface 

@author		Jonatas Martins
@since		04/12/2015
@version	12
/*/
//==============================================================================
Static Function ViewDef()

Local oStructSA7	:= FWFormStruct(2,"SA7",/*bAvalCampo*/,/*lViewUsado*/)
Local oModel   		:= FWLoadModel("SM1A060MVC")
Local oView	 		:= Nil

oView := FWFormView():New()
oView:SetModel(oModel)

oView:AddField("VIEW_SA7",oStructSA7,"SA7MASTER")

oView:CreateHorizontalBox("PAINEL",100)
oView:SetOwnerView("VIEW_SA7","PAINEL") 

oView:SetCloseOnOk( {|| .T.} )

Return ( oView )

//==============================================================================
/*/{Protheus.doc} SM1060PVld
Bloco de pós-validação do modelo de dados

@param		oModel	, objeto , Estrtura do modelo de dados 
@return		lRetVld	, logico , Verdadeiro/Falso 

@author		Jonatas Martins
@since		04/12/2015
@version	11.8
/*/
//==============================================================================
Static Function SM1060PVld( oModel )
Local nOper := oModel:GetOperation()
Local lRetVld	:= .T.

If nOper == MODEL_OPERATION_INSERT
	//-----------------------------
	// Validação da data
	//-----------------------------
	lRetVld := M1060VldDate( oModel )
EndIf

Return ( lRetVld )

//==============================================================================
/*/{Protheus.doc} M1060VldDate
Valida data digitada no cadastro

@param		oModel	, objeto, Estrtura do modelo de dados 
@return		lDateOk	, logico , Verdadeiro/Falso 

@author		Jonatas Martins
@since		04/12/2015
@version	11.8
/*/
//==============================================================================
Static Function M1060VldDate( oModel )

Local lDateOk	:= .T.
Local cAlsTmp	:= GetNextAlias()
Local cDia		:= ""
Local cMes		:= ""
Local cAno		:= ""
Local dData 	:= Nil

cDia := oModel:GetValue("SA7MASTER","A7_DIA") 
cMes := oModel:GetValue("SA7MASTER","A7_MES") 
cAno := oModel:GetValue("SA7MASTER","A7_ANO")

dData:= CtoD( StrZero(Val( cDia ), 2) + "/" +; 
			  StrZero(Val( cMes ), 2) + "/" +;
			  StrZero(Val( cAno ), 4) )  

//------------------------------------
// Verifica se a data é válida
//------------------------------------
If ValType( dData ) <> "D" .Or. Year( dData ) < 2000	
   	oModel:SetErrorMessage("",,oModel:GetId(),"","M1060VldDate",STR0004) // "Data Inválida"	
	lDateOk := .F.
Else
	//------------------------------------
	// Valida existência da data na base
	//------------------------------------
	BeginSql Alias cAlsTmp
		SELECT A7_DIA + A7_MES + A7_ANO VALDATE
		FROM %Table:SA7%
		WHERE A7_FILIAL = %xFilial:SA7%
				AND	A7_DIA = %Exp:cDia%
				AND A7_MES = %Exp:cMes%
				AND A7_ANO = %Exp:cAno% 
				AND %NotDel%
	EndSql
	
	If (cAlsTmp)->( ! EOF() ) 
		lDateOk := .F.	
		oModel:SetErrorMessage("",,oModel:GetId(),"","M1060VldDate","Data já cadastrada no sistema!")
	EndIf
	
	(cAlsTmp)->( DbCloseArea() )
EndIf

Return ( lDateOk )

//==============================================================================