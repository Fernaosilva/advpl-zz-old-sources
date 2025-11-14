#xcommand DEFAULT <uVar1> := <uVal1> ;
      [, <uVarN> := <uValN> ] => ;
    <uVar1> := If( <uVar1> == nil, <uVal1>, <uVar1> ) ;;
   [ <uVarN> := If( <uVarN> == nil, <uValN>, <uVarN> ); ]

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTPLTST    บAutor  ณCarlos A. Gomes Jr. บ Data ณ  10/17/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao de teste de compilacao.                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP7 - Templates. Uso Interno apenas.                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function TPLAlias

//lMsHelpAuto := .T.
MsApp():New('SIGATST') 
oApp:CreateEnv() 
oApp:bMainInit:= {|| MsgRun("Configurando ambiente...","Aguarde...",{|| RpcSetEnv("99","01"), }),T_MUDAALIAS(),Final("TERMINO NORMAL")} 
__lInternet := .T.
lMsFinalAuto := .F.
oApp:lMenu:= .F. 
oApp:lShortCut:= .F. 
oApp:lMessageBar:= .F. 
oApp:cModDesc:= 'SIGATST' 
oApp:RunApp()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMudaAlias บAutor  ณCarlos A. Gomes Jr. บ Data ณ  10/17/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Realiza a mudanca de alias em fontes e nos SX principais.  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function MudaAlias

Local oSay1, oGet1, oBmt3, oBmt4, oGrp2, oMtl, oBmt1, oBmt2
Local aAlias    := {}
Local ni        := 0
Local nHdl      := 0
Local cDir      := "C:\AP7\RdMake\*.pr*" + Space(60)
Local aDir      := {}
Local lCont     := .F.
Local aColsBkp  := {}
Local aExp      := {}

Private oChk1,oChk2,oChk3
Private lRepla  := .T.
Private lRepla2 := .T.
Private lRepla3 := .T.
Private lRepla4 := .T.
Private aHeader := {}
Private aCols   := {}

Aadd(aHeader,{"DE","TMP_DE","@!",10,0,"!Empty(M->TMP_DE)",,"C",,"V",,,,,,,})
Aadd(aHeader,{"Para","TMP_PARA","@!",10,0,"!Empty(M->TMP_PARA)",,"C",,"V",,,,,,,})
AAdd(aCols,{Space(10),Space(10),.F.})

DEFINE MSDIALOG oDlg TITLE "Ferramenta de Trocas de Alias." FROM 000,000 TO 220,450 PIXEL

oSay1 := IW_Say(005,002,"Caminho",,,,,)
oGet1 := IW_Edit(004,030,cDir,"@!",150,10,,,,,,{|x| Iif(PCount()>0,cDir := x,cDir)} )
oGrp2 := TGroup():New(__DlgHeight(oDlg)/4,002,__DlgHeight(oDlg),__DlgWidth(oDlg)-2," Alias que serใo trocados ",,,,.t.)
oMtl  := IW_MultiLine(__DlgHeight(oDlg)/4+8,004,__DlgHeight(oDlg)-2,(__DlgWidth(oDlg)/3),.T.,.T.,{|| aCols[Len(aCols),3].Or.(!Empty(aCols[Len(aCols),1]).And.!Empty(aCols[Len(aCols),2])) },)
oBmt1 := SButton():New(003,__DlgWidth(oDlg)-33, 14, {|| cDir := cGetFile("RdMakes |*.Pr*|","Escolha o diret๓rio e a mascara ou arquivo.",0,"C:\",.T.,GETF_LOCALFLOPPY+GETF_LOCALHARD) },,)
oBmt6 := SButton():New(__DlgHeight(oDlg)-78,__DlgWidth(oDlg)-33, 15, {|| aColsBkp:=AClone(aCols),aExp:=GeraExp(),VisuExp(aExp),aCols := {},aCols:=AClone(aColsBkp) },,)
oBmt5 := SButton():New(__DlgHeight(oDlg)-63,__DlgWidth(oDlg)-33, 13, {|| oDlg:End() },,)
oBmt3 := SButton():New(__DlgHeight(oDlg)-48,__DlgWidth(oDlg)-33, 4, {|| ImpaTxt(cGetFile("Arquivos Texto |*.Txt|","Escolha o arquivo a ser importado.",0,"C:\",.T.,GETF_LOCALFLOPPY+GETF_LOCALHARD)) },,)
oBmt3 := SButton():New(__DlgHeight(oDlg)-33,__DlgWidth(oDlg)-33, 1, {|| lCont := .T., oDlg:End() },,)
oBmt2 := SButton():New(__DlgHeight(oDlg)-18,__DlgWidth(oDlg)-33, 2, {|| oDlg:End() },,)
oChk1 := TCheckBox():New(040,080,"Gera Mem๓ria de Campos.",{|u| If(PCount()>0,lRepla:=u,lRepla) },oDlg,90,8)
oChk2 := TCheckBox():New(055,080,"Executa Replace nas Bases.",{|u| If(PCount()>0,lRepla2:=u,lRepla2) },oDlg,90,8)
oChk3 := TCheckBox():New(070,080,"Executa Replace nos Fontes.",{|u| If(PCount()>0,lRepla3:=u,lRepla3) },oDlg,90,8)
oChk4 := TCheckBox():New(085,080,"Executa Apend nas Bases.",{|u| If(PCount()>0,lRepla4:=u,lRepla4) },oDlg,90,8)

ACTIVATE MSDIALOG oDlg CENTERED

aDir  := Directory(cDir)
lCont := lCont .And. AScan(aCols, {|x| !x[3] } ) > 0 .And. (Len(aDir) > 0 .Or. !lRepla3)

If !lCont
	MsgStop("O Processo foi encerrado!")
	Return
EndIf

If lRepla
	aExp := GeraExp()
EndIF

If Len(aExp) == 0
	MsgAlert("Ocorreu uma falha, verifique campos a serem substituidos.")
	Return
EndIf

If lRepla2
	MsgRun("Aguarde atualizando SX2, SX3 E SINDEX.","",{|| ReplX3(aExp) })
EndIf

If lRepla3
	AEval(aDir,{|x,y| FileRepla(Substr(cDir,1,RAT("\",cDir))+x[1],aExp,x[2]) })
EndIf

If lRepla4
	MsgRun("Apendando Bases.","",{|| ReplBases(aExp) })
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFileRepla บAutor  ณCarlos A. Gomes Jr. บ Data ณ  10/17/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao para troca de expressoes em fontes e arquivos.       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static  Function FileRepla(cFName,aExp,nTamFile)

Local nRead    := fOpen(cFName)
Local cFile    := ""
Local n2       := 0
Local nWrite   := 0

DEFAULT nTamfile := FSeek(nRead,0,2)

cFile    := Space(ntamfile)

FSeek(nRead,0,0)
FRead(nRead,@cFile,nTamfile)
FClose(nRead)

Processa({|| FRAux(aExp,@cFile,nTamFile) },"Processando arquivo "+cFName)

nWrite := fCreate(cFName)
FWrite(nWrite,cFile,Len(cFile))
FClose(nWrite)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFRAux     บAutor  ณCarlos A. Gomes Jr. บ Data ณ  10/17/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao auxiliar a FileRepla. Utilizada para regua.         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FRAux(aExp,cFile,nTamFile)
Local cFileTmp := ""

ProcRegua(Len(aExp))

For n3 := 1 To Len(aExp)
	IncProc("Trocando "+aExp[n3,1]+" por "+aExp[n3,2])
	Do While (nPos := AT(AllTrim(aExp[n3,1]),UPPER(cFile))) > 0
		cFileTMP := Substr(cFile,1,nPos-1)+AllTrim(aExp[n3,2])+Substr(cFile,nPos+Len(AllTrim(aExp[n3,1])))
		cFile    := cFileTMP
	EndDo
Next

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณImpaTxt   บAutor  ณCarlos A. Gomes Jr. บ Data ณ  10/27/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Importa TXT com os alias a serem trocados separados pelo   บฑฑ
ฑฑบ          ณ sinal de igual. Ex.: SZ1=LE1                               บฑฑ
ฑฑบ          ณ                      SZ2=LE2                               บฑฑ
ฑฑบ          ณ                      SZ3=LE3                               บฑฑ
ฑฑบ          ณ                      SZ4=LE4                               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ImpaTxt(cTxArq)
Local nTxt     := fOpen(cTxArq)
Local nTamfile := FSeek(nTxt,0,2)
Local cFile    := Space(ntamfile)
Local ni       := 0

FSeek(nTxt,0,0)
FRead(nTxt,@cFile,nTamfile)
FClose(nTxt)
aCols := {}

Do While  (ni := AT("=",cFile)) > 0
	AAdd(aCols, {Substr(cFile,ni-3,3), Substr(cFile,ni+1,3), .F.} )
	cFile := Substr(cFile,ni+1)
EndDo

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ReplX3   บAutor  ณCarlos A. Gomes Jr. บ Data ณ  10/17/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo de ajuste dos SX's                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ReplX3(aExp)
Local ni      := 0
Local n2      := 0
Local n3      := 0
Local cIndice := ""
Local cNWInd  := ""
Local aCampos := {}
Local lGrava  := .T.
Local nPVal   := 0
Local nPValUs := 0
Local nPRel   := 0
Local nPWhen  := 0
Local nPIBrw  := 0
Local cOrdem  := ""

DbSelectArea("SX3")
aCampos := DbStruct()
nPVal   := AScan(aCampos,{|x| Upper(AllTrim(x[1])) == "X3_VALID"   })
nPValUs := AScan(aCampos,{|x| Upper(AllTrim(x[1])) == "X3_VLDUSER" })
nPRel   := AScan(aCampos,{|x| Upper(AllTrim(x[1])) == "X3_RELACAO" })
nPWhen  := AScan(aCampos,{|x| Upper(AllTrim(x[1])) == "X3_WHEN"    })
nPIBrw  := AScan(aCampos,{|x| Upper(AllTrim(x[1])) == "X3_INIBRW"  })

For ni := 1 To Len(aExp)

	If Len(AllTrim(aExp[ni][1])) > 3

		DbSelectArea("SX3")
		DbSetOrder(2)
		aCampos := DbStruct()
		If DbSeek(AllTrim(aExp[ni,1]))
			AEval(aCampos,{|x,y| x[2] := GetMacro(x[1]) })
			lGrava := DbSeek(IIf("USERLG" $ AllTrim(aExp[ni,2]),LEFT(AllTrim(aExp[ni,2]),8)+RIGHT(AllTrim(aExp[ni,1]),2),AllTrim(aExp[ni,2])))
			RecLock("SX3",!lGrava)
			AEval(aCampos,{|x,y| PutMacro(x[1],x[2]) })
			SX3->X3_CAMPO    := IIf("USERLG" $ AllTrim(aExp[ni,2]),LEFT(AllTrim(aExp[ni,2]),8)+RIGHT(AllTrim(aExp[ni,1]),2),AllTrim(aExp[ni,2]))
			SX3->X3_ARQUIVO  := AllTrim(Left(aExp[ni,2],3))
			If nPVal > 0 .And. Len(AllTrim(aCampos[nPVal][2])) > 0
				AEVal(aExp,{|x,y| If(UPPER(AllTrim(x[1]))$UPPER(aCampos[nPVal][2]) , aCampos[nPVal][2]:=TrocAT(aCampos[nPVal][2],x[1],x[2]) , ) })
				SX3->X3_VALID := aCampos[nPVal][2]
			EndIF
			If nPValUs > 0 .And. Len(AllTrim(aCampos[nPValUs][2])) > 0
				AEVal(aExp,{|x,y| If(UPPER(AllTrim(x[1]))$UPPER(aCampos[nPValUs][2]),aCampos[nPValUs][2]:=TrocAT(aCampos[nPValUs][2],x[1],x[2]),) })
				SX3->X3_VLDUSER := aCampos[nPValUs][2]
			EndIF
			If nPRel > 0 .And. Len(AllTrim(aCampos[nPRel][2])) > 0
				AEVal(aExp,{|x,y| If(UPPER(AllTrim(x[1]))$UPPER(aCampos[nPRel][2]),aCampos[nPRel][2]:=TrocAT(aCampos[nPRel][2],x[1],x[2]),) })
				SX3->X3_RELACAO := aCampos[nPRel][2]
			EndIF
			If nPWhen > 0 .And. Len(AllTrim(aCampos[nPWhen][2])) > 0
				AEVal(aExp,{|x,y| If(UPPER(AllTrim(x[1]))$UPPER(aCampos[nPWhen][2]),aCampos[nPWhen][2]:=TrocAT(aCampos[nPWhen][2],x[1],x[2]),) })
				SX3->X3_WHEN := aCampos[nPWhen][2]
			EndIF
			If nPIBrw > 0 .And. Len(AllTrim(aCampos[nPIBrw][2])) > 0
				AEVal(aExp,{|x,y| If(UPPER(AllTrim(x[1]))$UPPER(aCampos[nPIBrw][2]),aCampos[nPIBrw][2]:=TrocAT(aCampos[nPIBrw][2],x[1],x[2]),) })
				SX3->X3_INIBRW := aCampos[nPIBrw][2]
			EndIF
			MsUnLock()
		EndIf
	Else
		DbSelectArea("SX2")
		aCampos := DbStruct()
		DbSetOrder(1)
		If DbSeek(AllTrim(aExp[ni,1]))
			AEval(aCampos,{|x,y| x[2] := GetMacro(x[1]) })
			lGrava := DbSeek(AllTrim(aExp[ni,2]))
			RecLock("SX2",!lGrava)
			AEval(aCampos,{|x,y| PutMacro(x[1],x[2]) })
			SX2->X2_CHAVE   := AllTrim(aExp[ni,2])
			SX2->X2_ARQUIVO := AllTrim(aExp[ni,2])+"990"
			MsUnLock()
		EndIf

		DbSelectArea("SIX")
		aCampos := DbStruct()
		DbSetOrder(1)
		If DbSeek(AllTrim(aExp[ni,1]))
			Do While !Eof() .And. SIX->INDICE == AllTrim(aExp[ni,1])
				cIndice := SIX->CHAVE
				cOrdem  := SIX->ORDEM
				Do While (n2 := AT("+",cIndice)) > 0
					cNWInd  += IIf((n3:=AScan(aExp,{|x| AllTrim(x[1]) == AllTrim(Substr(cIndice,1,n2-1)) }))>0,aExp[n3][2]+"+",AllTrim(Substr(cIndice,1,n2)))
					cIndice := Substr(cIndice,n2+1)
				EndDo
				cNWInd += IIf((n3:=AScan(aExp,{|x| AllTrim(x[1]) == AllTrim(cIndice) }))>0,aExp[n3][2],AllTrim(cIndice))		
				AEval(aCampos,{|x,y| x[2] := GetMacro(x[1]) })
				lGrava := DbSeek(AllTrim(aExp[ni,2])+cOrdem)
				RecLock("SIX",!lGrava)
				AEval(aCampos,{|x,y| PutMacro(x[1],x[2]) })
				SIX->INDICE  := AllTrim(aExp[ni,2])
				SIX->CHAVE   := cNWInd
				MsUnLock()
				cNWInd := ""
				DbSeek(AllTrim(aExp[ni,1])+cOrdem)
				DbSkip()
			EndDo
		EndIf

	EndIf

Next

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGeraExp   บAutor  ณCarlos A. Gomes Jr. บ Data ณ  10/21/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera vetor com as expressoes que serao alteradas.           บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function GeraExp()
Local aExp    := {}
Local ni      := 0

DbSelectArea("SX3")
DbSetOrder(1)

For ni := 1 To Len(aCols)
	SX3->(DbSeek(AllTrim(aCols[ni,1])))
	AAdd(aExp,{AllTrim(aCols[ni,1]),AllTrim(aCols[ni,2]),"V"})
	Do While AllTrim(X3_ARQUIVO) == AllTrim(aCols[ni,1]) .And. !Eof()
		AAdd(aExp,{AllTrim(X3_CAMPO),AllTrim(aCols[ni,2]+Substr(X3_CAMPO,AT("_",X3_CAMPO),7)),X3_CONTEXT} )
		DbSkip()
	EndDo
Next

Return aExp

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVisuExp   บAutor  ณCarlos A. Gomes Jr. บ Data ณ  10/21/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Tela de visualizacao das expressoes que serao alteradas.   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function VisuExp(aExp)
Local oMtlExp
Local oDlg2

lRepla := .F.
oChk1:lReadOnly := .T.
aCols := {}
AEval(aExp,{|x,y| AAdd(aCols,{AllTrim(x[1]),AllTrim(x[2]),.F.}) })

DEFINE MSDIALOG oDlg2 TITLE "Ferramenta de Trocas de Alias." FROM 000,000 TO 150,200 PIXEL
oMtlExp  := IW_MultiLine(002,002,__DlgHeight(oDlg2)-2,__DlgWidth(oDlg2)-2,.T.,.T.,{|| aCols[Len(aCols),3].Or.(!Empty(aCols[Len(aCols),1]).And.!Empty(aCols[Len(aCols),2])) },)
ACTIVATE MSDIALOG oDlg2 CENTERED

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReplBases บAutor  ณCarlos A. Gomes Jr. บ Data ณ  10/21/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Reliza o Append da base Teste para a Base Template.        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ReplBases(aExp)
Local ni       := 0
Local cAliasD  := ""
Local cAliasP  := ""
Local aComando := {}

For ni := 1 To Len(aExp)
	If Len(AllTrim(aExp[ni,1])) <= 3
		If ni > 1
			DbSelectArea(cAliasD)
			DbGoTop()
			Do While !Eof()
				RecLock(cAliasP,.T.)
				AEval(aComando,{|x,y| &x })
				MsUnLock()
				DbSelectArea(cAliasD)
				DbSkip()
			EndDo
			aComando := {}
		EndIf
		cAliasD := AllTrim(aExp[ni,1])
		cAliasP := AllTrim(aExp[ni,2])
	ElseIf aExp[ni,3] != "V"
		AAdd(aComando, cAliasP + "->" + IIf("USERLG" $ AllTrim(aExp[ni,2]),LEFT(AllTrim(aExp[ni,2]),8)+RIGHT(AllTrim(aExp[ni,1]),2),AllTrim(aExp[ni,2])) + " := " + cAliasD + "->" + AllTrim(aExp[ni,1]) )
	EndIf
Next
If Len(aComando) > 0
	DbSelectArea(cAliasD)
	DbGoTop()
	Do While !Eof()
		RecLock(cAliasP,.T.)
		AEval(aComando,{|x,y| &x })
		MsUnLock()
		DbSelectArea(cAliasD)
		DbSkip()
	EndDo
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTrocAT    บAutor  ณCarlos A. Gomes Jr. บ Data ณ  10/27/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณProcura na expressao   informacao e substitui por outra     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function TrocAT(cExp,cTroq,cPor)
Local ni := 0
Local nT := LEN(cTroq)

Do While (ni := AT(cTroq,UPPER(cExp))) > 0
	cExp := IIf(ni == 1,cPor+Substr(cExp,nT+1),Substr(cExp,1,ni-1) + UPPER(cPor) + Substr(cExp,ni+nT))
EndDo

Return cExp

Static Function GetMacro(cExp)
Return &cExp

Static Function PutMacro(cExp1,cExp2)
&cExp1 := cExp2
Return
