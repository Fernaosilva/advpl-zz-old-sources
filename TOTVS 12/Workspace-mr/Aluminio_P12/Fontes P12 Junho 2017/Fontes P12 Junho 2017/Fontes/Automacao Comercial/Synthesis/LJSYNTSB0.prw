#INCLUDE "Protheus.ch"

Function LJSYNTSB0()

Local aArea		  	:= GetArea()
Local cIVA			:= ""
Local aImpsPrd	  	:= {}
Local aTesImps  	:= {}  
Local nI			:= 0
Local nX			:= 0

aADD(aImpsPrd,{ "IVV" 	,"IVA 0%"	  ,0.00}) 
aADD(aImpsPrd,{ "IVX" 	,"IVA 10.5%"  ,10.50})
aADD(aImpsPrd,{ "IVY" 	,"IVA 21%"	  ,21.00})
aADD(aImpsPrd,{ "IVZ" 	,"IVA 27%"	  ,27.00})

DbSelectArea("SFB")
SFB->(DbSetOrder(1))

DbSelectArea("SB0")
DbSetOrder(1)

DbSelectArea("SB1")
SB1->(DbGotop())		

While !SB1->(Eof())
	
	If !SB0->(DbSeek(xFilial("SB0")+SB1->B1_COD))			
	
		RecLock("SB0",.T.)
		
		SB0->B0_FILIAL		:= FwXFilial("SB0")             
		SB0->B0_COD			:= SB1->B1_COD
		SB0->B0_PRV1		:= SB1->B1_PRV1
		SB0->B0_DATA1		:= dDatabase
		SB0->B0_VENDA		:= "1"
		SB0->B0_OBRGPRC     := "2"
		SB0->B0_OBRGQTD     := "2"
		SB0->B0_DIGQTD      := "2"
		SB0->B0_RESTHR      := "2"
		SB0->B0_AUTSUPR     := "2"
		SB0->B0_OBRGNSR     := "2"
		SB0->B0_DEVOLV      := "1"
		SB0->B0_QTDFRAC     := "2"
		SB0->B0_OBRVEN      := "2"
		SB0->B0_POSFLAG     := "1"
		
		aTesImps  := TesImpInf(SB1->B1_TS)	
		                
		If Len(aTesImps) > 0 	
			For nI := 1 to Len(aTesImps)	   
				If SFB->(DbSeek(xFilial("SFB")+aTesImps[nI][1]))				
					If SFB->FB_CLASSIF == "3" .AND. SFB->FB_CLASSE == "I"           				   
					   	For nX := 1 to Len(aImpsPrd)	   				    	
					    	If aImpsPrd[nX][3] == SFB->FB_ALIQ		   
								cIVA := aImpsPrd[nX][1] 
					      	EndIf   				   	
					   	Next nX 									
					EndIf			
				EndIf	
			Next nI				
		EndIf
		
		If Empty(cIVA) 
			cIVA := "IVV"
		EndIf
		
		SB0->B0_TPIVA := cIVA	
		
		SB0->( MsUnLock() )

	EndIf
	// Pula para proxima linha
	SB1->(dbSkip())
		
End

RestArea(aArea)

MsgAlert("Fim - SB0")

Return      