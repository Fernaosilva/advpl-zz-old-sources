#INCLUDE "PROTHEUS.CH"
#INCLUDE "GPFERIAS.ch"
#INCLUDE "HEADERGD.CH"
#INCLUDE "TBICODE.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "FONT.CH"
#INCLUDE "COLORS.CH"
/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ GPFERIAS       ³Autor³ABEL RIBEIRO       ³ Data ³26/05/2008³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ
³Descri‡„o ³Rotina de Controle de Ferias das localizacoes:              ³
³          ³- Portugal, Angola, Equador                                 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
³Sintaxe   ³< Vide Parametros Formais >									³ 
ÃÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
³          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.            ³
ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
³Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                    ³
ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
³Marcos Kato  ³09/12/08³      ³Declarado a variavel oPeriodo            ³
³Tiago Malta  ³23/10/09³      ³Criado Validação para angola.            ³ 
ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
³ Uso         ³GPEM330                                                  ³
ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³
ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
³Programador ³ Data   ³ BOPS/FNC  ³  Motivo da Alteracao                ³
ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
³Tiago Malta ³03/02/10³004079/2010³Ajustes na busca dos periodos gozados³
³            ³        ³           ³para angola.                         ³
³Kelly Soares³22/10/10³021849/2010³Localizacao Equador.                 ³
³Kelly Soares³24/11/10³021872/2010³Alteracoes no calculo coletivo (EQU) ³
³Kelly Soares³07/12/10³021872/2010³Atualizacao do periodo aquisitivo cor³
³            ³        ³           ³rente no calculo individual e coleti-³
³            ³        ³           ³vo de ferias do Equador.             ³
³Tiago/Ademar³06/12/10³027819/2010³-Ajustes na tela para portugal, alem ³
³            ³        ³           ³de criar funcoes de atualizacao.     ³
|Alex Fagunde³12/01/11³00001352011³Atender a Nova Interface Totvs 11.5  ³
|            ³        ³           ³	utilizando a funcao MsAdvSize.      ³
³Ademar Jr.  ³15/03/11³029440/2010³-Ajustes para Programacao de Gozo de ³
³            ³        ³           ³ Ferias para portugal.               ³
³Tiago Malta ³21/06/11³014523/2011³Ajustes de telas para a versao 11.5. ³
³Kelly Soares³02/09/11³020964/2011³Ajuste de tela e botao Confirma.     ³
³Kelly Soares³27/10/11³TDUJOF-2011³EQU: Ajuste na busca de periodos e   ³
³            ³        ³           ³datas de inicio e fim de ferias.     ³
³Kelly Soares³23/12/11³TEFSNP-2011³EQU: Ajuste no botao Confirma do cal-³
³            ³        ³           ³culo de ferias coletivas.            ³
³Marcelo F.  ³26/09/12³M12RH02    ³Preparacao para receber chamadas do  ³
³            ³        ³REQ203     ³processo de aprovacao de solicitacao ³
³            ³        ³           ³de ferias do portal protheus.        ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GPFERIAS(cAlias , nReg , nOpc)

Local aArea			:= GetArea()
Local aFilterExp	:=  {} 					//expressao do filtro
Local aRetFiltro							//retorno do filtro

Local bDialogInit							//bloco de inicializacao da janela
Local bNewFiltro							//bloco para inclusao de novos filtros
Local bAltFilter							//bloco para Alteracao do filtro selecionado
Local bFastFilter							//bloco para Filtro Rapido
Local bBtnCalcule							//bloco do botão OK

Local cSvFilAnt		:= cFilAnt
Local lShowDlgFilt	:= .T.					//visualizar a dialog de filtros
Local nOpca 		:= 0

Local oBtnProcessa
Local oBtnEnd
Local oBtnPergunte
Local oCheckPeriodo, oCheckAuto
Local oRadio2
Local oGrpFer, oGrpFun, oGrpGoz 
Local aItens         := {}
Local aOpcao         := {"1="+STR0044,"2="+STR0045," "} //1=Sim 2=Nao
Local oOpcao
Local aTipoLog       := {}

Local cPathFile      := ""
Local cExtRel        := ".##R"
Local bSet15			:= { || NIL }
Local bSet24			:= { || NIL }
Local aAdvSize			:= {}
Local aInfoAdvSize		:= {}
Local aObjSize			:= {}
Local aObjCoords		:= {}
Local aButtons			:= {}

cPathFile := ( __RelDir + "GPFERIAS" + cExtRel ) 

Private aOpcao1         := {}
Private cOpcao1
Private cOpcao       := aOpcao[2]
Private cCpo         := ""
Private cCadastro	 := OemToAnsi(STR0001) // "Programacao de Ferias"
Private cProcesso	 := SRA->RA_PROCES 
Private cPeriodo	 := Space(6)
Private cNumPag		 := Space(2)    
Private cRot		 := Space(3)
Private cCond		 := "1"	// 1 - Somente periodos abertos					
Private lAbortPrint  := .F.
Private oMatricula, oNome,oAdmis,oDataIni, oDataFim, oObserv, oQTDIA, oDlg, oPagto, oDiasFer, oDiasAdi, oDiasAus, oDiasPag, oPerPag
Private _cMatricula, _cNome, _dAdminss , lPagaAdi
Private dDataIni, dPerAquIni, dPerAquFim, dPerPrxIni, dPerPrxFim, oChkGozo, oChkAdic, cNewPer
Private nQtDia, cPagto, mObserv, cVrbFer, _lCheckAuto, nDiasFer, nDiasAdi, nDiasAus, nDiasPag, nAdiPag, nTotFun
Private nRegsProc	 := 0
Private nRecCount	 := 0
Private nQtFalta     := 0                           //Qtde de Faltas no acumulado do Periodo
Private nDiasGozo    := 0                           //Dias de Gozo
Private nDiasFerias  := 0                           //Dias de Ferias Apurado
Private nDiasFerDir  := 0                           //Dias de Ferias de Direito
Private cCrLf    	 := Chr(13) + Chr(10)
Private cFilter		 := ""
Private cExpFiltro	 := ""					//variavel com o retorno do filtro
Private cTabMestra	 := "SRA"				//nome da Tabela Mestra
Private aIndex		 := {}
Private aIndexSRA	 := {}
Private bFiltraBrw	 := { || NIL }
Private lColetiva	 := .F.

Private _nOpcContr   := _nOpcLog := 1
Private aProcessoLog := {}
Private aGPFERLog	 := {}
Private aGPFERTitLog := {}
Private aProcessoTit := {}
Private aPerFerias   := {}         //Periodos de Ferias para calculo de dias de Ferias
Private aPerAtual	 := {}

Private oPeriodo	 := RHPERIODO():New()
Private cTipoDia     := ""
Private cVrbFERAFA   := FGETCODFOL("0786")    //Identificador de Afastamento de  ferias

dbSelectArea("SRA")
Begin Sequence

aAdd( aTipoLog , STR0033 )	// "Substitui"
aAdd( aTipoLog , STR0034 )	// "Adiciona"
_cMatricula    := SRA->RA_MAT
_cNome         := SRA->RA_NOME
_dAdminss      := SRA->RA_ADMISSA
dDataIni       := CTOD("//")     //Data Inicial de Gozo
dDataFim       := CTOD("//")     //Data Final de Gozo
dPerAquIni     := CTOD("")       //Data Inicial do Periodo Aquisitivo
dPerAquFim     := CTOD("")       //Data Final do Periodo Aquisitivo
dPerPrxIni     := CTOD("")       //Data Inicial do Proximo Periodo Aquisitivo
dPerPrxFim     := CTOD("")       //Data Final do Proximo Periodo Aquisitivo

cVrbFer        := ""
_lCheckAuto    := .F.
lRetSR8        := .T.
lRet1          := .T.            //Controle de Processamento
lPerCheio      := .T.
_lCheckPeriodo := .F.
mObserv        := Space(400)
nQTDIA         := 0

IF cPaisLoc $ 'ANG/PTG'
	
	IF EMPTY(FGETCODFOL("0072"))
		MsgInfo( OemToAnsi(STR0062) , OemToAnsi(STR0002) )
		Return()
	ENDIF

  	IF !(fbuscaSRF())
		MsgInfo( OemToAnsi(STR0061) , OemToAnsi(STR0002) )
 		Return()
  	ENDIF
	//-----------------------------------//
	// -- Define Tela de Parametros      //
	//-----------------------------------//
	
	DEFINE FONT oFont1  NAME "Arial" SIZE 0,-10 BOLD

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Monta as Dimensoes dos Objetos         					   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	aAdvSize		:= MsAdvSize()
	aAdvSize[5]		:=	550 //horizontal
	aAdvSize[3]		:=	278 // LARGURA
	aAdvSize[4]		:=	80  // ALTURA	
	aAdvSize[6]		:=  400 //Vertical
	aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 3 , 3 }
	aAdd( aObjCoords , { 000 , 030 , .T. , .F. } )
	aAdd( aObjCoords , { 000 , 030 , .T. , .F. } )
	aAdd( aObjCoords , { 000 , 020 , .T. , .F. } )
	aAdd( aObjCoords , { 000 , 070 , .T. , .F. } )		
	aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )	
	aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )
		
	DEFINE MSDIALOG oDlg TITLE OemToAnsi( cCadastro ) From aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL

	    @ aObjSize[1][1],aObjSize[1][2] GROUP oGrpFun TO aObjSize[1][3],aObjSize[1][4] OF oDlg PIXEL    

		oDlg:lEscClose := .F. // Nao permite sair ao se pressionar a tecla ESC.
		
		@ aObjSize[1][1]+5 , aObjSize[1][2]+5 CHECKBOX oCheckAuto VAR _lCheckAuto PROMPT OemToAnsi( STR0023 ) Valid(VldCktst(@cExpFiltro)) SIZE 55,08 OF oDlg PIXEL; //15,25 
		ON CHANGE VldCktst()
		
		oRadio2	:= TRadMenu():New( aObjSize[1][1]+5,aObjSize[1][2]+100,aTipoLog,Nil,oDlg,,Nil,,,,,,050,008 )
		oRadio2:bSetGet	:= { |nItem| IF( nItem <> NIL , _nOpcLog := nItem , _nOpcLog ) }
		
		@ aObjSize[2][1],aObjSize[2][2] GROUP oGrpFer TO aObjSize[2][3],aObjSize[2][4]  OF oDlg PIXEL

		@ aObjSize[2][1]+5,aObjSize[2][2]+5 SAY OemtoANSI(STR0012) Of oDlg Pixel // "Matrícula" 
		@ aObjSize[2][1]+5,aObjSize[2][2]+70 SAY OemtoANSI(STR0013) Of oDlg Pixel // "Nome do Funcionário" 
		@ aObjSize[2][1]+5,aObjSize[2][2]+220 SAY OemtoANSI(STR0059) Of oDlg Pixel // "Admissao" 
		@ aObjSize[2][1]+15,aObjSize[2][2]+5 GET oMatricula VAR _cMatricula When .F. SIZE 30,08 Of oDlg Pixel 
		@ aObjSize[2][1]+15,aObjSize[2][2]+70 GET oNome VAR _cNome When .F. SIZE 125,08 Of oDlg Pixel 
		@ aObjSize[2][1]+15,aObjSize[2][2]+220 MSGET oAdmis VAR _dAdminss When .F. Picture "@D" SIZE 50,08 Of oDlg Pixel HASBUTTON
		
		@ aObjSize[3][1],aObjSize[3][2] GROUP oGrpFer TO aObjSize[3][3],aObjSize[3][4]  OF oDlg PIXEL
		
		@ aObjSize[3][1]+5,aObjSize[3][2]+5 SAY OemtoANSI(STR0014) Of oDlg Pixel // "Periodo de Ferias"  
		@ aObjSize[3][1]+5,aObjSize[3][2]+80 MSCOMBOBOX cOPCAO1 ITEMS aOpcao1  SIZE 40,10 OF oDlg PIXEL ON CHANGE fbuscaSRF() //84,80 
		
		@ aObjSize[4][1],aObjSize[4][2] GROUP oGrpFer TO aObjSize[4][3],aObjSize[4][4] OF oDlg PIXEL
		
		@ aObjSize[4][1]+5,aObjSize[4][2]+5 	SAY OemtoANSI(STR0060) Of oDlg Pixel // "Periodo de Gozo" 108,25  
		@ aObjSize[4][1]+15,aObjSize[4][2]+5 	SAY OemtoANSI(STR0015) Of oDlg Pixel // "Data Início" 119,25  
		@ aObjSize[4][1]+15,aObjSize[4][2]+45 	MSGET oDataIni VAR dDataIni                   Picture "@D"  SIZE 50,08 Of oDlg Pixel HASBUTTON// 117,55  		
		@ aObjSize[4][1]+15,aObjSize[4][2]+99 	SAY OemtoANSI(STR0018)  of oDlg Pixel // "Qt.Dias: " 119,105 
		@ aObjSize[4][1]+15,aObjSize[4][2]+136 MSGET oQTDIA   VAR nQTDIA    VALID fVldDia()  Picture "999.99" SIZE 20,08 Of oDlg Pixel HASBUTTON // 117,130 
		@ aObjSize[4][1]+15,aObjSize[4][2]+182 SAY OemtoANSI(STR0016)  Of oDlg Pixel // "Data Fim" 119,165 
		@ aObjSize[4][1]+15,aObjSize[4][2]+220 MSGET oDataFim VAR dDataFim                   Picture "@D"  SIZE 50,08 Of oDlg Pixel  HASBUTTON//117,190 
		@ aObjSize[4][1]+30,aObjSize[4][2]+5 	GET   mObserv MEMO SIZE 200,35  Of oDlg Pixel //138,25 
		
		@ aObjSize[5][1],aObjSize[5][2]+5 		SAY	OemtoANSI(STR0042) of oDlg Pixel FONT oFont1 COLOR CLR_RED //185,25 
		@ aObjSize[5][1]+7,aObjSize[5][2]+5 	SAY	OemtoANSI(STR0043) of oDlg Pixel FONT oFont1 COLOR CLR_RED //195,25 
		@ aObjSize[5][1]+7,aObjSize[5][2]+150 MSCOMBOBOX cOPCAO ITEMS aOPCAO    SIZE 40,10 OF oDlg PIXEL //194,145 
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Funcoes em GpFiltro  - Blocos  de Execucao dos filtros                   ³
		//³ GpFiltro - Chama a janela principal do cadastro de filtros               ³
		//³ GpFltAlsGet - Retorna a expressao para elaborar o filtro                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		bFastFilter 	:= { || GpFltBldExp( cTabMestra , NIL , @cExpFiltro , NIL ) }
	  	bLogProcesso  	:= { || Iif(File(cPathFile),(OurSpool( "GPFERIAS" ),Ms_Flush()),nOpca:=0) }
		
		AADD(aButtons, { "FltroRap", bFastFilter  ,STR0003,STR0003 } )	// "Filtro Rapido"
		AADD(aButtons, { "LogProc",  bLogProcesso ,STR0032,STR0032 } )	// "Log de Processamento"
		
		bSet15 := {|| nOpca:=1, Iif( GPFERIASOk( cExpFiltro ),oDlg:End(), nOpca:=0 ) }
		bSet24 := {|| oDlg:End() }
				
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg, bSet15, bSet24 , , aButtons ) CENTERED
	
ELSEIF cPaisLoc == "EQU"                   

	lColetiva := (nOpc = 3)
	
	IF EMPTY(FGETCODFOL("0072"))
		MsgInfo( OemToAnsi(STR0062) , OemToAnsi(STR0002) )
		Return()
	ENDIF

	If !lColetiva // Calculo Individual

		/*/
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Atualiza periodo aquisitivo (SRF)                            ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		//Carrega periodo
	   	SetRotExec( cRot )                                               
		
		lRet := fGetPerAtual( @aPerAtual, xFilial("RCH"), SRA->RA_PROCES, cRot ) // Busca o periodo com roteiro em branco
		If lRet 
			cPer		:= aPerAtual[1,1]
			cNPgto 		:= aPerAtual[1,2]
		Else    
			lRet := fGetPerAtual( @aPerAtual, xFilial("RCH"), SRA->RA_PROCES, fGetRotOrdinar() ) // Busca o periodo com roteiro ordinario
			If lRet 
				cPer		:= aPerAtual[1,1]
				cNPgto 		:= aPerAtual[1,2]
			Else
				MsgInfo( OemToAnsi( STR0070 ) , OemToAnsi( AllTrim( STR0084 ) ) ) //"Nao existe periodo cadastrado"###"Aviso"
				Return( lRet )	
			Endif
		EndIf	
	
		AtuFerEqu(RCH->RCH_DTFIM,SRA->RA_ADMISSA)

		If IsInCallStack("TCFA040")
			dDataIni       := dFerDtIni		//Data Inicial de Gozo
			dDataFim       := dFerDtFim		//Data Final de Gozo
	    nQtDia					:= nFerDuracao	//Qtde de Dias	
		Else
			dDataIni       := CTOD("//")	//Data Inicial de Gozo
			dDataFim       := CTOD("//")	//Data Final de Gozo
		EndIf

		IF !(fbuscaSRF())
			MsgInfo( OemToAnsi(STR0061) , OemToAnsi(STR0002) )
			Return()
		ENDIF
         
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Monta as Dimensoes dos Objetos         					   ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		aAdvSize		:= MsAdvSize()
		aAdvSize[5]		:=	550 //horizontal
		aAdvSize[3]		:=	278 // LARGURA
		aAdvSize[4]		:=	80  // ALTURA	
		aAdvSize[6]		:=  325 //Vertical
		aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 3 , 3 }
		aAdd( aObjCoords , { 000 , 035 , .T. , .F. } )
		aAdd( aObjCoords , { 000 , 050 , .T. , .F. } )
		aAdd( aObjCoords , { 000 , 040 , .T. , .F. } )
		aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )
			
		DEFINE MSDIALOG oDlg TITLE OemToAnsi( cCadastro ) From aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL
	
		    @ aObjSize[1][1] , aObjSize[1][2] GROUP oGrpFun TO aObjSize[1][3] , aObjSize[1][4] OF oDlg PIXEL    
		       
		    @ aObjSize[1][1]+5 , aObjSize[1][2]+5   SAY OemtoANSI(STR0012) SIZE 025, 007 OF oDlg PIXEL //Matricula 
		    @ aObjSize[1][1]+5 , aObjSize[1][2]+60  SAY OemtoANSI(STR0013) SIZE 055, 007 OF oDlg PIXEL //Nome 
		    @ aObjSize[1][1]+5 , aObjSize[1][2]+200 SAY OemtoANSI(STR0059) SIZE 025, 007 OF oDlg PIXEL //Admissao  
		
		    @ aObjSize[1][1]+15 , aObjSize[1][2]+5   MSGET oMatricula VAR _cMatricula WHEN .F. SIZE 027, 010 OF oDlg PIXEL  
		    @ aObjSize[1][1]+15 , aObjSize[1][2]+60  MSGET oNome      VAR _cNome 	  WHEN .F. SIZE 120, 010 OF oDlg PIXEL 
		    @ aObjSize[1][1]+15 , aObjSize[1][2]+200 MSGET oAdmis     VAR _dAdminss   WHEN .F. SIZE 50, 010 OF oDlg PIXEL HASBUTTON
		    
		    @ aObjSize[2][1] , aObjSize[2][2] GROUP oGrpFer TO aObjSize[2][3] , aObjSize[2][4] PROMPT OemtoANSI(STR0014) OF oDlg PIXEL
		    
//		    @ aObjSize[2][1]+5 ,aObjSize[2][2]+5  SAY OemtoANSI(STR0014) SIZE 060, 007 OF oDlg PIXEL //Periodo de Ferias 
		   	@ aObjSize[2][1]+10 ,aObjSize[2][2]+5  MSCOMBOBOX cOPCAO1 	ITEMS aOpcao1 SIZE 137, 010 OF oDlg PIXEL ON CHANGE fbuscaSRF()	
		    	    
		    @ aObjSize[2][1]+25 , aObjSize[2][2]+5   SAY OemtoANSI(STR0064) SIZE 040, 007 OF oDlg PIXEL //Descanso
		    @ aObjSize[2][1]+25 , aObjSize[2][2]+50  SAY OemtoANSI(STR0065) SIZE 040, 007 OF oDlg PIXEL //Adicionais
		    @ aObjSize[2][1]+25 , aObjSize[2][2]+170 SAY OemtoANSI(STR0071) SIZE 040, 007 OF oDlg PIXEL //Ausencias
		    @ aObjSize[2][1]+25 , aObjSize[2][2]+220 SAY OemtoANSI(STR0072) SIZE 040, 007 OF oDlg PIXEL //Pagos 
	
		    @ aObjSize[2][1]+35 , aObjSize[2][2]+5   MSGET oDiasFer 		VAR nDiasFer WHEN .F. SIZE 025, 010 OF oDlg PIXEL 
		    @ aObjSize[2][1]+35 , aObjSize[2][2]+50  MSGET oDiasAdi 		VAR nDiasAdi WHEN .F. SIZE 025, 010 OF oDlg PIXEL 
		    @ aObjSize[2][1]+35 , aObjSize[2][2]+100 MSCOMBOBOX oPagto 	VAR cPagto 	 ITEMS {OemtoANSI(STR0066),OemtoANSI(STR0067)} SIZE 050, 010 OF oDlg PIXEL ON CHANGE (nQtDia:=0,dDataFim:=CTOD("//"))//1=Gozo;2=Pagto 
		    @ aObjSize[2][1]+35 , aObjSize[2][2]+170 MSGET oDiasAus 		VAR nDiasAus WHEN .F. SIZE 025, 010 OF oDlg PIXEL 
		    @ aObjSize[2][1]+35 , aObjSize[2][2]+220 MSGET oDiasPag 		VAR nDiasPag WHEN .F. SIZE 025, 010 OF oDlg PIXEL 
		   
		    @ aObjSize[3][1]+5 , aObjSize[3][2] GROUP oGrpGoz TO aObjSize[3][3] , aObjSize[3][4] PROMPT OemtoANSI(STR0060) OF oDlg PIXEL //Periodo de Gozo	
		    @ aObjSize[3][1]+15 , aObjSize[3][2]+5   SAY OemtoANSI(STR0015) SIZE 032, 007 OF oDlg PIXEL //Data Inicial 
		    @ aObjSize[3][1]+15 , aObjSize[3][2]+75  SAY OemtoANSI(STR0068) SIZE 025, 007 OF oDlg PIXEL //Dias  
		    @ aObjSize[3][1]+15 , aObjSize[3][2]+135 SAY OemtoANSI(STR0016) SIZE 034, 007 OF oDlg PIXEL //Data Final 
		    @ aObjSize[3][1]+15 , aObjSize[3][2]+205 SAY OemtoANSI(STR0073) SIZE 044, 007 OF oDlg PIXEL //Periodo Pagto 
	
				If IsInCallStack("TCFA040")
			    @ aObjSize[3][1]+25, aObjSize[3][2]+5    MSGET oDataIni VAR dDataIni 	Picture "@D"   		SIZE 50, 010 OF oDlg PIXEL READONLY
			    @ aObjSize[3][1]+25 , aObjSize[3][2]+75  MSGET oQtDia   VAR nQtDia    Picture "@E 999.99" SIZE 020, 010 OF oDlg PIXEL READONLY
			    @ aObjSize[3][1]+25 , aObjSize[3][2]+135 MSGET oDataFim VAR dDataFim 	Picture "@D"   		SIZE 50, 010 OF oDlg PIXEL READONLY
				Else
			    @ aObjSize[3][1]+25, aObjSize[3][2]+5    MSGET oDataIni VAR dDataIni 				   			 Picture "@D"   		SIZE 50, 010 OF oDlg PIXEL HASBUTTON
			    @ aObjSize[3][1]+25 , aObjSize[3][2]+75  MSGET oQtDia   VAR nQtDia    VALID fVldDia()	 Picture "@E 999.99" SIZE 020, 010 OF oDlg PIXEL HASBUTTON
			    @ aObjSize[3][1]+25 , aObjSize[3][2]+135 MSGET oDataFim VAR dDataFim 			       		 Picture "@D"   		SIZE 50, 010 OF oDlg PIXEL HASBUTTON
				EndIf

		    @ aObjSize[3][1]+25 , aObjSize[3][2]+205 MSGET oPerPag  VAR cPeriodo	VALID VldPerFer()	Picture "@!"   		SIZE 045, 010 OF oDlg PIXEL F3 "RCH" HASBUTTON
		    	    
			bSet15 := {|| nOpca := 1, IF( GPFERIASOk( cExpFiltro ),oDlg:End(), nOpca:=0 ) }
			bSet24 := {|| oDlg:End() }
				
		ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg , bSet15 , bSet24 ) CENTERED

    Else // Calculo Coletivo
    
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Monta as Dimensoes dos Objetos         					   ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		aAdvSize		:= MsAdvSize()
		aAdvSize[5]		:=	550 //horizontal
		aAdvSize[3]		:=	278 // LARGURA
		aAdvSize[4]		:=	67  // ALTURA	
		aAdvSize[6]		:=  160 //Vertical
		aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 3 , 3 }
		aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
		aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )
					
		DEFINE MSDIALOG oDlg TITLE OemToAnsi( cCadastro ) From aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL
	
		    @ aObjSize[1][1] , aObjSize[1][2] GROUP oGrpFun TO aObjSize[1][3],aObjSize[1][4] OF oDlg PIXEL  //Periodo de Gozo  // 041, 220
		       
		    @ aObjSize[1][1]+5 , aObjSize[1][2]+5 SAY OemtoANSI(STR0015) SIZE 032, 007 OF oDlg PIXEL //Data Inicial 015, 010
		    @ aObjSize[1][1]+5 , aObjSize[1][2]+75 SAY OemtoANSI(STR0068) SIZE 025, 007 OF oDlg PIXEL //Dias 015, 068 
		    @ aObjSize[1][1]+5 , aObjSize[1][2]+140 SAY OemtoANSI(STR0016) SIZE 034, 007 OF oDlg PIXEL //Data Final 015, 105 
		    @ aObjSize[1][1]+5 , aObjSize[1][2]+210 SAY OemtoANSI(STR0073) SIZE 044, 007 OF oDlg PIXEL //Periodo Pago 015, 160 
		
		    @ aObjSize[1][1]+15 , aObjSize[1][2]+5   MSGET oDataIni VAR dDataIni 				   		Picture "@D"   		SIZE 045, 010 OF oDlg PIXEL HASBUTTON //025, 010 
		    @ aObjSize[1][1]+15 , aObjSize[1][2]+75  MSGET oQtDia   VAR nQtDia    VALID fVldDia()		Picture "@E 999.99" SIZE 020, 010 OF oDlg PIXEL HASBUTTON //025, 068 
		    @ aObjSize[1][1]+15 , aObjSize[1][2]+140 MSGET oDataFim VAR dDataFim 			       		Picture "@D"   		SIZE 045, 010 OF oDlg PIXEL HASBUTTON //025, 105 
		    @ aObjSize[1][1]+15 , aObjSize[1][2]+210 MSGET oPerPag  VAR cPeriodo	VALID VldPerFer()	Picture "@!"   		SIZE 045, 010 OF oDlg PIXEL F3 "RCH" HASBUTTON //025, 160 
		    
			@ aObjSize[1][1]+35 , aObjSize[1][2]+5 CHECKBOX oChkAdic VAR lPagaAdi PROMPT OemToAnsi( STR0079 ) SIZE 200, 010 OF oDlg PIXEL //045, 010 

			bFastFilter 	:= { || GpFltBldExp( cTabMestra , NIL , @cExpFiltro , NIL ) }
			
			AADD(aButtons, { "FltroRap", {|| Eval( bFastFilter ) },"Filtro Rapido","Filtro Rapido" } )	// "Filtro Rapido"

			bSet15 := {|| nOpca := 1, IF( GPFERIASOk( cExpFiltro ),oDlg:End(), nOpca:=0 ) }
			bSet24 := {|| oDlg:End() }

		ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg , bSet15 , bSet24 , Nil , aButtons ) CENTERED

	Endif
    
Endif    

End Sequence

IF ( nOpca == 1 )  
	IF cPaisLoc == "PTG"
		Processa({|lEnd| GPPTGProc(cExpFiltro , cTabMestra)})
	
	ELSEIF cPaisLoc == "ANG"
		Processa({|lEnd| GPANGProc(cExpFiltro , cTabMestra)})
		cFilAnt	:= cSvFilAnt
		RestArea( aArea )
		GPFERIAS()
	
	ELSEIF cPaisLoc == "EQU"
		Processa({|lEnd| GPEQUProc()})
	ENDIF
EndIF

cFilAnt	:= cSvFilAnt
RestArea( aArea )
		
Return( NIL )

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³GPFERSetFil  ³Autor³ Abel Ribeiro           ³Data³26/05/2008³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Setar as opcoes do Filtro									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³<Vide Parametros Formais>									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³<Vide Parametros Formais>									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
Function GPFERSetFil( aFilterExp , cTabMestra )

Local aGrpUsr		:= {}	// Grupo dos Usuarios
Local cGrpUsr		:= ""	// string com o Grupo de usuario
Local nLoop			:= 0

aAdd( aFilterExp , { "FILTRO_ALS" , cTabMestra 	, NIL , NIL    } )

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Localizar os grupos a que o usuario pertence                             ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ */
aGrpUsr := UsrRetGrp( SubStr( cUsuario , 7 , 15 ) )
For nLoop := 1 To Len(aGrpUsr)
	cGrpUsr := aGrpUsr[nLoop]
	aAdd( aFilterExp , { "FILTRO_GRP" , cGrpUsr 	, NIL , NIL    } )
Next nLoop

Return( NIL )

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³GPFERIASfil  ³Autor³ Abel Ribeiro           ³Data³26/05/2008³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Botao de alteracao do filtro                 				³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³<Vide Parametros Formais>									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³<Vide Parametros Formais>									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
Function GPFERIASFil(	aFilterExp 	,;		// opcoes do filtro
						cTabMestra	,;		// alias do filtro
						cExpFiltro	,;		// string com o filtro - passado por referencia
						lShowDlg	 ;		// Se visualiza janela de filtros
					)
Local aRetFiltro 	:= {}
Local aHeader 		:= {}
Local cTxtFil 		:= ""

DEFAULT lShowDlg	:= .T.

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Elabora o cabecalho do arquivo Mestre                 	       ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
aHeader := GdMontaHeader(NIL,NIL,NIL,cTabMestra,NIL,.T.,.T.,.F.,.F.,.F.,.F.,.F.)

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Retorna os filtros selecionados                       	       ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
aRetFiltro := GpFiltro( aFilterExp, .F. )

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Se for na inicializacao da dialog, nao mostrar a janela       ³
³Caso possua mais de 1 filtro selecionado-retornar filtro Vazio³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
If (;
	( Len(aRetFiltro) > 1 );
	.And.;
	( lShowDlg );
	)
	aRetFiltro := GpFiltro( aFilterExp )
ElseIf (;
	( Len(aRetFiltro) > 1 );
	.And.;
	!( lShowDlg );
	)
	aRetFiltro := NIL
EndIf

If !Empty(aRetFiltro)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Retorna a expressao dos filtros                      	     ³
	//ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cExpFiltro := GpFltAlsGet( aRetFiltro , cTabMestra )
	
	If lShowDlg
		cTxtFil    := GpFltBldDesc( cExpFiltro, @aHeader, cTabMestra )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Janela para alteracao dos valores do filtro          	     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AltValExp( cTabMestra , @cExpFiltro , @cTxtFil , NIL , aHeader )
	EndIf
EndIf

Return( NIL )

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³ VldCkTst    ³Autor³ Abel Ribeiro           ³Data³28/04/2008³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³ Rotina para refresh dos objetos da tela de Ferias          ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³<Vide Parametros Formais>									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³<Vide Parametros Formais>									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function VldCktst(cExpFiltro)
If _lCheckAuto // se foi escolhido processamento por lote, limpa e desabilita campos
	_cMatricula := Space(Len(SRA->RA_MAT))
	_cNome      := Space(Len(SRA->RA_NOME))
	If Empty( cExpFiltro )
		cExpFiltro := SRA->( dbFilter() )
	Endif
Else // se foi escolhido processamento manual, inicializa e habilita campos
	//dDataIni    := CTOD(" /  /  ")
	_cMatricula := SRA->RA_MAT
	_cNome      := SRA->RA_NOME
Endif
oMatricula:Refresh()
oNome:Refresh()
oDataIni:Refresh()
oDataFim:Refresh()

Return
/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³GPFERIASOk³ Autor ³ Abel Ribeiro	      ³ Data ³26/05/2008³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Confirmar as Configuracoes dos Parametros                   ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³GPFERIASOk()											  	³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³                                                            ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso	   ³ Validacao do preenchimento da tela de parametros 	   	    ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function GPFERIASOk(cExpFiltro)
                              
Local lRet := .T.

If cPaisLoc == "EQU"
           
	IF Empty(dDataIni) .or. Empty(dDataFim)
		lRet := .F.
		MsgInfo( OemToAnsi(STR0052), OemToAnsi(STR0002)) //Datas invalidas
		Return(lRet)
	Endif
	IF Empty(nQTDIA)
		lRet := .F.
		MsgInfo( OemToAnsi(STR0069), OemToAnsi(STR0002))//Quantidade invalida
		Return(lRet)
	Endif
	IF Empty(cPeriodo)
		lRet := .F.
		MsgInfo( OemToAnsi(STR0075), OemToAnsi(STR0002))//Periodo invalido
		Return(lRet)
	Endif
	
	If lColetiva
		If  Empty(cExpFiltro) 
			MsgInfo( OemToAnsi(STR0011), OemToAnsi(STR0002)) //Informar filtro
			lRet := .F.
		Endif
	Endif	
		
	If !lRet // se ha inconsistencias nos parametros informados nao executa o processamento
		Return( lRet )
	EndIf

Else

	//realizar as seguintes validacoes:
	//- se for manual (_lCheckAuto = .F.)
	//- se for automático (_lCheckAuto = .T.)
	//ÀÄ verificar se filtro esta preenchido (cExpFiltro)
	//ÀÄ verificar se data inicio e final do periodo estao preenchidas (dDataIni, dDataFim)
		
	If _lCheckAuto                                                    // se foi escolhido processamento por lote
		IF Empty(dDataIni) .or. Empty(dDataFim)
			lRet := .F.
			MsgInfo( OemToAnsi(STR0010), OemToAnsi(STR0002))	  	      // "Para processamento em lote deve ser informado o periodo " ## "Atencao!"
			Return(lRet)
		Endif
		If  Empty(cExpFiltro)                                        // verifica se foi informado para filtro                                                 // se nao foi informado pelo menos um dos parametros para processamento lote nao processa
			MsgInfo( OemToAnsi(STR0011), OemToAnsi(STR0002))		 // "Para processamento em lote deve ser informado o filtro" ## "Atencao!"
			lRet := .F.
		Endif
		If  Empty(cOpcao)                                            // verifica se foi respondido a Pergunta                                                 // se nao foi informado pelo menos um dos parametros para processamento lote nao processa
			MsgInfo( OemToAnsi(STR0046), OemToAnsi(STR0002))		 // "Para processamento em lote deve ser informado o filtro" ## "Atencao!"
			lRet := .F.
		Endif
	Else
		IF Empty(dDataIni) .or. Empty(dDataFim)
			lRet := .F.
			MsgInfo( OemToAnsi(STR0052), OemToAnsi(STR0002))	  	      // "Data Inicial e Data Final devem ser digitadas"" ## "Atencao!"
			Return(lRet)
		Endif
		IF Empty(nQTDIA)
			lRet := .F.
			MsgInfo( OemToAnsi(STR0053), OemToAnsi(STR0002))	  	      // "Qtde de Dias não pode ser Branco" ## "Atencao!"
			Return(lRet)
		Endif
		
	Endif
	
	If !lRet // se ha inconsistencias nos parametros informados nao executa o processamento
		Return( lRet )
	EndIf
	
	lRet := MsgYesNo(OemToAnsi(STR0027),OemToAnsi(STR0002))       //"Confirma configura‡„o dos parƒmetros?"###"Aten‡„o"

Endif

Return( lRet )

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³fVldDia      ³Autor³ AKelly Soares          ³Data³05/10/2010³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Validar quantidade de dias informada						³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³<Vide Parametros Formais>									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³<Vide Parametros Formais>									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
Static Function fVldDia()
Local cCampo := ReadVar()
Local nAux	 := 0
Local lRet	 := .T.

IF cPaisLoc == "PTG"

ELSEIF cPaisLoc == "ANG"
	If nQtDia > 30
		MsgInfo( OemToAnsi(STR0069), OemToAnsi(STR0002))
		lRet := .F.
	Endif	
ELSEIF cPaisLoc == "EQU"
	nAux := If(lColetiva,30,nDiasFer - nDiasPag + If(Left(cPagto,2)="1",nDiasAdi,0))
	If nQtDia > nAux
		MsgInfo( OemToAnsi(STR0069), OemToAnsi(STR0002))
		lRet := .F.
	Endif	
ELSE
	If nQtDia > 25	
		MsgInfo( OemToAnsi(STR0019), OemToAnsi(STR0002))  // "Qtde de Dias não pode ser Maior que 25 Dias ###Atencao!"	
		lRet := .F.
	Endif
ENDIF

If lRet
	If Empty(dDataIni) .or. (!Empty(dDataFim) .and. dDataIni > dDataFim)
		MsgInfo( OemToAnsi(STR0020), OemToAnsi(STR0002))
		lRet := .F.
	Else	
		If cPaisLoc == "EQU"
			dDataFim := dDataIni + Round(nQtDia,0) - 1
		Else
			//Dias uteis ou corridos. Verifica no calendario do funcionario
			dbSelectArea("RCM")
			dbSetOrder(RetOrder("RCM","RCM_FILIAL+RCM_PD"))
			dbSeek(xfilial("RCM")+cVrbFerAfa)
			cTipoDia := RCM->RCM_TIPODI		
			
			MsAguarde( {|| DiasCalend(dDataIni,@dDataFim,nQTDIA,"F",cCampo,.F.)}, OemToAnsi(STR0024))
		Endif
	Endif
Endif

Return( lRet )

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³GPPTGProc      ³Autor³ Abel Ribeiro         ³Data³26/05/08  ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Executar o processo de Geracao de Ferias                    ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³<Vide Parametros Formais>									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³<Vide Parametros Formais>									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³GPFERIAS													´
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
Function GPPTGProc( cExpFiltro , cTabMestra )
Local cTimeIni			:= Time()
Local cDuracaoProcesso	:= ""
Local cAliasSRF         := "SRF"
Local nLog
Local cFiltVen          := ""
Local cCampo            := READVAR()
Local lAfast_1			:= .F.

Private cVrbFERAFA      := FGETCODFOL("0786")    //Identificador de Afastamento de  ferias
Private cVrbFERPGTO     := FGETCODFOL("0072")    //Identificador de Ferias  Pagto
Private cPeriodo        := space(6) 
Private aPerAberto      := {}
Private cTipAFA         := ""

If _lCheckAuto // se eh processamento por lote, inicializa arrays utilizados pela funcao Makelog
	/*/
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Adiciona Informacoes no Log de Processamento							³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	AADD( aProcessoTit , {0,STR0028} )	//"Informacoes do Processo de Controle de Ferias "
	aAdd( aProcessoLog , {"0",STR0029 + " " + cTimeIni + " " + STR0030 + " " + Dtoc( MsDate() ),SRA->RA_MAT }) //"Inicio do Processo de Ausencia Ferias"###" de "
	aAdd( aProcessoLog , {"0",STR0053 + " " + IF(SUBSTR(cOpcao,1,1)="1","Sim","Nao"),SRA->RA_MAT }) //"Gera Novo Periodo de Ferias ?"
Endif

dbSelectArea("SRA")

If !_lCheckAuto                                // se eh processamento de apenas um funcionario
	ProcRegua( 2 )
Else
	// se eh processamento em lote
	// monta expressao de filtro
	cFilter	+= IF(!Empty(cFilter), " .and. " + cExpFiltro , cExpFiltro )
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Aplicar o filtro na tabela                                   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	bFiltraBrw 	:= { || FilBrowse( cTabMestra, @aIndex , @cFilter ) }
	Eval( bFiltraBrw )
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Obtenho o Numero de Registros a serem Processados            ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	nRecCount := ( cTabMestra )->( RecCount() )
	ProcRegua( nRecCount )
	dbGoTop()
Endif

nTotLog1 := 0 // totalizador de registros nao processados
nTotLog2 := 0 // totalizador de registros processados corretamente
nSaldoFer:= 0
While !Eof()
	
	IncProc(STR0031+" -> "+SRA->RA_MAT)      // "Processando Funcionario"
	
	If !&cFilter .And. _lCheckAuto           // se eh processamento em lote e registro nao atende ao filtro
		dbSkip()
		Loop
	Endif
	
	// -- Rotina de Busca Afastamentos RCM */
	IF  Empty(cVrbFerAfa)
		MsgStop(STR0054)  //"O Identificador 0786 e obrigatorio e nao esta relacionado a uma verba"
		RETURN
	ENDIF
	
	dbSelectArea("RCM")
	dbSetOrder(RetOrder("RCM","RCM_FILIAL+RCM_PD"))
	IF dbSeek(xfilial("RCM")+cVrbFerAfa)
		cTipAFA := RCM->RCM_TIPO
		cTipoDia := RCM->RCM_TIPODI
		lRet1 := .T.
	Else
		MsgStop(STR0056 + " 786.")  //"O Identificador 0786 e obrigatorio e nao esta relacionado a uma verba"
		lRet1 := .F.
		Return
	Endif
	
	/* Rotina de Busca Periodo Aquisitivo SRF */
	dbSelectArea(cAliasSRF)
	dbSetOrder(RETORDER(cAliasSRF,"RF_FILIAL+RF_MAT+RF_PD") )
	IF dbSeek(SRA->RA_FILIAL+SRA->RA_MAT+cVrbFerPgto)
 
		fbuscaSRF() // Posiciona no srf de acordo com o combo
		
		While !Eof() .And. SRF->RF_MAT == SRA->RA_MAT .And. !Empty(SRF->RF_DATAFIM)
			
			IF SRF->RF_STATUS $ " 1"                       //1= Ativo
				
				lAfast_1 := .T.
				
				dPerAquIni :=  SRF->RF_DATABAS                            //Periodo Inicio Atual em Aberto
				dPerAquFim :=  SRF->RF_DATAFIM                            //Periodo Final Atual em Aberto
				
				dPerPrxIni := dPerAquFim + 1                              //Proximo Periodo de Inicio de Ferias
				dPerPrxFim := Ctod("31/12/"+StrZero(Year(dPerPrxIni),04)) //Proximo Periodo Final de Ferias
				
				//Localiza Dias de Gozo SRH
				dbSelectArea("SRH"	)
				dbSetOrder(RetOrder("SRH","RH_FILIAL,RH_MAT,RH_DATABAS,RH_DATAINI"))
				
				nDiasGozo := 0
				
				IF dbSeek(SRA->RA_FILIAL + SRA->RA_MAT + DTOS(SRF->RF_DATABAS ))
					
					While !Eof() .AND. SRA->RA_MAT == SRH->RH_MAT .And. ;
						Dtos(SRH->RH_DATABAS) == Dtos(SRF->RF_DATABAS)
						If SRH->RH_TIPO == "2"             //Somente 2=GOZO
							nDiasGozo += SRH->RH_DFERIAS
						EndIf
						SRH->(dbSkip(1))
					EndDo
				ENDIF
				
				//Busca Dias de Direito
				IF YEAR(SRA->RA_ADMISSA) == YEAR(SRF->RF_DATABAS)
					DiasFerPtg(@aPerFerias,SRA->RA_ADMISSA,SRF->RF_DATAFIM)
					nDiasFerDir := aPerFerias[1,4]
				Else
					DiasFerPtg(@aPerFerias,SRF->RF_DATABAS,SRF->RF_DATAFIM)
					nDiasFerDir := aPerFerias[1,4]
				ENDIF
				
				IF nDiasGozo >= nDiasFerDir		//Checa dias de gozo > Dias de direito
					lPerCheio := .T.
					( cAliasSRF )->( dbSkip(1) )
					Loop
				ENDIF
				EXIT
			ENDIF
			( cAliasSRF )->( dbSkip(1) )
		EndDo
		
		If !lAfast_1 .And. !_lCheckAuto
			lRET1 := .F.
			MsgInfo(STR0070,STR0002)
		EndIf
		
	ELSE
		// Log de Processamento
		IF _lCheckAuto                  							//Se eh processamento em lote adiciona mensagem ao log
			aAdd( aProcessoLog , {"1",STR0058 + " "+STR0012+" "+SRA->RA_MAT,SRA->RA_MAT} ) //"Inconsistencia no Periodo de Férias. Verifique controle Dias De Direito"
			nTotLog1++
			++nRegsProc
		Else                            							// se eh processamento de apenas um funcionario exibe mensagem
			MsgStop(STR0058 + cCRLF + STR0012+" "+SRA->RA_MAT )    //"Inconsistencia no Periodo de Férias. Verifique controle Dias De Direito"
		Endif
		lRET1 := .F.
	ENDIF
	
	IF lRET1
		
		fRetPerComp(  Month2Str( dDataIni ) , Year2Str( dDataIni ), nil, SRA->RA_PROCES ,nil, @aPerAberto )
	
		IF 	LEN(aPerAberto) == 0
			MsgInfo( OemToAnsi( STR0070 ) , OemToAnsi( AllTrim( STR0084 ) ) ) //"Nao existe periodo cadastrado"###"Aviso"
			Return()
		ELSE
			cPeriodo := aPerAberto[1][1]
		ENDIF
		
		//---------------------------------------------
		//Rotina para Tratamento SRH dias Gozados
		If nDiasGozo <= 0
			nDiasGozo := fCalcDGoz()
		EndIf
		
		//---------------------------------------------
		//Rotina para Tratamento dias De faltas IRCT */
		//---------------------------------------------
		nQTFALTA    := fFindACM()
		nQTFalta    := (nQtFalta * (-1))
		
		nDiasFerias := (nDiasFerDir - (nDiasGozo + nQTFALTA) )
		
		IF (nDiasFerias > 0) .And. (nQTDIA <= nDiasFerias)
			
			nSaldoFer   := nQTDIA
			
		ELSEIF (nDiasFerias > 0) .And. (nQTDIA > nDiasFerias)
			
			nSaldoFer  := nDiasFerias - nQTDIA
		ENDIF
		
		IF nSaldoFer > 0  // se a qtd de dias solicitada cabe dentro do periodo atual
			
			Begin Transaction
			
			fGrvPerAtu()                       // -- Grava Periodo Atual SR8, SRH
			
			End Transaction
			
		Else  // a qtd de dias solicitada nao cabe dentro do periodo atual
			IF Substr(cOPCAO,1,1) == "2"       //Define se Usuario quer gerar novo periodo = Nao
				// Log de Processamento
				IF _lCheckAuto                  //Se eh processamento em lote adiciona mensagem ao log
					aAdd( aProcessoLog , {"1",STR0048 + " "+STR0012+" "+SRA->RA_MAT +" "+ STR0050 + STR(nQTDIA,2)+" "+STR0049+ STR(nSaldoFER,2),SRA->RA_MAT} ) //"Geracao em Novo Periodo Ignorada pelo Usuário"###"Dias Solicitados:"###"Dias de Saldo:"
					nTotLog1++
					++nRegsProc                // acumula contador de registros
				Else                          // se eh processamento de apenas um funcionario exibe mensagem
					MsgStop(STR0048 + cCRLF + STR0012+" "+SRA->RA_MAT +" "+ STR0050 + STR(nQTDIA,2)+" "+STR0049+ STR(nSaldoFER,2) ) //"Geracao em Novo Periodo Ignorada pelo Usuário"###"Dias Solicitados:"###"Dias de Saldo:"
				Endif
			ELSE  // vai gerar novo periodo
				nSaldoFer := nDiasFerias      // pega qtd de dias que ainda resta do periodo atual
				
				IF nSaldoFer > 0
					
					lRetSR8 := fGrvSR8New()                    // -- Grava Periodo Atual SR8, SRH
					
				ENDIF
				IF lRetSR8
					
					dDataIniNew := SR8->R8_DATAFIM + 1
					
					//dDataIniNew := ctod("")
					
					DiasCalend(dDataIniNew,@dDataIniNew,1,"F",cCampo,.F.)            //Calculo de Dias Uteis
					
					nSaldoFer   := nQTDIA - nDiasFerias
					
					dDataFimNew := ctod("")
					DiasCalend(dDataIniNew,@dDataFimNew,nSaldoFer,"F",cCampo,.F.)    //Calculo de Dias Uteis
					
					//dDataFimNew := dDataIniNew + nSaldoFer
					
					fGrvPerNew(dDataIniNew,dDataFimNew)
					
				Endif
			ENDIF
		ENDIF
		
		// --Fim
	ENDIF
	dbSelectArea("SRA")
	
	IF !_lCheckAuto
		IncProc(STR0031+" -> "+SRA->RA_MAT) // "Processando Funcionario"
		Exit
	EndIf
	
	dbSkip()
EndDo

If _lCheckAuto // se foi processamento em lote
	If nTotLog1 > 0
		aAdd( aProcessoLog , {"2",STR0039+" "+AllTrim(Str(nTotLog1)),""} )  // 2 = "Total de funcionarios que não foram processados: "
	Endif
	
	If nTotLog2 > 0
		aAdd( aProcessoLog , {"4",STR0040+" "+AllTrim(Str(nTotLog2)),""} )  // 4 = "Total de funcionarios que foram processados: "
	Endif
	aSort(aProcessoLog,,,{|x,y| x[1]+x[3] < y[1]+y[3] }) // coloca o log em ordem por tipo de ocorrencia + matricula
	aAdd( aProcessoLog , {"5",STR0036 + " " + Time() + " " + STR0030 + " "  + Dtoc( MsDate() ),""} )// "Final do Processo de Geracao de Ausencia de Ferias: "###"de"
	aAdd( aProcessoLog , {"6",STR0038 + " " + AllTrim( Str( nRegsProc ) ),""} )	// "Total Geral de Registros Processados: "
	
	aLogAusencia := {}
	For nLog := 1 To Len(aProcessoLog)
		aAdd(aLogAusencia,aProcessoLog[nLog][2])
	Next
	/*/
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Adiciona Informacoes do Processamento no Log Geral           			³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	aAdd( aGPFERTitLog	, aProcessoTit[1] )
	aAdd( aGPFERLog		, aLogAusencia )
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Mostrar o Log                                                          ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	lSubstitui := (_nOpcLog==1)
	If lSubstitui // se existe arquivo de Log e foi selecionada substituicao, o arquivo existente será renomeado
		cExtRel := ".##R"
		cPathFile := ( __RelDir + "GPFERIAS" + cExtRel )
		If File(cPathFile)
			cNewPathFile := __RelDir+"Log_AusenciaFerias_"+Dtos(DDataBase)+"_"+StrTran(Time(),":","")+cExtRel
			fRename( cPathFile , cNewPathFile )
		Endif
	Endif
	MsAguarde( { || fMakeLog(aGPFERLog,aGPFERTitLog,"",.T.,"GPFERIAS",STR0035,"M","P") } ,  STR0038 ) //"Log de Ocorrencias no Processo de Renovação"
	/*fMakeLog(	aLogFile 	,;	//Array que contem os Detalhes de Ocorrencia de Log
	aLogTitle	,;	//Array que contem os Titulos de Acordo com as Ocorrencias
	cPerg		,;	//Pergunte a Ser Listado
	lShowLog	,;	//Se Havera "Display" de Tela
	cLogName	,;	//Nome Alternativo do Log
	cTitulo		,;	//Titulo Alternativo do Log
	cTamanho	,;	//Tamanho Vertical do Relatorio de Log ("P","M","G")
	cLandPort	,;	//Orientacao do Relatorio ("P" Retrato ou "L" Paisagem )
	aRet		,;	//Array com a Mesma Estrutura do aReturn
	lAddOldLog	 ;	//Se deve Manter ( Adicionar ) no Novo Log o Log Anterior
	)*/
Endif
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Reinicializa o filtro utilizando a funcao FilBrowse                    ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
SRA->( dbClearFil(), dbGoTop())
__BatchProc := ""
Return


//---------------------------------------------//
// Grava Registro no Periodo Atual SR8,SRF     //
//---------------------------------------------//
Static Function fGrvPerAtu()
Local cAlias     := "SR8"

dbSelectArea(cAlias)
dbSetOrder(RetOrder(cAlias,"R8_FILIAL,R8_MAT,R8_DATAINI,R8_TIPO"))

IF dbSeek(xFilial(cAlias) + SRA->RA_MAT + Dtos(dDataIni) )
	
	IF dDataIni <= SR8->R8_DATAFIM        //Checa se Data Inicial da Geração eh Menor que a Data Final
		IF _lCheckAuto                //Se eh processamento em lote adiciona mensagem ao log
			aAdd( aProcessoLog , {"1",STR0008+ " "+STR0012+ " "+SRA->RA_MAT + " "+STR0015+" "+Dtoc(R8_DATAINI)+ " " + STR0016 + Dtoc(R8_DATAFIM),SRA->RA_MAT} ) //"Ja Existe Este Periodo Cadastrado"
			nTotLog1++
			++nRegsProc
			lRetSR8 := .F.                                                                    // acumula contador de registros
		Else                 // se eh processamento de apenas um funcionario exibe mensagem
			MsgStop(STR0008 + " "+STR0012+ " "+SRA->RA_MAT + cCRLF + STR0015+" "+Dtoc(R8_DATAINI)+ " " + STR0016 + " "+Dtoc(R8_DATAFIM))   //"Ja Existe Este Periodo Cadastrado"
			lRetSR8 := .F.
		Endif
	Endif
	
Else
	/* -- Grava registro no SR8 -- */
	Reclock(cAlias,.T.)
	SR8->R8_FILIAL := SRA->RA_FILIAL
	SR8->R8_DATA   := dDataBase
	SR8->R8_MAT    := SRA->RA_MAT
	SR8->R8_TIPOAFA:= cTipAFA
	SR8->R8_PD     := cVrbFerAfa
	SR8->R8_DURACAO:= nSALDOFER
	SR8->R8_DATAINI:= dDataIni
	SR8->R8_DATAFIM:= dDataFim
	SR8->R8_TIPOGER:= "2"               //1=Informado 2=Gerado
	
	IF cPaisLoc $ 'ANG/PTG'
		SR8->R8_DPAGAR  := nSALDOFER 
		SR8->R8_SDPAGAR := nSALDOFER 
		SR8->R8_PER     := cPeriodo
		SR8->R8_PROCES  := SRA->RA_PROCES
	ENDIF
	MsMm(SR8->R8_CODMEMO,NIL,NIL,mOBSERV,1,NIL,NIL,"SR8","R8_CODMEMO")
	( cAlias )->( MsUnlock() )
	
	/* -- Grava registro no SRH -- */
	dbSelectArea("SRH")
	dbSetOrder(RetOrder("SRH","RH_FILIAL,RH_MAT,RH_DATABAS,RH_DATAINI"))
	
	IF !dbSeek(xFILIAL("SRH") + SRA->RA_MAT + Dtos(dPerAquIni) + Dtos(dDataIni) )
		Reclock("SRH",.T.)
		SRH->RH_FILIAL := SRA->RA_FILIAL
		SRH->RH_MAT    := SRA->RA_MAT
		SRH->RH_DATABAS:= dPerAquIni
		SRH->RH_DBASEAT:= dPerAquFim
		SRH->RH_DATAINI:= dDataIni                      // Data Inicial de Gozo Parametros
		SRH->RH_DATAFIM:= dDataFIM                     // Data Final de Gozo Parametros
		SRH->RH_TIPO   := "2"                          // 1=PAGTO;2=GOZO
		SRH->RH_DFERIAS:= nSaldoFER                    // Dias de Ferias Solicitado Parametros
		
		MsUnlock()
		
		If _lCheckAuto
			aAdd( aProcessoLog , {"3",STR0047 + " "+STR0012 + SRA->RA_MAT + STR0015+" "+Dtoc(dDataIni)+ " "+STR0016+ " "+Dtoc(dDataFim)+" "+STR0018+STR(RH_DFERIAS,2),SRA->RA_MAT} )  ;
			// 3 = "Gerado Novo Registro no Periodo Atual - OK "##"Matrícula: "##"Data Início"##"Data Fim"
			nTotLog2++
			++nRegsProc
		Else
			MsgInfo(  (STR0047 + " "+STR0012 + SRA->RA_MAT+cCRLF+STR0015+" "+Dtoc(dDataIni)+ " " + STR0016+ " "+Dtoc(dDataFim)+" "+STR0018+STR(RH_DFERIAS,2)) , OemToAnsi(STR0002) )
			// 3 = "Gerado Novo Registro no Periodo Atual - OK "##"Matrícula: "##"Data Início"##"Data Fim"
			++nRegsProc                                                                      // acumula contador de registros
		Endif
	ELSE
		// Log de Processamento
		
		IF _lCheckAuto                //Se eh processamento em lote adiciona mensagem ao log
			aAdd( aProcessoLog , {"1",STR0025  + " "+ STR0012+SRA->RA_MAT + STR0015+" "+Dtoc(RH_DATABAS)+ " "+STR0016 + Dtoc(RH_DATAINI),SRA->RA_MAT} ) //"Ja Existe Este Periodo Cadastrado"
			nTotLog1++
			++nRegsProc
			lRetSR8 := .F.
		Else                 // se eh processamento de apenas um funcionario exibe mensagem
			MsgInfo( (STR0025 + " "+ STR0012+SRA->RA_MAT + cCRLF + STR0015+" "+Dtoc(RH_DATABAS)+ " "+STR0016 + Dtoc(RH_DATAINI) , OemToAnsi(STR0002) ) )   //"Ja Existe Este Periodo Cadastrado"
			lRetSR8 := .F.
		Endif
	ENDIF
	
	/* -- Atualiza registro no SRF -- */
	dbSelectArea("SRF")
	dbSetOrder(RETORDER("SRF","RF_FILIAL, RF_MAT, RF_DATABAS") )
	If SRF->( dbSeek( SRA->RA_FILIAL + SRA->RA_MAT + Dtos(dPerAquIni) ))
		RecLock("SRF",.F.)
		SRF->RF_DIASANT += nSALDOFER
		SRF->(MsUnlock())
	EndIf
ENDIF
Return(lRetSR8)


//---------------------------------------------//
//
// Grava Registro no Periodo Novo SR8,SRF
//
//---------------------------------------------//
Static Function fGrvSR8New()
Local cAlias     := "SR8"
Local cCampo	 := ReadVar()
Local dDatafim2  := CToD("//")

dbSelectArea(cAlias)
dbSetOrder(RetOrder(cAlias,"R8_FILIAL,R8_MAT,R8_DATAINI,R8_TIPO"))

DiasCalend(dDataIni,@dDataFim2,nSaldoFer,"F",cCampo,.F.)

IF dbSeek(xFilial(cAlias) + SRA->RA_MAT + Dtos(dDataIni) )
	
	IF dDataIni <= SR8->R8_DATAFIM        //Checa se Data Inicial da Geração eh Menor que a Data Final
		IF _lCheckAuto                //Se eh processamento em lote adiciona mensagem ao log
			aAdd( aProcessoLog , {"1",STR0008+ " "+STR0012+ " "+SRA->RA_MAT + " "+STR0015+" "+Dtoc(R8_DATAINI)+ " " + STR0016 + Dtoc(R8_DATAFIM),SRA->RA_MAT} ) //"Ja Existe Este Periodo Cadastrado"
			nTotLog1++
			++nRegsProc
			lRetSR8 := .F.                                                                    // acumula contador de registros
		Else                 // se eh processamento de apenas um funcionario exibe mensagem
			MsgInfo( (STR0008 + " "+STR0012+ " "+SRA->RA_MAT + cCRLF + STR0015+" "+Dtoc(R8_DATAINI)+ " " + STR0016 + " "+Dtoc(R8_DATAFIM)) , OemToAnsi(STR0002))   //"Ja Existe Este Periodo Cadastrado"
			lRetSR8 := .F.
		Endif
	Endif
Else
	Reclock(cAlias,.T.)
	SR8->R8_FILIAL := SRA->RA_FILIAL
	SR8->R8_DATA   := dDataBase
	SR8->R8_MAT    := SRA->RA_MAT
	SR8->R8_TIPOAFA:= cTipAFA
	SR8->R8_PD     := cVrbFerAfa
	SR8->R8_DURACAO:= nSaldoFer
	SR8->R8_DATAINI:= dDataIni
	//SR8->R8_DATAFIM:= dDataIni + nSaldoFer
	SR8->R8_DATAFIM:= dDataFim2
	
	SR8->R8_TIPOGER:= "2"                      //1=Informado 2=Gerado

	IF cPaisLoc $ 'ANG/PTG'
		SR8->R8_DPAGAR  := nSALDOFER 
		SR8->R8_SDPAGAR := nSALDOFER 
		SR8->R8_PER     := cPeriodo
		SR8->R8_PROCES  := SRA->RA_PROCES		
	ENDIF
		
	MsMm(SR8->R8_CODMEMO,NIL,NIL,mOBSERV,1,NIL,NIL,"SR8","R8_CODMEMO")
	
	( cAlias )->( MsUnlock() )
	
	/* -- Grava registro no SRH -- */
	dbSelectArea("SRH")
	dbSetOrder(RetOrder("SRH","RH_FILIAL,RH_MAT,RH_DATABAS,RH_DATAINI"))
	
	IF !dbSeek(xFILIAL("SRH") + SRA->RA_MAT + Dtos(dPerAquIni) + Dtos(dDataIni) )
		Reclock("SRH",.T.)
		SRH->RH_FILIAL := SRA->RA_FILIAL
		SRH->RH_MAT    := SRA->RA_MAT
		SRH->RH_DATABAS:= dPerAquIni
		SRH->RH_DBASEAT:= dPerAquFim
		SRH->RH_DATAINI:= dDataIni                             // Data Inicial de Gozo Parametros
		SRH->RH_DATAFIM:= dDataFim2 //dDataIni + nSaldoFer     // Data Final de Gozo Parametros
		SRH->RH_TIPO   := "2"                                  // 1=PAGTO;2=GOZO
		SRH->RH_DFERIAS:= nSaldoFer                            // Dias de Ferias Solicitado Parametros
		
		MsUnlock()
		
		If _lCheckAuto
			aAdd( aProcessoLog , {"3",STR0047 + " "+STR0012 + SRA->RA_MAT + STR0015+" "+Dtoc(dDataIni)+ " "+STR0016+ " "+Dtoc(RH_DATAFIM)+" "+STR0018+STR(RH_DFERIAS,2),SRA->RA_MAT} )  ;
			// 3 = "Periodo de Gozo Gerado - OK "##"Matrícula: "##"Data Início"##"Data Fim"
			nTotLog2++
			++nRegsProc
		Else
			MsgInfo( (STR0047 + " "+STR0012 + SRA->RA_MAT+cCRLF+STR0015+" "+Dtoc(dDataIni)+ " " + STR0016+ " "+Dtoc(RH_DATAFIM)+" "+STR0018+STR(RH_DFERIAS,2)) , OemToAnsi(STR0002))
			// 3 = "Periodo de Gozo Gerado - OK "##"Matrícula: "##"Data Início"##"Data Fim"
			++nRegsProc                                                                      // acumula contador de registros
		Endif
	ELSE
		// Log de Processamento

		IF _lCheckAuto                //Se eh processamento em lote adiciona mensagem ao log
			aAdd( aProcessoLog , {"1",STR0025  + " "+ STR0012+SRA->RA_MAT + STR0015+" "+Dtoc(RH_DATABAS)+ " "+STR0016 + Dtoc(RH_DATAINI),SRA->RA_MAT} ) //"Ja Existe Este Periodo Cadastrado"
			nTotLog1++
			++nRegsProc
			lRetSR8 := .F.
		Else                 // se eh processamento de apenas um funcionario exibe mensagem
			MsgStop(STR0025 + " "+ STR0012+SRA->RA_MAT + cCRLF + STR0015+" "+Dtoc(RH_DATABAS)+ " "+STR0016 + Dtoc(RH_DATAINI) )   //"Ja Existe Este Periodo Cadastrado"
			lRetSR8 := .F.
		Endif
	ENDIF
	
	/* -- Grava registro no SRF -- */
	dbSelectArea("SRF")
	dbSetOrder(RETORDER("SRF","RF_FILIAL, RF_MAT, RF_DATABAS") )
	If SRF->( dbSeek( SRA->RA_FILIAL + SRA->RA_MAT + Dtos(dPerAquIni) ))
		RecLock("SRF",.F.)
		SRF->RF_DIASANT += nSaldoFer
		SRF->(MsUnlock())
	EndIf
ENDIF
Return(lRetSR8)


//---------------------------------------------//
//
// Busca Verbas de Afastamento Cadastradas no IRCT, e varre SRD, para verificar as Faltas
//
//---------------------------------------------//
Function fFindACM()
Local cAlias     := "RGD"
Local I
Local cVrbFer    := ""
DbSelectArea(cALIAS)
dbSetOrder(RetOrder(cAlias,"RGD_FILIAL,RGD_CODIGO" ))

IF dbSeek(SRA->RA_FILIAL + SRA->RA_CODIRCT )
	
	cCodFaltas := RGD->RGD_CDFFER
	
	IF !Empty(cCodFaltas)
		dbSelectArea("RCM")
		dbSetOrder(RetOrder("RCM","RCM_FILIAL,RCM_TIPO") )
		
		For I := 1 TO Len(AllTRIM(cCodFaltas)) STEP 3
			
			IF dbSeek(xFILIAL("RCM")+Substr(cCodFaltas,I,3) )
				cVrbFer += IIF(!EMPTY(RCM->RCM_PD),RCM->RCM_PD+"/","")
			ENDIF
		Next
	ENDIF
ENDIF

fBuscaACM(cVRBFER,,dPerAquIni,dPerAquFim,"H",,@nQtFalta)

RETURN(nQTFALTA)


//---------------------------------------------//
//
// Busca SRH Dias de Gozo SRH
//
//---------------------------------------------//
Function fCalcDGoz()

dbSelectArea("SRH")
dbSetOrder(RetOrder("SRH","RH_FILIAL,RH_MAT,RH_DATABAS,RH_DATAINI"))
nDiasGozo := 0
IF dbSeek(SRA->RA_FILIAL + SRA->RA_MAT + DTOS(dPerAquIni ))
	While !Eof() .AND. SRA->RA_MAT == SRH->RH_MAT .And.  ;
		Dtos(SRH->RH_DATABAS) == Dtos(dPerAquIni)
		If RH_TIPO == "2"             //Somente 2=GOZO
			nDiasGozo += SRH->RH_DFERIAS
		EndIf
		dbSkip(1)
	EndDO
ENDIF
Return(nDiasGozo)


//---------------------------------------------//
//
// Grava Novo Periodo SR8, SRH, SRF
//
//---------------------------------------------//
Static Function fGrvPerNew(dDataIniNew,dDataFimNew)

dbSelectArea("SR8")
dbSetOrder(RetOrder("SR8","R8_FILIAL,R8_MAT,R8_DATAINI,R8_TIPO"))

IF dbSeek(xFilial("SR8") + SRA->RA_MAT + Dtos(dDataIniNew) )
	
	IF dDataIni <= SR8->R8_DATAFIM        //Checa se Data Inicial da Geração eh Menor que a Data Final
		IF _lCheckAuto                //Se eh processamento em lote adiciona mensagem ao log
			aAdd( aProcessoLog , {"1",STR0008+ " "+STR0012+ " "+SRA->RA_MAT + " "+STR0015+" "+Dtoc(R8_DATAINI)+ " " + STR0016 + Dtoc(R8_DATAFIM),SRA->RA_MAT} ) //"Ja Existe Este Periodo Cadastrado"
			nTotLog1++
			++nRegsProc
			lRetSR8 := .F.                                                                    // acumula contador de registros
		Else                 // se eh processamento de apenas um funcionario exibe mensagem
			MsgInfo( (STR0008 + " "+STR0012+ " "+SRA->RA_MAT + cCRLF + STR0015+" "+Dtoc(R8_DATAINI)+ " " + STR0016 + " "+Dtoc(R8_DATAFIM)) , OemToAnsi(STR0002) )   //"Ja Existe Este Periodo Cadastrado"
			lRetSR8 := .F.
		Endif
	Endif
Else
	/* -- Grava registro novo Periodo no SR8 -- */
	Reclock("SR8",.T.)
	SR8->R8_FILIAL := SRA->RA_FILIAL
	SR8->R8_DATA   := dDataBase
	SR8->R8_MAT    := SRA->RA_MAT
	SR8->R8_TIPOAFA:= cTipAFA
	SR8->R8_PD     := cVrbFerAfa
	SR8->R8_DURACAO:= nSaldoFer
	SR8->R8_DATAINI:= dDataIniNew
	SR8->R8_DATAFIM:= dDataFimNew
	SR8->R8_TIPOGER:= "2"                      //1=Informado 2=Gerado
	
	IF cPaisLoc $ 'ANG/PTG'
		SR8->R8_DPAGAR  := nSALDOFER 
		SR8->R8_SDPAGAR := nSALDOFER 
		SR8->R8_PER     := cPeriodo
		SR8->R8_PROCES  := SRA->RA_PROCES		
	ENDIF
	MsMm(SR8->R8_CODMEMO,NIL,NIL,mOBSERV,1,NIL,NIL,"SR8","R8_CODMEMO")
	( "SR8" )->( MsUnlock() )
	
	/* -- Grava registro novo Periodo no SRH -- */
	dbSelectArea("SRH")
	dbSetOrder(RetOrder("SRH","RH_FILIAL,RH_MAT,RH_DATABAS,RH_DATAINI"))
	
	IF dbSeek(SRA->RA_FILIAL + SRA->RA_MAT + Dtos(dPerPrxIni) + Dtos(dDataIniNew) )
		
		//Grava LOg de Processamento
		If _lCheckAuto
			aAdd( aProcessoLog , {"1",STR0025 + " " + STR0012 + SRA->RA_MAT + " - " + STR0015 + " "+Dtoc(RH_DATAINI)+ " " + STR0016+ " " + Dtoc(RH_DATAFIM)+" "+STR0018+Str(RH_DFERIAS),SRA->RA_MAT} ) ;
			//"Ja Existe um periodo de gozo Nesta Data,escolha outro Periodo"##"Matrícula: "##"Data Início"##"Data Fim"##"Qt.Dias:"
			nTotLog2++
			++nRegsProc                                                                      // acumula contador de registros
		Else
			MsgInfo( (STR0025 + " " + STR0012 + SRA->RA_MAT + cCRLF + STR0015 + " "+Dtoc(RH_DATAINI)+ " " + STR0016+" "+ Dtoc(RH_DATAFIM)+" "+STR0018+Str(RH_DFERIAS) ), OemToAnsi(STR0002) )
			//"Ja Existe um periodo de gozo Nesta Data,escolha outro Periodo"##"Matrícula: "##"Data Início"##"Data Fim"##"Qt.Dias:"
			++nRegsProc                                                                      // acumula contador de registros
		ENDIF
	Else
		Reclock("SRH",.T.)
		SRH->RH_FILIAL := SRA->RA_FILIAL
		SRH->RH_MAT    := SRA->RA_MAT
		SRH->RH_DATABAS:= dPerPrxIni
		SRH->RH_DBASEAT:= dPerPrxFim
		SRH->RH_DATAINI:= dDataIniNew               // Data Inicial de Gozo Proximo Periodo Data Inicial + 1
		SRH->RH_DATAFIM:= dDataFimNew               // Data Final de Gozo Parametros
		SRH->RH_DFERIAS:= nSaldoFer               // Dias de Saldo de Ferias
		SRH->RH_TIPO   := "2"                     // 1=PAGTO;2=GOZO
		MsUnlock()
		IF _lCheckAuto                            // Se eh processamento em lote adiciona mensagem ao log
			aAdd( aProcessoLog , {"3",STR0055 + " " + STR0012 + SRA->RA_MAT + " - "+STR0015 + " "+Dtoc(RH_DATAINI)+ " " + STR0016+ " "+Dtoc(RH_DATAFIM)+" "+STR0018+Str(nSALDOFER),SRA->RA_MAT} ) ;
			//"Gerado um novo Periodo de Gozo - OK"##"Matrícula: "##"Data Início"##"Data Fim"##"Qt.Dias:"
			nTotLog1++
			++nRegsProc                                                     	                 // acumula contador de registros
		Else                                     // se eh processamento de apenas um funcionario exibe mensagem
			MsgInfo( (STR0055 + " " + STR0012 + SRA->RA_MAT + cCRLF + STR0015 + " "+ Dtoc(RH_DATAINI)+ " " + STR0016+ " "+Dtoc(RH_DATAFIM)+" "+STR0018+Str(nSALDOFER,2)) , OemToAnsi(STR0002) )
			//"Gerado um novo Periodo de Gozo - OK"##"Matrícula: "##"Data Início"##"Data Fim"##"Qt.Dias:"
			++nRegsProc
		Endif
	ENDIF
	
	//Grava Novo Periodo SRF, Aquisitivo de acordo com a pergunta = Sim,
	
	/* Rotina de Busca Periodo Aquisitivo SRF */
	dbSelectArea("SRF")
	dbSetOrder(RETORDER("SRF","RF_FILIAL, RF_MAT, RF_DATABAS") )
	IF !SRF->( dbSeek( SRA->RA_FILIAL + SRA->RA_MAT + dTOS(dPerPrxIni) ))
		Reclock( "SRF" , .T. )
		SRF->RF_FILIAL 	:= SRA->RA_FILIAL
		SRF->RF_MAT		:= SRA->RA_MAT
		SRF->RF_DATABAS	:= dPerPrxIni
		SRF->RF_DATAFIM	:= dPerPrxFim
		SRF->RF_DATAINI	:= dPerPrxIni
		SRF->RF_PD      := FGETCODFOL( "0072" )
		SRF->RF_STATUS  := "1"
		SRF->RF_DIASANT := nSaldoFer
		SRF->( MsUnLock() )
		
		IF _lCheckAuto                           // Se eh processamento em lote adiciona mensagem ao log
			aAdd( aProcessoLog , {"3",OEMTOANSI(STR0009) + " " + STR0012 + SRA->RA_MAT + " - "+STR0015 + " "+Dtoc(RF_DATABAS)+ " " + STR0016+ " " + Dtoc(RF_DATAFIM)+" "+STR0018+Str(nSALDOFER),SRA->RA_MAT} ) ;
			//"Gerado um novo Periodo de Férias - OK"##"Matrícula: "##"Data Início"##"Data Fim"##"Qt.Dias:"
		ELSE
			MsgInfo( (STR0009 + " " + STR0012 + SRA->RA_MAT + cCRLF + STR0015 + " "+ Dtoc(RF_DATABAS)+ " " + STR0016+ " "+Dtoc(RF_DATAFIM)+" "+STR0018+Str(nSALDOFER,2)) , OemToAnsi(STR0002) )
			//"Gerado um novo Periodo de Ferias - OK"##"Matrícula: "##"Data Início"##"Data Fim"##"Qt.Dias:"
			++nRegsProc
		ENDIF
	Else
		RecLock("SRF",.F.)
		SRF->RF_DIASANT += nSaldoFer
		SRF->(MsUnlock())
	ENDIF
Endif
Return

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³GPANGProc      ³Autor³ Tiago Malta          ³Data³20/08/09  ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Executar o processo de Geracao de Ferias para Angola.       ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³<Vide Parametros Formais>									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³<Vide Parametros Formais>									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³GPFERIAS													´
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
Function GPANGProc( cExpFiltro , cTabMestra )
Local aIndex			:= {}
Local aIndexSRA		    := {}
Local bFiltraBrw		:= { || NIL }
Local cFilter			:= ""
Local cTimeIni			:= Time()
Local cDuracaoProcesso	:= ""
Local cAliasSRF         := "SRF"
Local nLog
Local cFiltVen          := ""
Local cCampo            := READVAR()
Private cVrbFERAFA      := FGETCODFOL("0786")    //Identificador de Afastamento de  ferias
Private cVrbFERPGTO     := FGETCODFOL("0072")    //Identificador de Ferias  Pagto
Private aDias           := {}
PRIVATE lCnt            := .F.
Private cPeriodo        := space(6)   
Private aPerAberto      := {}
Private cTipAFA         := ""

If _lCheckAuto // se eh processamento por lote, inicializa arrays utilizados pela funcao Makelog
	/*/
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Adiciona Informacoes no Log de Processamento							³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	AADD( aProcessoTit , {0,STR0028} )	//"Informacoes do Processo de Controle de Ferias "
	aAdd( aProcessoLog , {"0",STR0029 + " " + cTimeIni + " " + STR0030 + " " + Dtoc( MsDate() ),SRA->RA_MAT }) //"Inicio do Processo de Ausencia Ferias"###" de "
	aAdd( aProcessoLog , {"0",STR0053 + " " + IF(SUBSTR(cOpcao,1,1)="1","Sim","Nao"),SRA->RA_MAT }) //"Gera Novo Periodo de Ferias ?"
Endif

dbSelectArea("SRA")

If !_lCheckAuto                                // se eh processamento de apenas um funcionario
	ProcRegua( 2 )
Else
	// se eh processamento em lote
	// monta expressao de filtro
	cFilter	+= IF(!Empty(cFilter), " .and. " + cExpFiltro , cExpFiltro )
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Aplicar o filtro na tabela                                   ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	bFiltraBrw 	:= { || FilBrowse( cTabMestra, @aIndex , @cFilter ) }
	Eval( bFiltraBrw )
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Obtenho o Numero de Registros a serem Processados            ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	nRecCount := ( cTabMestra )->( RecCount() )
	ProcRegua( nRecCount )
	dbGoTop()
Endif

nTotLog1 := 0 // totalizador de registros nao processados
nTotLog2 := 0 // totalizador de registros processados corretamente
nSaldoFer:= 0

While SRA->( !Eof() )
	
	IncProc(STR0031+" -> "+SRA->RA_MAT)      // "Processando Funcionario"
	
	fbuscaSRF() // BUSCA DIAS DE AUSENCIA E GOZO DE FERIAS
	If Empty(aDias)
		Aviso(STR0002,STR0063,{"OK"})
		Exit
	Endif			
	
	If !&cFilter .And. _lCheckAuto           // se eh processamento em lote e registro nao atende ao filtro
		dbSkip()
		Loop
	Endif
	
	// -- Rotina de Busca Afastamentos RCM */
	IF  Empty(cVrbFerAfa)
		MsgInfo( (STR0054) , OemToAnsi(STR0002))  //"O Identificador 0786 e obrigatorio e nao esta relacionado a uma verba"
		RETURN
	ENDIF
	
	dbSelectArea("RCM")
	dbSetOrder(RetOrder("RCM","RCM_FILIAL+RCM_PD"))
	IF dbSeek(xfilial("RCM")+cVrbFerAfa)
		cTipAFA := RCM->RCM_TIPO
		lRet1 := .T.
	Else
		MsgInfo( (STR0056) + " 786" , OemToAnsi(STR0002)) //"O Identificador 0786 e obrigatorio e nao esta relacionado a uma verba"
		lRet1 := .F.
		Return
	Endif
	
	// Log de Processamento
	IF  SRF->RF_PD <> FGETCODFOL("0072")
		IF _lCheckAuto                  							//Se eh processamento em lote adiciona mensagem ao log
			aAdd( aProcessoLog , {"1",STR0058 + " "+STR0012+" "+SRA->RA_MAT,SRA->RA_MAT} ) //"Inconsistencia no Periodo de Férias. Verifique controle Dias De Direito"
			nTotLog1++
			++nRegsProc
		Else                            							// se eh processamento de apenas um funcionario exibe mensagem
			MsgInfo( (STR0058 + cCRLF + STR0012+" "+SRA->RA_MAT ) , OemToAnsi(STR0002))   //"Inconsistencia no Periodo de Férias. Verifique controle Dias De Direito"
		Endif
		lRET1 := .F.
	ENDIF
		
	IF lRET1
		
		fRetPerComp(  Month2Str( dDataIni ) , Year2Str( dDataIni ), nil, SRA->RA_PROCES ,nil, @aPerAberto )
	
		IF 	LEN(aPerAberto) == 0
			MsgInfo( OemToAnsi(STR0070) , OemToAnsi(STR0002) )
			Return()
		ELSE
			cPeriodo := aPerAberto[1][1]
		ENDIF
		
		fBuscaDGozo() // Busca Dias de Gozo
			
		nDiasFerDir := aDias[4]
		nQTFALTA    := aDias[2]+aDias[3]
		
		dPerAquIni :=  SRF->RF_DATABAS     
		dPerAquFim :=  SRF->RF_DATAFIM 
		dPerPrxIni :=  SRF->RF_DATABAS    //Proximo Periodo de Inicio de Ferias
		dPerPrxFim :=  SRF->RF_DATAFIM    //Proximo Periodo Final de Ferias
								
		nDiasFerias := (nDiasFerDir - (nDiasGozo + nQTFALTA) )
		
		IF (nDiasFerias > 0) .And. (nQTDIA <= nDiasFerias)
			
			nSaldoFer   := nQTDIA
			
		ELSEIF (nDiasFerias > 0) .And. (nQTDIA > nDiasFerias)
			
			nSaldoFer  := nDiasFerias - nQTDIA
		ENDIF
		
		IF nSaldoFer > 0  // se a qtd de dias solicitada cabe dentro do periodo atual
			
			Begin Transaction
			
			IF fDGozados(dDataIni,dDataFim)
				fGrvPerAtu()                       // -- Grava Periodo Atual SR8, SRH
			ELSE
				MsgStop(STR0008 + " "+STR0012+ " "+SRA->RA_MAT + cCRLF + STR0015+" "+Dtoc(dDataIni)+ " " + STR0016 + " "+Dtoc(dDataFim))   //"Ja Existe Este Periodo Cadastrado"
			ENDIF
			
			End Transaction
			
		Else  // a qtd de dias solicitada nao cabe dentro do periodo atual
			IF Substr(cOPCAO,1,1) == "2"       //Define se Usuario quer gerar novo periodo = Nao
				// Log de Processamento
				IF _lCheckAuto                  //Se eh processamento em lote adiciona mensagem ao log
					aAdd( aProcessoLog , {"1",STR0048 + " "+STR0012+" "+SRA->RA_MAT +" "+ STR0050 + STR(nQTDIA,2)+" "+STR0049+ STR(nSaldoFER,2),SRA->RA_MAT} ) //"Geracao em Novo Periodo Ignorada pelo Usuário"###"Dias Solicitados:"###"Dias de Saldo:"
					nTotLog1++
					++nRegsProc                // acumula contador de registros
				Else                          // se eh processamento de apenas um funcionario exibe mensagem
					MsgInfo( (STR0048 + cCRLF + STR0012+" "+SRA->RA_MAT +" "+ STR0050 + STR(nQTDIA,2)+" "+STR0049+ STR(nSaldoFER,2) ) , OemToAnsi(STR0002) ) //"Geracao em Novo Periodo Ignorada pelo Usuário"###"Dias Solicitados:"###"Dias de Saldo:"
				Endif
			
			ELSE  // vai gerar novo periodo
				nSaldoFer := nDiasFerias      // pega qtd de dias que ainda resta do periodo atual
				
				IF nSaldoFer <= 0 
				    
					nSaldoFer   := nQTDIA
					lCnt        := .F.   
	   				
	   				IF fBuscaProxPer()
							MsgInfo( OemToAnsi(STR0061) , OemToAnsi(STR0002) )
	 						SRA->( DBSKIP() )
	 						LOOP
	   				ENDIF
				ENDIF
						
				IF nSaldoFer > 0
					lRetSR8 := fGrvSR8New()                    // -- Grava Periodo Atual SR8, SRH
				ENDIF
				
				IF lRetSR8 
				
					IF nQTDIA > nSaldoFer
				   		nSaldoFer := nQTDIA - nSaldoFer
				 	ENDIF
				 	
					dDataIniNew := SR8->R8_DATAFIM + 1
					DiasCalend(dDataIniNew,@dDataIniNew,1,"F",cCampo,.F.)            //Calculo de Dias Uteis
					dDataFimNew := ctod("")
					DiasCalend(dDataIniNew,@dDataFimNew,nSaldoFer,"F",cCampo,.F.)    //Calculo de Dias Uteis
					fGrvPerNew(dDataIniNew,dDataFimNew)
				Endif 
			ENDIF
		ENDIF
		// --Fim
	ENDIF
	dbSelectArea("SRA")
	
	IF !_lCheckAuto
		IncProc(STR0031+" -> "+SRA->RA_MAT) // "Processando Funcionario"
		Exit
	EndIf
	
	dbSkip()
EndDo

If _lCheckAuto // se foi processamento em lote
	If nTotLog1 > 0
		aAdd( aProcessoLog , {"2",STR0039+" "+AllTrim(Str(nTotLog1)),""} )  // 2 = "Total de funcionarios que não foram processados: "
	Endif
	
	If nTotLog2 > 0
		aAdd( aProcessoLog , {"4",STR0040+" "+AllTrim(Str(nTotLog2)),""} )  // 4 = "Total de funcionarios que foram processados: "
	Endif
	aSort(aProcessoLog,,,{|x,y| x[1]+x[3] < y[1]+y[3] }) // coloca o log em ordem por tipo de ocorrencia + matricula
	aAdd( aProcessoLog , {"5",STR0036 + " " + Time() + " " + STR0030 + " "  + Dtoc( MsDate() ),""} )// "Final do Processo de Geracao de Ausencia de Ferias: "###"de"
	aAdd( aProcessoLog , {"6",STR0038 + " " + AllTrim( Str( nRegsProc ) ),""} )	// "Total Geral de Registros Processados: "
	
	aLogAusencia := {}
	For nLog := 1 To Len(aProcessoLog)
		aAdd(aLogAusencia,aProcessoLog[nLog][2])
	Next
	/*/
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Adiciona Informacoes do Processamento no Log Geral           			³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	aAdd( aGPFERTitLog	, aProcessoTit[1] )
	aAdd( aGPFERLog		, aLogAusencia )
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Mostrar o Log                                                          ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	lSubstitui := (_nOpcLog==1)
	If lSubstitui // se existe arquivo de Log e foi selecionada substituicao, o arquivo existente será renomeado
		cExtRel := ".##R"
		cPathFile := ( __RelDir + "GPFERIAS" + cExtRel )
		If File(cPathFile)
			cNewPathFile := __RelDir+"Log_AusenciaFerias_"+Dtos(DDataBase)+"_"+StrTran(Time(),":","")+cExtRel
			fRename( cPathFile , cNewPathFile )
		Endif
	Endif
	MsAguarde( { || fMakeLog(aGPFERLog,aGPFERTitLog,"",.T.,"GPFERIAS",STR0035,"M","P") } ,  STR0038 ) //"Log de Ocorrencias no Processo de Renovação"

Endif
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Reinicializa o filtro utilizando a funcao FilBrowse                    ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
SRA->( dbClearFil(), dbGoTop())
__BatchProc := ""

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fbuscaSRF ºAutor  ³Tiago Malta         º Data ³  08/19/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Função que alimenta o combo dos periodos em aberto no srf º±±
±±º          ³   e busca as ausencias do funcionario.                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fbuscaSRF()

Local cVrtb   := FGETCODFOL("0072")
Local cVrBGoz := FGETCODFOL("0786") 	
Local cOpc	  := ""
Local lRet    := .F.
Local nFer, nAdi, nAus, nPag

nFer := If(cPaisLoc == "EQU",1000,0)
If lColetiva
	aOpcao1 := {}
Endif

IF LEN(aOpcao1) > 0      
				
	aDias := {}
	SRF->( dbSetOrder(2) )
	SRF->( dbSeek( xfilial("SRF") + SRA->RA_MAT + cVrtb ) )
	
	WHILE SRF->(!EOF())
		If cPaisLoc $ "ANG/PTG"
			IF Alltrim(STR(ANO(SRF->RF_DATABAS))) == cOPCAO1 .AND. SRF->RF_MAT == SRA->RA_MAT			
				dDtIni := SRF->RF_DATABAS
				dDtFim := SRF->RF_DATAFIM
				If cPaisLoc == "ANG"
					DiasFerAng(dDtIni,dDtFim,aDias)
				EndIf
				EXIT
			ENDIF
		Elseif cPaisLoc == "EQU"    
			IF SRF->RF_DATABAS = CTOD(AllTrim(SubStr(cOPCAO1,1,At("-",cOpcao1)))) .AND. SRF->RF_MAT == SRA->RA_MAT			
				nDiasFer   := SRF->(RF_DFERVAT + RF_DFERAAT)
				nDiasAdi   := SRF->(RF_DBONVAT + RF_DBONAAT) - SRF->RF_DBONANT
				nDiasAus   := SRF->(RF_DFALVAT + RF_DFALAAT)
				nDiasPag   := SRF->(RF_DIASANT + RF_DFERANT)
				EXIT
			Endif
		Endif
		SRF->(DBSKIP())
	ENDDO      
	lRet := .T.
	
ELSE
	//SRF->( dbSetOrder(2) )		//-RF_FILIAL+RF_MAT+RF_PD+DTOS(RF_DATABAS)                                                                                                                         
	SRF->( dbSetOrder(3) )	//-RF_FILIAL+RF_MAT+RF_PD+RF_STATUS
	SRF->( dbSeek( xfilial("SRF") + SRA->RA_MAT + cVrtb ) )
	WHILE SRF->(!EOF()) 
	
		If SRF->RF_STATUS $ ' 1' .AND. SRF->RF_PD == cVrtb .AND. SRF->RF_MAT == SRA->RA_MAT
			dDtIni := SRF->RF_DATABAS
			dDtFim := SRF->RF_DATAFIM 
			If cPaisLoc $ "ANG/PTG"
				aAdd( aOpcao1 , Alltrim(STR(ANO(SRF->RF_DATABAS))) )
			Else
				cOpc := StrZero(DAY(dDtIni),2) + "/" + StrZero(Month(dDtIni),2) + "/" + StrZero(Year(dDtIni),4) + "    -    "
				cOpc += StrZero(DAY(dDtFim),2) + "/" + StrZero(Month(dDtFim),2) + "/" + StrZero(Year(dDtFim),4)
				aAdd( aOpcao1 , cOpc )
				If nFer > 999
					nFer	:= SRF->(RF_DFERVAT + RF_DFERAAT)
					nAdi	:= SRF->(RF_DBONVAT + RF_DBONAAT)
					nAus	:= SRF->(RF_DFALVAT + RF_DFALAAT) 
					nPag	:= SRF->(RF_DIASANT + RF_DFERANT)
					nAdiPag := SRF->RF_DBONANT
					If lColetiva
						Exit
					Endif
				Endif
			Endif
		EndIf
				
		SRF->(DBSKIP())
		
	ENDDO
	
	IF Len(aOpcao1) > 0
		aOpcao1:= aSort(aOpcao1,,,{|x,y| x < y})
		cOPCAO1 := aOpcao1[1]
		If cPaisLoc == "EQU"
			dPerAquIni := dDtIni
			dPerAquFim := dDtFim
			nDiasFer := nFer
			nDiasAdi := nAdi - nAdiPag
			nDiasAus := nAus
			nDiasPag := nPag
		Endif
		lRet := .T.
	ELSE  
		lRet := .F.
	ENDIF
	
ENDIF

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fBuscaProxPer ºAutor  ³Tiago Malta     º Data ³  08/19/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Função que buca o proximo periodo em aberto               º±±
±±º          ³   										                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fBuscaProxPer()
                           
Local lCnt := .F.

	While SRF->( !EOF() )
	    
	    SRF->( DBSKIP() )
	    
		IF SRF->RF_PD == FGETCODFOL("0072") .AND. SRF->RF_MAT == SRA->RA_MAT .AND. SRF->RF_STATUS $ ' 1'
                        
			aDias      := {}
			
			DiasFerAng(dDtIni,dDtFim,aDias) // BUSCA DIAS DE AUSENCIA E GOZO DE FERIAS
			fBuscaDGozo()
			
			IF len(aDias) > 0
				nDiasFerDir := aDias[4]
				nQTFALTA    := aDias[2]+aDias[3]
				nDiasGozo   := aDias[4]
			Endif
			
			IF ( nDiasFerDir - ( nQTFALTA + nDiasGozo ) >= nSaldoFer )
				lCnt := .T.						   		
		 	ELSE
				SRF->( DBSKIP() )
				lCnt := .F.
			ENDIF
			
		ENDIF
		
	ENDDO
					
RETURN(lCnt)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fBuscaDGozoºAutor ³Microsiga           º Data ³  02/02/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Obtem os dias gozados do periodo aquisitivo.               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function fBuscaDGozo()

	nDiasGozo := 0				
	SRH->( dbSetOrder(1) )
	SRH->( dbSeek( xfilial("SRH") + SRA->RA_MAT + DTOS(SRF->RF_DATABAS) ) )
	WHILE SRH->(!EOF())	.AND. SRH->RH_DATABAS == SRF->RF_DATABAS  .AND. SRH->RH_MAT == SRA->RA_MAT
		IF SRH->RH_TIPO == '2'
			nDiasGozo  += SRH->RH_DFERIAS
		ENDIF
		SRH->(DBSKIP())
	ENDDO              

Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fDGozados ºAutor  ³Tiago Malta         º Data ³  02/02/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se o periodos ja foi gozados.                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fDGozados(dDtini,dDtfim)
            
Local lOk := .T.

	SRH->( dbSetOrder(1) )
	SRH->( dbSeek( xfilial("SRH") + SRA->RA_MAT + DTOS(SRF->RF_DATABAS) ) )
	WHILE SRH->(!EOF()) .AND. SRH->RH_MAT == SRA->RA_MAT
		IF 	SRH->RH_TIPO == '2' .AND. ;
			( dDtini >= SRH->RH_DATAINI  .and. dDtini <= SRH->RH_DATAFIM ) .or. ;
			( dDtfim >= SRH->RH_DATAINI  .and. dDtfim <= SRH->RH_DATAFIM )  .or. ;
			( dDtini <= SRH->RH_DATAINI  .AND. dDtfim >= SRH->RH_DATAFIM )
		
			lOK := .F.
			EXIT
			
		ENDIF
		SRH->(DBSKIP())
	ENDDO    

Return(lOK)

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³GPEQUProc      ³Autor³ Kelly Soares         ³Data³ 13/10/10 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Executar o processo de Geracao de Ferias                    ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³<Vide Parametros Formais>									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³<Vide Parametros Formais>									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³Equador 													´
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*/
Function GPEQUProc()

Local cTipo		:= ""
Local nSaldo	:= 0
Local nSvQtd	:= 0
Local aFer		:= {} 
Local lProjecao := .F.

dbSelectArea("RCM")
dbSetOrder(RetOrder("RCM","RCM_FILIAL+RCM_PD"))
IF dbSeek(xfilial("RCM")+FGETCODFOL("0072"))
	cTipo := RCM->RCM_TIPO
Else
	MsgInfo( OemToAnsi(STR0056) + " 0072." , OemToAnsi(STR0002) )
	Return
Endif     

If !lColetiva //Calculo Individual
	
	GPEQUGrav(cTipo,Left(cPagto,2)="2")
	
Else //Calculo Coletivo

	nTotFun := 0
	DbSelectArea("SRA")
	cFilter	+= IF(!Empty(cFilter), " .and. " + cExpFiltro , cExpFiltro )
	bFiltraBrw 	:= { || FilBrowse( cTabMestra, @aIndex , @cFilter ) }
	Eval( bFiltraBrw )
	nRecCount := ( cTabMestra )->( RecCount() )
	ProcRegua( nRecCount )

	/*/
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ CARREGA PERIODO ATUAL				                           ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	SetRotExec( cRot )                                               	
	lRet := fGetPerAtual( @aPerAtual, xFilial("RCH"), SRA->RA_PROCES, cRot ) // Busca o periodo aberto para trabalho
	If lRet 
		cPer		:= aPerAtual[1,1]
		cNPgto 		:= aPerAtual[1,2]
	Else
		MsgInfo( OemToAnsi( STR0070 ) , OemToAnsi( AllTrim( STR0084 ) ) ) //"Nao existe periodo cadastrado"###"Aviso"
		Return( lRet )	
	EndIf	

	dbGoTop()
	While !Eof()		
		IncProc(STR0031+" -> "+SRA->RA_MAT) // "Processando Funcionario"
		If !&cFilter
			dbSkip()
			Loop
		Endif

		/*/
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ ATUALIZA PERIODO AQUISITIVO (SRF)		                       ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		DbSelectArea("SRF")
		DbSetOrder(3)
		DbSeek( xfilial("SRF") + SRA->RA_MAT + FGETCODFOL("0072") )
		If SRF->RF_STATUS $ ' 1'
			AtuFerEqu(SRF->RF_DATAFIM,SRA->RA_ADMISSA)
			lProjecao := .T.
		Else
			AtuFerEqu(RCH->RCH_DTFIM,SRA->RA_ADMISSA)
        Endif

		nDiasPag := 0
		nAdiPag  := 0
		nSaldo   := 0
		cNewPer  := ""

		fbuscaSRF()
						
		//--------------------------------------------------------------------//
		// Se os dias de gozo extrapolarem a quantidade do periodo, deve ser  //
		// criado um novo com o saldo registrado como dias antecipados.       //
		//--------------------------------------------------------------------//
		If nDiasPag + nQtDia > nDiasFer
			nSaldo := nDiasPag + nQtDia - nDiasFer
			dPerPrxIni := dPerAquFim + 1
			dPerPrxFim := fCalcFimAq(dPerPrxIni)			
			DiasFerEqu(dPerPrxIni, dPerPrxFim, @aFer)
			DbSelectArea("SRF")
			DbSetOrder(1)
			If DbSeek(SRA->RA_FILIAL + SRA->RA_MAT + DTOS(dPerPrxIni))
				RecLock("SRF",.F.)
				SRF->RF_DIASANT := nSaldo
				SRF->(MsUnlock())
            Else
				RecLock("SRF",.T.)	
				SRF->RF_FILIAL	:= SRA->RA_FILIAL
				SRF->RF_MAT		:= SRA->RA_MAT
				SRF->RF_PD		:= fGetCodFol("0072")
				SRF->RF_DATABAS := dPerPrxIni
				SRF->RF_DATAFIM := dPerPrxFim
				SRF->RF_DIASDIR := aFer[1]
				SRF->RF_DIASADI := aFer[2]
				SRF->RF_STATUS	:= "1"
				SRF->RF_DIASANT := nSaldo
				SRF->(MsUnlock())			
			Endif
			cNewPer := OemToAnsi(STR0082) + Space(1) + OemToAnsi(STR0083)
		Endif		      
					
		GPEQUGrav(cTipo,lPagaAdi,.T.)
		
		If lProjecao
			AtuFerEqu(RCH->RCH_DTFIM,SRA->RA_ADMISSA)
		Endif

		nTotFun++
		DbSelectArea("SRA")		
		DbSkip()
		
	Enddo
	MsAguarde( { || fMakeLog(aGPFERLog,{STR0040 + Space(1) + AllTrim(StrZero(nTotFun,5))},"",.T.,"GPFERIAS",STR0035,"G","P") } ,  STR0038 ) //"Log de Ocorrencias
	 
Endif

Return   


/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³GPEQUGrav      ³Autor³ Kelly Soares         ³Data³ 08/11/10 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Gravar os dados de ferias.                                  ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³<Vide Parametros Formais>									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³<Vide Parametros Formais>									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³Equador 													´
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*/
Function GPEQUGrav(cTipo,lGrvAdi,lLog)

Local cMsg	:= If(lColetiva,OemToAnsi(STR0080) + SRA->RA_MAT,"")

Default lLog := .F.

//-----------------------------------------------------------------------//
//   Gera registro de gozo de ferias no SR8	                			 //
//-----------------------------------------------------------------------//
dbSelectArea("SR8")
dbSetOrder(RetOrder("SR8","R8_FILIAL+R8_MAT+DTOS(R8_DATAINI)+R8_TIPOAFA+STR(R8_DIASEMP)"))
If !DbSeek( xFilial("SR8") + SRA->RA_MAT + DTOS(dDataIni) + cTipo , .T. )
	Reclock("SR8",.T.)
	SR8->R8_FILIAL 		:= SRA->RA_FILIAL
	SR8->R8_DATA   		:= dDataBase
	SR8->R8_MAT    		:= SRA->RA_MAT
	SR8->R8_TIPOAFA		:= cTipo
	SR8->R8_PD     		:= FGETCODFOL("0072")
	SR8->R8_DURACAO		:= nQtDia
	SR8->R8_DPAGAR		:= nQtDia
	SR8->R8_SDPAGAR		:= nQtDia
	SR8->R8_DATAINI		:= dDataIni
	SR8->R8_DATAFIM		:= dDataFim
	SR8->R8_PER			:= cPeriodo
	SR8->R8_PROCES		:= cProcesso
	SR8->( MsUnlock() )
	If lLog
		cMsg += Chr(13) + Chr(10)
	Endif
	cMsg += OemToAnsi(STR0021) + Space(1) + OemToAnsi(STR0074)
Else
	If lLog 
		cMsg += Chr(13) + Chr(10)
	Endif
	cMsg += OemToAnsi(STR0077)
Endif
                  
//-----------------------------------------------------------------------//
//   Gera registro de pagamento de ferias no SRH               			 //
//-----------------------------------------------------------------------//
dbSelectArea("SRH")
dbSetOrder(RetOrder("SRH","RH_FILIAL+RH_MAT+DTOS(RH_DATAINI)"))
If !DbSeek( xFilial("SRH") + SRA->RA_MAT + DTOS(dDataIni))
	Reclock("SRH",.T.)
	SRH->RH_FILIAL		:= SRA->RA_FILIAL
	SRH->RH_MAT    		:= SRA->RA_MAT
	SRH->RH_DATABAS		:= CTOD(AllTrim(SubStr(cOPCAO1,1,At("-",cOpcao1))))
	SRH->RH_DBASEAT		:= CTOD(AllTrim(SubStr(cOPCAO1,At("-",cOpcao1)+1,Len(cOPCAO1))))
	SRH->RH_DFERVEN		:= nDiasFer
	SRH->RH_DFERIAS		:= nQtDia
	SRH->RH_DBONIFI		:= If(lGrvAdi,nDiasAdi,0)
	SRH->RH_DFALTAS		:= nDiasAus
	SRH->RH_DATAINI		:= dDataIni
	SRH->RH_DATAFIM		:= dDataFim
	SRH->RH_DTRECIB		:= dDataIni
	SRH->RH_PERIODO		:= cPeriodo
	SRH->RH_PROCES		:= cProcesso
	SRH->RH_TIPCAL  	:= If(lColetiva,"C","N")
	SRH->( MsUnlock() )       
	RetSituacao( SRA->RA_FILIAL , SRA->RA_MAT , .T. )
Endif

//-----------------------------------------------------------------------//
//   Gera registro de pagamento dos dias adicionais de ferias no RGB     //
//-----------------------------------------------------------------------//
If Empty(nDiasAdi)
	lGrvAdi := .F.
	If lColetiva .and. nAdiPag > 0
		cMsg += Chr(13) + Chr(10) + OemToAnsi(STR0082)
	Endif		
Endif

If lGrvAdi
	dbSelectArea("RGB")
	dbSetOrder(RetOrder("RGB","RGB_FILIAL+RGB_MAT+RGB_PD+RGB_PERIOD+RGB_SEMANA+RGB_SEQ"))
	If !DbSeek( xFilial("RGB") + SRA->RA_MAT + FGETCODFOL("1004") + cPeriodo , .T. )
		Reclock("RGB",.T.)
		RGB->RGB_FILIAL		:= SRA->RA_FILIAL
		RGB->RGB_PROCES		:= cProcesso
		RGB->RGB_PERIOD		:= cPeriodo
		RGB->RGB_ROTEIR		:= fGetRotOrdinar()
		RGB->RGB_MAT		:= SRA->RA_MAT
		RGB->RGB_PD			:= FGETCODFOL("1004")
		RGB->RGB_TIPO1		:= "D"
		RGB->RGB_QTDSEM		:= 0
		RGB->RGB_HORAS		:= nDiasAdi
		RGB->RGB_VALOR		:= 0
		RGB->RGB_DTREF		:= RcDtRefInit()
		RGB->RGB_CC			:= SRA->RA_CC
		RGB->RGB_PARCEL		:= 0
		RGB->RGB_TIPO2		:= "I"
		RGB->RGB_DEPTO		:= SRA->RA_DEPTO
		RGB->( MsUnlock() )  
		cMsg += Chr(13) + Chr(10) + OemToAnsi(STR0076)
	Else
		cMsg += Space(1) + OemToAnsi(STR0081)
	Endif
Endif

If lLog
	If !Empty(cNewPer)
		cMsg += Chr(13) + Chr(10) + cNewPer
	Endif
	aAdd(aGPFERLog,{cMsg})
Else
	MsgInfo(cMsg,OemToAnsi(STR0002))
Endif

Return

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³VldPerFer      ³Autor³ Kelly Soares         ³Data³ 13/10/10 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Validacao do periodo de geracao de ferias                   ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³<Vide Parametros Formais>									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³<Vide Parametros Formais>									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³Equador 													´
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*/
Static Function VldPerFer()

Local nCont := 0
Local lRet  := .T.

dbSelectArea("RCH")
dbSetOrder(2)
DbSeek( xFilial("RCH") + cProcesso + cPeriodo , .T. )
    
While RCH->( !Eof() .AND. RCH_FILIAL+RCH_PROCES+RCH_PER == xFilial("RCH") + cProcesso + cPeriodo )
	If Empty(RCH->RCH_DTFECH)
		nCont++
		Exit
	EndIf
	RCH->(DbSkip())
EndDo
If nCont == 0 
	Help( "", 1, "REGNOIS" )
	lRet := .F.
Endif

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPFERIAS  ºAutor  ³Tiago Malta         º Data ³  11/11/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função que calcula o numero de dias entre duas datas acordoº±±
±±º          ³ com o tipo de dias do tipo do afastamento                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function DiasCalend(dDataIni,dDataFim,nQTDIA,nTipoRet,cCampo,lMsg)

Default dDataIni := ctod("//")          
Default dDataFim := ctod("//")  
Default nQTDIA   := 0      
Default cCampo   := ""
Default nTipoRet := "F"    
Default lMsg     :=.F.                                            

	IF cTipoDia == '2' //Dias Corridos 
	
		IF Empty(dDataIni)
			Return()
		Endif                 
		
		dDataFim := ( dDataIni + nQTDIA ) - 1
		nQTDIA   := DATEDIFFDAY(dDataIni,dDataFim)
		
	ELSE     // Dias Uteis                                   
	
		GpeCalend(,,,,,dDataIni,@dDataFim,nQTDIA,nTipoRet,cCampo,lMsg)     
		
	ENDIF

Return()
