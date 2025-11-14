#Include "Protheus.Ch"
#Include "ApWizard.Ch"
#Include "ISAMQry.Ch"

Static __cArqLog := ""
Static __nCodTip := ""
Static __nHdlLog := Nil

Static __nConImp := 0
Static __aTxtPan := {}
Static __aColImp := {}
Static __aLayImp := {}

Static __aArqAli := {}
Static __aPrgImp := {}
Static __aTitImp := {}
Static __aArqImp := {}
Static __aArqLay := {}
Static __aArqFil := {}

Function SMExpLay
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada do Programa     									   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aIteCmb 	:= {"E=Exportação"} //"E=Exportação"###
Local aJson     := SmSysGet("SMEXPLAY")

Private cArqCfg	:= SPACE(254)
Private cDirAtu	:= SPACE(254)
Private cCmbOpt	:= "1"

If !Empty(aJson)
	aJson := SmGetJsonObj(aJson)
	cCmbOpt := Padr(aJson[#"CMBOPT"], 1)
	cArqCfg := Padr(aJson[#"ARQCFG"], 254)
	cDirAtu := Padr(aJson[#"DIRATU"], 254)
	FWFreeObj(aJson)
EndIf

DEFINE MSDIALOG oDlg FROM 102,98  TO 230,584 TITLE "Exportação de dados com layout" PIXEL  //"SmallERP" //"Exportação de dados"

	oCmbOption			:= TSay():New(5,5,{||"Tipo: "},oDlg,,,,,,.t.,,,55,10) //"Tipo: "
	oCmbOption			:=	TComboBox():New(5,65,{|u|if(PCount()>0,cCmbOpt:=u,cCmbOpt)},aIteCmb,175,10,oDlg,,,,,,.T.,,,,,,,,,)
	oCmbOption:cName	:= 	"CMB_TABLE"
	oCmbOption:bChange 	:=	{||onCmbOptionChange(oDlg,cCmbOpt)}
        
	oLblArq			:= TSay():New(20,5,{||"Arquivo Configuracao: "},oDlg,,,,,,.t.,,,55,10) //"Arquivo Configuracao: "
	oGetArq			:= TGet():New(20,65,bSetGet(cArqCfg),oDlg,150,10,,/*"<{ValidFunc}>"*/,,,,,,.t.,,,/*<{uWhen}>*/,,,,/*<lReadOnly*/)
	oGetArq:cName	:= "GET_DIRETORIO"
	oBtnArq 		:=  TButton():New(20,220,"...",oDlg,{||cArqCfg := cGetArq()}/*<{uAction}>*/,20,12,,,,.t.,,,, /*<{WhenFunc}>*/,/*<{uValid}>*/)		        

	oLblDir			:= TSay():New(35,5,{||"Local de Gravação: "},oDlg,,,,,,.t.,,,50,10) //"Local de Gravação: "
	oGetDir			:= TGet():New(35,65,bSetGet(cDirAtu),oDlg,150,10,,/*"<{ValidFunc}>"*/,,,,,,.t.,,,/*<{uWhen}>*/,,,,/*<lReadOnly*/)
	oGetDir:cName	:= "GET_DIRETORIO"
	oBtnDir 		:=  TButton():New(35,220,"...",oDlg,{||cDirAtu := cGetDir()}/*<{uAction}>*/,20,12,,,,.t.,,,, /*<{WhenFunc}>*/,/*<{uValid}>*/)		

	//Botoes
	TBtnBmp2():New(100,415,30,30,"OK",,, ,{|Self| Processa({||FTelPar(oDlg)}) },oDlg,,/*{uWhen}*/)
	TBtnBmp2():New(100,450,30,30,"CANCEL",,, ,{|Self|oDlg:End()},oDlg,,/*{uWhen}*/)		

ACTIVATE MSDIALOG oDlg CENTERED

Return


Static Function FTelPar
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada do Programa     									   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aParBox := {}
Local aRetPar := {}
Local nHdlCfg := 0
Local nConLst := 0
Local aJson

__nCodTip := cCmbOpt    
//Devo zerar os arrays pois do contrário haverá cumulatividade dos processos anteriores .
__nConImp := 0
__aTxtPan := {}
__aColImp := {}
__aLayImp := {}
__aArqAli := {}
__aPrgImp := {}
__aTitImp := {}
__aArqImp := {}
__aArqLay := {}
__aArqFil := {}

If ! File(cArqCfg) .or. Empty(cArqCfg) 
	MsgStop("Arquivo nao encontrado!")   
	Return  
EndIf

FT_fUse(cArqCfg)
FT_fGoTop()

aAdd(__aTxtPan, "")

While ! FT_fEOF()
       
    cLinAtu := "{" + FT_fReadLn() + "}"
	aLinAtu := &(cLinAtu)
	
	If (__nCodTip=="I" ) .And. Len(aLinAtu) <> 4
	   FT_fSkip() 
	   Loop
	EndIf

	If (__nCodTip=="E" ) .And. Len(aLinAtu) <> 5
	   FT_fSkip() 
	   Loop
	EndIf
	
	aAdd(__aArqAli, "")	
	aAdd(__aTxtPan, "")
	aAdd(__aTitImp, "")
	aAdd(__aPrgImp, "")
	aAdd(__aArqImp, "")
	aAdd(__aArqLay, "")
	aAdd(__aArqFil, "")		

	__nConImp += 1
	__aArqAli[Len(__aArqAli)] := AllTrim(aLinAtu[1])	
	__aTxtPan[Len(__aTxtPan)] := AllTrim(aLinAtu[2])
	__aTitImp[Len(__aTitImp)] := AllTrim(aLinAtu[2])
	__aPrgImp[Len(__aPrgImp)] := AllTrim(aLinAtu[3])
	__aArqLay[Len(__aArqLay)] := AllTrim(aLinAtu[4])
	If (__nCodTip=="E" )
		__aArqFil[Len(__aArqFil)] := AllTrim(aLinAtu[5])	
	EndIf
	
   FT_fSkip()
EndDo

FT_fUse()

aAdd(__aTxtPan, "")

If (__nCodTip=="E" )
	__aTxtPan[1] := "O objetivo desta rotina é auxiliar o usuário no processo de exportação dos dados." + CRLF
Else
	__aTxtPan[1] := "O objetivo desta rotina é auxiliar o usuário no processo de importaçao dos dados." + CRLF
EndIf
__aTxtPan[1] += "" + CRLF
If (__nCodTip=="E" )
	__aTxtPan[1] += "Nas proximas telas, verificar se o layout confere, utilizar a tela de Preview." + CRLF
Else
	__aTxtPan[1] += "Nas proximas telas, escolher o arquivo de texto correspondente ao requerido, " + CRLF
	__aTxtPan[1] += "para verificar se o layout confere, utilizar a tela de Preview." + CRLF
EndIf
__aTxtPan[1] += "" + CRLF
__aTxtPan[1] += "Em qualquer momento, voce podera cancelar o processo."

If (__nCodTip=="E" )
	__aTxtPan[Len(__aTxtPan)] := "O assistente concluiu com sucesso todos os passos para a exportação "
Else
	__aTxtPan[Len(__aTxtPan)] := "O assistente concluiu com sucesso todos os passos para a importaçao "
EndIf
__aTxtPan[Len(__aTxtPan)] += "dos arquivos texto."
__aTxtPan[Len(__aTxtPan)] += "" + CRLF
__aTxtPan[Len(__aTxtPan)] += "O processo seráo iniciado após a confirmação desta tela."

FCarLay()

If (Len(__aLayImp) > 0)
	aJson   := Array(#)
	aJson[#"CMBOPT"] := cCmbOpt
	aJson[#"ARQCFG"] := cArqCfg
	aJson[#"DIRATU"] := cDirAtu
	SmSysSet("SMEXPLAY", SmObj2Json(aJson))
	FWFreeObj(aJson)

	If ! FTelWiz(__aArqImp)
		Return
	EndIf
	
	FTelPro()
Else
	Help("NAOLAY",2,"Layout inválido ou não encontrado","Verificar Layout")
EndIf

Return .T.



Static Function FCarLay
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada do Programa     									   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local aColTmp := {}
Local aLayTmp := {}

Local cLinAtu := ""
Local aLinAtu := {}
Local cArqLay := ""

Local nConLay := 0
Local lLayOk  := .T.

For nConLay := 1 To Len(__aArqLay)
	cArqLay := __aArqLay[nConLay]
	lLayOk  := .T.
	
	aColTmp := {}
	aLayTmp := {}
	
	If ! File(cArqLay)
		Loop
	EndIf

	FT_fUse(cArqLay)
	FT_fGoTop()

	While ! FT_fEOF()
	       
	   cLinAtu := "{" + FT_fReadLn() + "}"
	   aLinAtu := &(cLinAtu)
	   
		If Len(aLinAtu) <> 4
			lLayOk  := .F.

		   FT_fSkip()
		   Loop
		EndIf

		aAdd(aLayTmp, aClone(aLinAtu))

	   FT_fSkip()
	EndDo

	FT_fUse()
   
	If lLayOk
		aEval(aLayTmp, {|xAux| aAdd(aColTmp, xAux[1])})
		aAdd(__aLayImp, aClone(aLayTmp))
		aAdd(__aColImp, aClone(aColTmp))
	EndIf
Next nConLay

Return

Static Function FTelWiz(aArqImp)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada do Programa     									   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local oDlgWiz, oPanWiz

Local aTxtImp := Array(__nConImp)
Local aLstImp := Array(__nConImp)
Local aArrImp := Array(__nConImp, 1)
Local aArrTmp := {}

Local cPanMsg := IIf (__nCodTip=="E","Somente será gerado arquivos do tipo '.txt'","Somente será possível selecionar arquivos do tipo '.txt'")
Local cArqExp := ""

Local nConPan := 0
Local nConLay := 0
Local nConImp := 0

Local bLinLst := ""
Local cLinLst := ""

Local lExeOk  := .T.

nConPan ++

//Cria diretório
MakeDir2("\SAMPLES\ARQSCONFIG\EXPORTACAO\")
For nConImp := 1 To __nConImp
	If (__nCodTip=="E")
		aArrTmp := Array(Len(__aLayImp[nConImp]))
		FPopArr(__aArqAli[nConImp], @aArrTmp,__aLayImp[nConImp]) 
	    cDirAtu	:= RTrim(cDirAtu)
		If !Empty(AllTrim(cDirAtu)) 
			IIf (substr(cDirAtu, len(cDirAtu),len(cDirAtu)) $ "\/",,IIf (IsSrvUnix(),cDirAtu:= cDirAtu +"/",cDirAtu:= cDirAtu +"\")) //Windows ou Linux
	   		cArqExp := cDirAtu+__aArqAli[nConImp]+"_EXP.TXT"
		Else
			cArqExp := "\SAMPLES\ARQSCONFIG\EXPORTACAO\"+__aArqAli[nConImp]+"_EXP.TXT"
		EndIf
		aArqImp[nConImp] := cArqExp
	Else
		aArrTmp := Array(Len(__aLayImp[nConImp]))
		aFill(aArrTmp, "")
	EndIf
	aArrImp[nConImp, 1] := aClone(aArrTmp)
Next

//lExeOk := .F.
//Define Wizard oDlgWiz Title IIf(__nCodTip=="E","Exportação Dados","Importacao Dados") ;
//		Header "Tela de Boas Vindas" ;
//		Message "Passo " + StrZero(nConPan, 2) + " de " + StrZero(Len(__aTxtPan), 2) ;
//		Text __aTxtPan[nConPan];
//		Next {||.T.} ;
//		Finish {|| .T. } ;
//		Panel
//
//	For nConImp := 1 To __nConImp
//		nConPan ++
//		Create Panel oDlgWiz ;
//			Header IIf(__nCodTip=="E","Verifique o caminho que será gravado o arquivo texto para ","Informe o arquivo texto para ") + __aTxtPan[nConPan]  ;
//			Message CRLF+"Passo " + StrZero(nConPan, 2) + " de " + StrZero(Len(__aTxtPan), 2) + " - " + cPanMsg ;
//			Back {|| .T. } ;
//			Next {|| .T. } ;
//			Finish {|| .F. } ;
//			Panel
//		oPanWiz := oDlgWiz:GetPanel(nConPan)
//		
//		aLstImp[nConImp] := TWBrowse():New(025,008,245,105,,__aColImp[nConImp],,oPanWiz,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
//		aLstImp[nConImp]:SetArray(aArrImp[nConImp])
//		aLstImp[nConImp]:bLine := &(FBusLin("aArrImp[" + AllTrim(Str(nConImp)) + "]", "aLstImp[" + AllTrim(Str(nConImp)) + "]", __aLayImp[nConImp]))
//
//		@ 010, 008 MsGet aTxtImp[nConImp] Var aArqImp[nConImp] Size 155, 08  Pixel Of oPanWiz
//		@ 010, 165 Button "..." Size 010, 08 When IIf(__nCodTip=="E",.F.,.T.) Action (FBusFil(@aTxtImp[oDlgWiz:nPanel - 1], @aArqImp[oDlgWiz:nPanel - 1], @aLstImp[oDlgWiz:nPanel - 1], __aLayImp[oDlgWiz:nPanel - 1], @aArrImp[oDlgWiz:nPanel - 1]), ;
//																		aLstImp[oDlgWiz:nPanel - 1]:SetArray(aArrImp[oDlgWiz:nPanel - 1]), ;
//																		aLstImp[oDlgWiz:nPanel - 1]:bLine := &(FBusLin("aArrImp[" + AllTrim(Str(oDlgWiz:nPanel - 1)) + "]", "aLstImp[" + AllTrim(Str(oDlgWiz:nPanel - 1)) + "]", __aLayImp[oDlgWiz:nPanel - 1])), ;
//																		aLstImp[oDlgWiz:nPanel - 1]:Refresh())  Pixel Of oPanWiz
//
//     	bTxtBlo := &("{|u| IIf(PCount() > 0, aArqImp[" + AllTrim(Str(nConImp)) + "] := U, aArqImp[" + AllTrim(Str(nConImp)) + "])}") 
//     	
//		aTxtImp[nConImp]:bSetGet := bTxtBlo
//		aTxtImp[nConImp]:Disable()
//   Next
//	   
//   //Fim
//	nConPan ++
//	Create Panel oDlgWiz ;
//		Header "Final do Wizard" ;
//		Message "Passo " + StrZero(nConPan, 2) + " de " + StrZero(Len(__aTxtPan), 2) ;
//		Back {|| .T.} ;
//		Next {|| .F.} ;
//		Finish {|| lExeOk  := .T., .T.} ;
//		Panel
//	oPanWiz := oDlgWiz:GetPanel(nConPan)
// 		
//	@ 010,010 Get oTxtPaF Var __aTxtPan[nConPan] Memo Size 270, 115 ReadOnly Pixel Of oPanWiz
//
//Activate Wizard oDlgWiz Center

Return lExeOk


Static Function FBusLin(cArrLay, cObjLst, aArrLay)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca linha de bloco do ListBox								   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local bLinLst := ""
Local nConLay := 0
Local cLinLst := ""

aEval(aArrLay, {|| nConLay ++, cLinLst += cArrLay + "[" + cObjLst + ":nAt," + AllTrim(Str(nConLay)) + "],"})

cLinLst := Left(cLinLst, Len(cLinLst) - 1)
bLinLst := "{|| {" + cLinLst + "}}"

Return (bLinLst)



Static Function FBusFil(oArqTxt, cArqTxt, oLstPre, aArrLay, aArrLst)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca arquivo texto         								   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local aArrIte := {}

Local nHdlTxt := 0
Local nTamFil := 0
Local nBytLid := 0
Local cBufLid := ""

Local nConLin := 1
Local nConLay := 0
Local cLinAtu := ""

aArrLst := {}

cArqTxt := Upper(cGetFile("TXT (DOS) |*.TXT",OemToAnsi("Abrir Arquivo...")))
oArqTxt:Refresh()

If Empty(cArqTxt)
	oArqTxt:Refresh()
	aAdd(aArrLst, Array(Len(aArrLay)))
   Return
EndIf

nHdlTxt := fOpen(cArqTxt,0)

If nHdlTxt == -1
	MsgStop("Arquivo nao pode ser aberto!")

	cArqTxt := ""
	oArqTxt:Refresh()
	aAdd(aArrLst, Array(Len(aArrLay)))
   Return
EndIf

fClose(nHdlTxt)

FT_fUse(cArqTxt)
FT_fGoTop()
FT_fSkip()

While !FT_fEOF()  .And. nConLin <= 30
	cLinAtu := FT_fReadLn()
   aArrIte := {}
   
	For nConLay := 1 To Len(aArrLay)
		aAdd(aArrIte, SubStr(cLinAtu, aArrLay[nConLay, 2], aArrLay[nConLay, 3]))
	Next
	
	aAdd(aArrLst, aClone(aArrIte))

	nConLin ++
	FT_fSkip()
End

FT_fUse()

If Len(aArrLst) == 0
	aAdd(aArrLst, Array(Len(aArrLay)))
EndIf

Return Nil


Static Function FTelPro
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tela de Processamento On-Line  								   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local nConImp := 0

Private oDlgTel, oBtnOK, oBtnLog

Private aBitExe := Array(__nConImp)
Private aSayExe := Array(__nConImp)
Private aMenExe := aClone(__aTitImp)
Private aMtrExe := Array(__nConImp)
Private aVlrMtr := Array(__nConImp)

Private cMenAgu := " Aguarde..."
Private cMenOk  := " Ok!"
Private cMenRes := " Ok com avisos!"
Private cMenCan := " Erro!"

aFill(aVlrMtr, 0)
               
Define MsDialog oDlgTel Title IIf(__nCodTip=="E","Processando Exportação...","Processando Importacao...") From 000, 000 To 050 + __nConImp * 25, 420 Pixel

For nConImp := 1 To __nConImp
	@ 000 + nConImp * 10, 010 BitMap aBitExe[nConImp] Resname "BR_PRETO"	Size 8,8  Pixel Of oDlgTel
	@ 001 + nConImp * 10, 105 Meter aMtrExe[nConImp]  Var aVlrMtr[nConImp]  TOTAL 1000	Size 100, 05 OF oDlgTel Update Pixel
	
	bBloSay := &("{|| aMenExe[" + StrZero(nConImp,3) + "]}")
  	aSayExe[nConImp] := TSay():New(000 + nConImp * 10, 020,bBloSay,oDlgTel,,,.F., .F., .F., .T.,,,,, .F., .F., .F., .F., .F. )
Next nConImp

nConImp := 1

Define SButton Type 05 From 015 + __nConImp * 10, 145 Action WinExec("NOTEPAD " + __cArqLog) Object oBtnLog 
Define SButton Type 01 From 015 + __nConImp * 10, 175 Action oDlgTel:End()    Object oBtnOK

oBtnLog:Disable()
oBtnOK:Disable()

oDlgTel:bStart := {|| FExePro(), oBtnLog:Enable(), oBtnOK:Enable()}

Activate MsDialog oDlgTel Centered

Return



Static Function FExePro()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa as importaçoes      								   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cRetFun := "2"
Local nConImp

If (__nCodTip=="E")
	__cArqLog := cDirAtu+"EXPORTA_TXT_" + DToS(Date()) + "_" + StrTran(Time(), ":", "") + ".LOG"
Else
	__cArqLog := cDirAtu+"IMPORTA_TXT_" + DToS(Date()) + "_" + StrTran(Time(), ":", "") + ".LOG"
EndIf

For nConImp := 1 To __nConImp
	aBitExe[nConImp]:cResName := "BR_AZUL"
	aMenExe[nConImp] := __aTitImp[nConImp] + cMenAgu

	aSayExe[nConImp]:Refresh()
	oDlgTel:Refresh()
	
	AutoPorLog("|")
    
	If (__nCodTip=="E")
		FExpTxt(__aArqAli[nConImp], __aArqImp[nConImp], __aPrgImp[nConImp], __aLayImp[nConImp], @cRetFun, nConImp,Iif(Empty(AllTrim(__aArqFil[nConImp])),"",""+AllTrim(__aArqFil[nConImp])+""))
	Else
		FImpTxt(__aArqImp[nConImp], __aPrgImp[nConImp], __aLayImp[nConImp], @cRetFun, nConImp)	
	Endif
	
	If cRetFun == "1"
		aBitExe[nConImp]:cResName := "BR_VERMELHO"
		aMenExe[nConImp] := __aTitImp[nConImp] + cMenCan
	ElseIf cRetFun == "2"
		aBitExe[nConImp]:cResName := "BR_AMARELO"
		aMenExe[nConImp] := __aTitImp[nConImp] + cMenRes
	ElseIf cRetFun == "3"
		aBitExe[nConImp]:cResName := "BR_VERDE"
		aMenExe[nConImp] := __aTitImp[nConImp] + cMenOk
	EndIf

	aSayExe[nConImp]:Refresh()
	oDlgTel:Refresh()
Next nConImp

Return



Static Function FImpTxt(cArqTxt, cFunImp, aArrLay, cRetFun, nConImp)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento do arquivo Txt      							   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local nHdlTxt := fOpen(cArqTxt,0)
Local nTamFil := 0
Local nBytLid := 0
Local cBufLid := ""
Local nConMem := 0

Local bFunImp := &("{|wAux, xAux, yAux| " + cFunImp + "(wAux, xAux, yAux)}")

Private lMsErroAuto := .F.

If nHdlTxt == -1 //.Or. cRetFun == "1"
	AutoPorLog("| Arquivo de Importacao para " + __aTitImp[nConImp] + " nao encontrado.")
	AutoPorLog("|")
	
	cRetFun := "1"
   Return
EndIf

AutoPorLog("|")
AutoPorLog("|-- Iniciando Importacao do Arquivo " + cArqTxt + "...")
AutoPorLog("|-- Data: " + DToC(Date()) + " - Hora: " + Time())
AutoPorLog("|")

fClose(nHdlTxt)

FT_fUse(cArqTxt)
FT_fGoTop()
FT_fSkip()

aMtrExe[nConImp]:nTotal := FT_FLastRec()
aVlrMtr[nConImp] += 1
aMtrExe[nConImp]:Set(aVlrMtr[nConImp])
aMtrExe[nConImp]:Refresh()

If ! FindFunction(cFunImp)
	AutoPorLog("| Programa de importacao " + cFunImp + " nao encontrado.")
	AutoPorLog("|")
	
	cRetFun := "1"
Else
	cRetFun := Eval(bFunImp, cBufLid, aArrLay, nConImp)
EndIf


If ValType(cRetFun) == "L"
	AutoPorLog("| Programa de importacao " + cFunImp + " nao parametrizado corretamente.")
	AutoPorLog("|")
	
	cRetFun := "1"
EndIf

FT_fUse()

AutoPorLog("|-- Processo Finalizado ")
AutoPorLog("|-- Data: " + DToC(Date()) + " - Hora: " + Time())
AutoPorLog("|")

Return


Static Function FExpTxt(cArqAli, cArqTxt, cFunImp, aArrLay, cRetFun, nConImp, cArqFil)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento do arquivo Txt      							   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//Local nHdlTxt := fCreate(cArqTxt,0)
Local nTamFil := 0
Local nBytLid := 0
Local cBufLid := ""
Local nConMem := 0

Local bFunImp := &("{|vAux, wAux, xAux, yAux, zAux, kAux| " + cFunImp + "(vAux, wAux, xAux, yAux, zAux, kAux)}")

AutoPorLog("|")
AutoPorLog("|-- Iniciando Exportação do Arquivo " + cArqTxt + "...")
AutoPorLog("|-- Data: " + DToC(Date()) + " - Hora: " + Time())
AutoPorLog("|")

aMtrExe[nConImp]:nTotal := FT_FLastRec()
aVlrMtr[nConImp] += 1
aMtrExe[nConImp]:Set(aVlrMtr[nConImp])
aMtrExe[nConImp]:Refresh()

If ! FindFunction(cFunImp)
	AutoPorLog("| Programa de exportação " + cFunImp + " nao encontrado.")
	AutoPorLog("|")
	
	cRetFun := "1"
Else
	cRetFun := Eval(bFunImp, cArqAli, cBufLid, aArrLay, nConImp, cArqTxt, cArqFil)
EndIf

If ValType(cRetFun) == "L"
	AutoPorLog("| Programa de exportação " + cFunImp + " nao parametrizado corretamente.")
	AutoPorLog("|")
	
	cRetFun := "1"
EndIf

//FT_fUse()

AutoPorLog("|-- Processo Finalizado ")
AutoPorLog("|-- Data: " + DToC(Date()) + " - Hora: " + Time())
AutoPorLog("|")

Return


Function AutoPorLog(cLogErr, lRetVal)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera Log Automatico             							   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cBufTxt := Space(1000000)

If __nHdlLog == NIL
   If (__nHdlLog := FCreate(__cArqLog, 0)) == -1
      Return
   EndIf
Else
   If (__nHdlLog := FOpen(__cArqLog, 2)) == -1
      Return
   EndIf
EndIf

FSeek(__nHdlLog,0,2)
FWrite(__nHdlLog, cLogErr + CRLF)
FClose(__nHdlLog)

Return



Static Function FVisLog(cLogTmp)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Estorna o Servico               							   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local oDlgLog
Local cMemLog
Local cNewFil := ""
Local cMskFil := "Arquivos Texto (*.txt) |*.txt|"
Local oFntLog 

If Empty(cLogTmp)
   Return
EndIf

Define Font oFntLog  Name "Courier New"  Size 5,0

cMemLog := MemoRead(cLogTmp)

Define MsDialog oDlgLog  Title cLogTmp  From 003, 000 To 340,417  Pixel
       
@ 005, 0005 Get oMemLog  Var cMemLog Memo Size 200,145 Of oDlgLog Pixel 
oMemLog:bRClicked := {|| AllwaysTrue()}
oMemLog:oFont     := oFntLog

Define SButton Type 01 From 153, 175 Action oDlgLog:End() Enable
Define SButton Type 13 From 153, 145 Action (cNewFil := cGetFile(cMskFil, "Salvar Como"), IIf(cNewFil == "", .T., MemoWrite(cNewFil, cMemLog))) Enable

Activate MsDialog oDlgLog Center

Return



Static Function FPopArr(cArqAli,aArrTmp,aLayExp)

Local bBloLay
Local cAliExp := cArqAli
Local nNumReg := 0
Local nxI     := 0

(cAliExp)->(dbGoTop())
While (cAliExp)->( ! EoF() )

    nNumReg++
	
	//Somente o primeiro registro da tabela    
    If nNumReg > 1
		Exit    
    EndIf
	                            	
	For nxI := 1 To Len(aLayExp)
		If At("_", aLayExp[nxI][1]) > 0
			aArrTmp[nxI] := &((cAliExp)+"->"+(aLayExp[nxI][1]))		
		Else
			aArrTmp[nxI] := aLayExp[nxI][4]
		Endif
 		bBloLay := aLayExp[nxI, 4]	
 		If ! Empty(bBloLay)
	 		aArrTmp[nxI] := Eval(&bBloLay, aArrTmp[nxI])
	 	EndIf		
	Next nxI	
	
	(cAliExp)->(dbSkip())
EndDo

Return

Static function cGetDir()
	local cDirAtu := cGetFile("","Seleciona o local para gravação",0,"",.T.,GETF_RETDIRECTORY+GETF_LOCALHARD+GETF_LOCALFLOPPY) 
return cDirAtu	
                
Static function cGetArq()
	local cArqCfg := cGetFile("Arquivos CFG | *.CFG | Todos os Arquivos | *.* |",OemToAnsi("Abrir Arquivo..."),,,.T.,GETF_LOCALHARD+GETF_LOCALFLOPPY)
return cArqCfg	
