#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'PRAa865.CH'

//---------------------------------
/*/{Protheus.doc}TREA001
Requisito 06 do Projeto de Virtualização. Tabela DBW(Configuracao de chave)
@param
@author Fernando da Cruz Pinheiro
@version P11
@since 19/12/2012
@return nil
@obs:
@sample
/*/
//---------------------------------

Function PRAA865()
	Local oBrowse

	oBrowse := FWMBrowse():New()//Criacao
	oBrowse:SetAlias('DBW')//Informar tabela
	oBrowse:SetDescription(STR0001)//Descricao
	oBrowse:Activate()//Ativar a tela

Return


Static Function ModelDef()

	Local oStructDBW := FWFormStruct(1,'DBW')//Definindo Estrutura da Tabela
	Local oModel:= MPFormModel():New('PRAA865')//Definicao Modelo para funcao
	oModel:addfields('DBWFields',,oStructDBW)//Incluindo tabela no modelo
	oModel:SetDescription(STR0002)//Descricao

Return oModel


Static Function ViewDef()
	Local oModel:= FWLoadModel('PRAA865')//Busca Modelo Definido
	Local oStructDBW := FWFormStruct(2,'DBW')//Busca Estrutura Criada
	Local oView:= FWFormView():New()

	oView:SetModel(oModel)//Setar o Modelo criado
	oView:AddField('VIEW_DBW',oStructDBW,'DBWFields')
	oView:CreateHorizontalBox('TELA',100)//Criacao do box ocupando 100% da tela
	oView:SetOwnerView('VIEW_DBW','TELA')//Setando Owner

Return oView

Static Function MenuDef()
	Local aRotina:={}

	ADD OPTION aRotina Title STR0003  ACTION 'PesqBrw'         OPERATION 1 ACCESS 0
	ADD OPTION aRotina Title STR0004 ACTION 'ViewDef.PRAA865' OPERATION 2 ACCESS 0
	ADD OPTION aRotina Title STR0005    ACTION 'ViewDef.PRAA865' OPERATION 3 ACCESS 0
	ADD OPTION aRotina Title STR0006    ACTION 'ViewDef.PRAA865' OPERATION 4 ACCESS 0
	ADD OPTION aRotina Title STR0007    ACTION 'ViewDef.PRAA865' OPERATION 5 ACCESS 0
	ADD OPTION aRotina Title STR0008   ACTION 'ViewDef.PRAA865' OPERATION 8 ACCESS 0
	ADD OPTION aRotina Title STR0009     ACTION 'ViewDef.PRAA865' OPERATION 9 ACCESS 0

Return	aRotina

