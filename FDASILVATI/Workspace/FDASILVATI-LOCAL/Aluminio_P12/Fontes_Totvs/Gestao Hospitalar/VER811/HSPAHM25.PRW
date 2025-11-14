#INCLUDE "hspahm25.ch"
#include "protheus.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHSPAHM25  บ Autor ณ Paulo Jose         บ Data ณ  30/11/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ GERA A AGENDA DOS BLOCOS                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HSPAHM25()
 Local nCntFor := 0
 Local oFont
 Local oAno
 Local cAno      := StrZero(Year(Date()),4)
 Local aMeses    := {}
 Local cMes      := " "
 Local oDlg      // Tem de ser local para que funcione com a tela de alteracao de Disponibilidade   cAlias, nReg, nOpc)
 Local bFS_M25	  := {|| INCLUI := .F., ALTERA := .T., LREFRESH := .T., LRESVALID := .T., LMODIFIED := .F., HS_AA3("GMD", RecNo(), 4)} // Chama a funcao AA3
 Local bKey_F4	  :=  SetKey( VK_F4, { || Eval(bFS_M25)} ) // inicializa a tecla F4
 Local aButtons  := {}
 Local cCond     := ""
 
 Private aDiasGer := {}
 Private oMeses
 Private oCalend
 Private aDiasDisp  := {.F., .F., .F., .F., .F., .F., .F., .F.}     //Dias da semana Disponibilidade
 Private aItensMar  := {}     //Itens Selecionado pela HS_MBrow
 Private aHorriosMar:= {}     //Horarios Selecionado pela HS_MBrow
 Private oGMJ, oGMG
 Private aCGMJ  := {}, aHGMJ  := {}, nUGMJ := 0
 Private oBtnGer, oBtnAju, oBtnExc, oBtnAno1, oBtnAno2
 Private cM25Opcao := ""

 //Adciona o bota na enchoicebar
 Aadd(aButtons	, {"edit_ocean", {|| Eval(bFS_M25)}, STR0036}) //"Facilitador p/ inclusao de itens no relacionamento" //"Disponibilidade Medica"
 
 aAdd( aMeses,  STR0002   )  //"JANEIRO"
 aAdd( aMeses,  STR0003   )  //"FEVEREIRO"
 aAdd( aMeses,  STR0004   )  //"MARCO"
 aAdd( aMeses,  STR0005   )  //"ABRIL"
 aAdd( aMeses,  STR0006   )  //"MAIO"
 aAdd( aMeses,  STR0007   )  //"JUNHO"
 aAdd( aMeses,  STR0008   )  //"JULHO"
 aAdd( aMeses,  STR0009   )  //"AGOSTO"
 aAdd( aMeses,  STR0010   )  //"SETEMBRO"
 aAdd( aMeses,  STR0011   )  //"OUTUBRO"                                                  
 aAdd( aMeses,  STR0012   )  //"NOVEMBRO"
 aAdd( aMeses,  STR0013   )  //"DEZEMBRO"
 
	cCond := "GMJ_CODDIS = '" + GMD->GMD_CODDIS + "' AND GMJ_DATAGE >= '" + DTOS(dDataBase) + "' AND GMJ_DATAGE <= '" + DToS(LastDay(dDataBase)) + "'"

 HS_BDados("GMJ", @aHGMJ, @aCGMJ, @nUGMJ, 3, "", cCond,,, "GMJ_CODDIS/GMJ_FILAGE/GMJ_DATAGE/GMJ_HORAGE/GMJ_TIPAGE/GMJ_STATUS",,,,,, .T.)

 DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0037) From 002,000 To 036, 099	Of oMainWnd //"Gerar horario"
  oGMD := HS_MBrow(oDlg, "GMD", {013, 003, 388, 070},,,,, "GMD_OK",, @aItensMar, "GMD_CODDIS",, .T.,, .T., ;
                   {"GMD_NOMCRM", "GMD_CODCRM", "GMD_CODDIS", "GMD_DESDIS", "GMD_HORINI", "GMD_HORFIM", "GMD_INTMAR", "GMD_QTENCX"}, "HS_VDisCB")
  oGMD:BDRAWSELECT := {|| aDiasGer := {}, FS_SeleBrw(.T.)}
  
  oCalend := MsCalend():New(120, 075, oDlg)
 
  @ 110,003 ListBox oMeses Var cMes Fields Header OemToAnsi(STR0014) Size 070,120 NoScroll Of oDlg Pixel //"Mes Atual"
  oMeses:SetArray(aMeses)
  oMeses:nAt     := Month(dDataBase)
  oMeses:bLine   := {|| {aMeses[oMeses:nAt]} }
  oMeses:bChange := {|| oCalend:dDiaAtu := FS_PriDia(Ctod("01/" + StrZero(oMeses:nAt, 2) + "/" + cAno)), oCalend:Refresh(), FS_SeleBrw(.T.)}
  oCalend:nHeight := 220
  oCalend:nWidth  := 280
  oCalend:BLDBLCLICK := {|| FS_SeleCal(oCalend:dDiaAtu)}
  oCalend:bChangeMes := {|| oCalend:dDiaIni := FS_PriDia(FirstDay(oCalend:dDiaAtu)), oMeses:nAt := Month(oCalend:dDiaAtu), cAno := StrZero(Year(oCalend:dDiaAtu), 4), oAno:Refresh(), oMeses:Refresh(), oCalend:Refresh(), FS_SeleBrw(.T.)}
 
  //Selecao do Ano
  @ 110,075 Button oBtnAno1 Prompt "<" Action (cAno := StrZero(Val(cAno) - 1, 4), oAno:Refresh(), FS_MaDeCal(oCalend:dDiaAtu, "L"), oCalend:dDiaAtu := Ctod("01/" + StrZero(oMeses:nAt, 2) + "/" + cAno), oCalend:Refresh(), FS_SeleBrw()) When .T. Size 009,010 Of oDlg Pixel
 
  @ 110,105 Button oBtnAno2 Prompt ">" Action (cAno := StrZero(Val(cAno) + 1, 4), oAno:Refresh(), FS_MaDeCal(oCalend:dDiaAtu, "L"), oCalend:dDiaAtu := Ctod("01/" + StrZero(oMeses:nAt, 2) + "/" + cAno), oCalend:Refresh(), FS_SeleBrw()) When .T. Size 009,010 Of oDlg Pixel
 
  @ 110,088 SAY oAno PROMPT OemToAnsi(cAno) OF oDlg SIZE 030,010 FONT oFont Pixel COLOR CLR_RED
 
   //Selecao atraves do Calendario
  oCalend:bChange := {|| cAno := StrZero(Year(oCalend:dDiaAtu), 4), oAno:Refresh(), oMeses:nAt := Month(oCalend:dDiaAtu), oMeses:Refresh()}
  oGMJ := MsNewGetDados():New(120, 218, 230, 390, 2,,,,,,,,,, oDlg, aHGMJ, aCGMJ)
 
  oBtnGer := tButton():New(242, 003, STR0015, oDlg, {|| FS_MntPerg("G")}, 50, 15,,,, .T.) //"Gerar horarios "
  oBtnAju := tButton():New(242, 070, STR0016, oDlg, {|| FS_MntPerg("I")}, 50, 15,,,, .T.) //"Indisponibiliza"
  oBtnExc := tButton():New(242, 140, STR0017, oDlg, {|| FS_MntPerg("E")}, 50, 15,,,, .T.) //"Ecluir horarios"
 ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg, {|| oDlg:End()}, {|| oDlg:End()},, aButtons)
 SetKey(VK_F4, { || Eval(bKey_F4)})
Return(Nil)
 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |FS_MntAge บ Autor ณ PAULO JOSE         บ Data ณ 06/12/04    บฑฑ
ฑฑบ          |Alteracao บ       ณ Daniel Peixoto     บ      ณ 24/05/06    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Monta rotina para gerar a agenda (GMJ)                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar  (Agenda Ambulatorial)                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_MntAge(dDataInicial, dDataFinal)
 Local aArea        := GetArea()
 Local lRet         := .T.
 Local lOkWhil      := .T.
 Local nDia         := 0
 Local nContFor     := 0
 Local nGMJ_OK      := aScan(aHGMJ, {| aVet | aVet[2] == "GMJ_OK    "})
 Local cCond        := ""
 Local nContForDias := 0
 Local cDispDias    := space(12)
 Local nDiaSem      := 0
 Local lFeriado     := .F.               
 Local nMesGer      := 0
 Local cCodDis      := ""
 Local dDataAtu     := ""
 Local dDataFin     := ""
 
 INCLUI := .T.
 
	//Verifica se ha dia da semana cadastrados(GM5) para esta Disponibilidade
	For nContFor := 1 To Len(aItensMar)
	
	 cCodDis := aItensMar[nContFor][1]
	 
 	If !FS_VldDis("GMG", 1, cCodDis)
 	 HS_MsgInf(OemtoAnsi(STR0018 + cCodDis), OemtoAnsi(STR0019), STR0038) //"Nao existem dias lancados para a disponibilidade: "###"Atencao" //"Rotina para gerar a agenda"
   Return(.F.)
 	EndIf
 	
 	If FS_HorGer(cCodDis, dDataInicial, dDataFinal)
 	 HS_MsgInf(OemtoAnsi(STR0035 + cCodDis), OemtoAnsi(STR0019), STR0038) //"Ja existem horarios gerados no periodo informado para a disponibilidade: "###"Atencao" //"Rotina para gerar a agenda"
   Return(.F.) 	
  Endif 
 Next nContFor

 oCalend:Disable()
 oMeses:Disable()

 //dDataInicial    := FS_PriDia(dDataInicial)
 oCalend:dDiaAtu := dDataInicial

 dDataFin := FirstDay(dDataFinal)
 dDataAtu := FirstDay(dDataInicial)

	For nContFor := 1 To Len(aItensMar)
	 cCodDis := aItensMar[nContFor][1]
		FS_LeDiaSe(cCodDis)   

		If len(aItensMar) > 1
		 aDiasGer := {}
		Endif 
		
		dData := dDataInicial
		While dData <= dDataFinal
   If aScan(aDiasGer, {| aDia | FirstDay(aDia) == FirstDay(dData) }) == 0
  		
    dDataAtu := FirstDay(dData)
    While dDataAtu == FirstDay(dData)
  		 nDiaSem  := Dow(dData)
  		 lFeriado := HS_IsFreeDay(dData)

	    If ( lFeriado .And. aDiasDisp[8] .And. aDiasDisp[nDiaSem] ) .Or. ; // Feriado
  		    (!lFeriado .And. aDiasDisp[nDiaSem])                            // Dias Normais
 	    If aScan(aDiasGer, dData) == 0
 		    aAdd(aDiasGer, dData)
  	   EndIf 
  	  EndIf 

 			 dData++
 			 If dData > dDataFinal
 			  Exit
 			 Endif 
	
    End
    
   Else    
    dData := LastDay(dData) + 1
   Endif
 	End	
 	//Percorre o Vetor de dias da Semana Selecionadas

  aDiasGer := aSort(aDiasGer)
	 For nContForDias := 1 To Len(aDiasGer)
	  If aDiasGer[nContForDias] >= dDataInicial .And. aDiasGer[nContForDias] <= dDataFinal
 	 	If !FS_VldDis("GMJ", 3, cFilAnt + cCodDis + DToS(aDiasGer[nContForDias])) //Verificar
	  		FS_GerAge(cCodDis, aDiasGer[nContForDias]) //Gera agenda (GMJ)
	  	Endif	
	 	EndIf
	 Next

 Next nContFor
 		
	FS_SeleBrw(.T.)
 oCalend:Enable()                                 
 oMeses:Enable()
 oBtnAju:Enable()
 oBtnExc:Enable()
 oBtnAno1:Enable()
 oBtnAno2:Enable()

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |FS_MaDeCalบ Autor ณ PAULO JOSE         บ Data ณ 14/12/04    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Marca ou Desmarca um dia no oCalend                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar  (Agenda Ambulatorial)                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ  dDataAtu                                                  บฑฑ
ฑฑบ          ณ         Data Atual                                         บฑฑ
ฑฑบ          ณ 	     cModo        												                            บฑฑ
ฑฑบ          ณ	       "S" = Marca todos os dias da semana                 บฑฑ
ฑฑบ          ณ        "D" = Marca dia do mes (1, ... , 31)                บฑฑ
ฑฑบ          ณ        "L" = Limpa Selecao                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_MaDeCal( dDataAtu, cModo, cChave)
 Local dLimpaSele := FirstDay(dDataAtu)
 Local nPosDia    := aScan(aDiasGer, dDataAtu)

 If cModo == "S" .Or. cModo == "SF"
 	If !(cChave == nil) .And. FS_VldDis("GMJ", 3, cChave) .And. ( dDataAtu >= dDataBase )
		 If cModo == "SF"
			 oCalend:addRestri( Day(dDataAtu), CLR_HGREEN, CLR_HGREEN )
			Else                                              
			 oCalend:addRestri( Day(dDataAtu), CLR_RED, CLR_RED )
			EndIf 
		Else
		 If cModo == "SF"
			 oCalend:addRestri( day(dDataAtu), CLR_GREEN, CLR_GREEN )
			Else 
			 oCalend:addRestri( day(dDataAtu), CLR_BLUE, CLR_BLUE )
			EndIf 
		EndIf
		
	 If nPosDia == 0
		 aAdd(aDiasGer, dDataAtu)
 	EndIf 
 ElseIf cModo == "D" .Or. cModo == "DF" //MARCA OU DESMARCA UM DIA
 	If nPosDia == 0
 	 If cModo == "DF"
 	  oCalend:addRestri( day( dDataAtu ), CLR_GREEN, CLR_GREEN )
 	 Else
 		 oCalend:addRestri( day( dDataAtu ), CLR_BLUE, CLR_BLUE   )
 		EndIf 
 		aAdd(aDiasGer, dDataAtu)
 	Else
 		If !(cChave == Nil)
 			If !FS_VldDis("GMJ", 3, cChave) //Se nao encontrar a Chave ( cFilRet + CODDISP + dDATA )
 				oCalend:addRestri(Day(dDataAtu), CLR_BLACK, CLR_WHITE)
 			EndIf
 		Else
 			oCalend:addRestri(Day(dDataAtu), CLR_BLACK, CLR_WHITE)
 		EndIf
 		
 		aDel(aDiasger, nPosDia)
 		aSize(aDiasGer, Len(aDiasGer) - 1)
 	EndIf
 	
 ElseIf cModo == "L"  //lIMPA OS DIAS LILECIONADOS ( LIMPA TUDO )
 	While Month(dLimpaSele) == Month(dDataAtu)
 		oCalend:addRestri(Day(dLimpaSele), CLR_BLACK, CLR_WHITE)
 		dLimpaSele := dLimpaSele + 1
 	End
 EndIf
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |FS_SeleCalบ Autor ณ PAULO JOSE         บ Data ณ 09/12/04    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Selecio os dias no calendario (oCalend)                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar  (Agenda Ambulatorial)                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_SeleCal( dData )
 Local lRet  := .T.
 Local cModo := IIF(HS_IsFreeDay(dData), "DF", "D")

 If FS_VldDis("GMJ", 3, cFilAnt + GMD->GMD_CODDIS + DTOS(oCalend:dDiaAtu))
 	FS_MaDeCal(dData, cModo, cFilAnt + GMD->GMD_CODDIS + DTOS(dData))
 	lRet := .F.
 Else
 	If dData < dDataBase
 		HS_MsgInf(OemtoAnsi(STR0020), OemtoAnsi(STR0019), STR0039) //"Nao pode ser selecionado um dia anterior ao dia de hoje." //"Selecionar os dias no calendario"
 		lRet := .F.
 	Else
 		FS_MaDeCal(dData, cModo)
 	EndIf
 EndIf
 
	cCond := "GMJ_FILIAL = '" + xFilial("GMJ") + "' AND GMJ_FILAGE = '" + cFilAnt + "' AND GMJ_CODDIS = '" + GMD->GMD_CODDIS + "' AND GMJ_DATAGE = '" + DTOS(oCalend:dDiaAtu) + "'"
 FS_AtuGetD(3, cFilAnt + GMD->GMD_CODDIS + DTOS(oCalend:dDiaAtu), cCond)
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |HS_VDisCB บ Autor ณ PAULO JOSE         บ Data ณ 16/12/04    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Le os dias da semana (GMD) cadastrados para a              บฑฑ
ฑฑบ          ณ disponibilidae                                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar  (Agenda Ambulatorial)                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function HS_VDisCB()
 Local lRet := .T.

 If !FS_VldDis("GMD", 1, GMD->GMD_CODDIS)
	 If Len(aItensMar) > 1
	 	HS_MsgInf(OemtoAnsi(STR0021), OemtoAnsi(STR0019), STR0040) //+cDispDias //"Nao Existe dias lan็ados para estas Disponibilidades " //"Dias da semana (GMD)cadastrados para a disponibilidade"
	 	lRet := .F.
	 EndIf
 EndIf
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |FS_SeleBrwบ Autor ณ PAULO JOSE         บ Data ณ 09/12/04    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Le os dias da semana (GMD) cadastrados para a              บฑฑ
ฑฑบ          ณ disponibilidae                                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar  (Agenda Ambulatorial)                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_SeleBrw(lLimpa) //cGMD_CODDIS
 Local ddata
 Local lRet  := .T.
 Local cCond := ""
 
 Default lLimpa := .F.
 
 //Data da oCalend deve ser sempre maior ou igual a Data Base do sistema
	dData           := FS_PriDia(FirstDay(oCalend:dDiaAtu))
 oCalend:dDiaAtu := dData
 
 If Len(aItensMar) == 0
 	FS_MaDeCal(oCalend:dDiaAtu, "L")
 	oCalend:Enable()
 	oMeses:Enable()
 	oBtnAju:Enable()
 	oBtnExc:Enable()
 	oBtnAno1:Enable()
 	oBtnAno2:Enable()
 ElseIf Len(aItensMar) == 1
 	FS_LeDiaSe(aItensMar[1][1])
 	oCalend:Enable()
 	oMeses:Enable()
 	oBtnAju:Enable()
 	oBtnExc:Enable()
 	oBtnAno1:Enable()
 	oBtnAno2:Enable()
  
 	If lLimpa
 	 FS_MaDeCal(oCalend:dDiaAtu, "L")
 	Endif 

		cCond := "GMJ_FILIAL = '" + xFilial("GMJ") + "' AND GMJ_FILAGE = '" + cFilAnt + "' AND GMJ_CODDIS = '" + GMD->GMD_CODDIS + "' AND GMJ_DATAGE >= '" + DTOS(oCalend:dDiaAtu) + "' AND GMJ_DATAGE <= '" + DToS(LastDay(oCalend:dDiaAtu)) + "'"
 	FS_AtuGetD(3, cFilAnt + aItensMar[1][1] + DTOS(oCalend:dDiaAtu), cCond)
 	
 	If aScan(aDiasGer, {| aDias | FirstDay(aDias) == FirstDay(dData)}) == 0
 	 While Month(dData) == Month(oCalend:dDiaAtu)

 	 	If aDiasDisp[Dow(ddata)] .Or. FS_VldDis("GMJ", 3, cFilAnt + aItensMar[1][1] + DToS(dData))
	 			FS_MaDeCal(ddata, IIF(HS_IsFreeDay(dData), "SF", "S"), cFilAnt + aItensMar[1][1] + DToS(dData))
 	 	EndIf
 		
  		dData++
  	End
  Else
   FS_MaDeArr(aDiasGer, cFilAnt + aItensMar[1][1], dData)
  EndIf	
 ElseIf Len(aItensMar) > 1
 	
 	FS_MaDeCal(oCalend:dDiaAtu, "L")

  If len(aCGMJ) > 0
   aCGMJ := {}
   oGMJ:SetArray(aCGMJ)
   oGMJ:oBrowse:Refresh()
  Endif 
 	
 	oCalend:Disable()
 	oMeses:Disable()
 	oBtnAju:Disable()
 	oBtnExc:Disable()
 	oBtnAno1:Disable()
 	oBtnAno2:Disable()
 EndIf
 
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |FS_AtuGetDบ Autor ณ PAULO JOSE         บ Data ณ 21/12/04    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Atualiza a MSNewGetDados com os dados da GMJ referente     บฑฑ
ฑฑบ          ณ          ao filtro                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParame   	ณ	cChave:  chave para pesquisa 																														บฑฑ
ฑฑบ										ณ	nOrd:		 	ordem para pesquisa     																										บฑฑ
ฑฑบ										ณ	cFiltro: Filtro																																												บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar  (Agenda Ambulatorial)                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_AtuGetD( nOrd, cChave, cFiltro )
 Local lRet := .T.
 
 aHGMJ := {}
 aCGMJ := {}
 nUGMJ := 0
 
 HS_BDados("GMJ", @aHGMJ, @aCGMJ, @nUGMJ, nOrd, cChave, cFiltro,,, "GMJ_CODDIS/GMJ_FILAGE/GMJ_DATAGE/GMJ_HORAGE/GMJ_TIPAGE/GMJ_STATUS",,,,,, .T.)
 
 oGMJ:SetArray(aCGMJ)
 oGMJ:oBrowse:Refresh()
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |FS_LeDiaSeบ Autor ณ PAULO JOSE         บ Data ณ 09/12/04    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Le os dias da semana (GMD) cadastrados para a              บฑฑ
ฑฑบ          ณ disponibilidae                                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar  (Agenda Ambulatorial)                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function FS_LeDiaSe( cGMD_CODDIS  )
 Local cAliasOld := Alias()
 Local lRet := .F.

	DBSelectArea("GMD")
 DBSetOrder(1)
	DBSeek(xFilial("GMD") + cGMD_CodDis)

 DBSelectArea("GMG")
 DBSetOrder(1)
 
 If DBSeek(xFilial("GMG") + cGMD_CODDIS)
 	aDiasDisp := {.F., .F., .F., .F., .F., .F., .F., .F.}
 	lRet := .T.
 	
 	//Carregar dias da Semana no vetor aDiasDisp
 	While (GMG->GMG_CODDIS == cGMD_CODDIS)
 		aDiasDisp[Val(GMG->GMG_DIASEM)] := .T.
 		DBSkip()
 	End
 EndIf
 
 DBSelectArea(cAliasOld)
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |FS_GerAge บ Autor ณ PAULO JOSE         บ Data ณ 06/12/04    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Gera horario na agenda (GMJ)                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar  (Agenda Ambulatorial)                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_GerAge( cGMD_CODDIS, dDataAge, cOp, aColsReg )
 Local cTipoAge    := space(01)
 Local nContaEcx   := 0
 Local cHoraInicial:= space(05)
 Local cHoraFinal  := space(05)
 Local cHoraAge    := space(05)
 Local lAchou      := .F.
 Local nContFor    := 0
 
 cOp   := IIF (cOp == Nil, "GER", cOp )
 aColsReg := IIF (aColsReg == Nil, {}, aColsReg )
 
 DbSelectArea("GMJ")
 DBSetOrder(1)
 
 cHoraAge := GMD->GMD_HORINI
 nContFor := 0
 cTipoAge := "0"      //Agendamento

 //Verifica se quantos encaixes ja foram usados
 For nContFor := 1 to len(aColsReg)
 	If aColsReg[ncontfor][3] = "1"
 		nContaEcx ++
 	EndIf
 Next
 
 //Repete enquanto hora de agendamento nao estiver vazia
 While !Empty(cHoraAge)
 	
 	If ( cOp == "AJU" ) .And. len(aColsReg) > 0
 		
 		lAchou := !(aScan(aColsReg, {| aVet | aVet[1]+aVet[2] == dtoc(dDataAge)+cHoraAge} ) = 0 )
 		
 	EndIf
 	
 	If !lAchou                         
 	 M->GMJ_CODAGE := HS_VSxeNum("GMJ", "M->GMJ_CODAGE", 1)
 	 ConfirmSx8()
 	 
 		Begin Transaction
 		 RecLock("GMJ", .T.)
 				GMJ->GMJ_FILIAL := xFilial("GMJ")
 		  GMJ->GMJ_FILAGE := cFilAnt
 		  GMJ->GMJ_CODAGE := M->GMJ_CODAGE
 		  GMJ->GMJ_LOCATE := GMD->GMD_LOCATE
 		  GMJ->GMJ_CODLOC := GMD->GMD_CODLOC
 		  GMJ->GMJ_CRMPRI := GMD->GMD_CODCRM  //CRM PRIORITARIO
 		  GMJ->GMJ_QUARTO := GMD->GMD_QUARTO
 		  GMJ->GMJ_DATAGE := dDataAge
 		  GMJ->GMJ_HORAGE := cHoraAge
 		  GMJ->GMJ_CODDIS := cGMD_CODDIS
 		  GMJ->GMJ_DATCAD := dDataBase
 		  GMJ->GMJ_HORCAD := TIME()
 		  GMJ->GMJ_STATUS := "0"
 		  GMJ->GMJ_LOGARQ := HS_LogArq()
 		 MsUnlock()
 		 ConfirmSx8()
 		End Transaction
 	EndIf
 	
 	//Cria novo Horario no GMJ
 	cHoraAge := FS_GerHor(cHoraAge , GMD->GMD_HORFIM , GMD->GMD_INTMAR)
 End
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |FS_GerHor บ Autor ณ PAULO JOSE         บ Data ณ 07/12/04    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Gera os horarios respeitando o intervalo de marcacao       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   | Gera e retorna a hora da marcacao                          บฑฑ
ฑฑบ          |	Quando HORAGE for maior que HORFIM retorna em branco      	บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar  (Agenda Ambulatorial)                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_GerHor( cHorIni, cHorFim, cIntMar )
 Local nHoraIni := Val(SubStr(cHorIni, 1, 2))
 Local nMinIni	 := Val(SubStr(cHorIni, 4, 2))
 Local nHoraInt := Val(SubStr(cIntMar, 1, 2))
 Local nMinInt	 := Val(SubStr(cIntMar, 4, 2))
 Local nHoraRet	:= nHoraIni + nHoraInt
 Local nMinRet	 := nMinIni + nMinInt

 If nMinRet > 60
 	nHoraRet += 1
 	nMinRet	:= nMinRet - 60
 EndIf

 If nMinRet == 60
 	nHoraRet += 1
 	nMinRet	:= 0
 EndIf

 cRet	:= StrZero(nHoraRet, 2) + ":" + StrZero(nMinRet, 2)
 
 If cRet < cHorIni .or. cRet > cHorFim 
 	cRet	:= " "
 EndIf 
Return(cRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |FS_VldDis บ Autor ณ PAULO JOSE         บ Data ณ 06/12/04    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Verifica se existe dias(gm4) para esta disponibilidade     บฑฑ
ฑฑบ          ณ Verifica se existe Disponibilidade e DatAge                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar  (Agenda Ambulatorial)                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_VldDis(cAlias, nOrd, cChave)
 Local cAliasOld := Alias()
 Local lRet := .F.

 DbSelectArea(cAlias)
 DBSetOrder(nOrd)
 If DbSeek(xFilial(cAlias) + cChave)
 	lRet := .T.
 Endif

 DbSelectArea(cAliasOld)
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |FS_HorGer บ Autor ณ Cibele Peria       บ Data ณ 29/11/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Verifica se ha horarios gerados na agenda para a disponibi-บฑฑ
ฑฑบ          ณ lidade, no periodo informado.                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_HorGer(cCodDis, dDtIni, dDtFin)      
 DbSelectArea("GMJ")
 DbSetOrder(3)
 DbSeek(xFilial("GMJ") + cFilAnt + cCodDis + DToS(dDtIni), .T.) 
Return((!EOF() .And. GMJ->GMJ_FILIAL == xFilial("GMJ") .And. GMJ->GMJ_FILAGE == cFilAnt .And. GMJ->GMJ_CODDIS == cCodDis .And. DToS(GMJ->GMJ_DATAGE) <= DTos(dDtFin)))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  |FS_MntPergบ Autor ณ PAULO JOSE         บ Data ณ 06/12/04    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Monta as Perguntas                                         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar  (Agenda Ambulatorial)                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_MntPerg(cOpPerg)
 Local dDataInicial := ctod("  /  /  ")
 Local dDataFinal   := ctod("  /  /  ")
 Local cCodCan      := ""
 Local aArea        := {}
 
 cM25Opcao := cOpPerg
 
 //Atualiza a data pre-selecionada das perguntas, para apresentar do primeiro ao ultimo dia do mes posicionado
 aArea := GetArea()
 DbSelectArea("SX1")
 DbSetOrder(1)
 DbSeek(IIF(cOpPerg == "I", "HSM25B02", "HSM25A01")) //Chave: Codigo do grupo + sequencia da pergunta
 RecLock("SX1", .F.)
  SX1->X1_CNT01 := DTOC(FirstDay(oCalend:dDiaAtu))
 MsUnlock()
 DbSkip()
 RecLock("SX1", .F.)
  SX1->X1_CNT01 := DTOC(LastDay(oCalend:dDiaAtu))
 MsUnlock()
 RestArea(aArea)

 If !Pergunte(IIf(cOpPerg == "I", "HSM25B", "HSM25A"), .T.)
 	Return(.F.)
 Else
  If cOpPerg == "I"	
   cCodCan      := MV_PAR01
   dDataInicial := MV_PAR02
   dDataFinal   := MV_PAR03
  Else                     
   dDataInicial := MV_PAR01
   dDataFinal   := MV_PAR02
  EndIf
 EndIf                           
 
 If cOpPerg =="G"
 	
 	MsgRun(STR0025,, {|| FS_MntAge(dDataInicial, dDataFinal)}) //Gera a Agenda. //"Aguarde, gerando horarios..."
 	
 ElseIf cOpPerg =="I"
 	
 	If     Len(aItensMar) == 1
 		FS_MntInd(dDataInicial, dDataFinal, cCodCan) //Indisponibiliza Horarios
 	ElseIf Len(aItensMar) > 1
 		HS_MsgInf(STR0026, STR0019, STR0038, ) //"Gera agenda medica." //"Selecionar apenas uma disponibilidade." "Atencao"
 	ElseIf Len(aItensMar) == 0
 		HS_MsgInf(STR0027, STR0019, STR0038, ) //"Gera agenda medica." //"Nao existe disponibilidade selecionada." "Atencao"
 	EndIf
 	
 ElseIf cOpPerg =="E"
 	
 	MsgRun(STR0028,, {|| FS_ExcluiH(dDataInicial, dDataFinal, aItensMar[1][1])}) //"Aguarde, excluindo horarios..."
 	
 EndIf
 
 Eval( oMeses:bChange )
Return(.T.)

Function HS_VldM25(cOpcao)
 Local lRet := .T.
 
 If cOpcao == "I"
  If     ReadVar() == "MV_PAR01" // Codigo do cancelamento
   If Empty(MV_PAR01)
	 		HS_MsgInf(STR0024, STR0019, STR0038) //"Gera agenda medica." //"Para esta operacao e necessario escolher um motivo de cancelamento." "Atencao"
	 		lRet := .F.
	 	EndIf	
  ElseIf ReadVar() == "MV_PAR02" // Data Inicial
   If !Empty(MV_PAR02) .And. !Empty(MV_PAR03) .And. MV_PAR02 > MV_PAR03
	 		HS_MsgInf(STR0023, STR0019, STR0038) //"Gera agenda medica." //"O data final nao pode ser menor que a inicial" "Atencao"
	 		lRet := .F.
	 	EndIf	
  ElseIf ReadVar() == "MV_PAR03" // Data Final
   If !Empty(MV_PAR02) .And. !Empty(MV_PAR03) .And. MV_PAR02 > MV_PAR03
	 		HS_MsgInf(STR0023, STR0019, STR0038) //"Gera agenda medica." //"O data final nao pode ser menor que a inicial" "Atencao"
	 		lRet := .F.
	 	EndIf	
  EndIf
 Else
  If     ReadVar() == "MV_PAR01" // Data Inicial
   If !Empty(MV_PAR01) .And. !Empty(MV_PAR02) .And. MV_PAR01 > MV_PAR02
	 		HS_MsgInf(STR0023, STR0019, STR0038) //"Gera agenda medica." //"O data final nao pode ser menor que a inicial""Atencao"
	 		lRet := .F.
	 	EndIf	
  ElseIf ReadVar() == "MV_PAR02" // Data Final
   If     Empty(MV_PAR02)
    HS_MsgInf(STR0022, STR0019, STR0038) //"Gera agenda medica." //"O data final nao pode estar branco." "Atencao"
	 		lRet := .F.
   ElseIf !Empty(MV_PAR01) .And. !Empty(MV_PAR02) .And. MV_PAR01 > MV_PAR02
	 		HS_MsgInf(STR0023, STR0019, STR0038) //"Gera agenda medica." //"O data final nao pode ser menor que a inicial""Atencao"
	 		lRet := .F.
	 	EndIf	
  EndIf
 EndIf
 
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_MntInd บ Autor ณ PAULO JOSE         บ Data ณ  20/10/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ FUNCAO QUE MANIPULA O SX1.                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function FS_MntInd(dDataInicial, dDataFinal, cCODCAN )
 Local lRet    := .T.
 Local aHInd   := {}
 Local aCInd   := {}
 Local nUInd   := 0
 Local nGMJ_OK := 0
 Local oGMJInd
 Local oDlgInd
 Local aItensInd
 Local cFiltro := ""
 Local cMarca  := ""

 If Empty(dDataInicial) .Or. dDataInicial < dDataBase
 	dDataInicial := oCalend:dDiaAtu
 	If dDataInicial < dDataBase
 		dDataInicial := dDataBase
 	EndIf
 EndIf
 
 If Empty(dDataFinal)
 	cMarca  := "IIf(GMJ->GMJ_STATUS == '2', 'LBTIK', 'LBNO')"
 Else
 	cFiltro := "AND GMJ_DATAGE <= '" + DToS(dDataFinal) + "'"
 	cMarca  := "'LBTIK'"
 EndIf
 
 cFiltro := "GMJ_CODDIS = '" + GMD->GMD_CODDIS + "' AND GMJ_DATAGE >= '" + DToS(dDataInicial) + "' " + cFiltro
 
 HS_BDados("GMJ", @aHInd, @aCInd, @nUInd, 3, "", cFiltro,,, "GMJ_CODDIS/GMJ_FILAGE/GMJ_DATAGE/GMJ_HORAGE/GMJ_TIPAGE/GMJ_CODAGE/GMJ_STATUS/GMJ_DESCAN", "GMJ->GMJ_STATUS == '1'",,, "GMJ_OK", cMarca, .T.)
 
 nGMJ_OK := aScan(aHInd, {| aVet | aVet[2] == "GMJ_OK    "})
 
 DEFINE MSDIALOG oDlgInd TITLE OemToAnsi(STR0029) From 010, 010 To 032, 090	Of oMainWnd //"Indisponibiliza horario."
  oGMJInd := MsNewGetDados():New(012, 001, 162, 290, 1,,,,,,,,,, oDlgInd , aHInd, aCInd)
  oGMJInd:oBrowse:BlDblClick := {|| FS_DblClk(oGMJInd, nGMJ_OK)}
 ACTIVATE MSDIALOG oDlgInd CENTERED ON INIT EnchoiceBar(oDlgInd, {|| FS_GrvInd(oGMJInd, cCODCAN) .And. oDlgInd:End()}, {|| oDlgInd:End()})
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_DblClk บ Autor ณPaulo jose          บ Data ณ  30/12/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Marca/Desmarca plano padrao do paciente                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Administracao Hospitalar                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_DblClk(oNewGetD, nCpoPosi)
 Local lRet := .T.

 If oNewGetD:aCols[oNewGetD:oBrowse:nAt, nCpoPosi] == "LBNO"
 	oNewGetD:aCols[oNewGetD:oBrowse:nAt, nCpoPosi] := "LBTIK"
 Else
 	oNewGetD:aCols[oNewGetD:oBrowse:nAt, nCpoPosi] := "LBNO"
 Endif

 oNewGetD:oBrowse:Refresh()
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_GrvInd บ Autor ณ PAULO JOSE         บ Data ณ  29/12/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ FUNCAO QUE MANIPULA O SX1.                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function FS_GrvInd(oNewGetD, cCODCAN)
 Local lRet        := .T.
 Local cAliasOld   := Alias()
 Local nContFor    := 0
 Local nGMJ_DATAGE := aScan(oNewGetD:aHeader, {| aVet | aVet[2] == "GMJ_DATAGE"} )
 Local nGMJ_HORAGE := aScan(oNewGetD:aHeader, {| aVet | aVet[2] == "GMJ_HORAGE"} )
 Local nGMJ_FILAGE := aScan(oNewGetD:aHeader, {| aVet | aVet[2] == "GMJ_FILAGE"} )
 Local nGMJ_STATUS := aScan(oNewGetD:aHeader, {| aVet | aVet[2] == "GMJ_STATUS"} )
 Local nGMJ_CODDIS := aScan(oNewGetD:aHeader, {| aVet | aVet[2] == "GMJ_CODDIS"} )
 Local nGMJ_CODAGE := aScan(oNewGetD:aHeader, {| aVet | aVet[2] == "GMJ_CODAGE"} )
 Local nGMJ_TIPAGE := aScan(oNewGetD:aHeader, {| aVet | aVet[2] == "GMJ_TIPAGE"} )
 Local nGMJ_OK     := aScan(oNewGetD:aHeader, {| aVet | aVet[2] == "GMJ_OK    "} )
 Local nGMJ_DESCAN := aScan(oNewGetD:aHeader, {| aVet | aVet[2] == "GMJ_DESCAN"} )

 DBSelectArea("GMJ")
 DBSetOrder(1)
 
 //Posiciona o no Registro que esta na matriz
 For nContFor := 1 to len( oNewGetD:aCols )
	 If DbSeek(xFilial("GMJ") + oNewGetD:aCols[nContFor][nGMJ_CODAGE])
	 	Begin Transaction
	 	 RecLock("GMJ", .F.)
	 	  If oNewGetD:aCols[nContFor][nGMJ_OK] == "LBTIK"
	 	  	GMJ->GMJ_STATUS := "2"
	 	  	GMJ->GMJ_MOTIVO := cCODCAN
	 	  ElseIf oNewGetD:aCols[nContFor][nGMJ_OK] == "LBNO"
	 	  	GMJ->GMJ_STATUS := "0"
	 	  	GMJ->GMJ_MOTIVO := ""
	 	  EndIf
	 	 MsUnlock()
	 	End Transaction
	 EndIf
 Next
 
 DBSelectArea(cAliasOld)
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFS_ExcluiHบ Autor ณ PAULO JOSE         บ Data ณ  29/12/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Exclui horarios da GMJ                                     บฑฑ
ฑฑบ          ณ Desde que nao exista nenhum horario agendado               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Hospitalar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function FS_ExcluiH(dDataInicial, dDataFinal, cCODDIS)
 Local aRecNoGMJ   := {}
 Local nContFor    := 0
 Local lOcupado    := .F.
 
 If Empty(cCODDIS)
 	HS_MsgInf(STR0031, STR0019, STR0038)  //"Gera agenda medica." //"Na existe dados para essa operacao." "Atencao"
 	Return(.F.)
 Endif	
 
	DbSelectArea("GMJ")
 DBSetOrder(3)
 DbSeek(xFilial("GMJ") + cFilAnt + cCodDis + DtoS(dDataInicial), .T.)  // SoftSeek ligado
 
 While !Eof() .And. GMJ->GMJ_FILIAL == xFilial("GMJ") .And. GMJ->GMJ_FILAGE == cFilAnt .And. ;
                     GMJ->GMJ_CODDIS == cCodDis .And. DTOS(GMJ->GMJ_DATAGE) <= DtoS(dDataFinal)
  If GMJ->GMJ_STATUS == "1"
   lOcupado := .T.
   Exit
  Endif
  aAdd(aRecNoGMJ, RecNo())
  DbSkip()
 End  
 		
 If lOcupado
		HS_MsgInf(STR0030 , STR0019, STR0038)   //"Gera agenda medica." //"Nao pode excluir, pois ja existe horarios agendados." "Atencao"
		Return(.F.)
	Endif	

	DbSelectArea("GMJ")
	Begin Transaction
	For nContFor := 1 to len(aRecNOGMJ)
	 DbGoTo(aRecNoGMJ[nContFor])
	 RecLock("GMJ", .F., .T.)
 	 DbDelete()
		MsUnlock()
	Next
	End Transaction
	
	cCond :=  "GMJ_FILIAL = '" + xFilial("GMJ") + "' AND GMJ_FILAGE = '" + cFilAnt + "' AND GMJ_CODDIS = '" + cCodDis + "' AND GMJ_DATAGE >= '" + DToS(dDataInicial) + "' AND GMJ_DATAGE <= '" + DToS(dDataFinal) + "'"
 FS_AtuGetD(3, cFilAnt + cCodDis + DToS(dDataInicial), cCond)
 
Return(.T.)

Static Function FS_PriDia(dData)
//Return(IIF(dData < dDataBase, dDataBase, dData))
Return(IIF(FirstDay(dData)==FirstDay(dDataBase), dDataBase, FirstDay(dData)))

Static Function FS_MaDeArr(aDias, cChave, dData)
 Local nDia := 0, nDiaIni := 0
 
 aSort(aDias)                 
 nDiaIni := aScan(aDias, {| dDia | FirstDay(dDia) == FirstDay(dData)})
 
 For nDia := nDiaIni To Len(aDias)
  If aDias[nDia] > LastDay(dData)
   Exit
  EndIf 
 
  If !Empty(aDias[nDia])
   If !(cChave == nil) .And. FS_VldDis("GMJ", 3, cChave + DToS(aDias[nDia]))
 	  If HS_IsFreeDay(aDias[nDia])
 	 	 oCalend:addRestri( Day(aDias[nDia]), CLR_HGREEN, CLR_HGREEN )
 	 	Else                                              
 	 	 oCalend:addRestri( Day(aDias[nDia]), CLR_RED, CLR_RED )
 	 	EndIf 
 	 Else
 	  If HS_IsFreeDay(aDias[nDia])
 	 	 oCalend:addRestri( Day(aDias[nDia]), CLR_GREEN, CLR_GREEN )
 	 	Else 
 	 	 oCalend:addRestri( Day(aDias[nDia]), CLR_BLUE, CLR_BLUE )
 	 	EndIf 
		 EndIf
		EndIf 
 Next 
Return(Nil)
