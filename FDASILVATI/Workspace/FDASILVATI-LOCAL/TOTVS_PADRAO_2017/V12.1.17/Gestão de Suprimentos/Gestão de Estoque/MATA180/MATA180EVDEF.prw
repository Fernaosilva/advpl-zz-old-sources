#Include "PROTHEUS.CH"
#include "Mata180.ch"
#include "FWMVCDef.ch"

/*/{Protheus.doc} MATA180EVDEF
Eventos padrão do Complemento de Produto, as regras definidas aqui se aplicam a todos os paises.
Se uma regra for especifica para um ou mais paises ela deve ser feita no evento do pais correspondente. 

Todas as validações de modelo, linha, pré e pos, também todas as interações com a gravação
são definidas nessa classe.

Importante: Use somente a função Help para exibir mensagens ao usuario, pois apenas o help
é tratado pelo MVC. 

Documentação sobre eventos do MVC: http://tdn.totvs.com/pages/viewpage.action?pageId=269552294

@type classe
 
@author Juliane Venteu
@since 02/02/2017
@version P12.1.17
 
/*/
CLASS MATA180EVDEF FROM FWModelEvent
	
	DATA nOpc	
	DATA cIDSB5	
	DATA lHistFiscal	
	DATA bCampoSB5	
	DATA aCmps
	
	METHOD New() CONSTRUCTOR
	METHOD FieldPosVld()
	METHOD InTTS()
	
ENDCLASS

//-----------------------------------------------------------------
METHOD New(cID) CLASS MATA180EVDEF
Default cID := "SB5MASTER"

	::cIDSB5 := cID
	
	::lHistFiscal := HistFiscal()
		
	::bCampoSB5 := { |x| SB5->(Field(x)) }
	
	::aCmps := {}
	
Return

METHOD FieldPosVld(oModel, cID) CLASS MATA180EVDEF
Local lRet := .T.
Local cCodigo
	
	If cID == ::cIDSB5
		::nOpc := oModel:GetOperation()
				
		If ::nOpc == MODEL_OPERATION_DELETE
			cCodigo := oModel:GetValue(::cIDSB5, "B5_COD")
			
			If IntDl(cCodigo)
				lRet := WmsVlDelB5(cCodigo)
			EndIf
		EndIf
				
		If ::nOpc == MODEL_OPERATION_DELETE	.Or. ::nOpc == MODEL_OPERATION_UPDATE		
			If ::lHistFiscal
				::aCmps :=  RetCmps("SB5",::bCampoSB5)
			EndIf			
		EndIf
				
		If ::nOpc == MODEL_OPERATION_UPDATE
			If ::lHistFiscal
				M->B5_IDHIST := IdHistFis()
			EndIf
		EndIf
	EndIf
			
Return lRet

METHOD InTTS(oModel, cID) CLASS MATA180EVDEF
	
	If ::nOpc == MODEL_OPERATION_DELETE .Or. ::nOpc == MODEL_OPERATION_UPDATE
		If ::lHistFiscal .And. Len(::aCmps) > 0
			GrvHistFis("SB5", "SS5", ::aCmps)			
		EndIf
	EndIf
	
Return