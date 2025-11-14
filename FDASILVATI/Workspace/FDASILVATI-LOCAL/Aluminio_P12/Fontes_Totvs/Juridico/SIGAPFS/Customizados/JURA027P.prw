#Include 'Protheus.ch'
#INCLUDE "FWMVCDEF.CH"

//----------------------------------------------------------------------
/*/{Protheus.doc} U_JURA027()
Ponto de entrada MVC para o modelo de Lançamento tabelado.

@author

@since 05/12/2013
@version 1.0
/*/
//----------------------------------------------------------------------
User Function JURA027()
Local aParam    := PARAMIXB
Local cIdPonto  := ''
Local zRet      := .T.
Local oObj      := Nil
Local cIdModel  := ''
Local cPart     := ''
Local cSetor    := ''
Local cSubSet   := ''

If aParam <> NIL
	oObj     := aParam[1] // Objeto do formulário ou do modelo, conforme o caso
	cIdPonto := aParam[2] // ID do local de execução do ponto de entrada
	cIdModel := aParam[3] // ID do formulário
EndIf

If(cIdPonto == 'FORMPOS')

	If ExistBlock("PNAPS12")

		Return u_PNAPS12()

	EndIf

	If IsInCallStack("JURA109") //Se o modelo do Lançamento tabelado for chamado pelo Tabelado recorrente

		cPart := oObj:GetValue("NV4_CPART")

		If NV4->(FieldPos('NV4_SETOR')) > 0
			cSetor := POSICIONE('NUR',1,xFilial('NUR')+cPart,'NUR__SETOR')
			zRet   := oObj:LoadValue('NV4_SETOR', cSetor )
		EndIf

		If NV4->(FieldPos('NV4_SBSET')) > 0
			cSubSet := POSICIONE('NUR',1,xFilial('NUR')+cPart,'NUR__SBSET')
			zRet    := zRet .and. oObj:LoadValue('NV4_SBSET', cSubSet )
		EndIf
	EndIf

EndIf

Return zRet
