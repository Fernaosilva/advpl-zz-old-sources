#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"       
#INCLUDE "STWKITSALES.CH"

//--------------------------------------------------------
/*/{Protheus.doc} STWKitSales
Gera a lista de códigos de produtos que compoem determinado Kit
@param	 cCodProdKit	Codigo do produto kit.
@author  Varejo
@version P11.8
@since   16/08/2012
@return	Nil
@obs     
@sample
/*/
//--------------------------------------------------------

Function STWKitSales(cCodProdKit)

Local aItensKit		:= {}	// Array com os itens do kit de produtos
Local nI				:= 0	// Contador de laço
Local nItemLine   	:= 0	// Linha do item
Local cTypeDesc		:= "P" // Tipo de desconto (percentual)
Local oModelSale  	:= STDGPBModel() // Model de venda
Local nQtde 			:= STBGetQuant() // Quantidade de kits 
Local nX				:= 0 // Variavel de loop

Default cCodProdKit	:= ""

ParamType 0 Var cCodProdKit As Character Default ""                      

// Carrega lista de produtos a serem sugeridos
aItensKit := STDKitSales(cCodProdKit)

If Len(aItensKit) > 0

	If !SuperGetMV("MV_LJPEKIT",,.F.)
		For nI := 1 To Len(aItensKit)
			
			// Selecionados os produtos, seta a quantidade de cada produto que compoe o kit
			STBSetQuant( aItensKit[nI][3] * nQtde)
			
			If oModelSale:GetModel("SL2DETAIL"):Length() == 1 .AND. Empty(STDGPBasket("SL2","L2_NUM",1))
				nItemLine := 1
			Else
				nItemLine := oModelSale:GetModel("SL2DETAIL"):Length()+1
			EndIf
			
			// Dispara o registro de item para cada produto que compoe o kit
			If !STWItemReg(nItemLine, aItensKit[nI][1],,,,aItensKit[nI][2],cTypeDesc,, ,,,,"KIT")
			
				// Havendo falha no registro do item, gera nova mensagem e aborta a emissão dos demais
				STFMessage("STBKitSales", "STOP", STR0001) //"Não foi possível registrar os itens que compoem o kit."
				Exit
			EndIf
			
		Next nI
	Else
		For nX := 1 To nQtde
			
			For nI := 1 To Len(aItensKit)
				
				// Selecionados os produtos, seta a quantidade de cada produto que compoe o kit
				STBSetQuant( aItensKit[nI][3] )
				
				If oModelSale:GetModel("SL2DETAIL"):Length() == 1 .AND. Empty(STDGPBasket("SL2","L2_NUM",1))
					nItemLine := 1
				Else
					nItemLine := oModelSale:GetModel("SL2DETAIL"):Length()+1
				EndIf
				
				// Dispara o registro de item para cada produto que compoe o kit
				If !STWItemReg(nItemLine, aItensKit[nI][1],,,,aItensKit[nI][2],cTypeDesc,, ,,,,"KIT")
				
					// Havendo falha no registro do item, gera nova mensagem e aborta a emissão dos demais
					STFMessage("STBKitSales", "STOP", STR0001) //"Não foi possível registrar os itens que compoem o kit."
					Exit
				EndIf
				
			Next nI
			
		Next nX
	EndIf	
	
EndIf

Return Nil


