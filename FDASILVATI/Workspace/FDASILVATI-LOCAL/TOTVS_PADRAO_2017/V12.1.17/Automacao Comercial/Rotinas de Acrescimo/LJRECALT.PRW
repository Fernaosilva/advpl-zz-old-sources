#INCLUDE "RWMAKE.CH"
#INCLUDE "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LJRECALT  ºAutor  ³Danilo Calil        º Data ³  02/16/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Marca todos os item do aTitulos, se o cliente quiser quitarº±±
±±º          ³ o contrato. Este controle eh feito pela posicao [18] do    º±±
±±º          ³ aTitulos.                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FRONT LOJA - RECEBIMENTOS                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function LJRECALT()

Local nTotal		:= Paramixb[1]					//Array com os titulos a receber do cliente
Local aTitulo		:= Paramixb[2]					//Array com os titulos a receber do cliente
Local nX			:= 0							//Controle de For
Local nY			:= 0							//Controle de For
Local lAltArray		:= .T.							//Altera array?
Local cMv1Dup		:= SuperGetMV("MV_1DUP")		//Como esta as sequencias das duplicatas
Local aVerCont		:= {}							//Verifica os contratos
Local aRetorno		:= {}							//Retorno do PE
Local nAux			:= 0							//Auxiliar
//Estrutura do array aTitulo:
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³2-  Prefixo     ³
//³3-  NumTitulo   ³
//³4-  Parcela     ³
//³5-  Vencimento  ³
//³6-  Valor       ³
//³7-  VlrMulta    ³
//³8-  VlrJuros    ³
//³9-  VlrDesconto ³
//³10- VlrRecebido ³
//³11- Tipo        ³
//³12- Contrato    ³
//³13- Cliente     ³
//³14- Loja        ³
//³15- FilTit      ³
//³16- NumRecno    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If Len(aTitulo) > 0
	Ascan( aTitulo, {|x| IIf( x[18] .AND. x[1] .AND. x[4] == cMv1Dup, Aadd(aVerCont,{x[12]}),"") } )
	If Len(aVerCont) > 0	
		For nX := 1 To Len(aVerCont)
			For nAux := 1 To Len(aTitulo)
				If aTitulo[nAux][12] == aVerCont[nX][1]
					If !aTitulo[nAux][1]
						lAltArray := .F. 
					EndIf
				EndIf
			Next nAux		
			If lAltArray					
				For nY := 1 To Len(aTitulo)
					If aVerCont[nX][1] == aTitulo[nY][12]
						aTitulo[nY][10]	:= aTitulo[nY][10] - aTitulo[nY][17]
	                	nTotal 	-= aTitulo[nY][17]
	                EndIf
				Next nY
	            lAltArray := .T.
            EndIf
		Next nX
	EndIf
EndIf

Aadd(aRetorno,nTotal)
Aadd(aRetorno,aTitulo)

Return (aRetorno)