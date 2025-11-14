#INCLUDE "RWMAKE.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXA680   ºAutor  ³Ronaldo Ricardo     º Data ³  29/12/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validar o campo L2_QUANT E L2_VRUNIT quando o item na 	  º±±
±±º          ³ venda balcao for um envelope, um kit, ou brinde, nao       º±±
±±º          ³ permitindo alterar estes campos.							  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico KODAK 			                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXA680()

Local aArea        := GetArea()
Local lRet         := .T.
Local lOperTroca   := IIf(Type("lTroca")=="L",lTroca,.F.) .Or. IIf(Type("lParcial")=="L",lParcial,.F.)
Local cIMFISC      := GETMV("MV_IMFISC")                                             
//RAFAEL
Private nPosEnvelo := Ascan(aHeaderDet, { |x| Upper (Alltrim (x[2])) == "LR_ENVELO"})  
Private nPosKit    := Ascan(aHeaderDet, { |x| Upper (Alltrim (x[2])) == "LR_KIT"}) 
Private nPosBrin   := Ascan(aHeaderDet, { |x| Upper (Alltrim (x[2])) == "LR_BRINDE"}) 
//RAFAEL

If Len(aColsDet) >= N     

	If (!Empty(Alltrim(aColsDet[N,nPosEnvelo])) .Or. !Empty(Alltrim(aColsDet[N,nPosKit])) ;          
		.Or. !Empty(Alltrim(aColsDet[N,nPosBrin]))) .And. Iif(cPaisLoc != "BRA",!lOperTroca,.T.)    //rafael
		lRet := .F.
	EndIf
	
	If lRet  
	   lRet:=WHENSL2()
	Endif 
EndIf

RestArea(aArea)

Return(lRet)