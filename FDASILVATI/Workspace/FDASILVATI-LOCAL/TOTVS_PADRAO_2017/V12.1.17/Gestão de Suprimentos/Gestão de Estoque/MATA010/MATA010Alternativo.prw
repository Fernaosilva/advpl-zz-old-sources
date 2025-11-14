#include 'protheus.ch'
#include 'FWMVCDef.ch'
#include 'MATA010.ch'

/*/{Protheus.doc} MATA010Alternativo
Evento usado pela rotina MATA010 para o relacionamento com produtos alternativos.

Importante: Use somente a função Help para exibir mensagens ao usuario, pois apenas o help
é tratado pelo MVC. 

Documentação sobre eventos do MVC: http://tdn.totvs.com/pages/viewpage.action?pageId=269552294

@type classe
 
@author Juliane Venteu
@since 14/03/2017
@version P12.1.17
 
/*/
CLASS MATA010Alternativo FROM FWModelEvent
	
	DATA cIDSB1Model
	DATA cIDSGIModel
	
	METHOD New() CONSTRUCTOR
	
	METHOD GridLinePosVld()
	METHOD GridLinePreVld()
	
ENDCLASS

//-----------------------------------------------------------------
METHOD New() CLASS MATA010Alternativo
	::cIDSB1Model := "SB1MASTER" 
	::cIDSGIModel := "SGIDETAIL"
Return

METHOD GridLinePosVld(oGridModel, cModelID) CLASS MATA010Alternativo
Local lRet := .T.
Local aArea    := GetArea()
Local cProduto 
Local aEstru   := {}
Local nPos 	   := 0
Local cCodOri
Local nOpc := oGridModel:GetOperation()  
Private nEstru :=0
	
	If cModelID == ::cIDSGIModel	
		
		If nOpc == MODEL_OPERATION_INSERT .Or. MODEL_OPERATION_UPDATE
			cProduto := oGridModel:GetValue("GI_PRODALT")
			cCodOri  := oGridModel:GetModel():GetValue(self:cIDSB1Model, "B1_COD")
			
			//Verifica se esta vazio
			If Empty(cProduto)
				Help(" ",1,"NVAZIO")
				lRet := .F.
			EndIf
			
			//Valida existencia e produtos bloqueados
			If lRet
				lRet := ExistCpo('SB1',cProduto)
			EndIf
			
			//Bloqueia alternativo dele mesmo
			If lRet .And. cProduto == cCodOri
				Help(" ",1,"ALTERSELF")
				lRet := .F.
			EndIf
			
			//Bloqueia produto fantasma
			If lRet
				If oGridModel:GetModel():GetValue(::cIDSB1Model, "B1_FANTASM") == "S"
					lRet := .F.
					Help(" ",1,"ALTERFAN")
				EndIf
			EndIf
			
			//Analisa possivel recursividade
			If lRet
				aEstru := Estrut(cProduto,1)
				If aScan(aEstru,{|x| x[3] == cCodOri}) > 0
					Help(" ",1,"ALTERREC")
					lRet := .F.
				EndIf
			EndIf
		EndIf
	EndIf
	
RestArea(aArea)	
Return lRet

/*/{Protheus.doc} GridLinePreVld
Quando o campo de Ordem é alterado, tem que verificar se já existe algum outro produto cadastrado nessa ordem.
Se existir e possuir interface grafica, questiona o usuario se ele quer trocar a ordem dos dois produtos.
Se não existir interface, faz a troca sem questionar.

@type metodo
 
@author Juliane Venteu
@since 14/03/2017
@version P12.1.17
 
/*/
METHOD GridLinePreVld(oSubModel, cModelID, nLine, cAction, cId, xValue, xCurrentValue) CLASS MATA010Alternativo
Local nNewOrder := xValue
Local oView := FWViewActive()
Local lUI := oView <> NIL .And. oView:GetModel():GetId() == "MATA010"
Local lRet := .T.
Local nNewLine

	If cModelID == ::cIDSGIModel				
		If cId == "GI_ORDEM" .and. cAction == 'SETVALUE'
			If oSubModel:SeekLine({{"GI_ORDEM",nNewOrder}})
				nNewLine := oSubModel:GetLine()
				If nNewLine <> nLine 
					If lUI
						//Caso encontre mesma ordem, verifica se troca 
						If Aviso(STR0032,STR0043+cValToChar(nNewOrder)+STR0044,{STR0045,STR0046}) == 1 //Ja existe um produto alternativo nesta ordem																					
							_lChangeLine := .T.
						Else
							lRet := .F.
							Help(" ",1,"Troca não efetuada")
							_lChangeLine := .F.	
						EndIf
					Else					
						_lChangeLine := .T.
					EndIf	
					
					If _lChangeLine
						_nAtuLine := nLine						
						_nNewLine := nNewLine
						_cAtuOrder := xCurrentValue
						_cNewOrder := xValue
					EndIf			
				EndIf		
			EndIf
		EndIf
	EndIf	
		
Return lRet

Static _nNewLine := 0 //Linha que possui o produto na mesma ordem escolhida
Static _nAtuLine := 0 //Linha atualmente posicionada no grid
Static _cAtuOrder := "" //Ordem atual da linha
Static _cNewOrder := "" //Nova ordem da linha
Static _lChangeLine := .F.

/*/{Protheus.doc} MTA010ChangeOrder
Gatilho para realizar a troca das linhas, caso a ordem digitada seja
igual a ordem de um produto já existente.

@protected
 
@author Juliane Venteu
@since 14/03/2017
@version P12.1.17
 
/*/
Function MTA010ChangeOrder()
Local oModel := FWModelActive()
Local oSubModel := oModel:GetModel("SGIDETAIL")
Local cRet := oSubModel:GetValue("GI_FATOR")
Local oView := FWViewActive()
	
	If _lChangeLine
		cNewOrder := oSubModel:GetValue("GI_ORDEM")
		
		oSubModel:LineShift(_nAtuLine, _nNewLine)		 
		oSubModel:LoadValue("GI_ORDEM",_cAtuOrder)		
		
		oSubModel:GoLine(_nNewLine)
		oSubModel:LoadValue("GI_ORDEM",_cNewOrder)
		
		oSubModel:GoLine(_nAtuLine)
		
		oView := FWViewActive()
		If oView <> NIL
			oView:Refresh()
		EndIf	
		
		_lChangeLine := .F.
	EndIf
		
Return cRet