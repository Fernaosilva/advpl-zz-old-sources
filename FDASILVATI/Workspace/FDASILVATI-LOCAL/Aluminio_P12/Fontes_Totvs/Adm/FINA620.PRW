#INCLUDE "fina620.ch" 
#include "PROTHEUS.CH"

Static lFWCodFil := FindFunction("FWCodFil")
Static lRetMBrow := .F.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Fina620  ³ Autor ³ Claudio D. de Souza   ³ Data ³ 26/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Incluir solicitacoes de transferencia de debito            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Fina620()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMS                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION Fina620(aAuto,nPosArotina)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa      ³
//³ ----------- Elementos contidos por dimensao ------------     ³
//³ 1. Nome a aparecer no cabecalho                              ³
//³ 2. Nome da Rotina associada                                  ³
//³ 3. Usado pela rotina                                         ³
//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
//³    2 - Simplesmente Mostra os Campos                         ³
//³    3 - Inclui registros no Bancos de Dados                   ³
//³    4 - Altera o registro corrente                            ³
//³    5 - Remove o registro corrente do Banco de Dados          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local lPanelFin := If (FindFunction("IsPanelFin"),IsPanelFin(),.F.)
Local lRet		:= .T.
Local cFilBack	:= cFilAnt
Local aArea		:= GetArea()
Private aRotina := MenuDef()
Private lGestao := lFWCodFil .and. Len(SE6->E6_FILIAL) > 2 //se campo filial > 2 posicoes considera Gestao
Private lCompSA1Emp 
Private lCompSA1Uni
Private lCompSA1Fil
Private aFilValido
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aRotAuto := aAuto
PRIVATE cCadastro:= STR0004 //"Solicitação de transferência"

DEFAULT nPosArotina := 0

lRetMBrow := .F.
F620AjtSx3() //funcao estatica para acertar valid de campo E6_FILDEB

If nPosArotina > 0
	dbSelectArea('SE1')
	bBlock := &( "{ |a,b,c,d,e| " + aRotina[ nPosArotina,2 ] + "(a,b,c,d,e) }" )
	lRet := Eval( bBlock, Alias(), (Alias())->(Recno()),nPosArotina)
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Endereca a funcao de BROWSE                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	mBrowse( 6, 1,22,75,"SE1",,,,,,Fa620Leg())
Endif	

cFilAnt	:= cFilBack
RestArea(aArea)
	
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Fa620Inc ³ Autor ³ Claudio D. de Souza   ³ Data ³ 06/03/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Incluir solicitacoes de transferencia de debito            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Fa620Inc(cAlias,nReg,nOpc)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMS                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Fa620Inc(cAlias,nReg,nOpc)
Local lPanelFin := If (FindFunction("IsPanelFin"),IsPanelFin(),.F.)   
Local lPrjCni   :=  FindFunction("ValidaCNI") .And. ValidaCNI()
Local oDlg
Local nOpcA	 	:= 0
Local cNomCli	:= Space(40)
Local oMemo
Local cHistDeb := Spac(40) + Chr(13) + Chr(10) + Spac(40) + Chr(13) + Chr(10)
Local oOk    	:= LoadBitmap( GetResources(), "LBOK")
Local oNo    	:= LoadBitmap( GetResources(), "LBNO")
Local oCheck
Local cCheck
Local aCheck 	:= {}
Local cFilBack	:= cFilAnt                           
Local aArea		:= GetArea()
Local lRet		:= .F.
Local cRatFin   := Space(06)
Local cDescRat  := Space(30)
Local cCombo  	:= Space(10)
Local aCombo  	:= {}


Private lF620Auto := aRotAuto<>nil

If lRetMBrow
	lRetMBrow := .F.
	Return
EndIf

If lPrjCni
	aAdd( aCombo, STR0030 )				/////"Transferência" )
	aAdd( aCombo, STR0031 )				////"Distribuição" )
	AjustaSx5("G2", {},	 {	STR0008, STR0008, STR0008 }) ////"Check-list de transferência/distribuição",;  
						 								 ////"Check-list de transferência/distribuição",;
														////"Transfer checklist" } )
Else
	AjustaSx5("G2", {{ "01", "Possui 1a. via do conhecimento?","¿Tiene 1a. copia del conocimiento?","Hold the 1st.bill of lading copy?" },;
					 { "02", "Possui cópia da NF que mostra o aceite do devedor?","¿Tiene copia de la factura que muestra la aceptación del deudor?","Hold the INV copy with the debtor accetance?"},;
					 { "03", "Possui instrução de protesto?","¿Tiene acta de protesto?","Hold protest instructions?"}},;
					 {	"Check-list de transferência",;  
					 	"Check-list de transferência",;
					 	"Transfer checklist" } )
EndIf                   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ PONTO DE ENTRADA - 12/01/12 - Shark
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (ExistBlock( "FA620CHK" ) )
	If !(ExecBlock("FA620CHK",.F.,.F.))
		Return .F.
	EndIf
Endif

//-------------------------------------------------------------------
// Nao permite solicitacoes para recebimentos antecipados originados
// de faturas de adiantamentos. Req. Manejo de Anticipo
//-------------------------------------------------------------------
If cPaisLoc == "MEX" .And. X3Usado("ED_OPERADT")
	If Upper(Alltrim(SE1->E1_ORIGEM)) $ "FINA087A|MATA467N" .And.;
		GetAdvFVal("SED","ED_OPERADT",xFilial("SED")+SE1->E1_NATUREZ,1,"") == "1"

		Help(" ",1,"VLDTITRA",,STR0042,1,0) //"Processo não permitido para titulo gerado de fatura de adiantamento."
		Return(.F.)

	EndIf
EndIf

Begin Sequence
	// Se nao estiver em carteira , se ja houve baixa ou se ja foi solicitada uma transferencia,
	// nao permite nova transferencia
	If !(SE1->E1_SITUACA $ "0FG")			.Or. ;
		SE1->E1_SALDO != SE1->E1_VALOR	.Or.;
		!Empty(SE1->E1_NUMSOL)
		Help(" ",1,"FIN62001")
		Break// Vai para a primeira linha apos o end sequence
	Endif

	//Template GEM - nao podem ser liquidados/reliquidados os titulos do GEM pelo financeiro.
	If HasTemplate("LOT") .And. !Empty(SE1->E1_NCONTR)
		IW_MSGBOX(STR0019,STR0015,"STOP") //"Não é permitida a inclusão da solicitação de transferência para titulos do template GEM. "   "Atenção"
		Break// Vai para a primeira linha apos o end sequence
	EndIf

	// Se for uma fatura cancelada
	// nao permite a inclusao da solicitacao da transferencia
	If SE1->E1_STATUS == "C"
		IW_MSGBOX(STR0040, STR0015,"STOP")  //"Fatura cancelada. Não é permitida a inclusão da solicitação de transferência"##"Atenção"
		Break// Vai para a primeira linha apos o end sequence
	Endif
	// Se for um titulo de abatimento
	// nao permite a inclusao da solicitacao da transferencia
	If SE1->E1_TIPO $ MVIRABT+"/"+MVCSABT+"/"+MVCFABT+"/"+MVPIABT+"/"+MVABATIM
		IW_MSGBOX(STR0041, STR0015,"STOP")  //"Não é permitida a inclusão da solicitação de transferência para titulos de abatimento. Por favor posicione sobre o titulo principal para efetuar a solicitação."##"Atenção"
		Break // Vai para a primeira linha apos o end sequence
	Endif
	dbSelectArea("SE6")
	DbSetOrder(4)
	If !Empty(SE1->E1_NUMSOL) .And.;
		MsSeek(xFilial("SE6")+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_FILORIG))
		Help( " ", 1, "FIN62004",,STR0005+CHR(13)+STR0006 + SE6->E6_FILDEB, 4, 0) //"Já existe solicitação de transferência do titulo"###"para a filial "
		Break // Vai para a primeira linha apos o end sequence
	Endif

	If !lF620Auto
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica tabela de check-list de transferencia  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SX5")
		dbSeek(xFilial("SX5")+"G2")
		While SX5->(X5_FILIAL+X5_TABELA) == xFilial("SX5")+"G2"
			AAdd( aCheck,{.F., X5Descri()})
			dbSkip()
		End
		
		dbSelectArea("SE6")
		DbSetOrder(1)
		RegToMemory("SE6",.F.)
		M->E6_FILDEB	:= CriaVar("E6_FILDEB")
		
		If !lPanelFin .And. !lPrjCni
			M->E6_FILDEB	:= cFilAnt
		EndIf
		
		M->E6_CLIENTE	:= CriaVar("E6_CLIENTE")
		M->E6_LOJA		:= CriaVar("E6_LOJA")

		If !lPanelFin .And. !lPrjCni .And. !F620VldCli( M->E6_FILDEB, M->E6_CLIENTE, M->E6_LOJA )
			M->E6_CLIENTE	:= Space(Len(SE6->E6_CLIENTE))
			M->E6_LOJA		:= Space(Len(SE6->E6_LOJA))
		EndIf
		
        if lPrjCni
			M->E6_TIPOPER	:= CriaVar("E6_TIPOPER")
        EndIf
        
		dbSelectArea("SE1")
		RegToMemory("SE1",.F.)
	
		DEFINE MSDIALOG oDlg TITLE cCadastro OF oMainWnd PIXEL FROM 0,0 TO 500,708
	
		@  04, 03 TO 100, 352 OF oDlg  PIXEL LABEL STR0007 //"Dados do título a transferir"
		MsMGet():New("SE1",SE1->(RecNo()),2,,,,,{11,7,95,349},,3,,,,,,.T.)
		
		@ 101, 03 TO 160, 352 OF oDlg  PIXEL LABEL STR0008 //"Check-List para transferência"
		@ 108, 07 LISTBOX oCheck VAR cCheck Fields HEADER "",STR0009  SIZE 341,50 ON RIGHT CLICK ListBoxAll(108,7,@oCheck,oOk,oNo,@aCheck) NoScroll OF oDlg PIXEL //"Itens para checagem"
		oCheck:SetArray(aCheck)
		oCheck:bLine := { || {If(aCheck[oCheck:nAt,1],oOk,oNo),aCheck[oCheck:nAt,2]}}
		oCheck:bLDblClick := {|| aCheck[oCheck:nAt][1] := !aCheck[oCheck:nAt][1], oCheck:DrawSelect()}
		         
		If lPrjCni
			@ 161, 03 TO 230, 352 OF oDlg  PIXEL LABEL STR0010 //"Dados da Transferência"

			@ 172, 07 SAY STR0032 OF oDlg  PIXEL  			////"Tipo Operação"
			@ 170, 43 COMBOBOX oCombo VAR M->E6_TIPOPER ITEMS aCombo SIZE 100,8 PIXEL OF oDlg
	//		@ 170, 43 MSGET M->E6_TIPOPER OF oDlg  SIZE 100,8 PIXEL VALID CheckSx3("E6_TIPOPER",M->E6_TIPOPER) 
	
			@ 184, 07 SAY STR0033 OF oDlg  PIXEL  			////"Codigo Rateio"
			@ 182, 43 MSGET cRatFin  OF oDlg  SIZE /*25*/50,8 PIXEL F3 "FRX" VALID ExistCpo("FRX",cRatFin) 
			@ 182, 93 MSGET cDescRat WHEN {|| cDescRat := Posicione("FRX",1,xFilial("FRX")+cRatFin,"FRX_DESC"),.F.} OF oDlg PIXEL SIZE 135,8
	
			@ 196, 07 SAY STR0011 OF oDlg  PIXEL  //"Filial de Débito"
			@ 194, 43 MSGET M->E6_FILDEB OF oDlg  WHEN (Empty(cRatFin)) SIZE /*25*/50,8 PIXEL F3 "SM0" VALID CheckSx3("E6_FILDEB",M->E6_FILDEB)
			@ 196, 93 SAY STR0012 OF oDlg  PIXEL //"Cliente a Débito"
			@ 194,135 MSGET M->E6_CLIENTE OF oDlg  WHEN (Empty(cRatFin)) SIZE 50,8  PIXEL F3 "SA1" VALID CheckSx3("E6_CLIENTE",M->E6_CLIENTE) 
			@ 194,130+Len(M->E6_CLIENTE)+50 MSGET M->E6_LOJA OF oDlg WHEN (Empty(cRatFin)) SIZE 20,8 PIXEL VALID CheckSx3("E6_LOJA",M->E6_LOJA) 
			@ 194,130+Len(M->E6_CLIENTE+M->E6_LOJA)+71	MSGET cNomCli WHEN {||cNomCli := Posicione("SA1",1,xFilial("SA1")+M->E6_CLIENTE+M->E6_LOJA,"A1_NOME"),.F.} OF oDlg  PIXEL SIZE 135,8
	
			@ 205, 07 SAY STR0013 OF oDlg  PIXEL  //"Histórico"
			@ 205, 43 GET oMemo VAR cHistDeb OF oDlg MEMO SIZE 300,20 PIXEL FONT oDlg:oFont COLOR CLR_BLACK,CLR_HGRAY  
					oMemo:bRClicked := {||AllwaysTrue()}
		
			If lPanelFin  //Chamado pelo Painel Financeiro					
				ACTIVATE MSDIALOG oDlg CENTERED ON INIT FaMyBar(oDlg,;
				{||If(Fa620TOk(oDlg,aCheck,M->E6_FILDEB,M->E6_CLIENTE,M->E6_LOJA,cRatFin,lF620Auto),(nOpcA:=1,oDlg:End()),nOpcA:=0)},;
				{||nOpcA:=0,oDlg:End()},,,.F.,.F.)	
		    Else	
				DEFINE SBUTTON FROM 233, 290 TYPE 1 ACTION (If(Fa620TOk(oDlg,aCheck,M->E6_FILDEB,M->E6_CLIENTE,M->E6_LOJA,cRatFin,lF620Auto),(nOpcA:=1,oDlg:End()),nOpcA:=0)) ENABLE OF oDlg
				DEFINE SBUTTON FROM 233, 320 TYPE 2 ACTION (nOpcA:=0,oDlg:End()) ENABLE OF oDlg
				ACTIVATE MSDIALOG oDlg CENTERED
			Endif

		Else
			@ 161, 03 TO 230, 352 OF oDlg  PIXEL LABEL STR0010 //"Dados da Transferência"
			@ 172, 07 SAY STR0011 OF oDlg  PIXEL  //"Filial de Débito"
			@ 170, 43 MSGET M->E6_FILDEB OF oDlg  SIZE /*25*/50,8 PIXEL F3 "SM0" VALID CheckSx3("E6_FILDEB",M->E6_FILDEB) HASBUTTON
			@ 172, 93 SAY STR0012 OF oDlg  PIXEL //"Cliente a Débito"
			@ 170,135 MSGET M->E6_CLIENTE OF oDlg  SIZE 50,8  PIXEL F3 "SA1" VALID CheckSx3("E6_CLIENTE",M->E6_CLIENTE) HASBUTTON
			@ 170,130+Len(M->E6_CLIENTE)+50 MSGET M->E6_LOJA OF oDlg  SIZE 20,8 PIXEL VALID CheckSx3("E6_LOJA",M->E6_LOJA) 
			@ 170,130+Len(M->E6_CLIENTE+M->E6_LOJA)+71	MSGET cNomCli WHEN {||cNomCli := Posicione("SA1",1,xFilial("SA1")+M->E6_CLIENTE+M->E6_LOJA,"A1_NOME"),.F.} OF oDlg  PIXEL SIZE 135,8
			@ 185, 07 SAY STR0013 OF oDlg  PIXEL  //"Histórico"
			@ 185, 43 GET oMemo VAR cHistDeb OF oDlg MEMO SIZE 300,40 PIXEL FONT oDlg:oFont COLOR CLR_BLACK,CLR_HGRAY
			
			oMemo:bRClicked := {||AllwaysTrue()}
		
			If lPanelFin  //Chamado pelo Painel Financeiro					
				ACTIVATE MSDIALOG oDlg CENTERED ON INIT FaMyBar(oDlg,;
				{||If(Fa620TOk(oDlg,aCheck,M->E6_FILDEB,M->E6_CLIENTE,M->E6_LOJA),(nOpcA:=1,oDlg:End()),nOpcA:=0)},;
				{||nOpcA:=0,oDlg:End()},,,.F.,.F.)
		
		    Else	
				DEFINE SBUTTON FROM 233, 290 TYPE 1 ACTION (If(Fa620TOk(oDlg,aCheck,M->E6_FILDEB,M->E6_CLIENTE,M->E6_LOJA),(nOpcA:=1,oDlg:End()),nOpcA:=0)) ENABLE OF oDlg
				DEFINE SBUTTON FROM 233, 320 TYPE 2 ACTION (nOpcA:=0,oDlg:End()) ENABLE OF oDlg
				ACTIVATE MSDIALOG oDlg CENTERED
			Endif
		EndIf
		
	
	Else

		dbSelectArea("SE6")
		DbSetOrder(1)
		RegToMemory("SE6",.F.)
		M->E6_FILDEB	:= CriaVar("E6_FILDEB")
		M->E6_CLIENTE	:= CriaVar("E6_CLIENTE")
		M->E6_LOJA		:= CriaVar("E6_LOJA")   
		
		dbSelectArea("SE1")
		RegToMemory("SE1",.F.)
		
		aValidGet := {}
		If lF620Auto
			if lPrjCni
				If (nT := ascan(aRotAuto,{|x| x[1]="E6_TIPOPER"}) ) > 0
					Aadd(aValidGet,{"E6_TIPOPER" ,PAD(aRotAuto[nT,2],TamSx3("E6_TIPOPER")[1]),"CheckSx3('E6_TIPOPER',M->E6_TIPOPER)",.t.})
		    	EndIf
			EndIf
			
			If (nT := ascan(aRotAuto,{|x| x[1]='E6_FILDEB'}) ) > 0
				Aadd(aValidGet,{'E6_FILDEB' ,PAD(aRotAuto[nT,2],TamSx3("E6_FILDEB")[1]),"CheckSx3('E6_FILDEB',M->E6_FILDEB)",.t.})
			EndIf
			If (nT := ascan(aRotAuto,{|x| x[1]='E6_CLIENTE'}) ) > 0
				Aadd(aValidGet,{'E6_CLIENTE' ,PAD(aRotAuto[nT,2],TamSx3("E6_CLIENTE")[1]),"CheckSx3('E6_CLIENTE',M->E6_CLIENTE)",.t.})
			EndIf
			If (nT := ascan(aRotAuto,{|x| x[1]='E6_LOJA'}) ) > 0
				Aadd(aValidGet,{'E6_LOJA' ,PAD(aRotAuto[nT,2],TamSx3("E6_LOJA")[1]),"CheckSx3('E6_LOJA',M->E6_LOJA) ",.t.})
			EndIf
			If (nT := ascan(aRotAuto,{|x| x[1]='AUTHISTDEB'}) ) > 0
				Aadd(aValidGet,{'AUTHISTDEB' ,aRotAuto[nT,2],".T.",.t.})
			EndIf                      
		
			If lPrjCni
		
				If (nT := ascan(aRotAuto,{|x| x[1]="AUTRATFIN"}) ) > 0
					Aadd(aValidGet,{"AUTRATFIN" ,aRotAuto[nT,2],"F641IncRat('FINA620',2,cRatFin,4,,lF620Auto)",.t.})
				EndIf
				AAdd( aCheck,{.T., STR0034 })                ////"Transferência/Distribuição Automática"
				If SE2->(MsVldGAuto(aValidGet)) .and. Fa620TOk(oDlg,aCheck,M->E6_FILDEB,M->E6_CLIENTE,M->E6_LOJA,cRatFin,lF621Auto)
					nOpcA:=1
				Else
					nOpcA:=0
				EndIf
		
			Else
				AAdd( aCheck,{.T., "Transferência Automática" })
				If SE2->(MsVldGAuto(aValidGet)) .and. Fa620TOk(oDlg,aCheck,M->E6_FILDEB,M->E6_CLIENTE,M->E6_LOJA)
					nOpcA:=1
				Else
					nOpcA:=0
				EndIf
			EndIf   
		EndIf
	Endif
	If nOpcA == 1
	
		if lPrjCni
			If ! Fa620Grava(M->E6_FILDEB,M->E6_CLIENTE,M->E6_LOJA,cHistDeb,cRatFin,M->E6_TIPOPER)
				IW_MSGBOX(STR0014, STR0015, "STOP") //"Solicitação não efetuada, tente novamente"###"Atenção"
			Else
				lRet := .T.
			Endif
		Else
			If ! Fa620Grava(M->E6_FILDEB,M->E6_CLIENTE,M->E6_LOJA,cHistDeb)
				IW_MSGBOX(STR0014, STR0015, "STOP") //"Solicitação não efetuada, tente novamente"###"Atenção"
			Else
				lRet := .T.
			Endif
		EndIf
		
	Endif
End Sequence

cFilAnt	:= cFilBack
RestArea(aArea)

If nOpcA !=0
	lRetMBrow := .T.
EndIf
	                                   
Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Fa620Grava³ Autor ³ Claudio D. de Souza   ³ Data ³ 26/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava as solicitacoes de transferencia de debito           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Fa620Grava(cFilDeb,cCliDeb,cLojaDeb,cHistDeb)			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMS                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

STATIC FUNCTION Fa620Grava(cFilDeb,cCliDeb,cLojaDeb,cHistDeb,cRatFin,cTpOper)
Local lPrjCni :=  FindFunction("ValidaCNI") .And. ValidaCNI()
Local lRet :=.F.      

Local nResto 	:= 0 //SE1->E1_VALOR
Local nOrigem	:= 0
Local nDestino 	:=0
Local cChave 	
Local cNumSol	:= ""
Local cFilOld := cFilAnt
Local cFilBak	 := cFilAnt	 //Apenas para restaurar de pois do processamento
Local lCompSE1 :=  FWModeAccess("SE1",3)== "C" .AND. FWModeAccess("SE1",2)== "C"  .AND. FWModeAccess("SE1",1)== "C"
Local lCompSE6 :=  FWModeAccess("SE6",3)== "C" .AND. FWModeAccess("SE6",2)== "C"  .AND. FWModeAccess("SE6",1)== "C"

Default cRatFin := ''
Default cTpOper := ''

If (lCompSE1 .AND. lCompSE6) .AND. (cCliDeb == SE1->E1_CLIENTE) 
	MsgStop(STR0037)  //"As tabelas SE6/SE1 devem ter o mesmo compartilhamento. Verifique com Administrador."
		cFilAnt	:= cFilBak
	Return
Endif  

if lPrjCni
	cChave 	:= "SE1"+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_CLIENTE+SE1->E1_LOJA
EndIf


cFilAnt := cFilDeb // A transferencia deve ser gravada na filial de Destino (Debito) 

BEGIN TRANSACTION   
	if lPrjCni
		If RecLock("SE1",.F.)
	        If Empty(cRatFin)
				If RecLock("SE6",.T.)
					lRet := .T.
					SE6->E6_FILIAL		:= xFilial("SE6")
					SE6->E6_FILORIG		:= SE1->E1_FILORIG
					SE6->E6_TIPOSOL		:= "R"
					SE6->E6_NUMSOL		:= GetSxENum("SE6", "E6_NUMSOL","E6_NUMSOL"+cEmpAnt)
					SE6->E6_DATSOL		:= dDataBase
					SE6->E6_HORSOL		:= StrTran(Left(Time(),5),":","")
					SE6->E6_PREFIXO		:= SE1->E1_PREFIXO
					SE6->E6_NUM			:= SE1->E1_NUM
					SE6->E6_PARCELA		:= SE1->E1_PARCELA
					SE6->E6_TIPO   		:= SE1->E1_TIPO
					SE6->E6_VALOR  		:= SE1->E1_VALOR
					SE6->E6_SITSOL   	:= "1" // Em aberto
					SE6->E6_USRSOL   	:= RetCodUsr() 
					SE6->E6_CLIENTE		:= cCliDeb
					SE6->E6_LOJA		:= cLojaDeb
					SE6->E6_FILDEB		:= cFilDeb
					SE6->E6_TIPOPER		:= cTpOper
					// Grava historico
					MSMM(SE6->E6_CDHSOL,,,cHistDeb,1,,,"SE6","E6_CDHSOL")
					MsUnlock()
					ConfirmSx8()
				Endif
		    Else
				cNumSol := GetSxENum("SE6", "E6_NUMSOL","E6_NUMSOL"+cEmpAnt)
				ConfirmSx8()
				dbSelectArea("FRY")
				dbSetOrder(2)
				dbSeek(xFilial("FRY")+SubStr(cChave+Space(TamSX3("FRY_CHAVE")[1]),1,TamSX3("FRY_CHAVE")[1]),.t.)
				While !eof() .and. SubStr(cChave+Space(TamSX3("FRY_CHAVE")[1]),1,TamSX3("FRY_CHAVE")[1]) == FRY->FRY_CHAVE
	                If FRY->FRY_TPENT == "2"
	                
						If RecLock("SE6",.T.)
							lRet := .T.
							SE6->E6_FILIAL		:= FRY->(FRY_EMPDES+FRY_UNDDES+FRY_FILDES)
							SE6->E6_FILORIG		:= xFilial("SE6")
							SE6->E6_TIPOSOL		:= "R"
							SE6->E6_NUMSOL		:= cNumSol
							SE6->E6_DATSOL		:= dDataBase
							SE6->E6_HORSOL		:= StrTran(Left(Time(),5),":","")
							SE6->E6_PREFIXO		:= SE1->E1_PREFIXO
							SE6->E6_NUM			:= SE1->E1_NUM
							SE6->E6_PARCELA		:= SE1->E1_PARCELA
							SE6->E6_TIPO   		:= SE1->E1_TIPO
							SE6->E6_VALOR  		:= Round(SE1->E1_VALOR*((((100*(FRY->FRY_PEREMP/100))*(FRY->FRY_PERUND/100))*(FRY->FRY_PERCEN/100))/100),2)
							nDestino += SE6->E6_VALOR
							SE6->E6_SITSOL   	:= "1" // Em aberto
							SE6->E6_USRSOL   	:= RetCodUsr() 
							SE6->E6_CLIENTE		:= FRY->FRY_CLIENT
							SE6->E6_LOJA		:= FRY->FRY_LOJCLI
							SE6->E6_FILDEB		:= FRY->(FRY_EMPDES+FRY_UNDDES+FRY_FILDES)
							SE6->E6_TIPOPER		:= cTpOper
							// Grava historico
							MSMM(SE6->E6_CDHSOL,,,cHistDeb,1,,,"SE6","E6_CDHSOL")
							MsUnlock()
						Endif
	                Else
						nOrigem := Round(SE1->E1_VALOR*((((100*(FRY->FRY_PEREMP/100))*(FRY->FRY_PERUND/100))*(FRY->FRY_PERCEN/100))/100),2)
					EndIf
					dbSelectArea("FRY")
					dbSkip()
	
				EndDo
		    	
		    	nResto := nOrigem - nDestino
		    	If nResto <> 0
					RecLock("SE6",.F.)
						SE6->E6_VALOR  		:= SE6->E6_VALOR + nResto
					MsUnlock()
				EndIf
				SE1->E1_RATFIN				:= "1"
	 
			EndIf	
	
			SE1->E1_NUMSOL		:= SE6->E6_NUMSOL
			If SpbInUse() .AND. Trim(SE1->E1_MODSPB) == "" 
				SE1->E1_MODSPB := "1"
			EndIf
			If Trim(SE1->E1_SCORGP) == "" 
				SE1->E1_SCORGP := "2"
			EndIf
			If Trim(SE1->E1_FLUXO) == "" 
				SE1->E1_FLUXO := "S"
			EndIf
			If Trim(SE1->E1_MULTNAT) == "" 
				SE1->E1_MULTNAT := "2"
			EndIf
			MsUnlock()
		Endif
			
	Else
		If RecLock("SE1",.F.)
			If RecLock("SE6",.T.)
				lRet := .T.
				SE6->E6_FILIAL		:= xFilial("SE6")
				SE6->E6_FILORIG		:= SE1->E1_FILORIG
				SE6->E6_NUMSOL		:= GetSx8Num("SE1","E1_NUMSOL","E1_NUMSOL" + cEmpAnt)										
				SE6->E6_DATSOL		:= dDataBase
				SE6->E6_HORSOL		:= StrTran(Left(Time(),5),":","")
				SE6->E6_PREFIXO		:= SE1->E1_PREFIXO
				SE6->E6_NUM			:= SE1->E1_NUM
				SE6->E6_PARCELA		:= SE1->E1_PARCELA
				SE6->E6_TIPO   		:= SE1->E1_TIPO
				SE6->E6_SITSOL   	:= "1" // Em aberto
				SE6->E6_USRSOL   	:= RetCodUsr() 
				SE6->E6_CLIENTE		:= cCliDeb
				SE6->E6_LOJA		:= cLojaDeb
				SE6->E6_FILDEB		:= cFilDeb
				// Grava historico
				MSMM(SE6->E6_CDHSOL,,,cHistDeb,1,,,"SE6","E6_CDHSOL")
				SE1->E1_NUMSOL		:= SE6->E6_NUMSOL
				If SpbInUse() .AND. Trim(SE1->E1_MODSPB) == "" 
					SE1->E1_MODSPB := "1"
				EndIf
				If Trim(SE1->E1_SCORGP) == "" 
					SE1->E1_SCORGP := "2"
				EndIf
				If Trim(SE1->E1_FLUXO) == "" 
					SE1->E1_FLUXO := "S"
				EndIf
				If Trim(SE1->E1_MULTNAT) == "" 
					SE1->E1_MULTNAT := "2"
				EndIf
				If SE1->( FieldPos('E1_RATFIN') ) > 0
					If Trim(SE1->E1_RATFIN) == ""
						SE1->E1_RATFIN := "2"
					EndIf
				EndIf
				MsUnlock()
				ConfirmSx8()
			Endif
			MsUnlock()
		Endif
	EndIf
END TRANSACTION

cFilAnt := cFilOld

RETURN lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Fa620TOk  ³ Autor ³ Claudio D. de Souza   ³ Data ³ 26/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validar o botao Ok na inclusao das solic de transf de debito³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Fa620TOk(oDlg,aCheck,cFilDeb,cCliDeb)					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMS                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION Fa620TOk(oDlg,aCheck,cFilDeb,cCliDeb,cLojaDeb,cRatFin,lF620Auto)
Local lPrjCni :=  FindFunction("ValidaCNI") .And. ValidaCNI()
Local lRet := .T.
Local aArea := {}
    
Default cRatFin  := ''
Default lF620Auto:= .F.

// Se todos os itens do check-list estiverem marcados, autoriza a transferencia.
aEval(aCheck, {|e| lRet := lRet .And. e[1] } )

If lRet  
	if lPrjCni
		//If SE1->E1_FILDEB == cFilDEb .And. SE1->E1_CLIENTE == cCliDeb .And. SE1->E1_LOJA==cLojaDeb
		//	lRet := .F.
		//	Help(" ",1,"FIN62002")
		//Endif
		If lRet .And. cEmpAnt != SM0->M0_CODIGO
			lRet := .F.
			IW_MSGBOX(STR0017, STR0015, "STOP") // "A empresa destino deve ser igual a empresa origem"
		Endif	     
		
		If !Empty(cRatFin)
			lRet := F641IncRat("FINA620",2,cRatFin,4,,lF620Auto)
		EndIf

	Else
		If SE1->E1_FILORIG == cFilDEb .And. SE1->E1_CLIENTE == cCliDeb .And. SE1->E1_LOJA == cLojaDeb
			lRet := .F.
			Help(" ",1,"FIN62002")
		Endif
		If lRet .And. !F620VldCli( cFilDeb, cCliDeb, cLojaDeb ) 
			lRet := .F.
			Help(" ",1,"FIN62002")
		Endif
		If lRet .And. cEmpAnt != SM0->M0_CODIGO
			lRet := .F.
			IW_MSGBOX(STR0017, STR0015, "STOP") // "A empresa destino deve ser igual a empresa origem"
		Endif
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Tratamento para impedir a mudança de cliente na transferência ³
	//³ de títulos entre filiais mantendo o ISS na origem             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet .And. !GetNewPar( "MV_TRFISSF" , .T. ) .And. ( SE1->E1_CLIENTE <> cCliDeb .Or. SE1->E1_LOJA <> cLojaDeb ) 
		aArea    := GetArea()
		SE1->( dbSetOrder( 1 ) )//E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
		If SE1->( dbSeek( SE1->(E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+;
			/*E1_TIPO*/Pad( MVISABT , Len( E1_TIPO ) ) ) ) )
			lRet := .F.
			IW_MSGBOX(STR0044, STR0015, "STOP") //"Não é possível transferir o título mantendo abatimento(s) na origem e alterando o cliente."###"Atenção"			
		EndIf
		RestArea( aArea )
	EndIf

Else
	IW_MSGBOX(STR0016, STR0015,"STOP") //"É necessário que todos os itens do check-list sejam verificados para efetuar a solicitação"###"Atenção"
Endif

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Fa620Leg    ³ Autor ³ Claudio D. de Souza ³ Data ³ 27.03.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria uma janela contendo a legenda da mBrowse ou retorna a ³±±
±±³          ³ para o BROWSE                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA620                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Fa620Leg(nReg)

Local aLegenda := {	{"BR_VERDE", STR0020 },;	 
					{"BR_VERMELHO", STR0021 },;		 
					{"BR_PRETO", STR0022} }
Local uRetorno := .T.

If nReg = Nil	// Chamada direta da funcao onde nao passa, via menu Recno eh passado
	uRetorno := {}
	Aadd(uRetorno, { "E1_STATUS#'C' .And. E1_NUMSOL=' '", aLegenda[1][1] } )
	Aadd(uRetorno, { "E1_STATUS#'C' .And. E1_NUMSOL#' '", aLegenda[2][1] } )
	Aadd(uRetorno, { "E1_STATUS='C'", aLegenda[3][1] } )
Else
	BrwLegenda(cCadastro, "Legenda",aLegenda)
Endif

Return uRetorno

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AjustaSx5   ³ Autor ³ Claudio D. de Souza ³ Data ³ 05.08.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria tabela G2 (Check-list de transferencia					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA620                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSx5(cTabela,aTabela,aDescri)
Local aAreaSx5 := SX5->(GetArea()) 
Local nX

/*
Estrutura da tabela a ser garavada
aTabela[n][1] = Codigo
aTabela[n][2] = Descricao Portugues
aTabela[n][3] = Descricao Espanhol
aTabela[n][4] = Descricao Ingles

aDescri[1] = Descricao da tabela principal em Portugues
aDescri[2] = Descricao da tabela principal em Espanhol
aDescri[3] = Descricao da tabela principal em Ingles
*/
// Grava a tabela principal, se nao encontra-la
SX5->(MsSeek(xFilial("SX5")+"00"+cTabela))
If !(SX5->(!Eof()) .And. SX5->(X5_FILIAL+"00"+ALLTRIM(X5_CHAVE)) == xFilial("SX5")+"00"+AllTrim(cTabela))
	Reclock("SX5",.T.)
	SX5->X5_FILIAL := xFilial("SX5")
	SX5->X5_TABELA := "00"
	SX5->X5_CHAVE  := cTabela
	SX5->X5_DESCRI := aDescri[1]
	SX5->X5_DESCSPA:= aDescri[2]
	SX5->X5_DESCENG:= aDescri[3]
Endif
For nX := 1 To Len(aTabela)
	SX5->(MsSeek(xFilial("SX5")+cTabela+aTabela[nX][1]))
	// Se nao encontrou a tabela
	If !(SX5->(!Eof()) .And. SX5->(X5_FILIAL+X5_TABELA+ALLTRIM(X5_CHAVE)) == xFilial("SX5")+cTabela+aTabela[nX][1])
		Reclock("SX5",.T.)
		SX5->X5_FILIAL := xFilial("SX5")
		SX5->X5_TABELA := cTabela
		SX5->X5_CHAVE  := aTabela[nX][1]
		SX5->X5_DESCRI := aTabela[nX][2]
		SX5->X5_DESCSPA:= aTabela[nX][3]
		SX5->X5_DESCENG:= aTabela[nX][4]
	Endif
Next


// Procurando a tabela AA para corrigir sua descricao em portugues
SX5->(MsSeek(xFilial("SX5")+"AA"+"03"))
If ! SX5->(Eof())
	If "de protesto" $ SX5->X5_DESCRI
		Reclock("SX5",.F.)
		SX5->X5_DESCRI := "Possui instrução de protesto?"
		MsUnlock()
	EndIf
Endif


// Restaura ambiente
SX5->(RestArea(aAreaSx5))

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Ana Paula N. Silva     ³ Data ³28/11/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados     ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
Local aRotina	:=	{{STR0036	,"AxPesqui", 0 , 1,,.F.},; 	//"Pesquisar"    
                     {STR0037	,"AxVisual", 0 , 2},; 		//"Visualizar"   
                     {STR0038	,"Fa620Inc", 0 , 3},; 		//"Solicitar"    
					 {STR0018	,"Fa620Leg", 0 , 6, ,.F.}}  //"Legenda"     
Return(aRotina)



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FinA620T   ³ Autor ³ Marcelo Celi Marques ³ Data ³ 27.03.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada semi-automatica utilizado pelo gestor financeiro   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA620                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FinA620T(aParam)

	ReCreateBrow("SE1",FinWindow)      	
	cRotinaExec := "FINA620"
	FinA620(,aParam[1])
	ReCreateBrow("SE1",FinWindow)      	

	dbSelectArea("SE1")
	
	INCLUI := .F.
	ALTERA := .F.

Return .T.	

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Fa620Auto  ³ Autor ³ Acacio Egas          ³ Data ³ 20.02.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada automatica para geração de transferencia e         ³±±
±±³Descri‡…o ³ aprovacao.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA620                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Fa620Auto(nRecSe1,cfilDest,cHist, lAprov, lMsgErro,cRatFinAut,cTipoOP)
Local lPrjCni :=  FindFunction("ValidaCNI") .And. ValidaCNI()
Local aVetor 	:= {}
Local cFilbak	:= cFilAnt
Local lRet		:= .F.
Local IsAuto	:= Type("lMsErroAuto")<>"U"
Local cQuery 		:= "" 

Default nRecSe1 := SE1->(RECNO())
Default cHist	 := "Estorno de Transferencia de titulo entre filiais."
Default lAprov	 := .F.
Default lMsgErro:= .F.
Default cRatFinAut := ''
Default cTipoOP := ''

If	!IsAuto
	lMsErroAuto := .F.
EndIf

DbSelectArea("SE1")
DbGoto(nRecSe1)
                    
if lPrjCni
	aVetor :={{"E6_FILDEB"	,cfilDest,Nil},;
   			  {"E6_CLIENTE"	,SE1->E1_CLIENTE,Nil},;
			  {"E6_LOJA"	,SE1->E1_LOJA,Nil},;
			  {"E6_TIPOPER"	,cTipoOP,Nil},;
		  	  {"AUTHISTDEB"	,cHist,Nil},;
			  {"AUTRATFIN"	,cRatFinAut,Nil}}
Else
	aVetor :={{"E6_FILDEB"	,cfilDest,Nil},;
			  {"E6_CLIENTE"	,SE1->E1_CLIENTE,Nil},;
			  {"E6_LOJA"	,SE1->E1_LOJA,Nil},;
			  {"AUTHISTDEB"	,cHist,Nil}}
EndIf              

If !IsAuto
	MSExecAuto({|x,y| Fina620(x,y)},aVetor,3) //Inclusao de Solicitação de transferencia
Else
	lRet	:= Fina620(aVetor,3)
EndIf
If !lMsErroAuto
    
	if lPrjCni
		If lAprov
			cQuery := "SELECT SE6.*,R_E_C_N_O_ RECNOSA6 FROM " + RetSqlName( "SE6" ) + " SE6 "
			cQuery += "WHERE D_E_L_E_T_<>'*' " //AND E6_FILORIG='"+xFilial("SE6")+"' "
			cQuery += "AND E6_NUMSOL='" + SE1->E1_NUMSOL + "' "
			cQuery += "AND E6_TIPOSOL='R' "
	
			cQuery := ChangeQuery( cQuery ) 
			dbUseArea( .t., "TOPCONN", Tcgenqry( , , cQuery ), "TMPSE6", .F., .T. )
	
			TMPSE6->(dbGoTop())
			While !TMPSE6->(eof())
				SE6->(dbGoto(TMPSE6->RECNOSA6))
				SE1->(DbGoto(nRecSe1))
				aVetor :={{"E6_NUMSOL"	,SE1->E1_NUMSOL,Nil}}
				cFilAnt	:= TMPSE6->E6_FILDEB
				If	!IsAuto
					MSExecAuto({|x,y| Fina630(x,y)},aVetor,3) //Aprovação Automatica da transferencia
				Else
					lRet	:= Fina630(aVetor,3)
				EndIf
				cFilAnt	:= cFilbak
				If lMsErroAuto
					lRet	:= .F.
				    Exit
				EndIf
				TMPSE6->(dbSkip())
			EndDo
			
			TMPSE6->(DbCloseArea())
		Else
			lRet	:= .T.
		Endif

	Else
		If lAprov
			aVetor :={{"E6_NUMSOL"	,SE1->E1_NUMSOL,Nil}}
		
			cFilAnt	:= SE6->E6_FILDEB
			
			If	!IsAuto
				MSExecAuto({|x,y| Fina630(x,y)},aVetor,3) //Aprovação Automatica da transferencia
			Else
				lRet	:= Fina630(aVetor,3)
			EndIf
			
			cFilAnt	:= cFilbak
			
			If !lMsErroAuto
			
				lRet	:= .T.
				
			EndIf
	
		Else
			lRet	:= .T.
		Endif
    EndIf
    
Endif

If lMsgErro .and. lMsErroAuto
	mostraerro()
Endif

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Fa620Estor ³ Autor ³ Acacio Egas          ³ Data ³ 20.02.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada automatica para estorno de transferencia e         ³±±
±±³Descri‡…o ³ aprovacao.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA620                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Fa620Estor(nRecSe1,lMsgErro)

Local aVetor 	:= {}
Local cFilbak	:= cFilAnt
Local lRet		:= .F.
Local IsAuto	:= Type("lMsErroAuto")<>"U"

Default nRecSe1 := SE1->(RECNO())
Default lMsgErro:= .F.

If	!IsAuto
	lMsErroAuto := .F.
EndIf

DbSelectArea("SE1")
DbGoto(nRecSe1)

If !Empty(SE1->E1_NUMSOL)

	aVetor :={{"E6_NUMSOL"	,SE1->E1_NUMSOL,Nil}}
	
	cFilAnt	:= SE6->E6_FILDEB
	
	If !IsAuto
		MSExecAuto({|x,y| Fina630(x,y)},aVetor,6) //Excluir
	Else
		Fina630(aVetor,6)
	EndIf
	
	cFilAnt	:= cFilbak

	If lMsgErro .and. lMsErroAuto
		If !IsBlind()
			mostraerro()
		EndIf
	Endif
	

Else

	Help(" ",1,"FIN63003",,STR0029,1,0) //"Este titulo não foi utilizado em tranferencia."
	lMsErroAuto := .T.
	
EndIf	


Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Fa620Stat  ³ Autor ³ Acacio Egas          ³ Data ³ 20.02.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o Status do titulo na rotina de transferencia.     ³±±
±±³          ³ 0= Titulo Normal;                                          ³±±
±±³          ³ 1=Titulo transferido;                                      ³±±
±±³          ³ 2= Titulo de transferencia;                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA620                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Fa620Stat(nRecSe1,aAreaSE6)
Local cQuery
Local nRet	:= 0
Local lPrjCni :=  FindFunction("ValidaCNI") .And. ValidaCNI()

Default nRecSe1	:= SE1->(Recno())

DbSelectArea("SE1")
DbGoto(nRecSe1)

If !Empty(SE1->E1_NUMSOL)
	
	DbSelectArea("SE6")
	DbSetOrder(3)
	If DbSeek(xFilial("SE6")+SE1->E1_NUMSOL) .and. SE6->E6_SITSOL=="2"
		nRet := 1
		aAreaSE6	:= SE6->(GetArea())
	EndIf

Else
	
	cQuery := "SELECT R_E_C_N_O_ REC FROM " + RetSqlName( "SE6" ) + " "
	cQuery += "WHERE D_E_L_E_T_<>'*' AND E6_FILDEB='" + SE1->E1_FILIAL + "' AND "
	cQuery += "E6_PREFIXO='" + SE1->E1_PREFIXO + "' AND E6_NUM='" + SE1->E1_NUM + "' AND "
	cQuery += "E6_PARCDES='" + SE1->E1_PARCELA + "' AND E6_TIPO='" + SE1->E1_TIPO + "' "
	If lPrjCni
		cQuery := ChangeQuery( cQuery ) 
	EndIf

	dbUseArea( .t., "TOPCONN", Tcgenqry( , , cQuery ), "TMPSE6", .F., .T. )
	If TMPSE6->(!Eof()) 
		DbSelectArea("SE6")
		DbSetOrder(3)
		DbGoto(TMPSE6->(REC))
		SE6->(GetArea())
		nRet := 2
	EndIf
	TMPSE6->(DbCloseArea())

EndIf

Return nRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³F620VldCliºAutor  ³Microsiga           º Data ³  11/10/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida Cliente/loja na Filial digitada para transferencia   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function F620VldCli( cFilDeb, cCliDeb, cLojaDeb )
Local lRet := .F.
Local aArea := GetArea()
Local aAreaSA1 := SA1->( GetArea() )
Local cFilOld := cFilAnt

cFilAnt := cFilDeb
dbSelectArea( "SA1" )
dbSetOrder( 1 )
lRet := MsSeek( xFilial("SA1")+cCliDeb+cLojaDeb )
cFilAnt := cFilOld

RestArea(aAreaSA1)
RestArea(aArea)

Return( lRet ) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³F620VldFilºAutor  ³Microsiga           º Data ³  11/10/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida Filial digitada para transferencia                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function F620VldFil(cFilAux)
Local lRet := .F.
//primeiro verificar se filial existe no Grupo Empresa
lRet := FWFilExist(cEmpAnt,cFilAux)

If lRet

	If !lGestao
		aFilValido := FWAllFilial(,,cEmpAnt)   //este array contera as filiais validas
		If Empty(aFilValido)
			lRet := .F.
		EndIf
	Else  //se gestao corporativa
		lCompSA1Emp := ( FWModeAccess("SA1",1) == "C" )
		lCompSA1Uni := ( FWModeAccess("SA1",2) == "C" )
		lCompSA1Fil := ( FWModeAccess("SA1",3) == "C" )
		aFilValido := F620FilArr( lCompSA1Emp, lCompSA1Uni, lCompSA1Fil )  ////este array contera as filiais validas
		If Empty(aFilValido)
			lRet := .F.
		EndIf
	EndIf
	
	lRet := lRet .And. ( aScan( aFilValido, cFilAux) > 0 )
	
EndIf

If !lRet
	Help(" ",1,"A000FI")
EndIf

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³F620FilArrºAutor  ³Microsiga           º Data ³  11/10/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna array com as filiais para transferencia de acordo   º±±
±±º          ³com compartilhamento da tabela SA1                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function F620FilArr( lCompSA1Emp, lCompSA1Uni, lCompSA1Fil )
Local aAuxFil := {}
Local aFilSM0 := AdmAbreSM0()
Local nX := 0

If "E" $ FWSM0Layout() .And. lCompSA1Emp  //se a empresa eh compartilhada uni e fil tb sao

	For nX := 1 TO Len(aFilSM0)
		If aFilSM0[nX, 1] == cEmpAnt
			aAdd(aAuxFil, aFilSM0[nX, 2])
		EndIf
	Next

ElseIf "U" $ FWSM0Layout() .And. lCompSA1Uni  //se a unid neg eh compartilhada fil tb sao

	For nX := 1 TO Len(aFilSM0)
		If aFilSM0[nX, 1] == cEmpAnt
			If aFilSM0[nX, 3] == FwCompany()
				aAdd(aAuxFil, aFilSM0[nX, 2])
			EndIf
		EndIf
	Next

ElseIf "F" $ FWSM0Layout() .And. lCompSA1Fil  //se filial compartilhada

	If "E" $ FWSM0Layout() .And. "U" $ FWSM0Layout()
		For nX := 1 TO Len(aFilSM0)
			If aFilSM0[nX, 1] == cEmpAnt
				If aFilSM0[nX, 3] == FwCompany()
					If aFilSM0[nX, 4] == FWUnitBusiness()
						aAdd(aAuxFil, aFilSM0[nX, 2])
					EndIf
				EndIf
			EndIf
		Next
	Else
		If "E" $ FWSM0Layout()
			For nX := 1 TO Len(aFilSM0)
				If aFilSM0[nX, 1] == cEmpAnt
					If aFilSM0[nX, 3] == FwCompany()
						aAdd(aAuxFil, aFilSM0[nX, 2])
					EndIf
				EndIf
			Next
		EndIf
    EndIf

Else //se for tudo exclusivo

	For nX := 1 TO Len(aFilSM0)
		If aFilSM0[nX, 1] == cEmpAnt
			aAdd(aAuxFil, aFilSM0[nX, 2])
		EndIf
	Next

EndIf

Return(aAuxFil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³F620AjtSx3ºAutor  ³Microsiga           º Data ³  11/10/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta Valid do campo E6_FILDEB                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function F620AjtSx3()

Local aArea := GetArea()
Local aAreaSX3 := SX3->( GetArea() )

DbSelectArea("SX3")
DbSetOrder(2)
MsSeek("E6_FILDEB")

If Empty( SX3->X3_VALID )
	RecLock("SX3", .F.)
	//tem q mudar o cFilAnt para F3 do cad cliente (prox campo da tela) funcionar corretamente 
	Replace X3_VALID With "If( F620VldFil(M->E6_FILDEB), (cFilAnt := M->E6_FILDEB,.T.), .F.)"  
	MsUnLock()
Endif

RestArea(aAreaSX3)
RestArea(aArea)

Return .T.
