#include "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ M_CADFER ³ Autor ³  Andre Luis Almeida   ³ Data ³ 14/04/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastro de Feriados SX5 Tabela 63                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function M_CADFER
   Private aFeriados := {}
   Private cData     := "  /  /    "
   Private cDesf     := space(45)
   Private ni        := 0
	DbSelectArea("SX5")
	DbSetOrder(1)
	DbSeek(xFilial("SX5")+"63")
	While !Eof() .and. SX5->X5_TABELA == "63" 
		If left(SX5->X5_DESCRI,1) # "*"
			Aadd(aFeriados,{ left(SX5->X5_DESCRI+space(10),10) , substr(SX5->X5_DESCRI+space(42),13,42) , substr(SX5->X5_DESCRI,4,2)+substr(SX5->X5_DESCRI,1,2)+substr(SX5->X5_DESCRI,7,4) , RecNo("SX5") })
		EndIf
		DbSelectArea("SX5")
		DbSkip() 
	EndDo
	If Len(aFeriados) == 0
	   aFeriados := {{" "," "," ",0}}
	Else
		aSort(aFeriados,1,,{|x,y| x[3] < y[3] })
	EndIf
   DEFINE MSDIALOG oDlgF FROM 000,000 TO 025,050 TITLE "Cadastro de Feriados" OF oMainWnd
	   @ 007,009 SAY "Informe:" SIZE 30,08 OF oDlgF PIXEL COLOR CLR_BLUE
	   @ 007,030 SAY " - Dia/Mes para todos os anos." SIZE 100,08 OF oDlgF PIXEL COLOR CLR_BLUE
	   @ 014,030 SAY " - Dia/Mes/Ano para o ano especifico." SIZE 100,08 OF oDlgF PIXEL COLOR CLR_BLUE
	   @ 026,009 SAY "Data  :" SIZE 30,08 OF oDlgF PIXEL COLOR CLR_BLUE
  		@ 025,026 MSGET oData VAR cData PICTURE "99/99/9999" SIZE 20,08 OF oDlgF PIXEL COLOR CLR_HBLUE
	   @ 026,072 SAY ("Ex.: "+left(Transform(date(),"@D"),6)+" ou "+left(Transform(date(),"@D"),6)+strzero(year(date()),4)) SIZE 100,08 OF oDlgF PIXEL COLOR CLR_RED
	   @ 037,009 SAY "Desc.:"  SIZE 30,08 OF oDlgF PIXEL COLOR CLR_BLUE 
                @ 036,026 MSGET oDesc VAR cDesf  SIZE 110,08 OF oDlgF PIXEL COLOR CLR_HBLUE
	   @ 007,137 BUTTON oInclui  PROMPT OemToAnsi("<<<    INCLUIR    >>>")  OF oDlgF SIZE 55,10 PIXEL  ACTION (Processa( {|| FS_INCLUIR() , FS_MUDADATA() , oData:SetFocus() } ))
   	@ 017,137 BUTTON oAltera  PROMPT OemToAnsi("<<<   ALTERAR   >>>")    OF oDlgF SIZE 55,10 PIXEL  ACTION (Processa( {|| FS_ALTERAR(oLbx1:nAt,1) , FS_MUDADATA() , oLbx1:SetFocus() } ))
	   @ 027,137 BUTTON oExclui  PROMPT OemToAnsi("<<<    EXCLUIR   >>>")   OF oDlgF SIZE 55,10 PIXEL  ACTION (Processa( {|| FS_EXCLUIR(oLbx1:nAt,1) , FS_MUDADATA() , oLbx1:SetFocus() } ))
   	@ 037,137 BUTTON oSair  PROMPT OemToAnsi("<<<    S  A  I  R    >>>") OF oDlgF SIZE 55,10 PIXEL  ACTION (oDlgF:End())
	   @ 053,003 LISTBOX oLbx1 FIELDS HEADER OemToAnsi(" Data"),OemToAnsi(" Descricao") COLSIZES 40,90 SIZE 192,133 OF oDlgF PIXEL ON CHANGE( FS_MUDADATA() )
	   oLbx1:SetArray(aFeriados)
   	oLbx1:bLine := { || {aFeriados[oLbx1:nAt,1],aFeriados[oLbx1:nAt,2]}}
   	@ 001,003 TO 051,195 LABEL "" OF oDlgF PIXEL 
   ACTIVATE MSDIALOG oDlgF CENTER 
Return

Static Function FS_MUDADATA()      
	cData:=aFeriados[oLbx1:nAt,1]
        cDesf:=aFeriados[oLbx1:nAt,2]
	oData:Refresh()
	oDesc:Refresh()
Return()

Static Function FS_INCLUIR()
Local nj := 0 
If cData # "  /  /    " .and. substr(cData,1,2) > "00" .and. substr(cData,1,2) < "32" .and. substr(cData,4,2) > "00" .and. substr(cData,4,2) < "13" .and. ( substr(cData,7,4) == "    " .or. val(substr(cData,7,4)) > 1940 )
	If substr(cData,7,1) == " "
	   cData := left(left(cData,5)+space(12),12)
	EndIf
	If aFeriados[1,1] == " "
		aFeriados := {}
	EndIf
	ni := 0
	nj := 0
	DbSelectArea("SX5")
	DbSetOrder(1)
	DbSeek(xFilial("SX5")+"63")
	While !Eof() .and. SX5->X5_TABELA == "63"
	   nj++
	   If nj # Val(SX5->X5_CHAVE)
	   	ni := Val(SX5->X5_CHAVE)
	   	Exit
	   EndIf
		DbSelectArea("SX5")
		DbSkip() 
	EndDo
	If nj == ni 
		ni++
	Else
		ni := nj 
	EndIf
   DbSelectArea("SX5")
   RecLock("SX5",.t.)
      SX5->X5_FILIAL := "  "
      SX5->X5_TABELA := "63"
      SX5->X5_CHAVE  := strzero(ni,3)
      SX5->X5_DESCRI := left(cData+space(12),12)+left(cDesf+space(42),42)
      SX5->X5_DESCSPA:= left(cData+space(12),12)+left(cDesf+space(42),42)
      SX5->X5_DESCENG:= left(cData+space(12),12)+left(cDesf+space(42),42)
   MsUnLock()
	aFeriados := {}
	DbSelectArea("SX5")
	DbSetOrder(1)
	DbSeek(xFilial("SX5")+"63")
	While !Eof() .and. SX5->X5_TABELA == "63" 
		If left(SX5->X5_DESCRI,1) # "*"
			Aadd(aFeriados,{ left(SX5->X5_DESCRI+space(10),10) , substr(SX5->X5_DESCRI+space(42),13,42) , substr(SX5->X5_DESCRI,4,2)+substr(SX5->X5_DESCRI,1,2)+substr(SX5->X5_DESCRI,7,4) , RecNo("SX5") })
		EndIf
		DbSelectArea("SX5")
		DbSkip() 
	EndDo
	aSort(aFeriados,1,,{|x,y| x[3] < y[3] })
	oLbx1:SetArray(aFeriados)
	oLbx1:bLine := { || {aFeriados[oLbx1:nAt,1],aFeriados[oLbx1:nAt,2]}}
	oLbx1:Refresh() 
Else
	MsgAlert("Data Invalida...","Atencao") 
EndIf
Return()
      
Static Function FS_ALTERAR(ni)
If cData # "  /  /    " .and. substr(cData,1,2) > "00" .and. substr(cData,1,2) < "32" .and. substr(cData,4,2) > "00" .and. substr(cData,4,2) < "13" .and. ( substr(cData,7,4) == "    " .or. val(substr(cData,7,4)) > 1940 )
	If substr(cData,7,1) == " "
	   cData := left(left(cData,5)+space(12),12)
	EndIf
  	aFeriados[ni,1] := cData
        aFeriados[ni,2] := cDesf
  	aFeriados[ni,3] := substr(cData,4,2)+substr(cData,1,2)+substr(cData,7,4)
   DbSelectArea("SX5")
   DbGoto(aFeriados[ni,4])
   RecLock("SX5",.f.)
      SX5->X5_DESCRI := left(cData+space(12),12)+left(cDesf+space(42),42)
      SX5->X5_DESCSPA:= left(cData+space(12),12)+left(cDesf+space(42),42)
      SX5->X5_DESCENG:= left(cData+space(12),12)+left(cDesf+space(42),42)
   MsUnLock()
   aSort(aFeriados,1,,{|x,y| x[3] < y[3] })
   oLbx1:SetArray(aFeriados)
  	oLbx1:bLine := { || {aFeriados[oLbx1:nAt,1],aFeriados[oLbx1:nAt,2]}}
   oLbx1:Refresh()
Else
	MsgAlert("Data Invalida...","Atencao") 
EndIf

Static Function FS_EXCLUIR(ni)
Local aAux := {}
Local nj   := 0
If aFeriados[1,1] # " " 
	If MsgYesNo("Deseja EXCLUIR o Feriado: "+aFeriados[ni,1]+" - "+aFeriados[ni,2],"Atencao")
      For nj := 1 to len(aFeriados)
      	If ni # nj
				Aadd(aAux,{ aFeriados[nj,1] , aFeriados[nj,2] , aFeriados[nj,3] , aFeriados[nj,4] } )
			Else
			   DbSelectArea("SX5")
   			DbGoto(aFeriados[ni,4])
	   		RecLock("SX5",.f.,.t.)
   	   		DbDelete()
		   	MsUnLock()
			EndIf
      Next
      aFeriados := aClone(aAux)
		If Len(aFeriados) == 0
		   aFeriados := {{" "," "," ",0}}
		EndIf
		aSort(aFeriados,1,,{|x,y| x[3] < y[3] })
   	oLbx1:SetArray(aFeriados)
	  	oLbx1:bLine := { || {aFeriados[oLbx1:nAt,1],aFeriados[oLbx1:nAt,2]}}
   	oLbx1:Refresh()
	EndIf
EndIf
Return()
