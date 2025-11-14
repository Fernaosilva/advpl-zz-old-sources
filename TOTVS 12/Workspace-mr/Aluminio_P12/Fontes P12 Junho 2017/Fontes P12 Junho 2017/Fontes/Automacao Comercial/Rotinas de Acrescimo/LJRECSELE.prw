#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "LJRECSELE.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLJRECSELE บAutor  ณDanilo Calil        บ Data ณ  02/16/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Marca todos os item do aTitulos, se o cliente quiser quitarบฑฑ
ฑฑบ          ณ o contrato. Este controle eh feito pela posicao [18] do    บฑฑ
ฑฑบ          ณ aTitulos.                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FRONT LOJA - RECEBIMENTOS                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function LJRECSELE()

Local aTitulo		:= Paramixb[1]		//Array com os titulos a receber do cliente
Local oTit			:= Paramixb[2]    	//Objeto do ListBox
Local lNaoAcresc	:= .F.				//Tem direito a desconto do acrescimo.
Local nX       		:= 0
Local cTitulo  		:= ""
Local cParcela 		:= ""
Local lRet			:= .T.

cTitulo  := aTitulo[oTit:nAt][2]+aTitulo[oTit:nAt][3]
cParcela := aTitulo[oTit:nAt][4]

//Estrutura do array aTitulo:
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ2-  Prefixo     ณ
//ณ3-  NumTitulo   ณ
//ณ4-  Parcela     ณ
//ณ5-  Vencimento  ณ
//ณ6-  Valor       ณ
//ณ7-  VlrMulta    ณ
//ณ8-  VlrJuros    ณ
//ณ9-  VlrDesconto ณ
//ณ10- VlrRecebido ณ
//ณ11- Tipo        ณ
//ณ12- Contrato    ณ
//ณ13- Cliente     ณ
//ณ14- Loja        ณ
//ณ15- FilTit      ณ
//ณ16- NumRecno    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

For nX := 1 To Len( aTitulo )
	If cTitulo == aTitulo[nX][2] + aTitulo[nX][3]
		If aTitulo[nX][4] < cParcela
			If !aTitulo[nX][1]
				lRet := .F.
			EndIf
		ElseIf aTitulo[nX][4] > cParcela .And. lRet
			If aTitulo[nX][1]
				lRet := .F.
			EndIf
		EndIf
	EndIF
Next nX

lNaoAcresc 	:= aTitulo[oTit:nAt][18]

If lRet
	If lNaoAcresc
		cContrato	:= aTitulo[oTit:nAt][12]	
		If !Empty(cContrato)
			If !aTitulo[oTit:nAt][1]
				//"Deseja quitar todos os titulos do contrato: "+"Atencao"
				If MsgNoYes(STR0001 + cContrato + "?" , STR0002)		
					aEval( aTitulo, {|x| IIf( x[12] == cContrato, x[1] := .T.,"") } )
				Else
					aTitulo[oTit:nAt][1] := .T.	    				
				EndIf
		    Else
				aTitulo[oTit:nAt][1] := .F.	    	
			EndIf	    
		EndIf
	Else
		If !aTitulo[oTit:nAt][1]
			aTitulo[oTit:nAt][1] := .T.	    				
		Else
			aTitulo[oTit:nAt][1] := .F.	    					
		EndIf
	EndIf
Else
	aTitulo[oTit:nAt][1] := .F.
EndIf


Return(aTitulo)