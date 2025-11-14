#Include 'Protheus.ch'

/*/{Protheus.doc} SMRESTFRETE
Função para permitir a edição dos itens de pedidos quando frete informado.
No caso, o frete e as despesas são zerados, os itens editados e, por fim, o frete atribuído novamente.
	
@param oMyModel, object, objeto MVC ???DESCON
@param oModel, object, Objeto MVC principal
@param cRefresh, character, Função de refresh a se executar

@author thiago.santos
@since 15/08/2015
@version 1.0
/*/
Function SMRESTFRETE(oMyModel, oModel, cRefresh)
Local lUpd := .F.

&crefresh

IF !Empty(__RSTFRETE) .And. oMyModel:GetValue("DES_FRETE") != __RSTFRETE
	oMyModel:SetValue("DES_FRETE", __RSTFRETE)
	lUpd := .T.
EndIf

IF !Empty(__RSTDESP) .And. oMyModel:GetValue("DES_DESPES") != __RSTDESP
	oMyModel:SetValue("DES_DESPES", __RSTDESP)
	lUpd := .T.
EndIf

If lUpd
	&crefresh
EndIf

Return