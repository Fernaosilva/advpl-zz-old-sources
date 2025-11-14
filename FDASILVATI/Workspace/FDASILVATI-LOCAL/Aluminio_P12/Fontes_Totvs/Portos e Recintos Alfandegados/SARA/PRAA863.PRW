#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#include 'PRAa863.ch'
//---------------------------------
/*/{Protheus.doc}TREA001
Requisito 04 do Projeto de Virtualização. Tabela DBU(Cadastro de virtualização)
@param
@author Fernando da Cruz Pinheiro
@version P11
@since 13/12/2012
@return nil
@obs:
@sample
/*/
//---------------------------------

Function PRAA863()
	Local oBrowse

	oBrowse := FWMBrowse():New()//Criacao
	oBrowse:SetAlias('DBU')//Informar tabela
	oBrowse:SetDescription(STR0001)//Descricao
	oBrowse:Activate()//Ativar a tela

Return



Static Function ModelDef()

	Local oStructDBU := FWFormStruct(1,'DBU')//Definindo Estrutura da Tabela pai
	Local oModel:= MPFormModel():New('PRAA863')//Definicao Modelo para funcao


	oModel:addfields('DBUFields',,oStructDBU)//Incluindo tabela no modelo
	oModel:SetDescription(STR0002)//Descricao

Return oModel



Static Function ViewDef()
	Local oModel:= FWLoadModel('PRAA863')//Busca Modelo Definido
	Local oStructDBU := FWFormStruct(2,'DBU')//Busca Estrutura Criada
	Local oView:= FWFormView():New()

	oView:SetModel(oModel)//Setar o Modelo criado
	oView:AddField('VIEW_DBU',oStructDBU,'DBUFields')

	oView:CreateHorizontalBox('TELA',100)//Criacao do box ocupando 100% da tela
	oView:SetOwnerView('VIEW_DBU','TELA')//Setando Owner

Return oView

Static Function MenuDef()
	Local aRotina:={}

	ADD OPTION aRotina Title STR0003  ACTION 'PesqBrw'         OPERATION 1 ACCESS 0
	ADD OPTION aRotina Title STR0004  ACTION 'ViewDef.PRAA863' OPERATION 2 ACCESS 0
	ADD OPTION aRotina Title STR0005  ACTION 'ViewDef.PRAA863' OPERATION 3 ACCESS 0
	ADD OPTION aRotina Title STR0006  ACTION 'ViewDef.PRAA863' OPERATION 4 ACCESS 0
	ADD OPTION aRotina Title STR0007  ACTION 'ViewDef.PRAA863' OPERATION 5 ACCESS 0
	ADD OPTION aRotina Title STR0008  ACTION 'ViewDef.PRAA863' OPERATION 8 ACCESS 0
	ADD OPTION aRotina Title STR0009  ACTION 'ViewDef.PRAA863' OPERATION 9 ACCESS 0

Return	aRotina