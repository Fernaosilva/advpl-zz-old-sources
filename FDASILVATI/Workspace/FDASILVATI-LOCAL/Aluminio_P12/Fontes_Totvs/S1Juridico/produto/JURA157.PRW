#INCLUDE "JURA157.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"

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
Local oBar
Local oTxtAUX
Local lCliclCancel := .F.
Local CUserLogado := ''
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
//Para validar as alteracoes nos campos lancados / revisados
private cPart1_old := ''
private nUt_old    := 0
private nHrFra_old := 0
private cMrMin_old := ''
private oTSFiltro // Deve ser privado.
private oFld
private  oBtnAlt, oBtnDel, oBtnCop, oBtnPas, oBtnOk, oBtnCut, oBtnCal
DBSELECTAREA("NUE")

	cUserLogado := JurUsuario(__CUSERID) 
   	IF Empty(CUserLogado)
		Alert(STR0019) // "Usuário logado não esta relacionado a nenhum participante, verifique!"
		Return NIL
	EndIf
	
	aEval( aMeses, { |x,y| aMeses[y] := MesExtenso(y) } ) 
	
	nMes := Month( Date() )
	nAno := Year( Date() )
	dDomingoini := DomingoSem(Date())
	
	aSize := FWGetDialogSize( oMainWnd )
	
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
		
		If __CUSERID == "000000"
		   	oTSFiltro := TJurTSFiltro():New(SelecUser())
			oTSFiltro:bAtuTelas := {|| AtuTelas()}
			oTSFiltro:Activate(oTS)
		Else
			oTSFiltro := TJurTSFiltro():New(cUserLogado)
			oTSFiltro:bAtuTelas := {|| AtuTelas()}
			oTSFiltro:Activate(oTS)
		EndIf	

		//********************************  Fim Painel Filtro  ********************************************

		//************************************ Mensal ************************************************
		oTCabecMes := tPanel():New(0,0,"",oFld:aDialogs[3],,,,,,0,FLD_CABECALHO)
		oTCalenMes := tPanel():New(0,0,"",oFld:aDialogs[3],,,,,,0,0)

		oTCabecMes:Align := CONTROL_ALIGN_TOP
		oTCalenMes:Align := CONTROL_ALIGN_ALLCLIENT

		oTCabecMes:nCLRPANE := RGB(240,240,240)
	
		oCalendMes := JurCalend():New( StrZero(nMes,2), StrZero(nAno,4) )
		oCalendMes:blDblClick  := { | aInfo | DuploClick( oTCalenMes, oCalendMes, aInfo, oFld ) }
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
		oCalendSem:blDblClick  := { | aInfo | DblClickSem( aInfo ) }
		oCalendSem:bRClicked   := { | aInfo, oObj, nRow, nCol | DireitaSemana( oObj, nRow, nCol, oCalendSem:cIdActive, oFld:nOption ) }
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
		oButRLista:bAction  := { || dDiaLista--, AtuLista(oLista, dDiaLista),MudaBtn(oFld:nOption,{oBtnAlt,oBtnDel,oBtnCop,oBtnCut,oBtnPas},2)}
		oButRLista:Align    := CONTROL_ALIGN_ALLCLIENT
		
		@ 10, 10 MsGet oGetLista Var dDiaLista Size 25, 10 Pixel Of oTCabDt On Change AtuLista(oLista, dDiaLista) HasButton
		oGetLista:Align     := CONTROL_ALIGN_LEFT
	
		@ 10, 10 BTNBMP oButPLista Resource "RIGHT2.BMP"  Size 25,10 Of oTCabB2 Pixel
		oButPLista:cToolTip := STR0033 // "Avança Dia"
		oButPLista:bAction  := { || dDiaLista++, AtuLista(oLista, dDiaLista),MudaBtn(oFld:nOption,{oBtnAlt,oBtnDel,oBtnCop,oBtnCut,oBtnPas},2)}
		oButPLista:Align    := CONTROL_ALIGN_LEFT
	
	  	aListaHC  := Array(2)
	  	aListaHC  := ListaHead(dDiaLista) 
	  	//AHEADER := aListaHC[1]
		//ACOLS   := aListaHC[2]
		//aRotina := {{"Pesquisar", "AxPesqui", 0, 1},;
	    //              {"Visualizar", "AxVisual", 0, 2},;
        //              {"Incluir", "AxInclui", 0, 3},;
     	//              {"Alterar", "AxAltera", 0, 4},;
        //              {"Excluit", "AxDeleta", 0, 5}}
                    
                    
	  	//oLista:=MsGetDados():New(0,0,0,0,aHeader,2,,,,,,,,,,,,,oTLista)
	  	oLista := MsNewGetDados():New(000,000,000,000,0,,,,,,,,,,oTLista,aListaHC[1],aListaHC[2])
		oLista:oBrowse:Align  := CONTROL_ALIGN_ALLCLIENT
		oLista:oBrowse:blDblClick   := { || DBlClickL(oLista:aCols[oLista:NAT][1]) }
		oLista:oBrowse:bHeaderClick := { |oBrw,nCol,aDim| Alert(nCol) }    
		olista:obrowse:brclicked:={||.F.}
		
		
		//************************************  Fim Lista  ************************************************
	  	                                                                                                     
		//**************************************  Botões  *************************************************





		//DEFINE BUTTONBAR oBar SIZE 25,25 3D TOP OF oTCabec            
		oBar := TBar():New( oTCabec,25,25,.T.,,,,.F. )
		
		  //DEFINE BUTTON oBtnInc 	RESOURCE "EDIT.BMP" OF oBar ACTION Incluir(oFld:nOption) TOOLTIP STR0003  // "Incluir"
		  oBtnInc := TBtnBmp2():New( 00, 00, 25, 25, "EDIT.BMP" ,,,,{||Incluir(oFld:nOption)}, oBar,STR0003,,.F.,.F. )
		  //DEFINE BUTTON oBtnAlt 	RESOURCE "ALTERA.BMP" OF oBar ACTION AlterExclu(4, oFld:nOption) TOOLTIP STR0004 // "Alterar"
		  oBtnAlt := TBtnBmp2():New( 00, 00, 25, 25, "ALTERA.BMP" ,,,,{||AlterExclu(4, oFld:nOption)}, oBar,STR0004,,.F.,.F. )
		  //DEFINE BUTTON oBtnDel 	RESOURCE "EXCLUIR.BMP" OF oBar ACTION AlterExclu(5, oFld:nOption) TOOLTIP STR0005 // "Excluir" 
		  oBtnDel := TBtnBmp2():New( 00, 00, 25, 25, "EXCLUIR.BMP" ,,,,{||AlterExclu(5, oFld:nOption)}, oBar,STR0005,,.F.,.F. )
		  //DEFINE BUTTON oBtnCop 	RESOURCE "COPYUSER.BMP" OF oBar ACTION CopyCut(oCalendSem:cIdActive, oFld:nOption, 'C') TOOLTIP STR0037 // "Copiar TS"
  		  oBtnCop := TBtnBmp2():New( 00, 00, 25, 25, "COPYUSER.BMP" ,,,,{||CopyCut(oCalendSem:cIdActive, oFld:nOption, 'C')}, oBar,STR0037,,.F.,.F. )
		//  DEFINE BUTTON oBtnCut 	RESOURCE "S4WB006N.BMP" OF oBar ACTION CopyCut(oCalendSem:cIdActive, oFld:nOption, 'R') TOOLTIP STR0038 // "Recortar TS"
   		  oBtnCut := TBtnBmp2():New( 00, 00, 25, 25, "S4WB006N.BMP" ,,,,{||CopyCut(oCalendSem:cIdActive, oFld:nOption, 'R')}, oBar,STR0038,,.F.,.F. )
//		  DEFINE BUTTON oBtnPas 	RESOURCE "S4WB007N.BMP" OF oBar ACTION Colar(oCalendSem:cIdActive, oFld:nOption) TOOLTIP STR0039 // "Colar TS"
   		  oBtnPas := TBtnBmp2():New( 00, 00, 25, 25, "S4WB007N.BMP" ,,,,{||Colar(oCalendSem:cIdActive, oFld:nOption)}, oBar,STR0039,,.F.,.F. )
//		  DEFINE BUTTON oBtnFiltro  RESOURCE "FILTRO.PNG" OF oBar ACTION oTSFiltro:ShowHide() TOOLTIP STR0040 // "Filtro"
	 //   DEFINE BUTTON oBtnCal  	RESOURCE "S4WB008N.BMP" OF oBar ACTION MsgInfo("Calculadora de UTs","Time Sheet") TOOLTIP STR0041 // "Calc UTs"
//	 	  DEFINE BUTTON oBtOk   	RESOURCE "CANCEL.BMP" OF oBar ACTION (oTSFiltro:SalvaPrefs(oFld:nOption), lCliclCancel:=.T., oDlg:End()) TOOLTIP STR0042 // "Sair"
   		  oBtOk := TBtnBmp2():New( 00, 00, 25, 25, "CANCEL.BMP" ,,,,{||(oTSFiltro:SalvaPrefs(oFld:nOption), lCliclCancel:=.T., oDlg:End())}, oBar,STR0042,,.F.,.F. )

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
	oLista:oBrowse:blDblClick   := { || DBlClickL(oLista:aCols[oLista:NAT][1]) }
	oLista:Refresh()
    
	If Len(oLista:ACOLS) == 0
	    
		aAdd(oLista:aCols,{"","","","",0,,.F.})
		
				
		oLista:oBrowse:blDblClick   := { ||(Alert('Não existe lançamento para está data.'),.F.)}
		oLista:Refresh()
	Endif	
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
Local nI		:=0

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
	
	//oTSFiltro:MostraSQL(cQryLista, "SQL - Lista")
	
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQryLista ) , cTSLista, .T., .F. )
	
	TcSetField( cTSLista, 'NUE_DATATS' , 'D', TamSX3('NUE_DATATS')[1], 0 )
	TcSetField( cTSLista, cCpoApon     , 'N', TamSX3(cCpoApon    )[1], TamSX3(cCpoApon)[2])
	
 //	dbSelectArea( 'SX3' )
//	SX3->( dbSetOrder( 1 ) )
//	SX3->( dbSeek( 'NUE' ) )   
	
	aStru := (cTSLista)->( dbStruct() )
	
	For nI:=1 To Len(aStru)//While !SX3->( EOF() ) .AND. SX3->X3_ARQUIVO == 'NUE'
	//	If X3USO( SX3->X3_USADO ) .AND. cNivel >= SX3->X3_NIVEL .and. aScan( aStru, { |aX| PadR( aX[1], 10 ) == SX3->X3_CAMPO } ) > 0
			nUsado++
			aAdd( aHead, { ;
			AllTrim( RetTitle( aStru[nI][1] ) ), ;  // 01 - Titulo
			aStru[nI][1]      , ;    // 02 - Campo
			FieldDic(aStru[nI][1],7,"NUE")    , ;    // 03 - Picture
			aStru[nI][3]    , ;    // 04 - Tamanho
			aStru[nI][4]    , ;    // 05 - Decimal
			FieldDic(aStru[nI][1],14,"NUE")      , ;    // 06 - Valid
			X3Uso(aStru[nI][1],"NUE")      , ;    // 07 - Usado
			aStru[nI][2]       , ;    // 08 - Tipo
			""         , ;    // 09 - F3
			""    , ;    // 10 - Contexto
			FieldDic(aStru[nI][1],10,"NUE")       , ;    // 11 - ComboBox
			FieldDic(aStru[nI][1],11,"NUE")    , ;    // 12 - Relacao
			FieldDic(aStru[nI][1],15,"NUE")       , ;    // 13 - Alterar
			""     , ;    // 14 - Visual
			""      } )  // 15 - Valid Usuario           
	
		//EndIf
		//SX3->( dbSkip() )
	Next//Enddo
	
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
Local nValorSemana := 0
Local cValorSemana := ''
Local nValorMes 	 := 0
Local cTS
Local dDataDia
Local nIdFooter
Local nTipoApon := SuperGetMV('MV_JURTS2',, 1)

	oCalend:SetCalendar( oFld, nMes, nAno )
	cTS := DadosMes(oCalend:nUltMes, oCalend:nMes, oCalend:nAno)
	
	For nI := 1 To Len( oCalend:aCell )

		Do Case
		  Case oCalend:aCell[nI][ATIVO]

		    dDataDia := DToC(oCalend:acell[nI][DATADIA]) // VALIDAR, POIS O cTS VIRÁ COM MAIS REGISTROS POR DIA!!!!!!
		    If !(cTS)->(EOF()) .And. ( dDataDia != '  /  /  ' ) .And. ( DToC((cTS)->NUE_DATATS) = dDataDia )
					if nTipoApon == 3
						oCalend:SetInfo( oCalend:aCell[nI][ID], IIf( (str((cTS)->VALOR) != ''), JURA144C1(1, 3, str((cTS)->VALOR)), '*' ), '', .T., ;
														 HtmlDia(JURA144C1(1, 3, str((cTS)->VALOR))) )

				  	nValorSemana += (cTS)->VALOR
				  	cValorSemana := JURA144C1(1, 3, str(nValorSemana) )
			  	else
						oCalend:SetInfo( oCalend:aCell[nI][ID], IIf( (str((cTS)->VALOR) != ''), str((cTS)->VALOR), '*' ), '', .T., ;
														 HtmlDia(str((cTS)->VALOR)) )

			      nValorSemana += (cTS)->VALOR
			      cValorSemana := str(nValorSemana)
			  	EndIf
		   	  (cTS)->(dbSkip())
		    else	
		  	  oCalend:SetInfo( oCalend:aCell[nI][ID], '' )
		    endIf
		
		  Case oCalend:aCell[nI][SEMANA]

				If (cValorSemana != '')
		   		oCalend:SetBgColor(oCalend:aCell[nI][ID], RGB( 255, 255, 255 ))
				else                                          
		   		oCalend:SetBgColor(oCalend:aCell[nI][ID], RGB( 128, 128, 128 ))
				endIf
				
		    oCalend:SetInfo( oCalend:aCell[nI][ID], IIf( (cValorSemana != ''), cValorSemana, '' ) )
		    nValorMes += nValorSemana
		    nValorSemana := 0    
		    cValorSemana := ''
	
		  Case oCalend:aCell[nI][FOOTER]

		    nIdFooter := nI

	  EndCase
		
	Next
	
	If nTipoApon ==3
		cValorMes := JURA144C1(1, 3, str(nValorMes) )
	Else     
		cValorMes := Str(nValorMes)
	EndIf
	oCalend:SetInfo( oCalend:aCell[nIdFooter][ID], 'Totais: '+cValorMes ) // colocar HTML com os totais e o nome do participante.
		
	
	(cTS)->( dbCloseArea() )

Return NIL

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
	
	  nSemana   := VAL( substr(oCalend:aCell[nI][ID],8,1)  )
	  nDados    := VAL( substr(oCalend:aCell[nI][ID],12,1) )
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

Static Function DireitaSemana( oObj, nRow, nCol, cIdActive, nFolder )
Local oMenu
Local oMenuItem	 := {}

	MENU oMenu POPUP Of oObj
	  aAdd( oMenuItem, MenuAddItem( STR0043 ,,, .T.,,,, oMenu, { || CopyCut(cIdActive, nFolder, 'C') } ,,,,, { || .T. } ) ) // "Copiar"
	  aAdd( oMenuItem, MenuAddItem( STR0044 ,,, .T.,,,, oMenu, { || CopyCut(cIdActive, nFolder, 'R') } ,,,,, { || .T. } ) ) // "Recortar"
	  aAdd( oMenuItem, MenuAddItem( STR0045 ,,, .T.,,,, oMenu, { || Colar(cIdActive, nFolder, 'R') 	 } ,,,,, { || .T. } ) ) // "Colar"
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
		//cQuery += "SELECT SUM("+cCpoApon+") VALOR, NUE.NUE_DATATS, NW0.NW0_SITUAC, NUE.NUE_REVISA "
		cQuery += "SELECT SUM("+cCpoApon+") VALOR, NUE.NUE_DATATS"
	else
		//cQuery += "SELECT SUM(NUE_UTL) VALOR, NUE.NUE_DATATS, NW0.NW0_SITUAC, NUE.NUE_REVISA "
		cQuery += "SELECT SUM(NUE_UTL) VALOR, NUE.NUE_DATATS"
	/*
		cQuery += " SELECT LTRIM(STR(SUM(CONVERT(INT,LEFT(NUE_HORAL,2))) + SUM(CONVERT(INT,RIGHT(NUE_HORAL,2))) /60)) + "
		cQuery += "        ':' + "
		cQuery += "        LTRIM(STR(ROUND(((SUM(CONVERT(FLOAT,RIGHT(NUE_HORAL,2))) / 60) - (SUM(CONVERT(INT,RIGHT(NUE_HORAL,2))) /60)) * 60,0))) VALOR, NUE_DATATS "
	*/
	EndIf
	cQuery += "  FROM " + RetSqlName('NUE') + " NUE "
//	cQuery += "  LEFT JOIN " + RetSqlName('NW0') + " NW0 "
//	cQuery += "    ON NUE.NUE_COD     = NW0.NW0_CTS "
//	cQuery += "   AND NW0_FILIAL	    = '" + xFilial('NW0') + "' "
//	cQuery += "   AND NW0.D_E_L_E_T_  = ' ' "
//	cQuery += "   AND NW0.NW0_CANC    = '2' "
	cQuery += " WHERE NUE_FILIAL      = '" + xFilial( 'NUE' ) + "' "
	cQuery += "   AND NUE.D_E_L_E_T_  = ' ' "
	cQuery += "   AND NUE_DATATS BETWEEN '"+cAno+cMes+"01' AND '"+cAno+cMes+nUltMes+"' "
	If !Empty(aCodCateg)
		cQuery += "   AND NUE.NUE_CATIVI IN ("+aCodCateg+") "
	EndIf
	cQuery += oTSFiltro:GetWhere()
//	cQuery += " GROUP BY NUE_DATATS, NW0.NW0_SITUAC, NUE.NUE_REVISA "
	cQuery += " GROUP BY NUE_DATATS"//, NUE.NUE_REVISA "
	cQuery := ChangeQuery( cQuery )

	//oTSFiltro:MostraSQL(cQuery, "SQL - Mês")

	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cTSMensal, .T., .F. )
	
	TcSetField( cTSMensal, 'NUE_DATATS' , 'D', TamSX3('NUE_DATATS')[1], 0 )
	TcSetField( cTSMensal, cCpoApon     , 'N', TamSX3(cCpoApon)[1], TamSX3(cCpoApon )[2])
	
	RestArea( aArea )

Return cTSMensal

Static Function DadosSemana(dDomingo)
Local cTSSemanal := GetNextAlias()
Local cQuery     := ''
Local aArea      := GetArea()
Local aTemp			 := { {},{},{},{},{},{},{}, ''}
Local nI
Local nSemana 	 := 0
Local nRegistros := 0
Local nTotalSem  := 0
Local cTotalSem  := ''
Local aDataDias  := {}
Local nMaxReg    := 0
Local nTipoApon  := SuperGetMV( 'MV_JURTS2',, 1 )
Local cCpoApon   := ''
Local aCodCateg  := {}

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
	cQuery += "SELECT NUE_CCLIEN+'-'+NUE_CLOJA+'/'+NUE_CCASO+'	"+cDescapon+":' CABECALHO, "
	cQuery += "       "+cCpoApon+", NUE_DATATS, NUE_DESC, NUE.R_E_C_N_O_ NUERECNO, NUE_COD"//, NW0.NW0_SITUAC"
	cQuery += "  FROM " + RetSqlName('NUE') + ' NUE '
//	cQuery += "  LEFT JOIN " + RetSqlName('NW0') + " NW0 "
//	cQuery += "    ON NUE.NUE_COD     = NW0.NW0_CTS "
//	cQuery += "   AND NW0_FILIAL	    = '" + xFilial('NW0') + "' "
//	cQuery += "   AND NW0.D_E_L_E_T_  = ' ' "
//	cQuery += "   AND NW0.NW0_CANC    = '2' "
	cQuery += " WHERE NUE_FILIAL = '" + xFilial( 'NUE' ) + "' "
	cQuery += "   AND NUE.D_E_L_E_T_ = ' ' "
	cQuery += "   AND NUE_DATATS BETWEEN '"+DToS(CToD(aDataDias[1]))+"' AND '"+DToS(CToD(aDataDias[7]))+"' "
	If !Empty(aCodCateg)
		cQuery += "   AND NUE.NUE_CATIVI IN ("+aCodCateg+") "
	EndIf
	cQuery += oTSFiltro:GetWhere()
	cQuery += " ORDER BY NUE_DATATS"//, NW0.NW0_SITUAC"
	cQuery := ChangeQuery( cQuery )

	//oTSFiltro:MostraSQL(cQuery, "SQL - Semana")

	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cTSSemanal, .T., .F. )
	
	TcSetField( cTSSemanal, 'NUE_DATATS' , 'D', TamSX3('NUE_DATATS')[1], 0 )
	TcSetField( cTSSemanal, cCpoApon     , 'C', TamSX3(cCpoApon)[1], TamSX3(cCpoApon)[2])
	                                                                                    
	aTSSemCod := {{},{},{},{},{},{},{}}
	For nI := 1 To 7
	  aADD(aTemp[nI],HtmlSemana(JurDSemana(aDataDias[nI]) +':',aDataDias[nI]) )
	  aADD(aTSSemCod[nI],'')
	Next
	
	oBtnL:Disable()
	oBtnR:Disable()
	nMaxReg := 0
	
	nSemana := 1
	while !(cTSSemanal)->(EOF()) .And. nSemana <= 7
	  nRegistros := 0
	  
	  while DToC((cTSSemanal)->NUE_DATATS) == aDataDias[nSemana] .AND. !(cTSSemanal)->(EOF())
	    NUE->( dbGoTo( (cTSSemanal)->NUERECNO ) )
	    nRegistros += 1
			If nTipoApon == 3    
				aADD(aTemp[nSemana],HtmlSemana((cTSSemanal)->CABECALHO+(cTSSemanal)->&cCpoApon, NUE->NUE_DESC))
		    aADD(aTSSemCod[nSemana],(cTSSemanal)->NUE_COD)
				nTotalSem += val(JURA144C1(3, 1, (cTSSemanal)->&cCpoApon ) )
				cTotalSem := JURA144C1(1, 3, str(nTotalSem) )
			Else		  	
				aADD(aTemp[nSemana],HtmlSemana((cTSSemanal)->CABECALHO+str((cTSSemanal)->&cCpoApon), NUE->NUE_DESC))
		    aADD(aTSSemCod[nSemana],(cTSSemanal)->NUE_COD)
		    nTotalSem += (cTSSemanal)->&cCpoApon
		    cTotalSem := str(nTotalSem)
			EndIf
	    (cTSSemanal)->(dbSkip())
	  end while
	
	  if nRegistros > 7
	    nMaxReg := nRegistros
	  end if
	  
	  nSemana += 1
	End while
	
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

Static Function HtmlDia(cValor)
Local cHtml := ''

	cHtml += '      <TD ALIGN="LEFT" width="100%" style="text-align: left ; width: 100%; vertical-align: bottom;">'
	cHtml += '        <FONT FACE="MS Sans Serif" SIZE="2" COLOR="#000000"><B>'+cValor+'</B></FONT> '
	cHtml += '      </TD> '

Return cHtml
/*
Static Function HtmlDiaSemana(cCabecalho, cDescricao)
Local cHtml := ''
Local nI

	cHtml += '<html>'
	cHtml += '	<body>'
	cHtml += '		<H4><B>'+cCabecalho+'</B></H4>'
	For nI := 1 To Len( cDescricao ) step 24
	  cHtml += '		'+CRLF+substr(cDescricao, nI, 24)
	Next
	cHtml += '	</body>'
	cHtml += '</html>'

Return cHtml
*/
Static Function HtmlSemana(cCabecalho, cDescricao)
Local cHtml := ''
Local nI

	cHtml += '<HTML>'
	cHtml += '	<TABLE>'
	cHtml += '		<TR width="20%">'
	cHtml += '			<TD ALIGN="LEFT" width="10%">'
	cHtml += '				<FONT FACE="MS Sans Serif" SIZE="5" COLOR="#000000"><B>'+cCabecalho+'</B></FONT>'
	cHtml += '			</TD>'
	cHtml += '		</TR>'
	cHtml += '		<TR width="80%" >'
	cHtml += '			<TD ALIGN="LEFT" width="100%">'
	cHtml += '				<FONT FACE="MS Sans Serif" SIZE="2" COLOR="#000000">'
	For nI := 1 To Len( cDescricao ) step 24
	  cHtml += '		'+CRLF+substr(cDescricao, nI, 24)
	Next
	//cHtml += '				<FONT FACE="MS Sans Serif" SIZE="2" COLOR="#000000"><B>'+cDescricao+'</B></FONT>'
	cHtml += '</FONT>'
	cHtml += '			</TD>'
	cHtml += '		</TR>'
	cHtml += '	</TABLE>'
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
	
		nSemana := VAL( substr(cRegAtivo,8,1)  )
		nDados  := VAL( substr(cRegAtivo,12,1) )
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
	  dDia := dDomingoini + ( VAL(substr(cRegAtivo,8,1)) - 1)	  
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
lOk:= .T.	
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
	  MudaBtn(oFld:nOption,{oBtnAlt,oBtnDel,oBtnCop,oBtnCut,oBtnPas},2)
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
		nSemana := VAL( substr(oCalendSem:cIdActive,8,1)  )
		nDados  := VAL( substr(oCalendSem:cIdActive,12,1) )
		nDadosDia := IIf(nPagAtual != 1, nDados+(7*(nPagAtual-1)), nDados)
	
		If Len(aTSSemCod[nSemana])>=nDadosDia .And. aTSSemCod[nSemana][nDadosDia] <> NIL
			cCodTS := aTSSemCod[nSemana][nDadosDia]
      		NUE->( DBSetOrder( 1 ) )
      		NUE->( DBSeek(XFILIAL('NUE') + UPPER(cCodTS)) )
      		lOk := .T.
		Else
		  	lOk := .F.
		EndIf
 
	Else
    	lOk := .F.
	EndIf
Else
	NUE->( DBSetOrder( 1 ) )
	NUE->( DBSeek(XFILIAL('NUE') + UPPER(oLista:ACOLS[oLista:NAT][1]))) 
	lOk := .T.
Endif

IF TSAcao(nAcao, cTitulo)
	AtuTelas()
End If

Return Nil

Static Function TSAcao(nAcao, cTitulo, dData)
Private dDataJ157 := dData


If lOk

	FWExecView( cTitulo, 'JURA157', nAcao,, { || lOk := .T., lOk } )  
	
Else

	Help(2,"SEMMOV","Não há registro a ser manipulado.","Selecione uma data que possua           movimentação.")
Endif

Return ( lOk )

Static Function MudaBtn(nFolder,aBotoes,nTipo)
Local nI, lHabilita := (nFolder ==1 .Or. nFolder == 2)

If nTipo <> 2 .And. nFolder == 1

	For nI:= 1 to Len(aBotoes)
	  aBotoes[nI]:bWhen := {||lHabilita}
	  aBotoes[nI]:Refresh()
	Next  

	AtuLista(oLista, dDiaLista)
	
Else

	If Len(oLista:ACOLS)== 1 .And. Empty(oLista:ACOLS[1][1])
    		For nI:= 1 to Len(aBotoes)
	  			aBotoes[nI]:bWhen := {||.F.}
				aBotoes[nI]:Refresh()
   			Next  
   	Else
   		For nI:= 1 to Len(aBotoes)
	  		aBotoes[nI]:bWhen := {||lHabilita}
	  		aBotoes[nI]:Refresh()
		Next  
   					
    Endif
Endif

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

oModel:= MPFormModel():New( "JURA157", /*Pre-Validacao*/, {|oM| JA144TUDOK(oM)}/*Pos-Validacao*/, {|oM| JA144CM(oM)} /*Commit*/,/*Cancel*/)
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
oModel:SetPrimaryKey( {} )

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
Local lVincTab  := .F.//SuperGetMV( 'MV_JURTS7',, .F. )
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
	
	//oStructNUE := FWFormStruct( 2, "NUE", { | cCampo |  AllTrim( cCampo ) + '|' $ cAux } ) // Mostra apenas os campos escolhidos.
	oStructNUE := FWFormStruct( 2, "NUE")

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
  //	oView:AddUserButton( STR0055, "GCTIMG32_OCEAN",  { | oView | JURA144Bt1( oView ) } ) //"Botão - Corrigir Texto do TS"
//	oView:AddUserButton( STR0061, "EDITABLE",  { | oView | J157Despesas() } ) // "Despesas"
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
  	   //	oModel:SetValue("NUEMASTER","NUE_CPART2", oTSFiltro:cUser)
  	EndIF

Return lRet

Static Function DSelectSem(oCalendSem)
Local dData

  If oCalendSem:cIdActive != ''
  	dData := dDomingoini + (VAL( substr(oCalendSem:cIdActive,8,1) )-1)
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

/*/{Protheus.doc} SelecUser
O Administrador seleciona o usuário do qual verá a tela de lançamentos de Time Sheet.
@author Rafael Santos Machado
@since 11/10/2013
@version 1.0
/*/

Function SelecUser()
Local aParam      := {}
Local cNomPerg    := "JURA157"
Local cRet        := ""

DicQuest(aParam, , "U7_CODRD0",.T.)

If ShowParams(aParam, cNomPerg, "Seleção de usuário")
	cRet := MV_PAR01
EndIf   

Return cRet