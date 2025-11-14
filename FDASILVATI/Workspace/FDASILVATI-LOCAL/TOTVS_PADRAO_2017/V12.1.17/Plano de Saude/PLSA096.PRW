#include "PROTHEUS.CH"
#include "TOPCONN.CH"       	
#include "PLSMGER.CH"
#include "PLSMCCR.CH"
#INCLUDE "rwmake.ch"
#INCLUDE "PLSA096.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSA096 	 º Autor ³ Otacilio A. Junior º Data ³  15/11/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Consulta procedimento por DentexUsuário                     º±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico PLS 		                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PLSA096(cOpeUsr,cCodEmp,cMatric,cTipReg,cDigito)
Local cQuery    := " "
Local aArray    := {}   
Local nQtdDen   := 0   
Local aOldArea  := GetArea()
Local nOrdBD6   := BD6->(IndexOrd())
Local nRecBD6   := BD6->(Recno())
Local nOrdBYT   := BYT->(IndexOrd())
Local nRecBYT   := BYT->(Recno())
Default cOpeUsr := ''
Default cCodEmp := ''
Default cMatric := ''
Default cTipReg := ''
Default cDigito := ''

If Empty(cOpeUsr) .Or. Empty(cCodEmp)  .Or. Empty(cMatric) .Or. Empty(cTipReg) .Or. Empty(cDigito) 
   MsgAlert(STR0001,STR0022) //"Informe uma Matricula Válida !!!!"###"INFO"
Else
	cQuery := "SELECT * FROM "+RetSqlName("BYT")+", "+RetSqlName("BD6")+" "
	cQuery += "WHERE BD6_FILIAL = '"+xFilial("BD6")+"'"
	cQuery += "  AND BD6_OPEUSR = '"+cOpeUsr+"'"
	cQuery += "  AND BD6_CODEMP = '"+cCodEmp+"'"
	cQuery += "  AND BD6_MATRIC = '"+cMatric+"'"
	cQuery += "  AND BD6_TIPREG = '"+cTipreg+"'"
	cQuery += "  AND BD6_DIGITO = '"+cDigito+"'"
    cQuery += "  AND ( BD6_FASE = '3' OR BD6_FASE = '4')"
    cQuery += "  AND ( ( BD6_SITUAC = '1' ) OR ( BD6_SITUAC = '3' AND BD6_LIBERA = '1') )"
	cQuery += "  AND BYT_FILIAL = BD6_FILIAL"
	cQuery += "  AND BYT_CODOPE = BD6_CODOPE"
	cQuery += "  AND BYT_CODLDP = BD6_CODLDP"
	cQuery += "  AND BYT_CODPEG = BD6_CODPEG"
	cQuery += "  AND BYT_NUMERO = BD6_NUMERO"
	cQuery += "  AND BYT_SEQUEN = BD6_SEQUEN"
	cQuery += "  AND "+RetSqlName("BYT")+".D_E_L_E_T_ = ' '"
	cQuery += "  AND "+RetSqlName("BD6")+".D_E_L_E_T_ = ' '"
	
	cQuery	:= ChangeQuery(cQuery)
	DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'PLS', .F., .T.)
	
	While PLS->(!EOF())
		If BE2->(FieldPos("BD6_QTDDEN")) > 0 
		   If PLS->BD6_QTDDEN >0  
			  nQtdDen:= PLS->BD6_QTDPRO/PLS->BD6_QTDDEN
		   Else 
			nQtdDen:= PLS->BD6_QTDPRO		   
		   EndIf
		Else
			nQtdDen:= PLS->BD6_QTDPRO
		EndIf
		AADD( aArray,{	PLS->BYT_SEGMEN,PLS->BYT_FACES	,PLS->BYT_CODIGO,PLS->BD6_CODPAD,PLS->BD6_CODPRO,;
							PLS->BD6_DATPRO,PLS->BD6_DESPRO	,nQtdDen,PLS->BD6_CODOPE,PLS->BD6_CODLDP,;
							PLS->BD6_CODPEG,PLS->BD6_NUMERO	,PLS->BYT_DESCRI})
		PLS->(DbSkip())
	End
	If PLS->(BOF()) .AND. PLS->(EOF())
		MsgBox(STR0002,STR0007)  //"Não há procedimentos Odontológicos para este Usuário."###"Atenção"
	Else
		ShowFace(aArray)
	EndIf
	
	PLS->(DbCloseArea())
EndIf	                       

BD6->(DbSetOrder(nOrdBD6))
BD6->(DbGoTo(nRecBD6))
BYT->(DbSetOrder(nOrdBYT))
BYT->(DbGoTo(nRecBYT))
RestArea(aOldArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ShowFace	³ Autor ³ Otacilio A. Junior    ³ Data ³ 12.12.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ FACES                          							  		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ShowFace(aArray)
LOCAL nLeft     := 40
LOCAL nTop      := 74
LOCAL nI		:= 1
LOCAL nJ		:= 1
LOCAL i			:= 1
LOCAL cChave	:= ""
LOCAL cArqui	:= ""
LOCAL cFaces	:= ""
LOCAL aFaces	:= {}
LOCAL aAux		:= {}
LOCAL bOk		:= {|| oDlg2:End()}
LOCAL bCancel	:= {|| oDlg2:End()}

PRIVATE oDlg2 ,oBmp0 ,oBmp1 ,oBmp2 ,oBmp3 ,oBmp4 ,oBmp5 ,oBmp6 ,oBmp7 ,oBmp8 ,oBmp9 ,oBmp10,oBmp11,oBmp12,oBmp13,oBmp14
PRIVATE oBmp15,oBmp16,oBmp17,oBmp18,oBmp19,oBmp20,oBmp21,oBmp22,oBmp23,oBmp24,oBmp25,oBmp26,oBmp27,oBmp28,oBmp29,oBmp30
PRIVATE oBmp31,oBmp32,oBmp33,oBmp34,oBmp35,oBmp36,oBmp37,oBmp38,oBmp39,oBmp40,oBmp41,oBmp42,oBmp43,oBmp44,oBmp45,oBmp46
PRIVATE oBmp47,oBmp48,oBmp49,oBmp50,oBmp51,oBmp52,oBmp53,oBmp54,oBmp55,oBmp56,oBmp57,oBmp58,oBmp59,oBmp60,oBmp61,oBmp62
PRIVATE oBmp63,oBmp64,oBmp65,oBmp66,oBmp67,oBmp68,oBmp69,oBmp70,oBmp71,oBmp72,oBmp73,oBmp74,oBmp75,oBmp76,oBmp77,oBmp78
PRIVATE oBmp79,oBmp80,oBmp81,oBmp82,oBmp83,oBmp84,oBmp85,oBmp86,oBmp87,oBmp88,oBmp89,oBmp90,oBmp91,oBmp92,oBmp93,oBmp94
PRIVATE oBmp95,oBmp96,oBmp97,oBmp98,oBmp99,oBmp100,oBmp101,oBmp102,oBmp103,oBmp104,oBmp105,oBmp106,oBmp107,oBmp108,oBmp109
PRIVATE oBmp110,oBmp111,oBmp112,oBmp113,oBmp114,oBmp115,oBmp116,oBmp117,oBmp118,oBmp119,oBmp120,oBmp121,oBmp122,oBmp123,oBmp124
PRIVATE oBmp125,oBmp126,oBmp127,oBmp128,oBmp129,oBmp130,oBmp131,oBmp132,oBmp133,oBmp134,oBmp135,oBmp136,oBmp137,oBmp138,oBmp139
PRIVATE oBmp140,oBmp141,oBmp142,oBmp143,oBmp144,oBmp145,oBmp146,oBmp147,oBmp148,oBmp149,oBmp150,oBmp151,oBmp152,oBmp153,oBmp154
PRIVATE oBmp155,oBmp156,oBmp157,oBmp158,oBmp159,oBmp160,oBmp161,oBmp162,oBmp163,oBmp164,oBmp165,oBmp166,oBmp167,oBmp168,oBmp169
PRIVATE oBmp170,oBmp171,oBmp172,oBmp173,oBmp174,oBmp175,oBmp176,oBmp177,oBmp178,oBmp179,oBmp180,oBmp181,oBmp182,oBmp183,oBmp184
PRIVATE oBmp185,oBmp186,oBmp187,oBmp188,oBmp189,oBmp190,oBmp191,oBmp192,oBmp193,oBmp194,oBmp195,oBmp196,oBmp197,oBmp198,oBmp199
PRIVATE oBmp200,oBmp201,oBmp202,oBmp203,oBmp204,oBmp205,oBmp206,oBmp207,oBmp208,oBmp209,oBmp210,oBmp211,oBmp212,oBmp213,oBmp214
PRIVATE oBmp215,oBmp216,oBmp217,oBmp218,oBmp219,oBmp220,oBmp221,oBmp222,oBmp223,oBmp224,oBmp225,oBmp226,oBmp227,oBmp228,oBmp229
PRIVATE oBmp230,oBmp231,oBmp232,oBmp233,oBmp234,oBmp235,oBmp236,oBmp237,oBmp238,oBmp239,oBmp240,oBmp241,oBmp242,oBmp243,oBmp244
PRIVATE oBmp245,oBmp246,oBmp247,oBmp248,oBmp249,oBmp250,oBmp251,oBmp252,oBmp253,oBmp254,oBmp255,oBmp256,oBmp257,oBmp258,oBmp259
PRIVATE oBmp260,oBmp261,oBmp262,oBmp263,oBmp264,oBmp265,oBmp266,oBmp267,oBmp268,oBmp269,oBmp270,oBmp271,oBmp272,oBmp273,oBmp274
PRIVATE oBmp275,oBmp276,oBmp277,oBmp278
PRIVATE aButtons   := { {"RELATORIO",{|| PLSIMPDENT(aArray,BA1->BA1_NOMUSR) },STR0003,STR0004}  } //"Imprime Procedimentos Dentários"###"Imprimir"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Muda a face									                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aAux,{18,1,2,105,121,209})
aadd(aAux,{17,3,4,106,122,210})
aadd(aAux,{16,5,6,107,123,211})
aadd(aAux,{15,7,8,108,124,212})
aadd(aAux,{14,9,10,109,125,213})
aadd(aAux,{13,11,12,110,126,214})
aadd(aAux,{12,13,14,111,127,215})
aadd(aAux,{11,15,16,112,128,216}) 
aadd(aAux,{21,17,18,113,129,217})
aadd(aAux,{22,19,20,114,130,218})
aadd(aAux,{23,21,22,115,131,219})
aadd(aAux,{24,23,24,116,132,220})
aadd(aAux,{25,25,26,117,133,221})
aadd(aAux,{26,27,28,118,134,222})
aadd(aAux,{27,29,30,119,135,223})
aadd(aAux,{28,31,32,120,136,224})
aadd(aAux,{55,33,34,137,147,225})
aadd(aAux,{54,35,36,138,148,226})
aadd(aAux,{53,37,38,139,149,227})
aadd(aAux,{52,39,40,140,150,228})
aadd(aAux,{51,41,42,141,151,229})
aadd(aAux,{61,43,44,142,152,230})
aadd(aAux,{62,45,46,143,153,231})
aadd(aAux,{63,47,48,144,154,232})
aadd(aAux,{64,49,50,145,155,233})
aadd(aAux,{65,51,52,146,156,234})
aadd(aAux,{85,53,54,157,167,235})
aadd(aAux,{84,55,56,158,168,236})
aadd(aAux,{83,57,58,159,169,237})
aadd(aAux,{82,59,60,160,170,238})
aadd(aAux,{81,61,62,161,171,239})
aadd(aAux,{71,63,64,162,172,240})
aadd(aAux,{72,65,66,163,173,241})
aadd(aAux,{73,67,68,164,174,242})
aadd(aAux,{74,69,70,165,175,243})
aadd(aAux,{75,71,72,166,176,244})
aadd(aAux,{48,73,74,177,193,245})
aadd(aAux,{47,75,76,178,194,246})
aadd(aAux,{46,77,78,179,195,247})
aadd(aAux,{45,79,80,180,196,248})
aadd(aAux,{44,81,82,181,197,249})
aadd(aAux,{43,83,84,182,198,250})
aadd(aAux,{42,85,86,183,199,251})
aadd(aAux,{41,87,88,184,200,252})
aadd(aAux,{31,89,90,185,201,253})
aadd(aAux,{32,91,92,186,202,254})
aadd(aAux,{33,93,94,187,203,255})
aadd(aAux,{34,95,96,188,204,256})
aadd(aAux,{35,97,98,189,205,257})
aadd(aAux,{36,99,100,190,206,258})
aadd(aAux,{37,101,102,191,207,259})
aadd(aAux,{38,103,104,192,208,260})

oDlg2 := MSDIALOG():Create()
oDlg2:cName		:= "oDlg"
oDlg2:cCaption	:= STR0005//"Faces Dentárias"
oDlg2:nLeft		:= 0
oDlg2:nTop		:= 0
oDlg2:nWidth	:= 570
oDlg2:nHeight	:= 650
oDlg2:lShowHint	:= .F.
oDlg2:lCentered	:= .F.

oBmp0 := TBITMAP():Create(oDlg2)
oBmp0:cName				:= "oBmp0"
oBmp0:cCaption			:= "oBmp0"
oBmp0:nLeft				:= 1
oBmp0:nTop				:= 0
oBmp0:nWidth			:= 563
oBmp0:nHeight			:= 650
oBmp0:lShowHint			:= .F.
oBmp0:lReadOnly			:= .F.
oBmp0:Align 			:= 0
oBmp0:lVisibleControl	:= .T.
oBmp0:lStretch			:= .F.
oBmp0:lAutoSize			:= .F.
oBmp0:cBmpFile			:= "faces.bmp"
oBmp0:LTRANSPARENT		:= .T.
oBmp0:LACTIVE			:= .F.

For nI:= 1 to Len(aArray)
    nPos:= Ascan(aAux,{|x| Alltrim(Str(x[1])) == aArray[nI,3]})
    If nPos > 0
	    For nJ:= 1 to Len(alltrim(aArray[nI,2])) 
	        If mod(i,2) <> 0
				If aArray[nI,3] >= "11" .AND. aArray[nI,3] <= "85"
					
		 			If Str(Val(SubStr(aArray[nI,2],nJ,1)),1) $ "1/2"
		 				nLeft:= 40
		 				nTop := 74
			 			for i:= 1 to 104
							if     i == 33
								nLeft := 133
								nTop  += 63
							elseif i == 53
								nLeft := 133
								nTop  += 59
							elseif i == 73
								nLeft := 40
								nTop  += 63
							endif        
							If I == aAux[nPos,Val(SubStr(aArray[nI,2],nJ,1))+1]
				//				alltrim(Str(aAux[nPos,Val(SubStr(aArray[nI,2],nJ,1))+1]))
								cChave := "oBmp"+alltrim(str(i))
								cMacro := cChave+":= TBITMAP():Create(oDlg2)"
								&(cMacro)
								cMacro := cChave+":cName     := '" + "fac_la" + "'"
								&(cMacro)
								cMacro := cChave+":cCaption  := '" + alltrim(str(i)) + "'"
								&(cMacro)
								cMacro := cChave+":nTop      := "  + alltrim(str(nTop))
								&(cMacro)
								cMacro := cChave+":nWidth    := 6"
								&(cMacro)
								cMacro := cChave+":nHeight   := 26"
								&(cMacro)
								cMacro := cChave+":lVisibleControl := .T."      
								&(cMacro)
								cMacro := cChave+":nLeft     := "  + alltrim(str(nLeft))
								&(cMacro)
								cMacro := cChave+":cBmpFile  := '" + "fac_la.bmp" + "'"
								&(cMacro)
								cMacro := cChave+":BlClicked := {|| PLSCliPrc(aArray,"+Alltrim(Str(aAux[nPos,1]))+")}"
								&(cMacro)
							EndIf 
							if mod(i,2) == 0
								nLeft += 17
							else
								nLeft += 14
							endif
						next
					ElseIf Str(Val(SubStr(aArray[nI,2],nJ,1)),1) $ "3/4"
					
						nLeft := 39
						nTop  := 67
						
						for i:= 105 to 208
							if     i == 121
								nTop  += 32
								nLeft := 39
							elseif i == 137
								nTop  += 31
								nLeft := 132
							elseif i == 147
								nTop  += 32
								nLeft := 132
							elseif i == 157
								nTop  += 27
								nLeft := 132
							elseif i == 167
								nTop  += 32
								nLeft := 132
							elseif i == 177
								nTop  += 31
								nLeft := 39
							elseif i == 193
								nTop  += 32
								nLeft := 39
							endif
							If I == aAux[nPos,Val(SubStr(aArray[nI,2],nJ,1))+1]
							
								cChave := "oBmp"+alltrim(str(i))
								cMacro := cChave+ ":= TBITMAP():Create(oDlg2)"
								&(cMacro)
								cMacro := cChave+":cName     := '" + "fac_si" + "'"
								&(cMacro)
								cMacro := cChave+":cCaption  := '" + alltrim(str(i)) + "'"
								&(cMacro)
								cMacro := cChave+":nTop      := "  + alltrim(str(nTop))
								&(cMacro)
								cMacro := cChave+":nWidth    := 22"
								&(cMacro)
								cMacro := cChave+":nHeight   := 8"
								&(cMacro)
								cMacro := cChave+":lVisibleControl := .T."
								&(cMacro)
								cMacro := cChave+":nLeft     := "  + alltrim(str(nLeft))
								&(cMacro)
								cMacro := cChave+":cBmpFile  := '" + "fac_si.bmp" + "'"
								&(cMacro)
								cMacro := cChave+":BlClicked := {|| PLSCliPrc(aArray,"+Alltrim(Str(aAux[nPos,1]))+")}"
								&(cMacro)
							EndIf 
							nLeft += 31
							
						next
					Else
						nLeft := 45
						nTop  := 73
						for i:= 209 to 260
							
							if     i == 225
								nTop  += 63
								nLeft := 138
							elseif i == 235
								nTop  += 59
								nLeft := 138
							elseif i == 245
								nTop  += 63
								nLeft := 45
							endif
							
							If I == aAux[nPos,Val(SubStr(aArray[nI,2],nJ,1))+1] .and. Val(SubStr(aArray[nI,2],nJ,1)) == 5
								cChave := "oBmp"+alltrim(str(i))
								cMacro := cChave+ ":= TBITMAP():Create(oDlg2)"
								&(cMacro)
								cMacro := cChave+":cName     := '" + "fac_ce" + "'"
								&(cMacro)
								cMacro := cChave+":cCaption  := '" + alltrim(str(i)) + "'"
								&(cMacro)
								cMacro := cChave+":nTop      := "  + alltrim(str(nTop))
								&(cMacro)
								cMacro := cChave+":nWidth    := 10"
								&(cMacro)
								cMacro := cChave+":nHeight   := 28"
								&(cMacro)
								cMacro := cChave+":lVisibleControl := .T."
								&(cMacro)
								cMacro := cChave+":nLeft     := "  + alltrim(str(nLeft))
								&(cMacro)
								cMacro := cChave+":cBmpFile  := '" + "fac_ce.bmp" + "'"
								&(cMacro)
								cMacro := cChave+":BlClicked := {|| PLSCliPrc(aArray,"+Alltrim(Str(aAux[nPos,1]))+")}"
								&(cMacro)
							EndIf
							nLeft += 31
						next
					EndIf
					
				ElseIf aArray[nI,3] <= "10" 
					
					
					nLeft := 115
					nTop  := 366
					for i:= 261 to 270
						if      i == 263
							nTop += 40
							nLeft := 115
						elseif  i == 265
							nTop  := 366
							nLeft := 368
						elseif  i == 268
							nTop += 40
							nLeft := 368
						endif
						
						cChave := "oBmp"+alltrim(str(i))
						cMacro := cChave+ ":= TBITMAP():Create(oDlg2)"
						&(cMacro)
						cMacro := cChave+":cName     := '" + "sa" + "'"
						&(cMacro)
						cMacro := cChave+":cCaption  := '" + alltrim(str(i)) + "'"
						&(cMacro)
						cMacro := cChave+":nTop      := "  + alltrim(str(nTop))
						&(cMacro)
						cMacro := cChave+":nWidth    := 20"
						&(cMacro)
						cMacro := cChave+":nHeight   := 23"
						&(cMacro)
						cMacro := cChave+":lVisibleControl := .T."
						&(cMacro)
						cMacro := cChave+":cBmpFile  := '" + "sa.bmp" + "'"
						&(cMacro)
						cMacro := cChave+":nLeft     := "  + alltrim(str(nLeft))
						&(cMacro)
						cMacro := cChave+":BlClicked := {|| PLSCliPrc(aArray,"+Alltrim(Str(aAux[nPos,1]))+")}"
						&(cMacro)
						nLeft += 51
					next
				ElseIf aArray[nI,3] >= "86"
					
					nLeft := 31
					nTop  := 474
					for i:= 271 to 278
						
						cChave := "oBmp"+alltrim(str(i))
						cMacro := cChave+ ":= TBITMAP():Create(oDlg2)"
						&(cMacro)
						cMacro := cChave+":cName     := '" + "da" + "'"
						&(cMacro)
						cMacro := cChave+":cCaption  := '" + alltrim(str(i)) + "'"
						&(cMacro)
						cMacro := cChave+":nTop      := "  + alltrim(str(nTop))
						&(cMacro)
						cMacro := cChave+":nWidth    := 9"
						&(cMacro)
						cMacro := cChave+":nHeight   := 9"
						&(cMacro)
						cMacro := cChave+":lVisibleControl := .T."
						&(cMacro)
						cMacro := cChave+":cBmpFile  := '" + "da.bmp" + "'"
						&(cMacro)
						cMacro := cChave+":nLeft     := "  + alltrim(str(nLeft))
						&(cMacro)
						cMacro := cChave+":BlClicked := {|| PLSCliPrc(aArray,"+Alltrim(Str(aAux[nPos,1]))+")}"
						&(cMacro)
						nTop += 19
					next
				EndIf
	        EndIf
		Next
	Endif
Next


ACTIVATE MSDIALOG oDlg2 CENTERED ON INIT EnchoiceBar(oDlg2,bOk,bCancel,.F.,aButtons)


return   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PL361MRK   ºAutor  ³David de Oliveira   º Data ³  20.10.06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina markbrowse para selecionar Parametrizacoes          º±±
±±º          ³ a erem clonadas                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PLS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlsCliPrc(aArray,cDente)  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaração de Variaveis                                                  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
Local aDados	:= {}
Local nCnt,I
Local oDlgMar
Local oDados
Local bOk		:= {|| oDlgMar:End() }
Local bCancel	:= {|| oDlgMar:End() }
Local cDescri	:= ""

//PLS->BYT_SEGMEN,PLS->BYT_FACES	,PLS->BYT_CODIGO,PLS->BD6_CODPAD,PLS->BD6_CODPSA,;
//PLS->BD6_DATPRO,PLS->BD6_DESPRO	,PLS->BDE_QTDPRO,PLS->BD6_CODOPE,PLS->BD6_CODLDP,;
//PLS->BD6_CDOPEG,PLS->BD6_NUMERO	,PLS->BYT_DESCRI	               

For I:= 1 to Len(aArray)
    If aArray[I,3] == Alltrim(Str(cDente))
        cDescri:= aArray[I,13]
	    aadd(aDados,{	StoD(aArray[i,6]),aArray[i,4]+"-"+aArray[i,5],aArray[i,7],aArray[i,8],aArray[i,2],;
	    				aArray[i,9]+"-"+aArray[i,10]+"-"+aArray[i,11]+"-"+aArray[i,12]})
    EndIf
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona nas parametrizações da Negociação Posicionada                  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
DEFINE MSDIALOG oDlgMar TITLE STR0008+"["+Alltrim(Str(cDente))+"-"+cDescri+"]" FROM 018,005 TO 28, 100  //"Procedimento Utilizados no Dente "

oDados := TcBrowse():New( 013, 002, 372, 062,,,, oDlgMar,,,,,,,,,,,, .F.,, .T.,, .F., )

oDados:AddColumn(TcColumn():New(STR0009,nil,nil,nil,nil,nil,030,.F.,.F.,nil,nil,nil,.F.,nil)) //"Data"
oDados:ACOLUMNS[1]:BDATA     := {|| aDados[oDados:nAt,1] }
	
oDados:AddColumn(TcColumn():New(STR0010,nil,nil,nil,nil,nil,060,.F.,.F.,nil,nil,nil,.F.,nil)) //"Procedimento"
oDados:ACOLUMNS[2]:BDATA     := {|| aDados[oDados:nAt,2] }
	
oDados:AddColumn(TcColumn():New(STR0011,nil,nil,nil,nil,nil,060,.F.,.F.,nil,nil,nil,.F.,nil)) //"Descrição Proc."
oDados:ACOLUMNS[3]:BDATA     := {|| aDados[oDados:nAt,3] }
	
oDados:AddColumn(TcColumn():New(STR0012,nil,nil,nil,nil,nil,020,.F.,.F.,nil,nil,nil,.F.,nil)) //"Qtd. "
oDados:ACOLUMNS[4]:BDATA     := {|| aDados[oDados:nAt,4] }
	
oDados:AddColumn(TcColumn():New(STR0013,nil,nil,nil,nil,nil,030,.F.,.F.,nil,nil,nil,.F.,nil)) //"Faces"
oDados:ACOLUMNS[5]:BDATA     := {|| aDados[oDados:nAt,5] }
	
oDados:AddColumn(TcColumn():New(STR0014,nil,nil,nil,nil,nil,090,.F.,.F.,nil,nil,nil,.F.,nil)) //"Nro. Guia"
oDados:ACOLUMNS[6]:BDATA     := {|| aDados[oDados:nAt,6] }

oDados:SetArray(aDados)
oDados:Refresh()
	
ACTIVATE MSDIALOG oDlgMar ON INIT Eval({||EnChoiceBar(oDlgMar,{||Eval(bOk)},{||Eval(bCancel)},.F.)} )

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSIMPDENTº Autor ³ Otacilio A. Junior º Data ³  20/11/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Codigo gerado pelo AP6 IDE.                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PLSIMPDENT(aArray,cNomeUsr)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDesc1         := STR0015	//"Este programa tem como objetivo imprimir relatório "
Local cDesc2         := STR0016	//"de acordo com os parâmetros informados pelo usuário."
Local cDesc3         := ""
Local cPict          := ""
Local titulo       	:= ""
Local nLin         	:= 80
Local Cabec1       	:= STR0017	//"Dente - Descrição "
Local Cabec2       	:= STR0018	
							//"Data        Faces     Proc.     Desc. Proced.                                     Qtd.  Guia"
                     //01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
                     //0         1         2         3         4         5         6         7         8         9        10
                     //099/99/9999 9,9,9,9,9 99-999999 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX 9999 9999-9999-99999999-99999999
//PLS->BD6_DATPRO,PLS->BD6_DESPRO	,PLS->BDE_QTDPRO,PLS->BD6_CODOPE,PLS->BD6_CODLDP,;
//PLS->BD6_CODPEG,PLS->BD6_NUMERO	,PLS->BYT_DESCRI
Local imprime      	:= .T.
Local aOrd 			   := {}

Private lEnd         := .F.
Private lAbortPrint	:= .F.
Private limite       := 132
Private tamanho      := "M"
Private nomeprog     := STR0019 //"PLSIMPDENT" 
Private nTipo			:= 18
Private aReturn		:= { STR0020, 1, STR0021, 2, 2, 1, "", 1} //"Zebrado"###"Administração"
Private nLastKey		:= 0
Private cbtxt      	:= Space(10)
Private cbcont     	:= 00
Private CONTFL     	:= 01
Private m_pag      	:= 01
Private wnrel      	:= STR0019 //"PLSIMPDENT"
Private cString		:= ""



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel := SetPrint(cString,NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin,aArray,cNomeUsr) },Titulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  20/11/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin,aArray,cNomeUsr)

Local I
Local cDente:= ""


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetRegua(Len(aArray))

aArray:=ASort(aArray,,,{|x,y| x[3]+x[6] < y[3]+y[6]}) 

For I:= 1 to Len(aArray)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica o cancelamento pelo usuario...                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   If lAbortPrint
      @nLin,00 PSAY STR0006 //"*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Impressao do cabecalho do relatorio. . .                            ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := 9                                         
	  @nLin,00 PSAY cNomeUsr									// Nome do Usuário
      nLin++
   Endif
	If aArray[i,3] <> cDente
	   @nLin,00 PSAY aArray[i,3]+" - "+aArray[i,13]	// Dente - Descrição
	   cDente:= aArray[i,3]
	   nLin++
   EndIf
   @nLin,001 PSAY DtoC(StoD(aArray[i,6]))   			//Data da Execução do Procedimento
   @nLin,012 PSAY aArray[i,2]									//Faces
   @nLin,022 PSAY aArray[i,4]	+ "-"+ aArray[i,5]		//Cod.Tab. - Código do Procedimento
   @nLin,032 PSAY aArray[i,7]									//Descrição do Procedimento
   @nLin,083 PSAY Transform(aArray[i,8],"@E 9999")   //Quantidade Executada.
   @nLin,088 PSAY aArray[i,9]	+ "-"							//Operadora da Peg
   @nLin,093 PSAY aArray[i,10]	+ "-"						//Local de Digitação da Peg
   @nLin,098 PSAY aArray[i,11]	+ "-"						//Número da PEG
   @nLin,107 PSAY Alltrim(aArray[i,12])					//Número da Guia

   nLin++ // Avanca a linha de impressao

Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return
