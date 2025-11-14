#include "RwMake.ch" 	
#include "APWizard.ch"
/*----------------------------------------------------------------------------//
!short: Default parameters management */

#xcommand DEFAULT <uVar1> := <uVal1> ;
      [, <uVarN> := <uValN> ] => ;
    <uVar1> := If( <uVar1> == nil, <uVal1>, <uVar1> ) ;;
   [ <uVarN> := If( <uVarN> == nil, <uValN>, <uVarN> ); ]


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³ Import   º Autor ³Guilherme C. Leal   º Data ³Thu  21/10/02º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Importacao.								                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso		 ³ Espec¡fico para clientes Microsiga						  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function Import()
Local oWnd
Local oWizard
Local oPanel

Local cText   := ""
Local nI      := 0

Local aRet    := {}
Local aCpoLDJ := {}
Local aCabLDJ := {}
Local aTamLDJ := {}
Local aLinLDJ := {}
Local nPosCod := 0

Local cSeek  := '"' + xFilial("LDJ") + '"'
Local cWhile := "!EOF() .And. LDJ_FILIAL==" + cSeek

Local lRet    := .F.
Local cFile   := Space(255)
Local nTpFile := 1

Local oSayFile, oGetFile, oGrpFile, oBtnFile, oRadioFile

Local oSayPrw , oGrpPrw , oBtnPrw

Local cCodLay := ""

Private oLbxLDJ

Private oOk     := LoadBitMap(GetResources(), "LBOK")        	// Bitmap utilizado no Lisbox  (Marcado)
Private oNo     := LoadBitMap(GetResources(), "LBNO")			// Bitmap utilizado no Lisbox  (Desmarcado)
Private oNever  := LoadBitMap(GetResources(), "DISABLE")		// Bitmap utilizado no Lisbox  (Desabilitado)

cText  := 	'Este programa fará a importação de dados, de acordo ' + ; 
			'com a configuração dos Formatos pré-definidos.'

DEFINE WIZARD oWizard TITLE 'Wizard Importador de Dados' ;
HEADER 'Wizard Importador de Dados' ; 
MESSAGE 'Imporação de Dados' TEXT cText ;
NEXT {|| .T.} FINISH {|| .T.} PANEL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Localizacao do Arquivo.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CREATE PANEL oWizard HEADER 'Arquivo' MESSAGE 'Informe o arquivo a ser importado.' ;
BACK {|| .T. } NEXT {|| IF ( Empty(cFile) , .F. , .T. ) } FINISH {|| .T. } PANEL         
oPanel := oWizard:GetPanel(2)

oSayFile := TSAY():Create(oPanel)
oSayFile:cName           := "oSayFile"
oSayFile:cCaption        := "Selecione abaixo a extenção do arquivo e Localize-o."
oSayFile:cMsg            := "Arquivo"
oSayFile:nLeft           := 40
oSayFile:nTop            := 50
oSayFile:nWidth          := 456
oSayFile:nHeight         := 17
oSayFile:lShowHint       := .F.
oSayFile:lReadOnly       := .F.
oSayFile:Align           := 0
oSayFile:lVisibleControl := .T.
oSayFile:lWordWrap       := .F.
oSayFile:lTransparent    := .F.  

oRadioFile := TRADMENU():Create(oPanel)
oRadioFile:cName           := "oRadioFile"
oRadioFile:cCaption        := "oRadioFile"
oRadioFile:cToolTip        := "Tipo do Arquivo"
oRadioFile:nLeft           := 49 
oRadioFile:nTop            := 110
oRadioFile:nWidth          := 70
oRadioFile:nHeight         := 80
oRadioFile:lShowHint       := .F.
oRadioFile:lReadOnly       := .F.
oRadioFile:Align           := 0
oRadioFile:lVisibleControl := .T.
oRadioFile:aItems          := { "TXT","DBF","XML", "OUTROS"}
oRadioFile:nOption         := 0
oRadioFile:Refresh()
                            
oGrpFile := TGROUP():Create(oPanel)
oGrpFile:cName           := "oGrpFile"
oGrpFile:cCaption        := "Importar Arquivo"
oGrpFile:nLeft           := 40	
oGrpFile:nTop            := 90	
oGrpFile:nWidth          := 500 
oGrpFile:nHeight         := 148  
oGrpFile:lShowHint       := .F.
oGrpFile:lReadOnly       := .F.
oGrpFile:Align           := 0
oGrpFile:lVisibleControl := .T.

oGetFile := TGET():Create(oPanel)
oGetFile:cName           := "oGetFile"
oGetFile:cCaption        := ""    
oGetFile:nLeft           := 49  
oGetFile:nTop            := 209
oGetFile:nWidth          := 370
oGetFile:nHeight         := 21
oGetFile:lShowHint       := .F.
oGetFile:lReadOnly       := .F.
oGetFile:Align           := 0
oGetFile:lVisibleControl := .T.
oGetFile:lPassword       := .F.
oGetFile:lHasButton      := .F.
oGetFile:cVariable       := cFile
oGetFile:bSetGet         := { | u | If( PCount() == 0, cFile, cFile := u ) }
oGetFile:Picture         := "@S35! "

oBtnFile := SBUTTON():Create(oPanel)
oBtnFile:cName           := "oBtnFile"
oBtnFile:cCaption        := "oBtnFile"
oBtnFile:cToolTip        := "Seleciona"   
oBtnFile:nLeft           := 478
oBtnFile:nTop            := 208
oBtnFile:nWidth          := 52
oBtnFile:nHeight         := 22
oBtnFile:lShowHint       := .F.
oBtnFile:lReadOnly       := .F.
oBtnFile:Align           := 0
oBtnFile:lVisibleControl := .T.
oBtnFile:nType           := 14
oBtnFile:bAction         := {|| cFile := cGetFile("Arquivos Texto|*.TXT|Todos os Arquivos|*.*",OemToAnsi("Abrir Arquivo...")) }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definição de Lay-Outs³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CREATE PANEL oWizard HEADER 'Lay-out' MESSAGE 'Informe qual Lay-out do arquivo a ser importado.';
BACK {|| .T.} NEXT {|| IF ( Empty(cCodLay := GetCodLay(aLinLDJ,nPosCod)) , .F. , .T. ) } FINISH {|| .T.} PANEL     
oPanel := oWizard:GetPanel(3)
aRet    := LocxGrid("LDJ",cWhile,,.T.,".F.",cSeek,1)
aCpoLDJ := AClone(aRet[1])
aCabLDJ := AClone(aRet[3])
aTamLDJ := AClone(aRet[4])
aLinLDJ := AClone(aRet[5])

nPosCod := AScan(aCpoLDJ, {|x| Upper(AllTrim(x[2])) == "LDJ_CODIGO" } ) 

If ValType(aLinLDJ) == "A" .And. Len(aLinLDJ) > 0
	oLbxLDJ	:= TwBrowse():New(000,000,000,000,,aCabLDJ,aTamLDJ,oPanel,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
	oLbxLDJ:nHeight  := oPanel:nHeight
	oLbxLDJ:nWidth   := oPanel:nWidth
	oLbxLDJ:lColDrag := .T.
	oLbxLDJ:nFreeze  := 1
	oLbxLDJ:SetArray(aLinLDJ)
	oLbxLDJ:bLine:= LocxBLin('oLbxLDJ',aCpoLDJ,.T.)

	oLbxLDJ:bLDblClick :={ || ChgMarkLb(oLbxLDJ,aLinLDJ,{|| .T. },.F.) }
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Vizualização do Arquivo a ser importado / Importação.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CREATE PANEL oWizard HEADER 'Importação' MESSAGE 'O programa fará agora a importação dos dados.';
BACK {|| .T.} NEXT {|| .T. } FINISH {|| Importa(cCodLay,cFile,nTpFile) } PANEL
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Para iniciar um processo sem necessidade de botão inclua a linha EXEC.                ³
//³BACK {|| .T.} NEXT {|| .T. } FINISH {|| .T.} EXEC {|| Processa({|| Importa()}) } PANEL³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPanel := oWizard:GetPanel(4)

oSayPrw := TSAY():Create(oPanel)
oSayPrw:cName           := "oSayPrw"
oSayPrw:cCaption        := "Voce poderá abaixo, vizualizar o arquivo antes de importa-lo." 
oSayPrw:cMsg            := "Visualiza"
oSayPrw:nLeft           := 40
oSayPrw:nTop            := 50
oSayPrw:nWidth          := 456
oSayPrw:nHeight         := 17
oSayPrw:lShowHint       := .F.
oSayPrw:lReadOnly       := .F.
oSayPrw:Align           := 0
oSayPrw:lVisibleControl := .T.
oSayPrw:lWordWrap       := .F.
oSayPrw:lTransparent    := .F.

oGrpPrw := TGROUP():Create(oPanel)
oGrpPrw:cName           := "oGrpPrw"
oGrpPrw:cCaption        := "Preview do Arquivo."
oGrpPrw:nLeft           := 160	
oGrpPrw:nTop            := 183	
oGrpPrw:nWidth          := 380
oGrpPrw:nHeight         := 58
oGrpPrw:lShowHint       := .F.
oGrpPrw:lReadOnly       := .F.
oGrpPrw:Align           := 0
oGrpPrw:lVisibleControl := .T.

oBtnPrw := SBUTTON():Create(oPanel)
oBtnPrw:cName           := "oBtnPrw"
oBtnPrw:cCaption        := "oBtnPrw"
oBtnPrw:cToolTip        := "Preview"   
oBtnPrw:nLeft           := 478
oBtnPrw:nTop            := 208
oBtnPrw:nWidth          := 52
oBtnPrw:nHeight         := 22
oBtnPrw:lShowHint       := .F.
oBtnPrw:lReadOnly       := .F.
oBtnPrw:Align           := 0
oBtnPrw:lVisibleControl := .T.
oBtnPrw:nType           := 15
oBtnPrw:bAction         := {|| MontaPreview(cCodLay,cFile,nTpFile) }

ACTIVATE WIZARD oWizard CENTER


Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³GetCodLay º Autor ³Guilherme C. Leal   º Data ³Thu  21/10/02º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ conteudo de um campo qualquer da linha que estiver marcada º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso		 ³ Espec¡fico para clientes Microsiga						  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GetCodLay(aLin,nPosCpo)
Local cCodLay := ""
Local nI := 0

For nI := 1 To Len(aLin)
	If	aLin[nI][1] == 1
		cCodLay := aLin[nI][nPosCpo]
	EndIf
Next nI

Return cCodLay
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³MontaPreview º Autor ³Guilherme C. Leal   º Data ³  21/10/02º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Monta o preview da importacao do arquivo.                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso		 ³ Espec¡fico para clientes Microsiga						  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MontaPreview(cCodLay,cFile,nTpFile)

Local aRet    := {}
Local aCpoPrw := {}
Local aTamPrw := {}
Local aLinPrw := {}

Local oDlgPRW

Private oLbxPRW

aRet := ReadArqImp(cCodLay,cFile,nTpFile,.T.)
If !(ValType(aRet) == "A" .And. Len(aRet) > 0) .Or. !(ValType(aRet[3]) == "A" .And. Len(aRet[3]) > 0)
	Return .F.
EndIf
aCpoPrw := AClone(aRet[1])
aTamPrw := AClone(aRet[2])
aLinPrw := AClone(aRet[3])

DEFINE MSDIALOG oDlgPRW TITLE 'Visualização do Arquivo a Importar.' FROM 0,0 TO 400,600 PIXEL VBX     

oLbxPRW := TwBrowse():New(000,000,000,000,,aCpoPrw,aTamPrw,oDlgPRW,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
oLbxPRW:nHeight  := oDlgPRW:nHeight - 25
oLbxPRW:nWidth   := oDlgPRW:nWidth  - 07
oLbxPRW:lColDrag := .T.
oLbxPRW:SetArray(aLinPRW)
oLbxPRW:bLine:= LocxBLin('oLbxPRW',aCpoPRW,.F.)

ACTIVATE DIALOG oDlgPRW ON INIT (EnchoiceBar(oDlgPRW,{|| oDlgPRW:End() },{|| oDlgPRW:End()},,)) CENTERED

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³ReadArqImp   º Autor ³Guilherme C. Leal   º Data ³  21/10/02º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Faz a leitura do arquivo de importação e retorna arrays.   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso		 ³ Espec¡fico para clientes Microsiga						  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReadArqImp(cCodLay,cFile,nTpFile,lPreview)
Local nHdlFile:= 0

Local aRet    := Array(4) 
Local cLinha  := ""
Local nTamLin := 0

Local aCpo := {}
Local aTam := {}
Local aTam1:= {}
Local aLin := {}
Local aPos := {}

Default lPreview := .F.

If Empty(cFile) .Or. Empty(cCodLay) .Or. !LDJ->(MsSeek(xFilial()+cCodLay)) .Or. !LDK->(MsSeek(xFilial()+cCodLay)) .Or. !File(cFile) .Or. (nHdlFile := FOpen(cFile)) <= 0
	Return
EndIf

While !LDK->(EOF()) .And. LDK->LDK_CODIGO == cCodLay
	
	AAdd(aCpo, LDK->LDK_CAMPO )
	If lPreview
		AAdd(aTam1,Max(LDK->LDK_TAMANH,Len(LDK->LDK_CAMPO))*5 )
	EndIf
	AAdd(aTam, LDK->LDK_TAMANH )
	AAdd(aPos, nTamLin + 1 )
	nTamLin += LDK->LDK_TAMANH
	
	LDK->(DbSkip())
EndDo
nTamLin += LDJ->LDJ_BYTES 
If nTamLin <= 0
	Return
EndIf

cLinha   := Space(nTamLin)
fSeek(nHdlFile,0,0)

While fRead(nHdlFile,@cLinha,nTamLin) == nTamLin
	AAdd(aLin, Array( Len( aCpo ) ) )
	AEval( aCpo, {|x,y| aLin[Len(aLin)][y] := Substr(cLinha,aPos[y],aTam[y]) } )
EndDo

aRet[1] := AClone(aCpo)
If lPreview
	aRet[2] := AClone(aTam1)
Else
	aRet[2] := AClone(aTam)
EndIf
aRet[3] := AClone(aLin)

FClose(nHdlFile)

Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³Importa      º Autor ³Alexandre Tosta Ribeº Data ³  25/10/02º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Faz a leitura do arquivo de importação e importa.          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso		 ³ Espec¡fico para clientes Microsiga						  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Importa(cCodLay,cFile,nTpFile)

Local lPassei := .T.

Local cAlias  := Space(3)
Local nTamSom := 1
Local cTipo   := Space(1)
 
Local aRet    := {}
Local aCpoPrw := {}
Local aTamPrw := {}
Local aLinPrw := {}

Local oDlgPRW

Private oLbxPRW

aRet := ReadArqImp(cCodLay,cFile,nTpFile,.F.)

If !(ValType(aRet) == "A" .And. Len(aRet) > 0) .Or. !(ValType(aRet[3]) == "A" .And. Len(aRet[3]) > 0)
	Return .F.
EndIf

aCpoPrw := AClone(aRet[1])
aTamPrw := AClone(aRet[2])
aLinPrw := AClone(aRet[3])  

//Incio da Importacao
cAlias := LDJ->LDJ_ARQUIV
Begin Transaction
	For i:=1 to Len(aLinPrw)
      nTamSom := 1
      lPassei := .T.          	
  
      While  nTamSom <= Len(aCpoPrw)
        
          If lPassei 
			   RecLock(cAlias,.T.)
	 	    Else
			   RecLock(cAlias,.F.)
	  	  End   
	  	  
	      cTipo := ValType( &(cAlias+"->"+aCpoPrw[nTamSom]) ) 
	      
	      Do Case 
	         Case cTipo$("C")
    	    	&(cAlias+"->"+aCpoPrw[nTamSom]) := aLinPrw[i][nTamSom]
	         Case cTipo$("M")    	    	
    	    	/*
    	    	//Campo MEMO
    	    	_nTamObs	:= TamSX3("UA_OBS2")
				If INCLUI                        
				  //MSMM(cChave,nTam,nLin,cString,nOpc,nTabSize,lWrap,cAlias,cCpochave)
					MSMM(,_nTamObs[1],,M->UA_OBS2,1,,,"SUA","UA_CODOBS2")
				 Else
					MSMM(SUA->UA_CODOBS2,_nTamObs[1],,M->UA_OBS2,1,,,"SUA","UA_CODOBS2")
				EndIf
			    
			   	If SX3->X3_CONTEXT=="V"
		   			SX3->(DbSkip())
		   			Loop
				EndIf		
				*/
				Alert("MEMO - AJUSTAR")
	         Case cTipo$("L")    	    	
				IF aLinPrw[i][nTamSom] == "T"                         
					&(cAlias+"->"+aCpoPrw[nTamSom]) := .T.
				 Else
					&(cAlias+"->"+aCpoPrw[nTamSom]) := .F.
				END 	
    	     Case cTipo == "N"	
	           	&(cAlias+"->"+aCpoPrw[nTamSom]) := Val(aLinPrw[i][nTamSom])
	         Case cTipo == "D"
	           	&(cAlias+"->"+aCpoPrw[nTamSom]) := CTOD(aLinPrw[i][nTamSom])
	      EndCase     	

			   MSUnLock()

		    nTamSom += 1
		    lPassei := .F.          
	
      EndDo      
	Next
End Transaction

Return(.T.)