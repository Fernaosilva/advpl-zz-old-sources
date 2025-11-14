#INCLUDE 'PROTHEUS.CH'  
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'WMSA450.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} WMSA450
Tela de cadastro de Recursos Físicos

@author Tiago Filipe da Silva
@since 08/10/2013
@version P12
/*/
//-------------------------------------------------------------------

Function WMSA450()
Local oBrowse
	If GetVersao(.F.) >= "12" .Or. ( GetVersao(.F.) == "11" .And. SuperGetMv("MV_WMSNEW",.F.,.F.) )  
		
		carregaD05()
		
		oBrowse := FWMBrowse():New()
		oBrowse:SetAlias('D05')
		oBrowse:SetDescription(STR0001) // Recurso Físico
		oBrowse:Activate()
	EndIf
Return NIL

//---------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Camada Model do MVC.

@author  Tiago Filipe da Silva
@since   08/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------------------------------

Static Function ModelDef()
Local oStruD05 := FWFormStruct(1, 'D05')
Local oModel
	oModel := MPFormModel():New('WMSA450', /*bPre*/,/*bPost*/, /*bCommit*/, /*bCancel*/)
	oModel:AddFields('D05MASTER', /*cOwner*/, oStruD05)
	oModel:SetDescription( STR0001 )     // Cadastro Recurso Fisico
	oModel:SetPrimaryKey({"D05_CODREC"})
Return oModel

//---------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Camada View do MVC.

@author  Tiago Filipe da Silva
@since   08/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------------------------------

Static Function ViewDef()
Local oModel := FWLoadModel('WMSA450')
Local oStruD05 := FWFormStruct(2, 'D05')
Local oView
	oView := FWFormView():New()
	oView:SetModel(oModel)
	oView:AddField('VIEW_D05',oStruD05,'D05MASTER')
Return oView

//---------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu de Operações MVC

@author  Tiago Filipe da Silva
@since   08/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------------------------------

Static Function MenuDef()
Local aRotina := {}

   ADD OPTION aRotina Title STR0008 Action 'AxPesqui'        OPERATION 1 ACCESS 0 // Pesquisar
   ADD OPTION aRotina Title STR0002 Action 'VIEWDEF.WMSA450' OPERATION 2 ACCESS 0 // Visualizar
   ADD OPTION aRotina Title STR0003 Action 'VIEWDEF.WMSA450' OPERATION 3 ACCESS 0 // Incluir
   ADD OPTION aRotina Title STR0004 Action 'VIEWDEF.WMSA450' OPERATION 4 ACCESS 0 // Alterar
   ADD OPTION aRotina Title STR0005 Action 'VIEWDEF.WMSA450' OPERATION 5 ACCESS 0 // Excluir
   ADD OPTION aRotina Title STR0006 Action 'VIEWDEF.WMSA450' OPERATION 8 ACCESS 0 // Imprimir
   ADD OPTION aRotina Title STR0007 Action 'VIEWDEF.WMSA450' OPERATION 9 ACCESS 0 // Copiar
Return aRotina

//---------------------------------------------------------------------------------------------
/*/{Protheus.doc} carregaD05
Função para carga da D05 caso esteja vazia.

@author  Tiago Filipe da Silva
@since   08/10/2013
@version 1.0
/*/
//---------------------------------------------------------------------------------------------

Static Function carregaD05()
Local oModelD05 := FWLoadModel("WMSA450") // Instancia o Model
Local aAreaSX5 := SX5->(GetArea()) 
Local lRet := .T.
	
	dbSelectArea("D05")
	D05->(dbGoTop())
	
	If Eof() // Não há registros na D05
		dbSelectArea("SX5")
		SX5->(dbSetOrder(1))
		SX5->(dbSeek(xFilial("SX5")+"L1"))
		
		While SX5->(!EOF()) .And. SX5->X5_FILIAL == xFilial("SX5") .And. SX5->X5_TABELA == "L1"
		    oModelD05:SetOperation( MODEL_OPERATION_INSERT ) // Seta operação de inclusao no model
		    oModelD05:Activate() // Ativa o model	
			
		    // Seta os valores dos campos 
           oModelD05:SetValue('D05MASTER', 'D05_FILIAL', PadR(SX5->X5_FILIAL, TamSx3("D05_FILIAL")[1])) 
           oModelD05:SetValue('D05MASTER', 'D05_CODREC', PadR(SX5->X5_CHAVE, TamSx3("D05_CODREC")[1]))
           oModelD05:SetValue('D05MASTER', 'D05_DESREC', PadR(SX5->X5_DESCRI, TamSx3("D05_DESREC")[1]))
           	
           If oModelD05:VldData() // Efetua a validação do model
           	oModelD05:CommitData() // commita
           EndIf
           
           oModelD05:Deactivate() // Desativa o Model
           SX5->(dbSkip())
		EndDo
	End
	RestArea(aAreaSX5) // Deseleciona a Area da tabela
Return lRet
