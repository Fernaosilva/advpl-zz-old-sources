#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'PRAa864.CH'

//---------------------------------
/*/{Protheus.doc}TREA001
Requisito 05 do Projeto de Virtualização. Tabela DBV(Cadastro de Parametros de Consulta)
@param
@author Fernando da Cruz Pinheiro
@version P11
@since 18/12/2012
@return nil
@obs:
@sample
/*/
//---------------------------------

Function PRAA864()
	Local oBrowse

	oBrowse := FWMBrowse():New()//Criacao
	oBrowse:SetAlias('DBV')//Informar tabela
	oBrowse:SetDescription(STR0001)//Descricao
	oBrowse:Activate()//Ativar a tela

Return


Static Function ModelDef()

	Local oStructDBV := FWFormStruct(1,'DBV')//Definindo Estrutura da Tabela
	Local oModel:= MPFormModel():New('PRAA864')//Definicao Modelo para funcao
	oModel:addfields('DBVFields',,oStructDBV)//Incluindo tabela no modelo
	oModel:SetDescription(STR0002)//Descricao

Return oModel


Static Function ViewDef()
	Local oModel:= FWLoadModel('PRAA864')//Busca Modelo Definido
	Local oStructDBV := FWFormStruct(2,'DBV')//Busca Estrutura Criada
	Local oView:= FWFormView():New()

	oView:SetModel(oModel)//Setar o Modelo criado
	oView:AddField('VIEW_DBV',oStructDBV,'DBVFields')
	oView:CreateHorizontalBox('TELA',100)//Criacao do box ocupando 100% da tela
	oView:SetOwnerView('VIEW_DBV','TELA')//Setando Owner

Return oView

Static Function MenuDef()
	Local aRotina:={}

	ADD OPTION aRotina Title STR0003  ACTION 'PesqBrw'         OPERATION 1 ACCESS 0
	ADD OPTION aRotina Title STR0004  ACTION 'ViewDef.PRAA864' OPERATION 2 ACCESS 0
	ADD OPTION aRotina Title STR0005  ACTION 'ViewDef.PRAA864' OPERATION 3 ACCESS 0
	ADD OPTION aRotina Title STR0006  ACTION 'ViewDef.PRAA864' OPERATION 4 ACCESS 0
	ADD OPTION aRotina Title STR0007  ACTION 'ViewDef.PRAA864' OPERATION 5 ACCESS 0
	ADD OPTION aRotina Title STR0008  ACTION 'ViewDef.PRAA864' OPERATION 8 ACCESS 0
	ADD OPTION aRotina Title STR0009  ACTION 'ViewDef.PRAA864' OPERATION 9 ACCESS 0

Return	aRotina



//---------------------------------
/*/{Protheus.doc}
A função tem A864DDTA como objetivo: Atribuir valor 8 ao campo Tamanho se o tipo for igual a data
@param
@author Fernando da Cruz Pinheiro
@version P11
@since 08/02/2013
@return Retorna um boolean para a validacao
/*/
//---------------------------------

/*
Static Function A864DDTA( oModel )
	Local nOperation := oModel:GetOperation()
	Local lRet       := .T.

	//Desabilita o campo tamanho caso o campo tipo for igual a data
	If nOperation == 3 .or. nOperation == 4
		If M->DBV_TIPO == "D"
			M->DBV_TAM := 8
			lRet := .F.
		EndIf
	EndIf

Return lRet
*/