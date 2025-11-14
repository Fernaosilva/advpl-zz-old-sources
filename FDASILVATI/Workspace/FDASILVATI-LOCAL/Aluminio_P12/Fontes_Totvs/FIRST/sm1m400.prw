#include "msgraphi.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "DBTREE.CH"
Static cIdAtu	
Static lBusy

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±;
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Tela de resumos do first                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM1M400()
Local aMeses      := {"Janeiro","Fevereiro","Março","Abril","Maio","Junho","Julho","Agosto","Setembro","Outubro","Novembro","Dezembro"}
Local aCBX        := {"Agenda Financeira","Totais por Categorias"}
Local aInfo       := {}
Local aInfoGRP    :=	{}
Local aBtn        :=	{}
Local aPerg       := {}

Local cCBX        := ""
Local cTMP        := ""
Local cMenuAccess :=	""
Local cGrupos     :=	""

Local lAgenda     := .T.
Local lFluxo      := .T.
Local lOrcamento  := .T.
Local lUsaCom     :=	.F.
Local lUsaFAT     :=	.F.
Local lUsaPrd     :=	.F.
Local lUsaFLuxo   :=	.F.
Local lUsaTrack   :=	(GetBuild()>="7.00.120420A-20120710")
Local lUsaPainel  :=	.T.
Local oMainApp    := GetMainApp()
                 
Local nTop        := 02		
Local nLeft       := 02		
Local nWidth      := 105
Local nHeight     := 306  
Local nX          := 0
Local nPosBut     :=	10                                      		

Local oMPanel
Local oPanelTrk
Local oPanelResumo
Local oPanelS
Local oPanelW                         
Local oDlgP
Local oTimer
Local oTimer2


cIdAtu	:=	""

Private nPsBSB := 0 // para uso do Projeto BSB
Private lRefresh:= .F.
Private bRefAll := {|| Nil }
Private oWndP := GetMainWnd()

Private bDoRefresh      := {||}
Private bGDRefresh		:= {|| (oView:Refresh()) }		// Efetua o Refresh da GetDados
Private bRefresh		:= {|| (A030Refresh()),Eval(bDoRefresh)}	//Efetua o Refresh da NF
Private bListRefresh	

Private INCLUI := .T.
Private ALTERA := .F.
Private cIdIni	:=	""
//Trazer acessos de rotinas do usuario
cMenuAccess	:=	RETPROFDEF(cUsuario(),"MENU","ACCESS",cUsuario())
cGrupos		:=	RETPROFDEF(cUsuario(),"GRUPOS","ACCESS",cUsuario())        
While !Empty(cGrupos)
	cTmp	:=	Substr(cGrupos,1,6)
	cGrupos	:=	Substr(cGrupos,8)     
	PswOrder(1)     
	If PswSeek(cTmp)
		aInfo := PswRet()
		If FindFunction("FWPoliceLoad")
			aInfo := aInfo[1]
		EndIf
		cMenuAccess	+=	RETPROFDEF(Substr(aInfo[2],4),"MENU","ACCESS",Substr(aInfo[2],4))
		AADD(aInfoGrp,aInfo)	
	Endif
Enddo

// Caso o usuario nao tenha direito no modulo financeiro, a opçao de 
// "Indicadores de Gestao" (SM1M400)no menu ferramentas eh desabilitado.
If !FindFunction("FWPoliceLoad")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona Usuario                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	PswOrder(2)
	PswSeek(cUSUARIO())
	
	aInfMnu := aInfoGrp
	aadd(aInfMNu,PswRet())
	PswOrder(1)
	
	For nX := 1 To Len(aInfMnu)
		If LEN(aInfMnu[nX]) > 2 .And. ( !Empty( Ascan( aInfMnu[nX,4], "FIN" ) ) .Or. aInfMnu[nX,1] == "000000" )  
			lUsaFluxo	:=	.T.
		Endif
		If LEN(aInfMnu[nX]) > 2 .And. ( !Empty( Ascan( aInfMnu[nX,4], "COM" ) ) .Or. aInfMnu[nX,1] == "000000" )  
			lUsaCom	:=	.T.
		Endif
		If LEN(aInfMnu[nX]) > 2 .And. ( !Empty( Ascan( aInfMnu[nX,4], "FAT" ) ) .Or. aInfMnu[nX,1] == "000000" )  
			lUsaFAT	:=	.T.
		Endif
		If LEN(aInfMnu[nX]) > 2 .And. ( !Empty( Ascan( aInfMnu[nX,4], "PRD" ) ) .Or. aInfMnu[nX,1] == "000000" )  
			lUsaPRD:=	.T.
		Endif
	Next
Else
	If oMainApp:HasPerm("050") //Financeiro
		lUsaFluxo	:=	.T.
	Endif
	If oMainApp:HasPerm("020") //Compras
		lUsaCom	:=	.T.
	Endif
	If oMainApp:HasPerm("040") //Faturamento
		lUsaFAT	:=	.T.
	Endif
	If oMainApp:HasPerm("030") //Estoque
		lUsaPRD:=	.T.
	Endif
EndIf

If lUsaTrack
	lusaPainel	:=	lUsaFluxo .Or. lUsaFat .Or. lUsaPrd .Or. lUsaCom
Else
	lUsaPainel	:= lUsaFluxo 
Endif	
If lUsaPainel
	//Perguntas para parametrização do Fluxo de Caixa   M1M400
	aPerg := {}
	
	AAdd( aPerg, {"M1M400","01","Status             ?","Status             ?","Status             ?","mv_ch1","N",1,0,1,"C","","MV_PAR01","Todos","Todos","All","","","Vencidos","Vencidos","Expired","","","Previstos","Previstos","Predicteds","","","Programados","Programados","Programmeds","","","Prev. e Prog.","Prev. y Prog.","Pred. and Prog.","",""})
	AAdd( aPerg, {"M1M400","02","Qual moeda         ?","¨Cual moneda       ?","Which currency     ?","mv_ch2","N",1,0,1,"C"," ","MV_PAR02","","","",'&GetMv("MV_MOEDA1")',"","","","",'&GetMv("MV_MOEDA2")',"","","","",'&GetMv("MV_MOEDA3")',"","","","",'&GetMv("MV_MOEDA4")',"","","","",'&GetMv("MV_MOEDA5")',""})
	AAdd( aPerg, {"M1M400","03","Converter          ?","¨Convertir         ?","Convert            ?","mv_ch3","N",1,0,2,"C","","MV_PAR03","Pela Data Base","Por Fch. Base","By Base Date","","","Pelo Vencimento","Por Vencimiento","By Due Date","","","","","","","","","","","","","","","","",""})
	AAdd( aPerg, {"M1M400","04","Considera Orçamento?","¨Cons.Orçamento    ?","Consider Budgets   ?","mv_ch4","N",1,0,2,"C","","MV_PAR04","Sim","Si","Yes","","","Não","No","No","","","","","","","","","","","","","","","","",""})
	AAdd( aPerg, {"M1M400","05","A Partir de        ?","A Partir de        ?","A Partir de        ?","mv_ch5","D",8,0,0,"G","","MV_PAR05","","","","01/01/04","","","","","","","","","","","","","","","","","","","","",""})
	AAdd( aPerg, {"M1M400","06","Considera Pedidos?"                                          ,"","","mv_ch6","N",1,0,4,"C","","MV_PAR06","Compras/Vendas","Compra e Venda","Compra e Venda","","","Compras","Compras","Compras","","","Vendas","Vendas","Vendas","","","Nao","Nao","Nao","","","","","","",""})		
	
	
	SX1->( dbSetOrder( 1 ) ) 
	If SX1->( dbSeek( "M1M40005" ) ) 
	
		// Grupo de perguntas antigo 
		
		If SX1->X1_VAR01 = "MV_PAR09" 
		
			SX1->( dbSeek( "M1M400" ) ) 
			While !SX1->( Eof() ) .And. SX1->X1_GRUPO == "M1M400" 
				Reclock( "SX1", .F. ) 
		   	SX1->( dbDelete() ) 
				SX1->( dbSkip() ) 		                                                          
			EndDo
		
		EndIf 	
	EndIf 
	
	CreateSX1(aPerg)
	
	dbSelectArea("SX1")
	dbSeek("M1M40005")
	RecLock("SX1",.F.)
	SX1->X1_CNT01 := "'"+Str(Day(MsDate()+1),2,0)+"/"+Str(Month(MsDate()+1),2,0)+"/"+Str(Year(MsDate()+1),4,0)+"'"
	MsUnlock()
	
	Pergunte("M1M400",.F.)
	
	DEFINE MSDIALOG oD FROM 0,0  TO 400,500 TITLE "" Of oWndP PIXEL STYLE nOR(WS_VISIBLE,WS_POPUP)
	oTimer:= TTimer():New(1,{|| If(lRefresh,(Eval(bRefAll),lRefresh:=.F.),Nil) },oD)
	
	DEFINE FONT oBold NAME "Arial" SIZE 0, -11 BOLD
	oD:lMaximized := .T.
	
	oDlgP := TPanel():New(2,2,'',oD, , .T., .T.,, ,30,30,.T.,.T. )
	oDlgP:Align := CONTROL_ALIGN_ALLCLIENT
                         

	@ 0,0 BITMAP oBmp1 RESNAME "MYFAIXAS" Of oDlgP SIZE 20,20 NOBORDER When .F. ADJUST PIXEL
	oBmp1:Align := CONTROL_ALIGN_TOP


	oMPanel := TPanel():New(2,2,'',oDlgP, , .T., .F.,, ,30,30,.F.,.F. )
	oMPanel:Align := CONTROL_ALIGN_ALLCLIENT
	
	oPanelS := TPanel():New(1,1,'',oMPanel, , .T., .T.,, ,70,70,.F.,.F. )
	oPanelS:Align := CONTROL_ALIGN_TOP

	CriaPanelW(@oMPanel,@oPanelW)
	@ 008,004 SAY AllTrim(Str(DAY(MSDATE()))+" de "+AllTrim(aMeses[Month(MsDate())])+" de "+Str(YEAR(MsDate()),4,0)) of oDlgP SIZE 65,9 PIXEL FONT oBold COLOR RGB(80,80,80)
	oLogo	:=	TBitmap():Create(oBMP1,0,0,100,400,"logo_totvs.PNG",,.T.,,             ,.F.        ,.F.         ,           ,            ,.F.         ,         ,.T.       ,          ,.F.)
	oLogo:Align		:=	CONTROL_ALIGN_RIGHT
	OLogo:lAutoSize:= .T.	
	If lUsaTrack
		oPanelTrk  := tPanel():New(nTop,nLeft,,oDlgP,,,,,,nWidth,nHeight) 		
		oPanelTrk:Align := CONTROL_ALIGN_LEFT
		oPanelTrk:nClrpane :=Rgb(223,239,243)
		oPanels:nClrpane 		:=Rgb(223,239,243)
		
		//Estilo TOTVS
		oPanelTrk:SetCss( " QLabel { background-color: #cee0eb; border-radius: 0px ; border: 2px solid gray;}" )		
		cColorBackGround 	:= "#CEDFEB"		
		cColorSeparator 	:= "#f1f6f9"		
		// Gradiente inicial do botao selecionado		
		cGradientTop 	:= "#A6C8DD" 
		// Gradiente final do botao selecionado		
		cGradientBottom 	:= "#A6C8DD" 
		cColorText			:= "#005a91"

		//Fim style
		cHeigthBtn := 32
		oFont := TFont():New('Arial',,10,,.T.,,,,,.F.,.F.)		
		oTrackMenu  := TTrackMenu():New( oPanelTrk, 3, 2, nWidth-4, nHeight-6, {|o,cID| oTrackMenu:lReadOnly	:=	.F.,MyAction(o, cId, @oPanelW,@oMPanel,@oDlgP,@oPanelS,cMenuAccess,@oPanelResumo,@oD) }, cHeigthBtn, cColorBackGround, cColorSeparator,cGradientTop, cGradientBottom, oFont, cColorText ) 		
		oTrackMenu:lFocusOnFirst	:=	.T.
		// Insere botoes		  
		If lUsaFluxo
			cIdIni	:=	"IDAGF"
			oTrackMenu:Add("IDAGF", "Agenda Financeira"	, "btcalend.png", 	)		
			oTrackMenu:Add("IDFLX", "Fluxo de Caixa"	 	, "line.png"  	, 	)		
			oTrackMenu:Add("IDORC", "Orçamento"			, "graf2d.png"	, 	)		
		Endif   
		If lUsaCom           
			If Empty(cIdIni)
				cIdIni	:=	"IDCOM"
			Endif	
			oTrackMenu:Add("IDCOM", "Processo de Compras", "select.png"  , 	)		
		Endif
		If lUsaFat	
			If Empty(cIdIni)
				cIdIni	:=	"IDFAT"
			Endif	
			oTrackMenu:Add("IDFAT", "Processo Comercial"	, "vendedor.png"  , 	)		
		Endif	
		If lUsaPrd
			If Empty(cIdIni)
				cIdIni	:=	"IDPRD"
			Endif	
			oTrackMenu:Add("IDPRD", "Processo de Manufatura", "armazem.png"  , 	)				
		Endif
		If lUsaFluxo
			oTrackMenu:Add("IDFIN", "Processo CR/CP"		, "baixatit.png"  , 	)		
			oTrackMenu:Add("IDTES", "Processo Tesouraria", "salarios.png"  , 	)		
		Endif
		oTrackMenu:Add("IDHLP", "Help"					, "updinf~1.png"  , 	)		
		oTrackMenu:Add("IDELE", "E-Learning"			, "CRITICA.PNG"  , 	)		
		oTrackMenu:Add("IDATU", "Atualizar"				, "reload.png"  , 	)		
		oTrackMenu:Add("IDSAI", "Fechar"					, "final.png"  , 	)		   

		nPosX	:=	(oTrackMenu:NWIDTH/2) - (150/2)
		nPosY	:=	(oTrackMenu:Nbottom) - (255)

		oPanel2 := TPaintPanel():new(0,0,1,110,oTrackMenu)   
		oPanel2:Align:= CONTROL_ALIGN_BOTTOM
		oPanel2:addShape("id=1;type=1;left=0;top=0;width=300;height=400;pen-width=0;"+;
		                "gradient=1,0,0,0,0,0.0,"+cColorBackGround+";is-container=1;can-move=0;can-mark=0")
		ACTIVATE MSDIALOG oD CENTERED ON INIT (oTimer:Activate(),oPanelW:FreeChildren(),oPanelS:FreeChildren(),If(oPanelResumo<>Nil,oPanelResumo:Free(),Nil),MyAction(oTrackMenu, cIdIni, @oPanelW,@oMPanel,@oDlgP,@oPanelS,cMenuAccess,@oPanelResumo,@oD))
	
	Else
		@ 0,0 BITMAP oBmp RESNAME "MYFAIXAE" Of oDlgP SIZE 75,500 NOBORDER When .F. ADJUST PIXEL
		oBmp:Align := CONTROL_ALIGN_LEFT
	
		// Agenda financeira		
		aBtn	:=	{}
		nPosBut+=15	
		@ nPosBut,1 BITMAP oBmp1 RESNAME "MYBUT1"   SIZE 71,14 Of oDlgP PIXEL NOBORDER ON CLICK (oPanelW:Free(),CriaPanelW(@oMPanel,@oPanelW),oPanelS:FreeChildren(),If(oPanelResumo<>Nil,oPanelResumo:Free(),Nil),aEval(aBtn,{|x| x:Hide()}),oBmp11:Show(),lFluxo:=.T.,lAgenda:=.F.,lOrcamento:=.T.,M400Agf(,@oPanelW,@oDlgP,@oPanelS,,,,,@oPanelResumo)) WHEN lAgenda
		
		@ nPosBut,1 BITMAP oBmp11 RESNAME "MYBUT1OFF"   SIZE 71,14 Of oDlgP PIXEL NOBORDER 
		oBmp11:Hide()
		aadd(aBtn,oBMP11)
		// Fluxo de caixa 
		
		nPosBut+=15	
		@ nPosBut,1 BITMAP oBmp2 RESNAME "MYBUT2"   SIZE 71,14 Of oDlgP PIXEL NOBORDER ON CLICK (oPanelW:Free(),CriaPanelW(@oMPanel,@oPanelW),oPanelS:FreeChildren(),If(oPanelResumo<>Nil,oPanelResumo:Free(),Nil),aEval(aBtn,{|x| x:Hide()}),oBmp21:Show(),lAgenda:=.T.,lFluxo:=.F.,lOrcamento:=.T.,M400Flx(,@oPanelW,@oDlgP,@oPanelS,,,,,@oPanelResumo)) WHEN lFluxo
		
		@ nPosBut,1 BITMAP oBmp21 RESNAME "MYBUT2OFF"   SIZE 71,14 Of oDlgP PIXEL NOBORDER 
		oBmp21:Hide()
		aadd(aBtn,oBMP21)
		
		// Orcamentos 
		nPosBut+=15	
		@ nPosBut,1 BITMAP oBmp3 RESNAME "MYBUT3"   SIZE 71,14 Of oDlgP PIXEL NOBORDER ON CLICK (oPanelW:Free(),CriaPanelW(@oMPanel,@oPanelW),oPanelS:FreeChildren(),If(oPanelResumo<>Nil,oPanelResumo:Free(),Nil),aEval(aBtn,{|x| x:Hide()}),oBmp31:Show(),lOrcamento:=.F.,lAgenda:=.T.,lFluxo:=.T.,M400Orc(,@oPanelW,@oDlgP,@oPanelS,,,,,@oPanelResumo)) WHEN lOrcamento
		
		@ nPosBut,1 BITMAP oBmp31 RESNAME "MYBUT3OFF"   SIZE 71,14 Of oDlgP PIXEL NOBORDER 
		oBmp31:Hide()                                
		aadd(aBtn,oBMP31)
	
		// Help 
		
		nPosBut+=15	
		@ nPosBut,1 BITMAP oBmp4 RESNAME "MYBUTHLP"   SIZE 71,14 Of oDlgP PIXEL NOBORDER ON CLICK (FWSmTrack({"Indicadores de gestão", "E-Learning"}), HelProg())
		
		// E-Learning 
		
		nPosBut+=15	
		@ nPosBut,1 BITMAP oBmp5 RESNAME "MYBUTELE"   SIZE 71,14 Of oDlgP PIXEL NOBORDER ON CLICK (FWSmTrack({"Indicadores de gestão", "E-Learning"}), HelProg(.T.))
		
		// Refresh
		
		nPosBut+=15	
		@ nPosBut,1 BITMAP oBmp5 RESNAME "MYBUTRF"   SIZE 71,14 Of oDlgP PIXEL NOBORDER ON CLICK Eval(bRefAll)
		
		// Sair 
		nPosBut+=15	
		@ nPosBut,1 BITMAP oBmp6 RESNAME "MYBUTSAI"   SIZE 71,14 Of oDlgP PIXEL NOBORDER ON CLICK oD:End()
		
		@ 21,21  BUTTON oX PROMPT  "" SIZE 0,0   ACTION {|| Nil}  OF oDlgP PIXEL 
	
		ACTIVATE MSDIALOG oD CENTERED ON INIT((oTimer:Activate(),oPanelW:FreeChildren(),oPanelS:FreeChildren(),If(oPanelResumo<>Nil,oPanelResumo:Free(),Nil),oBmp11:Show(),oBmp21:Hide(),oBmp31:Hide(),lFluxo:=.T.,lAgenda:=.F.,lOrcamento:=.T.,M400Agf(,@oPanelW,@oDlgP,@oPanelS,,,,,@oPanelResumo)))
	
	EndIf

EndIf
Return
	
Function M400CBx(oCBX,oPanelW,oDlgP,oPanelS)
	
	
If oCBX:nAT == 1
	M400Agf(@oCBX,@oPanelW,@oDlgP,@oPanelS)
EndIf

Return


Function M400Agf(oCBX,oPanelW,oDlgP,oPanelS,dDataRef,oGraphic,nPeriodo,oCalend,oPanelResumo,lFree)
Local nx
Local oBrw
Local oBrw2
Local oButton
Local oBold
Local oBar2
Local oBtn
Local oGet
Local aCBX400Agf := {"Diário","Semanal","Mensal","7 Dias","6 Meses"}

Local cCBX400Agf 
Local dDataIni	 
Local dDataFim
Local dData
Local X	:= ""
Local lInic := (dDataRef	== Nil)
Local nSldoReceber := 0
Local nSldoPagar := 0
Local nLin := 0
Local dInicio
Local aValores := {}
Local cBotFun	:= ""
Local cTopFun	:= ""
Local oFntVerdana 
Local oSayPagar
Local oSayReceber
Local cFilterSE2 := " E2_FILIAL == '" + xFilial("SE2") + "' .And. E2_SALDO > 0 .And. !(E2_TIPO $ 'A |B |C |M | N |O |P ')"
Local cFilterSE1 := " E1_FILIAL == '" + xFilial("SE1") + "' .And. E1_SALDO > 0 .And. !(E1_TIPO $ 'A |B |C |M | N |O |P ')""

Local aAreaBrw := {}
Local bRefresh := {|| BrwTitTotal( dDataIni ,dDataFim ,oSayPagar ,oSayReceber ),(oPanelResumo:Free(),oPanelResumo:=SM401Resumo( @oDlgP ,nPeriodo ,oPanelResumo)),oBrw:Refresh(),oBrw2:Refresh() }

//

DEFAULT lFree	:= .F.
DEFAULT dDataRef := MsDate()
DEFAULT nPeriodo := 1



	DEFINE FONT oFntVerdana NAME "Verdana" SIZE 0, -10 BOLD

               
	Do Case
		Case nPeriodo == 1
			dDataIni := dDataRef
			dDataFim := dDataRef
		Case nPeriodo == 2
			dDataIni := dDataRef 
			dDataFim := dDataRef + 6
		Case nPeriodo == 3
			dDataini := dDataRef
			dDataFim := CTOD(StrZero(DAY(dDataRef),2,0)+"/"+IIf(Month(dDataRef)==12,"01",StrZero(Month(dDataRef)+1,2,0))+"/"+IIf(Month(dDataRef)==12,Str(YEAR(dDataRef)+1),Str(YEAR(dDataRef))))
		Case nPeriodo == 4
			dDataini := dDataRef
			dDataFim := dDataRef + 6
		Case nPeriodo == 5
			dDataini := dDataRef
			dDataFim := CTOD(StrZero(DAY(dDataRef),2,0)+"/"+StrZero(Month(dDataRef+(31*6)),2,0)+"/"+Str(YEAR(dDataRef+(31*6))))
	EndCase

	If lFree
		oPanelW:FreeChildren()
		oPanelS:FreeChildren()
	EndIf
	
	DEFINE FONT oBold NAME "Arial" SIZE 0, -11 BOLD

	If lInic
		bRefAll := {|| (nPeriodo := oCBX:nAT , dDataRef := oCalend:dDiaAtu,(oPanelResumo:Free(),SM401Resumo( @oDlgP ,nPeriodo ,@oPanelResumo),oPanelW:FreeChildren(),M400Agf(@oCBX,@oPanelW,@oDlgP,@oPanelS,@dDataRef,,@nPeriodo,@oCalend,@oPanelResumo)) ) }
	

		@ 6 ,155 SAY "Período" of oPanelS SIZE 120,9 PIXEL  COLOR RGB(80,80,80) FONT oBold
		oPanelS:nBottom := 140
	
		@ 15,155 COMBOBOX oCBX VAR cCBX400Agf ITEMS aCBX400Agf SIZE 45,120 OF oPanelS PIXEL VALID (nPeriodo := oCBX:nAT , dDataRef := oCalend:dDiaAtu,(oPanelResumo:Free(),SM401Resumo( @oDlgP ,nPeriodo ,@oPanelResumo),oPanelW:FreeChildren(),M400Agf(@oCBX,@oPanelW,@oDlgP,@oPanelS,@dDataRef,,@nPeriodo,@oCalend,@oPanelResumo)) )

		oCalend:=MsCalend():New(2,10,oPanelS)
		oCalend:ColorDay(1,CLR_HRED)
		oCalend:ColorDay(7,CLR_HRED)
		oCalend:dDiaAtu:=dDataRef

		@ 21,21  BUTTON oX PROMPT  "" SIZE 0,0   ACTION {|| Nil}  OF oDlgP PIXEL 
	
	// Eventos

		oCalend:bChange	   := {|| dDataRef := oCalend:dDiaAtu,(oPanelW:FreeChildren(),M400Agf(@oCBX,@oPanelW,@oDlgP,@oPanelS,@dDataRef,@oGraphic,@nPeriodo,@oCalend,@oPanelResumo)) }
	
		
		SM401Resumo( @oDlgP ,nPeriodo ,@oPanelResumo )
		
	EndIf
	
	oCalend:bChangeMes := {|| A400Mark(Month(oCalend:dDiaAtu),oCalend,dDataIni,dDataFim,YEAR(oCalend:dDiaAtu)) }
	Eval(oCalend:bChangeMes)	
	

	//
	// Montagem dos browses para diario, semanal e mensal
	//
	If nPeriodo <= 3
		dbSelectArea("SE2")
		dbSetOrder(7)     


		dbSetFilter({|| &cFilterSE2 },cFilterSE2)

		cTopFun := "' "+DTOS(dDataIni)+"'"
		cBotFun := "' "+DTOS(dDataFim)+"'"
		dbSeek(xFilial("SE2")+&cTopFun,.T.)
		While !Eof() .And. E2_FILIAL == xFilial("SE2") .And. E2_STATUS+DTOS(E2_VENCREA) <= &cBotFun
			nSldoPagar += SE2->E2_SALDO		
			dbSkip()
		End
		dbSeek(xFilial("SE2")+&cTopFun,.T.)
		
		@ 2,12 SAY "Despesas" of oPanelW SIZE 120,9 PIXEL FONT oBold COLOR RGB(80,80,80)
		@ 3,10 BITMAP oBar RESNAME "MYFAIXAE" Of oPanelW SIZE BrwSize(oPanelW),8 NOBORDER When .F. PIXEL ADJUST
	   oBrw := MaMakeBrow(@oPanelW,"SE2",{10,10,BrwSize(oPanelW),70},,.F.,{{"M1400CAT(SE2->E2_CODCAT)","@!",FieldDic("E2_CODCAT",SD_FTITLE,"SE2"),12,.T.},{"E2_DESCRI","@!",FieldDic("E2_DESCRI",SD_FTITLE,"SE2"),30},{"E2_SALDO","@E 999,999,999,999.99",FieldDic("E2_SALDO",SD_FTITLE,"SE2"),15},{"E2_PESSOA","@!",FieldDic("E2_PESSOA",SD_FTITLE,"SE2"),10},{"E2_NOME","@!",FieldDic("E2_NOME",SD_FTITLE,"SE2"),40}},,cTopFun,cBotFun,,{|| aAreaBrw := SE2->(getArea()) ,SM1M020(.T.),BrwTitTotal( dDataIni ,dDataFim ,oSayPagar ,oSayReceber ),(oPanelResumo:Free(),oPanelResumo:=SM401Resumo( @oDlgP ,nPeriodo ,oPanelResumo)),restArea(aAreaBrw),dbSeek(xFilial("SE2")+&cTopFun,.T.),oBrw:Refresh() })
		@ 82,BrwSize(oPanelW)-70 SAY "Total :" of oPanelW SIZE 30,9 PIXEL FONT oBold COLOR RGB(80,80,80)
		@ 82,BrwSize(oPanelW)-35 SAY oSayPagar VAR TRANSFORM(nSldoPagar ,"@E 999,999,999,999.99") of oPanelW SIZE 50,9 PIXEL 

		@ 82,10 BUTTON oButton PROMPT "+" SIZE 10 ,7   ACTION {|| aAreaBrw := SE2->(getArea()),SM1M020(.F.,3),eval(bRefresh) ,restArea(aAreaBrw),dbSeek(xFilial("SE2")+&cTopFun,.T.),oBrw:Refresh() } OF oPanelW PIXEL
		@ 82,22 SAY "Incluir Título a Pagar " SIZE 90,7 Of oPanelW FONT oFntVerdana COLOR RGB(80,80,80) PIXEL
		oButton:cToolTip := "Clique aqui para incluir um Título a Pagar"
		@ 92,10 BUTTON oButton PROMPT "+" SIZE 10 ,7   ACTION {|| aAreaBrw := SE2->(getArea()),SM2M040(3) ,eval(bRefresh),restArea(aAreaBrw),dbSeek(xFilial("SE2")+&cTopFun,.T.),oBrw:Refresh()  } OF oPanelW PIXEL
		@ 92,22 SAY "Incluir Documento de Entrada" SIZE 90,7 Of oPanelW FONT oFntVerdana COLOR RGB(80,80,80) PIXEL
		oButton:cToolTip := "Clique aqui para incluir um Documento de Entrada"
		
		DbClearFilter() 

		dbSelectArea("SE1")
		dbSetOrder(9)     

		//cFilterSE1 := 	" E1_FILIAL == '" + xFilial("SE1") + "' .And. E1_SALDO > 0 .And. !(E1_TIPO $ 'A |B |C |M | N |O |P ')""
		dbSetFilter({|| &cFilterSE1 },cFilterSE1)

		cTopFun := "' "+DTOS(dDataIni)+"'"
		cBotFun := "' "+DTOS(dDataFim)+"'"
		dbSeek(xFilial("SE1")+&cTopFun,.T.)
		While !Eof() .And. E1_FILIAL == xFilial("SE1") .And. E1_STATUS+DTOS(E1_VENCREA) <= &cBotFun
			nSldoReceber += SE1->E1_SALDO
			dbSkip()
		End
		dbSeek(xFilial("SE1")+&cTopFun,.T.)
		@ 112,12 SAY "Receitas" of oPanelW SIZE 120,9 PIXEL FONT oBold COLOR RGB(80,80,80)
		@ 113,10 BITMAP oBar2 RESNAME "MYFAIXAE" Of oPanelW SIZE BrwSize(oPanelW),8 NOBORDER When .F. PIXEL ADJUST
		oBrw2 := MaMakeBrow(@oPanelW,"SE1",{120,10,BrwSize(oPanelW),70},,.F.,{{"M1400CAT(SE1->E1_CODCAT)","@!",FieldDic("E1_CODCAT",SD_FTITLE,"SE1"),12,.T.},{"E1_DESCRI","@!",FieldDic("E1_DESCRI",SD_FTITLE,"SE1"),30},{"E1_SALDO","@E 999,999,999,999.99",FieldDic("E1_SALDO",SD_FTITLE,"SE1"),15},{"E1_PESSOA","@!",FieldDic("E1_PESSOA",SD_FTITLE,"SE1"),10},{"E1_NOME","@!",FieldDic("E1_NOME",SD_FTITLE,"SE1"),40}},,cTopFun,cBotFun,,{|| aAreaBrw := SE1->(getArea()) ,SM1M010(.T.)  ,BrwTitTotal( dDataIni ,dDataFim ,oSayPagar ,oSayReceber ),(oPanelResumo:Free(),oPanelResumo:=SM401Resumo( @oDlgP ,nPeriodo ,@oPanelResumo)),restArea(aAreaBrw),dbSeek(xFilial()+&cTopFun,.T.),oBrw2:Refresh() })
		@ 192,BrwSize(oPanelW)-70 SAY "Total :" of oPanelW SIZE 30,9 PIXEL FONT oBold COLOR RGB(80,80,80)
		@ 192,BrwSize(oPanelW)-35 SAY oSayReceber VAR TRANSFORM(nSldoReceber ,"@E 999,999,999,999.99") of oPanelW SIZE 50,9 PIXEL 
		@ 192,10 BUTTON oButton PROMPT "+" SIZE 10 ,7   ACTION {|| aAreaBrw := SE1->(getArea()) ,SM1M010(.F.,3),eval(bRefresh) ,restArea(aAreaBrw),dbSeek(xFilial()+&cTopFun,.T.) ,oBrw2:Refresh() } OF oPanelW PIXEL
		@ 192,22 SAY "Incluir Título a Receber " SIZE 90,7 Of oPanelW FONT oFntVerdana COLOR RGB(80,80,80) PIXEL
		oButton:cToolTip := "Clique aqui para incluir um Título a Receber"
		@ 202,10 BUTTON oButton PROMPT "+" SIZE 10 ,7   ACTION {|| aAreaBrw := SE1->(getArea()),SM4M030(MODEL_OPERATION_INSERT) ,eval(bRefresh),restArea(aAreaBrw),dbSeek(xFilial()+&cTopFun,.T.),oBrw2:Refresh()  } OF oPanelW PIXEL
		@ 202,22 SAY "Incluir Documento de Saida" SIZE 90,7 Of oPanelW FONT oFntVerdana COLOR RGB(80,80,80) PIXEL
		oButton:cToolTip := "Clique aqui para incluir um Documento de Saida"
		
		DbClearFilter() 

	Else
		nLin := 5 
		aValores := {0,0}
		// 7 dias
		If nPeriodo == 4                     			
			For dData := dDataini To dDataFim
				// monta "janela" com os totais de titulos a receber e pagar da data referencia
				aValores := M400ViewRe( @nLin ,20 ,dtoc(dData) ,dData ,dData ,aValores ,1 ,@oPanelW ,@oPanelResumo ,@oDlgP ,nPeriodo )
				nLin +=10
			Next dData

		// 6 meses
		ElseIF nPeriodo == 5                    
			dInicio := dDataIni 
			For dData := dDataIni To dDataFim
				If Month(dData) != Month(dInicio)
					aValores := M400ViewRe( @nLin ,20 ,strzero(month(dInicio),2)+"/"+strzero(year(dInicio),4) ,dInicio ,dData-1 ,aValores ,3 ,@oPanelW ,@oPanelResumo ,@oDlgP ,nPeriodo )
					nLin +=10
					dInicio := dData
				Endif
			Next dData                                                                                                 
			aValores := M400ViewRe( @nLin ,20 ,strzero(month(dInicio),2)+"/"+strzero(year(dInicio),4) ,dInicio ,dData-1 ,aValores ,3 ,@oPanelW ,@oPanelResumo ,@oDlgP ,nPeriodo )
			If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
				nLin +=10
			EndIf
			
		EndIf
	EndIf
	
Return .T.



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MaMakeBrow ³ Autor ³ Edson Maricate       ³ Data ³ 15/07/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta o browse no arquivo.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGA Advanced for Windows                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MaMakeBrow(oWndBrw,cAlias,aCoord,oBrow,lDic,aCampos,cFun,cTopFun,cBotFun,aResource,bViewReg,nBrFreeze)

Local oBrowse
Local oEnable
Local oDisable
Local nAlias
Local lUsado
Local cField
Local cExpr	:= "Empty("+If(cFun==Nil,"  ",cFun)+")"
Local nZ	:= 0


DEFAULT lDic      :=.T.
DEFAULT nBrFreeze := 0
DEFAULT aCampos   :={}
DEFAULT cBotFun   := ""
DEFAULT cTopFun   := ""

If aResource == Nil
	aResource:= {{ "LBTIK"," "},;
				  {"DISABLE"," "}}
EndIf                                   

nBrFreeze:= If(Valtype(nBrFreeze) == "N",nBrFreeze,0)
nAlias   := Select(cAlias)        

dbSelectArea(cAlias)
nAlias := Select()

If !Empty(cTopFun)
	cField := IndexKey()
EndIf

If AliasInDic(cAlias)
	cTopFun := xFilial(cAlias)+IIF(cTopFun==Nil .OR. Empty(cTopFun),"",&(cTopFun))
	cBotFun := xFilial(cAlias)+IIF(cBotFun==Nil .OR. Empty(cTopFun),"",&(cBotFun))
Else
	cTopFun := IIF(cTopFun==Nil,"",&(cTopFun))
	cBotFun := IIF(cBotFun==Nil,"",&(cBotFun))
EndIf

oBrowse   := TcBrowse():New( aCoord[1], aCoord[2], aCoord[3], aCoord[4], , , , oWndBrw ,cField,cTopFun,cBotFun,,bViewReg,,oWndBrw:oFont,,,,, .F.,cAlias, .T.,, .F., , ,.f. )

If !Empty(cFun)
  oEnable  := LoadBitmap( GetResources(), aResource[1][1] ) //"LBTIK"
  oDisable := LoadBitmap( GetResources(), aResource[2][1] ) //"DISABLE"
  oBrowse:AddColumn( TCColumn():New( "",{ || IF(&(cExpr),oEnable,oDisable)},,,, "LEFT", 10, .T., .F.,,,, .T., ))
EndIf
		
If lDic
	dbSelectArea("SX3")
	dbSetOrder(1)
	dbSeek(cAlias)
	While !EOF() .And. (x3_arquivo == cAlias)
	     IF Empty(aCampos)
	       lUsado := X3_BROWSE == "S"
	     Else
	       lUsado := (Ascan(aCampos,AllTrim(X3_CAMPO))>0)
	     Endif
	     If lUsado
			If X3_CONTEXT == "V"
		       oBrowse:AddColumn( TCColumn():New( Trim(x3_titulo), WndIniBrw(x3_campo,nAlias) ,AllTrim(X3_PICTURE),,, if(X3_TIPO=="N","RIGHT","LEFT"), If(X3_TAMANHO>Len(X3_TITULO),3+(X3_TAMANHO*3.7),3+(LEN(X3_TITULO)*3.7)), .F., .F.,,,, .F., ) )
			Else
		       oBrowse:AddColumn( TCColumn():New( Trim(x3_titulo), FieldWBlock( x3_campo, nAlias ),AllTrim(X3_PICTURE),,, if(X3_TIPO=="N","RIGHT","LEFT"), If(X3_TAMANHO>Len(X3_TITULO),3+(X3_TAMANHO*3.7),3+(LEN(X3_TITULO)*3.7)), .F., .F.,,,, .F., ) )
		 	EndIf
	     Endif                                                 
	     dbSkip()
	  EndDo
	  dbSelectArea(cAlias)
Else
	For nz:=1 to Len(aCampos)
		If Len(aCampos[nz]) > 4 .And. aCampos[nz,5]
			oBrowse:AddColumn( TCColumn():New( Trim(aCampos[nz,3]), &('{||'+aCampos[nz,1]+'}'),AllTrim(aCampos[nz,2]),,,if(ValType(Trim(aCampos[nz,3]))=="N","RIGHT","LEFT"),If(aCampos[nz,4]>Len(aCampos[nz,3]),3+(aCampos[nz,4]*3.7),3+(LEN(aCampos[nz,3])*3.7)), .F., .F.,,,, .F., ) )
		Else
			oBrowse:AddColumn( TCColumn():New( Trim(aCampos[nz,3]), FieldWBlock( aCampos[nz,1], nAlias ),AllTrim(aCampos[nz,2]),,,if(ValType(Trim(aCampos[nz,3]))=="N","RIGHT","LEFT"),If(aCampos[nz,4]>Len(aCampos[nz,3]),3+(aCampos[nz,4]*3.7),3+(LEN(aCampos[nz,3])*3.7)), .F., .F.,,,, .F., ) )
		EndIf
	Next nz
EndIf
If nBrFreeze > 0
	oBrowse:nFreeze:=nBrFreeze
EndIf
oBrowse:Refresh()
SysRefresh()            

Return oBrowse

Function A400Mark(nMes,oCalend,dDataIni,dDataFim,nAno)
Local dx

For dx := 1 to Day(LastDay(CTOD("01/"+StrZero(nMes,2,0)+"/"+StrZero(YEAR(dDataini),4,0) )  ))
	If CTOD(StrZero(dx,2,0)+"/"+StrZero(nMes,2,0)+"/"+StrZero(YEAR(dDataini),4,0)) == MsDate()
		oCalend:DelRestri(dx)
		oCalend:AddRestri(dx,CLR_BLUE,CLR_HRED)
	Else
		oCalend:DelRestri(dx)
	EndIf
NExt dx
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o array do ListBox.                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For dx:= dDataIni to dDataFim
	IF Month(dx) == nMes .And. nAno == YEAR(dx)
		If dx <> MsDate()
			oCalend:AddRestri(Day(dx),CLR_BLUE,CLR_BLUE)
		EndIf
	EndIf
Next i


Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M400Flx  ³ Autor ³ Edson Maricate        ³ Data ³ 09.06.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de controle do Fluxo de Caixa                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M400Flx(oCBX,oPanelW,oDlgP,oPanelS,dDataRef,oGraphic,nPeriodo,oCalend,oPanelResumo,dDTCustF)

Local aCBX400Agf := {"Próximos 7 dias","Próximos 30 Dias","Próximos 90 Dias","Até o Final do Ano","Próximos 360 Dias"}
Local aList	     := {}
Local aColunas   := {}
Local aValores   := {}

Local cArq       := CriaTrab(,.F.)

Local dDataIni	 
Local dDataFim
Local dData
Local dInicio

Local nx            
Local nSldoReceber := 0
Local nSldoPagar   := 0
Local nLin         := 0
Local nSerie 
Local nBrowseSize  := 0 

Local cCBX400Agf 

Local lInic := (dDataRef	== Nil)

Local oList
Local oBrw
Local oBrw2
Local oBold
Local oGet
Local oCBX400Agf
Local oFntVerdana
Local X	:= ""
Local nSaldoIni    := 0

Pergunte("M1M400",.F.)

DEFAULT dDataRef := MsDate()
DEFAULT nPeriodo := 1

DEFINE FONT oFntVerdana NAME "Verdana" SIZE 0, -10 BOLD
DEFINE FONT oBold NAME "Arial" SIZE 0, -11 BOLD 
Do Case
	Case nPeriodo == 1
		dDataIni := dDataRef
		dDataFim := dDataRef+6
	Case nPeriodo == 2
		dDataIni := dDataRef 
		dDataFim := dDataRef + 30
	Case nPeriodo == 3
		dDataini := dDataRef
		dDataFim := dDataRef + 90
	Case nPeriodo == 4
		dDataini := dDataRef
		dDataFim := CTOD("31/12/"+Str(YEAR(dDataRef)))
	Case nPeriodo == 5
		dDataini := dDataRef
		dDataFim := dDataRef + 360
EndCase

If lInic
	bRefAll := {|| (nPeriodo := oCBX400Agf:nAT , dDataRef := oCalend:dDiaAtu,(oPanelResumo:Free(),oGraphic:Free(),oPanelW:FreeChildren(),M400flx(,@oPanelW,@oDlgP,@oPanelS,@dDataRef,@oGraphic,@nPeriodo,@oCalend,@oPanelResumo)))  }	

	@ 6 ,10 SAY "Período" of oPanelS SIZE 120,9 PIXEL  COLOR RGB(80,80,80) FONT oBold
	oPanelS:nBottom := 123

	@ 15,10 COMBOBOX oCBX400Agf VAR cCBX400Agf ITEMS aCBX400Agf SIZE 65,120 OF oPanelS PIXEL VALID (nPeriodo := oCBX400Agf:nAT , dDataRef := oCalend:dDiaAtu,(oPanelResumo:Free(),oGraphic:Free(),oPanelW:FreeChildren(),FwMSGRun(, {|| lBusy := .T., M400flx(,@oPanelW,@oDlgP,@oPanelS,@dDataRef,@oGraphic,@nPeriodo,@oCalend,@oPanelResumo), lBusy := .F.  }, "Processando...")) )

	@ 21,21  BUTTON oX PROMPT  "" SIZE 0,0   ACTION {|| Nil}  OF oDlgP PIXEL 
	
	@ 30,10 BUTTON oButton PROMPT "!" SIZE 10 ,7   ACTION {|| Pergunte("M1M400",.T.), (oPanelResumo:Free(),oGraphic:Free(),oPanelW:FreeChildren(),FwMSGRun(, {|| lBusy := .T., M400flx(,@oPanelW,@oDlgP,@oPanelS,@dDataRef,@oGraphic,@nPeriodo,@oCalend,@oPanelResumo), lBusy := .F. }, "Processando...") ) } OF oPanelS PIXEL

	@ 30,22 SAY "Parametros do Fluxo de Caixa" SIZE 90,7 Of oPanelS FONT oFntVerdana COLOR RGB(80,80,80) PIXEL
	oButton:cToolTip := "Clique aqui para visualizar ou alterar os parametros desta consulta"

	oCalend:=MsCalend():New(2,10,oPanelS)
	oCalend:Hide()
	oCalend:ColorDay(1,CLR_HRED)
	oCalend:ColorDay(7,CLR_HRED)
	oCalend:dDiaAtu:=dDataRef
// Eventos

	oCalend:bChange	   := {|| dDataRef := oCalend:dDiaAtu,(oPanelW:Hide(),oPanelResumo:Free(),oGraphic:Free(),oPanelW:FreeChildren(),M400flx(,@oPanelW,@oDlgP,@oPanelS,@dDataRef,@oGraphic,@nPeriodo,@oCalend,@oPanelResumo),oPanelW:Show()) }

	
EndIf  


aFluxo := Fluxo(StrZero(DAY(dDataFim),2)+"/"+StrZero(MONTH(dDataFim),2)+"/"+Str(YEAR(dDataFim),4)+Alltrim(Str(MV_PAR01))+Str(MV_PAR02,1,0)+Str(MV_PAR03,1,0)+Str(MV_PAR04,1,0)+StrZero(DAY(MV_PAR05),2)+"/"+StrZero(MONTH(MV_PAR05),2)+"/"+Str(YEAR(MV_PAR05),4)+STR(MV_PAR06,1,0),dDataIni)

SM402ResFlx( @oDlgP ,dDataRef ,@oPanelResumo,aFluxo )	
 
oDlgP:CoorsUpdate() 
oPanelW:CoorsUpdate()
nBrowseSize := BrwSize(oPanelW)

//
// Montagem do fluxo de caixa
//

aAdd(aColunas,{"DAT","D",8,0})
aadd( aColunas ,{"DESC","C",90,0})
aadd( aColunas ,{"SAL","N",14,2})
aadd( aColunas ,{"CSTAT","C",15,0})
aadd( aColunas ,{"DIAS","N",14,2})

//calcular saldos iniciais
nSaldoIni := SmSaldoIni(dDataIni)

cArquivo := CriaTrab(,.F.)

dbCreate(cArquivo,aColunas)
dbUseArea(.T.,,cArquivo,cArquivo,.F.,.F.)

@ 103,5 MSGRAPHIC oGraphic SIZE 393,134 OF oPanelW PIXEL

oGraphic:Hide()
oGraphic:l3D := .F.
oGraphic:SetMargins( 20, 12, 1, 25 )

oGraphic:SetGradient( GDBOTTOMTOP, RGB(216,229,248), RGB(216,229,248))
oGraphic:SetTitle( ,"Saldo Projetado", CLR_GREEN, A_RIGHTJUS , GRP_FOOT  ) 
oGraphic:SetLegenProp( GRP_SCRRIGHT, CLR_WHITE, GRP_SERIES, .F. )
oGraphic:SetLegenProp( GRP_SCRBOTTOM,  CLR_WHITE, GRP_VALUES, .F.)
nSerie   := oGraphic:CreateSerie(GRP_AREA)

//inserir saldo inicial no gráfico
oGraphic:Add(nSerie, Int(nSaldoIni), strzero(day(dDataIni),2)+"/"+strzero(month(dDataIni),2) ,RGB(85,85,196))
dbSelectArea(cArquivo)
For nx := 1 to Len(aFluxo)
	If aFluxo[nx,8] == 2
		RecLock(cArquivo,.T.)
		DAT := aFluxo[nx][4]
		DESC:= aFluxo[nx][6]
		SAL := aFluxo[nx][7]
		CSTAT := aFluxo[nx,9]
		DIAS := aFluxo[nx,10]
		MsUnlock()
	ElseIf aFluxo[nx,8] == 3
		RecLock(cArquivo,.T.)
		DAT := aFluxo[nx][4]
		DESC:= aFluxo[nx][6]
		SAL := -aFluxo[nx][7]
		CSTAT := aFluxo[nx,9]
		DIAS := aFluxo[nx,10]
		MsUnlock()
	ElseIf aFluxo[nx,8] == 4
		RecLock(cArquivo,.T.)
		DAT := aFluxo[nx][4]
		DESC:= aFluxo[nx][6]
		SAL := aFluxo[nx][7]
		CSTAT := aFluxo[nx,9]
		DIAS := aFluxo[nx,10]
		
		If aFluxo[nx][7] > 0 
			// Inserido valor inteiro "Int(aFluxo[nx][7])" pois o objeto oGraphic não comporta casas decimais acima de um determinado valor
			oGraphic:Add(nSerie, Int(aFluxo[nx][7]), strzero(day(DAT),2)+"/"+strzero(month(DAT),2) ,RGB(85,85,196))
		Else
			oGraphic:Add(nSerie, Int(aFluxo[nx][7]),strzero(day(DAT),2)+"/"+strzero(month(DAT),2) ,RGB(196,124,124))
		EndIf
		MsUnlock()
	EndIf
Next 
dbGotop()

oGraphic:Show()
oCalend:bChangeMes := {|| A400Mark(Month(oCalend:dDiaAtu),oCalend,dDataIni,dDataFim,YEAR(oCalend:dDiaAtu)) }
Eval(oCalend:bChangeMes)                       

@ 2,12 SAY "Fluxo de Caixa" of oPanelW SIZE 120,9 PIXEL FONT oBold COLOR RGB(80,80,80)
@ 3,10 BITMAP oBar RESNAME "MYFAIXAE" Of oPanelW SIZE nBrowseSize,8 NOBORDER When .F. PIXEL ADJUST

oList := MaMakeBrow(@oPanelW,cArquivo,{10,10,nBrowseSize,90},,.F.,;
						{	{"DAT"	,	""						,	"Data"						,	7	} ;
						,	{"DESC"	,	"@!"					,	"Descricao"					,	40	} ;
						,	{"SAL"	,	"@E 99,999,999,999.99"	,	"Saldo"						,	15	} ;
						,	{"CSTAT",	"@!"					,	"Status"					,	15	} ;
						,	{"DIAS"	,	"@!"					,	"Dias previstos/atrasados"	,	6	} ;
						}	,,,,,,	1)

If FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
	//Projeto BSB
	nPsBSB := 200
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M400ViewReºAutor  ³Reynaldo Miyashita  º Data ³  11.08.2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Montagem da janela de tarefas de receitas e despesas,      º±±
±±º          ³  onde será mostrado o saldo pendente.                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ExpN1 - Linha inicial para os objetos                       ³±±
±±³          ³ExpN2 - Coluna inicial para os objetos                      ³±±
±±³          ³ExpD3 - Data para calculo dos titulos em atraso             ³±±
±±³          ³ExpO4 - Objeto onde vai ser montado os objetos              ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M400ViewRe( nLinIni ,nColIni ,cTitulo ,dDataIni ,dDataFim ,aAcumulados ,nPer ,oPanelW ,oPanelResumo ,oDlgP ,nPeriodo )
Local aArea        := GetArea()
Local nSldPagar    := 0
Local nSldReceber  := 0   
Local nAcumPagar   := 0
Local nAcumReceber := 0   
Local oSideBar ,oBMP

	nAcumPagar   := aAcumulados[1]
	nAcumReceber := aAcumulados[2]
	
	// cabecalho e titulo da janela de tarefas
	@nLinIni ,nColIni BUTTON oButton PROMPT cTitulo SIZE 35 ,9 ;
			ACTION {||&("ViewTitPgRc( ctod('" +dtoc(dDataIni)+"') ,ctod('" +dtoc(dDataFim)+"'),'"+cTitulo+"')"),lRefresh := .T. } ;
			OF oPanelW PIXEL
	oButton:cToolTip := "Clique aqui para visualizar os títulos"
	@ nLinIni ,nColIni BITMAP oBar2 RESNAME "MYFAIXAE" Of oPanelW SIZE 212,8 NOBORDER  PIXEL ADJUST //ON CLICK (oPanelS:SetFocus(),oCalend:dDiaAtu := dData,nPeriodo := 1 , oCBX:nAT := 1 , Eval(oCBX:bValid))

	
	nLin := -8
	nCol := 0
	nLinIni += 8
	@ nLinIni, nColIni SCROLLBOX oSideBar SIZE 45,212 Of oPanelW PIXEL
	nLinIni	+= 47
		
	nLin += 10	
	@ nLin ,nCol+73  SAY "Na Data" SIZE 60,8 Of oSideBar FONT oBold COLOR RGB(80,80,80) PIXEL
	@ nLin ,nCol+150 SAY "Acumulado" SIZE 60,8 Of oSideBar FONT oBold COLOR RGB(80,80,80) PIXEL
	
	nLin += 05
	@ nLin ,10 BITMAP oBmp RESNAME "MYSEP" Of oSideBar SIZE 190,8 NOBORDER When .F. PIXEL
	
	// títulos a pagar 
	dbSelectArea("SE2")
	SE2->(dbSetOrder(4)) //DTOS(E2_VENCREA)+E2_NOME+E2_NUM+E2_PARCELA
	SE2->(dbSeek(xFilial("SE2")+dtos(dDataIni),.T.))
	While ! eof() .AND. xFilial("SE2") == SE2->E2_FILIAL .AND. ( DTOS(SE2->E2_VENCREA)>=dtos(dDataIni) .AND. DTOS(SE2->E2_VENCREA)<=dtos(dDataFim) )
		If SE2->E2_VALOR >= SE2->E2_SALDO
			nSldPagar += SE2->E2_SALDO
		Endif
		SE2->(dbSkip())
	End
	nAcumPagar += nSldPagar
	
	nLin += 05
	@ nLin ,nCol+12 SAY "A Pagar" SIZE 60,8 Of oSideBar FONT oBold COLOR RGB(80,80,80) PIXEL
	@ nLin ,nCol+73 SAY Transform( nSldPagar ,"@E 999,999,999,999.99")  SIZE 45,8 Of oSideBar PIXEL  

	@ nLin ,nCol+150 SAY Transform( nAcumPagar ,"@E 999,999,999,999.99")  SIZE 45,8 Of oSideBar PIXEL  

	// títulos a receber 
	dbSelectArea("SE1")
	SE1->(dbSetOrder(4)) //DTOS(E1_VENCREA)+E1_NOME+E1_NUM+E1_PARCELA
	SE1->(dbSeek(xFilial("SE1")+dtos(dDataIni),.T.))
	While ! eof() .AND. SE1->E1_FILIAl == xFilial("SE1") .AND. ( DTOS(SE1->E1_VENCREA)>=dtos(dDataIni) .AND. DTOS(SE1->E1_VENCREA)<=dtos(dDataFim) )
		If SE1->E1_VALOR >= SE1->E1_SALDO
			nSldReceber += SE1->E1_SALDO
		Endif
		SE1->(dbSkip())
	End
	nAcumReceber += nSldReceber

	nLin += 10
	@ nLin ,nCol+12 SAY "A Receber" SIZE 65,8 Of oSideBar FONT oBold COLOR RGB(80,80,80) PIXEL
	@ nLin ,nCol+73 SAY Transform( nSldReceber ,"@E 999,999,999,999.99")  SIZE 45,8 Of oSideBar PIXEL  

	@ nLin ,nCol+150 SAY Transform( nAcumReceber ,"@E 999,999,999,999.99")  SIZE 45,8 Of oSideBar PIXEL  
	
	nLin += 05
	@ nLin ,10 BITMAP oBmp RESNAME "MYSEP" Of oSideBar SIZE 190,8 NOBORDER When .F. PIXEL
	        
	// Saldo total em titulos atrasados
	nLin += 05
	@ nLin ,nCol+35 SAY "Total : "  SIZE 60,8 Of oSideBar SIZE 60,8 FONT oBold COLOR RGB(80,80,80) PIXEL
	@ nLin ,nCol+73 SAY Transform( nSldReceber-nSldPagar ,"@E 999,999,999,999.99")  SIZE 45,8 Of oSideBar PIXEL  
	@ nLin ,nCol+150 SAY Transform( nAcumReceber-nAcumPagar ,"@E 999,999,999,999.99")  SIZE 45,8 Of oSideBar PIXEL  
	
	restArea(aArea)
	
Return({nAcumPagar,nAcumReceber})


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ BrwSize    ³ Autor ³ Edson Maricate       ³ Data ³15/07/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Devolve o tamanho da dimensao X do objeto                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGA Advanced for Windows                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function BrwSize(oObj,nBorder,nMinSIZE)
Local nRet
DEFAULT nMinSIZE  := 180
DEFAULT nBorder   := 25

oObj:CoorsUpdate()
nRet := (oObj:nRight-oObj:nLeft)/2-nBorder

If nRet < nMinSize
	nRet := nMinSize
EndIf

Return nRet



Function ViewTitPgRc( dDataIni, dDataFim ,cTitulo)

Local oDlgPTit
Local oBrwPg
Local oBrwRc
Local oBarTit
Local oBarTit2
Local oPanelI
Local oPanelP
Local oFntVerdana 
Local oSayPagar
Local oSayReceber
Local cTopFun
Local cBotFun

Local nSldoPagar := 0
Local nSldoReceber := 0 
Local aAreaBrw := {}
Local bRefresh := {|| BrwTitTotal( dDataIni ,dDataFim ,oSayPagar ,oSayReceber ),oBrwPg:Refresh() ,oBrwRC:Refresh() }

Local aArea := getArea()
  
	DEFINE FONT oFntVerdana NAME "Verdana" SIZE 0, -10 BOLD
	
	DEFINE MSDIALOG oDlgPTit FROM 0,0  TO 500,560 TITLE "Títulos do periodo - "+cTitulo  Of oWndP PIXEL //STYLE nOR(WS_VISIBLE,WS_POPUP)
	oDlgPTit:CoorsUpdate()	
	
	// painel Inferior para os botões e saldo bancario atual
	oPanelI := TPanel():New(2,2,'',oDlgPTit, , .T., .T.,, ,30,30,.T.,.T. )
	oPanelI:Align := CONTROL_ALIGN_BOTTOM
	// painel Plrincipal para o browse de extrato bancario
	oPanelP := TPanel():New(2,2,'',oDlgPTit, , .T., .T.,, ,20,20,.T.,.T. )
	oPanelP:Align := CONTROL_ALIGN_ALLCLIENT

	dbSelectArea("SE2")
	dbSetOrder(7)     
	cTopFun := "' "+DTOS(dDataIni)+"'"
	cBotFun := "' "+DTOS(dDataFim)+"'"
	dbSeek(xFilial("SE2")+&cTopFun,.T.)
	While !Eof() .And. E2_FILIAL == xFilial("SE2") .And. E2_STATUS+DTOS(E2_VENCREA) <= &cBotFun
		nSldoPagar += SE2->E2_SALDO
		dbSkip()
	End
	dbSeek(xFilial("SE2")+&cTopFun,.T.)


	@ 12,12 SAY "Despesas" of oPanelP SIZE 120,9 PIXEL FONT oBold COLOR RGB(80,80,80)
	@ 13,10 BITMAP oBarTit RESNAME "MYFAIXAE" Of oPanelP SIZE BrwSize(oDlgPTit),8 NOBORDER When .F. PIXEL ADJUST
	oBrwPg := MaMakeBrow(@oPanelP,"SE2",{20,10,BrwSize(oPanelP),70},,.F.,{{"M1400CAT(SE2->E2_CODCAT)","@!","Categoria",12,.T.},{"E2_DESCRI","@!","Descricao",40},{"E2_SALDO","@E 999,999,999,999.99","Saldo",50}},,cTopFun,cBotFun,,{|| aAreaBrw := SE2->(getArea()) ,SM1M020(.T.) ,restArea(aAreaBrw),dbSeek(xFilial()+&cTopFun,.T.),eval(bRefresh )  })
	@ 92,180 SAY "Total :" of oPanelP SIZE 30,9 PIXEL FONT oBold COLOR RGB(80,80,80)
	@ 92,210 SAY oSayPagar VAR TRANSFORM(nSldoPagar ,"@E 999,999,999,999.99") of oPanelP SIZE 50,9 PIXEL 
	
	@ 92,10 BUTTON oButton PROMPT "+" SIZE 10 ,7   ACTION {|| aAreaBrw := SE2->(getArea()) ,SM1M020(.F.,3) ,restArea(aAreaBrw) ,dbSeek(xFilial()+&cTopFun,.T.),eval(bRefresh) } OF oPanelP PIXEL
	@ 92,22 SAY "Incluir Título a Pagar " SIZE 90,7 Of oPanelP FONT oFntVerdana COLOR RGB(80,80,80) PIXEL
	oButton:cToolTip := "Clique aqui para incluir um Título a Pagar"
	@102,10 BUTTON oButton PROMPT "+" SIZE 10 ,7   ACTION {|| aAreaBrw := SE2->(getArea()) ,SM2M040(3) ,restArea(aAreaBrw),dbSeek(xFilial()+&cTopFun,.T.),eval(bRefresh) } OF oPanelP PIXEL
	@102,22 SAY "Incluir Documento de Entrada" SIZE 90,7 Of oPanelP FONT oFntVerdana COLOR RGB(80,80,80) PIXEL
	oButton:cToolTip := "Clique aqui para incluir um Documento de Entrada"


	dbSelectArea("SE1")
	dbSetOrder(9)     
	cTopFun := "' "+DTOS(dDataIni)+"'"
	cBotFun := "' "+DTOS(dDataFim)+"'"
	dbSeek(xFilial("SE1")+&cTopFun,.T.)
	While !Eof() .And. xFilial("SE1") == E1_FILIAL .And. E1_STATUS+DTOS(E1_VENCREA) <= &cBotFun
		nSldoReceber += SE1->E1_SALDO
		dbSkip()
	End
	dbSeek(xFilial("SE1")+&cTopFun,.T.)

	@ 122,12 SAY "Receitas" of oPanelP SIZE 120,9 PIXEL FONT oBold COLOR RGB(80,80,80)
	@ 123,10 BITMAP oBarTit2 RESNAME "MYFAIXAE" Of oPanelP SIZE BrwSize(oPanelP),8 NOBORDER When .F. PIXEL ADJUST
	oBrwRC := MaMakeBrow(@oPanelP,"SE1",{130,10,BrwSize(oPanelP),70},,.F.,{{"M1400CAT(SE1->E1_CODCAT)","@!","Categoria",12,.T.},{"E1_DESCRI","@!","Descricao",40},{"E1_SALDO","@E 999,999,999,999.99","Saldo",50}},,cTopFun,cBotFun,,{|| aAreaBrw := SE1->(getArea()) ,SM1M010(.T.) ,restArea(aAreaBrw) ,	dbSeek(xFilial()+&cTopFun,.T.),eval(bRefresh) })
	@ 202,180 SAY "Total :" of oPanelP SIZE 30,9 PIXEL FONT oBold COLOR RGB(80,80,80)
	@ 202,210 SAY oSayReceber VAR TRANSFORM(nSldoReceber ,"@E 999,999,999,999.99") of oPanelP SIZE 50,9 PIXEL 
	
	@ 202,10 BUTTON oButton PROMPT "+" SIZE 10 ,7   ACTION {|| aAreaBrw := SE1->(getArea()) ,SM1M010(.F.,3) ,restArea(aAreaBrw) ,dbSeek(xFilial()+&cTopFun,.T.),eval(bRefresh) } OF oPanelP PIXEL
	@ 202,22 SAY "Incluir Título a Receber " SIZE 90,7 Of oPanelP FONT oFntVerdana COLOR RGB(80,80,80) PIXEL
	oButton:cToolTip := "Clique aqui para incluir um Título a Receber"
	@ 212,10 BUTTON oButton PROMPT "+" SIZE 10 ,7   ACTION {|| aAreaBrw := SE1->(getArea() ),SM4M030(3) ,restArea(aAreaBrw) 	,dbSeek(xFilial()+&cTopFun,.T.),eval(bRefresh) } OF oPanelP PIXEL
	@ 212,22 SAY "Incluir Documento de Saida" SIZE 90,7 Of oPanelP FONT oFntVerdana COLOR RGB(80,80,80) PIXEL
	oButton:cToolTip := "Clique aqui para incluir um Documento de Saida"
	
	@ 8 ,230 BUTTON oBtnClose PROMPT "Fechar" SIZE 35 ,9   ACTION {||oDlgPTit:End() } OF oPanelI PIXEL
	
	ACTIVATE MSDIALOG oDlgPTit CENTERED 

	restArea(aArea )
	
Return( .T. )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M400COM  ³ Autor ³ Bruno Sobieski        ³ Data ³ 31.07.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Menu por processos Compras                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M400Com(oPanelW,oDlgP,oPanelS,cMenuAccess,oPanelResumo)
Local aMenuPad   :=Array(4)
Local aMenuCad   :={}

oPanelW:Align := CONTROL_ALIGN_ALLCLIENT
oDlgP:Align := CONTROL_ALIGN_ALLCLIENT
oDlgP:CoorsUpdate()	

//Monta o menu de cadastros
AAdd(aMenuCad,"010010010") //Pessoa
AAdd(aMenuCad,"010010020") //"Produto"
AAdd(aMenuCad,"010010030") //"Grupo de Produto"
AAdd(aMenuCad,"010010040") //"Tipos de Entrada Saida"
AAdd(aMenuCad,"010010050") //"CFOP"
AAdd(aMenuCad,"010010060") //"Condição de Pagamento"
AAdd(aMenuCad,"010010170") //"Unidade de Medida"
AAdd(aMenuCad,"010010180") //"Armazém"
AAdd(aMenuCad,"010010210") //"Produto x Fornecedor"
MenuCadRel(oPanelS,aMenuCad,cMenuAccess,,@oPanelW)

//Monta o menu por processos
aMenuPad[1]:=	{{"020010020","COM_SC_PP",{"020010121"}},{"020010010","COM_SC",{"020020010"}}}
aMenuPad[2]:=	{{"02001002510","COM_GERA_COT",{"020020120"}} ,{"02001002520","COM_ATU_COT",{"020020120"}},{"02001002530","COM_ANA_COT",{"020020120"}}  }
aMenuPad[3]:=	{{"020010030","COM_PC",{"020020040","020020020","020020110"}}  }
aMenuPad[4]:=	{{"020010060","COM_NFE",{"020020080","020020030","020020060","020020130","050020160"}},{"020010090","COM_CONHEC_FRETE",{"020020140","050020160"}}  }
MenuProc(oPanelW,aMenuPad,cMenuAccess,"Processo de compras","COM_PROC.PNG")



Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M400FAT  ³ Autor ³ Bruno Sobieski        ³ Data ³ 31.07.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Menu por processos Faturamento                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M400Fat(oPanelW,oDlgP,oPanelS,cMenuAccess)
Local aMenuPad   :=Array(4)
Local aMenuCad   :={}

oDlgP:CoorsUpdate()	

					
//Monta o menu dos principais cadastros do processo
AAdd(aMenuCad,"010020050") //"Tipo de Serviço"
AAdd(aMenuCad,"010010150") //"Região"
AAdd(aMenuCad,"010010160") //"Ramo de Atividade"
AAdd(aMenuCad,"010010090") //"Tabela de Preço"
AAdd(aMenuCad,"010010020") //"Produto"
AAdd(aMenuCad,"010010060") //"Condição de Pagamento"
AAdd(aMenuCad,"010010080") //"Categoria Financeira"
AAdd(aMenuCad,"010010190") //"Regra de Comissão"
AAdd(aMenuCad,"010010110") //"Endereço Alternativo"
AAdd(aMenuCad,"010010010") //"Pessoa"
AAdd(aMenuCad,"010010030") //"Grupo de Produto"
AAdd(aMenuCad,"010010040") //"Tipos de Entrada Saida"
AAdd(aMenuCad,"010010050") //"CFOP"

AAdd(aMenuCad,"010010170") //"Unidade de Medida"
AAdd(aMenuCad,"010010180") //"Armazém"
MenuCadRel(oPanelS,aMenuCad,cMenuAccess,,@oPanelW)


//Monta o menu por processos
aMenuPad[1]:=	{{"040010060","FAT_FPV",{"040020210"}}}//Formacao do preco de venda
aMenuPad[2]:=	{{"040010010","FAT_OS",{"040020170"}}}//OS
aMenuPad[3]:=	{{"040010020","FAT_PV",{"040020040","040020110","040020210","040020100"} },{"040010120","FAT_ROTA",{"040020190"} } } //Pedido de venda#ROTA
aMenuPad[4]:=	{{"040010050","FAT_NF",{"040020090","040020010" ,"040020020" ,"040020030" ,"040020180" ,"040020150" ,"040020130" ,"040020140" ,"040020160","040020200","050020160","040020050"	} },{"040010100","FAT_NF-E",{}},{"040010110","FAT_NFS-E",{} }}  //Dc SAida#NFe#NFSe
MenuProc(oPanelW,aMenuPad,cMenuAccess,"Processo de faturamento","FAT_PROC.PNG")


Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M400MAN  ³ Autor ³ Bruno Sobieski        ³ Data ³ 31.07.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Menu por processos Manufatura                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M400Man(oPanelW,oDlgP,oPanelS,cMenuAccess)
Local aMenuPad   :=Array(4)
Local aMenuCad   :={}

oDlgP:CoorsUpdate()	

//Monta o menu de cadastros
AAdd(aMenuCad,"010010030") //"Grupo de Produto"
AAdd(aMenuCad,"030010010") //"Tipo de Movimentação"
AAdd(aMenuCad,"010010170") //"Unidade de Medida"
AAdd(aMenuCad,"010010180") //"Armazém"

MenuCadRel(oPanelS,aMenuCad,cMenuAccess,,@oPanelW)

//Monta o menu por processos
aMenuPad[1]:=	{{"010010020","PRD_PROD",{"030020010","030020030","030020040","030020050","030020070","030020080","030020090","030020100","030020110"} } ,;
				    {"030010020","PRD_SI",{}},{"030010030","PRD_SE",{"030020030","030020070"}},{"030010050","PRD_EP",{"030020020"}} }//"PRODUTO"##"Saldos Iniciais"##"Saldos em Estoque"##"Estrutura"
aMenuPad[2]:=	{{"020010020","PRD_SCPP",{"020010121"}},{"030010060","PRD_OP",{"030020060"}},{"030010130","PRD_GOP",{"030020060"}},{"030010070","PRD_AE",{}}} //"Ordem de Produção"##"Geração de Ordem de Produção"##"Ajuste de Empenhos"
aMenuPad[3]:=	{{"030010040","PRD_MI",{"030020040","030020050","030020080","030020090"}} ,{"030010080","PRD_TRF",{"030020040","030020050","030020080","030020090"}},{"030010090","PRD_INV",{"030020130"}}} ////"Internos"##"Transferência"##"Inventário"  
aMenuPad[4]:=	{{"030010100","PRD_RSE",{}},{"030010110","PRD_RCR",{}},{"030010120","PRD_FECH",{"030020120"}}  }//"Recálculo Sdo Estoque" ##"Custo de Reposição"##"Fechamento"

MenuProc(oPanelW,aMenuPad,cMenuAccess,"Processo de manufatura/estoque","MAN_PROC.PNG")


Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M400FIN  ³ Autor ³ Bruno Sobieski        ³ Data ³ 31.07.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Menu por processos Contas a receber/Contas a pagar         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M400Fin(oPanelW,oDlgP,oPanelS,cMenuAccess)
Local aMenuPad   :=Array(3)
Local aMenuCad   :={}
oDlgP:CoorsUpdate()	

//Monta o menu de cadastros
AAdd(aMenuCad, "010010080" )	//"Categoria Financeira"
AAdd(aMenuCad, "010010100" )	//"Banco"
AAdd(aMenuCad, "010010120" )	//"Exercício"

AAdd(aMenuCad, "010010010" ) 	//"Pessoa"
AAdd(aMenuCad, "010010070010") //"Centro de Custo"
AAdd(aMenuCad, "010010070020") //"Criterios de Rateio	"

MenuCadRel(oPanelS,aMenuCad,cMenuAccess,,@oPanelW)

//Monta o menu por processos
aMenuPad[1]:=	{{"050010010","FIN_CR",{"050020030","050020050","050020070","050020080","050020190","050020180","050020170","050020160"}} }//"Ctas a Receber"
aMenuPad[2]:=	{{"050010020","FIN_CP",{"050020040","050020050","050020080","050020090","050020200","050020180","050020170","050020160"}} ,{"050010030","FIN_MC",{}}} //"Ctas a Pagar" ##"Manut. Comissões"
aMenuPad[3]:=	{{"050010140","FIN_CNAB",{"050020210010","050020210020","050020210030","050020210040"}},{"050010060","FIN_TP",{}}  }//"Manut. CNAB" ##"Transações Prog."

MenuProc(oPanelW,aMenuPad,cMenuAccess,"Controle de contas a receber/pagar","FIN_CRCP.PNG")
Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M400TES  ³ Autor ³ Bruno Sobieski        ³ Data ³ 31.07.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Menu por processos Tesouraria                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M400TES(oPanelW,oDlgP,oPanelS,cMenuAccess)
Local aMenuPad   :=Array(4)
Local aMenuCad   :={}

oDlgP:CoorsUpdate()	

//Monta o menu de cadastros
AAdd(aMenuCad, "010010080" )	//"Categoria Financeira"
AAdd(aMenuCad, "010010100" )	//"Banco"
AAdd(aMenuCad, "010010120" )	//"Exercício"
AAdd(aMenuCad, "010010010" ) 	//"Pessoa"
AAdd(aMenuCad, "010010070010") //"Centro de Custo"
AAdd(aMenuCad, "010010070020") //"Criterios de Rateio	"

MenuCadRel(oPanelS,aMenuCad,cMenuAccess,,@oPanelW)

//Monta o menu por processos
aMenuPad[1]:=	{{"050010070","FIN_OE",{"050020060"}} }//"OrctoXExercicio"
aMenuPad[2]:=	{{"050010040","FIN_SB",{"050020001","050020010","050020020"}},{"050010110","FIN_RSB",{}} }//"Saldos Bancarios"##"Recalculo saldos bancarios"
aMenuPad[3]:=	{{"050010140","FIN_CNAB",{"050020210010","050020210020","050020210030","050020210040"}} }//"Manut. CNAB" 
aMenuPad[4]:=	{{"050010050","FIN_MB",{"050020001","050020010","050020220","050020020","050020180"}} ,{"050010120","FIN_IEB",{}},{"050010130","FIN_CA",{"050020170"}}} //"Mov. Bancário"##"Importação de Arquivos QIF"  ##"Cheque Avulso"

MenuProc(oPanelW,aMenuPad,cMenuAccess,"Processo de tesouraria","FIN_TES.PNG")

Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M400Orc  ³ Autor ³ Edson maricate        ³ Data ³ xx.xx.xx ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Visualização orçamento                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
                  
Function M400Orc(oCBX,oPanelW,oDlgP,oPanelS,dDataRef,oGraphic,nPeriodo,oCalend,oPanelResumo,dDataIni,dDataFim,oGetIni,oGetFim,oSayIni,oSayFim)
Local nx
Local oList
Local oList2
Local oBold
Local oFntVerdana 
Local oFntArial 
Local oGet
Local aCBX400Agf := {"Ano Retrasado" ,"Ano Passado" ,"Últimos 6 Meses" ,"Últimos 2 Meses" ,"Mês Passado" ,"Mês Atual" ,"Neste Ano até o mês atual" ,"Neste Ano" ,"Próximo Mês" ,"Próximos 2 Meses" ,"Próximo Ano","Customizado"}
Local oCBX400Agf
Local cCBX400Agf 
Local dData
Local X	:= ""
Local aList	:= {}
Local aColunas	:= {}
Local lInic := (dDataRef == Nil)
Local nSldoReceber := 0
Local nSldoPagar := 0
Local nLin := 0
Local nSerie
Local nVlrOrc  := 0
Local nVlrReal := 0
Local aResumo  := {}
Local cFileCateg := ""
Local lExiste := .F.
Local nCatTotOrc := 0
Local nCatTotReal := 0
Local lTotCat := .F.
Local cMascNat := GetMv("MV_MASCNAT")
Local nTamMasc := 0
Local nTam := 0
Local nCount := 0 
Local nPos := 0
Local aNiveis := {}
Local aSEC		:= {}
Local cCodOld := ""
Local bDlbClick := {||}
Local cFilSEC   := xFilial("SEC")
Local cFilSED   := xFilial("SED")
Local cFilSEF   := xFilial("SEF")
Local cFilSE5   := xFilial("SE5")
Local nSEDRecNo := 0
Local cCatSup   := ""
Local nI         := 0
DEFAULT dDataRef := MsDate()
DEFAULT nPeriodo := 6

	DEFINE FONT oBold NAME "Arial" SIZE 0, -11 BOLD 
	DEFINE FONT oFntArial NAME "Arial" SIZE 0, -11 
	DEFINE FONT oFntVerdana NAME "Verdana" SIZE 0, -10 BOLD
	
	Do Case 		
		Case nPeriodo == 1 // Ano Retrasado
			dDataIni := CTOD("01/01/"+Strzero(YEAR(dDataRef)-2,4))
			dDataFim := CTOD("31/12/"+Strzero(YEAR(dDataRef)-2,4))
			
		Case nPeriodo == 2 // Ano Passado
			dDataIni := CTOD("01/01/"+Strzero(YEAR(dDataRef)-1,4))
			dDataFim := CTOD("31/12/"+Strzero(YEAR(dDataRef)-1,4))
			
		Case nPeriodo == 3 // Ultimos 6 Meses 
			dData := PrevMonth( dDataRef ,6 )
			dDataini := CTOD("01/"+Strzero(month(dData),2)+"/"+Strzero(YEAR(dData),4))
			dData := PrevMonth( dDataRef ,1 )
			dDataFim := LastDay(dData)
			
		Case nPeriodo == 4 // Ultimos 2 Meses
			dData := PrevMonth( dDataRef ,2 )
			dDataini := CTOD("01/"+Strzero(month(dData),2)+"/"+Strzero(YEAR(dData),4))
			dData := PrevMonth( dDataRef ,1 )
			dDataFim := LastDay(dData)
			
		Case nPeriodo == 5 // Mes Passado
			dData := PrevMonth( dDataRef ,1 )
			dDataini := CTOD("01/"+Strzero(month(dData),2)+"/"+Strzero(YEAR(dData),4))
			dDataFim := LastDay(dData)
			
		Case nPeriodo == 6 // Mes Atual
			dDataIni := CTOD("01/"+Strzero(month(dDataRef),2)+"/"+Strzero(YEAR(dDataRef),4))
			dDataFim := LastDay(dDataIni)
			
		Case nPeriodo == 7 // Neste Ano até o mês atual
			dDataIni := CTOD("01/01/"+Str(YEAR(dDataRef)))
			dDataFim := LastDay(dDataRef)
			
		Case nPeriodo == 8 // Neste Ano
			dDataIni := CTOD("01/01/"+Str(YEAR(dDataRef)))
			dDataFim := CTOD("31/12/"+Str(YEAR(dDataRef)))
			
		Case nPeriodo == 9 // Próximo Mes
			dData := NextMonth(dDataRef,1)
			dDataIni := CTOD("01/"+Strzero(month(dData),2)+"/"+Strzero(YEAR(dData),4))
			dDataFim := LastDay(dDataIni)
			                  
		Case nPeriodo == 10 // Próximos 2 Meses
			dData := NextMonth(dDataRef,1)
			dDataIni := CTOD("01/"+Strzero(month(dData),2)+"/"+Strzero(YEAR(dData),4))
			dData := NextMonth(dDataRef,2)
			dDataFim := LastDay(CTOD("01/"+Strzero(month(dData),2)+"/"+Strzero(YEAR(dData),4),"ddmmyy"))
			
		Case nPeriodo == 11 // Próximo Ano
			dDataIni := CTOD("01/01/"+Strzero(YEAR(dDataRef)+1,4))
			dDataFim := CTOD("31/12/"+Strzero(YEAR(dDataRef)+1,4))
			
	EndCase

	If nPeriodo == 12 // Customizado
		oGetIni:Show()
		oGetFim:Show()
		oSayIni:Show()
		oSayFim:Show()
	Else
		If !lInic
			oGetIni:Hide()
			oGetFim:Hide()
			oSayIni:Hide()
			oSayFim:Hide()
		EndIf
	EndIf

	If lInic
			
		bRefAll := {||(nPeriodo := oCBX400Agf:nAT , (oPanelW:FreeChildren(),M400Orc(,@oPanelW,@oDlgP,@oPanelS,@dDataRef,,@nPeriodo,,@oPanelResumo,@dDataIni,@dDataFim,@oGetIni,@oGetFim,@oSayIni,@oSayFim)) )}

	
		@ 6 ,40 SAY "Período" of oPanelS SIZE 120,9 PIXEL  COLOR RGB(80,80,80) FONT oBold
		oPanelS:nBottom := 124

		@ 15,40 COMBOBOX oCBX400Agf VAR cCBX400Agf ITEMS aCBX400Agf SIZE 90,120 OF oPanelS PIXEL VALID (nPeriodo := oCBX400Agf:nAT , (oPanelW:FreeChildren(),M400Orc(,@oPanelW,@oDlgP,@oPanelS,@dDataRef,,@nPeriodo,,@oPanelResumo,@dDataIni,@dDataFim,@oGetIni,@oGetFim,@oSayINi,@oSayFim)) )
		oCBX400Agf:nAT := nPeriodo

		@ 21,21  BUTTON oX PROMPT  "" SIZE 0,0   ACTION {|| Nil}  OF oDlgP PIXEL 
		
		@ 6,150 SAY oSayIni VAR "De" of oPanelS SIZE 120,9 PIXEL  COLOR RGB(80,80,80) FONT oBold
		oSayIni:Hide()


		@ 15,150 MSGET oGetIni VAR dDataIni SIZE 52,9 OF oPanelS PIXEL VALID (nPeriodo := oCBX400Agf:nAT , (oPanelW:FreeChildren(),M400Orc(,@oPanelW,@oDlgP,@oPanelS,@dDataRef,,@nPeriodo,,@oPanelResumo,dDataIni,dDataFim,@oGetIni,@oGetFim,@oSayIni,@oSayFim)) ) HASBUTTON
		oGetIni:Hide()

		@ 6,205 SAY oSayFim VAR "Até" of oPanelS SIZE 120,9 PIXEL  COLOR RGB(80,80,80) FONT oBold
		oSayFim:Hide()

		@ 21,21  BUTTON oX PROMPT  "" SIZE 0,0   ACTION {|| Nil}  OF oDlgP PIXEL 

		@ 15,205 MSGET oGetFim VAR dDataFim SIZE 52,9 OF oPanelS PIXEL VALID (nPeriodo := oCBX400Agf:nAT , (oPanelW:FreeChildren(),M400Orc(,@oPanelW,@oDlgP,@oPanelS,@dDataRef,,@nPeriodo,,@oPanelResumo,dDataIni,dDataFim,@oGetIni,@oGetFim,@oSayIni,@oSayFim)) ) HASBUTTON
		oGetFim:Hide()

		@ 21,21  BUTTON oX PROMPT  "" SIZE 0,0   ACTION {|| Nil}  OF oDlgP PIXEL 

	EndIf
    
	oDlgP:CoorsUpdate()	
	oPanelW:CoorsUpdate()	

	aAdd( aColunas ,{"CATEG"  ,"C" ,55 ,0})
	aAdd( aColunas ,{"CODCAT" ,"C" ,15 ,0})
	aadd( aColunas ,{"ORCADO" ,"N" ,14 ,2})
	aadd( aColunas ,{"PERIODO","N" ,14 ,2})
	aadd( aColunas ,{"DIFER"  ,"N" ,14 ,2})
	
	cFileCateg := CriaTrab(,.F.)
	
	dbCreate(cFileCateg,aColunas)
	dbUseArea(.T.,,cFileCateg,cFileCateg,.F.,.F.)
	
	// aResumo[1] <- receita
	// aResumo[2] <- despesas
	aResumo := {{0,0},{0,0}}
                 
	// calcula o tamanho da mascara
	For nCount := 1 to len(cMascNat)
		nTamMasc += val(Substr(cMascNat,nCount,1))
	Next nCount 

	SEC->(dbSetOrder(1))
	SEC->(dbGoTop())
	SEC->(dbSeek(cFilSEC))
	While !SEC->(eof()) .And. SEC->EC_FILIAL == cFilSEC
		If (SEC->EC_INICIO < dDataFIM .AND. SEC->EC_FINAL > dDataINI) ;
			.OR. (SEC->EC_INICIO == dDataINI .AND. SEC->EC_FINAL == dDataFIM )
			
			aAdd(aSEC,SEC->EC_CODIGO+SEC->EC_ITEM)
				
		EndIf
		SEC->(dbSkip())
	EndDo

	// orcamento x exercicio
	dbSelectArea("SED")
	SED->(dbSetOrder(1))
	SED->(dbSeek(cFilSED))
	While SED->(!Eof())	 .And. SED->ED_FILIAL == cFilSED
		nVlrOrc := 0
		nVlrReal := 0
		lExiste := .F.

		SEF->(dbSetOrder(1))

		For nx := 1 to Len(aSEC)
			If SEF->( dbSeek(cFilSEF+aSec[nx]+"1"+SED->ED_CODCAT) )
			
				lExiste := .T.
				If SED->ED_TPCART $ "1/7"
					nVlrOrc += SEF->EF_VALOR
				Else
					nVlrOrc -= SEF->EF_VALOR
				EndIf
				
			EndIf
		Next

		// calcula o valor realizado no periodo
		SE5->(dbSetOrder(6))
		If SE5->(dbSeek( cFilSE5 + SED->ED_CODCAT ))
			While ! SE5->(eof()) .AND. SE5->E5_FILIAL == cFilSE5 .AND. (SE5->E5_CODCAT == SED->ED_CODCAT)
				IF SE5->E5_DATA >= dDataIni .AND. ;
					SE5->E5_DATA <= dDataFim .And. ;
					SE5->E5_MOVBCO != "2"
					//
					lExiste := .T.
					If SE5->E5_RECPAG = "R"
						nVlrReal += xMoeda(SE5->E5_VALPAG, 1, 1, SE5->E5_DATA )
					Else
						nVlrReal -= xMoeda(SE5->E5_VALPAG, 1, 1, SE5->E5_DATA )
					EndIf

				EndIf
				SE5->(dbSkip())
			End
		EndIf		
			
		// receita
		If lExiste
			If SED->ED_TPCART $ "1/7"
				If SED->ED_CLASSE == "2"
					aResumo[1][1] += nVlrOrc
				EndIf
				aResumo[1][2] += nVlrReal
			Else
				If SED->ED_CLASSE == "2"
					aResumo[2][1] += nVlrOrc
				EndIf
				aResumo[2][2] += nVlrReal
			Endif
			lTotCat := .T.
			nCatTotOrc  += nVlrOrc 
			nCatTotReal += nVlrReal
		EndIf
		nTam := 0
		
		For nCount := 1 to len(cMascNat)
			nTam += val(Substr(cMascNat,nCount,1))
			nPos := ascan( aNiveis,{|aNivel|allTrim(aNivel[1])==allTrim(Substr(SED->ED_CODCAT,1,nTam))})
			If nPos > 0 
				aNiveis[nPos][3] += nCatTotOrc 
				aNiveis[nPos][4] += nCatTotReal
			EndIf
				
		Next nCount
		
		aAdd( aNiveis,{ SED->ED_CODCAT,SED->ED_DESCRI,nCatTotOrc ,nCatTotReal })
		
		//Soma os valores nas categorias sintéticas
		If nCatTotReal != 0
			//grava a posição da SED
			nSEDRecNo := SED->(RecNo())
						
			If SED->ED_CLASSE == "2" .And. !Empty(SED->ED_CATSUP)
				cCatSup := SED->ED_CATSUP
				While !Empty(cCatSup)
					nPos := aScan(aNiveis,{|x| x[1] == SED->ED_CATSUP})
					If nPos > 0
						aNiveis[nPos][4] += nCatTotReal
						If SED->(DbSeek(xFilial("SED")+cCatSup))
							If !Empty(SED->ED_CATSUP)
								cCatSup := SED->ED_CATSUP
								Loop
							Else
								cCatSup := ""
							EndIf
						Else
							//se nao existe na SED limpa a variavel
							cCatSup := ""
						EndIf
					Else
						//Posiciona na categoria superior e a inclui no array
						If SED->(DbSeek(xFilial("SED")+cCatSup))
							aAdd(aNiveis,{SED->ED_CODCAT,SED->ED_DESCRI,0 ,nCatTotReal})
							If !Empty(SED->ED_CATSUP)
								cCatSup := SED->ED_CATSUP
								Loop
							Else
								cCatSup := ""
							EndIf
						Else
							//se nao existe na SED limpa a variavel
							cCatSup := ""
						EndIf
					EndIf
				End
			EndIf
			
			//Recupera a posição da SED
			SED->(DbGoTo(nSEDRecNo))
		EndIf

		nCatTotOrc := 0
		nCatTotReal := 0
		lTotCat := .F.
		cCodOld := SED->ED_CODCAT
		SED->(dbSkip())
	End
	
	For nI := 1 To Len(aNiveis)	
 
		nTam := nTamMasc
		If !Empty(Val(cMascNat))
			For nCount := 1 to len(cMascNat) //step -1
				nPos := ascan(aNiveis, {|aNivel|alltrim(aNivel[1]) == Subs(cCodOld,1,nTam)})
				If nPos > 0 
					If SubStr(SED->ED_CODCAT,1,nTam) <> SubStr(cCodOld,1,nTam)
						If aNiveis[nPos,3] <> 0 .OR. aNiveis[nPos,4] <> 0  
							RecLock(cFileCateg,.T.)
								(cFileCateg)->CATEG   := mascara(aNiveis[nPos,1]) + " - " +  aNiveis[nPos,2]
								(cFileCateg)->CODCAT  := aNiveis[nPos,1]
								(cFileCateg)->ORCADO  := aNiveis[nPos,3]
								(cFileCateg)->PERIODO := aNiveis[nPos,4]
								(cFileCateg)->DIFER   := aNiveis[nPos,4]-aNiveis[nPos,3]
							MsUnlock()
						
						EndIf
					Else                               
						If len(alltrim(cCodOld)) == nTam 
							If aNiveis[nPos,3] <> 0 .OR. aNiveis[nPos,4] <> 0
								RecLock(cFileCateg,.T.)
									(cFileCateg)->CATEG   := mascara(aNiveis[nPos,1]) + " - " +  aNiveis[nPos,2]
									(cFileCateg)->CODCAT  := aNiveis[nPos,1]
									(cFileCateg)->ORCADO  := aNiveis[nPos,3]
									(cFileCateg)->PERIODO := aNiveis[nPos,4]
									(cFileCateg)->DIFER   := aNiveis[nPos,4]-aNiveis[nPos,3]
								MsUnlock()
							
							EndIf
						
						EndIf
					EndIf
				EndIf
				nTam := nTam - val(substr( cMascNat,nCount,1))
			Next nCount
		Else
			
			If aNiveis[nI,3] <> 0 .OR. aNiveis[nI,4] <> 0  
				RecLock(cFileCateg,.T.)
					(cFileCateg)->CATEG   := aNiveis[nI,1] + " - " +  aNiveis[nI,2]
					(cFileCateg)->CODCAT  := aNiveis[nI,1]
					(cFileCateg)->ORCADO  := aNiveis[nI,3]
					(cFileCateg)->PERIODO := aNiveis[nI,4]
					(cFileCateg)->DIFER   := aNiveis[nI,4]-aNiveis[nI,3]
				MsUnlock()
			EndIf

		EndIf
		
		nCatTotOrc := 0
		nCatTotReal := 0
		lTotCat := .F.
		cCodOld := SED->ED_CODCAT
	Next nI
	
	// 2a coluna orcado
	@ 12,88 SAY "Orçado" of oPanelW SIZE 120,9 PIXEL FONT oBold  COLOR RGB(80,80,80)
	// atual
	@ 12,138 SAY "Realizado" of oPanelW SIZE 120,9 PIXEL FONT oBold COLOR RGB(80,80,80)
	
	// diferenca
	@ 12,188 SAY "Diferença" of oPanelW SIZE 120,9 PIXEL FONT oBold COLOR RGB(80,80,80)

	@ 17,40 BITMAP oBmp RESNAME "MYSEP" Of oPanelW SIZE 200,8 NOBORDER When .F. PIXEL
	
	// receitas
	@ 22,42 SAY "Receitas" of oPanelW SIZE 120,9 PIXEL FONT oFntArial COLOR RGB(80,80,80)
	// orcado
	@ 22, 82 SAY TRANSFORM( aResumo[1][1] ,"@E 99,999,999,999.99") of oPanelW SIZE 120,9 PIXEL FONT oFntArial COLOR RGB(80,80,80)
	// atual
	@ 22,132 SAY TRANSFORM( aResumo[1][2] ,"@E 99,999,999,999.99") of oPanelW SIZE 120,9 PIXEL FONT oFntArial COLOR RGB(80,80,80)	
	// diferenca
	@ 22,182 SAY TRANSFORM( aResumo[1][2]-aResumo[1][1] ,"@E 99,999,999,999.99") of oPanelW SIZE 120,9 PIXEL FONT oFntArial COLOR RGB(80,80,80)

	// Despesas
	@ 32,42 SAY "Despesas" of oPanelW SIZE 120,9 PIXEL FONT oFntArial COLOR RGB(80,80,80)
	// orcado
	@ 32, 82 SAY TRANSFORM( aResumo[2][1] ,"@E 99,999,999,999.99") of oPanelW SIZE 120,9 PIXEL FONT oFntArial COLOR RGB(80,80,80)
	// atual
	@ 32,132 SAY TRANSFORM( aResumo[2][2]  ,"@E 99,999,999,999.99") of oPanelW SIZE 120,9 PIXEL FONT oFntArial COLOR RGB(80,80,80)
	// diferenca
	@ 32,182 SAY TRANSFORM( -(aResumo[2][2]-aResumo[2][1]) ,"@E 99,999,999,999.99") of oPanelW SIZE 120,9 PIXEL FONT oFntArial COLOR RGB(80,80,80)

	@ 37 ,40 BITMAP oBmp RESNAME "MYSEP" Of oPanelW SIZE 200,8 NOBORDER When .F. PIXEL

	// Total
	@ 42,52 SAY "TOTAL" of oPanelW SIZE 120,9 PIXEL FONT oBold COLOR RGB(80,80,80)
	// orcaDo
	@ 42, 81 SAY TRANSFORM( aResumo[2][1]+aResumo[1][1] ,"@E 99,999,999,999.99") of oPanelW SIZE 120,9 PIXEL FONT oBold COLOR RGB(80,80,80)
	// atual
	@ 42,131 SAY TRANSFORM( aResumo[2][2]+aResumo[1][2]  ,"@E 99,999,999,999.99") of oPanelW SIZE 120,9 PIXEL FONT oBold COLOR RGB(80,80,80)
	// diferenca
	@ 42,181 SAY TRANSFORM( -((aResumo[2][2]-aResumo[2][1])+(aResumo[1][2]-aResumo[1][1])) ,"@E 99,999,999,999.99") of oPanelW SIZE 120,9 PIXEL FONT oBold COLOR RGB(80,80,80)

	SE5->(dbSetOrder(6))
	@ 72,12 SAY "Detalhes por Categoria" of oPanelW SIZE 120,9 PIXEL FONT oBold COLOR RGB(80,80,80)
	@ 72,10 BITMAP oBar RESNAME "MYFAIXAE" Of oPanelW SIZE BrwSize(oPanelW),8 NOBORDER When .F. PIXEL ADJUST
	oList2 := MaMakeBrow(@oPanelW,cFileCateg,{80,10,BrwSize(oPanelW),120},,.F.,{{"CATEG","@!","Categoria",35},{"ORCADO","@E 99,999,999,999.99","Orçado",15},{"PERIODO","@E 99,999,999,999.99","Realizado",15},{"DIFER","@E 99,999,999,999.99","Diferença",15}},,,,,{||ViewLancto( (cFileCateg)->CODCAT ,dDataIni ,dDataFim  ) })
	(cFileCateg)->(dbGoTop())
	oList2:refresh()
	If FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
		//Projeto BSB	
		nPsBSB := 200
	EndIf
Return .T.



// carrega o codigo e a descricao da categoria 
Function M1400CAT(cCateg)
Local cRetorno := ""
Local aArea    := GetArea()

dbSelectArea("SED")
SED->(dbSetOrder(1))
If SED->(dbSeek(xFilial("SED")+cCateg))
	cRetorno := Mascara(cCateg)+ " - "+ SED->ED_DESCRI
Else
	cRetorno := Mascara(cCateg)
EndIf

RestArea(aArea)

Return cRetorno


//
// atualiza os totais do browse de titulos a pagar e receber
//
Function BrwTitTotal( dDataIni ,dDataFim ,oSayPagar ,oSayReceber )

Local aArea		:= GetArea()
Local aAreaSE2 := SE1->(GetArea())
Local aAreaSE1 := SE2->(GetArea())
Local nSldoPagar := 0
Local nSldoReceber := 0
Local cTopFun
Local cBotFun 

dbSelectArea("SE2")
dbSetOrder(7)     
cTopFun := "' "+DTOS(dDataIni)+"'"
cBotFun := "' "+DTOS(dDataFim)+"'"
dbSeek(xFilial("SE2")+&cTopFun,.T.)
While !Eof() .And. E2_FILIAL == xFilial("SE2") .And. E2_STATUS+DTOS(E2_VENCREA) <= &cBotFun
	nSldoPagar += SE2->E2_SALDO
	dbSkip()
End


dbSelectArea("SE1")
dbSetOrder(9)     
dbSeek(xFilial("SE1")+&cTopFun,.T.)
While !Eof() .And. E1_FILIAL == xFilial("SE1") .And. E1_STATUS+DTOS(E1_VENCREA) <= &cBotFun
	nSldoReceber += SE1->E1_SALDO
	dbSkip()
End

oSayPagar:cCaption   := TRANSFORM(nSldoPagar ,"@E 999,999,999,999.99")
oSayPagar:refresh()  
	
oSayReceber:cCaption := TRANSFORM(nSldoReceber ,"@E 999,999,999,999.99")
oSayReceber:refresh()
	
RestArea(aAreaSE2)
RestArea(aAreaSE1)
RestArea(aArea)	

Return( .T. )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ViewLanctoºAutor  ³Reynaldo Miyashita  º Data ³  28.09.2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Montagem da janela de titulos baixados.                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ ExpC1 - Categoria a ser pesquisada                         ³±±
±±³          ³ ExpD2 - data de inicio da baixa                            ³±±
±±³          ³ ExpD3 - data de fim da baixa                               ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ViewLancto( cCateg ,dDataIni ,dDataFim )

Local oBtnClose
Local oBrwTit
Local oDlgPZ
Local oPanel1
Local oPanel2
Local cTitulo := "Titulo baixados"
Local aArea := GetArea()
Local aItens := {}
Local nTam := len(alltrim(cCateg))
Local aCat := {}
Local nCount := 0
         
	DEFINE MSDIALOG oDlgPZ FROM 0,0  TO 250,675 TITLE cTitulo Of oWndP  PIXEL //STYLE nOR(WS_VISIBLE,WS_POPUP)
	
	// painel principal para o browse de titulos
	oPanel1 := TPanel():New(2,2,'',oDlgPZ, , .T., .T.,, ,30,30,.T.,.T. )
	oPanel1:Align := CONTROL_ALIGN_ALLCLIENT
	// painel inferior para os botões
	oPanel2 := TPanel():New(2,2,'',oDlgPZ, , .T., .T.,, ,20,20,.T.,.T. )
	oPanel2:Align := CONTROL_ALIGN_BOTTOM

	//
	// ira buscar todas as categorias cadastradas no exercio do orcamento
	//
		dbSelectArea("SE5")
		SE5->(dbSetOrder(6))
		If SE5->(dbSeek(xFilial("SE5")+PadR(cCateg,LEN(SE5->E5_CODCAT))))
			While ! SE5->(Eof()) .AND. SE5->E5_FILIAL == xFilial("SE5") .AND. SE5->E5_CODCAT==PadR(cCateg,LEN(SE5->E5_CODCAT))
				If ( SE5->E5_DATA >= dDataIni .AND. SE5->E5_DATA <= dDataFim)
					//
					aAdd( aItens ,{ M1400CAT(SE5->E5_CODCAT),SE5->E5_HISTORI ,SE5->E5_DATA ,TRANSFORM(SE5->E5_VALPAG,"@E 99,999,999,999.99")} )
			
				EndIf
				SE5->(dbSkip())
			End
		EndIf
	
	
	If len(aItens) == 0
		aAdd(aItens,{ "","","",""})
	EndIf
	oBrwTit := TWBrowse():New( 15,15,200,60,,{"Categoria","Historico","Data","Valor"} ,{40,65,40,60},oPanel1,,,,,,,,,,,,.F.,,.T.,,.F.,,, ) 
	oBrwTit:SetArray(aItens)
	oBrwTit:bLine := {|| aItens[oBrwTit:nAT] }
	oBrwTit:Align := CONTROL_ALIGN_ALLCLIENT
	
	@ 5 ,300 BUTTON oBtnClose PROMPT "Fechar" SIZE 35 ,9   ACTION {||oDlgPZ:End() } OF oPanel2 PIXEL
	
	ACTIVATE MSDIALOG oDlgPZ CENTERED ON INIT (oBrwTit:Refresh())
	
	restArea( aArea )
	
Return( .T. )

Function CriaPanelW(oMPanel,oPanelW)
Local oTBitMapW
@ 1, 1 SCROLLBOX oPanelW  VERTICAL HORIZONTAL SIZE 40,40 Of oMPanel
oPanelW:Align := CONTROL_ALIGN_ALLCLIENT
oTBitmapW := TBitmap():Create(oPanelW,0,0,300,250,"BG.JPG",,.T.,          ,             ,.F.        ,.T.         ,           ,            ,.F.         ,         ,.T.       ,          ,.F.)
oTBitmapW:Align := CONTROL_ALIGN_ALLCLIENT
oTBitmapW:lStretch	:=	.T.

Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CriaMsgBSB ³ Autor ³ Bianca Massarotto   ³ Data ³ 30/03/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria botoes dinamicos para as mensagens do site.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Projeto Banco Santander                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CriaMsgBSB( oPanelW, nPsBSB )
                 
Local cMsg        := ""
Local cLink       := ""
Local cArquivo    := ""
Local cTXT        := "Mensagens.txt"
Local cDirTXT     := GetMv("MV_DIRLOC")

Local aDados      := {}

cArquivo := cDirTXT + cTXT

FT_FUSE( cArquivo )
FT_FGOTOP()

While !FT_FEOF()
	
	cMsg := FT_FREADLN()
	FT_FSKIP()
	
	cLink:= FT_FREADLN()
	FT_FSKIP()
	
	aAdd( aDados, { cMsg,cLink } )
	
End

FT_FUSE()


Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MenuProc ³ Autor ³ Bruno Sobieski        ³ Data ³ 31.07.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta menu por processos                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MenuProc(oPanelW,aMenuPad,cMenuAccess,cProcesso,cBmpProc)
                 
Local nPosY       := 23
Local nPosX       := 15
Local nSizeY      := 85
Local nSizeX      := 138
Local nSizeY2     := 55
Local nSizeX2     := 125
Local nX          := 0
Local nY          := 0
Local nZ          := 0
Local nAndaX      := 90
Local nPosSeta    := 93

Local aBtnPrinc   := {}
Local aBtnCons    := {}
Local aObjMenus   := {}

Local o1,o2
Local oGRP
Local oBold

DEFINE FONT oBold NAME "Arial" SIZE 0, 25 BOLD 

If cBMPProc <> Nil
	TBitmap():Create(oPanelW,2 ,3,190,16,cBmpProc,,.T.,,             ,.F.        ,.F.         ,           ,            ,.F.         ,         ,.T.       ,          ,.F.)
Else
	@ 6 ,10 SAY cProcesso of oPanelW SIZE 300,20 PIXEL  COLOR RGB(0,90,145) FONT oBold
Endif

For nX:= 1 To Len(aMenuPad)
	For nY:=1 To Len(aMenuPad[nX])
		If Empty(cMenuAccess) .Or. TemAcesso(aMenuPad[nX,nY,1],cMenuAccess)
			aMenuInfo	:=	GetMenuInfo(aMenuPad[nX,nY,1])
			O1:=TBitmap():Create(oPanelW,nPosY        ,nPosX,nSizeX,nSizeY,"FUNDO_CX2.PNG",,.T.,,,.F.        ,.F.         ,           ,            ,.F.         ,         ,.T.       ,          ,.F.)
			O1:lAutoSize:= .T.
			O2:=TBitmap():Create(o1,nSizeY2,0,nSizeX,nSizeY,"FUNDO_CONS.PNG",,.T.,,,.F.        ,.F.         ,           ,            ,.F.         ,         ,.T.       ,          ,.F.)
			O2:lAutoSize:= .T.
			aadd(aBtnPrinc,TBtnBmp2():New( 4.5,5,nSizeX2,nSizeY2,aMenuPad[nX,nY,2],,,,{|| MsgStop("aMenuPad[nX,nY,1]")},o1,aMenuInfo[1],,.T. ))
			aBtnPrinc[Len(aBtnPrinc)]:bAction	:=	&("{|| SmGVCall(oMainWnd, '" + aMenuInfo[1] + "', '" + aMenuInfo[2] + "') }")
			If Empty(aMenuPad[nX,nY,2])	
				aBtnPrinc[Len(aBtnPrinc)]:cTitle	:=	aMenuInfo[1]
				aBtnPrinc[Len(aBtnPrinc)]:nClrPane	:=	CLR_GREEN
				aBtnPrinc[Len(aBtnPrinc)]:nClrText	:=	CLR_BLUE
			Endif	
			//Consultas
			aadd(aBtnCons,TButton():New( 30, 15, "Consultas",o1,{|| Nil },35,10,,,.F.,.T.,.F.,,.F.,,,.F. ))
			aBtnCons[Len(aBtnCons)]:nClrPane	:=	RGB(41,140,200)
			aBtnCons[Len(aBtnCons)]:nClrText	:= CLR_WHITE 
			aBtnCons[Len(aBtnCons)]:l3dlook	:=	.F.
			aBtnCons[Len(aBtnCons)]:lOutGet	:=	.F.

			aadd(aObjMenus,TMenu():New(0,0,0,0,.T.) )
			lTemMenu	:=	.F.				
			For nZ:=1 To Len(aMenuPad[nX,nY,3])
				If Empty(cMenuAccess) .Or. TemAcesso(aMenuPad[nX,nY,3,nZ],cMenuAccess)
					aMenuInfo	:=	GetMenuInfo(aMenuPad[nX,nY,3,nZ])
					oItem	:=	TMenuItem():New(oPanelW,aMenuInfo[1],,,,{|| MsgStop('aMenuPad[nX,nY,3,nZ]')} ,,,,,,,,,.T.)          
					oItem:bAction	:=		&("{|| SmGVCall(oMainWnd, '" + aMenuInfo[1] + "', '" + aMenuInfo[2] + "') }")
					aObjMenus[Len(aObjMenus)]:Add(oItem)    
					lTemMenu	:=	.T.
  				Endif
         Next               
	      If lTemMenu
				aBtnCons[Len(aBtnCons)]:SetPopupMenu(aObjMenus[Len(aObjMenus)])	  				
			Else
				aBtnCons[Len(aBtnCons)]:Hide()	
			Endif						
			nPosY	+=  57
		Endif	
   Next nY
	If nPosY <> 23
		nPosY:= 23
		nPosX+= 90
	Endif	
	If nX < Len(aMenuPad)
		TBitmap():Create(oPanelW,20,nPosSeta,10,220,"SETA.PNG",,.T.,Nil ,,.F.        ,.T.,,            ,.F.         ,         ,.T.       ,          ,.F.)
	Endif	
	nPosSeta	+=	nAndaX
Next nX		
opaNELW:ALIGN	:=	CONTROL_ALIGN_ALLCLIENT

Return

Function SmGVCall(oMainWnd, cTitle, cRotina)
Local oMainApp := GetMainApp()
Local cFBkp := oMainApp:cFunName
Local cFNew := cRotina
Local nPos := at("(", cRotina)

If nPos > 0
	cFNew := Left(cFNew, nPos-1)
EndIf
oMainApp:cFunName := Upper(cFNew)

FWSmTrack({"Indicadores de Gestão", cTitle})

oMainWnd:cTitle:= oMainWnd:cCaption:= cTitle
SetKey(VK_F1, {|| HelProg(,cTitle)})

&(cRotina+"()")

oMainWnd:cTitle := oMainWnd:cCaption := 'Indicadores de Gestão'
SetKey(VK_F1, {|| HelProg()})
oMainApp:cFunName := cFBkp

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} TemAcesso
Verifica se o usuário tem acesso a alguma rotina

@obs essa verificação é necessário por existirem IDs contidos um no
outro, por exemplo,"010020010060" e "020010060", podendo trazer
resultados incorretos na operação $

@param cIDRotina Tipo: CHARACTER ID da rotina a ser verificado
@param cMenuAccess Tipo: CHARACTER menu com os acessos
@author Felipe Leno
@since 28/09/2012

/*/
//-------------------------------------------------------------------
Static Function TemAcesso(cIdRotina,cMenuAccess)
Local aAcessos 	:= StrTokArr( cMenuAccess, ';' )
Local nI			:= 1
Local lAcesso		:= .F.

//Verifica se a rotina está dentre os acessos do usuário.
While nI <= Len(aAcessos) .And. !lAcesso
	If(cIdRotina == AllTrim(aAcessos[nI]))
		lAcesso := .T.
	EndIf
	nI++
EndDo

Return lAcesso

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MenuCadRel Autor ³ Bruno Sobieski        ³ Data ³ 31.07.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta menu dos cadastros                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuCadRel(oPanelS,aMenuCad,cMenuAccess,aMenuRel,oPanelW)
Local nPosY       := 18
Local nPosX       := 5
Local nSizeY      := 12
Local nSizeX      := 60
Local nLines      := 1
Local nX          := 0

Local oGRP,o
Local oBtn

Local aBtnCons    :=	{}
Local aMenuInfo   :=	{} 

Local cToolTip    :=	"Acesse aqui os principais cadastros envolvidos no processo. Mais opções no menu padrão no canto superior da tela."

Local lEixoX      :=	.F.

DEFINE FONT oBtn  NAME "Arial" SIZE 0, 12 BOLD 

oPanels:Nclrpane := Rgb(223,239,243)
//cabem tres linhas de itens
oPanelS:nBottom := 124

TBitmap():Create(oPANELS,2 ,3,190,14,"cad_proc.PNG",,.T.,,             ,.F.        ,.F.         ,           ,            ,.F.         ,         ,.T.       ,          ,.F.)

If aMenuRel <> Nil
	//Criar menues de relatorios
Endif
For nX:= 1 To Len(aMenuCad)
	If Empty(cMenuAccess) .Or. TemAcesso(aMenuCad[nX],cMenuAccess )
		aadd(aMenuInfo,GetMenuInfo(aMenuCad[nX]))
	Endif
Next nX		

lTemMenuCad	:=	.F.				
For nX:= 1 To Len(aMenuInfo)                           

	If lEixoX .And. (nPosX + nSizeX+10) > oPanelS:nWidth-500
		nPosY+=nSizeY+3
		nPosX:=5
		nLines++
	Endif	
	aadd(aBtnCons,TButton():New( nPosY, nPosX, aMenuInfo[nX,1],oPanelS,{||},nSizeX,nSizeY,,oBtn,.F.,.T.,.F.,,.F.,,,.F. ))
	aBtnCons[Len(aBtnCons)]:bAction	:=		&("{|| SmGVCall(oMainWnd, '"+aMenuInfo[nX,1]+"', '"+aMenuInfo[nX,2]+"')}")
	
	aBtnCons[Len(aBtnCons)]:nClrPane	:=	RGB(41,140,200) 
	aBtnCons[Len(aBtnCons)]:nClrTExt	:=	CLR_WHITE  
	lTemMenuCad	:=	.T.
 	If lEixoX
		nPosX += nSizeX+7
	Else
		nPosY+=nSizeY+3
		If Mod(nX,3)==0
			nPosY	:=	18
			nPosX += nSizeX+7
		Endif
	Endif
Next nX		


oPanelS:ALIGN	:=	CONTROL_ALIGN_TOP
oPanelW:CoorsUpdate()	
oPanelW:ALIGN	:=	CONTROL_ALIGN_ALLCLIENT

oPanelS:Refresh()
oPanelW:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GetMenuInfo³ Autor ³ Bruno Sobieski      ³ Data ³ 31.07.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pega informação do array de menus do FIRST                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GetMenuInfo(cChave,aMenu)
Local nX                                   
Local aDados	:=	Nil
DEFAULT aMenu	:=	GetMainMenu()
If ValType(aMenu) == "A" .And. Len(aMenu)==7 .And. ValType(aMenu[2])=="A" .And.ValType(aMenu[1])=="C"
	aDados	:=	GetMenuInfo(cChave,aMenu[2])
Else
	For nX:=1 To Len(aMenu)    
		If ValType(aMenu[nX]) == "A"   	
	  		aDados	:=	GetMenuInfo(cChave,aMenu[nX])
		ElseIf aMenu[7]==cChave
			aDados	:=	{aMenu[1],aMenu[2]}    
		Endif	           
		If aDados <> Nil
			Exit
		Endif	
	Next
Endif
Return aDados

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MyAction   ³ Autor ³ Bruno Sobieski      ³ Data ³ 31.07.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Controle de ação do TrackMenu                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MyAction(oTrackMenu, cId, oPanelW,oMPanel,oDlgP,oPanelS,cMenuAccess,oPanelResumo,oD)
//-------------------------------------------------
//Conout("Item Selecionado: "+cID)  
If cId	==	'IDAGF' .And. cIdAtu <> cId
	cIdAtu	:=	cId
	oPanelW:Free()
	CriaPanelW(@oMPanel,@oPanelW)
	oPanelS:FreeChildren()
	oPanels:nClrpane :=Rgb(223,239,243)
	If oPanelResumo<>Nil
		oPanelResumo:Free()
	Endif
	M400Agf(,@oPanelW,@oDlgP,@oPanelS,,,,,@oPanelResumo)
ElseIf cId	==	'IDFLX' .And. cIdAtu <> cId
	cIdAtu	:=	cId
	oPanelW:Free()
	CriaPanelW(@oMPanel,@oPanelW)
	oPanelS:FreeChildren()
	oPanels:nClrpane :=Rgb(223,239,243)
	If oPanelResumo<>Nil
		oPanelResumo:Free()
	Endif
	M400Flx(,@oPanelW,@oDlgP,@oPanelS,,,,,@oPanelResumo)
ElseIf cId	==	'IDORC' .And. cIdAtu <> cId
	cIdAtu	:=	cId
	oPanelW:Free()
	CriaPanelW(@oMPanel,@oPanelW)
	oPanelS:FreeChildren()
	oPanels:nClrpane :=Rgb(223,239,243)
	If oPanelResumo<>Nil
		oPanelResumo:Free()
	Endif
	M400Orc(,@oPanelW,@oDlgP,@oPanelS,,,,,@oPanelResumo)
ElseIf cId == "IDCOM".And. cIdAtu <> cId
	cIdAtu	:=	cId
	oPanelW:Free()
	CriaPanelW(@oMPanel,@oPanelW)
	oPanelS:FreeChildren()
	oPanels:nClrpane :=Rgb(223,239,243)
	If oPanelResumo<>Nil	
		oPanelResumo:Free()
	Endif
	M400COM(@oPanelW,@oDlgP,@oPanelS,cMenuAccess,@oPanelResumo,.T.)
ElseIf cId == "IDPRD".And. cIdAtu <> cId
	cIdAtu	:=	cId
	oPanelW:Free()
	CriaPanelW(@oMPanel,@oPanelW)
	oPanelS:FreeChildren()
	oPanels:nClrpane :=Rgb(223,239,243)
	If oPanelResumo<>Nil	
		oPanelResumo:Free()
	Endif
	M400Man(@oPanelW,@oDlgP,@oPanelS,cMenuAccess,@oPanelResumo,.T.)
ElseIf cId == "IDFAT".And. cIdAtu <> cId
	cIdAtu	:=	cId
	oPanelW:Free()
	CriaPanelW(@oMPanel,@oPanelW)
	oPanelS:FreeChildren()
	oPanels:nClrpane :=Rgb(223,239,243)
	If oPanelResumo<>Nil	
		oPanelResumo:Free()
	Endif
	M400FAT(@oPanelW,@oDlgP,@oPanelS,cMenuAccess,@oPanelResumo,.T.)
ElseIf cId == "IDFIN".And. cIdAtu <> cId
	cIdAtu	:=	cId
	oPanelW:Free()
	CriaPanelW(@oMPanel,@oPanelW)
	oPanelS:FreeChildren()
	oPanels:nClrpane :=Rgb(223,239,243)
	If oPanelResumo<>Nil	
		oPanelResumo:Free()
	Endif
	M400FIN(@oPanelW,@oDlgP,@oPanelS,cMenuAccess,@oPanelResumo,.T.)
ElseIf cId == "IDTES".And. cIdAtu <> cId
	cIdAtu	:=	cId
	oPanelW:Free()
	CriaPanelW(@oMPanel,@oPanelW)
	oPanelS:FreeChildren()
	oPanels:nClrpane :=Rgb(223,239,243)
	If oPanelResumo<>Nil	
		oPanelResumo:Free()
	Endif
	M400TES(@oPanelW,@oDlgP,@oPanelS,cMenuAccess,@oPanelResumo,.T.)
ElseIf cId == "IDHLP"  
	HelProg()
	
ElseIf cId == "IDELE"
	HelProg(.T.)
	
ElseIf cId == "IDATU" .And. !lBusy
	If cIdAtu == "IDAGF" .Or. cIdAtu == "IDFLX" .Or. cIdAtu == "IDORC"
		FwMSGRun(, {|| lBusy := .T., Eval(bRefAll)  }, "Processando...")
		lBusy := .F.                                                 
	Endif	
Endif
IF cId == "IDSAI"
	oD:End()
Else
	oTrackMenu:lReadOnly	:=	.F.
Endif	                  

Return

/*/{Protheus.doc} SmSaldoIni
Retorna o total de saldos iniciais dos bancos que constam no fluxo de caixa.

@author Paulo Barbosa
@since 18/05/2016
@version 1.0
/*/
Function SmSaldoIni(dData)
Local nRet       := 0
Local aArea      := GetArea()

dbSelectArea("SA6")
dbSetOrder(1)
dbSeek(xFilial("SA6"))
While ! SA6->(eof()) .And. SA6->A6_FILIAL == xFilial("SA6")
    // saldo do banco do dia
	If SA6->A6_FLUXO <> "2"
		nRet += SmSldBanco( SA6->A6_BANCO ,SA6->A6_AGENCIA ,SA6->A6_CONTA ,dData) 
	EndIf
	SA6->(dbSkip())
EndDo

RestArea(aArea)
Return nRet