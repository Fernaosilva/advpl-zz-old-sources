#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "JURA253.CH"

//------------------------------------------------------------------------------
/*/{Protheus.doc} JURA253
Modelo de dados da rotina CTBA010 - Calendário Contábil.

@author	 Cristina Cintra
@since   30/01/2018
@version 1.0
/*/
//------------------------------------------------------------------------------
Function JURA253()
Local oBrowse := Nil

oBrowse := FWMBrowse():New()	
oBrowse:SetDescription(STR0001) // "Modelo de Calendário Contábil"
oBrowse:SetAlias("CTG")
oBrowse:SetLocate()
oBrowse:Activate()
	
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Funcional

@return aRotina - Estrutura
[n,1] Nome a aparecer no cabecalho
[n,2] Nome da Rotina associada
[n,3] Reservado
[n,4] Tipo de Transação a ser efetuada:
1 - Pesquisa e Posiciona em um Banco de Dados
2 - Simplesmente Mostra os Campos
3 - Inclui registros no Bancos de Dados
4 - Altera o registro corrente
5 - Remove o registro corrente do Banco de Dados
6 - Alteração sem inclusão de registros
7 - Cópia
8 - Imprimir
[n,5] Nivel de acesso
[n,6] Habilita Menu Funcional

@author	 Cristina Cintra
@since   30/01/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0002, "VIEWDEF.JURA253", 0, 2, 0, NIL } ) // "Visualizar"

Return aRotina

//------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Monta modelo de dados da Atualização de Orçamentos

@return		oModel, objeto, Modelo de Dados

@author	 Cristina Cintra
@since   30/01/2018
@version 1.0
/*/
//------------------------------------------------------------------------------
Static Function ModelDef()
Local oModel      := Nil
Local oStructCTG  := FWFormStruct(1, "CTG")
Local oCommit     := JA253COMMIT():New()
		
oModel := MPFormModel():New("JURA253")
	
oModel:AddFields("CTGMASTER",, oStructCTG)
oModel:InstallEvent("JA253COMMIT",, oCommit)

oModel:SetDescription(STR0001) // "Modelo de Calendário Contábil"
 
Return ( oModel )

//------------------------------------------------------------------------------
/*/{Protheus.doc} JA253COMMIT
Classe interna implementando o FWModelEvent, para execução de função 
durante o commit.

@author	 Cristina Cintra
@since   30/01/2018
@version 1.0
/*/
//------------------------------------------------------------------------------
Class JA253COMMIT FROM FWModelEvent

	Method New()
	Method ModelPosVld()
	
End Class

//------------------------------------------------------------------------------
/*/{Protheus.doc} New
Método construtor FWModelEvent

@author	 Cristina Cintra
@since   30/01/2018
@version 1.0
/*/
//------------------------------------------------------------------------------
Method New() Class JA253COMMIT
Return Nil

//------------------------------------------------------------------------------
/*/{Protheus.doc} ModelPosVld
Método que é chamado pelo MVC quando ocorrer as ações de pos validação do Modelo.

@author	 Cristina Cintra
@since   30/01/2018
@version 1.0
@Obs     Validação criada para não permitir as operação de PUT e POST do REST
/*/
//------------------------------------------------------------------------------
Method ModelPosVld(oModel, cModelId) Class JA253COMMIT
Local nOperation := oModel:GetOperation()
Local lPosVld    := .T.
	
If nOperation <> MODEL_OPERATION_VIEW
	oModel:SetErrorMessage(,, oModel:GetId(),, "ModelPosVld", STR0003, STR0004,, ) // "Operação não permitida" # "Essa rotina só permite a operação de visualização!"
	lPosVld := .F.
EndIf
	
Return lPosVld
