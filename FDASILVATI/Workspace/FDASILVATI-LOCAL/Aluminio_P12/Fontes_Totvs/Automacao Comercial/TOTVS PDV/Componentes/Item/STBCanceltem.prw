#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"     
#INCLUDE "STBCANCELTEM.CH"
#INCLUDE "STPOS.CH" 

//-------------------------------------------------------------------
/*/{Protheus.doc} STBValCnItem
Valida o cancelamento do Item

@param   nItem				Numero do item na venda
@param   cItemCode			Codigo do Item
@author  Varejo
@version P11.8
@since   01/06/2012
@return  lRet  - Retorna validacao da funcao
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STBValCnItem( nItem , oModelCesta )

Local lRet			:= .F.								//Retorno
Local aLines		:= FwSaveRows()						//Linhas do model
Local nTotItens		:= 0								//Total de Itens
Local nI			:= 0								//Itens da Cesta
Local lLjLsPre		:= SuperGetMv("MV_LJLSPRE",, .F.) 	//Funcionalidade de Lista de Presente Ativa
Local lItFiscNFi	:= .F.								//Verifica se existe o item fiscal e não fiscal para cancelamento no ECF (FieldPos)
Local aEstrItNFisc	:= {}								//Estrutura do Item Cancelado (FieldPos)

Default	nItem	    := 0								// Numero do item na venda
Default oModelCesta := Nil

	
ParamType 0 Var nItem	  AS Numeric	Default 0
ParamType 1 Var oModelCesta AS Object	Default Nil


//verifica se existe o item fiscal e não fiscal para cancelamento de item no ECF (FieldPos do Model)
aEstrItNFisc := STDGetProperty( "L2_ITFISC" )

lItFiscNFi	:= Len(aEstrItNFisc) > 0


/*/
	Verificar se o item existe	nas funcoes fiscais
/*/	
If ( STBTaxFoun("IT",nItem) )
	
	oModelCesta:GoLine(nItem)	

	/*/
		Valida se o item e de um orcamento importado, nao permitindo o seu cancelamento					     
	/*/
	If Empty(oModelCesta:GetValue("L2_NUMORIG")) .OR. oModelCesta:GetValue("L2_VENDIDO") == "N"
		lRet := .T.   
	Else
		lRet := .F.	     
		STFMessage("STCancelItem","STOP",STR0001)	              //"Atencao, Nao e possivel cancelar itens de orcamentos importados"
    EndIf
    
    // Verifica se houve alguma transação tef, impossibilita sua continuação
	If STWChkTef("CC") .And. STIGetCard() .And. STIGetTotal() > 0
		lRet := .F.
		STFMessage("STCancelItem","STOP",STR0010) //"Atenção, não é possível cancelar itens, após pagamento parcial"
	EndIf
    
Else	
	lRet := .F.
	STFMessage("STCancelItem","STOP",STR0002) //"Atencao, Item nao encontrado nas funcoes fiscais"
EndIf

If lRet
	If oModelCesta:IsDeleted()
		lRet := .F.
		STFMessage("STCancelItem","STOP",STR0007) //"Este item já foi cancelado!"
	EndIf
EndIf

STFShowMessage("STCancelItem")	

FwRestRows(aLines)
	
Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} STBCnAllItem
Valida se e possivel cancelar todos ou so o ultimo item

@param   nItem				Numero do item na venda
@param   cItemCode			Codigo do Item
@author  Varejo
@version P11.8
@since   01/06/2012
@return  lRet  - Retorna validacao da funcao
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STBCnAllItem()

Local aLines      := FwSaveRows() 							// Linhas do model
Local nRet        := 0											// Retorno
Local cRetStatus  := "TODOS"									// Retorno evento
Local oModelCesta := STDGPBModel() 							// Model da cesta de vendas

oModelCesta := oModelCesta:GetModel("SL2DETAIL")
	
// Inicia Evento
STFFireEvent(ProcName(0), "GetStatusECF", { "4", @cRetStatus } )
		
// Caso apenas o ultimo item da impressora possa ser cancelado, entra no IF		
If Upper(AllTrim(cRetStatus))<>"TODOS"			
	
	oModelCesta:GoLine(oModelCesta:Length())
	If oModelCesta:IsDeleted()
		nRet := 1
	Else
		nRet := 2
	EndIf
Else
	nRet := 3				  
EndIF	  	 
	
FwRestRows(aLines)
	
Return nRet

//-------------------------------------------------------------------
/*{Protheus.doc} STBCnFindItem
Realiza a busca do item que sera cancelado.

@param   cItemCode			Codigo do Item
@param  	oModelCesta 	   Model da cesta de vendas
@param  	nItem       	   numero do item
@param  	nQuantCancel			Quantidade a cancelar
@author  	Varejo
@version P11.8
@since   01/06/2012
@return  lRet  - Retorna validacao da funcao
@obs     
@sample
*/
//-------------------------------------------------------------------
Function STBCnFindItem( cGetProd ,lCancel)
Local aInfoItem 	:= {}
Local oModelCesta   := STDGPBModel()			// Model da cesta
Local nRet			:= 0
Local nX			:= 0
Local nTpPesquisa	:= SuperGetMv("MV_LJTPESQ",, 0) 		//Define tipo de pesquisa no cancelamento do produto, 0 Numero do Item
Local lStCodDig		:= ExistBlock("STCODDIG")				// PE para poder alterar o código digitado no PDV
Local aRet			:= {}

DEFAULT lCancel 	:= .F.									// indica que eh cancelamento para a pesquisa de produto, assim a pesquisa de produto nao pedira peso para produto balanca  

cGetProd := AllTrim(cGetProd)

oModelCesta := oModelCesta:GetModel("SL2DETAIL")

If lSTCodDig // PE para alterar a infomração digitada no GET da tela
	aRet := ExecBlock("STCODDIG",.F., .F., {cGetProd} )
	If ValType(aRet) == "A" .AND. Len(aRet) > 0
		cGetProd := aRet[1] 
	EndIf
EndIf

If !Empty(cGetProd)

	If nTpPesquisa == 1 // por produto
		/*/
			Busca item na base de dados
		/*/
		aInfoItem	:= STWFindItem( cGetProd,,,lCancel )
			
		// Encontrou o item?
		If aInfoItem[ITEM_ENCONTRADO]
			nX := oModelCesta:Length()
			
			While nX >= 1
		
				oModelCesta:GoLine(nX)
				If AllTrim(oModelCesta:GetValue("L2_PRODUTO")) == Alltrim(aInfoItem[ITEM_CODIGO]) .AND. !oModelCesta:IsDeleted()
					nRet := Val(oModelCesta:GetValue("L2_ITEM"))
					Exit
				EndIf
				nX--
			EndDo
			If nRet == 0
				STFMessage(ProcName(),"STOP",STR0008) //"Produto não encontrado na lista"
				STFShowMessage(ProcName())
			EndIf
		EndIf
	ElseIf nTpPesquisa == 0  // por Numero do Item
		If STBIsDigit(AllTrim(cGetProd))
			nRet := Val(AllTrim(cGetProd))
		Else
			nRet := STBPegaIT(AllTrim(cGetProd))
		EndIf
	EndIf	

EndIf

Return nRet



//-------------------------------------------------------------------
/*/{Protheus.doc} STBIsDigit
Valida se uma cadeia de caracteres tem somente numeros
@param   cStr - Texto a ser avaliado
@author  Varejo
@version P11.8
@since   21/11/2016
@return  lRet - Retorna se a string eh somete numerica
@obs
@sample
/*/
//-------------------------------------------------------------------
Function STBIsDigit(cStr)

Local lRet := .T. //Retorna se a string eh somete numerica
Local nY 	:= 0 	//Contador

Default cStr := ""

If Empty(cStr)
	lRet := .F.
Else
	For nY := Len(cStr) To 1 Step -1
		lRet := If( SubStr(cStr,nY,1) $ "0123456789" , lRet , .F. )
	Next
EndIf

Return lRet