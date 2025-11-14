#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'PRAA860.CH'


//---------------------------------
/*/{Protheus.doc}PRAA860
Requisito 01 do Projeto de Virtualização. Tabela DBR (Status)
@param
@author Fernando da Cruz Pinheiro
@version P11
@since 12/12/2012
@return nil
@obs:
@sample
/*/
//---------------------------------


Function PRAA860()
	Local oBrowse

	oBrowse:= FWMBrowse():New() //Criacao
	oBrowse:SetAlias('DBR')//Informar tabela
	oBrowse:SetDescription(STR0002)//Descricao
	oBrowse:Activate()//Ativar a tela

Return


Static Function ModelDef()

	Local oStructDBR := FWFormStruct(1,'DBR')//Definindo Estrutura da Tabela
	Local oModel:= MPFormModel():New('PRAA860',,{|oModel| A860RDBU(oModel)})//Definicao Modelo para funcao
	oModel:addfields('DBRFields',,oStructDBR)//Incluindo tabela no modelo
	oModel:SetDescription(STR0003)//Descricao

Return oModel


Static Function ViewDef()
	Local oModel:= FWLoadModel('PRAA860')//Busca Modelo Definido
	Local oStructDBR := FWFormStruct(2,'DBR')//Busca Estrutura Criada
	Local oView:= FWFormView():New()

	oView:SetModel(oModel)//Setar o Modelo criado
	oView:AddField('VIEW_DBR',oStructDBR,'DBRFields')

	oView:CreateHorizontalBox('TELA',100)//Criacao do box ocupando 100% da tela
	oView:SetOwnerView('VIEW_DBR','TELA')//Setando Owner

Return oView

Static Function MenuDef()
	Local aRotina:={}

	ADD OPTION aRotina Title STR0004  ACTION 'PesqBrw'         OPERATION 1 ACCESS 0
	ADD OPTION aRotina Title STR0005  ACTION 'ViewDef.PRAA860' OPERATION 2 ACCESS 0
	ADD OPTION aRotina Title STR0006  ACTION 'ViewDef.PRAA860' OPERATION 3 ACCESS 0
	ADD OPTION aRotina Title STR0007  ACTION 'ViewDef.PRAA860' OPERATION 4 ACCESS 0
	ADD OPTION aRotina Title STR0008  ACTION 'ViewDef.PRAA860' OPERATION 5 ACCESS 0
	ADD OPTION aRotina Title STR0009  ACTION 'ViewDef.PRAA860' OPERATION 8 ACCESS 0
	ADD OPTION aRotina Title STR0010  ACTION 'ViewDef.PRAA860' OPERATION 9 ACCESS 0

Return	aRotina


//---------------------------------
/*/{Protheus.doc}
A função A860RDBU não deixa com que exclua o registro caso esteja relacionado com algum campo da tabela de virtualização.
@param
@author Fernando da Cruz Pinheiro
@version P11
@since 08/02/2013
@return Retorna um boolean para a validacao
/*/
//---------------------------------
Static Function A860RDBU( oModel )
Local nOperation := oModel:GetOperation()
Local lRet       := .T.

	If nOperation == 5
		If existCpo("DBU",  DBR->DBR_COD, 5)
			Help( ,, 'Help',, STR0001, 1, 0 )
			lRet := .F.
		EndIf
	EndIf

Return lRet