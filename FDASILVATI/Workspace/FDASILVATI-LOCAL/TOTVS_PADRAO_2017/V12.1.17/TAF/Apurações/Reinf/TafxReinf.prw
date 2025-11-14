#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "FWMBROWSE.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TAFXREINF.CH"

#DEFINE  F_MARK 		01
#DEFINE  F_C1E_ID 		02
#DEFINE  F_C1E_FILTAF 	03
#DEFINE  F_C1E_CODFIL 	04
#DEFINE  F_C1E_NOME 	05
#DEFINE  F_C1E_CNPJ 	06
#DEFINE  F_C1E_STATUS 	07
#DEFINE  F_CANCHECK 	08
#DEFINE  F_C1E_MATRIZ 	09

#DEFINE  E_MARK 		01
#DEFINE  E_LEGENDA 		02
#DEFINE  E_NOME		 	03
#DEFINE  E_DESC		 	04

#DEFINE BTNLINK "QPushButton { font: bold 'Verdana' } QPushButton { font-size: 11px; } QPushButton { color: #024670 } QPushButton { text-decoration: underline } QPushButton { background: transparent;} QPushButton { border: none !important;}"

//-------------------------------------------------------------------
/*/{Protheus.doc} TafApReinf
Rotina principal de apuração da REINF
@author Roberto Souza
@since 21/02/2018
@version 1.0 

@aParam	

@return Nil
/*/
//-------------------------------------------------------------------
Function TafApReinf( oFather )
	Local lDock			as logical
	Local cCadastro 	as character
	Local PANEL_CFG 	as array
	Local aColFils		as array
	Local aColSizes 	as array
	Local aInd			as array
	Local aColEvts		as array
	Local lRet 			as logical  
	Local oDlgPar		as object
	Local oArea		   	as object
	Local aCoord		as array
	Local dDtIni		as Date
	Local dDtFim 		as Date
	Local cPeriodo      as character
	Local lPeriodo      as logical	
	Local oFont 		as object
	Local oFont2		as object
	Local oFont3		as object
	Local oButt1		as object
	Local oButt2		as object
	Local oButt3		as object
	Local oButt4		as object
	Local oButt5		as object
	Local oButtEnd		as object
	Local aSize     	as array
	Local aArea     	as array
	Local aInfo     	as array
	Local aObjects  	as array
	Local aPosObj 		as array
	Local aPos 	    	as array
	Local aCpoH     	as array
	Local cDescView 	as character
	Local aCombo    	as array
	Local aPerg     	as array
	Local cInd          as character
	Local aCond			as array
	Local cCond         as character 
	Local cInfo			as character
	Local aItems		as array
	Local aWindow		as array
	Local aColumn		as array
    Local nTotMarkE    	as numeric
    Local cTotMarkE    	as character
    Local nTotMarkF    	as numeric	
    Local cTotMarkF    	as character
	Local bPsq	   		as codeblock
	Local bOk			as codeblock
	Local bInit			as codeblock
	Local bVisLog		as codeblock
	Local bVisMVC		as codeblock
	Local bDelApur		as codeblock
	Local bMonitor		as codeblock
	Local bSetPeriodo	as codeblock
	Local bClose		as codeblock
	Local aLin 			as array
	Local nMaxAlt		as numeric
	Local lMatriz		as logical
	Local lFechamento	as logical
	Local oDtIni		as object
	Local oDtFim		as object
	Local oPeriodo		as object	
	Local oEventos		as object
	Local oDataPer		as object
	Local oInfo			as object
	Local oInfoObs		as object
	Local nModel		as numeric
	Local oMainBrw		as object
	Local oApp			as object
	Local oBReinf		as object
	Local nButt			as numeric
	Local nOpcAcum 		as numeric
	Local aButtons		as array
	Local aAmbR			as array
	Local cVerReinf 	as character
	Local cAmbReinf		as character
	Local cCNPJFil		as character
	Local lValid		as logical

	Private oPanel		as object
	Private aRotReinf	as array
	Private oTotMarkE	as object
	Private oTotMarkF	as object
	Private nSpacTot    as numeric 	
	Private lSelectFil 	as logical
	Private aEventos	as array
	Private aFiliais	as array
	Private oRed		as object
	Private oGreen		as object
	Private oYellow		as object
	Private oBlue		as object
	Private oBlack		as object
	Private oOrange		as object	
	Private oOk			as object
	Private oNO			as object
	Private oMemoEvt	as object
	Private nCountAll   as numeric
	Private cKeyEmp		as object
	Private lReinf		as logical
	Private lShowAllFil as logical
	Private lHighRes	as logical
	Private cStatPer    as character

	lValid		:= Left(GetNewPar( "MV_TAFRVLD", "N" ),1) == "S"
	aSize 		:= MsAdvSize()
	aFullSize	:= FWGetDialogSize( oMainWnd )
	lDock		:= oFather <> Nil
	PANEL_CFG 	:= { 000, 000, 0640, 1100 }
	aColFils	:= {" "," ",STR0008,STR0009,STR0010,STR0011,STR0012} //,STR0013+" eSocial"}//{" ","ID","Filial TAF","Cod Filial","Razão Social", "CNPJ/CPF","Status"}
	aColSizes 	:= {05,05,25,30,25,50,30,30}
	aInd		:= {STR0008,STR0009,STR0010,STR0011,STR0012}//,STR0013+" eSocial"} //{"ID","Filial TAF","Cod Filial","Razão Social", "CNPJ/CPF","Status"} 
	aColEvts	:= {" "," ",STR0014,STR0015} //{" "," ","Evento","Descrição"}
	lRet 		:= .F.  
	oDlgPar		:= Nil
	oArea		:= FWLayer():New()
	aCoord		:= { 000, 000, 0600, 1300 }
	dDtIni		:= FirstDay(Date())
	dDtFim 		:= LastDay(Date())
	cPeriodo    := TafPeReinf( "-" )	
	lPeriodo    := .T.	
	oFont 		:= TFont():New("Tahoma",08,12,,.T.,,,,.T.)
	oFont2		:= TFont():New("Verdana",08,12,,.T.,,,,.T.)
	oFont3		:= TFont():New("Courier New",09,12,,.T.,,,,.T.)
	oFont4 		:= TFont():New("Tahoma",10,14,,.T.,,,,.T.)	
	oButt1		:= Nil
	oButt2		:= Nil
	oButt3		:= Nil
	oButt4		:= Nil
	oButt5		:= Nil
	oButtEnd	:= Nil

	aArea     	:= GetArea()
	aInfo     	:= {}
	aObjects  	:= {}
	aPosObj 	:= {}
	aPos 	    := {012,005,200,600}
	aCpoH     	:= {}
	cDescView 	:= ""
	aCombo    	:= {}
	aPerg     	:= {}
	cInd        := Space(60) 
	aCond		:= {STR0016,STR0017}//{"Igual à","Contém"}
	cCond       := Space(60) 
	cInfo		:= Space(60)
	aItems		:= {}
	aWindow		:= {}
	aColumn		:= {}
	nTotMarkE   := 0	
	cTotMarkE   := STRZERO(nTotMarkE,4)
	nTotMarkF   := 1	
	cTotMarkF   := STRZERO(nTotMarkF,4)
	aLin 		:= {02,10}
	nMaxAlt		:= 098
	lMatriz		:= .F.
	oDtIni		:= Nil
	oDtFim		:= Nil
	oPeriodo	:= Nil	
	nModel		:= 1
	oMainBrw	:= Nil
	oApp		:= Nil
	oBReinf		:= Nil
	nButt		:= 0
	aButtons	:= {}
	cCNPJFil	:= ""

	oPanel		:= Nil
	aRotReinf	:= {}
	oTotMarkE	:= Nil
	oTotMarkF	:= Nil
	nSpacTot    := 70 	
	lSelectFil 	:= .T.
	aEventos	:= {}
	aFiliais	:= {}
	oRed		:= LoadBitmap(GetResources(),"BR_VERMELHO")
	oGreen		:= LoadBitmap(GetResources(),"BR_VERDE")
	oYellow		:= LoadBitmap(GetResources(),"BR_AMARELO")
	oBlue		:= LoadBitmap(GetResources(),"BR_AZUL")
	oBlack		:= LoadBitmap(GetResources(),"BR_PRETO")
	oOrange		:= LoadBitmap(GetResources(),"BR_LARANJA")	
	oOk			:= LoadBitmap(GetResources(),"LBOK")
	oNO			:= LoadBitmap(GetResources(),"LBNO")
	oMemoEvt	:= Nil
	nCountAll   := 0
	cKeyEmp		:= cEmpAnt+cFilAnt
	lReinf		:= .T.
	lShowAllFil := .T.
	lFechamento	:= .T.
	lHighRes	:= Len( aFullSize ) > 3 .And. aFullSize[04] > 1800 .And. aFullSize[03] > 800 
	nOpcAcum	:= 0
	// Habilitar

	bClose		:= {|| MsgYesNo( STR0068 ) } //"Deseja sair ?"
	bPsq	   	:= {|| ProcPsq( aInd, cInd, aCond, cCond, cInfo , oListEmp) }	
	bOk			:= {|| lRet := .T.,oDlgPar:End() }
	bSetPeriodo	:= {|| SetPeriodo( cPeriodo, oEventos, oListEvt , aEventos, aFiliais ) }
	bInit		:= {|| InitProc( cPeriodo, dDtIni, dDtFim, aEventos, aFiliais, oEventos, oListEvt), eVal( bSetPeriodo )  }	
	bVisLog		:= {|| TafViewLog( GetFIlter( "V0K->V0K_EVENTO",aEventos[oListEvt:nAt][03] ) ,aEventos[oListEvt:nAt][03], cPeriodo )}
	bVisMVC		:= {|| TafViewMVC( aEventos[oListEvt:nAt][03] , cPeriodo ) }
	bDelApur	:= {|| TafDelApur( aEventos[oListEvt:nAt][03] , cPeriodo ) }
	bMonitor	:= {|| TAFMONREI() , eVal( bSetPeriodo )}
	bVisExc		:= {|| TafViewMVC( "R-9000", cPeriodo)  }
	bVisAcum	:= {|| nOpcAcum := Aviso(STR0063,STR0063+":"+CRLF+STR0081+CRLF+STR0082,{"R-5001","R-5011"},2) ,; //  "R-5001-Totalizadores por Evento" ##"R-5011-Totalizadores por Período"
						IIf( nOpcAcum == 1, TafViewMVC( "R-5001", cPeriodo), IIf( nOpcAcum == 2, TafViewMVC( "R-5011", cPeriodo), Nil ) ) }
					

	cStatPer	:= "Aberto"
	aAmbR		:= {"1 - Produção","2 - Pré Produção - Dados reais","3 - Pré Produção - dados fictícios"}
	cVerReinf	:= StrTran( SuperGetMv('MV_TAFVLRE',.F.,"1_03_02") , "_","." )
	cAmbReinf	:= Left(GetNewPar( "MV_TAFAMBR", "2" ),1)
	nAmbR		:= aScan( aAmbr,{|x| Left(x,1) == cAmbReinf })
	cAmbReinf	:= aAmbR[nAmbR]
	cSp			:= Space( aFullSize[04] / 65 )
	cCadastro 	:= STR0001 + cSp + " - " + cSp + "Versão: "+cVerReinf + cSp + " - "+ cSp + "Ambiente: "+cAmbReinf + cSp + " - "+ cSp + "Pré-Validação: "+IIf( lValid, "Ativa", "Inativa")

	DBSelectArea("C1E")
	C1E->( DBSetOrder(3) )
	If C1E->( DbSeek( xFilial("C1E") + PadR( SM0->M0_CODFIL, TamSX3( "C1E_FILTAF" )[1] ) + "1" ) )
		If C1E->C1E_MATRIZ == .T.
			lMatriz := .T.
		EndIf
		cCNPJFil:= AllTrim(Posicione("SM0",1,cEmpAnt+C1E->C1E_FILTAF, "M0_CGC"))
	EndIf
	
	If FindFunction("TafParView")
		SetKey(VK_F12, {|| TafParView( ,,"5" ) , xAtuCabec( IIf( lHighres, oSayTitle, oDlgPar ) ) })
	EndIf	
	
	If lMatriz .And. Len( cCNPJFil ) > 11

		FWMsgRun(,{|| aRotReinf	:= TAFRotinas(,,,5) },, STR0003 ) // "Carregando Eventos..."		

		FWMsgRun(,{|| lReinf	:= TAFVdReinf(.T.) },, STR0003 ) // "Carregando Eventos..."		
		
		If lReinf 

		// 	Carrega a lista de filiais
			cFilterFil 	:= " .T."
			FWMsgRun(,{|| aFiliais 	:= LoadFil( cFilterFil ) },,STR0002 )	// "Carregando Filiais..." 	

		// 	Carrega a lista de eventos
			cFilterEvt 	:= " .T."
			FWMsgRun(,{|| aEventos 	:= TafReinfEV( cFilterEvt ) },, STR0003 ) // "Carregando Eventos..."		

		//	Atualiza os status dos Eventos
			FWMsgRun(,{|| GetStatEvt(cPeriodo,dDtIni,dDtFim,@aEventos, aFiliais ) },,STR0004 ) //"Carregando Status dos Eventos..." )		

			nFils   := Len( aFiliais )
			nEvts   := Len( aEventos )
			
			//resoluçao 1280 x 768

			aScreen   := GetScreenRes()
			aScreen[1]:= aScreen[1]-20
			aScreen[2]:= aScreen[2]-20

			//-------------------------------------------------- DIALOG ---------------------------------------------------------------
			If lDock
				oDlgPar := oFather
				aWindow := {016,080,057,025}
				lHighRes := .F.	
			Else

				If lHighRes
					oMainBrw := MSDialog():New(000,000,aFullSize[03],aFullSize[04],STR0001,,,,DS_MODALFRAME,CLR_BLACK,CLR_WHITE,,,.T.) 
					aWindow := {016,080,057,025}		
				Else
					If aFullSize[03] < 600 .Or. aFullSize[04] < 1340
						aCoord	:= { 000, 000, 0580, 1200 }
					EndIf
					oDlgPar := MSDialog():New(aCoord[1],aCoord[2],aCoord[3],aCoord[4],cCadastro,,,,DS_MODALFRAME,CLR_BLACK,CLR_WHITE,,,.T.) 
					aWindow := {016,080,057,025}
				EndIf	
			EndIf

			//#######################################################################################################################################
			//#######################################################################################################################################
			// 							Exibe uma interface maior e otimizada para altas resoluções de monitor
			//#######################################################################################################################################
			//#######################################################################################################################################
			If lHighRes
				// Simula a montagem do TafSmallApp
				@ 000, 000 MSPANEL oPanelTop OF oMainBrw SIZE 000,60 COLOR CLR_RED, CLR_RED
				oPanelTop:Align := CONTROL_ALIGN_TOP

					@ 000, 000 MSPANEL oPanelHeader OF oPanelTop SIZE 000,000 COLOR CLR_WHITE, CLR_WHITE
					oPanelHeader:Align := CONTROL_ALIGN_ALLCLIENT
					
					@ 000,000 BITMAP oImg RESOURCE "TafSmallApp_header_barra.png" SIZE 000,37 OF oPanelHeader PIXEL NO BORDER
					oImg:lStretch := .T.
					oImg:Align := CONTROL_ALIGN_ALLCLIENT	
					
					@ 000,000 BITMAP oImg RESOURCE "TafSmallApp_logo_totvs.png" SIZE 100,37 OF oPanelHeader PIXEL NO BORDER
					oImg:Align := CONTROL_ALIGN_LEFT
					
				@ 000, 000 MSPANEL oPanelMenu OF oPanelTop SIZE 000,022 COLOR CLR_BLACK, CLR_BLACK
				oPanelMenu:Align := CONTROL_ALIGN_BOTTOM

					@ 000, 000 MSPANEL oPanelButton OF oPanelMenu SIZE 000,000
					oPanelButton:Align := CONTROL_ALIGN_ALLCLIENT
					
					@ 000,000 BITMAP oImg RESOURCE "TafSmallApp_bg_menu.png" SIZE 000,22 OF oPanelButton PIXEL NO BORDER
					oImg:lStretch := .T.
					oImg:Align := CONTROL_ALIGN_ALLCLIENT
					
					@ 000,000 BITMAP oImg RESOURCE "TafSmallApp_space.png" SIZE 3,22 OF oPanelButton PIXEL NO BORDER
					oImg:Align := CONTROL_ALIGN_LEFT

					@ 000,000 BITMAP oImg RESOURCE "TafSmallApp_menu_esq.png" SIZE 6.5,22 OF oPanelButton PIXEL NO BORDER
					oImg:Align := CONTROL_ALIGN_LEFT    
					
				@ 000, 000 MSPANEL oPanelClose OF oPanelMenu SIZE 040,000
				oPanelClose:Align := CONTROL_ALIGN_RIGHT          
					
					oClose := TButton():New( 000, 000,"Sair",oPanelClose,{|| IIf(eval( bClose ),(oMainBrw:End()),) }, 035, 010,,,, .T.,,,, {|| .T.}, {|| .T.})
					oClose:Align := CONTROL_ALIGN_LEFT
					oClose:SETCSS( MyGetCSS( "STYLE_BTN_CLOSE" ) )       	
					
					@ 000,000 BITMAP oImg RESOURCE "TafSmallApp_menu_dir.png" SIZE 13,22 OF oPanelClose PIXEL NO BORDER
					oImg:Align := CONTROL_ALIGN_RIGHT 

				@ 000, 000 MSPANEL oPanelCenter OF oMainBrw SIZE 000,030 COLOR CLR_BLUE, CLR_WHITE
				oPanelCenter:Align := CONTROL_ALIGN_ALLCLIENT

					
					@ 000, 000 MSPANEL oPanelSpace OF oPanelCenter SIZE 12,000 //COLOR CLR_BLUE, CLR_BLUE
					oPanelSpace:Align := CONTROL_ALIGN_LEFT

					@ 000, 000 MSPANEL oPanelSpace OF oPanelCenter SIZE 12,000 //COLOR CLR_BLUE, CLR_BLUE
					oPanelSpace:Align := CONTROL_ALIGN_RIGHT


				@ 000, 000 MSPANEL oPanelTitle OF oPanelCenter SIZE 000,026 COLOR CLR_BLACK, CLR_BLACK
				oPanelTitle:Align := CONTROL_ALIGN_TOP
					
					@ 000,000 BITMAP oImg RESOURCE "TafSmallApp_title_esq.png" SIZE 10,26 OF oPanelTitle PIXEL NO BORDER
					oImg:Align := CONTROL_ALIGN_LEFT       
					
					@ 000,000 BITMAP oBgTitle2 RESOURCE "TafSmallApp_smallbg_title.png" SIZE 080,26 OF oPanelTitle PIXEL NO BORDER
					oBgTitle2:lStretch := .T.
					oBgTitle2:Align := CONTROL_ALIGN_LEFT	
					
					@ 000,000 BITMAP oBgTitle1 RESOURCE "TafSmallApp_smallbg_title.png" SIZE 000,26 OF oPanelTitle PIXEL NO BORDER
					oBgTitle1:lStretch := .T.
					oBgTitle1:Align := CONTROL_ALIGN_ALLCLIENT   			
					
					@ 000,000 BITMAP oImg RESOURCE "TafSmallApp_title_dir.png" SIZE 10,26 OF oPanelTitle PIXEL NO BORDER
					oImg:Align := CONTROL_ALIGN_RIGHT  	
					
					DEFINE FONT oFontx NAME "Arial" SIZE 0, 22 BOLD
					@ 008.5, 020 SAY oSayTitle PROMPT cCadastro  OF oPanelTitle PIXEL COLOR RGB(38, 65, 98) FONT oFontx
					
					@ 000, 000 MSPANEL oPanelSpace OF oPanelCenter SIZE 000,006
					oPanelSpace:Align := CONTROL_ALIGN_TOP

				@ 000, 000 MSPANEL oPanelBottom OF oMainBrw SIZE 000,028.5
				oPanelBottom:Align := CONTROL_ALIGN_BOTTOM
					
					@ 000,000 BITMAP oImg RESOURCE "TafSmallApp_bottom_bg.png" SIZE 000,28.5 OF oPanelBottom PIXEL NO BORDER
					oImg:lStretch := .T.
					oImg:Align := CONTROL_ALIGN_ALLCLIENT

					@ 000,000 BITMAP oImg RESOURCE "TafSmallApp_bottom_img.png" SIZE 147,28.5 OF oPanelBottom PIXEL NO BORDER
					oImg:Align := CONTROL_ALIGN_LEFT  


				@ 000, 000 MSPANEL oDlgPar OF oPanelCenter SIZE 000,300 
				oDlgPar:Align := CONTROL_ALIGN_ALLCLIENT
				
				lDock := .T.
			EndIf
			//#######################################################################################################################################

			oArea:Init(oDlgPar,.F., .F. )
			oArea:AddLine("L01",nMaxAlt,.T.)

			//nModel := Aviso("Modelo","Escolha o modelo da tela.",{"Modelo 1","Modelo 2"})

			If nModel == 1
				//-----------
				//³Colunas  ³
				//-----------
				If lSelectFil
					If lHighRes
						aColumn := {045,045,010}
					Else
						aColumn := {044,044,012}
					EndIf	
					oArea:AddCollumn("L01C01",aColumn[01],.F.,"L01") //Parametros
					oArea:AddCollumn("L01C02",aColumn[02],.F.,"L01") //Empresas
					oArea:AddCollumn("L01C03",aColumn[03],.F.,"L01") //Botoes
				Else
					aColumn := {090,000,010}
					oArea:AddCollumn("L01C01",aColumn[01],.F.,"L01") //Parametros
					oArea:AddCollumn("L01C03",aColumn[03],.F.,"L01") //Botoes
				EndIf
				//-----------
				//³Paineis  ³
				//-----------
				oArea:AddWindow("L01C01","PERIODO",STR0005,aWindow[01],.F.,.F.,/*bAction*/,"L01",/*bGotFocus*/) //"Período"
				oDataPer	:= oArea:GetWinPanel("L01C01","PERIODO","L01")
			
				oArea:AddWindow("L01C01","EVENTOS",STR0006,aWindow[03],.F.,.F.,/*bAction*/,"L01",/*bGotFocus*/)//"Eventos"
				oEventos	:= oArea:GetWinPanel("L01C01","EVENTOS","L01")

				oArea:AddWindow("L01C01","INFO",STR0007,aWindow[04],.F.,.F.,/*bAction*/,"L01",/*bGotFocus*/) //"Legenda Dos Eventos"
				oInfo	:= oArea:GetWinPanel("L01C01","INFO","L01")

				//-----------------------------------------------------------------------
				If lPeriodo 
					@ aLin[01],002 SAY STR0018 FONT oFont COLOR CLR_BLUE Pixel Of oDataPer //"Período Mes/Ano : "
					@ aLin[02],002 MSGET oPeriodo VAR cPeriodo PICTURE "@E 99-9999" SIZE 060,08 PIXEL OF oDataPer Valid( Eval(bSetPeriodo) )
					oPeriodo:cTooltip := STR0019//"Período de apuração."
					oPeriodo:cTooltip += CRLF+STR0020 //"Informar o Período de apuração no formato MM/AAAA."
					oPeriodo:cTooltip += CRLF+STR0021 //"Importante: Nem todos os eventos sofrem influencia direta do período."
				
					oButDT := tButton():New(aLin[02]-1,065,STR0022	,oDataPer,bSetPeriodo		,40,11,,/*oFont*/,,.T.,,,,/*bWhen*/) // Atualizar"

					@ aLin[02],125 TO aLin[02]+10,200 Pixel Of oDataPer
					@ aLin[02]+2,130 SAY oStatPer VAR cStatPer FONT oFont COLOR CLR_BLUE Pixel Of oDataPer //"Período Mes/Ano : "

				Else
					@ aLin[01],002 SAY STR0023 FONT oFont COLOR CLR_BLUE Pixel Of oDataPer //"Data Inicial:"
					@ aLin[02],002 MSGET oDtIni VAR dDtIni SIZE 060,08 PIXEL OF oDataPer 
					oDtIni:cTooltip := STR0025 //"Data inicial do período de apuração."
					oDtIni:cTooltip += CRLF+STR0027 //"Importante: Nem todos os eventos sofrem influencia das datas e ambas devem ser informadas dentro do mesmo mês."

					@ aLin[01],072 SAY STR0024 FONT oFont COLOR CLR_BLUE Pixel Of oDataPer //"Data Final:" 
					@ aLin[02],072 MSGET oDtFim VAR dDtFim SIZE 060,08 PIXEL OF oDataPer 
					oDtFim:cTooltip := STR0026 //"Data final do período de apuração. "
					oDtFim:cTooltip += CRLF+STR0027 //"Importante: Nem todos os eventos sofrem influencia das datas e ambas devem ser informadas dentro do mesmo mês."
				EndIf

				//----------------------------Lista dos Eventos--------------------------------------------
				oListEvt := TWBrowse():New(0,0,100,100,,aColEvts,,oEventos)
				oListEvt:Align := CONTROL_ALIGN_ALLCLIENT
				oListEvt:SetArray( aEventos )
				oListEvt:bLine := {|| {IIF(aEventos[oListEvt:nAt][01],oOk,oNo),;
										aEventos[oListEvt:nAt][02],;
										aEventos[oListEvt:nAt][03],;
										aEventos[oListEvt:nAt][04]}}
				oListEvt:SetFocus()
				oListEvt:BlDblClick 	:= {|| IIf( aEventos[oListEvt:nAt,2] <> oBlack .And. aEventos[oListEvt:nAt,2] <> oBlue ,aEventos[oListEvt:nAt,1] := !aEventos[oListEvt:nAt,1],nil),;
												oListEvt:DrawSelect(),;
												BrwRefresh( oListEvt, nEvts, @oTotMarkE )}
				oListEvt:nAt   := 1

				cDescTotE 			:= STR0028 +StrZero(nEvts,4)+Space(nSpacTot)+ STR0029+ cTotMarkE //"Total de Registros: "##"Total Selecionados: "
				@ 000, 000 Say oTotMarkE Prompt cDescTotE FONT oFont COLOR CLR_BLUE Size  60, 08 Of oEventos Pixel
				oTotMarkE:Align := CONTROL_ALIGN_BOTTOM

				DrawLegend( oInfo )
				BrwRefresh( oListEvt, nEvts, @oTotMarkE )

				If lSelectFil
					oArea:AddWindow("L01C02","PESQFIL",STR0030 ,aWindow[01],.F.,.F.,/*bAction*/,"L01",/*bGotFocus*/) //"Pesquisa de Filiais"
					oPesqFil	:= oArea:GetWinPanel("L01C02","PESQFIL","L01")
				
					oArea:AddWindow("L01C02","FILIAIS",STR0031 ,aWindow[03],.F.,.F.,/*bAction*/,"L01",/*bGotFocus*/) //"Filiais"
					oFiliais	:= oArea:GetWinPanel("L01C02","FILIAIS","L01")

					oArea:AddWindow("L01C02","DET",STR0083/*STR0032*/,aWindow[04],.F.,.F.,/*bAction*/,"L01",/*bGotFocus*/) // "Conteúdo Online"
					oDet	:= oArea:GetWinPanel("L01C02","DET","L01")

//					oBReinf := TButton():New(002,000,STR0079,oDet,{||OpenReinf()}, 70,10,,,.F.,.T.,.F.,,.F.,,,.F. )  //"Documentação REINF"
//					oBReinf:SetCSS(BTNLINK)

					//-------------------------------------Filiais-----------------------------------
					@ aLin[01],002 SAY STR0033 FONT oFont COLOR CLR_BLUE Pixel Of oPesqFil//"Pesquisa por:"
					@ aLin[02],002 COMBOBOX oInd VAR cInd ITEMS aInd SIZE 055,08 PIXEL OF oPesqFil 

					@ aLin[01],067 SAY STR0034 FONT oFont COLOR CLR_BLUE Pixel Of oPesqFil//"Condição:"
					@ aLin[02],067 COMBOBOX oCond VAR cCond ITEMS aCond SIZE 045,08 PIXEL OF oPesqFil 

					@ aLin[01],122 SAY STR0035 FONT oFont COLOR CLR_BLUE Pixel Of oPesqFil//"Informação:"
					@ aLin[02],122 MSGET oInfoObs VAR cInfo SIZE 090,08 PIXEL OF oPesqFil 

					oButPsq := tButton():New(aLin[02]-1,215,STR0036		,oPesqFil,bPsq	,35,11,,/*oFont*/,,.T.,,,,/*bWhen*/) //"&Pesquisar"

					//-----------------------------------Lista das filiais--------------------------
					oListEmp := TWBrowse():New(0,0,100,100,,aColFils,aColSizes,oFiliais)
					oListEmp:Align := CONTROL_ALIGN_ALLCLIENT
					oListEmp:SetArray( aFiliais )

					oListEmp:bLine := {|| {	IIF( aFiliais[oListEmp:nAt][F_MARK]	,oOk,oNo),;
											IIF( aFiliais[oListEmp:nAt][F_CANCHECK]	,oGreen,oRed) ,;
												aFiliais[oListEmp:nAt][F_C1E_ID]		,;
												aFiliais[oListEmp:nAt][F_C1E_FILTAF]	,;
												aFiliais[oListEmp:nAt][F_C1E_CODFIL]	,;
												aFiliais[oListEmp:nAt][F_C1E_NOME]		,;
												aFiliais[oListEmp:nAt][F_C1E_CNPJ]		}}
												//aFiliais[oListEmp:nAt][F_C1E_STATUS]}}

					oListEmp:SetFocus()

					oListEmp:BlDblClick := {|| if(!empty(aFiliais[oListEmp:nAt,2]) .And. aFiliais[oListEmp:nAt][F_CANCHECK] .And. !aFiliais[oListEmp:nAt][F_C1E_MATRIZ],aFiliais[oListEmp:nAt,1] := !aFiliais[oListEmp:nAt,1],nil),oListEmp:DrawSelect(),BrwRefresh( oListEmp ,nFils, @oTotMarkF), Eval(bSetPeriodo)}

					cDescTotF 			:= STR0028 +StrZero(nFils,4)+Space(nSpacTot)+STR0029 + cTotMarkF  //"Total de Registros: "##"Total Selecionados: "
					@ 000, 000 Say oTotMarkF Prompt cDescTotF FONT oFont COLOR CLR_BLUE Size  60, 08 Of oFiliais Pixel
					oTotMarkF:Align := CONTROL_ALIGN_BOTTOM

					DrawObs( oDet )

					BrwRefresh( oListEmp ,nFils, @oTotMarkF)
				EndIf

			EndIf
			//--------------------------------------Funções--------------------------------------------------
			oArea:AddWindow("L01C03","L01C02P01",STR0037 ,nMaxAlt,.F.,.F.,/*bAction*/,"L01",/*bGotFocus*/) //"Funções"
			oAreaBut := oArea:GetWinPanel("L01C03","L01C02P01","L01")
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Painel 03-Botoes            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AADD(aButtons,{ STR0038				, bInit 				,STR0045 +CRLF +STR0046 } )	//"&Processar"	###"Processa as apurações dos eventos marcados no Grid, "+CRLF+"gerando os movimentos para transmissão ao governo."
			AADD(aButtons,{ STR0063 + STR0039	, bVisLog 				,STR0047 +CRLF +STR0048 } )	//"Logs"		###"Visualiza os logs das apurações do evento posicionado no Grid "+CRLF+"e seus respectivos detalhes."
			AADD(aButtons,{ STR0063 + STR0040	, bVisMVC 				,STR0049 +CRLF +STR0048 } )	//"Apurações"	###"Visualiza o Browse das apurações do evento posicionado no Grid "+CRLF+"e seus respectivos detalhes."

			If FindFunction("TAFA501")
				AADD(aButtons,{ STR0084			, bVisAcum ,STR0086				} )	//"Visualizar Totalizadores" ## "Visualiza os totalizadores dos eventos autorizados no período."
			EndIf

			If FindFunction("TAFA490")
				AADD(aButtons,{ STR0085 		, bVisExc ,STR0087 				} )	//"Visualiza as exclusões geradas/transmitidas no período."
			EndIf

			If FindFunction("TAFMONREI")
				AADD(aButtons,{ STR0041			, bMonitor ,STR0041 				} )	//"Monitor"
			EndIf

			//-----------------------------------------------------------------------------------------------
			nAltBut 	:= 016
			nLinBut 	:= 000
			For nButt := 1 To Len( aButtons )
				&("oButt"+StrZero(nButt) ) := tButton():New(nLinBut, 000, aButtons[nButt][01]	,oAreaBut,aButtons[nButt][02]	,oAreaBut:nClientWidth/2,15,,/*oFont*/,,.T.,,,,/*bWhen*/)			
				&("oButt"+StrZero(nButt) ):cTooltip := aButtons[nButt][03]
				nLinBut		+= nAltBut
			Next

			If !lDock .And. !lHighRes
				//nLinBut		+= nAltBut
				oButtEnd 	:= tButton():New(nLinBut,000,STR0042				,oAreaBut,bOk 		,oAreaBut:nClientWidth/2,15,,/*oFont*/,,.T.,,,,/*bWhen*/)//"Sair"
				oButtEnd:cTooltip := STR0050 //"Sai da rotina de processamento de apurações da Reinf."
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

			If !lDock .And. !lHighRes
				oDlgPar:Activate(,,,.T.,/*valid*/,,/*On Init*/)
			Else
				oMainBrw:Activate(,,,.T.,/*valid*/,,/*On Init*/)
			EndIf
		EndIf			
	Else
		If !lMatriz
			Aviso(STR0043,STR0044, { STR0042 }, 2 ) //"Rotina indisponível" , "Só é possivel acessar a rotina de Apuração/Reinf logado na filial matriz."
		ElseIf Len( cCNPJFil ) < 11
			Aviso(STR0043,STR0088, { STR0042 }, 2 ) //"O Código de Inscrição (CNPJ) da matriz está em branco no cadastro de empresas."
		EndIf
	
	EndIf
	RestArea(aArea)

	SetKey(VK_F12, {||})

Return( lRet )     


//---------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Funcao generica MVC com as opcoes de menu
@author Roberto Souza
@since 21/02/2018
@version 1.0 
/*/
//---------------------------------------------------------------------
Static Function MenuDef()

	Local aRotina as array

	aRotina := {}

Return( aRotina )

//-------------------------------------------------------------------
/*/{Protheus.doc} GetFIlter
Monta um filtro para a visualização de LOG
@author Roberto Souza
@since 21/02/2018
@version 1.0 

@aParam	

@return cFilter
/*/
//-------------------------------------------------------------------
Static Function GetFIlter( cCampo , xInfo )
	Local cFilter as character

	cFilter := " AllTrim("+cCampo+") == AllTrim('"+xInfo+"')"
	cFilter += " .And. V0K_FILIAL == '"+xFilial("V0K")+"'"

Return( cFilter)


//-------------------------------------------------------------------
/*/{Protheus.doc} SetPeriodo
Ajusta os status dos eventos baseado no periodo informado
@author Roberto Souza
@since 21/02/2018
@version 1.0 

@aParam	

@return lRet
/*/
//-------------------------------------------------------------------
Static Function SetPeriodo( cPeriodo, oEventos, oListEvt , aEventos, aFiliais )
	Local lRet as logical

	lret 	:= .T.

	cPeriodo := StrTran(cPeriodo,"-","")

	FWMsgRun(,{|| GetStatEvt(cPeriodo,,,@aEventos, aFiliais) },,STR0051 )	//"Carregando Status dos Eventos..."	
	// Reconstrói o grid 
	oListEvt:Align := CONTROL_ALIGN_ALLCLIENT
	oListEvt:SetArray( aEventos )
	oListEvt:bLine := {|| {IIF(aEventos[oListEvt:nAt][01],oOk,oNo),;
							aEventos[oListEvt:nAt][02],;
							aEventos[oListEvt:nAt][03],;
							aEventos[oListEvt:nAt][04]}}
	oListEvt:SetFocus()
	oListEvt:Refresh()
	oEventos:Refresh()

	aList := aClone( aEventos )

	nPos2098 := aScan( aList,{|x| x[E_NOME] == "R-2098"})
	nPos2099 := aScan( aList,{|x| x[E_NOME] == "R-2099"})
	If nPos2098 > 0 .And. nPos2099 > 0
		If aList[nPos2099][E_LEGENDA] == oBlue
			If aList[nPos2098][E_LEGENDA] == oBlue
				oStatPer:cTitle 	:= "Reaberto"
				cStatPer 			:= oStatPer:cTitle
				oStatPer:nClrText 	:= CLR_GREEN
			Else
				oStatPer:cTitle 	:= "Fechado"
				cStatPer 			:= oStatPer:cTitle
				oStatPer:nClrText 	:= CLR_RED
			EndIf
		Else 
			oStatPer:cTitle 	:= "Aberto"
			cStatPer 			:= oStatPer:cTitle
			oStatPer:nClrText 	:= CLR_GREEN
		EndIf
		oStatPer:Refresh()
	EndIf
Return( lRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} ProcPsq
Efetua a busca no grid
@author Roberto Souza
@since 21/02/2018
@version 1.0 

@aParam	

@return lRet
/*/
//-------------------------------------------------------------------
Static Function ProcPsq( aInd, cInd, aCond, cCond, cInfo , oLbx )
	Local lRet 		as logical
	Local aSeek 	as array
	Local nCol  	as numeric
	Local nCond		as numeric
	Local nPosIni   as numeric
	Local nModo 	as numeric

	lRet 		:= .T.
	aSeek 		:= oLbx:AARRAY
	nCol  		:= aScan( aInd,	{|x| Alltrim(x) == AllTrim(cInd) } ) + 1
	nCond		:= aScan( aCond,{|x| Alltrim(x) == AllTrim(cCond) } )
	nPosIni   	:= oLbx:NAT
	nModo 		:= 2    

	If nCond == 1
		nSeek := aScan( aSeek, {|x| Upper(Alltrim(cInfo)) == Upper(x[nCol]) })	                 
	ElseIf nCond == 2
		nSeek := aScan( aSeek, {|x| Upper(Alltrim(cInfo)) $  Upper(x[nCol]) })	                 
	EndIf	                    
    
	If nSeek == 0
		nSeek := 1
	EndIf
                     
	oLbx:NAT := nSeek

Return( lRet )       

    
//-------------------------------------------------------------------
/*/{Protheus.doc} PrefByTab
Identifica o prefixo dos campos de acordo com a tabela
@author Roberto Souza
@since 21/02/2018
@version 1.0 

@aParam	

@return lRet
/*/
//-------------------------------------------------------------------
Static Function PrefByTab( cTable, cPref, nPref )
	Local lRet 	as logical

	lRet := .T.

	If Substr( cTable, 1, 1 ) == "S"
		cPref := Substr( cTable, 2, 2 )	+ "_"	
		nPref := 3
	Else
		cPref := Substr( cTable, 1, 3 )	+ "_" 
		nPref := 4
	EndIf
	
Return( lRet ) 



//--------------------------------------------------------------------
/*/{Protheus.doc} BrwRefresh
Efetua o Refresh em todos Objetos atualizaveis

@author Roberto Souza
@since 20/02/2018
@version 1
/*/
//--------------------------------------------------------------------
Static Function BrwRefresh( oListBox, nTots, oTotMark )
	Local lRet		as logical
	Local nMarked 	as numeric
	Local aList     as array 
	
	aList   := aClone(oListBox:AARRAY)
	lRet := .T.
	nMarked := GetNumMkd( aList )             

	oTotMark:cTitle := STR0028 +StrZero(nTots,4)+Space(nSpacTot)+STR0029 + StrZero(nMarked,4)//"Total de Registros: "##"Total de Registros: "##"Total Selecionados: "
	oListBox:Refresh()

	nPos2098 := aScan( aList,{|x| x[E_NOME] == "R-2098"})
	nPos2099 := aScan( aList,{|x| x[E_NOME] == "R-2099"})
	If nPos2098 > 0 .And. nPos2099 > 0
		If aList[nPos2099][E_LEGENDA] == oBlue
			If aList[nPos2098][E_LEGENDA] == oBlue
				oStatPer:cTitle 	:= "Reaberto"
				cStatPer 			:= oStatPer:cTitle
				oStatPer:nClrText 	:= CLR_GREEN
			Else
				oStatPer:cTitle 	:= "Fechado"
				cStatPer 			:= oStatPer:cTitle
				oStatPer:nClrText 	:= CLR_RED
			EndIf
		Else 
			oStatPer:cTitle 	:= "Aberto"
			cStatPer 			:= oStatPer:cTitle
			oStatPer:nClrText 	:= CLR_GREEN
		EndIf
		oStatPer:Refresh()
	EndIf
Return( lRet )
              

//--------------------------------------------------------------------
/*/{Protheus.doc} GetNumMkd
Atualiza o numero de linhas selecionadas

@author Roberto Souza
@since 20/02/2018
@version 1
/*/
//--------------------------------------------------------------------
Static Function GetNumMkd( aList )
	Local nMarked as numeric
	Local Nx      as numeric

	nMarked := 0
	Nx      := 0
            
	For Nx := 1 To Len(aList) 
   		If aList[Nx][01]
	   		nMarked++	
		EndIf
	Next              
Return( nMarked )			  


    
//-------------------------------------------------------------------
/*/{Protheus.doc} LoadFil
CArrega as filiais para processamento da REINF
@author Roberto Souza
@since 21/02/2018
@version 1.0 

@aParam	

@return lRet
/*/
//-------------------------------------------------------------------
Static Function LoadFil( cFilterFil , lJob )
	Local aFils		as array
	Local cKeyEmp   as character
	Local lValid	as logical
	Local lCanCheck as logical
	Local nRecnoSM0	as numeric
	Local cCNPJMat	as character
	Local cTpInscr 	as character

	Default cFilterFil 	:= ".T."
	Default lJob    	:= .F.

	lShowAllFil	:= Iif( Type( "lShowAllFil" ) == "U", .F., lShowAllFil ) 

	aFils		:= {}
	cKeyEmp   	:= cEmpAnt+cFilAnt
	lValid		:= .T.
	lCanCheck 	:= .T.
	nRecnoSM0	:= SM0->( Recno() )
	cCNPJMat	:= AllTrim( SM0->M0_CGC )
	cTpInscr 	:= Iif( Len( cCNPJMat ) == 14, "1", "2" )

	If !lJob

		DbSelectArea("C1E")
		C1E->(DbSetOrder( 1 ))
		DbGoTop()

		While C1E->( !Eof() )

			If C1E->C1E_ATIVO == "1" .And. &cFilterFil
				lValid 	:= .T.
				cCNPJFil:= AllTrim(Posicione("SM0",1,cEmpAnt+C1E->C1E_FILTAF, "M0_CGC"))

				If cTpInscr == "1"
					lCanCheck := Left( cCNPJMat, 9 ) == Left( cCNPJFil, 9 ) 
				Else
					lCanCheck := cCNPJMat == AllTrim( cCNPJFil )
				EndIf
				
				If lCanCheck .Or. lShowAllFil
					
					AADD( aFils ,{	lCanCheck,;
									C1E->C1E_ID,;
									AllTrim(C1E->C1E_FILTAF),;
									AllTrim(C1E->C1E_CODFIL),;
									AllTrim(C1E->C1E_NOME),;
									AllTrim(Posicione("SM0",1,cEmpAnt+C1E->C1E_FILTAF, "M0_CGC")),;
									AllTrim(Capital(TAF421Sts(C1E->C1E_STATUS))),;
									lCanCheck,;
									C1E->C1E_MATRIZ})		
				EndIf
			EndIf	
			C1E->( DbSkip() )
		EndDo
	Else
		AADD( aFils ,{.F.,"000001","01","9901","Filial 01","","","","","","","","",""})
		AADD( aFils ,{.F.,"000002","02","9902","Filial 02","","","","","","","","",""})
		AADD( aFils ,{.F.,"000003","03","9903","Filial 03","","","","","","","","",""})
	EndIf

	// Caso não haja filiais ativas, preenche com uma linha
	If Empty( aFils)
		AADD( aFils ,{	.F.,;
						"------",;
						"--",;
						"--",;
						"------------------------------",;
						"-------------------------","---",""})	
	EndIf
	DbSelectArea("SM0")
	SM0->(DbSeek(cKeyEmp)) /*cEmpAnt+cFilAnt*/
Return( aFils ) 

//-------------------------------------------------------------------
/*/{Protheus.doc} TafReinfEV
Carrega os eventos para processamento da REINF
@author Roberto Souza
@since 21/02/2018
@version 1.0 

@aParam	

@return aEventos
/*/
//-------------------------------------------------------------------
Function TafReinfEV( cFilterEvt, lAll )
	Local aEventos 	as array
	Local lRecAD	as logical
	Local l2050 	as logical 
	Local l2060 	as logical 
	Local l3010		as logical
	Local lPeriodo  as logical

	aEventos 	:= {}
	lPeriodo	:= TAFAlsInDic("V1O")
	l2050 		:= FindFunction("TAFApR2050") .And. lPeriodo
	l2060 		:= FindFunction("TAFApR2060") .And. lPeriodo
	l3010		:= FindFunction("TAFAPR3010") .And. lPeriodo
	lRecAD		:= FindFunction("TAFAPRECAD") .And. lPeriodo
	

	Default lAll := .F.

	// Tabela T9B

	AADD( aEventos,{.F.,oRed,"R-1000","Informações do Contribuinte", "Detalhamento e informações úteis do evento."})
	AADD( aEventos,{.F.,oRed,"R-1070","Tabela de Processos Administrativos/Judiciais", "Detalhamento e informações úteis do evento."})
	AADD( aEventos,{.F.,oRed,"R-2010","Retenção Contribuição Previdenciária - Serviços Tomados", "Detalhamento e informações úteis do evento."})
	AADD( aEventos,{.F.,oRed,"R-2020","Retenção Contribuição Previdenciária - Serviços Prestados", "Detalhamento e informações úteis do evento."})
	
	If lRecAD
		AADD( aEventos,{.F.,oRed,"R-2030","Recursos Recebidos por Associação Desportiva", "Detalhamento e informações úteis do evento."})
		AADD( aEventos,{.F.,oRed,"R-2040","Recursos Repassados para Associação Desportiva", "Detalhamento e informações úteis do evento."})
	EndIf		
	
	If l2050
		AADD( aEventos,{.F.,oRed,"R-2050","Comercialização da Produção por Produtor Rural PJ/Agroindústria", "Detalhamento e informações úteis do evento."})
	EndIf
	
	If l2060
		AADD( aEventos,{.F.,oRed,"R-2060","Contribuição Previdenciária sobre a Receita Bruta - CPRB", "Detalhamento e informações úteis do evento."})
	EndIf
	
	If l3010
		AADD( aEventos,{.F.,oRed,"R-3010","Receita de Espetáculo Desportivo", "Detalhamento e informações úteis do evento."})
	EndIF
	
	If lAll
		AADD( aEventos,{.F.,oRed,"R-2070","Retenções na Fonte - IR, CSLL, Cofins, PIS/PASEP", "Detalhamento e informações úteis do evento."})
		AADD( aEventos,{.F.,oRed,"R-5001","Informações de bases e tributos por evento", "Detalhamento e informações úteis do evento."})
		AADD( aEventos,{.F.,oRed,"R-5011","Informações de bases e tributos consolidadas por período de apuração", "Detalhamento e informações úteis do evento."})
		AADD( aEventos,{.F.,oRed,"R-9000","Exclusão de Eventos"})
	EndIf


	If lPeriodo
		AADD( aEventos,{.F.,oRed,"R-2098","Reabertura dos Eventos Periódicos", "Detalhamento e informações úteis do evento."})
		AADD( aEventos,{.F.,oRed,"R-2099","Fechamento dos Eventos Periódicos", "Detalhamento e informações úteis do evento."})
	EndIf

 Return( aEventos )

//-------------------------------------------------------------------
/*/{Protheus.doc} GetStatEvt
Atribui as legendas de acordo com os Status.
@author Roberto Souza
@since 21/02/2018
@version 1.0 

@aParam	

@return aEventos
/*/
//-------------------------------------------------------------------
Static Function GetStatEvt( cPeriodo,dDtIni,dDtFim, aEventos, aFiliais )
	Local Nx 			as numeric
	Local lRet  		as logical
	Local cStat 		as character
	Local cStat2098		as character
	Local cStat2099		as character	
	Local lUnlock2099 	as logical
	Local lAberto		as logical  

	Default dDtIni := FirstDay(Date())
	Default dDtFim := LastDay(Date())

	Nx 			:= 0
	lRet  		:= .F.
	cStat 		:= ""
	cStat2098 	:= "5"
	cStat2099 	:= "1"	
	lUnlock2099 := .T. // Determina se independente dos Status, o fechamento fica disponível
	lAberto		:= .T.

	DbSelectArea("SM0")
	SM0->(DbSeek(cKeyEmp)) /*cEmpAnt+cFilAnt*/

	nCountAll++ 
	cPeriodo := StrTran(cPeriodo,"-","")

	For Nx := 1 To Len( aEventos )
		If !( aEventos[Nx][E_NOME] $ "R-2098|R-2099")
			cStat := TafRStatEv( cPeriodo, aEventos[Nx][E_MARK] ,aEventos[Nx][E_LEGENDA] ,aEventos[Nx][E_NOME], aFiliais  )
			
			If cStat == "3" .And. !( aEventos[Nx][E_NOME] $ "R-1000|R-1070|R-3010")
				aStats := TafEvRStat( aFiliais, cPeriodo, aEventos[Nx][E_NOME] , @cStat)
			EndIf
			If cStat == "1" // Apuração não efetuada para o periodo
				aEventos[nx][E_LEGENDA] := oRed
				cStat2099	:= "5"
			ElseIf cStat == "2"
				aEventos[nx][E_LEGENDA] := oYellow
				cStat2099	:= "5"
			ElseIf cStat == "3"
				aEventos[nx][E_LEGENDA] := oGreen
				cStat2099	:= "5"
			ElseIf cStat == "4"
				aEventos[nx][E_LEGENDA] := oBlue
				aEventos[nx][E_MARK] := .F.	
			ElseIf cStat == "5"
				aEventos[nx][E_LEGENDA] := oBlack
				aEventos[nx][E_MARK] := .F.			
			ElseIf cStat == "6"
				aEventos[nx][E_LEGENDA] := oOrange
				cStat2099	:= "5"
			EndIf
		EndIf	
	Next
	
	nPos2098 := aScan( aEventos,{|x| x[E_NOME] == "R-2098"})
	nPos2099 := aScan( aEventos,{|x| x[E_NOME] == "R-2099"})

	If nPos2098 > 0 .And. nPos2099 > 0

		If TAFAlsInDic( "V1O" )


			DBSelectArea( "V1O" )
			V1O->(DBSetOrder(2)) // V1O_FILIAL, V1O_PERAPU, V1O_ATIVO, R_E_C_N_O_, D_E_L_E_T_
			If V1O->( DbSeek( xFilial( "V1O" ) +cPeriodo+"1" ) )
				If "2099" $ V1O->V1O_NOMEVE
					lAberto := .F.	
					aEventos[nPos2098][E_LEGENDA] := oRed
					aEventos[nPos2099][E_LEGENDA] := oBlue				
					//Verifica se tem uma apuração de reabertura
					DBSelectArea( "V1A" )
					DBSetOrder(2)
					If V1A->( DBSeek( xFilial("V1A") + cPeriodo + "1") ) .And. V1A->V1A_STATUS <> "4"
						aEventos[nPos2098][E_LEGENDA] := oGreen
					EndIf
				Else 
					lAberto := .T.
					If "2098" $ V1O->V1O_NOMEVE
						aEventos[nPos2098][E_LEGENDA] := oBlue
					Else
						aEventos[nPos2098][E_LEGENDA] := oBlack
					EndIf
					aEventos[nPos2099][E_LEGENDA] := oRed	
					//Verifica se tem uma apuração de fechamento
					DBSelectArea( "V0B" )
					V0B->( DbSetOrder(2) )
					If V0B->( DbSeek( xFilial("V0B") + cPeriodo + "1") ) .And. V0B->V0B_STATUS <> "4"
						aEventos[nPos2099][E_LEGENDA] := oGreen
					EndIf						
				EndIf
			Else
				lAberto := .T.
				aEventos[nPos2098][E_LEGENDA] := oBlack
				aEventos[nPos2099][E_LEGENDA] := oRed											
			EndIf

		Else
			// Para Evento R-2098, considero o fechamento
			nPos2098 := aScan( aEventos,{|x| x[E_NOME] == "R-2098"})

			DBSelectArea( "V0B" )
			DbSetOrder(2)
			If V0B->( DbSeek( xFilial("V0B") + cPeriodo + "1") )	
				If V0B->V0B_STATUS =='4'
					// Evento Apurado e Autorizado
					//aEventos[nPos2098][E_LEGENDA] := oRed
					DBSelectArea( "V1A" )
					V1A->( DbSetOrder(2) )
					If V1A->( DbSeek( xFilial("V1A") + cPeriodo + "1") )
						If V1A->V1A_STATUS =='4'
							aEventos[nPos2098][E_LEGENDA] := oBlue
						Else
							aEventos[nPos2098][E_LEGENDA] := oYellow
						EndIf
					Else
						aEventos[nPos2098][E_LEGENDA] := oRed
					EndIf
				Else
					If lAberto
						aEventos[nPos2098][E_LEGENDA] := oBlack
					Else
						aEventos[nPos2098][E_LEGENDA] := oRed
					EndIf	
				EndIf
			Else
				If lAberto
					aEventos[nPos2098][E_LEGENDA] := oBlack
				Else
					aEventos[nPos2098][E_LEGENDA] := oRed
				EndIf	
			EndIf


			// Para Evento R-2099, considero todos os Status dos Eventos
			If lUnlock2099
				cStat2099 := "1"
			EndIf
			If cStat2099 <> "5"

				nPos2099 := aScan( aEventos,{|x| x[E_NOME] == "R-2099"})
				If nPos2099 > 0 

					DBSelectArea( "V0B" )
					DbSetOrder(2)
					If V0B->( DbSeek( xFilial("V0B") + cPeriodo + "1") )	
						If V0B->V0B_STATUS =='4'
							cStat := "4'
							// Evento Apurado e Autorizado
							aEventos[nPos2099][E_LEGENDA] := oBlue
						Else
							// Evento Apurado mas não autorizado
							aEventos[nPos2099][E_LEGENDA] := oGreen
						EndIf
					Else
						// Evento disponível mas não apurado
						aEventos[nPos2099][E_LEGENDA] := oRed
					EndIf
				EndIf

			EndIf

		EndIf

	EndIf
Return( lRet )




//-------------------------------------------------------------------
/*/{Protheus.doc} TafRStatEv
Retorna os Status dos Eventos de acordo com o periodo
@author Roberto Souza
@since 21/02/2018
@version 1.0 

@aParam	

@return cRet
/*/
//-------------------------------------------------------------------
Function TafRStatEv( cPeriodo, lChecked ,oLegenda ,cEvento, aFiliais  )
	Local cRet 		as character
	Local nTamFil 	as numeric
	Local cKeyT9U	as character

	cRet 		:= "5" // Default Black
	nTamFil 	:= TamSX3( "C1E_FILTAF" )[1] 
	cKeyT9U	:= ""

	cPeriodo := StrTran(cPeriodo,"-","")
	
	If cEvento == "R-1000"
		cRet := RetSt1000( aFiliais )
		
	ElseIf cEvento == "R-1070"
		cRet := "1"
		aRet1070 := RetSt1070( aFiliais, cPeriodo, cEvento, .T.)

		nRetOk := aRet1070[01]
		nRetNo := aRet1070[02]
		nRetAut:= aRet1070[03]
		
		If nRetOk == 0 .And. nRetNo == 0 // Sem Movimento
			cRet := "5"
		ElseIf nRetOk > 0 .And. nRetNo > 0 // Apurado Parcial
			cRet := "2"
		ElseIf nRetOk > 0 .And. nRetNo == 0 .And. nRetOk == nRetAut // Apurado Total
			cRet := "4"
		ElseIf nRetOk > 0 .And. nRetNo == 0 // Apurado Total
			cRet := "3"
		ElseIf nRetOk == 0 .And. nRetNo > 0 // Nao Apurado
			cRet := "1"								
		EndIf


	ElseIf cEvento $ "R-2010|R-2020|"
		nRetOk := RetSt2000( aFiliais, cPeriodo, cEvento, .T.)
		nRetNo := RetSt2000( aFiliais, cPeriodo, cEvento, .F.)

		If nRetOk == 0 .And. nRetNo == 0 // Sem Movimento
			cRet := "5"
		ElseIf nRetOk > 0 .And. nRetNo > 0 // Apurado Parcial
			cRet := "2"
		ElseIf nRetOk > 0 .And. nRetNo == 0 // Apurado Total
			cRet := "3"
		ElseIf nRetOk == 0 .And. nRetNo > 0 // Nao Apurado
			cRet := "1"								
		EndIf

	ElseIf cEvento == "R-2030"
		DBSelectArea("C1E")
		C1E->( DBSetOrder(3) )
		If C1E->( MSSeek( xFilial("C1E") + PadR( SM0->M0_CODFIL, nTamFil ) + "1" ) )
			If C1E->C1E_ASSDES == "1"
				nRetOk := RetStRecAD(aFiliais, cPeriodo, cEvento, .T.)
				nRetNo := RetStRecAD(aFiliais, cPeriodo, cEvento, .F.)
			
				If nRetOk == 0 .And. nRetNo == 0 // Sem Movimento
					cRet := "5"
				ElseIf nRetOk > 0 .And. nRetNo > 0 // Apurado Parcial
					cRet := "2"
				ElseIf nRetOk > 0 .And. nRetNo == 0 // Apurado Total
					cRet := "3"
				ElseIf nRetOk == 0 .And. nRetNo > 0 // Nao Apurado
					cRet := "1"								
				EndIf
			Else 
				cRet := "5"	
			EndIf 
		EndIf 
			 		
	ElseIf cEvento == "R-2040"
		nRetOk := RetStRecAD(aFiliais, cPeriodo, cEvento, .T., cEvento)
		nRetNo := RetStRecAD(aFiliais, cPeriodo, cEvento, .F., cEvento)
			
		If nRetOk == 0 .And. nRetNo == 0 // Sem Movimento
			cRet := "5"
		ElseIf nRetOk > 0 .And. nRetNo > 0 // Apurado Parcial
			cRet := "2"
		ElseIf nRetOk > 0 .And. nRetNo == 0 // Apurado Total
			cRet := "3"
		ElseIf nRetOk == 0 .And. nRetNo > 0 // Nao Apurado
			cRet := "1"								
		EndIf
		
	ElseIf cEvento == "R-2050"

		DBSelectArea("C1E")
		C1E->( DBSetOrder(3) )
		If C1E->( MSSeek( xFilial("C1E") + PadR( SM0->M0_CODFIL, nTamFil ) + "1" ) )
			If C1E->C1E_PRDRUR == "1"
				nRetOk := RetSt2050( aFiliais, cPeriodo, cEvento, .T.)
				nRetNo := RetSt2050( aFiliais, cPeriodo, cEvento, .F.)
			
				If nRetOk == 0 .And. nRetNo == 0 // Sem Movimento
					cRet := "5"
				ElseIf nRetOk > 0 .And. nRetNo > 0 // Apurado Parcial
					cRet := "2"
				ElseIf nRetOk > 0 .And. nRetNo == 0 // Apurado Total
					cRet := "3"
				ElseIf nRetOk == 0 .And. nRetNo > 0 // Nao Apurado
					cRet := "1"								
				EndIf
			Else 
				cRet := "5"
			EndIf 
		EndIf

	ElseIf cEvento == "R-2060"

		nRetOk := RetSt2060( aFiliais, cPeriodo, cEvento, .T.)
		nRetNo := RetSt2060( aFiliais, cPeriodo, cEvento, .F.)

		If nRetOk == 0 .And. nRetNo == 0 // Sem Movimento
			cRet := "5"
		ElseIf nRetOk > 0 .And. nRetNo > 0 // Apurado Parcial
			cRet := "2"
		ElseIf nRetOk > 0 .And. nRetNo == 0 // Apurado Total
			cRet := "3"
		ElseIf nRetOk == 0 .And. nRetNo > 0 // Nao Apurado
			cRet := "1"								
		EndIf

	ElseIf cEvento == "R-3010"
/*
		DBSelectArea("C1E")
		C1E->( DBSetOrder(3) )
		If C1E->( MSSeek( xFilial("C1E") + PadR( SM0->M0_CODFIL, nTamFil ) + "1" ) )
			If C1E->C1E_ASSDES == "1"
				cRet := "1"
			Else
				cRet := "5"
			EndIf
		EndIf
*/
		nRetOk := RetSt3010( aFiliais, cPeriodo, cEvento, .T.)
		nRetNo := RetSt3010( aFiliais, cPeriodo, cEvento, .F.)

		If nRetOk == 0 .And. nRetNo == 0 // Sem Movimento
			cRet := "5"
		ElseIf nRetOk > 0 .And. nRetNo > 0 // Apurado Parcial
			cRet := "2"
		ElseIf nRetOk > 0 .And. nRetNo == 0 // Apurado Total
			cRet := "3"
		ElseIf nRetOk == 0 .And. nRetNo > 0 // Nao Apurado
			cRet := "1"								
		EndIf

	ElseIf cEvento == "R-5001"
		DbSelectArea("V0W")
		DbSetOrder( 2 )
		If V0W->( DbSeek( xFilial("V0W")+ cPeriodo) )
			While AllTrim(V0W->V0W_PERAPU) == AllTrim(cPeriodo) .And. V0W->(!Eof())
				If V0W->V0W_ATIVO == "1" .And. V0W->V0W_STATUS == "4"
					cRet := "4"
				EndIf
				V0W->( DbSkip() )
			EndDo	
		EndIf	
	ElseIf cEvento == "R-5011"
		DbSelectArea("V0C")
		DbSetOrder( 2 )
		If V0C->( DbSeek( xFilial("V0C")+ cPeriodo) )
			While AllTrim(V0C->V0C_PERAPU) == AllTrim(cPeriodo) .And. V0C->(!Eof())
				If V0C->V0C_ATIVO == "1" .And. V0C->V0C_STATUS == "4"
					cRet := "4"
				EndIf
				V0C->( DbSkip() )
			EndDo	
		EndIf			
	EndIf
Return( cRet )



//-------------------------------------------------------------------
/*/{Protheus.doc} InitProc
Chamada do processamento das apurações
@author Roberto Souza
@since 21/02/2018
@version 1.0 

@aParam	

@return aRet
/*/
//-------------------------------------------------------------------
Static Function InitProc( cPeriodo, dDtIni, dDtFim, aEventos, aFiliais, oEventos, oListEvt )
	Local aRet 		as array
	Local aSelFils 	as array
	Local oProcess	as object
	Local cErro		as character
	Local cWarning  as character

	aRet 		:= {}
	aSelFils 	:= ValidFils( aFiliais )
	oProcess 	:=	Nil
	cPeriodo 	:= StrTran(cPeriodo,"-","")
	cErro		:= ""
	cWarning  	:= ""
	
	If ValidProc( cPeriodo, aEventos, aFiliais, @cErro, @cWarning )

		If MsgYesNo( cWarning +CRLF+ STR0052 ) //"Deseja prosseguir com a apuração dos eventos?"
			oProcess := MsNewProcess():New( { || aRet := GoProc(oProcess, cPeriodo, dDtIni, dDtFim, aEventos, aSelFils,oEventos, oListEvt )}, STR0053 ) //"Carregando Predecessões..."
			oProcess:Activate()
		EndIf
	Else
		If Empty( cErro )
			cErro := STR0069 // "Parametros inválidos para apuração."
		EndIf	
		//TafAviso( STR0070, cErro, {"Ok"},3) //"Atenção"
		Aviso( STR0070, cErro, {"Ok"},3) //"Atenção"		
	EndIf
Return( aRet )


//-------------------------------------------------------------------
/*/{Protheus.doc} ValidProc
Valida a chamada de apurações.
@author Roberto Souza
@since 16/03/2018
@version 1.0 

@aParam	

@return aRet
/*/
//-------------------------------------------------------------------
Static Function ValidProc( cPeriodo, aEventos, aFiliais, cErro, cWarning )
	Local lRet 		as logical
	Local lEvento	as logical
	Local lFiliais	as logical
	Local lPeriodo	as logical
	Local nX 		as numeric
	
	Default cErro 	:= ""
	Default cWarning:= ""
	lRet 		:= .T.
	lEvento 	:= .F.
	lFiliais	:= .F.
	lPeriodo	:= .F.
	nX 			:= 0
	cPeriodo 	:= StrTran(cPeriodo,"-","")
	// Tratamento para periodo
	// Implementar futuramente
	lPeriodo 	:= .T.

	For nX := 1 To Len( aEventos )
		If aEventos[nX][01]
			lEvento := .T.
		EndIf
	Next	

	For nX := 1 To Len( aFiliais )
		If aFiliais[nX][F_MARK]
			lFiliais := .T.
		EndIf
		If !aFiliais[nX][F_MARK] .And. aFiliais[nX][F_CANCHECK]
			cWarning := STR0071 //"Existem filiais recomendadas para apuração que não foram selecionadas."
		EndIf
	Next	
	
	If !lPeriodo
		cErro 	+= STR0072 + CRLF //"-Período inválido para apuração."
		lRet	:= .F.
	EndIf

	If !lEvento
		cErro 	+= STR0073 + CRLF //"-Nenhum evento selecionado para apuração."
		lRet	:= .F.
	EndIf

	If !lFiliais
		cErro 	+= STR0074 + CRLF //"-Nenhuma Filial selecionada para apuração."
		lRet	:= .F.
	EndIf

Return( lRet ) 	
//-------------------------------------------------------------------
/*/{Protheus.doc} GoProc
Distribuição do processamento das apurações
@author Roberto Souza
@since 21/02/2018
@version 1.0 

@aParam	

@return aRet
/*/
//-------------------------------------------------------------------
Static Function GoProc( oProcess, cPeriodo, dDtIni, dDtFim, aEventos, aFiliais, oEventos, oListEvt )
	Local Nx 		as numeric
	Local cEvento	as character
	Local cIdLog	as character
	Local cFuncExec as character
	Local lDemo		as logical
	Local lValid	as logical
	Local cLog		as character

	Private cPerAReinf as character

	Nx 			:= 0
	cEvento		:= ""
	cIdLog		:= ""
	cFuncExec 	:= ""			
	aRotReinf	:= Iif( Type( "aRotReinf" ) == "U", TAFRotinas(,,,5), aRotReinf ) 
	lDemo		:= .T.
	cLog		:= ""
	lValid		:= Left(GetNewPar( "MV_TAFRVLD", "N" ),1) == "S"
	cPerAReinf 	:= cPeriodo

	oProcess:SetRegua1( Len(aEventos) )
	oProcess:SetRegua2( 1 )
	oProcess:IncRegua1( STR0054 ) //"Processando apuração dos eventos"

	For Nx := 1 To Len(aEventos )
		If aEventos[Nx][01]
			cEvento	:= aEventos[Nx][03] 
			// Busca o Evento no TafRotinas
			nPosEvt := aScan( aRotReinf, {|x| AllTrim(x[04]) == cEvento })
			// Verifica se encontrou e se tem rotina de apuração configurada
			If nPosEvt > 0 .And. Len( aRotReinf[nPosEvt] ) >= 16
				cFuncExec 	:= aRotReinf[nPosEvt][16]
				cAliasProc 	:= aRotReinf[nPosEvt][03]
				// Confirma se a função informada está compilada
				If !Empty( cFuncExec ) .And. FindFunction( cFuncExec ) .And. TAFAlsInDic( cAliasProc )	 	
					cIdLog := TafXLogIni( cIdLog, cEvento )

					oProcess:IncRegua1( STR0075 + cEvento   ) // "Processando evento : "
					oProcess:IncRegua2( STR0075 + cEvento   ) // "Processando evento : "
					cLog +=  cEvento + " - "+Time() + " - "
					// Ponto para Execução de MultiThread por evento
					bFuncExec := &("{ || " +cFuncExec+"( '"+cEvento+ "', '"+ cPeriodo +"',/*dDtIni*/,/*dDtFim*/, '" + cIdLog + "', aFiliais , oProcess, lValid ) }")
					eVal( bFuncExec )
					cLog +=  Time()+CRLF 
					TafXLogFim( cIdLog, aEventos[Nx][03] )
				ElseIf lDemo
					cIdLog := TafXLogIni( cIdLog, cEvento )

					oProcess:IncRegua2( cEvento +" - "+aEventos[Nx][04]  ) 

					TafXLog( cIdLog, cEvento, "ALERTA"		, "Mensagem de Alerta." )
					TafXLog( cIdLog, cEvento, "ERRO"		, "Mensagem de erro." )
					TafXLog( cIdLog, cEvento, "MSG"			, "Mensagem." )
					TafXLog( cIdLog, cEvento, "CANCEL"		, "Mensagem de cancelado pelo operador." )

					TafXLogFim( cIdLog, aEventos[Nx][03] )

				EndIf
			EndIf
		EndIf	
	Next
	If !Empty( cLog )

		cLog 	:= STR0076 +CRLF+STR0077 +CRLF+ cLog // "Visualize os LOGS para maiores detalhes." ## "Evento  -    Inicio    -    Fim" 
		//TafAviso( STR0078,cLog,{"Ok"},3) // "Apuração finalizada"
		Aviso( STR0078,cLog,{"Ok"},3) // "Apuração finalizada"		
	EndIf

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} TafViewMVC
Executa a chamada do browse padrão pbaseada em um evento.
Necessária a definição da Static Function BrowseDef no Fonte destino.

@author Roberto Souza
@since 21/02/2018
@version 1.0 

@aParam	

@return
/*/
//-------------------------------------------------------------------
Function TafViewMVC( cEvento , cPeriodo ) 

	Local aRotReinf		as array
	Local nPosEvt		as numeric
	
	Private cPerAReinf as character

	Default cEvento		:= ""

	aRotReinf	:= TAFRotinas(,,,5)
	nPosEvt		:= 0
	cPerAReinf 	:= StrTran(cPeriodo,"-","")

	nPosEvt := aScan( aRotReinf, {|x| AllTrim(x[04]) == cEvento })

	If nPosEvt > 0 
		cFuncExec 	:= aRotReinf[nPosEvt][01]
		cAliasProc 	:= aRotReinf[nPosEvt][03]
/*
		Aviso("TafViewMVC",	"Evento :"+cEvento+CRLF+;
							"Alias :"+cAliasProc+CRLF+;
							"Modelo :"+cFuncExec ,;
		{"Ok"})
*/
		If FindFunction( cFuncExec ) .And. TAFAlsInDic( cAliasProc )
			FWMsgRun(,{|| FWLoadBrw( cFuncExec ) },,STR0055+cEvento+"..." ) //"Executando visualização do evento "
		Else
			Aviso("Reinf",STR0056 + cEvento + STR0057,{"Ok"}) //"Definições de visualização do evento "##" não disponíveis"
		EndIf
	Endif	

Return()

//-------------------------------------------------------------------
/*/{Protheus.doc} TafDelApur
Executa a chamada do browse padrão pbaseada em um evento.
Necessária a definição da Static Function BrowseDef no Fonte destino.

@author Roberto Souza
@since 21/02/2018
@version 1.0 

@aParam	

@return
/*/
//-------------------------------------------------------------------
Function TafDelApur( cEvento, cPeriodo ) 

	Local aRotReinf		:= TAFRotinas()
	Local nPosEvt		:= 0
	
	Default cEvento		:= ""

	nPosEvt := aScan( aRotReinf, {|x| AllTrim(x[04]) == cEvento })

	Aviso("Exclusão de Apuração","Deseja excluir as apurações efetuadas:" + CRLF + "Evento : "+cEvento ,{"Não"} ) //"Definições de visualização do evento "##" não disponíveis"

Return()

//-------------------------------------------------------------------
/*/{Protheus.doc} DrawLegend
Desenha as legendas dos status dos eventos 
@author Roberto Souza
@since 21/02/2018
@version 1.0 

@aParam	

@return aRet
/*/
//-------------------------------------------------------------------
Static Function DrawLegend( oFather )

	Local oFont1	:= TFont():New("Tahoma",08,13,,.T.,,,,.T.)
	Local oFont2	:= TFont():New("Verdana",08,12,,.T.,,,,.T.)
	Local oFont3	:= TFont():New("Courier New",09,12,,.T.,,,,.T.)

	Local oLeg01 	:= TBitmap():New(000,005,110,010,,"BR_AZUL"		,.T.,oFather,{||},,.F.,.F.,,,.F.,,.T.,,.F.)
	Local oLeg02 	:= TBitmap():New(010,005,110,010,,"BR_VERDE"	,.T.,oFather,{||},,.F.,.F.,,,.F.,,.T.,,.F.)
	Local oLeg03 	:= TBitmap():New(020,005,110,010,,"BR_AMARELO"	,.T.,oFather,{||},,.F.,.F.,,,.F.,,.T.,,.F.)
	Local oLeg04 	:= TBitmap():New(030,005,110,010,,"BR_VERMELHO"	,.T.,oFather,{||},,.F.,.F.,,,.F.,,.T.,,.F.)
	Local oLeg05 	:= TBitmap():New(040,005,110,010,,"BR_PRETO"	,.T.,oFather,{||},,.F.,.F.,,,.F.,,.T.,,.F.)

	Local oLeg06 	:= TBitmap():New(000,145,110,010,,"BR_LARANJA"	,.T.,oFather,{||},,.F.,.F.,,,.F.,,.T.,,.F.)

	Local oSay01	:= TSay():New(002,015,{|| STR0058 }	,oFather,,oFont1,,,,.T.,CLR_BLUE,CLR_WHITE,,)//"Evento já autorizado para o período"
	Local oSay02	:= TSay():New(012,015,{|| STR0059 }	,oFather,,oFont1,,,,.T.,CLR_BLUE,CLR_WHITE,,)//"Evento apurado para o período"
	Local oSay03	:= TSay():New(022,015,{|| STR0060 }	,oFather,,oFont1,,,,.T.,CLR_BLUE,CLR_WHITE,,)//"Evento apurado parcialmente para o período"
	Local oSay04	:= TSay():New(032,015,{|| STR0061 }	,oFather,,oFont1,,,,.T.,CLR_BLUE,CLR_WHITE,,)//"Evento não apurado para o período"
	Local oSay05	:= TSay():New(042,015,{|| STR0062 }	,oFather,,oFont1,,,,.T.,CLR_BLUE,CLR_WHITE,,)//"Evento não disponível para apuração"

	Local oSay06	:= TSay():New(002,155,{|| STR0080 }		,oFather,,oFont1,,,,.T.,CLR_BLUE,CLR_WHITE,,)//"Evento autorizado parcialmente."
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} DrawObs
Desenha as legendas dos status dos eventos 
@author Roberto Souza
@since 21/02/2018
@version 1.0 

@aParam	

@return aRet
/*/
//-------------------------------------------------------------------
Static Function DrawObs( oFather )

	Local oFont1	as object
	Local oFont2	as object
	Local oFont3	as object
	Local aItens	as array
	Local nButt		as numeric
	Local nLinBut	as numeric
	Local nColBut	as numeric
	Local nAltBut	as numeric

	oFont1	:= TFont():New("Tahoma",08,12,,.T.,,,,.T.)
	oFont2	:= TFont():New("Verdana",08,12,,.T.,,,,.T.)
	oFont3	:= TFont():New("Courier New",09,12,,.T.,,,,.T.)
	nButt	:= 0
	aItens 	:= {}

	// Futuramente dinamizar para consultar area do TDN com os links a serem exibidos
	AADD( aItens,{	"Documentação Reinf"+CRLF+"( Clique aqui )",;
					"http://tdn.totvs.com/x/CUKIF" })

	AADD( aItens,{	"FAQ "+CRLF+"Transmitido/Aguardando"+CRLF+"Evento Assinado Reinf"+CRLF+"( Clique aqui )",;
					"http://tdn.totvs.com/x/qcUgFQ" })

	AADD( aItens,{	"FAQ "+CRLF+"Adaptação do sistema para a "+CRLF+"versão 1.3.02 da EFD Reinf"+CRLF+"( Clique aqui )",;
					"http://tdn.totvs.com/x/GL0gFQ" })


	nLinBut		:= 012
	nColBut		:= 000
	nAltBut		:= oFather:nClientHeight/3
	
	For nButt := 1 To Len( aItens )
		&("bExec"+StrZero(nButt) ) 		:= &("{ || GoToLink( '"+aItens[nButt][02] +"')}")
		&("oBtLink"+StrZero(nButt) ) 	:= tButton():New(nLinBut, nColBut + 1 , aItens[nButt][01]	,oFather,;
			&("bExec"+StrZero(nButt) )	,(oFather:nClientWidth/2) / Len( aItens ) - 2 ,nAltBut,,/*oFont*/,,.T.,,,,/*bWhen*/)			
		&("oBtLink"+StrZero(nButt) ):cTooltip := aItens[nButt][02]
		
		nColBut		+= ( oFather:nClientWidth/2) / Len( aItens )
	Next
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} TafPeReinf
CArrega o periodo vigente para processamento das apurações
@author Roberto Souza
@since 21/02/2018
@version 1.0 

@aParam	

@return aRet
/*/
//-------------------------------------------------------------------
Function TafPeReinf( cMask )
	Local cPeriodo	:= Space(7)
	Local cAliasP	:= ""

	Default cMask 	:= ""

	If TAFAlsInDic( "V1O" ) .And. TAFVdReinf()
		DBSelectArea("V1O")
		V1O->(DBSetOrder(2)) // V1O_FILIAL, V1O_PERAPU, V1O_ATIVO, R_E_C_N_O_, D_E_L_E_T_
		
		If V1O->(Eof())
			cPeriodo := Posicione("C1E",3, xFilial("C1E") + PadR( SM0->M0_CODFIL, TamSX3( "C1E_FILTAF" )[1] ) + "1" , "C1E_INIPER")
			If !Empty( cPeriodo )
				Taf503Grv("", cPeriodo,Date(), Time(), "")
			EndIf	
		Else
			cAlaisP := GetNextAlias()

			BeginSql ALIAS cAlaisP
				Select MIN(V1O_PERAPU) V1O_PERAPU FROM %TABLE:V1O%	V1O 
				WHERE V1O_NOMEVE IN ('','R-2098','R2098')
				AND V1O_ATIVO='1'
				AND V1O.%NOTDEL%
			EndSql
			DbSelectArea( cAlaisP )
			If (cAlaisP)->( !Eof() )
				cPeriodo := (cAlaisP)->V1O_PERAPU
			EndIf
		EndIf
	EndIf

	If Empty( cPeriodo )
		cPeriodo := TafProxPer( ,, cMask )
		//cPeriodo := StrZero( nMonth, 2) + "/" + StrZero( nYear, 4 )
	EndIf

	If Len( cperiodo ) == 6
		cPeriodo := Left(cPeriodo,2) + cMask + Right( cperiodo, 4 )
	EndIf
Return( cPeriodo )

//-------------------------------------------------------------------
/*/{Protheus.doc} TafProxPer
Calcula o proximo periodo ou o anterior

@param lnext, logico, Se .T. retorna o proximo periodo, se .F. retorna o periodo anterior
@param cPerAtu, caracter, informe o periodo atual MMAAAA  	

@author Karen Honda
@since 21/02/2018
@version 1.0 

@aParam	

@return cPeriodo
/*/
//-------------------------------------------------------------------
Function TafProxPer(lnext,cPerAtu, cMask)
	Local cPeriodo	:= Space(7)
	Local nMonth	:= Month( Date() )
	Local nYear		:= Year( Date() )

	Default lNext 	:= .F.
	Default cPerAtu := ""
	Default cMask	:= ""
	
	If !Empty(cPerAtu)
		cPerAtu := StrTran(StrTran(cPerAtu,"-",""),"/","")
		
		nMonth := Val(SubStr( cPerAtu,1,2))
		nYear	:= Val(SubStr( cPerAtu,3,4))
	EndIf

	If nMonth > 0 .and. nYear > 0
		If lnext
			If nMonth == 12
				nMonth	:= 1
				nYear++ 
			Else
				nMonth++
			EndIf
		Else
			If nMonth == 1
				nMonth	:= 12
				nYear--
			Else
				nMonth--
			EndIf
		EndIf	
	EndIf	
	cPeriodo := StrZero( nMonth, 2) + cMask + StrZero( nYear, 4 )
	
Return( cPeriodo )


//-------------------------------------------------------------------
/*/{Protheus.doc} ValidFils
Retorna apenas as filiais selecionadas
@author Roberto Souza
@since 21/02/2018
@version 1.0 

@aParam	

@return aRet
/*/
//-------------------------------------------------------------------
Static Function ValidFils( aFiliais )
	Local nFiliais := 0
	Local aNewFils := {}
	
	For nFiliais := 1 To Len( aFiliais )
		If aFiliais[nFiliais][01]
			AADD( aNewFils,{ ;
				Padr(aFiliais[nFiliais][F_C1E_ID	],TamSX3("C1E_ID")[01]		),;
				Padr(aFiliais[nFiliais][F_C1E_FILTAF],TamSX3("C1E_FILTAF")[01]	),;
				Padr(aFiliais[nFiliais][F_C1E_CODFIL],TamSX3("C1E_CODFIL")[01]	),;
				Padr(aFiliais[nFiliais][F_C1E_NOME  ],TamSX3("C1E_NOME")[01]	),;
				Padr(aFiliais[nFiliais][F_C1E_CNPJ  ],14),;
				Padr(aFiliais[nFiliais][F_C1E_STATUS],30),;
		 		aFiliais[nFiliais][F_C1E_MATRIZ]} )
		EndIf
	Next

Return( aNewFils )


//-------------------------------------------------------------------
/*/{Protheus.doc} TafXRFils
Retorna apenas as filiais selecionadas
@author Roberto Souza
@since 21/02/2018
@version 1.0 

@aParam	

@return aRet
/*/
//-------------------------------------------------------------------
Function TafXRFils( aFiliais , nOpc)
	Local nFiliais := 0
	Local aNewFils := {}
	
	Default nOpc := 1
	
	If nOpc == 1
		For nFiliais := 1 To Len( aFiliais )
			If aFiliais[nFiliais][01]
				AADD( aNewFils,{ ;
					Padr(aFiliais[nFiliais][F_C1E_ID	],TamSX3("C1E_ID")[01]		),;
					Padr(aFiliais[nFiliais][F_C1E_FILTAF],TamSX3("C1E_FILTAF")[01]	),;
					Padr(aFiliais[nFiliais][F_C1E_CODFIL],TamSX3("C1E_CODFIL")[01]	),;
					Padr(aFiliais[nFiliais][F_C1E_NOME  ],TamSX3("C1E_NOME")[01]	),;
					Padr(aFiliais[nFiliais][F_C1E_CNPJ  ],14),;
					Padr(aFiliais[nFiliais][F_C1E_STATUS],30),;
					aFiliais[nFiliais][F_C1E_MATRIZ]} )
			EndIf
		Next
	ElseIf nOpc == 2

		For nFiliais := 1 To Len( aFiliais )
			AADD( aNewFils,{ .T., ; 
					Padr(aFiliais[nFiliais][01]	,TamSX3("C1E_ID")[01]		),;
					Padr(aFiliais[nFiliais][02]	,TamSX3("C1E_FILTAF")[01]	),;
					Padr(aFiliais[nFiliais][03]	,TamSX3("C1E_CODFIL")[01]	),;
					Padr(aFiliais[nFiliais][04]	,TamSX3("C1E_NOME")[01]	),;
					Padr(aFiliais[nFiliais][05]	,14),;
					Padr(aFiliais[nFiliais][06]	,30),;
					.T.,;
					aFiliais[nFiliais][7]} )

		Next

	EndIf
Return( aNewFils )
//-------------------------------------------------------------------
/*/{Protheus.doc} RetSt2000
Retorna o status de apuração para os eventos R-20XX
@author Roberto Souza
@since 21/02/2018
@version 1.0 

@aParam	

@return aRet
/*/
//-------------------------------------------------------------------
Static Function RetSt2000( aFiliais, cPeriodo, cEvento , lIdProc )
	Local cAliasST	as character
	Local nTotOK	as numeric
	Local nTotNo	as numeric
	Local cCondC20	as character
	Local cCondLEM	as character
	Local cWhereC20 as character
	Local cWhereLEM as character
	Local cFils		as character
	Local cFilC20	as character
	Local cFilLEM	as character

	Default lIdProc := .T.

	cAliasST	:= GetNextAlias()
	nTotOK		:= 0
	nTotNo		:= 0
	cCondC20	:= ""
	cCondLEM	:= ""
	cWhereC20 	:= ""
	cWhereLEM 	:= ""

	cFils 		:= TafRetIn( ValidFils( aFiliais ) ,,"A", .F., 2 )
	cFilC20		:= xFilial("C20")
	cFilLEM		:= xFilial("LEM")

	cPeriodo := Right(cPeriodo,4)+Left(cPeriodo,2)

	If cEvento == "R-2010"
		cWhereC20 := " C20.C20_INDOPE = '0' AND "
		cWhereLEM := " LEM.LEM_NATTIT = '0' AND "
	ElseIf cEvento == "R-2020"
		cWhereC20 := " C20.C20_INDOPE = '1' AND "
		cWhereLEM := " LEM.LEM_NATTIT = '1' AND "
	EndIf

	If !Empty( cFilC20 )
		cWhereC20 += " C20.C20_FILIAL IN "+cFils+" AND "
	EndIf
	If !Empty( cFilLem )
		cWhereLEM += " LEM.LEM_FILIAL IN "+cFils+" AND "
	EndIf	

	If lIdProc
		cCondC20 := "% "+cWhereC20 +" SUBSTRING(C20.C20_DTDOC,1,6) = '" + cPeriodo + "' AND C20.C20_PROCID <> '' %"
		cCondLEM := "% "+cWhereLEM +"  SUBSTRING(LEM.LEM_DTEMIS,1,6) = '" + cPeriodo + "' AND LEM.LEM_PROCID <> '' %"
	Else
		cCondC20 := "% "+cWhereC20 +"  SUBSTRING(C20.C20_DTDOC,1,6) = '" + cPeriodo + "' AND C20.C20_PROCID = '' %"
		cCondLEM := "% "+cWhereLEM +"  SUBSTRING(LEM.LEM_DTEMIS,1,6) = '" + cPeriodo + "' AND LEM.LEM_PROCID = '' %"	
	EndIF

	BeginSql ALIAS cAliasST
	
		SELECT 
			COUNT(*) TOTAL, 
			'NFS' AS ROTINA
		FROM %table:C20% C20
		INNER JOIN %table:C30% C30 ON C20.C20_FILIAL = C30_FILIAL
			AND C20.C20_CHVNF = C30.C30_CHVNF
			AND C30.C30_IDTSER <> '' AND C30.C30_TPREPA = ''
			AND C30.%NotDel%
		INNER JOIN %table:C35% C35 ON C30.C30_FILIAL = C35_FILIAL
			AND C30.C30_CHVNF = C35.C35_CHVNF
			AND C30.C30_NUMITE = C35.C35_NUMITE
			AND C35.C35_CODTRI = '000013'
			AND C35.%NotDel%
		LEFT JOIN %table:T9C% T9C ON T9C.T9C_ID = C20.C20_IDOBR
			AND T9C.%NotDel%
		INNER JOIN %table:C1H% C1H ON C1H.C1H_ID = C20.C20_CODPAR
			AND C1H.C1H_PPES = '2' AND C1H.C1H_CNPJ <> '' AND C1H.C1H_INDDES <> '1'
			AND C1H.%NotDel%
		WHERE C20.%NotDel%
			AND %Exp:cCondC20% 

	UNION ALL
	
		SELECT 
			COUNT(*) TOTAL, 'FAT' AS ROTINA
			FROM %table:LEM% LEM
		INNER JOIN %table:T5M% T5M ON T5M.T5M_FILIAL = LEM.LEM_FILIAL
			AND T5M.T5M_ID = LEM.LEM_ID
			AND T5M.T5M_IDPART = LEM.LEM_IDPART
			AND T5M.T5M_NUMFAT = LEM.LEM_NUMERO
			AND T5M.T5M_BSINSS > 0 AND T5M.T5M_TPREPA = ''
			AND T5M.T5M_IDTSER <> ''
			AND T5M.%NotDel%
		LEFT JOIN %table:T9C% T9C ON T9C.T9C_FILIAL = LEM.LEM_FILIAL
			AND T9C.T9C_ID = LEM.LEM_IDOBRA
			AND T9C.%NotDel%
		INNER JOIN %table:C1H% C1H ON C1H.C1H_FILIAL = LEM.LEM_FILIAL
			AND C1H.C1H_ID = LEM.LEM_IDPART
			AND C1H.C1H_PPES = '2' AND C1H.C1H_INDDES <> '1'
			AND C1H_CNPJ <> ''
			AND C1H.%NotDel%
		WHERE LEM.LEM_DOCORI = ' '
			AND %Exp:cCondLEM% 
			AND LEM.%NotDel%
	EndSql			

	DbSelectArea(cAliasST)
	(cAliasST)->(DbGoTop())
	While (cAliasST)->(!Eof())
		nTotOK += (cAliasST)->TOTAL
		(cAliasST)->(DbSkip())
	EndDo 
	(cAliasST)->(DbCloseArea())
Return( nTotOK )


//-------------------------------------------------------------------
/*/{Protheus.doc} RetSt1070
Retorna o status de apuração para os eventos R-1070
@author Roberto Souza
@since 21/02/2018
@version 1.0 

@aParam	

@return aRet
/*/
//-------------------------------------------------------------------
Static Function RetSt1070( aFiliais, cPeriodo, cEvento , lIdProc )
	Local cAliasST	as character
	Local cAliasT9V	as character
	Local nTotOK	as numeric
	Local nTotNo	as numeric
	Local nTotAut	as numeric
	Local cSelect	as character
	Local cFrom		as character
	Local cWhere 	as character
	Local cWhereT9V	as character
	Local cFils		as character

	cAliasST	:= GetNextAlias()
	cAliasT9V	:= GetNextAlias()
	nTotOK		:= 0
	nTotNo		:= 0
	nTotAut		:= 0
	cSelect		:= ""
	cFrom		:= ""
	cWhere 		:= ""
	cWhereT9V 		:= ""
	cFils 		:= TafRetIn( ValidFils( aFiliais ) ,,"A", .F., 2 )
	cFilC1G		:= xFilial("C1G")

	cSelect	:= " DISTINCT C1G_FILIAL, C1G_PROCID "
	
 	cFrom		:= RetSqlName( "C1G" ) + " C1G " 
	cFrom		+= " INNER JOIN " + RetSqlName( "T5L" ) + " T5L "
	cFrom		+= "  ON T5L.T5L_ID = C1G.C1G_ID "
	cFrom		+= " AND T5L.T5L_VERSAO = C1G.C1G_VERSAO "	
	cFrom		+= " AND T5L.T5L_FILIAL = C1G.C1G_FILIAL "
	cFrom		+= " AND T5L.D_E_L_E_T_ = ''"
	 
	cFrom		+= " LEFT JOIN " + RetSqlName( "C09" ) + " C09 "
	cFrom		+= "  ON C09.C09_ID = C1G.C1G_UFVARA "
	cFrom		+= " AND C09.C09_FILIAL = '' "
	cFrom		+= " AND C09.D_E_L_E_T_ = '' "
	
	cFrom		+= " LEFT JOIN  " + RetSqlName( "C07" ) + " C07 "
	cFrom		+= "  ON C07.C07_ID = C1G.C1G_CODMUN "
	cFrom		+= " AND C07.C07_FILIAL = '' "
	cFrom		+= " AND C07.D_E_L_E_T_ = '' "
		 
	cFrom		+= " LEFT JOIN " + RetSqlName( "C8S" ) + " C8S "
	cFrom		+= "  ON C8S.C8S_ID = T5L.T5L_INDDEC "
	cFrom		+= " AND C8S.C8S_FILIAL = '' " 
	cFrom		+= " AND C8S.D_E_L_E_T_ = '' "
	
	cWhere		:= " C1G.C1G_ATIVO IN (' ', '1') AND C1G.D_E_L_E_T_ = ' ' "
	If !Empty(cFilC1G)
		cWhere		+= " AND C1G.C1G_FILIAL IN " + cFils + " "
		cWhereT9V	+= " AND T9V.T9V_FILIAL IN " + cFils + " "
	EndIf
	cWhere		+= " AND C1G.C1G_ESOCIA = '' "
	
	cSelect		:= "%" + cSelect 	+ "%"
	cFrom  		:= "%" + cFrom   	+ "%"
	cWhere 		:= "%" + cWhere  	+ "%"
	cWhereT9V 	:= "%" + cWhereT9V 	+ "%"

	BeginSql Alias cAliasST
		SELECT %Exp:cSelect% FROM %Exp:cFrom% WHERE %EXP:cWhere%
	EndSql
	DbSelectArea(cAliasST)
	(cAliasST)->(DbGoTop())
	
	While (cAliasST)->(!Eof())
		If !Empty((cAliasST)->C1G_PROCID)
			nTotOK++
		Else
			nTotNo++
		EndIf
		(cAliasST)->(DbSkip())
	EndDo 
	(cAliasST)->(DbCloseArea())


	BeginSql Alias cAliasT9V
		SELECT T9V_STATUS FROM %table:T9V% T9V
		WHERE T9V.%NotDel%
		AND T9V_ATIVO = '1'
		AND T9V_STATUS ='4'
		%EXP:cWhereT9V%	
	EndSql
	DbSelectArea(cAliasT9V)
	(cAliasT9V)->(DbGoTop())
	
	While (cAliasT9V)->(!Eof())
			nTotAut++
		(cAliasT9V)->(DbSkip())
	EndDo 
	(cAliasT9V)->(DbCloseArea())


Return( {nTotOK, nTotNo, nTotAut } )	


//-------------------------------------------------------------------
/*/{Protheus.doc} RetSt1000
Retorna o status de apuração para os eventos R-1000
@author Roberto Souza
@since 21/02/2018
@version 1.0 

@aParam	

@return aRet
/*/
//-------------------------------------------------------------------
Static Function RetSt1000( aFiliais )

	Local cRet 		as character
	Local cKeyT9U	as character
	Local nTamFil 	as numeric
	Local cProcID 	as character

	cRet 		:= "1"
	cKeyT9U		:= ""
	nTamFil 	:= TamSX3( "C1E_FILTAF" )[1] 
	cProcId 	:= ""

	DBSelectArea("C1E")
	C1E->( DBSetOrder(3) )
	If C1E->( DbSeek( xFilial("C1E") + PadR( SM0->M0_CODFIL, nTamFil ) + "1" ) )
		cKeyT9U := xFilial("C1E") + C1E->C1E_ID + C1E->C1E_ATIVO
		cProcID	:= C1E->C1E_PROCID
	EndIf

	If !Empty( cProcID ) //  Se Está Vazio, cadastro foi incluido ou alterado
		DBSelectArea("T9U")
		T9U->( DBSetOrder(3) ) // T9U->T9U_FILIAL + T9U->T9U_ID + T9U->T9U_VERSAO
		If T9U->( DbSeek( cKeyT9U ))
			If T9U->T9U_STATUS $ "4"
				cRet := "4"
			ElseiF T9U->T9U_STATUS $ "23"
				cRet := "3"
			Else
				If Empty(T9U->T9U_PROTUL) .And. T9U->T9U_STATUS $ " 0" .And. T9U->T9U_ATIVO  == "1"
					cRet := "3"
				Else
					cRet := "2"
				EndIf
			EndIf
		EndIf
	EndIf

Return( cRet ) 




//-------------------------------------------------------------------
/*/{Protheus.doc} TAFVdReinf
Verifica a estrutura necessária para apuração REINF
@author Roberto Souza
@since 21/02/2018
@version 1.0 

@aParam	

@return aRet
/*/
//-------------------------------------------------------------------
Function TAFVdReinf( lMsg )
	Local lRet 	as logical
	Local Nx	as numeric	
	Local cErro as character

	lRet 	:= .T.
	Nx		:= 0	
	cErro 	:= ""
	
	If !TafColumnPos("C1E_INIPER")
		cErro +=  "Estrutura da tabela C1E está desatualizada."+CRLF+"Aplique as atualizações de dicionário para Reinf."+CRLF
	EndIf
	
	aRotReinf := Iif( Type( "aRotReinf" ) == "U", TafRotinas(,,,5) , aRotReinf  )

	For Nx := 1 To Len( aRotReinf )
		If !Empty( aRotReinf[Nx][04] ) .And. Alltrim( aRotReinf[Nx][04] ) $ "R-1000|R-1070|R-2010|R-2020|R-9000"
			If !TAFAlsInDic(aRotReinf[Nx][03])
				cErro +=  STR0064 +aRotReinf[Nx][03] +CRLF // "Tabela não Encontrada : "
			EndIf
		EndIf	
	Next


	If lMsg .And. !Empty(cErro)

		Aviso(STR0065,STR0066+CRLF+; //"Apuração Reinf Indisponível"###"Foram encontradas Inconsistencias que impedem a Apuração Reinf."
			STR0067+CRLF+cErro,{"Ok"}) //"Corrija os erros apontados:"
		lret := .F.
	EndIf
Return( lRet )




//-------------------------------------------------------------------
/*/{Protheus.doc} TafRetIn
Função que retorna string IN pra usar em query.
@author Roberto Souza
@since 21/02/2018
@version 1.0 

@aParam	

@return aRet
/*/
//-------------------------------------------------------------------
Function TafRetIn( uDado , cPipe, cTipo, lAllTrim , nPos ) 
	Local cRet 		as character
	Local cParRet 	as character
	Local Nx 		as numeric
	Default uDado	:= ""
	Default cTipo 	:= ValType( uDado )
	Default cPipe 	:= ","
	Default nPos	:= 1
	Default lAllTrim:= .F.	

	cRet := ""

	If cTipo == "A" 
		
		For Nx := 1 To Len( uDado )
			cParRet := AllToChar( uDado[Nx][nPos] )
			If lAllTrim
				cParRet := AllTrim( cParRet )
			EndIf
			cRet += "'" + cParRet + "'"
			If Nx < Len( uDado )
				cRet += ","
			EndIf
		Next
		cRet := "("+cRet+")"
	ElseIf cTipo == "C"
		cRet := FormatIn( uDado, cPipe )
	EndIf

Return( cRet )

/*
Vazio = Aguardando validação do TAF.
// Delete
0 = Registro validado pelo TAF - Aguardando transmissão ao Governo.
1 = Registro com inconsistências encontradas pelo TAF - Não será enviado ao Governo.
3 = Registro com inconsistências retornadas pelo Governo.
--Se tiver protocolo anterior, deve restaurar

// Aguarde
2 = Registro já transmitido ao Governo, aguardando retorno.
6 = Exclusão transmitida ao Governo, aguardando retorno.

// Gera Exclusão
4 = Registro transmitido ao Governo com retorno consistente.
7 = Exclusão transmitida ao Governo com retorno consistente.

*/

//-------------------------------------------------------------------
/*/{Protheus.doc} MyGetCSS 
Função responsavel por retornar o CSS do objeto passado por 
parametro de acordo com o tema setado
Referencia à função SmallAppGetCSS()

@param Id do css do objeto para retorno do CSS  

@return CSS do componente passado por parametro

@author  Roberto Souza
@since   14/03/2018
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MyGetCSS( cCSS )

	Local cRet as character

	cRet := ""

	Do Case
		Case cCSS == "STYLE0001"
			If GetRemoteType() == 5
				cRet := "input { color: #004b78; "+;
								" border-style: solid; "+;
								" border-width: 2px } "
			Else
				cRet := "QLineEdit {	color: #ffffff } "+;
						"QLineEdit {			border-style: solid } "+;
						"QLineEdit {			border-image: url(rpo:TafSmallApp_DarkBorderBlk.png) 6 6 6 6 stretch }"+;		
						"QLineEdit {			border-width: 6px }"+;
						"QLineEdit:hover { 		color: #ffffff } "+;
						"QLineEdit:hover { 		border-style: solid } "+;
						"QLineEdit:hover {		border-image: url(rpo:TafSmallApp_DarkBorderBlkOver.png) 6 6 6 6 stretch }"+;		
						"QLineEdit:hover {		border-width: 6px }"+;
						"QLineEdit:focus { 		color: #ffffff } "+;
						"QLineEdit:focus { 		border-style: solid } "+;
						"QLineEdit:focus {		border-image: url(rpo:TafSmallApp_DarkBorderBlkFocus.png) 6 6 6 6 stretch }"+;		
						"QLineEdit:focus {		border-width: 6px }"  
			EndIf 
			
		Case cCSS == "STYLE0002"
			If GetRemoteType() == 5
				cRet := "img { display:none; } "+;
						"input { border-width: 1px; "+;
							"border-style: solid; "+; 
							"border-color: #ced7de; "+;
							"border-radius: 5px 5px 5px 5px; "+;
							"background-color: #f7f7ff; "+;
							"background-image: url(rpo:button_2.png); "+;
							"color: #4e6195 }"
			Else
				cRet := "QPushButton {	color: #4e6195 } "+;
						"QPushButton { 			border-style: solid } "+;                           	
						"QPushButton {			border-image: url(rpo:TafSmallApp_DarkBorderBl.png) 9 9 9 9 stretch }"+;		
						"QPushButton {			border-width: 9px }"+;
						"QPushButton:hover { 	color: #000000 } "+;
						"QPushButton:hover { 	border-style: solid } "+;
						"QPushButton:hover {	border-image: url(rpo:TafSmallApp_DarkBorderBlFocus.png) 9 9 9 9 stretch }"+;		
						"QPushButton:hover {	border-width: 9px }"+;
						"QPushButton:focus { 	color: #000000 } "+;
						"QPushButton:focus { 	border-style: solid } "+;
						"QPushButton:focus {	border-image: url(rpo:TafSmallApp_DarkBorderBlFocus.png) 9 9 9 9 stretch }"+;		
						"QPushButton:focus {	border-width: 9px }"+;
						"QPushButton:pressed { 	color: #000000 } "+;
						"QPushButton:pressed { 	border-style: solid } "+;
						"QPushButton:pressed {	border-image: url(rpo:TafSmallApp_DarkBorderBlFocus.png) 9 9 9 9 stretch }"+;		
						"QPushButton:pressed {	border-width: 9px }" 
			EndIf
			
		Case cCSS == "STYLE_COMBOBOX"
			If GetRemoteType() == 5
				cRet := "{ border-width: 2px; "+;
							"border-style: solid; "+; 
							"border-color: #e6e6e6; "+;
							"border-radius: 5px 5px 5px 5px; "+;
							"background-repeat: repeat-y; "+;
							"background-image: url(rpo:TafSmallApp_SetaScroll.png); "+;
							"background-position: right; "+;
							"color: #000000; "+;
							"height: 26px }"
						
			Else
				cRet := "QComboBox{color:#000000;"+;
								" border-style:solid;"+;
								" border-width:9px;"+;
								" background-position:right;"+;
								" min-height:12px;"+;
								" padding-right:5px;"+;
								" border-image:url(rpo:cssComBobox.png) 9 9 17 9 stretch;}"+;
						"QComboBox::down-arrow{image:url(rpo:TafSmallApp_SetaScroll.png);}"+;
						"QComboBox:content{border-image:url(rpo:cssComBobox.png) 9 9 9 9 stretch}"+;
						"QComboBox::down-arrow:on{top:1px;left: 1px;}"+;
						"QComboBox::drop-down{subcontrol-origin:padding;"+;
								" subcontrol-position:top right;"+;
								" width:15px;"+;
								" border-left-width:1px;"+;
								" border-left-color:darkgray;"+;
								" border-left-style:solid;"+;
								" border-top-right-radius:3px;"+;
								" border-bottom-right-radius:3px;}"+;
						"QComboBox QListView{background-color:#fff;}" 
			EndIf  
			
		Case cCSS == "STYLE_BTN_COMFIRM"
			If GetRemoteType() == 5
				cRet := "img { display:none; } "+;
						"input { border-width: 1px; "+;
								"border-style: solid; "+; 
								"border-color: #aeaeae; "+;
								"border-radius: 5px 5px 5px 5px; "+;
								"color: #000000; "+;
								"background-image: url(rpo:button_confirm.png) }"
						
			Else
				cRet := "QPushButton {			color: #000000 } "+;
						"QPushButton { 			border-style: solid } "+;                           	
						"QPushButton {			border-image: url(rpo:TafSmallApp_cssBtnConfirm.png) 10 10 10 10 stretch }"+;		
						"QPushButton {			border-width: 10px }"+;
						"QPushButton:hover { 	color: #000000 } "+;
						"QPushButton:hover {	border-style: solid } "+;                           	
						"QPushButton:hover {	border-image: url(rpo:TafSmallApp_cssBtnConfirm.png) 10 10 10 10 stretch }"+;		
						"QPushButton:hover {	border-width: 10px }"+;
						"QPushButton:focus { 	color: #000000 } "+;
						"QPushButton:focus { 	border-style: solid } "+;
						"QPushButton:focus {	border-image: url(rpo:TafSmallApp_cssBtnConfirm.png) 10 10 10 10 stretch }"+;		
						"QPushButton:focus {	border-width: 10px }"
			EndIf    
			
		Case cCSS == "STYLE_BTN"
			If GetRemoteType() == 5
				cRet := "input { color: #FFFFFF; "+;
								"background-image: url(rpo:button_back3.png) }"  
								
			Else
				cRet := "QPushButton {			color: #FFFFFF } "+;
						"QPushButton { 			padding-top: 2px } "+;
						"QPushButton { 			border-style: solid } "+;                           	
						"QPushButton {			border-image: url(rpo:TafSmallApp_cssBtn.png) 15 15 15 15 stretch }"+;		
						"QPushButton {			border-width: 15px }"+;
						"QPushButton:hover { 	color: #FFFFFF } "+;
						"QPushButton:hover {	border-style: solid } "+;                           	
						"QPushButton:hover {	border-image: url(rpo:TafSmallApp_cssBtnOver.png) 15 15 15 15 stretch }"+;		
						"QPushButton:hover {	border-width: 15px }"+;
						"QPushButton:focus { 	color: #FFFFFF } "+;
						"QPushButton:focus { 	border-style: solid } "+;
						"QPushButton:focus {	border-image: url(rpo:TafSmallApp_cssBtnClick.png) 15 15 15 15 stretch }"+;		
						"QPushButton:focus {	border-width: 15px }"
			EndIf 
			
		Case cCSS == "STYLE_SUBMENU_BTN"
			If GetRemoteType() == 5
				cRet := "input { color: #264162; "+;
								"background-image: url(rpo:TafSmallApp_bg_submenu.png) }"  
								
			Else
				cRet := "QPushButton {			color: #264162 }"+;
						"QPushButton {			border-image: url(rpo:TafSmallApp_bg_submenu.png) stretch } "+;
						"QPushButton:hover {	text-decoration: underline }"
			EndIf		
			
		Case cCSS == "STYLE_BTN_CLOSE"
			If GetRemoteType() == 5
				cRet := "input { color: #FFFFFF; "+;
								"background-image: url(rpo:button_back3.png) }"
								
			Else
						
				cRet := "QPushButton {			color: #FFFFFF } "+;
						"QPushButton { 			padding-top: 2px } "+;
						"QPushButton { 			border-style: solid } "+;                           	
						"QPushButton {			border-image: url(rpo:TafSmallApp_cssGet.png) 15 15 15 15 stretch }"+;		
						"QPushButton {			border-width: 15px }"+;
						"QPushButton:hover { 	color: #FFFFFF } "+;
						"QPushButton:hover {	border-style: solid } "+;                           	
						"QPushButton:hover {	border-image: url(rpo:TafSmallApp_cssBtnOver.png) 15 15 15 15 stretch }"+;		
						"QPushButton:hover {	border-width: 15px }"+;
						"QPushButton:focus { 	color: #FFFFFF } "+;
						"QPushButton:focus { 	border-style: solid } "+;
						"QPushButton:focus {	border-image: url(rpo:TafSmallApp_cssBtnClick.png) 15 15 15 15 stretch }"+;		
						"QPushButton:focus {	border-width: 15px }"

			EndIf  
			
		Case cCSS == "GENERAL_PANEL"
			If GetRemoteType() == 5
				cRet := "input {  border-style: solid; "+;
								" border-width: 0px } "
			EndIf  
			
		Case cCSS == "SMALL_DROPDOWN_BUTTON"

				cRet := "QPushButton {			color: #000000 } "+;
								"QPushButton { 			border-style: solid } "+;                           	
								"QPushButton {			border-image: url(rpo:TafSmallApp_cssBtnConfirm.png) 10 10 10 10 stretch }"+;		
								"QPushButton {			border-width: 10px }"+;
								"QPushButton:hover { 	color: #000000 } "+;
								"QPushButton:hover {	border-style: solid } "+;                           	
								"QPushButton:hover {	border-image: url(rpo:TafSmallApp_cssBtnConfirm.png) 10 10 10 10 stretch }"+;		
								"QPushButton:hover {	border-width: 10px }"+;
								"QPushButton:focus { 	color: #000000 } "+;
								"QPushButton:focus { 	border-style: solid } "+;
								"QPushButton:focus {	border-image: url(rpo:TafSmallApp_cssBtnConfirm.png) 10 10 10 10 stretch }"+;		
								"QPushButton:focus {	border-width: 10px }"+;
							"QPushButton:menu-indicator{ image:url(rpo:small_dropdown_seta.png); "+;
							"    subcontrol-position:right; "+;
							"    subcontrol-origin:padding; "+;
							"    left:-2px; }"
			
		Case cCSS == "SMALL_DROPDOWN_BUTTON_MENU"

				cRet := "QMenu { border-style: none;background-color: #f3f3f3; }"+;
							"QMenu::item:selected{color: #000000;text-decoration: underline;}"+;
							"QMenu::item { background-color:transparent; padding: 2px 6px 2px 6px;}"					
			
		OtherWise
			cRet := ""
	EndCase

Return( cRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} RetSt2050
Retorna o status de apuração para os eventos R-2050
@author anieli.rodrigues
@since 27/03/2018
@version 1.0 

@aParam	

@return aRet
/*/
//-------------------------------------------------------------------
Static Function RetSt2050(aFiliais, cPeriodo, cEvento , lIdProc)

	Local aSelFils	as array
	Local cAliasST	as character
	Local cQuery	as character
	Local nTotOK	as numeric
	Local nTotNo	as numeric
	
	Default lIdProc := .T.
	
	aSelFils 	:= ValidFils(aFiliais)
	cAliasST	:= GetNextAlias()
	cPeriodo 	:= Right(cPeriodo,4)+Left(cPeriodo,2)
	cQuery		:= "%" + Qury2050(cPeriodo, .F., lIdProc, aSelFils) + "%"
	nTotOK		:= 0
	nTotNo		:= 0
	
	BeginSql Alias cAliasST
		SELECT
		%EXP:cQuery%	
	EndSql

	DbSelectArea(cAliasST)
	(cAliasST)->(DbGoTop())
	While (cAliasST)->(!Eof())
		nTotOK += (cAliasST)->TOTAL
		(cAliasST)->(DbSkip())
	EndDo 
	(cAliasST)->(DbCloseArea())
Return( nTotOK )

//-------------------------------------------------------------------
/*/{Protheus.doc} RetSt2060
Retorna o status de apuração para os eventos R-2060
@author Denis Souza
@since 29/03/2018
@version 1.0 

@aParam	

@return aRet
/*/
//-------------------------------------------------------------------
Static Function RetSt2060(aFiliais, cPeriodo, cEvento , lIdProc)

	Local aSelFils	as array
	Local cAliasST	as character
	Local cQuery	as character
	Local nTotOK	as numeric
	Local alPosQry	As Array
	
	Default lIdProc := .T.
	
	cQuery		:= ""
	aSelFils 	:= ValidFils(aFiliais)
	cAliasST	:= GetNextAlias()
	cPeriodo 	:= Right(cPeriodo,4)+Left(cPeriodo,2)
	nTotOK		:= 0
	
	alPosQry 	:= Qury2060(cPeriodo, .F., lIdProc, aSelFils)

	If Len(alPosQry) >= 1
		cQuery := "%" + alPosQry[1][1] + "%"

		BeginSql Alias cAliasST
			SELECT
			%EXP:cQuery%	
		EndSql
	
		DbSelectArea(cAliasST)
		(cAliasST)->(DbGoTop())
		While (cAliasST)->(!Eof())
			nTotOK += (cAliasST)->TOTAL
			(cAliasST)->(DbSkip())
		EndDo 
		(cAliasST)->(DbCloseArea())			
	EndIf

Return( nTotOK )


//-------------------------------------------------------------------
/*/{Protheus.doc} RetSt3010
Retorna o status de apuração para os eventos R-3010
@author Roberto Souza
@since 10/04/2018
@version 1.0 

@aParam	

@return aRet
/*/
//-------------------------------------------------------------------
Static Function RetSt3010(aFiliais, cPeriodo, cEvento , lIdProc)

	Local aSelFils	as array
	Local cAliasST	as character
	Local cQuery	as character
	Local nTotOK	as numeric
	Local alPosQry	As Array
	
	Default lIdProc := .T.
	
	cQuery		:= ""
	aSelFils 	:= ValidFils(aFiliais)
	cAliasST	:= GetNextAlias()
	cPeriodo 	:= Right(cPeriodo,4)+Left(cPeriodo,2)
	nTotOK		:= 0
	
	alPosQry 	:= Qury3010(cPeriodo, .F., lIdProc, aSelFils)

	If Len(alPosQry) >= 1
		cQuery := "%" + alPosQry[1][1] + "%"

		BeginSql Alias cAliasST
			SELECT
			%EXP:cQuery%	
		EndSql
	
		DbSelectArea(cAliasST)
		(cAliasST)->(DbGoTop())
		While (cAliasST)->(!Eof())
			nTotOK += (cAliasST)->TOTAL
			(cAliasST)->(DbSkip())
		EndDo 
		(cAliasST)->(DbCloseArea())			
	EndIf

Return( nTotOK )
//-------------------------------------------------------------------
/*/{Protheus.doc} RetStRecAD
Retorna o status de apuração para os eventos R-2030/R-2040 - Recursos Recebidos/Repassados para Associação Desportiva
@author anieli.rodrigues
@since 02/04/2018
@version 1.0 

@aParam	

@return aRet
/*/
//-------------------------------------------------------------------
Static Function RetStRecAD(aFiliais, cPeriodo, cEvento , lIdProc)

	Local aSelFils	as array
	Local cAliasST	as character
	Local cQuery	as character
	Local nTotOK	as numeric
	Local nTotNo	as numeric
	
	Default lIdProc := .T.
	
	aSelFils 	:= ValidFils(aFiliais)
	cAliasST	:= GetNextAlias()
	cPeriodo 	:= Right(cPeriodo,4)+Left(cPeriodo,2)
	cQuery		:= "%" + QryApRecAd(cPeriodo, .F., lIdProc, aSelFils, cEvento) + "%"
	nTotOK		:= 0
	nTotNo		:= 0
	
	BeginSql Alias cAliasST
		SELECT
		%EXP:cQuery%	
	EndSql

	DbSelectArea(cAliasST)
	(cAliasST)->(DbGoTop())
	While (cAliasST)->(!Eof())
		nTotOK += (cAliasST)->TOTAL
		(cAliasST)->(DbSkip())
	EndDo 
	(cAliasST)->(DbCloseArea())
Return( nTotOK )


//-------------------------------------------------------------------
/*/{Protheus.doc} TafEvRStat
Retorna o status de transmissão para os eventos
@author Roberto Souza
@since 13/04/2018
@version 1.0 

@aParam	

@return aRet
/*/
//-------------------------------------------------------------------
Function TafEvRStat( aFiliais, cPeriodo, cEvento , cStat )
	Local cStat 	as character
	Local cTab	 	as character
	Local cTabDB	as character
	Local cFils		as character
	Local cFilTab	as character
	Local nPosEvt	as numeric
	Local nRegAll	as numeric
	Local nRegAut	as numeric	
	Local lOkEvt	as logical
	Local aRet		as array

	Default cEvento		:= ""
	Default cPeriodo	:= ""
	Default	cStat		:= ""
	
	cPeriodo	:= StrTran(StrTran(cPeriodo,"-",""),"/","")
	cStat 		:= ""
	aRotReinf 	:= Iif( Type( "aRotReinf" ) == "U", TafRotinas(,,,5) , aRotReinf  )	
	nPosEvt 	:= aScan( aRotReinf, {|x| AllTrim(x[04]) == cEvento })
	lOkEvt		:= cEvento $ "R-2010|R-2020|R-2030|R-2040|R-2050|R-2060|R-2070"
	aRet 		:= {}
	nRegAll		:= 0
	nRegAut		:= 0

	If nPosEvt > 0 .And. lOkEvt 

		cTab 	:= GetNextAlias()
		cTabDB	:= aRotReinf[nPosEvt][03]
		cCpoPer	:= cTabDB+"_PERAPU"
		cCpoStat:= "%"+cTabDB+"_STATUS"+"%"
		cWhere 	:= "% "+cTabDB+"_ATIVO ='1'"

		cFils 		:= TafRetIn( ValidFils( aFiliais ) ,,"A", .F., 2 )
		cFilTab		:= xFilial( cFilTab )

		If TafColumnPos( cCpoPer ) .And. !Empty( cPeriodo )
			cWhere 	+= " AND "+cCpoPer+" = '"+cPeriodo+"'"
		EndIf
		If !Empty(cFilTab)
			cWhere	+= " AND "+cTabDB+"_FILIAL IN " + cFils + " "
		EndIf
		cWhere 	+= "%"

		cTabDB	:= "%"+RetSqlName(cTabDB)+"%" 
		BeginSql Alias cTab
			SELECT %Exp:cCpoStat% STATUS,
				COUNT(*) TOTAL
			FROM %Exp:cTabDB%
			WHERE %notdel% AND %Exp:cWhere%
			GROUP BY %Exp:cCpoStat%
		EndSql
		
		DbSelectArea( cTab )

		If (cTab)->(!Eof())
			While (cTab)->(!Eof())
				cDescStat := TAF421Sts( (cTab)->STATUS )
				AADD( aRet ,{	(cTab)->TOTAL	,;
								(cTab)->STATUS	,; 
								cDescStat })	
				nRegAll += (cTab)->TOTAL
				If (cTab)->STATUS == "4"
					nRegAut := (cTab)->TOTAL
				EndIf	
				(cTab)->(DbSkip())
			EndDo
		EndIf 

		If nRegAll > 0 
			If nRegAll == nRegAut
				cStat := "4" // Autorizado
			ElseIf nRegAll > nRegAut
				
				If nRegAut > 0
					cStat := "6"
				Else	
					cStat := "3" // Parcialmente ## Mudar aqui se incrementar os Status
				EndIf
			EndIf
		Else 
			cStat := "1"
		EndIf 
		/*
		_STATUS = " " "AGUARDANDO PROCESSAMENTO"
		_STATUS = "0" "VÁLIDO"
		_STATUS = "1" "INVÁLIDO"
		_STATUS = "2" "TRANSMITIDO (AGUARDANDO RETORNO)"
		_STATUS = "3" "TRANSMITIDO INVÁLIDO"
		_STATUS = "4" "TRANSMITIDO VÁLIDO"
		_STATUS = "6" "PENDENTE DE EXCLUSÃO"
		_STATUS = "7" "EXCLUSÃO EFETIVADA"
		*/
	EndIf

Return( aRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} OpenReinf
Abre o navegador padrão com a página sobre o TAF REINF
@author Leonardo Kichitaro
@since 16/04/2018
@version 12.1.17
/*/
//-------------------------------------------------------------------
Static Function OpenReinf()
	
	cURL := "http://tdn.totvs.com/x/CUKIF" //Incluir o link para a pagina do REINF
	
	shellExecute("Open", cURL, "", "", 1 )
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} GoToLink
Abre um link no navegador
@author Roberto Souza
@since 16/04/2018
@version 12.1.17
/*/
//-------------------------------------------------------------------
Static Function GoToLink( cUrl , oFather )
	ShellExecute("Open", cURL, "", "", 1 )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} xAtuCabec
Atualiza os cabeçalhos de acordo com as informações alteradas
@author Roberto Souza
@since 16/04/2018
@version 12.1.17
/*/
//-------------------------------------------------------------------
Static Function xAtuCabec( oMain )

	Local aAmbR			as array
	Local cVerReinf		as character
	Local cAmbReinf		as character
	Local cSp			as character
	Local cCadastro 	as character
	Local lValid		as logical
	SuperGetMv()

	aAmbR		:= {"1 - Produção","2 - Pré Produção - Dados reais","3 - Pré Produção - dados fictícios"}
	cVerReinf	:= StrTran( SuperGetMv('MV_TAFVLRE',.F.,"1_03_02") , "_","." )
	cAmbReinf	:= Left(GetNewPar( "MV_TAFAMBR", "2" ),1)	
	nAmbR		:= aScan( aAmbr,{|x| Left(x,1) == cAmbReinf })
	cAmbReinf	:= aAmbR[nAmbR]
	cSp			:= Space( aFullSize[04] / 65 )
	lValid		:= Left(GetNewPar( "MV_TAFRVLD", "N" ),1) == "S"
	cCadastro 	:= STR0001 + cSp + " - " + cSp + "Versão: "+cVerReinf + cSp + " - "+ cSp + "Ambiente: "+cAmbReinf + cSp + " - "+ cSp + "Pré-Validação: "+IIf( lValid, "Ativa", "Inativa")
	
	oMain:cCaption		:= 	cCadastro
	
Return



//-------------------------------------------------------------------
/*/{Protheus.doc} ReinfRules
Regras comuns para validação dos registros de apuração conforme as regras do manual da Reinf.
Obs. Deve-se tratar aqui apenas as regras formais e/ou comuns aos eventos.
Regras específicas deve-se tratar na apuração.

@author Roberto Souza
@since 04/05/2018
@version 12.1.17
/*/
//-------------------------------------------------------------------
Function ReinfRules( cAlias, cRegra, aLogErro, aDadosUtil, cAliasPai, lErro )
	Local cLogErro			as character
	Local cIdReg			as character

	Default aLogErro		:=	{}
	Default aDadosUtil		:=	{}
	Default cAliasPai		:=	""
	Default lErro			:= .F.

	cLogErro	:= ""
	cIdReg 		:= ""

	If Empty( cAliasPai )
		cAliasPai := cAlias 
	EndiF
	
	DbSelectArea( cAlias )

	If cRegra == "REGRA_INFO_PERIODO_CONFLITANTE"
		/*---------------------------------------------------------------------------------------------
		Em caso de {inclusao} ou {alteracao}, não pode haver outro registro cujo período seja
		conflitante com a inclusão ou alteração.
		-----------------------------------------------------------------------------------------------*/		
		If aDadosUtil[1][3] $ "IA"
			cAliasV := GetNextAlias()
			cIdReg	:= aDadosUtil[1][1]
			cDtIni	:= aDadosUtil[1][2]

			BeginSql ALIAS cAliasV
				SELECT * FROM %Table:T9U% T9U
					WHERE T9U.%notdel%
					AND T9U_ID = %Exp:cIdReg%
					AND T9U_ATIVO = '1'
					AND T9U_DTINI <> %Exp:cDtIni% 
			EndSql
			
			If (cAliasV)->(!EoF())
				AADD(aLogErro,{ "T9U_DTINI","Em caso de {inclusao} ou {alteracao}, não pode haver outro registro cujo período seja conflitante com a inclusão ou alteração.", "T9U", nRecno }) 
				cLogErro += "REGRA_INFO_PERIODO_CONFLITANTE" +CRLF+"Em caso de {inclusao} ou {alteracao}, não pode haver outro registro cujo período seja conflitante com a inclusão ou alteração."+CRLF
			EndIf
		EndIf
	ElseIf cRegra == "REGRA_EXISTE_INFO_CONTRIBUINTE"

		/*---------------------------------------------------------------------------------------------
		//O evento somente pode ser recepcionado se existir evento de informações cadastrais do 
		//contribuinte vigente para a data do evento, ou seja, a data do evento (ou período de apuração, 
		//no caso de evento periódico) deve estar compreendida entre o {iniValid} e {fimValid} do evento 
		//de informações do contribuinte.
		-----------------------------------------------------------------------------------------------*/		
		//aDadosUtil[1,1] - cId 
		//aDadosUtil[1,2] - cPeriodo

		T9U->(DbSetOrder(3)) //T9U_FILIAL, T9U_ID, T9U_ATIVO

		If T9U->( MsSeek( xFilial('T9U') + aDadosUtil[1,1] + '1' ) )

			If ( aDadosUtil[1,2] < T9U->T9U_DTINI ) .Or. Iif( !Empty(T9U->T9U_DTFIN),  aDadosUtil[1,2] > T9U->T9U_DTFIN , .F. ) 
				aAdd(aLogErro,{ "T9U_ID", "O período de validade de informações cadastrais do contribuinte não está de acordo com o período do evento, ou seja, o período do evento deve estar compreendido entre o {iniValid} e {fimValid} do evento de informações do contribuinte. Verifique o cadastro de complemento de empresa e efetue uma nova apuração do evento R-1000.", cAlias, T9U->(Recno()), cAliasPai,,"" })  //"O período de validade de informações cadastrais do contribuinte não está de acordo com o período do evento, ou seja, o período do evento deve estar compreendido entre o {iniValid} e {fimValid} do evento de informações do contribuinte. Verifique o cadastro de complemento de empresa e efetue uma nova apuração do evento R-1000."
				cLogErro += "Regra : "+cRegra + CRLF
				cLogErro += "Campo : "+"C1E_ID" + CRLF	
				cLogErro += "O período de validade de informações cadastrais do contribuinte não está de acordo com o período do evento, ou seja, o período do evento deve estar compreendido entre o {iniValid} e {fimValid} do evento de informações do contribuinte. Verifique o cadastro de complemento de empresa e efetue uma nova apuração do evento R-1000."+CRLF
			EndIf
		Else
			aAdd(aLogErro,{ "T9U_ID", "Não foi localizado evento de informações cadastrais do contribuinte, verifique o cadastro de complemento de empresa e efetue a apuração do evento R-1000.", cAlias, T9U->(Recno()), cAliasPai,,"" })  //"Não foi localizado evento de informações cadastrais do contribuinte, verifique o cadastro de complemento de empresa e efetue a apuração do evento R-1000."
			cLogErro += "Regra : "+cRegra + CRLF
			cLogErro += "Campo : "+"C1E_ID" + CRLF				
			cLogErro += "Não foi localizado evento de informações cadastrais do contribuinte, verifique o cadastro de complemento de empresa e efetue a apuração do evento R-1000."

		Endif 		

	ElseIf cRegra == "REGRA_TAF_EXISTE_PROCESSO" 	
		//aDadosUtil[1,1] - cFilial 
		//aDadosUtil[1,2] - cNumProc
		//aDadosUtil[1,3] - cCodSus

		T9V->(DbSetOrder(5)) //T9V_FILIAL, T9V_ID, T9V_ATIVO, R_E_C_N_O_, D_E_L_E_T_
		T9X->(DbSetOrder(1)) //T9X_FILIAL, T9X_ID, T9X_VERSAO, T9X_CODSUS, R_E_C_N_O_, D_E_L_E_T_
		If !T9V->(MsSeek(aDadosUtil[1,1] + aDadosUtil[1,2] +'1'))
			aAdd(aLogErro,{ "T9U_ID", "O processo deve existir na tabela de PROCESSOS. Verifique o cadastro de Processos Referenciados e efetue a apuração do evento R-1070.", cAlias, T9v->(Recno()), cAliasPai,,"" })
			cLogErro += "O processo deve existir na tabela de PROCESSOS. Verifique o cadastro de Processos Referenciados e efetue a apuração do evento R-1070."
		Else
			If !T9X->(MsSeek(T9V->T9V_FILIAL + T9V->T9V_ID + T9V->T9V_VERSAO + aDadosUtil[1,3]))
				aAdd(aLogErro,{ "T9X_ID", "A suspensão deve constar na tabela de processos (R-1070 - campo {codSusp}), vinculado ao número do processo informado em {nrProcRetPrinc}. Verifique o cadastro de Processos Referenciados e efetue a apuração do evento R-1070.", cAlias, T9U->(Recno()), cAliasPai,,"" })
				cLogErro += "A suspensão deve constar na tabela de processos (R-1070 - campo {codSusp}), vinculado ao número do processo informado em {nrProcRetPrinc}. Verifique o cadastro de Processos Referenciados e efetue a apuração do evento R-1070."
			EndIf
		Endif 		

	ElseIf cRegra == "REGRA_TAF_DTINI_EVENTO"
	/*	Preencher com o mês e ano de início da validade das informações prestadas no evento, no formato AAAA-MM. Validação: Deve ser uma data válida, igual ou posterior à data inicial de implantação da EFD-Reinf, no formato AAAA-MM.*/
		//aDadosUtil[1][1] - cId 
		//aDadosUtil[1][2] - cDtIni
		//aDadosUtil[1][3] - cDtFim
		//aDadosUtil[1][4] - cEmail
		//aDadosUtil[1][5] - cDDDFone
		//aDadosUtil[1][6] - cFone
		//aDadosUtil[1][7] - cDDDCel
		//aDadosUtil[1][8] - cCel
		//Valida apenas se o campo está vazio pois o inicio de apuração e o campo do contribuinte é o mesmo campo
		If Empty( aDadosUtil[1][2] )
			aAdd(aLogErro,{ "C1E_INIPER", "Preencher com o mês e ano de início da validade das informações prestadas no evento, no formato AAAA-MM. Validação: Deve ser uma data válida, igual ou posterior à data inicial de implantação da EFD-Reinf, no formato AAAA-MM.", cAlias, C1E->(Recno()), cAliasPai,,"" }) 
			cLogErro += "Regra : "+cRegra + CRLF
			cLogErro += "Campo : "+"C1E_INIPER" + CRLF
			cLogErro += "Preencher com o mês e ano de início da validade das informações prestadas no evento, no formato AAAA-MM. Validação: Deve ser uma data válida, igual ou posterior à data inicial de implantação da EFD-Reinf, no formato AAAA-MM."+CRLF			
		EndIf

	ElseIf cRegra == "REGRA_TAF_DTFIM_EVENTO"
	/* Preencher com o mês e ano de término da validade das informações, se houver. Validação: Se informado, deve estar no formato AAAA-MM e ser um período igual ou posterior a {iniValid} */
		If !Empty( aDadosUtil[1][3] ) .And. aDadosUtil[1][2] > aDadosUtil[1][3]
			aAdd(aLogErro,{ "C1E_FINPER", "Preencher com o mês e ano de término da validade das informações, se houver. Validação: Se informado, deve estar no formato AAAA-MM e ser um período igual ou posterior a {iniValid} ", cAlias, C1E->(Recno()), cAliasPai,,"" }) 
			cLogErro += "Regra : "+cRegra + CRLF
			cLogErro += "Campo : "+"C1E_FINPER" + CRLF
			cLogErro += "Preencher com o mês e ano de início da validade das informações prestadas no evento, no formato AAAA-MM. Validação: Deve ser uma data válida, igual ou posterior à data inicial de implantação da EFD-Reinf, no formato AAAA-MM."+CRLF			
		EndIf


	ElseIf cRegra == "REGRA_TAF_EMAIL"
	/* Endereço eletrônico Validação: O e-mail deve possuir o caractere "@" e este não pode estar no início e/ou no final do endereço informado. Deve possuir no mínimo um caractere "." depois do @ e não pode estar no final do endereço informado. */
		cEmail := AllTrim( aDadosUtil[1][4] )

		If !xVldMail( cEmail )
			aAdd(aLogErro,{ "C1E_EMAIL", "Endereço eletrônico Validação: O e-mail deve possuir o caractere '@' e este não pode estar no início e/ou no final do endereço informado. Deve possuir no mínimo um caractere '.' depois do @ e não pode estar no final do endereço informado.", cAlias, C1E->(Recno()), cAliasPai,,"" }) 
			cLogErro += "Regra : "+cRegra + CRLF
			cLogErro += "Campo : "+"C1E_EMAIL" + CRLF		
			cLogErro += "Endereço eletrônico Validação: O e-mail deve possuir o caractere '@' e este não pode estar no início e/ou no final do endereço informado. Deve possuir no mínimo um caractere '.' depois do @ e não pode estar no final do endereço informado."+CRLF			
		EndIf

	ElseIf cRegra == "REGRA_TAF_FONE"
	/* Informar o número do telefone, com DDD. Validação: Se preenchido, deve conter apenas números com o mínimo de dez dígitos.*/
	// Informar o número do telefone, com DDD. Validação: O preenchimento é obrigatório se o campo {foneCel} não for preenchido. Se preenchido, deve conter apenas números, com o mínimo de dez dígitos.

		cDDDFone	:= AllTrim( aDadosUtil[1][5] )
		cFone 		:= AllTrim( aDadosUtil[1][6] )
		cDDDCel  	:= AllTrim( aDadosUtil[1][7] )
		cCel  		:= AllTrim( aDadosUtil[1][8] )		

		If !Empty( cDDDCel + cCel )
			If !XVldFone( cDDDCel , cCel )
				aAdd(aLogErro,{ "C1E_CELCNT", "Informar o número do telefone, com DDD. Validação: Se preenchido, deve conter apenas números com o mínimo de dez dígitos.", cAlias, C1E->(Recno()), cAliasPai,,"" }) 
				cLogErro += "Regra : "+cRegra + CRLF
				cLogErro += "Campo : "+"C1E_CELCNT" + CRLF			
				cLogErro += "Informar o número do telefone, com DDD. Validação: Se preenchido, deve conter apenas números com o mínimo de dez dígitos."+CRLF			
			ElseIf !XVldFone( cDDDFone , cFone )
				aAdd(aLogErro,{ "C1E_FONCNT", "Informar o número do telefone, com DDD. Validação: Se preenchido, deve conter apenas números com o mínimo de dez dígitos.", cAlias, C1E->(Recno()), cAliasPai,,"" }) 
				cLogErro += "Regra : "+cRegra + CRLF
				cLogErro += "Campo : "+"C1E_FONCNT" + CRLF			
				cLogErro += "Informar o número do telefone, com DDD. Validação: Se preenchido, deve conter apenas números com o mínimo de dez dígitos."+CRLF			
			EndIf
		Else
			If !XVldFone( cDDDFone , cFone )
				aAdd(aLogErro,{ "C1E_FONCNT", "Informar o número do telefone, com DDD. Validação: O preenchimento é obrigatório se o campo {foneCel} não for preenchido. Se preenchido, deve conter apenas números, com o mínimo de dez dígitos.", cAlias, C1E->(Recno()), cAliasPai,,"" }) 
				cLogErro += "Regra : "+cRegra + CRLF
				cLogErro += "Campo : "+"C1E_FONCNT" + CRLF		
				cLogErro += "Informar o número do telefone, com DDD. Validação: O preenchimento é obrigatório se o campo {foneCel} não for preenchido. Se preenchido, deve conter apenas números, com o mínimo de dez dígitos."			
			EndIf
		EndIf
	ElseIf cRegra == "REGRA_TAF_PROCESSO_NUM_VALIDO"
		/*
		NNNNNNN-DD.AAAA.J.TR.OOOO

		NNNNNNN - 7 dígitos que indicam o número de ordem de autuação do processo, no ano de autuação e na unidade jurisdicional de origem; no caso de tribunais de justiça que fizeram a opção de que trata o art. 1º, § 1.º-A, da Resolução 65/2008, o número de ordem é relativo ao tribunal de origem ao invés da unidade de origem;
		DD - 2 dígitos verificadores da integridade do número, calculados a partir de todos os demais dígitos
		AAAA - 4 dígitos indicadores do ano da autuação;
		J - 1 dígito identificador do segmento do Judiciário a que pertence o processo, sendo o dígito 1 para o Supremo Tribunal Federal, 2 para o Conselho Nacional de Justiça, 3 para o Superior Tribunal de Justiça, 4 para a Justiça Federal, 5 para a Justiça do Trabalho, 6 para a Justiça Eleitoral, 7 para a Justiça Militar da União, 8 para a Justiça dos Estados e do Distrito Federal e Territórios, e 9 para a Justiça Militar Estadual;
		TR - 2 dígitos que identificam o tribunal ou conselho do segmento do Poder Judiciário a que pertence o processo; para os tribunais superiores (STF, STJ, TST, TSE e STM) e o CNJ, o código deverá ser preenchido com zero (00), para os Conselhos da Justiça Federal e Superior da Justiça do Trabalho, deverá ser preenchido com o número 90 (noventa), para os demais tribunais, com um número identificador do tribunal;
		OOOO - 4 dígitos identificadores da unidade de origem do processo, seguindo regras diversas para cada um dos segmentos do Judiciário, à exceção dos tribunais e conselhos, que terão esses dígitos preenchidos com zero (0000); esses códigos foram fornecidos pelos tribunais e estão à disposição para consulta no sítio do CNJ.

		##### Não existem critérios e informações suficientes para se basear a validação
		*/
	EndIf

//	(cAlias)->( DBGoTo( nRecno ) )

Return( cLogErro )