#INCLUDE "PLSAGHI.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PLSMGER.CH"

#DEFINE __X3_NAOUSADO '€€€€€€€€€€€€€€€'
#DEFINE __X3_USADO '€€€€€€€€€€€€€€ '
#DEFINE __X3_RESERV '€€'
#DEFINE __X3_OBRIGAT 'ƒ€'
#DEFINE __X3_NAOOBRIGAT 'þÀ'



#DEFINE bImpGuia {|| PLSRGHI(1)} //CHAMADA GUIA HONORARIO INDIVIDUAL


STATIC oBrwPro
STATIC oBrwCri
STATIC oEncAut
STATIC oBrwB4B		:= nil
STATIC aCabDf 		:= {}
STATIC aDadDf 		:= {}
STATIC aTrbDf 		:= {}
STATIC aMatBD6
/* /
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PLSAGHI  ³ Autor ³ Luciano Aparecido      ³ Data ³ 11.06.08 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Cadastro Guia Honorário Individual		                  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSAGHI()
Local cAlias      := "B0D"
Private cCadastro := STR0001  //"Guia de Honorário Individual"
Private aRotina   := MenuDef()

//TISS 2.2 - Requisitos minimos é a existencia da tabela BRI e a existencia da função PLSRETLDP
If ! ( PLSALIASEX("BRI") .And. FindFunction("PLSRETLDP") )
   Final("Necessário atualizar pacote da TISS 2.2 para se utilizar esta funcionalidade.")
Endif

If !UpdGhi()
	Return .F.
EndIf


DbSelectArea(cAlias)
(cAlias)->(dbSetOrder(1))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama funcao de Browse...                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
B0D->(mBrowse(06,01,22,75,cAlias,,,20))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina Principal...                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSGHIMov  ³ Autor ³ Daher			    ³ Data ³ 11.03.10 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Programa de Inclusao de GHI 								  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSGHIMov(cAlias,nReg,nOpc)
Local nOpcA		 := 0
Local aButtons 	 := {}
Local bOK        := {|| nOpcA := 1,If( PLSGHIVLD(nOpc,aRetorno,oEncAut:aGets,oEncAut:aTela,oBrwPro:aCols,oBrwPro:aHeader,aRetAux),oDlg:End(),nOpcA:=2),If(nOpcA==1,oDlg:End(),.F.) }
Local bCancel    := {|| nOpcA := 0,oDlg:End()}
Local aPosObj    := {}
Local aObjects   := {}
Local aSize      := {}
Local aInfo      := {}
Local aColsB2D   := {}
Local aHeadB2D   := {}
Local aVtTbB2D   := {}
Local aColsB0E   := {}
Local aHeadB0E   := {}
Local aVtTbB0E   := {}
Local aCampos    := NIL
Local bFilter	 := {||}
LOCAL aRetorno   := {.F.,'','','','',.T.,"","",.F.,""}
LOCAL nPos1 	 := 0
LOCAL nPos2 	 := 0
LOCAL nFor 		 := 1
LOCAL aRetAux	 := {}
LOCAL cCampos	 := "B2D_SEQUEN,B2D_CODGLO,B2D_DESGLO,B2D_INFGLO"
Private oDlg
Private aTela [0] [0]
Private aGets [0]
Private aMatCBkp
Private aDadRda	:= {}
Private aDadUsr := {}

acabdf 		 := {}
adaddf 	     := {}
atrbdf 		 := {}

Store Header "B0E" to aHeadB0E for .T.

If nOpc == K_Incluir
   Store COLS Blank "B0E" TO aColsB0E FROM aHeadB0E
Else
	B0E->(dbSetOrder(2))
	If B0E->(MsSeek(xFilial("B0E")+B0D->(B0D_OPEMOV+B0D_ANOAUT+B0D_MESAUT+B0D_NUMAUT)))
	   Store COLS "B0E" TO aColsB0E FROM aHeadB0E VETTRAB aVtTbB0E While B0E->(B0E_FILIAL+B0E_OPEMOV+B0E_ANOAUT+B0E_MESAUT+B0E_NUMAUT) == xFilial("B0D")+B0D->(B0D_OPEMOV+B0D_ANOAUT+B0D_MESAUT+B0D_NUMAUT)
   	Else
      Store COLS Blank "B0E" TO aColsB0E FROM aHeadB0E
   	EndIf
EndIf

Store Header "B2D" to aHeadB2D for ( alltrim(SX3->X3_CAMPO) $ cCampos )

If nOpc == K_Incluir
   Store COLS Blank "B2D" TO aColsB2D FROM aHeadB2D
Else
	B2D->(dbSetOrder(1))
	If B2D->(MsSeek(xFilial("B2D")+B0D->(B0D_OPEMOV+B0D_ANOAUT+B0D_MESAUT+B0D_NUMAUT)))
	   Store COLS "B2D" TO aColsB2D FROM aHeadB2D VETTRAB aVtTbB2D While B2D->(B2D_FILIAL+B2D_OPEMOV+B2D_ANOAUT+B2D_MESAUT+B2D_NUMAUT) == xFilial("B2D")+B0D->(B0D_OPEMOV+B0D_ANOAUT+B0D_MESAUT+B0D_NUMAUT)
   	Else
      Store COLS Blank "B2D" TO aColsB2D FROM aHeadB2D
   	EndIf
EndIf


If PLSALIASEXI("B4B") .and. FindFunction('PGetTisVer') .and. PGetTisVer() >= '3'
	If nOpc == K_Incluir
	   	 	Store Header 'B4B' TO aCabDF For .T.
	        Store COLS Blank 'B4B' TO aDadDF FROM aCabDF
	Else
	       Store Header "B4B" TO aCabDF For .T.
	       B4B->(DbSetOrder(1))
	       If ! B4B->(MsSeek(xFilial("B4B")+B0D->(B0D_OPEMOV+B0D_ANOAUT+B0D_MESAUT+B0D_NUMAUT)))
	          Store COLS Blank "B4B" TO aDadDF FROM aCabDF
	       Else
	          Store COLS "B4B" TO aDadDF FROM aCabDF VETTRAB aTrbDF While ;
	          xFilial("B4B")+B0D->(B0D_OPEMOV+B0D_ANOAUT+B0D_MESAUT+B0D_NUMAUT) == B4B->(B4B_FILIAL+B4B_OPEMOV+B4B_ANOAUT+B4B_MESAUT+B4B_NUMAUT)
	       EndIf
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define fontes utilizadas somente nesta funcao...                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE FONT oFontAutor NAME "Arial" SIZE 000,-012 BOLD

aSize := MsAdvSize()
AAdd( aObjects, { 001, Iif(nOpc == K_Incluir,000,020) , .T., .F.,.F. } )
AAdd( aObjects, { 001, 000, .T., .T.,.F. } )
AAdd( aObjects, { 001, 000, .T., .T.,.T. } )

aInfo := { aSize[1],aSize[2],aSize[3],aSize[4], 5, 5 }
aPosObj := MsObjSize( aInfo, aObjects )

aPosObj[1][2]+=15
aPosObj[2][2]+=15
aPosObj[3][2]+=15
aPosObj[3][3]-=15

RegToMemory("B0D", If(nOpc == 3 , .T. , .F.))

If nOpc <> K_Visualizar
  	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  	//³ Valida calendario pagto...                                               ³
  	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  	aRetAux := PLSXVLDCAL(dDataBase,PLSINTPAD(),.T.,"","")

	If ! aRetAux[1]
       Return
    EndIf

	M->B0D_MESAUT := aRetAux[5]
    M->B0D_ANOAUT := aRetAux[4]
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dialog...	                                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg TITLE cCadastro FROM aSize[7],0 To aSize[6],aSize[5] of oMainWnd PIXEL

	lB4B := PlsAliasExi('B4B') .and. FindFunction('PGetTisVer') .and. PGetTisVer() >= '3'

	aadd(aButtons,{"RELATORIO",{ || PLS196CON(M->B0D_NUMINT)  },"Guia de Internacao","Guia Int."}) //"Visualiza movimentacao do usuario" //"Movto."
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exibe Label.                                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpc <> K_Incluir
	   @ aPosObj[1,1], aPosObj[1,2] GROUP oGrupo TO aPosObj[1,3], aPosObj[1,4] PIXEL OF oDlg LABEL STR0008  COLOR CLR_HBLUE, CLR_HRED  //" Informacoes "

	   @ aPosObj[1,1]+6,aPosObj[1,2]+5  Say oSay PROMPT STR0009  SIZE 220,010 OF oDlg PIXEL FONT oFontAutor  //"Número da Guia"

	   @ aPosObj[1,1]+6,aPosObj[1,2]+70 Say oSay PROMPT TransForm(M->B0D_OPEMOV+M->B0D_ANOAUT+M->B0D_MESAUT+M->B0D_NUMAUT,"@R !!!!.!!!!.!!.!!!!!!!!")  SIZE 220,010 OF oDlg PIXEL COLOR CLR_HRED FONT oFontAutor
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria Enchoice...                                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If FindFunction('PGetTisVer') .and. PGetTisVer() >= '3'
		cCampos := "B0D_VIACAR,B0D_CID,B0D_TIPPRE,B0D_HORPRO,B0D_PLANO,B0D_DATCAR,B0D_CNS,B0D_TIPACO,B0D_PLANO,B0D_CODEXE,"
		cCampos += "B0D_NOMEXE,B0D_SICONS,B0D_NUCONS,B0D_UFCONS,B0D_CPFEXE,B0D_GRAPAR,B0D_TIPINT,B0D_FILIAL,B0D_OPEUSR,"
		cCampos += "B0D_MATRIC,B0D_TIPREG,B0D_DIGITO,B0D_CODEMP,B0D_CODLDP,B0D_CODPEG,B0D_ANOAUT,B0D_MESAUT,B0D_NUMERO'
		cCampos += "B0D_NUMAUT,B0D_RDACON,B0D_OPEMOV,B0D_NRLBOR,B0D_GUIORI,B0D_OPERDA,B0D_DATPRO,B0D_STANUM,B0D_CODOPE'
		cCampos += "B0D_NUMINT`,B0D_NUMGUI"
		STORE FIELD "B0D" TO aCampos For !(alltrim(SX3->X3_CAMPO) $ cCampos)
	Endif
	oEncAut := B0D->(MSMGet():New("B0D",B0D->(Recno()),nOpc,,,,aCampos,aPosObj[2],aCampos,,,,,oDlg,,,.F.))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define folder...                                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If PLSALIASEXI("B4B") .and. FindFunction('PGetTisVer') .and. PGetTisVer() >= '3'
		oFolder 		:= TFolder():New(aPosObj[3,1],aPosObj[3,2],{STR0010,STR0011,'Executantes'},{"","",""},oDlg,,,,.T.,.F.,aPosObj[3,3],aPosObj[3,4])  //"Eventos"###"Criticas"
	Else
		oFolder 		:= TFolder():New(aPosObj[3,1],aPosObj[3,2],{STR0010,STR0011},{"",""},oDlg,,,,.T.,.F.,aPosObj[3,3],aPosObj[3,4])  //"Eventos"###"Criticas"
	Endif
	oFolder:bChange := {|nFolder| oBrwPro:oBrowse:oBrowse:Refresh(), oBrwCri:ForceRefresh(), IIf(lB4B,oBrwB4B:ForceRefresh(),.T.),PGHISEQCRI()}
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Procedimentos                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPos1 := PLRETPOS("B0E_IMGSTA",aHeadB0E)
 	nPos2 := PLRETPOS("B0E_STATUS",aHeadB0E)

 	If nPos1 > 0 .And. nPos2 > 0
	 	For nFor := 1 To Len(aColsB0E)
	 		aColsB0E[nFor,nPos1] := If(aColsB0E[nFor,nPos2]=="1","ENABLE","DISABLE")
	 	Next
	EndIf

	aMatBd6				:= {}
	oBrwPro 			:= TPLSBrw():New(2,2,aPosObj[3,3]-6,aPosObj[3,4]-15,nil  ,oFolder:aDialogs[01],nil    ,nil  ,nil    ,nil   ,nil, .T.   ,nil  ,.T.   ,nil   ,aHeadB0E,aColsB0E,.F.,"B0E",IIf(nOpc = K_Excluir,K_Visualizar,nOpc),STR0012,nil,nil,nil,aVtTbB0E,nil,'PGHIDel()',nil,{|a,b,c| PLSAGHICOR(a,b,c)},NIL,{|| PLSGHIPRO()},{|| PLSCANCEL() },NIL ) //"Eventos da Guia de Honorário Individual"
	oBrwPro:bLostFocus 	:= {|| PGHISEQCRI(),lRefresh := .T. }
	oBrwPro:bChange    	:= {|| Eval(oBrwPro:bLostFocus), oBrwCri:ForceRefresh(oBrwPro) ,IIf(lB4B,oBrwB4B:ForceRefresh(),.T.) }
	oBrwPro:cVldLine   	:= "PLSGHIVDC()"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria Criticas                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	bFilter         := {|nLine,aCols,aHeader| aCols[nLine,PLRETPOS("B2D_SEQUEN",aHeader)] == oBrwPro:FieldGet("B0E_SEQUEN") }
	oBrwCri 		:= TPLSBrw():New(2,2,aPosObj[3,3]-6,aPosObj[3,4]-15,nil  ,oFolder:aDialogs[02],nil    ,  ,nil    ,nil   ,nil, .T.   ,nil  ,.T.   ,nil   ,aHeadB2D,aColsB2D,.F.,"B2D",K_Visualizar,STR0013,nil,nil,nil,aVtTbB2D,,,bFilter) //"Criticas da Guia de Honorário Individual"
	oBrwCri:oPai    := oBrwPro
	oBrwCri:aOrigem := {"B2D_SEQUEN"}
	oBrwCri:aRelac  := {"B2D_SEQUEN"}
	//oBrwCri:bChange := {|| oBrwPro:ForceRefresh(oBrwCri)}
	oBrwCri:bLostFocus 	:= {|| PGHISEQCRI(),lRefresh := .T. }

	If lB4B
		bFilB4B         := {|nLine,aCols,aHeader| aCols[nLine,PLRETPOS("B4B_SEQUEN",aHeader,.T.)] == oBrwPro:FieldGet("B0E_SEQUEN") }
		oBrwB4B 		  := TPLSBrw():New(2,2,aPosObj[3,3]-6,aPosObj[3,4]-15,nil  ,oFolder:aDialogs[3],nil    ,  ,nil    ,nil   ,nil, .T.   ,nil  ,.T.   ,nil   ,aCabDF,aDadDF,.F.,"B4B",IIf(nOpc = K_Excluir,K_Visualizar,nOpc),'Executantes',nil,nil,nil,aTrbDF,,,bFilB4B)
		oBrwB4B:oPai    := oBrwPro
		oBrwB4B:aOrigem := {"B0E_SEQUEN"}
		oBrwB4B:aRelac  := {"B4B_SEQUEN"}
		oBrwB4B:bLostFocus 	:= {|| PGHISEQCRI(),lRefresh := .T. }
		oBrwB4B:cVldLine   	:= "PLSVLDB4B()"
	Endif

ACTIVATE MSDIALOG oDlg CENTERED ON INIT Eval( { || EnchoiceBar(oDlg,bOK,{||Eval(bCancel)},.F.,aButtons), oEncAut:SetFocus() })
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Trata confirmacao...                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpca == K_OK
	cOpeMov := aRetorno[2]
	cAnoAut := aRetorno[3]
	cMesAut := aRetorno[4]
	cNumAut := aRetorno[5]

	If nOpc == K_Incluir
	      AGHIFinal(cOpeMov,cAnoAut,cMesAut,cNumAut,oBrwPro)
	EndIf
EndIf

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PGHIDel   ³ Autor ³ Daher	            ³ Data ³ 11.03.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Trata a deleção											  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function PGHIDel()
Local nFor    := 1
Local nTotPro := 0

For nFor := 1 To Len(oBrwPro:aCols)
	If oBrwPro:aCols[nFor][PLRETPOS("B0E_STATUS",oBrwPro:aHeader)] == '1'
    	If  nFor <> n
    		If !oBrwPro:aCols[nFor][Len(oBrwPro:aCols[nFor])]
    			nTotPro += oBrwPro:aCols[nFor][PLRETPOS("B0E_VALTOT",oBrwPro:aHeader)]
    		EndIf
    	Else
    		If oBrwPro:aCols[nFor][Len(oBrwPro:aCols[nFor])]
    			nTotPro += oBrwPro:aCols[nFor][PLRETPOS("B0E_VALTOT",oBrwPro:aHeader)]
    		EndIf
    	EndIf
    EndIf
Next

M->B0D_VALTOT := nTotPro

lRefresh := .T.
oEncAut:obox:refresh()
oEncAut:refresh()

Return .t.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSGHIPRO ³ Autor ³ Daher	            ³ Data ³ 11.03.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Totalizar os procedimentos								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function PLSGHIPRO()
Local nFor    := 1
Local nTotPro := 0

For nFor := 1 To Len(oBrwPro:aCols)
	If !oBrwPro:aCols[nFor][Len(oBrwPro:aCols[nFor])] .and. oBrwPro:aCols[nFor][PLRETPOS("B0E_STATUS",oBrwPro:aHeader)] == '1'
    	nTotPro += oBrwPro:aCols[nFor][PLRETPOS("B0E_VALTOT",oBrwPro:aHeader)]
    EndIf
Next
M->B0D_VALTOT := nTotPro

lRefresh := .T.
oEncAut:obox:refresh()
oEncAut:refresh()

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ AGHIFinal ³ Autor ³ Daher	            ³ Data ³ 11.03.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Exibir dados da autorizacao/liberacao efetuada             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function AGHIFinal(cOpeMov,cAnoAut,cMesAut,cNumAut,oBrwPro)
LOCAL cNomUser  := ""
LOCAL cSIM      := ""
LOCAL cNAO      := ""
LOCAL cNomRDA   := ""
LOCAL oDlg
LOCAL cDescSimb := GetNewPar("MV_SIMB1","R$")
LOCAL oFontNum
LOCAL oFontAutor
LOCAL oFontTit
LOCAL oSay
LOCAL nItensSIM := 0
LOCAL nItensNAO := 0
LOCAL nVlrPF    := 0
LOCAL nVlrBPF   := 0
LOCAL nVlrTPF   := 0
LOCAL nVlrTAD   := 0
LOCAL nPercPF   := 0
LOCAL aVlrPF    := {}
LOCAL nColAut   := 0
LOCAL oBot01,oBot02,oBot03
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define fontes utilizadas somente nesta funcao...                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE FONT oFontNum NAME "Arial" SIZE 000,-016 BOLD
DEFINE FONT oFontAutor NAME "Arial" SIZE 000,-019 BOLD
DEFINE FONT oFontTit NAME "Arial" SIZE 000,-011 BOLD
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mostra Resumo da Autorizacao...                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg TITLE STR0014 FROM 009,000 TO 024,070 OF GetWndDefault()  //"Dados da Guia de Honorario Individual"

nColAut := PLRETPOS("B0E_IMGSTA",oBrwPro:aHeader)
aEval(oBrwPro:aCols,{ |aVet|  IF(!aVet[Len(oBrwPro:aHeader)+1],If(AllTrim(aVet[nColAut])=="ENABLE",nItensSIM++,nItensNAO++),nil) })

cNomUser := TransForm(M->B0D_NUMCAR,PesqPict("BE1","BE1_USUARI"))+" - "+M->B0D_NOME
cNomRDA  := TransForm(M->B0D_RDACON,PesqPict("BE1","BE1_CODRDA"))+" - "+M->B0D_NOMCON
cSIM     := StrZero(nItensSIM,2)
cNAO     := StrZero(nItensNAO,2)

oBot01 := SButton():New(097, 005, 1, {|| oDlg:End() },,.T.)
oBot01:cToolTip := STR0016  //"Fechar Tela"

If PLGHICKGI()
	oBot02 := SButton():New(097, 035, 6, {|| Pergunte("PLA090",.F.),lImpGuiDir:=(mv_par01==1),Eval(bImpGuia),If(lImpGuiDir,oDlg:End(),nil) },,.T.)
	oBot02:cToolTip := STR0015  //"Imprimir a Guia de Honorario Individual"
Endif

oBot03 := SButton():New(097, 065, 5, {|| Pergunte("PLA090",.T.),lImpGuiDir:=(mv_par01==1) },,.T.)
oBot03:cToolTip := STR0017  //"Parametros Impressao"

@ 007,005 SAY oSay PROMPT STR0018  SIZE 220,010 OF oDlg PIXEL FONT oFontNum  //"Guia Número   "
@ 006,095 SAY oSay PROMPT cOpeMov+"."+cAnoAut+"."+cMesAut+"."+cNumAut SIZE 220,010 OF oDlg PIXEL FONT oFontAutor COLOR CLR_HRED

@ 025,005 SAY oSay PROMPT STR0019  SIZE 220,010 OF oDlg PIXEL  //"Usuario              "
@ 025,065 MSGET cNomUser                           SIZE 205,010 OF oDlg WHEN .F. PIXEL FONT oFontTit COLOR CLR_HBLUE

@ 043,005 SAY oSay PROMPT STR0020  SIZE 220,010 OF oDlg PIXEL  //"Rede Atendimento     "
@ 043,065 MSGET cNomRDA                            SIZE 205,010 OF oDlg WHEN .F. PIXEL FONT oFontTit COLOR CLR_HBLUE

@ 061,005 SAY oSay PROMPT STR0021      SIZE 220,010 OF oDlg PIXEL  //"Itens Autorizados"
@ 061,065 MSGET cSIM                               SIZE 004,010 OF oDlg WHEN .F. PIXEL FONT oFontTit COLOR CLR_HBLUE

@ 079,005 SAY oSay PROMPT STR0022  SIZE 220,010 OF oDlg PIXEL   //"Itens NAO Autorizados"
@ 079,065 MSGET cNAO                               SIZE 004,010 OF oDlg WHEN .F. PIXEL FONT oFontTit COLOR CLR_HBLUE

ACTIVATE MSDIALOG oDlg CENTERED on init if(Type('oBot02') == "O",oBot02:SetFocus(),Nil)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSINTHON  ³ Autor ³ Luciano Aparecido   ³ Data ³ 11.06.08 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Gatilhos através do Numero Guia internação     .           ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSINTHON(cConteudo)
LOCAL cCampo 	   := ReadVar()
LOCAL lRet         := .T.
DEFAULT cConteudo  := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Somente se o conteudo foi informado
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If !Empty(cConteudo)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Numero da internação
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	If cCampo == "M->B0D_NUMSOL" .And. Len(AllTrim(cConteudo)) >= 18

		aRetorno := PLSDADHON(cConteudo)

		BE4->(DbSetORder(2))//BE4_FILIAL+BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT
		If BE4->(dbSeek(xFilial("BE4")+padr(cConteudo,18)))
			M->B0D_NUMINT   := BE4->BE4_CODOPE+BE4->BE4_CODLDP+BE4->BE4_CODPEG+BE4->BE4_NUMERO
			cConteudo := BE4->BE4_CODOPE+BE4->BE4_CODLDP+BE4->BE4_CODPEG+BE4->BE4_NUMERO
		Else
			BE4->( DbSetOrder(7) )//BE4_FILIAL+BE4_SENHA
			If BE4->(dbSeek(xFilial("BE4")+padr(cConteudo,9)))
				M->B0D_NUMINT   := BE4->BE4_CODOPE+BE4->BE4_CODLDP+BE4->BE4_CODPEG+BE4->BE4_NUMERO
				cConteudo 		:= BE4->BE4_CODOPE+BE4->BE4_CODLDP+BE4->BE4_CODPEG+BE4->BE4_NUMERO
			Endif
		Endif

		BE4->( DbSetOrder(1) )//BE4_FILIAL+BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO+BE4_SITUAC+BE4_FASE
		If BE4->( dbSeek(xFilial("BE4")+cConteudo) ) //.And. !Empty(BE4->BE4_DATPRO) //.And. Empty(BE4->BE4_DTALTA)

			If Empty(BE4->BE4_SENHA)
				Aviso("Atenção",'Não é possível realizar o Honorário Medico, pois a Internação ainda não foi realizada.',{"OK"},2)
				lRet:= .F.
			Else
				lRet:= .T.
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ Se existir saldo
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			If lRet
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				//³ Usuario
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				BA1->(dbSetOrder(2))
				BA1->(dbSeek(xFilial("BA1")+BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG)))
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				//³ Local de atendimento
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				BB8->(dbSetOrder(1))
				BB8->(dbSeek(xFilial("BB8")+BE4->(BE4_CODRDA+BE4_CODOPE+BE4_CODLOC)))
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				//³ Posiciona Familias/Usuarios
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				BA3->(dbSetOrder(1))
				BA3->(dbSeek(xFilial("BA3")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)))
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				//³ Posiciona Vidas
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				BTS->(dbSetOrder(1))
				BTS->(dbSeek(xFilial("BTS")+BA1->BA1_MATVID))
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				//³ Posiciona Familias/Usuarios
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				BA3->(dbSetorder(01))
				BA3->(dbSeek(xFilial("BA3")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)) )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				//³ Posiciona Produtos de Saude - Plano
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				BI3->(dbSetOrder(1))
				BI3->(dbSeek(xFilial("BI3")+BA3->(BA3_CODINT+BA3_CODPLA+BA3_VERSAO)))
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				//³ Preenche de Forma automatica os campos
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
				M->B0D_DATGUI  := BE4->BE4_DTDIGI
				M->B0D_NUMCAR  := BE4->(BE4_CODOPE+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG+BE4_DIGITO)

				If B0D->(FieldPos("B0D_OPEUSR")) > 0
					M->B0D_OPEUSR := BE4->BE4_OPEUSR
				EndIf
				If B0D->(FieldPos("B0D_CODEMP")) > 0
					M->B0D_CODEMP := BE4->BE4_CODEMP
				EndIf
				If B0D->(FieldPos("B0D_MATRIC")) > 0
					M->B0D_MATRIC := BE4->BE4_MATRIC
				EndIf
				If B0D->(FieldPos("B0D_TIPREG")) > 0
					M->B0D_TIPREG := BE4->BE4_TIPREG
				EndIf
				If B0D->(FieldPos("B0D_DIGITO")) > 0
					M->B0D_DIGITO := BE4->BE4_DIGITO
				EndIf
				If type('B0D_VIACAR') <> 'U'
					M->B0D_VIACAR := BE4->BE4_VIACAR
				EndIf
				If type('B0D_CID') <> 'U'
					M->B0D_CID := BE4->BE4_CID
				EndIf
				If type('B0D_TIPPRE') <> 'U'
					M->B0D_TIPPRE := BE4->BE4_TIPPRE
				EndIf

				M->B0D_DATPRO := Date()

				If type('B0D_HORPRO') <> 'U'
					M->B0D_HORPRO := Subs(StrTran(Time(),":",""),1,4)
				EndIf

				M->B0D_GUIORI  := BE4->(BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO)
				M->B0D_NRLBOR  := M->B0D_NUMSOL

				If type('B0D_PLANO') <> 'U'
					M->B0D_PLANO   := BI3->BI3_NREDUZ
			    Endif
			    If type('B0D_DATCAR') <> 'U'
			    	M->B0D_DATCAR  := BA1->BA1_DTVLCR
			    Endif
			    M->B0D_NOME    := BE4->BE4_NOMUSR
			    If type('B0D_CNS') <> 'U'
			    	M->B0D_CNS     := BTS->BTS_NRCRNA
			    Endif
			    M->B0D_CNES    := BB8->BB8_CNES
				If type('B0D_TIPACO') <> 'U'
			    	M->B0D_TIPACO  := BE4->BE4_PADINT
			  	Endif
			  	M->B0D_RDACON := BE4->BE4_CODRDA//campo 10
				M->B0D_CODRDA := BE4->BE4_CODRDA//campo 10
				M->B0D_NOMCON := BE4->BE4_NOMRDA//campo 11
				M->B0D_OPERDA := BE4->BE4_OPERDA
			  	aDadUsr := PLSDADUSR(BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG+BE4_DIGITO),"1",.T.,dDataBase,nil,nil,AllTrim(Str(BE4->BE4_VIACAR)))
			  	aDadRDA := PLSDADRDA(BE4->BE4_OPERDA,BE4->BE4_CODRDA,"1",dDataBase,BE4->BE4_CODLOC,BE4->BE4_CODESP)
			EndIf
		Else
			Aviso('Atenção','Guia de solicitação não encontrada!',{'Ok'},2)
			lRet:= .F.
		Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Rda contratada
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	ElseIf cCampo $ "M->B0D_CODRDA,M->B0D_RDAEXE"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Rda
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	   	BAU->( DbSetOrder(1) )
	   	If BAU->( MsSeek(xFilial("BAU") + Alltrim(cConteudo) ) )

	   		BB8->( DbSetOrder(1) )
			BB8->( MsSeek(xFilial("BB8") + BAU->BAU_CODIGO + PLSINTPAD() + BE4->BE4_CODLOC ) )

	   		M->B0D_NRDAEX  := BAU->BAU_NOME
	   		M->B0D_CNESEX  := BB8->BB8_CNES

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
			//³ Pessoa Fisica
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	  	   	If BAU->BAU_TIPPE == "F"

				M->B0D_RDAEXE := BAU->BAU_CODIGO
				M->B0D_NRDAEX := BAU->BAU_NOME


				If !(FindFunction('PGetTisVer') .and. PGETTISVER() >= '3')
					BB0->(DbSetOrder(1))
					BB0->(MsSeek(xFilial('BB0')+BAU->(BAU_CODBB0)))
					M->B0D_CODEXE  := BB0->BB0_CODIGO
				    M->B0D_NOMEXE  := BB0->BB0_NOME
					M->B0D_SICONS  := BB0->BB0_CODSIG
				    M->B0D_NUCONS  := BB0->BB0_NUMCR
				    M->B0D_UFCONS  := BB0->BB0_ESTADO
				    M->B0D_CPFEXE  := BB0->BB0_CGC
			    Endif

			Else
				If !(FindFunction('PGetTisVer') .and. PGETTISVER() >= '3')
					If Empty( M->B0D_CODEXE )
						M->B0D_CODEXE  := Space(TamSx3("B0D_CODEXE")[1])
					    M->B0D_NOMEXE  := Space(TamSx3("B0D_NOMEXE")[1])
				   		M->B0D_SICONS  := Space(TamSx3("B0D_SICONS")[1])
					    M->B0D_NUCONS  := Space(TamSx3("B0D_NUCONS")[1])
					    M->B0D_UFCONS  := Space(TamSx3("B0D_UFCONS")[1])
					    M->B0D_CPFEXE  := Space(TamSx3("B0D_CPFEXE")[1])
					Endif
				Endif
			EndIf

	   		lRet := .T.
		EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Executante
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	ElseIf cCampo == "M->B0D_CODEXE"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Profissional de Saude
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

	   	If !(FindFunction('PGetTisVer') .and. PGETTISVER() >= '3')
		   	If !(AllTrim(BB0->BB0_NUMCR) == AllTrim(cConteudo))

				BB0->( DbSetOrder(1) )

				If BB0->( MsSeek( xFilial("BB0") + cConteudo ) )
				    M->B0D_NOMEXE  := BB0->BB0_NOME
					M->B0D_SICONS  := BB0->BB0_CODSIG
				    M->B0D_NUCONS  := BB0->BB0_NUMCR
				    M->B0D_UFCONS  := BB0->BB0_ESTADO
				    M->B0D_CPFEXE  := BB0->BB0_CGC
				    M->B0D_CODEXE  := BB0->BB0_CODIGO
			    Else
				    M->B0D_NOMEXE  := Space(TamSx3("B0D_NOMEXE")[1])
			   		M->B0D_SICONS  := Space(TamSx3("B0D_SICONS")[1])
				    M->B0D_NUCONS  := Space(TamSx3("B0D_NUCONS")[1])
				    M->B0D_UFCONS  := Space(TamSx3("B0D_UFCONS")[1])
				    M->B0D_CPFEXE  := Space(TamSx3("B0D_CPFEXE")[1])
			    EndIf

			Else
			    M->B0D_NOMEXE  := BB0->BB0_NOME
				M->B0D_SICONS  := BB0->BB0_CODSIG
			    M->B0D_NUCONS  := BB0->BB0_NUMCR
			    M->B0D_UFCONS  := BB0->BB0_ESTADO
			    M->B0D_CPFEXE  := BB0->BB0_CGC
			    M->B0D_CODEXE  := BB0->BB0_CODIGO
			EndIf
	    Endif
	   	lRet := .T.
	Else
		Aviso(STR0025,"Guia de solicitação de internação não encontrada!",{STR0024},2)//Atencao, Guia de solicitacao de internacao nao encontrada, {Ok}
		lRet := .F.
	EndIf
Else
	Aviso(STR0025,"Guia de solicitação de internação não encontrada!",{STR0024},2)//Atencao, Guia de solicitacao de internacao nao encontrada, {Ok}
	lRet := .F.
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSWHENRDA ³ Autor ³ Luciano Aparecido   ³ Data ³ 11.06.08 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ When do cod RDA										      ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSWHENRDA()
Local lRet := .F.

If !Empty(M->B0D_CODRDA)
	BAU->(dbSetOrder(1))
	If BAU->(msSeek(xFilial("BAU")+M->B0D_CODRDA))
		If BAU->BAU_TIPPE == "J"
			lRet:= .T.
		EndIf
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSImpGHon ³ Autor ³ Luciano Aparecido   ³ Data ³ 22.06.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Executa a impressao da guia via menu	                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSImpGHon()

Eval(bImpGuia)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSGIHVLD  ³ Autor ³ Daher			    ³ Data ³ 11.03.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validação da inclusao				                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSGHIVLD(nOpc,aRetorno,aGets,aTela,aCols,aHeader,aRetAux)
LOCAL lRet	 	:= .T.
LOCAL lUmVld 	:= .F.
LOCAL nI 	 	:= 1
LOCAL nJ 		:= 1
LOCAL cCodOpe 	:= ""
LOCAL cMatUsa	:= ""
LOCAL aDadBEA	:= {}
LOCAL aChaveGen := {}
LOCAL aPartic := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Seta ordem
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
BE4->( DbSetORder(2) )//BE4_FILIAL + BE4_CODOPE + BE4_ANOINT + BE4_MESINT + BE4_NUMINT
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao e preciso validacao para visualizacao								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == K_Visualizar
   aRetorno := {.T.,B0D->B0D_OPEMOV,B0D->B0D_ANOAUT,B0D->B0D_MESAUT,B0D->B0D_NUMAUT,.T.,"","",.F.,""}
   Return(lRet)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao e preciso validacao para visualizacao								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == K_Excluir

	BE4->( MsSeek(xFilial("BE4")+B0D->( B0D_OPEMOV+B0D_ANOAUT+B0D_MESAUT+B0D_NUMAUT ) ) )

    If BE4->BE4_FASE == '4'// Faturada

   		cFase := STR0031 //"Faturada"
	 	Aviso(STR0025,STR0023+cFase+"]",{ STR0024 }, 2 ) //Atencao,A guia não pode ser exluida devido a fase da Guia: [Faturada], Ok
		lRet := .F.

	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Quando e inclusao posiciona na guia de original de internacao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If nOpc == K_Incluir
	BE4->(DbSetORder(1))
	BE4->( MsSeek(xFilial("BE4")+M->B0D_NUMINT) )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Valida a obrigatoriedade do campo Execut. Serv.
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	/*If !Empty(M->B0D_CODRDA)
		BAU->( DbSetOrder(1) )
		If BAU->(msSeek(xFilial("BAU")+Alltrim(M->B0D_CODRDA))) .and. Empty(M->B0D_NOMEXE)
			If BAU->BAU_TIPPE == "J"
		   	 	Aviso(STR0025,"Atencao, O campo 'Execut. Serv.' é obrigatório quando o campo 'Cód.Executan' for pessoa jurídica !",{STR0024},2) //Atencao, O campo 'Execut. Serv.' é obrigatório quando o campo 'Cód.Executan' for pessoa jurídica !"
				lRet := .F.
			EndIf
		EndIf
	EndIf*/
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se foi informado algum procedimento												   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		nSeqB1 := PLRETPOS("B0E_SEQUEN",oBrwPro:aHeader,.F.)
		nSeqB2 := PLRETPOS("B4B_SEQUEN",oBrwB4B:aHeader,.F.)
		nSeqB3 := PLRETPOS("B4B_GRAUPA",oBrwB4B:aHeader,.F.)
		For nI := 1 To Len(oBrwPro:aCols)
		    If !oBrwPro:aCols[nI,Len(oBrwPro:aHeader)+1]
		       lUmVld := .T.
		       _aColB4B := oBrwB4B:RetaCols()
		       lErro := .t.
		       For nJ := 1 To Len(_aColB4B)
		       		If oBrwPro:aCols[nI,nSeqB1] == _aColB4B[nJ,nSeqB2] .and. !Empty(_aColB4B[nJ,nSeqB3])
		       			lErro := .f.
		       		Endif
		       Next
		       If lErro
		       		Aviso(	'Atencao','Necessario o preenchimento de pelo menos 1 (um) executante para cada procedimento',{'Ok'},2)//Atencao, Nenhum procedimento informado!, Ok
		       		lRet := .F.
		       		Exit
		       Endif
			EndIf
		Next
		If !lUmVld
			 Aviso(	STR0025,STR0027,{STR0024},2)//Atencao, Nenhum procedimento informado!, Ok
		     lRet := .F.
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se foi informado pelo menos um item...                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet
		If !Obrigatorio(aGets,aTela) .Or. !oBrwPro:TudoOK()
		   lRet := .F.
		EndIf
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada 														 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("PLSGHIOK")
	lRet := ExecBlock("PLSGHIOK",.F.,.F., {nOpc,lRet})
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Se ok inicia a gravacao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If lRet
	If nOpc == K_Incluir
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³ Informacao da guia
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		cCodOpe := BE4->BE4_CODOPE
		cMatUsa := BE4->BE4_MATUSA
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Matriz de gravacao/validacao											 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AaDd(aDadBEA,{"B0D_CODOPE",cCodOpe})
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ aDadUsr e aDadRda
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
  	aDadUsr := PLSDADUSR(M->B0D_NUMCAR,"1",.T.,dDataBase,nil,nil,AllTrim(Str(M->B0D_VIACAR)))
  	aDadRDA := PLSDADRDA(M->B0D_OPERDA,M->B0D_RDAEXE,"1",dDataBase)
  	If ValType(oBrwB4B) <> 'U'
		aColsB4B   := oBrwB4B:RetaCols()
		aHeaderB4B := oBrwB4B:aHeader
		aVetB4B    := oBrwB4B:aVetTrab


		For nI:=1 To Len(aColsB4B)
			nPosSeq := PLRETPOS("B4B_SEQUEN",aHeaderB4B)
			nColsPro := AsCan(oBrwPro:aCols,{|x| AllTrim( x[2]) == AllTrim(aColsB4B[nI,nPosSeq]) })
			nPosPad := PLRETPOS("B0E_CODPAD",oBrwPro:aHeader,.F.)
			nPosPro := PLRETPOS("B0E_CODPRO",oBrwPro:aHeader,.F.)

			If !aColsB4B[nI,Len(aHeaderB4B)+1]
				AaDd(aPartic, {	aColsB4B[nI,PLRETPOS("B4B_GRAUPA",aHeaderB4B)],;													//01 - GRAUPAR		
										aColsB4B[nI,nPosSeq],;																							//02 - SEQUEN
										alltrim(oBrwPro:aCols[nColsPro,nPosPad]+oBrwPro:aCols[nColsPro,nPosPro]),;			//03 - CODPAD+CODPRO
										0,;                                                                  					//04 - VLRAPR
										aColsB4B[nI,PLRETPOS("B4B_SICONS",aHeaderB4B)],;                         				//05 - CONS
										aColsB4B[nI,PLRETPOS("B4B_NUCONS",aHeaderB4B)],;                     					//06 - NUMCONS
										aColsB4B[nI,PLRETPOS("B4B_UFCONS",aHeaderB4B)],;                      					//07 - UFCONS
										0,;                                                                             	//08 - ?
										aColsB4B[nI,PLRETPOS("B4B_CDPFPR",aHeaderB4B)],;                                	//09 - CDPFPR
										M->B0D_CODRDA,;                                                                  	//10 - CODRDA
										M->B0D_NOMCON,;                                                                  	//11 - NOMRDA
										AllTrim(PLSVARVINC('24','BAQ',aColsB4B[nI,PLRETPOS("B4B_CODESP",aHeaderB4B)])),; 	//12 - ESPEXE
										PlRetUnp(aColsB4B[nI,PLRETPOS("B4B_GRAUPA",aHeaderB4B)])})                      	//13 - UNIDADES

			EndIf
		Next

	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava																	 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aRetorno :=  PLSA090Grv(oBrwPro:aCols,oBrwPro:aHeader,aDadBEA,nOpc,oBrwPro:aVetTrab,aChaveGen,;
							M->B0D_NUMCAR,M->B0D_DATPRO,M->B0D_HORPRO,cMatUsa,aRetAux[4],aRetAux[5],'06',;
							.F.,oBrwCri:aCols,oBrwCri:aHeader,oBrwCri:aVetTrab,nil,nil,nil,nil,nil,;
							"B0D",nil,nil,.F.,"B0E","B2D",.F.,.F.,nil,.F.,.F.,nil,nil,nil,nil,nil,;
							nil,"B0D",.F.,nil,nil,nil,nil,nil,nil,nil,nil,nil,nil,.T.,NIL,NIL,;
		                   NIL,NIL,NIL,NIL,NIL,NIL,NIL,nil,aPartic,aColsB4B,aHeaderB4B,aVetB4B)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Fim da Rotina
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSAGHISEQ³ Autor ³ Daher                 ³ Data ³ 11.03.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria Sequencia											  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSAGHISEQ
LOCAL cRet

If ValType(oBrwPro) == "O"
   cRet := PLSINCRE("B0E_SEQUEN",oBrwPro)
Else
   cRet := PLSINCRE("B0E_SEQUEN")
EndIf

Return(cRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PGHISEQCRI³ Autor ³ Daher                 ³ Data ³ 11.03.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria Sequencia											  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PGHISEQCRI
LOCAL cRet := "001"

If ValType(oBrwPro) == "O"
   cRet := oBrwPro:FieldGet("B0E_SEQUEN")
EndIf

Return(cRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSAGHICOR³ Autor ³ Daher                 ³ Data ³ 11.03.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Muda a cor do browse de acordo com a autorizacao...        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSAGHICor(nLinha,aHeaderEd,aColsEd)
LOCAL nPos := PLRETPOS("B0E_IMGSTA",aHeaderEd,.F.)

If nPos > 0
   aColsEd[nLinha,nPos] := If(M->B0E_STATUS=="1","ENABLE","DISABLE")
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Bkp do browse criticas													 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aMatCBkp := aClone(oBrwCri:aCols)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da rotina															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSGHIRONL³ Autor ³ Daher		            ³ Data ³ 11.03.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Coloca os campos da guia com ReadOnly				      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSGHIRONL(lOp,oObj)
LOCAL nI      := 1
LOCAL cCpoNot := "B0D_NUMAUT,B0D_NUMINT,B0D_GRAPAR"
LOCAL cCampo  := ""

For nI := 1 To Len(oObj:AENTRYCTRLS)
	cCampo := AllTrim(oObj:aEntryctrls[nI]:CREADVAR)
	cCampo := StrTran(cCampo,"M->","")
	If ( cCampo $ cCpoNot )
   	   oObj:AENTRYCTRLS[nI]:LREADONLY := lOp
   	EndIf
Next

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSGHIVDC ³ Autor ³ Daher				³ Data ³ 11.03.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida linha	do brw itens								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function PLSGHIVDC()
LOCAL lRet := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Não permiti alterar os campos da guia									 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PLSGHIRONL(.T.,oEncAut)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSCANCEL ³ Autor ³ Daher     		    ³ Data ³ 11.03.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Se cancelar na EditRecord retorna para o original		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function PLSCANCEL()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se cancelado retorna original													 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ValType(aMatCBkp) <> 'U'
	oBrwCri:aCols := aClone(aMatCBkp)
	oBrwCri:oBrowse:oBrowse:nAt := Len(aMatCBkp)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da rotina																	 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PlGHIROp  ³ Autor ³ Daher     		    ³ Data ³ 11.03.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ 															  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function PlGHIROp()
Return oBrwPro
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PlGHIRCr  ³ Autor ³ Daher     		    ³ Data ³ 11.03.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ 															  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function PlGHIRCr()
Return oBrwCri
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PlGHIREn  ³ Autor ³ Daher     		    ³ Data ³ 11.03.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ 															  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function PlGHIREn()
Return oEncAut

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSAGHIAut³ Autor ³ Daher     		    ³ Data ³ 11.03.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ 															  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function PLSAGHIAut(cSequen,cCodPad,cCodPro,nQtdPro,oBrwPro,oBrwCri,oBrwB4B)
LOCAL nFor 	  	:= 0
LOCAL aItens  	:= {}
LOCAL aCriticas := {}
LOCAL aCodCri	:= {}
LOCAL aTpPRec 	:= {}
LOCAL aDadCri	:= oBrwCri:aCols
LOCAL aCabCri	:= oBrwCri:aHeader
LOCAL aTrbCri	:= oBrwCri:aVetTrab
LOCAL nI	:= 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tabela Padrao															 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BR8->(DbSetOrder(1))
BR8->(MsSeek(xFilial("BR8")+cCodPad+cCodPro))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Guia de internaçã														 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BE4->(DbSetORder(1))
BE4->(MsSeek(xFilial("BE4")+M->B0D_NUMINT))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Por algum motivo o n esta mudando o valor quando e feito alteracao	     ³
//³ Alexande 11/08/2005													     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
n := oBrwPro:oBrowse:nAt

If (FindFunction('PGetTisVer') .and. PGETTISVER() >= '3' .AND. ValType(oBrwB4B)<>'U')

	nSeqB2 := PLRETPOS("B4B_SEQUEN",oBrwB4B:aHeader,.F.)
	nSeqB3 := PLRETPOS("B4B_GRAUPA",oBrwB4B:aHeader,.F.)
	_aColB4B := oBrwB4B:aCols
    nLen := Len(_aColB4B)
    If Type("M->B4B_GRAUPA") <> 'U'
    	AaDd( aTpPRec,{ ;
 			M->B4B_GRAUPA,; //cGrPar
			M->B4B_CGC,; //cCpfExe
			M->B4B_NOMPRF,; //cNomProf
			M->B4B_NUCONS,; //cNumCr
			M->B4B_SICONS,; //cCodSig
			M->B4B_UFCONS,; //cEstado
			M->B4B_CDPFPR,; //cProfBB0
			.T.,;
			M->B4B_CDPFPR,; //cProfExe
			M->B4B_SEQUEN,; //nSeq
			M->B4B_CODESP}) //cCbos
    Else
	    For nI := 1 To nLen
	    	If cSequen == _aColB4B[nI,nSeqB2]
	    		cGrPar := AllTrim(_aColB4B[nI,nSeqB3])
	    		If !Empty(cGrPar)
					AaDd( aTpPRec,{ ;
			 				_aColB4B[nI,PLRETPOS("B4B_GRAUPA",oBrwB4B:aHeader,.F.)],; //cGrPar
							_aColB4B[nI,PLRETPOS("B4B_CGC",oBrwB4B:aHeader,.F.)],; //cCpfExe
							_aColB4B[nI,PLRETPOS("B4B_NOMPRF",oBrwB4B:aHeader,.F.)],; //cNomProf
							_aColB4B[nI,PLRETPOS("B4B_NUCONS",oBrwB4B:aHeader,.F.)],; //cNumCr
							_aColB4B[nI,PLRETPOS("B4B_SICONS",oBrwB4B:aHeader,.F.)],; //cCodSig
							_aColB4B[nI,PLRETPOS("B4B_UFCONS",oBrwB4B:aHeader,.F.)],; //cEstado
							_aColB4B[nI,PLRETPOS("B4B_CDPFPR",oBrwB4B:aHeader,.F.)],; //cProfBB0
							.T.,;
							_aColB4B[nI,PLRETPOS("B4B_CDPFPR",oBrwB4B:aHeader,.F.)],; //cProfExe
							_aColB4B[nI,PLRETPOS("B4B_SEQUEN",oBrwB4B:aHeader,.F.)],; //nSeq
							_aColB4B[nI,PLRETPOS("B4B_CODESP",oBrwB4B:aHeader,.F.)]}) //cCbos
				EndIf
		    Endif
		Next nI
	EndIf

Endif

AaDd(aItens, {{"SEQMOV",""},;
 			  {"CODPAD",cCodPad},;
 			  {"CODPRO",cCodPro},;
 			  {"QTD",nQtdPro},;
		      {"ATPPAR",aTpPRec},;
 			  {"QTDAUT",nQtdPro}})
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamo a funcao de validacao												 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PLVLDRESHO(	BE4->(BE4_CODOPE+BE4_CODLDP+BE4_CODPEG+BE4_NUMERO),"1","2",;
			BE4->BE4_DTALTA,BE4->BE4_TIPFAT,.T.,;
			BE4->(BE4_CODOPE+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG+BE4_DIGITO),"2",;
			"","","",CToD(""),aItens,aMatBd6,{},{},aCriticas,NIL,NIL,NIL,BE4->BE4_CODRDA)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrego o aCodCri no padrao do xaut										 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nFor := 1 to Len(aCriticas)
   AaDd(aCodCri,{aCriticas[nFor][2],aCriticas[nFor][3],"",'','',aCriticas[nFor][4],aCriticas[nFor][5]})
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Limpa o browse caso troque o procedimento								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nFor := 1 To Len(oBrwCri:aCols)
    If Len(oBrwCri:aCols) > 1 .And. oBrwCri:FieldGet("B2D_SEQUEN",nFor) == cSequen .And. !Empty(oBrwCri:FieldGet("B2D_DESGLO",nFor))
       oBrwCri:FieldPut("B2D_SEQUEN","",nFor)
       oBrwCri:FieldPut("B2D_CODGLO","",nFor)
       oBrwCri:FieldPut("B2D_DESGLO","",nFor)
    EndIf
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Limpa o browse caso troque o procedimento								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type("M->B0E_STATUS" ) <> 'U'
	For nFor := 1 To Len(oBrwPro:aCols)
	  If oBrwPro:FieldGet("B0E_SEQUEN",nFor) == cSequen
	  	oBrwPro:aCols[nFor][Len(oBrwPro:aCols[nFor])] := .T. //marco como deletado
	  EndIf
	Next
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pega as criticas														 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aCriticas) > 0
   PLSMOVCRI("1",{cCodPad,cCodPro,BR8->BR8_DESCRI,cSequen},aCodCri,.F.)
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Alimento as criticas...                                                  ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   PLSA090ACR(aDadCri,aCabCri,aTrbCri,aCodCri,oBrwCri,cSequen,"B2D",oBrwPro)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ a partir do retorno monta dados da autorizacao...                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type("M->B0E_STATUS" ) <> 'U'
	M->B0E_STATUS := If(Len(aCriticas) > 0,"0","1")
	M->B0E_DESPRO := BR8->BR8_DESCRI
	M->B0E_DATPRO := If(!Empty( M->B0E_DATPRO),dDataBase,M->B0E_DATPRO)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Find																	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CursorArrow()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno da funcao...                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSAGHIFld ³ Autor ³ Microsiga	        | Data ³ 08.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Campos da tabela B0J equivalentes ao BD6					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
/*/
Function PLSAGHIFld()
LOCAL cCampos := ""
	If Type('oBrwPro') <> 'U'
		aEval(oBrwPro:aHeader,{ |aVet| cCampos+= aVet[2]+"," })
	Else
		cCampos := "B0E_CODOPE,B0E_DATPRO,B0E_SEQUEN,B0E_HORINI,B0E_HORFIN,B0E_CODTAB,B0E_CODPAD,B0E_DESPRO,B0E_QTDPRO,B0E_VIAACE,B0E_CODPRO"
		cCampos += "B0E_MOTBPG,B0E_MOTBPF,B0E_DESBPG,B0E_DESBPF,B0E_BLOPAG,B0E_BLOCPA,B0E_STATUS"
	Endif
Return cCampos
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³PLGHICKGI³ Autor ³ Victor Ferreira        ³ Data ³ 29.07.13 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Verifica se existem dados a serem impressos no relatorio   ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLGHICKGI()
Local cChave	:= ""
Local lRet		:= .F.
Local aArea		:= GetArea()

B0E->(dbSetOrder(2))//B0E_FILIAL + B0E_OPEMOV + B0E_ANOAUT + B0E_MESAUT + B0E_NUMAUT
cChave	:= xFilial("B0E")+B0D->(B0D_OPEMOV+B0D_ANOAUT+B0D_MESAUT+B0D_NUMAUT)

If B0E->(dbSeek( cChave ) )
	Do While !B0E->(Eof()) .And. cChave == B0E->(B0E_FILIAL + B0E_OPEMOV + B0E_ANOAUT + B0E_MESAUT + B0E_NUMAUT)
		If B0E->B0E_STATUS <> '0'
			lRet := .T.
			Exit
		Endif
		B0E->(dbSkip())
	Enddo
Endif

RestArea(aArea)

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MenuDef   ºAutor  ³Microsiga           º Data ³  02/12/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MenuDef()
LOCAL aRotina := { { STR0002	,'AxPesqui' 	,  0 , 1  },;  //"Pesquisar"
                    { STR0003	,'PLSGHIMov'	,  0 , 2  },;  //"Visualizar"
                    { STR0004	,'PLSGHIMov'	,  0 , 3  },;  //"Incluir"
  		            { STR0028	,'NAODISP' 		,  0 , 4  },;  //"Nao Disponivel" //"Nao Disponivel"
                    { STR0006	,'PLSGHIMov'	,  0 , 5  },;  //"Excluir"
                    { STR0007   ,'PLSImpGHon'	,  0 , 6  }}   //"Imprimir"
Return aRotina
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  | UpdGhi   ºAutor  ³Microsiga           º Data ³  25/03/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica da necessidade de executar o compatibilizador      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdGhi()
Local lRet := .T.

AjustaSX3()
AjustaSXB()
If SX3->(MsSeek("B0E_VALOR"))
	SX3->(Reclock("SX3",.F.))
	If !Empty(SX3->X3_VALID)
		SX3->X3_VALID := ""
	EndIf
	SX3->(MsUnlock())
EndIf

If SX3->(MsSeek('B0D_CNES'))
	SX3->(Reclock("SX3",.F.))
	SX3->X3_USADO   := __X3_USADO
	SX3->X3_OBRIGAT := ''
	SX3->X3_RESERV  := 'þA'
	SX3->(MsUnlock())
Endif


If SX3->(MsSeek('B0D_CNESEX'))
	SX3->(Reclock("SX3",.F.))
	SX3->X3_USADO   := __X3_USADO
	SX3->X3_OBRIGAT := ''
	SX3->X3_RESERV  := 'þA'
	SX3->(MsUnlock())
Endif

If !B0D->(FieldPos("B0D_OPEUSR")) > 0
	M->B0D_OPEUSR := BE4->BE4_OPEUSR
EndIf
If lRet .And. !B0D->(FieldPos("B0D_CODEMP")) > 0
	lRet := .F.
EndIf
If lRet .And. !B0D->(FieldPos("B0D_MATRIC")) > 0
	lRet := .F.
EndIf
If lRet .And. !B0D->(FieldPos("B0D_TIPREG")) > 0
	lRet := .F.
EndIf
If lRet .And. !B0D->(FieldPos("B0D_DIGITO")) > 0
	lRet := .F.
EndIf
If lRet .And. !B0D->(FieldPos("B0D_VIACAR")) > 0
	lRet := .F.
EndIf
If lRet .And. !B0D->(FieldPos("B0D_CID")) > 0
	lRet := .F.
EndIf
If lRet .And. !B0D->(FieldPos("B0D_TIPPRE")) > 0
	lRet := .F.
EndIf
If lRet .And. !B0D->(FieldPos("B0D_DATPRO")) > 0
	lRet := .F.
EndIf
If lRet .And. !B0D->(FieldPos("B0D_HORPRO")) > 0
	lRet := .F.
EndIf
If lRet .And. !BD7->(FieldPos("BD7_SALDO")) > 0
	lRet := .F.
EndIf

SIX->(DbSetOrder(1))
If !SIX->( MsSeek("BD7B") )
	lRet := .F.
EndIf

If !lRet
	MsgInfo("Ambiente precisa de atualização para executar a rotina!"+Chr(13)+Chr(10)+"Execute o compatibilizador UPDPLS43.","Informação")
EndIf

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustSX3  ºAutor  ³Microsiga           º Data ³  12/05/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX3
Local aArea := GetArea()

SX3->(DbSetOrder(2))
If SX3->(MsSeek("B0D_NUMSOL")) .And. SX3->X3_VALID != "Vazio() .Or. PLSINTHON(M->B0D_NUMSOL)"
	SX3->(Reclock("SX3",.F.))
	SX3->X3_VALID := "Vazio() .Or. PLSINTHON(M->B0D_NUMSOL)"
	SX3->(MsUnlock())
EndIf

SX3->(DbSetOrder(2))
If SX3->(MsSeek("B0E_DATPRO")) .and. SX3->X3_VISUAL == "V" .Or. Empty(SX3->X3_RELACAO)
	SX3->(Reclock("SX3",.F.))
	SX3->X3_VISUAL 	:= " "
	SX3->X3_RELACAO := "dDataBase"
	SX3->(MsUnlock())
EndIf

If SX3->(MsSeek("B0D_UFCONS")) .and. (SX3->X3_VISUAL == "V" .OR. alltrim(SX3->X3_F3) <> "12" )
	SX3->(Reclock("SX3",.F.))
	SX3->X3_VISUAL := "A"
	SX3->X3_F3	   := "12"
	SX3->(MsUnlock())
EndIf

SX3->(DbSetOrder(2))
If SX3->(MsSeek("B0D_RDAEXE")) .and. SX3->X3_VALID <> "Vazio() .Or. PLSINTHON(M->B0D_RDAEXE)"
	SX3->(Reclock("SX3",.F.))
	SX3->X3_VALID := "Vazio() .Or. PLSINTHON(M->B0D_RDAEXE)"
	SX3->(MsUnlock())
EndIf

SX3->(DbSetOrder(2))
If SX3->(MsSeek("B0E_CODPRO")) .And. SX3->X3_F3 != "B0EPLS"
	SX3->(Reclock("SX3",.F.))
	SX3->X3_F3 := "B0EPLS"
	SX3->(MsUnlock())
EndIf

SX3->(DbSetOrder(2))
If SX3->(MsSeek("B0E_VALOR")) .And. (!Empty(SX3->X3_VALID) .Or. !Empty(SX3->X3_OBRIGAT))
	SX3->(Reclock("SX3",.F.))
	SX3->X3_VALID   := ""
	SX3->X3_OBRIGAT := ""
	SX3->(MsUnlock())
EndIf

SX3->(DbSetOrder(2))
If SX3->(MsSeek("B0E_VIACES")) .And. SX3->X3_VALID != 'VAZIO() .Or. BGR->(ExistCpo("BGR",PlsIntPad()+M->B0E_VIACES,1))'
	SX3->(Reclock("SX3",.F.))
	SX3->X3_VALID := 'VAZIO() .Or. BGR->(ExistCpo("BGR",PlsIntPad()+M->B0E_VIACES,1))'
	SX3->(MsUnlock())
EndIf

SX3->(DbSetOrder(2))
If SX3->(MsSeek("B0E_TABTIS")) .And. SX3->X3_USADO != __X3_NAOUSADO
	SX3->(Reclock("SX3",.F.))
	SX3->X3_USADO := __X3_NAOUSADO
	SX3->(MsUnlock())
EndIf




RestArea(aArea)

Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustSXb  ºAutor  ³Microsiga           º Data ³  12/05/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSXB
Local aArea := GetArea()

SXB->(DbSetOrder(1))
If !SXB->(MsSeek("B0EPLS"))
	SXB->(Reclock("SXB",.T.))
	SXB->XB_ALIAS := "B0EPLS"
	SXB->XB_TIPO := "1"
	SXB->XB_SEQ := "01"
	SXB->XB_COLUNA := "RE"
	SXB->XB_DESCRI := "Tabela Padrao"
	SXB->XB_CONTEM := "BR8"
	SXB->(MsUnlock())

	SXB->(Reclock("SXB",.T.))
	SXB->XB_ALIAS := "B0EPLS"
	SXB->XB_TIPO := "2"
	SXB->XB_SEQ := "01"
	SXB->XB_COLUNA := "01"
	SXB->XB_DESCRI := "Descr. Procedimento "
	SXB->XB_CONTEM := "PLSPESPROC(M->B0E_CODPAD,.F.)"
	SXB->(MsUnlock())

	SXB->(Reclock("SXB",.T.))
	SXB->XB_ALIAS := "B0EPLS"
	SXB->XB_TIPO := "5"
	SXB->XB_SEQ := "01"
	SXB->XB_COLUNA := "01"
	SXB->XB_DESCRI := ""
	SXB->XB_CONTEM := "BR8_CODPSA"
	SXB->(MsUnlock())
EndIf


If SXB->(MsSeek("BGCPLS20101"))
	SXB->(DbGotop())
	If SXB->(MsSeek("BGCPLS"))
	    While !SXB->(Eof()) .and. SXB->XB_ALIAS== "BGCPLS"
			SXB->(Reclock("SXB",.F.))
			SXB->(DbDelete())
			SXB->(MsUnlock())
			SXB->(DbSkip())
		Enddo
	EndIf

	SXB->(Reclock("SXB",.T.))
	SXB->XB_ALIAS 	:= "BGCPLS"
	SXB->XB_TIPO 	:= "1"
	SXB->XB_SEQ 	:= "01"
	SXB->XB_COLUNA  := "DB"
	SXB->XB_DESCRI  := "Internacoes"
	SXB->XB_CONTEM  := "BE4"
	SXB->(MsUnlock())


	SXB->(Reclock("SXB",.T.))
	SXB->XB_ALIAS 	:= "BGCPLS"
	SXB->XB_TIPO 	:= "2"
	SXB->XB_SEQ 	:= "01"
	SXB->XB_COLUNA  := "02"
	SXB->XB_DESCRI  := "Internacoes"
	SXB->XB_CONTEM  := ""
	SXB->(MsUnlock())


	SXB->(Reclock("SXB",.T.))
	SXB->XB_ALIAS 	:= "BGCPLS"
	SXB->XB_TIPO 	:= "2"
	SXB->XB_SEQ 	:= "02"
	SXB->XB_COLUNA  := "04"
	SXB->XB_DESCRI  := "Matricula"
	SXB->XB_CONTEM  := ""
	SXB->(MsUnlock())


	SXB->(Reclock("SXB",.T.))
	SXB->XB_ALIAS 	:= "BGCPLS"
	SXB->XB_TIPO 	:= "2"
	SXB->XB_SEQ 	:= "03"
	SXB->XB_COLUNA  := "05"
	SXB->XB_DESCRI  := "Nome do Usuario"
	SXB->XB_CONTEM  := ""
	SXB->(MsUnlock())


	SXB->(Reclock("SXB",.T.))
	SXB->XB_ALIAS 	:= "BGCPLS"
	SXB->XB_TIPO 	:= "4"
	SXB->XB_SEQ 	:= "01"
	SXB->XB_COLUNA  := "01"
	SXB->XB_DESCRI  := "Numero da Internacao"
	SXB->XB_CONTEM  := "BE4->(BE4_CODOPE+'.'+BE4_ANOINT+'.'+BE4_MESINT+'-'+BE4_NUMINT)"
	SXB->(MsUnlock())


	SXB->(Reclock("SXB",.T.))
	SXB->XB_ALIAS 	:= "BGCPLS"
	SXB->XB_TIPO 	:= "4"
	SXB->XB_SEQ 	:= "01"
	SXB->XB_COLUNA  := "02"
	SXB->XB_DESCRI  := "Matricula do usuario"
	SXB->XB_CONTEM  := "BE4->(BE4_OPEUSR+'.'+BE4_CODEMP+'.'+BE4_MATRIC+'-'+BE4_TIPREG)"
	SXB->(MsUnlock())


	SXB->(Reclock("SXB",.T.))
	SXB->XB_ALIAS 	:= "BGCPLS"
	SXB->XB_TIPO 	:= "4"
	SXB->XB_SEQ 	:= "01"
	SXB->XB_COLUNA  := "03"
	SXB->XB_DESCRI  := "Nome do usuario"
	SXB->XB_CONTEM  := "Posicione('BA1',2,xFilial('BA1')+BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG),'BA1_NOMUSR')"
	SXB->(MsUnlock())


	SXB->(Reclock("SXB",.T.))
	SXB->XB_ALIAS 	:= "BGCPLS"
	SXB->XB_TIPO 	:= "4"
	SXB->XB_SEQ 	:= "01"
	SXB->XB_COLUNA  := "04"
	SXB->XB_DESCRI  := "Data"
	SXB->XB_CONTEM  := "BE4->BE4_DATPRO "
	SXB->(MsUnlock())


	SXB->(Reclock("SXB",.T.))
	SXB->XB_ALIAS 	:= "BGCPLS"
	SXB->XB_TIPO 	:= "4"
	SXB->XB_SEQ 	:= "02"
	SXB->XB_COLUNA  := "01"
	SXB->XB_DESCRI  := "Matricula do usuario"
	SXB->XB_CONTEM  := "BE4->(BE4_OPEUSR+'.'+BE4_CODEMP+'.'+BE4_MATRIC+'-'+BE4_TIPREG)"
	SXB->(MsUnlock())


	SXB->(Reclock("SXB",.T.))
	SXB->XB_ALIAS 	:= "BGCPLS"
	SXB->XB_TIPO 	:= "4"
	SXB->XB_SEQ 	:= "02"
	SXB->XB_COLUNA  := "02"
	SXB->XB_DESCRI  := "Numero da Internacao"
	SXB->XB_CONTEM  := "BE4->(BE4_CODOPE+'.'+BE4_ANOINT+'.'+BE4_MESINT+'-'+BE4_NUMINT)"
	SXB->(MsUnlock())


	SXB->(Reclock("SXB",.T.))
	SXB->XB_ALIAS 	:= "BGCPLS"
	SXB->XB_TIPO 	:= "4"
	SXB->XB_SEQ 	:= "02"
	SXB->XB_COLUNA  := "03"
	SXB->XB_DESCRI  := "Nome do usuario"
	SXB->XB_CONTEM  := "Posicione('BA1',2,xFilial('BA1')+BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG),'BA1_NOMUSR')"
	SXB->(MsUnlock())

	SXB->(Reclock("SXB",.T.))
	SXB->XB_ALIAS 	:= "BGCPLS"
	SXB->XB_TIPO 	:= "4"
	SXB->XB_SEQ 	:= "02"
	SXB->XB_COLUNA  := "04"
	SXB->XB_DESCRI  := "Data"
	SXB->XB_CONTEM  := "BE4->BE4_DATPRO"
	SXB->(MsUnlock())


	SXB->(Reclock("SXB",.T.))
	SXB->XB_ALIAS 	:= "BGCPLS"
	SXB->XB_TIPO 	:= "4"
	SXB->XB_SEQ 	:= "03"
	SXB->XB_COLUNA  := "01"
	SXB->XB_DESCRI  := "Nome do usuario"
	SXB->XB_CONTEM  := "Posicione('BA1',2,xFilial('BA1')+BE4->(BE4_OPEUSR+BE4_CODEMP+BE4_MATRIC+BE4_TIPREG),'BA1_NOMUSR')"
	SXB->(MsUnlock())


	SXB->(Reclock("SXB",.T.))
	SXB->XB_ALIAS 	:= "BGCPLS"
	SXB->XB_TIPO 	:= "4"
	SXB->XB_SEQ 	:= "03"
	SXB->XB_COLUNA  := "02"
	SXB->XB_DESCRI  := "Matric.do ususario"
	SXB->XB_CONTEM  := "BE4->(BE4_OPEUSR+'.'+BE4_CODEMP+'.'+BE4_MATRIC+'-'+BE4_TIPREG)"
	SXB->(MsUnlock())



	SXB->(Reclock("SXB",.T.))
	SXB->XB_ALIAS 	:= "BGCPLS"
	SXB->XB_TIPO 	:= "4"
	SXB->XB_SEQ 	:= "03"
	SXB->XB_COLUNA  := "03"
	SXB->XB_DESCRI  := "Numero da internacao"
	SXB->XB_CONTEM  := "BE4->(BE4_CODOPE+'.'+BE4_ANOINT+'.'+BE4_MESINT+'-'+BE4_NUMINT)"
	SXB->(MsUnlock())


	SXB->(Reclock("SXB",.T.))
	SXB->XB_ALIAS 	:= "BGCPLS"
	SXB->XB_TIPO 	:= "4"
	SXB->XB_SEQ 	:= "03"
	SXB->XB_COLUNA  := "04"
	SXB->XB_DESCRI  := "Data"
	SXB->XB_CONTEM  := "BE4->BE4_DATPRO"
	SXB->(MsUnlock())


	SXB->(Reclock("SXB",.T.))
	SXB->XB_ALIAS 	:= "BGCPLS"
	SXB->XB_TIPO 	:= "5"
	SXB->XB_SEQ 	:= "01"
	SXB->XB_COLUNA  := ""
	SXB->XB_DESCRI  := "Data"
	SXB->XB_CONTEM  := "BE4->(BE4_CODOPE+BE4_ANOINT+BE4_MESINT+BE4_NUMINT)"
	SXB->(MsUnlock())

	SXB->(Reclock("SXB",.T.))
	SXB->XB_ALIAS 	:= "BGCPLS"
	SXB->XB_TIPO 	:= "6"
	SXB->XB_SEQ 	:= "01"
	SXB->XB_COLUNA  := ""
	SXB->XB_DESCRI  := ""
	SXB->XB_CONTEM  := "@#PLS498fit()"
	SXB->(MsUnlock())
EndIf



RestArea(aArea)

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PlGHIB4B  ³ Autor ³ Everton M. Fernandes ³ Data ³ 11.03.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ 															  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function PlGHIB4B()
Return oBrwB4B



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSVLDB4B ³ Autor ³ TOTVS				 ³ Data ³ 14.10.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida a a Tabela B4B  										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

Function PLSVLDB4B()
Local lRet			:=.T.
Local nPosSequen := PLRETPOS("B4B_SEQUEN",OBRWB4B:AHEADER)
Local nPosGraupa := PLRETPOS("B4B_GRAUPA",OBRWB4B:AHEADER)
Local cSequen		:=M->B4B_SEQUEN
Local cGraupar	:=M->B4B_GRAUPA
Local j := 0
Local nRepete		:=0



For j:=1 to Len(oBrwB4B:aCols)
	If cSequen	== oBrwB4B:aCols[j,nPosSequen] .and.	cGraupar == oBrwB4B:aCols[j,nPosGraupa] 
		nRepete++
	Endif
Next j

If nRepete>0
	lRet	:=.F.
	MsgStop("Participação já inclusa para esse Executante ","Atenção")
Endif	

Return lRet