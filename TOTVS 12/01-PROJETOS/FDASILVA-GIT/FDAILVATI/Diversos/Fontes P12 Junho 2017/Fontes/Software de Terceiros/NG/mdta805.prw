#INCLUDE "MDTA805.ch"
#include "Protheus.ch"
#include "DbTree.ch"

#DEFINE _nVERSAO 02 //Versao do fonte
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MDTA805  ³ Autor ³ Jackson Machado		  ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Programa para cadastro do Plano Emergencial                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Tabelas   ³TAF - Nivel Organizacional                                  ³±±
±±³          ³TJK - Plano Emergencial                                     ³±±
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
Function MDTA805()             
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Armazena variaveis p/ devolucao (NGRIGHTCLICK) 				  		  	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)

Local lPyme := Iif(Type("__lPyme") <> "U",__lPyme,.F.)
       

If !NGCADICBASE("TBB_MODULO","A","TBB",.F.)
	If !NGCADICBASE("TJK_CODPLA","A","TJK",.F.)
		If !NGINCOMPDIC("UPDMDT38","TDGQ95")
			Return .F.
		Endif
	Endif 

	Private aRotina := MenuDef()
	Private cCadastro := OemtoAnsi(STR0001)  //"Plano de Atendimento Emergencial"
	Private bNgGrava
	Private nTotal1 := 0  
	Private lIntGPE := .T.
	Private aChkDel :=  {{'TJK->TJK_CODPLA' ,"TKW",1}}

	If !lPyme
		AAdd( aRotina, { STR0002, "MsDocument", 0, 4 } ) //"Conhecimento"
	EndIf

	DbSelectArea("TJK")
	DbSetOrder(1)
	mBrowse( 6, 1,22,75,"TJK")

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Devolve variaveis armazenadas (NGRIGHTCLICK)                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Else

	SGAA180()

Endif
NGRETURNPRM(aNGBEGINPRM)

Return .t.              

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT805PRO ³ Autor ³ Jackson Machado		  ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Programa para cadastro do Plano Emergencial                 ³±±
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

Function MDT805Pro(cAlias,nRecno,nOpcx)
Local cTitulo := cCadastro  // Titulo da janela     
Local oMainWnd	 // Objeto para montar a janela de cadastro
Local oDlg, oMenu
Local nControl:= 0,nOK := 0,lGetd := .t.
Local lOK := .f.
Local aPages:= {},aTitles:= {},aVar:= {}
Local Ni,cGet
Local oFont    := TFont():New("Arial",12,12,,.F.,,.F.,,.F.,.F.)
Local oFont01  := TFont():New("Times New Roman",10,10,,.F.,,.F.,,.F.,.F.)
Local oTempTRB

//Variável do for de abertura das pastas
Local nx 

//Variáveis de get dados
Local nInd
Private aCols     := {}
Private aHeader   := {}
Private aNoFields := {}
Private aColsAcao   := {}
Private aHeaderAcao := {}

//Variaveis de tamanho de tela e objetos
Private aSize := {}, aObjects := {}, aInfo := {}, aPosObj := {}

//Variáveis de objetos (Enchoice e Tree)
Private oEnc01,oTree,oEnc02

//Variáveis de Tela
Private aSvATela := {}
Private aNao := {}, aChoice := {}
Private aSvAGets := {}
Private aSvHeader := {{},{},{},{}}, aSvCols := {{},{},{},{}}
Private aTELA[0][0],aGETS[0] 

//Variáveis de Controle
Private cDesc    := Space( Len( TAF->TAF_NOMNIV ) ) //Descricao do pai da estrutura
Private cCodEst  := '001'
Private aLocal   := {}
Private n        := 1                          
Private cMarca  := GetMark()
Private lInverte  := .F.
Private lAltera := .F. // Varável de controle do when da função
//Definicao de tamanho de tela e objetos
aSize := MsAdvSize(,.f.,430)
Aadd(aObjects,{030,030,.t.,.t.})
Aadd(aObjects,{100,100,.t.,.t.})
aInfo := {aSize[1],aSize[2],aSize[3],aSize[4],0,0}
aPosObj := MsObjSize(aInfo, aObjects,.t.)

//Montagem dos arquivos temporários da tree
TAF->(DbSeek(xFilial('TAF')+'001'))
cDesc   := TAF->TAF_NOMNIV

aCampos := {}
aAdd(aCampos,{"CODEST"   ,"C",03,0})
aAdd(aCampos,{"CODPRO"   ,"C",03,0})
aAdd(aCampos,{"DESCRI"   ,"C",40,0})
aAdd(aCampos,{"NIVSUP"   ,"C",03,0})
aAdd(aCampos,{"RESPONS"  ,"C",10,0})
aAdd(aCampos,{"TIPO"     ,"C",01,0})
aAdd(aCampos,{"CODTIPO"  ,"C",16,0})
aAdd(aCampos,{"MODMDT"   ,"C",01,0})
aAdd(aCampos,{"MODMNT"   ,"C",01,0})
aAdd(aCampos,{"MODSGA"   ,"C",01,0})
aAdd(aCampos,{"DELETADO" ,"C",01,0})

oTempTRB := FWTemporaryTable():New( "TRBMDT", aCampos )
#IfDef Cdx
	oTempTRB:AddIndex( "1", { "CODEST","NIVSUP" } )
	oTempTRB:AddIndex( "2", { "CODEST","CODPRO" } )
#Else
	oTempTRB:AddIndex( "1", { "CODEST","NIVSUP" } )
	oTempTRB:AddIndex( "2", { "CODEST","CODPRO" } )
#EndIf
oTempTRB:Create()

//Montagem do folder
Aadd(aTitles,OemToAnsi(STR0003))  //"Processos"
Aadd(aPages,"Header 1")
nControl++
Aadd(aTitles,OemToAnsi(STR0004)) //"Ações"
Aadd(aPages,"Header 2")
nControl++
Aadd(aTitles,OemToAnsi(STR0005)) //"Participantes"
Aadd(aPages,"Header 3")
nControl++             
Aadd(aTitles,OemToAnsi(STR0006)) //"Contatos Externos"
Aadd(aPages,"Header 4")
nControl++

bCampo := {|nCPO| Field(nCPO) }

Define MsDialog oDlg Title cTitulo From aSize[7],0 To aSize[6],aSize[5] Of oMainWnd PIXEL

aTela := {}
aGets := {}

//Enchoice do plano
dbSelectArea("TJK")
RegToMemory("TJK",(nOpcx == 3))
oEnc01:= MsMGet():New("TJK",nRecno,nOpcx,,,,,aPosObj[1],,3)
oEnc01:oBox:Align := CONTROL_ALIGN_TOP
oEnc01:oBox:nHeight := 170
If aSize[6] > 600
	oEnc01:oBox:nHeight := 210
Endif
aSvATela := aClone(aTela)
aSvAGets := aClone(aGets)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder 01 - Localizacoes ( Tree )                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPanelFundo := TPanel():New(,,,oDlg,,,,,,, aPosObj[1,3], .F., .F. )
oPanelFundo:Align := CONTROL_ALIGN_ALLCLIENT

oFolder := TFolder():New(7.5,0,aTitles,aPages,oPanelFundo,,,,.f.,.f.,333,150,)
oFolder:bSetOption := {|| fMudaFolder(oFolder:nOption) }
oFolder:aDialogs[1]:oFont := oPanelFundo:oFont
oFolder:aDialogs[2]:oFont := oPanelFundo:oFont
oFolder:aDialogs[3]:oFont := oPanelFundo:oFont
oFolder:aDialogs[4]:oFont := oPanelFundo:oFont
oFolder:Align := CONTROL_ALIGN_ALLCLIENT


oPanel1 := TPanel():New(,,,oFolder:aDialogs[1],,,,,,, aPosObj[1,3], .F., .F. )
oPanel1:Align := CONTROL_ALIGN_ALLCLIENT

oTree := DbTree():New(000, 000, 153, 335, oPanel1,,, .t.)
oTree:ALIGN := CONTROL_ALIGN_ALLCLIENT 
Processa({|lEnd| MDT805Tree("001",3)},STR0007,STR0008,.T.) //"Aguarde..."###"Carregando Estrutura..."
oTree:blDblClick := { || MDT805ChangeBmp()}
//Deixa aberta a arvore nas localizacoes possui plano de acao ou ocorrencia
For nx := 1 To Len(aLocal)
	MDT805LOC(aLocal[nx][1])
Next nx
oTree:TreeSeek("001") 
oPanel2 := TPanel():New(,,,oFolder:aDialogs[1],,,,,,, aPosObj[1,3], .F., .F. )
oPanel2:Align := CONTROL_ALIGN_BOTTOM
oPanel2:nHeight := 20
@ 000,010 Say OemToAnsi(STR0009) Size 187,27 Of oPanel2;  //"Escolha a área clicando duas vezes sobre a pasta"
 		  Pixel Color CLR_HRED
If Str(nOpcx,1) $ "2/5"                                  		
   oTree:BlDblClick := {||}
   lGetd := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder 02 - Acoes                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aAdd(aNoFields,"TJS_CODPLA")
aAdd(aNoFields,"TJS_DESPLA")
aAdd(aNoFields,"TJS_FILIAL")

nInd		:= 1
cKeyGet	:="TJK->TJK_CODPLA"
cWhileGet:= "TJS->TJS_FILIAL == '"+xFilial("TJS")+"' .AND. TJS->TJS_CODPLA == '"+TJK->TJK_CODPLA+"'"	

dbSelectArea("TJS")
dbSetOrder(nInd)
FillGetDados( nOpcx, "TJS", 1, cKeyGet, {|| }, {|| .T.},aNoFields,,,,;
			{|| NGMontaAcols("TJS",&cKeyGet,cWhileGet)})
If Empty(aCols) .Or. nOpcx == 3
	aCols :=BLANKGETD(aHeader)
Endif
aColsAcao := ACLONE(aCols)
aHeaderAcao := ACLONE(aHeader)

nTelaX := ( aSize[6]/2.02 ) - 108

dbSelectArea("TJS")
PutFileInEof("TJS")
oBrw   := MsNewGetDados():New(20,1,nTelaX,220,IIF(!INCLUI .and. !ALTERA,0,GD_INSERT+GD_UPDATE+GD_DELETE),;
							{|| MDT805LIOK("TJS") },{|| .T. },,,,9999,,,,oFolder:aDialogs[2],aHeaderAcao,aColsAcao)
oBrw:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
oBrw:oBrowse:Refresh()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder 03 - Responsaveis                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

oPnlBtn:=TPanel():New(00,00,,oFolder:aDialogs[3],,,,,RGB(67,70,87),12,12,.F.,.F.)
		oPnlBtn:Align := CONTROL_ALIGN_LEFT
	If nOpcx == 3 .or. nOpcx == 4
		oBtnEntBrig  := TBtnBmp():NewBar("ng_ico_entrada","ng_ico_entrada",,,,{||MDT805Imp() },,oPnlBtn,,,STR0010,,,,,"")  //"Importar participantes"
			oBtnEntBrig:Align  := CONTROL_ALIGN_TOP
	Endif
	oBtnVisBrig  := TBtnBmp():NewBar("ng_ico_localizar","ng_ico_localizar",,,,{||MDT180PESQ(oGetPar:aCols) },,oPnlBtn,,,STR0011,,,,,"")  //"Pesquisar Participante"
		oBtnVisBrig:Align  := CONTROL_ALIGN_TOP
		
oPanelFun := TPanel():New(00,00,,oFolder:aDialogs[3],,,,,,220,aSize[3],.F.,.F.)
	oPanelFun:Align := CONTROL_ALIGN_ALLCLIENT

aAdd(aNoFields,"TJT_DESPLA")
aAdd(aNoFields,"TJT_CODPLA")
aAdd(aNoFields,"TJT_FILIAL")
aCols   := {}
aHeader := {}
nInd		 := 1
cKeyGet	 := "TJK->TJK_CODPLA"
cWhileGet := "TJT->TJT_FILIAL == '"+xFilial("TJT")+"' .AND. TJT->TJT_CODPLA == '"+TJK->TJK_CODPLA+"'"

dbSelectArea("TJT")
dbSetOrder(nInd)
FillGetDados( nOpcx, "TJT", 1, cKeyGet, {|| }, {|| .T.},aNoFields,,,,;
			{|| NGMontaAcols("TJT",&cKeyGet,cWhileGet)})
If Empty(aCols) .Or. nOpcx == 3
	aCols :=BLANKGETD(aHeader)
Endif
aColsPar   := ACLONE(aCols)
aHeaderPar := ACLONE(aHeader)

nTelaX := ( aSize[6]/2.02 ) - 108

dbSelectArea("TJT")
PutFileInEof("TJT")
oGetPar   := MsNewGetDados():New(20,1,nTelaX,220,IIF(!INCLUI .and. !ALTERA,0,GD_INSERT+GD_UPDATE+GD_DELETE),;
							{|| MDT805LIOK("TJT") },{|| .T. },,,,9999,,,,oPanelFun,aHeaderPar,aColsPar)
oGetPar:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
oGetPar:oBrowse:Refresh()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder 04 - Contatos Externos                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aNoFields,"TJW_CODPLA")
aAdd(aNoFields,"TJW_FILIAL")
aCols   := {}
aHeader := {}
nInd		:= 1
cKeyGet	:="TJK->TJK_CODPLA"
cWhileGet:= "TJW->TJW_FILIAL == '"+xFilial("TJW")+"' .AND. TJW->TJW_CODPLA == '"+TJK->TJK_CODPLA+"'"	

dbSelectArea("TJW")
dbSetOrder(nInd)
FillGetDados( nOpcx, "TJW", 1, cKeyGet, {|| }, {|| .T.},aNoFields,,,,;
			{|| NGMontaAcols("TJW",&cKeyGet,cWhileGet)})
If Empty(aCols) .Or. nOpcx == 3
	aCols :=BLANKGETD(aHeader)
Endif
aColsCont := ACLONE(aCols)
aHeaderCont := ACLONE(aHeader)

nTelaX := ( aSize[6]/2.02 ) - 108

dbSelectArea("TJW")
PutFileInEof("TJW")
oBrwC  := MsNewGetDados():New(20,1,nTelaX,220,IIF(!INCLUI .and. !ALTERA,0,GD_INSERT+GD_UPDATE+GD_DELETE),;
							{|| MDT805LIOK("TJW") },{|| .T. },,,,9999,,,,oFolder:aDialogs[4],aHeaderCont,aColsCont)
oBrwC:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
oBrwC:oBrowse:Refresh()

//Variáveis de click da direita
NGPOPUP(asMenu,@oMenu)
oDlg:bRClicked:= { |o,x,y| oMenu:Activate(x,y,oDlg)}
oEnc01:oBox:bRClicked := { |o,x,y| oMenu:Activate(x,y,oDlg)}

Activate Dialog oDlg On Init (EnchoiceBar(oDlg,{|| lOk:=.T.,If(MDT805Obrig(nOpcx),oDlg:End(),lOk := .f.)},{|| nOk:= 0,oDlg:End(),lOk := .F.})) Centered

dbSelectArea("TJK")
dbSetOrder(1)
If lOk
	EvalTrigger()
	confirmSX8()
Else
	RollBackSX8()
EndIf

oTempTRB:Delete()


Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT805TREE³ Autor ³ Jackson Machado		  ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta a estrutura apartir do arquivo TAF                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTA805                                                    ³±±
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

Function MDT805Tree(cPai,nMod)   
Local cDescri     
Private cCargo := 'LOC'
cFolderA := "FOLDER10" // Folder Verde Fechado
cFolderB := "FOLDER11" // Folder Verde Aberto
If Empty( cDesc )
   Return oTree
EndIf

DbSelectArea('TJL')
DbSetOrder(1)    
If DbSeek(xFilial('TJL')+M->TJK_CODPLA+'001'+cPai)
	cFolderA := 'Folder7'// Folder Vermelho
   cFolderB := 'Folder8'// Folder Vermelho
   aAdd( aLocal,{ SubStr( cPai, 1, 3 ),.T. } )
Else
	cFolderA := 'Folder10'
	cFolderB := 'Folder11'
EndIf

DbAddTree oTree Prompt cDesc Opened Resource cFolderA, cFolderB Cargo cPai+cCargo+If(cFolderA == "Folder7","2","1")

DbSelectArea('TRBMDT')
DbSetOrder(2)
If DbSeek(cCodEst+TAF->TAF_CODNIV)
   RecLock('TRBMDT',.f.)
Else
   RecLock('TRBMDT',.t.)
EndIf   
TRBMDT->CODEST  := cCodEst
TRBMDT->CODPRO  := TAF->TAF_CODNIV
TRBMDT->DESCRI  := cDesc
TRBMDT->NIVSUP  := TAF->TAF_NIVSUP
TRBMDT->RESPONS := TAF->TAF_MAT
TRBMDT->TIPO    := TAF->TAF_INDCON
TRBMDT->MODMDT  := TAF->TAF_MODMDT
TRBMDT->MODMNT  := TAF->TAF_MODMNT
TRBMDT->MODMDT  := TAF->TAF_MODMDT

DbSelectArea('TAF')
DbSetOrder(1)
DbSeek(xFilial('TAF')+cCodEst+cPai)
ProcRegua(RecCount())
While !TAF->(Eof()) .And. TAF->TAF_FILIAL == xFilial('TAF') .And.;
      TAF->TAF_NIVSUP == cPai
      
	  IncProc() // Incrementa regua de processamento
	  If Empty( TAF->TAF_MODMDT	 )
	  	 TAF->(DbSkip())
	  	 Loop
	  EndIf	 

      nRec    := Recno()
      cComp   := TAF->TAF_CODNIV
      cDescri := TAF->TAF_NOMNIV                    
      cNivSup := TAF->TAF_NIVSUP                           
      cMat    := TAF->TAF_MAT
      cIndCon := TAF->TAF_INDCON
      cCodCon := TAF->TAF_CODCON
      cModMDT := TAF->TAF_MODMDT
      cModMnt := TAF->TAF_MODMNT
      cModMdt := TAF->TAF_MODMDT
      cCargo := 'LOC'
      DbSelectArea('TJL')
      DbSetOrder(1)    
      If DbSeek(xFilial('TJL')+M->TJK_CODPLA+'001'+cComp)
         cFolderA := 'Folder7'
         cFolderB := 'Folder8'
         aAdd( aLocal,{ SubStr( cComp, 1, 3 ),.T. } )
      Else
	     cFolderA := 'Folder10'
    	  cFolderB := 'Folder11'       	 
      EndIf 

      DbSelectArea("TAF")
      If DbSeek(xFilial('TAF')+cCodEst+cComp)
         MDT805Filho(cComp,cDescri,cNivSup,cModMDT,cModMnt,cModMdt,cMat,cCodCon,cIndCon,nMod,cCargo,cFolderA,cFolderB)
      Else
   	   DbAddItem oTree Prompt cDescri Resource cFolderA Cargo cComp+cCargo+If(cFolderA == "Folder7","2","1")
   	   DbSelectArea('TRBMDT')
   	   DbSetOrder(2)
   	   If DbSeek(cCodEst+cComp)
				RecLock('TRBMDT',.f.)
		 	Else
				RecLock('TRBMDT',.t.)
	      EndIf
		 	TRBMDT->CODEST  := cCodEst
	    	TRBMDT->CODPRO  := cComp
		 	TRBMDT->DESCRI  := cDescri
		 	TRBMDT->NIVSUP  := cNivSup
		 	TRBMDT->RESPONS := cMat
		 	TRBMDT->TIPO    := cIndCon
		 	TRBMDT->MODMDT  := cModMDT
		 	TRBMDT->MODMNT  := cModMnt
		 	TRBMDT->MODMDT  := cModMdt
      Endif

      DbSelectArea('TAF')
      DbGoto(nRec)     
      DbSkip()
End      
oTree:TreeSeek(cPai+cCargo)  
DbEndTree oTree

Return oTree

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³MDT805FILHO Autor ³ Jackson Machado		  ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta a estrutura dos filhos apartir do arquivo TAF         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTA805                                                    ³±±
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
Function MDT805Filho(cPai,cDesc,cNivSup,cModMDT,cModMnt,cModMdt,cMat,cCodTipo,cTipo,nMod,cCargo,cFolderA,cFolderB)
Local nRec                           

DbAddTree oTree Prompt cDesc Opened Resource cFolderA, cFolderB Cargo cPai+cCargo+If(cFolderA == "Folder7","2","1")

aAlias := GetArea()
DbSelectArea('TRBMDT')
DbSetOrder(2)
If DbSeek(cCodEst+cPai)
   RecLock('TRBMDT',.f.)
Else                    
   RecLock('TRBMDT',.t.)
EndIf	  

TRBMDT->CODEST  := cCodEst
TRBMDT->CODPRO  := cPai
TRBMDT->DESCRI  := cDesc
TRBMDT->NIVSUP  := cNivSup
TRBMDT->RESPONS := cMat
TRBMDT->TIPO    := cTipo
TRBMDT->CODTIPO := cCodTipo
TRBMDT->MODMDT  := cModMDT
TRBMDT->MODMNT  := cModMnt
TRBMDT->MODMDT  := cModMdt

RestArea(aAlias)	
While !TAF->(Eof()) .And. TAF->TAF_FILIAL == xFilial('TAF') .And.;
      TAF->TAF_NIVSUP == cPai

	  IncProc() // Incrementa regua de processamento
	  If Empty( TAF->TAF_MODMDT	 )
	  	 TAF->(DbSkip())
	  	 Loop
	  EndIf	 

      nRec    := Recno()
      cComp   := TAF->TAF_CODNIV
      cDescri := TAF->TAF_NOMNIV                    
      cNivSup := TAF->TAF_NIVSUP                           
      cMat    := TAF->TAF_MAT
      cIndCon := TAF->TAF_INDCON
      cCodCon := TAF->TAF_CODCON
      cModMDT := TAF->TAF_MODMDT
      cModMnt := TAF->TAF_MODMNT
      cModMdt := TAF->TAF_MODMDT
      cCargo := 'LOC'
      DbSelectArea('TJL')
      DbSetOrder(1)    
      If DbSeek(xFilial('TJL')+M->TJK_CODPLA+'001'+cComp)
         cFolderA := 'Folder7'// Folder Vermelho
         cFolderB := 'Folder8'// Folder Vermelho
         aAdd( aLocal,{ SubStr( cComp, 1, 3 ),.T. } )
      Else
	     cFolderA := 'Folder10'// Folder Verde
    	  cFolderB := 'Folder11'// Folder Verde      	 
      EndIf 
        
      DbSelectArea("TAF")
      If DbSeek(xFilial('TAF')+cCodEst+cComp)
         MDT805Filho(cComp,cDescri,cNivSup,cModMDT,cModMnt,cModMdt,cMat,cCodCon,cIndCon,,cCargo,cFolderA,cFolderB)   
      Else                                                        
         DbAddItem oTree Prompt cDescri Resource cFolderA Cargo cComp+cCargo+If(cFolderA == "Folder7","2","1")
         DbSelectArea('TRBMDT')
         DbSetOrder(2)
         If DbSeek(cCodEst+cComp)
		  		RecLock('TRBMDT',.f.)
	 	   Else                    
				RecLock('TRBMDT',.t.)
			EndIf 	
		 
			TRBMDT->CODEST  := cCodEst
			TRBMDT->CODPRO  := cComp
		  	TRBMDT->DESCRI  := cDescri
			TRBMDT->NIVSUP  := cNivSup
		 	TRBMDT->RESPONS := cMat
			TRBMDT->TIPO    := cIndCon
			TRBMDT->CODTIPO := cCodCon
			TRBMDT->MODMDT  := cModMDT
			TRBMDT->MODMNT  := cModMnt
			TRBMDT->MODMDT  := cModMdt
	   Endif                    
      DbSelectArea('TAF')
      DbGoto(nRec)     
      DbSkip()
End
DbEndTree oTree

Return Nil 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    |MDT805Obrig Autor ³ Jackson Machado		  ³ Data ³09/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica os campos obrigadorios.						           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTA805                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT805Obrig(nOpcx)
Local aOldArea := GetArea() // Guarda variaveis de alias e indice
Local nLoc := 0, i
Local lTRB := .F.

For i := 1 To Len(aLocal)
	If aLocal[i][2]
		nLoc++
	EndIf
Next

If nLoc == 0
	Help(" ",1,STR0012,,STR0013,3,1) //"ATENÇÃO"###"A seleção de uma localização é obrigatória."
	Return .F.
EndIf

//Dando refresh nos arrays
aColsAcao := aClone(oBrw:aCols)
aColsCont := aClone(oBrwC:aCols)
aColsPar  := aClone(oGetPar:aCols)
If nOpcx != 2 .and. nOpcx != 5
	//Verifica Enchoice
	If !Obrigatorio(aGets,aTela)
		Return .F.
	Endif
	//Verifica GetDados de Acções
	If !MDT805LIOK("TJS",.T.)
		Return .F.
	Endif
	If !MDT805LIOK("TJW",.T.)
		Return .F.
	Endif
	If !MDT805LIOK("TJT",.T.)
		Return .F.
	Endif
Endif

If nOpcx == 5
	For i := 1 to Len(aChkDel)
		DbSelectArea(aChkDel[i][2])
		OldInd := INDEXORD()
		DbSetOrder(aCHKDEL[i][3])
		cKEY := aCHKDEL[i][1]
		lDEL := !( DbSeek(xFilial() + &cKEY.) )
		DbSetOrder(OldInd)
		If !lDEL
			SX2->(DbSeek(aCHKDEL[i][2]))
			cError := AllTrim(sx2->x2_nome) + " (" + sx2->x2_chave + ")"
			HELP(" ",1,"MA10SC",,cError,5,1)
			Return .f.
		Endif
	Next
	aNao := {"TJL","TJW","TJS","TJT"}
	If !NGVALSX9("TJK",aNao,.T.)  
		Return .F.
	EndIf
EndIf

MDT805Grava(nOpcx)

RestArea(aOldArea)     
Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT805GRAVA ³ Autor ³ Jackson Machado		 ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava as informacoes.                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Tabelas   ³TJK    - Plano Emergencial                                    ³±±
±±³          ³TAZ    - Criterios de Controle                                ³±±
±±³          ³TAV    - Residuos do Processo                                 ³±±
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
Function MDT805Grava(nOpcx)
Local i, nPos := 0, n := 0
Local aOldArea := GetArea() // Guarda variaveis de alias e indice
Local j, lDelete := .F., lAcao:= .F.
Local lDel := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Manipula a tabela TJK³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea('TJK')
DbSetOrder(1)
If DbSeek(xFilial('TJK')+M->TJK_CODPLA)
   RecLock('TJK',.f.)	
Else                    
   RecLock('TJK',.t.)	
EndIf             

If nOpcx <> 5
   TJK->TJK_FILIAL := xFilial('TJK')
   TJK->TJK_CODPLA := M->TJK_CODPLA
   TJK->TJK_DESPLA := M->TJK_DESPLA
   TJK->TJK_ELABOR := M->TJK_ELABOR
   TJK->TJK_RESPON := M->TJK_RESPON
   TJK->TJK_OBSPLA := M->TJK_OBSPLA
Else 
   DbDelete()	
EndIf   
	
MsUnLock('TJK')

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Manipula a tabela TJL³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If nOpcx == 5
   TJL->(DbSetOrder(1))	
   If TJL->(DbSeek(xFilial('TJL')+M->TJK_CODPLA+'001'))	
   	  While !TJL->(Eof()) .and. xFilial('TJL') == TJL->TJL_FILIAL .and.;
					    	  	 TJL->TJL_CODPLA == M->TJK_CODPLA  .and.;
					    	  	 TJL->TJL_CODEST == '001'
 			RecLock('TJL',.f.)
 			DbDelete()
  	    	MsUnLock('TJL')
    	  	TJL->(DbSkip())
   	  End               
   EndIf   	
Else
	For i:= 1 To Len( aLocal )
	   DbSelectArea('TRBMDT')
	   DbSetOrder(2)
	   If DbSeek('001'+aLocal[i][1] )    
	   	  DbSelectArea('TJL')
	   	  DbSetOrder(1)
	   	  If !DbSeek(xFilial('TJL')+M->TJK_CODPLA+'001'+aLocal[i][1])
	   	  	 If aLocal[i][2]
	   	  	 	RecLock('TJL',.t.)
	   	  	 	TJL->TJL_FILIAL := xFilial('TJL')
	   	  	 	TJL->TJL_CODPLA := M->TJK_CODPLA
	   	  	 	TJL->TJL_CODEST := '001'
	   	  	 	TJL->TJL_CODNIV := aLocal[i][1]
	   	  	 	MsUnLock("TJL")
	   	  	 EndIf   
	   	  Else 
	   	  	 If !aLocal[i][2]
	   	  	 	RecLock('TJL',.f.)
	   	  	 	DbDelete()
	   	  	 	MsUnLock('TJL')	   	  	 	
	   	  	 Else
	   	  	 	RecLock('TJL',.f.)	
	   	  	 	TJL->TJL_FILIAL := xFilial('TJL')
	   	  	 	TJL->TJL_CODPLA := M->TJK_CODPLA
	   	  	 	TJL->TJL_CODEST := '001'
	   	  	 	TJL->TJL_CODNIV := aLocal[i][1]
	   	  	 	MsUnLock("TJL")	   	  	 	
	   	  	 EndIf
	   	  EndIf
	   Endif
	Next
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Manipula a tabela TJS³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosCod := aScan( aHeaderAcao,{|x| Trim(Upper(x[2])) == "TJS_CODACA"})
nOrd 	:= 1
cKey 	:= xFilial("TJS")+M->TJK_CODPLA
cWhile:= "xFilial('TJS')+M->TJK_CODPLA == TJS->TJS_FILIAL+TJS->TJS_CODPLA"
If nOpcx == 5
	dbSelectArea("TJS")
	dbSetOrder(nOrd)
	dbSeek(cKey)
	While !Eof() .and. &(cWhile)
		RecLock("TJS",.f.)
		DbDelete()
		MsUnLock("TJS")
		dbSelectArea("TJS")
		dbSkip()
	End
Else
	If Len(aColsAcao) > 0
		//Coloca os deletados por primeiro
		aSORT(aColsAcao,,, { |x, y| x[Len(aColsAcao[1])] .and. !y[Len(aColsAcao[1])] } )
	
		For i:=1 to Len(aColsAcao)
			If !aColsAcao[i][Len(aColsAcao[i])] .and. !Empty(aColsAcao[i][nPosCod])
				dbSelectArea("TJS")
				dbSetOrder(nOrd) 
				If dbSeek(xFilial("TJS")+M->TJK_CODPLA+aColsAcao[i][nPosCod])
					RecLock("TJS",.F.)
				Else
					RecLock("TJS",.T.)
				Endif
				For j:=1 to FCount()
					If "_FILIAL"$Upper(FieldName(j))
						FieldPut(j, xFilial("TJS"))
					ElseIf "_CODPLA"$Upper(FieldName(j))
						FieldPut(j, M->TJK_CODPLA)
					ElseIf "_CLIENT"$Upper(FieldName(j))
						FieldPut(j, SA1->A1_COD)
					ElseIf "_LOJA"$Upper(FieldName(j))
						FieldPut(j, SA1->A1_LOJA)
					ElseIf (nPos := aScan(aHeaderAcao, {|x| Trim(Upper(x[2])) == Trim(Upper(FieldName(j))) }) ) > 0
						FieldPut(j, aColsAcao[i][nPos])
					Endif
				Next j
				MsUnlock("TJS")
			Elseif !Empty(aColsAcao[i][nPosCod])
				dbSelectArea("TJS")
				dbSetOrder(nOrd)
				If dbSeek(xFilial("TJS")+M->TJK_CODPLA+aColsAcao[i][nPosCod])
					RecLock("TJS",.F.)
					dbDelete()
					MsUnlock("TJS")
				Endif
			Endif
		Next i
	Endif
	dbSelectArea("TJS")
	dbSetOrder(nOrd)
	dbSeek(cKey)
	While !Eof() .and. &(cWhile)
		If aScan( aColsAcao,{|x| x[nPosCod] == TJS->TJS_CODACA .AND. !x[Len(x)]}) == 0
			RecLock("TJS",.f.)
			DbDelete()
			MsUnLock("TJS")
		Endif
		dbSelectArea("TJS")
		dbSkip()
	End	
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Manipula a tabela TKX³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

lAcao := .F.
dbSelectArea("TKW")
dbSetOrder(1)
If DbSeek(xFilial("TKW")+M->TJK_CODPLA)
	For i:= 1 To Len( aColsAcao )
		DbSelectArea('TKX')
		DbSetOrder(2)
		If !DbSeek(xFilial('TKX')+M->TJK_CODPLA+aColsAcao[i][1])
	 		lAcao := .T.
	 		Exit
		EndIf
	Next    
EndIf

DbSelectArea("TKX")
DbSetOrder(2)
DbSeek(xFilial("TKX")+M->TJK_CODPLA)
While !Eof() .and. xFilial("TKX") == TKX->TKX_FILIAL .and. TKX->TKX_CODPLA == M->TJK_CODPLA

	nPos := aScan( aColsAcao, { |x| x[1] == TKX->TKX_CODACA } )
	If nPos = 0
		lAcao := .T.
		Exit
	EndIf
	
	DbSelectArea("TKX")
	DbSetOrder(2)
	DbSkip()
End

If lAcao
	If MsgYesNo(STR0014,STR0015) //"Deseja repassar as alterações feitas nas Ações do Plano Emergencial para as Ocorrências já cadastradas?"###"Atenção!"
		DbSelectArea('TKW')
		DbSetOrder(1)
		If DbSeek(xFilial('TKW')+M->TJK_CODPLA)
			ProcRegua(RecCount())
			While !Eof() .and. xFilial("TKW") == TKW->TKW_FILIAL .and. TKW->TKW_CODPLA == M->TJK_CODPLA
            
            IncProc()
				For i:= 1 To Len( aColsAcao )
					DbSelectArea("TKX")
					DbSetOrder(2)
					If !DbSeek(xFilial("TKX")+M->TJK_CODPLA+aColsAcao[i][1]+TKW->TKW_CODOCO)
						RecLock('TKX',.t.)
						TKX->TKX_FILIAL := xFilial('TKX')
						TKX->TKX_CODPLA := M->TJK_CODPLA
						TKX->TKX_CODOCO := TKW->TKW_CODOCO
						TKX->TKX_DTOCO  := TKW->TKW_DATA
						TKX->TKX_HROCO  := TKW->TKW_HORA
						TKX->TKX_CODACA := aColsAcao[i][1]
						MsUnLock('TKX')
					EndIf
				Next           
				DbSelectArea("TKW")
				DbSkip()
			End
		EndIf

		DbSelectArea("TKX")
		DbSetOrder(2)
		DbSeek(xFilial("TKX")+M->TJK_CODPLA)
		While !Eof() .and. xFilial("TKX") == TKX->TKX_FILIAL .and. TKX->TKX_CODPLA == M->TJK_CODPLA
		
			nPos := aScan( aColsAcao, { |x| x[1] == TKX->TKX_CODACA } )
			If nPos = 0
				RecLock('TKX',.f.)
				DbDelete()
				MsUnLock('TKX')
			EndIf
			
			DbSelectArea("TKX")
			DbSetOrder(2)
			DbSkip()
		End
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Manipula a tabela TJW³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosCod := aScan( aHeaderCont,{|x| Trim(Upper(x[2])) == "TJW_CODCON"})
nOrd 	:= 1
cKey 	:= xFilial("TJW")+M->TJK_CODPLA
cWhile:= "xFilial('TJW')+M->TJK_CODPLA == TJW->TJW_FILIAL+TJW->TJW_CODPLA"
If nOpcx == 5
	dbSelectArea("TJW")
	dbSetOrder(nOrd)
	dbSeek(cKey)
	While !Eof() .and. &(cWhile)
		RecLock("TJW",.f.)
		DbDelete()
		MsUnLock("TJW")
		dbSelectArea("TJW")
		dbSkip()
	End
Else
	If Len(aColsCont) > 0
		//Coloca os deletados por primeiro
		aSORT(aColsCont,,, { |x, y| x[Len(aColsCont[1])] .and. !y[Len(aColsCont[1])] } )
	
		For i:=1 to Len(aColsCont)
			If !aColsCont[i][Len(aColsCont[i])] .and. !Empty(aColsCont[i][nPosCod])
				dbSelectArea("TJW")
				dbSetOrder(nOrd)
				If dbSeek(xFilial("TJW")+M->TJK_CODPLA+aColsCont[i][nPosCod])
					RecLock("TJW",.F.)
				Else
					RecLock("TJW",.T.)
				Endif
				For j:=1 to FCount()
					If "_FILIAL"$Upper(FieldName(j))
						FieldPut(j, xFilial("TJW"))
					ElseIf "_CODPLA"$Upper(FieldName(j))
						FieldPut(j, M->TJK_CODPLA)
					ElseIf "_CLIENT"$Upper(FieldName(j))
						FieldPut(j, SA1->A1_COD)
					ElseIf "_LOJA"$Upper(FieldName(j))
						FieldPut(j, SA1->A1_LOJA)
					ElseIf (nPos := aScan(aHeaderCont, {|x| Trim(Upper(x[2])) == Trim(Upper(FieldName(j))) }) ) > 0
						FieldPut(j, aColsCont[i][nPos])
					Endif
				Next j
				MsUnlock("TJW")
			Elseif !Empty(aColsCont[i][nPosCod])
				dbSelectArea("TJW")
				dbSetOrder(nOrd)
				If dbSeek(xFilial("TJW")+M->TJK_CODPLA+aColsCont[i][nPosCod])
					RecLock("TJW",.F.)
					dbDelete()
					MsUnlock("TJW")
				Endif
			Endif
		Next i
	Endif
	dbSelectArea("TJW")
	dbSetOrder(nOrd)
	dbSeek(cKey)
	While !Eof() .and. &(cWhile)
		If aScan( aColsCont,{|x| x[nPosCod] == TJW->TJW_CODCON .AND. !x[Len(x)]}) == 0
			RecLock("TJW",.f.)
			DbDelete()
			MsUnLock("TJW")
		Endif
		dbSelectArea("TJW")
		dbSkip()
	End	
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Manipula a tabela TJT³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPosCod := aScan( aHeaderPar,{|x| Trim(Upper(x[2])) == "TJT_CODPAR"})
nOrd 	:= 1
cKey 	:= xFilial("TJT")+M->TJK_CODPLA
cWhile:= "xFilial('TJT')+M->TJK_CODPLA == TJT->TJT_FILIAL+TJT->TJT_CODPLA"
If nOpcx == 5
	dbSelectArea("TJT")
	dbSetOrder(nOrd)
	dbSeek(cKey)
	While !Eof() .and. &(cWhile)
		RecLock("TJT",.f.)
		DbDelete()
		MsUnLock("TJT")
		dbSelectArea("TJT")
		dbSkip()
	End
Else
	If Len(aColsPar) > 0
		//Coloca os deletados por primeiro
		aSORT(aColsPar,,, { |x, y| x[Len(aColsPar[1])] .and. !y[Len(aColsPar[1])] } )
	
		For i:=1 to Len(aColsPar)
			If !aColsPar[i][Len(aColsPar[i])] .and. !Empty(aColsPar[i][nPosCod])
				dbSelectArea("TJT")
				dbSetOrder(nOrd)
				If dbSeek(xFilial("TJT")+M->TJK_CODPLA+aColsPar[i][nPosCod])
					RecLock("TJT",.F.)
				Else
					RecLock("TJT",.T.)
				Endif
				For j:=1 to FCount()
					If "_FILIAL"$Upper(FieldName(j))
						FieldPut(j, xFilial("TJT"))
					ElseIf "_CODPLA"$Upper(FieldName(j))
						FieldPut(j, M->TJK_CODPLA)
					ElseIf "_CLIENT"$Upper(FieldName(j))
						FieldPut(j, SA1->A1_COD)
					ElseIf "_LOJA"$Upper(FieldName(j))
						FieldPut(j, SA1->A1_LOJA)
					ElseIf (nPos := aScan(aHeaderPar, {|x| Trim(Upper(x[2])) == Trim(Upper(FieldName(j))) }) ) > 0
						FieldPut(j, aColsPar[i][nPos])
					Endif
				Next j
				MsUnlock("TJT")
			Elseif !Empty(aColsPar[i][nPosCod])
				dbSelectArea("TJT")
				dbSetOrder(nOrd)
				If dbSeek(xFilial("TJT")+M->TJK_CODPLA+aColsPar[i][nPosCod])
					RecLock("TJT",.F.)
					dbDelete()
					MsUnlock("TJT")
				Endif
			Endif
		Next i
	Endif
	dbSelectArea("TJT")
	dbSetOrder(nOrd)
	dbSeek(cKey)
	While !Eof() .and. &(cWhile)
		If aScan( aColsPar,{|x| x[nPosCod] == TJT->TJT_CODPAR .AND. !x[Len(x)]}) == 0
			RecLock("TJT",.f.)
			DbDelete()
			MsUnLock("TJT")
		Endif
		dbSelectArea("TJT")
		dbSkip()
	End	
Endif
RestArea(aOldArea)

Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³MDT805Legen³ Autor ³ Jackson Machado		  ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Cria uma janela contendo a legenda da mBrowse              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MDTa805()                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MDT805Legen()

Local aCores:= {}
Local cOldCad := cCadastro
cCadastro := STR0016						 //"Legenda"


aCores:= {	{"ENABLE"		,OemToAnsi(STR0017)	}	,;	 //"Situa‡„o Normal"
			{"BR_PINK"      ,OemToAnsi(STR0018) }  ,; //"Transferido"
			{"BR_VERMELHO"	,OemToAnsi(STR0019)	}	,;	 //"Demitido"
			{"BR_AMARELO"	,OemToAnsi(STR0020)	}	,;	 //"Afastado"
			{"BR_AZUL"		,OemToAnsi(STR0021 )	}	 ;	 //"F‚rias"
		 }			

BrwLegenda(	OemToAnsi(cCadastro)						,;	
			OemToAnsi( STR0016 )						,; //"Legenda"
			aCores 										;
		  )

cCadastro := cOldCad
Return .t.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	  ³MDT805AlUsr ³ Autor ³ Jackson Machado		  		 ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao  ³ Edita o cadastro do funcionario corrente                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		  ³ MDTA805                                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MDT805AlUsr()
Local oDlg3
Local oCodPar
Local cCodPar  := Space( Len( SRA->RA_MAT ) )
Local nOpcao1  := 0
Local nPos     := 0
Local i			:= 0
Local oldaArea
Private oNomePar 
Private cNomePar := Space( Len( SRA->RA_NOME ) )

Define MsDialog oDlg3 Title OemToAnsi(STR0022) From 000,000 To 110,310 OF oMainWnd Pixel //"Inclui Participante"
oPanel := TPanel():New(,,,oDlg3,,,,,,, aPosObj[1,3], .F., .F. )
oPanel:Align := CONTROL_ALIGN_ALLCLIENT

@ 003,003 TO 040,153 LABEL OemToAnsi(STR0023) Of oPanel Pixel  //"Participante"

@ 010,006 MsGet oCodPar Var cCodPar Picture '@!' F3 "SRA" Size 044,008 Of oPanel Pixel;
			 Valid (ExistCpo("SRA",cCodPar),MDT805NomPar(cCodPar)) HASBUTTON

@ 025,006 MsGet oNomePar Var cNomePar Size 100,008 Of oPanel Pixel
oNomePar:lReadOnly:= .t.

Activate MsDialog oDlg3 ON INIT EnchoiceBar(oDlg3,{|| nOpcao1 := 1, If(!Empty(cCodPar),oDlg3:End(),nOpca := 0)},{||nOpca := 0, oDlg3:End()})Centered

If nOpcao1 == 1
	dbSelectArea(cTrbAlias)
	dbSetOrder(1)
	If dbSeek(cCodPar)
		Help(" ",1,STR0012,,STR0024,3,1)  //"ATENÇÃO"###"Esse funcionario ja esta listado como participante"
		Return .F.
	Else
		RecLock(cTrbAlias,.T.)
		(cTrbAlias)->RA_OK 		:= cMarca
		dbSelectArea("SRA")
		dbSetOrder(1)
		If dbSeek(xFilial("SRA")+cCodPar)
			(cTrbAlias)->RA_SITUAC  := SRA->RA_SITFOLH
			(cTrbAlias)->RA_MAT		 := SRA->RA_MAT
			(cTrbAlias)->RA_NOME	 := SRA->RA_NOME
			(cTrbAlias)->RA_CODFUNC := SRA->RA_CODFUNC
			(cTrbAlias)->RA_DESCFUN := NGSEEK("SRJ",SRA->RA_CODFUNC,1,"RJ_DESC")
			(cTrbAlias)->(MsUnLock())
		Else
			Help(" ",1,STR0012,,STR0025,3,1)  //"ATENÇÃO"###"Funcionário inexistênte"
			Return .F.
		Endif
			
	Endif
Endif
dbSelectArea(cTrbAlias)
dbGoTop()
oMark1:oBrowse:Refresh()
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	  ³MDT805NOMPAR³ Autor ³ Jackson Machado		 	    ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao  ³ Traz o nome do Responsavel                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		  ³ MDTA805                                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MDT805NomPar(cResp)                               
SRA->(dbSeek(xFilial('SRA')+cResp))
cNomePar:= SRA->RA_NOME
oNomePar:Refresh()
Return .t. 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT805Num ³ Autor ³ Jackson Machado		  ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao para trazer o codigo auto-numerado.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMDT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                          
Function MDT805Num()

cOrdem := GetSxENum("TJK", "TJK_CODPLA")

Return cOrdem
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT805ChangeBmp Autor ³ Jackson Machado		   ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Programa para trocar cor da pasta clicada na estrutura.         ³±±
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

Function MDT805ChangeBmp()

If !Empty(oTree:cArqTree)
	DbSelectArea(oTree:cArqTree)	
	If SubStr( oTree:getCargo(), 7, 1 ) = "2"
		DbSelectArea("TJJ")
		DbSetOrder(2)
		If DbSeek(xFilial("TJJ")+M->TJK_CODPLA+"001"+SubStr( oTree:GetCargo(), 1, 3 ))
			MsgStop(STR0026,STR0015) //"Não é possível desmarcar essa localização, pois existem Ocorrências relacionadas a ela."###"Atenção!"
			Return .F.
		EndIf
	   oTree:ChangeBmp('Folder10','Folder11')
	   (oTree:cArqTree)->T_CARGO := SubStr(oTree:getCargo(),1,6)+"1"
	   nPos := aScan(aLocal, {|x| x[1] == SubStr( oTree:GetCargo(), 1, 3 )}) 
	   If nPos > 0
	      aLocal[nPos][2] := .F.	  
	   EndIf   
	Else   
	   oTree:ChangeBmp('Folder7','Folder8')
	   (oTree:cArqTree)->T_CARGO := SubStr(oTree:getCargo(),1,6)+"2"
		nPos := aScan(aLocal, {|x| x[1] == SubStr( oTree:GetCargo(), 1, 3 )}) 
	   If nPos > 0
	   	alocal[nPos][2] := .T.
		Else
			aAdd( aLocal,{ SubStr( oTree:GetCargo(), 1, 3 ),.T. } )
		EndIf   
	EndIf   
Endif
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
Local aRotina :=	{ { STR0027 	, "AxPesqui"  , 0 , 1},;    //"Pesquisar"
                    { STR0028	 	, "MDT805Pro"  , 0 , 2},;   //"Visualizar"
                    { STR0029    , "MDT805Pro"  , 0 , 3},;   //"Incluir"
                    { STR0030    , "MDT805Pro"  , 0 , 4},;   //"Alterar"
                    { STR0031    , "MDT805Pro"  , 0 , 5, 3}}   //"Excluir"

Return aRotina

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    |MDT805NoFun Autor ³ Jackson Machado		  ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Busca o nome da Funcao                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Tabelas   ³TN5 - Cadastro de Funefas                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SGAA100                                                    ³±±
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
                             
Function MDT805NoFun(cCodFun)
SRJ->(dbSeek(xFilial('SRJ')+cCodFun))
cNomeFun := SRJ->RJ_DESC
oNomeFun:Refresh()
Return .t.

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
Function MDT805LIOK(cAlias,lFim) 
Local f, nQtd := 0
Local aColsOk := {}, aHeadOk := {}
Local nPosCod := 1, nPosFai := 0, nAt := 1
Local nCols, nHead
Local lEntra := .T.

Default lFim := .F.

If cAlias == "TJS"
	aColsOk := aClone(oBrw:aCols)
	aHeadOk := aClone(aHeaderAcao)
	nAt := oBrw:nAt
	nPosCod := aScan( aHeaderAcao,{|x| Trim(Upper(x[2])) == "TJS_CODACA"})
ElseIf cAlias == "TJW"
	aColsOk := aClone(oBrwC:aCols)
	aHeadOk := aClone(aHeaderCont)
	nAt := oBrwC:nAt
	nPosCod := aScan( aHeaderCont,{|x| Trim(Upper(x[2])) == "TJW_CODCON"})
	nPosFai := aScan( aHeaderCont,{|x| Trim(Upper(x[2])) == "TJW_DESCON"})
	If lFim
  		For nCols := 1 To Len(aColsOk)   
  			If !aColsOk[nCols][Len(aColsOk[nCols])] .AND. Empty(aColsOk[nCols][1]) .AND. Empty(aColsOk[nCols][2])
	  			For nHead := 3 To Len(aHeadOk)-2
	  				If !Empty(aColsOk[nCols][nHead])
	  					Help("",1,"OBRIGAT2")
						lEntra := .F.
						Return .F.
	  				Endif
	  			Next nHead
	  		Endif
  		Next nCols
  		Return lEntra
	Endif
ElseIf cAlias == "TJT"
	aColsOk := aClone(oGetPar:aCols)
	aHeadOk := aClone(aHeaderPar)
	nAt := oGetPar:nAt
	nPosCod := aScan( aHeaderPar,{|x| Trim(Upper(x[2])) == "TJT_CODPAR"})
Endif

//Percorre aCols
For f:= 1 to Len(aColsOk)
	If !aColsOk[f][Len(aColsOk[f])]
		nQtd ++
		If lFim .or. f == nAt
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
		//Verifica se é somente LinhaOk
		If f <> nAt .and. !aColsOk[nAt][Len(aColsOk[nAt])]
			If aColsOk[f][nPosCod] == aColsOk[nAt][nPosCod]
				Help(" ",1,"JAEXISTINF",,aHeadOk[nPosCod][1])
				Return .F.
			Endif
		Endif
	Endif	
Next f

If nQtd == 0 .AND. lFim
	Help(1," ","OBRIGAT2",,aHeadOk[nPosCod][1],3,0)
	Return .F.
Endif

PutFileInEof("TJS") 
PutFileInEof("TJW")
PutFileInEof("TJT")
Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MDT830LOC ºAutor  ³Jackson Machado     º Data ³  10/06/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Posiciona na localizacao a ser marcada                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MDTA835                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MDT805LOC(cCodigo)
Local i
Local cSupNiv  := cCodEst
Local aLocPais := {}

//Carrega itens pais
If !Empty(cCodigo)
	aAdd(aLocPais, cCodigo)
	dbSelectArea("TRBMDT")
	dbSetOrder(2)
	dbSeek(cCodEst+cCodigo)
	cSupNiv := TRBMDT->NIVSUP
	While !eof() .and. Found() .and. cSupNiv != "000"
		dbSelectArea("TRBMDT")
		dbSetOrder(2)
		If dbSeek(cCodEst+cSupNiv)
			aAdd(aLocPais, TRBMDT->CODPRO)
			cSupNiv := TRBMDT->NIVSUP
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

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³MDT805INV ³ Autor ³Jackson Machado		  ³ Data ³14/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Inverte a marcacao do browse                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MDT805INV(cMarca)
Local aArea := GetArea()

Dbselectarea(cTrbAlias)
Dbgotop()
While !eof()
	(cTrbAlias)->RA_OK := IF(RA_OK == "  ",cMARCA,"  ")
	Dbskip()
End
Dbselectarea(cTrbAlias)
Dbgotop()
RestArea(aArea)
Return .T. 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³MDT805TRB ³ Autor ³Jackson Machado		  ³ Data ³14/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Função para carregar o TRB                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MDT805TRB() 
If Empty(cFiltro)
	Return .T.
Endif
dbSelectArea(cTrbAlias)
Zap

dbSelectArea("SRA")
If SubStr(cCombo,1,1) == "1"
	dbSetOrder(2)
	cWhile := "SRA->RA_CC == cFiltro"
Elseif SubStr(cCombo,1,1) == "2"
	dbSetOrder(7)
	cWhile := "SRA->RA_CODFUNC == SubStr(cFiltro,1,5)"
Endif
If dbSeek(xFilial("SRA")+AllTrim(cFiltro)) 
	While !eof() .and. &(cWhile)
		dbSelectArea(cTrbAlias)
		dbSetOrder(1)
		If dbSeek(SRA->RA_MAT)
			RecLock(cTrbAlias,.F.)
		Else
			RecLock(cTrbAlias,.T.)
		Endif
		(cTrbAlias)->RA_OK 		 := cMarca
		(cTrbAlias)->RA_SITUAC  := SRA->RA_SITFOLH
		(cTrbAlias)->RA_MAT 	 := SRA->RA_MAT
		(cTrbAlias)->RA_NOME	 := SRA->RA_NOME
		(cTrbAlias)->RA_CODFUNC := SRA->RA_CODFUNC
		(cTrbAlias)->RA_DESCFUN := NGSEEK("SRJ",SRA->RA_CODFUNC,1,"RJ_DESC")
		(cTrbAlias)->(MsUnLock())
		dbSelectArea("SRA")
		dbSkip()
	End
Endif

dbSelectArea(cTrbAlias)
dbGoTop()
oMark1:oBrowse:Refresh()
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³MDT850Fun ³ Autor ³Jackson Machado		  ³ Data ³14/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Importa funcionários												     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MDT805Imp()
//Variável de botoes da enchoice
Local aButtons := {}
//Objeto do combo box
Local oCbx
//Panel 
Local oPanelTop, oPanelBottom
//Respostas do Combo
Local aResul := {STR0032,STR0033} //"1=Centro de Custo"###"2=Função"
//Objeto da tabela temporaria
Local oTempTable

//Objeto da variável de filtro
Private oFiltro
//Variáveis
Private nTamCTT := If((TAMSX3("CTT_CUSTO")[1]) < 1,9,(TAMSX3("CTT_CUSTO")[1]))
Private nTamSRJ := If((TAMSX3("RJ_FUNCAO")[1]) < 1,5,(TAMSX3("RJ_FUNCAO")[1]))

Private cCombo, cFiltro := Space(nTamCTT), cDesc
Private cF3 := "CTT"

Define MsDialog oFunc Title STR0034 From 0,0 To aSize[4]+100,aSIze[3]+140 of oMainWnd Pixel //"Importar Funcionários"
aAdd(aButtons,{"ng_ico_legenda" ,{|| MDT805Legen() },STR0016,STR0016}) //"Legenda"###"Legenda"
//Panel de cima com os filtros
oPanelTop 	 := TPanel():New(,,,oFunc,,,,,,, aPosObj[1,3], .F., .F. )
oPanelTop:Align := CONTROL_ALIGN_TOP
oPanelTop:nHeight := 120
If aSize[6] > 600
	oPanelTop:nHeight := 150
Endif
	@ 3  ,3   TO 36,305 LABEL OemToAnsi(STR0034) Of oPanelTop Pixel  //"Importar Funcionários"
	@ 12  ,5   SAY OemtoAnsi(STR0035) OF oPanelTop PIXEL Color CLR_HBLUE //"Por: "
	@ 11  ,50  COMBOBOX oCbx VAR cCombo ITEMS aResul SIZE 75,50  Of oPanelTop PIXEL
	NgHelp("cCombo",STR0045)//"Informe se deseja importar funcionários por Centro de Custo ou Função."
	@ 24 ,5   SAY OemToAnsi(STR0036) OF oPanelTop PIXEL Color CLR_HBLUE //"Código: "
	@ 23 ,50  MSGET oFiltro VAR cFiltro SIZE 80,8 F3 cF3 OF oPanelTop PIXEL WHEN MDT805F3() VALID MDT805VAL() HASBUTTON
	NgHelp("cFiltro",STR0046)//"Informe o código por qual deseja filtrar os funcionários."
	@ 24 ,135   SAY OemToAnsi(STR0037) OF oPanelTop PIXEL //"Descrição: "
	@ 23 ,165  MSGET cDesc SIZE 130,8 WHEN .F. OF oPanelTop Picture "@S30" PIXEL
	@ 40 ,5	 BUTTON STR0038 SIZE 49,12 ACTION(MDT805TRB()) OF oPanelTop PIXEL //"Exibir"
//Panel de baixo com o markbrowse
oPanelBottom := TPanel():New(,,,oFunc,,,,,,, aPosObj[1,3], .F., .F. )
oPanelBottom:Align := CONTROL_ALIGN_ALLCLIENT

dbSelectArea("SRA")                            	

aDBF := {}
AADD(aDBF,{ "RA_OK"     , "C" ,02, 0 })
AADD(aDBF,{ "RA_MAT"    , "C" ,06, 0 })
AADD(aDBF,{ "RA_NOME"   , "C" ,30, 0 })
AADD(aDBF,{ "RA_CODFUNC", "C" ,5	, 0 })
AADD(aDBF,{ "RA_DESCFUN", "C" ,20, 0 })
AADD(aDBF,{ "RA_SITUAC" , "C" ,01, 0 })

cTrbAlias := GetNextAlias()

oTempTable := FWTemporaryTable():New( cTrbAlias, aDBF )
oTempTable:AddIndex( "1", {"RA_MAT"} )
oTempTable:AddIndex( "2", {"RA_CODFUNC"} )
oTempTable:Create()

aTRB := {}
AADD(aTRB,{ "RA_OK"      ,NIL," "    ,})
AADD(aTRB,{ "RA_MAT"     ,NIL,STR0039,})  //"Matrícula"
AADD(aTRB,{ "RA_NOME"    ,NIL,STR0040,}) //"Nome"
AADD(aTRB,{ "RA_CODFUNC" ,NIL,STR0041,})  //"Função"
AADD(aTRB,{ "RA_DESCFUN" ,NIL,STR0042,}) //"Descrição"

aCores:= {	{"Empty((cTrbAlias)->RA_SITUAC)"	,"ENABLE"		}	,;	
				{"(cTrbAlias)->RA_SITUAC == 'T'"   ,"BR_PINK" 		}  ,;
				{"(cTrbAlias)->RA_SITUAC == 'D'"	,"BR_VERMELHO"	}	,;	
				{"(cTrbAlias)->RA_SITUAC == 'A'"	,"BR_AMARELO"	}	,;	
				{"(cTrbAlias)->RA_SITUAC == 'F'"	,"BR_AZUL"		}	 ;	
		 	}
			 
oMark1 := MsSelect():NEW((cTrbAlias),"RA_OK",,aTRB,@lINVERTE,@cMARCA,aPosObj[1],,,oPanelBottom,,aCores)
oMark1:oBrowse:lHASMARK := .T.
oMark1:oBrowse:lCANALLMARK := .T.
oMark1:oBrowse:bALLMARK := {|| MDT805INV(cMarca) }
oMark1:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
Activate MsDialog oFunc ON INIT EnchoiceBar(oFunc,{||nOpc :=1,If(MDT805TJT(), oFunc:End(),nOpc := 0)},{||nOpc := 0,oFunc:End()},.f.,aButtons)Centered

oTempTable:Delete()
Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³ MDT805F3 ³ Autor ³Jackson Machado		  ³ Data ³14/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Função para troca do F3 no filtro							     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MDT805F3() 

If SubStr(cCombo,1,1) == "1"
	oFiltro:cF3 := "CTT"
Elseif SubStr(cCombo,1,1) == "2"
	oFiltro:cF3 := "SRJ"
Endif 
oFiltro:Refresh()
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³ MDT805F3 ³ Autor ³Jackson Machado		  ³ Data ³14/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Função para validar campo de importação					     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MDT805VAL()
If Empty(cFiltro) 
	Return .T.
Endif
If SubStr(cCombo,1,1) == "1"
	If !Empty(cFiltro) .and. ExistCpo("CTT",cFiltro,1)
		cDesc := NGSEEK("CTT",cFiltro,1,"CTT_DESC01")
	Else
		Return .F.
	Endif
Elseif SubStr(cCombo,1,1) == "2"
	If !Empty(cFiltro) .and. ExistCpo("SRJ",cFiltro,1)
		cDesc := NGSEEK("SRJ",SubStr(cFiltro,1,nTamSRJ),1,"RJ_DESC")
	Else
		Return .F.
	Endif
Endif
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³ MDT805TJT³ Autor ³Jackson Machado		  ³ Data ³14/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Carrega o array com os participantes						     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MDT805TJT()
Local aColsOld := aClone(oGetPar:aCols), aTRB := {}
Local nX, nDel := 0

For nX := 1 To Len(aColsOld)
	If !Empty(aColsOld[nX][1]) .and. !aColsOld[nX][Len(aColsOld[nX])]
		aAdd(aTRB,aColsOld[nx])
	Endif
Next nX

dbSelectArea(cTrbAlias)
dbSetOrder(1)
dbGoTop()
While !eof()
	If Empty((cTrbAlias)->RA_OK)
		dbSelectArea(cTrbAlias) 
		dbSkip()
		Loop
	Endif
	If aScan(aTRB,{|x| X[1] == (cTrbAlias)->RA_MAT}) == 0
   	aAdd(aTRB,{(cTrbAlias)->RA_MAT,(cTrbAlias)->RA_NOME,(cTrbAlias)->RA_CODFUNC,(cTrbAlias)->RA_DESCFUN,"TJT",0,.F.})
 	Endif
	dbSelectArea(cTrbAlias) 
	dbSkip()
End
If Len(aTRB) == 0
	aTRB := BLANKGETD(oGetPar:aHeader)	
Endif
oGetPar:aCols := aTRB
oGetPar:oBrowse:Refresh()
Return .T.   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	  ³MDT180PESQ  ³ Autor ³ Jackson Machado 	        ³ Data ³ 15/06/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao  ³ Pesquisa Participantes                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		  ³ MDTA805                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MDT180PESQ(aCols)
Local oDlg2
Local oCodFun
Local cCodFun  := Space( Len( SRA->RA_MAT ) )
Local nOpcao1  := 0
Local nPos     := 0

Private oNomePar 
Private cNomePar := Space( Len( SRA->RA_NOME ) )

Define MsDialog oDlg2 Title OemToAnsi(STR0043) From 0,0 To 110,380 OF oMainWnd Pixel  //"Pesquisa Participante"
oPanelPesq 	 := TPanel():New(,,,oDlg2,,,,,,, aPosObj[1,3], .F., .F. )
oPanelPesq:Align := CONTROL_ALIGN_ALLCLIENT

@ 003,003 TO 040,153 LABEL OemToAnsi(STR0023) Of oPanelPesq Pixel  //"Participante"

@ 010,006 MsGet oCodFun Var cCodFun Picture '@!' F3 "SRA" Size 044,008 Of oPanelPesq Pixel;
			 Valid MDT805PAR(cCodFun) HASBUTTON

@ 025,006 MsGet oNomePar Var cNomePar Size 100,008 Of oPanelPesq WHEN .F. Pixel 

TGet():New( -100, -100,{|| " "},oPanelPesq,1,,,{|| oCodFun:SetFocus()},,,,.t.,,.T.,,.t.,/*&(cBlkWhen)*/,.F.,.F.,,.F.,.F.,,/*(cCampo)*/,,,,.t.)

Activate MsDialog oDlg2 ON INIT EnchoiceBar(oDlg2,{||nOpcao1 :=1,If(MDT805PAR(cCodFun,.T.), oDlg2:End(),nOpcao1 := 0)},{||nOpcao1 := 0,oDlg2:End()}) Centered	

If nOpcao1 == 1
	If (nPos:= aScan(aCols,{|x| x[1] == cCodFun} )) > 0
		oGetPar:oBrowse:nAt := nPos
		oGetPar:oBrowse:Refresh()
		oGetPar:oBrowse:SetFocus()
	Else 
		If nPos == 0
			Help(" ",1,"ATENÇÃO",,STR0044,3,1) //"Esse funcionário não está listado como participante"
		EndIf		
	EndIf
EndIf
 
Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	  ³ MDT180PAR	³ Autor ³ Jackson Machado 	        ³ Data ³ 15/06/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao  ³ Função para setar o participante selecionado                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		  ³ MDTA805                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MDT805PAR(cCodFun,lFim)
If Empty(cCodFun) .AND. !lFim
	Return .T.
Endif

If !Empty(cCodFun) .and. ExistCpo("SRA",cCodFun,1)
	cNomePar := NGSEEK("SRA",cCodFun,1,"RA_NOME")
Else
	Return .F.
Endif
Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	  ³ fMudaFolder³ Autor ³ Jackson Machado 	        ³ Data ³ 15/06/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao  ³ Função executada na troca de folders				                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		  ³ MDTA805                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fMudaFolder(nOpcFol)

If nOpcFol == 2
	If !MDT805LIOK("TJS",.T.)
		Return .F.
	Endif
Elseif nOpcFol == 3
	If !MDT805LIOK("TJT",.T.)
		Return .F.
	Endif
Elseif nOpcFol == 4
	If !MDT805LIOK("TJW",.T.)
		Return .F.
	Endif
Endif

Return .T.
//-------------------------------------------------------------------
/*/{Protheus.doc} MDT805DEM()
Informa caso for demitir o funcionário, que está relacionado a um
ou mais planos emergenciais. Usado pelo GPEA010.

@Author: Elynton Fellipe Bazzo
@since: 25/02/2013
@version 110
@return lRet
/*/
//-------------------------------------------------------------------
Function MDT805DEM()
	
	Local aArea  := GetArea() // Retorna a area de Trabalho.
	Local lRet   := .F.
	Local lPerg	 := .F.
	
	dbSelectArea( "SIX" ) 
	dbSetOrder( 01 )
	If dbSeek( "TJT"+"3" ) // Verifica se existe o indice.
		dbSelectArea( "TJT" )
		dbSetOrder( 3 ) // TJT_FILIAL+TJT_CODPAR    
		If dbSeek( xFilial ( "TJT" ) + SRA->RA_MAT )
			lRet := MsgYesNo( STR0047 ) // "Este Funcionário está relacionado a um ou mais planos emergenciais, deseja excluí-lo do(s) plano(s) em que estiver relacionado(s)?"
			lPerg := .T.
		EndIf
	EndIf     
	
	If lRet // Retorno que exibe a mensagem informando que o funcionário será demitido.
		dbSelectArea( "SIX" ) 
		dbSetOrder( 01 )
		If dbSeek( "TJT"+"3" ) //Verifica se existe o indice.
			dbSelectArea( "TJT" )
			dbSetOrder( 3 ) //TJT_FILIAL+TJT_CODPAR    
			If dbSeek( xFilial ( "TJT" ) + SRA->RA_MAT )
				While !Eof() .And. TJT->TJT_FILIAL == xFilial( "TJT" ) .And. TJT->TJT_CODPAR == SRA->RA_MAT  
					RecLock( "TJT" ,.F. )
					dbDelete() // Deleta o Funcionário demitido do Plano Emergencial.
					MsUnlock( "TJT" )
					dbSelectArea( "TJT" )
					dbSkip()
				EndDo
			EndIf
		EndIf
	EndIf
	
	lRet := If(lPerg,lRet,.T.)
	
	RestArea ( aArea )

Return lRet