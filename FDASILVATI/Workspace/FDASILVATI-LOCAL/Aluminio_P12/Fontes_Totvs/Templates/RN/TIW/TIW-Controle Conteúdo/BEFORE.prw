#include "APWizard.ch"

/*----------------------------------------------------------------------------//
!short: Default parameters management */

#xcommand DEFAULT <uVar1> := <uVal1> ;
      [, <uVarN> := <uValN> ] => ;
    <uVar1> := If( <uVar1> == nil, <uVal1>, <uVar1> ) ;;
   [ <uVarN> := If( <uVarN> == nil, <uValN>, <uVarN> ); ]

#define CRLF Chr(13)+Chr(10)

STATIC __ErrorInfo := ''


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ SIGATIW	³ Autor ³ Guilherme C. Leal     ³ Data ³ 20021022 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ SIGATIW Advanced for Windows								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Copyright (c) 2002 MICROSIGA Ltda.	All rights reserved	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function P_TIWCFG(cPath,cFiles)

ErrorBlock( {|e| TIWError(e) } )
 
BEGIN SEQUENCE

MsApp():New('SIGATIW') 
oApp:CreateEnv() 
//oApp:bMainInit:= {||MsgRun("Configurando ambiente...","Aguarde...",{|| RpcSetEnv("01","01") }),TCFGTIW(),Final("TERMINO NORMAL")} 
oApp:bMainInit:= {|| TIWApply(cPath,cFiles),Final('Termino Normal') }
__lInternet := .F.
lMsFinalAuto := .F.
oApp:lMenu:= .F. 
oApp:lShortCut:= .F. 
oApp:lMessageBar:= .F. 
oApp:cModDesc:= 'SIGATIW' 
oApp:RunApp()
 
//RECOVER 
 
END SEQUENCE
 
Qout("Error ["+__ErrorInfo+"]")
PutTPLMessage(-1,"Ocorreu um erro durante a aplicação do TIW")
Final("Ocorreu um erro durante a aplicação do TIW") 

Return 
 
//------------------------------------- 
 
Function TIWError(e)
Local nS
 
//qout('TrataErro '+e:description)
 
__ErrorInfo := e:description  + CRLF 
For nS := 2 to 20
 If !empty(procname(nS))
  __ErrorInfo += 'Called from '+padr(procname(nS),20)+' '+str(procline(nS),6) + CRLF 
 Endif
Next
Break  // Volta para o RECOVER ou End Sequence
 
Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TPLPUTOZ6 ºAutor  ³Microsiga           º Data ³  06/21/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Programa que sera executado apos a aplicacao do template   º±±
±±º          ³ de Replica de Dados. Serve para configurar os arquivos do  º±±
±±º          ³ Replica OZ4, OZ5 e OZ6.                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function TIWApply(cPath,cFiles)

Local oWnd
Local oWizard
Local cText
Local oPanel
Local nI      := 0

Local cWhile  := ""
Local cSeek   := ""
Local aCpoFil := {}
Local aCabFil := {}
Local aTamFil := {}
Local aLinFil := {}
Local oLbxFil := NIL
Local cTmpEmp := ""
Local cTmpFil := ""

Local oSayTIW := NIL
Local oBtnTIW := NIL
Local oGetTiw := NIL
Local cGetTiw := Space(200)
Local aPrj    := LoadPrj(cPath,cFiles)
Local oTreeTIW := NIL

Private oOk     := LoadBitMap(GetResources(), "LBOK")        	// Bitmap utilizado no Lisbox  (Marcado)
Private oNo     := LoadBitMap(GetResources(), "LBNO")			// Bitmap utilizado no Lisbox  (Desmarcado)
Private oNever  := LoadBitMap(GetResources(), "DISABLE")		// Bitmap utilizado no Lisbox  (Desabilitado)
Private aCoord  := {}

If Empty(aPrj)
	MsgStop('Arquivo TIW inválido ou danificado!')
	Return
EndIf

dbUseArea( .T., , cArqEmp, "TMP", .F. , .F. )

DbGotop()

cTmpEmp := TMP->M0_CODIGO
cTmpFil := TMP->M0_CODFIL
TMP->(DbCloseArea())

MsgRun("Configurando ambiente...","Aguarde...",{|| RpcSetEnv(cTmpEmp,cTmpFil) })

cText  := 	'Este programa irá auxiliá-lo durante o processo de aplicação do TIW.' + Chr(13) + Chr(10) + ;
			'Pressione o Botão "Avançar" para o proximo passo.'

DEFINE WIZARD oWizard TITLE 'TIW - Acelerador de Implantação' ;
HEADER 'TIW - Acelerador de Implantação' ;
MESSAGE 'Introdução' TEXT cText ;
NEXT {|| TIWGetFile(@cGetTIW,@oGetTIW) } FINISH {|| .T.} PANEL
				 

// Painel de Filiais

CREATE PANEL oWizard HEADER 'Empresas/Filiais' MESSAGE 'Selecione as Empresas/Filiais para aplicação do TIW.';
BACK {|| .T.} NEXT {|| .T. } FINISH {|| .T.} PANEL
oPanel := oWizard:GetPanel(2)

cSeek  := "''"
cWhile := "!EOF()" // .And. M0_CODIGO=='" + cEmpAnt + "'"

AAdd(aCpoFil,{'Codigo '     ,'M0_CODIGO','@!',02,,,,'C',,,'M0_CODIGO',})
AAdd(aCpoFil,{'Empresa '    ,'M0_NOME'  ,'@!',20,,,,'C',,,'M0_NOME'  ,})
AAdd(aCpoFil,{'Cod. Filial ','M0_CODFIL','@!',02,,,,'C',,,'M0_CODFIL',})
AAdd(aCpoFil,{'Filial '     ,'M0_FILIAL','@!',25,,,,'C',,,'M0_FILIAL',})

aRet    := LocxGrid("SM0",cWhile,,.T.,".F.",cSeek,1,,,aCpoFil)

aCpoFil := AClone(aRet[2])
aCabFil := AClone(aRet[3])
aTamFil := AClone(aRet[4])
aLinFil := AClone(aRet[5])

If ValType(aLinFil) == "A" .And. Len(aLinFil) > 0
	oSayTIW := TSay():New( 005, 008, {|| 'Arquivo' } ,oPanel,,, .F., .F., .F., .T.,,,,, .F., .F., .F., .F., .F. )
	oGetTIW := TGet():New( 004, 045,,oPanel,210 ,,'@!', {|| MsFile(cGetTIW) } ,,,,.F.,, .T.,, .F., , .F., .F.,{|| .T. },,.F.,,cGetTIW,,,,.T.)
	oGetTIW:bSetGet := { | u | If( PCount() == 0, cGetTIW,cGetTIW:= u ) }

	oBtnTIW := SBUTTON():Create(oPanel)
	oBtnTIW:nLeft   := oGetTIW:nLeft + oGetTIW:nWidth + 05
	oBtnTIW:nTop    := 005
	oBtnTIW:nWidth  := 52
	oBtnTIW:nHeight := 22
	oBtnTIW:nType   := 14
	oBtnTIW:bAction := {||  TIWGetFile(@cGetTIW,@oGetTIW) }

	oLbxFil	:= TwBrowse():New(020,000,000,000,,aCabFil,aTamFil,oPanel,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
	oLbxFil:nHeight  := oPanel:nHeight - oLbxFil:nTop
	oLbxFil:nWidth   := oPanel:nWidth
	oLbxFil:lColDrag := .T.
	oLbxFil:nFreeze  := 1
	oLbxFil:SetArray(aLinFil)
	oLbxFil:bLine:= { || {If(aLinFil[oLbxFil:nAt,1]>0,oOk,If(aLinFil[oLbxFil:nAt,1]<0,oNo,oNever)),;
							aLinFil[oLbxFil:nAt,2],;
							aLinFil[oLbxFil:nAt,3],;
							aLinFil[oLbxFil:nAt,4],;
							aLinFil[oLbxFil:nAt,5] } }

	oLbxFil:bLDblClick :={|| ChgMarkLb(oLbxFil,aLinFil,{|| .T. },.T.) }
	
EndIf

CREATE PANEL oWizard HEADER 'Arquivos X Empresas' MESSAGE 'Selecione .';
BACK {|| .T.} NEXT {|| .T. } FINISH {|| .T.} PANEL
oPanel := oWizard:GetPanel(3)

oTreeTIW:= DbTree():New(000,000,000,000, oPanel,,,.T.,)
oTreeTIW:nLeft     := 002
oTreeTIW:nHeight   := oPanel:nHeight - 2
oTreeTIW:nWidth    := oPanel:nWidth/2 - 30
//oTreeTIW:bChange   := {|x| SaveReg(x:GetCargo(),aGetPergs,aTree),GetConfig(aTree,x:GetCargo(),aGetPergs) }


CarregaTree(@oTreeTIW,aPrj)

AAdd(aCposEncho,{'Cod. Classe','LDP_CLASSE','C',2,0,'', {|| },.F.,0,'','',{|| AlwaysTrue()},.F.,.F.,'',,.F.,})
lRefresh := .T.
oEnch03:= MSMGet():New('LDP',,1,,,,,{0,0,63,315},,,,,,oDlg02,,,,,,.T.,AClone(aCposEncho),,)



ACTIVATE WIZARD oWizard CENTER

Return 
//-----------------------
Static Function TIWGetFile(cGetTIW,oGetTIW)
Local lRet := .T.
Local cFileDest := cGetFile("Arquivos TIW |*.TIW|",'Selecione o Arquivo TIW a ser aplicado',0,'C:\',.T.,GETF_LOCALFLOPPY+GETF_LOCALHARD)

If !Empty(cFileDest)
	cGetTIW := AllTrim(cFileDest)
	oGetTIW:Refresh()
	lRet    := .T.
Else
	lRet := .F.
EndIf
Return lRet

//-----------------------
Static Function CarregaTree(oTree,aPrj)
Local nI := 0
Local nX := 0
Local nZ := 0
Local cCargo := ""

Local aFolder := {}
Local aFiles  := {}

oTree:Reset()

oTree:AddTree("TIW"+Space(55),.T.,,,,,"TIW"+Space(55))

For nI := 1 To Len(aPrj)
	cCargo := aPrj[nI][1]
	oTree:AddTree(cCargo,.T.,,,,,cCargo)

	aFolder := AClone(aPrj[nI][2])
	For nX:= 1 To Len(aFolder)
		cCargo := aFolder[nX][1]
		oTree:AddTree(cCargo,.T.,,,,,cCargo)
		
		aFiles := AClone(aFolder[nX][2])
		For nZ:= 1 To Len(aFiles)
			cCargo := aFiles[nZ][2]
			oTree:AddTreeItem(cCargo,,,cCargo)
		Next nZ
		oTree:EndTree()
		
	Next nX
	oTree:EndTree()

Next nI

oTree:EndTree()

Return
//------------------
Static Function LoadPrj(cPath,cFiles)
Local cFile     := cPath + 'TIWPRJ.TXT'
Local aProj     := {}
Local aFolder   := {}
Local aSource   := {}
Local aBinary   := {}
Local cLine     := ""
Local nPosKey   := 0
Local cClasse   := ""
Local cConteudo := ""

If !('TIWPRJ.TXT'$cFiles) .Or. !MsFile(cFile)
	Return
EndIf


FT_FUSE(cFile) //abre arquivo
FT_FGOTOP() //inicio do arquivo

While !FT_FEOF()
	cLine     := FT_FREADLN()
	nPosKey   := At("=",cLine)
	cClasse   := Substr(cLine,1,nPosKey-1)
	cConteudo := Substr(cLine,nPosKey+1)
	If cClasse == "PROJECT"
		AAdd(aPrj,{cConteudo,{}})
	EndIf
	If cClasse == "FOLDER"
		AAdd(aPrj[Len(aPrj)][2],{cConteudo,{}})
	EndIf
	If cClasse == "FILE"
		AAdd(aPrj[Len(aPrj)][2][Len(aPrj[Len(aPrj)][2])][2],{"", cConteudo })
	EndIf
	
	FT_FSKIP()
End

FT_FUSE() //fecha arquivo


Return aProj
