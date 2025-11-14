#INCLUDE "PROTHEUS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} ValCpoEnt

Função para validar o campo Produto do aCols, onde não é permitido preencher este campo enquanto 
os campos obrigatórios do cabeçalho não estiverem preenchidos.

@author Felipe Santiago
@since 23/01/2012
@version 1.0
/*/
// ----------------------------------------------------------------- - -
Function ValCpoEnt()
Local aArea     := GetArea()
Local oModel    := FWModelActive()
Local lRet      := .T.

If ValType(oModel) == "O" .And. oModel:GetId() == "SM2M030"
	Do Case
		Case Empty(oModel:GetValue("SC7MASTER", "C7_PESSOA")) // Campo Pessoa
	   		HELP(2, "OBRIGAT", "Os campos obrigatorios do cabecalho nao estao preenchidos corretamente.", "Verifique os campos obrigatorios do cabecalho.") //"Os campos obrigatorios do cabecalho nao estao preenchidos corretamente."###"Verifique os campos obrigatorios do cabecalho."
			lRet := .F.
		/*Case Empty(oModel:GetValue("SC7MASTER", "C7_COND")) // Campo Condicao de Pagamento	
			HELP(2,"OBRIGAT", "Os campos obrigatorios do cabecalho nao estao preenchidos corretamente.", "Verifique os campos obrigatorios do cabecalho.") //"Os campos obrigatorios do cabecalho nao estao preenchidos corretamente."###"Verifique os campos obrigatorios do cabecalho."
			lRet := .F.*/
	EndCase
EndIf

RestArea(aArea)
Return lRet