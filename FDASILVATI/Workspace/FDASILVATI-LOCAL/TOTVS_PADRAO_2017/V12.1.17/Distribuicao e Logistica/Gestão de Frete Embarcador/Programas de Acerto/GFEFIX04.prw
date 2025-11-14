#INCLUDE "PROTHEUS.CH" 

Function GFEFIX04()
	
	Local aOp
	Local cMsg  := ""
	
	If !GFEUFIXCAD("GFEFIX04", {"U_GFE11540"}, @cMsg)
		Help( ,, 'HELP',, cMsg, 1, 0)
		Return
	EndIf
	
	dbSelectArea("GU3")
	GU3->( dbSetOrder(1) )
	GU3->( MsSeek(xFilial("GU3")) )
	While !GU3->( Eof() )
		
		If Empty(GU3->GU3_MODAL) .Or. Empty(GU3->GU3_CATTRP)
			
			If GU3->GU3_AUTON != "1" .And. GU3->GU3_TRANSP != "1"
				aOp := {"8", "1"}
			ElseIf GU3->GU3_AUTON == "1"
				aOp := {"2", "2"}
			ElseIf GU3->GU3_TRANSP == "1"
				aOp := {"1", "2"}
			EndIf
			
			RecLock("GU3", .F.)
			
				If Empty(GU3->GU3_CATTRP)
					GU3->GU3_CATTRP := aOp[1]
				EndIf
				
				If Empty(GU3->GU3_MODAL)
					GU3->GU3_MODAL  := aOp[2]
				EndIf
				
			GU3->( MsUnlock() )
			
		EndIf
		
		GU3->( dbSkip() )
		
	EndDo 
	
    GFEUFIXATU("GFEFIX04")
	
Return
