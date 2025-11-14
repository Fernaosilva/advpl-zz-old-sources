#INCLUDE "JURA157.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWEVENTVIEWCONSTS.CH"

#DEFINE ID         1 // Id do Celula
#DEFINE OBJETO     2 // Objeto de Tela
#DEFINE DATADIA    3 // Data Completa da Celula
#DEFINE DIA        4 // Dia Ref. Data da Celula
#DEFINE MES        5 // Mes Ref. Data da Celula
#DEFINE ANO        6 // Ano Ref. Data da Celula
#DEFINE NSEMANO    7 // Semana do Ano Ref. Data da Celula
#DEFINE NSEMMES    8 // Semana do Mes Ref. Data da Celula
#DEFINE ATIVO      9 // É celula referente a um dia ativo
#DEFINE FOOTER    10 // É celula referente ao rodape
#DEFINE HEADER    11 // É celula referente ao Header
#DEFINE SEMANA    12 // É celula referente a semana
#DEFINE BGDefault 13 // Cod de BackGround da Celula

#DEFINE FLD_CABECALHO 11  // Cabeçaçho da Folder

#DEFINE LANCADO		1
#DEFINE FATURADO	2
#DEFINE WO			3
#DEFINE REVISADO	4

Static DEVELOPER :=	.T.

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA157
Time Sheets

@author Felipe Bonvicini Conti         
@since 17/06/09
@version 1.0
/*/
//-------------------------------------------------------------------

Function JURA157()
Local oDlg
Local oFld
local oCal
Local aSize 
Local aMeses := Array( 12, '' ) 
Local oBrwLista
Local cTrab  := GetNextAlias()
Local cQryLista := ''
Local aListaHC := {}
Local oButRSem, oGetSem, oGetAux, oButPSem, oButRLista, oGetLista, oButPLista, oTelaL
Local cIdCabecL, cIdCabB1, cIdCabDt, cIdCabB2, cIdCabRes, cIdLista, oTCabB1, oTCabDt
Local oTCabB2, oTCabRes, oTLista
Local oBar, oBtnInc, oBtnAlt, oBtnDel, oBtnCop, oBtnPas, oBtnOk, oBtnCut, oBtnCal
Local oTxtAUX
Local lCliclCancel := .F.
Local CUserLogado := ''
Local lContinua := .F.

If !lContinua
	MsgInfo(STR0063)
	Return Nil
EndIf

Private oBtnR, oBtnL, oTxtPag
Private oLista
Private dDiaLista := Date()
Private nAno := 0
Private nMes := 0
private dDomingoini
private aTSSemana := {,}
private aTSSemCod := {{},{},{},{},{},{},{}}
Private aCPC      := {'',''}
Private nQtdPag   := 1
Private nPagAtual := 1
Private INCLUI := .F.
Private ALTERA := .F.
private oTSFiltro // Precisa ser privado.

	If DEVELOPER
		SetKEY(VK_F12,{|| DEVELOPER := !DEVELOPER })
	EndIf
	SetKEY(VK_F11,{|| EventView() })
	
	cUserLogado := JurUsuario(__CUSERID)
	IF Empty(CUserLogado)
		Alert(STR0019) // "Usuário logado não esta relacionado a nenhum participante, verifique!"
		Return NIL
	EndIf
	
	aEval( aMeses, { |x,y| aMeses[y] := MesExtenso(y) } )
	
	nMes := Month( Date() )
	nAno := Year( Date() )
	dDomingoini := DomingoSem(Date())
	
	aSize := FwGetDialogSize( oMainWnd )
	
	DEFINE MSDIALOG oDlg TITLE STR0054 FROM aSize[1], aSize[2] TO aSize[3], aSize[4] OF oDlg PIXEL Style DS_MODALFRAME //"Time Sheet"
		oTCabec := tPanel():New(0,0,"",oDlg,,,,,,0,25)
		oTS     := tPanel():New(0,0,"",oDlg,,,,,,0,0)

		oTCabec:Align := CONTROL_ALIGN_TOP
		oTS:Align     := CONTROL_ALIGN_ALLCLIENT
		
		@ 6,6 FOLDER oFld OF oTS PIXEL
		oFld:Align := CONTROL_ALIGN_ALLCLIENT
	  	oFld:Hide()
		oFld:AddItem("&"+STR0020) // "Lista"
		oFld:AddItem("&"+STR0021) // "Semanal"
		oFld:AddItem("&"+STR0022) // "Mensal"

		//**********************************  Painel Filtro  ***********************************************

		oTSFiltro := TJurTSFiltro():New(cUserLogado)
		oTSFiltro:bAtuTelas := {|| AtuTelas()}
		oTSFiltro:Activate(oTS)

		//********************************  Fim Painel Filtro  ********************************************

		//************************************ Mensal ************************************************
		oTCabecMes := tPanel():New(0,0,"",oFld:aDialogs[3],,,,,,0,FLD_CABECALHO)
		oTCalenMes := tPanel():New(0,0,"",oFld:aDialogs[3],,,,,,0,0)

		oTCabecMes:Align := CONTROL_ALIGN_TOP
		oTCalenMes:Align := CONTROL_ALIGN_ALLCLIENT

		oTCabecMes:nCLRPANE := RGB(240,240,240)
	
		oCalendMes := JurCalend():New( StrZero(nMes,2), StrZero(nAno,4) )
		oCalendMes:blDblClick  := { |aInfo| DuploClick( oTCalenMes, oCalendMes, aInfo, oFld ) }
		oCalendMes:bRClicked   := { || IIF(DEVELOPER, oTSFiltro:MostraSQL(oCalendMes:GetHtml(oCalendMes:cIdActive ), "HTML"), ) }
		oCalendMes:aNomeCol    := { JurDSemana('',1), JurDSemana('',2), JurDSemana('',3), JurDSemana('',4), ;
																JurDSemana('',5), JurDSemana('',6), JurDSemana('',7), JurDSemana('',8) }
		oCalendMes:nPerHeader  := 4
		oCalendMes:nPerLine    := 14.83333333333333
		oCalendMes:nPerFooter  := 7
		oCalendMes:Activate( oTCalenMes )
		SetTextoMensal(oTCalenMes, oCalendMes)
	
		@ 10, 10  BTNBMP oButRMes Resource "LEFT3.BMP" Size 25,10 Of oTCabecMes Pixel
		oButRMes:cToolTip := STR0023 //"Retrocede Mês"
		oButRMes:bAction := { || AcaoAM("M", "-"), oCbxMes:Refresh(), SetTextoMensal(oTCalenMes, oCalendMes) }
		oButRMes:Align  := CONTROL_ALIGN_LEFT
	
		@ 15, 10 ComboBox oCbxMes Var nMes Items aMeses Size 45, 15 Of oTCabecMes Pixel
		oCbxMes:bChange  := { || nMes := oCbxMes:nAt, SetTextoMensal(oTCalenMes, oCalendMes) }
		oCbxMes:cToolTip := STR0024  // "Mês"
		oCbxMes:Align  := CONTROL_ALIGN_LEFT 
	
		@ 10, 10 BTNBMP oButPMes Resource "RIGHT2.BMP" Size 25,10 Of oTCabecMes Pixel
		oButPMes:cToolTip := STR0025 // "Avança Mês"
		oButPMes:bAction := { || AcaoAM("M", "+"), oCbxMes:Refresh(), SetTextoMensal(oTCalenMes, oCalendMes) }
		oButPMes:Align  := CONTROL_ALIGN_LEFT 
	                                        
		@ 10, 10 BTNBMP oButRAno Resource "LEFT3.BMP" Size 25,10 Of oTCabecMes Pixel
		oButRAno:cToolTip := STR0026 // "Retrocede Ano"
		oButRAno:bAction := { || AcaoAM("A", "-"), oGetAno:Refresh(), SetTextoMensal(oTCalenMes, oCalendMes) }
		oButRAno:Align  := CONTROL_ALIGN_LEFT
	
		@ 10, 10 MSGet oGetAno Var nAno Size  8, 15 Picture '9999' Pixel Of oTCabecMes  On Change SetTextoMensal(oTCalenMes, oCalendMes) HasButton
		oGetAno:Align  := CONTROL_ALIGN_LEFT
	
		@ 10, 10 BTNBMP oButPAno Resource "RIGHT2.BMP"  Size 25,10 Of oTCabecMes Pixel
		oButPAno:cToolTip := STR0027 // "Avança Ano"
		oButPAno:bAction := { || AcaoAM("A", "+"), oGetAno:Refresh(), SetTextoMensal(oTCalenMes, oCalendMes) }
		oButPAno:Align  := CONTROL_ALIGN_LEFT 
	
		//************************************ Fim Mensal ************************************************
	                                             
		//************************************   Semanal  ************************************************
		oTCabS 		 := tPanel():New(0,0,"",oFld:aDialogs[2],,,,,,0,FLD_CABECALHO)
		oTCalenSem := tPanel():New(0,0,"",oFld:aDialogs[2],,,,,,0,0)
		oTCabS:Align     := CONTROL_ALIGN_TOP
		oTCalenSem:Align := CONTROL_ALIGN_ALLCLIENT
		oTCabS:nCLRPANE  := RGB(240,240,240)

		oTCabS1 := tPanel():New(0,0,"",oTCabS,,,,,,12,0)
		oTCabS2 := tPanel():New(0,0,"",oTCabS,,,,,,40,0)
		oTCabS3 := tPanel():New(0,0,"",oTCabS,,,,,,12,0)
		oTCabS4 := tPanel():New(0,0,"",oTCabS,,,,,,0,0)

		oTCabS1:Align := CONTROL_ALIGN_LEFT
		oTCabS2:Align := CONTROL_ALIGN_LEFT
		oTCabS3:Align := CONTROL_ALIGN_LEFT
		oTCabS4:Align := CONTROL_ALIGN_ALLCLIENT

		oTCabS1:nCLRPANE := RGB(240,240,240)
		oTCabS2:nCLRPANE := RGB(240,240,240)
		oTCabS3:nCLRPANE := RGB(240,240,240)
		oTCabS4:nCLRPANE := RGB(240,240,240)

		oCalendSem := JurCalend():New( StrZero(nMes,2), StrZero(nAno,4) )
		oCalendSem:blDblClick  := { |aInfo| DblClickSem( aInfo ) }
		oCalendSem:bRClicked   := { |aInfo,oObj,nRow,nCol| DireitaSemana( oObj, nRow, nCol, oCalendSem:cIdActive, oFld:nOption, oCalendSem ) }
		oCalendSem:nClrBGOff   := RGB( 255, 255, 255 )
		oCalendSem:nClrBGWeek  := RGB( 255, 255, 255 )
		oCalendSem:lWeekColumn := .T. // Exibe ou nao a coluna de semana
		oCalendSem:lHeader 	   := .T. // Exibe ou nao o cabeçalho
		oCalendSem:lToday 	   := .F. // Exibe ou nao o dia da data atual diferenciado
		oCalendSem:lAllDay     := .F. // Exibe ou nao os dias do calendario
		oCalendSem:nPerHeader  := 13.19255
		oCalendSem:nPerLine	   := 13.19255
		oCalendSem:nPerFooter  := 7.1
		oCalendSem:lColPerDif  := .T.
		oCalendSem:nColDif		 := 1
		oCalendSem:nColPerDif  := 6
		oCalendSem:nPerColumn	 := 13.428571428571428571428571428571
		oCalendSem:Activate( oTCalenSem )
		
		@ 10, 10 BTNBMP oButRSem Resource "LEFT3.BMP" Size 25,10 Of oTCabS1 Pixel
		oButRSem:cToolTip := STR0028 // "Retrocede Semana"
		oButRSem:bAction := { || dDomingoini := DomingoSem(dDomingoini-=7), oGetSem:Refresh(), SetTextoSemanal(oCalendSem, dDomingoini) }
		oButRSem:Align  := CONTROL_ALIGN_ALLCLIENT
	
		@ 10, 10 MsGet oGetSem Var dDomingoini Size 25, 10 Pixel Of oTCabS2 On change {dDomingoini := DomingoSem(dDomingoini), oGetSem:Refresh(), ;
							  																																	 SetTextoSemanal(oCalendSem, dDomingoini) } HasButton
		oGetSem:Align  := CONTROL_ALIGN_LEFT
	
	  // oGetAux serve para receber o foco após ser escolhido a data no campo "oGetSem"
		@ 10, 10 Get oGetAux Var '' Size 0, 0 Pixel Of oTCabS2

		@ 10, 10 BTNBMP oButPSem Resource "RIGHT2.BMP"  Size 25,10 Of oTCabS3 Pixel
		oButPSem:cToolTip := STR0029 // "Avança Semana"
		oButPSem:bAction := { || dDomingoini := DomingoSem(dDomingoini+=7), oGetSem:Refresh(), SetTextoSemanal(oCalendSem, dDomingoini) }
		oButPSem:Align  := CONTROL_ALIGN_LEFT


	  // Manuseio da Página dos TSs
		@ 10, 10 BTNBMP oBtnR Resource "NEXT.PNG" Size 15,10 Of oTCabS4 Pixel
		oBtnR:cToolTip := STR0030 // "Adianta Pagina"
		oBtnR:bAction := { || nPagAtual++, oBtnL:Enable(), IIF(nPagAtual>=nQtdPag, oBtnR:Disable(),), SetTxtPag(), SetSemana(oCalendSem) }
		oBtnR:Align  := CONTROL_ALIGN_RIGHT
	  	oBtnR:Disable()
	
		@ 10, 10 BTNBMP oBtnL Resource "PREV.PNG" Size 15,10 Of oTCabS4 Pixel
		oBtnL:cToolTip := STR0031 // "Volta Pagina"
		oBtnL:bAction := { || nPagAtual--, oBtnR:Enable(), IIF( nPagAtual==1, oBtnL:Disable(),), SetTxtPag(), SetSemana(oCalendSem) }
		oBtnL:Align  := CONTROL_ALIGN_RIGHT
		oBtnL:Disable()
	  
		@ 10, 10 SAY oTxtPag Prompt '' Size 45,10 Pixel Of oTCabS4
		oTxtPag:Align := CONTROL_ALIGN_RIGHT
	  
		SetTextoSemanal(oCalendSem, dDomingoini)		
		//************************************ Fim Semanal ************************************************
	
		//************************************    Lista    ************************************************
		oTCabL  := tPanel():New(0,0,"",oFld:aDialogs[1],,,,,,0,FLD_CABECALHO)
		oTLista := tPanel():New(0,0,"",oFld:aDialogs[1],,,,,,0,0)
		oTCabL:Align  := CONTROL_ALIGN_TOP
		oTLista:Align := CONTROL_ALIGN_ALLCLIENT
		oTCabL:nCLRPANE  := RGB(240,240,240)

		oTCabB1  := tPanel():New(0,0,"",oTCabL,,,,,,12,0)
		oTCabDt  := tPanel():New(0,0,"",oTCabL,,,,,,40,0)
		oTCabB2  := tPanel():New(0,0,"",oTCabL,,,,,,12,0)
		oTCabRes := tPanel():New(0,0,"",oTCabL,,,,,,0,0)

		oTCabB1:Align  := CONTROL_ALIGN_LEFT
		oTCabDt:Align  := CONTROL_ALIGN_LEFT
		oTCabB2:Align  := CONTROL_ALIGN_LEFT
		oTCabRes:Align := CONTROL_ALIGN_ALLCLIENT

		oTCabB1:nCLRPANE  := RGB(240,240,240)
		oTCabDt:nCLRPANE  := RGB(240,240,240)
		oTCabB2:nCLRPANE  := RGB(240,240,240)
		oTCabRes:nCLRPANE := RGB(240,240,240)

			
		@ 10, 10 BTNBMP oButRLista Resource "LEFT3.BMP" Size 25,10 Of oTCabB1 Pixel
		oButRLista:cToolTip := STR0032 // "Retrocede dia"
		oButRLista:bAction  := { || dDiaLista--, AtuLista(oLista, dDiaLista)}
		oButRLista:Align    := CONTROL_ALIGN_ALLCLIENT
		
		@ 10, 10 MsGet oGetLista Var dDiaLista Size 25, 10 Pixel Of oTCabDt On Change AtuLista(oLista, dDiaLista) HasButton
		oGetLista:Align     := CONTROL_ALIGN_LEFT
	
		@ 10, 10 BTNBMP oButPLista Resource "RIGHT2.BMP"  Size 25,10 Of oTCabB2 Pixel
		oButPLista:cToolTip := STR0033 // "Avança Dia"
		oButPLista:bAction  := { || dDiaLista++, AtuLista(oLista, dDiaLista)}
		oButPLista:Align    := CONTROL_ALIGN_LEFT
	
	  	aListaHC  := Array(2)
	  	aListaHC  := ListaHead(dDiaLista)
	  	oLista := MsNewGetDados():New(000,000,000,000,0,,,,,,,,,,oTLista,aListaHC[1],aListaHC[2])
		oLista:oBrowse:Align  := CONTROL_ALIGN_ALLCLIENT
		oLista:oBrowse:blDblClick   := { || DBlClickL(oLista:aCols[oLista:NAT][1]) }
		//oLista:oBrowse:bHeaderClick := { |oBrw,nCol,aDim| Alert(nCol) }
		
		//************************************  Fim Lista  ************************************************
	  	                                                                                                     
		//**************************************  Botões  *************************************************

		Define BUTTONBAR oBar SIZE 25,25 TOP OF oTCabec
		  DEFINE BUTTON oBtnInc 	RESOURCE "ADICIONAR_001.PNG" OF oBar ACTION Incluir(oFld:nOption) TOOLTIP STR0003  // "Incluir"
		  DEFINE BUTTON oBtnAlt 	RESOURCE "ALTERA.PNG" OF oBar ACTION AlterExclu(4, oFld:nOption) TOOLTIP STR0004 // "Alterar"
		  DEFINE BUTTON oBtnDel 	RESOURCE "EXCLUIR.PNG" OF oBar ACTION AlterExclu(5, oFld:nOption) TOOLTIP STR0005 // "Excluir" 
		  DEFINE BUTTON oBtnCop 	RESOURCE "COPYUSER.PNG" OF oBar ACTION CopyCut(oCalendSem:cIdActive, oFld:nOption, 'C') TOOLTIP STR0037 // "Copiar TS"
		  DEFINE BUTTON oBtnCut 	RESOURCE "RECORTAR.PNG" OF oBar ACTION CopyCut(oCalendSem:cIdActive, oFld:nOption, 'R') TOOLTIP STR0038 // "Recortar TS"
		  DEFINE BUTTON oBtnPas 	RESOURCE "S4WB007N.PNG" OF oBar ACTION Colar(oCalendSem:cIdActive, oFld:nOption) TOOLTIP STR0039 // "Colar TS"
		  DEFINE BUTTON oBtnFiltro  RESOURCE "FILTRO.PNG" OF oBar ACTION oTSFiltro:ShowHide() TOOLTIP STR0040 // "Filtro"
		  DEFINE BUTTON oBtnCal  	RESOURCE "S4WB008N.PNG" OF oBar ACTION ApMsgInfo("Calculadora de UTs","Time Sheet") TOOLTIP STR0041 // "Calc UTs"
		  DEFINE BUTTON oBtOk   	RESOURCE "CANCEL.PNG" OF oBar ACTION (oTSFiltro:SalvaPrefs(oFld:nOption), lCliclCancel:=.T., oDlg:End()) TOOLTIP STR0042 // "Sair"

		//************************************  Fim Botões  ************************************************
	
	  oFld:bChange := { || MudaBtn(oFld:nOption, {oBtnAlt,oBtnDel,oBtnCop,oBtnCut,oBtnPas} ) }
		oFld:nOption := oTSFiltro:GetFolder()
		oFld:Show()
		
		oDlg:lEscClose := .F.
		
	ACTIVATE MSDIALOG oDlg CENTER VALID lCliclCancel

Return NIL

Static Function AtuLista(oLista, dDiaLista)
Local aHeadCol  := {,}

	aHeadCol := ListaHead(dDiaLista)
	oLista:AHEADER := aHeadCol[1]
	oLista:ACOLS   := aHeadCol[2]
	oLista:Refresh()

Return NIL

Static Function ListaHead(dDiaLista)
Local aRet  := {,}
Local aHead := {}
Local aCol  := {}
Local cTSLista := GetNextAlias()
Local cQryLista := ''
Local aArea     := GetArea()
Local nX        := 0
Local nUsado    := 0
Local nCols     := 0
Local nTipoApon := SuperGetMV( 'MV_JURTS2',, 1 )
Local cCpoApon  := ''

Default dDiaLista := Date()

	If nTipoApon == 1
		cCpoApon :=  'NUE_UTL' // 9 uts
	ElseIf nTipoApon == 2
		cCpoApon :=  "NUE_TEMPOL"//1,5 h
	ElseIf nTipoApon == 3
		cCpoApon :=  'NUE_HORAL' //"01:30" 
	EndIf

	aRet := Array(2)
	//Considerar o parâmtro de lançamento de tempo
	cQryLista += "SELECT NUE_COD, NUE_CCLIEN, NUE_CLOJA, NUE_CCASO, "
	cQryLista += "       "+cCpoApon+", NUE_DATATS, NUE_DESC, NUE.R_E_C_N_O_ NUERECNO "
	cQryLista += "  FROM " + RetSqlName('NUE') + ' NUE '
	cQryLista += " WHERE NUE_FILIAL = '" + xFilial( 'NUE' ) + "' "
	cQryLista += "   AND NUE_DATATS = '"+DToS(dDiaLista)+"' "
	cQryLista += "   AND NUE.D_E_L_E_T_ = ' ' "
	cQryLista += oTSFiltro:GetWhere()
	cQryLista += " ORDER BY NUE_DATATS"
	cQryLista := ChangeQuery( cQryLista )
	
	IIF(DEVELOPER, oTSFiltro:MostraSQL(cQryLista, "SQL - Lista"), )
	
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQryLista ) , cTSLista, .T., .F. )
	
	TcSetField( cTSLista, 'NUE_DATATS' , 'D', TamSX3('NUE_DATATS')[1], 0 )
	TcSetField( cTSLista, cCpoApon     , 'N', TamSX3(cCpoApon    )[1], TamSX3(cCpoApon)[2])
	
	dbSelectArea( 'SX3' )
	SX3->( dbSetOrder( 1 ) )
	SX3->( dbSeek( 'NUE' ) )   
	
	aStru := (cTSLista)->( dbStruct() )
	
	While !SX3->( EOF() ) .AND. SX3->X3_ARQUIVO == 'NUE'
		If X3USO( SX3->X3_USADO ) .AND. cNivel >= SX3->X3_NIVEL .and. aScan( aStru, { |aX| PadR( aX[1], 10 ) == SX3->X3_CAMPO } ) > 0
			nUsado++
			aAdd( aHead, { ;
			AllTrim( X3Titulo() ), ;  // 01 - Titulo
			SX3->X3_CAMPO      , ;    // 02 - Campo
			SX3->X3_PICTURE    , ;    // 03 - Picture
			SX3->X3_TAMANHO    , ;    // 04 - Tamanho
			SX3->X3_DECIMAL    , ;    // 05 - Decimal
			SX3->X3_VALID      , ;    // 06 - Valid
			SX3->X3_USADO      , ;    // 07 - Usado
			SX3->X3_TIPO       , ;    // 08 - Tipo
			SX3->X3_F3         , ;    // 09 - F3
			SX3->X3_CONTEXT    , ;    // 10 - Contexto
			SX3->X3_CBOX       , ;    // 11 - ComboBox
			SX3->X3_RELACAO    , ;    // 12 - Relacao
			SX3->X3_WHEN       , ;    // 13 - Alterar
			SX3->X3_VISUAL     , ;    // 14 - Visual
			SX3->X3_VLDUSER      } )  // 15 - Valid Usuario
	
		EndIf
		SX3->( dbSkip() )
	End
	
	dbSelectArea(cTSLista)
	(cTSLista)->(dbGoTop())
	
	While !Eof()
		aAdd(aCol,Array(nUsado+1))
		nCols ++
	  NUE->( dbGoTo( (cTSLista)->NUERECNO ) )
	 
		For nX := 1 To nUsado
			If ( aHead[nX][10] != "V")
				aCol[nCols][nX] := NUE->(FieldGet(FieldPos(aHead[nX][2])))
			Else
				aCol[nCols][nX] := CriaVar(aHead[nX][2],.T.)
			Endif
		Next nX
		
		aCol[nCols][nUsado+1] := .F.
		dbSelectArea(cTSLista)
		(cTSLista)->(dbSkip())
	End
	
	aRet[1] := aHead
	aRet[2] := aCol
	
	RestArea( aArea )

Return aRet

Static Function SetTextoMensal(oFld, oCalend)
Local nI
Local cTS
Local dDataDia
Local nIdFooter
Local nTipoApon   := SuperGetMV('MV_JURTS2',, 1)
Local aValoresDia := {{0,0,0,0}, {"","","",""}}
Local aValoresSem := {{0,0,0,0}, {"","","",""}}
Local aValoresMes := {{0,0,0,0}, {"","","",""}}

	oCalend:SetCalendar( oFld, nMes, nAno )
	cTS := DadosMes(oCalend:nUltMes, oCalend:nMes, oCalend:nAno)
	
	For nI := 1 To Len( oCalend:aCell )

		Do Case
		Case oCalend:aCell[nI][ATIVO]
		    dDataDia := DToC(oCalend:acell[nI][DATADIA])
		    If !(cTS)->(EOF()) .And. ( dDataDia != '  /  /  ' ) .And. ( DToC((cTS)->NUE_DATATS) = dDataDia )
		    	
		    	While DToC((cTS)->NUE_DATATS) = dDataDia
			  		aValoresDia[1][LANCADO] += (cTS)->VALOR //Lançado
			  		If (cTS)->NW0_SITUAC == "2" // Faturado
			  			aValoresDia[1][FATURADO] += (cTS)->VALOR
		  			EndIF
			  		If (cTS)->NW0_SITUAC == "3" // Wo
			  			aValoresDia[1][WO] += (cTS)->VALOR
			  		EndIf
			  		If (cTS)->NUE_REVISA = "1" // NUE_REVISA = 1=SIM;2=NAO
			  			aValoresDia[1][REVISADO] += (cTS)->VALOR
			  		EndIF
					(cTS)->(dbSkip())
			  	End

				aValoresDia := SetCValores(nTipoApon, aValoresDia)
				oCalend:SetInfo( oCalend:aCell[nI][ID], IIf( (aValoresDia[2][LANCADO] != ''), aValoresDia[2][LANCADO], '*' ), "", .T., ;
													 	GetHtml(aValoresDia[2]) )
				aValoresSem[1][LANCADO]  += aValoresDia[1][LANCADO]
				aValoresSem[1][FATURADO] += aValoresDia[1][FATURADO]
				aValoresSem[1][WO]       += aValoresDia[1][WO]
				aValoresSem[1][REVISADO] += aValoresDia[1][REVISADO]
				aValoresDia[1] := {0,0,0,0}
				aValoresDia[2] := {"","","",""}
		    else	
				oCalend:SetInfo( oCalend:aCell[nI][ID], '' )
			endIf
	
		Case oCalend:aCell[nI][SEMANA]
			If aValoresSem[1][LANCADO] > 0 // Existe ao menos 1 lançamento.
				oCalend:SetBgColor(oCalend:aCell[nI][ID], RGB( 255, 255, 255 ))
			  	aValoresSem := SetCValores(nTipoApon, aValoresSem)
			    oCalend:SetInfo( oCalend:aCell[nI][ID], "<BR>"+GetHtml(aValoresSem[2])+"</BR>", '', .T.)
			    aValoresMes[1][LANCADO]  += aValoresSem[1][LANCADO]
			    aValoresMes[1][FATURADO] += aValoresSem[1][FATURADO]
			    aValoresMes[1][WO] 		 += aValoresSem[1][WO]
			    aValoresMes[1][REVISADO] += aValoresSem[1][REVISADO]
			else                                          
				oCalend:SetBgColor(oCalend:aCell[nI][ID], RGB( 128, 128, 128 ))
				oCalend:SetInfo( oCalend:aCell[nI][ID], '' )
			endIf

		    aValoresSem[1] := {0,0,0,0}
		    aValoresSem[2] := {"","","",""}

		Case oCalend:aCell[nI][FOOTER]
	    	nIdFooter := nI
	  EndCase
		
	Next
	
  	aValoresMes := SetCValores(nTipoApon, aValoresMes)
	oCalend:SetInfo( oCalend:aCell[nIdFooter][ID], "<B>"+STR0062+" "+GetHtmlFoot(aValoresMes[2]), "", .T. ) // "Totais:"

	(cTS)->( dbCloseArea() )

Return NIL

Static Function SetCValores(nTipoApon, aValores)

	If nTipoApon == 3
		aValores[2][LANCADO]  := AllTrim( JURA144C1(1, 3, str(aValores[1][LANCADO]) ) )
		aValores[2][FATURADO] := AllTrim( JURA144C1(1, 3, str(aValores[1][FATURADO]) ) )
		aValores[2][WO]       := AllTrim( JURA144C1(1, 3, str(aValores[1][WO]) ) )
		aValores[2][REVISADO] := AllTrim( JURA144C1(1, 3, str(aValores[1][REVISADO]) ) )
  	Else
		aValores[2][LANCADO]  := AllTrim( str(aValores[1][LANCADO]) )
		aValores[2][FATURADO] := AllTrim( str(aValores[1][FATURADO]) )
		aValores[2][WO]       := AllTrim( str(aValores[1][WO]) )
		aValores[2][REVISADO] := AllTrim( str(aValores[1][REVISADO]) )
  	EndIf

Return aValores

Static Function SetTextoSemanal(oCalend, dDomingo )
  
  aTSSemana := DadosSemana(dDomingo)
  SetSemana(oCalend)
  
Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} SetSemana
Rotina para desenhar os TSs na tela

@param 	oCalend 

@author Felipe Bonvicini Conti
@since 03/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SetSemana(oCalend)
Local nI
Local cCorDiaSemana := RGB( 229, 229, 229 )
Local nSemana   := 0
Local nDados    := 0
Local nDadosDia := 0

	For nI := 1 To Len( oCalend:aCell )
	
	  nSemana   := VAL( substring(oCalend:aCell[nI][ID],8,1)  )
	  nDados    := VAL( substring(oCalend:aCell[nI][ID],12,1) )
	  nDadosDia := IIf(nPagAtual != 1, nDados+(7*(nPagAtual-1)), nDados)

		Do Case
		 	Case oCalend:aCell[nI][FOOTER]
				oCalend:SetInfo( oCalend:aCell[nI][ID], 'Totais:'+aTSSemana[8] )
			Case oCalend:aCell[nI][HEADER] .And. (oCalend:aCell[nI][ID] != 'ROOT.001.001')
		  	oCalend:SetCell(oCalend:aCell[nI][ID], IIF(Len(aTSSemana[nSemana]) >= nDados,aTSSemana[nSemana][nDados],'') )
				oCalend:SetBgColor(oCalend:aCell[nI][ID], RGB( 255, 255, 255) )	
			Case (oCalend:aCell[nI][ID] == 'ROOT.001.001') .Or. (oCalend:aCell[nI][ID] == 'ROOT.002.001') .Or. ;
			     (oCalend:aCell[nI][ID] == 'ROOT.003.001') .Or. (oCalend:aCell[nI][ID] == 'ROOT.004.001') .Or. ;
			     (oCalend:aCell[nI][ID] == 'ROOT.005.001') .Or. (oCalend:aCell[nI][ID] == 'ROOT.006.001') .Or. ;
		  	 	 (oCalend:aCell[nI][ID] == 'ROOT.007.001') .Or. (oCalend:aCell[nI][ID] == 'ROOT.008.001')
				oCalend:SetCell( oCalend:aCell[nI][ID], IIF(Len(aTSSemana[nSemana]) >= nDados,aTSSemana[nSemana][nDados],'') )
				oCalend:SetBgColor(oCalend:aCell[nI][ID], cCorDiaSemana)
			OtherWise
		  	oCalend:SetCell( oCalend:aCell[nI][ID], IIF(Len(aTSSemana[nSemana]) >= nDadosDia,aTSSemana[nSemana][nDadosDia],'') )
		End Case
	
	Next

Return NIL

Static Function DuploClick( oDlg, oCalend, aInfo, oFld )

	Do Case
		Case aInfo[ATIVO]
	    dDiaLista    := oCalendMes:GetDia(oCalendMes:cIdActive)
	    AtuLista(oLista, dDiaLista)
	    oFld:nOption := 1
		Case aInfo[SEMANA]
		//Nada a fazer
		Case aInfo[HEADER]
		//Nada a fazer
		Case aInfo[FOOTER]
		//Nada a fazer
		Otherwise
		  nMes := aInfo[MES]
	  	nAno := aInfo[ANO]
			SetTextoMensal(oDlg, oCalend )
	End Case

Return NIL

Static Function DblClickSem(aInfo)

	If (aInfo[ID] != 'ROOT.001.001') .Or. (aInfo[ID] != 'ROOT.002.001') .Or. (aInfo[ID] != 'ROOT.003.001') .Or.;
		 (aInfo[ID] != 'ROOT.004.001') .Or. (aInfo[ID] != 'ROOT.005.001') .Or. (aInfo[ID] != 'ROOT.006.001') .Or.;
  	 (aInfo[ID] != 'ROOT.007.001') .Or. (aInfo[ID] != 'ROOT.008.001') .Or. (!aInfo[FOOTER])
    AlterExclu(4, 2)
	EndIf

Return NIL

Static Function DBlClickL(nCodigo)

	NUE->( DBSetOrder( 1 ) )                          
	NUE->( DBSeek(XFILIAL('NUE') + UPPER(nCodigo)) )
	
	AlterExclu(4, 1)

Return Nil

Static Function DireitaSemana( oObj, nRow, nCol, cIdActive, nFolder, oCalendSem )
Local oMenu
Local oMenuItem	 := {}

	MENU oMenu POPUP Of oObj
		aAdd( oMenuItem, MenuAddItem( STR0043 ,,, .T.,,,, oMenu, { || CopyCut(cIdActive, nFolder, 'C') } ,,,,, { || .T. } ) ) // "Copiar"
		aAdd( oMenuItem, MenuAddItem( STR0044 ,,, .T.,,,, oMenu, { || CopyCut(cIdActive, nFolder, 'R') } ,,,,, { || .T. } ) ) // "Recortar"
		aAdd( oMenuItem, MenuAddItem( STR0045 ,,, .T.,,,, oMenu, { || Colar(cIdActive, nFolder, 'R') 	 } ,,,,, { || .T. } ) ) // "Colar"
		If DEVELOPER
			aAdd( oMenuItem, MenuAddItem( "HTML" ,,, .T.,,,, oMenu, ;
										  { || oTSFiltro:MostraSQL(oCalendSem:GetHtml(), "HTML")} ,,,,, { || .T. } ) )
		EndIf
	ENDMENU

	Activate POPUP oMenu AT nRow, nCol Of oObj

Return NIL

Static Function DadosMes(nUltMes, cMes, cAno)
Local cTSMensal := GetNextAlias()
Local cQuery    := ''
Local aArea     := GetArea()
Local nTipoApon := SuperGetMV( 'MV_JURTS2',, 1 )
Local cCpoApon  := ''
Local aCodCateg := {}

	If nTipoApon == 1
		cCpoApon :=  'NUE_UTL' // 9 uts
	ElseIf nTipoApon == 2
		cCpoApon :=  "NUE_TEMPOL"//1,5 h
	ElseIf nTipoApon == 3
		cCpoApon :=  'NUE_HORAL' //"01:30" 
	EndIf
	
	nUltMes := StrZero(nUltMes,2)
	cMes    := StrZero(cMes,2)
	cAno    := StrZero(cAno,4)
	
	ParamType 0 Var nUltMes	As Character
	ParamType 1 Var cMes	As Character
	ParamType 2 Var cAno	As Character
	//Considerar o parâmtro de lançamento de tempo
	if nTipoApon == 1 .OR. nTipoApon == 2                        //NULL=Lançado;2=Faturado;3=WO; // NUE_REVISA = 1=SIM;2=NAO
		cQuery += "SELECT SUM("+cCpoApon+") VALOR, NUE.NUE_DATATS, NW0.NW0_SITUAC, NUE.NUE_REVISA "
	else
		cQuery += "SELECT SUM(NUE_UTL) VALOR, NUE.NUE_DATATS, NW0.NW0_SITUAC, NUE.NUE_REVISA "
	/*
		cQuery += " SELECT LTRIM(STR(SUM(CONVERT(INT,LEFT(NUE_HORAL,2))) + SUM(CONVERT(INT,RIGHT(NUE_HORAL,2))) /60)) + "
		cQuery += "        ':' + "
		cQuery += "        LTRIM(STR(ROUND(((SUM(CONVERT(FLOAT,RIGHT(NUE_HORAL,2))) / 60) - (SUM(CONVERT(INT,RIGHT(NUE_HORAL,2))) /60)) * 60,0))) VALOR, NUE_DATATS "
	*/
	EndIf
	cQuery += "  FROM " + RetSqlName('NUE') + " NUE "
	cQuery += "  LEFT JOIN " + RetSqlName('NW0') + " NW0 "
	cQuery += "    ON NUE.NUE_COD     = NW0.NW0_CTS "
	cQuery += "   AND NW0_FILIAL	  = '" + xFilial('NW0') + "' "
	cQuery += "   AND NW0.D_E_L_E_T_  = ' ' "
	cQuery += "   AND NW0.NW0_CANC    = '2' "
	cQuery += " WHERE NUE_FILIAL      = '" + xFilial( 'NUE' ) + "' "
	cQuery += "   AND NUE.D_E_L_E_T_  = ' ' "
	cQuery += "   AND NUE_DATATS BETWEEN '"+cAno+cMes+"01' AND '"+cAno+cMes+nUltMes+"' "
	If !Empty(aCodCateg)
		cQuery += "   AND NUE.NUE_CATIVI IN ("+aCodCateg+") "
	EndIf
	cQuery += oTSFiltro:GetWhere()
	cQuery += " GROUP BY NUE_DATATS, NW0.NW0_SITUAC, NUE.NUE_REVISA "
	cQuery += " ORDER BY NUE.NUE_DATATS "
	cQuery := ChangeQuery( cQuery )

	IIF(DEVELOPER, oTSFiltro:MostraSQL(cQuery, "SQL - Mês"), )

	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cTSMensal, .T., .F. )
	
	TcSetField( cTSMensal, 'NUE_DATATS' , 'D', TamSX3('NUE_DATATS')[1], 0 )
	TcSetField( cTSMensal, cCpoApon     , 'N', TamSX3(cCpoApon)[1], TamSX3(cCpoApon )[2])
	
	RestArea( aArea )

Return cTSMensal

Static Function DadosSemana(dDomingo)
Local cTSSemanal := GetNextAlias()
Local cQuery     := ''
Local aArea      := GetArea()
Local aTemp		 := { {},{},{},{},{},{},{}, ''}
Local nI
Local nSemana 	 := 0
Local nRegistros := 0
Local cTotalSem  := ''
Local aDataDias  := {}
Local nMaxReg    := 0
Local nTipoApon  := SuperGetMV( 'MV_JURTS2',, 1 )
Local cCpoApon   := ''
Local aCodCateg  := {}
Local aValores   := {{0,0,0,0}, {"","","",""}}
Local aValoresDia:= {{0,0,0,0}, {"","","",""}}

	If nTipoApon == 1
		cCpoApon  :=  'NUE_UTL' // 9 uts
		cDescapon :='Uts'
	ElseIf nTipoApon == 2
		cCpoApon  :=  "NUE_TEMPOL"//1,5 h
		cDescapon := 'Horas'
	ElseIf nTipoApon == 3
		cCpoApon :=  'NUE_HORAL' //"01:30" 
		cDescapon := 'Hora:Min'
	EndIf
	
	aDataDias := Array(7)
	aDataDias[1] := DToC(dDomingo)
	For nI := 2 To 7
		aDataDias[nI] := DToC(dDomingo+(nI-1))
	Next
	//Considerar o parâmtro de lançamento de tempo
	cQuery += "SELECT NUE_CCLIEN||'-'||NUE_CLOJA||'/'||NUE_CCASO||'	"+cDescapon+":' CABECALHO, "//NULL=Lançado;2=Faturado;3=WO;
	cQuery += "       "+cCpoApon+", NUE_DATATS, NUE_DESC, NUE.R_E_C_N_O_ NUERECNO, NUE_COD, NW0.NW0_SITUAC, NUE.NUE_REVISA"// NUE_REVISA = 1=SIM;2=NAO
	cQuery += "  FROM " + RetSqlName('NUE') + ' NUE '
	cQuery += "  LEFT JOIN " + RetSqlName('NW0') + " NW0 "
	cQuery += "    ON NUE.NUE_COD		= NW0.NW0_CTS "
	cQuery += "   AND NW0_FILIAL		= '" + xFilial('NW0') + "' "
	cQuery += "   AND NW0.D_E_L_E_T_	= ' ' "
	cQuery += "   AND NW0.NW0_CANC		= '2' "
	cQuery += " WHERE NUE_FILIAL 		= '" + xFilial( 'NUE' ) + "' "
	cQuery += "   AND NUE.D_E_L_E_T_ 	= ' ' "
	cQuery += "   AND NUE_DATATS BETWEEN '"+DToS(CToD(aDataDias[1]))+"' AND '"+DToS(CToD(aDataDias[7]))+"' "
	If !Empty(aCodCateg)
		cQuery += "   AND NUE.NUE_CATIVI IN ("+aCodCateg+") "
	EndIf
	cQuery += oTSFiltro:GetWhere()
	cQuery += " ORDER BY NUE_DATATS"
	cQuery := ChangeQuery( cQuery )

	IIF(DEVELOPER, oTSFiltro:MostraSQL(cQuery, "SQL - Semana"), )

	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cTSSemanal, .T., .F. )
	
	TcSetField( cTSSemanal, 'NUE_DATATS' , 'D', TamSX3('NUE_DATATS')[1], 0 )
	TcSetField( cTSSemanal, cCpoApon     , 'C', TamSX3(cCpoApon)[1], TamSX3(cCpoApon)[2])
	                                                                                    
	aTSSemCod := {{},{},{},{},{},{},{}}
	For nI := 1 To 7
		aADD(aTemp[nI],GetHtmlSemana(JurDSemana(aDataDias[nI])+':', , aDataDias[nI]) )
		aADD(aTSSemCod[nI],'')
	Next
	
	oBtnL:Disable()
	oBtnR:Disable()
	nMaxReg := 0
	
	nSemana := 1
	While !(cTSSemanal)->(EOF()) .And. nSemana <= 7
		nRegistros := 0
	  
		While DToC((cTSSemanal)->NUE_DATATS) == aDataDias[nSemana] .AND. !(cTSSemanal)->(EOF())
			
	  		aValores[1][LANCADO] := (cTSSemanal)->&cCpoApon //Lançado
	  		If (cTSSemanal)->NW0_SITUAC == "2" // Faturado
	  			aValores[1][FATURADO] := (cTSSemanal)->&cCpoApon
  			EndIF
	  		If (cTSSemanal)->NW0_SITUAC == "3" // Wo
	  			aValores[1][WO] := (cTSSemanal)->&cCpoApon
	  		EndIf
	  		If (cTSSemanal)->NUE_REVISA = "1" // NUE_REVISA = 1=SIM;2=NAO
	  			aValores[1][REVISADO] := (cTSSemanal)->&cCpoApon
	  		EndIF
			aValores := SetCValores(nTipoApon, aValores)

			NUE->( dbGoTo( (cTSSemanal)->NUERECNO ) )			
	    	nRegistros += 1
			aADD(aTemp[nSemana],GetHtmlSemana((cTSSemanal)->CABECALHO, aValores[2], NUE->NUE_DESC))
			aADD(aTSSemCod[nSemana],(cTSSemanal)->NUE_COD)
			aValoresDia[1][LANCADO]  += aValores[1][LANCADO]
			aValoresDia[1][FATURADO] += aValores[1][FATURADO]
			aValoresDia[1][WO] 		 += aValores[1][WO]
			aValoresDia[1][REVISADO] += aValores[1][REVISADO]
			aValoresDia := SetCValores(nTipoApon, aValoresDia)
			cTotalSem 	:= aValoresDia[2][LANCADO]

			(cTSSemanal)->(dbSkip())
	  	End

		if nRegistros > 7
			nMaxReg := nRegistros
		end if

		nSemana += 1
	End

	aTemp[8] := cTotalSem
	
	if nMaxReg > 7
	  oBtnR:Enable()
	end if
	
	nPagAtual := 1
	nQtdPag   := QtdPaginas(nMaxReg)
	SetTxtPag()
	
	RestArea( aArea )
	
	(cTSSemanal)->( dbCloseArea() )

Return aTemp

Static Function GetHtml(aValores)
Local cHtml := ''
Local cDiv  := '<div align="right" style="text-align: right">'+CRLF

	IF !oTSFiltro:PropioUser() .And. oTSFiltro:GetVisao() != "1"
		//cHtml += '	<div align="right" style="text-align: right">'+CRLF
		cHtml += '	<div id="conteudo" width="60%" height="100%">'+CRLF
		cHtml += '		'+cDiv+'<FONT FACE="MS Sans Serif" SIZE="1" COLOR="#FF0000"><B>'+aValores[FATURADO]	+'</B></FONT> '+"</DIV>"+CRLF
		cHtml += '		'+cDiv+'<FONT FACE="MS Sans Serif" SIZE="1" COLOR="#2554C7"><B>'+aValores[WO]		+'</B></FONT> '+"</DIV>"+CRLF
		cHtml += '		'+cDiv+'<FONT FACE="MS Sans Serif" SIZE="1" COLOR="#387C44"><B>'+aValores[REVISADO]	+'</B></FONT> '+"</DIV>"+CRLF
		cHtml += '	</div>'+CRLF
	EndIf
	//cHtml += '	<div align="left" style="text-align: left; vertical-align:baseline">'+CRLF
	cHtml += '	<div id="rodape" width="20%">'+CRLF
	cHtml += '		<P> '+CRLF
	cHtml += '  		<FONT FACE="MS Sans Serif" SIZE="3" COLOR="#000000"><B>'+aValores[LANCADO]+'</B></FONT>'+CRLF
	cHtml += '		</P> '+CRLF
	cHtml += '	</div>'+CRLF

Return cHtml

Static Function GetHtmlFoot(aValores, cSeparador)
Local cHtml := ''

Default cSeparador := "  /  "

	cHtml += '  	<FONT FACE="MS Sans Serif" SIZE="3" COLOR="#000000"><B>'+aValores[LANCADO]+'</B></FONT>'+CRLF
	IF !oTSFiltro:PropioUser() .And. oTSFiltro:GetVisao() != "1"
		cHtml += '		'+cSeparador+'<FONT FACE="MS Sans Serif" SIZE="1" COLOR="#FF0000"><B>'+aValores[FATURADO]+'</B></FONT> '+CRLF
		cHtml += '		'+cSeparador+'<FONT FACE="MS Sans Serif" SIZE="1" COLOR="#2554C7"><B>'+aValores[WO]		 +'</B></FONT> '+CRLF
		cHtml += '		'+cSeparador+'<FONT FACE="MS Sans Serif" SIZE="1" COLOR="#387C44"><B>'+aValores[REVISADO]+'</B></FONT> '+CRLF
	EndIf

Return cHtml

Static Function GetHtmlSemana(cCabecalho, aValores, cDescricao)
Local cHtml := ''
Local nI

Default aValores := {"","","",""}

	cHtml += '<HTML>'+CRLF
	cHtml += '	<TABLE>'+CRLF
	cHtml += '		<TR width="20%">'+CRLF
	cHtml += '			<TD ALIGN="LEFT" width="10%">'+CRLF
	cHtml += '				<FONT FACE="MS Sans Serif" SIZE="5" COLOR="#000000"><B>'+cCabecalho+AtoC(aValores)+'</B></FONT>'+CRLF
	cHtml += '			</TD>'+CRLF
	cHtml += '		</TR>'+CRLF
	cHtml += '		<TR width="80%" >'+CRLF
	cHtml += '			<TD ALIGN="LEFT" width="100%">'+CRLF
	cHtml += '				<FONT FACE="MS Sans Serif" SIZE="2" COLOR="#000000">'+CRLF
	For nI := 1 To Len( cDescricao ) step 24
	  cHtml += '		'+CRLF+substring(cDescricao, nI, 24)
	Next
	cHtml += '</FONT>'+CRLF
	cHtml += '			</TD>'+CRLF
	cHtml += '		</TR>'+CRLF
	cHtml += '	</TABLE>'+CRLF
	cHtml += '</HTML>'

Return cHtml

Static Function DomingoSem(dData)
Local nDow := Dow(dData)
Local dDomingo := dData

	while nDow != 1
	  dDomingo -= 1
	  nDow -= 1
	end while

Return dDomingo

Static Function CopyCut(cRegAtivo, nFolder, cAcao)
Local nSemana    := 0
Local nDados     := 0
Local nDadosDia  := 0

	If nFolder == 1
		If LEN(oLista:aCols) > 0
	  		aCPC[1] := oLista:aCols[oLista:NAT][1]
			aCPC[2] := cAcao
	  	Else
	  		aCPC[1] := ""
	  		aCPC[2] := ""
	  	EndIF
		
	ElseIf cRegAtivo != '' .And. nFolder == 2
	
		nSemana := VAL( substring(cRegAtivo,8,1)  )
		nDados  := VAL( substring(cRegAtivo,12,1) )
		nDadosDia := IIf(nPagAtual != 1, nDados+(7*(nPagAtual-1)), nDados)
	
		If Len(aTSSemCod[nSemana])>=nDadosDia
			aCPC[1] := aTSSemCod[nSemana][nDadosDia]
			aCPC[2] := cAcao
		else
	  		aCPC[1] := ""
	  		aCPC[2] := ""
			Alert(STR0046) // "Esta célula não possui registro!"
		End if
	
	End if

Return Nil

Static Function Colar(cRegAtivo, nFolder)
	Processa({|| ColarReg(cRegAtivo, nFolder) },STR0059,STR0060) // 'Aguarde...' e 'Processando...'
Return Nil

Static Function ColarReg(cRegAtivo, nFolder)
Local dDia := '  /  /  '
Local nI
Local oModelNUE
Local aDadosTS := {}
Local aArea    := GetArea()
Local lRet     := .T.

	If nFolder == 1
	  dDia := dDiaLista	 
	ElseIf cRegAtivo != '' .And. nFolder == 2	  
	  dDia := dDomingoini + ( VAL(substring(cRegAtivo,8,1)) - 1)	  
	EndIf
	
	If dDia != CToD('  /  /  ') .And. aCPC[1] != ''

		dDataJ157 := Date() // Variável utilizada no X3_RELACAO do campo NUE_DATATS.
		oModelNUE := FWLoadModel('JURA157')

		NUE->( DBSetOrder(1) )
		If NUE->( DBSeek(XFILIAL('NUE') + UPPER(aCPC[1])) )

			Do Case
			Case aCPC[2] == 'R'
				
				ProcRegua(100)
				oModelNUE:SetOperation(MODEL_OPERATION_UPDATE)
				oModelNUE:Activate()
				IncProc(50)
				lRet := oModelNUE:SetValue('NUEMASTER', 'NUE_DATATS', dDia)
				If(lRet, lRet := oModelNUE:SetValue('NUEMASTER', 'NUE_CPART1', oTSFiltro:cUser), )
				aCPC[1] := ""
				aCPC[2] := ""
				IncProc(50)
	
			Case aCPC[2] == 'C'

		  	aStru := NUE->(DbStruct())
				For nI:= 1 to Len(aStru)
					//If AllTrim(NUE->(FieldName(nI))) != "NUE_FILIAL" .And. AllTrim(NUE->(FieldName(nI))) != "NUE_COD"
					If !JurIN(AllTrim(NUE->(FieldName(nI))), {"NUE_FILIAL", "NUE_COD", "NUE_DATATS", "NUE_CPART1"})
				  		aADD( aDadosTS, { NUE->(FieldName(nI)), NUE->(FieldGet(nI)) } )
				  	EndIf
			    Next
				
				ProcRegua(LEN(aDadosTS))
				oModelNUE:SetOperation(MODEL_OPERATION_INSERT)
				oModelNUE:Activate()
				For nI := 1 to Len(aDadosTS)
					lRet := oModelNUE:LoadValue('NUEMASTER', aDadosTS[nI][1], aDadosTS[nI][2])
					IF !lRet
						Exit
					EndIf
					IncProc(nI)
				Next
				If(lRet, lRet := oModelNUE:SetValue('NUEMASTER', 'NUE_DATATS', dDia), )
				If(lRet, lRet := oModelNUE:SetValue('NUEMASTER', 'NUE_CPART1', oTSFiltro:cUser), )

		  	End Case

			If lRet
				If oModelNUE:VldData()
					oModelNUE:CommitData()
				Else
					Alert(J157GetError(oModelNUE))
				EndIF
			Else
				Alert(J157GetError(oModelNUE))
			EndIF
			oModelNUE:DeActivate()
			AtuTelas()
		EndIF
	EndIf
	RestArea(aArea)

Return Nil

Static Function J157GetError(oModel)
Local cRet := ""

	cRet += STR0056 + CRLF // "Erro"
	cRet += STR0057 + oModel:AERRORMESSAGE[4] + CRLF // "Campo: "
	cRet += STR0058 + oModel:AERRORMESSAGE[5] + CRLF // "Razão: "
	cRet += CRLF + oModel:AERRORMESSAGE[6]

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurDSemana
Rotina para devolver o dia da semana por extenso.
Uso Geral.

@author Felipe Bonvicini Conti
@since 30/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JurDSemana(cData, nParamDOW)
Local cDiaSemana := ''
Local nDow

default cData 		 := ''
default nParamDOW  := 18

	nDow := IIF(cData != '', DOW(CtoD(cData)), nParamDOW )

	Do Case
    Case nDow == 1; cDiaSemana := STR0010
    Case nDow == 2; cDiaSemana := STR0011
    Case nDow == 3; cDiaSemana := STR0012
    Case nDow == 4; cDiaSemana := STR0013
    Case nDow == 5; cDiaSemana := STR0014
    Case nDow == 6; cDiaSemana := STR0015
    Case nDow == 7; cDiaSemana := STR0016
    Case nDow == 8; cDiaSemana := STR0017
    Case nDow == 9; cDiaSemana := STR0018
	End Case

Return cDiaSemana

Static Function QtdPaginas(nMaxReg)
Local nRet
Local nResto

	nResto := Mod(nMaxReg, 7)
	nRet   := Int(nMaxReg/7)
	
	If nResto != 0
	 nRet += 1
	end if
	
Return IIF(nRet==0, 1, nRet)
	
Static Function SetTxtPag()
  oTxtPag:CCaption := STR0049+" "+StrZero(nPagAtual,2)+" "+STR0050+" "+StrZero(nQtdPag,2)+". " // "Página", "de"
Return NIL
	
Static Function Incluir(nFolder)
Local dData := Date()
	
	Do case
		Case nFolder == 1; dData := dDiaLista
		Case nFolder == 2; dData := DSelectSem(oCalendSem)
		Case nFolder == 3; dData := oCalendMes:GetDia(oCalendMes:cIdActive)
	End Case
	
	IF dData == CToD('  /  /  ')
		dData := Date()
	EndIf
	
	IF TSAcao(3, STR0051, dData) // "Inclusão"
	  AtuTelas()
	End If

Return NIL

Static Function AlterExclu(nAcao, nFolder)
Local nSemana := 0
Local nDados  := 0
Local nDadosDia := 0
Local cCodTS  := ''
Local cTitulo := IIf(nAcao==4, STR0047, STR0048) // "Alteração", "Exclusão"

If nFolder == 2
  If oCalendSem:cIdActive != ''
		nSemana := VAL( substring(oCalendSem:cIdActive,8,1)  )
		nDados  := VAL( substring(oCalendSem:cIdActive,12,1) )
		nDadosDia := IIf(nPagAtual != 1, nDados+(7*(nPagAtual-1)), nDados)
	
		If Len(aTSSemCod[nSemana])>=nDadosDia .And. aTSSemCod[nSemana][nDadosDia] <> NIL
		  cCodTS := aTSSemCod[nSemana][nDadosDia]
      NUE->( DBSetOrder( 1 ) )
      NUE->( DBSeek(XFILIAL('NUE') + UPPER(cCodTS)) )
		Else
		  lOk := .F.
		EndIf
 
	Else
    lOk := .F.
	EndIf
EndIf

IF TSAcao(nAcao, cTitulo)
	AtuTelas()
End If

Return Nil

Static Function TSAcao(nAcao, cTitulo, dData)
Local lOk := .T.
Private dDataJ157 := dData

  FWExecView( cTitulo, 'JURA157', nAcao,, { || lOk := .T., lOk } )

Return ( lOk )

Static Function MudaBtn(nFolder,aBotoes)
Local nI, lHabilita := (nFolder ==1 .Or. nFolder == 2)

	For nI:= 1 to Len(aBotoes)
	  aBotoes[nI]:bWhen := {||lHabilita}
	  aBotoes[nI]:Refresh()
	Next  

Return NIL

//Função criada apenas para remover o Warning ao compilar!!!
Function JU157ZZZ()
	ModelDef()
	ViewDef()
Return Nil
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Time Sheets dos Profissionais

@author Felipe Bonvicini Conti
@since 17/06/09
@version 1.0

@obs NUEMASTER - Dados do Time Sheets dos Profissionais
/*/
//-------------------------------------------------------------------
/*Static Function ModelDef()
Local oModel := NIL
	oModel := FWLoadModel('JURA144')
Return oModel
*/
Static Function Modeldef()
Local oModel     := NIL
Local oStructNUE := FWFormStruct( 1, "NUE" )

oModel:= MPFormModel():New( "JURA144", /*Pre-Validacao*/, {|oM| JA144TUDOK(oM)}/*Pos-Validacao*/, /*{|oM| JA144CM(oM)} /*Commit*/,/*Cancel*/)
oModel:AddFields( "NUEMASTER", NIL, oStructNUE, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( "Modelo de Dados de Time Sheets dos Profissionais" ) // "Modelo de Dados de Time Sheets dos Profissionais"
oModel:GetModel( "NUEMASTER" ):SetDescription( "Dados de Time Sheets dos Profissionais" ) // "Dados de Time Sheets dos Profissionais"

// Bloqueia os campos para alteração
/*
oStructNUE:SetProperty( 'NUE_VALORH' , MODEL_FIELD_NOUPD, .T. )
oStructNUE:SetProperty( 'NUE_CMOEDA' , MODEL_FIELD_NOUPD, .T. )
oStructNUE:SetProperty( 'NUE_CPREFT' , MODEL_FIELD_NOUPD, .T. )
oStructNUE:SetProperty( 'NUE_VALOR' , MODEL_FIELD_NOUPD, .T. )
oStructNUE:SetProperty( 'NUE_VALOR1' , MODEL_FIELD_NOUPD, .T. )
oStructNUE:SetProperty( 'NUE_ANOMES' , MODEL_FIELD_NOUPD, .T. )
*/
JurSetRules( oModel, "NUEMASTER",, "NUE",,  )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Time Sheets dos Profissionais

@author Felipe Bonvicini Conti
@since 17/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := FWLoadModel("JURA157")
Local oStructNUE
Local aCampos := {}
Local nI      := 0
Local aAux    := {}
Local cAux    := ''
Local nTipoApon := SuperGetMV( 'MV_JURTS2',, 1 )
Local lVincTab  := SuperGetMV( 'MV_JURTS7',, .F. )
Local cCpoApon  := ''

	If nTipoApon == 1
		cCpoApon :=  'NUE_UTL' // 9 uts
	ElseIf nTipoApon == 2
		cCpoApon :=  "NUE_TEMPOL"//1,5 h
	ElseIf nTipoApon == 3
		cCpoApon :=  'NUE_HORAL' //"01:30" 
	EndIf

	aAdd (aCampos,'NUE_DATATS')
	aAdd (aCampos,'NUE_CGRPCL')
	aAdd (aCampos,'NUE_DGRPCL')
	aAdd (aCampos,'NUE_CCLIEN')
	aAdd (aCampos,'NUE_CLOJA')
	aAdd (aCampos,'NUE_CCASO')
	aAdd (aCampos,'NUE_DCLIEN')
	aAdd (aCampos,'NUE_DCASO')
	aAdd (aCampos,'NUE_CATIVI')
	aAdd (aCampos,'NUE_DATIVI')
	aAdd (aCampos,cCpoApon)
	aAdd (aCampos,'NUE_TEMPOR')
	if lVincTab
		aAdd (aCampos,'NUE_CLTAB')
		aAdd (aCampos,'NUE_DLTAB')
	EndIf
	aAdd (aCampos,'NUE_DESC')
	
	/*
	NUE_DATATS
	NUE_CGRPCL / NUE_DGRPCL / NUE_CCLIEN / NUE_CLOJA  / NUE_CCASO  / NUE_DCLIEN / NUE_DCASO 
	NUE_CATIVI / NUE_DATIVI
	NUE_UTL    / NUE_UTR    / NUE_HORAL  / NUE_HORAR  / NUE_TEMPOL / NUE_TEMPOR
	NUE_DESC  
	
	NUE_CPART1 / NUE_DPART1 / NUE_CPART2 / NUE_DPART2 (Revisao)
	NUE_CRETIF / NUE_DRETIF (exibe na revisão)
	NUE_CLTAB  / NUE_DLTAB (parâmetro)
	NUE_SITUAC (exibe na revisão)
	*/
	
	//aAux := JurCpoObrig( 'NUE', @aCampos )
	
	aEval( aCampos, { |cX|  cAux += AllTrim( cX ) + '|' } )
	
	oStructNUE := FWFormStruct( 2, "NUE", { | cCampo |  AllTrim( cCampo ) + '|' $ cAux } ) // Mostra apenas os campos escolhidos.
	//oStructNUE := FWFormStruct( 2, "NUE")

	// Remove os campo da tela
	oStructNUE:RemoveField("NUE_TKRET")
	oStructNUE:RemoveField("NUE_COTAC1")
	oStructNUE:RemoveField("NUE_COTAC2")
	oStructNUE:RemoveField("NUE_CODPAI")

	JurSetAgrp( 'NUE',, oStructNUE )
	
	oView := FWFormView():New()
	oView:SetModel( oModel )
	oView:AddField( "JURA144_NUE", oStructNUE, "NUEMASTER"  )
	oView:CreateHorizontalBox( "FORMFIELD" , 100,,,, )
	oView:SetOwnerView( "JURA144_NUE" , "FORMFIELD" )
	oView:AddUserButton( STR0055, "GCTIMG32_OCEAN",  { | oView | JURA144Bt1( oView ) } ) //"Botão - Corrigir Texto do TS"
	oView:AddUserButton( STR0061, "EDITABLE",  { | oView | J157Despesas() } ) // "Despesas"
	oView:SetDescription( STR0052 ) // "Time Sheets dos Profissionais" //"Time Sheets dos Profissionais"
	oView:EnableControlBar( .T. )

	oView:SetViewCanActivate( {|oView| JUR157INC(oView) } )

Return oView

Static Function JUR157INC(oView)
Local lRet   := .T.
Local oModel := oView:Getmodel()
Local nOpc   := oModel:GetOperation()

	oModel:Activate()
	If nOpc == OP_INCLUIR
		oModel:SetValue("NUEMASTER","NUE_CPART1", oTSFiltro:cUser)
  		oModel:SetValue("NUEMASTER","NUE_CPART2", oTSFiltro:cUser)
  	EndIF

Return lRet

Static Function DSelectSem(oCalendSem)
Local dData

  If oCalendSem:cIdActive != ''
  	dData := dDomingoini + (VAL( substring(oCalendSem:cIdActive,8,1) )-1)
  else
    dData := Date()
  End If

return dData

Static Function AtuTelas
	Processa({|| AtuTelas1() },STR0059,STR0060) // 'Aguarde...' e 'Processando...'
Return Nil

Static Function AtuTelas1() // Colocar um Carregando no alto da tela.....
	ProcRegua(3)
	AtuLista(oLista, dDiaLista)
	IncProc(1)
	SetTextoSemanal(oCalendSem, dDomingoini)
	IncProc(2)
	SetTextoMensal(oTCalenMes, oCalendMes)
	IncProc(3)
Return Nil

Static Function AcaoAM(cTipo, cAcao)

	Do Case
		Case Upper(cTipo) == "M"
			If cAcao == "+"
				nMes++
				If nMes == 13
					nMes := 1
					nAno++
				EndIF
			Else
				nMes--
				If nMes == 0
					nMes := 12
					nAno--
				EndIF
			EndIF

		Case Upper(cTipo) == "A"
			If cAcao == "+"
				nAno++
			Else
				nAno--
			EndIF

	End Case

Return Nil

Static Function J157Despesas(nAcao)
Local lOk := .T.

	FWExecView( STR0054, 'JURA049', OP_INCLUIR,, { || lOk := .T., lOk },,, ) // "Time-Sheet"

Return lOk

Static Function EventView()

	EventInsert(FW_EV_CHANEL_ENVIRONMENT, FW_EV_CATEGORY_MODULES, "047", FW_EV_LEVEL_INFO, ""/*cCargo*/, "Texto", "Emitindo Fatura: ", .F. )

Return Nil