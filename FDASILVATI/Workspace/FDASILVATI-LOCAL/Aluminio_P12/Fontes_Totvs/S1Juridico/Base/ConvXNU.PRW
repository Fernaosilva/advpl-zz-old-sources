#INCLUDE "PROTHEUS.CH"
#include "sdmenu.ch"

User Function ConvXNU()

	Local cFile := "sigajuri.xnu"
	Local aMenu := {}

//	SDMENU __aMainMenu

	If File(cFile)

		FT_FUSE( cFile )
		FT_FGOTOP()
	
		If ( Lower(Subs( FT_FREADLN(), 1, 8 )) == '<apmenu>' )
			FT_FSKIP(5)

			aMenu := XNURead()

		EndIf
		
		FT_FUSE()

	EndIf
	
	cMenu := 'SDMENU __aMainMenu'+CRLF
	
	cMenu += GetMenu( aMenu )

Return


Static Function XNURead()

	Local aMenu := {}
	Local aMenuTMP := {}

	Local cFunction := ""
	Local cLine     := ""
	Local cTitle    := ""

	Local nPos := 0

	While ( ! FT_FEOF() )

		cLine := FT_FREADLN()

		If ( Lower(Subs( cLine, At('<',cLine), 6 )) == '<menu ' )
		
			FT_FSKIP()
			cLine 	:= FT_FREADLN()
			
			cTitle := ''
			
			While ( ! FT_FEOF() ) .And. ( 'lang' $ cLine )
				If ( '"pt"' $ cLine )
					nPos   := At('>',cLine)+1
	                cTitle := Subs( cLine, nPos, At('<',cLine, nPos )-nPos)
					cTitle := StrTran( cTitle, "'", '.' )
					cTitle := StrTran( cTitle, '"', '.' )
				EndIf
				FT_FSKIP()
				cLine 	:= FT_FREADLN()
			EndDo
	        
			aMenuTMP	:= XNURead()
			
			If ( Len(aMenuTmp) > 0 )
				Aadd( aMenu, { cTitle, AClone(aMenuTMP) } )
			EndIf
			
			Loop
	
		ElseIf ( Lower(Subs( cLine, At('<',cLine), 10 )) == '<menuitem ' )		
	
			FT_FSKIP()
			cLine 	:= FT_FREADLN()
			
			cTitle := ''
			
			While ( ! FT_FEOF() ) .And. ( 'lang' $ cLine )
				If ( '"pt"' $ cLine )
					nPos	:= At('>',cLine)+1
	                cTitle := Subs( cLine, nPos, At('<',cLine, nPos )-nPos)
					cTitle := StrTran( cTitle, "'", '.' )
					cTitle := StrTran( cTitle, '"', '.' )
				EndIf
				FT_FSKIP()
				cLine 	:= FT_FREADLN()
			End
			
			nPos		:= At('>', cLine) + 1
			cFunction	:= Upper(AllTrim(Subs( cLine, nPos, At('<',cLine, nPos )-nPos)))
			
			While ( ! FT_FEOF() ) .And. !( '</menuitem>' $ Lower(cLine) )
				FT_FSKIP()
				cLine 	:= FT_FREADLN()
			EndDo					
			
			If ( Lower(Subs( cLine, At('<',cLine), 11 )) == '</menuitem>' )	
				aAdd( aMenu, { cTitle, cFunction } )
			Else
				Exit
			EndIf
			
			FT_FSKIP()	
			
		ElseIf ( Lower(Subs( cLine, At('<',cLine), 7 )) == '</menu>' )
		
			FT_FSKIP()	
	        Exit
			
		Else
		
	   		FT_FSKIP()	
			
		EndIf
		
	End

Return aClone( aMenu )

Static Function GetMenu( aMenu, cID )

	Local cRet := ""
	Local cTab := "	"
	
	Local nX := 0

	DEFAULT cID := ""

	For nX := 1 To Len(aMenu)

		If ValType(aMenu[nX][2]) == "A"
			cRet += Replicate(cTab, Len(cID)/3)+'SDMENUITEM "'+ aMenu[nX][1] +'" ID "'+cID+StrZero(nX,3)+'"'+CRLF
			cRet += Replicate(cTab, Len(cID)/3+1)+'SDMENU'+CRLF
			cRet += Replicate(cTab, Len(cID)/3+1)+GetMenu( aMenu[nX][2], cID+StrZero(nX,3) )
			cRet += Replicate(cTab, Len(cID)/3+1)+'SDENDMENU'+CRLF
		Else
			cRet += Replicate(cTab, Len(cID)/3+1)+'SDMENUITEM "'+ aMenu[nX][1] +'" ID "'+cID+StrZero(nX,3)+'" LOCKED ACTION "'+AllTrim(aMenu[nX][2])+'"'+CRLF
		EndIf

	Next nX

Return cRet
