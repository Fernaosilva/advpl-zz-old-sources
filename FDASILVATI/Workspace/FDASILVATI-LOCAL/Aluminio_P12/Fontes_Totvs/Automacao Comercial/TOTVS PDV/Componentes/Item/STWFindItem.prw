#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "STPOS.CH"
#INCLUDE "STWFINDITEM.CH"


Static lRms	:= Nil		//Integracao com RMS
Static lLjDtBar := Nil 

//-------------------------------------------------------------------
/*/{Protheus.doc} STWFindItem
Function Busca Item

@param   cCodeReceived			Codigo do Item
@author  Varejo
@version P11.8
@since   29/03/2012
@return  aRet						Array com informações do Item
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STWFindItem( cCodeReceived , lPAFECF, 		lHomolPaf , lCancel)
 
Local 	aRet 				:= {}	// Retorno  
Local	aRetStry			:= {}	// Retorno Balanca
Local 	aRetDtBar			:= {}	// Retorno do leitor Optico
Local 	dDtValid			:= ""	// Data validade do produto
Local 	cCodProd	 		:= ""	// Codigo Produto

Local lItBalanca		:= .F.			// Verifica se item de balanca, nao permite registrar sem peso

Default		cCodeReceived		:= ""			// Codigo recebido/digitado
Default 		lPAFECF			:= .F.
Default		lHomolPaf			:= .F.			//Homologação
Default 	lCancel 		:= .F. // indica que eh cancelamento para a pesquisa de produto, assim a pesquisa de produto nao pedira peso para produto balanca

ParamType 0 Var cCodeReceived AS Character	Default ""       

lLjDtBar := IIF(lLjDtBar == Nil,SuperGetMv("MV_LJDTBAR",,.F.),lLjDtBar)
lRms := IIF(lRms == Nil, SuperGetMv("MV_LJRMS",,.F.),lRms)  //Integracaom com RMS

//Quando possui integracao com RMS, remove zero a esquerda, no RMS esse zero nao eh considerado no cadastro e alguns itens tem 1 zero iniciando o codigo
If lRms .AND. SubStr(cCodeReceived, 1, 1) == "0"
	cCodeReceived := SubStr(cCodeReceived, 2, Len(cCodeReceived))
EndIf


/*Caso Trabalhe com seperador de digito:
  Pega o Codigo recebido/digitado e separa em Codigo do Item
  e quantidade do Item, conforme configuracao do parameto*/        
cCodeReceived 	:= STBDigItem(cCodeReceived)

//Para otimizar pesquisa, realiza primeira a pesquisa de codigo de barras
aRet	:= STDFItemCB( cCodeReceived,lPAFECF,lHomolPaf )		

//Procura Item na tabela de produtos
If !aRet[ITEM_ENCONTRADO]	
	aRet	:= STDFindItem( cCodeReceived,  lPAFECF, 		lHomolPaf)   
EndIf
If aRet[ITEM_ENCONTRADO] .AND.	aRet[ITEM_BALANCA] == "2"  .AND. aRet[ITEM_UNID_MEDIDA] $ "G /MG /KG" .And. !Empty(STFGetStation("BALANCA"))	 .And. !Empty(STDGPBasket("SL1", "L1_NUMORIG"))// 07 - Tipo produto de balanca
	/*/	
		Verifica se usa balanca para pegar peso - ( Quantidade = Peso )
	/*/        
	aRetStry := 	STFFireEvent(	ProcName(0)	,;		// Nome do processo
					"STBalanceUse"				,;		// Nome do evento
					{.T.}							)		//  06 - Define se usa a balaça
 
   	If ValTYpe(aRetStry) == "A" .AND. Len(aRetStry) > 0  .OR. Valtype(aRetStry[1]) == "L" .AND. aRetStry[1]
		// Nao registra item sem qtde, sinaliza item nao encontrado para tratamento padrao
		lItBalanca := .T.
		// Pega quantidade da balanca, se não vier de recuperacao de venda.
		If !isIncallStack('STWRSRecovery') .AND. !lCancel .AND. !STBBalQuant() // passa somente se nao esta vindo do cancelamento do item ou recuperacao de venda                                    
			//Se nao possui qtde, item nao deve ser registrado, seta Entrontrado false para demais tratamentos no padrao
			aRet[ITEM_ENCONTRADO]	:= .F.
		EndIf
	EndIf
EndIf


/*
	Procura Item na tabela de codigo de barras
*/
If !lItBalanca .AND. !aRet[ITEM_ENCONTRADO]	
	aRet	:= STDFItemCB( cCodeReceived,lPAFECF, 		lHomolPaf )		
EndIf	

/*
	Ve se e item de Etiqueta/Balanca
*/
// So encontrou o item aqui
If !lItBalanca .AND. !aRet[ITEM_ENCONTRADO]	
	aRet	:= STDFItemBal( cCodeReceived )		
EndIf	

If !lItBalanca .AND. !aRet[ITEM_ENCONTRADO] .AND. lLjDtBar
	aRetDtBar := STBDataBar(cCodeReceived)
	cCodProd  := aRetDtBar[1][1]
	dDtValid  := aRetDtBar[2][1]
	aRet	   := STDFItemCB( cCodProd ) 
	
	If !aRet[ITEM_ENCONTRADO]
		aRet   := STDFindItem( cCodProd )
	EndIf
	
	If aRet[ITEM_ENCONTRADO]

		If !Empty(dDtValid) .AND. dDtValid <= dDatabase
			// Caso Retorne que o produto esta vencido apresenta uma mensagem informando que nao pode ser vendido
				STFMessage("ItemRegistered","STOP",STR0004) //"Venda não permitida. Data de validade do produto inválida"                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
			aRet[ITEM_ENCONTRADO] := .F. 
		Else		
			cInfProBal:= SubStr(cCodProd,8,5)
		EndIf
	
	EndIf
	
EndIf	

/*
	Se encontrou Item e encontrou Qtde > 1 Altera Qtde
*/
If aRet[ITEM_ENCONTRADO] .AND. aRet[ITEM_QTDE] > 0

	STBSetQuant(aRet[ITEM_QTDE])
	
EndIf


/*
	Se nao achou o Item ou esta Bloqueado add mensagem 
*/

If	!aRet[ITEM_ENCONTRADO]
	STFMessage("FindItem","STOP",STR0001)	 //"Item nao encontrado."
EndIf		

If	aRet[ITEM_BLOQUEADO]
	STFMessage("FindItem","STOP",STR0002 + aRet[ITEM_CODIGO] +  STR0003)	 //"Item: " //" Bloqueado."
EndIf		
				
Return aRet



