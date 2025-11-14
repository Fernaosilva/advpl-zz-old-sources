#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "LOCXNFAUS.CH"

//Variaveis para identifica็ใo do cliente Aus/Equ
Static cNomeCli	:= ""
Static cDoctoId	:= ""
Static cA1End 	:= ""
Static cA1Mun	:= ""
Static cA1Est	:= ""
Static cA1Cep	:= ""
                              
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณNFLinOkAus บAutor  ณVendas/CRM         บ Data ณ  13/10/11   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida os dados inputados na linha LOCXNF - Australia       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpC1: Alias da Tabela: SF1 ou SF2                          บฑฑ
ฑฑบ          ณExpC2: Alias do Item: SD1 ou SD2                            บฑฑ
ฑฑบ          ณExpA3: Array com dados dos itens                            บฑฑ
ฑฑบ          ณExpN4: Posicao do codigo                                    บฑฑ
ฑฑบ          ณExpN5: Posicao da nota original                             บฑฑ
ฑฑบ          ณExpN6: Posicao da serie original                            บฑฑ
ฑฑบ          ณExpN7: Posicao do item original                             บฑฑ
ฑฑบ          ณExpN8: Posicao do Quantidade                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ LOCXNF                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function NfLinOkAUS(cAliasI,cAliasC,aDadosIt,nPosCod,nPosNFOri,nPosSerOri,nPosItmOri,nPosQuant)                                              

Local lRet 		:= .T.
Local aArea 	:= GetArea()
Local aAreaSD 	:= &(cAliasI)->(GetArea())
Local cPfxSD 	:= PrefixoCpo(cAliasI)
Local cPfxC 	:= PrefixoCpo(cAliasC)   
Local cCliLoja  := &("M->"+IIf(cAliasC=="SF2","F2_CLIENTE","F1_FORNECE"))+&("M->"+cPfxC+"_LOJA")

//Serie para australia pode ser vazia, pois RCTI ้ form externo.	
If Empty(aDadosIt[nPosNFOri]) .OR. Empty(aDadosIt[nPosItmOri])
	lRet := .F.
ElseIf !Empty(cCliLoja)
	DbSelectArea("SD2")
	DbSetOrder(3)
	If !MsSeek(XFilial("SD2")+aDadosIt[nPosNFOri]+aDadosIt[nPosSerOri]+cCliLoja+aDadosIt[nPosCod]+aDadosIt[nPosItmOri])
		lRet := .F. 
	Else
		//Consiste para que a quantidade seja <= a quantidade vendida e ainda nao devolvida
		If aDadosIt[nPosQuant] > (SD2->D2_QUANT - SD2->D2_QTDEDEV)
			Aviso(STR0001,STR0002+" "+aDadosIt[1]+STR0003,{STR0004})//"Aten็ใo","A quantidade do Item:"++aDadosIt[1]+" deve ser maior ou igual เ quantidade ainda nใo devolvida da nota de origem.",{"OK"}
		EndIf
	EndIf
EndIf

If !lRet
	Aviso(STR0001,STR0005+" "+aDadosIt[1]+" "+STR0006,{STR0004})//"Aten็ใo","ษ Obrigat๓rio preencher ou escolher a Nota/S้rie/Item de documento de origem vแlido para o Item: "+" "+"Para tanto utilize a tecla de atalho F7 ou o botใo a็๕es relacionadas.",{"OK"}
EndIf            
	                   
RestArea(aAreaSD)
RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLXGrvCLiAusบAutor  ณVendas/CRM         บ Data ณ  13/10/11   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGrava o Documento Do Cliente - Australia                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpC1: Alias da Tabela: SF1,SF2,SC5                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ LOCXNF MATA410                                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function LxGrvCliAus(cAlias)  

Local cPfx		:= PrefixoCpo(cAlias)  
Local aArea 	:= GetArea()
Local aAreaSA1	:= SA1->(GetArea())
Local cCampoCli
Local cCampoLoj := Iif(cAlias=="SC5","M",cAlias)+"->"+cPfx+"_LOJA"+Iif(cAlias=="SC5","CLI","")

If cAlias=="SC5"
	cCampoCli := "M->"+cPfx+"_CLIENTE"
ElseIf cAlias == "SF1"
	cCampoCli := "SF1->F1_FORNECE"
Else
	cCampoCli := "SF2->F2_CLIENTE"
EndIf

//Atualiza o Cliente    
If Trim(cNomeCli) <> "" .AND. &(cCampoCli) <> GetMv("MV_CLIPAD")
	dbSelectArea("SA1")
	SA1->(dbSetOrder(1))
	SA1->(dbSeek(xFilial("SA1")+&(cCampoCli)+&(cCampoLoj) ))
	SA1->(RecLock("SA1",.F.))
		If !Empty(cDoctoId)
			REPLACE SA1->A1_CGC WITH cDoctoId		
		EndIf
		If !Empty(cA1End)			
			REPLACE SA1->A1_END WITH cA1End
		EndIf
		If !Empty(cA1Mun)			
			REPLACE SA1->A1_MUN WITH cA1Mun
		EndIf			
		If !Empty(cA1Est)			
			REPLACE SA1->A1_EST WITH cA1Est
		EndIf			         
		If !Empty(cA1Cep)			
			REPLACE SA1->A1_CEP WITH cA1Cep
		EndIf		
	SA1->(MsUnlock())
EndIf         	

RestArea(aAreaSA1)
RestArea(aArea)

Return

 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLxVldLim   บAutor  ณVendas/CRM         บ Data ณ  13/10/11   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida se Deverแ Gravar Identifica็ใo do Cliente - AUSTRALIAบฑฑ  
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpN1: Limite a partir do qual serแ obrigatorio informar    บฑฑ
ฑฑบ          ณExpC2: Alias do Cabe็alho SF1/SF2                           บฑฑ
ฑฑบ          ณExpC3: String com o tipo de documento                       บฑฑ
ฑฑบ          ณExpC4: Alias dos Itens SD1/SD2                              บฑฑ
ฑฑบ          ณExpA5: Array com os campos dos itens da tela                บฑฑ
ฑฑบ          ณExpA6: Array com o conte๚do dos campos dos itens da tela    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ LOCXNF                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function LxVldLim(nLimVenta,cAliasHead,cTipNf,cAliasI,aCpItens,aCitens)

Local nTotVenta                      
Local cPfxCab 	 := PrefixoCpo(cAliasHead)
Local lRet 		 := .F.
Local aArea		 := GetArea()
Local aAreaSF2   := SF2->(GetArea())                                     
Local nNF   	 := Ascan(aCpItens, {|x| Trim(x) == PrefixoCpo(cAliasI)+"_NFORI"})
Local nSer  	 := Ascan(aCpItens, {|x| Trim(x) == PrefixoCpo(cAliasI)+"_SERIORI"})
Local nItem 	 := Ascan(aCpItens, {|x| Trim(x) == PrefixoCpo(cAliasI)+"_ITEMORI"})
Local cCli  	 := Iif(cAliasHead == "SF2",M->F2_CLIENTE	,M->F1_FORNECE)
Local cLoj  	 := Iif(cAliasHead == "SF2",M->F2_LOJA		,M->F1_LOJA)
Local nI                        
Local cFiltroSF2 := SF2->(dbFilter())   

SF2->(dbClearFilter())

//Quando nota de Cr้dito/D้bito deverแ verificar o valor da nota de refer๊ncia
//Se alguma das notas de referencia ultrapassarem 1000 deverแ obrigatoriamente identificar o cliente.
If !(cTipNf $ '01|18')      
	nTotVenta := 0
	For nI := 1 to Len(aCItens)		
		DbSelectArea("SF2")
		DbSetOrder(1)
		//F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL+F2_TIPO
		//Sempre vai achar o seek, pois ja passou pela valida็ใo NfLinOkAUS
		If MsSeek(XFilial("SF2")+aCItens[nI][nNF]+aCItens[nI][nSer]+cCli+cLoj) .AND. nTotVenta < SF2->F2_VALFAT				
			nTotVenta := SF2->F2_VALFAT                                                                                  
		EndIf                          		
		If nTotVenta >= nLimVenta
			Exit
		EndIf
	Next nI
Else
	nTotVenta := MaFisRet(,'NF_TOTAL')      
EndIf                                       

//Conversใo para moeda diferente de 1
If &("M->"+cPfxCab+"_MOEDA") <> 1                                     
	nTotVenta := xMoeda(nTotVenta,&("M->"+cPfxCab+"_MOEDA"),1,dDataBase,,&("M->"+cPfxCab+"_TXMOEDA"))	
EndIf

lRet := LxDlVldLim(nLimVenta,nTotVenta,cPfxCab,cCli,cLoj)               

RestArea(aAreaSF2)
RestArea(aArea)

If !Empty(cFiltroSF2)
	SF2->(dbSetFilter({||&cFiltroSF2},cFiltroSF2))
EndIf	

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLxDlVldLim บAutor  ณVendas/CRM         บ Data ณ  13/10/11   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณDialog Verifica se Grava Identifica็ใo do Cliente-AUSTRALIA บฑฑ  
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpN1: Limite a partir do qual serแ obrigatorio informar    บฑฑ
ฑฑบ          ณExpN2: Total da Venda                                       บฑฑ
ฑฑบ          ณExpC3: Prefixo do Cabe็alho                                 บฑฑ
ฑฑบ          ณExpC4: Cliente                                              บฑฑ
ฑฑบ          ณExpC5: Loja                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ LOCXNFAUS MATA410                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function LxDlVldLim(nLimVenta,nTotVenta,cPfxCab,cCli,cLoj) 
Local oDlgVenta                                      
Local aArea		:= GetArea()
Local nRet  	:= 0 // 1 indica que clicou no ok para fechar
Local lRet		:= .F.
Local cPicEnd
Local cPicMun
Local cPicEst
Local cPicCep
Local cTitEnd
Local cTitMun
Local cTitEst
Local cTitCep   
Local nTamEst
Local nTamCep
Local cVldEnd  	:= ""
Local cVldMun  	:= ""
Local cVldEst  	:= ""
Local cVldCep  	:= ""
Local oA1End   	:= ""
Local oA1Mun   	:= ""
Local oA1Est   	:= ""
Local oA1Cep   	:= ""             
Local lRotAuto 	:= (!IsInCallStack("MATA410") .AND. Type("lLocxAuto") <> "U" .AND. lLocxAuto) .OR. (IsInCallStack("MATA410") .AND. Type("l410Auto") <> "U" .And. l410Auto)
Local nIdentCli	:= GetMv("MV_FATIDCL",.T.,1)  // Parametro que verifica quando deve identificar o cliente
Local lPergIdCli:= .T. //Indica se deve perguntar se deseja identificar quando nao atingir valor
Local lTelaIdCli:= .T. //Indica se mostra a tela para conferir dados do cliente.

dbSelectArea("SA1")
SA1->(dbSetOrder(1))
SA1->(dbSeek(xFilial("SA1")+cCli+cLoj))                                 
If nIdentCli == 2 .AND. (!Empty(SA1->A1_CGC) .OR. (!Empty(SA1->A1_END) .AND. !Empty(SA1->A1_MUN) .AND. !Empty(SA1->A1_EST) .AND. !Empty(SA1->A1_CEP)))
	lPergIdCli := .T.
	lTelaIdCli := .F.
ElseIf nIdentCli == 3
	lPergIdCli := .F.
	If (!Empty(SA1->A1_CGC) .OR. (!Empty(SA1->A1_END) .AND. !Empty(SA1->A1_MUN) .AND. !Empty(SA1->A1_EST) .AND. !Empty(SA1->A1_CEP)))
		lTelaIdCli := .F.	
	EndIf
EndIf  

//Quando rotina automatica nใo mostra pergunte nem tela
//Quando cliente padrใo nใo pode mostrar tela
If lRotAuto .OR. GetMv("MV_CLIPAD") == cCli
	lTelaIdCli := .F.
	lPergIdCli := .F.
EndIf   

//Se for cliente padrใo bloqueia vendas acima do limite obrigando identifica็ใo
If cCli == GetMv("MV_CLIPAD") .AND. nTotVenta >= nLimVenta
	Aviso(STR0007,STR0008+" "+ AllTrim(Transform(nLimVenta,"@E 999,999,999.99")) + " "+STR0009+" ",{STR0004}) // "Identifica็ใo do Cliente"#"Para faturas com valor a partir de "+ AllTrim(Transform(nLimVenta,"@E 999,999,999.99")) + " nใo ้ possํvel utilizar cliente padrใo (MV_CLIPAD) pois ้ obrigat๓rio informar o nome e ABN vแlido ou Endere็o para o Cliente."#"OK"
	lRet := .F.
//Se atingiu o limite ou conforme msgyesno
ElseIf nTotVenta >= nLimVenta .Or. (lPergIdCli .AND. MsgYesNo(STR0010)) // "Deseja identificar o consumidor?"	

	cNomeCli := SA1->A1_NOME
	cDoctoId := SA1->A1_CGC			
	cA1End 	 := SA1->A1_END
	cA1Mun 	 := SA1->A1_MUN
	cA1Est 	 := SA1->A1_EST
	cA1Cep 	 := SA1->A1_CEP

    If lTelaIdcli
		oDlgVenta := MsDialog():New(000,000,240,500,OemToAnsi(STR0011),,,,,,,,oMainWnd,.T.) // "Dados do consumidor"		
		
		TGroup():New(005,003,oDlgVenta:nClientHeight/2-35,oDlgVenta:nClientWidth/2-8,STR0012,oDlgVenta,,,.T.,.F. ) // "Informe o nome do consumidor e Identifica็ใo"
		TSay():New(018,007,{||STR0013+": "},oDlgVenta,,,.F.,.F.,.F.,.T.,,,oDlgVenta:nClientWidth/2-10,008) // " Nome do consumidor: "
		@ 018,075 MSGET oGetNomeCli VAR cNomeCli Size oDlgVenta:nClientWidth/2-8-85,008 When ("M->"+cPfxCab+"_CLIENTE") $ GetMv("MV_CLIPAD",,'') Pixel Of oDlgVenta			
		
		TSay():New(030,007,{||RetTitle("A1_CGC")+": "},oDlgVenta,,,.F.,.F.,.F.,.T.,,,oDlgVenta:nClientWidth/2-10,008) // " ABN: "
		TGet():New(030,075,bSetGet(cDoctoId),oDlgVenta,oDlgVenta:nClientWidth/2-8-85,008,"@R 99 999 999 999",{|| Empty(cDoctoId) .OR. A030ABN(cDoctoId)},,,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","",,)		

		dbSelectArea("SX3")
		SX3->(dbSetOrder(2))
        		
		SX3->(dbSeek(Pad("A1_END",10)))
		cTitEnd := X3Titulo() 
		If !Empty(SX3->X3_VALID) .OR. !Empty(SX3->X3_VLDUSER)                                                                                            
			cVldEnd := "Empty(cA1End) .OR. ("+SX3->X3_VALID+Iif(!Empty(SX3->X3_VLDUSER),Iif(!Empty(SX3->X3_VALID)," .AND. ","")+SX3->X3_VLDUSER,"")+")"	
		EndIf		
		cVldEnd := StrTran(cVldEnd,"M->A1_END","cA1End")		
		cPicEnd := SX3->X3_PICTURE                                                                                        
		oA1End  := TGet():New(042,075,bSetGet(cA1End),oDlgVenta,oDlgVenta:nClientWidth/2-8-85,008,cPicEnd,{|| &cVldEnd},,,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","",,)		
		TSay():New(042,007,{||cTitEnd},oDlgVenta,,,.F.,.F.,.F.,.T.,,,oDlgVenta:nClientWidth/2-10,008) // " Endere็o "	

		SX3->(dbSeek(Pad("A1_MUN",10)))         
		cTitMun := X3Titulo()
		If !Empty(SX3->X3_VALID) .OR. !Empty(SX3->X3_VLDUSER)                                                                                            		
			cVldMun := "Empty(cA1Mun) .OR. ("+SX3->X3_VALID+Iif(!Empty(SX3->X3_VLDUSER),Iif(!Empty(SX3->X3_VALID)," .AND. ","")+SX3->X3_VLDUSER,"")+")"
		EndIf		
		cVldMun := StrTran(cVldEnd,"M->A1_MUN","cA1Mun")		
		cPicMun := SX3->X3_PICTURE                                                                                        
		oA1Mun  := TGet():New(054,075,bSetGet(cA1Mun),oDlgVenta,oDlgVenta:nClientWidth/2-8-85,008,cPicMun,{|| &cVldMun},,,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","",,)				
		TSay():New(054,007,{||cTitMun},oDlgVenta,,,.F.,.F.,.F.,.T.,,,oDlgVenta:nClientWidth/2-10,008) // " Municipio "	

		SX3->(dbSeek(Pad("A1_EST",10)))
		cTitEst := X3Titulo()		                                                                                        		
		If !Empty(SX3->X3_VALID) .OR. !Empty(SX3->X3_VLDUSER)                                                                                            		
			cVldEst := "Empty(cA1Est) .OR. ("+SX3->X3_VALID+Iif(!Empty(SX3->X3_VLDUSER),Iif(!Empty(SX3->X3_VALID)," .AND. ","")+SX3->X3_VLDUSER,"")+")"
		EndIf				
		cVldEst := StrTran(cVldEst,"M->A1_EST","cA1Est")		
		cPicEst := SX3->X3_PICTURE                                                                                     
		nTamEst := SX3->X3_TAMANHO
		oA1Est  := TGet():New(066,075,bSetGet(cA1Est),oDlgVenta,nTamEst,008,cPicEst,{|| &cVldEst},,,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"12","",,)		
		oA1Est:lHasButton := .T.
		TSay():New(066,007,{||cTitEst},oDlgVenta,,,.F.,.F.,.F.,.T.,,,oDlgVenta:nClientWidth/2-10,008) // " Estado "	
			                
		SX3->(dbSeek(Pad("A1_CEP",10)))  
		cTitCep := X3Titulo()                                                                             
		If !Empty(SX3->X3_VALID) .OR. !Empty(SX3->X3_VLDUSER)                                                                                            
			cVldCep := "Empty(cA1Cep) .OR. ("+SX3->X3_VALID+Iif(!Empty(SX3->X3_VLDUSER),Iif(!Empty(SX3->X3_VALID)," .AND. ","")+SX3->X3_VLDUSER,"")+")"
		EndIf		                                                                                                            
		cVldCep := StrTran(cVldCep,"M->A1_CEP","cA1Cep")
		cPicCep := SX3->X3_PICTURE                                                                                 
		nTamCep := SX3->X3_TAMANHO		
		oA1Cep  := TGet():New(078,075,bSetGet(cA1Cep),oDlgVenta,nTamCep,008,cPicCep,{|| &cVldCep},,,,,,.T.,"",,,.F.,.F.,,.F.,.F.,"","",,)
		TSay():New(078,007,{||cTitCep},oDlgVenta,,,.F.,.F.,.F.,.T.,,,oDlgVenta:nClientWidth/2-10,008) // " CEP "
		
		TButton():New(105,003,STR0004,oDlgVenta,{||nRet:=1,oDlgVenta:End() },040,012,,,,.T.,,,,{|| }) //OK
		TButton():New(105,050,STR0014,oDlgVenta,{||nRet:=0,oDlgVenta:End() },040,012,,,,.T.,,,,{|| }) //CANCELAR		
		oDlgVenta:Activate(,,,.T.)            
	Else
		nRet := 1
	EndIf

	// ษ Obrigatorio preencher Nome e Abn ou Nome e Endere็o.			
	If nRet == 1 .AND. !Empty(cNomeCli) 
		If !Empty(cDoctoId) .AND. A030ABN(cDoctoId)		
			lRet := .T.                        
		//Empty no Docto para nao permitir abn incorreto ;)
		ElseIf Empty(cDoctoId) .AND. !Empty(cA1End) .AND. !Empty(cA1Mun) .AND. !Empty(cA1Est)                        
			lRet := .T.    
		Else
			lRet := .F.                    		
		EndIf
	Else              
		lRet 	 := .F.                                                		
	EndIf
  
	If !lRet
		cNomeCli := ""
		cDoctoId := "" 
		cA1End	 := ""
		cA1Mun	 := ""
		cA1Est	 := ""
		cA1Cep	 := ""	
		If nTotVenta >= nLimVenta
			Aviso(STR0007,STR0008+" "+ AllTrim(Transform(nLimVenta,"@E 999,999,999.99")) + " "+ STR0015,{STR0004}) // "Identifica็ใo do Cliente"#"Para Notas de Venta com valor a partir de " " ้ obrigat๓rio informar o nome e ABN vแlido ou Endere็o para o Cliente."#"OK"
		EndIf
	EndIf
Else
	lRet := .T.	
EndIf                     

RestArea(aArea)
                                              
Return lRet
                                  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัอออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |LocxVldObs() บAutor  ณVendas CRM       บ Data ณ             บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida o Tamanho da Observacao                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ LOCXNF                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function LocxVldObs(cFieldName)
Local lRet 		:= .T.        
Local cFieldVal := &("M->"+cFieldName)   
Local nTam		:= TamSX3(cFieldName)[1]

If Len(Trim(cFieldVal)) > nTam                 
	lRet := .F.
	Help('',1,cFieldName,,STR0016+cValToChar(nTam),1,0)
EndIf

Return lRet