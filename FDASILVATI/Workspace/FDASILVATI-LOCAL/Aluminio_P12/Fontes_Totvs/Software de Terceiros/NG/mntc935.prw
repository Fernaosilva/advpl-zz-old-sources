#INCLUDE "mntc935.ch"
#include "DbTree.ch"
#INCLUDE "PROTHEUS.CH"

#DEFINE _nVERSAO 10 //Versao do fonte
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MNTC935   ³ Autor ³Marcos Wagner Junior  ³ Data ³06/10/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Gerencial de Custos                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMNT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MNTC935()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                                                 	
//³ Armazena variaveis p/ devolucao (NGRIGHTCLICK)                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)

//Variaveis de Largura/Altura da Janela
Local nAltura    := (GetScreenRes()[2]-85)
Local nLargura   := (GetScreenRes()[1]-7)
Local aCampos := {}, vINDA100
Local nI := 0

Private oTree //Tela principal
Private oBrowseRO1, oPnlDownR1
Private oDlg, oDlgParame
Private oPnlButton //menu lateral esquerdo
Private oNGGraphic, nNGGraType //montar grafico 

//Tela de parametros
Private dDtI1, dDtI2, dDtI3, dDtI4, dDtI5, dDtI6
Private dDtF1, dDtF2, dDtF3, dDtF4, dDtF5, dDtF6

Private cChavePai := ''
Private cCadastro := OemToAnsi(STR0001) //"Gerencial de Custos"
Private aGrafico935 := {} //Graficos
Private aColsRod   := {} //Detalhes

/*NOVOS*/
Private oBtnVisual, oBtnGrafic, oBtnRelato
Private cTRBMAIN, cARQTA100, cAlias, oEnc
Private aGets  := Array(0)
Private aTela  := Array(0,0)

Private nNivel := 0
Private aVetInr := {}
Private cEmQue := ''
Private cAliasQry

Private lFerrament := .T., cDeFerram := Space(Len(SH4->H4_CODIGO)) , cAteFerram := Replicate('Z',Len(SH4->H4_CODIGO))
Private lMaodeObra := .T., cDeMdo    := Space(Len(ST1->T1_CODFUNC)), cAteMdo    := Replicate('Z',Len(ST1->T1_CODFUNC))
Private lProduto   := .T., cDeProd   := Space(Len(SB1->B1_COD))    , cAteProd   := Replicate('Z',Len(SB1->B1_COD))
Private lTerceiro  := .T., cDeTerc   := Space(Len(SA2->A2_COD))    , cAteTerc   := Replicate('Z',Len(SA2->A2_COD))
Private lEspeciali := .T., cDeEspec  := Space(Len(ST0->T0_ESPECIA)), cAteEspec  := Replicate('Z',Len(ST0->T0_ESPECIA))

Private aSize   := MsAdvSize(,.f.,430)
Private oBrwSTL
Private aCamposOK := {}, aCamposOK1 := {}, aCamposOK2 := {}
Private aBoxEsq := {}, aBoxDir := {}, aNaoPode := {}
Private nTotalPai := 0, lTemOfi := .f., lPrxUltNiv := .f.
Private nPosFrota := 0, nPosPadrao := 0, nDiv := 0
Private lMsgLeft := .F.
Private cPERG := "MNC935"+Space(Len(SX1->X1_GRUPO)-6)
Private lGFrota := NGVERUTFR()
Private cOldTabela := ''
Private nTamanho := 0
Private bBoxEsq, bBoxDir
Private cDescNivPai, cDescNivFil
Private aTabRegToM
Private lFirst := .t.
Private lFolder1, lFolder2, lFolder3, lFolder4, lFolder5, lFolder6
Private cCaminho := ""
Private cRENAVA := ''
Private INCLUI := .F., ALTERA := .T.
Private cDESFIL := ''
Private oBtnTRX

//Variaveis auxiliares para enchoice
Private M->TP9_CCUSTO := ''

//Variaveis utilizadas no NGUTIL
Private aColorGraph := {CLR_HGREEN,CLR_HBLUE,CLR_HRED,CLR_YELLOW,CLR_BROWN,CLR_CYAN,;
						CLR_MAGENTA,CLR_GRAY,CLR_WHITE,CLR_BLUE,CLR_GREEN,CLR_RED,CLR_HGRAY,;
						CLR_HCYAN,CLR_HMAGENTA,CLR_BLACK,RGB(178,241,18),RGB(131,199,154),;
						RGB(111,156,210),RGB(236,99,120),RGB(255,255,162),RGB(19,88,88),;
						RGB(60,9,60),RGB(141,125,194),RGB(255,93,0),RGB(255,196,0)}


Store dDataBase-30 To dDtI1, dDtI2, dDtI3, dDtI4, dDtI5, dDtI6
Store dDataBase To dDtF1, dDtF2, dDtF3, dDtF4, dDtF5, dDtF6
Store .T. to lFolder1, lFolder2, lFolder3, lFolder4, lFolder5, lFolder6

//----------------------------------------------------
#IFNDEF TOP
	Final(STR0002) //"Esta rotina não está homologada para ambiente em CodeBase!"
#ENDIF

//----------------------------------------------------
aAdd(aCampos,{"CODEST"   ,"C",03,0})
aAdd(aCampos,{"CODPRO"   ,"C",20,0})
aAdd(aCampos,{"CODIGO"   ,"C",56,0})
aAdd(aCampos,{"DESCRI"   ,"C",56,0})
aAdd(aCampos,{"CHAVFIL"  ,"C",70	,0})
aAdd(aCampos,{"NIVSUP"   ,"C",03,0})
aAdd(aCampos,{"NIVEL"    ,"N",02,0})
aAdd(aCampos,{"CNIVEL"   ,"C",02,0})
aAdd(aCampos,{"CARGO"    ,"C",06,0})
aAdd(aCampos,{"CHAVPAI"  ,"C",140,0})  //mais que isso pode gerar Maximum index levels exceeded. 
aAdd(aCampos,{"VALPRE"   ,"N",15,2})
aAdd(aCampos,{"VALREA"   ,"N",15,2})
aAdd(aCampos,{"DIVISAO"  ,"C",03,2})
aAdd(aCampos,{"QTDEOS"   ,"N",12,0})
aAdd(aCampos,{"TABELA"   ,"C",03,0})
aAdd(aCampos,{"DATATAB"  ,"D",08,0})
aAdd(aCampos,{"HORATAB"  ,"C",05,0})
aAdd(aCampos,{"PARCELA"  ,"N",03,0})
aAdd(aCampos,{"MESANO"   ,"C",07,0})

vINDA100		:= { "CODEST+NIVSUP",;
						"CODEST+CODPRO",;
						"CODEST+NIVSUP",;
						"NIVSUP+CODEST",;
						"CODEST+DESCRI",;
						"CNIVEL+DESCRI",;
						"CHAVPAI"}

cTRBMAIN		:= GetNextAlias()
cARQTA100	:= NGCRIATRB(aCampos,vINDA100,cTRBMAIN)

//----------------------------------------------------
aOnde  := {"1="+STR0003,"2="+STR0004,"3="+STR0005,"4="+STR0006,"5="+STR0007,"6="+STR0008,"7="+STR0009} //"Filial"###"Área"###"Tipo"###"Serviço"###"Família"###"Bem"###"O.S."
aEmQue := {"1="+STR0010,"2="+STR0011,"3="+STR0012,"4="+STR0013} //"Preventiva"###"Corretiva"###"Outros"###"Todos"
cEmQue := '4'

aOndeF2 := {"1="+STR0003,"2="+STR0007,"3="+STR0008} //"Filial"###"Família"###"Bem"
aOndeF3 := {"1="+"Filial","2="+STR0007,"3="+STR0008} //"Família"###"Bem"
aOndeF4 := {"1="+STR0003,"2="+STR0007,"3="+STR0008} //"Filial"###"Família"###"Bem"

//----------------------------------------------------
//cria SX1 e alimenta listbox
MNTC935SX1()

//joga tabelas em memoria
aTabRegToM := {"STD","STE","ST4","ST6","ST9","STJ","SI3","ST5"}
   If lGFrota
	MNTA765VAR()
	aAdd(aTabRegToM,"TQN")
	aAdd(aTabRegToM,"TRX")
	aAdd(aTabRegToM,"TS1")
	aAdd(aTabRegToM,"TRH")
	aAdd(aTabRegToM,"TS0")
Endif

If NGUSATARPAD()
	aAdd(aTabRegToM,"TT9")
EndIf

For nI := 1 To Len(aTabRegToM)
	dbSelectArea(aTabRegToM[nI])
	dbSetOrder(1)
	dbSeek(xFilial(aTabRegToM[nI]),.T.)
	RegToMemory(aTabRegToM[nI],.F.)
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem dos Insumos Realizados da Ordem de Servico ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("STL")
aCols   := {}
aHeader := {}
aHoBrw1 := {}
aHoBrw2 := {}
For nI := 1 To 2
	If nI == 1
		aCamposSTL := NGCAMPNSX3("STL",{"TL_ORDEM","TL_PLANO","TL_TAREFA","TL_NOMTAR","TL_TIPOREG","TL_NOMTREG"})
	Else
		aCamposSTL := NGCAMPNSX3("STT",{"TT_ORDEM","TT_PLANO","TT_TAREFA","TT_NOMTAR","TT_TIPOREG","TT_NOMTREG"})
	Endif
	
	//Monta aHeader - Contador 1
	dbSelectArea('SX3')
	dbSetOrder(02)
	For nI := 1 To Len(aCamposSTL)
		If dbSeek(aCamposSTL[nI])
			If cNivel >= X3_NIVEL  //sem X3USO
				If nI == 1
					aAdd(aHoBrw1,{AllTrim(X3_TITULO), X3_CAMPO, X3_PICTURE, X3_TAMANHO, X3_DECIMAL,X3_VALID, X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT })
				Else
					aAdd(aHoBrw2,{AllTrim(X3_TITULO), X3_CAMPO, X3_PICTURE, X3_TAMANHO, X3_DECIMAL,X3_VALID, X3_USADO, X3_TIPO, X3_ARQUIVO, X3_CONTEXT })
				Endif
				If X3_CONTEXT != 'V'
					If nI == 1
						aAdd(aCamposOK1,aCamposSTL[nI])
					Else
						aAdd(aCamposOK2,aCamposSTL[nI])
					EndIf
				EndIf
			EndIf
		EndIf
	Next
Next

//----------------------------------------------------
If !(Alltrim(GetTheme()) == "FLAT") .And. !SetMdiChild()
	aSize[7] := aSize[7]-50
	aSize[6] := aSize[6]-20
	aSize[5] := aSize[5]-14
EndIf

Define MsDialog oDlg Title cCadastro From 10,0 To aSize[6],aSize[5] Of oMAINWND Pixel
	
	oDlg:lMaximized := .T.
	oDlg:lEscClose  := .F.
	
/*   oSplitVertical oPnlBtn21
ÚÄÄÄÄÄÄÄÄÄÄÄÄ³Ä³ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³±           ³±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±³Ä> oPnlLgnd21
³±           ³±                                                    ³
³±    o      ³±                                              o     ³
³±    P      ³±                                              P     ³
³±    a      :±     oPnlDownL1                               a     ³
³±    n      ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ..Ä..ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄnÄÄÄÄÄ³Ä oSplitHor2
³±    e      :±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±e±±±±±³Ä> oPnlLgnd22
³±    l      ³±                                              l     ³
³±    1      ³±                                              2     ³
³±           ³±                                                    ³
³±           ³±     oPnlUpR1/oPnlUpR2 - oPnlUpR3             ³
À³ÄÄÄÄÄÄÄÄÄÄÄÁ³ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 ³oPnlBtn     ³oPnlBtn22/oPnlBtn23 */
	
	oPanelDlg := TPanel():New(01,01,,oDlg,,,,,,nLargura,nAltura,.T.,.T.)
	oPanelDlg:Align := CONTROL_ALIGN_ALLCLIENT
	
	oPanelCam := TPanel():New(01,01,,oPanelDlg,,,,,,nLargura,15,.T.,.T.)
	oPanelCam:Align := CONTROL_ALIGN_TOP
	oPanelCam:CoorsUpdate()
			oGetCam := TGet():New(02,02,{||cCaminho},oPanelCam,oPanelCam:nWidth/2-3,09,/*cPicture*/,,CLR_BLACK,RGB(211,211,211),;
			/*oFont*/,,,.T.,,,/*bWhen*/,,,/*bChange*/,.T./*lReadOnly*/,.F.,,cCaminho,,,,.F.,.T.)

	oSplitVertical := tSplitter():New( 0,0,oPanelDlg,1,1,0 )
	oSplitVertical:Align := CONTROL_ALIGN_ALLCLIENT

	oPnlLegEsq := TPanel():New(01,01,,oPanelDlg,,,,,,nLargura*0.01,nAltura,.T.,.T.)
	oPnlLegEsq:Align := CONTROL_ALIGN_LEFT
	oPanelEsq := TPanel():New(01,01,,oSplitVertical,,,,,,nLargura*0.43,nAltura,.T.,.T.)
	oPanelEsq:Align := CONTROL_ALIGN_LEFT
	oScrollUp := TScrollBox():new(oPanelEsq,0,0,50,50,.T.,.T.,.T.)
	oScrollUp:Align := CONTROL_ALIGN_ALLCLIENT

	oPanelDir := TPanel():New(01,01,,oSplitVertical,,,,,,nLargura*0.56,nAltura,.T.,.T.)
	oPanelDir:Align := CONTROL_ALIGN_RIGHT
	
	oPnlDownL1 := TPanel():New(0,0,,oPanelEsq,,,,,,10,nAltura,.T.,.T.)
	oPnlDownL1:Align := CONTROL_ALIGN_ALLCLIENT

	//Inferior lado esquerdo - Tree
	oTree := DbTree():New(001, 001, 002, 002 , oPnlDownL1,,, .t.)
	oTree:Align    := CONTROL_ALIGN_ALLCLIENT
	oTree:nClrPane := RGB(221,221,221)
	oTree:blDblClick := { || MNT935DCLI()}
	oTree:bChange:= {|| MNT935VChg()}

	oSplitHor2 := tSplitter():New( 0,0,oPanelDir,50,50,1 )
	oSplitHor2:Align := CONTROL_ALIGN_ALLCLIENT

	//Getdados e Enchoice superiores do lado direito
	oPnlPaiDir := TPanel():New(01,01,,oSplitHor2,,,,,,10,nAltura*0.30,.F.,.T.)
	oPnlPaiDir:Align := CONTROL_ALIGN_TOP
	oPnlUpR1 := TPanel():New(01,01,,oPnlPaiDir,,,,,,10,nAltura,.F.,.T.)
	oPnlUpR1:Align := CONTROL_ALIGN_ALLCLIENT
	oPnlUpR2 := TPanel():New(01,01,,oPnlPaiDir,,,,,,10,nAltura,.F.,.T.)
	oPnlUpR2:Align := CONTROL_ALIGN_ALLCLIENT
	oPnlUpR2:lVisible := .f.
	oPnlUpR3  := TPanel():New(01,01,,oPnlPaiDir,,,,,,10,nAltura,.F.,.T.)
	oPnlUpR3:Align := CONTROL_ALIGN_ALLCLIENT
	oPnlUpR3:lVisible := .f.

	//Menu lateral esquerdo
	oPnlButton := TPanel():New(0,0,,oPnlLegEsq,,,,,RGB(67,70,87),13,0,.F.,.F.)
	oPnlButton:Align := CONTROL_ALIGN_ALLCLIENT
		oBtnVisual  := TBtnBmp():NewBar("ng_ico_visual","ng_ico_visual",,,,{|| MNT935VRun()},,oPnlButton)
		oBtnVisual:cToolTip := STR0014 //"Visualizar cadastro"
		oBtnVisual:Align  := CONTROL_ALIGN_TOP
		oBtnVisual:lVisible := .f.
		oBtnGrafic  := TBtnBmp():NewBar("ng_ico_grafpizza","ng_ico_grafpizza",,,,oTree:blDblClick,,oPnlButton)
		oBtnGrafic:cToolTip := STR0015 //"Visualizar detalhes"
		oBtnGrafic:Align  := CONTROL_ALIGN_TOP
		oBtnGrafic:lVisible := .f.
		oBtnRelato  := TBtnBmp():NewBar("ng_ico_imp","ng_ico_imp",,,,{||RelatoC935(1)},,oPnlButton)
		oBtnRelato:cToolTip := STR0016 //"Relatório"
		oBtnRelato:Align    := CONTROL_ALIGN_TOP
		oBtnRelato:lVisible := .f.
		oBtnFtr  := TBtnBmp():NewBar("ng_ico_filtro1","ng_ico_filtro1",,,,{|| TelaParame()},,oPnlButton)
		oBtnFtr:cToolTip := STR0017 //"Filtro"
		oBtnFtr:Align  := CONTROL_ALIGN_TOP
		oBtnLeg  := TBtnBmp():NewBar("ng_ico_lgndos","ng_ico_lgndos",,,,{|| ShowLegend()},,oPnlButton)
		oBtnLeg:cToolTip := STR0018 //"Legenda"
		oBtnLeg:Align  := CONTROL_ALIGN_TOP
		oBtnTRX  := TBtnBmp():NewBar("pmsinfo","pmsinfo",,,,{|| },,oPnlButton)
		oBtnTRX:cToolTip := STR0127  //"Multas não contabilizadas"
		oBtnTRX:Align  := CONTROL_ALIGN_TOP
		oBtnTRX:lVisible := .f.
	
	//Panels inferiores do lado direito
	oPnlDownR1 := TPanel():New(01,01,,oSplitHor2,,,,,,10,nAltura*0.70,.F.,.T.)
	oPnlDownR1:Align := CONTROL_ALIGN_BOTTOM
		oPnlUpLeg := TPanel():New(01,01,,oPnlDownR1,,,,,RGB(67,70,87),13,13,.F.,.T.)
		oPnlUpLeg:Align := CONTROL_ALIGN_TOP
		
	If !TelaParame()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Devolve variaveis armazenadas (NGRIGHTCLICK)                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		NGRETURNPRM(aNGBEGINPRM)
		NGDELETRB(cTRBMAIN,cARQTA100)
		Return Nil
	Endif

	CriaBrowse(@oPnlUpR1,@oBrowseRO1)

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(@oDlg,{||nOpc :=2,If(.t.,oDlg:End(),nOpc :=1)},{||nOpc := 1,oDlg:End()},,)

NGDELETRB(cTRBMAIN,cARQTA100)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve variaveis armazenadas (NGRIGHTCLICK)                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
NGRETURNPRM(aNGBEGINPRM)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CriaBrowse ³Autor ³Vitor Emanuel Batista  ³ Data ³02/09/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria TCBrowse dependendo dos parametros informados no cabec.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nBrowse - 1 Centro / 2 Rodape                               ³±±
±±³          ³oPanel  - Painel onde o Browse estara                       ³±±
±±³          ³oBrowse - Objeto Browse em referencia                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTC935                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CriaBrowse(oPanel,_oBrowse)
	Local nX := 1
	
	CursorWait()
	
	aHeader := {}
	aHeader := RetInfoBrw()
	
	// Cria Browse
	If ValType(_oBrowse) != "O"
		_oBrowse := TCBrowse():New( 0 , 0, 260 , 156 ,,,,oPanel,,,,,{||},,,,,,,.F.,,.F.,,.F.,,, )
		_oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
		_oBrowse:bLDblClick   := {|| DuploClick() }
	Else
		oBrowseRO1:aARRAY    := {}
		oBrowseRO1:aCOLUMNS  := {}
		oBrowseRO1:aCOLSIZES := {}
	Endif
	
	For nX := 1 to Len(aHeader)
		_oBrowse:AddColumn(TCColumn():New(aHeader[nX][1],&("{|| If(Len(_oBrowse:aArray) >= _oBrowse:nAt,_oBrowse:aArray[_oBrowse:nAt,"+cValToChar(nX)+"],'') }"),;
													 aHeader[nX][4],,,aHeader[nX][3],aHeader[nX][2],.F.,.F.,,,,.F.))
	Next nX
	
	_oBrowse:SetArray(aColsRod) // Seta vetor para a browse
	_oBrowse:Refresh()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura o Estado do Cursor                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	CursorArrow()	
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RetInfoBrw ³Autor ³ Marcos Wagner Junior  ³ Data ³02/09/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna array contendo aHeader para o TCBrowse              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTC935                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RetInfoBrw()
	Local aInfoBrw := {}
	Local cNIVSUP  := SubStr(oTree:GetCargo(),1,3)
	
	dbSelectArea(cTRBMAIN)
	dbSetOrder(4)
	If dbSeek(cNIVSUP)
		If (cTRBMAIN)->DIVISAO == 'DOC'
			If lPrxUltNiv
				aAdd(aInfoBrw,{STR0022,40,"LEFT","","COD","D",10}) //"Data"
				aAdd(aInfoBrw,{STR0023,40,"LEFT","","DES","C",05}) //"Hora"
				aAdd(aInfoBrw,{STR0024,50,"RIGHT","@E 999,999,999,999.99","VL1","N",18}) //"Valor Previsto"
				aAdd(aInfoBrw,{STR0131,50,"RIGHT","@E 999,999,999,999.99","VL2","N",18}) //"VL2" //"Valor Pago"
				aAdd(aInfoBrw,{"%",20,"LEFT","@E 999.99",,"N",07})
			Else
				aAdd(aInfoBrw,{STR0019,45,"LEFT","","COD","C",06}) //"Código"
				aAdd(aInfoBrw,{STR0020,100,"LEFT","","DES","C",40}) //"Descrição"
				aAdd(aInfoBrw,{STR0024,50,"RIGHT","@E 999,999,999,999.99","VL1","N",18}) //"Valor Previsto"
				aAdd(aInfoBrw,{STR0131,50,"RIGHT","@E 999,999,999,999.99","VL2","N",18}) //"VL2" //"Valor Pago"
				aAdd(aInfoBrw,{"%",20,"LEFT","@E 999.99",,"N",07})
			Endif
			
		ElseIf (cTRBMAIN)->TABELA $ ('TRH/TRX/TQN/MEA')
			aAdd(aInfoBrw,{STR0022,40,"LEFT","","COD","D",10}) //"Data"
			If (cTRBMAIN)->TABELA != 'MEA' //Para abastecimento nao trara hora
				aAdd(aInfoBrw,{STR0023,40,"LEFT","","DES","C",05}) //"Hora"
			Endif
			If (cTRBMAIN)->TABELA == 'TRX' //Para abastecimento nao trara hora
				aAdd(aInfoBrw,{STR0024,50,"RIGHT","@E 999,999,999,999.99","VL1","N",18}) //"Valor Previsto"
				aAdd(aInfoBrw,{STR0131,50,"RIGHT","@E 999,999,999,999.99","VL2","N",18}) //"VL2" //"Valor Pago"
			Else
				aAdd(aInfoBrw,{STR0021,50,"RIGHT","@E 999,999,999,999.99","VL2","N",18}) //"VL2" //"Valor"
			Endif
			aAdd(aInfoBrw,{"%",20,"LEFT","@E 999.99",,"N",07})
			
		Else
			aAdd(aInfoBrw,{STR0019,45,"LEFT","","COD","C",16}) //"Código"
			If !lPrxUltNiv .AND. (cTRBMAIN)->TABELA != 'STJ' //(cTRBMAIN)->TABELA <> 'ST9' .AND. SubStr(oTree:GetCargo(),4,3) <> 'STJ')) .OR. lGFrota
				aAdd(aInfoBrw,{STR0020,100,"LEFT","","DES","C",40}) //"Descrição"
			Endif
			If ((cTRBMAIN)->DIVISAO == 'OFI' .OR. (cTRBMAIN)->DIVISAO == 'PNE') .OR. Empty((cTRBMAIN)->DIVISAO) .OR. !lGFrota
				aAdd(aInfoBrw,{STR0024,50,"RIGHT","@E 999,999,999,999.99","VL1","N",18}) //"Valor Previsto"
				aAdd(aInfoBrw,{"%",20,"LEFT","@E 999.99","","N",07})
				aAdd(aInfoBrw,{STR0025,50,"RIGHT","@E 999,999,999,999.99","VL2","N",18}) //"Valor Realizado"
				aAdd(aInfoBrw,{"%",20,"LEFT","@E 999.99","","N",07})
				If !lPrxUltNiv .AND. !((cTRBMAIN)->TABELA $ 'STJ/ST5')
					aAdd(aInfoBrw,{STR0026,45,"RIGHT","@E 9,999,999","","N",07}) //"Qtde OS"
				Endif
			Else
				If (cTRBMAIN)->DIVISAO == "MUL
					aAdd(aInfoBrw,{STR0024,50,"RIGHT","@E 999,999,999,999.99","VL1","N",18}) //"Valor Previsto"
					aAdd(aInfoBrw,{STR0131,50,"RIGHT","@E 999,999,999,999.99","VL2","N",18}) //"VL2" //"Valor Pago"
					aAdd(aInfoBrw,{"%",20,"LEFT","@E 999.99",,"N",07})
				ElseIf !(cNIVSUP $ ('SIN/ABA/DOC'))
					aAdd(aInfoBrw,{STR0021,50,"RIGHT","@E 999,999,999,999.99","VL2","N",18}) //"VL2" //"Valor"
					aAdd(aInfoBrw,{"%",20,"LEFT","@E 999.99",,"N",07})
				Endif
			Endif
		Endif
	Else
		aAdd(aInfoBrw,{STR0019,45,"LEFT","","COD","C",16}) //"Código"
		aAdd(aInfoBrw,{STR0024,50,"RIGHT","@E 999,999,999,999.99","VL1","N",18}) //"Valor Previsto"
		aAdd(aInfoBrw,{"%",20,"LEFT","@E 999.99","","N",07})
		aAdd(aInfoBrw,{STR0025,50,"RIGHT","@E 999,999,999,999.99","VL2","N",18}) //"Valor Realizado"
		aAdd(aInfoBrw,{"%",20,"LEFT","@E 999.99","","N",07})
	Endif
	
	cDescNivFil := MNC935NIV((cTRBMAIN)->TABELA)

Return aInfoBrw

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Grafico935³ Autor ³ Marcos Wagner Junior  ³ Data ³15/03/10  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Graficos                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMNT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Grafico935()
Private cTRBP935, lOpcNaoDis := .f.

If Empty((cTRBMAIN)->DIVISAO) .OR. (cTRBMAIN)->DIVISAO == 'OFI' .OR. ;
		(cTRBMAIN)->DIVISAO == 'PNE' .Or. (cTRBMAIN)->DIVISAO == 'MUL' .Or. (cTRBMAIN)->DIVISAO == 'DOC' 
	aGrafico935 := {STR0027,STR0028} //"Previsto"###"Realizado"
Else
	aGrafico935 := {cDescNivPai,cDescNivFil}
Endif

CRIATRB935()

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CRIATRB935³ Autor ³ Marcos Wagner Junior  ³ Data ³15/03/10  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Graficos                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAMNT                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CRIATRB935()
Local nI := 0, nPos := 0
Local cNIVSUP  := SubStr(oTree:GetCargo(),4,3)
Local nCOD, nDES, nVL1, nVL2

nCOD := aSCAN(aHeader,{|x| x[5] = 'COD' })
nDES := aSCAN(aHeader,{|x| x[5] = 'DES' })
nVL1 := aSCAN(aHeader,{|x| x[5] = 'VL1' })
nVL2 := aSCAN(aHeader,{|x| x[5] = 'VL2' })

If cNIVSUP == 'SIN' .OR. cNIVSUP == 'MUL' .OR. cNIVSUP == 'DOC'
	oPnlDownR1:Hide()
	Return .t.
Else
	oPnlDownR1:Show()
Endif

aDBF935 := {{"CODIGO" ,"C",20, 0 },;
				{"DESCRI" ,"C",20, 0 },;
            {"VALOR1" ,"N",12, 2 },;
            {"VALOR2" ,"N",12, 2 }}

vIND935  := {"CODIGO"}
cTRBP935 := GetNextAlias()
cARQT935 := NGCRIATRB(aDBF935,vIND935,cTRBP935)

For nI := 1 to Len(aColsRod)
	RecLock(cTRBP935,.t.)
	(cTRBP935)->CODIGO  := aColsRod[nI][nCOD]
	If nDES == 0
		(cTRBP935)->DESCRI  := aColsRod[nI][nCOD]
	Else
		(cTRBP935)->DESCRI  := aColsRod[nI][nDES]
	Endif
  	(cTRBP935)->VALOR1  := If(nVL1>0,aColsRod[nI][nVL1],0) 
  	(cTRBP935)->VALOR2  := If(nVL2>0,aColsRod[nI][nVL2],0)
	(cTRBP935)->(MsUnLock())
Next

dbSelectArea(cTRBP935)
dbGoTop()

NGGRAFICO(" ",;
			" ",;
			" ",;
			" ",;
			" ",; //cLegendaGr
			aGrafico935,;
			"A",;
			cTRBP935,;
			,;
			,;
			.t.,;
			oPnlDownR1,;
			oPnlUpLeg)

//Deleta o arquivo temporario fisicamente 
NGDELETRB(cTRBP935,cARQT935)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MNT935VChg³ Autor ³ Rafael Diogo Richter  ³ Data ³22/04/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se o item selecionado ja foi carregado             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³lProcess - Indica se a funcao exibira Processamentos        ³±±
±±³          ³lLegenda - Indica se a funcao carregara as legendas         ³±±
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
Function MNT935VChg(lProcess,lLegenda)
	
	Local _cCargo := SubStr(oTree:GetCargo(),4,3)
	Local cCod := SubStr(oTree:GetCargo(),1,3)
	
	If SubStr(oTree:GetCargo(),4,3) $ ('SM0/LOC/DIV/TIN/MEA') //Inibe o botao Visualizar para Filial, Divisao
		oBtnVisual:lVisible := .f.
		oBtnGrafic:lVisible := .f.
	Else
		oBtnVisual:lVisible := .t.
		oBtnGrafic:lVisible := .t.
		If SubStr(oTree:GetCargo(),4,3) $ ('TQN/TRX/TS1/TRH')
			oBtnGrafic:lVisible := .f.
		EndIf
	EndIf
	
	/*Quando nao encontrar o registro
	para SEM ESPECIFICACAO DE TAREFA
	desabilita botao visualizar*/
	If !fLoadArea(@_cCargo,cCod,.T.)
		oBtnVisual:Disable()
		oBtnGrafic:Disable()
	Else
		oBtnVisual:Enable()
		oBtnGrafic:Enable()
	EndIf
	
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MNT935DCLI ³ Autor ³ Rafael Diogo Richter ³ Data ³17/10/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Carrega os registros do item selecionado.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA902                                                     ³±±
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
Static Function MNT935DCLI()

Local _cCargo := SubStr(oTree:GetCargo(),4,3)
Local cCod := SubStr(oTree:GetCargo(),1,3)

/*Quando nao encontrar o registro
para SEM ESPECIFICACAO DE TAREFA
desabilita botao visualizar*/
If !fLoadArea(@_cCargo,cCod,.T.)
	oBtnVisual:Disable()
	oBtnGrafic:Disable()
Else
	oBtnVisual:Enable()
	oBtnGrafic:Enable()
EndIf

oBtnRelato:lVisible := .T.

fHideRefre(@oPnlUpR1)
If SubStr(oTree:GetCargo(),4,3) $ ('TQN/TRX/TS1/TRH')
	MNT935VRun()
Else
	If ValType('oEnc') == 'O'
		oEnc:Hide()
		oEnc:EnchRefreshAll()
	Endif
	MsgRun(STR0029,STR0030,{||MNTDCVIS()}) //"Carregando tela do item selecionado, aguarde..."###"Carregando"
EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³  MNTDCVIS  ³ Autor ³ Rafael Diogo Richter ³ Data ³17/10/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Mostra os registros do item selecionado.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA902                                                     ³±±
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
Static Function MNTDCVIS()
Local cNIVSUP := SubStr(oTree:GetCargo(),1,3)
Local _nPercPre, _nPercRea, cOldTIPORE := '', nI, nIns, _aIns := {}
Local lTrocaHeader := .f., lFound := .F., lChange := .F.
Local _cTAREFA := ''
Local nTotPre := 0
Local nTotRea := 0
Store .F. to lTemOfi, lPrxUltNiv

nTotalPai := 0
aColsRod := {}

aArea := (cTRBMAIN)->(GetArea())
dbSelectArea(cTRBMAIN)
dbSetOrder(2)
dbSeek(cNIVSUP)        

If cOldTabela <> (cTRBMAIN)->TABELA+(cTRBMAIN)->DIVISAO .Or.; //sempre que trocar de nivel
	IsInCallStack("GerarConsulta") //sempre que for gerada a partir do browse
	lTrocaHeader := .t.
	cOldTabela := (cTRBMAIN)->TABELA+(cTRBMAIN)->DIVISAO
Endif

cDescNivPai := MNC935NIV((cTRBMAIN)->TABELA)

If Empty((cTRBMAIN)->DIVISAO)
	dbSetOrder(4)
	dbSeek(cNIVSUP)
	While !Eof() .AND. (cTRBMAIN)->NIVSUP == cNIVSUP
		nTotalPai += (cTRBMAIN)->VALREA //Pega o valor do nivel pai
		nTotPre += (cTRBMAIN)->VALPRE
		nTotRea += (cTRBMAIN)->VALREA
		dbSkip()
	End
	cDescNivPai := STR0031 //"Total custos"
	RestArea(aArea)
ElseIf (cTRBMAIN)->DIVISAO != 'OFI' .AND. lGFrota
	nTotalPai   := (cTRBMAIN)->VALREA //Pega o valor do nivel pai
Else
	nTotPre := (cTRBMAIN)->VALPRE
	nTotRea := (cTRBMAIN)->VALREA
Endif

//-----------------------------------------------
aArea := (cTRBMAIN)->(GetArea())

//carrega caminho atual percorrido na arvore
fUpdateWay((cTRBMAIN)->(RecNo()), cNivSup )


If /*lGFrota .AND.*/ SubStr(oTree:GetCargo(),4,3) == "STJ"
	If aSCAN(aBoxDir,{|x| x[2] = '09' }) <> 0
		While !Eof() .AND. Empty(_cTAREFA)
			dbSelectArea(cTRBMAIN)
			dbSetOrder(1)
			If dbSeek((cTRBMAIN)->NIVSUP) .AND. (cTRBMAIN)->TABELA == "ST5"
				_cTAREFA := AllTrim((cTRBMAIN)->CODIGO)
			Endif
		End
	Endif

	For nIns := 1 To 2
		cAliasINS := GetNextAlias()
		cQuery := " SELECT TL_TIPOREG, TL_SEQRELA, TL_CUSTO "
		cQuery += " FROM " + RetSqlName("STL")
		cQuery += " WHERE D_E_L_E_T_ <> '*' "
		cQuery += " AND TL_ORDEM = '" + AllTrim(oTree:GetPrompt()) + "'"
		If !Empty(_cTAREFA)
			cQuery += " AND TL_TAREFA = '" + _cTAREFA + "'"		
		Endif
		cQuery += " ORDER BY TL_TIPOREG "
		If nIns == 2
			cQuery := StrTran(cQuery,'TL','TT')
			_aIns := {'(cAliasINS)->TT_SEQRELA','(cAliasINS)->TT_CUSTO','(cAliasINS)->TT_TIPOREG'}
		Else
			_aIns := {'(cAliasINS)->TL_SEQRELA','(cAliasINS)->TL_CUSTO','(cAliasINS)->TL_TIPOREG'}
		Endif
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasINS, .F., .T.)
		While !Eof()
	
			nVALPRE := 0
			nVALREA := 0
			If AllTrim(&(_aIns[1])) == '0'
				nVALPRE := &(_aIns[2])
			Else
				nVALREA := &(_aIns[2])
			Endif

			nPos := aSCAN(aColsRod,{|x| x[1] = NGRETSX3BOX("TL_TIPOREG",&(_aIns[3])) })
	      If nPos == 0
		      aAdd(aColsRod,{NGRETSX3BOX("TL_TIPOREG",&(_aIns[3])),nVALPRE,0,nVALREA,0})
				cOldTIPORE	 := &(_aIns[3])
			Else
				aColsRod[nPos][2] += nVALPRE
				aColsRod[nPos][4] += nVALREA
	      Endif
	      dbSelectArea(cAliasINS)
	      dbSkip()
		End
	Next

	For nI := 1 to Len(aColsRod)
		_nTotal := aColsRod[nI][2] + aColsRod[nI][4]
		_nPercPre := (aColsRod[nI][2]/_nTotal*100)
		_nPercRea := (aColsRod[nI][4]/_nTotal*100)
		aColsRod[nI][3] := _nPercPre
		aColsRod[nI][5] := _nPercRea
	Next
	(cAliasINS)->(dbCloseArea())
Else
	DbSelectArea(cTRBMAIN)
	dbSetOrder(4)
	If dbSeek(cNIVSUP)
		While !Eof() .AND. (cTRBMAIN)->NIVSUP == cNIVSUP
			If (cTRBMAIN)->DIVISAO $ ('SIN/MUL/ABA/DOC') .AND. !Empty((cTRBMAIN)->DIVISAO) .AND. !lTemOfi
				If (cTRBMAIN)->TABELA == 'TQN'
					lPrxUltNiv := .t.
					nPercTotal := ((cTRBMAIN)->VALREA/nTotalPai*100)
					aAdd(aColsRod,{DTOC((cTRBMAIN)->DATATAB),(cTRBMAIN)->HORATAB,(cTRBMAIN)->VALREA,nPercTotal})
				ElseIf (cTRBMAIN)->TABELA == 'MEA'
					nPercTotal := ((cTRBMAIN)->VALREA/nTotalPai*100)
					aAdd(aColsRod,{(cTRBMAIN)->MESANO,(cTRBMAIN)->VALREA,nPercTotal})
				ElseIf (cTRBMAIN)->TABELA == 'TRH'
					lPrxUltNiv := .t.
					nPercTotal := ((cTRBMAIN)->VALREA/nTotalPai*100)
					aAdd(aColsRod,{DTOC((cTRBMAIN)->DATATAB),(cTRBMAIN)->HORATAB,(cTRBMAIN)->VALREA,nPercTotal})
				ElseIf (cTRBMAIN)->TABELA $ 'TRX/TS1'
					lPrxUltNiv := .t.
					
					nPercTotal := ((cTRBMAIN)->VALREA/nTotalPai*100)
					aAdd(aColsRod,{DTOC((cTRBMAIN)->DATATAB),(cTRBMAIN)->HORATAB,(cTRBMAIN)->VALPRE,(cTRBMAIN)->VALREA,nPercTotal})
				ElseIf (cTRBMAIN)->DIVISAO $ 'MUL/DOC' .And. ((cTRBMAIN)->TABELA == 'FIL' .Or. (cTRBMAIN)->TABELA == 'SI3' )
					_nPercPre := ((cTRBMAIN)->VALREA/nTotalPai*100)
					aAdd(aColsRod,{(cTRBMAIN)->CODIGO,(cTRBMAIN)->DESCRI,(cTRBMAIN)->VALPRE,(cTRBMAIN)->VALREA,_nPercPre})
				Else
					_nPercPre := ((cTRBMAIN)->VALREA/nTotalPai*100)
					aAdd(aColsRod,{(cTRBMAIN)->CODIGO,(cTRBMAIN)->DESCRI,(cTRBMAIN)->VALREA,_nPercPre,/*nTotalPai*/})
				Endif
			Else
//				nTotalPai := (cTRBMAIN)->VALPRE + (cTRBMAIN)->VALREA
//				_nPercPre := ((cTRBMAIN)->VALPRE/nTotalPai*100)
//				_nPercRea := ((cTRBMAIN)->VALREA/nTotalPai*100)
				_nPercPre := ((cTRBMAIN)->VALPRE/nTotPre*100)
				_nPercRea := ((cTRBMAIN)->VALREA/nTotRea*100)

				If (cTRBMAIN)->DIVISAO $ ('OFI/PNE')
					lTemOfi := .t.
					If (cTRBMAIN)->TABELA == 'STJ'
						lPrxUltNiv := .t.
						aAdd(aColsRod,{(cTRBMAIN)->CODIGO,(cTRBMAIN)->VALPRE,_nPercPre,(cTRBMAIN)->VALREA,_nPercRea})						
					ElseIf (cTRBMAIN)->TABELA == 'ST5'
						aAdd(aColsRod,{(cTRBMAIN)->CODIGO,(cTRBMAIN)->DESCRI,(cTRBMAIN)->VALPRE,_nPercPre,(cTRBMAIN)->VALREA,_nPercRea})					
					Else
						aAdd(aColsRod,{(cTRBMAIN)->CODIGO,(cTRBMAIN)->DESCRI,(cTRBMAIN)->VALPRE,_nPercPre,(cTRBMAIN)->VALREA,_nPercRea,(cTRBMAIN)->QTDEOS})
					Endif
				Else
					aAdd(aColsRod,{(cTRBMAIN)->CODIGO,(cTRBMAIN)->DESCRI,(cTRBMAIN)->VALPRE,_nPercPre,(cTRBMAIN)->VALREA,_nPercRea,0})
				Endif

			Endif
			dbSkip()
		End
	Endif
Endif

If lTrocaHeader
	If Type('oBrowseRO1') == 'O'
		oBrowseRO1:Free()
	Endif
	CriaBrowse(@oPnlUpR1,@oBrowseRO1)
Endif

oBrowseRO1:SetArray(aColsRod)
oBrowseRO1:GoTop()
oBrowseRO1:Refresh()

Grafico935()

RestArea(aArea)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Metodo    ³  MNT935Ofi  ³Autor³ Marcos Wagner Junior ³ Data ³26/04/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Query que busca os dados de Oficina.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTC935                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MNT935Ofi(_n2,lPneu,lCarrDados)
Local nQtdChk := 0, cFiltroSTL := '', cTipoReg := '', nI
Local nAdd := 0
Private lAdicionou := .f.
Private aSTLouSTT := {}

Private cAliasQry := GetNextAlias()
Private AVETINR := {} //Variavel utilizada no NGCRIATRB
Private aDBF := {}
Private aIND := {}

aAdd(aDBF,{ "VALPRE"		, "N" ,10							, 2 })
aAdd(aDBF,{ "VALREA"		, "N" ,10							, 2 })

If _n2 == 2
	aAdd(aIND,"TT_FILIAL+TS_ORDEM+TS_PLANO+TT_TAREFA+TT_TIPOREG+TT_CODIGO+TT_SEQRELA")
	aAdd(aDBF,{ "TS_FILIAL"	, "C" ,Len(STS->TS_FILIAL)		, 0 })
	aAdd(aDBF,{ "TS_ORDEM"	, "C" ,Len(STS->TS_ORDEM)		, 0 })
	aAdd(aDBF,{ "TS_PLANO"	, "C" ,Len(STS->TS_PLANO)		, 0 })
	aAdd(aDBF,{ "TS_CODBEM"	, "C" ,Len(STS->TS_CODBEM)		, 0 })
	aAdd(aDBF,{ "TS_SERVICO", "C" ,Len(STS->TS_SERVICO)	, 0 })
	aAdd(aDBF,{ "TS_SEQRELA", "C" ,Len(STS->TS_SEQRELA)	, 0 })
	aAdd(aDBF,{ "TS_CCUSTO"	, "C" ,Len(STS->TS_CCUSTO)		, 0 })
	aAdd(aDBF,{ "TS_CODAREA", "C" ,Len(STS->TS_CODAREA)	, 0 })
	aAdd(aDBF,{ "TS_TIPO"	, "C" ,Len(STS->TS_TIPO)		, 0 })
	aAdd(aDBF,{ "TT_FILIAL"	, "C" ,Len(STT->TT_FILIAL)		, 0 })
	aAdd(aDBF,{ "TT_CODIGO"	, "C" ,Len(STT->TT_CODIGO)		, 0 })
	aAdd(aDBF,{ "TT_DTINICI", "D" ,8 							, 0 })
	aAdd(aDBF,{ "TT_HOINICI", "C" ,Len(STT->TT_HOINICI)	, 0 })
	aAdd(aDBF,{ "TT_TAREFA"	, "C" ,Len(STT->TT_TAREFA)		, 0 })
	aAdd(aDBF,{ "TT_SEQRELA", "C" ,Len(STT->TT_SEQRELA)	, 0 })
	aAdd(aDBF,{ "TT_TIPOREG", "C" ,Len(STT->TT_TIPOREG)	, 0 })
	aAdd(aDBF,{ "TT_CUSTO"	, "N" ,10							, 2 })
Else
	aAdd(aIND,"TL_FILIAL+TJ_ORDEM+TJ_PLANO+TL_TAREFA+TL_TIPOREG+TL_CODIGO+TL_SEQRELA")
	aAdd(aDBF,{ "TJ_FILIAL"	, "C" ,Len(STJ->TJ_FILIAL)		, 0 })
	aAdd(aDBF,{ "TJ_ORDEM"	, "C" ,Len(STJ->TJ_ORDEM)		, 0 })
	aAdd(aDBF,{ "TJ_PLANO"	, "C" ,Len(STJ->TJ_PLANO)		, 0 })
	aAdd(aDBF,{ "TJ_CODBEM"	, "C" ,Len(STJ->TJ_CODBEM)		, 0 })
	aAdd(aDBF,{ "TJ_SERVICO", "C" ,Len(STJ->TJ_SERVICO)	, 0 })
	aAdd(aDBF,{ "TJ_SEQRELA", "C" ,Len(STJ->TJ_SEQRELA)	, 0 })
	aAdd(aDBF,{ "TJ_CCUSTO"	, "C" ,Len(STJ->TJ_CCUSTO)		, 0 })
	aAdd(aDBF,{ "TJ_CODAREA", "C" ,Len(STJ->TJ_CODAREA)	, 0 })
	aAdd(aDBF,{ "TJ_TIPO"	, "C" ,Len(STJ->TJ_TIPO)		, 0 })
	aAdd(aDBF,{ "TL_FILIAL"	, "C" ,Len(STL->TL_FILIAL)		, 0 })
	aAdd(aDBF,{ "TL_CODIGO"	, "C" ,Len(STL->TL_CODIGO)		, 0 })
	aAdd(aDBF,{ "TL_DTINICI", "D" ,8 							, 0 })
	aAdd(aDBF,{ "TL_HOINICI", "C" ,Len(STL->TL_HOINICI)	, 0 })
	aAdd(aDBF,{ "TL_TAREFA"	, "C" ,Len(STL->TL_TAREFA)		, 0 })
	aAdd(aDBF,{ "TL_SEQRELA", "C" ,Len(STL->TL_SEQRELA)	, 0 })
	aAdd(aDBF,{ "TL_TIPOREG", "C" ,Len(STL->TL_TIPOREG)	, 0 })
	aAdd(aDBF,{ "TL_CUSTO"	, "N" ,10							, 2 })
EndIf

aAdd(aDBF,{ "TD_NOME"	, "C" ,Len(STD->TD_NOME)		, 0 })
aAdd(aDBF,{ "T4_NOME"	, "C" ,Len(ST4->T4_NOME)		, 0 })
aAdd(aDBF,{ "T6_NOME"	, "C" ,Len(ST6->T6_NOME)		, 0 })
aAdd(aDBF,{ "I3_DESC"	, "C" ,Len(SI3->I3_DESC)		, 0 })
aAdd(aDBF,{ "TE_NOME"	, "C" ,Len(STE->TE_NOME)		, 0 })
aAdd(aDBF,{ "TE_CARACTE", "C" ,Len(STE->TE_CARACTE)	, 0 })
aAdd(aDBF,{ "T9_CODFAMI", "C" ,Len(ST9->T9_CODFAMI)	, 0 })
aAdd(aDBF,{ "T9_CODBEM"	, "C" ,Len(ST9->T9_CODBEM)		, 0 })
aAdd(aDBF,{ "T9_NOME"	, "C" ,Len(ST9->T9_NOME)		, 0 })

cARQINS := NGCRIATRB(aDBF,aIND,cAliasQry)

ProcRegua(Len(aBoxDir))

If lEspeciali
	cFiltroSTL += " (STL.TL_TIPOREG = 'E' AND STL.TL_CODIGO BETWEEN '"+cDeEspec+"' AND '"+cAteEspec+"' ) "
	cTipoReg += "'E',"
	nQtdChk++
Endif
If lFerramenta
	cFiltroSTL += MNC935QUER(nQtdChk)
	cFiltroSTL += " (STL.TL_TIPOREG = 'F' AND STL.TL_CODIGO BETWEEN '"+cDeFerram+"' AND '"+cAteFerram+"' ) "
	cTipoReg += "'F',"
	nQtdChk++
Endif
If lMaodeObra
	cFiltroSTL += MNC935QUER(nQtdChk)
	cFiltroSTL += " (STL.TL_TIPOREG = 'M' AND STL.TL_CODIGO BETWEEN '"+cDeMdo+"' AND '"+cAteMdo+"' ) "
	cTipoReg += "'M',"
	nQtdChk++
Endif
If lProduto
	cFiltroSTL += MNC935QUER(nQtdChk)
	cFiltroSTL += " (STL.TL_TIPOREG = 'P' AND STL.TL_CODIGO BETWEEN '"+cDeProd+"' AND '"+cAteProd+"' ) "
	cTipoReg += "'P',"
	nQtdChk++
Endif
If	lTerceiro
	cFiltroSTL += MNC935QUER(nQtdChk)
	cFiltroSTL += " (STL.TL_TIPOREG = 'T' AND STL.TL_CODIGO BETWEEN '"+cDeTerc+"' AND '"+cAteTerc+"' ) "
	cTipoReg += "'T',"
	nQtdChk++
Endif
If nQtdChk > 1
	cFiltroSTL := " AND (" + cFiltroSTL + ")"
ElseIf nQtdChk == 1
	cFiltroSTL := " AND " + cFiltroSTL
Endif

//caso nao selecionar nenhum tipo de insumo, consulta fica vazia
cFiltroSTL += " AND STL.TL_TIPOREG IN ("+If(Empty(cTipoReg),"''",SubStr(cTipoReg,1,Len(cTipoReg)-1))+")"

cQueryLeft := " SELECT 0 AS VALPRE, 0 AS VALREA,"
cQueryLeft += "        STJ.TJ_FILIAL, STJ.TJ_CCUSTO, STJ.TJ_CODAREA, STJ.TJ_TIPO, STJ.TJ_SERVICO, STJ.TJ_ORDEM, STL.TL_TAREFA, "
cQueryLeft += "        STJ.TJ_SEQRELA, STL.TL_SEQRELA, STL.TL_CUSTO, STE.TE_NOME, STD.TD_NOME, ST4.T4_NOME, ST6.T6_NOME, SI3.I3_DESC, STE.TE_CARACTE, "
cQueryLeft += "        STJ.TJ_CODBEM, STL.TL_DTINICI, STL.TL_HOINICI, ST9.T9_CODFAMI, ST9.T9_CODBEM, ST9.T9_NOME, STL.TL_SEQRELA, STL.TL_SEQRELA, "
cQueryLeft += "        STL.TL_TIPOREG, STL.TL_CODIGO, STJ.TJ_PLANO, STL.TL_FILIAL "
cQueryLeft += " FROM " + RetSqlName("STL")+" STL, "+ RetSqlName("STJ")+" STJ "

//JOIN Tipos de manutencao
cQueryLeft += "	JOIN " + RetSQLName("STE") + " STE ON STJ.TJ_TIPO = STE.TE_TIPOMAN "
If NGSX2MODO("STJ") == NGSX2MODO("STE")
	cQueryLeft += " AND STJ.TJ_FILIAL = STE.TE_FILIAL "
Else
	cQueryLeft += " AND STE.TE_FILIAL = '"+xFilial("STE")+"'"
EndIf
cQueryLeft += " AND STE.D_E_L_E_T_ <> '*' "

//JOIN Area de Manutencao
cQueryLeft += "	JOIN " + RetSQLName("STD") + " STD ON STJ.TJ_CODAREA = STD.TD_CODAREA "
If NGSX2MODO("STJ") == NGSX2MODO("STD")
	cQueryLeft += " AND STJ.TJ_FILIAL = STD.TD_FILIAL "
Else
	cQueryLeft += " AND STD.TD_FILIAL = '"+xFilial("STD")+"'"
EndIf
cQueryLeft += " AND STD.D_E_L_E_T_ <> '*' "

//JOIN Servico
cQueryLeft += "	JOIN " + RetSQLName("ST4") + " ST4 ON STJ.TJ_SERVICO = ST4.T4_SERVICO "
If NGSX2MODO("STJ") == NGSX2MODO("ST4")
	cQueryLeft += " AND STJ.TJ_FILIAL = ST4.T4_FILIAL "
Else
	cQueryLeft += " AND ST4.T4_FILIAL = '"+xFilial("ST4")+"'"
EndIf
cQueryLeft += " AND ST4.D_E_L_E_T_ <> '*' "

//JOIN Bem
cQueryLeft += "	JOIN " + RetSQLName("ST9") + " ST9 ON STJ.TJ_CODBEM = ST9.T9_CODBEM "
If NGSX2MODO("STJ") == NGSX2MODO("ST9")
	cQueryLeft += " AND STJ.TJ_FILIAL = ST9.T9_FILIAL "
Else
	cQueryLeft += " AND ST9.T9_FILIAL = '"+xFilial("ST9")+"'"
EndIf
cQueryLeft += " AND ST9.D_E_L_E_T_ <> '*' "

//JOIN Familia
cQueryLeft += "	JOIN " + RetSQLName("ST6") + " ST6 ON ST9.T9_CODFAMI = ST6.T6_CODFAMI "
If NGSX2MODO("ST9") == NGSX2MODO("ST6")
	cQueryLeft += " AND ST9.T9_FILIAL = ST6.T6_FILIAL "
Else
	cQueryLeft += " AND ST6.T6_FILIAL = '"+xFilial("ST6")+"'"
EndIf
cQueryLeft += " AND ST6.D_E_L_E_T_ <> '*' "

//JOIN Centro de Custo
cQueryLeft += "	JOIN " + RetSQLName("SI3") + " SI3 ON STJ.TJ_CCUSTO = SI3.I3_CUSTO "

If NGSX2MODO("STJ") == NGSX2MODO("SI3")
	cQueryLeft += " AND STJ.TJ_FILIAL = SI3.I3_FILIAL "
Else
	cQueryLeft += " AND SI3.I3_FILIAL = '"+xFilial("SI3")+"'"
EndIf
cQueryLeft += " AND SI3.D_E_L_E_T_ <> '*' "


cQueryLeft += " WHERE STJ.TJ_SITUACA = 'L' "
cQueryLeft += " AND   STJ.TJ_TERMINO = 'S' "
cQueryLeft += " AND STL.TL_CUSTO > 0"
If lPneu
	cQueryLeft += " AND ST9.T9_CATBEM = '3' "
	If !Empty(dDtI6) .AND. !Empty(dDtF6)
		cQueryLeft += " AND STL.TL_DTINICI >= '"+DTOS(dDtI6)+"'"
		cQueryLeft += " AND STL.TL_DTINICI <= '"+DTOS(dDtF6)+"'"
	Endif
Else
	cQueryLeft += " AND ST9.T9_CATBEM <> '3' "
	If !Empty(dDtI1) .AND. !Empty(dDtF1)
		cQueryLeft += " AND STL.TL_DTINICI >= '"+DTOS(dDtI1)+"'"
		cQueryLeft += " AND STL.TL_DTINICI <= '"+DTOS(dDtF1)+"'"
	Endif
Endif
If NGSX2MODO("STJ") == NGSX2MODO("STL")
	cQueryLeft += " AND   STJ.TJ_FILIAL  = STL.TL_FILIAL "
Else
	cQueryLeft += " AND STJ.TJ_FILIAL = '"+xFilial("STJ")+"' AND STL.TL_FILIAL = '"+xFilial("STL")+"' "
EndIf
cQueryLeft += " AND   STL.TL_ORDEM  = STJ.TJ_ORDEM "
cQueryLeft += " AND   STL.TL_PLANO  = STJ.TJ_PLANO "
cQueryLeft += " AND   STJ.D_E_L_E_T_ <> '*' "
cQueryLeft += " AND   STL.D_E_L_E_T_ <> '*' "
If cEmQue == '1'
	cQueryLeft += " AND TE_CARACTE = 'P' "
ElseIf cEmQue == '2'
	cQueryLeft += " AND TE_CARACTE = 'C' "
ElseIf cEmQue == '3'
	cQueryLeft += " AND TE_CARACTE = 'O' "
Endif
If !Empty(cFiltroSTL)
	cQueryLeft += cFiltroSTL
Endif
cQueryLeft += " ORDER BY STJ.TJ_ORDEM, STL.TL_SEQRELA "
If _n2 == 2
	cQueryLeft := StrTran(cQueryLeft,'TJ','TS')
	cQueryLeft := StrTran(cQueryLeft,'TL','TT')
	aSTLouSTT := {'(cAliasQry)->TS_CODBEM','(cAliasQry)->TT_DTINICI','(cAliasQry)->TT_HOINICI','(cAliasQry)->TS_CCUSTO',;
						'(cAliasQry)->TS_CODAREA','(cAliasQry)->TS_TIPO','(cAliasQry)->TS_SERVICO','(cAliasQry)->TS_ORDEM',;
						'(cAliasQry)->TS_FILIAL','(cAliasQry)->TT_SEQRELA','(cAliasQry)->TT_CUSTO','(cAliasQry)->T9_CODFAMI',;
						'(cAliasQry)->T9_NOME','(cAliasQry)->T6_NOME','(cAliasQry)->TE_NOME','(cAliasQry)->TD_NOME',;
						'(cAliasQry)->T4_NOME','(cAliasQry)->TE_CARACTE','','',;
						'','','','xFilial("STT",(cAliasQry)->TT_FILIAL)+(cAliasQry)->TS_ORDEM+(cAliasQry)->TS_PLANO',;
						'(cAliasQry)->TT_TAREFA','(cAliasQry)->TS_CODBEM+(cAliasQry)->TS_SERVICO+(cAliasQry)->TS_SEQRELA','(cAliasQry)->I3_DESC','(cAliasQry)->TT_TIPOREG',;
						'(cAliasQry)->TT_CODIGO','(cAliasQry)->TS_PLANO'}
Else
	aSTLouSTT := {'(cAliasQry)->TJ_CODBEM','(cAliasQry)->TL_DTINICI','(cAliasQry)->TL_HOINICI','(cAliasQry)->TJ_CCUSTO',;
						'(cAliasQry)->TJ_CODAREA','(cAliasQry)->TJ_TIPO','(cAliasQry)->TJ_SERVICO','(cAliasQry)->TJ_ORDEM',;
						'(cAliasQry)->TJ_FILIAL','(cAliasQry)->TL_SEQRELA','(cAliasQry)->TL_CUSTO','(cAliasQry)->T9_CODFAMI',;
						'(cAliasQry)->T9_NOME','(cAliasQry)->T6_NOME','(cAliasQry)->TE_NOME','(cAliasQry)->TD_NOME',;
						'(cAliasQry)->T4_NOME','(cAliasQry)->TE_CARACTE','','',;
						'','','','xFilial("STL",(cAliasQry)->TL_FILIAL)+(cAliasQry)->TJ_ORDEM+(cAliasQry)->TJ_PLANO',;
						'(cAliasQry)->TL_TAREFA','(cAliasQry)->TJ_CODBEM+(cAliasQry)->TJ_SERVICO+(cAliasQry)->TJ_SEQRELA','(cAliasQry)->I3_DESC','(cAliasQry)->TL_TIPOREG',;
						'(cAliasQry)->TL_CODIGO','(cAliasQry)->TJ_PLANO'}
Endif

SqlToTrb(cQueryLeft,aDBF,cAliasQry)

(cAliasQry)->(dbGoTop())
If (cAliasQry)->(!Eof())
	lTemOS := .t.
Endif

If !lCarrDados
	nX++
	Return .t.
Endif

//Essa funcao ajusta a tabela temporaria para os insumos do tipo especialidade x mao-de-obra
//identificando as MDO realizadas em cima de especialidades previstas e salvando esses valores
//como se fossem especialidades realizadas
fAjustESP(_n2)

If aSCAN(aBoxDir,{|x| x[2] = '01' }) == 0
	MNC935ARR()
Endif
If aSCAN(aBoxDir,{|x| x[2] = '08' }) == 0
	lAdicionou := .t.
	nAdd++
	aAdd( aBoxDir , { STR0009, "08", 3,'cTJORDEM', 'STJ'  } )  //"O.S."
Endif
cChavePai := ''

For nI := 1 to Len(aBoxDir)
	IncProc()
	If lPneu
		MontaTree(nI,nI == 1,'PNE',"PNEU",aBoxDir[nI][5],_n2)
	Else
		MontaTree(nI,nI == 1,'OFI',"OFICINA",aBoxDir[nI][5],_n2)
	Endif
Next

If lAdicionou
	If nDiv <> 0
		aDel( aBoxDir,nDiv)
		aSize( aBoxDir, Len( aBoxDir )-1)
	Endif

	For nI := 1 to nAdd
		aDel( aBoxDir,Len(aBoxDir))
	Next
	aSize( aBoxDir, Len( aBoxDir )-nAdd)
Endif

nX++

NGDELETRB(cAliasQry,cARQINS)

Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fAjustESP³ Autor ³ Felipe Nathan Welter  ³ Data ³ 23/02/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Essa funcao ajusta a tabela temporaria para os insumos do  ³±±
±±³          ³ tipo especialidade x mao-de-obra identificando as MDO      ³±±
±±³          ³ realizadas em cima de especialidades previstas e salvando  ³±±
±±³          ³ esses valores como se fossem especialidades realizadas     ³±±
±±³          ³ [Funcao baseada na antiga funcao fVerFunEsp daqui mesmo]   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTC935                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fAjustESP(_n2)
	
	Local nI
	Local aMDO, _aSTLouSTT := {}
	Local cChaveSTL1, cChaveSTL2
	Local nValorReal
	Local cTIPOINSUM, cCHAVETAB, cT5TAREFA, cCODINSUMO
	Local aArea1, aArea2, aAreaOld
	
	aAreaOld := GetArea()
	dbSelectArea(cAliasQry)
	dbGoTop()
	While (cAliasQry)->(!Eof())
		
		aMDO     := {}
		nValorReal := 0
		cChaveSTL1 := &(aSTLouSTT[24]+'+'+aSTLouSTT[25]+'+'+aSTLouSTT[28]+'+'+aSTLouSTT[29]+'+'+aSTLouSTT[10])
		
		If !(&(aSTLouSTT[28]) $ ('E'))
			(cAliasQry)->(dbSkip())
			Loop
		Endif
		
		If _n2 == 1
			_aSTLouSTT := {'STL','NGTROCAFILI("STL",STL->TL_FILIAL)','STL->TL_ORDEM','STL->TL_PLANO','STL->TL_TIPOREG','STL->TL_CODIGO','STL->TL_CUSTO','STL->TL_SEQRELA','STL->TL_TAREFA'}
			cChaveSTL2 := 'xFilial("STL",STL->TL_FILIAL)+STL->TL_ORDEM+STL->TL_PLANO+STL->TL_TAREFA+STL->TL_TIPOREG+STL->TL_CODIGO+STL->TL_SEQRELA'
		Else
			_aSTLouSTT := {'STT','NGTROCAFILI("STT",STT->TT_FILIAL)','STT->TT_ORDEM','STT->TT_PLANO','STT->TT_TIPOREG','STT->TT_CODIGO','STT->TT_CUSTO','STT->TT_SEQRELA','STT->TT_TAREFA'}
			cChaveSTL2 := 'xFilial("STT",STT->TT_FILIAL)+STT->TT_ORDEM+STT->TT_PLANO+STT->TT_TAREFA+STT->TT_TIPOREG+STT->TT_CODIGO+STT->TT_SEQRELA'
		Endif
		
		cTIPOINSUM := IIF(Empty(&(aSTLouSTT[28])),'',&(aSTLouSTT[28]))
		cCHAVETAB  := IIF(Empty(&(aSTLouSTT[24])),'',&(aSTLouSTT[24]))
		cT5TAREFA  := IIF(Empty(&(aSTLouSTT[25])),Space(Len(ST5->T5_DESCRIC)),&(aSTLouSTT[25]))
		cCODINSUMO := IIF(Empty(&(aSTLouSTT[29])),'',&(aSTLouSTT[29]))
		
		If cTIPOINSUM == 'E'
			//Apenas verifica a Especialidade se nao houver insumo previsto do Funcionario
			dbSelectArea(_aSTLouSTT[1])
			dbSetOrder(4)
			If dbSeek(cCHAVETAB+"M")
				While !Eof() .AND. &(_aSTLouSTT[2])+&(_aSTLouSTT[3])+&(_aSTLouSTT[4]) == cCHAVETAB .AND. &(_aSTLouSTT[5]) == 'M'
					If &(_aSTLouSTT[9]) == cT5TAREFA
						nPosMDO := aSCAN(aMDO,{|x| x[2] = &(_aSTLouSTT[9]+'+'+_aSTLouSTT[6]) })
						dbSelectArea("ST2")
						dbSetOrder(1)
						If dbSeek(NGTROCAFILI("ST2",&(aSTLouSTT[9]))+SubStr(&(_aSTLouSTT[6]),1,6))
							If ST2->T2_ESPECIA == SubStr(cCODINSUMO,1,3)
			
								If &(_aSTLouSTT[8]) == '0  ' //Se a MDO foi prevista, adiciona a array com '0' na primeira posicao
									If nPosMDO == 0
										AADD(aMDO,{'0',&(_aSTLouSTT[9]+'+'+_aSTLouSTT[6])})
									Else
										aMDO[nPosMDO][1] := '0'
									Endif
								Else //MDO REALIZADA
									If nPosMDO == 0 //Senao tiver previsto a MDO, adiciona na array
										AADD(aMDO,{'1',&(_aSTLouSTT[9]+'+'+_aSTLouSTT[6]),&(_aSTLouSTT[7])})
										
										aArea1 := (_aSTLouSTT[1])->(GetArea())
										aArea2 := (cAliasQry)->(GetArea())
										dbSelectArea(cAliasQry)
										dbSetOrder(01)
										If dbSeek(&cChaveSTL2)
											RecLock(cAliasQry,.F.)
											&(aSTLouSTT[11]) := 0
											MsUnLock(cAliasQry)
										EndIf
										RestArea(aArea2)
										RestArea(aArea1)
									Endif
								Endif
								
							Endif
						EndIf
					EndIf
		
	 				dbSelectArea(_aSTLouSTT[1])
					dbSkip()
				End
			Endif
			For nI := 1 to Len(aMDO)
				If aMDO[nI][1] == '1' //Guarda apenas os realizados, quando MDO
					nValorReal += aMDO[nI][3]
				Endif
			Next
			RecLock(cAliasQry,.F.)
			(cAliasQry)->VALPRE := &(aSTLouSTT[11])
			(cAliasQry)->VALREA := nValorReal
			MsUnLock(cAliasQry)
			
		Endif
		
		(cAliasQry)->(dbSkip())
	EndDo
	
	RestArea(aAreaOld)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MontaTree³ Autor ³ Marcos Wagner Junior  ³ Data ³18/10/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta a estrutura de OS                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTC935                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MontaTree(_nSoma,lNivel1,cNivelPai,cDesNivPai,_cTabela,_nSTLouSTT)
Local nIniPai := 0, nIniPes := 0
Local CNIVEL := StrZero(_nSoma,2)
Local cNIVSUP := '000'
Local cOldTJORDEM := ''
Local cDescricao := ''
Local nI

Default nEST := 0

For nI := 1 to Len(aBoxDir)-1
	nIniPai += aBoxDir[nI][3]
Next
nIniPes := nIniPai

dbSelectArea(cAliasQry)			   
dbGoTop()
While !Eof()
	
	//Se o valor for vazio, pula pro proximo registro
	If &(aSTLouSTT[11]) == 0 .And. (aSTLouSTT[11] <> "(cAliasQry)->TRX_VALPAG" .And. aSTLouSTT[11] <> "(cAliasQry)->TS1_VALPAG" )
		dbSkip()
		Loop	
	Endif

	cChavePai := ''
	cChavePes := ''

	cTJFILIAL  := IIF(Empty(&(aSTLouSTT[9])),Space(Len(STJ->TJ_FILIAL)),&(aSTLouSTT[9]))
	cT9CCUSTO  := IIF(Empty(&(aSTLouSTT[4])),Space(Len(ST9->T9_CCUSTO)),&(aSTLouSTT[4]))
	cTJCODAREA := IIF(Empty(&(aSTLouSTT[5])),Space(Len(STJ->TJ_CODAREA)),&(aSTLouSTT[5]))
	cTJTIPO    := IIF(Empty(&(aSTLouSTT[6])),Space(Len(STJ->TJ_TIPO)),&(aSTLouSTT[6]))
	cTJSERVICO := IIF(Empty(&(aSTLouSTT[7])),Space(Len(STJ->TJ_SERVICO)),&(aSTLouSTT[7]))
	cT9CODFAMI := IIF(Empty(&(aSTLouSTT[12])),Space(Len(ST9->T9_CODFAMI)),&(aSTLouSTT[12]))
	cT9CODBEM  := IIF(Empty(&(aSTLouSTT[1])),Space(Len(STJ->TJ_CODBEM)),&(aSTLouSTT[1]))
	cTJORDEM   := IIF(Empty(&(aSTLouSTT[8])),Space(Len(STJ->TJ_ORDEM)),&(aSTLouSTT[8]))
	cTJPLANO   := IIF(Empty(&(aSTLouSTT[30])),Space(Len(STJ->TJ_PLANO)),&(aSTLouSTT[30]))
	dDATATAB   := IIF(Empty(&(aSTLouSTT[19])),"  /  /  ",&(aSTLouSTT[19]))
	cHORATAB   := IIF(Empty(&(aSTLouSTT[23])),Space(5),&(aSTLouSTT[23]))
	cPARCELA   := IIF(Empty(&(aSTLouSTT[20])),0,&(aSTLouSTT[20]))
	cDOCUMENTO := IIF(Empty(&(aSTLouSTT[21])),Space(Len(TS1->TS1_DOCTO)),&(aSTLouSTT[21]))
	cCHAVETAB  := IIF(Empty(&(aSTLouSTT[24])),'',&(aSTLouSTT[24]))
	cT5TAREFA  := IIF(Empty(&(aSTLouSTT[25])),Space(Len(ST5->T5_DESCRIC)),&(aSTLouSTT[25]))
	cTIPOINSUM := IIF(Empty(&(aSTLouSTT[28])),'',&(aSTLouSTT[28]))
	cCODINSUMO := IIF(Empty(&(aSTLouSTT[29])),'',&(aSTLouSTT[29]))
	cMESANO    := AllTrim(StrZero(Month(STOD(dDATATAB)),2)+'/'+AllTrim(Str(Year(STOD(dDATATAB)))))

	cDIVISAO   := cNivelPai

	For nI := 1 to _nSoma
		cChavePai += &(aBoxDir[nI][4])
		If (_nSoma > 1 .AND. nI <> _nSoma) .OR. Empty(cChavePes)
//			If (cNivelPai $ ('OFI')) .OR. (!(cNivelPai $ ('OFI')) .AND. aBoxDir[nI][2] $ ('01/02/06/07/08'))
				cChavePes += &(aBoxDir[nI][4])
//			Endif
		Endif
	Next

	If aBoxDir[_nSoma][2] == '01'
		cCodigo    := cNivelPai
		cDescricao := cDesNivPai
		cChavFilho := cNivelPai
		cCargo     := 'DIV' //cNivelPai
		If cNivelPai == 'OFI'
			cFolderA   := 'ng_ico_oficina'
			cFolderB   := 'ng_ico_oficina'
		ElseIf cNivelPai == 'DOC'
			cFolderA   := 'NG_ICO_DOC2'
			cFolderB   := 'NG_ICO_DOC1'
		ElseIf cNivelPai == 'ABA'
			cFolderA   := 'NG_ICO_ABAST1'
			cFolderB   := 'NG_ICO_ABAST2'
		ElseIf cNivelPai == 'SIN'
			cFolderA   := 'NG_ICO_SINISTRO2'
			cFolderB   := 'NG_ICO_SINISTRO1'
		ElseIf cNivelPai == 'MUL'
			cFolderA   := 'NG_ICO_MULTAS2'
			cFolderB   := 'NG_ICO_MULTAS1'
		ElseIf cNivelPai == 'PNE'
			cFolderA   := 'NG_ICO_PNEU2'
			cFolderB   := 'NG_ICO_PNEU1'
		Endif
	ElseIf aBoxDir[_nSoma][2] == '02'
	   DbSelectArea("SM0")
		SM0->(DbSetOrder(1))	
		If DBSeek(SM0->M0_CODIGO+cTJFILIAL)   
			cDESFIL := SM0->M0_FILIAL
		Endif
		dbSeek(cEmpAnt+cFilAnt)
		cCodigo    := AllTrim(cTJFILIAL)
		cDescricao := AllTrim(cDESFIL)	
		cChavFilho := cTJFILIAL
		cCargo     := 'SM0'
		cFolderA   := "FOLDER10"
		cFolderB   := "FOLDER11"
	ElseIf aBoxDir[_nSoma][2] == '03'
		cCodigo    := AllTrim(cTJCODAREA)
		cDescricao := AllTrim(&(aSTLouSTT[16]))
		cChavFilho := NGTROCAFILI("STD",cTJFILIAL)+cTJCODAREA
		cCargo     := 'STD'
		cFolderA   := 'NG_ICO_AREAMNT'
		cFolderB   := 'NG_ICO_AREAMNT'
	ElseIf aBoxDir[_nSoma][2] == '04'
		cCodigo    := AllTrim(cTJTIPO)
		cDescricao := AllTrim(&(aSTLouSTT[15]))
		cChavFilho := NGTROCAFILI("STE",cTJFILIAL)+cTJTIPO
		cCargo     := 'STE'
		cFolderA   := 'NG_ICO_TIPOSERVICO'
		cFolderB   := 'NG_ICO_TIPOSERVICO'
	ElseIf aBoxDir[_nSoma][2] == '05'
		cCodigo    := AllTrim(cTJSERVICO)
		cDescricao := AllTrim(&(aSTLouSTT[17]))
		cChavFilho := NGTROCAFILI("ST4",cTJFILIAL)+cTJSERVICO
		cCargo     := 'ST4'
		If &(aSTLouSTT[18]) == 'C'
			cFolderA := 'NG_ICO_IOSCO'
			cFolderB := 'NG_ICO_IOSCO'
		ElseIf &(aSTLouSTT[18]) == 'P'
			cFolderA := 'NG_ICO_IOSPR'
			cFolderB := 'NG_ICO_IOSPR'
		Endif
	ElseIf aBoxDir[_nSoma][2] == '06'
		cCodigo    := AllTrim(cT9CODFAMI)
		cDescricao := AllTrim(&(aSTLouSTT[14]))
		cChavFilho := NGTROCAFILI("ST6",cTJFILIAL)+cT9CODFAMI
		cCargo     := 'ST6'
		cFolderA   := 'NG_ICO_FAMILIA'
		cFolderB   := 'NG_ICO_FAMILIA'
	ElseIf aBoxDir[_nSoma][2] == '07'
		cCodigo    := AllTrim(cT9CODBEM)
		cDescricao := AllTrim(&(aSTLouSTT[13]))
		cChavFilho := NGTROCAFILI("ST9",cTJFILIAL)+cT9CODBEM
		cCargo     := 'ST9'
		cFolderA   := 'ENGRENAGEM'
		cFolderB   := 'ENGRENAGEM'
	ElseIf aBoxDir[_nSoma][2] == '08'
		If _cTabela == 'STJ'
			cCodigo    := cTJORDEM
			cDescricao := ''
			cChavFilho := NGTROCAFILI("STJ",cTJFILIAL)+cTJORDEM
			cFolderA   := 'NGOSVERDE'
			cFolderB   := 'NGOSVERDE'
		ElseIf _cTabela == 'TS1'
			cCodigo    := AllTrim(cDOCUMENTO)
			cDescricao := AllTrim(&(aSTLouSTT[22]))
			cChavFilho := NGTROCAFILI("TS1",cTJFILIAL)+AllTrim(cDOCUMENTO)
			cFolderA   := 'NG_ICO_DOCDET'
			cFolderB   := 'NG_ICO_DOCDET'
		ElseIf _cTabela == 'TQN'
			cCodigo    := AllTrim(dDATATAB+cHORATAB)
			cDescricao := '' //AllTrim(&(aSTLouSTT[23]))
			cChavFilho := NGTROCAFILI("TQN",cTJFILIAL)+cCHAVETAB //AllTrim(dDATATAB+cHORATAB)
			cFolderA   := 'NG_ICO_ABASTDET'
			cFolderB   := 'NG_ICO_ABASTDET'
		ElseIf _cTabela == 'TRH'
			cCodigo    := AllTrim(dDATATAB+cHORATAB)
			cDescricao := '' //AllTrim(&(aSTLouSTT[23]))
			cChavFilho := NGTROCAFILI("TRH",cTJFILIAL)+cCHAVETAB //AllTrim(dDATATAB+cHORATAB)
			cFolderA   := 'NG_ICO_SINISTRODET'
			cFolderB   := 'NG_ICO_SINISTRODET'
		ElseIf _cTabela == 'TRX'
			cCodigo    := AllTrim(dDATATAB+cHORATAB)
			cDescricao := '' //AllTrim(&(aSTLouSTT[23]))
			cChavFilho := NGTROCAFILI("TRX",cTJFILIAL)+cCHAVETAB //AllTrim(dDATATAB+cHORATAB)
			cFolderA   := 'NG_ICO_MULTASDET'
			cFolderB   := 'NG_ICO_MULTASDET'
		ElseIf _cTabela == 'MEA'
			dDATATAB   := STOD(dDATATAB)
			cCodigo    := AllTrim(StrZero(Month(dDATATAB),2)+'/'+AllTrim(Str(Year(dDATATAB))))
			cDescricao := '' //AllTrim(StrZero(Month(dDATATAB),2)+'/'+AllTrim(Str(Year(dDATATAB))))
			cChavFilho := cCHAVETAB //AllTrim(StrZero(Month(dDATATAB),2)+'/'+AllTrim(Str(Year(dDATATAB)))) //cCHAVETAB
			cFolderA   := 'NG_ICO_ABASTDET'
			cFolderB   := 'NG_ICO_ABASTDET'
			dDATATAB   := DTOS(dDATATAB)
		Endif
		cCargo     := _cTabela
	ElseIf aBoxDir[_nSoma][2] == '09'
		cCodigo    := AllTrim(cT5TAREFA)
		lCorret := (Val(cTJPLANO) == 0)
		If NGUSATARPAD()
			cDescricao := NGSEEK("TT9",cCodigo,1,"TT9_DESCRI",cTJFILIAL)
			cChavFilho := NGTROCAFILI("TT9",cTJFILIAL)+cCodigo
		Else
			cDescricao := NGSEEK("ST5",&(aSTLouSTT[26])+cCodigo,1,"T5_DESCRIC",cTJFILIAL)
			cChavFilho := NGTROCAFILI("ST5",cTJFILIAL)+&(aSTLouSTT[26])+cCodigo
		Endif
		cDescricao := If(Empty(cDescricao),STR0116,cDescricao)  //"SEM ESPECIFICACAO DE TAREFA"
		cCargo     := 'ST5'
		cFolderA   := 'NG_ICO_TAREFA'
		cFolderB   := 'NG_ICO_TAREFA'
	ElseIf aBoxDir[_nSoma][2] == '10'
		cCodigo    := AllTrim(cT9CCUSTO)
		cDescricao := AllTrim(&(aSTLouSTT[27]))
		cChavFilho := NGTROCAFILI("SI3",cTJFILIAL)+cT9CCUSTO
		cCargo     := 'SI3'
		cFolderA   := 'NG_ICO_CCUSTO'
		cFolderB   := 'NG_ICO_CCUSTO'
	ElseIf aBoxDir[_nSoma][2] == '11'
		cCodigo    := AllTrim(cTIPOINSUM)
		cDescricao := TIPREGBRW(cTIPOINSUM)
		cChavFilho := cTIPOINSUM
		If cTIPOINSUM == 'E'
			cFolderA   := 'NG_TREE_ESPECIALIDADE01'
			cFolderB   := 'NG_TREE_ESPECIALIDADE02'
		ElseIf cTIPOINSUM == 'F'
			cFolderA   := 'NG_TREE_FERRAMENTA01'
			cFolderB   := 'NG_TREE_FERRAMENTA02'
		ElseIf cTIPOINSUM == 'P'
			cFolderA   := 'NG_TREE_PRODUTO01'
			cFolderB   := 'NG_TREE_PRODUTO02'
		ElseIf cTIPOINSUM == 'M'
			cFolderA   := 'NG_TREE_FUNCIONARIO01'
			cFolderB   := 'NG_TREE_FUNCIONARIO02'
		ElseIf cTIPOINSUM == 'T'
			cFolderA   := 'NG_TREE_TERCEIROS01'
			cFolderB   := 'NG_TREE_TERCEIROS02'
		Endif
		cCargo     := 'TIN'
	Endif
	nNivel        := _nSoma

	If _nSoma == 1
		cChavePes := Space(53) //Alimenta com espaco, para dar o seek correto com o indice 10 (CHAVPAI)
	Endif

	DbSelectArea(cTRBMAIN)
	dbSetOrder(7)
	If !dbSeek(cChavePai);
		.And. !Empty(cCodigo)  //quando filial compartilhada, na ordenacao por filial nao deve mostrar filial branco

		nEST++
		If _nSoma > 1 //Se maior que 1, entao ja tem um 'nivel pai'
			DbSelectArea(cTRBMAIN)
			dbSetOrder(7)
			If dbSeek(cChavePes)
				cNIVSUP := (cTRBMAIN)->CODEST
			Endif
		Endif

		RecLock(cTRBMAIN,.t.)
		(cTRBMAIN)->CODEST  := StrZero(nEST,3)
		(cTRBMAIN)->NIVSUP  := cNIVSUP
		(cTRBMAIN)->CODPRO  := StrZero(nEST,3)
		(cTRBMAIN)->CODIGO  := cCodigo
		(cTRBMAIN)->DESCRI  := cDescricao
		(cTRBMAIN)->CARGO   := cCargo
		(cTRBMAIN)->NIVEL   := nNivel
		(cTRBMAIN)->CNIVEL  := CNIVEL
		(cTRBMAIN)->CHAVPAI := cChavePai
		(cTRBMAIN)->CHAVFIL := cChavFilho
		(cTRBMAIN)->DIVISAO := cNivelPai
		(cTRBMAIN)->TABELA  := _cTabela
		(cTRBMAIN)->DATATAB := STOD(dDATATAB)
		(cTRBMAIN)->HORATAB := cHORATAB
		(cTRBMAIN)->PARCELA := cPARCELA
		(cTRBMAIN)->MESANO  := cMESANO

		If AllTrim(&(aSTLouSTT[10])) == '0'
			(cTRBMAIN)->VALPRE += &(aSTLouSTT[11])
			If cTIPOINSUM == 'E'
				(cTRBMAIN)->VALREA += (cAliasQry)->VALREA
			Endif
		Else
			(cTRBMAIN)->VALREA += &(aSTLouSTT[11])
		Endif
		
		If aSTLouSTT[10] == "(cAliasQry)->TRX_VALOR" .Or. aSTLouSTT[10] == "(cAliasQry)->TS1_VALOR"
			(cTRBMAIN)->VALPRE += &(aSTLouSTT[10])
		EndIf
		
		If cNivelPai == 'OFI' .OR. cNivelPai == 'PNE'
			(cTRBMAIN)->QTDEOS := 1
		Endif
		(cTRBMAIN)->(MsUnlock())

		If !lGFrota
//			If _nSoma > 1
				oTree:TreeSeek(cNIVSUP)
//			Endif
		Else
			oTree:TreeSeek(cNIVSUP)
		Endif
		If _cTabela $ ('TQN/TRH/TRX')
			cCodigo := DTOC(STOD(dDATATAB)) + ' - ' + cHORATAB
		Endif

		If _cTabela != 'TQN' .AND. _cTabela != 'STJ' //Nao adicionar na arvore se for abastecimento ou O.S., pois teremos informacoes demais
			oTree:AddItem(cCodigo+IIF(!Empty(cDescricao),' - '+cDescricao,''),StrZero(nEST,3)+cCargo,cFolderA,cFolderB,,, 2)
			oTree:PtCollapse()
		Endif
	ElseIf !Empty(cCodigo)  //quando filial compartilhada, na ordenacao por filial nao deve mostrar filial branco
		RecLock(cTRBMAIN,.f.)	
		If AllTrim(&(aSTLouSTT[10])) == '0'
			(cTRBMAIN)->VALPRE += &(aSTLouSTT[11])
			If cTIPOINSUM == 'E'
				(cTRBMAIN)->VALREA += (cAliasQry)->VALREA
			Endif
		Else
			(cTRBMAIN)->VALREA += &(aSTLouSTT[11])
			If aSTLouSTT[10] == "(cAliasQry)->TRX_VALOR" .Or. aSTLouSTT[10] == "(cAliasQry)->TS1_VALOR"
				(cTRBMAIN)->VALPRE += &(aSTLouSTT[10])
			EndIf
		Endif
		If (cNivelPai == 'OFI' .OR. cNivelPai == 'PNE') .AND. (Empty(cOldTJORDEM) .OR. cOldTJORDEM != cTJORDEM)
			(cTRBMAIN)->QTDEOS += 1
		Endif
		(cTRBMAIN)->(MsUnlock())
	Endif

	cOldTJORDEM := cTJORDEM

	dbSelectArea(cAliasQry)	
	(cAliasQry)->(dbSkip())

	If cTJORDEM != IIF(Empty(&(aSTLouSTT[8])),Space(Len(STJ->TJ_ORDEM)),&(aSTLouSTT[8])) .OR. Eof()
		oTree:TreeSeek(StrZero(nEST,3))
		If SubStr(oTree:GetCargo(),4,3) == 'STJ' .AND. (cTRBMAIN)->VALREA > (cTRBMAIN)->VALPRE
			dbSelectArea(oTree:cArqTree)
			oTree:ChangeBmp('NGOSVERMELHO','NGOSVERMELHO')
		Endif
	Endif

	dbSelectArea(cAliasQry)	

End

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ColapTotal³ Autor ³ Marcos Wagner Junior  ³ Data ³18/10/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta a estrutura de OS                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTC935                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ColapTotal()
Local nMaxNvl := nEST

dbSelectArea(cTRBMAIN)
dbSetOrder(4)
If (cTRBMAIN)->(RecCount()) > 0
	While nMaxNvl >= 0
		If dbSeek(StrZero(nMaxNvl,3))
			oTree:TreeSeek(StrZero(nMaxNvl,3))
			oTree:PtCollapse()
		Endif
		nMaxNvl--
	End
EndIf

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GerarConsulta³ Autor ³ Marcos Wagner Junior  ³ Data ³18/10/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Botao Gerar Consulta			                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTC935                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GerarConsulta(lEnd,_lFirst)
Local lOpen := .T.
Private nI, lNivel1 := .t.
Private cFolderA := "FOLDER10" // Folder Verde Fechado
Private cFolderB := "FOLDER11" // Folder Verde Aberto
Private cPredio := "predio"
Private cCargo := 'LOC'
Private nEST := 0
Private aSTLouSTT := {}

lFirst := .f.

If !MNC935PAR()
	Return .f.
Endif

If ValType('oEnc') == 'O'
	oEnc:Hide()
	oEnc:EnchRefreshAll()
Endif

fHideRefre(@oPnlUpR1)

GerarDados(.f.)

If !_lFirst .And. (lTemOS .Or. lTemOut)
//	TrocaPanel(.t.)
	dbSelectArea(cTRBMAIN)
	Zap

	oTree:Reset()
	oTree:SetUpdatesEnable(.F.)

	If Type('oBrowseRO1') == 'O'
		oBrowseRO1:aArray := {}
		oBrowseRO1:GoTop()
		oBrowseRO1:Refresh()
	Endif

	DbAddTree oTree Prompt AllTrim(SM0->M0_FILIAL)+Space(56-Len(AllTrim(SM0->M0_FILIAL))) Opened Resource cPredio,cPredio Cargo '000'+cCargo

Endif

lMsgLeft := .F.

GerarDados(.t.)

If lMsgLeft
	If (!lFolder1 .And. !lFolder3) .Or. !lTemOS
		lOpen := .F.
		MsgInfo(STR0032,STR0033) //"Não há dados para os parâmetros e níveis selecionados."###"ATENÇÃO"
	Else
		MsgInfo(	STR0034+; //"Para apresentar as informações de alguns dos itens do Gestão de Frotas (sinistros, multas etc.) "
					STR0035) //"é necessário incluir ao menos um dos seguintes níveis: filial, bem, familia ou componente de custo."
	EndIf
EndIf


If lTemOS .Or. lTemOut
	
	If lOpen
		oDlgParame:End()
	EndIf

	DbEndTree oTree
	ColapTotal()
	oTree:Refresh()
	
	oBtnRelato:lVisible := .t.
	
	MsgRun(STR0029,STR0030,{||MNTDCVIS()}) //"Carregando tela do item selecionado, aguarde..."###"Carregando"
	
	If !_lFirst
		oTree:SetUpdatesEnable(.T.)
		oTree:SetFocus()
	Endif
Else
	MsgInfo(STR0032,STR0033) //"Não há dados para os parâmetros e níveis selecionados."###"ATENÇÃO"
Endif

Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    |MNC935DeAt| Autor ³Marcos Wagner Junior   ³ Data ³ 07/12/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o | Valida todos codigos De... , Ate...,                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTC935                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MNC935DeAt(nOpc,cParDe,cParAte,cTabela,_nZZ)
      
If (Empty(cParDe) .AND. cParAte == Replicate('Z',_nZZ))
	Return .t.
Else
	If nOpc == 1
		If Empty(cParDe)
			Return .t.
		Else		
			lRet := IIf(Empty(cParDe),.t.,ExistCpo(cTabela,cParDe))
		   If !lRet
		      Return .f.
		   EndIf 
		Endif 
	ElseIf nOpc == 2      
		If (cParAte == Replicate('Z',_nZZ))
			Return .t.
		Else
	      lRet := IIF(ATECODIGO(cTabela,cParDe,cParAte,10),.T.,.F.)
	      If !lRet 
	         Return .f.
	      EndIf  
	   EndIf
	EndIf    
Endif

Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    |ChangeFer | Autor ³Marcos Wagner Junior   ³ Data ³ 07/12/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o | Evento Change do CheckBox de Ferramenta                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTC935                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ChangeFer()

If lFerrament
	cAteFerram := IIF(Empty(cAteFerram),Replicate('Z',Len(SH4->H4_CODIGO)),cAteFerram)
Endif
oInvisivel:SetFocus()
oFerramenta:SetFocus()

Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    |ChangeMdo | Autor ³Marcos Wagner Junior   ³ Data ³ 07/12/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o | Evento Change do CheckBox de M-D-O                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTC935                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ChangeMdo()

If lMaodeObra
	cAteMdo := IIF(Empty(cAteMdo),Replicate('Z',Len(ST1->T1_CODFUNC)),cAteMdo)
Endif
oInvisivel:SetFocus()
oMaodeObra:SetFocus()

Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    |ChangePro | Autor ³Marcos Wagner Junior   ³ Data ³ 07/12/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o | Evento Change do CheckBox de Produto                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTC935                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ChangePro()

If lProduto
	cAteProd := IIF(Empty(cAteProd),Replicate('Z',Len(SB1->B1_COD)),cAteProd)
Endif
oInvisivel:SetFocus()
oDeProd:SetFocus()

Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    |ChangeTer | Autor ³Marcos Wagner Junior   ³ Data ³ 07/12/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o | Evento Change do CheckBox de Terceiro                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTC935                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ChangeTer()

If lTerceiro
	cAteTerc := IIF(Empty(cAteTerc),Replicate('Z',Len(SA2->A2_COD)),cAteTerc)
Endif
oInvisivel:SetFocus()
oTerceiro:SetFocus()

Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    |ChangeEsp | Autor ³Marcos Wagner Junior   ³ Data ³ 07/12/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o | Evento Change do CheckBox de Especialidade                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTC935                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ChangeEsp()

If lEspeciali
	cAteEspec := IIF(Empty(cAteEspec),Replicate('Z',Len(ST0->T0_ESPECIA)),cAteEspec)
Endif
oInvisivel:SetFocus()
oEspecialidade:SetFocus()

Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    |MNC935QUER| Autor ³Marcos Wagner Junior   ³ Data ³ 07/12/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o | Retorna "OR" para q query caso tenha checaco mais de 1     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTC935                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MNC935QUER(_nQtdChk)

If _nQtdChk > 0
	Return "OR"
Endif

Return ""

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MNT935VRun ³ Autor ³ Marcos Wagner Junior ³ Data ³ 07/12/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Carrega os registros do item selecionado.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA935                                                     ³±±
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
Static Function MNT935VRun()
	MsgRun(STR0029,STR0030,{||MNT935Enc()}) //"Carregando Tela do item selecionado, aguarde..."###"Carregando"
Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³  MNT935Enc ³ Autor ³ Marcos Wagner Junior ³ Data ³ 07/12/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Mostra os registros do item selecionado na Enchoice          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA935                                                     ³±±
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
Static Function MNT935Enc()
Local nRec3
Local i, nI
Local cCod := SubStr(oTree:GetCargo(),1,3)
Local aRelac := {}
Local cParFr     := NGRETPARSX6('MV_NGMNTFR')
Local lGFrota    := If(cParFr = Nil .Or. Empty(cParFr) .Or. cParFr = 'N',.F.,.T.)
Local _cCargo := SubStr(oTree:GetCargo(),4,3)
Local lCarregaEnc := .f.

oPnlDownR1:Hide()
For nI := 1 To Len(aTabRegToM)
	If aTabRegToM[nI] == _cCargo
		lCarregaEnc := .t.
		Exit
	Endif
Next

If !lCarregaEnc
	Return .T.
Else
	fLoadArea(@_cCargo,cCod)
	_cAlias := _cCargo
	_nRecno := _cCargo+"->(Recno())"
	_cRelac := _cCargo+"->"
EndIf

//carrega caminho atual percorrido na arvore
fUpdateWay((cTRBMAIN)->(RecNo()),cCod)


cAlias := _cAlias
nOpcx := 2
nRecno := &_nRecno
bCampo  := {|nCPO| Field(nCPO) }
aNao := {}
If _cCargo == "ST9"
	If lGFrota
		aNao    := {}
	Else
		aNao    := {"T9_CODTMS"	,;
						"T9_PLACA"	,;
						"T9_CAPMAX"	,;
						"T9_MEDIA"	,;
						"T9_TIPVEI"	,;
						"T9_ANOMOD"	,;
						"T9_ANOFAB"	,;
						"T9_CHASSI"	,;
						"T9_CORVEI"	,;
						"T9_DESCOR"	,;
						"T9_CIDEMPL",;
						"T9_UFEMPLA",;
						"T9_RENAVAM",;
						"T9_NRMOTOR",;
						"T9_CEREVEI"}
	EndIf
Endif
dbSelectArea(_cAlias)
aChoice  := NGCAMPNSX3(_cAlias,aNao)
For i := 1 To FCOUNT()
	cCampo := "M->" + FieldName(i)
	cRelac := _cRelac + FieldName(i)
	&cCampo. := &cRelac
Next

fHideRefre(@oPnlUpR2)

If Type("oEnc") == "O"
	oEnc:hide()
	oPnlUpR2:FreeChildren()
	oEnc:=NIL
	oPnlUpR2:Hide()
	oPnlUpR2:Refresh()
	aGets  := Array(0)
	aTela  := Array(0,0)
EndIf

dbSelectArea(cAlias)
dbSetOrder(1)
RegToMemory(cAlias,.f.)

oEnc:= MsMGet():New(cAlias,nRecno,2,,,,aChoice,{000,000,000,000},,,,,,oPnlUpR2,,.T./*lMemoria*/)

//carrega variaveis auxiliares para o enchoice
If _cCargo == "ST9" //SXB NG1 de T9_CENTRAB
	M->TP9_CCUSTO := M->T9_CCUSTO
EndIf

oEnc:oBox:Align		:= CONTROL_ALIGN_ALLCLIENT
oEnc:Disable()
oEnc:EnchRefreshAll()
oPnlUpR2:Show()
oPnlUpR2:Refresh()

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fLoadArea  ³ Autor ³ Marcos Wagner Junior ³ Data ³ 21/12/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica possibilidade de carregar dados em enchoice e se o ³±±
±±³          ³ registro em selecao existe em base.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MNTC935                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fLoadArea(_cCargo,cCod,lRestore)
	Local aArea
	Local lRet := .F.
	Default lRestore := .F.
	
	If _cCargo == "TS1"
		_cCargo := "TS0"
	ElseIf _cCargo == "ST5"
		If NGUSATARPAD()
			_cCargo := "TT9"
		EndIf
	Endif
	
	If Select(_cCargo) > 0
		dbSelectArea(cTRBMAIN)
		dbSetOrder(2)
		dbSeek(cCod)
		
		aArea := &(_cCargo)->(GetArea())
		dbSelectArea(_cCargo)
		dbSetOrder(1)
		dbSeek(RTrim((cTRBMAIN)->CHAVFIL))
		lRet := Found()
		
		If lRestore .And. _cCargo == "SM0"
			RestArea(aArea)
		EndIf
	EndIf
	
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ DuploClick ³ Autor ³ Marcos Wagner Junior ³ Data ³ 21/12/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Mostra os insumos da OS, no Tipo selecionado                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTA935                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function DuploClick()

Local cNIVSUP := SubStr(oTree:GetCargo(),1,3)
Local aArea := GetArea()

DbSelectArea(cTRBMAIN)
dbSetOrder(4)
If dbSeek(cNIVSUP)
	
	If (cTRBMAIN)->TABELA == "STJ"
		If FindFunction("MNTC755") .And. NGIFDBSEEK("STJ",AllTrim(oBrowseRO1:aArray[oBrowseRO1:nAt][1]),1,.F.)
//			MNTC755(AllTrim(oBrowseRO1:aArray[oBrowseRO1:nAt][1])) //Posiciona na O.S. que está selecionada no browse
		EndIf
	Else
//		If SubStr(oTree:GetCargo(),4,3) == "STJ"
//			fLoadSTL(.T.)
//		Endif
	Endif
EndIf

RestArea(aArea)

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ fLoadSTL ³ Autor ³ Denis                 ³ Data ³ 06.09.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega aCols do STL nos campos temporarios M->            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fLoadSTL(lStartVar)
Local nI, nIns, _cAlias, _cTAREFA := ''
Local _aIns := {}
Local cCod := SubStr(oTree:GetCargo(),1,3)

Private lUPDMNTB8 := NGCADICBASE("TPE_SITUAC", "A", "TPE", .F.)

If !lStartVar
	Return .t.
Endif

dbSelectArea(cTRBMAIN)
dbSetOrder(2)
dbSeek(cCod)
cOrdemTJ := AllTrim((cTRBMAIN)->CHAVFIL)

If aSCAN(aBoxDir,{|x| x[2] = '09' }) <> 0
	While !Eof() .AND. Empty(_cTAREFA)
		dbSelectArea(cTRBMAIN)
		dbSetOrder(1)
		If dbSeek((cTRBMAIN)->NIVSUP) .AND. (cTRBMAIN)->TABELA == "ST5"
			_cTAREFA := AllTrim((cTRBMAIN)->CODIGO)
		Endif
	End
Endif

For nIns := 1 To 2
	If nIns == 1
		aCols := BlankGetD(aHoBrw1)
		aHoBrw := aHoBrw1
		aSTLouSTT := {'STJ','STL'}
	Else
		If !Empty(aCols[1][1])
			Exit
		Endif
		aCols := BlankGetD(aHoBrw2)
		aHoBrw := aHoBrw2
		aSTLouSTT := {'STS','STT'}
	Endif

	dbSelectArea(aSTLouSTT[1])
	dbSetOrder(01)
	dbSeek(xFilial(aSTLouSTT[1])+cOrdemTJ)
	
	cAliasAux := GetNextAlias()
	cQuery := "SELECT "
	aCamposOK := aCamposOK1
	For nI := 1 to Len(aCamposOK)
		cQuery += aCamposOK[nI] + IIF(nI <> Len(aCamposOK),',','')
	Next
	cQuery += " FROM "+RetSqlName(aSTLouSTT[2])
	cQuery += " WHERE TL_ORDEM = '"+cOrdemTJ+"' AND "
	cQuery += " D_E_L_E_T_ = ' '"
	If !Empty(_cTAREFA)
		cQuery += " AND TL_TAREFA = '" + _cTAREFA + "'"		
	Endif
	If oBrowseRO1:aArray[oBrowseRO1:nAt][1] == STR0036 //"Especialidade"
		cQuery += " AND TL_TIPOREG = 'E' "
	ElseIf oBrowseRO1:aArray[oBrowseRO1:nAt][1] == STR0037 //"Mao de Obra"
		cQuery += " AND TL_TIPOREG = 'M' "
	ElseIf oBrowseRO1:aArray[oBrowseRO1:nAt][1] == STR0038 //"Produto"
		cQuery += " AND TL_TIPOREG = 'P' "
	ElseIf oBrowseRO1:aArray[oBrowseRO1:nAt][1] == STR0039 //"Terceiro"
		cQuery += " AND TL_TIPOREG = 'T' "
	ElseIf oBrowseRO1:aArray[oBrowseRO1:nAt][1] == STR0036 //"Especialidade"
		cQuery += " AND TL_TIPOREG = 'E' "
	Endif
	If nIns == 2
		cQuery := StrTran(cQuery,'TL_','TT_')
	Endif
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasAux, .F., .T.)
	
	dbSelectArea(cAliasAux)
	While !Eof()
		aColsAux := BlankGetD(aHoBrw)
		RegToMemory(aSTLouSTT[2],.f.)
		For nI := 1 to Len(aHoBrw)
			If aHoBrw[nI][10] == 'V'
				aColsAux[Len(aColsAux)][nI] := CriaVar(AllTrim(aHoBrw[nI][2]))
			Else
				aColsAux[Len(aColsAux)][nI] := (cAliasAux)->&(aHoBrw[nI][2])		
			Endif
		Next
		aColsAux[Len(aColsAux)][Len(aColsAux[1])] := .f.
		If Empty(aCols[1][1])
			aCols := {}
		Endif
		AADD(aCols,aColsAux[1])
		dbSelectArea(cAliasAux)
		dbSkip()
	End
Next

If oPnlUpR1:lVisibleControl
	oPnlUpR1:Hide()
	oPnlUpR1:Refresh()
ElseIf oPnlUpR2:lVisibleControl
	oPnlUpR2:Hide()
	oPnlUpR2:Refresh()
Endif
oPnlUpR3:lVisible := .t.

If ValType('oBrwSTL') <> 'O'
	oBrwSTL := MsNewGetDados():New(0,0,10000,10000,0,'MNT656OK(1)','MNT656OK(2)','',{},,2000,'AllwaysTrue()','','MNT656LIDE()',oPnlUpR3,aHoBrw,aCols)
	oBrwSTL:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	oBrwSTL:oBrowse:bChange:= {|| fLoadSTL(.F.) }
	oBrwSTL:oBrowse:Default()
	oBrwSTL:oBrowse:Refresh()
Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³fHideRefre³ Autor ³ Marcos Wagner Junior  ³ Data ³ 13/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ MNTC935                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fHideRefre(_oPanel)

oPnlUpR1:Hide()
oPnlUpR1:Refresh()
oPnlUpR2:Hide()
oPnlUpR2:Refresh()
oPnlUpR3:Hide()
oPnlUpR3:Refresh()

_oPanel:Show()
_oPanel:Refresh()

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³fHideRefre³ Autor ³ Marcos Wagner Junior  ³ Data ³ 13/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ MNTC935                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RelatoC935()
Local WNREL      := "MNTC935"
Local LIMITE     := nTamanho //146 
Local cDESC1     := ""
Local cDESC2     := ""
Local cDESC3     := ""
Local cSTRING    := "ST9"
Local lOpcNaoDis := .t.
Local nI

Private NOMEPROG := "MNTC935"
Private TAMANHO  := ""
Private aRETURN  := {STR0040,1,STR0041,1,2,1,"",1} //"Zebrado"###"Administracao"
Private TITULO   := STR0042 //"Relatório - Consulta Gerencial de Custos"
Private nLASTKEY := 0
Private CABEC1,CABEC2

nTamanho := 0
For nI := 1 to Len(aHeader)
	nTamanho += aHeader[nI][7]
	nTamanho += 3
Next

If nTamanho <= 80
	TAMANHO := "P"
ElseIf nTamanho <= 132
	TAMANHO := "M"
Else
	TAMANHO := "G"
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
WNREL:=SetPrint(cSTRING,WNREL,Nil,TITULO,cDESC1,cDESC2,cDESC3,.F.,,,,,.F.)
If nLASTKEY = 27
   Set Filter To
   DbSelectArea("ST9")
   Return
EndIf     
SetDefault(aRETURN,cSTRING)
RptStatus({|lEND| RelatoImpr(@lEND,WNREL,TITULO,TAMANHO)},TITULO)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ RelatoImpr ³Autor ³ Marcos Wagner Junior ³ Data ³19/02/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³  Cria os relatorios													  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RelatoImpr(lEND,WNREL,TITULO,TAMANHO)
Local cOldCbc1 := ""
Local nI := 0, nX := 0, cTexto
Local cRODATXT := ""
Local nCNTIMPR := 0
Local aPos := {}, aWay := {} 
Local lRet := .t.
Local lFirst := .t.
Local nLimit := If(TAMANHO=="P",70,If(TAMANHO=="M",122,210))
Private li := 80 ,m_pag := 1    
nTIPO  := IIf(aReturn[4]==1,15,18)

CABEC1 := ''
For nI := 1 To Len(aHeader)
	nLenColuna := Len(aHeader[nI][1])
	nLenCampo  := aHeader[nI][7]
	If nLenColuna > nLenCampo
		nEspaco := nLenColuna
	Else
		nEspaco := nLenCampo
	Endif
//	nEspaco    := IIF(nLenCampo-nLenColuna < 0,0,nLenCampo-nLenColuna)+3
	nEspacoAnt := 0
	If aHeader[nI][6] == 'N'
		If nLenCampo > nLenColuna //.AND. aHeader[nI][1] <> '%'
			nEspacoAnt := nLenCampo-nLenColuna+IIF(aHeader[nI][1] == '%',-1,0)
		Endif
	Endif

	AADD(aPos,Len(CABEC1))

	CABEC1 += Space(nEspacoAnt) + aHeader[nI][1] + Space(nEspaco-Len(aHeader[nI][1])+3)
Next

/*/
          1         2         3         4         5         6         7         8         9         0         1         2         3
01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
***********************************************************************************************************************************
Codigo             Descrição                                      Valor Previsto        %      Valor Realizado        %   Qtde O.S.
***********************************************************************************************************************************
xxxxxxxxxxxxxxxx   xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx   999,999,999,999.99   100,00   999,999,999,999.99   100,00       xxxxx
xxxxxxxxxxxxxxxx   xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx   999,999,999,999.99   100,00   999,999,999,999.99   100,00       xxxxx
*/

/*/
          1         2         3         4         5         6         7         8       
0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567
****************************************************************************************
Codigo                 Valor Previsto        %      Valor Realizado        %   Qtde O.S.
****************************************************************************************
xxxxxxxxxxxxxxxx   999,999,999,999.99   100,00   999,999,999,999.99   100,00       xxxxx
xxxxxxxxxxxxxxxx   999,999,999,999.99   100,00   999,999,999,999.99   100,00       xxxxx
*/

/*/
          1         2         3         4         5         6 
012345678901234567890123456789012345678901234567890123456789012345
******************************************************************
Codigo       Valor Previsto        %      Valor Realizado        %
******************************************************************
xxxxxx   999,999,999,999.99   100,00   999,999,999,999.99   100,00
xxxxxx   999,999,999,999.99   100,00   999,999,999,999.99   100,00

*/
//CABEC1 := ''


/*For nI := 1 To Len(aHeader)
	nLenColuna := Len(aHeader[nI][1])
	nLenCampo  := aHeader[nI][7]
	nEspaco    := IIF(nLenCampo-nLenColuna < 0,0,nLenCampo-nLenColuna)+3
	nEspacoAnt := 0
	If aHeader[nI][6] == 'N'
		If nLenCampo > nLenColuna //.AND. aHeader[nI][1] <> '%'
			nEspacoAnt := IIF(nLenCampo-nLenColuna < 0,0,nLenCampo-nLenColuna)
		Endif
	Endif

	If Len(CABEC1) == 0
		AADD(aPos,Len(CABEC1))
	Else
			AADD(aPos,Len(CABEC1)+IIF(aHeader[nI][1]=='%',2,1))
	Endif
	CABEC1 += Space(nEspacoAnt) + aHeader[nI][1] + Space(nEspaco)
Next*/

CABEC2 := ""
aTotais := {}

If Len(aColsRod) == 0
   MsgInfo(STR0043,STR0033) //"Não existem dados para montar o relatório."###"ATENÇÃO"
   lRet := .f.
Else
	
	cOldCbc1 := CABEC1
	CABEC1 := ''
	
	NgSomaLi(58,.F.)
	@Li,05 PSay STR0044 //"PARÂMETROS"
	
	NgSomaLi(58,.F.)
	NgSomaLi(58,.F.)
	@Li,05 PSay STR0045 //"Oficina"
	NgSomaLi(58,.F.)
	@Li,03 PSay Replicate("-",40)
	
	NgSomaLi(58,.F.)
	cTexto := ""
	For nX := 1 To Len(aEmQue)
		cTexto += If(nX == Val(cEmQue),"[x]","[ ]")+Space(1)+aEmQue[nX]+Space(2)
	Next nX
	
	@Li,07 PSay STR0085+": "+cTexto  //"Tipo de Manutenção"
	NgSomaLi(58,.F.)
	@Li,07 PSay If(lFolder1,"[x]","[ ]")+Space(1)+STR0046 //"Listar dados"
	@Li,33 PSay STR0047+Space(1)+DTOC(dDtI1) //"de"
	@Li,66 PSay STR0048+Space(1)+DTOC(dDtF1) //"até"
	NgSomaLi(58,.F.)
	@Li,07 PSay If(lFerrament,"[x]","[ ]")+Space(1)+STR0049 //"Ferramenta"
	@Li,33 PSay STR0047+Space(1)+cDeFerram //"de"
	@Li,66 PSay STR0048+Space(1)+cAteFerram //"até"
	NgSomaLi(58,.F.)
	@Li,07 PSay If(lMaodeObra,"[x]","[ ]")+Space(1)+STR0050 //"Mão de Obra"
	@Li,33 PSay STR0047+Space(1)+cDeMdo //"de"
	@Li,66 PSay STR0048+Space(1)+cAteMdo //"até"
	NgSomaLi(58,.F.)
	@Li,07 PSay If(lProduto,"[x]","[ ]")+Space(1)+STR0038 //"Produto"
	@Li,33 PSay STR0047+Space(1)+cDeProd //"de"
	@Li,66 PSay STR0048+Space(1)+cAteProd //"até"
	NgSomaLi(58,.F.)
	@Li,07 PSay If(lTerceiro,"[x]","[ ]")+Space(1)+STR0039 //"Terceiro"
	@Li,33 PSay STR0047+Space(1)+cDeTerc //"de"
	@Li,66 PSay STR0048+Space(1)+cAteTerc //"até"
	NgSomaLi(58,.F.)
	@Li,07 PSay If(lEspeciali,"[x]","[ ]")+Space(1)+STR0036 //"Especialidade"
	@Li,33 PSay STR0047+Space(1)+cDeEspec //"de"
	@Li,66 PSay STR0048+Space(1)+cAteEspec //"até"
	
	If lGFrota
		
		NgSomaLi(58,.F.)
		NgSomaLi(58,.F.)
		@Li,05 PSay STR0051 //"Abastecimentos"
		NgSomaLi(58,.F.)
		@Li,03 PSay Replicate("-",40)
		NgSomaLi(58,.F.)
		@Li,07 PSay If(lFolder2,"[x]","[ ]")+Space(1)+STR0046 //"Listar dados"
		@Li,33 PSay STR0047+Space(1)+DTOC(dDtI5) //"de"
		@Li,66 PSay STR0048+Space(1)+DTOC(dDtF5) //"até"
		
		NgSomaLi(58,.F.)
		NgSomaLi(58,.F.)
		@Li,05 PSay STR0052 //"Pneus"
		NgSomaLi(58,.F.)
		@Li,03 PSay Replicate("-",40)
		NgSomaLi(58,.F.)
		@Li,07 PSay If(lFolder3,"[x]","[ ]")+Space(1)+STR0046 //"Listar dados"
		@Li,33 PSay STR0047+Space(1)+DTOC(dDtI6) //"de"
		@Li,66 PSay STR0048+Space(1)+DTOC(dDtF6) //"até"
		
		NgSomaLi(58,.F.)
		NgSomaLi(58,.F.)
		@Li,05 PSay STR0053 //"Sinistros"
		NgSomaLi(58,.F.)
		@Li,03 PSay Replicate("-",40)
		NgSomaLi(58,.F.)
		@Li,07 PSay If(lFolder4,"[x]","[ ]")+Space(1)+STR0046 //"Listar dados"
		@Li,33 PSay STR0047+Space(1)+DTOC(dDtI2) //"de"
		@Li,66 PSay STR0048+Space(1)+DTOC(dDtF2) //"até"
		
		NgSomaLi(58,.F.)
		NgSomaLi(58,.F.)
		@Li,05 PSay STR0054 //"Multas"
		NgSomaLi(58,.F.)
		@Li,03 PSay Replicate("-",40)
		NgSomaLi(58,.F.)
		@Li,07 PSay If(lFolder5,"[x]","[ ]")+Space(1)+STR0046 //"Listar dados"
		@Li,33 PSay STR0047+Space(1)+DTOC(dDtI3) //"de"
		@Li,66 PSay STR0048+Space(1)+DTOC(dDtF3) //"até"
		
		NgSomaLi(58,.F.)
		NgSomaLi(58,.F.)
		@Li,05 PSay STR0055 //"Documentos"
		NgSomaLi(58,.F.)
		@Li,03 PSay Replicate("-",40)
		NgSomaLi(58,.F.)
		@Li,07 PSay If(lFolder6,"[x]","[ ]")+Space(1)+STR0046 //"Listar dados"
		@Li,33 PSay STR0047+Space(1)+DTOC(dDtI4) //"de"
		@Li,66 PSay STR0048+Space(1)+DTOC(dDtF4) //"até"
		
	EndIf
	
	NgSomaLi(58,.F.)
	NgSomaLi(58,.F.)
	NgSomaLi(58,.F.)
	@Li,05 PSay STR0056 //"Níveis"
	NgSomaLi(58,.F.)
	@Li,03 PSay Replicate("-",40)
	
	//monta array com niveis
	aWay := StrTokArr(cCaminho,'\')
	aSize(aWay,Len(aWay)+1)
	aIns(aWay,1) 
	aWay[1] := Space(02)
	
	//adiciona descricao em cada nivel
	aArea := (cTRBMAIN)->(GetArea())
	dbSelectArea(cTRBMAIN)
	dbSetOrder(02)
	If dbSeek(SubStr(oTree:GetCargo(),1,3)) //no nivel pai nao ha TRBSGA correspondente
		For nI := Len(aWay) To 3 Step -1
			aWay[nI] := " "+AllTrim(aWay[nI])+" ("+AllTrim((cTRBMAIN)->DESCRI)+") "
			dbSelectArea(cTRBMAIN)
			dbSetOrder(01)
			dbSeek((cTRBMAIN)->NIVSUP)
		Next nI
		RestArea(aArea)
	EndIf
	
	//imprime os niveis
	nI := 1	
	NgSomaLi(58,.F.)
	While nI <= Len(aWay)
		cTxt := If(nI==1,aWay[1]+aWay[2],Space(Len(aWay[1]))) 
		nI   += If(nI==1,2,0)
		While (nI) <= Len(aWay)
			If Len(cTxt+aWay[nI])+2 < nLimit
				cTxt += '\'+aWay[nI]
				nI++
			Else
				Exit
			EndIf
		EndDo
		@Li,05 PSay cTxt
		NgSomaLi(58,.F.)
	EndDo	
	
	//quebra pagina
	CABEC1 := cOldCbc1
	Li := 59
	NgSomaLi(58,.F.)
	
	For nI := 1 To Len(aColsRod)
		NgSomaLi(58,.F.)
		For nX := 1 to Len(aHeader)
			lNumerico := .f.
			lTransform := .t.
			nRecua    := 0
			If aHeader[nX][4] == "@E 999,999,999,999.99" //Picture
				@Li,aPos[nX] Psay PADL(Transform(aColsRod[nI][nX],'999,999,999,999.99'),18)
				lNumerico := .t.
				cPict := '999,999,999,999,999.99'
				cNPic := 22
				nRecua := 4
			ElseIf aHeader[nX][4] == "@E 999.99"
				@Li,aPos[nX] Psay PADL(Transform(aColsRod[nI][nX],'999.99'),6)
				lNumerico := .t.
				cPict := '999.99'
				cNPic := 6
			ElseIf aHeader[nX][4] == "@E 9,999,999"
				@Li,aPos[nX] Psay PADL(aColsRod[nI][nX],7)
				lNumerico := .t.
				cPict := '999,999,999'
				cNPic := 9         
				nRecua := 2
				lTransform := .f.
			Else
				@Li,aPos[nX] Psay SubStr(aColsRod[nI][nX],1,aHeader[nX][7])
			Endif

			If lNumerico
				nTotalPos := aSCAN(aTotais,{|x| x[1] == nX })
				If nTotalPos == 0
					aAdd(aTotais,{nX,cPict,cNPic,aPos[nX]-nRecua,lTransform,aColsRod[nI][nX]})
				Else
					aTotais[nTotalPos][6] += aColsRod[nI][nX]
				Endif
			Endif

		Next
	Next
	If Len(aTotais) > 0
		NgSomaLi(58,.F.)
		NgSomaLi(58,.F.)
		lFirst := .t.
		For nX := 1 To Len(aTotais)
			If ((cTRBMAIN)->DIVISAO == 'OFI' .OR. (cTRBMAIN)->DIVISAO == 'PNE') .AND. aHeader[aTotais[nX][1]][1] == '%'
				If lFirst
					nTotalPai := aTotais[nX-1][6] + aTotais[nX+1][6]
					@Li,aTotais[nX][4] Psay PADL(Transform((aTotais[nX-1][6]/nTotalPai*100),aTotais[nX][2]),aTotais[nX][3])
					lFirst := .f.
				Else
					nTotalPai := aTotais[nX-3][6] + aTotais[nX-1][6]
					@Li,aTotais[nX][4] Psay PADL(Transform((aTotais[nX-1][6]/nTotalPai*100),aTotais[nX][2]),aTotais[nX][3])
				Endif
			Else
				If aTotais[nX][5] //Se utilizara Transform
					@Li,aTotais[nX][4] Psay PADL(Transform(aTotais[nX][6],aTotais[nX][2]),aTotais[nX][3])
				Else
					@Li,aTotais[nX][4] Psay PADL(aTotais[nX][6],aTotais[nX][3])
				Endif
			Endif
		Next
	Endif
	RODA(nCNTIMPR,cRODATXT,TAMANHO)
Endif

Set Filter To
Set Device To Screen
If aReturn[5] == 1
   Set Printer To
   dbCommitAll()
   OurSpool(WNREL)
EndIf
MS_FLUSH()

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Metodo    ³  MNT935Aba  ³Autor³ Marcos Wagner Junior ³ Data ³26/04/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Query que busca os dados de Abastecimentos.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTC935                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MNT935Aba(lCarrDados)

ProcRegua(1)

cAliasQry := GetNextAlias()
cQueryAba := " SELECT TQN.TQN_FROTA, TQN.TQN_CCUSTO, TQN.TQN_FILIAL, TQN.TQN_VALTOT, ST9.T9_CODFAMI, "
cQueryAba += "        ST9.T9_NOME, ST6.T6_NOME, TQN.TQN_DTABAS, TQN.TQN_HRABAS, SI3.I3_DESC "
cQueryAba += " FROM " + RetSqlName("TQN")+" TQN "
cQueryAba += " 	 JOIN " + RetSQLName("ST9") + " ST9 ON TQN.TQN_FROTA = ST9.T9_CODBEM "

//JOIN Bem
If NGSX2MODO("TQN") == NGSX2MODO("ST9")
	cQueryAba += " AND TQN.TQN_FILIAL = ST9.T9_FILIAL "
Else
	cQueryAba += " AND ST9.T9_FILIAL = '"+xFilial("ST9")+"'"
EndIf
cQueryAba += " AND ST9.D_E_L_E_T_ <> '*' "

//JOIN Familia
cQueryAba += "	JOIN " + RetSQLName("ST6") + " ST6 ON ST9.T9_CODFAMI = ST6.T6_CODFAMI "
If NGSX2MODO("ST9") == NGSX2MODO("ST6")
	cQueryAba += " AND ST9.T9_FILIAL = ST6.T6_FILIAL "
Else
	cQueryAba += " AND ST6.T6_FILIAL = '"+xFilial("ST6")+"'"
EndIf
cQueryAba += " AND ST6.D_E_L_E_T_ <> '*' "
cQueryAba += "	JOIN " + RetSQLName("SI3") + " SI3 ON ST9.T9_CCUSTO = SI3.I3_CUSTO "

//JOIN Centro de Custo
If NGSX2MODO("ST9") == NGSX2MODO("SI3")
	cQueryAba += " AND ST9.T9_FILIAL = SI3.I3_FILIAL "
Else
	cQueryAba += " AND SI3.I3_FILIAL = '"+xFilial("SI3")+"'"
EndIf
cQueryAba += " AND SI3.D_E_L_E_T_ <> '*' "

If !Empty(dDtI5) .AND. !Empty(dDtF5)
	cQueryAba += " AND TQN.TQN_DTABAS >= '"+DTOS(dDtI5)+"'"
	cQueryAba += " AND TQN.TQN_DTABAS <= '"+DTOS(dDtF5)+"'"
Endif
cQueryAba += " WHERE TQN.D_E_L_E_T_ <> '*' "
cQueryAba += " ORDER BY TQN.TQN_DTABAS "
cQueryAba := ChangeQuery(cQueryAba)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQueryAba),cAliasQry, .F., .T.)
dbGoTop()
If !Eof()
	lTemOut := .t.
Endif

If !lCarrDados
	Return .t.
Endif

aSTLouSTT := {'(cAliasQry)->TQN_FROTA','','','(cAliasQry)->TQN_CCUSTO',;
					'','','','',;
					'(cAliasQry)->TQN_FILIAL','','(cAliasQry)->TQN_VALTOT','(cAliasQry)->T9_CODFAMI',;
					'(cAliasQry)->T9_NOME','(cAliasQry)->T6_NOME','','',;
					'','','(cAliasQry)->TQN_DTABAS','',;
					'','','(cAliasQry)->TQN_HRABAS','(cAliasQry)->TQN_FROTA+(cAliasQry)->TQN_DTABAS+(cAliasQry)->TQN_HRABAS',;
					'','','(cAliasQry)->I3_DESC','',;
					'',''}

ChamaLeft('ABA',"ABASTECIMENTO")

(cAliasQry)->(dbCloseArea())

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Metodo    ³  MNT935Sin  ³Autor³ Marcos Wagner Junior ³ Data ³26/04/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Query que busca os dados de Sinistros.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTC935                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MNT935Sin(lCarrDados)

ProcRegua(1)

cAliasQry := GetNextAlias()
cQuerySin := " SELECT TRH.TRH_FILIAL, TRH.TRH_NUMSIN, TRH.TRH_VALGUI, TRH.TRH_VALDAN, ST9.T9_CODFAMI, ST9.T9_NOME, "
cQuerySin += "        TRH.TRH_CODBEM, ST6.T6_NOME, ST9.T9_CCUSTO, TRH.TRH_DTACID, TRH.TRH_HRACID, SI3.I3_DESC, "
cQuerySin += " (SELECT SUM(TRK.TRK_VALAVA - TRK.TRK_VALREC) "
cQuerySin += " 	 FROM " + RetSQLName("TRK") + " TRK WHERE TRH.TRH_NUMSIN = TRK.TRK_NUMSIN "
If NGSX2MODO("TRH") == NGSX2MODO("TRK")
	cQuerySin += " AND TRH.TRH_FILIAL = TRK.TRK_FILIAL "
Else
	cQuerySin += " AND TRK.TRK_FILIAL = '"+xFilial("TRK")+"'"
EndIf
cQuerySin += " AND TRK.D_E_L_E_T_ <> '*') AS TRKVALOR, "
cQuerySin += " (SELECT SUM(TRO.TRO_VALPRE) "
cQuerySin += " 	 FROM " + RetSQLName("TRO") + " TRO WHERE TRH.TRH_NUMSIN = TRO.TRO_NUMSIN "
If NGSX2MODO("TRH") == NGSX2MODO("TRO")
	cQuerySin += " AND TRH.TRH_FILIAL = TRO.TRO_FILIAL "
Else
	cQuerySin += " AND TRO.TRO_FILIAL = '"+xFilial("TRO")+"'"
EndIf
cQuerySin += " AND TRO.D_E_L_E_T_ <> '*') AS TROVALOR, "
cQuerySin += " (SELECT SUM(TRL.TRL_VALPRE) "
cQuerySin += " 	 FROM " + RetSQLName("TRL") + " TRL WHERE TRH.TRH_NUMSIN = TRL.TRL_NUMSIN "
If NGSX2MODO("TRH") == NGSX2MODO("TRL")
	cQuerySin += " AND TRH.TRH_FILIAL = TRL.TRL_FILIAL "
Else
	cQuerySin += " AND TRL.TRL_FILIAL = '"+xFilial("TRL")+"'"
EndIf
cQuerySin += " AND TRL.D_E_L_E_T_ <> '*') AS TRLVALOR, "
cQuerySin += " (SELECT SUM(TRM.TRM_VALVIT) "
cQuerySin += " 	 FROM " + RetSQLName("TRM") + " TRM WHERE TRH.TRH_NUMSIN = TRM.TRM_NUMSIN "
If NGSX2MODO("TRH") == NGSX2MODO("TRM")
	cQuerySin += " AND TRH.TRH_FILIAL = TRM.TRM_FILIAL "
Else
	cQuerySin += " AND TRM.TRM_FILIAL = '"+xFilial("TRM")+"'"
EndIf
cQuerySin += " AND TRM.D_E_L_E_T_ <> '*') AS TRMVALOR, "
cQuerySin += " (SELECT SUM(TRV.TRV_VALRES) "
cQuerySin += " 	 FROM " + RetSQLName("TRV") + " TRV WHERE TRH.TRH_NUMSIN = TRV.TRV_NUMSIN "
If NGSX2MODO("TRH") == NGSX2MODO("TRV")
	cQuerySin += " AND TRH.TRH_FILIAL = TRV.TRV_FILIAL "
Else
	cQuerySin += " AND TRV.TRV_FILIAL = '"+xFilial("TRV")+"'"
EndIf
cQuerySin += " AND TRV.D_E_L_E_T_ <> '*') AS TRVVALOR, "
cQuerySin += " (SELECT SUM(STL.TL_CUSTO) "
cQuerySin += " 	 FROM " + RetSQLName("STL") + " STL, " + RetSQLName("STJ") + " STJ "
cQuerySin += "     WHERE STL.TL_ORDEM = STJ.TJ_ORDEM AND STL.TL_PLANO = STJ.TJ_PLANO AND STL.TL_FILIAL = STJ.TJ_FILIAL "
cQuerySin += " AND STJ.TJ_ORDEM||STJ.TJ_PLANO = "
cQuerySin += " (SELECT TRT.TRT_NUMOS||TRT.TRT_PLANO FROM " + RetSQLName("TRT") + " TRT WHERE TRT.TRT_NUMSIN = TRH.TRH_NUMSIN AND TRT.D_E_L_E_T_ <> '*' "
If NGSX2MODO("TRH") == NGSX2MODO("TRT")
	cQuerySin += " AND TRH.TRH_FILIAL = TRT.TRT_FILIAL) "
Else
	cQuerySin += " AND TRT.TRT_FILIAL = '"+xFilial("TRT")+"')"
EndIf
cQuerySin += " AND STL.D_E_L_E_T_ <> '*') AS STLVALOR  "
cQuerySin += " FROM " + RetSqlName("TRH")+" TRH "

//JOIN Bem
cQuerySin += " 	 JOIN " + RetSQLName("ST9") + " ST9 ON TRH.TRH_CODBEM = ST9.T9_CODBEM "
If NGSX2MODO("TRH") == NGSX2MODO("ST9")
	cQuerySin += " AND TRH.TRH_FILIAL = ST9.T9_FILIAL "
Else
	cQuerySin += " AND ST9.T9_FILIAL = '"+xFilial("ST9")+"'"
EndIf
cQuerySin += " AND ST9.D_E_L_E_T_ <> '*' "

//JOIN Familia
cQuerySin += "	JOIN " + RetSQLName("ST6") + " ST6 ON ST9.T9_CODFAMI = ST6.T6_CODFAMI "
If NGSX2MODO("ST9") == NGSX2MODO("ST6")
	cQuerySin += " AND ST9.T9_FILIAL = ST6.T6_FILIAL "
Else
	cQuerySin += " AND ST6.T6_FILIAL = '"+xFilial("ST6")+"'"
EndIf
cQuerySin += " AND ST6.D_E_L_E_T_ <> '*' "

//JOIN Centro de Custo
cQuerySin += "	JOIN " + RetSQLName("SI3") + " SI3 ON ST9.T9_CCUSTO = SI3.I3_CUSTO "
If NGSX2MODO("ST9") == NGSX2MODO("SI3")
	cQuerySin += " AND ST9.T9_FILIAL = SI3.I3_FILIAL "
Else
	cQuerySin += " AND SI3.I3_FILIAL = '"+xFilial("SI3")+"'"
EndIf
cQuerySin += " AND SI3.D_E_L_E_T_ <> '*' "
If !Empty(dDtI2) .AND. !Empty(dDtF2)
	cQuerySin += " AND TRH.TRH_DTACID >= '"+DTOS(dDtI2)+"'"
	cQuerySin += " AND TRH.TRH_DTACID <= '"+DTOS(dDtF2)+"'"
Endif
cQuerySin += " WHERE TRH.D_E_L_E_T_ <> '*' "
//cQuerySin += " ORDER BY STJ.TJ_ORDEM, STL.TL_SEQRELA "
cQuerySin := ChangeQuery(cQuerySin)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuerySin),cAliasQry, .F., .T.)
dbGoTop()
While !Eof()
	If (cAliasQry)->TRH_VALGUI+(cAliasQry)->TRH_VALDAN+(cAliasQry)->TROVALOR+(cAliasQry)->TRLVALOR+(cAliasQry)->TRMVALOR-(cAliasQry)->TRVVALOR+(cAliasQry)->STLVALOR > 0
		lTemOut := .t.
		Exit
	EndIf
	dbSkip()
EndDo

If !lCarrDados
	Return .t.
Endif

aSTLouSTT := {'(cAliasQry)->TRH_CODBEM','','','(cAliasQry)->T9_CCUSTO',;
					'','','','',;
					'(cAliasQry)->TRH_FILIAL','',;
					'(cAliasQry)->TRH_VALGUI+(cAliasQry)->TRH_VALDAN+(cAliasQry)->TROVALOR+(cAliasQry)->TRLVALOR+(cAliasQry)->TRMVALOR-(cAliasQry)->TRVVALOR+(cAliasQry)->STLVALOR',;
					'(cAliasQry)->T9_CODFAMI','(cAliasQry)->T9_NOME','(cAliasQry)->T6_NOME','','',;
					'','','(cAliasQry)->TRH_DTACID','',;
					'','','(cAliasQry)->TRH_HRACID','(cAliasQry)->TRH_NUMSIN',;
					'','','(cAliasQry)->I3_DESC','',;
					'',''}

ChamaLeft('SIN',"SINISTRO")

(cAliasQry)->(dbCloseArea())

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Metodo    ³  MNT935Mul  ³Autor³ Marcos Wagner Junior ³ Data ³26/04/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Query que busca os dados de Multas.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTC935                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MNT935Mul(lCarrDados)

Local lST9, lST6, lSI3
Local nX, nTRX := 0, nAllTRX := 0, nCustoTRX := 0, nAllCustoTRX := 0

ProcRegua(1)

For nX := If(lCarrDados,2,1) To 2
	
	If nX == 1
		lST9 := .F.
		lST6 := .F.
		lSI3 := .F.
	ElseIf nX == 2
		lST9 := aSCAN(aBoxDir,{|x| x[2] = '07' }) <> 0 
		lST6 := aSCAN(aBoxDir,{|x| x[2] = '06' }) <> 0 
		lSI3 := aSCAN(aBoxDir,{|x| x[2] = '10' }) <> 0 
	EndIf
	
	cAliasQry := GetNextAlias()
	cQueryMul := " SELECT TRX.TRX_FILIAL, TRX.TRX_VALPAG, TRX.TRX_CODBEM, TRX.TRX_DTVECI, TRX.TRX_RHINFR, TRX.TRX_MULTA, TRX.TRX_TPMULT, TRX.TRX_CCUSTO,TRX.TRX_VALOR,"
	If lST9 .And. lST6
		cQueryMul += "        ST6.T6_NOME,"
		cQueryMul += "        ST9.T9_NOME, ST9.T9_CODFAMI,"
	Else
		cQueryMul += "        '' AS T6_NOME,"
		cQueryMul += "        '' AS T9_NOME, '' AS T9_CODFAMI,"
	EndIf
	If lSI3
		cQueryMul += "        SI3.I3_DESC,"
	Else
		cQueryMul += "        '' AS I3_DESC,"
	EndIf
	cQueryMul := SubStr(cQueryMul,1,Len(cQueryMul)-1)
	cQueryMul += " FROM " + RetSqlName("TRX")+" TRX "
	
	//JOIN Bem
	If (lST9 .Or. lST6)
		cQueryMul += " JOIN " + RetSQLName("ST9") + " ST9 ON TRX.TRX_CODBEM = ST9.T9_CODBEM "
		If NGSX2MODO("TRX") == NGSX2MODO("ST9")
			cQueryMul += " AND TRX.TRX_FILIAL = ST9.T9_FILIAL "
		Else
			cQueryMul += " AND ST9.T9_FILIAL = '"+xFilial("ST9")+"'"
		EndIf
	EndIf
	
	If (lST9 .Or. lST6)
		//JOIN Familia '06'
		cQueryMul += "	JOIN " + RetSQLName("ST6") + " ST6 ON ST9.T9_CODFAMI = ST6.T6_CODFAMI "
		If NGSX2MODO("ST9") == NGSX2MODO("ST6")
			cQueryMul += " AND ST9.T9_FILIAL = ST6.T6_FILIAL "
		Else
			cQueryMul += " AND ST6.T6_FILIAL = '"+xFilial("ST6")+"'"
		EndIf
	EndIf
	
	//JOIN Centro de Custo '10'
	If lSI3
		cQueryMul += "	JOIN " + RetSQLName("SI3") + " SI3 ON TRX.TRX_CCUSTO = SI3.I3_CUSTO "
		If NGSX2MODO("TRX") == NGSX2MODO("SI3")
			cQueryMul += " AND TRX.TRX_FILIAL = SI3.I3_FILIAL "
		Else
			cQueryMul += " AND SI3.I3_FILIAL = '"+xFilial("SI3")+"'"
		EndIf
	EndIf
	
	cQueryMul += " WHERE "
	//cQueryMul += "     TRX.TRX_VALPAG > 0"
	cQueryMul += " TRX.D_E_L_E_T_ <> '*' "
	If lST9 .And. lST6
		cQueryMul += " AND ST9.D_E_L_E_T_ <> '*' "
		cQueryMul += " AND ST6.D_E_L_E_T_ <> '*' "
	EndIf
	If lSI3
		cQueryMul += " AND SI3.D_E_L_E_T_ <> '*' "
	EndIf
	If !Empty(dDtI3) .AND. !Empty(dDtF3)
		cQueryMul += " AND TRX.TRX_DTVECI >= '"+DTOS(dDtI3)+"'"
		cQueryMul += " AND TRX.TRX_DTVECI <= '"+DTOS(dDtF3)+"'"
	Endif
	
	cQueryMul := ChangeQuery(cQueryMul)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQueryMul),cAliasQry, .F., .T.)
	
	(cAliasQry)->(dbGoTop())
	While (cAliasQry)->(!Eof())
		If nX == 1
			nAllTRX++
			nAllCustoTRX += (cAliasQry)->TRX_VALPAG
		ElseIf nX == 2
			nTRX++
			nCustoTRX += (cAliasQry)->TRX_VALPAG
		EndIf
		(cAliasQry)->(dbSkip())
	EndDo
		
	If nX == 1
		(cAliasQry)->(dbCloseArea())
	ElseIf nX == 2 .And. !lCarrDados
		oBtnTRX:lVisible := .F.
		If (nAllTRX != nTRX)
			oBtnTRX:lVisible := .T.
			oBtnTRX:bAction := {|| MsgInfo(;
				STR0128+MV_SIMB1+" "+AllTrim(cValToChar(Transform(nAllCustoTRX-nCustoTRX,PesqPict("TRX","TRX_VALPAG"))))+;  //"Foi contabilizado o valor de "
				STR0129+cValToChar(nAllTRX-nTRX)+STR0130,STR0054)}  //" vinculado a "##" multa(s) sem relacionamento com nenhum centro de custo ou veículo da empresa."##"Multas"
		EndIf
	EndIf	
	
Next nX

dbGoTop()
If !Eof()
	lTemOut := .t.
Endif

If !lCarrDados
	Return .t.
Endif

aSTLouSTT := {'(cAliasQry)->TRX_CODBEM','','','(cAliasQry)->TRX_CCUSTO',;
					'','','','',;
					'(cAliasQry)->TRX_FILIAL','(cAliasQry)->TRX_VALOR','(cAliasQry)->TRX_VALPAG','(cAliasQry)->T9_CODFAMI',;
					'(cAliasQry)->T9_NOME','(cAliasQry)->T6_NOME','','',;
					'','','(cAliasQry)->TRX_DTVECI','',;
					'','','(cAliasQry)->TRX_RHINFR','(cAliasQry)->TRX_MULTA+(cAliasQry)->TRX_TPMULT',;
					'','','(cAliasQry)->I3_DESC','',;
					'',''}

ChamaLeft('MUL',"MULTA")

(cAliasQry)->(dbCloseArea())

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Metodo    ³  MNT935Doc  ³Autor³ Marcos Wagner Junior ³ Data ³26/04/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Query que busca os dados de Documentos.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTC935                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MNT935Doc(lCarrDados)

ProcRegua(1)

cAliasQry := GetNextAlias()
cQueryDoc := " SELECT TS1.TS1_FILIAL, ST6.T6_NOME, ST9.T9_NOME, ST9.T9_CODFAMI, ST9.T9_CCUSTO, TS1.TS1_VALOR, TS1.TS1_CODBEM, "
cQueryDoc += "        TS1.TS1_DTVENC, TS1.TS1_QTDPAR, TS1.TS1_DOCTO, TS0.TS0_NOMDOC, SI3.I3_DESC, TS1.TS1_VALPAG "
cQueryDoc += " FROM " + RetSqlName("TS1")+" TS1 "
cQueryDoc += " 	 JOIN " + RetSQLName("TS0") + " TS0 ON TS1.TS1_DOCTO = TS0.TS0_DOCTO "
If NGSX2MODO("TS1") == NGSX2MODO("TS0")
	cQueryDoc += " AND TS1.TS1_FILIAL = TS0.TS0_FILIAL "
Else
	cQueryDoc += " AND TS0.TS0_FILIAL = '"+xFilial("TS0")+"'"
EndIf
cQueryDoc += " AND TS0.D_E_L_E_T_ <> '*' "
cQueryDoc += " 	 JOIN " + RetSQLName("ST9") + " ST9 ON TS1.TS1_CODBEM = ST9.T9_CODBEM "
If NGSX2MODO("TS1") == NGSX2MODO("ST9")
	cQueryDoc += " AND TS1.TS1_FILIAL = ST9.T9_FILIAL "
Else
	cQueryDoc += " AND ST9.T9_FILIAL = '"+xFilial("ST9")+"'"
EndIf
cQueryDoc += " AND ST9.D_E_L_E_T_ <> '*' "
cQueryDoc += "	JOIN " + RetSQLName("ST6") + " ST6 ON ST9.T9_CODFAMI = ST6.T6_CODFAMI "
If NGSX2MODO("ST9") == NGSX2MODO("ST6")
	cQueryDoc += " AND ST9.T9_FILIAL = ST6.T6_FILIAL "
Else
	cQueryDoc += " AND ST6.T6_FILIAL = '"+xFilial("ST6")+"'"
EndIf
cQueryDoc += " AND ST6.D_E_L_E_T_ <> '*' "
cQueryDoc += "	JOIN " + RetSQLName("SI3") + " SI3 ON ST9.T9_CCUSTO = SI3.I3_CUSTO "
If NGSX2MODO("ST9") == NGSX2MODO("SI3")
	cQueryDoc += " AND ST9.T9_FILIAL = SI3.I3_FILIAL "
Else
	cQueryDoc += " AND SI3.I3_FILIAL = '"+xFilial("SI3")+"'"
EndIf
cQueryDoc += " AND SI3.D_E_L_E_T_ <> '*' "
If !Empty(dDtI4) .AND. !Empty(dDtF4)
	cQueryDoc += " AND TS1.TS1_DTVENC >= '"+DTOS(dDtI4)+"'"
	cQueryDoc += " AND TS1.TS1_DTVENC <= '"+DTOS(dDtF4)+"'"
Endif
cQueryDoc += " WHERE TS1.D_E_L_E_T_ <> '*' "
cQueryDoc := ChangeQuery(cQueryDoc)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQueryDoc),cAliasQry, .F., .T.)
dbGoTop()
If !Eof()
	lTemOut := .t.
Endif

If !lCarrDados
	Return .t.
Endif

aSTLouSTT := {'(cAliasQry)->TS1_CODBEM','','','(cAliasQry)->T9_CCUSTO',;
					'','','','',;
					'(cAliasQry)->TS1_FILIAL','(cAliasQry)->TS1_VALOR','(cAliasQry)->TS1_VALPAG','(cAliasQry)->T9_CODFAMI',;
					'(cAliasQry)->T9_NOME','(cAliasQry)->T6_NOME','','',;
					'','','(cAliasQry)->TS1_DTVENC','(cAliasQry)->TS1_QTDPAR',;
					'(cAliasQry)->TS1_DOCTO','(cAliasQry)->TS0_NOMDOC','','(cAliasQry)->TS1_CODBEM+(cAliasQry)->TS1_DOCTO+(cAliasQry)->TS1_DTVENC',;
					'','','(cAliasQry)->I3_DESC','',;
					'',''}
ChamaLeft('DOC',"DOCUMENTO")

(cAliasQry)->(dbCloseArea())

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Metodo    ³  MNC935PAR  ³Autor³ Marcos Wagner Junior ³ Data ³12/05/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Define a ordem a ser seguida na arvore                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTC935                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MNC935PAR()
Local nI

If !MNC935TOK()
	Return .f.
Endif

For nI := 1 to Len(aBoxDir)
	dbSelectArea("SX1")
	dbSetOrder(01)
	If dbSeek(cPERG+StrZero(nI,2))
		RecLock("SX1",.f.)	
		SX1->X1_CNT01 := aBoxDir[nI][2]
		SX1->(MsUnlock())
	Endif
Next
dbSelectArea("SX1")
dbSetOrder(01)
If dbSeek(cPERG+StrZero(nI,2))
	While !Eof() .AND. SX1->X1_GRUPO == cPerg
		RecLock("SX1",.f.)	
		SX1->X1_CNT01 := Space(Len(SX1->X1_CNT01))
		SX1->(MsUnlock())	
		dbSkip()
	End
Endif

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Metodo    ³  MNC935TOK  ³Autor³ Marcos Wagner Junior ³ Data ³12/05/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida se a ordem dos niveis esta correta                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTC935                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MNC935TOK()

If Empty(aBoxDir[oBoxDir:nAt,1])
   MsgInfo(STR0057,STR0033) //"Pelo menos um nível deverá ser informado."###"ATENÇÃO"
   Return .f.
Endif

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Metodo    ³  MNC935ESQ  ³Autor³ Marcos Wagner Junior ³ Data ³12/05/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Joga da esquerda pra direita                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTC935                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MNC935ESQ()
Local nI

If !Empty(aBoxDir[1][1])
	For nI := 1 to Len(aBoxDir)
		nPos := aSCAN(aNaoPode,{|x| x[1]+x[2] = aBoxEsq[oBoxEsq:nAt][2]+aBoxDir[nI][2]})
		If nPos > 0
		   MsgInfo(STR0058+" '" + aBoxEsq[oBoxEsq:nAt][1] + "' "+STR0059+" '"+aNaoPode[nPos][3],STR0033) //"O nível"###"não poderá ficar abaixo do nível"##"ATENÇÃO"
			Return .f.
		Endif
	Next
Endif

If Empty(aBoxDir[1][1])
	aBoxDir := {}
Endif
aAdd( aBoxDir,aBoxEsq[oBoxEsq:nAt])
oBoxDir:SetArray( aBoxDir )
oBoxDir:bLine:= bBoxDir

aDel( aBoxEsq,oBoxEsq:nAt)
aSize( aBoxEsq, Len( aBoxEsq )-1)
If Len( aBoxEsq ) > 0
	oBoxEsq:SetArray( aBoxEsq )
	oBoxEsq:bLine:= bBoxEsq
Else
	aAdd( aBoxEsq , {"","",0,""} )
	oBoxEsq:bLine:= bBoxEsq
Endif

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Metodo    ³  MNC935DIR  ³Autor³ Marcos Wagner Junior ³ Data ³12/05/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Joga da direita pra esquerda                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTC935                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MNC935DIR()

If Empty(aBoxEsq[1][1])
	aBoxEsq := {}
Endif
aAdd( aBoxEsq,aBoxDir[oBoxDir:nAt])
oBoxEsq:SetArray( aBoxEsq )
oBoxEsq:bLine:= bBoxEsq

aDel( aBoxDir,oBoxDir:nAt)
aSize( aBoxDir, Len( aBoxDir )-1)
If Len( aBoxDir ) > 0
	oBoxDir:SetArray( aBoxDir )
	oBoxDir:bLine:= bBoxDir
Else
	aAdd( aBoxDir , {"","",0,"",""} )
	oBoxDir:bLine:= bBoxDir
Endif

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Metodo    ³ MNTC935SX1  ³Autor³ Marcos Wagner Junior ³ Data ³12/05/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria SX1 e alimenta os listbox                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MNTC935                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MNTC935SX1()
	
	dbSelectArea("SX1")
	dbSetOrder(01)
	If !dbSeek(cPERG+Space(Len(SX1->X1_GRUPO)-6)+"01")
		aPerg := {}
		aAdd(aPerg, {STR0117+" 1","C",02,0,'',"","G"}) //"Nível"
		aAdd(aPerg, {STR0117+" 2","C",02,0,'',"","G"}) //"Nível"
		aAdd(aPerg, {STR0117+" 3","C",02,0,'',"","G"}) //"Nível"
		aAdd(aPerg, {STR0117+" 4","C",02,0,'',"","G"}) //"Nível"
		aAdd(aPerg, {STR0117+" 5","C",02,0,'',"","G"}) //"Nível"
		aAdd(aPerg, {STR0117+" 5","C",02,0,'',"","G"}) //"Nível"
		aAdd(aPerg, {STR0117+" 6","C",02,0,'',"","G"}) //"Nível"
		aAdd(aPerg, {STR0117+" 7","C",02,0,'',"","G"}) //"Nível"
		aAdd(aPerg, {STR0117+" 8","C",02,0,'',"","G"}) //"Nível"
		aAdd(aPerg, {STR0117+" 9","C",02,0,'',"","G"}) //"Nível"
		
		NgChkSx1(cPERG,aPerg)
		
		NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"01"+'.',STR0060+"1"+STR0061,.T.) //"Informe qual será o"###"o nível da árvore."
		NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"02"+'.',STR0060+"2"+STR0061,.T.) //"Informe qual será o"###"o nível da árvore."
		NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"03"+'.',STR0060+"3"+STR0061,.T.) //"Informe qual será o"###"o nível da árvore."
		NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"04"+'.',STR0060+"4"+STR0061,.T.) //"Informe qual será o"###"o nível da árvore."
		NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"05"+'.',STR0060+"5"+STR0061,.T.) //"Informe qual será o"###"o nível da árvore."
		NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"06"+'.',STR0060+"6"+STR0061,.T.) //"Informe qual será o"###"o nível da árvore."
		NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"07"+'.',STR0060+"7"+STR0061,.T.) //"Informe qual será o"###"o nível da árvore."
		NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"08"+'.',STR0060+"8"+STR0061,.T.) //"Informe qual será o"###"o nível da árvore."
		NgHelp('.'+cPerg+Space(Len(SX1->X1_GRUPO)-Len(cPerg))+"09"+'.',STR0060+"9"+STR0061,.T.) //"Informe qual será o"###"o nível da árvore."
		
	EndIf
	
	If lGFrota
		aAdd( aBoxEsq , { STR0062, "01", 3,'cDIVISAO'  ,'DIV'}) //"Componente de Custo"
	EndIf
	aAdd( aBoxEsq , { STR0003, "02", Len(STJ->TJ_FILIAL)  ,'cTJFILIAL' ,'FIL'}) //"Filial"
	aAdd( aBoxEsq , { STR0004, "03", Len(STJ->TJ_CODAREA) ,'cTJCODAREA','STD'}) //"Área"
	aAdd( aBoxEsq , { STR0063, "04", Len(STJ->TJ_TIPO)    ,'cTJTIPO'   ,'STE'}) //"Tipo MNT"
	aAdd( aBoxEsq , { STR0006, "05", Len(STJ->TJ_SERVICO) ,'cTJSERVICO','ST4'}) //"Serviço"
	aAdd( aBoxEsq , { STR0007, "06", Len(ST9->T9_CODFAMI) ,'cT9CODFAMI','ST6'}) //"Família"
	aAdd( aBoxEsq , { STR0008, "07", Len(STJ->TJ_CODBEM)  ,'cT9CODBEM' ,'ST9'}) //"Bem"
	aAdd( aBoxEsq , { STR0064, "09", Len(ST5->T5_DESCRIC) ,'cT5TAREFA' ,'ST5'}) //"Tarefa"
	aAdd( aBoxEsq , { STR0065, "10", Len(ST9->T9_CCUSTO)  ,'cT9CCUSTO' ,'SI3'}) //"Centro De Custo"
	aAdd( aBoxEsq , { STR0066, "11", Len(STL->TL_TIPOREG) ,'cTIPOINSUM','TIN'}) //"Tipo de Insumo"
	
	If lGFrota
		aAdd(aNaoPode,{"01","03",STR0004})     			//"Componente de Custo" ### "Área" //"Área"
		aAdd(aNaoPode,{"01","04",STR0063}) 			//"Componente de Custo" ### "Tipo MNT" //"Tipo MNT"
		aAdd(aNaoPode,{"01","05",STR0006})  			//"Componente de Custo" ### "Serviço" //"Serviço"
		aAdd(aNaoPode,{"01","09",STR0064})   			//"Componente de Custo" ### "Tarefa" //"Tarefa"
		aAdd(aNaoPode,{"01","11",STR0066})  //"Componente de Custo" ### "Tipo de Insumo" //"Tipo de Insumo"
	EndIf
	aAdd(aNaoPode,{"06","07",STR0008})      //"Família"  ### "Bem" //"Bem"
	
	//Carrega a relacao dos niveis
	dbSelectArea("SX1")
	dbSetOrder(01)
	dbSeek(cPERG+"01")
	If !Empty(SX1->X1_CNT01)
		While !Eof() .AND. SX1->X1_GRUPO == cPerg
			If !Empty(SX1->X1_CNT01)
				
				nPos := aSCAN(aBoxEsq,{|x| x[2] = AllTrim(SX1->X1_CNT01)})
				If nPos > 0
					aAdd( aBoxDir , {aBoxEsq[nPos][1],aBoxEsq[nPos][2],aBoxEsq[nPos][3],aBoxEsq[nPos][4],aBoxEsq[nPos][5]} )
	
					aDel( aBoxEsq,nPos)
					aSize( aBoxEsq, Len( aBoxEsq )-1)
					If Len(aBoxEsq) == 0
						aAdd( aBoxEsq , {"","",0,""} )
					Endif
				Endif
			Else
				Exit
			Endif
			dbSkip()
		End
	Endif
	
	If Empty(aBoxDir)
		aAdd( aBoxDir , {"","",0,"",""} )
	EndIf
	
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Metodo    ³ MNTC935SX1  ³Autor³ Marcos Wagner Junior ³ Data ³12/05/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Chama a funcao para alimentar a arvore                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTC935                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ChamaLeft(cDiv,cDesDiv)
Local nI, nAdd := 0
Private lAdicionou := .f.

cChavePai := ''
lNivel1 := .t.

If aSCAN(aBoxDir,{|x| x[2] = '01' }) == 0
	MNC935ARR()
Else
	nPosFrota := 1
Endif

If nPosFrota == 0 //Senao tiver nenhum nivel de Frota (Filial, Bem, Familia, Componente de Custo), nao mostra
	lMsgLeft := .T.
	Return .t.
Endif

If cDiv == 'DOC'
	lAdicionou := .t.
	aAdd( aBoxDir , { STR0067, "08", 6, 'cDOCUMENTO', 'TS1'} ) //"Documento"
	nAdd++
ElseIf cDiv == 'ABA'
	lAdicionou := .t.
	aAdd( aBoxDir , { STR0068, "08", 7,'cMESANO', 'MEA'} ) //"Mes/Ano"
	nAdd++
	aAdd( aBoxDir , { STR0069, "08", 13,'dDATATAB+cHORATAB', 'TQN'} ) //"Abastecimento"
	nAdd++
ElseIf cDiv == 'SIN'
	lAdicionou := .t.
	aAdd( aBoxDir , { STR0070, "08", 13,'dDATATAB+cHORATAB', 'TRH'} ) //"Sinistro"
	nAdd++
ElseIf cDiv == 'MUL'
	lAdicionou := .t.
	aAdd( aBoxDir , { STR0071, "08", 13,'dDATATAB+cHORATAB', 'TRX'} ) //"Multa"
	nAdd++
Endif

For nI := 1 to Len(aBoxDir)
	If aBoxDir[nI][2] $ ('01/02/06/07/08/10')
		IncProc()
		MontaTree(nI,lNivel1,cDiv,cDesDiv,aBoxDir[nI][5],1)
		lNivel1 := .f.
	Endif
Next

If lAdicionou
	If nDiv <> 0
		aDel( aBoxDir,nDiv)
		aSize( aBoxDir, Len( aBoxDir )-1)
	Endif

	For nI := 1 to nAdd
		aDel( aBoxDir,Len(aBoxDir))
	Next
	aSize( aBoxDir, Len( aBoxDir )-nAdd)
Endif

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Metodo    ³  MNC935ARR  ³Autor³ Marcos Wagner Junior ³ Data ³26/04/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTC935                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MNC935ARR()
Local nI
nPosFrota := 0
nPosPadrao := 0
nDiv := 0

If !lGFrota
	Return .t.
Endif

If aSCAN(aBoxDir,{|x| x[2] = '01' }) == 0
	nPosFrota := aSCAN(aBoxDir,{|x| x[2] $ '02/06/07' })
	For nI := 1 to Len(aBoxDir)
		nPosPadrao := aSCAN(aBoxDir,{|x| !x[2] $ '02/06/07' })
		If nPosPadrao <> 0
			Exit
		Endif
	Next

	If nPosPadrao <> 0 .AND. nPosFrota <> 0
		nDiv := IIF(nPosPadrao < nPosFrota,nPosPadrao,nPosFrota+1)
	ElseIf nPosPadrao == 0
//		Return .t.
	ElseIf nPosFrota  == 0
		Return .t.
	Endif

	If nDiv == 0
		nDiv := Len(aBoxDir)+1
	Endif

	lAdicionou := .t.
	aSize( aBoxDir, Len( aBoxDir )+1)
	aIns(aBoxDir,nDiv)

	aBoxDir[nDiv] := {,,,,}
	aBoxDir[nDiv][1] := STR0062 //"Componente de Custo"
	aBoxDir[nDiv][2] := "01"
	aBoxDir[nDiv][3] := 3
	aBoxDir[nDiv][4] := 'cDIVISAO'
	aBoxDir[nDiv][5] := 'DIV'
Endif

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Metodo    ³  MNC935NIV  ³Autor³ Marcos Wagner Junior ³ Data ³26/04/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna a descricao do nivel                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTC935                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MNC935NIV(_cTabela)
Local cDescNivel := ""

If _cTabela == 'DIV'
	cDescNivel := STR0062 //"Componente de Custo"
ElseIf _cTabela == 'ST9'
	cDescNivel := STR0008 //"Bem"
ElseIf _cTabela == 'ST6'
	cDescNivel := STR0007 //"Família"
ElseIf _cTabela == 'TRX'
	cDescNivel := STR0054 //"Multas"
ElseIf _cTabela == 'TS1'
	cDescNivel := STR0055 //"Documentos"
ElseIf _cTabela == 'TRH'
	cDescNivel := STR0053 //"Sinistros"
ElseIf _cTabela == 'TQN'
	cDescNivel := STR0051 //"Abastecimentos"
ElseIf _cTabela == 'FIL'
	cDescNivel := STR0003 //"Filial"
ElseIf _cTabela == 'MEA'
	cDescNivel := STR0072 //"Período"
ElseIf _cTabela == 'SI3'
	cDescNivel := STR0073 //"Centros de Custo"
ElseIf _cTabela == 'ST5'
	cDescNivel := STR0064 //"Tarefa"
ElseIf _cTabela == 'TIN'
	cDescNivel := STR0066 //"Tipo de Insumo"
Else
	If _cTabela == 'SM0'
		cDescNivel := STR0074 //"Empresa"
	ElseIf _cTabela == 'STD'
		cDescNivel := STR0004 //"Área"
	ElseIf _cTabela == 'STE'
		cDescNivel := STR0005 //"Tipo"
	ElseIf _cTabela == 'ST4'
		cDescNivel := STR0006 //"Serviço"
	ElseIf _cTabela == 'STJ'
		cDescNivel := STR0075 //"Ordem de Serviço"
	EndIf
Endif

Return cDescNivel

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Metodo    ³ ShowLegend  ³Autor³ Marcos Wagner Junior ³ Data ³28/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Monta a tela de legenda                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTC935                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ShowLegend()
	Local oDlgLegend
	Local nSumX := 0
	
	Define MsDialog oDlgLegend From 06,6 To If(lGFrota,508,278),475 Title OemToAnsi(STR0018) Pixel //"Legenda"
	
	oGrpGeral := TGroup():New( 002,005,042,230,STR0076,oDlgLegend,CLR_BLACK,CLR_WHITE,.T.,.F. ) //"Geral:"
	@ 010,010 Bitmap oLgnd1 Resource "Folder10" Size 25,25 Pixel Of oGrpGeral Noborder When .F.
	@ 013,030 Say OemToAnsi(STR0003) Of oGrpGeral Pixel	 //"Filial"
	@ 010,120 Bitmap oLgnd1 Resource 'NG_ICO_FAMILIA' Size 25,25 Pixel Of oGrpGeral Noborder When .F.
	@ 013,140 Say OemToAnsi(STR0007) Of oGrpGeral Pixel	 //"Família"
	@ 024,010 Bitmap oLgnd1 Resource 'ENGRENAGEM' Size 25,25 Pixel Of oGrpGeral Noborder When .F.
	@ 027,030 Say OemToAnsi(STR0008) Of oGrpGeral Pixel //"Bem"
	@ 026,120 Bitmap oLgnd1 Resource 'NG_ICO_CCUSTO' Size 25,25 Pixel Of oGrpGeral Noborder When .F.
	@ 028,140 Say OemToAnsi(STR0065) Of oGrpGeral Pixel	 //"Centro de Custo"
	
	oGrpOficin := TGroup():New( 043,005,If(lGFrota,139,125),230,STR0045+":",oDlgLegend,CLR_BLACK,CLR_WHITE,.T.,.F. )  //"Oficina"
	If lGFrota
		@ 051,010 Bitmap oLgnd1 Resource 'NG_ICO_OFICINA' Size 25,25 Pixel Of oGrpOficin Noborder When .F.
		@ 054,030 Say OemToAnsi(STR0077) Of oGrpOficin Pixel //"Grupo Oficina"
		@ 051,120 Bitmap oLgnd1 Resource 'NG_ICO_PNEU1' Size 25,25 Pixel Of oGrpOficin Noborder When .F.
		@ 054,140 Say OemToAnsi(STR0078) Of oGrpOficin Pixel //"Grupo Pneus"
		nSumX := 14
	EndIf
	@ 051+nSumX,010 Bitmap oLgnd1 Resource 'NG_ICO_AREAMNT' Size 25,25 Pixel Of oGrpOficin Noborder When .F.
	@ 054+nSumX,030 Say OemToAnsi(STR0079) Of oGrpOficin Pixel //"Área Mnt"
	@ 051+nSumX,120 Bitmap oLgnd1 Resource 'NG_ICO_TIPOSERVICO' Size 25,25 Pixel Of oGrpOficin Noborder When .F.
	@ 054+nSumX,140 Say OemToAnsi(STR0063) Of oGrpOficin Pixel //"Tipo Mnt"
	@ 065+nSumX,010 Bitmap oLgnd1 Resource 'NG_ICO_IOSCOM' Size 25,25 Pixel Of oGrpOficin Noborder When .F.
	@ 068+nSumX,030 Say OemToAnsi(STR0011) Of oGrpOficin Pixel //"Corretiva"
	@ 065+nSumX,120 Bitmap oLgnd1 Resource 'NG_ICO_IOSPRM' Size 25,25 Pixel Of oGrpOficin Noborder When .F.
	@ 068+nSumX,140 Say OemToAnsi(STR0010) Of oGrpOficin Pixel //"Preventiva"
	@ 079+nSumX,010 Bitmap oLgnd1 Resource 'NG_ICO_TAREFA' Size 25,25 Pixel Of oGrpOficin Noborder When .F.
	@ 082+nSumX,030 Say OemToAnsi(STR0064) Of oGrpOficin Pixel //"Tarefa"
	@ 079+nSumX,120 Bitmap oLgnd1 Resource 'NG_TREE_ESPECIALIDADE01' Size 25,25 Pixel Of oGrpOficin Noborder When .F.
	@ 082+nSumX,140 Say OemToAnsi(STR0036) Of oGrpOficin Pixel //82 85     101 127       109 112 //"Especialidade"
	@ 093+nSumX,010 Bitmap oLgnd1 Resource 'NG_TREE_FERRAMENTA01' Size 25,25 Pixel Of oGrpOficin Noborder When .F.
	@ 096+nSumX,030 Say OemToAnsi(STR0049) Of oGrpOficin Pixel //"Ferramenta"
	@ 093+nSumX,120 Bitmap oLgnd1 Resource 'NG_TREE_PRODUTO01' Size 25,25 Pixel Of oGrpOficin Noborder When .F.
	@ 096+nSumX,140 Say OemToAnsi(STR0038) Of oGrpOficin Pixel //82 85     101 127       109 112 //"Produto"
	@ 107+nSumX,010 Bitmap oLgnd1 Resource 'NG_TREE_FUNCIONARIO01' Size 25,25 Pixel Of oGrpOficin Noborder When .F.
	@ 110+nSumX,030 Say OemToAnsi(STR0080) Of oGrpOficin Pixel //"Funcionário"
	@ 107+nSumX,120 Bitmap oLgnd1 Resource 'NG_TREE_TERCEIROS01' Size 25,25 Pixel Of oGrpOficin Noborder When .F.
	@ 110+nSumX,140 Say OemToAnsi(STR0081) Of oGrpOficin Pixel //82 85     101 127       109 112 //"Terceiros"
	
	If lGFrota
		oGrpAbaste := TGroup():New( 140,005,166,230,STR0069+":",oDlgLegend,CLR_BLACK,CLR_WHITE,.T.,.F. )  //"Abastecimento"
		@ 148,010 Bitmap oLgnd1 Resource 'NG_ICO_ABAST1' Size 25,25 Pixel Of oGrpAbaste Noborder When .F.
		@ 151,030 Say OemToAnsi(STR0082) Of oGrpAbaste Pixel //"Grupo"
		@ 148,120 Bitmap oLgnd1 Resource 'NG_ICO_ABASTDET' Size 25,25 Pixel Of oGrpAbaste Noborder When .F.
		@ 151,140 Say OemToAnsi(STR0083) Of oGrpAbaste Pixel //"Mês/Ano"
		
		oGrpSinist := TGroup():New( 167,005,193,230,STR0070+":",oDlgLegend,CLR_BLACK,CLR_WHITE,.T.,.F. )  //"Sinistro"
		@ 175,010 Bitmap oLgnd1 Resource 'NG_ICO_SINISTRO2' Size 25,25 Pixel Of oGrpSinist Noborder When .F.
		@ 178,030 Say OemToAnsi(STR0082) Of oGrpSinist Pixel //"Grupo"
		@ 175,120 Bitmap oLgnd1 Resource 'NG_ICO_SINISTRODET' Size 25,25 Pixel Of oGrpSinist Noborder When .F.
		@ 178,140 Say OemToAnsi(STR0084) Of oGrpSinist Pixel //"Detalhe"
		
		oGrpMulta  := TGroup():New( 194,005,220,230,STR0071+":",oDlgLegend,CLR_BLACK,CLR_WHITE,.T.,.F. )  //"Multa"
		@ 202,010 Bitmap oLgnd1 Resource 'NG_ICO_MULTAS2' Size 25,25 Pixel Of oGrpMulta Noborder When .F.
		@ 205,030 Say OemToAnsi(STR0082) Of oGrpMulta Pixel //"Grupo"
		@ 202,120 Bitmap oLgnd1 Resource 'NG_ICO_MULTASDET' Size 25,25 Pixel Of oGrpMulta Noborder When .F.
		@ 205,140 Say OemToAnsi(STR0084) Of oGrpMulta Pixel //"Detalhe"
		
		oGrpDocume := TGroup():New( 221,005,247,230,STR0067+":",oDlgLegend,CLR_BLACK,CLR_WHITE,.T.,.F. )  //"Documento"
		@ 229,010 Bitmap oLgnd1 Resource 'NG_ICO_DOC2' Size 25,25 Pixel Of oGrpDocume Noborder When .F.
		@ 232,030 Say OemToAnsi(STR0082) Of oGrpDocume Pixel //"Grupo"
		@ 229,120 Bitmap oLgnd1 Resource 'NG_ICO_DOCDET' Size 25,25 Pixel Of oGrpDocume Noborder When .F.
		@ 232,140 Say OemToAnsi(STR0084) Of oGrpDocume Pixel //"Detalhe"
	Endif
		
	Activate MsDialog oDlgLegend Centered

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Metodo    ³ TelaParame  ³Autor³ Marcos Wagner Junior ³ Data ³16/09/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Monta a tela de legenda                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MNTC935                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function TelaParame()

Local nPadrao := If(lGFrota,0,76)
Local oGet
Private lTemOS := .f.
Private lTemOut := .f.

Define MsDialog oDlgParame From 0,0 To 636-(nPadrao*2),760 Title OemToAnsi(STR0001+" - "+STR0044) Pixel //"Gerencial de Custos"###"Parâmetros"
	oPanelPara := TPanel():New(01,01,,oDlgParame,,,,,,100,100,.T.,.T.)
	oPanelPara:Align := CONTROL_ALIGN_ALLCLIENT
	//Primeiro Folder
	oGroupApre   := TGroup():New( 002,005,097,377,STR0045+":",oPanelPara,CLR_BLACK,CLR_WHITE,.T.,.F. ) //"Oficina"

	@ 011,010 Say Oemtoansi(STR0085+":") Of oGroupApre Pixel //"Tipo de Manutenção"
	@ 009,063 Combobox oEmQue Var cEmQue Items aEmQue Size 50,50 Of oGroupApre Pixel VALID NaoVazio(cEmQue) When lFolder1
		oEmQue:bHelp := { || ShowHelpCpo(NoAcento(AnsiToOem(STR0085+":")), ; //"Tipo de Manutenção"
				 					{STR0086},2)} //"Indica o tipo de ordens de serviço para visualização na consulta gerencial."

	//Deixar invisivel, utilizada para setar o foco apenas.
	@ 012,005 CheckBox oInvisivel Var lFerrament Prompt OemToAnsi(STR0049) Size 102,10 of oGroupApre Pixel //"Ferramenta"
	oInvisivel:lVisible := .F.

	If lGFrota
		@ 023,010 CheckBox oFolder1 Var lFolder1 Prompt OemToAnsi(STR0046) On Change MNChange('1') Size 102,10 of oGroupApre Pixel //"Listar dados"
	Else
		@ 025,019 Say Oemtoansi(STR0046) Of oGroupApre Pixel //"Listar dados"
		lFolder1 := .T.
	EndIf
	@ 024,071 Say Oemtoansi(STR0118+":") Of oGroupApre Pixel //"De"
	@ 023,083 MsGet oGet Var dDtI1 Of oGroupApre Valid MNC935DT(1,'1') Picture '99/99/9999' Size 44,08 HASBUTTON Pixel When lFolder1
		oGet:bHelp := { || ShowHelpCpo(NoAcento(AnsiToOem(STR0118+":")), ; //"De"
			 					{STR0087},2)} //"Indica a data início para filtro das ordens de serviço."
	@ 024,130 Say Oemtoansi(STR0048+":") Of oGroupApre Pixel //"Até"
		@ 023,144 MsGet oGet Var dDtF1 Of oGroupApre Valid MNC935DT(2,'1') Picture '99/99/9999' Size 44,08 HASBUTTON Pixel When lFolder1
		oGet:bHelp := { || ShowHelpCpo(NoAcento(AnsiToOem(STR0048+":")), ; //"Até"
			 					{STR0088},2)} //"Indica a data fim para filtro das ordens de serviço."
	
	@ 035,010 CheckBox oFerramenta Var lFerrament Prompt OemToAnsi(STR0049) On Change ChangeFer() Size 102,10 of oGroupApre Pixel When lFolder1	 //"Ferramenta"
	@ 036,071 Say Oemtoansi(STR0118+":") Of oGroupApre Pixel //"De"
	@ 035,083 MsGet oDeFerram Var cDeFerram Of oGroupApre Valid MNC935DeAt(1,cDeFerram,cAteFerram,'SH4',Len(cDeFerram)) Picture '@!' Size 115,08 HASBUTTON Pixel F3 'SH4' When lFerrament .AND. lFolder1
		oDeFerram:bHelp := { || ShowHelpCpo(NoAcento(AnsiToOem(STR0118+":")), ; //"De"
				 					{STR0089},2)} //"Indica o início do intervalo para filtro de ferramentas das ordens de serviço."
	@ 036,209 Say Oemtoansi(STR0048+":") Of oGroupApre Pixel //"Até"
	@ 035,223 MsGet oAteFerram Var cAteFerram Of oGroupApre Valid MNC935DeAt(2,cDeFerram,cAteFerram,'SH4',Len(cDeFerram)) Picture '@!' Size 115,08 HASBUTTON Pixel F3 'SH4' When lFerrament .AND. lFolder1
		oAteFerram:bHelp := { || ShowHelpCpo(NoAcento(AnsiToOem(STR0048+":")), ; //"Até"
				 					{STR0090},2)} //"Indica o fim do intervalo para filtro de ferramentas das ordens de serviço."

	@ 047,010 CheckBox oMaodeObra Var lMaodeObra Prompt OemToAnsi(STR0050) On Change ChangeMdo() Size 102,10 of oGroupApre Pixel When lFolder1 //"Mão de Obra"
	@ 048,071 Say Oemtoansi(STR0118+":") Of oGroupApre Pixel //"De"
	@ 047,083 MsGet oDeMdo Var cDeMdo  Of oGroupApre Valid MNC935DeAt(1,cDeMdo,cAteMdo,'ST1',Len(cDeMdo)) Picture '@!' Size 115,08 HASBUTTON Pixel F3 'ST1' When lMaodeObra .AND. lFolder1
		oDeMdo:bHelp := { || ShowHelpCpo(NoAcento(AnsiToOem(STR0118+":")), ; //"De"
				 					{STR0091},2)} //"Indica o início do intervalo para filtro de mão de obra das ordens de serviço."
	@ 048,209 Say Oemtoansi(STR0048+":") Of oGroupApre Pixel //"Até"
	@ 047,223 MsGet oAteMdo Var cAteMdo Of oGroupApre Valid MNC935DeAt(2,cDeMdo,cAteMdo,'ST1',Len(cDeMdo)) Picture '@!' Size 115,08 HASBUTTON Pixel F3 'ST1' When lMaodeObra .AND. lFolder1
		oAteMdo:bHelp := { || ShowHelpCpo(NoAcento(AnsiToOem(STR0048+":")), ; //"Até"
				 					{STR0092},2)} //"Indica o fim do intervalo para filtro de mão de obra das ordens de serviço."

	@ 059,010 CheckBox oProduto Var lProduto Prompt OemToAnsi(STR0038) On Change ChangePro() Size 102,10 of oGroupApre Pixel When lFolder1 //"Produto"
	@ 060,071 Say Oemtoansi(STR0118+":") Of oGroupApre Pixel //"De"
	@ 059,083 MsGet oDeProd Var cDeProd  Of oGroupApre Valid MNC935DeAt(1,cDeProd,cAteProd,'SB1',Len(cDeProd)) Picture '@!' Size 115,08 HASBUTTON Pixel F3 'SB1' When lProduto .AND. lFolder1
		oDeProd:bHelp := { || ShowHelpCpo(NoAcento(AnsiToOem(STR0118+":")), ; //"De"
				 					{STR0093},2)} //"Indica o início do intervalo para filtro de produtos das ordens de serviço."
	@ 060,209 Say Oemtoansi(STR0048+":") Of oGroupApre Pixel //"Até"
	@ 059,223 MsGet oAteProd Var cAteProd Of oGroupApre Valid MNC935DeAt(2,cDeProd,cAteProd,'SB1',Len(cDeProd)) Picture '@!' Size 115,08 HASBUTTON Pixel F3 'SB1' When lProduto .AND. lFolder1
		oAteProd:bHelp := { || ShowHelpCpo(NoAcento(AnsiToOem(STR0048+":")), ; //"Até"
				 					{STR0094},2)} //"Indica o fim do intervalo para filtro de produtos das ordens de serviço."

	@ 071,010 CheckBox oTerceiro Var lTerceiro Prompt OemToAnsi(STR0039) On Change ChangeTer() Size 102,10 of oGroupApre Pixel When lFolder1 //"Terceiro"
	@ 072,071 Say Oemtoansi(STR0118+":") Of oGroupApre Pixel //"De"
	@ 071,083 MsGet oDeTerc Var cDeTerc  Of oGroupApre Valid MNC935DeAt(1,cDeTerc,cAteTerc,'SA2',Len(cDeTerc)) Picture '@!' Size 115,08 HASBUTTON Pixel F3 'SA2' When lTerceiro .AND. lFolder1
		oDeTerc:bHelp := { || ShowHelpCpo(NoAcento(AnsiToOem(STR0118+":")), ; //"De"
				 					{STR0095},2)} //"Indica o início do intervalo para filtro de terceiros das ordens de serviço."
	@ 072,209 Say Oemtoansi(STR0048+":") Of oGroupApre Pixel //"Até"
	@ 071,223 MsGet oAteTerc Var cAteTerc Of oGroupApre Valid MNC935DeAt(2,cDeTerc,cAteTerc,'SA2',Len(cDeTerc)) Picture '@!' Size 115,08 HASBUTTON Pixel F3 'SA2' When lTerceiro .AND. lFolder1
		oAteTerc:bHelp := { || ShowHelpCpo(NoAcento(AnsiToOem(STR0048+":")), ; //"Até"
				 					{STR0096},2)} //"Indica o fim do intervalo para filtro de terceiros das ordens de serviço."

	@ 083,010 CheckBox oEspecialidade Var lEspeciali Prompt OemToAnsi(STR0036) On Change ChangeEsp() Size 102,10 of oGroupApre Pixel When lFolder1 //"Especialidade"
	@ 084,071 Say Oemtoansi(STR0118+":") Of oGroupApre Pixel //"De"
	@ 083,083 MsGet oDeEspec Var cDeEspec  Of oGroupApre Valid MNC935DeAt(1,cDeEspec,cAteEspec,'ST0',Len(cDeEspec)) Picture '@!' Size 115,08 HASBUTTON Pixel F3 'ST0' When lEspeciali .AND. lFolder1
		oDeEspec:bHelp := { || ShowHelpCpo(NoAcento(AnsiToOem(STR0118+":")), ; //"De"
				 					{STR0097},2)} //"Indica o início do intervalo para filtro de especialidades das ordens de serviço."
	@ 084,209 Say Oemtoansi(STR0048+":") Of oGroupApre Pixel //"Até"
	@ 083,223 MsGet oAteEspec Var cAteEspec Of oGroupApre Valid MNC935DeAt(2,cDeEspec,cAteEspec,'ST0',Len(cDeEspec)) Picture '@!' Size 115,08 HASBUTTON Pixel F3 'ST0' When lEspeciali .AND. lFolder1
		oAteEspec:bHelp := { || ShowHelpCpo(NoAcento(AnsiToOem(STR0048+":")), ; //"Até"
				 					{STR0098},2)} //"Indica o fim do intervalo para filtro de especialidades das ordens de serviço."
	
	If lGFrota

		//Segundo Folder
		oGrpFold5   := TGroup():New( 099,005,122,190,STR0051+":",oPanelPara,CLR_BLACK,CLR_WHITE,.T.,.F. )  //"Abastecimentos"
		@ 107,010 CheckBox oFolder2 Var lFolder2 Prompt OemToAnsi(STR0046) On Change MNChange('2') Size 102,10 of oGrpFold5 Pixel //"Listar dados"
		@ 108,071 Say Oemtoansi(STR0118+":") Of oGrpFold5 Pixel  //"De"
		@ 107,083 MsGet oGet Var dDtI5  Of oGrpFold5 Valid MNC935DT(1,'5') Picture '99/99/9999' Size 44,08 HASBUTTON Pixel When lFolder2
		oGet:bHelp := { || ShowHelpCpo(NoAcento(AnsiToOem(STR0118+":")), ;  //"De"
			 					{STR0099},2)} //"Indica o início do intervalo para filtro de abastecimentos."
		@ 108,130 Say Oemtoansi(STR0048+":") Of oGrpFold5 Pixel //"Até"
		@ 107,144 MsGet oGet Var dDtF5 Of oGrpFold5 Valid MNC935DT(2,'5') Picture '99/99/9999' Size 44,08 HASBUTTON Pixel When lFolder2
		oGet:bHelp := { || ShowHelpCpo(NoAcento(AnsiToOem(STR0048+":")), ; //"Até"
			 					{STR0100},2)} //"Indica o fim do intervalo para filtro de abastecimentos."

		//Terceiro Folder
		oGrpFold6   := TGroup():New( 099,192,122,377,STR0052+":",oPanelPara,CLR_BLACK,CLR_WHITE,.T.,.F. )  //"Pneus"
		@ 107,197 CheckBox oFolder3 Var lFolder3 Prompt OemToAnsi(STR0046) On Change MNChange('3') Size 102,10 of oGrpFold6 Pixel //"Listar dados"
		@ 108,258 Say Oemtoansi(STR0118+":") Of oGrpFold6 Pixel //"De"
		@ 107,270 MsGet oGet Var dDtI6  Of oGrpFold6 Valid MNC935DT(1,'6') Picture '99/99/9999' Size 44,08 HASBUTTON Pixel When lFolder3
		oGet:bHelp := { || ShowHelpCpo(NoAcento(AnsiToOem(STR0118+":")), ; //"De"
			 					{STR0101},2)} //"Indica o início do intervalo para filtro de ordens de serviço de pneus."
		@ 108,317 Say Oemtoansi(STR0048+":") Of oGrpFold6 Pixel //"Até"
		@ 107,331 MsGet oGet Var dDtF6 Of oGrpFold6 Valid MNC935DT(2,'6') Picture '99/99/9999' Size 44,08 HASBUTTON Pixel When lFolder3
		oGet:bHelp := { || ShowHelpCpo(NoAcento(AnsiToOem(STR0048+":")), ; //"Até"
			 					{STR0102},2)} //"Indica o fim do intervalo para filtro de ordens de serviço de pneus."

		//Quarto Folder
		oGrpFold2   := TGroup():New( 123,005,146,190,STR0053+":",oPanelPara,CLR_BLACK,CLR_WHITE,.T.,.F. )  //"Sinistros"
		@ 133,010 CheckBox oFolder4 Var lFolder4 Prompt OemToAnsi(STR0046) On Change MNChange('4') Size 102,10 of oGrpFold2 Pixel //"Listar dados"
		@ 134,071 Say Oemtoansi(STR0118+":") Of oGrpFold2 Pixel //"De"
		@ 133,083 MsGet oGet Var dDtI2  Of oGrpFold2 Valid MNC935DT(1,'2') Picture '99/99/9999' Size 44,08 HASBUTTON Pixel When lFolder4
		oGet:bHelp := { || ShowHelpCpo(NoAcento(AnsiToOem(STR0118+":")), ; //"De"
			 					{STR0103},2)} //"Indica o início do intervalo para filtro de sinistros."
		@ 134,130 Say Oemtoansi(STR0048+":") Of oGrpFold2 Pixel //"Até"
		@ 133,144 MsGet oGet Var dDtF2 Of oGrpFold2 Valid MNC935DT(2,'2') Picture '99/99/9999' Size 44,08 HASBUTTON Pixel When lFolder4
		oGet:bHelp := { || ShowHelpCpo(NoAcento(AnsiToOem(STR0048+":")), ; //"Até"
			 					{STR0104},2)} //"Indica o fim do intervalo para filtro de sinistros."
	
		//Quinto Folder
		oGrpFold3   := TGroup():New( 123,192,146,377,STR0054+":",oPanelPara,CLR_BLACK,CLR_WHITE,.T.,.F. )  //"Multas"
		@ 133,197 CheckBox oFolder5 Var lFolder5 Prompt OemToAnsi(STR0046) On Change MNChange('5') Size 102,10 of oGrpFold3 Pixel //"Listar dados"
		@ 134,258 Say Oemtoansi(STR0118+":") Of oGrpFold3 Pixel //"De"
		@ 133,270 MsGet oGet Var dDtI3  Of oGrpFold3 Valid MNC935DT(1,'3') Picture '99/99/9999' Size 44,08 HASBUTTON Pixel When lFolder5
		oGet:bHelp := { || ShowHelpCpo(NoAcento(AnsiToOem(STR0118+":")), ; //"De"
			 					{STR0105},2)} //"Indica o início do intervalo para filtro de multas."
		@ 134,317 Say Oemtoansi(STR0048+":") Of oGrpFold3 Pixel //"Até"
		@ 133,331 MsGet oGet Var dDtF3 Of oGrpFold3 Valid MNC935DT(2,'3') Picture '99/99/9999'Size 44,08 HASBUTTON Pixel When lFolder5
		oGet:bHelp := { || ShowHelpCpo(NoAcento(AnsiToOem(STR0048+":")), ; //"Até"
			 					{STR0106},2)} //"Indica o fim do intervalo para filtro de multas."

		//Sexto Folder
		oGrpFold4   := TGroup():New( 147,005,170,190,STR0107,oPanelPara,CLR_BLACK,CLR_WHITE,.T.,.F. ) //"Documentos:"
		@ 155,010 CheckBox oFolder6 Var lFolder6 Prompt OemToAnsi(STR0046) On Change MNChange('6') Size 102,10 of oGrpFold4 Pixel //"Listar dados"
		@ 156,071 Say Oemtoansi(STR0118+":") Of oGrpFold4 Pixel //"De"
		@ 155,083 MsGet oGet Var dDtI4 Of oGrpFold4 Valid MNC935DT(1,'4') Picture '99/99/9999' Size 44,08 HASBUTTON Pixel When lFolder6
		oGet:bHelp := { || ShowHelpCpo(NoAcento(AnsiToOem(STR0118+":")), ; //"De"
			 					{STR0108},2)} //"Indica o início do intervalo para filtro de documentos."
		@ 156,130 Say Oemtoansi(STR0048+":") Of oGrpFold4 Pixel //"Até"
		@ 155,144 MsGet oGet Var dDtF4 Of oGrpFold4 Valid MNC935DT(2,'4') Picture '99/99/9999' Size 44,08 HASBUTTON Pixel When lFolder6 
		oGet:bHelp := { || ShowHelpCpo(NoAcento(AnsiToOem(STR0048+":")), ; //"Até"
			 					{STR0109},2)} //"Indica o fim do intervalo para filtro de documentos."
	Endif
	
	oGrpSX1 := TGroup():New( 174-nPadrao,005,299-nPadrao,377,STR0110,oPanelPara,CLR_BLACK,CLR_WHITE,.T.,.F. ) //"Árvore"
	TSay():New(180-nPadrao,034,{||STR0111+":"} ,oGrpSX1,,,,,,.T.,CLR_HBLUE,CLR_WHITE,200,20) //"Níveis de Custo"
	TSay():New(180-nPadrao,225,{||STR0112+":"},oGrpSX1,,,,,,.T.,CLR_HBLUE,CLR_WHITE,200,20) //"Ordem dos Níveis"
	
	oBoxEsq := VCBrowse():New( 189-nPadrao , 10, 170, 105,,{STR0056},{100},;  //"Níveis"
								oGrpSX1,,,,,{||},,,,,,,.F.,,.T.,,.F.,,.T.,.T.)
								
	oBoxEsq:SetArray(aBoxEsq)
	bBoxEsq := { || { aBoxEsq[oBoxEsq:nAt,1] } }
	oBoxEsq:bLine:= bBoxEsq
	
	@ 400-If(lGFrota,0,146),366 BTNBMP oBtnNext Resource "NEXT" Size 29,29 Of oGrpSX1 Noborder Action MNC935ESQ() When !Empty(aBoxEsq[oBoxEsq:nAt,1])
	@ 440-If(lGFrota,0,146),366 BTNBMP oBtnNext Resource "PREV" Size 29,29 Of oGrpSX1 Noborder Action MNC935DIR() When !Empty(aBoxDir[oBoxDir:nAt,1])
	
	oBoxDir := VCBrowse():New( 189-nPadrao , 202, 170, 105,,{STR0119},{100},;  //"Ordem"
								oGrpSX1,,,,,{||},,,,,,,.F.,,.T.,,.F.,,.T.,.T.)
	oBoxDir:SetArray(aBoxDir)
	bBoxDir := { || { aBoxDir[oBoxDir:nAt,1] } }
	oBoxDir:bLine:= bBoxDir
	
	oGeraOK := TButton():New( 303-nPadrao, 250, "OK",oPanelPara,,40,10,,,.F.,.T.,.F.,,.F.,,,.F. )
	oGeraOK:bAction := {|| GerarConsulta(.f.) }
	oBtnCancel := TButton():New( 303-nPadrao, 295, STR0113,oPanelPara,,40,10,,,.F.,.T.,.F.,,.F.,,,.F. ) //"Cancelar"
	oBtnCancel:bAction := {|| oDlgParame:End() }

Activate MsDialog oDlgParame Centered

If lFirst .Or. (!lTemOS .And. !lTemOut)
	Return .f.	
Endif

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Metodo    ³  MNC935DT   ³Autor³ Marcos Wagner Junior ³ Data ³20/09/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao de Data			                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTC935                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MNC935DT(_nOrd,_cData)

lRet := If(Empty(&('dDtF'+_cData)),.T.,VALDATA(&('dDtI'+_cData),&('dDtF'+_cData),IIF(_nOrd==1,"DATAMAIOR","DATAMENOR")))

If lRet .And. _nOrd == 2 .And. Empty(&('dDtF'+_cData)) .And. !Empty(&('dDtI'+_cData))
	ShowHelpDlg(STR0114,{STR0115},1,{""},1) //"INVALIDO"###"Data fim não informada."
	lRet := .F.
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Metodo    ³  MNChange   ³Autor³ Marcos Wagner Junior ³ Data ³20/09/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao de Data			                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTC935                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MNChange(_cNum)

oInvisivel:SetFocus()
&('oFolder'+_cNum):SetFocus()

Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Metodo    ³  GerarDados ³Autor³ Marcos Wagner Junior ³ Data ³20/09/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao de Data			                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MNTC935                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GerarDados(lCarrDados)
Private nX := 1

If lFolder1
	While nX <= 2
		Processa({ |lEnd| MNT935Ofi(nX,.f.,lCarrDados) },STR0120+" "+STR0121)  //"Aguarde..."##"Carregando ordens de serviço..."
	End
Endif
If lGFrota
	If lFolder2
		Processa({ |lEnd| MNT935Aba(lCarrDados) },STR0120+" "+STR0122)  //"Aguarde..."##"Carregando abastecimentos..."
	Endif
	If lFolder3
		nX := 1
		While nX <= 2
			Processa({ |lEnd| MNT935Ofi(nX,.t.,lCarrDados) },STR0120+" "+STR0123)  //"Aguarde..."##"Carregando pneus..."
		End
	Endif
	If lFolder4
		Processa({ |lEnd| MNT935Sin(lCarrDados) },STR0120+" "+STR0124)  //"Aguarde..."##"Carregando sinistros..."
	Endif
	If lFolder5
		Processa({ |lEnd| MNT935Mul(lCarrDados) },STR0120+" "+STR0125)  //"Aguarde..."##"Carregando multas..."
	Endif
	If lFolder6
		Processa({ |lEnd| MNT935Doc(lCarrDados) },STR0120+" "+STR0126)  //"Aguarde..."##"Carregando documentos..."
	Endif
Endif

Return .t.

Static Function fUpdateWay(nRecTRB,cNiv)
	Local aArea := GetArea()
	Local aAreaTRB := (cTRBMAIN)->(GetArea())
	dbSelectArea(cTRBMAIN)
	dbGoTo(nRecTRB)
	If oTree:Nivel() > 1
		cCaminho := MNC935NIV((cTRBMAIN)->TABELA)
		dbSelectArea(cTRBMAIN)
		dbSetOrder(02)
		dbSeek(cNiv)
		While (cTRBMAIN)->(!Eof())
			cNiv := (cTRBMAIN)->NIVSUP
			dbSeek(cNiv)
			cCaminho := MNC935NIV((cTRBMAIN)->TABELA) + " \ " + cCaminho
		EndDo
		cCaminho := AllTrim(SM0->M0_FILIAL) + cCaminho
	Else
		cCaminho := AllTrim(SM0->M0_FILIAL)
	EndIf
	RestArea(aAreaTRB)
	RestArea(aArea)
Return Nil
