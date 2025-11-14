#INCLUDE "MDTA835.ch"
#INCLUDE "Protheus.ch"
#Include "DbTree.ch"

#Define _nVERSAO 2
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MDTA835  ³ Autor ³ Jackson Machado		  ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Programa para cadastro das Ocorrencias do  Plano Emergencial³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Tabelas   ³TJX - Ocorrencias do Plano Emergencial                      ³±±
±±³          ³TJJ - Processos da Ocorrencia do Plano Emergencial          ³±±
±±³          ³TJL - Processos do Plano Emergencial                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMDT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDTA835()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Armazena variaveis p/ devolucao (NGRIGHTCLICK) 				          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aNGBEGINPRM	:= NGBEGINPRM(_nVERSAO)

If !NGCADICBASE("TBB_MODULO","A","TBB",.F.)
	If !NGCADICBASE("TJK_CODPLA","A","TJK",.F.)
		If !NGINCOMPDIC("UPDMDT38","TDGQ95")
			Return .F.
		Endif
	Endif

	Private aRotina	:= MenuDef()
	Private cCadastro	:= STR0001  //"Ocorrências do Plano de Atendimento Emergencial"
	Private aEmergencia:= {}
	Private lAviCont	:= .F.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Endereca a funcao de BROWSE                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Dbselectarea("TJX")
	DbSetOrder(1)

	mBrowse( 6,1,22,75,"TJX" )
	
Else 

	SGAA340()

Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve variaveis armazenadas (NGRIGHTCLICK) 			              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
NGRETURNPRM(aNGBEGINPRM)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT835Inc ³ Autor ³ Jackson Machado		  ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Programa para Finalizacao da Os                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Tabelas   ³TJR - Ordem do Plano de Simulacao                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMDT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT835Inc(cAlias,nRecno,nOpcx)
Local lOK := .f.
Local nOK := 0
Local aPages := {},aTitles:= {}
Local nControl := 0
Local lGetd := .t.
Local aNoFields := {}

//Varável do for de abertura da árvore
Local nx

Private nFolder := 1
Private lVisual := .F.
Private dDtOco
Private cHora
Private cCodOco
Private cObserv
Private aAviso := {}, aCont := {}
Private cPesq    := Space(20)
Private oTree 			 // Objeto para montar a arvore
Private oEnc01
Private cLocal   := Space( Len( TAF->TAF_CODNIV ) ) //Codigo do Nivel da Estrurura para o Filho
Private cCodEst  := Space(03) // Codigo da Estrutura toda
Private cFolderA := "FOLDER10" // Folder Verde Fechado
Private cFolderB := "FOLDER11" // Folder Verde Aberto
Private cDesc    := Space( Len( TAF->TAF_NOMNIV ) ) //Descricao do pai da estrutura
Private aLocal   := {}
Private aPAE	  := {}
Private cPlano, cNivOco := "", cNivSupOco := ""
Private aHeader := {}, aCols := {}
Private aSVHEADER := {{},{},{},{}}
Private aSVCOLS   := {{},{},{},{}}
Private lSel := .F.
Private cGET := ""
Private aOrigiTKY := {}, aOrigiTJZ := {}
Private oMenu
Private aSize := MsAdvSize(,.f.,430), aObjects := {}
Aadd(aObjects,{050,050,.t.,.t.})
Aadd(aObjects,{100,100,.t.,.t.})
aInfo := {aSize[1],aSize[2],aSize[3],aSize[4],0,0}
aPosObj := MsObjSize(aInfo, aObjects,.t.)

nExec := 0

aCampos := {}

aAdd(aCampos,{"FILIAL"   ,"C",If(FindFunction("FWSizeFilial"),FwSizeFilial(),LEN(TJX->TJX_FILIAL)),0})
aAdd(aCampos,{"CODEST"   ,"C",03,0})
aAdd(aCampos,{"CODPRO"   ,"C",03,0})
aAdd(aCampos,{"DESCRI"   ,"C",60,0})
aAdd(aCampos,{"NIVEL"    ,"N",03,0})
aAdd(aCampos,{"NIVSUP"   ,"C",03,0})
aAdd(aCampos,{"RESPONS"  ,"C",06,0})
aAdd(aCampos,{"TIPO"     ,"C",01,0})
aAdd(aCampos,{"CODTIPO"  ,"C",16,0})
aAdd(aCampos,{"MODMDT"   ,"C",01,0})
aAdd(aCampos,{"MODMNT"   ,"C",01,0})
aAdd(aCampos,{"MODSGA"   ,"C",01,0})
aAdd(aCampos,{"CC"       ,"C",09,0})
aAdd(aCampos,{"CENTRAB"  ,"C",06,0})
aAdd(aCampos,{"DOCFIL"   ,"C",02,0})
aAdd(aCampos,{"DOCTO"    ,"C",16,0})
aAdd(aCampos,{"ORDEM"    ,"C",03,0})
aAdd(aCampos,{"DELETADO" ,"C",01,0})
aAdd(aCampos,{"FOLDERA"  ,"C",08,0})
aAdd(aCampos,{"FOLDERB"  ,"C",08,0})
aAdd(aCampos,{"CARGO"    ,"C",06,0})

cTrb1 := CriaTrab(aCampos)
cIdx1 := Substr(cTrb1,1,7)+"1"
cIdx2 := Substr(cTrb1,1,7)+"2"
cIdx3 := SubStr(cTrb1,1,7)+"3"

Use (cTrb1) New Exclusive Alias TRBSGB

#IfDef Cdx
   Index On CODEST+NIVSUP Tag (cIdx1) To (cTrb1)
   Index On CODEST+CODPRO Tag (cIdx2) To (cTrb1)
   Index On CODEST+NIVSUP+ORDEM Tag (cIdx3) To (cTrb1)
#Else
   Index On CODEST+NIVSUP To (cIdx1)
   Index On CODEST+CODPRO To (cIdx2)
   Index On CODEST+NIVSUP+ORDEM To (cIdx3)
   Set Index To (cIdx1),(cIdx2),(cIdx3)
#EndIf

Aadd(aTitles,OemToAnsi(STR0002))  //"Processos"
Aadd(aPages,"Header 1")
nControl++
Aadd(aTitles,OemToAnsi(STR0003))  //"Envolvidos"
Aadd(aPages,"Header 2")
nControl++
Aadd(aTitles,OemToAnsi(STR0004))  //"Resíduos"
Aadd(aPages,"Header 3")
nControl++

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define as colunas ( Niveis ) da estrutura                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea("TAF")
DbSetOrder(1)
If DbSeek(xFilial("TAF")+"001"+"000")
   cCodEst := TAF->TAF_CODEST
   cProc   := TAF->TAF_CODNIV
   cDesc   := TAF->TAF_NOMNIV
   cResp   := TAF->TAF_MAT
   SRA->(dbSeek(xFilial("SRA")+cResp))
   cNome   := SRA->RA_NOME
   lPai    := .f.
EndIf

If nOpcX == 3
   dbSelectArea("SX3")
   dbSeek("TJX")
   Do While !EOF() .And. (x3_arquivo == "TJX")
            IF !Empty(x3_relacao)
               xx  := "m->" + Trim(x3_campo)
               yy  := Trim(x3_relacao)
               &xx.:= &yy.
            Endif
            dbSelectArea("SX3")
            dbSkip()
   EndDo
EndIf

cProc := "001"

Define MsDialog oDlg7 Title Oemtoansi(STR0001) From aSize[7],0 To aSize[6],aSize[5] Color CLR_BLACK, CLR_WHITE Of oMainWnd PIXEL //"Ocorrências do Plano de Atendimento Emergencial"

oFolder := TFolder():New(6.3,0,aTitles,aPages,oDlg7,,,,.f.,.f.,350,220,)
oFolder:aDialogs[1]:oFont	:= oDlg7:oFont
oFolder:aDialogs[2]:oFont	:= oDlg7:oFont
oFolder:Align					:= CONTROL_ALIGN_ALLCLIENT
oFolder:aDialogs[3]:oFont := oDlg7:oFont

aNao := {"TJX_CODPLA",;
			"TJX_DESPLA"}

aChoice  := NGCAMPNSX3("TJX",aNao)

Dbselectarea("TJX")
RegToMemory("TJX",(nOpcx == 3))
oEnchoice := MsMGet():New("TJX",nRecno,nOpcx,,,,aChoice,aPosObj[1],,3)
oEnchoice:oBox:Align := CONTROL_ALIGN_TOP

NGPOPUP(asMenu,@oMenu)
oDlg7:bRClicked:= { |o,x,y| oMenu:Activate(x,y,oDlg7)}
oEnchoice:oBox:bRClicked := { |o,x,y| oMenu:Activate(x,y,oDlg7)}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder 01   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPanel1 := TPanel():New(,,,oFolder:aDialogs[1],,,,,,, aPosObj[1,3], .F., .F. )
oPanel1:Align := CONTROL_ALIGN_ALLCLIENT

dbSelectArea("TJJ")
dbSetOrder(1)    
If dbSeek(xFilial("TJJ")+M->TJX_CODOCO)
	cNivSupOco := TJJ->TJJ_NIVSUP 
Endif

oTree := DbTree():New(000, 000, 153, 335, oPanel1,,, .T.)
oTree:Align := CONTROL_ALIGN_ALLCLIENT
Processa({|lEnd| MDT835CTrb()},STR0005,STR0006,.T.)  //"Aguarde..."###"Criando Arquivo Temporário..."
Processa({|lEnd| MDT835Tree(cProc,3)},STR0005,STR0007,.T.) //"Aguarde..."###"Carregando Estrutura..."
oTree:blDblClick := { || MDT835DbClick(nOpcx)}
If !Empty(cNivSupOco)
	MDT835LOC(cNivSupOco,cNivOco)
Else
	//Deixa aberta a arvore nas localizacoes que possuem plano de acao
	For nx := 1 To Len(aPAE)
		MDT835LOC(aPAE[nx][1])
	Next nx
Endif
oTree:TreeSeek(cProc)
oPanel2 := TPanel():New(,,,oFolder:aDialogs[1],,,,,,, aPosObj[1,3], .F., .F. )
oPanel2:Align := CONTROL_ALIGN_BOTTOM
oPanel2:nHeight := 30

@ 000,008 Bitmap oBmp1 Resource "Folder11" Size 25,25 Pixel Of oPanel2 Noborder When .F.
@ 003,023 Say OemToAnsi(STR0008) Size 37,7 Of oPanel2 Pixel  //"Processo"
@ 000,130 Bitmap oBmp2 Resource "Folder8" Size 25,25 Pixel Of oPanel2 Noborder When .F.
@ 003,145 Say OemToAnsi(STR0009) Size 57,7 Of oPanel2 Pixel  //"PAE"
@ 000,265 Bitmap oBmp3 Resource "Folder6" Size 25,25 Pixel Of oPanel2 Noborder When .F.
@ 003,280 Say OemToAnsi(STR0010) Size 57,7 Of oPanel2 Pixel  //"Ocorrência"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder 02   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aAdd(aNoFields,"TKY_CODOCO")
aAdd(aNoFields,"TKY_FILIAL")
aCols   := {}
aHeader := {}
nInd		:= 1
cKeyGet	:="TJX->TJX_CODOCO"
cWhileGet:= "TKY->TKY_FILIAL == '"+xFilial("TKY")+"' .AND. TKY->TKY_CODOCO == '"+TJX->TJX_CODOCO+"'"	

dbSelectArea("TKY")
dbSetOrder(nInd)
FillGetDados( nOpcx, "TKY", 1, cKeyGet, {|| }, {|| .T.},aNoFields,,,,;
			{|| NGMontaAcols("TKY",&cKeyGet,cWhileGet)})
If Empty(aCols) .Or. nOpcx == 3
	aCols :=BLANKGETD(aHeader)
Endif
aColsEnv := ACLONE(aCols)
aHeaderEnv := ACLONE(aHeader)

nTelaX := ( aSize[6]/2.02 ) - 108

dbSelectArea("TKY")
PutFileInEof("TKY")
oGetEnv  := MsNewGetDados():New(20,1,nTelaX,220,IIF(!INCLUI .and. !ALTERA,0,GD_INSERT+GD_UPDATE+GD_DELETE),;
							{|| MDT835LIOK("TKY") },{|| .T. },,,,9999,,,,oFolder:aDialogs[2],aHeaderEnv,aColsEnv)
oGetEnv:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder 03   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aAdd(aNoFields,"TJZ_CODOCO")
aAdd(aNoFields,"TJZ_FILIAL")
aCols   := {}
aHeader := {}
nInd		:= 1
cKeyGet	:="TJX->TJX_CODOCO"
cWhileGet:= "TJZ->TJZ_FILIAL == '"+xFilial("TJZ")+"' .AND. TJZ->TJZ_CODOCO == '"+TJX->TJX_CODOCO+"'"	

dbSelectArea("TJZ")
dbSetOrder(nInd)
FillGetDados( nOpcx, "TJZ", 1, cKeyGet, {|| }, {|| .T.},aNoFields,,,,;
			{|| NGMontaAcols("TJZ",&cKeyGet,cWhileGet)})
If Empty(aCols) .Or. nOpcx == 3
	aCols :=BLANKGETD(aHeader)
Endif
aColsRes := ACLONE(aCols)
aHeaderRes := ACLONE(aHeader)

nTelaX := ( aSize[6]/2.02 ) - 108

dbSelectArea("TJZ")
PutFileInEof("TJZ")
oGetRes  := MsNewGetDados():New(20,1,nTelaX,220,IIF(!INCLUI .and. !ALTERA,0,GD_INSERT+GD_UPDATE+GD_DELETE),;
							{|| MDT835LIOK("TJZ") },{|| .T. },,,,9999,,,,oFolder:aDialogs[3],aHeaderRes,aColsRes)
oGetRes:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

Activate Dialog oDlg7 On Init (EnchoiceBar(oDlg7,{|| lOk:=.T.,If(MDT835Obrig(nOpcx),oDlg7:End(),lOk := .f.)},{|| nOk:= 0,oDlg7:End()})) Centered

DbSelectArea("TRBSGB")
Use

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT835TJXNum Autor ³ Jackson Machado		  ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao para trazer o codigo auto-numerado.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Tabelas   ³TJS - Acoes do Plano Emergencial.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMDT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT835TJXNum()
cOco := 0
DbSelectArea("TJX")
DbSetOrder(1)
DbGotop()
While TJX->(!Eof())
	cOco := Max( cOco, Val( TJX->TJX_CODOCO ) )
   DbSkip()
End
cOco ++
Return StrZero( cOco, Len(TJX->TJX_CODOCO) )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT835CTRB ³ Autor ³ Jackson Machado		  ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Carrega as informacoes para gravar no TRB.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTA835                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³         Atualizacoes Sofridas Desde a Construcao Inicial.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT835CTrb()
Local cCodNiv := ""

dbSelectArea("TAF")
dbSetOrder(1)        
dbSeek(xFilial("TAF"))
While !Eof() .And. TAF->TAF_FILIAL == xFilial("TAF")
	dbSelectArea("TRBSGB")
	RecLock("TRBSGB",.t.)
	TRBSGB->FILIAL  := TAF->TAF_FILIAL
	TRBSGB->CODEST  := TAF->TAF_CODEST
	TRBSGB->CODPRO  := TAF->TAF_CODNIV
	TRBSGB->DESCRI  := TAF->TAF_NOMNIV
	TRBSGB->NIVEL   := TAF->TAF_NIVEL
	TRBSGB->NIVSUP  := TAF->TAF_NIVSUP
	TRBSGB->RESPONS := TAF->TAF_MAT
	TRBSGB->TIPO 	 := TAF->TAF_INDCON
	TRBSGB->CODTIPO := TAF->TAF_CODCON
	TRBSGB->MODMDT  := TAF->TAF_MODMDT
	TRBSGB->MODMNT  := TAF->TAF_MODMNT
	TRBSGB->MODSGA  := TAF->TAF_MODSGA
	TRBSGB->CC 		 := TAF->TAF_CCUSTO
	TRBSGB->CENTRAB := TAF->TAF_CENTRA
	TRBSGB->DOCFIL  := TAF->TAF_DOCFIL
	TRBSGB->DOCTO 	 := TAF->TAF_DOCTO
	TRBSGB->ORDEM   := TAF->TAF_ORDEM
	MsUnLock("TRBSGB")

	dbSelectArea("TAF")
	dbSkip()
End

dbSelectArea("TRBSGB")
dbSetOrder(2)
dbGoBottom()
cCodNiv := TRBSGB->CODPRO

dbSelectArea("TAF")
dbSetOrder(1)         
dbSeek(xFilial("TAF"))
While !Eof() .And. TAF->TAF_FILIAL == xFilial("TAF")
	IncProc() // Incrementa regua de processamento
	DbSelectArea("TJL")
	DbSetOrder(2)
	DbSeek(xFilial("TJL")+TAF->TAF_CODEST+TAF->TAF_CODNIV)
	Do While !Eof() .and. xFilial("TJL") == TJL->TJL_FILIAL .and.;
				  				 TJL->TJL_CODEST == TAF->TAF_CODEST .and.;
				  				 TJL->TJL_CODNIV == TAF->TAF_CODNIV 		
 		DbSelectArea("TJK")
	 	DbSetOrder(1)
	 	If DbSeek(xFilial("TJK")+TJL->TJL_CODPLA)
			If FindFunction("Soma1Old")
				cCodNiv := Soma1Old(AllTrim(cCodNiv))
			Else
				cCodNiv := Soma1(AllTrim(cCodNiv))
			EndIf
			
			dbSelectArea("TJJ")
	      dbSetOrder(1)
	      If dbSeek(xFilial("TJJ")+TJX->TJX_CODOCO+TJX->TJX_CODPLA+TJL->TJL_CODEST)
		      If cNivSupOco == TJL->TJL_CODNIV .AND. TJJ->TJJ_CODPLA == TJL->TJL_CODPLA .AND. TJJ->TJJ_CODOCO == TJX->TJX_CODOCO
		      	cNivOco := cCodNiv
		 		Endif
	 		Endif
			MDT835GraTRB(TAF->TAF_CODEST,cCodNiv,TJK->TJK_DESPLA,TJL->TJL_CODNIV,TAF->TAF_ORDEM,TAF->TAF_MAT,;
							 TAF->TAF_INDCON,TJK->TJK_CODPLA,TAF->TAF_CCUSTO,TAF->TAF_CENTRA,TAF->TAF_DOCFIL,2,,TJK->TJK_CODPLA)
	 		aAdd(aPAE,{cCodNiv})
	 	EndIf

    	DbSelectArea("TJL")
    	DbSetOrder(2)
    	DbSkip()
	End

	dbSelectArea("TAF")
	dbSkip()
End

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT835TREE³ Autor ³ Jackson Machado		  ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta a estrutura apartir do arquivo TAF e os Planos        ³±±
±±³          ³Emergenciais.                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTA835                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         Atualizacoes Sofridas Desde a Construcao Inicial.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
                                                     
Function MDT835Tree(cPai)
Local cDescri
Private cCargo := "LOC"        

cFolderA := "FOLDER10" // Folder Verde Fechado
cFolderB := "FOLDER11" // Folder Verde Aberto
If Empty( cDesc )
   Return oTree
EndIf

DbAddTree oTree Prompt cDesc Opened Resource cFolderA, cFolderB Cargo cPai+cCargo

DbSelectArea("TRBSGB")
DbSetOrder(3)
If DbSeek(cCodEst+cPai)
	ProcRegua(RecCount())
	While !TRBSGB->(Eof()) .And. TRBSGB->NIVSUP == cPai
	
			IncProc() // Incrementa regua de processamento 
			If Empty( TRBSGB->MODMDT )
				TRBSGB->(DbSkip())
				Loop
			EndIf
	
	      nRec    := Recno()
	      cComp   := TRBSGB->CODPRO
	      cDescri := TRBSGB->DESCRI                    
	      cNivSup := TRBSGB->NIVSUP                           
	      cMat    := TRBSGB->RESPONS
	      cIndCon := TRBSGB->TIPO
	      cCodCon := TRBSGB->CODTIPO
	      cCC     := TRBSGB->CC
	      cCT     := TRBSGB->CENTRAB
	      cFilDoc := TRBSGB->DOCFIL
	      cOrdem  := TRBSGB->ORDEM
	      
	      If cIndCon <> "2"
				TRBSGB->(DbSkip())
				Loop
			EndIf	         
			           	           
			If !Empty(TRBSGB->FOLDERA)
				aAdd( aEmergencia, {cComp,cCodCon} )
				cFolderA := TRBSGB->FOLDERB
				cFolderB := TRBSGB->FOLDERA
			Else
				cFolderA := "Folder10"
				cFolderB := "Folder11"
			EndIf

	      If Empty( TRBSGB->CARGO )
				cCargo := "LOC"
			Else
				cCargo := TRBSGB->CARGO
			EndIf	
	

		   If cComp == cNivOco
		   	cFolderA := "Folder5"
	         cFolderB := "Folder6"
	      EndIf  
	      
			oTree:AddItem(cDescri,cComp+cCargo,cFolderA,cFolderB,,, 2)
      	oTree:TreeSeek(cComp)
	      DbSelectArea("TRBSGB")
	      If DbSeek(cCodEst+cComp)
	         MDT835Filho(cComp,cDescri,cNivSup,cMat,cCodCon,cIndCon,cCargo,cFolderA,cFolderB)
	      Endif      
	    	oTree:PtCollapse()
			oTree:TreeSeek(cPai)      
	      
	      DbSelectArea("TRBSGB")
	      DbGoto(nRec)     
	      DbSkip()
	End
EndIf
oTree:TreeSeek(cPai+cCargo)  
DbEndTree oTree

Return oTree  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT835FILHO³ Autor ³ Jackson Machado		   ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta a estrutura dos filhos apartir do arquivo TAF          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTC030                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³         Atualizacoes Sofridas Desde a Construcao Inicial.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function MDT835Filho(cPai,cDesc,cNivSup,cMat,cCodTipo,cTipo,cCargo,cFolderA,cFolderB)

Local nRec
aAlias := GetArea()             

RestArea(aAlias)
While !TRBSGB->(Eof()) .And. TRBSGB->NIVSUP == cPai

		IncProc() // Incrementa regua de processamento 
		If Empty( TRBSGB->MODMDT )
			TRBSGB->(DbSkip())
			Loop
		EndIf	                    
	
      nRec    := Recno()
      cComp   := TRBSGB->CODPRO
      cDescri := TRBSGB->DESCRI
      cNivSup := TRBSGB->NIVSUP
      cMat    := TRBSGB->RESPONS
      cIndCon := TRBSGB->TIPO
      cCodCon := TRBSGB->CODTIPO
      cCC     := TRBSGB->CC
      cCT     := TRBSGB->CENTRAB
      cFilDoc := TRBSGB->DOCFIL
		cOrdem  := TRBSGB->ORDEM

      If cIndCon <> "2"
			TRBSGB->(DbSkip())
			Loop
		EndIf	                    

		If !Empty(TRBSGB->FOLDERA)
			aAdd( aEmergencia, {cComp,cCodCon} )
			cFolderA := TRBSGB->FOLDERB
			cFolderB := TRBSGB->FOLDERA
		Else
			cFolderA := "Folder10"
			cFolderB := "Folder11"
		EndIf

      If Empty( TRBSGB->CARGO )
			cCargo := "LOC"
		Else
			cCargo := TRBSGB->CARGO
		EndIf	

  
	   If cComp == cNivOco
         cFolderA := "Folder5"
         cFolderB := "Folder6"  
      EndIf  
      
		oTree:AddItem(cDescri,cComp+cCargo,cFolderA,cFolderB,,, 2)
		oTree:TreeSeek(cComp)
		
      DbSelectArea("TRBSGB")
      If DbSeek(cCodEst+cComp)
         MDT835Filho(cComp,cDescri,cNivSup,cMat,cCodCon,cIndCon,cCargo,cFolderA,cFolderB)
      Endif 
      oTree:PtCollapse()                                                      
		oTree:TreeSeek(cPai)
      
      DbGoto(nRec)     
      DbSkip()
End

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT835GraTRB³ Autor ³ Jackson Machado	   ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava os valores na tabela TRBSGB                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTA835                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         Atualizacoes Sofridas Desde a Construcao Inicial.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function MDT835GraTRB(cCodEst,cComp,cDescri,cNivSup,cOrdem,cMat,cIndCon,cCodCon,cCC,cCT,cFilDoc,nTipo,dDataAva,cCargo)

If nTipo = 1
	cFolderA := "FOLDER13"
	cFolderB := "FOLDER12"
ElseIf nTipo == 2
	cFolderA := "FOLDER8"
	cFolderB := "FOLDER7"
ElseIf nTipo == 3        
	cFolderA := "FOLDER6"
	cFolderB := "FOLDER5"
EndIf
	
RecLock("TRBSGB",.t.)
TRBSGB->CODEST  := cCodEst
TRBSGB->CODPRO  := cComp
TRBSGB->DESCRI  := cDescri
TRBSGB->NIVSUP  := cNivSup
TRBSGB->RESPONS := cMat
TRBSGB->TIPO    := cIndCon
TRBSGB->CODTIPO := cCodCon
TRBSGB->CC      := cCC
TRBSGB->CENTRAB := cCT
TRBSGB->DOCFIL  := cFilDoc
TRBSGB->MODMDT  := "X"
TRBSGB->ORDEM   := cOrdem
TRBSGB->FOLDERA := cFolderA
TRBSGB->FOLDERB := cFolderB
TRBSGB->CARGO   := cCargo
Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT835DbClick Autor ³ Jackson Machado		³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Pesquisa na arvore os Locais.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTA835                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         Atualizacoes Sofridas Desde a Construcao Inicial.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function MDT835DbClick(nOpcx)
Local GetList:={},i,nx,nPlano := 0
Local aOldArea := GetArea() // Guarda variaveis de alias e indice
Local aTitles:= {}, aPages:= {}, nControl:= 0                                  
Local oFont    := TFont():New("Arial",12,12,,.F.,,.F.,,.F.,.F.)
Local nItensCont := 0
Local nopca,cGet
Local nOpc := nOpcx

Private oDlgC, oGet01,oGet02, cCodAnt, aCodFun := {}, aColsCont := {}
Private lFirst := .F.
Private oMenu
Private lAltusR := .F.
If !Empty(cNivOco)
	DbSelectArea(oTree:cArqTree)	
	If cNivOco <> SubStr(oTree:GetCargo(),1,3)
		Help(" ",1,STR0011,,STR0012+CHR(10)+CHR(13)+STR0013,3,1)  //"ATENÇÃO"###"Não é possível selecionar mais de uma localização para a mesma"###"Ocorrência."
		Return .f.
	EndIf
EndIf

Aadd(aTitles,OemToAnsi(STR0014))  //"Participantes"
Aadd(aPages,"Header 1")
nControl++
Aadd(aTitles,OemToAnsi(STR0015)) //"Contatos Externos"
Aadd(aPages,"Header 2")
nControl++

cPlano := SubStr(oTree:GetCargo(),1,3)

nPlano := aScan( aEmergencia, {|x| x[1] == cPlano } )

If nPlano == 0
   Return .f.
EndIf

cPlano := AllTrim(aEmergencia[nPlano][2])
TJK->(DbSeek(xFilial("TJK")+AllTrim(cPlano)))
cNome := TJK->TJK_DESPLA

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ GetDados do Folder "Participantes" ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHeader := {}
aCols := {}
DbSelectArea("TJT")
If TJT->(DbSeek(xFilial("TJT")+cPlano))

       nOpcx:=3
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³ Montando aHeader                                             ³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       dbSelectArea("SX3")
       dbSetOrder(2)
       nUsado:=0
       aHeader:={}

       dbSeek("RA_NOME")
       nUsado:=nUsado+1
       AADD(aHeader,{ Trim( x3_titulo ),x3_campo,x3_picture,x3_tamanho,x3_decimal,x3_valid,x3_usado,x3_tipo,x3_arquivo,x3_context,x3_f3,.F.,.F.} )

       dbSeek("RJ_DESC")
       nUsado:=nUsado+1
       AADD(aHeader,{ Trim(STR0040),x3_campo,x3_picture,x3_tamanho,x3_decimal,x3_valid,x3_usado,x3_tipo,x3_arquivo,x3_context,x3_f3,x3_when } ) 

       dbSeek("TJY_AVISAD")
       nUsado:=nUsado+1
       AADD(aHeader,{ Trim( x3_titulo),x3_campo,x3_picture,x3_tamanho,x3_decimal,x3_valid,x3_usado,x3_tipo,x3_arquivo,x3_context,x3_f3,.F.,.F. } ) 

       dbSeek("TJY_DATA")
       nUsado:=nUsado+1
       AADD(aHeader,{ Trim( x3_titulo),x3_campo,x3_picture,x3_tamanho,x3_decimal,x3_valid,x3_usado,x3_tipo,x3_arquivo,x3_context,x3_f3,.F.,.F. } ) 

       dbSeek("TJY_HORA")
       nUsado:=nUsado+1
       AADD(aHeader,{ Trim( x3_titulo),x3_campo,x3_picture,x3_tamanho,x3_decimal,x3_valid,x3_usado,x3_tipo,x3_arquivo,x3_context,x3_f3,.F.,.F. } ) 

       dbSeek("TJY_LOGIN")
       nUsado:=nUsado+1
       AADD(aHeader,{ STR0016,x3_campo,x3_picture,x3_tamanho,x3_decimal,x3_valid,x3_usado,x3_tipo,x3_arquivo,x3_context,x3_f3,.F.,.F.} )  //"Informante"
       
       nNomePa := aSCAN(aHEADER, {|x| AllTrim(Upper(X[2])) == "RA_NOME" })
       nDescFu := aSCAN(aHEADER, {|x| AllTrim(Upper(X[2])) == "RJ_DESC" })
       nAviso  := aSCAN(aHEADER, {|x| AllTrim(Upper(X[2])) == "TJY_AVISAD" })
       nData   := aSCAN(aHEADER, {|x| AllTrim(Upper(X[2])) == "TJY_DATA" })
       nHora   := aSCAN(aHEADER, {|x| AllTrim(Upper(X[2])) == "TJY_HORA" })
       nLogin  := aSCAN(aHEADER, {|x| AllTrim(Upper(X[2])) == "TJY_LOGIN" })
       DbSetOrder(1)

       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³ Checa quantidade de linhas utilizadas                        ³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       
       nCnt   := 0
       nItens := 0
       
    	 DbSelectArea("TJT")
       Do While !EOF()                         .And.;
          TJT->TJT_FILIAL == xFilial("TJT")   .And.;
          cPlano == TJT->TJT_CODPLA
          nCnt := nCnt + 1
          Dbskip()
       End

       If nCnt > 0

          aCols:=Array(nCnt,nUsado+1)

          dbSelectArea("TJT")
          dbSetOrder(1)
          dbSeek(xFilial("TJT")+cPlano)

          nCnt := 0
          nUsado:=0 
          Do While !EOF()                        .And.;
             TJT->TJT_FILIAL == xFilial("TJT")   .And.;
             cPlano == TJT->TJT_CODPLA

             nCnt := nCnt + 1
             nUsado := nUsado + 1

            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Montando aCols                                               ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 

             DbSelectArea("SRA")
             DbSetOrder(1)
             DbSeek(xFilial("SRA")+TJT->TJT_CODPAR)        
             aAdd( aCodFun, { TJT->TJT_CODPAR } )
             aCols[nCnt][nNomePa] := SRA->RA_NOME	  
   			 aCols[nCnt][nAviso]  := " "
   			 aCols[nCnt][nData]   := CtoD(Space(8))
   			 aCols[nCnt][nHora]   := Space(5)       
   			 aCols[nCnt][nLogin]  := Space(Len(SRA->RA_NOME))
				 
             DbSelectArea("SRJ")
             DbSetOrder(1)
             DbSeek(xFilial("SRJ")+TJT->TJT_CODFUN)
				 aCols[nCnt][nDescFu] := SRJ->RJ_DESC	 
				 
				 If lSel
					 aCols[nCnt][nAviso] := aAviso[nCnt][3]
					 aCols[nCnt][nData]  := aAviso[nCnt][5]
					 aCols[nCnt][nHora]  := aAviso[nCnt][6]
					 aCols[nCnt][nLogin] := aAviso[nCnt][7]
				 Else
					 DbSelectArea("TJY")
					 DbSetOrder(1)
					 DbSeek(xFilial("TJY")+TJX->TJX_CODOCO+TJT->TJT_CODPAR)
					 Do While !Eof() .and. 	xFilial("TJY") == TJY->TJY_FILIAL .and.;
					 								TJX->TJX_CODOCO == TJY->TJY_CODOCO .and.;
					 								TJT->TJT_CODPAR == TJY->TJY_MAT
						 aAdd( aAviso, { M->TJX_CODOCO,TJT->TJT_CODPAR,TJY->TJY_AVISAD,TJY->TJY_OBSERV,TJY->TJY_DATA,TJY->TJY_HORA,TJY->TJY_LOGIN } )
						 aCols[nCnt][nAviso] := TJY->TJY_AVISAD
						 aCols[nCnt][nData]  := TJY->TJY_DATA
						 aCols[nCnt][nHora]  := TJY->TJY_HORA
						 aCols[nCnt][nLogin] := TJY->TJY_LOGIN
						 
		 				 DbSelectArea("TJY")
						 DbSkip()
					 End
				 EndIf
				 
				 aCols[nCnt][ len(aCols[nCnt]) ] := .f.
				 
             nItens := nItens + 1
             lRefresh := .t.
             dbSelectArea("TJT")
             dbSkip()
          End
       Endif

       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³ Variaveis do Rodape do Modelo 2                              ³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       nLinGetD:=0
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³ Titulo da Janela                                             ³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       cTitulo:= STR0017  //"Ocorrência do Plano de Atendimento Emergencial"

       cTudoOk  :="MDT835TUDO()"
       cLinhaOk :="MDT835Lin()"

       nOpcao := 1              
       If Empty(aCols)                      
		   aCols := BlankGetd(aHeader)
		 Endif

	    aSvHeader[2] := aCLONE(aHeader)
   	 aSvCols[2]   := aCLONE(aCols)
   	 n := Len(aCols)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ GetDados do Folder "Contatos Externos" ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   
		nOpcx:=3

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Montando aHeader															  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aHeader := {}
		aCols := {}
		dbSelectArea("SX3")
		dbSetOrder(2)
		nUsado:=0
		aHeader:={}
		aCols := {}
		dbSeek("TJW_DESCON")
		nUsado:=nUsado+1
		AADD(aHeader,{ STR0018,x3_campo,x3_picture,x3_tamanho,x3_decimal,x3_valid,x3_usado,x3_tipo,x3_arquivo,x3_context,x3_f3,x3_when} )  //"Descrição do Contato"
		
		dbSeek("TJW_NOMFOR")
		nUsado:=nUsado+1
		AADD(aHeader,{ STR0019,x3_campo,x3_picture,x3_tamanho,x3_decimal,x3_valid,x3_usado,x3_tipo,x3_arquivo,x3_context,x3_f3,x3_when } )  //"Descrição do Fornecedor"
		
		dbSeek("TJW_FONE")
		nUsado:=nUsado+1
		AADD(aHeader,{ Trim( x3_titulo),x3_campo,x3_picture,x3_tamanho,x3_decimal,x3_valid,x3_usado,x3_tipo,x3_arquivo,x3_context,x3_f3,x3_when } )
		
		dbSeek("TJW_EMAIL")
		nUsado:=nUsado+1
		AADD(aHeader,{ STR0020,x3_campo,x3_picture,x3_tamanho,x3_decimal,x3_valid,x3_usado,x3_tipo,x3_arquivo,x3_context,x3_f3,x3_when } )  //"Endereço de E-mail"
		
		dbSeek("TKC_AVISAD")
		nUsado:=nUsado+1
		AADD(aHeader,{ Trim( x3_titulo),x3_campo,x3_picture,x3_tamanho,x3_decimal,"MDTVALTKC()",x3_usado,x3_tipo,x3_arquivo,x3_context,x3_f3,x3_when } )
			
		dbSeek("TKC_DTCONT")
		nUsado:=nUsado+1
		AADD(aHeader,{ Trim( x3_titulo),x3_campo,x3_picture,x3_tamanho,x3_decimal,x3_valid,x3_usado,x3_tipo,x3_arquivo,x3_context,x3_f3,x3_when } )
		
		dbSeek("TKC_HRCONT")
		nUsado:=nUsado+1
		AADD(aHeader,{ Trim( x3_titulo),x3_campo,x3_picture,x3_tamanho,x3_decimal,x3_valid,x3_usado,x3_tipo,x3_arquivo,x3_context,x3_f3,x3_when } )
/*		
		dbSeek("TKC_DTCHEG")
		nUsado:=nUsado+1
		AADD(aHeader,{ Trim( x3_titulo),x3_campo,x3_picture,x3_tamanho,x3_decimal,x3_valid,x3_usado,x3_tipo,x3_arquivo,x3_context,x3_f3,x3_when } )
		
		dbSeek("TKC_HRCHEG")
		nUsado:=nUsado+1
		AADD(aHeader,{ Trim( x3_titulo),x3_campo,x3_picture,x3_tamanho,x3_decimal,x3_valid,x3_usado,x3_tipo,x3_arquivo,x3_context,x3_f3,x3_when } )
*/
		nDesCont	:= aSCAN(aHeader, {|x| AllTrim(Upper(X[2])) == "TJW_DESCON" })
		nDesFor		:= aSCAN(aHeader, {|x| AllTrim(Upper(X[2])) == "TJW_NOMFOR" })
		nFoneCont	:= aSCAN(aHeader, {|x| AllTrim(Upper(X[2])) == "TJW_FONE" })
		nMailCont	:= aSCAN(aHeader, {|x| AllTrim(Upper(X[2])) == "TJW_EMAIL" })
		nAvisCont	:= aSCAN(aHeader, {|x| AllTrim(Upper(X[2])) == "TKC_AVISAD" })
		nDataCont	:= aSCAN(aHeader, {|x| AllTrim(Upper(X[2])) == "TKC_DTCONT" })
		nHoraCont	:= aSCAN(aHeader, {|x| AllTrim(Upper(X[2])) == "TKC_HRCONT" })

		DbSetOrder(1)
		
		dbSelectArea("TJW")
		dbSetOrder(1)
		If TJW->(DbSeek(xFilial("TJW")+cPlano))
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Checa quantidade de linhas utilizadas                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nCnt   := 0
			nItensCont := 0
					
			DbSelectArea("TJW")
			dbSeek(xFilial("TJW")+cPlano)
			Do While !EOF()                         .And.;
				TJW->TJW_FILIAL == xFilial("TJW")   .And.;
				cPlano == TJW->TJW_CODPLA
				nCnt := nCnt + 1
				Dbskip()
			End
			
			If nCnt > 0
				
				aCols := Array(nCnt,nUsado+1)
				
				nCnt   := 0
				nItensCont := 0
				dbSelectArea("TJW")
				dbSetOrder(1)
				dbSeek(xFilial("TJW")+cPlano)
				Do While !EOF()								.And.;
					TJW->TJW_FILIAL == xFilial("TJW")	.And.;
					cPlano == TJW->TJW_CODPLA
					
					nCnt := nCnt + 1
					nUsado := nUsado + 1
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Montando aCols                                               ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					
					aCols[nCnt][nDesCont]	:= TJW->TJW_DESCON
					aCols[nCnt][nDesFor]		:= " "
					aCols[nCnt][nFoneCont]	:= TJW->TJW_FONE
					aCols[nCnt][nMailCont]	:= TJW->TJW_EMAIL    
					aCols[nCnt][nAvisCont]	:= " "
					aCols[nCnt][nDataCont]	:= CtoD(Space(8))
					aCols[nCnt][nHoraCont]	:= Space(5)
					DbSelectArea("SA2")
					DbSetOrder(1)
					If DbSeek(xFilial("SA2")+TJW->TJW_FORNEC)
						aCols[nCnt][nDesFor]	:= SA2->A2_NOME
					EndIf
					
					If lSel
						aCols[nCnt][nAvisCont]	:= aCont[nCnt][3]
						aCols[nCnt][nDataCont]	:= aCont[nCnt][4]
						aCols[nCnt][nHoraCont]	:= aCont[nCnt][5]
					Else
						DbSelectArea("TKC")
						DbSetOrder(1)
						If DbSeek(xFilial("TKC")+M->TJX_CODOCO+TJW->TJW_CODCON)
	
							aCols[nCnt][nAvisCont]	:= TKC->TKC_AVISAD
							aCols[nCnt][nDataCont]	:= TKC->TKC_DTCONT
							aCols[nCnt][nHoraCont]	:= TKC->TKC_HRCONT
	
							aAdd( aCont, { M->TJX_CODOCO,TJW->TJW_CODCON,TKC->TKC_AVISAD,TKC->TKC_DTCONT,TKC->TKC_HRCONT } )
						EndIf
					EndIf

					aCols[nCnt][ len(aCols[nCnt]) ] := .f.

					nItensCont := nItensCont + 1
					lRefresh := .t.
					dbSelectArea("TJW")
					dbSkip()
				End
			EndIf									
		EndIf

		If Empty(aCols)
		   aCols := BlankGetd(aHeader)
		Endif
		aSvHeader[3] := aClone(aHeader)
		aSvCols[3]   := aClone(aCols)
		n := Len(aCols)

      DEFINE MSDIALOG oDlgC TITLE OemToAnsi(cTitulo) From aSize[7],0 To aSize[6],aSize[5] OF oMainWnd PIXEL
		oPnl := TPanel():New(00,00,,oDlgC,,,,,,aSize[5],aSize[6],.F.,.F.)
			oPnl:Align := CONTROL_ALIGN_ALLCLIENT
			
      oFolder2 := TFolder():New(1.5,0,aTitles,aPages,oPnl,,,,.f.,.f.,aSize[3],aSize[4]-30,)
	   oFolder2:aDialogs[1]:oFont := oDlgC:oFont
	   oFolder2:aDialogs[2]:oFont := oDlgC:oFont
	   
      @ 0.5,1   SAY OemToAnsi(STR0021)  of oPnl//"Plano"
      @ 0.4,4   MSGET cPlano Size 038,08 of oPnl When .f.
      @ 0.5,11  SAY OemToAnsi(STR0022)  of oPnl//"Descrição"
      @ 0.4,15  MSGET cNome Size 190,08 of oPnl When .f.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder 01                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		 aHeader := aClone(aSvHeader[2])
		 aCols   := aClone(aSvCols[2])
		 n := Len(aCols)

       oGet01 := MSGetDados():New(1,1,102,315,2,cLinhaOk,cTudoOk,"",.F.,,,,nItens,,,,,oFolder2:aDialogs[1])
		 If nOpc == 3 .or. nOpc == 4
			 oGet01:oBrowse:blDblClick := { || MDT835Aviso(aCols) }
		 Endif
     	 oGet01:oBrowse:bGotFocus  := {|| EntraGet(2)}
     	 oGet01:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
       oGet01:oBrowse:Default()
       oGet01:oBrowse:Refresh()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder 02                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		aHeader := aClone(aSvHeader[3])
	 	aCols   := aClone(aSvCols[3])
		n := Len(aCols)

      oGet02 := MSGetDados():New(1,1,102,315,nOpc,cLinhaOk,cTudoOk,"",.F.,,,,nItensCont,,,,,oFolder2:aDialogs[2])
     	oGet02:oBrowse:bGotFocus  := {|| EntraGet(3)}
     	oGet02:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT	
     	oGet02:oBrowse:Default()
		oGet02:oBROWSE:REFRESH()

		aHeader := aClone(aSvHeader[2])
		aCols   := aClone(aSvCols[2])
		n := Len(aCols)

		oGet01:oBrowse:Refresh()
		oGet01:Refresh()


		 Activate Dialog oDlgC On Init (EnchoiceBar(oDlgC,{|| lOk:=.T.,If(MDT835Val(nOpcx,nOpc),oDlgC:End(),lOk := .f.)},{|| nOk:= 0,oDlgC:End()})) Centered

EndIf

aHeader := aClone(aSvHeader[1])
aCols   := aClone(aSvCols[1])
n := Len(aCols)

RestArea(aOldArea)

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT835Aviso ³ Autor ³ Jackson Machado		³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta a tela de Aviso dos participantes da ocorrencia.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTA835                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         Atualizacoes Sofridas Desde a Construcao Inicial.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function MDT835Aviso(aCols)
Local oDlg1,oRad,nOpca := 0,nPos
Private lMemo := .f.,nAvisado := 1,oMemo,cMemo := "",oHrAviso,cHrAviso := aCols[n][5],oDtAviso, dDtAviso := aCols[n][4],;
		  oNomeInf,cNomeInf,oMenu

aCols := aClone(aSvCols[2])
aHeader := aClone(aSvHeader[2])

Define MsDialog oDlg1 Title OemToAnsi(STR0023) From 6.5,10 To 24.7,64 Of oMainWnd  //"Aviso"
oPnlPai := TPanel():New(00,00,,oDlg1,,,,,,64,24.7,.F.,.F.)
	oPnlPai:Align := CONTROL_ALIGN_ALLCLIENT
	
@ 0.5,1   SAY OemToAnsi(STR0024) of oPnlPai //"Participante"
@ 0.4,5   MSGET aCols[n][1] Size 115,08 When .f. of oPnlPai

@ 1.5,1   SAY OemToAnsi(STR0025) of oPnlPai  //"Funcao"
@ 1.4,5   MSGET aCols[n][2] Size 115,08 When .f. of oPnlPai

@ 0.5,160 To 30,207 Label STR0026 of oPnlPai Pixel  //"Avisado?" 
If !Empty(aCols[n][4])
	nAvisado := Val(aCols[n][3])
EndIf
@ 5.5,167 Radio oRad Var nAvisado Items STR0027,STR0028 On Change MDT835Rad() 3D Size 35,10 of oPnlPai Pixel //"Sim"###"Não"

@ 5.5,1  Say OemToAnsi(STR0029)  of oPnlPai//"Motivo pelo qual o participante não foi avisado:"
nPos := aScan( aAviso, { |x| x[2] == aCodFun[n][1] } )
If  nPos <> 0
	cMemo := aAviso[nPos][4]
EndIf
@ 80,7   Get oMemo Var cMemo MEMO of oPnlPai Size 200,40 Pixel
oMemo:lReadOnly := IIF(nAvisado == 1,.t.,.f.)
NgHelp("cMemo",STR0041)

If Empty(aCols[n][6])
	DbSelectArea("SRA")
	DbSetOrder(6)
	DbSeek(Upper(SubStr( cUsuario, 7, 15 )))
	cNomeInf := SRA->RA_NOME
Else
	cNomeInf := aCols[n][6]
EndIf

@ 2.5,1   SAY OemToAnsi(STR0016) of oPnlPai //"Informante"
@ 2.4,5   MSGET oNomeInf Var cNomeInf Size 115,08 of oPnlPai When .f.

@ 3.5,1   SAY OemToAnsi(STR0030) of oPnlPai //"Data Aviso"
@ 3.4,5   MSGET oDtAviso Var dDtAviso Size 50,08 of oPnlPai Picture "99/99/9999" HASBUTTON
oDtAviso:lReadOnly := IIF(nAvisado == 2,.t.,.f.)
oDtAviso:Refresh()
NgHelp("dDtAviso",STR0041)

@ 4.5,1   SAY OemToAnsi(STR0031) of oPnlPai  //"Hora Aviso"
@ 4.4,5   MSGET oHrAviso Var cHrAviso Size 30,08 of oPnlPai Picture "99:99" Valid AtVldHora(cHrAviso)
oHrAviso:lReadOnly := IIF(nAvisado == 2,.t.,.f.)
oHrAviso:Refresh()
NgHelp("cHrAviso",STR0042)

Activate MsDialog oDlg1 On Init EnchoiceBar(oDlg1,{||nopca:=1,oDlg1:End()},{||oDlg1:End()}) Centered

If nOpca == 1
	If nPos == 0
		aAdd( aAviso, { M->TJX_CODOCO,aCodFun[n][1],Str(nAvisado,1),cMemo,dDtAviso,cHrAviso,Upper(SubStr( cUsuario, 7, 15 )) } )
	Else                       
		aAviso[nPos][3] := Str(nAvisado,1)
		aAviso[nPos][4] := cMemo
		aAviso[nPos][5] := dDtAviso
		aAviso[nPos][6] := cHrAviso
		aAviso[nPos][7] := Upper(SubStr( cUsuario, 7, 15 ))
	EndIf
	aCols[n][nAviso] := Str(nAvisado,1)
	aCols[n][nData] := dDtAviso
	aCols[n][nHora] := cHrAviso
	aCols[n][6] := cNomeInf
EndIf

aSvCols[2]   := aClone(aCols)

Return aCols

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT835Pesq  ³ Autor ³ Jackson Machado		³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Pesquisa na arvore os Locais.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTA835                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         Atualizacoes Sofridas Desde a Construcao Inicial.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function MDT835Rad()

If nAvisado == 2
	oMemo:lReadOnly := .f.
	oDtAviso:lReadOnly := .t.
	oHrAviso:lReadOnly := .t.
	dDtAviso := CtoD(Space(8))
	cHrAviso := Space(5)
	oMemo:Refresh()
	oDtAviso:Refresh()
	oHrAviso:Refresh()
Else
	oMemo:lReadOnly := .t.
	oDtAviso:lReadOnly := .f.
	oHrAviso:lReadOnly := .f.
	cMemo := " "         
	oMemo:Refresh()	
	oDtAviso:Refresh()
	oHrAviso:Refresh()
EndIf	            

Return .t.
         

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT835OBRIG ³ Autor ³ Jackson Machado		 ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Faz validacao antes de gravar.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMDT                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³         Atualizacoes Sofridas Desde a Construcao Inicial.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT835Obrig(nOpcx)
Local aOldArea := GetArea() // Guarda variaveis de alias e indice
Local i,x:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verificando se todos os campos obrigatorios foram preenchidos.    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Dando refresh nos arrays
aColsRes := aClone(oGetRes:aCols)
aColsEnv := aClone(oGetEnv:aCols)
If nOpcx != 2 .and. nOpcx != 5 
	// Verifica Enchoice
	If !Obrigatorio(oEnchoice:aGets,oEnchoice:aTela)
		Return .F.
	EndIf
	//Verifica GetDados
	If !MDT835LIOK("TKY",.T.)
		Return .F.
	Endif
	If !MDT835LIOK("TJZ",.T.)
		Return .F.
	Endif
Endif
If nOpcx == 3
	If Len(aLocal) == 0
		Help(" ",1,STR0011,,STR0032,3,1)  //"Atenção"###"A seleção de um Plano de Atendimento Emergencial é obrigatória."
		Return .f.
	Else
		For i:= 1 To Len( aLocal )
			If aLocal[i][2]
				x++
			EndIf
		Next
	EndIf
EndIf

If nOpcx == 3 .or. nOpcx == 4
	If !MDT835Grava(nOpcx)
		Return .F.
	EndIf
Endif

RestArea(aOldArea)
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT835Grava ³ Autor ³ Jackson Machado		³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao para Gravacao.                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTA835                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         Atualizacoes Sofridas Desde a Construcao Inicial.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT835Grava(nOpcx)
Local i, y, nColDel, j
Local cValue
Local aAreaRes 
Local nOrd, cKey, cWhile, cKey2 
/*
If nOpcx == 3
	cPlano := SubStr(oTree:GetCargo(),1,3)
EndIf
*/

nPlano := aScan( aEmergencia, {|x| x[1] == cNivOco } )

If nPlano == 0
   Return .f.
EndIf

cPlano := AllTrim(aEmergencia[nPlano][2])

DbSelectArea("TJK")
DbSetOrder(1)
DbSeek(xFilial("TJK")+cPlano)
cDesPla := SubStr(TJK->TJK_DESPLA,1,60)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Manipula a tabela TJX³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea("TJX")
DbSetOrder(1)
If DbSeek(xFilial("TJX")+M->TJX_CODOCO)
   RecLock("TJX",.f.)	
Else                    
   RecLock("TJX",.t.)	
EndIf             

If nOpcx <> 5
	For i := 1 To fCount()
		cValue := "M->" + FieldName(i)
		If "_FILIAL" $ Upper(cValue) .And. nOpcx == 3
			&cValue := xFilial("TJX")
		ElseIf "_CODPLA" $ Upper(cValue) .And. nOpcx == 3
			&cValue := cPlano
		EndIf
		FieldPut(i, &cValue)
	Next i
Else
   DbDelete()
EndIf

MsUnLock("TJX")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Manipula a tabela TJJ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty( TRBSGB->CARGO )
	cCargo := "LOC"
Else
	cCargo := TRBSGB->CARGO
EndIf

If nOpcx == 5
   TJJ->(DbSetOrder(1))	
   If TJJ->(DbSeek(xFilial("TJJ")+M->TJX_CODOCO+cPlano+"001"))
   	  While !TJJ->(Eof()) .and. xFilial("TJJ") == TJJ->TJJ_FILIAL .and.;
					    	  	 TJJ->TJJ_CODOCO == M->TJX_CODOCO	.and.;
					    	  	 TJJ->TJJ_CODPLA == cPlano		.and.;
					    	  	 TJJ->TJJ_CODEST == "001"
 			RecLock("TJJ",.f.)
 			DbDelete()
  	    	MsUnLock("TJJ")
    	  	TJJ->(DbSkip())
   	  End
   EndIf
Else
	For i:= 1 To Len( aLocal )
	   DbSelectArea("TRBSGB")
	   DbSetOrder(2)
	   If DbSeek("001"+aLocal[i][1] )
	   	  DbSelectArea("TJJ")
	   	  DbSetOrder(1)
	   	  If !DbSeek(xFilial("TJJ")+M->TJX_CODOCO+cPlano+"001"+aLocal[i][1])
	   	  	 	RecLock("TJJ",.T.)
	   	  	 	TJJ->TJJ_FILIAL := xFilial("TJJ")
	   	  	 	TJJ->TJJ_CODOCO := M->TJX_CODOCO
	   	  	 	TJJ->TJJ_CODPLA := cPlano
	   	  	 	TJJ->TJJ_CODEST := "001"
	   	  	 	TJJ->TJJ_CODNIV := aLocal[i][1]
	   	  	 	TJJ->TJJ_NIVSUP := TRBSGB->NIVSUP
	   	  	 	MsUnLock("TJJ")  
	   	  Else 
	   	  	 	RecLock("TJJ",.f.)	
	   	  	 	TJJ->TJJ_FILIAL := xFilial("TJJ")
	   	  	 	TJJ->TJJ_CODOCO := M->TJX_CODOCO
	   	  	 	TJJ->TJJ_CODPLA := cPlano
	   	  	 	TJJ->TJJ_CODEST := "001"
	   	  	 	TJJ->TJJ_CODNIV := aLocal[i][1]
	   	  	 	TJJ->TJJ_NIVSUP := TRBSGB->NIVSUP
	   	  	 	MsUnLock("TJJ")	   	  	 	
	   	  EndIf
	   Endif
	Next
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Manipula a tabela TJY³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

For i:= 1 To Len(aAviso)
	DbSelectArea("TJY")
	DbSetOrder(1)
	If DbSeek(xFilial("TJY")+M->TJX_CODOCO+aAviso[i][2])
	   RecLock("TJY",.f.)	
	Else                    
   	RecLock("TJY",.t.)	
	EndIf             

	If nOpcx <> 5
  		TJY->TJY_FILIAL	:= xFilial("TJY")
  	   TJY->TJY_CODOCO	:= aAviso[i][1]
   	TJY->TJY_MAT    	:= aAviso[i][2]
   	TJY->TJY_AVISAD 	:= aAviso[i][3]                   			
   	TJY->TJY_OBSERV 	:= aAviso[i][4]
   	TJY->TJY_DATA		:= aAviso[i][5]
   	TJY->TJY_HORA		:= aAviso[i][6]
   	TJY->TJY_LOGIN		:= aAviso[i][7]
	Else 
   	DbDelete()	
	EndIf   
	MsUnLock("TJY")	
	
Next i		                 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Manipula a tabela TKW³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("TKW")
DbSetOrder(1)
If DbSeek(xFilial("TKW")+cPlano+M->TJX_CODOCO+DTOS(M->TJX_DATA)+M->TJX_HORA)
   RecLock("TKW",.f.)	
Else                    
   RecLock("TKW",.t.)	
EndIf

If nOpcx <> 5
   TKW->TKW_FILIAL := xFilial("TKW")
   TKW->TKW_CODPLA := cPlano
   aAreaRes := GetArea()
   dbSelectArea("TJK")
   dbSetOrder(1)
   If dbSeek(xFilial("TJK")+cPlano)
   	TKW->TKW_DESPLA := TJK->TJK_DESPLA
   Endif
	TKW->TKW_CODOCO := M->TJX_CODOCO
   TKW->TKW_DATA   := M->TJX_DATA
   TKW->TKW_HORA   := M->TJX_HORA
Else
   DbDelete()
EndIf

MsUnLock("TKW")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Manipula a tabela TKX³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpcx <> 5
	dbSelectArea("TJS")
	dbSetOrder(1)
	dbSeek(xFilial("TJS")+cPlano)
	While !Eof() .and. xFilial("TJS") == TJS->TJS_FILIAL .and. TJS->TJS_CODPLA == cPlano
		DbSelectArea("TKX")
		DbSetOrder(2)
		If DbSeek(xFilial("TKX")+cPlano+TJS->TJS_CODACA+M->TJX_CODOCO)
		   RecLock("TKX",.f.)
		Else
		   RecLock("TKX",.t.)
		EndIf

		If nOpcx <> 5
		   TKX->TKX_FILIAL := xFilial("TKX")
		   TKX->TKX_CODPLA := cPlano
		   TKX->TKX_CODOCO := M->TJX_CODOCO
		   TKX->TKX_DTOCO  := M->TJX_DATA
		   TKX->TKX_HROCO  := M->TJX_HORA
		   TKX->TKX_CODACA := TJS->TJS_CODACA
		   TKX->TKX_DESACA := TJS->TJS_DESACA
		Else
		   DbDelete()
		EndIf
		MsUnLock("TKX")

		DbSelectArea("TJS")
		DbSetOrder(1)
		DbSkip()
	End
Else
	dbSelectArea("TKX")
	dbSetOrder(1)
	dbSeek(xFilial("TKX")+cPlano+M->TJX_CODOCO)
	While !Eof() .And. TKX->TKX_FILIAL == xFilial("TKX") .And. TKX->TKX_CODPLA == cPlano .And. TKX->TKX_CODOCO == M->TJX_CODOCO
	   RecLock("TKX",.f.)
	   dbDelete()
	   MsUnLock("TKX")
		dbSelectArea("TKX")
		dbSetOrder(1)
		dbSkip()
	End
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Manipula a tabela TKY³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosCod := aScan( aHeaderEnv,{|x| Trim(Upper(x[2])) == "TKY_TIPENV"})
nPosMat := aScan( aHeaderEnv,{|x| Trim(Upper(x[2])) == "TKY_CODMAT"}) 
nPosNom := aScan( aHeaderEnv,{|x| Trim(Upper(x[2])) == "TKY_NOME"}) 

nOrd 	:= 1
cKey 	:= xFilial("TKY")+M->TJX_CODOCO
cWhile:= "xFilial('TKY')+M->TJX_CODOCO == TKY->TKY_FILIAL+TKY->TKY_CODOCO"
If nOpcx == 5
	dbSelectArea("TKY")
	dbSetOrder(nOrd)
	dbSeek(cKey)
	While !Eof() .and. &(cWhile)
		RecLock("TKY",.f.)
		DbDelete()
		MsUnLock("TKY")
		dbSelectArea("TKY")
		dbSkip()
	End
Else
	If Len(aColsEnv) > 0
		//Coloca os deletados por primeiro
		aSORT(aColsEnv,,, { |x, y| x[Len(aColsEnv[1])] .and. !y[Len(aColsEnv[1])] } )
	
		For i:=1 to Len(aColsEnv)
			If !aColsEnv[i][Len(aColsEnv[i])] .and. !Empty(aColsEnv[i][nPosCod])
				If aColsEnv[i][nPosCod] = "1"
					nOrd := 1
					nPos := nPosMat
				Elseif aColsEnv[i][nPosCod] = "2"
					nOrd := 2
					nPos := nPosNom
				Endif
				dbSelectArea("TKY")
				dbSetOrder(nOrd)
				If dbSeek(xFilial("TKY")+M->TJX_CODOCO+aColsEnv[i][nPos])
					RecLock("TKY",.F.)
				Else
					RecLock("TKY",.T.)
				Endif
				For j:=1 to FCount()
					If "_FILIAL"$Upper(FieldName(j))
						FieldPut(j, xFilial("TKY"))
					ElseIf "_CODOCO"$Upper(FieldName(j))
						FieldPut(j, M->TJX_CODOCO)
					ElseIf "_CLIENT"$Upper(FieldName(j))
						FieldPut(j, SA1->A1_COD)
					ElseIf "_LOJA"$Upper(FieldName(j))
						FieldPut(j, SA1->A1_LOJA)
					ElseIf (nPos := aScan(aHeaderEnv, {|x| Trim(Upper(x[2])) == Trim(Upper(FieldName(j))) }) ) > 0
						FieldPut(j, aColsEnv[i][nPos])
					Endif
				Next j
				MsUnlock("TKY")
			Elseif (!Empty(aColsEnv[i][nPosMat]) .AND. aColsEnv[i][nPosCod] = '1') .or. ;
					 ( Empty(aColsEnv[i][nPosMat]) .AND. aColsEnv[i][nPosCod] = '2' .AND. !Empty(aColsEnv[i][nPosNome]))
				If aColsEnv[i][nPosCod] = "1"
					nOrd := 1
					nPos := nPosMat
				Elseif aColsEnv[i][nPosCod] = "2"
					nOrd := 2
					nPos := nPosNom
				Endif
				dbSelectArea("TKY")
				dbSetOrder(nOrd)
				If dbSeek(xFilial("TKY")+M->TJX_CODOCO+aColsEnv[i][nPosCod])
					RecLock("TKY",.F.)
					dbDelete()
					MsUnlock("TKY")
				Endif
			Endif
		Next i
	Endif
	dbSelectArea("TKY")
	dbSetOrder(nOrd)
	dbSeek(cKey)
	While !Eof() .and. &(cWhile)
		If TKY->TKY_TIPENV == '1'
			If aScan( aColsEnv,{|x| x[nPosMat] == TKY->TKY_CODMAT .AND. !x[Len(x)]}) == 0
				RecLock("TKY",.f.)
				DbDelete()
				MsUnLock("TKY")
			Endif
		Elseif TKR->TKR_TIPPAR == '2'
			If aScan( aColsEnv,{|x| x[nPosNom] == TKY->TKY_NOME .AND. !x[Len(x)]}) == 0
				RecLock("TKY",.f.)
				DbDelete()
				MsUnLock("TKY")
			Endif
		Endif
		dbSelectArea("TKY")
		dbSkip()
	End
		
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Manipula a tabela TKC³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

For i:= 1 To Len(aCont)
	DbSelectArea("TKC")
	DbSetOrder(1)
	If DbSeek(xFilial("TKC")+M->TJX_CODOCO+aCont[i][2])
		RecLock("TKC",.f.)
	Else
   		RecLock("TKC",.t.)
	EndIf

	If nOpcx <> 5
  		TKC->TKC_FILIAL := xFilial("TKC")
  	    TKC->TKC_CODOCO := aCont[i][1]
	   	TKC->TKC_CODCON := aCont[i][2]
	   	TKC->TKC_AVISAD := aCont[i][3]
	   	If aCont[i][3] == "2"
	   		TKC->TKC_DTCONT := STOD(Space(8))
	   		TKC->TKC_HRCONT := Space(5)
		   	TKC->TKC_DTCHEG := STOD(Space(8))
	        TKC->TKC_HRCHEG := Space(5)
	    Else
	    	TKC->TKC_DTCONT := aCont[i][4]
	   		TKC->TKC_HRCONT := aCont[i][5]
	   	Endif
	Else 
   		DbDelete()	
	EndIf   
	MsUnLock("TKC")	
	
Next i		                 

If nOpcx == 5
	DbSelectArea("TKC")
	DbSetOrder(1)
	If DbSeek(xFilial("TKC")+M->TJX_CODOCO)
		While !Eof() .AND. xFilial("TKC")+M->TJX_CODOCO == TKC->TKC_FILIAL+TKC_CODOCO
			RecLock("TKC",.F.)
			DbDelete()
			TKC->(MsUnLock())
			dbSkip()
		End
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Manipula a tabela TJZ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosCod := aScan( aHeaderRes,{|x| Trim(Upper(x[2])) == "TJZ_CODRES"})
nOrd 	:= 1
cKey 	:= xFilial("TJZ")+M->TJX_CODOCO
cWhile	:= "xFilial('TJZ')+M->TJX_CODOCO == TJZ->TJZ_FILIAL+TJZ->TJZ_CODOCO"
If nOpcx == 5
	dbSelectArea("TJZ")
	dbSetOrder(nOrd)
	dbSeek(cKey)
	While !Eof() .and. &(cWhile)
		RecLock("TJZ",.f.)
		DbDelete()
		MsUnLock("TJZ")
		dbSelectArea("TJZ")
		dbSkip()
	End
Else
	If Len(aColsRes) > 0
		//Coloca os deletados por primeiro
		aSORT(aColsRes,,, { |x, y| x[Len(aColsRes[1])] .and. !y[Len(aColsRes[1])] } )
	
		For i:=1 to Len(aColsRes)
			If !aColsRes[i][Len(aColsRes[i])] .and. !Empty(aColsRes[i][nPosCod])
				dbSelectArea("TJZ")
				dbSetOrder(nOrd)
				If dbSeek(xFilial("TJZ")+M->TJX_CODOCO+aColsRes[i][nPosCod])
					RecLock("TJZ",.F.)
				Else
					RecLock("TJZ",.T.)
				Endif
				For j:=1 to FCount()
					If "_FILIAL"$Upper(FieldName(j))
						FieldPut(j, xFilial("TJZ"))
					ElseIf "_CODOCO"$Upper(FieldName(j))
						FieldPut(j, M->TJX_CODOCO)
					ElseIf "_CLIENT"$Upper(FieldName(j))
						FieldPut(j, SA1->A1_COD)
					ElseIf "_LOJA"$Upper(FieldName(j))
						FieldPut(j, SA1->A1_LOJA)
					ElseIf (nPos := aScan(aHeaderRes, {|x| Trim(Upper(x[2])) == Trim(Upper(FieldName(j))) }) ) > 0
						FieldPut(j, aColsRes[i][nPos])
					Endif
				Next j
				MsUnlock("TJZ")
			Elseif !Empty(aColsRes[i][nPosCod])
				dbSelectArea("TJZ")
				dbSetOrder(nOrd)
				If dbSeek(xFilial("TJZ")+M->TJX_CODOCO+aColsRes[i][nPosCod])
					RecLock("TJZ",.F.)
					dbDelete()
					MsUnlock("TJZ")
				Endif
			Endif
		Next i
	Endif
	dbSelectArea("TJZ")
	dbSetOrder(nOrd)
	dbSeek(cKey)
	While !Eof() .and. &(cWhile)
		If aScan( aColsRes,{|x| x[nPosCod] == TJZ->TJZ_CODRES .AND. !x[Len(x)]}) == 0
			RecLock("TJZ",.f.)
			DbDelete()
			MsUnLock("TJZ")
		Endif
		dbSelectArea("TJZ")
		dbSkip()
	End	
Endif


Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³  ENTRAGET ³Autor ³ Jackson Machado		  ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna aCols e aHeader quando se foca a GETDADOS          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA080                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ENTRAGET(nG)
Local i := IIF(ng == 2, i:=1,i:=2)
Local cVAR := "oGet"+Strzero(i,2)

If lFirst
	If ng == 3
		aSvHeader[2]   := aClone(aHeader)
		aSvCols[2]     := aClone(aCols)
	Else
		aSvHeader[3]   := aClone(aHeader)
		aSvCols[3]     := aClone(aCols)
	EndIf
EndIf
	aHeader    := aClone(aSvHeader[nG])
	aCols	     := aClone(aSvCols[nG])
	n          := Len(aCols)

	lRefresh := .T.

&cVAR:oBrowse:Refresh()
&cVAR:Refresh()

lFirst := .T.

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT835CHANGEBMP Autor ³ Jackson Machado		   ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao para trocar a cor do nível da estrutura.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMDT                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT835ChangeBmp(nOpc)

DbSelectArea(oTree:cArqTree)
If Len(aLocal) > 0 .AND. aLocal[1][1] == SubStr(oTree:GetCargo(),1,3)
   nPos := aScan(aLocal, {|x| x[1] == SubStr( oTree:GetCargo(), 1, 3 )})
   If nPos > 0
      aLocal[nPos][2] := .F.
   EndIf
Else
   oTree:ChangeBmp("Folder5","Folder6")
   aAdd( aLocal,{ SubStr( oTree:GetCargo(), 1, 3 ),.T. } )
   cNivOco	:= SubStr( oTree:GetCargo(), 1, 3 )
EndIf

If nOpc <> 2 .and. nOpc <> 5
	lSel := .T.
Endif

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³  MDT835Val   ³ Autor ³ Jackson Machado		   ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao para validar a tela de aviso antes de gravar.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMDT                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT835Val(nOpcx,nOpc)
Local i

If ofolder2:noption == 1
	aSvHeader[2] := aClone(aHeader)
	aSvCols[2] := aClone(aCols)
Else
	aSvHeader[3] := aClone(aHeader)
	aSvCols[3] := aClone(aCols)
EndIf

aHeader := aClone(aSvHeader[2])
aCols   := aClone(aSvCols[2])
n := Len(aCols)

If nOpc == 3 .or. nOpc == 4
	If Len(aCols) >= 1 .And. !Empty(aCols[1][1])
		For i:= 1 To Len(aCols)
			If Empty(aCols[i][3])
				MsgAlert(STR0033,"ATENÇÃO")  //"É necessário que todos os Participantes estejam com o campo 'Avisado?' preenchido."
				If ofolder2:noption == 1
					aHeader := aClone(aSvHeader[2])
					aCols   := aClone(aSvCols[2])
					n := Len(aCols)
					oGet01:Refresh()
				Else
					aHeader := aClone(aSvHeader[3])
					aCols   := aClone(aSvCols[3])
					n := Len(aCols)
					oGet02:Refresh()
				EndIf
				Return .F.
			Endif
		Next i
	EndIf
Endif
aHeader := aClone(aSvHeader[3])
aCols   := aClone(aSvCols[3])
n := Len(aCols)
If nOpc == 3 .or. nOpc == 4
	If Len(aCols) >= 1 .And. !Empty(aCols[1][1])
		For i:= 1 To Len(aCols)
		If !Empty(aCols[i][1]) .And. Empty(aCols[i][5])
				MsgAlert(STR0034,"ATENÇÃO")  //"É necessário que todos os Contatos Externos estejam com o campo 'Contatado?' preenchido."
				If ofolder2:noption == 1
					aHeader := aClone(aSvHeader[2])
					aCols   := aClone(aSvCols[2])
					n := Len(aCols)
					oGet01:Refresh()
				Else
					aHeader := aClone(aSvHeader[3])
					aCols   := aClone(aSvCols[3])
					n := Len(aCols)
					oGet02:Refresh()
				EndIf
				Return .F.
			Endif
		Next i
	EndIf
Endif
aCont := {}
i := 0
DbSelectArea("TJW")
dbSeek(xFilial("TJW")+cPlano)
Do While !EOF() .And. TJW->TJW_FILIAL == xFilial("TJW") .And. cPlano == TJW->TJW_CODPLA
	i++
	aAdd( aCont, { M->TJX_CODOCO,TJW->TJW_CODCON,aCols[i][5],aCols[i][6],aCols[i][7]} )
	dbSelectArea("TJW")
	dbSkip()
End

If ofolder2:noption == 1
	aHeader := aClone(aSvHeader[2])
	aCols   := aClone(aSvCols[2])
	n := Len(aCols)
	oGet01:Refresh()
Else
	aHeader := aClone(aSvHeader[3])
	aCols   := aClone(aSvCols[3])
	n := Len(aCols)
	oGet02:Refresh()
EndIf

MDT835ChangeBmp(nOpc)

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MDT835When   ³ Autor ³ Jackson Machado		   ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao para habilitar/desabilitar campos Matricula e Nome da    ³±±
±±³          ³GetDados.                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMDT                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function MDT835When(nx)

If nx == 1
	If aCols[n][1] == "1"
		Return .t.
	Else        
		Return .f.
	EndIf
Else
	If aCols[n][1] == "2"
		Return .t.
	Else        
		Return .f.
	EndIf               
EndIf

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MDT835Nome   ³ Autor ³ Jackson Machado		   ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao para trazer o Nome do usuario caso o campo matricula     ³±±
±±³          ³esteja preenchido.                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMDT                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function MDT835Nome()
If !Empty(M->TKY_CODMAT)   
	DbSelectArea("SRA")
	DbSetOrder(1)
	DbSeek(xFilial("SRA")+M->TKY_CODMAT)
	aCols[n][3] := SRA->RA_NOME
EndIf
Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MDT835Limpa  ³ Autor ³ Jackson Machado		   ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao para limpar os campos da GetDados conforme a escolha do  ³±±
±±³          ³tipo de envolvido na Ocorrencia.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMDT                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function MDT835Limpa()

If !Empty(aCols[n][1])
	aCols[n][2] := Space(Len(TKY->TKY_CODMAT))
	aCols[n][3] := Space(Len(TKY->TKY_NOME))
EndIf

Return .t.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MDT835Visual ³ Autor ³ Jackson Machado		   ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Deixa habilitado ou desabilitado os campos data e hora de aviso ³±±
±±³          ³do folder Contatos externos conforme a escolha do campo avisado.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMDT                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT835Visual()

If aCols[n][5] == "1"
	Return .T.
Else
	Return .F.
EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MenuDef  ³ Autor ³ Jackson Machado		  ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Utilizacao de Menu Funcional.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMDT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
Local aRotina :=	{{STR0035,	"PesqBrw" , 0, 1},;		 //"Pesquisar"
                   {STR0036,	"MDT835Inc", 0, 2},;		 //"Visualizar"
                   {STR0037,	"MDT835Inc", 0, 3},;		 //"Incluir"
                   {STR0038,	"MDT835Inc", 0, 4},;		 //"Alterar"
                   {STR0039,	"MDT835Inc", 0, 5, 3}}	 //"Excluir"

Return aRotina


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MDT835LOC ºAutor  ³Jackson Machado     º Data ³  10/06/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Posiciona na localizacao a ser marcada                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MDTA835                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MDT835LOC(cCodigo,cOcorrencia)
Local i
Local cSupNiv  := cCodEst
Local aLocPais := {}

//Carrega itens pais
If !Empty(cCodigo)
	If !Empty(cOcorrencia)
		aAdd(aLocPais, cOcorrencia)
	Endif
	aAdd(aLocPais, cCodigo)
	dbSelectArea("TRBSGB")
	dbSetOrder(2)
	dbSeek(cCodEst+cCodigo)
	cSupNiv := TRBSGB->NIVSUP
	While !eof() .and. Found() .and. cSupNiv != "000"
		dbSelectArea("TRBSGB")
		dbSetOrder(2)
		If dbSeek(cCodEst+cSupNiv)
			aAdd(aLocPais, TRBSGB->CODPRO)
			cSupNiv := TRBSGB->NIVSUP
		Endif
	End
Else
	Return .F.
Endif

//Encontra item na arvore
For i:=Len(aLocPais) to 1 Step -1
	oTree:TreeSeek(aLocPais[i]+"LOC")
Next i
Return .T. 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |MDT805LIOK| Autor ³ Jackson Machado       ³ Data ³13/05/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Critica linha da getdados		                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT835LIOK(cAlias,lFim) 
Local f, nQtd := 0
Local aColsOk := {}, aHeadOk := {}
Local nPosCod := 1, nPosFai := 0, nAt := 1
Local nCols, nHead
Local lEntra := .T.

Default lFim := .F.

If cAlias == "TJZ"
	aColsOk := aClone(oGetRes:aCols)
	aHeadOk := aClone(aHeaderRes)
	nAt := oGetRes:nAt
	nPosCod := aScan( aHeaderRes,{|x| Trim(Upper(x[2])) == "TJZ_CODRES"})
	nPosFai := aScan( aHeaderRes,{|x| Trim(Upper(x[2])) == "TJZ_QTDE"})
	If lFim
  		For nCols := 1 To Len(aColsOk)   
  			If !aColsOk[nCols][Len(aColsOk[nCols])] .AND. !Empty(aColsOk[nCols][nPosCod])
	  			For nHead := 3 To Len(aHeadOk)-2
	  				If Empty(aColsOk[nCols][nHead])
	  					Help("",1,"OBRIGAT2",,aHeadOk[nHead][1],3,0)
						lEntra := .F.
						Return .F.
	  				Endif
	  			Next nHead
	  		Endif
  		Next nCols
  		Return lEntra
	Endif
ElseIf cAlias == "TKY"
	aColsOk := aClone(oGetEnv:aCols)
	aHeadOk := aClone(aHeaderEnv)
	nAt := oGetEnv:nAt
	nPosCod := aScan( aHeaderEnv,{|x| Trim(Upper(x[2])) == "TKY_TIPENV"})
	nPosFai := aScan(	aHeaderEnv,{|x| Trim(Upper(x[2])) == "TKY_CODMAT"})
	nPosNom := aScan(	aHeaderEnv,{|x| Trim(Upper(x[2])) == "TKY_NOME"})
	If lFim
  		For nCols := 1 To Len(aColsOk)   
  			If !aColsOk[nCols][Len(aColsOk[nCols])] .AND. !Empty(aColsOk[nCols][nPosCod])
	  			If aColsOk[nCols][nPosCod] == "1"
					If nPosFai > 0 .and. Empty(aColsOk[nCols][nPosFai])
						//Mostra mensagem de Help
						Help(1," ","OBRIGAT2",,aHeadOk[nPosFai][1],3,0)
						lEntra := .F.
						Return .F.
					Endif
				Elseif aColsOk[nCols][nPosCod] == "2"
					If nPosNom > 0 .and. Empty(aColsOk[nCols][nPosNom])
						//Mostra mensagem de Help
						Help(1," ","OBRIGAT2",,aHeadOk[nPosNom][1],3,0)
						lEntra := .F.
						Return .F.
					Endif
				Endif	
	  		Endif
  		Next nCols
  		Return lEntra
	Endif
Endif

//Percorre aCols
For f:= 1 to Len(aColsOk)
	If !aColsOk[f][Len(aColsOk[f])]
		nQtd ++
		If lFim .or. f == nAt
			//VerIfica se os campos obrigatórios estão preenchidos
			If cAlias == "TKY"
				If Empty(aColsOk[f][nPosCod])
					//Mostra mensagem de Help
					Help(1," ","OBRIGAT2",,aHeadOk[nPosCod][1],3,0)
					Return .F.
				Else
					If aColsOk[f][nPosCod] == "1"
						If nPosFai > 0 .and. Empty(aColsOk[f][nPosFai])
							//Mostra mensagem de Help
							Help(1," ","OBRIGAT2",,aHeadOk[nPosFai][1],3,0)
							Return .F.
						Endif
					Elseif aColsOk[f][nPosCod] == "2"
						If nPosNom > 0 .and. Empty(aColsOk[f][nPosNom])
							//Mostra mensagem de Help
							Help(1," ","OBRIGAT2",,aHeadOk[nPosNom][1],3,0)
							Return .F.
						Endif
					Endif
				Endif
			Else
				//VerIfica se os campos obrigatórios estão preenchidos
				If Empty(aColsOk[f][nPosCod])
					//Mostra mensagem de Help
					Help(1," ","OBRIGAT2",,aHeadOk[nPosCod][1],3,0)
					Return .F.
				ElseIf nPosFai > 0 .and. Empty(aColsOk[f][nPosFai])
					//Mostra mensagem de Help
					Help(1," ","OBRIGAT2",,aHeadOk[nPosFai][1],3,0)
					Return .F.
				Endif
			Endif
		Endif
		//Verifica se é somente LinhaOk
		If f <> nAt .and. !aColsOk[nAt][Len(aColsOk[nAt])]
			If cAlias == "TKY"
				If aColsOk[f][nPosCod] == "1"
					If aColsOk[f][nPosFai] == aColsOk[nAt][nPosFai]
						Help(" ",1,"JAEXISTINF",,aHeadOk[nPosFai][1])
						Return .F.
					Endif
				Elseif aColsOk[f][nPosCod] == "2"
					If aColsOk[f][nPosNom] == aColsOk[nAt][nPosNom]
						Help(" ",1,"JAEXISTINF",,aHeadOk[nPosNom][1])
						Return .F.
					Endif
				Endif
			Else
				If aColsOk[f][nPosCod] == aColsOk[nAt][nPosCod]
					Help(" ",1,"JAEXISTINF",,aHeadOk[nPosCod][1])
					Return .F.
				Endif
			Endif
		Endif
	Endif	
Next f

If nQtd == 0 .AND. lFim
	Help(1," ","OBRIGAT2",,aHeadOk[nPosCod][1],3,0)
	Return .F.
Endif

PutFileInEof("TJZ") 
PutFileInEof("TJT")
Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |MDT835LIN | Autor ³ Jackson Machado       ³ Data ³13/05/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Critica linha da getdados		                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT835LIN()

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |MDTVALTKC | Autor ³ Jackson Machado       ³ Data ³13/05/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Limpa os campos da getdados		                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDTVALTKC()
Local nDtCont	:= aSCAN(aHeader, {|x| AllTrim(Upper(X[2])) == "TKC_DTCONT" })
Local nHrCont	:= aSCAN(aHeader, {|x| AllTrim(Upper(X[2])) == "TKC_HRCONT" })

If M->TKC_AVISAD == "2"
	aCols[n][nDtCont] := STOD(Space(8))
	aCols[n][nHrCont] := Space(5)
Endif

Return .T.