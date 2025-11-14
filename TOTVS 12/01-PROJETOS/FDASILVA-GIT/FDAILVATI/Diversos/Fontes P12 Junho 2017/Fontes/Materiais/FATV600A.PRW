#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FATA600.CH"
#INCLUDE "DBTREE.CH" 

Static aConfigAlo 	:= {}			//Configuracao da alocacao de recurso.
Static lBlqProp  		:= .F. 		//Define se a proposta comercial será bloqueada.
Static aTipo09		:= {}

//-------------------------------------------------------------------
/*/{Protheus.doc} Ft600LinePre
Pré Validação da linha do Grid

@author luiz.jesus
@since 18/03/2014
@version 12
/*/
//-------------------------------------------------------------------
Function Ft600LinePre( oModel, nLine, cAction, cField, nFolder )

Local lRet				:= .T.
Local cVar				:= AllTrim(ReadVar())
Local lHasOrcSer  	:= .F. //Verifica se o item está vinculado á um Orc. Serviços
Local lFT600Qtd		:= ExistBlock("FT600QTD")

If cAction = "DELETE" .Or. cAction == "UNDELETE"
	lRet := A600Del(nFolder, oModel:GetModel())
EndIf

If lRet
	
	Do Case
		
		Case cVar == oModel:GetValue("ADZ_PRODUT") //"M->ADZ_PRODUT"
			
			lHasOrcSer := IsItOrcServ(FwFldGet("ADZ_ITEM")) //Verifica se o item está vinculado á um Orc. Serviços
			
			If Empty( FwFldGet( "ADY_TABELA" ) )//Empty(M->ADY_TABELA)
				lRet := .F.
				MsgStop(STR0021,STR0019) //"Informe a tabela de preço"###"Atenção"
			ElseIf lHasOrcSer .And. !GetMv('MV_GSORCPR', ,.F.)
				lRet := .F.
				Help(,,'ALTORCSER01',, STR0197 + CRLF + STR0198, 1,0) // 'Não é permitido alterar o produto referência do Orçamento de Serviços na Proposta'##'Faça a alteração no Orçamento de Serviços'
			EndIf
			
		Case cVar == "M->ADZ_QTDVEN"
			
			lHasOrcSer := IsItOrcServ(FwFldGet("ADZ_ITEM")) //Verifica se o item está vinculado á um Orc. Serviços
			
				If	lFT600QTD
					lRet := ExecBlock( 'FT600QTD', .F., .F., { oModel } )
					
					If	( ValType( lRet ) <> 'L' )
						lRet := .T.
					EndIf
				EndIf
			
			If lRet .And. lHasOrcSer .And. !IsInCallStack('SetDadosOrc')
				lRet := .F.
				Help(,,'ALTORCSER02',, STR0199 + CRLF + STR0198 ,1,0) // 'Não é permitido alterar a quantidade de um item do Orçamento de Serviços na Proposta'#// 'Faça a alteração no Orçamento de Serviços'
			EndIf
			
		Case cVar == "M->ADZ_PRCVEN"
			
			lHasOrcSer := IsItOrcServ(FwFldGet("ADZ_ITEM")) //Verifica se o item está vinculado á um Orc. Serviços
			
			If lHasOrcSer .And. !IsInCallStack('SetDadosOrc') .And. !IsInCallStack('TECA280') 
				lRet := .F.
				Help(,,'ALTORCSER03',, STR0200 + CRLF +STR0198 ,1,0)  // 'Não é permitido alterar o valor de um item do Orçamento de Serviços na Proposta'##'Faça a alteração no Orçamento de Serviços'
			EndIf
			
		Case cVar == "M->ADZ_VALDES"
			
			lHasOrcSer := IsItOrcServ(FwFldGet("ADZ_ITEM")) //Verifica se o item está vinculado á um Orc. Serviços
			
			If lHasOrcSer
				lRet := .F.
				Help(,,'ALTORCSER04',, STR0201 + CRLF + STR0198 ,1,0) // 'Não é permitido alterar o percentual de desconto de um item do Orçamento de Serviços na Proposta'#'Faça a alteração no Orçamento de Serviços'
			EndIf
			
		Case cVar == "M->ADZ_DESCON"
			
			lHasOrcSer := IsItOrcServ(FwFldGet("ADZ_ITEM")) //Verifica se o item está vinculado á um Orc. Serviços
			
			If lHasOrcSer
				lRet := .F.
				Help(,,'ALTORCSER05',, STR0202 + CRLF + STR0198 ,1,0)  // 'Não é permitido alterar o valor de desconto de um item do Orçamento de Serviços na Proposta'## 'Faça a alteração no Orçamento de Serviços'
			EndIf
			
		Case cVar == "M->ADZ_CONDPG" .And. !GetMv('MV_GSORCPR', ,.F.)
			
			lHasOrcSer := IsItOrcServ(FwFldGet("ADZ_ITEM")) //Verifica se o item está vinculado á um Orc. Serviços
			
			If lHasOrcSer .And. !IsInCallStack('SetDadosOrc') .And. !IsInCallStack('A600ImpVis') 
				lRet := .F.
				Help(,,'ALTORCSER06',, STR0203 + CRLF + STR0198 ,1,0) // 'Não é permitido alterar condição de pagamento de um item do Orçamento de Serviços na Proposta'##'Faça a alteração no Orçamento de Serviços'
			EndIf
			
	EndCase
	
EndIf

Return(lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} A600LOk
Pós Validação da linha do grid

@author luiz.jesus
@since 18/03/2014
@version 12
/*/
//-------------------------------------------------------------------
Function At600LOk(oModel, nLine, cAcao, cCampo)

Local lReturn := .T.
Local oMdlFull := FwModelActive()

If 	ExistBlock( "FT600LOK" )
	lReturn := ExecBlock( "FT600LOK", .F.,.F., { oModel } )
EndIf

If lReturn

	If oMdlFull <> Nil .And. oMdlFull:GetId()=='FATA600'	
		
		If !cAcao == "DELETE" .And. !IsInCallStack('SetDadosOrc') .And. !IsItOrcServ(FwFldGet('ADZ_ITEM'))
			lReturn := At600VlVlr("ADZPRODUTO","ADZ_TOTAL",oMdlFull)
		EndIf
	EndIf 
EndIf
	    	   
Return(lReturn)

//-------------------------------------------------------------------
/*/{Protheus.doc} At600ValGrv

Pos-Validação dos itens da Prospota

@author luiz.jesus
@since 18/03/2014
@version 12
/*/
//-------------------------------------------------------------------
Function At600ValGrv(oModel)

Local aAreaACA  	:= ACA->(GetArea())   												//Guarda area atual.   										   		//Acols de Acessorios.
Local cCodRepr  	:= ""																//Codigo do Grupo Representante.
Local cSimbPrd  	:= SuperGetMv("MV_SIMB1")+Space(1) 									//Simbolo da Moeda padrao.
Local cSimbVar  	:= ""                     											//Simbolo da Moeda variavel.
Local cCodInt   	:= ""																//Codigo inteligente do vendedor.
Local aVdSup    	:= {}				  												//Retorna array vendedores superior
Local aMsgTmpPrd	:= {}      															//Array temporario que ira armazenar as mensagens da pasta produtos.
Local aMsgTmpAce	:= {}      															//Array temporario que ira armazenar as mensagens da pasta acessorios.
Local cMsgFinal 	:= STR0104			  												//"O limite estipulado para seu grupo foi excedido,deseja continuar a gravação?"
Local lRetorno  	:= .T.																//Retorno da validacao.
Local nPMxDesc  	:= 0 																//Percentual maximo de desconto.
Local nVMxDesc  	:= 0 																//Valor maximo de desconto.
Local nPMxAcr   	:= 0 																//Percentual maximo para acrescimo.
Local nVMxAcr  	 	:= 0 																//Valor maximo para acrescimo.
Local nPos      	:= 0                                                                //Posicao do array aMsgTmpPrd / aMsgTmpAce.
Local nX        	:= 0                                                                //Incremento utilizado no laco For.
Local nI 	    	:= 0															    //Incremento utilizado no laco For.
Local nPosAbo   	:= 0 																//Posicao do item na ABO.
Local cChave		:= ""																//Folder atual.
Local cFolder		:= ""

aConfigAlo := Ft600GetAloc()
//Reinicializa a Varivel lBlqProp 
lBlqProp  	:= .F.
	
//Validacao dos produtos de alocacao.
DbSelectArea("ABO")
ABO->(DbSetOrder(1))
	
// Valida pasta produtos.
 cFolder := "ADZPRODUTO"
For nX := 1 To oModel:GetModel(cFolder):Length()
	oModel:GetModel(cFolder):GoLine(nX)
	If oModel:GetModel(cFolder):GetValue("ADZ_PRDALO") == "1" .AND. (oModel:GetModel(cFolder):IsUpdated() .Or. oModel:GetModel(cFolder):IsInserted())
		If !ABO->(DbSeek(xFilial("ABO")+FwFldGet("ADY_PROPOS") + FwFldGet("ADY_PREVIS")+ "1" + oModel:GetModel(cFolder):GetValue("ADZ_ITEM") + oModel:GetModel(cFolder):GetValue("ADZ_PRODUT") ))
			cChave := "1" + oModel:GetModel(cFolder):GetValue("ADZ_ITEM") + oModel:GetModel(cFolder):GetValue("ADZ_PRODUT")
			nPosAbo := aScan(aConfigAlo,{|x| x[1] == cChave } )
			If nPosAbo == 0
				MsgStop(STR0173,STR0174) 	//"Na aba produtos existem produtos do tipo alocação que não foram configurados."#"Atenção"
				lRetorno := .F.
				Exit
			EndIf
		EndIf
	EndIf
Next nX
	
	//Valida pasta acessorios. 
If lRetorno
	cFolder := "ADZACESSOR"
	For nX := 1 To oModel:GetModel(cFolder):Length()
		oModel:GetModel(cFolder):GoLine(nX)
		If oModel:GetModel(cFolder):GetValue("ADZ_PRDALO") == "1" .AND. (oModel:GetModel(cFolder):IsUpdated() .Or. oModel:GetModel(cFolder):IsInserted())
			If !ABO->(DbSeek(xFilial("ABO")+FwFldGet("ADY_PROPOS") + FwFldGet("ADY_PREVIS")+ "2" + oModel:GetModel(cFolder):GetValue("ADZ_ITEM") + oModel:GetModel(cFolder):GetValue("ADZ_PRODUT") ))
				cChave := "2" + oModel:GetModel(cFolder):GetValue("ADZ_ITEM") + oModel:GetModel(cFolder):GetValue("ADZ_PRODUT")
				nPosAbo := aScan(aConfigAlo,{|x| x[1] == cChave } )
				If nPosAbo == 0
					MsgStop(STR0175,STR0174) // "Na aba acessórios existem produtos do tipo alocação que não foram configurados."#"Atenção"
					lRetorno := .F.
					Exit
				EndIf
			EndIf
		EndIf
	Next nX
EndIf

If lRetorno
		
	If nModulo != 73
		cCodRepr := Posicione("SA3",1,xFilial("SA3")+AD1->AD1_VEND,"A3_GRPREP")
		cCodInt  := Posicione("SA3",1,xFilial("SA3")+AD1->AD1_VEND,"A3_NVLSTR")
	Else
		cCodRepr := Posicione("AO3",2,xFilial("AO3")+AD1->AD1_VEND,"AO3_CODEQP")
		cCodInt  := Posicione("AO3",2,xFilial("AO3")+AD1->AD1_VEND,"AO3_IDESTN")
	EndIf
	aVdSup   := Ft520Sup(cCodInt)
			
	DbSelectArea("ACA")
	ACA->(DbSetOrder(1))
			
	If ACA->(DbSeek(xFilial("ACA")+cCodRepr))
				
		nPMxAcr  := ACA->ACA_PACRMX
		nVMxAcr  := ACA->ACA_VACRMX
		nPMxDesc := ACA->ACA_PDSCMX
		nVMxDesc := ACA->ACA_VDSCMX
				
	EndIf
			
	// Pasta Produtos. 		
	For nX := 1 To oModel:GetModel("ADZPRODUTO"):Length()
		oModel:GetModel("ADZPRODUTO"):GoLine(nX)
		If (oModel:GetModel("ADZPRODUTO"):IsUpdated() .Or. oModel:GetModel("ADZPRODUTO"):IsInserted()) .AND. !Empty(oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_PRODUT"))
					
			cSimbVar := Alltrim(SuperGetMv("MV_SIMB"+oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_MOEDA")))+Space(1)     			//Simbolo variavel
					
			If oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_PRCVEN") > oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_PRCTAB")
						
				nPos := aScan(aMsgTmpPrd,{|x| AllTrim(x[1]) == STR0105}) 								//"acréscimo"
				nCPPrcVen :=  oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_PRCTAB") + ((oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_PRCTAB")/100) * nPMxAcr)     	//Preco de Venda com percentual de acrescimo.
				nCVPrcVen :=  oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_PRCTAB") + nVMxAcr 										  	//Preco de Venda com valor de acrescimo.
						
				If  nPMxAcr <> 0
							
					If  oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_PRCVEN") >  nCPPrcVen
								
						If nPos == 0
							aAdd(aMsgTmpPrd,{STR0105,{{STR0107+oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_ITEM")+STR0106,;  							    //acréscimo//"Item - "//" - atingiu por percentual."
							STR0108+cSimbVar+AllTrim(cValToChar(TransForm(oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_PRCTAB"),"@E 999,999,999.99"))),; 		//"Preço de tabela: "
							STR0109+cSimbVar+AllTrim(cValToChar(TransForm(oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_PRCVEN"),"@E 999,999,999.99"))),; 		//"Valor liberado: "
							STR0110+cSimbVar+Alltrim(cValToChar(TransForm(nCPPrcVen,"@E 999,999,999.99")))}}})     	   		//"Valor máximo permitido: "
						Else
							aAdd(aMsgTmpPrd[nPos][2],{STR0107+oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_ITEM")+STR0106,; 								//"Item - "//" - atingiu por percentual."
							STR0108+cSimbVar+AllTrim(cValToChar(TransForm(oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_PRCTAB"),"@E 999,999,999.99"))),; 		//"Preço de tabela: "
							STR0109+cSimbVar+AllTrim(cValToChar(TransForm(oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_PRCVEN"),"@E 999,999,999.99"))),; 		//"Valor liberado: "
							STR0110+cSimbVar+Alltrim(cValToChar(TransForm(nCPPrcVen,"@E 999,999,999.99")))}) 			   		//"Valor máximo permitido: "
						EndIf
								
						Loop
								
					EndIf
							
				EndIf
						
				If  nVMxAcr <> 0
							
					If oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_PRCVEN") > nCVPrcVen
								
						If nPos == 0
							aAdd(aMsgTmpPrd,{STR0105,{{STR0107+oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_ITEM")+STR0111,;								//acréscimo//"Item - "//" - atingiu por valor máximo."
							STR0108+cSimbVar+AllTrim(cValToChar(TransForm(oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_PRCTAB"),"@E 999,999,999.99"))),;		//"Preço de tabela: "
							STR0109+cSimbVar+AllTrim(cValToChar(TransForm(oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_PRCVEN"),"@E 999,999,999.99"))),;		//"Valor liberado: "
							STR0110+cSimbVar+AllTrim(cValToChar(TransForm(nCVPrcVen,"@E 999,999,999.99")))}}})			   		//"Valor máximo permitido: "
						Else
							aAdd(aMsgTmpPrd[nPos][2],{STR0107+oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_ITEM")+STR0111,; 								//"Item - "//" - atingiu por valor máximo."
							STR0108+cSimbVar+AllTrim(cValToChar(TransForm(oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_PRCTAB"),"@E 999,999,999.99"))),; 		//"Preço de tabela: "
							STR0109+cSimbVar+AllTrim(cValToChar(TransForm(oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_PRCVEN"),"@E 999,999,999.99"))),;		//"Valor liberado: "
							STR0110+cSimbVar+AllTrim(cValToChar(Transform(nCVPrcVen,"@E 999,999,999.99")))})					//"Valor máximo permitido: "
						EndIf
								
						Loop
								
					EndIf
							
				EndIf
						
			ElseIf oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_PRCVEN") < oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_PRCTAB")
						
				nPos := aScan(aMsgTmpPrd,{|x| AllTrim(x[1]) == STR0112})							    //"desconto"
				nCPPrcVen :=  oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_PRCTAB") - ((oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_PRCTAB")/100) * nPMxDesc)  	//Preco de Venda com percentual de desconto
				nCVPrcVen :=  oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_PRCTAB") - nVMxDesc  							   	   		//Preco de Venda com valor de desconto
						
						
				If nPMxDesc <>  0
							
					If   oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_DESCON") > nPMxDesc
								
						If nPos == 0
							aAdd(aMsgTmpPrd,{STR0112,{{STR0107+oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_ITEM")+STR0106,; 								//"desconto"//"Item - "//" - atingiu por percentual."
							STR0108+cSimbVar+AllTrim(cValToChar(TransForm(oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_PRCTAB"),"@E 999,999,999.99"))),;		//"Preço de tabela: "
							STR0109+cSimbVar+AllTrim(cValToChar(TransForm(oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_PRCVEN"),"@E 999,999,999.99"))),;		//"Valor liberado: "
							STR0110+cSimbVar+AllTrim(cValToChar(TransForm(nCPPrcVen,"@E 999,999,999.99")))}}})			   		//"Valor máximo permitido: "
						Else
							aAdd(aMsgTmpPrd[nPos][2],{STR0107+oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_ITEM")+STR0106,;							   		//"Item - "//" - atingiu por percentual."
							STR0108+cSimbVar+AllTrim(cValToChar(TransForm(oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_PRCTAB"),"@E 999,999,999.99"))),; 		//"Preço de tabela: "
							STR0109+cSimbVar+AllTrim(cValToChar(TransForm(oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_PRCVEN"),"@E 999,999,999.99"))),;		//"Valor liberado: "
							STR0110+cSimbVar+AllTrim(cValToChar(TransForm(nCPPrcVen,"@E 999,999,999.99")))})   				//"Valor máximo permitido: "
									
						EndIf
								
						Loop
								
					EndIf
							
				EndIf
						
				If nVMxDesc <> 0
							
					If  oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_PRCVEN") < nCVPrcVen
								
						If nPos == 0
							aAdd(aMsgTmpPrd,{STR0112,{{STR0107+oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_ITEM")+STR0111,;  										//"desconto"//"Item -//"- atingiu por valor máximo."
							STR0108+cSimbVar+AllTrim(cValToChar(TransForm(oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_PRCTAB"),"@E 999,999,999.99"))),; 		//"Preço de tabela: "
							STR0109+cSimbVar+AllTrim(cValToChar(TransForm(oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_PRCTAB"),"@E 999,999,999.99"))),; 		//"Valor liberado: "
							STR0113+cSimbVar+Alltrim(cValToChar(TransForm(nCVPrcVen,"@E 999,999,999.99")))}}}) 		   											//"Valor mínimo permitido: "
						Else
							aAdd(aMsgTmpPrd[nPos][2],{STR0107+oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_ITEM")+STR0111,;										//"Item -//"- atingiu por valor máximo."
							STR0108+cSimbVar+AllTrim(cValToChar(TransForm(oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_PRCTAB"),"@E 999,999,999.99"))),;		//"Preço de tabela: "
							STR0109+cSimbVar+AllTrim(cValToChar(TransForm(oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_PRCVEN"),"@E 999,999,999.99"))),;		//"Valor liberado: "
							STR0113+cSimbVar+AllTrim(cValToChar(TransForm(nCVPrcVen,"@E 999,999,999.99")))})			   										//"Valor mínimo permitido: "
						EndIf
								
						Loop
								
					EndIf
							
				EndIf
						
			EndIf
					
		EndIf
				
	Next nX
			
	//Pasta Acessorios.		
	For nX := 1 To oModel:GetModel("ADZACESSOR"):Length()
		oModel:GetModel("ADZACESSOR"):GoLine(nX)
		If (oModel:GetModel("ADZACESSOR"):IsUpdated() .Or. oModel:GetModel("ADZACESSOR"):IsInserted()) .AND. !Empty(oModel:GetModel("ADZACESSOR"):GetValue("ADZ_PRODUT"))
					
			cSimbVar := Alltrim(SuperGetMv("MV_SIMB"+oModel:GetModel("ADZACESSOR"):GetValue("ADZ_MOEDA")))+Space(1)     				//Simbolo variavel
					
			If oModel:GetModel("ADZACESSOR"):GetValue("ADZ_PRCVEN") > oModel:GetModel("ADZACESSOR"):GetValue("ADZ_PRCTAB")
						
				nPos := aScan(aMsgTmpAce,{|x| AllTrim(x[1]) == STR0105}) 								 	//"acréscimo"
				nCPPrcVen :=  oModel:GetModel("ADZACESSOR"):GetValue("ADZ_PRCTAB") + ((oModel:GetModel("ADZACESSOR"):GetValue("ADZ_PRCTAB")/100) * nPMxAcr)     		//Preco de Venda com percentual de acrescimo.
				nCVPrcVen :=  oModel:GetModel("ADZACESSOR"):GetValue("ADZ_PRCTAB") + nVMxAcr 										 		//Preco de Venda com valor de acrescimo.
						
				If  nPMxAcr <> 0
							
					If  oModel:GetModel("ADZACESSOR"):GetValue("ADZ_PRCVEN") >  nCPPrcVen
								
						If nPos == 0
							aAdd(aMsgTmpAce,{STR0105,{{STR0107+oModel:GetModel("ADZACESSOR"):GetValue("ADZ_ITEM")+STR0106,;  							    		//acréscimo//"Item - "//" - atingiu por percentual."
							STR0108+cSimbVar+AllTrim(cValToChar(TransForm(oModel:GetModel("ADZACESSOR"):GetValue("ADZ_PRCTAB"),"@E 999,999,999.99"))),; 		//"Preço de tabela: "
							STR0109+cSimbVar+AllTrim(cValToChar(TransForm(oModel:GetModel("ADZACESSOR"):GetValue("ADZ_PRCVEN"),"@E 999,999,999.99"))),; 		//"Valor liberado: "
							STR0110+cSimbVar+Alltrim(cValToChar(TransForm(nCPPrcVen,"@E 999,999,999.99")))}}})     												//"Valor máximo permitido: "
						Else
							aAdd(aMsgTmpAce[nPos][2],{STR0107+oModel:GetModel("ADZACESSOR"):GetValue("ADZ_ITEM")+STR0106,; 											//"Item - "//" - atingiu por percentual."
							STR0108+cSimbVar+AllTrim(cValToChar(TransForm(oModel:GetModel("ADZACESSOR"):GetValue("ADZ_PRCTAB"),"@E 999,999,999.99"))),; 		//"Preço de tabela: "
							STR0109+cSimbVar+AllTrim(cValToChar(TransForm(oModel:GetModel("ADZACESSOR"):GetValue("ADZ_PRCVEN"),"@E 999,999,999.99"))),; 		//"Valor liberado: "
							STR0110+cSimbVar+Alltrim(cValToChar(TransForm(nCPPrcVen,"@E 999,999,999.99")))}) 			   										//"Valor máximo permitido: "
						EndIf
								
						Loop
								
					EndIf
							
				EndIf
						
				If  nVMxAcr <> 0
							
					If oModel:GetModel("ADZACESSOR"):GetValue("ADZ_PRCVEN") > nCVPrcVen
								
						If nPos == 0
							aAdd(aMsgTmpAce,{STR0105,{{STR0107+oModel:GetModel("ADZACESSOR"):GetValue("ADZ_ITEM")+STR0111,;										//acréscimo//"Item - "//" - atingiu por valor máximo."
							STR0108+cSimbVar+AllTrim(cValToChar(TransForm(oModel:GetModel("ADZACESSOR"):GetValue("ADZ_PRCTAB"),"@E 999,999,999.99"))),;		//"Preço de tabela: "
							STR0109+cSimbVar+AllTrim(cValToChar(TransForm(oModel:GetModel("ADZACESSOR"):GetValue("ADZ_PRCVEN"),"@E 999,999,999.99"))),;		//"Valor liberado: "
							STR0110+cSimbVar+AllTrim(cValToChar(TransForm(nCVPrcVen,"@E 999,999,999.99")))}}})												//"Valor máximo permitido: "
						Else
							aAdd(aMsgTmpAce[nPos][2],{STR0107+oModel:GetModel("ADZACESSOR"):GetValue("ADZ_ITEM")+STR0111,; 								//"Item - "//" - atingiu por valor máximo."
							STR0108+cSimbVar+AllTrim(cValToChar(TransForm(oModel:GetModel("ADZACESSOR"):GetValue("ADZ_PRCTAB"),"@E 999,999,999.99"))),;		//"Preço de tabela: "
							STR0109+cSimbVar+AllTrim(cValToChar(TransForm(oModel:GetModel("ADZACESSOR"):GetValue("ADZ_PRCVEN"),"@E 999,999,999.99"))),;		//"Valor liberado: "
							STR0110+cSimbVar+AllTrim(cValToChar(Transform(nCVPrcVen,"@E 999,999,999.99")))})					//"Valor máximo permitido: "
						EndIf
								
						Loop
								
					EndIf
							
				EndIf
						
			ElseIf oModel:GetModel("ADZACESSOR"):GetValue("ADZ_PRCVEN") < oModel:GetModel("ADZACESSOR"):GetValue("ADZ_PRCTAB")
						
				nPos := aScan(aMsgTmpAce,{|x| AllTrim(x[1]) == STR0112})							    //"desconto"
				nCPPrcVen :=  oModel:GetModel("ADZACESSOR"):GetValue("ADZ_PRCTAB") - ((oModel:GetModel("ADZACESSOR"):GetValue("ADZ_PRCTAB")/100) * nPMxDesc)  	//Preco de Venda com percentual de desconto.
				nCVPrcVen :=  oModel:GetModel("ADZACESSOR"):GetValue("ADZ_PRCTAB") - nVMxDesc  							   			//Preco de Venda com valor de desconto.
						
						
				If nPMxDesc <>  0
							
					If   oModel:GetModel("ADZACESSOR"):GetValue("ADZ_DESCON") > nPMxDesc
								
						If nPos == 0
							aAdd(aMsgTmpAce,{STR0112,{{STR0107+oModel:GetModel("ADZACESSOR"):GetValue("ADZ_ITEM")+STR0106,; 									//"desconto"//"Item - "//" - atingiu por percentual."
							STR0108+cSimbVar+AllTrim(cValToChar(TransForm(oModel:GetModel("ADZACESSOR"):GetValue("ADZ_PRCTAB"),"@E 999,999,999.99"))),;		//"Preço de tabela: "
							STR0109+cSimbVar+AllTrim(cValToChar(TransForm(oModel:GetModel("ADZACESSOR"):GetValue("ADZ_PRCVEN"),"@E 999,999,999.99"))),;		//"Valor liberado: "
							STR0110+cSimbVar+AllTrim(cValToChar(TransForm(nCPPrcVen,"@E 999,999,999.99")))}}})												//"Valor máximo permitido: "
						Else
							aAdd(aMsgTmpAce[nPos][2],{STR0107+oModel:GetModel("ADZACESSOR"):GetValue("ADZ_ITEM")+STR0106,;										//"Item - "//" - atingiu por percentual."
							STR0108+cSimbVar+AllTrim(cValToChar(TransForm(oModel:GetModel("ADZACESSOR"):GetValue("ADZ_PRCTAB"),"@E 999,999,999.99"))),; 	//"Preço de tabela: "
							STR0109+cSimbVar+AllTrim(cValToChar(TransForm(oModel:GetModel("ADZACESSOR"):GetValue("ADZ_PRCVEN"),"@E 999,999,999.99"))),;		//"Valor liberado: "
							STR0110+cSimbVar+AllTrim(cValToChar(TransForm(nCPPrcVen,"@E 999,999,999.99")))})   												//"Valor máximo permitido: "
									
						EndIf
								
						Loop
								
					EndIf
							
				EndIf
						
				If nVMxDesc <> 0
							
					If  oModel:GetModel("ADZACESSOR"):GetValue("ADZ_PRCVEN") < nCVPrcVen
								
						If nPos == 0
							aAdd(aMsgTmpAce,{STR0112,{{STR0107+oModel:GetModel("ADZACESSOR"):GetValue("ADZ_ITEM")+STR0111,;  										//"desconto"//"Item -//"- atingiu por valor máximo."
							STR0108+cSimbVar+AllTrim(cValToChar(TransForm(oModel:GetModel("ADZACESSOR"):GetValue("ADZ_PRCTAB"),"@E 999,999,999.99"))),; 		//"Preço de tabela: "
							STR0109+cSimbVar+AllTrim(cValToChar(TransForm(oModel:GetModel("ADZACESSOR"):GetValue("ADZ_PRCVEN"),"@E 999,999,999.99"))),; 		//"Valor liberado: "
							STR0113+cSimbVar+Alltrim(cValToChar(TransForm(nCVPrcVen,"@E 999,999,999.99")))}}}) 													//"Valor mínimo permitido: "
						Else
							aAdd(aMsgTmpAce[nPos][2],{STR0107+oModel:GetModel("ADZACESSOR"):GetValue("ADZ_ITEM")+STR0111,;											//"Item -//"- atingiu por valor máximo."
							STR0108+cSimbVar+AllTrim(cValToChar(TransForm(oModel:GetModel("ADZACESSOR"):GetValue("ADZ_PRCTAB"),"@E 999,999,999.99"))),;			//"Preço de tabela: "
							STR0109+cSimbVar+AllTrim(cValToChar(TransForm(oModel:GetModel("ADZACESSOR"):GetValue("ADZ_PRCVEN"),"@E 999,999,999.99"))),;			//"Valor liberado: "
							STR0113+cSimbVar+AllTrim(cValToChar(TransForm(nCVPrcVen,"@E 999,999,999.99")))})														//"Valor mínimo permitido: "
						EndIf
								
						Loop
								
					EndIf
							
				EndIf
						
			EndIf
					
		EndIf
				
	Next nX
			
	If Len(aMsgTmpPrd) > 0 .OR. Len(aMsgTmpAce) > 0
				
		//Pasta Produtos.			
		For nI := 1 To Len(aMsgTmpPrd)
					
			If nI == 1
				cMsgFinal += chr(10)+chr(10)+STR0180+chr(10)	//"Pasta - Produtos"
			EndIf
					
			If aMsgTmpPrd[nI][1] == STR0105 //"acréscimo"
				cMsgFinal += chr(10)+STR0114+aMsgTmpPrd[nI][1]+STR0115+chr(10)+; 												//"Limite de "//" estipulado."
				"-----------------------------------------------"+chr(10)+;
					IIF(nPMxAcr <> 0,STR0116+AllTrim(cValToChar(nPMxAcr))+" %"+chr(10),"")+; 	   									//"Percentual máximo: "
				IIF(nVMxAcr <> 0,STR0117+cSimbPrd+AllTrim(cValToChar(TransForm(nVMxAcr,"@E 999,999,999.99")))+chr(10),"")+; 	//"Valor máximo: "
				"-----------------------------------------------"
			Else
				cMsgFinal += chr(10)+STR0114+aMsgTmpPrd[nI][1]+STR0115+chr(10)+; 												//"Limite de "//" estipulado."
				"-----------------------------------------------"+chr(10)+;
					IIF(nPMxDesc <> 0,STR0116+AllTrim(cValToChar(nPMxDesc))+" %"+chr(10),"")+;									//"Percentual máximo: "
				IIF(nVMxDesc <> 0,STR0117+cSimbPrd+AllTrim(cValToChar(TransForm(nVMxDesc,"@E 999,999,999.99")))+chr(10),"")+;	//"Valor máximo: "
				"-----------------------------------------------"
			EndIf
					
			For nX := 1 To Len(aMsgTmpPrd[nI][2])
						
				cMsgFinal += chr(10)+aMsgTmpPrd[nI][2][nX][1]+chr(10)+aMsgTmpPrd[nI][2][nX][2]+;
					chr(10)+aMsgTmpPrd[nI][2][nX][3]+chr(10)+aMsgTmpPrd[nI][2][nX][4]+chr(10)+;
					"-----------------------------------------------"
						
			Next nX
					
		Next nI
				
		//Pasta Acessorios.			
		For nI := 1 To Len(aMsgTmpAce)
					
			If nI == 1
				cMsgFinal += chr(10)+chr(10)+STR0181+chr(10)	//"Pasta - Acessórios"
			EndIf
					
			If aMsgTmpAce[nI][1] == STR0105 //"acréscimo"
				cMsgFinal += chr(10)+STR0114+aMsgTmpAce[nI][1]+STR0115+chr(10)+; 			   									//"Limite de "//" estipulado."
				"-----------------------------------------------"+chr(10)+;
					IIF(nPMxAcr <> 0,STR0116+AllTrim(cValToChar(nPMxAcr))+" %"+chr(10),"")+; 										//"Percentual máximo: "
				IIF(nVMxAcr <> 0,STR0117+cSimbPrd+AllTrim(cValToChar(TransForm(nVMxAcr,"@E 999,999,999.99")))+chr(10),"")+; 	//"Valor máximo: "
				"-----------------------------------------------"
			Else
				cMsgFinal += chr(10)+STR0114+aMsgTmpAce[nI][1]+STR0115+chr(10)+; 			   									//"Limite de "//" estipulado."
				"-----------------------------------------------"+chr(10)+;
					IIF(nPMxDesc <> 0,STR0116+AllTrim(cValToChar(nPMxDesc))+" %"+chr(10),"")+;									//"Percentual máximo: "
				IIF(nVMxDesc <> 0,STR0117+cSimbPrd+AllTrim(cValToChar(TransForm(nVMxDesc,"@E 999,999,999.99")))+chr(10),"")+; //"Valor máximo: "
				"-----------------------------------------------"
			EndIf
					
			For nX := 1 To Len(aMsgTmpAce[nI][2])
						
				cMsgFinal += chr(10)+aMsgTmpAce[nI][2][nX][1]+chr(10)+aMsgTmpAce[nI][2][nX][2]+;
					chr(10)+aMsgTmpAce[nI][2][nX][3]+chr(10)+aMsgTmpAce[nI][2][nX][4]+chr(10)+;
					"-----------------------------------------------"
						
			Next nX
					
		Next nI
		
		If DlgMsgCRM(cMsgFinal, STR0096, .T., .F., .T.)
			If Len(aVdSup) > 0   //A proposta sera bloqueada somente se o vendedor tiver superiores na sua estrutura de venda.
				lBlqProp := .T.
			EndIf
		Else
			lRetorno := .F.
			Help( "", 1, "AT600VALGRV", ,STR0358,2,,,,,,,{STR0359} ) //"Gravação cancelada."##"Informe um desconto válido."
		EndIf
	EndIf
EndIf

	
RestArea(aAreaACA)


Return(lRetorno)

//-------------------------------------------------------------------
/*/{Protheus.doc} A600VldCPg

Validação Condição de Pagamento. 

@author luiz.jesus

@since 18/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function A600VldCPg(cMdlGrid)

Local lRet			:= .T.
Local aArea		:= GetArea()
Local nItemT9		:= 0
Local oModel 		:= FwModelActive()
Local oMdlAtu		:= Nil

Default cMdlGrid	:= ""


If !Empty(cMdlGrid)

	DbSelectArea("SE4")
	SE4->(DbSetOrder(1))
	
	oMdlAtu := oModel:GetModel(cMdlGrid)
	
	If SE4->(DbSeek(xFilial("SE4")+oMdlAtu:GetValue("ADZ_CONDPG")))
			
		If	SE4->E4_TIPO == "9"
									
			//Caso seja condicao de pagamento tipo 9 valida o valor total do produto
			If	oMdlAtu:GetValue("ADZ_TOTAL") <= 0
				MsgAlert(STR0051,STR0019) //"Calcule o valor total do produto !"###"Atenção"
				lRet := .F.
			Endif
					
			If lRet .And. !At600Tipo9(oMdlAtu:GetValue("ADZ_CONDPG"),oModel,cMdlGrid,SE4->E4_COND)
				lRet := .F.
			EndIf
	
		Else
		
			//Verifica se o item esta incluido na lista de parcelas do tipo 9, caso afirmativo
			//exclui as parcelas, evitando que sejam calculadas no cronograma financeiro
			For nItemT9 := Len(aTipo09) To 1 Step -1
				If (aTipo09[nItemT9,5] == oMdlAtu:GetValue('ADZ_ITEM')) .AND. (AllTrim(aTipo09[nItemT9,1]) == AllTrim(oMdlAtu:GetValue('ADZ_PRODUT')))
					Adel(aTipo09,nItemT9)
					ASize(aTipo09,Len(aTipo09)-1)
				EndIf
			Next nItemT9
		
		EndIf
	
	EndIf
	
EndIf

//Só cria cronograma ao final do gatilho
A600CroFinace()

RestArea(aArea)

Return(lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} At600Tp9Tot
Valida parcelas e vencimentos informados para condicao tipo 9.

@author luiz.jesus

@since 18/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function At600Tp9Tot(aCols,cCodTp9,oModel,cFolder,lValor)

Local lRet			:= .T.
Local nS			:= 0
Local nSomaIt		:= 0
Local nPos			:= 0
Local nPosCod		:= oModel:GetModel(cFolder):GetValue("ADZ_PRODUT")	//Conteudo do campo Produto
Local nPosTot 	:= oModel:GetModel(cFolder):GetValue('ADZ_TOTAL')	//Conteudo do campo Valor do Desconto
Local nPosItem 	:= oModel:GetModel(cFolder):GetValue('ADZ_ITEM')		//Conteudo do campo Item
Local nPosProd 	:= 0
Local nParcelas	:= SuperGetMv("MV_NUMPARC") 							// Numero de parcelas permitidas para tipo 9
Local nUltLinha	:= 1														// Número da última linha válida
Local cParcela  	:= "123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ0"
Local cChave 		:= ""
Local cChave1		:= ""
Local dData		:= dDatabase	// Data Inicial

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica Relacao entre nParcelas (MV_NUMPARC) e Base de Dados. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nParcelas > 4
	cChave   := "CJ_DATA"+Subs(cParcela,nParcelas,1)
	cChave1  := "CJ_PARC"+Subs(cParcela,nParcelas,1)
	aAreaSX3 := SX3->(GetArea())
	DbSelectArea("SX3")
	DbSetOrder(2)
	If !DbSeek(cChave) .or. !DbSeek(cChave1)
		Help(" ",1,"TMKTIP905") //"A quantidade de parcelas nao esta compativel. Verificar junto ao administrador do sistema relacao entre parametro MV_NUMPARC e dicionario de dados"
	Return(.F.)
	EndIf
	Restarea(aAreaSX3)
EndIf

For nS:=1 To Len(aCols)
	If	!aCols[nS,3]
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valida a Data informada ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(aCols[nS][2]) .OR. (aCols[nS][2] < dDataBase)
			Help(" ",1,"A600TP9A" )	//"A data esta incorreta"
			Return(.F.)
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valida Data da ultima parcela ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nS > 1
			dData := aCols[nUltLinha][2]
		Endif
		    
		If (aCols[nS][2] < dData)
			Help(" ",1,"A600TP9B" )	//"As datas das parcelas precisam ser crescentes"
			Return(.F.)
		Endif

		If Empty(aCols[nS][1])
			If lValor
				MsgStop(STR0142)	//"Não foi informado o valor da parcela."
			Else
				MsgStop(STR0143)	//"Não foi informado o percentual da parcela."
			EndIf
			Return(.F.)
		Endif

		If lValor
			nSomaIt += aCols[nS,1]
		Else
			nSomaIt += A410Arred((nPosTot * aCols[nS,1]) / 100,"UB_VRUNIT")
		EndIf

		nUltLinha := nS
	Endif
	
Next nS

If nSomaIt > nPosTot
	MsgAlert(STR0055,STR0019) //"Valor da(s) parcela(s) maior que o total do item !"###"Atencao"
	lRet := .F.
ElseIf nSomaIt < nPosTot
	MsgAlert(STR0056,STR0019) //"Valor da(s) parcela(s) menor que o total do item !"###"Atencao"
	lRet := .F.
Endif

nSomaIt := 0

If lRet

	For nS:=1 To Len(aTipo09)
	
		nPosProd := aScan( aTipo09, { |x| x[1] == nPosCod } )
		
		If	nPosProd <> 0
			Adel(aTipo09,nPosProd)
			ASize(aTipo09,Len(aTipo09)-1)
		Endif
			
	Next nS

	For nS:=1 To Len(aCols)
		If	!aCols[nS,3]
			aadd( aTipo09,{nPosCod, aCols[nS,2], aCols[nS,1],cCodTp9, nPosItem, oModel:GetModel(cFolder):GetValue('ADZ_FOLDER')} )
		Endif
	Next nS
	
Endif

Return(lRet)

//-----------------------------------------------------------------------------------------
/*/{Protheus.doc} ValidarCampos
 Valida se os campos necessários para a inclusão dos itens foram preenchidos.

@sample	ValidarCampos( aCampos )

@param		aCampos	Array com os campos que devem ser validados

@return 	lRet		Indica se todos os campos necessários foram informados

@author	Danilo Dias
@since		29/04/2014
@version	12  
/*/
//-----------------------------------------------------------------------------------------
Function ValidarCampos( aCampos )

Local aArea	:= GetArea()
Local lRet 	:= .T.
Local nX 		:= 0

Default aCampos 	:= {}

DbSelectArea("SX3")		//Campos da Tabela
SX3->(DbSetOrder(2))
 
For nX := 1 To Len( aCampos )

	If ( SX3->( DbSeek( aCampos[nX] ) ) )

		If ( Empty( &( aCampos[nX] ) ) )
			MsgAlert( STR0230 + X3Descric(), STR0019 )	//"Por favor, preencha o campo: "
			lRet := .F.
			Exit
		EndIf
		
	EndIf

Next nX

RestArea( aArea )

Return lRet

//-----------------------------------------------------------------------------------------
/*/{Protheus.doc} At600VlVlr

Valida o valor de venda da proposta comercial

@sample     At600VlVlr( cGrupo, oSrvOrc )

@param		cCampo, Campo valor a ser consistido
@param		oMdlPro, Objeto para verificação do valor

@return     lRet, Verifica se valor valido

@author     Serviços
@since      30/07/2014
@version    P12
/*/
//-----------------------------------------------------------------------------------------
Function At600VlVlr( cMdlPro, cCampo )

Local oMdl   		:= Nil
Local lRet			:= .F.
Local lHasOrcSer	:= .F. //Verifica se o item está vinculado á um Orc. Serviços
Local oModel 		:= FwModelActive()

If oModel <> Nil .And. oModel:GetId()=="FATA600"
	oMdl := oModel:GetModel(cMdlPro)
ElseIf oModel:GetId()=="ADZPRODUTO"
	oMdl := oModel
EndIf

lHasOrcSer := (IsItOrcServ(FwFldGet("ADZ_ITEM")) .And. IsInCallStack('SetDadosOrc')) //Verifica se o item está vinculado á um Orc. Serviços

If ! lHasOrcSer	
	If oMdl:GetValue(cCampo) <= 0		
		Help(,,"AT600VLR",, STR0303,1,0) // "O valor do preço de venda, deve ser maior que 0."
	Else 
		lRet := .T.	
	EndIf	
Else
	lRet := .T.		
EndIf

Return(lRet)
//-----------------------------------------------------------------------------------------
/*/{Protheus.doc} Ft600BlqProp

Devido ao fracionamento dos fontes, é necessário guardar o conteúdo da variável estática do
retorno do bloqueio da proposta para passar para os outros fontes que compõem o FATA600,
evitando assim, a declaração de variáveis Private.	 

@sample     Ft600BlqProp( ) 

@return     lBlqProp  = .T. Bloqueia, .F. Não Bloqueia 

@author     Thamara Villa Jacomo
@since      13/01/2014
@version    P12
/*/
//-----------------------------------------------------------------------------------------
Function Ft600BlqProp()

Return( lBlqProp )

//-----------------------------------------------------------------------
/*/{Protheus.doc} PrVLinGIN(oModelGrid, oModel)
Pré Validação de linha para o grid Viagens Especiais

@sample PrVLinGIN(oModelGrid,oModel)

@param 	oModelGrid   Modelo de Grid 
	   	oModel       Modelo de dados
		 
@return lRet      Retorna o resultado da Pré Validação da Linha

@author Inovação - Gestão de Serviços
@since  10/06/2014
@version P12
/*/
//-----------------------------------------------------------------------
Function PrVLinGIN (oModelGrid, oModel)

Local lRet := .T.

Local dDataIda 	:= CTOD("  /  /    ") 
Local dDataVolta	:= CTOD("  /  /    ")
Local cHoraIda 	:= ""
Local cHoraVolta 	:= ""			

dDataIda := oModelGrid:GetValue('GIN_DSAIDA') //Data de Saida 
cHoraIda := oModelGrid:GetValue('GIN_HSAIDA') //Hora de Saida

dDataVolta := oModelGrid:GetValue('GIN_DVOLTA') //Data de Volta
cHoraVolta := oModelGrid:GetValue('GIN_HVOLTA') //Hora de Volta
			
Do Case

	Case dDataVolta < dDataIda   
		Help(,,"Help", "FATA600", STR0300 , 1,0  ) //"A data de chegada do veículo ao destino, deverá ser igual ou superior à data de partida.  "
		lRet := .F.
	Case dDataIda == dDataVolta .AND.  cHoraIda > cHoraVolta
		Help(,,"Help", "FATA600", STR0301 , 1,0  ) //"A hora de chegada do veículo ao destino, deverá ser superior à hora de partida.  "
		lRet := .F.   
		  
EndCase

Return lRet

