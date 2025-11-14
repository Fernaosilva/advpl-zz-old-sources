#include "totvs.ch"
#include "topconn.ch"
/**
* P.E.		   :   PE01NFESEFAZ
* Autor        :   Cassiano G. Ribeiro
* Data         :   21/08/2012
* Descricao    :   Executado antes da transmissao do xml para receita
*/
User Function PE01NFESEFAZ()
	
	Local aProd		:= aParam[1]  //Paramixb[1]
	Local cMensCli	:= aParam[2]  //Paramixb[2]
	Local aNota		:= aParam[5]  //Paramixb[5]
	Local cPedido	:= aParam[13] //Paramixb[13]
	Local nI		:= 0
	Local aPedCli	:= {}
	Local aNumPed	:= {}
	Local cPedCli   := ""
	Local cNumPed  	:= ""
	Local oTMsg		:= Nil
	
	If aNota[4] == "1"//Saída
		
		oTMsg := FswTemplMsg():TemplMsg("S",SF2->F2_DOC,SF2->F2_SERIE,SF2->F2_CLIENTE,SF2->F2_LOJA)
		oTMsg:carMsg()
		For nI := 1 to Len(oTMsg:aMsg)
			If !Empty(oTMsg:aMsg[nI,2]) .AND. !( Upper(AllTrim(oTMsg:aMsg[nI,2])) $ cMensCli )
				cMensCli += " "+AllTrim(oTMsg:aMsg[nI,2])
			EndIf
		Next nI
		
		For nI := 1 to Len(aProd)
			
			dbSelectArea("SC5")
			SC5->(dbSetOrder(1))
			If SC5->(dbSeek(xFilial("SC5")+cPedido))
				
				dbSelectArea("SC6")
				SC6->(dbSetOrder(1))
				If SC6->(dbSeek(xFilial("SC6")+cPedido+StrZero(aProd[nI,1],Len(SC6->C6_ITEM))+aProd[nI,2]))
					
					//Numero do Pedido do Cliente
					If !Empty(SC6->C6_PEDCLI)
						If aScan (aPedCli,SC6->C6_PEDCLI) == 0
							aAdd (aPedCli,SC6->C6_PEDCLI)
							If Empty(cPedCli)
								cPedCli := "ITEM: "+AllTrim(SC6->C6_PEDCLI)
							Else
								cPedCli := cPedCli + "; " + AllTrim(SC6->C6_PEDCLI)
							EndIf
						EndIf
					EndIf
				EndIf
			EndIf
			
		Next nI
		
		If !Empty(SC5->C5_ZZPDCLI)
			cMensCli += " - PO: "+AllTrim(SC5->C5_ZZPDCLI)
		EndIf
		
		If !Empty(cPedCli)
			cMensCli += " - "+AllTrim(cPedCli)
		EndIf
		
	ElseIf aNota[4] == "0" //Entrada
		
		oTMsg := FswTemplMsg():TemplMsg("E",SF1->F1_DOC,SF1->F1_SERIE,SF1->F1_FORNECE,SF1->F1_LOJA)
		oTMsg:carMsg()
		For nI := 1 to Len(oTMsg:aMsg)
			If !Empty(oTMsg:aMsg[nI,2]) .AND. !( Upper(AllTrim(oTMsg:aMsg[nI,2])) $ cMensCli )
				cMensCli += " "+AllTrim(oTMsg:aMsg[nI,2])
			EndIf
		Next nI
		
	EndIf
	
	//ParamIxb[1] := aProd
	ParamIxb[2] := cMensCli
	
Return ParamIxb