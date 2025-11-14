#include "protheus.ch"

#define SpcConst "&nbsp;"

#DEFINE INICABEC    Chr(27)+Chr(01)+Chr(01)
#DEFINE FIMCABEC    Chr(27)+Chr(01)+Chr(02)
#DEFINE INIFIELD    Chr(27)+Chr(02)+Chr(01)
#DEFINE FIMFIELD    Chr(27)+Chr(02)+Chr(02)
#DEFINE INIRODA     Chr(27)+Chr(03)+Chr(01)
#DEFINE FIMRODA     Chr(27)+Chr(03)+Chr(02)
#DEFINE INIPARAM    Chr(27)+Chr(04)+Chr(01)
#DEFINE FIMPARAM    Chr(27)+Chr(04)+Chr(02)
#DEFINE INITHINLINE Chr(27)+Chr(05)+Chr(01)
#DEFINE FIMTHINLINE Chr(27)+Chr(05)+Chr(02)
#DEFINE INIFATLINE  Chr(27)+Chr(06)+Chr(01)
#DEFINE FIMFATLINE  Chr(27)+Chr(06)+Chr(02)
#DEFINE INICENTER   Chr(27)+Chr(07)+Chr(01)
#DEFINE FIMCENTER   Chr(27)+Chr(07)+Chr(02)
#DEFINE INIRIGHT    Chr(27)+Chr(09)+Chr(01)
#DEFINE FIMRIGHT    Chr(27)+Chr(09)+Chr(02)
#DEFINE INILEFT     Chr(27)+Chr(11)+Chr(01)
#DEFINE FIMLEFT     Chr(27)+Chr(11)+Chr(02)
#DEFINE INILOGO     Chr(27)+Chr(14)+Chr(01)
#DEFINE FIMLOGO     Chr(27)+Chr(14)+Chr(02)
#DEFINE INIBORDER   Chr(27)+Chr(16)+Chr(01)
#DEFINE FIMBORDER   Chr(27)+Chr(16)+Chr(02)
#DEFINE INILOGOESP  Chr(27)+Chr(17)+Chr(01)
#DEFINE FIMLOGOESP  Chr(27)+Chr(17)+Chr(02)

Function HTMLSpace(nCount)
Return(Replicate(SpcConst,nCount))

Function HTMLAllTrim(cString)
Return(If(Empty(AllTrim(cString)),SpcConst,AllTrim(cString)))

Function HTMLLTrim(cString)
Return(If(Empty(LTrim(cString)),SpcConst,LTrim(cString)))

Function HTMLRTrim(cString)
Return(If(Empty(RTrim(cString)),SpcConst,RTrim(cString)))

Function HTMLProcID(nProcID)
Local cRet 
Default nProcID := 0
cret := '<meta HTTP-EQUIV="Set-cookie" Content="ap5ProcId='+AllTrim(Str(nProcId,18,0))+'">'
cret += Chr(13)+chr(10)
cRet += '<meta HTTP-EQUIV="Expires" Content="-1">'
Return cRet

Function HTMLKillProc(nProcID)
Local cRet := HTMLProcID(nProcID)
cRet += "__killcurrentproccess__"
return cRet

Function HTMLGetValue(aParms,cParm)
Local cRet := ""
Local nPos

DEFAULT cParm := ""

If !Empty(aParms)
	cParm := Upper(AllTrim(cParm))
	nPos := Ascan(aParms,{|x| Upper(AllTrim(x[1])) == cParm})
	If nPos > 0
		cRet := aParms[nPos][2]
	EndIf
EndIf
Return cRet

Function APWTStart()
Local i
Local cInifile := GetADV97()
Local cNames
Local nAt
Local cJobName
Local cJobInfo
Local cJobEmp
Local cJobFil
Local nJobs

cNames := GetPvProfString("WorkThreads","WorkName","",cInIfile)

While !Empty(cNames)
	nAt := At(",",cNames)
	If nAt > 0
		cJobName := Subs(cNames,1,nAt-1)
		cNames := Subs(cNames,nAt+1)
	Else
		cJobName := cNames
		cNames := ""
	EndIf

	cJobName := AllTrim(cJobName)
	If FindFunction(cJobName)
		cJobInfo := AllTrim(GetPvProfString("WorkThreads",cJobName,"",cInIfile))

		//empresa
		nAt := At(",",cJobInfo)
		cJobEmp := Subs(cJobInfo,1,nAt-1)
		cJobInfo := Subs(cJobInfo,nAt+1)

		nAt := At(",",cJobInfo)
		cJobFil := Subs(cJobInfo,1,nAt-1)
		cJobInfo := Subs(cJobInfo,nAt+1)

		nJobs := Val(cJobInfo)

		If nJobs > 0
			For i := 1 To nJobs
				StartJob(cJobName,GetEnvServer(),.F.,cJobEmp,cJobFil)
			Next
		EndIf
	EndIf
End
Return

Function HTMLCabec(cPage,nSize,cLGRL,cLGSIGA,lLogo)
Local i
Local nAt1
Local nAt2
Local nINICABEC
Local nFIMCABEC
Local nINIPARAM
Local nFIMPARAM
Local nINIRODA
Local nFIMRODA
Local cPart := ""
Local cCopy := ""
Local cCabec := ""
Local cField := ""
Local cRoda := ""
Local cWidth
Local cFont

DEFAULT nSize := 132
DEFAULT lLogo := .T.

If lLogo
	If Empty(cLGRL)
		cLGRL := HTMLLGRL()
		If !Empty(cLGRL)
			cLGRL := "/"+cLGRL
		EndIf
	EndIf
	
	If Empty(cLGSIGA)
		cLGSIGA := HTMLLGSIGA()
		If !Empty(cLGSIGA)
			cLGSIGA := "/"+cLGSIGA
		EndIf
	EndIf
EndIf

nINICABEC := At(INICABEC,cPage)
nFIMCABEC := At(FIMCABEC,cPage)

If nSize > 0 .and. nINICABEC > 0 .and. nFIMCABEC > 0
	If nSize == 80 .or. nSize == 132
		cWidth := "660"
		cFont := "8px"
	ElseIf nSize == 220
		cWidth := "900"
		cFont := "9px"
	EndIf

	nSize := nSize+1
	cCopy := Subs(cPage,nINICABEC+3,nFIMCABEC-nINICABEC)
	cCopy := StrTran(cCopy,CRLF,"")
	
	cCabec += '<table border="0" cellspacing="0" cellpadding="0" bgcolor="#FFFFFF" width="'+cWidth+'">'+CRLF
	cCabec += '  <tr>'+CRLF
	cCabec += '    <td>'+CRLF
	cCabec += '      <table border="0" cellspacing="0" cellpadding="0" width="100%" bgcolor="#FFFFFF" style="FONT-SIZE: 9px; FONT-FAMILY: Arial">'+CRLF

	//primeira linha
	cCabec += '        <tr>'+CRLF
	cCabec += '          <td id="colArial" colspan="3"><hr color="#000000" noshade size="2"></td>'+CRLF
	cCabec += '        </tr>'+CRLF
	
	//segunda linha - logotipo e folha
	nAt1 := At(INIFIELD,cCopy)
	nAt2 := At(FIMFIELD,cCopy)
	If !Empty(cLGRL)
		cField := '<img border="0" src="'+cLGRL+'">'+CRLF
	Else
		cField := AllTrim(Subs(cCopy,nAt1+3,nAt2-nAt1-3))
	EndIf
	
	nAt1 := At(INILOGOESP,cField)
	If nAt1 > 0
		cField := Subs(cField,1,nAt1-1)
	EndIf

	cCabec += '        <tr>'+CRLF
	cCabec += '          <td id="colArial">'+cField+'</td>'+CRLF
	cCabec += '          <td id="colArial"></td>'+CRLF
	
	cCopy := Subs(cCopy,nAt2+3)
	nAt1 := At(INIFIELD,cCopy)
	nAt2 := At(FIMFIELD,cCopy)
	cField := AllTrim(Subs(cCopy,nAt1+3,nAt2-nAt1-3))

	cCabec += '          <td id="colArial" align="right">'+StrTran(cField," ",SpcConst)+'</td>'+CRLF
	cCabec += '        </tr>'+CRLF

	//terceira linha - nome, descricao e data de referencia
	cCopy := Subs(cCopy,nAt2+3)

	nAt1 := At(INIFIELD,cCopy)
	nAt2 := At(FIMFIELD,cCopy)
	cField := AllTrim(Subs(cCopy,nAt1+3,nAt2-nAt1-3))

	cCabec += '      <tr>'+CRLF
	cCabec += '        <td id="colArial">'+cField+'</td>'+CRLF

	cCopy := Subs(cCopy,nAt2+3)
	nAt1 := At(INIFIELD,cCopy)
	nAt2 := At(FIMFIELD,cCopy)
	cField := Subs(cCopy,nAt1+3,nAt2-nAt1-3)
	cField := StrTran(cField," ",SpcConst)

	cCabec += '          <td id="colArial" align="center">'+cField+'</td>'+CRLF

	cCopy := Subs(cCopy,nAt2+3)
	nAt1 := At(INIFIELD,cCopy)
	nAt2 := At(FIMFIELD,cCopy)
	cField := Subs(cCopy,nAt1+3,nAt2-nAt1-3)

	cCabec += '          <td id="colArial" align="right">'+cField+'</td>'+CRLF
	cCabec += '        </tr>'+CRLF

	//quarta linha - hora e emissao
	cCopy := Subs(cCopy,nAt2+3)

	nAt1 := At(INIFIELD,cCopy)
	nAt2 := At(FIMFIELD,cCopy)
	cField := AllTrim(Subs(cCopy,nAt1+3,nAt2-nAt1-3))

	cCabec += '        <tr>'+CRLF
	cCabec += '          <td id="colArial">'+cField+'</td>'+CRLF
	cCabec += '          <td id="colArial"></td>'+CRLF

	cCopy := Subs(cCopy,nAt2+3)
	nAt1 := At(INIFIELD,cCopy)
	nAt2 := At(FIMFIELD,cCopy)
	cField := AllTrim(Subs(cCopy,nAt1+3,nAt2-nAt1-3))

	cCabec += '          <td id="colArial" align="right">'+cField+'</td>'+CRLF
	cCabec += '        </tr>'+CRLF

	//quinta linha
	cCopy := Subs(cCopy,nAt2+3)
	cCabec += '        <tr>'+CRLF
	cCabec += '          <td id="colArial" colspan="3"><hr color="#000000" noshade size="2"></td>'+CRLF
	cCabec += '        </tr>'+CRLF

	//sexta e setima linha - cabec1 e cabec2
	cCopy := Subs(cCopy,At(FIMFATLINE,cCopy)+3)
	
	While INIFIELD $ cCOPY
		nAt1 := At(INIFIELD,cCopy)
		nAt2 := At(FIMFIELD,cCopy)
		cField := Subs(cCopy,nAt1+3,nAt2-nAt1-3)
		cField := StrTran(cField," ",SpcConst)
		cCopy := Subs(cCopy,nAt2+3)
				
		cCabec += '        <tr style="FONT-SIZE: '+cFont+'; FONT-FAMILY: Courier New">'+CRLF
		cCabec += '          <td id="colCourier" colspan="3" nowrap>'+cField+'</td>'+CRLF
		cCabec += '        </tr>'+CRLF
	End

	//oitava linha
	cCabec += '        <tr>'+CRLF
	cCabec += '          <td id="colArial" colspan="3"><hr color="#000000" noshade size="1"></td>'+CRLF
	cCabec += '        </tr>'+CRLF
	cCabec += '      </table>'+CRLF
	cCabec += '    </td>'+CRLF
	cCabec += '  </tr>'+CRLF

	//pergunte
	nINIPARAM := At(INIPARAM,cPage)
	nFIMPARAM := At(FIMPARAM,cPage)
	If nINIPARAM > 0 .and. nFIMPARAM > 0
		cCopy := Subs(cPage,nINIPARAM+3,nFIMPARAM-nINIPARAM)

		cCabec += '  <tr>'+CRLF
		cCabec += '    <td>'+CRLF
		cCabec += '      <table border="0" cellspacing="0" cellpadding="0" width="100%" bgcolor="#FFFFFF" style="FONT-SIZE: 9px; FONT-FAMILY: Arial">'+CRLF
		cCabec += '        <tr>'+CRLF
		cCabec += '          <td id="colArial" colspan="2"><br></td>'+CRLF
		cCabec += '        </tr>'+CRLF

		For i := 1 To MlCount(cCopy)
			cPart := MemoLine(cCopy,nSize,i)
			If INIFIELD $ cPart
				nAt1 := At(INIFIELD,cPart)
				nAt2 := At(FIMFIELD,cPart)
				cField := AllTrim(Subs(cPart,nAt1+3,nAt2-nAt1-3))
				cField := StrTran(cField," ",SpcConst)

				cCabec += '        <tr>'+CRLF
				cCabec += '          <td id="colArial" width="40%">'+cField+'</td>'+CRLF

				cPart := Subs(cPart,nAt2+3)
				nAt1 := At(INIFIELD,cPart)
				nAt2 := At(FIMFIELD,cPart)
				cField := AllTrim(Subs(cPart,nAt1+3,nAt2-nAt1-3))
				cField := StrTran(cField," ",SpcConst)

				cCabec += '          <td id="colArial">'+cField+'</td>'+CRLF
				cCabec += '        </tr>'+CRLF
			EndIf
		Next

		cCabec += '        <tr>'+CRLF
		cCabec += '          <td id="colArial" colspan="2"><br></td>'+CRLF
		cCabec += '        </tr>'+CRLF
		cCabec += '        <tr>'+CRLF
		cCabec += '          <td id="colArial" colspan="2"><hr color="#000000" noshade size="2"></td>'+CRLF
		cCabec += '        </tr>'+CRLF
		cCabec += '      </table>'+CRLF
        cCabec += '    </td>'+CRLF
        cCabec += '  </tr>'+CRLF

		cCopy := Subs(cCopy,nFIMPARAM+3)
	Else

		//rodape
		nINIRODA := At(INIRODA,cPage)
		nFIMRODA := At(FIMRODA,cPage)

		If nINIRODA > 0 .and. nFIMRODA > 0
			cCopy := Subs(cPage,nINIRODA+3,nFIMRODA-nINIRODA)
			cCopy := StrTran(cCopy,CRLF,"")
			
			cRoda += '  <tr>'+CRLF
			cRoda += '    <td>'+CRLF
			cRoda += '      <table border="0" cellspacing="0" cellpadding="0" width="100%" bgcolor="#FFFFFF" style="FONT-SIZE: 9px; FONT-FAMILY: Arial">'+CRLF
			cRoda += '        <tr>'+CRLF
			cRoda += '          <td id="colArial" colspan="3"><hr color="#000000" noshade size="2"></td>'+CRLF
			cRoda += '        </tr>'+CRLF

			nAt1 := At(INIFIELD,cCopy)
			nAt2 := At(FIMFIELD,cCopy)
			If !Empty(cLGSIGA)
				cField := '<img border="0" src="/'+cLGSIGA+'">'+CRLF
			Else
				cField := AllTrim(Subs(cCopy,nAt1+3,nAt2-nAt1-3))
				cField := StrTran(cField," ",SpcConst)
			EndIf

			cRoda += '        <tr>'+CRLF
			cRoda += '          <td id="colArial">'+cField+'</td>'+CRLF

			cCopy := Subs(cCopy,nAt2+3)
			nAt1 := At(INIFIELD,cCopy)
			nAt2 := At(FIMFIELD,cCopy)
			cField := Subs(cCopy,nAt1+3,nAt2-nAt1-3)
			cField := StrTran(cField," ",SpcConst)

			cRoda += '          <td id="colArial">'+cField+'</td>'+CRLF

			cCopy := Subs(cCopy,nAt2+3)
			nAt1 := At(INIFIELD,cCopy)
			nAt2 := At(FIMFIELD,cCopy)
			cField := AllTrim(Subs(cCopy,nAt1+3,nAt2-nAt1-3))
			cField := StrTran(cField," ",SpcConst)

			cRoda += '          <td id="colArial" align="right">'+cField+'</td>'+CRLF
			cRoda += '        </tr>'+CRLF

			cRoda += '        <tr>'+CRLF
			cRoda += '          <td id="colArial" colspan="3"><hr color="#000000" noshade size="2"></td>'+CRLF
			cRoda += '        </tr>'+CRLF
			cRoda += '      </table>'+CRLF
	        cRoda += '    </td>'+CRLF
	        cRoda += '  </tr>'+CRLF

        	cCopy := Subs(cPage,1,nINIRODA-1)
		Else
			cCopy := cPage
		EndIf

		cCopy := Subs(cCopy,nFIMCABEC+3)
		cCopy := HtmlFormat(cCopy,cLGRL)

		cCabec += '  <tr style="FONT-SIZE: '+cFont+'; FONT-FAMILY: Courier New">'+CRLF
		cCabec += '    <td id="colCourier" nowrap>'+CRLF
		cCabec += cCopy+CRLF
		cCabec += '    </td>'+CRLF
		cCabec += '  </tr>'+CRLF
		cCabec += cRoda
	EndIf

	cCabec += '</table>'
Else
	If nSize <= 80 .or. nSize == 132
		cWidth := "660"
		cFont := "8px"
	ElseIf nSize == 220
		cWidth := "900"
		cFont := "9px"
	EndIf

	cCopy := cPage
	cCopy := HtmlFormat(cCopy,cLGRL)
	cCopy := StrTran(cCopy,Chr(8),"")
	cCopy := StrTran(cCopy,Chr(3),"")
	cCopy := StrTran(cCopy,INICABEC,"")
	cCopy := StrTran(cCopy,FIMCABEC,"")
	cCopy := StrTran(cCopy,INIFIELD,"")
	cCopy := StrTran(cCopy,FIMFIELD,"")
	cCopy := StrTran(cCopy,INIRODA,"")
	cCopy := StrTran(cCopy,FIMRODA,"")
	cCopy := StrTran(cCopy,INIPARAM,"")
	cCopy := StrTran(cCopy,FIMPARAM,"")

	cCabec += '<table border="0" cellspacing="0" cellpadding="0" bgcolor="#FFFFFF" width="'+cWidth+'" style="FONT-SIZE: '+cFont+'; FONT-FAMILY: Courier New">'+CRLF
	cCabec += '<tr><td id="colCourier" nowrap>'+CRLF
	cCabec += cCopy
	cCabec += '</td></tr></table>'
EndIf

Return cCabec

Static Function HtmlFormat(cPage,cLGRL)
Local cHtml := cPage
Local cPart
Local nAt1
Local nAt2
Local nDiff

cHtml := StrTran(cHtml," ",SpcConst)

//__PrtThinLine
nAt1 := At(INITHINLINE,cHtml)
While nAt1 > 0
	nAt2 := At(FIMTHINLINE,cHtml,nAt1+3)
	
	If Subs(cHtml,nAt1-2,2) == CRLF
		nAt1 -= 2
	EndIf

	If Subs(cHtml,nAt2+3,2) == CRLF
		nDiff := 5
	Else
		nDiff := 3
	EndIf
	
	cHtml := Subs(cHtml,1,nAt1-1) + '<hr color="#000000" noshade size="1">' + Subs(cHtml,nAt2+nDiff)
	nAt1 := At(INITHINLINE,cHtml)
End

//__PrtFatLine
nAt1 := At(INIFATLINE,cHtml)
While nAt1 > 0
	nAt2 := At(FIMFATLINE,cHtml,nAt1+3)

	If Subs(cHtml,nAt1-2,2) == CRLF
		nAt1 -= 2
	EndIf

	If Subs(cHtml,nAt2+3,2) == CRLF
		nDiff := 5
	Else
		nDiff := 3
	EndIf

	cHtml := Subs(cHtml,1,nAt1-1) + '<hr color="#000000" noshade size="2">' + Subs(cHtml,nAt2+nDiff)
	nAt1 := At(INIFATLINE,cHtml)
End

//__PrtCenter
nAt1 := At(INICENTER,cHtml)
While nAt1 > 0
	nAt2 := At(FIMCENTER,cHtml,nAt1+3)

	cPart := Subs(cHtml,nAt1+3,nAt2-nAt1-3)
	cPart := AllTrim(StrTran(cPart,SpcConst," "))
	cPart := StrTran(cPart," ",SpcConst)

	If Subs(cHtml,nAt1-2,2) == CRLF
		nAt1 -= 2
	EndIf

	If Subs(cHtml,nAt2+3,2) == CRLF
		nDiff := 5
	Else
		nDiff := 3
	EndIf

	cHtml := Subs(cHtml,1,nAt1-1) + '<p align="center" style="MARGIN: 0px; FONT-SIZE: 9px; FONT-FAMILY: Arial">' + cPart + '</p>' + Subs(cHtml,nAt2+nDiff)
	nAt1 := At(INICENTER,cHtml)
End

//__PrtRight
nAt1 := At(INIRIGHT,cHtml)
While nAt1 > 0
	nAt2 := At(FIMRIGHT,cHtml,nAt1+3)

	cPart := Subs(cHtml,nAt1+3,nAt2-nAt1-3)
	cPart := AllTrim(StrTran(cPart,SpcConst," "))
	cPart := StrTran(cPart," ",SpcConst)

	If Subs(cHtml,nAt1-2,2) == CRLF
		nAt1 -= 2
	EndIf

	If Subs(cHtml,nAt2+3,2) == CRLF
		nDiff := 5
	Else
		nDiff := 3
	EndIf

	cHtml := Subs(cHtml,1,nAt1-1) + '<p align="right" style="MARGIN: 0px; FONT-SIZE: 9px; FONT-FAMILY: Arial">' + cPart + '</p>' + Subs(cHtml,nAt2+nDiff)
	nAt1 := At(INIRIGHT,cHtml)
End

//__PrtLeft
nAt1 := At(INILEFT,cHtml)
While nAt1 > 0
	nAt2 := At(FIMLEFT,cHtml,nAt1+3)

	cPart := Subs(cHtml,nAt1+3,nAt2-nAt1-3)
	cPart := AllTrim(StrTran(cPart,SpcConst," "))
	cPart := StrTran(cPart," ",SpcConst)

	If Subs(cHtml,nAt1-2,2) == CRLF
		nAt1 -= 2
	EndIf

	If Subs(cHtml,nAt2+3,2) == CRLF
		nDiff := 5
	Else
		nDiff := 3
	EndIf

	cHtml := Subs(cHtml,1,nAt1-1) + '<p align="left" style="MARGIN: 0px; FONT-SIZE: 9px; FONT-FAMILY: Arial">' + cPart + '</p>' + Subs(cHtml,nAt2+nDiff)
	nAt1 := At(INILEFT,cHtml)
End

//__PrtBorder
nAt1 := At(INIBORDER,cHtml)
While nAt1 > 0
	nAt2 := At(FIMBORDER,cHtml,nAt1+3)

	If Subs(cHtml,nAt1-2,2) == CRLF
		nAt1 -= 2
	EndIf

	If Subs(cHtml,nAt2+3,2) == CRLF
		nDiff := 5
	Else
		nDiff := 3
	EndIf

	cHtml := Subs(cHtml,1,nAt1-1) + '<br>' + Subs(cHtml,nAt2+nDiff)
	nAt1 := At(INIBORDER,cHtml)
End

//__PrtLogo
If Empty(cLGRL)
	cHtml := StrTran(cHtml,INILOGO,"")
	cHtml := StrTran(cHtml,FIMLOGO,"")
Else
	nAt1 := At(INILOGO,cHtml)
	While nAt1 > 0
		nAt2 := At(FIMLOGO,cHtml,nAt1+3)
		cHtml := Subs(cHtml,1,nAt1-1) + '<img border="0" src="'+cLGRL+'">' + Subs(cHtml,nAt2+3)
		nAt1 := At(INILOGO,cHtml)
	End
EndIf

cHtml := StrTran(cHtml,CRLF,"<br>")
cHtml := StrTran(cHtml,Chr(12),"")
Return cHtml

Function HTMLLGRL()
Local cFileLogo := ""
Local cPath := HTMLMainDir(.T.)
Local cEmpHtm

If cPath <> "-1"
	cEmpHtm := HTMLGetSession("EMPFIL")

	If Empty(cEmpHtm) .and. Select("SM0") > 0
		cEmptHtm := SM0->M0_CODIGO+SM0->M0_CODFIL
	EndIf

	If !Empty(cEmpHtm)
		cFileLogo := "LGRL"+cEmpHtm+".GIF" // Empresa+Filial
		If !File(cPath+cFileLogo)
			cFileLogo := "LGRL"+Subs(cEmpHtm,1,2)+".GIF" // Empresa
			If !File(cPath+cFileLogo)
				cFileLogo := ""
			EndIf
		EndIf
	EndIf
EndIf
Return cFileLogo