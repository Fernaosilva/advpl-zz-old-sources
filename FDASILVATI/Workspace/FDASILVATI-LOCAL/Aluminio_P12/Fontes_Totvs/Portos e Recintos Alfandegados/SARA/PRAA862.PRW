#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'PRAA862.CH'

//---------------------------------
/*/{Protheus.doc}PRAA862
Requisito 03 do Projeto de Virtualização. Tabela DBT(Configuração do produto)
@param
@author Fernando da Cruz Pinheiro
@version P11
@since 13/12/2012
@return nil
@obs:
@sample
/*/
//---------------------------------

Function PRAA862()
	Local oBrowse

	//DBS	
	//PRADBS_SIS()

	oBrowse := FWMBrowse():New()//Criacao
	oBrowse:SetAlias('DBT')//Informar tabela
	oBrowse:SetDescription(STR0002)//Descricao
	oBrowse:Activate()//Ativar a tela
Return
/*
Function PRADBS_SIS()
	If TamSX3("DBT_COD")[1] != TamSX3("DBS_SIS")[1]
		dbSelectArea("SX3")
		SX3->(dbSetOrder(2))
		If SX3->(dbSeek("DBS_SIS"))
			RecLock("SX3",.F.)
				X3_TAMANHO := TamSX3("DBT_COD")[1]
			dbCommit()
			MsUnlock()
		EndIf
	EndIf
Return
*/
Static Function ModelDef()

	//Local oModel:= MPFormModel():New('PRAA860',,{|oModel| relacDBU(oModel)})
	Local oStructDBT := FWFormStruct(1,'DBT')//Definindo Estrutura da Tabela
	Local oModel:= MPFormModel():New('PRAA862',,{|oModel| A862RDBU(oModel)})//Definicao Modelo para funcao
	oModel:addfields('DBTFields',,oStructDBT)//Incluindo tabela no modelo
	oModel:SetDescription(STR0003)//Descricao

Return oModel



Static Function ViewDef()
	Local oModel:= FWLoadModel('PRAA862')//Busca Modelo Definido
	Local oStructDBT := FWFormStruct(2,'DBT')//Busca Estrutura Criada
	Local oView:= FWFormView():New()

	oView:SetModel(oModel)//Setar o Modelo criado
	oView:AddField('VIEW_DBT',oStructDBT,'DBTFields')
	oView:CreateHorizontalBox('TELA',100)//Criacao do box ocupando 100% da tela
	oView:SetOwnerView('VIEW_DBT','TELA')//Setando Owner

Return oView

Static Function MenuDef()
	Local aRotina:={}

	ADD OPTION aRotina Title STR0004  ACTION 'PesqBrw'         OPERATION 1 ACCESS 0
	ADD OPTION aRotina Title STR0005  ACTION 'ViewDef.PRAA862' OPERATION 2 ACCESS 0
	ADD OPTION aRotina Title STR0006  ACTION 'ViewDef.PRAA862' OPERATION 3 ACCESS 0
	ADD OPTION aRotina Title STR0007  ACTION 'ViewDef.PRAA862' OPERATION 4 ACCESS 0
	ADD OPTION aRotina Title STR0008  ACTION 'ViewDef.PRAA862' OPERATION 5 ACCESS 0
	ADD OPTION aRotina Title STR0009  ACTION 'ViewDef.PRAA862' OPERATION 8 ACCESS 0
	ADD OPTION aRotina Title STR0010  ACTION 'ViewDef.PRAA862' OPERATION 9 ACCESS 0

Return	aRotina


/*/{Protheus.doc}
A função tem A862RDBU como objetivo: 1) não deixar com que exclua o registro caso esteja relacionado a algum campo da tabela de virtualização
@param
@author Fernando da Cruz Pinheiro
@version P11
@since 08/02/2013
@return Retorna um boolean para a validacao
/*/
//---------------------------------

Static Function A862RDBU( oModel )
	Local nOperation := oModel:GetOperation()
	Local lRet       := .T.

	If nOperation == 5
		If existCpo("DBU",  DBT->DBT_COD, 2)
			Help( ,, 'Help',,STR0001, 1, 0 )
			lRet := .F.
		EndIf
	EndIf

Return lRet

Function PRAVLDDBT()
	Local lRet := .F.
	
	If VAZIO()
		lRet := .T.
	EndIf
	
	If !lRet
		If ExistCpo("DBS", M->DBT_ARCOM,1)
			If AllTrim(Posicione("DBS",3,xFilial("DBS")+FwFldGet("DBT_COD")+FwFldGet("DBT_ARCOM"),"DBS_SIS")) == AllTrim(FwFldGet("DBT_COD"))
				lRet := .T.
			Else
				lRet := .F.			
			EndIf
		Else
			lRet := .F.			
		EndIf
	EndIf
	
Return lRet