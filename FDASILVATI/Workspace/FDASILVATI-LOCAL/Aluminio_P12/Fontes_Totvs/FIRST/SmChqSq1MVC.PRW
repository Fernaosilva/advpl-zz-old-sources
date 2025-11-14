#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'
#INCLUDE "sm1a010.ch"   
#INCLUDE "SDIC.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} MANUTENÇÃO DO CADASTRO DE CHEQUES 
@author Alessandro Figueiredo
@since 05/11/2015
/*/
//-------------------------------------------------------------------




//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
@author Alessandro Figueiredo
@since 05/11/2015
/*/
//-------------------------------------------------------------------

Static Function ModelDef()

//Cria a estrutura a ser usado no Modelo de Dados
Local oStr1SER:= FWFormStruct(1,'SER')
Local oModel


//Cria o objeto do modelo de dados
oModel := MPFormModel():New('SmChqSq1MVC',/*bPreValidacao*/, /*bPosValidacao*/, { |oMdl| commit( oMdl ) }, /*bCancel*/ )


// Adiciona ao modelo uma estrutura de formulário de edição por campo
oStr1SER:SetProperty('ER_FILORIG',MODEL_FIELD_INIT,FWBuildFeature( STRUCT_FEATURE_INIPAD, "cFilAnt"))
oStr1SER:SetProperty('ER_STATUS',MODEL_FIELD_INIT,FWBuildFeature( STRUCT_FEATURE_INIPAD, "'0'"))
oModel:addFields('SERMASTER',/*cOwner*/,oStr1SER)

// Adiciona a descricao do Modelo de Dados
oModel:SetDescription('Cheque')

// Adiciona a descricao do Componente do Modelo de Dados
oModel:getModel('SERMASTER'):SetDescription('Cheque')


Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
@author Alessandro Figueiredo
@since 05/08/2015
/*/
//-------------------------------------------------------------------

Static Function ViewDef()

// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado
Local oModel := ModelDef()
// Cria o objeto de View
Local oStr1SER:= FWFormStruct(2, 'SER')
// Cria Variável
Local oView

 
// Cria o objeto de View
oView := FWFormView():New()

// Define qual o Modelo de dados será utilizado
oView:SetModel(oModel)


//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField('VIEW_SER' , oStr1SER,'SERMASTER' ) 

//Disponibiliza 100% da tela para formulário
oView:CreateHorizontalBox('TELA', 100)

//Posiciona formulário na tela reservada (Junta linha 86 com 89)
oView:SetOwnerView('VIEW_SER', 'TELA')

oStr1:SetProperty('ER_VALOR', MVC_VIEW_CANCHANGE,.F.)

// Força o fechamento da tela ao salvar o model
oView:SetCloseOnOK({|| .T. })

Return oView

Static Function commit(oMdl)
Local lRet := .F.
Local nOpcx    := oMdl:GetOperation()

If nOpcx == MODEL_OPERATION_DELETE
	If SER->ER_TIPO = "R"
		CONOUT("TIPO R")
		lRet := SM1M010(,56)
	Else
		CONOUT("TIPO P")
		lRet := SM1M020(,56)
	EndIf
EndIf

lRet := FWFormCommit( oMdl )

Return lRet