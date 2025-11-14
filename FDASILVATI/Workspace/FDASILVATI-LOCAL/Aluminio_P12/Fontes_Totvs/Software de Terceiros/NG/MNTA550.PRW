#Include "MNTA550.ch"
#Include "Protheus.ch"
#Include "FWADAPTEREAI.CH" // Integração via Mensagem Única

#Define DS_MODALFRAME 130 //Estilo que retira o X da janela

#Define _nVERSAO 26 //Versão do fonte

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MNTA550  ³ Autor ³ Ricardo Dal Ponte     ³ Data ³30/11/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Transferencia de bem                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                       

/*
TABELAS ENVOLVIDAS NESTE PROGRAMA
                 
Tabelas do MNT
ST0 - ESPECIALIDADES
ST1 - FUNCIONARIOS
ST4 - SERVICOS DE MANUTENCAO
ST5 - TAREFAS DA MANUTENCAO
ST6 - FAMILIA DE BENS
ST7 - FABRICANTE DE BEM
ST9 - BEM      
STB - DETALHES DO BEM
STC - ESTRUTURA
STF - MANUTENCAO 
STG - DETALHES DE MANUTENCAO 
STH - ETAPAS DA MANUTENCAO
STM - DEPENDENCIAS DA MANUTENCAO
STP - ORDENS SERVICO ACOMPANHAMENTO
STZ - MOVIMENTACAO DE BENS

TP1 - OPCOES DA ETAPA DA MANUTENCAO
TPA - ETAPAS GENERICAS 
TPC - OPCOES DA ETAPA GENERICA
TPE - SEGUNDO CONTADOR DO BEM
TPY - PECAS DE REPOSICAO
TPJ - MOTIVOS
TPN - UTILIZACAO DE BENS  
TPP - O.S. ACOMPANHAMENTO CONTADOR 2   
TPR - CARACTERISTICAS
TPS - LOCALIZACAO

Tabelas do Gestao de Frotas         
TQQ - INCONSISTENCIAS DE ABASTECIMENTO
TQS - CADASTRO DE PNEUS
TQT - MEDIDAS DE PNEUS
TQR - TIPOS DE MODELOS
TQY - STATUS 
TQU - DESENHO DE PNEUS
DA3 - TMS (Veiculos)
M7(SX5) - COR DE VEICULOS
12(SX5 - UF EMPLACAMENTO 
DUT - TIPO DE VEICULOS
TS3 - VEICULOS PENHORADOS
TSJ - LEASING DE VEICULOS
TT8 - TANQUE DO BEM
TQV - HISTORICO DE SULCO DE PNEUS
TQZ - HISTORICO DE STATUS DE PNEUS
 
Tabelas Microsiga  
AC9 - BANCO DO CONHECIMENTO
CTT / SI3- CENTRO DE CUSTO  
QDH - DOCUMENTOS
SA1 - CADASTRO DE CLIENTES
SA2 - CADASTRO DE FORNECEDORES
SAH - CADASTRO DE UNIDADES DE MEDIDA
SB1 - DESCRICAO GENERICA DO PRODUTO
SHB - CENTRO DE TRABALHO
SH1 - RECURSOS
SH4 - FERRAMENTAS
SH7 - CALENDARIO
SN1 - ATIVO FIXO 
*/
Function MNTA550(aAutoTrans, lTransAuto)

	Local aArea		 := GetArea()
	Local aNGBEGINPRM	 := NGBEGINPRM(_nVERSAO)

	Local cMenIni	:= Space(1)

	Local bOk		//Variável para guardar conteúdo de verificação ao se pressionar o botão de confirmação
	Local bCancel	//Variável para guardar conteúdo de verificação ao se pressionar o botão de cancelamento

	/*------------------------------------------------------------------------------------------------
	Esta validação foi adicionada porque a rotina MNTA693 (Construção Civil) utiliza MSExecAuto ATF060
	para transferir bens entre filiais, não havendo necessidade de utilizar a rotina MNTA550 
	(quando esta é chamada pela rotina ATF060).
	------------------------------------------------------------------------------------------------*/
	If IsInCallStack("MNTA693")
		Return .T.
	ElseIf IsInCallStack("ATFA060") //Caso a transferência seja realizada pelo ATF, não permite transferir bens do Construção Civil
		If NGSEEK( "ST9", aAutoTrans[4], 1, "T9_CATBEM" ) == "4" .And. GetNewPar( "MV_NGMNTCC", "N" ) == "S"
			msgstop( STR0204 + " " + STR0205, STR0002 )
			Return .F.
		EndIf
	EndIf

	Private lFechaWin := .T.
	
	//Parametro de Autoexec
	Private lAtfExecAuto  := ( ValType(aAutoTrans) == "A" )
	Private lTAuto := IIf(lTransAuto <> NIL, lTransAuto, .f.)

	//Variavel de filial
	Private cOldFil := cFilAnt
	Private lVerFil := .F.
	Private cBEMREL:="", cFILORI := "", cFILDES := "", cMODO   := ""
	Private cIniCCUSTO := "" , cINICENTRAB := ""
	Private lBEMRPLACE := .F.

	//-------------------------------------------------------------------------------------       
	//Variáveis para verificar tipo de compartilhamento das tabelas envolvidas no processo 
	//-------------------------------------------------------------------------------------
	
	//Tabelas do Sigamnt Padrao
	Private lST0exclus := .F.
	Private lST1exclus := .F.
	Private lST4exclus := .F.
	Private lST5exclus := .F.
	Private lST6exclus := .F.
	Private lST7exclus := .F.
	Private lST9exclus := .F.
	Private lSTBexclus := .F.
	Private lSTCexclus := .F.
	Private lSTFexclus := .F.
	Private lSTGexclus := .F.
	Private lSTHexclus := .F.
	Private lSTMexclus := .F.
	Private lSTPexclus := .F.
	Private lSTZexclus := .F.

	Private lTP1exclus := .F.
	Private lTPAexclus := .F.
	Private lTPCexclus := .F.
	Private lTPEexclus := .F.
	Private lTPYexclus := .F.
	Private lTPJexclus := .F.
	Private lTPNexclus := .F.
	Private lTPPexclus := .F.
	Private lTPRexclus := .F.
	Private lTPSexclus := .F.
	Private lTQ2exclus := .F.
	Private lTS3exclus := .F.
	Private lTSJexclus := .F.

	//Tabelas de Gestao de Frotas
	Private lTQQexclus	:= .F.
	Private lTQSexclus	:= .F.
	Private lTQVexclus	:= .F.
	Private lTQZexclus	:= .F.
	Private lTQTexclus	:= .F.
	Private lTQRexclus	:= .F.
	Private lTQYexclus	:= .F.
	Private lTQUexclus	:= .F.
	Private lDA3exclus	:= .F.
	Private lTT8exclus	:= .F.
	Private lTQMexclus	:= .F.
	Private lM7SX5exclus	:= .F.
	Private l12SX5exclus	:= .F.
	Private lDUTexclus	:= .F.

	Private lTT8Tanque := NGCADICBASE("TT8_FILIAL","A","TT8",.F.) //Verifica se existe tabela de Tanque
	Private lTS3Table  := NGCADICBASE("TS3_FILIAL","A","TS3",.F.) //Verifica se existe tabela de Veiculos Penhorados
	Private lTSJTable  := NGCADICBASE("TSJ_FILIAL","A","TSJ",.F.) //Verifica se existe tabela de Leasing
	Private lTQVTable  := NGCADICBASE("TQV_FILIAL","A","TQV",.F.) //Verifica se existe tabela de Historico de Sulco de Pneus
	Private lTQZTable  := NGCADICBASE("TQZ_FILIAL","A","TQZ",.F.) //Verifica se existe tabela de Historico de Status de Pneus

	//Tabelas da Microsiga
	Private cF3CTTSI3 := IIf(CtbInUse(), "CTT", "SI3")
	Private lAC9exclus := .F.
	Private lACBexclus := .F.
	Private lCTTexclus := .F.
	Private lSI3exclus := .F.
	Private lQDHexclus := .F.
	Private lSA1exclus := .F.
	Private lSA2exclus := .F.
	Private lSAHexclus := .F.
	Private lSB1exclus := .F.
	Private lSHBexclus := .F.
	Private lSH1exclus := .F.
	Private lSH4exclus := .F.
	Private lSH7exclus := .F.
	Private lSN1exclus := .F.

	//-------------------------------------------------------------------------
	//Variáveis para carregar a filial considerando compartilhado e exclusivo
	//-------------------------------------------------------------------------
	
	//Tabelas do Sigamnt Padrao
	Private cFilTrST0 := ""
	Private cFilTrST1 := ""
	Private cFilTrST4 := ""
	Private cFilTrST5 := ""
	Private cFilTrST6 := ""
	Private cFilTrST7 := ""
	Private cFilTrST9 := ""
	Private cFilTrSTB := ""
	Private cFilTrSTC := ""
	Private cFilTrSTF := ""
	Private cFilTrSTG := ""
	Private cFilTrSTH := ""
	Private cFilTrSTM := ""
	Private cFilTrSTP := ""
	Private cFilTrSTZ := ""

	Private cFilTrTP1 := ""
	Private cFilTrTPA := ""
	Private cFilTrTPC := ""
	Private cFilTrTPE := ""
	Private cFilTrTPY := ""
	Private cFilTrTPJ := ""
	Private cFilTrTPN := ""
	Private cFilTrTPP := ""
	Private cFilTrTPR := ""
	Private cFilTrTPS := ""
	Private cFilTrTQ2 := ""
	Private cFilTrTS3 := "", cFilOriTS3 := ""
	Private cFilTrTSJ := "", cFilOriTSJ := ""

	//Tabelas de Gestao de Frotas
	Private cFilTrTQQ := ""
	Private cFilTrTQS := ""
	Private cFilTrTQV := ""
	Private cFilTrTQZ := ""
	Private cFilTrTQT := ""
	Private cFilTrTQR := ""
	Private cFilTrTQY := ""
	Private cFilTrTQU := ""
	Private cFilTrDA3 := ""
	Private cFilTrTT8 := ""
	Private cFilTSX5M7 := ""
	Private cFilTSX512 := ""
	Private cFilTrDUT  := ""

	//Tabelas da Microsiga
	Private cFilTrAC9 := ""
	Private cFilTrACB := ""
	Private cFilTrCTT := ""
	Private cFilTrSI3 := ""
	Private cFilTrQDH := ""
	Private cFilTrSA1 := ""
	Private cFilTrSA2 := ""
	Private cFilTrSAH := ""
	Private cFilTrSB1 := ""
	Private cFilTrSHB := ""
	Private cFilTrSH1 := ""
	Private cFilTrSH4 := ""
	Private cFilTrSH7 := ""
	Private cFilTrSN1 := ""

	Private cNomFilA, cNomFilT, cEmpreAt, cNomCCus, cNomCTra, cCausaRemC, cNomeCau, cIndTRBACB
	
	Private vBemEst	:= {}
	Private aVetInr	:= {}
	Private aPKey		:= {}
	
	Private lDoctSTH	:= .F.
	Private TipoAcom	:= .F.
	Private TipoAcom2	:= .F.
	
	Private cARQTRB,cARQST9,cARQSTB,cARQTPY,cARQTQS,cARQTQV,cARQTQZ,cARQAC9,cARQACB,cARQTPN,cARQTPE,cARQSTC
	Private cARQSTZ,cARQSTF,cARQST5,cARQSTM,cARQSTG,cARQSTH,cARQTP1,cARQTS3,cARQTSJ,cARQTT8
	Private cIndTrb,cIndSt9,cIndStb,cIndTpy,cIndTqs,cIndTqv,cIndTqz,cIndAc9,cIndAcb,cIndTpn,cIndTpe,cIndStc
	Private cIndStz,cIndStf,cIndSt5,cIndStm,cIndStg,cIndSth,cIndTp1,cIndTs3,cIndTsj,cIndTt8

	Private oMemo
	Private oDLGA //Declaração do objeto usado no MSDIALOG para montagem da tela
	
	//-------------------------------------------------------------------------
	//Variáveis utilizadas para criação das tabelas temporárias.
	//-------------------------------------------------------------------------
	Private cAliTRBIn		:= GetNextAlias() //Inconsistências
	Private cAliTRBST9	:= GetNextAlias() //ST9
	Private cAliTRBSTB	:= GetNextAlias() //STB
	Private cAliTRBTPY	:= GetNextAlias() //TPY
	Private cAliTRBTQS	:= GetNextAlias() //TQS
	Private cAliTRBTQV	:= GetNextAlias() //TQV
	Private cAliTRBTQZ	:= GetNextAlias() //TQZ
	Private cAliTRBAC9	:= GetNextAlias() //AC9
	Private cAliTRBACB	:= GetNextAlias() //ACB
	Private cAliTRBTPE	:= GetNextAlias() //TPE
	Private cAliTRBSTC	:= GetNextAlias() //STC
	Private cAliTRBSTZ	:= GetNextAlias() //STZ
	Private cAliTRBST5	:= GetNextAlias() //ST5
	Private cAliTRBSTM	:= GetNextAlias() //STM
	Private cAliTRBSTG	:= GetNextAlias() //STG
	Private cAliTRBSTH	:= GetNextAlias() //STH
	Private cAliTRBTP1	:= GetNextAlias() //TP1
	Private cAliTRBTS3	:= GetNextAlias() //TS3
	Private cAliTRBTSJ	:= GetNextAlias() //TSJ
	Private cAliTRBTT8	:= GetNextAlias() //TT8
	Private cAliTRBSTF	:= GetNextAlias() //STF
	
	Store '' To cNomFilA, cNomFilT, cEmpreAt, cNomCCus, cNomCTra, cCausaRemC, cNomeCau

	//---------------------------------------------------------------
	//Verificação de Dicionário
	//---------------------------------------------------------------
	dbSelectArea("SX3")
	dbSetOrder(1)
	If !dbSeek("TQ2")
		cMenIni := "SX3"
	EndIf

	If Empty(cMenIni)
		dbSetOrder(2)
		If !dbSeek("TQ2_CCUSTO")
			MsgInfo(STR0001,STR0002) //"Problema no dicionario SX3 .. Campo TQ2_CCUSTO nao encontrado"###"ATENCAO"
			Return .T.
		EndIf

		If !dbSeek("TQ2_CENTRA")
			MsgInfo(STR0003,STR0002) //"Problema no dicionario SX3 .. Campo TQ2_CENTRA nao encontrado"###"ATENCAO"
			Return .T.
		EndIf
	EndIf

	If dbSeek("TH_DOCTO")
		lDOCTSTH := .T.
	EndIf

	dbSetOrder(1)
	If Empty(cMenIni)
		dbSelectArea("SX2")
		dbSetOrder(1)
		If !dbSeek("TQ2")
			cMenIni := "SX2"
		EndIf
	EndIf

	If Empty(cMenIni)
		dbSelectArea("SIX")
		dbSetOrder(1)
		If !dbSeek("TQ2")
			cMenIni := "SIX"
		EndIf
	EndIf

	If !Empty(cMenIni)
		MsgInfo(STR0004+" "+cMenIni,STR0002)  //"Arquivo\Tabela TQ2 nao presente no"###"ATENCAO"
		Return .T.
	EndIf

	dbSelectArea("TQ2")
	If Select("TQ2") == 0
		MsgInfo(STR0005,STR0002)  //"Arquivo\Tabela TQ2 nao esta em uso (aberta)"###"ATENCAO"
		Return .T.
	EndIf

	//Gestão de Frotas
	Private lOSObr	:= (GetNewPar("MV_NGINFOS","1") = "1")		//Obriga digitar O.S
	Private lTMSInt	:= (GetNewPar("MV_NGMNTMS","N") $ "S/P")	//Integracao com TMS
	Private lTQSInt	:= (GetNewPar("MV_NGPNEUS","N") = "S")		//Integracao com TQS
	Private lFROInt	:= (GetNewPar("MV_NGMNTFR","N") = "S")		//Utiliza Frota
	Private lMultEmp	:= (GetNewPar("MV_NGMULEM","N") $ "S/P")	//Utiliza Conceito MultiEmpresa
	
	Private cBemTr	:= GetNewPar("MV_NGBEMTR","")  //Status do bem transferido
	Private nOpcax	:= 3

	NgHelp("TQ2_CODBEM",STR0184, .F.) //"Código de identificação do Bem"
	NgHelp("CCAUSAREMC",STR0185, .F.) //"Código da causa da transferência do Bem"
	NgHelp("CCAUSAREMC",STR0185, .F.) //"Código da causa da transferência do Bem"

	cEmpreAt      := IIf( FindFunction("FWGrpCompany"), FWGrpCompany(), SM0->M0_CODIGO )
	
	cNomFilA      := AllTrim(SM0->M0_FILIAL) + " / " + AllTrim(SM0->M0_NOME)
	
	cNomFilT      := Space( Len(cNomFilA) )
	cCausaRemC    := Space( TamSX3('TZ_CAUSA')[1] )
	cNomeCau      := Space(20)
	
	M->TQ2_CODBEM := Space( TamSX3('T9_CODBEM')[1] )
	
	M->TQ2_FILORI := IIf( FindFunction("FWCodFil"), FWCodFil(), SM0->M0_CODFIL )
	M->TQ2_FILDES := IIf( FindFunction("FWSizeFilial"), Space( FWSizeFilial() ), Space( Len(TQ2->TQ2_FILIAL) ) )
	
	M->TQ2_DATATR := dDataBase
	
	M->TQ2_HORATR := SubStr( Time(), 1, 5 )
	M->TQ2_ORDEMT := Space( TamSX3('TJ_ORDEM')[1] )
	
	M->TQ2_POSCON := 0
	M->TQ2_POSCO2 := 0
	
	M->TQ2_MOTTRA := Space( 1000 )
	M->TQ2_CCUSTO := Space( TamSX3('TJ_CCUSTO' )[1] )
	M->TQ2_CENTRA := Space( TamSX3('TJ_CENTRAB')[1] )
	
	//Criação de arquivos temporários
	A550OPEN()

	//Consistencia do modo de criacao da tabelas/arquivos
	If !A550MO()
		NGDELETRB(cAliTRBIn,cARQTRB)
		Return .T.
	EndIf

	//---------------------------------------------------------------
	//Carrega modo exclusivo ou compatilhado das tabelas
	//---------------------------------------------------------------
	A550X2MOD()

	//---------------------------------------------------------------
	//Verificacao se houveram inconsistencias para a transferencia
	//---------------------------------------------------------------
	If !A550CHKINC(.F.)
		If lAtfExecAuto
			Return .F.
		Else
			A550CLOSE()
			Return .T.
		EndIf
	EndIf

	lVerFil := IIf( cF3CTTSI3 == "CTT", lCTTexclus, IIf(cF3CTTSI3 == "SI3",lSI3exclus,.F.) )

	If lAtfExecAuto
	
		//Carrega a descrição da nova filial
		dbSelectArea("SM0")
		dbSetOrder(1)
		If dbSeek(cEMPREAT+aAutoTrans[3])
			cNOMFILT := Alltrim(SM0->M0_FILIAL)+" / "+Alltrim(SM0->M0_NOME)
		EndIf

		//Verifica se o bem possui uma estrutura(tanto quanto pai como filho)
		If NGIFDBSEEK('STC',aAutoTrans[4],1) .Or. NGIFDBSEEK('STC',aAutoTrans[4],3)
			MsgInfo("O Bem "+ AllTrim(aAutoTrans[4]) + " está numa estrutura, sendo assim não é possível continuar com a transferência.")
			Return .F.
		EndIf
		
		//Verifica se o bem possui contador 
		dbSelectArea("ST9")
		dbSetOrder(1)
		If dbSeek(xFilial("ST9") + aAutoTrans[4] )

			If ST9->T9_TEMCONT == "S"
				TIPOACOM := .T.
			EndIf

			//Verica se o bem utiliza segundo contador
			dbSelectArea("TPP")
			dbSetOrder(2)
			If dbSeek(xFilial("TPP") + aAutoTrans[4] )
				TIPOACOM2 := .T.
			EndIf

		EndIf

		//Carrega a decrição do novo centro de custo
		cNomCCus := NGSEEK('CTT', aAutoTrans[5][1], 1, 'CTT->CTT_DESC01', aAutoTrans[3])
			
		M->TQ2_DATATR := aAutoTrans[1]
		M->TQ2_HORATR := aAutoTrans[2]
		M->TQ2_FILDES := aAutoTrans[3]
		M->TQ2_CODBEM := aAutoTrans[4]
		M->TQ2_CCUSTO := aAutoTrans[5][1]
		M->TQ2_FILORI := aAutoTrans[6]
		
		//Carrega filial de cada tabela das transações
		A550XFILI()
		
		dbSelectArea("SM0")
		dbSetOrder(1)
		If dbSeek(cEMPREAT+M->TQ2_FILORI)
			cNOMFILA := Alltrim(SM0->M0_FILIAL)+" / "+Alltrim(SM0->M0_NOME)
		EndIf
		
	EndIf

	//---------------------------------------------------------------
	//Montagem da tela
	//---------------------------------------------------------------
	nOpcax := 3
	
	bOk := {||If(!A550CONOK(oDlga),nOpcazx := 0,oDLGA:End())} //Armazenamento da validação de confirmação
	bCancel := {|| nOpcaX := 1 , IIf( lAtfExecAuto, IIf (MsgYesNo("O processo de tranferência será interrompido. Confirma?" ), oDLGA:End(), .T.), oDLGA:End() )} //Armazenamento da validação de cancelamento
	
	While (nOpcax <> 1)
		//Define MsDialog oDLGA From 90,190 To 550,575 Title OemToAnsi("Dados para a TRANSFERENCIA") Pixel 
		DEFINE MSDIALOG oDLGA From 90,190 To 580,575 Title OemToAnsi(STR0006) Pixel Style DS_MODALFRAME  //"Dados para a TRANSFERENCIA"
																							//Style define um modelo a ser utilizado pela janela do MSDIALOG.
																							//O estilo 128 retira o X do topo superior direito da janela, impedindo
																							//o usuário de pular validações que devem ser realizadas ao cancelar/fechar
																							//a rotina.

		oDLGA:lEscClose := .F.
	
		@ 1.5,01.0 Say OemtoAnsi(STR0007) SIZE 80,10 COLOR CLR_HBLUE  //"Codigo do bem"
		@ 1.5,07.4 MsGet M->TQ2_CODBEM  Picture '@!' Size 60,10 F3 "ST9" Valid ExistCpo("ST9",M->TQ2_CODBEM) .And. A550COBEM() When !lAtfExecAuto HASBUTTON
	
		@ 2.6,01.0 Say OemtoAnsi(STR0008) SIZE 80,10 COLOR CLR_HBLUE  //"Filial Atual do Bem"
		@ 2.6,07.4 MsGet M->TQ2_FILORI Picture '@!' Size 42,10 When .F.
		@ 2.6,12.7 MsGet cNOMFILA Picture '@!' Size 86,10 When .f.
	
		@ 3.7,01.0 Say OemtoAnsi(STR0009) SIZE 80,10 COLOR CLR_HBLUE  //"Nova Filial do Bem"
		@ 3.7,07.4 MsGet M->TQ2_FILDES Picture '@!' Size 42,10 F3 "XM0" Valid A550FILI() When !lAtfExecAuto HASBUTTON
		@ 3.7,13.3 MsGet cNOMFILT Picture '@!' Size 86,10 When .f.
	
		@ 5.0,01.0 Say OemtoAnsi(STR0010) SIZE 80,10 COLOR CLR_HBLUE  //"Centro de Custo"
		@ 5.0,07.4 MsGet oCCusto Var M->TQ2_CCUSTO Picture '@!' Size 33,10 F3 cF3CTTSI3 Valid A550CCUS() When !lAtfExecAuto HASBUTTON
		
		If lVerFil
			oCCusto:bGotFocus  := {|| fTrocaFil(2) }
			oCCusto:bLostFocus := {|| fTrocaFil(1) }
		Endif
	
		@ 5.0,13.3 MsGet cNOMCCUS Picture '@!' Size 85,10 When .f.
	
		@ 6.1,01.0 Say OemtoAnsi(STR0011) SIZE 80,10  //"Centro Trabalho"
		@ 6.1,07.4 MsGet oCTrab Var M->TQ2_CENTRA Picture '@!' Size 45,10 F3 "SHB" Valid A550CENTR() HASBUTTON
		@ 6.1,13.3 MsGet cNOMCTRA Picture '@!' Size 85,10 When .f.
		
		If lVerFil
			oCTrab:bGotFocus  := {|| fTrocaFil(2) }
			oCTrab:bLostFocus := {|| fTrocaFil(1) }
		Endif
	
		@ 7.4,01.0 Say OemtoAnsi(STR0012) SIZE 80,10 COLOR CLR_HBLUE  //"Data Transferencia"
		@ 7.4,07.4 MsGet M->TQ2_DATATR Picture '99/99/99' Size 42,10 Valid Naovazio()  When !lAtfExecAuto HASBUTTON
		@ 7.4,13.6 Say OemtoAnsi(STR0013) SIZE 80,10 COLOR CLR_HBLUE  //"Hora"
		@ 7.4,15.3 MsGet M->TQ2_HORATR Picture '99:99' Size 20,10 Valid NGVALHORA(M->TQ2_HORATR,.T.) When !lAtfExecAuto
	
		@ 8.5,01.0 Say OemtoAnsi(STR0014) SIZE 80,10  //"Contador 1"
		@ 8.5,07.4 MsGet M->TQ2_POSCON Picture '@E 999,999,999' Size 45,10 When TIPOACOM  Valid CHKPOSLIM(M->TQ2_CODBEM,M->TQ2_POSCON,1) .And. Positivo()
	
		@ 9.6,01.0 Say OemtoAnsi(STR0015) SIZE 80,10  //"Contador 2"
		@ 9.6,07.4 MsGet M->TQ2_POSCO2 Picture '@E 999,999,999' Size 45,10 When TIPOACOM2 Valid CHKPOSLIM(M->TQ2_CODBEM,M->TQ2_POSCO2,2) .And. Positivo()
	
		If lOSObr
			@ 11.0,01.0 Say OemtoAnsi(STR0016) SIZE 80,10 COLOR CLR_HBLUE  //"Ordem de Servico"
		Else
			@ 11.0,01.0 Say OemtoAnsi(STR0016) SIZE 80,10  //"Ordem de Servico"
		EndIf
		
		@ 11.0,07.4 MsGet M->TQ2_ORDEMT Picture '@!' Size 30,10 F3 "STJ" Valid A550CONOS() HASBUTTON
	
		@ 12.0,01.0 Say OemtoAnsi(STR0017) SIZE 80,10  //"Causa Remoc."
		@ 12.0,07.4 MsGet CCAUSAREMC Picture '@!' Size 30,10 F3 "STN" Valid A550CRECOM() HASBUTTON
		@ 12.1,13.0 MsGet cNOMECAU  Picture '@!' Size 87,10 When .f.
	
		@ 13.1,01.0 Say OemToAnsi(STR0018) SIZE 80,10 COLOR CLR_HBLUE  //"Motivo da Tranferencia"
		@ 14.2,01.0 GET oMemo Var M->TQ2_MOTTRA MEMO SIZE 180,042 MEMO
	
		ACTIVATE MSDIALOG oDLGA ON INIT EnchoiceBar(oDLGA, bOk, bCancel,,,) CENTERED
	
	End

	If nOpcax <> 1 .And. !lFechaWin
		
		A550CLOSE()
		Return !lAtfExecAuto
		
	ElseIf lFechaWin
	
		A550CLOSE()
		Return .F.
		
	EndIf

	aBemTra := NGCOMPEST(M->TQ2_CODBEM, "B", .F., .F., .F.)

	//---------------------------------------------------------------
	//Executa testes antes da gravação final
	//---------------------------------------------------------------

	//---------------------------------------------------------------
	//Cadastro de Bens
	//---------------------------------------------------------------
	A550ST9T() //Bem
	A550STBT() //Características do Bem
	A550TPYT() //Peças de Reposição do Bem
	
	If lFroInt
		A550TQST() //Pneus
	EndIf

	//---------------------------------------------------------------
	//Estrutura de bens
	//---------------------------------------------------------------
	A550STCT() //Estrutura do bem

	//---------------------------------------------------------------
	//Cadastro de Manutencao
	//---------------------------------------------------------------
	A550STFT() //Manutenção
	A550ST5T() //Tarefas da Manutenção
	A550STGT() //Detalhes da Manutenção
	A550STHT() //Etapas da Manutenção
	A550TP1T() //Opções das Etapa de Manutenção
	
	If lCTTexclus
		A550CTTT(aAutoTrans) //Centros de Custo
	EndIf
	
	//---------------------------------------------------------------
	//Verifica se houveram inconsistências para a transferência
	//---------------------------------------------------------------
	If !A550CHKINC(.T.)
		
		A550CLOSE()
		
		Return .T.
	EndIf

	//---------------------------------------------------------------
	//Operação de Transferência
	//---------------------------------------------------------------
	If A550GRAV() 
		MsgInfo(STR0019+"!", STR0020) //"Operacao de transferencia realizada com sucesso" ## "PARECER FINAL"
	Endif
	//---------------------------------------------------------------

	A550CLOSE()

	NGRETURNPRM(aNGBEGINPRM)

	RestArea(aArea)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³A550TRAS  ³ Autor ³ In cio Luiz Kolling   ³ Data ³22/11/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Faz a transferencia                                         ³±±
±±³__________³____________________________________________________________³±±
±±³Parametros³nREGCONT1 = Numero do registro logico do bem (Contador 1)   ³±±
±±³          ³nREGCONT2 = Numero do registro logico do bem (Contador 2)   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A550TRAS(nREGCONT1,nREGCONT2)
Local i, nn
Local nCONTAD1 , nCONTAD2, cCENTRAB                      
Private cARQX, cIdx

//Hora de inclusao na estrutura
cHORAINC := MTOH(HTOM(M->TQ2_HORATR)+1)     

// Monta a estrutura do bem
NGESTRUTRB(M->TQ2_CODBEM,"B","TRBSTRU")

dbSelectArea("TRBSTRU")
dbgotop()
If Reccount() > 0        
   
   //Grava o registro de entrada na estrutura do bem pai
   If !lMultEmp //lMultEmp - nesse caso STP E TPP sao compartilhadas
	   If TIPOACOM .And. nREGCONT1 > 0  
	      dbSelectArea("ST9")
	      dbGoto(nREGCONT1)
	      If ST9->T9_POSCONT > 0
	         A550GRVHIS(ST9->T9_CODBEM,ST9->T9_POSCONT,ST9->T9_VARDIA,;
	                    ST9->T9_DTULTAC,ST9->T9_CONTACU,ST9->T9_VIRADAS,;
	                    cHORAINC ,1,"C")     
	      EndIf               
	   EndIf 
	   
	   If TIPOACOM2 .And. nREGCONT2 > 0 
	      dbSelectArea("TPE")
	      dbGoto(nREGCONT2)
	      If TPE->TPE_POSCON > 0 
	         A550GRVHIS(TPE->TPE_CODBEM,TPE->TPE_POSCON,TPE->TPE_VARDIA,;
	                    TPE->TPE_DTULTA,TPE->TPE_CONTACU,TPE->TPE_VIRADA,;
	                    cHORAINC,2,"C")           
	      EndIf       
	   EndIf 
	EndIf

   dbSelectArea("TRBSTRU")
   While !Eof()

      // Limpa e cria arquivo temporario do st9
      dbSelectArea(cAliTRBST9)
      ZAP
       
      // Limpa e cria arquivo temporario do tpe
      dbSelectArea(cAliTRBTPE)
      ZAP

      dbSelectArea("ST9")
      dbSetOrder(1)
      If dbSeek(Xfilial("ST9")+TRBSTRU->TC_COMPONE)

         //faz uma copia do ST9
         dbSelectArea(cAliTRBST9)
         RecLock(cAliTRBST9,.T.)
         For i := 1 TO FCOUNT()
             pp   := "ST9->"+ FieldName(i)
             vl   := "(cAliTRBST9)->"+ FieldName(i)
             &vl. := &pp.  
         Next i   
         MsUnLock(cAliTRBST9)
         
         //Altera o status do ST9
         dbSelectArea("ST9")
         RecLock("ST9",.F.)
         ST9->T9_SITMAN := "I"
         ST9->T9_SITBEM := "T"
	      If lFROInt .And. !Empty(cBEMTR)
				ST9->T9_STATUS := cBEMTR
	      EndIf
         MsUnLock("ST9")

         //Cria um novo st9 com a nova filial
         dbSelectArea("ST9")
         dbSetOrder(1)
         If dbSeek(cFilTrST9+TRBSTRU->TC_COMPONE)
            RecLock("ST9",.F.)
         Else
            RecLock("ST9",.T.)
            ST9->T9_FILIAL := cFilTrST9
         EndIf
          
         For i := 1 TO FCOUNT()
         
             nn := FieldName(i)
             pp   := "ST9->"+ FieldName(i)
             vl   := "(cAliTRBST9)->"+ FieldName(i)
                      
             If nn == "T9_CODIMOB" 
                If !lSN1exclus .Or. lTAuto
                   &pp. := &vl. 
                Else
                   ST9->T9_CODIMOB := "" 
                EndIf    
             
             ElseIf nn == "T9_RECFERR" 
                If (cAliTRBST9)->T9_FERRAME == "F" 
                   If !lSH4exclus  
                      &pp. := &vl. 
                   Else
                      ST9->T9_RECFERR := "" 
                   EndIf    
                ElseIf (cAliTRBST9)->T9_FERRAME == "R" 
                   If !lSH1exclus    
                      &pp. := &vl. 
                   Else
                      ST9->T9_RECFERR := "" 
                   EndIf 
                EndIf 
             
             ElseIf nn == "T9_CENTRAB"  
                   ST9->T9_CENTRAB := M->TQ2_CENTRA   
             
             ElseIf nn == "T9_FORNECE" 
                If !lSA2exclus  
                   &pp. := &vl. 
                Else
                   ST9->T9_FORNECE := ""
                EndIf    
          
             ElseIf nn == "T9_FABRICA" 
                If !lST7exclus  
                   &pp. := &vl. 
                Else
                   ST9->T9_FABRICA := ""
                EndIf              
          
             ElseIf nn == "T9_CODESTO" 
                If !lSB1exclus   
                   &pp. := &vl. 
                Else
                   ST9->T9_CODESTO := ""
                EndIf              

             ElseIf nn == "T9_CLIENTE" 
                If !lSA1exclus    
                   &pp. := &vl. 
                Else
                   ST9->T9_CLIENTE := ""
                EndIf              
   
             ElseIf nn == "T9_MTBAIXA" 
                If !lTPJexclus      
                   &pp. := &vl. 
                Else
                   ST9->T9_MTBAIXA := ""
                EndIf    

             ElseIf nn == "T9_TIPMOD" .Or.  nn == "T9_STATUS" .Or.  nn == "T9_CORVEI";//FROTAS  
                    .Or. nn == "T9_UFEMPLA" .Or. nn == "T9_CODTMS" .Or. nn == "T9_TIPVEI"

                If  nn == "T9_TIPMOD" 
                    If !lTQRexclus      
                       &pp. := &vl. 
                    Else
                       ST9->T9_TIPMOD := ""
                    EndIf    

                ElseIf nn == "T9_STATUS" 
                    If !lTQYexclus      
                       &pp. := &vl. 
                    Else
                       ST9->T9_STATUS := ""
                    EndIf    
                
                ElseIf nn == "T9_CORVEI"
                    If !lM7SX5exclus  
                       &pp. := &vl. 
                    Else
                       ST9->T9_CORVEI := ""
                    EndIf   

                ElseIf nn == "T9_UFEMPLA"
                    If !l12SX5exclus
                       &pp. := &vl.
                    Else
                       ST9->T9_UFEMPLA := ""
                    EndIf

                ElseIf nn == "T9_CODTMS"
                    If !lDA3exclus
                       &pp. := &vl.
                    Else
                       ST9->T9_CODTMS := ""
                    EndIf

                ElseIf nn == "T9_TIPVEI"              
                    If !lDUTexclus      
                       &pp. := &vl. 
                    Else
                       ST9->T9_TIPVEI := ""
                    EndIf
                EndIf                  

             ElseIf nn <> "T9_FILIAL"            
                &pp. := &vl. 
             EndIf        
         Next i
         ST9->T9_CCUSTO  := M->TQ2_CCUSTO  
                
         MsUnLock("ST9")
         
         //Ponto de entrada para gravar campos da tabela ST9
		  If ExistBlock("MNTA5501")
		  		ExecBlock("MNTA5501",.F.,.F.,{ST9->T9_FILIAL, ST9->T9_CODIGO})
		  EndIf

         //Integracao com TMS
         If ST9->T9_CATBEM == "2"
	         //Altera DA3_FILBAS da filial Origem
	         If !lDA3exclus
		         dbSelectArea("DA3")
		         dbSetOrder(03)
		         If dbSeek(xFilial("DA3")+ST9->T9_PLACA)
		         	RecLock("DA3",.F.)
		         	DA3->DA3_FILBAS := cFilTrST9
		         	MsUnLock("DA3")
		         EndIf
				EndIf
				//Altera T9_CODTMS se houver TMS associado no destino
	         If lDA3exclus
		         dbSelectArea("DA3")
		         dbSetOrder(03)
		         If dbSeek(M->TQ2_FILDES+ST9->T9_PLACA)
		         	RecLock("ST9",.F.)
		         	ST9->T9_CODTMS := DA3->DA3_COD
		         	MsUnLock("ST9")
		         EndIf
				EndIf
			EndIf
         
         If ST9->T9_TEMCONT = "S"
         	If !lMultEmp //lMultEmp - nesse caso STP E TPP sao compartilhadas
	            //Registro de inclusao no bem
	            dbSelectArea("STP")
	            dbSetOrder(02)
	            If !dbSeek(cFilTrSTP+ST9->T9_CODBEM)
	               If ST9->T9_POSCONT > 0 
	                  A550GRVHIS(ST9->T9_CODBEM,ST9->T9_POSCONT,ST9->T9_VARDIA,;
	                             M->TQ2_DATATR,ST9->T9_CONTACU,ST9->T9_VIRADAS,;
	                             M->TQ2_HORATR,1,"I")           
	               EndIf 
	               dbSelectArea("ST9")
	               RecLock("ST9",.f.)
	               ST9->T9_DTULTAC := M->TQ2_DATATR
	               MsUnLock("ST9")
	            EndIf
	         EndIf
         EndIf
          
         //Contador 2 
         dbSelectArea("TPE")
         dbSetOrder(1)
         If dbSeek(Xfilial("TPE")+TRBSTRU->TC_COMPONE)
          
            //Faz uma copia do tpe
            dbSelectArea(cAliTRBTPE)
            RecLock(cAliTRBTPE,.T.)
            For i := 1 TO FCOUNT()
                pp   := "TPE->"+ FieldName(i)
                vl   := "(cAliTRBTPE)->"+ FieldName(i)
                &vl. := &pp.  
            Next i
            MsUnLock(cAliTRBTPE)
                        
            //Cria um novo tpe com a nova filial
            dbSelectArea("TPE")
            dbSetOrder(1)
            If dbSeek(cFilTrTPE+TRBSTRU->TC_COMPONE)
               RecLock("TPE",.f.)
            Else
               RecLock("TPE",.t.)
            EndIf

            For i := 1 TO FCOUNT()
                pp   := "TPE->"+ FieldName(i)
                vl   := "(cAliTRBTPE)->"+ FieldName(i)
                &pp. := &vl.
            Next i
            TPE->TPE_FILIAL := cFilTrTPE
            MsUnLock("TPE")
             
            If ST9->T9_TEMCONT <> "N"
            	If !lMultEmp //lMultEmp - nesse caso STP E TPP sao compartilhadas
	               dbSelectArea("TPP")
	               dbSetOrder(02)
	               If !dbSeek(cFilTrTPP+TPE->TPE_CODBEM)
	                  If TPE->TPE_POSCON > 0 
	                     A550GRVHIS(TPE->TPE_CODBEM,TPE->TPE_POSCON,TPE->TPE_VARDIA,;
	                                M->TQ2_DATATR,TPE->TPE_CONTACU,TPE->TPE_VIRADA,;
	                                M->TQ2_HORATR,2,"I")           
	                  EndIf    
	               EndIf    
	               dbSelectArea("TPE")
	               RecLock("TPE",.f.)
	               TPE->TPE_DTULTA := M->TQ2_DATATR
	               MsUnLock("TPE")
	            EndIf
            EndIf 
         EndIf    
      
         // Baixa da estrutura STC
         dbSelectArea("STC")
         dbSetOrder(1)
         If dbSeek(Xfilial("STC")+TRBSTRU->TC_CODBEM+TRBSTRU->TC_COMPONE)

            dbSelectArea(cAliTRBSTC)
            ZAP

            dbSelectArea(cAliTRBSTC)
            RecLock(cAliTRBSTC,.T.)
            For i := 1 TO FCOUNT()
	            pp   := "STC->"+ FieldName(i)
               vl   := "(cAliTRBSTC)->"+ FieldName(i)
               &vl. := &pp. 
	         Next i 
	         MsUnLock(cAliTRBSTC)
	                 
	         dbSelectArea("STC")
	         RecLock("STC",.F.)
	         Dbdelete()
	         MsUnLock("STC")
	
	         // Baixa da estrutura STZ
	         lSTZ := .F.
	         dbSelectArea("STZ")
	         dbSetOrder(1)
	         If dbSeek(Xfilial("STZ")+TRBSTRU->TC_COMPONE+"E")
	            While !Eof() .And. STZ->TZ_FILIAL == xFILIAL("STZ") .And.;
	               STZ->TZ_CODBEM == TRBSTRU->TC_COMPONE
	               
	               If Empty(STZ->TZ_DATASAI)
	
	                  lSTZ := .T.
	                  dbSelectArea(cAliTRBSTZ)
	                  ZAP
	                  dbSelectArea(cAliTRBSTZ)
                     RecLock(cAliTRBSTZ,.T.)
                     For i := 1 TO FCOUNT()
	                      pp   := "STZ->"+ FieldName(i)
                         vl   := "(cAliTRBSTZ)->"+ FieldName(i)
                         &vl. := &pp. 	                      
          	         Next i 
	                  MsUnLock(cAliTRBSTZ)
	
	                  dbSelectArea("STZ")
	                  RecLock("STZ",.F.)
	                  STZ->TZ_TIPOMOV := "S"
	                  STZ->TZ_DATASAI := M->TQ2_DATATR
	                  STZ->TZ_CONTSAI := TRBSTRU->TC_CONTBE1
	                  STZ->TZ_CAUSA   := cCAUSAREMC
	                  STZ->TZ_CONTSA2 := TRBSTRU->TC_CONTBE2
	                  STZ->TZ_HORASAI := M->TQ2_HORATR
	                  MsUnLock("STZ")
	                  nCONT1TZ := STZ->TZ_CONTSAI
	                  nCONT2TZ := STZ->TZ_CONTSA2
	
	                  dbSelectArea("ST9")
	                  dbSetOrder(1)
	                  If dbSeek(xFilial("ST9")+TRBSTRU->TC_COMPONE)
	                     RecLock("ST9",.F.)
	                     ST9->T9_ESTRUTU := "N"
	                     MsUnLock("ST9")
	                  EndIf
	                  Exit
	               EndIf
	               dbSelectArea("STZ")
	               dbskip()
	            End
	         EndIf
	
	         //Cria um novo stc com a nova filial
	         dbSelectarea("STC")
	         RecLock("STC",.T.)
	         For i := 1 TO FCOUNT()
	             
	             nn := FieldName(i)
                pp := "STC->"+ FieldName(i)
                vl := "(cAliTRBSTC)->"+ FieldName(i)
               
	             If nn == "TC_ LOCALIZ" 
	                If !lTPSexclus 
	                   &pp. := &vl. 
	                EndIf
                Else
	                &pp. := &vl. 
	             EndIf    
	         Next i
	         STC->TC_FILIAL  := cFilTrSTC
	         STC->TC_DATAINI := M->TQ2_DATATR
	         MsUnLock("STC")
	          
	         If lSTZ
	            //Cria um novo stz com a nova filial
	            dbSelectarea("STZ")
	            RecLock("STZ",.T.)
	            For i := 1 TO FCOUNT()
	                pp := "STZ->"+ FieldName(i)
                   vl := "(cAliTRBSTZ)->"+ FieldName(i)
	                &pp. := &vl.
	            Next i
	            STZ->TZ_FILIAL  := cFilTrSTZ
	            STZ->TZ_DATAMOV := M->TQ2_DATATR
	            STZ->TZ_HORAENT := cHORAINC
	            STZ->TZ_POSCONT := nCONT1TZ
	            STZ->TZ_POSCON2 := nCONT2TZ
	            MsUnLock("STZ")

	            If ST9->T9_TEMCONT <> "N"

	            	If !lMultEmp //lMultEmp - nesse caso STP E TPP sao compartilhadas
		               //Contador 1 
		               If STZ->TZ_POSCONT > 0 
		                  A550GRVHIS(ST9->T9_CODBEM,ST9->T9_POSCONT,ST9->T9_VARDIA,;
		                             M->TQ2_DATATR,ST9->T9_CONTACU,ST9->T9_VIRADAS,;
		                             cHORAINC,1,"C")

		                  dbSelectArea("ST9")           
		                  RecLock("ST9",.f.)
		                  ST9->T9_DTULTAC := M->TQ2_DATATR
		                  MsUnLock("ST9")      
		               EndIf 

		               //Contador 2 
		               If STZ->TZ_POSCON2 > 0 
		                  A550GRVHIS(TPE->TPE_CODBEM,TPE->TPE_POSCON,TPE->TPE_VARDIA,;
		                             M->TQ2_DATATR,TPE->TPE_CONTACU,TPE->TPE_VIRADA,;
		                             cHORAINC,2,"C")                                  

		                  dbSelectArea("TPE")           
		                  RecLock("TPE",.f.)
		                  TPE->TPE_DTULTA := M->TQ2_DATATR
		                  MsUnLock("TPE")            
		               EndIf 
						EndIf
						
	            EndIf
	         EndIf

	 			//---------------------------------------------------
	  			//HISTORICO DE MOVIMENTACAO DE CENTRO DE CUSTO
				nCONTAD1 := 0
				nCONTAD2 := 0

				dbSelectArea("STZ")
				dbSetOrder(1)
				If dbSeek(cFilTrSTZ+STC->TC_COMPONE)
				   While !Eof() .And. STZ->TZ_FILIAL = cFilTrSTZ .And. STZ->TZ_CODBEM == STC->TC_COMPONE
				      If STZ->TZ_TIPOMOV = 'E'
				         nCONTAD1 := STZ->TZ_POSCONT
				         nCONTAD2 := STZ->TZ_POSCON2
				         Exit
				      EndIf
				      dbSelectArea("STZ")
				      dbskip()
				   End
				EndIf

				cCENTRAB := M->TQ2_CENTRA
			   dbSelectArea("TPN")
	   	   dbSetOrder(1)
	   	   If !dbSeek(cFilTrTPN+TRBSTRU->TC_COMPONE+M->TQ2_CCUSTO+cCENTRAB+DTOS(M->TQ2_DATATR)+M->TQ2_HORATR)
		         RecLock("TPN",.T.)
				   TPN->TPN_FILIAL := cFilTrTPN
				   TPN->TPN_CODBEM := TRBSTRU->TC_COMPONE
				   TPN->TPN_DTINIC := M->TQ2_DATATR
				   TPN->TPN_HRINIC := M->TQ2_HORATR
				   TPN->TPN_CCUSTO := M->TQ2_CCUSTO
				   TPN->TPN_CTRAB  := cCENTRAB
				   TPN->TPN_UTILIZ := "U"
				   TPN->TPN_POSCON := nCONTAD1
				   TPN->TPN_POSCO2 := nCONTAD2
				   MsUnLock("TPN")

					//Funcao de integracao com o PIMS atraves do EAI
					If SuperGetMV("MV_PIMSINT",.F.,.F.) .And. FindFunction("NGIntPIMS")
						NGIntPIMS("TPN",TPN->(RecNo()),3)
					EndIf
				EndIf    
				//---------------------------------------------------

				//----------------------------------------------------------
				//Cria Historico de Movimentacao da Estrutura Organizacional
				aAreaTCJ := GetArea()
				If NGCADICBASE('TCJ_CODNIV','D','TCJ',.F.)
					If NGIFDBSEEK('TAF',"X1"+ST9->T9_CODBEM,6)
						If !NGIFDBSEEK('TCJ',TAF->TAF_CODNIV+TAF->TAF_NIVSUP+"T"+DTOS(dDataBase)+Time(),1)
							RecLock("TCJ",.T.)
							TCJ->TCJ_FILIAL := xFilial("TCJ")
							TCJ->TCJ_CODNIV := TAF->TAF_CODNIV
							TCJ->TCJ_DESNIV := SubStr(TAF->TAF_NOMNIV,1,40)
							TCJ->TCJ_NIVSUP := TAF->TAF_NIVSUP
							TCJ->TCJ_TIPROC := "T"
							TCJ->TCJ_DATA   := dDatabase
							TCJ->TCJ_HORA   := Time()
							MsUnLock("TCJ")
						EndIf
					EndIf
				EndIf
				RestArea(aAreaTCJ)
				//----------------------------------------------------------
		
	      EndIf
	      A550TCARA(TRBSTRU->TC_COMPONE) //Faz a tranferencia das caracteristicas
         A550TREPO(TRBSTRU->TC_COMPONE) //Faz a tranferencia das pecas de reposicao
         A550BANCON(TRBSTRU->TC_CODBEM+TRBSTRU->TC_COMPONE,"STC",xFilial("STC"),cFilTrSTC)//Faz a tranferencia do banco do conhecimento da estrutura
         A550BANCON(TRBSTRU->TC_COMPONE,"ST9",xFilial("ST9"),cFilTrST9)//Faz a tranferencia do banco do conhecimento do bem
         If lFROInt
            A550TANQUE(TRBSTRU->TC_COMPONE) //Faz tranferencia do tanque de combustivel
            If lTS3Table
	            A550PENHOR(TRBSTRU->TC_COMPONE) //Faz transferencia dos registros de veiculo penhorado
	        Endif
	        If lTSJTable
	            A550LEASIN(TRBSTRU->TC_COMPONE) //Faz transferencia dos registros de leasing de veiculos
	        Endif
	        If lTQSInt .AND. lFROInt
            	A550PNEUS(TRBSTRU->TC_COMPONE)//Faz a tranferencia de pneus quando integrado com frotas
            EndIf
         EndIf 
         A550TMANU(TRBSTRU->TC_COMPONE) //Faz a tranferencia da manutencao
	      
	   EndIf    
	   dbSelectArea("TRBSTRU")
      dbskip()
   End
EndIf
//dbSelectArea("TRBSTRU")
//Use 
NGDELETRB("TRBSTRU",cARQX)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³A550FILI  ³ Autor ³ In cio Luiz Kolling   ³ Data ³22/11/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consistencia dos bens para troca                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A550FILI()
	
	cNomFilT := Space( Len(cNomFilA) )
	
	If Empty(M->TQ2_FILDES)
		Return .F.
	EndIf
	
	If M->TQ2_FILDES = M->TQ2_FILORI
		MsgInfo(STR0021,STR0022)  //"Nova filial do bem devera ser diferente da filial atual"###"NAO CONFORMIDADE"
		Return .F.
	EndIf
	
	dbSelectArea("SM0")
	dbSetOrder(1)
	If !dbSeek(cEMPREAT+M->TQ2_FILDES)
		MsgInfo(STR0023,STR0022) //"Nova filial do bem nao existe para a empresa atual"###"NAO CONFORMIDADE"
		Return .f.
	EndIf
	
	cNomFilT := AllTrim(SM0->M0_FILIAL) + " / " + Alltrim(SM0->M0_NOME)
	
	//--------------------------------------------
	//Carrega filial de cada tabela de transações
	//--------------------------------------------
	A550XFILI()
	
	If lVerFil
		If !Empty(M->TQ2_CCUSTO)
			If !A550CCUS(.F.)
				cNomCCus		:= Space( 40 )
				cNomCTra		:= Space( 30 )
				M->TQ2_CCUSTO := Space( TamSX3('TQ2_CCUSTO')[1] )
				M->TQ2_CENTRA := Space( TamSX3('TQ2_CENTRA')[1] )
			EndIf
		EndIf
		
		If !Empty(M->TQ2_CENTRA)
			If !A550CENTR(.F.)
				M->TQ2_CENTRA	:= Space( TamSX3('TQ2_CENTRA')[1] )
				cNomCTra		:= Space( 30 )
			EndIf
		EndIf
	EndIf
	
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³A550CONOK ³ Autor ³ In cio Luiz Kolling   ³ Data ³22/11/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consistencia final antes da transferencia                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A550CONOK(oDlg)
Local cMENOKF := Space(1)
Local zz, aBEMTRA := {}  

//CARREGA FILIAL DE CADA TABELA DAS TRANSACOES
A550XFILI() 

//VERIFICACAO DO CENTRO DE CUSTO
If Empty(M->TQ2_CCUSTO)
   MsgInfo(STR0024,STR0022) //"Centro de custo nao informado."###"NAO CONFORMIDADE"
   Return .f.
Else
   //VERIFICACAO DO CENTRO DE CUSTO 
   If !A550CCUS(,.T.)
      Return .f.
   EndIf
EndIf

//VERIFICACAO DO CENTRO DE TRABALHO 
If !A550CENTR(,.T.)
   Return .F.
EndIf
  
//VERIFICACAO DE CAMPOS OBRIGATORIOS
If Empty(M->TQ2_FILDES) .Or. Empty(M->TQ2_DATATR) .Or. Empty(M->TQ2_HORATR);
   .Or. If(lOSObr,Empty(M->TQ2_ORDEMT),.F.) .Or. M->TQ2_POSCON = 0 .Or. M->TQ2_POSCO2 = 0;
   .Or. Empty(M->TQ2_MOTTRA)
   
   If M->TQ2_POSCON = 0 .And. TIPOACOM        
      cMENOKF := STR0025 //"Campos obrigatorios nao informado."
   ElseIf M->TQ2_POSCO2 = 0 .And. TIPOACOM2          
      cMENOKF := STR0025 //"Campos obrigatorios nao informado."
   ElseIf Empty(M->TQ2_FILDES) .Or. Empty(M->TQ2_DATATR) .Or. Empty(M->TQ2_HORATR);
      .Or. If(lOSObr,Empty(M->TQ2_ORDEMT),.F.)
      cMENOKF := STR0025 //"Campos obrigatorios nao informado."
   ElseIf Empty(M->TQ2_MOTTRA)
      cMENOKF := STR0025 //"Campos obrigatorios nao informado."
   EndIf 
EndIf

// Validação da Data
If M->TQ2_DATATR > dDataBase
	Help(" ", 1, "DATAINVAL")
	Return .F.
EndIf
// Validação da Hora
If M->TQ2_DATATR == dDataBase .And. M->TQ2_HORATR > SubStr(Time(),1,5)
	Help(" ", 1, "HORAINVALI")
	Return .F.
EndIf
                 
If Empty(cMENOKF) .And. Empty(cCAUSAREMC)
   dbSelectArea("STC")
   dbSetOrder(01)
   If dbSeek(xFilial("STC")+M->TQ2_CODBEM)
      cMENOKF := STR0026+CHR(13); //"Codigo da Causa de Remocao nao informado. E obrigatorio informar a Causa de"
                 +STR0027 //"Remocao quando o bem da tranferencia possui estrutura de bens."
   EndIf 
EndIf    
    
If Empty(cMENOKF)
   dbSelectArea("TQ2")
   dbSetOrder(1)
   If dbSeek(xFilial("TQ2")+M->TQ2_CODBEM)
      While !Eof() .And. TQ2->TQ2_filial = xFilial("TQ2") .And.;
         TQ2->TQ2_CODBEM = M->TQ2_CODBEM
         dULTDTR := TQ2->TQ2_DATATR
         cULTHTR := TQ2->TQ2_HORATR
         Dbskip()
      End
      If M->TQ2_DATATR < dULTDTR
         cMENOKF := STR0028+chr(13);  //"Data da transferencia e menor do que a data da ultima"
                   +STR0029+"."+chr(13)+chr(13);  //"transferencia do bem"
                   +STR0030+"...: "+Dtoc(M->TQ2_DATATR)+chr(13);  //"Data informada"
                   +STR0031+".: "+Dtoc(dULTDTR)  //"Data Ul. transfer"
      ElseIf M->TQ2_DATATR = dULTDTR
         If M->TQ2_HORATR <= cULTHTR
            cMENOKF := STR0032+chr(13);  //"Hora da transferencia e menor do que a hora da ultima"
                      +STR0029+"."+chr(13)+chr(13);  //"transferencia do bem"
                      +STR0033+"...: "+M->TQ2_HORATR+chr(13);  //"Hora informada"
                      +STR0034+".: "+cULTHTR   //"Hora Ul. transfer"
         EndIf
      EndIf
   EndIf
EndIf

lBEMRPLACE := .F.
// Existencia do bem na nova filial
If Empty(cMENOKF)
   dbSelectArea("ST9")
   dbSetOrder(1)
   If dbSeek(cFilTrST9+M->TQ2_CODBEM)
      If ST9->T9_SITBEM = "A"
         cMENOKF := STR0035 //"Ja existe um Bem cadastrado e Ativo para a nova filial."
      Else
         If !MsgYesNo(STR0036+chr(13)+chr(13);  //"Bem ja cadastrado para a nova filial."
                     +STR0037)  //"Deseja transferir e atualizar os dados (S/N)?"
            Return .f.
         EndIf
          
         lBEMRPLACE := .T.
      EndIf
   EndIf
EndIf

If Empty(cMENOKF)
   dbSelectArea("STJ")
   dbSetOrder(2)
   If dbSeek(Xfilial("STJ")+"B"+M->TQ2_CODBEM)
      While !Eof() .And. STJ->TJ_FILIAL = xFILIAL("STJ") .And. STJ->TJ_TIPOOS = "B" .And.;
         STJ->TJ_CODBEM = M->TQ2_CODBEM
         If STJ->TJ_TERMINO = "N" .And. STJ->TJ_SITUACA $ "LP"
            cMENOKF := STR0038+" "+ Alltrim(M->TQ2_CODBEM)+" "+STR0039+chr(13);  //"Bem"###"nao podera ser transferido, existem"
                       +STR0040  //"ordens de servicos liberadas e/ou pendentes."
            Exit
         EndIf
         Dbskip()
      End
   EndIf
EndIf

aBEMTRA := NGCOMPEST(M->TQ2_CODBEM,"B",.F.,.F.,.F.)
If Empty(cMENOKF) //Validas as OS dos componentes da estrutura 
   lTEMSTC := .F.
   dbSelectArea("STC")
   dbSetOrder(3)
   If dbSeek(Xfilial("STC")+M->TQ2_CODBEM)
      lTEMSTC := .T.
   EndIf

   If !lTEMSTC

      dbSetOrder(1)
      If dbSeek(xFilial("STC")+M->TQ2_CODBEM)
     
         For zz := 1 To Len(aBEMTRA)
            dbSelectArea("STJ")
            dbSetOrder(2)
            If dbSeek(xFilial("STJ")+"B"+aBEMTRA[zz])
               While !Eof() .And. STJ->TJ_FILIAL = xFilial("STJ") .And. STJ->TJ_TIPOOS = "B" .And.;
                  STJ->TJ_CODBEM = aBEMTRA[zz]
                  If STJ->TJ_TERMINO = "N" .And. STJ->TJ_SITUACA $ "LP"
						cMENOKF := STR0038+" "+ Alltrim(M->TQ2_CODBEM)+" "+STR0041+chr(13);  //"Bem"###"nao podera ser transferido, existem ordens de"
                               +STR0042+" "+Alltrim(aBEMTRA[zz])+"."   //"servicos liberadas e/ou pendentes para o componente"
                     Exit
                  EndIf
                  dbSkip()
               End
            EndIf
         Next zz

      EndIf
   EndIf
   If lTEMSTC
      cMENOKF := STR0038+" "+ Alltrim(M->TQ2_CODBEM)+" "+STR0043+chr(13);  //"Bem"###"nao podera ser transferido, ja faz"
                +STR0044+chr(13)+chr(13);  //"parte de uma estrutura e/ou nao e pai da estrutura."
                +STR0045 //"O processo sera cancelado."
   EndIf
EndIf

//Consiste OS de acompanhamento abertas para o bem pai e componentes
If Empty(cMENOKF)
   dbSelectArea("TQA")
   dbSetOrder(2)
   If dbSeek(xFilial("TQA")+M->TQ2_CODBEM)
      While !Eof() .And. TQA->TQA_FILIAL = xFILIAL("TQA") .And. TQA->TQA_CODBEM = M->TQ2_CODBEM
         If TQA->TQA_TERMIN = "N" .And. TQA->TQA_SITUAC $ "LP"
            cMENOKF := STR0038+" "+ Alltrim(M->TQ2_CODBEM)+" "+STR0039+chr(13);  //"Bem"###"nao podera ser transferido, existem"
                      +STR0046 //"ordens de acompanhamento liberadas e/ou pendentes."
            Exit
         EndIf
         Dbskip()
      End
   EndIf
EndIf    

If Empty(cMENOKF)   
   For zz := 1 To Len(aBEMTRA)
       dbSelectArea("TQA")
       dbSetOrder(2) 
       If dbSeek(xFilial("TQA")+aBEMTRA[zz])
          While !Eof() .And. TQA->TQA_FILIAL = xFILIAL("TQA") .And. TQA->TQA_CODBEM = aBEMTRA[zz]
             If TQA->TQA_TERMIN = "N" .And. TQA->TQA_SITUAC $ "LP"
                cMENOKF := STR0038+" "+ Alltrim(M->TQ2_CODBEM)+" "+STR0041+chr(13);  //"Bem"###"nao podera ser transferido, existem ordens de"
                           +STR0047+" "+Alltrim(aBEMTRA[zz])+"."   //"acompanhamento liberadas e/ou pendentes para o componente"
                Exit
              EndIf
              dbSkip()
          End
       EndIf
   Next zz
EndIf 

// Consiste as inconsistencias de abastecimentos 
If lFROInt .And. Empty(cMENOKF) 
   dbSelectArea("ST9")
   dbSetOrder(1) 
   If dbSeek(xFilial("ST9")+M->TQ2_CODBEM) 
      If !Empty(ST9->T9_PLACA)
         dbSelectArea("TQQ")
         dbSetOrder(3)
         If dbSeek(xFilial("TQQ")+ST9->T9_PLACA) 
            cMENOKF :=STR0038+" "+ Alltrim(M->TQ2_CODBEM)+" "+STR0048+chr(13);  //"Bem"###"nao podera ser transferido, foi encontrado registros"
                       +STR0049  //"de abastecimentos inconsistentes."
         EndIf 
      EndIf
   EndIf
   
   If Empty(cMENOKF)
      For zz := 1 To Len(aBEMTRA)
          dbSelectArea("ST9")
          dbSetOrder(1) 
          If dbSeek(xFilial("ST9")+aBEMTRA[zz]) 
             If !Empty(ST9->T9_PLACA)
                dbSelectArea("TQQ")
                dbSetOrder(3)
                If dbSeek(xFilial("TQQ")+ST9->T9_PLACA) 
                   cMENOKF := STR0038+" "+ Alltrim(M->TQ2_CODBEM)+" "+STR0048+chr(13);  //"Bem"###"nao podera ser transferido, foi encontrado registros"
                              +STR0050+" "+Alltrim(aBEMTRA[zz])+"."  //"de abastecimentos inconsistentes para o componente"
                EndIf               
             EndIf    
          EndIf 
      Next zz
   EndIf 
EndIf 

// Consiste as solicitacoes de servico abertas  
If Empty(cMENOKF) 
   dbSelectArea("TQB")
   dbSetOrder(5)
   If dbSeek(xFilial("TQB")+M->TQ2_CODBEM)
      While !Eof() .And. TQB->TQB_FILIAL == xFilial("TQB") .And. TQB->TQB_CODBEM == M->TQ2_CODBEM
         
         If TQB->TQB_SOLUCA $ "AD" 
            cMENOKF := STR0038+" "+ Alltrim(M->TQ2_CODBEM)+" "+STR0051+chr(13);  //"Bem"###"nao podera ser transferido, exitem Solicitacoes de Servico"
                       +STR0052 //"Aguardando Análise e/ou Distribuida."
            Exit
         EndIf 
         dbSkip()      
      End
   EndIf
   
   If Empty(cMENOKF)
      For zz := 1 To Len(aBEMTRA)
          dbSelectArea("TQB")
          dbSetOrder(5)
          If dbSeek(xFilial("TQB")+aBEMTRA[zz])
             While !Eof() .And. TQB->TQB_FILIAL == xFilial("TQB") .And. TQB->TQB_CODBEM == aBEMTRA[zz]
         
                If TQB->TQB_SOLUCA $ "AD" 
                   cMENOKF := STR0038+" "+ Alltrim(M->TQ2_CODBEM)+" "+STR0053+chr(13);  //"Bem"###"nao podera ser transferido, existem Solicitacoes de Servico Aguardando"
                             +STR0054+" "+Alltrim(aBEMTRA[zz])+"."  //"Analise e/ou Distribuida para o componente"
                   Exit
                EndIf 
                dbSkip()      
             End
          EndIf
      Next zz    
   EndIf 
    
EndIf

If !Empty(cMENOKF)
   MsgInfo(cMENOKF,STR0002) //"ATENCAO"
   Return .F.
EndIf

//Cheka data/hora de transferencia com o ultimo acompanhamento do bem (contador 1/contador 2) 
If !A550CKCON()
   Return .F.
EndIf 

nOpcaX := 1

lFechaWin := .F.

//-------------------------------------------------------------
// Integração via mensagem única no processo de transferencia
//-------------------------------------------------------------
If FindFunction("MN080INTMB") .And. MN080INTMB(M->TQ2_CODBEM, 2)

	If NGIFDBSEEK( "ST9",PadR( M->TQ2_CODBEM,TAMSX3( "T9_CODBEM" )[1] ),01,.F. )
		Inclui := .F.
		Altera := .T.
		RegToMemory( "ST9",.F. )

		nRegNum := ST9->( Recno() )

		//--------------------------------------------
		// Primeiro realiza integração para inativar o
		// Bem na empresa/filial atual
		//--------------------------------------------

		// Define array private que será usado dentro da integração
		aParamMensUn    := Array( 4 )
		aParamMensUn[1] := nRegNum // Indica numero do registro
		aParamMensUn[2] := 4       // Indica tipo de operação que esta invocando a mensagem unica
		aParamMensUn[3] := .F.     // Indica que se deve recuperar dados da memória
		aParamMensUn[4] := 2       // Indica se deve inativar o bem (1 ativo,2 - inativo)

		lMuEquip := .F.
		bBlock   := { || FWIntegDef( "MNTA080",EAI_MESSAGE_BUSINESS,TRANS_SEND,Nil,"MNTA080" ) }
		If Type( "oMainWnd" ) == "O"
			MsgRun( "Aguarde integração com backoffice...","Equipment",bBlock )
		Else
			Eval( bBlock )
		EndIf

		If !lMuEquip
			Return .F.
		EndIf

		//--------------------------------------------------------
		// Integração para ativar o bem na empresa/filial Destino
		//--------------------------------------------------------

		aTbls       := { { "ST9" } }
		cOldFilIntg := cFilAnt
		nTamFil     := If( FindFunction( "FwSizeFilial" ),FwSizeFilial(),2 )

		NGPREPTBL( aTbls,cEmpAnt,PadR( M->TQ2_FILDES,nTamFil ) ) // Abre Empresa/Filial destino

		// Define array private que será usado dentro da integração
		aParamMensUn    := Array( 4 )
		aParamMensUn[1] := nRegNum // Indica numero do registro
		aParamMensUn[2] := 4       // Indica tipo de operação que esta invocando a mensagem unica
		aParamMensUn[3] := .T.     // Indica que se deve recuperar dados da memória
		aParamMensUn[4] := 1       // Indica se deve inativar o bem (1 ativo,2 - inativo)
		
		lMuEquip := .F.
		bBlock   := { || FWIntegDef( "MNTA080",EAI_MESSAGE_BUSINESS,TRANS_SEND,Nil,"MNTA080" ) }
		If Type( "oMainWnd" ) == "O"
			MsgRun( "Aguarde integração com backoffice...","Equipment",bBlock )
		Else
			Eval( bBlock )
		EndIf
	
		If !lMuEquip
			Return .F.
		EndIf

		NGPREPTBL( aTbls,cEmpAnt,cOldFilIntg ) // Restaura Empresa/Filial

	EndIf

EndIf
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³A550MO    ³ Autor ³ In cio Luiz Kolling   ³ Data ³22/11/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consistencia do modo de criacao da tabelas/arquivos         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A550MO()
Local xx, xz
Private cMENMOD  := Space(1)

Private aARQEXC  := {} 
Private aARQCOM  := {}

AAdd(aARQEXC,{"TPN",STR0058}) //"TPN - MOVIMENTACOES DE CENTRO DE CUSTO"
AAdd(aARQEXC,{"ST9",STR0059}) //"ST9 - BEM"
If !lMultEmp // MultiEmpresa
	AAdd(aARQEXC,{"STP",STR0060}) //"STP - HISTORICO DE CONTADOR 1"
	AAdd(aARQEXC,{"TPP",STR0062}) //"TPP - HISTORICO DE CONTADOR 2"
EndIf
AAdd(aARQEXC,{"TPE",STR0061}) //"TPE - SEGUNDO CONTADOR DO BEM"
AAdd(aARQEXC,{"STB",STR0063}) //"STB - CARACTERISTICAS DO BEM"
AAdd(aARQEXC,{"TPY",STR0064}) //"TPY - PECAS DE REPOSICAO"
AAdd(aARQEXC,{"STC",STR0065}) //"STC - ESTRUTURA DE BENS"
AAdd(aARQEXC,{"STZ",STR0066}) //"STZ - MOVIMENTACAO DE ESTRUTURA"
AAdd(aARQEXC,{"STF",STR0067}) //"STF - MANUTENCOES DO BEM"
AAdd(aARQEXC,{"ST5",STR0068}) //"ST5 - TAREFAS DA MANUTENCAO"
AAdd(aARQEXC,{"STM",STR0069}) //"STM - DEPENDENCIA DA MANUTENCAO"
AAdd(aARQEXC,{"STG",STR0070}) //"STG - INSUMOS DA MANUTENCAO"
AAdd(aARQEXC,{"STH",STR0071}) //"STH - ETAPAS DA MANUTENCAO"
AAdd(aARQEXC,{"TP1",STR0072}) //"TP1 - OPCOES DA ETAPA DA MANUTENCAO"
If lTQSInt .And. lFROInt
   AAdd(aARQEXC,{"TQS",STR0073}) //"TQS - COMPLEMENTO BENS - PNEUS"
   AAdd(aARQEXC,{"TQV",STR0195}) //"TQV - HIST. DE SULCO DE PNEUS"
   AAdd(aARQEXC,{"TQZ",STR0196}) //"TQZ - HISTORICO DE STATUS DE PNEUS"
   AAdd(aARQCOM,{"TQY",STR0118}) //"TQY - STATUS"
   AAdd(aARQCOM,{"TQU",STR0156}) //"TQU - CODIGO DESENHO"
EndIf    
AAdd(aARQCOM,{"ST6",STR0074}) //"ST6 - FAMILIA DE BENS"    
AAdd(aARQCOM,{"SH7",STR0077}) //"SH7 - CALENDARIOS"
AAdd(aARQCOM,{"ST4",STR0078}) //"ST4 - SERVICOS DE MANUTENCAO"
If lTQSInt .And. lFROInt 
   AAdd(aARQCOM,{"TQT",STR0079}) //"TQT - MEDIDAS DE PNEUS "
EndIf  
AAdd(aARQCOM,{"TQ2",STR0080}) //"TQ2 - HISTORICO MOVIMEN. ENTRE FILIAIS"
 
// modo de acesso
For xz := 1 To Len(aARQEXC)
   dbSelectArea("SX2")
   dbSetOrder(1)
   If dbSeek(aARQEXC[xz][1])
      If sx2->x2_modo <> "E"
         A550GLOG(STR0081, aARQEXC[xz][2],M->TQ2_FILORI,"X", "")  //"Esta Tabela/Arquivo deve estar em modo exclusivo"
         A550GLOG("","","","","")
      EndIf
   EndIf
Next xz

For xx := 1 To Len(aARQCOM)
   dbSelectArea("SX2")
   dbSetOrder(1)
   If dbSeek(aARQCOM[xx][1])
      If sx2->x2_modo <> "C"  
         A550GLOG(STR0082, aARQCOM[xx][2],M->TQ2_FILORI,"X", "")  //"Esta Tabela/Arquivo deve estar em modo compartilhado"
         A550GLOG("","","","","")
      EndIf
   EndIf
Next xx



Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A550CONOS ³ Autor ³ In cio Luiz Kolling   ³ Data ³22/11/2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Consistencia da ordem de servico                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A550CONOS()
Local cMENORD := Space(1), cMOTIVO := Space(1)

If !lOSObr .And. Empty(M->TQ2_ORDEMT)
   Return .t.
EndIf
   
lOSTRANS := .T.

dbSelectArea("STJ")
dbSetOrder(1)
If !dbSeek(Xfilial("STJ")+M->TQ2_ORDEMT)
   cMENORD := STR0083 //"Ordem de servico nao cadastrada."
EndIf

If Empty(cMENORD)
   If stj->tj_codbem <> M->TQ2_CODBEM
      cMOTIVO := STR0084 //"Ordem de servico nao pertence ao bem."
      lOSTRANS := .F.
   Else
      If stj->tj_situaca # "L" .And. stj->tj_termino # "S"
         cMOTIVO := STR0085 //"Ordem de servico nao liberada/terminada."
         lOSTRANS := .F.
      EndIf
   EndIf
EndIf

If Empty(cMENORD)
   If !lOSTRANS
      cMENORD := STR0086+chr(13);  //"Transferencia nao pode ser executada, pois nao foi realizado"
                +STR0087+chr(13)+chr(13);  //"o servico de checagem da transferencia"
                +STR0088+chr(13)+chr(13)+cMOTIVO  //"MOTIVO:"
   EndIf             
EndIf

If !Empty(cMENORD)
   MsgInfo(cMENORD,STR0089) //"NAO COMFORMIDADE"
   Return .f.
EndIf
Return .t. 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A550COBEM ³ Autor ³ Elisangela Costa      ³ Data ³18/01/05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se o bem tem contador proprio                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A550COBEM()

If !lVerFil
	M->TQ2_CCUSTO := Space(Len(stj->tj_ccusto))
	M->TQ2_CENTRA := Space(Len(stj->tj_centrab))
Endif

dbSelectArea("ST9")
dbSetOrder(01)
If dbSeek(xFILIAL("ST9")+M->TQ2_CODBEM) 

	If ST9->T9_SITBEM <> "A"
		If ST9->T9_SITBEM == "I"
			MsgInfo(STR0090,STR0022)   //"Situacao do bem inativo, nao pode ser transferido."###"NAO CONFORMIDADE"
		ElseIf ST9->T9_SITBEM == "T"
			MsgInfo(STR0186,STR0022)   //"Situacao do bem 'Transferido', nao pode ser transferido."###"NAO CONFORMIDADE"
		EndIf
		Return .F.
	EndIf

	If ST9->T9_CATBEM == "4" .And. GetNewPar( "MV_NGMNTCC", "N" ) == "S"
		MsgInfo( STR0206 + CRLF + STR0207, STR0022 )
	EndIf
   
   TIPOACOM  := If(ST9->T9_TEMCONT = "S",.T.,.F.)
   TIPOACOM2 := If(TPE->(dbSeek(xFILIAL("TPE")+ST9->T9_CODBEM)),.T.,.F.)
   
EndIf

//Valida MV_NGBEMTR
cMsg := ""
lCatOK := .T.
nRecST9 := ST9->(RecNo())
If !Empty(cBEMTR)
	dbSelectArea("TQY")
	dbSetOrder(01)
	If dbSeek(xFilial("TQY")+cBEMTR)
		If !Empty(TQY->TQY_CATBEM) .And. TQY->TQY_CATBEM != ST9->T9_CATBEM
			lCatOK := .F.
		Else
			dbSelectArea("STC")
			dbSetOrder(01)
			dbSeek(xFilial("STC")+M->TQ2_CODBEM)
			While !Eof() .And. STC->TC_CODBEM == M->TQ2_CODBEM
				dbSelectArea("ST9")
				dbSetOrder(01)
				If dbSeek(xFILIAL("ST9")+STC->TC_COMPONE)
					If !Empty(TQY->TQY_CATBEM) .And. TQY->TQY_CATBEM != ST9->T9_CATBEM
						lCatOK := .F.
					EndIf
				EndIf
				dbSelectArea("STC")
				dbSkip()
			EndDo
		EndIf
		If !lCatOK
		   cMsg := STR0187+CHR(13) //"Categoria do status informada no parametro MV_NGBEMTR nao é genérica"
		   cMsg += STR0188+CHR(13) //"nem corresponde as categorias da familia. Para realizar a transferencia é"
		   cMsg += STR0189+CHR(13) //"necessário que este parâmetro esteja associado a um status cadastrado,"
		   cMsg += STR0190 //"com a categoria dos componentes da estrutura ou em branco."
		EndIf
		dbSelectArea("ST9")
		dbGoTo(nRecST9)
	Else
	   cMsg := STR0191+CHR(13) //"Nao existe status correspondente ao parametro MV_NGBEMTR. Para realizar "
	   cMsg += STR0192+CHR(13) //"a transferencia é necessário que este parâmetro esteja associado a um status"
	   cMsg += STR0193 //"cadastrado, com a categoria dos componentes da estrutura ou em branco."
	EndIf
Else
   cMsg := STR0194+CHR(13) //"Parametro MV_NGBEMTR (para status 'Transferido') está vazio. Para realizar "
   cMsg += STR0192+CHR(13) //"a transferencia é necessário que este parâmetro esteja associado a um status"
   cMsg += STR0193 //"cadastrado, com a categoria dos componentes da estrutura ou em branco."
EndIf
If !Empty(cMsg)
   MsgInfo(cMsg)
	Return .F.
EndIf


If !TIPOACOM
   M->TQ2_POSCON := 0 
EndIf 
If !TIPOACOM2   
   M->TQ2_POSCO2 := 0
EndIf
If !lVerFil
	M->TQ2_CCUSTO := ST9->T9_CCUSTO
	M->TQ2_CENTRA := ST9->T9_CENTRAB
Endif

cIniCCUSTO  := ST9->T9_CCUSTO
cINICENTRAB := ST9->T9_CENTRAB
Return .T. 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A550CKCON ³ Autor ³ Elisangela Costa      ³ Data ³18/01/05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Cheka se a data/hora de transferencia do bem pai e componen-³±± 
±±³          ³tes com contador proprio e maior que o ultimo lancamento de ³±± 
±±³          ³historico.                                                  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³A550CONOK                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 
Function A550CKCON()
Local zx := 0, vVETCON := {} 
 
If TIPOACOM
   //Verifica se a data/hora e maior que o ultimo lancamento do historico
   vVETCON := A550CBEM(M->TQ2_CODBEM,M->TQ2_DATATR,M->TQ2_HORATR,1)
   If !Empty(vVETCON) 
      If !MsgStop(STR0091  + chr(13);   //"Data/hora de transferencia e menor ou igual que o ultimo acompanhamento"
                 +STR0092                                                         + chr(13)+chr(13);   //"do contador 1."
                 +STR0038+"...............:  " + Alltrim(vVETCON[1])                             + chr(13);  //"Bem"
                 +STR0093+".:  "      + Dtoc(vVETCON[2])                                + chr(13);   //"Dt.Ult.Acomp"
                 +STR0013+"..............:  " + vVETCON[3]                                      + chr(13) ;   //"Hora"
                 +STR0094+".......:  " + Str(vVETCON[4],9)                                  + chr(13)+ chr(13);   //"Contador"
                 +STR0095           + chr(13);   //"Data e hora de transferencia deve ser maior que o ultimo acomp."
                 +STR0096           + chr(13);   //"do bem a ser transferido e todos os componentes pertencentes a "
                 +STR0097,STR0002)  //"a estrutura controlados por contador proprio."###"ATENCAO"
                 
         Return .F.
      EndIf       
   EndIf 
   
EndIf    
   
If TIPOACOM2
   //Verifica se a data/hora e maior que o ultimo lancamento do historico
   vVETCON := A550CBEM(M->TQ2_CODBEM,M->TQ2_DATATR,M->TQ2_HORATR,2)
   If !Empty(vVETCON) 
      If !MsgStop(STR0091  + chr(13);   //"Data/hora de transferencia e menor ou igual que o ultimo acompanhamento"
                 +STR0098                                                          + chr(13)+chr(13);  //"do contador 2."
                 +STR0038+"...............:  " + Alltrim(vVETCON[1])                          + chr(13);   //"Bem"
                 +STR0093+".:  "      + Dtoc(vVETCON[2])                             + chr(13);  //"Dt.Ult.Acomp"
                 +STR0013+"..............:  " + vVETCON[3]                                 + chr(13) ;   //"Hora"
                 +STR0094+".......:  " + Str(vVETCON[4],9)                                 + chr(13)+ chr(13);   //"Contador"
                 +STR0095          + chr(13);   //"Data e hora de transferencia deve ser maior que o ultimo acomp."
                 +STR0096         + chr(13);   //"do bem a ser transferido e todos os componentes pertencentes a "
                 +STR0097,STR0002)   //"a estrutura controlados por contador proprio."###"ATENCAO"
                 
         Return .F.
      EndIf       
   EndIf    
EndIf
   
dbSelectArea("STC")
dbSetOrder(01)
If dbSeek(xFilial("STC")+M->TQ2_CODBEM)
   aBEMTRA := NGCOMPEST(M->TQ2_CODBEM,"B",.F.,.F.,.F.)
     
   For zx := 1 To Len(aBEMTRA)
      dbSelectArea("ST9")
      dbSetOrder(01)
      If dbSeek(xFilial("ST9")+aBEMTRA[zx])
         If ST9->T9_TEMCONT = "S"  
         
            //Verifica se a data/hora e maior que o ultimo lancamento do historico
            vVETCON := A550CBEM(ST9->T9_CODBEM,M->TQ2_DATATR,M->TQ2_HORATR,1)
            If !Empty(vVETCON) 
               If !MsgStop(STR0099  + chr(13);   //"Data/hora de transferencia e menor ou igual que o ultimo acompanhamento do "
                           +STR0100+"..:"                                             + chr(13)+chr(13);   //"contador 1 do componente"
                           +STR0101+"..:  " + Alltrim(vVETCON[1])                                   + chr(13);  //"Componente"
                           +STR0093+".:  "      + Dtoc(vVETCON[2])                                + chr(13);   //"Dt.Ult.Acomp"
                           +STR0013+"..............:  " + vVETCON[3]                                      + chr(13) ;  //"Hora"
                           +STR0094+".......:  "    + Str(vVETCON[4],9)                               + chr(13)+ chr(13); //"Contador"
                           +STR0095              + chr(13);   //"Data e hora de transferencia deve ser maior que o ultimo acomp."
                           +STR0102               + chr(13);  //"do componente pertencente a estrutura controlado por contador"
                           +STR0103,STR0002)   //"proprio."###"ATENCAO"
                 
                  Return .F.
               EndIf 
            EndIf    
            
            dbSelectArea("TPE")
            dbSetOrder(01)
            If dbSeek(xFilial("TPE")+aBEMTRA[zx]) 
               //Verifica se a data/hora e maior que o ultimo lancamento do historico
               vVETCON := A550CBEM(ST9->T9_CODBEM,M->TQ2_DATATR,M->TQ2_HORATR,2)
               If !Empty(vVETCON) 
                  If !MsgStop(STR0099  + chr(13);   //"Data/hora de transferencia e menor ou igual que o ultimo acompanhamento do "
                              +STR0104+"..:"                                             + chr(13)+chr(13);   //"contador 2 do componente"
                              +STR0101+"..:  " + Alltrim(vVETCON[1])                                  + chr(13);  //"Componente"
                              +STR0093+".:  "      + Dtoc(vVETCON[2])                               + chr(13);   //"Dt.Ult.Acomp"
                              +STR0013+"..............:  " + vVETCON[3]                                     + chr(13) ; //"Hora"
                              +STR0094+".......:  "    + Str(vVETCON[4],9)                              + chr(13)+ chr(13);  //"Contador"
                              +STR0095             + chr(13);   //"Data e hora de transferencia deve ser maior que o ultimo acomp."
                              +STR0102              + chr(13);   //"do componente pertencente a estrutura controlado por contador"
                              +STR0103,STR0002)  //"proprio."###"ATENCAO"
                     Return .F.
                  EndIf    
               EndIf    
            EndIf 
         EndIf 
      EndIf  
   Next zx   
EndIf   

//Consiste o reporter de contador1 e 2
//Contador 1  
If TIPOACOM .And. M->TQ2_POSCON > 0 
   If !NGCHKHISTO(M->TQ2_CODBEM,M->TQ2_DATATR,M->TQ2_POSCON,M->TQ2_HORATR,1,,.T.)
      Return .F.
   EndIf
   If !NGVALIVARD(M->TQ2_CODBEM,M->TQ2_POSCON,M->TQ2_DATATR,M->TQ2_HORATR,1,.T.)
      Return .F.
   EndIf
EndIf   

//Contador 2  
If TIPOACOM2 .And. M->TQ2_POSCO2 > 0 
   If !NGCHKHISTO(M->TQ2_CODBEM,M->TQ2_DATATR,M->TQ2_POSCO2,M->TQ2_HORATR,2,,.T.)
      Return .F.
   EndIf
   If !NGVALIVARD(M->TQ2_CODBEM,M->TQ2_POSCO2,M->TQ2_DATATR,M->TQ2_HORATR,2,.T.)
      Return .F.
   EndIf
EndIf  
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A550CBEM  ³ Autor ³ Elisangela Costa      ³ Data ³18/01/05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Consistencia em relacao ao ultimo lancamento de contador    ³±± 
±±³          ³considerando os componentes tambem da estrutura que tem     ³±± 
±±³          ³contador proprio.                                           ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³A550CONOK                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A550CBEM(cCODBEM,dDATACON,cHORACON,nTCONT)

Local vARQUI := If(nTCONT = 1,{'STP','stp->tp_filial','stp->tp_codbem','stp->tp_dtleitu',;
                                'stp->tp_hora',"stp->tp_poscont"},; 
                               {'TPP','tpp->tpp_filial','tpp->tpp_codbem','tpp->tpp_dtleit',;
                                'tpp->tpp_hora',"tpp->tpp_poscon"})

Local vARREGI := {}

nREGISHI := 0 
dbSelectArea(vARQUI[1])
dbSetOrder(5)
If dbSeek(xFilial(vARQUI[1])+cCODBEM+DTOS(dDATACON)+cHORACON)
   //            Bem         Data          Hora         Cotador 
   vARREGI := {&(vARQUI[3]),&(vARQUI[4]),&(vARQUI[5]),&(vARQUI[6])}
           
Else
   dbSeek(xFilial(vARQUI[1])+cCODBEM+DTOS(dDATACON)+cHORACON,.T.)
   If Eof()
      Dbskip(-1)
   Else
      If &(vARQUI[2]) = xFILIAL(vARQUI[1]) .And. &(vARQUI[3]) <> cCODBEM
         Dbskip(-1)
      EndIf
   EndIf
   
   If &(vARQUI[2]) = xFILIAL(vARQUI[1]) .And. &(vARQUI[3]) = cCODBEM 
   
      //Procura o ultimo lancamento de historico do contador
      nREULTRE := Recno()
      While !Eof() .And. &(vARQUI[2]) = xFILIAL(vARQUI[1]) .And. &(vARQUI[3]) = cCODBEM  
         nREULTRE := Recno()
         dbSelectArea(vARQUI[1])
         DbSkip()
      End 
      
      dbSelectArea(vARQUI[1])
      DbGoto(nREULTRE)
      If dDATACON = &(vARQUI[4])
         If cHORACON < &(vARQUI[5]) 
            //            Bem         Data          Hora         Cotador 
            vARREGI := {&(vARQUI[3]),&(vARQUI[4]),&(vARQUI[5]),&(vARQUI[6])}
         EndIf    
      Else 
         If dDATACON < &(vARQUI[4])
            //            Bem         Data          Hora         Cotador 
            vARREGI := {&(vARQUI[3]),&(vARQUI[4]),&(vARQUI[5]),&(vARQUI[6])}
         EndIf    
      EndIf 
      
   EndIf 
EndIf 
Return vARREGI    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³A550GRVHIS³ Autor ³Elisangela Costa       ³ Data ³20/01/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gera registro de historico ( STP e TPP)                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cVBEM   - C¢digo do bem                        - Obrigat¢rio³±±
±±³          ³nVCONT  - Valor do contador                    - Obrigat¢rio³±±
±±³          ³nVVARD  - Valor da varia‡ao dia                - Obrigat¢rio³±±
±±³          ³dVDLEIT - Data da leitura                      - Obrigat¢rio³±±
±±³          ³nVACUM  - Valor do contador acumulado          - Obrigat¢rio³±±
±±³          ³nVIRACO - N£mero de viradas                    - Obrigat¢rio³±±
±±³          ³cVHORA  - Hora do lancamento                   - Obrigat¢rio³±±
±±³          ³nTIPOC  - Tipo do contador ( 1/2 )             - Obrigat¢rio³±±
±±³          ³cTIPOL  - Tipo de lancamento                   - Obrigat¢rio³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorna   ³ .T.                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A550GRVHIS(cVBEM,nVCONT,nVVARD,dVDLEIT,nVACUM,nVIRACO,cVHORA,;
                    nTIPOC,cTIPOL)
Local cPLATP := Replicate('0',Len(STP->TP_ORDEM))
Local cLANTP := If(cTIPOL = Nil .Or. Empty(cTIPOL),"C",cTIPOL)
Local cOSSTP := ""

Local cOldEmpAnt := cEmpAnt
Local cOldFilAnt := cFilAnt
Local aTabelas   := { {"STP"}, {"TPP"} }

Local lApropri := NGCADICBASE("TP_APROPRI","A","STP",.F.) .And. NGCADICBASE("TPP_APROPR","A","TPP",.F.) .And. AllTrim(GetNewPar("MV_NGINTER","N")) == "M"
Local cApropri := '2'

// Prepara nova Empresa/Filial
NGPrepTbl(aTabelas, cEmpAnt, cFilTrSTP)

// Recebe Ordem de Serviço
cOSSTP := If(nTIPOC = 1,GETSXENUM('STP','TP_ORDEM'),GETSXENUM('TPP','TPP_ORDEM'))
ConfirmSX8()
If nTIPOC == 1
	dbSelectArea("STP")
	dbSetOrder(1)
	While dbSeek(cFilTrSTP + cOSSTP + cPLATP + cVBEM + DTOS(dDataBase))
		cOSSTP := GETSXENUM('STP','TP_ORDEM')
		ConfirmSX8()
	End
Else
	dbSelectArea("TPP")
	dbSetOrder(1)
	While dbSeek(cFilTrTPP + cOSSTP + cPLATP + cVBEM)
		cOSSTP := GETSXENUM('TPP','TPP_ORDEM')
		ConfirmSX8()
	End
EndIf

// Grava Histórico
dbSelectArea("ST9")
dbSetOrder(1)
dbSeek(cFilTrST9+cVBEM)
If nTIPOC = 1
   
   If lApropri
      cApropri := If(MNA385APR(cVBEM,dVDLEIT,cVHORA,1,.T.),'1','2')
   EndIf
   
   dbSelectArea('STP')
   RecLock("STP",.T.)
   STP->TP_FILIAL  := cFilTrSTP
   STP->TP_ORDEM   := cOSSTP
   STP->TP_PLANO   := cPLATP
   STP->TP_CODBEM  := cVBEM
   STP->TP_CCUSTO  := ST9->T9_CCUSTO
   STP->TP_CENTRAB := ST9->T9_CENTRAB
   STP->TP_DTORIGI := dDataBase
   STP->TP_DTREAL  := dDataBase
   STP->TP_POSCONT := nVCONT
   STP->TP_VARDIA  := nVVARD
   STP->TP_DTULTAC := dVDLEIT
   STP->TP_DTLEITU := dVDLEIT
   STP->TP_SITUACA := "L"
   STP->TP_TERMINO := "S"
   STP->TP_USULEI  := If(Len(STP->TP_USULEI) > 15,cUsername,Substr(cUsuario,7,15))
   STP->TP_TEMCONT := ST9->T9_TEMCONT
   STP->TP_ACUMCON := nVACUM
   STP->TP_VIRACON := nVIRACO
   STP->TP_HORA    := cVHORA
   STP->TP_TIPOLAN := cLANTP
   If lApropri
      STP->TP_APROPRI := cApropri
   EndIf
   MsUnLock("STP")
Else
   nACUMPP := nVACUM
   nVVARDP := nVVARD
   dbSelectArea("TPE")
   dbSetOrder(1)
   If dbSeek(cFilTrTPE+cVBEM)
      dbSelectArea("TPP")
      dbSetOrder(2)
      If !dbSeek(cFilTrTPP+cVBEM)
         nACUMPP := TPE->TPE_CONTAC
         nVVARDP := TPE->TPE_VARDIA
      EndIf
   Else
      dbSelectArea("TPP")
      dbSetOrder(2)
      If !dbSeek(cFilTrTPP+cVBEM)
         nACUMPP := 0
         nVVARDP := 1
      EndIf
   EndIf

   dbSelectArea("TPP")
   dbSetOrder(5)
   RecLock("TPP",.T.)
   TPP->TPP_FILIAL := cFilTrTPP
   TPP->TPP_ORDEM  := cOSSTP
   TPP->TPP_PLANO  := cPLATP
   TPP->TPP_CODBEM := cVBEM
   TPP->TPP_CCUSTO := ST9->T9_CCUSTO
   TPP->TPP_CENTRA := ST9->T9_CENTRAB
   TPP->TPP_DTORIG := dDataBase
   TPP->TPP_DTREAL := dDataBase
   TPP->TPP_POSCON := nVCONT
   TPP->TPP_VARDIA := nVVARDP
   TPP->TPP_DTULTA := dVDLEIT
   TPP->TPP_DTLEIT := dVDLEIT
   TPP->TPP_SITUAC := "L"
   TPP->TPP_TERMIN := "S"
   TPP->TPP_USULEI := If(Len(TPP->TPP_USULEI) > 15,cUsername,Substr(cUsuario,7,15))
   TPP->TPP_ACUMCO := nACUMPP
   TPP->TPP_VIRACO := nVIRACO
   TPP->TPP_HORA   := cVHORA
   TPP->TPP_TIPOLA := cLANTP
   MsUnLock("TPP")
EndIf

// Devolve Empresa/Filial anterior
NGPrepTbl(aTabelas, cOldEmpAnt, cOldFilAnt)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A550CCUS  ³ Autor ³ In cio Luiz Kolling   ³ Data ³22/02/05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Consistencia do centro de custo                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A550CCUS(lMsg,lFim)
Default lMsg := .T.
Default lFim := .F.
If !lFim .and. lMsg .and. Empty(M->TQ2_CCUSTO)
	cNOMCCUS := ""
	Return .T.
Endif
If cF3CTTSI3 = "CTT"
	dbSelectArea("CTT")
	dbSetOrder(1)
	cNOMCCUS := ""
	If !dbSeek(cFilTrCTT+M->TQ2_CCUSTO)
		If lMsg .or. !lVerFil
	   	MsgInfo(STR0105,STR0022) //"Centro de Custo invalido."###"NAO CONFORMIDADE"
	 		If !lFim .and. lVerFil
	 			fTrocaFil(2)
	 		Endif
	 	Endif
	   Return .f.
	Else
	   cNOMCCUS := Alltrim(CTT->CTT_DESC01)
	EndIf
EndIf

If cF3CTTSI3 = "SI3"
	dbSelectArea("SI3")
	dbSetOrder(1)
	cNOMCCUS := ""
	If !dbSeek(cFilTrSI3+M->TQ2_CCUSTO)
		If lMsg .or. !lVerFil
	   	MsgInfo(STR0105,STR0022) //"Centro de Custo invalido."###"NAO CONFORMIDADE"
	 		If !lFim .and. lVerFil
	 			fTrocaFil(2)
	 		Endif
	 	Endif
	   Return .f.
	Else
	   cNOMCCUS := Alltrim(SI3->I3_DESC)
	EndIf
EndIf
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A550CENTR ³ Autor ³ In cio Luiz Kolling   ³ Data ³22/02/05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Consistencia do  centro de trabalho                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A550CENTR(lMsg,lFim)
Default lMsg := .T.
cNOMCTRA := ""
If !Empty(M->TQ2_CENTRA) 
   
   dbSelectArea("SHB")
   dbSetOrder(1)
   If !dbSeek(cFilTrSHB+M->TQ2_CENTRA)
   	If lMsg
      	MsgInfo(STR0106,STR0022)   //"Centro de trabalho nao cadastrado para a filial de destino."###"NAO CONFORMIDADE"
    		If !lFim .and. lVerFil
	 			fTrocaFil(2)
	 		Endif
    	Endif
      Return .f.
   Else
      cNOMCTRA := SHB->HB_NOME

      If SHB->HB_CC <> M->TQ2_CCUSTO
         cNOMCTRA := ""
         If lMsg
         	Help(" ",1,"CCUSTOTRAB")
         	If !lFim .and. lVerFil
		 			fTrocaFil(2)
		 		Endif
         Endif
         Return .F.
      EndIf
   EndIf      
   
EndIf
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A550TMANU ³ Autor ³ Ricardo Dal Ponte     ³ Data ³19/10/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Transferencia das manutencoes                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A550TMANU(cCODBEMTRA)
Local lSEQSTF  := If(NGVerify("STF"),.T.,.F.)
Local lSEQST5  := If(NGVerify("ST5"),.T.,.F.)
Local lSEQSTM  := If(NGVerify("STM"),.T.,.F.)
Local lSEQSTG  := If(NGVerify("STG"),.T.,.F.)
Local lSEQSTH  := If(NGVerify("STH"),.T.,.F.)
Local lSEQTP1  := If(NGVerify("TP1"),.T.,.F.)
Local i, nn,lPROBSTG := .F.

//---------------------------------------------------------------
//CRIA ARQUIVO TEMPORARIO COM OS DADOS DA FILIAL DE ORIGEM
dbSelectArea("STF")
dbSetOrder(1)
dbSeek(xFilial("STF")+cCODBEMTRA)
While !Eof() .And. STF->TF_FILIAL == xFilial("STF") .And. STF->TF_CODBEM == cCODBEMTRA
   
   dbSelectArea(cAliTRBSTF)
   // Faz uma copia do STF
   RecLock(cAliTRBSTF,.T.)
   For i := 1 TO FCOUNT()
       pp := "STF->"+ FieldName(i)
       vl := "(cAliTRBSTF)->"+ FieldName(i)
	    &vl. := &pp. 
   Next i 
   MsUnLock(cAliTRBSTF)

   dbSelectArea("STF")
   RecLock("STF",.F.)
   STF->TF_ATIVO := "N"
   MsUnLock("STF")
   dbSkip()
End

//CRIA NOVOS REGISTROS NA FILIAL DE DESTINO
dbSelectArea(cAliTRBSTF)
dbGotop()        
While !Eof()
   dbSelectArea("STF")
   dbSetOrder(01)
   cSEQSTF := If(lSEQSTF,(cAliTRBSTF)->TF_SEQRELA,STR((cAliTRBSTF)->TF_SEQUENC,3))
   If !dbSeek(cFilTrSTF+(cAliTRBSTF)->TF_CODBEM+(cAliTRBSTF)->TF_SERVICO+cSEQSTF)
      //Cria um novo STF com a nova filial
      RecLock("STF",.T.)
      For i := 1 TO FCOUNT()
          nn := FieldName(i)
          pp := "STF->"+ FieldName(i)
          vl := "(cAliTRBSTF)->"+ FieldName(i)
	      
          If nn == "TF_DOCTO" .Or. nn == "TF_DOCFIL"
             If !lQDHexclus 
                &pp. := &vl. 
             EndIf 
          Else
             &pp. := &vl. 
          EndIf    
      Next i
      STF->TF_FILIAL := cFilTrSTF
      STF->(MsUnLock())
   Else 
      dbSelectArea("STF")
      RecLock("STF",.F.)
      For i := 1 TO FCOUNT()
         
          nn := FieldName(i)
          pp := "STF->"+ FieldName(i)
          vl := "(cAliTRBSTF)->"+ FieldName(i)
          
          If nn == "TF_DOCTO" .Or. nn == "TF_DOCFIL"
             If nn == "TF_DOCTO"
                If !lQDHexclus 
                   &pp. := &vl. 
                Else
                   STF->TF_DOCTO := " "
                EndIf 
             Else
                If !lQDHexclus 
                   &pp. := &vl. 
                Else
                   STF->TF_DOCFIL := " "
                EndIf 
             EndIf                 
          ElseIf nn <> "TF_FILIAL"
             &pp. := &vl. 
          EndIf    
      Next i
      STF->(MsUnLock())
   EndIf
   A550BANCON(cCODBEMTRA+(cAliTRBSTF)->TF_SERVICO+cSEQSTF,"STF",xFilial("STF"),cFilTrSTF)//Faz a tranferencia do banco do conhecimento  
   
   dbSelectArea(cAliTRBSTF)
   dbSkip()
End  

//---------------------------------------------------------------
//CRIA ARQUIVO TEMPORARIO COM OS DADOS DA FILIAL DE ORIGEM
dbSelectArea("ST5")
dbSetOrder(1)
dbSeek(xFilial("ST5")+cCODBEMTRA)
While !Eof() .And. ST5->T5_FILIAL == xFilial("ST5") .And. ST5->T5_CODBEM == cCODBEMTRA
   // Faz uma copia do ST5
   dbSelectArea(cAliTRBST5)
   RecLock(cAliTRBST5,.T.)
   For i := 1 TO FCOUNT()
       pp := "ST5->"+ FieldName(i)
       vl := "(cAliTRBST5)->"+ FieldName(i)
	    &vl. := &pp. 
   Next i 
   MsUnLock(cAliTRBST5)

   dbSelectArea("ST5")
   dbSkip()
End

//DELETE REGISTRO NA FILIAL DE DESTINO
dbSelectArea("ST5")
dbSetOrder(1)
dbSeek(cFilTrST5+cCODBEMTRA)
While !Eof() .And. ST5->T5_FILIAL == cFilTrST5 .And. ST5->T5_CODBEM == cCODBEMTRA
   RecLock("ST5",.F.)
   ST5->(dbDelete())
   ST5->(MsUnLock())
   dbSelectArea('ST5')
   DbSkip()
End

//CRIA NOVOS REGISTROS NA FILIAL DE DESTINO
dbSelectArea(cAliTRBST5)
dbGotop()        
While !Eof()
   dbSelectArea("ST5")
   cSEQST5 := If(lSEQST5,(cAliTRBST5)->T5_SEQRELA,STR((cAliTRBST5)->T5_SEQUENC,3))
   If !dbSeek(cFilTrST5+(cAliTRBST5)->T5_CODBEM+(cAliTRBST5)->T5_SERVICO+cSEQST5+(cAliTRBST5)->T5_TAREFA)
      //Cria um novo ST5 com a nova filial
      RecLock("ST5",.T.)
      For i := 1 TO FCOUNT()
          nn := FieldName(i)
          pp := "ST5->"+ FieldName(i)
          vl := "(cAliTRBST5)->"+ FieldName(i)
	       	    
          If nn == "T5_DOCTO" .Or. nn == "T5_DOCFIL"
             If !lQDHexclus 
                &pp. := &vl. 
             EndIf 
          Else
             &pp. := &vl. 
          EndIf    
      Next i
      ST5->T5_FILIAL := cFilTrST5
      ST5->(MsUnLock())
   EndIf
   dbSelectArea(cAliTRBST5)
   dbSkip()
End
//---------------------------------------------------------------


//---------------------------------------------------------------
//CRIA ARQUIVO TEMPORARIO COM OS DADOS DA FILIAL DE ORIGEM
dbSelectArea("STM")
dbSetOrder(1)
dbSeek(xFilial("STM")+cCODBEMTRA)
While !Eof() .And. STM->TM_FILIAL == xFilial("STM") .And. STM->TM_CODBEM == cCODBEMTRA
  
   // Faz uma copia do STM
   dbSelectArea(cAliTRBSTM)
   RecLock(cAliTRBSTM,.T.)
   For i := 1 TO FCOUNT()
       pp := "STM->"+ FieldName(i)
       vl := "(cAliTRBSTM)->"+ FieldName(i)
	    &vl. := &pp. 
   Next i 
   MsUnLock(cAliTRBSTM)
  
   dbSelectArea("STM")
   dbSkip()
End

//DELETE REGISTRO NA FILIAL DE DESTINO
dbSelectArea("STM")
dbSetOrder(1)
dbSeek(cFilTrSTM+cCODBEMTRA)
While !Eof() .And. STM->TM_FILIAL == cFilTrSTM .And. STM->TM_CODBEM == cCODBEMTRA
   RecLock("STM",.F.)
   STM->(dbDelete())
   STM->(MsUnLock())
   dbSelectArea("STM")
   dbSkip()
End

//CRIA NOVOS REGISTROS NA FILIAL DE DESTINO
dbSelectArea(cAliTRBSTM)
dbGotop()        
While !Eof()
   dbSelectArea("STM")
   cSEQSTM := If(lSEQSTM,(cAliTRBSTM)->TM_SEQRELA,STR((cAliTRBSTM)->TM_SEQUENC,3))
   If !dbSeek(cFilTrSTM+(cAliTRBSTM)->TM_CODBEM+(cAliTRBSTM)->TM_SERVICO+cSEQSTM+(cAliTRBSTM)->TM_TAREFA+(cAliTRBSTM)->TM_DEPENDE)
      //Cria um novo STM com a nova filial
      RecLock("STM",.T.)
      For i := 1 TO FCOUNT()
          pp := "STM->"+ FieldName(i)
          vl := "(cAliTRBSTM)->"+ FieldName(i)
	       &pp. := &vl.
      Next i
      STM->TM_FILIAL := cFilTrSTM
      STM->(MsUnLock())
   EndIf
   dbSelectArea(cAliTRBSTM)
   dbSkip()
End
//---------------------------------------------------------------


//---------------------------------------------------------------
//CRIA ARQUIVO TEMPORARIO COM OS DADOS DA FILIAL DE ORIGEM
dbSelectArea("STG")
dbSetOrder(1)
dbSeek(xFilial("STG")+cCODBEMTRA)
While !Eof() .And. STG->TG_FILIAL == xFilial("STG") .And. STG->TG_CODBEM == cCODBEMTRA
   // Faz uma copia do STG
   dbSelectArea(cAliTRBSTG)
   RecLock(cAliTRBSTG,.T.)
   For i := 1 TO FCOUNT()
       pp := "STG->"+ FieldName(i)
       vl := "(cAliTRBSTG)->"+ FieldName(i)
	    &vl. := &pp.  
   Next i 
   MsUnLock(cAliTRBSTG)
   
   dbSelectArea("STG")
   dbSkip()
End

//DELETE REGISTRO NA FILIAL DE DESTINO
dbSelectArea("STG")
dbSetOrder(1)
dbSeek(cFilTrSTG+cCODBEMTRA)
While !Eof() .And. STG->TG_FILIAL == cFilTrSTG .And. STG->TG_CODBEM == cCODBEMTRA
   RecLock("STG",.F.)
   STG->(dbDelete())
   STG->(MsUnLock())
   dbSelectArea("STG")
   dbSkip()
End

//CRIA NOVOS REGISTROS NA FILIAL DE DESTINO
dbSelectArea(cAliTRBSTG)
dbGotop()        
While !Eof()
   dbSelectArea("STG")
   cSEQSTG := If(lSEQSTG,(cAliTRBSTG)->TG_SEQRELA,STR((cAliTRBSTG)->TG_SEQUENC,3))
   If !dbSeek(cFilTrSTG+(cAliTRBSTG)->TG_CODBEM+(cAliTRBSTG)->TG_SERVICO+cSEQSTG+(cAliTRBSTG)->TG_TAREFA+(cAliTRBSTG)->TG_TIPOREG+(cAliTRBSTG)->TG_CODIGO)
       
      lPROBSTG := .F.
      If (cAliTRBSTG)->TG_TIPOREG == "M" .And. lST1exclus 
         lPROBSTG := .T. 
        
      ElseIf (cAliTRBSTG)->TG_TIPOREG == "E" .And. lST0exclus    
         lPROBSTG := .T.
         
      ElseIf (cAliTRBSTG)->TG_TIPOREG == "P" .And. (lSB1exclus .Or. lSAHexclus)  
         lPROBSTG := .T. 
         
      ElseIf (cAliTRBSTG)->TG_TIPOREG == "F" .And. lSH4exclus    
         lPROBSTG := .T. 
              
      ElseIf (cAliTRBSTG)->TG_TIPOREG == "T" .And. lSA2exclus    
         lPROBSTG := .T.     
      EndIf 
      
      If lPROBSTG
         //Inativa a manutencao e nao grava o insumo na filial destino
         dbSelectArea("STF")
         dbSetOrder(01)
         If dbSeek(cFilTrSTF+(cAliTRBSTG)->TG_CODBEM+(cAliTRBSTG)->TG_SERVICO+cSEQSTG)
            RecLock("STF",.F.)   
            STF->TF_ATIVO := "N" 
            STF->(MsUnLock())            
         EndIf 
         dbSelectArea(cAliTRBSTG)
         dbSkip()
         Loop 
      EndIf 
      
      //Cria um novo STG com a nova filial
      dbSelectArea("STG")
      RecLock("STG",.T.)
      For i := 1 TO FCOUNT()
          pp := "STG->"+ FieldName(i)
          vl := "(cAliTRBSTG)->"+ FieldName(i)
	       &pp. := &vl.
      Next i
      STG->TG_FILIAL := cFilTrSTG
      STG->(MsUnLock())
      
   EndIf
   dbSelectArea(cAliTRBSTG)
   dbSkip()
End
//---------------------------------------------------------------

//---------------------------------------------------------------
//CRIA ARQUIVO TEMPORARIO COM OS DADOS DA FILIAL DE ORIGEM
If lTPAexclus  
   //DELETA REGISTRO NA FILIAL DE DESTINO
   dbSelectArea("STH")
   dbSetOrder(1)
   dbSeek(cFilTrSTH+cCODBEMTRA)
   While !Eof() .And. STH->TH_FILIAL == cFilTrSTH .And. STH->TH_CODBEM == cCODBEMTRA
      RecLock("STH",.F.)
      STH->(dbDelete())
      STH->(MsUnLock())
      
      //Inativa a manutencao e nao grava o insumo na filial destino
      dbSelectArea("STF")
      dbSetOrder(01)
      If dbSeek(cFilTrSTF+STH->TH_CODBEM+STH->TH_SERVICO+If(lSEQSTH,STH->TH_SEQRELA,STR(STH->TH_SEQUENC,3)))
         RecLock("STF",.F.)   
         STF->TF_ATIVO := "N" 
         STF->(MsUnLock())            
      EndIf  
      
      dbSelectArea("STH")
      dbSkip()
   End    
Else
   dbSelectArea("STH")
   dbSetOrder(1)
   dbSeek(xFilial("STH")+cCODBEMTRA)
   While !Eof() .And. STH->TH_FILIAL == xFilial("STH") .And. STH->TH_CODBEM == cCODBEMTRA
      // Faz uma copia do STH
      dbSelectArea(cAliTRBSTH)
      RecLock(cAliTRBSTH,.T.)
      For i := 1 TO FCOUNT()
          pp := "STH->"+ FieldName(i)
          vl := "(cAliTRBSTH)->"+ FieldName(i)
	       &vl. := &pp.  
	   Next i    
      MsUnLock(cAliTRBSTH)
      
      dbSelectArea("STH")
      dbSkip()
   End

   //DELETE REGISTRO NA FILIAL DE DESTINO
   dbSelectArea("STH")
   dbSetOrder(1)
   dbSeek(cFilTrSTH+cCODBEMTRA)
   While !Eof() .And. STH->TH_FILIAL == cFilTrSTH .And. STH->TH_CODBEM == cCODBEMTRA
      RecLock("STH",.F.)
      STH->(dbDelete())
      STH->(MsUnLock())
      dbSelectArea("STH")
      dbSkip()
   End

   //CRIA NOVOS REGISTROS NA FILIAL DE DESTINO
   dbSelectArea(cAliTRBSTH)
   dbGotop()        
   While !Eof()
      dbSelectArea("STH")
      cSEQSTH := If(lSEQSTH,(cAliTRBSTH)->TH_SEQRELA,STR((cAliTRBSTH)->TH_SEQUENC,3))
      If !dbSeek(cFilTrSTH+(cAliTRBSTH)->TH_CODBEM+(cAliTRBSTH)->TH_SERVICO+cSEQSTH+(cAliTRBSTH)->TH_TAREFA+(cAliTRBSTH)->TH_ETAPA)
         //Cria um novo STH com a nova filial
         RecLock("STH",.T.)
         For i := 1 TO FCOUNT()
            
             nn := FieldName(i)
             pp := "STH->"+ FieldName(i)
             vl := "(cAliTRBSTH)->"+ FieldName(i)
	          
	          If nn == "TF_DOCTO" .Or. nn == "TF_DOCFIL"
                If !lQDHexclus 
                   &pp. := &vl.
                EndIf 
             Else
                &pp. := &vl.
             EndIf    
         Next i
         STH->TH_FILIAL := cFilTrSTH
         STH->(MsUnLock())
      EndIf
      dbSelectArea(cAliTRBSTH)
      dbSkip()
   End
EndIf    
//---------------------------------------------------------------


//---------------------------------------------------------------
//CRIA ARQUIVO TEMPORARIO COM OS DADOS DA FILIAL DE ORIGEM

If lTPAexclus 
   //DELETE REGISTRO NA FILIAL DE DESTINO
   dbSelectArea("TP1")
   dbSetOrder(1)
   dbSeek(cFilTrTP1+cCODBEMTRA)
   While !Eof() .And. TP1->TP1_FILIAL == cFilTrTP1 .And. TP1->TP1_CODBEM == cCODBEMTRA
      RecLock("TP1",.F.)
      TP1->(dbDelete())
      TP1->(MsUnLock())
      
      //Inativa a manutencao e nao grava o insumo na filial destino
      dbSelectArea("STF")
      dbSetOrder(01)
      If dbSeek(cFilTrSTF+TP1->TP1_CODBEM+TP1->TP1_SERVIC+If(lSEQTP1,TP1->TP1_SEQREL,STR(TP1->TP1_SEQUEN,3)))
         RecLock("STF",.F.)   
         STF->TF_ATIVO := "N" 
         STF->(MsUnLock())            
      EndIf 
      
      dbSelectArea("TP1")
      dbSkip()
   End
Else
   dbSelectArea("TP1")
   dbSetOrder(1)
   dbSeek(xFilial("TP1")+cCODBEMTRA)
   While !Eof() .And. TP1->TP1_FILIAL == xFilial("TP1") .And. TP1->TP1_CODBEM == cCODBEMTRA
      // Faz uma copia do TP1
      dbSelectArea(cAliTRBTP1)
      RecLock(cAliTRBTP1,.T.)
      For i := 1 TO FCOUNT()
          pp := "TP1->"+ FieldName(i)
          vl := "(cAliTRBTP1)->"+ FieldName(i)
	       &vl. := &pp.  
      Next i 
      MsUnLock(cAliTRBTP1)
      
      dbSelectArea("TP1")
      dbSkip()
   End

   //DELETE REGISTRO NA FILIAL DE DESTINO
   dbSelectArea("TP1")
   dbSetOrder(1)
   dbSeek(cFilTrTP1+cCODBEMTRA)
   While !Eof() .And. TP1->TP1_FILIAL == cFilTrTP1 .And. TP1->TP1_CODBEM == cCODBEMTRA
      RecLock("TP1",.F.)
      TP1->(dbDelete())
      TP1->(MsUnLock())
      dbSelectArea("TP1")
      dbSkip()
   End

   //CRIA NOVOS REGISTROS NA FILIAL DE DESTINO
   dbSelectArea(cAliTRBTP1)
   dbGotop()        
   While !Eof()
      dbSelectArea("TP1")
      cSEQTP1 := If(lSEQTP1,(cAliTRBTP1)->TP1_SEQREL,STR((cAliTRBTP1)->TP1_SEQUEN,3))
      If !dbSeek(cFilTrTP1+(cAliTRBTP1)->TP1_CODBEM+(cAliTRBTP1)->TP1_SERVIC+cSEQTP1+(cAliTRBTP1)->TP1_TAREFA+(cAliTRBTP1)->TP1_ETAPA+(cAliTRBTP1)->TP1_OPCAO)
         //Cria um novo TP1 com a nova filial
                            
         If !Empty((cAliTRBTP1)->TP1_BEMIMN)
            dbSelectArea("ST9")
            dbSetOrder(1)
            If !dbSeek(cFilTrST9+(cAliTRBTP1)->TP1_BEMIMN)
               
               //Inativa a manutencao e nao grava o insumo na filial destino
               dbSelectArea("STF")
               dbSetOrder(01)
               If dbSeek(cFilTrSTF+(cAliTRBTP1)->TP1_CODBEM+(cAliTRBTP1)->TP1_SERVIC+If(lSEQTP1,(cAliTRBTP1)->TP1_SEQREL,STR((cAliTRBTP1)->TP1_SEQUEN,3)))
                  RecLock("STF",.F.)   
                  STF->TF_ATIVO := "N" 
                  STF->(MsUnLock())            
               EndIf 
               
               dbSelectArea(cAliTRBTP1)
               dbSkip()
               Loop 
            EndIf 
         EndIf 
         
         dbSelectArea("TP1")
         RecLock("TP1",.T.)
         For i := 1 TO FCOUNT()
             pp := "TP1->"+ FieldName(i)
             vl := "(cAliTRBTP1)->"+ FieldName(i)
	          &pp. := &vl. 
         Next i
         TP1->TP1_FILIAL := cFilTrTP1
         TP1->(MsUnLock())
         
      EndIf
      dbSelectArea(cAliTRBTP1)
      dbSkip()
   End
EndIf    
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A550CARA  ³ Autor ³ Ricardo Dal Ponte     ³ Data ³27/12/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Transferencia das caracteristicas                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A550TCARA(cCODBTRANF)
Local i, nn

dbSelectArea(cAliTRBSTB)
ZAP

If lTPRexclus 
   //DELETE REGISTRO NA FILIAL DE DESTINO SE ENCONTRAR
	dbSelectArea("STB")
	dbSetOrder(1)
	dbSeek(cFilTrSTB+cCODBTRANF)
	While !Eof() .And. STB->TB_FILIAL == cFilTrSTB .And. STB->TB_CODBEM == cCODBTRANF
	   RecLock("STB",.F.)
	   STB->(dbDelete())
	   STB->(MsUnLock())
	   dbSelectArea("STB")
	   dbSkip()
	End
Else
   //CRIA ARQUIVO TEMPORARIO COM OS DADOS DA FILIAL DE ORIGEM
   dbSelectArea("STB")
	dbSetOrder(1)
	dbSeek(xFilial("STB")+cCODBTRANF)
	While !Eof() .And. STB->TB_FILIAL == xFilial("STB") .And. STB->TB_CODBEM == cCODBTRANF
	   // Faz uma copia do STB
	   dbSelectArea(cAliTRBSTB)
	   RecLock(cAliTRBSTB,.T.)
	   For i := 1 TO FCOUNT()
	       pp := "STB->"+ FieldName(i)
          vl := "(cAliTRBSTB)->"+ FieldName(i)
	       &vl. := &pp. 
	   Next i
		MsUnLock(cAliTRBSTB)
		
	   dbSelectArea("STB")
	   dbSkip()
	End
		
	//DELETE REGISTRO NA FILIAL DE DESTINO
	dbSelectArea("STB")
	dbSetOrder(1)
	dbSeek(cFilTrSTB+cCODBTRANF)
	While !Eof() .And. STB->TB_FILIAL == cFilTrSTB .And. STB->TB_CODBEM == cCODBTRANF
	   RecLock("STB",.F.)
	   STB->(dbDelete())
	   STB->(MsUnLock())
	   dbSelectArea("STB")
	   dbSkip()
	End
		
	//CRIA NOVOS REGISTROS NA FILIAL DE DESTINO
	dbSelectArea(cAliTRBSTB)
	dbGotop()        
	While !Eof()
	   dbSelectArea("STB")
	   If !dbSeek(cFilTrSTB+(cAliTRBSTB)->TB_CODBEM+(cAliTRBSTB)->TB_CARACTE)
	      //Cria um novo STB com a nova filial
	      RecLock("STB",.T.)
	      For i := 1 TO FCOUNT()                      
	          nn := FieldName(i)
	          pp := "STB->"+ FieldName(i)
             vl := "(cAliTRBSTB)->"+ FieldName(i)
	          
	          If nn == "TB_UNIDADE" 
                If !lSAHexclus 
                   &pp. := &vl.
                EndIf 
             Else
                &pp. := &vl.
             EndIf        
	      Next i
	      STB->TB_FILIAL := cFilTrSTB
	      STB->(MsUnLock())
	   EndIf   
	   dbSelectArea(cAliTRBSTB)
	   dbSkip()
	End
EndIf 	
		
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A550TREPO ³ Autor ³ Ricardo Dal Ponte     ³ Data ³23/10/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Transferencia das pecas de reposicao                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A550TREPO(cCODBTRANF)
Local i, nn

dbSelectArea(cAliTRBTPY)
ZAP

If lSB1exclus .Or. lSAHexclus 
   //DELETE REGISTRO NA FILIAL DE DESTINO
   dbSelectArea("TPY")
   dbSetOrder(1)
   dbSeek(cFilTrTPY+cCODBTRANF)
   While !Eof() .And. TPY->TPY_FILIAL == cFilTrTPY .And. TPY->TPY_CODBEM == cCODBTRANF
      RecLock("TPY",.F.)
      TPY->(dbDelete())
      TPY->(MsUnLock())
      dbSelectArea("TPY")
      dbSkip()
   End
Else

   //CRIA ARQUIVO TEMPORARIO COM OS DADOS DA FILIAL DE ORIGEM
   dbSelectArea("TPY")
   dbSetOrder(1)
   dbSeek(xFilial("TPY")+cCODBTRANF)
   While !Eof() .And. TPY->TPY_FILIAL == xFilial("TPY") .And. TPY->TPY_CODBEM == cCODBTRANF
      //Faz uma copia do TPY
      dbSelectArea(cAliTRBTPY)
      RecLock(cAliTRBTPY,.T.)
	   For i := 1 TO FCOUNT()
	      pp := "TPY->"+ FieldName(i)
         vl := "(cAliTRBTPY)->"+ FieldName(i)
	      &vl. := &pp. 
	   Next i
		MsUnLock(cAliTRBTPY)
      
      dbSelectArea("TPY")
      dbSkip()
   End

   //DELETE REGISTRO NA FILIAL DE DESTINO
   dbSelectArea("TPY")
   dbSetOrder(1)
   dbSeek(cFilTrTPY+cCODBTRANF)
   While !Eof() .And. TPY->TPY_FILIAL == cFilTrTPY .And. TPY->TPY_CODBEM == cCODBTRANF
      RecLock("TPY",.F.)
      TPY->(dbDelete())
      TPY->(MsUnLock())
      dbSelectArea("TPY")
      dbSkip()
   End

   //CRIA NOVOS REGISTROS NA FILIAL DE DESTINO
   dbSelectArea(cAliTRBTPY)
   dbGotop()        
   While !Eof()
      dbSelectArea("TPY")   
      If !dbSeek(cFilTrTPY+(cAliTRBTPY)->TPY_CODBEM+(cAliTRBTPY)->TPY_CODPRO)
         //Cria um novo TPY com a nova filial
         RecLock("TPY",.T.)
         For i := 1 TO FCOUNT()
             
             nn := FieldName(i)
             pp := "TPY->"+ FieldName(i)
             vl := "(cAliTRBTPY)->"+ FieldName(i)
             
             If nn == "TPY_LOCGAR" 
               If !lTPSexclus 
                  &pp. := &vl.  
               EndIf 
             Else 
                &pp. := &vl.  
             EndIf    
         Next i
         TPY->TPY_FILIAL := cFilTrTPY
         TPY->(MsUnLock())
      EndIf
      dbSelectArea(cAliTRBTPY)
      dbSkip()
   End 
   
EndIf 

Return .T. 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A550TANQUE³ Autor ³Vitor Emanuel Batista  ³ Data ³11/03/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Transferencia do tanque de combustivel (TT8)                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A550TANQUE(cCODBTRANF)
	Local i, nn
	Local lUPDMNTC5	:= NGCADICBASE("TT8_TIPO", "A", "TT8",.F.)
	
	dbSelectArea(cAliTRBTT8)
	ZAP
	
	If lTQMexclus .And. lTT8Tanque
		//DELETE REGISTRO NA FILIAL DE DESTINO
		dbSelectArea("TT8")
		
		If lUPDMNTC5
			DbSetOrder(2)
		Else
			DbSetOrder(1)
		EndIf
		
		dbSeek(cFilTrTT8+cCODBTRANF)
		While !Eof() .And. TT8->TT8_FILIAL == cFilTrTT8 .And. TT8->TT8_CODBEM == cCODBTRANF
			RecLock("TT8",.F.)
			TT8->(dbDelete())
			TT8->(MsUnLock())
			dbSelectArea("TT8")
			dbSkip()
		End
	ElseIf lTT8Tanque
		
		//CRIA ARQUIVO TEMPORARIO COM OS DADOS DA FILIAL DE ORIGEM
		dbSelectArea("TT8")
		
		If lUPDMNTC5
			DbSetOrder(2)
		Else
			DbSetOrder(1)
		EndIf
		
		dbSeek(xFilial("TT8")+cCODBTRANF)
		While !Eof() .And. TT8->TT8_FILIAL == xFilial("TT8") .And. TT8->TT8_CODBEM == cCODBTRANF
			//Faz uma copia do TT8
			dbSelectArea(cAliTRBTT8)
			RecLock(cAliTRBTT8,.T.)
			For i := 1 TO FCOUNT()
				pp := "TT8->"+ FieldName(i)
				vl := "(cAliTRBTT8)->"+ FieldName(i)
				&vl. := &pp. 
			Next i
			MsUnLock(cAliTRBTT8)
			
			dbSelectArea("TT8")
			dbSkip()
		End
		
		//DELETE REGISTRO NA FILIAL DE DESTINO
		dbSelectArea("TT8")
		
		If lUPDMNTC5
			DbSetOrder(2)
		Else
			DbSetOrder(1)
		EndIf
		
		dbSeek(cFilTrTT8+cCODBTRANF)
		While !Eof() .And. TT8->TT8_FILIAL == cFilTrTT8 .And. TT8->TT8_CODBEM == cCODBTRANF
			RecLock("TT8",.F.)
			TT8->(dbDelete())
			TT8->(MsUnLock())
			dbSelectArea("TT8")
			dbSkip()
		End
		
		//CRIA NOVOS REGISTROS NA FILIAL DE DESTINO
		dbSelectArea(cAliTRBTT8)
		dbGotop()        
		While !Eof()
			dbSelectArea("TT8")
			
			If lUPDMNTC5
				DbSetOrder(2)
			Else
				DbSetOrder(1)
			EndIf
			
			If !dbSeek(cFilTrTT8+(cAliTRBTT8)->TT8_CODBEM+(cAliTRBTT8)->TT8_CODCOM)
				//Cria um novo TT8 com a nova filial
				RecLock("TT8",.T.)
				For i := 1 TO FCOUNT()
					
					nn := FieldName(i)
					pp := "TT8->"+ FieldName(i)
					vl := "(cAliTRBTT8)->"+ FieldName(i)
					
					&pp. := &vl.  
					
				Next i
				TT8->TT8_FILIAL := cFilTrTT8
				TT8->(MsUnLock())
			EndIf
			dbSelectArea(cAliTRBTT8)
			dbSkip()
		End 
		
	EndIf 

Return .T. 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A550PENHOR³ Autor ³Felipe N. Welter       ³ Data ³ 20/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Transferencia dos registros de penhor (TS3)                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A550PENHOR(cCODBTRANF)
Local i, nn

dbSelectArea("ST9")
cPlaca := If(dbSeek(xFilial("ST9")+cCODBTRANF),ST9->T9_PLACA,"")

dbSelectArea("TS3")
dbSetOrder(02)
If dbSeek(cFilOriTS3+cPlaca)
	
	dbSelectArea(cAliTRBTS3)
	ZAP

	//Nova Filial
	cFilTrTS3 := A525FILIAL(cPlaca)

   //CRIA ARQUIVO TEMPORARIO COM OS DADOS DA FILIAL DE ORIGEM
   dbSelectArea("TS3")
   dbSetOrder(1)
   dbSeek(cFilOriTS3+cCODBTRANF)
   While !Eof() .And. TS3->TS3_FILIAL == cFilOriTS3 .And. TS3->TS3_CODBEM == cCODBTRANF
      //Faz uma copia do TS3
      dbSelectArea(cAliTRBTS3)
      RecLock(cAliTRBTS3,.T.)
	   For i := 1 TO FCOUNT()
	      pp := "TS3->"+ FieldName(i)
         vl := "(cAliTRBTS3)->"+ FieldName(i)
	      &vl. := &pp.
	   Next i
		MsUnLock(cAliTRBTS3)
      
      dbSelectArea("TS3")
      dbSkip()
   End

   //DELETE REGISTRO NA FILIAL DE DESTINO
   dbSelectArea("TS3")
   dbSetOrder(1)
   dbSeek(cFilTrTS3+cCODBTRANF)
   While !Eof() .And. TS3->TS3_FILIAL == cFilTrTS3 .And. TS3->TS3_CODBEM == cCODBTRANF
      RecLock("TS3",.F.)
      TS3->(dbDelete())
      TS3->(MsUnLock())
      dbSelectArea("TS3")
      dbSkip()
   End
   
   //CRIA NOVOS REGISTROS NA FILIAL DE DESTINO
   dbSelectArea(cAliTRBTS3)
   dbGotop()
   While !Eof()
      lGrava := .T.
      dbSelectArea("TS3")
      dbSeek(cFilTrTS3+(cAliTRBTS3)->TS3_CODBEM)
      While !Eof() .And. cFilTrTS3 == TS3->TS3_FILIAL .And. (cAliTRBTS3)->TS3_CODBEM == TS3->TS3_CODBEM
      	lGrava := If((cAliTRBTS3)->TS3_DTIND == TS3->TS3_DTIND,.F.,lGrava)
      	dbSelectArea("TS3")
      	dbSkip()
      EndDo
      If lGrava
         //Cria um novo TS3 com a nova filial
         RecLock("TS3",.T.)
         For i := 1 TO FCOUNT()
             nn := FieldName(i)
             pp := "TS3->"+ FieldName(i)
             vl := "(cAliTRBTS3)->"+ FieldName(i)
             &pp. := &vl.
         Next i
         TS3->TS3_FILIAL := cFilTrTS3
         TS3->(MsUnLock())
      EndIf
  	   dbSelectArea(cAliTRBTS3)
      dbSkip()
   End
   
   //DELETE REGISTRO NA FILIAL DE ORIGEM
   dbSelectArea("TS3")
   dbSetOrder(1)
   dbSeek(cFilOriTS3+cCODBTRANF)
   While !Eof() .And. TS3->TS3_FILIAL == cFilOriTS3 .And. TS3->TS3_CODBEM == cCODBTRANF
      RecLock("TS3",.F.)
      TS3->(dbDelete())
      TS3->(MsUnLock())
      dbSelectArea("TS3")
      dbSkip()
   End
   
EndIf

Return .T. 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A550LEASIN³ Autor ³Felipe N. Welter       ³ Data ³ 30/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Transferencia dos registros de leasing (TSJ)                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A550LEASIN(cCODBTRANF)
Local i, nn

dbSelectArea("TSJ")
dbSetOrder(01)
If dbSeek(cFilOriTSJ+cCODBTRANF)
	
	dbSelectArea(cAliTRBTSJ)
	ZAP

	//Nova Filial
	dbSelectArea("ST9")
	cPlaca := If(dbSeek(xFilial("ST9")+cCODBTRANF),ST9->T9_PLACA,"")
	cFilTrTSJ := A755FILIAL(cPlaca)

   //CRIA ARQUIVO TEMPORARIO COM OS DADOS DA FILIAL DE ORIGEM
   dbSelectArea("TSJ")
   dbSetOrder(1)
   dbSeek(cFilOriTSJ+cCODBTRANF)
   While !Eof() .And. TSJ->TSJ_FILIAL == cFilOriTSJ .And. TSJ->TSJ_CODBEM == cCODBTRANF
      //Faz uma copia do TSJ
      dbSelectArea(cAliTRBTSJ)
      RecLock(cAliTRBTSJ,.T.)
	   For i := 1 TO FCOUNT()
	      pp := "TSJ->"+ FieldName(i)
         vl := "(cAliTRBTSJ)->"+ FieldName(i)
	      &vl. := &pp.
	   Next i
		MsUnLock(cAliTRBTSJ)
      
      dbSelectArea("TSJ")
      dbSkip()
   End

   //DELETE REGISTRO NA FILIAL DE DESTINO
   dbSelectArea("TSJ")
   dbSetOrder(1)
   dbSeek(cFilTrTSJ+cCODBTRANF)
   While !Eof() .And. TSJ->TSJ_FILIAL == cFilTrTSJ .And. TSJ->TSJ_CODBEM == cCODBTRANF
      RecLock("TSJ",.F.)
      TSJ->(dbDelete())
      TSJ->(MsUnLock())
      dbSelectArea("TSJ")
      dbSkip()
   End
   
   //CRIA NOVOS REGISTROS NA FILIAL DE DESTINO
   dbSelectArea(cAliTRBTSJ)
   dbGotop()
   While !Eof()
      dbSelectArea("TSJ")
      dbSetOrder(03)
      If !dbSeek(cFilTrTSJ+(cAliTRBTSJ)->TSJ_CODBEM+DTOS((cAliTRBTSJ)->TSJ_DTINIC))
         //Cria um novo TSJ com a nova filial
         RecLock("TSJ",.T.)
         For i := 1 TO FCOUNT()
             nn := FieldName(i)
             pp := "TSJ->"+ FieldName(i)
             vl := "(cAliTRBTSJ)->"+ FieldName(i)
             &pp. := &vl.
         Next i
         TSJ->TSJ_FILIAL := cFilTrTSJ
         TSJ->(MsUnLock())
      EndIf
  	   dbSelectArea(cAliTRBTSJ)
      dbSkip()
   End
   
   //DELETE REGISTRO NA FILIAL DE ORIGEM
   dbSelectArea("TSJ")
   dbSetOrder(1)
   dbSeek(cFilOriTSJ+cCODBTRANF)
   While !Eof() .And. TSJ->TSJ_FILIAL == cFilOriTSJ .And. TSJ->TSJ_CODBEM == cCODBTRANF
      RecLock("TSJ",.F.)
      TSJ->(dbDelete())
      TSJ->(MsUnLock())
      dbSelectArea("TSJ")
      dbSkip()
   End
   
EndIf

Return .T. 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A550BANCON³ Autor ³ Ricardo Dal Ponte     ³ Data ³27/12/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Transferencia do banco do conhecimento                      ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cCODBEMCON - Codigo da entidade                             ³±±
±±³          ³cTABENTID  - Entidade                                       ³±±
±±³          ³cFILCOENT  - Filial Corrente da Entidade                    ³±± 
±±³          ³cFILDESEN  - Filial destino da entidade                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A550BANCON(cCODBEMCON,cTABENTID,cFILCOENT,cFILDESEN) 

Local i  
            
dbSelectArea(cAliTRBAC9)
ZAP

dbSelectArea(cAliTRBACB)
ZAP

//---Banco do Conhecimento
//If lAC9exclus 
dbSelectArea("AC9")
dbSetOrder(02) 
dbSeek(xFilial("AC9")+cTABENTID+cFILCOENT+cCODBEMCON)
While !Eof() .And. AC9->AC9_FILIAL == xFilial("AC9") .And. AC9->AC9_ENTIDA == cTABENTID;
   .And. AC9->AC9_FILENT == cFILCOENT .And. Alltrim(AC9->AC9_CODENT) == Alltrim(cCODBEMCON)
   
   // Faz uma copia do AC9         
   dbSelectArea(cAliTRBAC9)
   RecLock(cAliTRBAC9,.T.)
   For i := 1 TO FCOUNT()
       pp := "AC9->"+ FieldName(i)
       vl := "(cAliTRBAC9)->"+ FieldName(i)
	    &vl. := &pp. 
   Next i
	MsUnLock(cAliTRBAC9)
   
   dbSelectArea("ACB")                                   
	dbSetOrder(1)
	If dbSeek(xFilial("ACB")+AC9->AC9_CODOBJ)
      
      // Faz uma copia do ACB
      dbSelectArea(cAliTRBACB)
      RecLock(cAliTRBACB,.T.)
      For i := 1 TO FCOUNT()
          pp := "ACB->"+ FieldName(i)
          vl := "(cAliTRBACB)->"+ FieldName(i)
	       &vl. := &pp. 
      Next i
	   MsUnLock(cAliTRBACB)
       
   EndIf         
            
   dbSelectArea("AC9")
   dbSkip()
End
//EndIf 
      
//Cria o banco de conhecimento na filial destino
dbSelectArea(cAliTRBAC9)
dbGotop()        
While !Eof()
   dbSelectArea("AC9")
   dbSetOrder(01) 
   If !dbSeek(cFilTrAC9+(cAliTRBAC9)->AC9_CODOBJ+(cAliTRBAC9)->AC9_ENTIDA+cFILDESEN+(cAliTRBAC9)->AC9_CODENT)
      //Cria um novo AC9 com a nova filial
      RecLock("AC9",.T.)
      For i := 1 TO FCOUNT()
          pp := "AC9->"+ FieldName(i)
          vl := "(cAliTRBAC9)->"+ FieldName(i)
	       &pp. := &vl. 
      Next i
      AC9->AC9_FILIAL := cFilTrAC9
      AC9->AC9_FILENT := cFILDESEN
      AC9->(MsUnLock())
      
      dbSelectArea(cAliTRBACB)
      If dbSeek((cAliTRBAC9)->AC9_CODOBJ)
      
         dbSelectArea("ACB")
         dbSetOrder(01) 
         If !dbSeek(cFilTrACB+(cAliTRBAC9)->AC9_CODOBJ)
            //Cria um novo AC9 com a nova filial
            RecLock("ACB",.T.)               
            For i := 1 To Fcount()
                pp := "ACB->"+ FieldName(i)
                vl := "(cAliTRBACB)->"+ FieldName(i)
	             &pp. := &vl. 
            Next i
            ACB->ACB_FILIAL := cFilTrACB
            ACB->(MsUnLock())
         EndIf 
         
      EndIf     
   EndIf  
   dbSelectArea(cAliTRBAC9)
   dbSkip()
End
Return .T.            

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A550PNEUS ³ Autor ³ Ricardo Dal Ponte     ³ Data ³23/10/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Transferencia de pneus                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A550PNEUS(cCODBTRANF)
Local i, nn

dbSelectArea(cAliTRBTQS)
ZAP

//CRIA ARQUIVO TEMPORARIO COM OS DADOS DA FILIAL DE ORIGEM
dbSelectArea("TQS")
dbSetOrder(1)
If dbSeek(xFilial("TQS")+cCODBTRANF)
   
   // Faz uma copia do TQS
   dbSelectArea(cAliTRBTQS)
   RecLock(cAliTRBTQS,.T.)
   For i := 1 TO FCOUNT()
       pp := "TQS->"+ FieldName(i)
       vl := "(cAliTRBTQS)->"+ FieldName(i)
	    &vl. := &pp. 
   Next i
	MsUnLock(cAliTRBTQS)
	
	If lTQVTable
	   // Faz uma copia do TQV
	   dbSelectArea("TQV")
	   dbSetOrder(01)
	   dbSeek(xFilial("TQV")+cCODBTRANF)
	   While TQV->(!Eof()) .And. TQV->TQV_FILIAL == xFILIAL("TQV") .And. TQV->TQV_CODBEM == cCODBTRANF
	      dbSelectArea(cAliTRBTQV)
	      RecLock(cAliTRBTQV,.T.)
	      For i := 1 TO FCOUNT()
	          pp := "TQV->"+ FieldName(i)
	          vl := "(cAliTRBTQV)->"+ FieldName(i)
	   	    &vl. := &pp. 
	      Next i
	   	MsUnLock(cAliTRBTQV)
	   	dbSelectArea("TQV")
	   	TQV->(dbSkip())
	   EndDo
	EndIf
   
   If lTQZTable
	   // Faz uma copia do TQZ
	   dbSelectArea("TQZ")
	   dbSetOrder(01)
	   dbSeek(xFilial("TQZ")+cCODBTRANF)
	   While TQZ->(!Eof()) .And. TQZ->TQZ_FILIAL == xFILIAL("TQZ") .And. TQZ->TQZ_CODBEM == cCODBTRANF
	      dbSelectArea(cAliTRBTQZ)
	      RecLock(cAliTRBTQZ,.T.)
	      For i := 1 TO FCOUNT()
	          pp := "TQZ->"+ FieldName(i)
	          vl := "(cAliTRBTQZ)->"+ FieldName(i)
	   	    &vl. := &pp. 
	      Next i
	   	MsUnLock(cAliTRBTQZ)
	   	dbSelectArea("TQZ")
	   	TQZ->(dbSkip())
	   EndDo
   EndIf
   
EndIf

//CRIA NOVOS REGISTROS NA FILIAL DE DESTINO - TQS
dbSelectArea(cAliTRBTQS)
dbGotop()        
While !Eof()
   
   dbSelectArea("TQS")   
   If !dbSeek(cFilTrTQS+(cAliTRBTQS)->TQS_CODBEM)
     
      //Cria um novo TQS com a nova filial
      RecLock("TQS",.T.) 
      For i := 1 TO FCOUNT()
         
         nn := FieldName(i) 
         pp := "TQS->"+ FieldName(i)
         vl := "(cAliTRBTQS)->"+ FieldName(i)
	      
	      If nn == "TQS_DESENH" 
            If !lTQUexclus 
               &pp. := &vl.
            EndIf
         ElseIf nn == "TQS_POSIC" 
            If !lTPSexclus 
               &pp. := &vl.
            EndIf 
         Else 
            &pp. := &vl.
         EndIf    
      Next i
      TQS->TQS_FILIAL := cFilTrTQS
      TQS->(MsUnLock())
      
   Else
      RecLock("TQS",.F.)
      For i := 1 TO FCOUNT()
         
         nn := FieldName(i)
         pp := "TQS->"+ FieldName(i)
         vl := "(cAliTRBTQS)->"+ FieldName(i)
	      
	      If nn == "TQS_DESENH" 
            If !lTQUexclus 
               &pp. := &vl.
            Else
               TQS->TQS_DESENH := " "
            EndIf
         ElseIf nn == "TQS_POSIC" 
            If !lTPSexclus 
               &pp. := &vl.
            Else
               TQS->TQS_POSIC := " "
            EndIf 
         ElseIf nn <> "TQS_FILIAL"   
            &pp. := &vl.
         EndIf    
      Next i
      TQS->(MsUnLock())
   EndIf 
   dbSelectArea(cAliTRBTQS)
   dbSkip()
End

If lTQVTable
	//CRIA NOVOS REGISTROS NA FILIAL DE DESTINO - TQV
	dbSelectArea(cAliTRBTQV)
	dbGotop()        
	While !Eof()
	   
	   dbSelectArea("TQV")   
	   dbSetOrder(01)
	   If !dbSeek(cFilTrTQV+(cAliTRBTQV)->TQV_CODBEM+DTOS((cAliTRBTQV)->TQV_DTMEDI)+(cAliTRBTQV)->TQV_HRMEDI+(cAliTRBTQV)->TQV_BANDA)
	     
	      //Cria um novo TQV com a nova filial
	      RecLock("TQV",.T.) 
	      For i := 1 TO FCOUNT()
	         
	         nn := FieldName(i) 
	         pp := "TQV->"+ FieldName(i)
	         vl := "(cAliTRBTQV)->"+ FieldName(i)
            &pp. := &vl.
            
	      Next i
	      TQV->TQV_FILIAL := cFilTrTQV
	      TQV->(MsUnLock())
	      
	   Else
	      RecLock("TQV",.F.)
	      For i := 1 TO FCOUNT()
	         
	         nn := FieldName(i)
	         pp := "TQV->"+ FieldName(i)
	         vl := "(cAliTRBTQV)->"+ FieldName(i)
		      
				If nn <> "TQV_FILIAL"
	            &pp. := &vl.
	         EndIf
	      Next i
	      TQV->(MsUnLock())
	   EndIf
	   dbSelectArea(cAliTRBTQV)
	   dbSkip()
	End
EndIf

If lTQZTable
	//CRIA NOVOS REGISTROS NA FILIAL DE DESTINO - TQZ
	dbSelectArea(cAliTRBTQZ)
	dbGotop()        
	While !Eof()
	   
	   dbSelectArea("TQZ")
	   dbSetOrder(01)
	   If !dbSeek(cFilTrTQZ+(cAliTRBTQZ)->TQZ_CODBEM+DTOS((cAliTRBTQZ)->TQZ_DTSTAT)+(cAliTRBTQZ)->TQZ_HRSTAT+(cAliTRBTQZ)->TQZ_STATUS)
	     
	      //Cria um novo TQZ com a nova filial
	      RecLock("TQZ",.T.) 
	      For i := 1 TO FCOUNT()
	         
	         nn := FieldName(i) 
	         pp := "TQZ->"+ FieldName(i)
	         vl := "(cAliTRBTQZ)->"+ FieldName(i)
	         &pp. := &vl.
	 
	      Next i
	      TQZ->TQZ_FILIAL := cFilTrTQZ
	      TQZ->(MsUnLock())
	      
	   Else
	      RecLock("TQZ",.F.)
	      For i := 1 TO FCOUNT()
	         
	         nn := FieldName(i)
	         pp := "TQZ->"+ FieldName(i)
	         vl := "(cAliTRBTQZ)->"+ FieldName(i)
		      
	         If nn <> "TQZ_FILIAL"
	            &pp. := &vl.
	         EndIf
	      Next i
	      TQZ->(MsUnLock())
	   EndIf
	   dbSelectArea(cAliTRBTQZ)
	   dbSkip()
	End
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A550ST9T  ³ Autor ³ Ricardo Dal Ponte     ³ Data ³26/12/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Validacao ST9 - BEM                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A550ST9T()
 
Local zz := 0 

Private lBemAtivo := GetMv("MV_NGMNTAT") $ "1#3"

dbSelectArea("ST9")
dbSetOrder(01)
If dbSeek(xFilial("ST9")+M->TQ2_CODBEM) .And. lBemAtivo

   //Validação comentada pois o processo é realizado corretamente, não gravando em "branco" na filial Destino.
	//VALIDACAO DO CODIGO DO IMOBILIZADO
//	If lSN1exclus .And. !Empty(ST9->T9_CODIMOB) .And. !lAtfExecAuto
//		A550GLOG(STR0107+" "+ Alltrim(ST9->T9_CODIMOB) + " "+STR0108, STR0059, M->TQ2_FILORI,M->TQ2_FILDES, lSN1exclus)   //"SN1/SN3 - CODIGO IMOBILIZADO"###"TABELA NAO COMPART.,CODIGO SERA GRAV. EM BRANCO NA FILIAL DEST."###"ST9 - BEM"
//		A550GLOG("","","","","")
//	EndIf
   
   //VALIDACAO DO CODIGO DO RECURSO/FERRAMENTA
   If !Empty(ST9->T9_RECFERR)
      If ST9->T9_FERRAME == "F" //Ferramenta
         If lSH4exclus 
            A550GLOG(STR0109+" "+ Alltrim(ST9->T9_RECFERR) + " "+STR0108, STR0059, M->TQ2_FILORI,M->TQ2_FILDES, lSH4exclus)   //"SH4 - CODIGO FERRAMENTA"###"TABELA NAO COMPART.,CODIGO SERA GRAV. EM BRANCO NA FILIAL DEST."###"ST9 - BEM"
            A550GLOG("","","","","")
         EndIf         
      Else                      //Recurso  
         If lSH1exclus 
            A550GLOG(STR0110+" "+ Alltrim(ST9->T9_RECFERR) + " "+STR0108, STR0059, M->TQ2_FILORI,M->TQ2_FILDES, lSH1exclus)   //"SH1 - CODIGO RECURSO"###"TABELA NAO COMPART.,CODIGO SERA GRAV. EM BRANCO NA FILIAL DEST."###"ST9 - BEM"
            A550GLOG("","","","","")
         EndIf 
      EndIf         
   EndIf   
   
   
   //VALIDACAO DO CODIGO DO FORNECEDOR
   If lSA2exclus .And. !Empty(ST9->T9_FORNECE)
      A550GLOG(STR0112+" "+ Alltrim(ST9->T9_FORNECE) + " "+STR0108, STR0059, M->TQ2_FILORI,M->TQ2_FILDES, lSA2exclus)   //"SA2 - CODIGO FORNECEDOR"###"TABELA NAO COMPART.,CODIGO SERA GRAV. EM BRANCO NA FILIAL DEST."###"ST9 - BEM"
      A550GLOG("","","","","")
   EndIf
                                         
   //VALIDACAO DO CODIGO DO FABRICANTE
   If lST7exclus .And. !Empty(ST9->T9_FABRICA)
      A550GLOG(STR0113+" "+ Alltrim(ST9->T9_FABRICA) + " "+STR0108, STR0059, M->TQ2_FILORI,M->TQ2_FILDES, lST7exclus)   //"ST7 - CODIGO FABRICANTE"###"TABELA NAO COMPART.,CODIGO SERA GRAV. EM BRANCO NA FILIAL DEST."###"ST9 - BEM"
      A550GLOG("","","","","")
   EndIf
                                            
   //VALIDACAO DO CODIGO DO ESTOQUE
   If lSB1exclus .And. !Empty(ST9->T9_CODESTO)
      A550GLOG(STR0114+" "+ Alltrim(ST9->T9_CODESTO) + " "+STR0108, STR0059, M->TQ2_FILORI,M->TQ2_FILDES, lSB1exclus)   //"SB1 - CODIGO ESTOQUE"###"TABELA NAO COMPART.,CODIGO SERA GRAV. EM BRANCO NA FILIAL DEST."###"ST9 - BEM"
      A550GLOG("","","","","")
   EndIf
  
   //VALIDACAO DO CODIGO DO CLIENTE
   If lSA1exclus .And. !Empty(ST9->T9_CLIENTE)
      A550GLOG(STR0115+" "+ Alltrim(ST9->T9_CLIENTE) + " "+STR0108, STR0059, M->TQ2_FILORI,M->TQ2_FILDES, lSA1exclus)   //"SA1 - CODIGO CLIENTE"###"TABELA NAO COMPART.,CODIGO SERA GRAV. EM BRANCO NA FILIAL DEST."###"ST9 - BEM"
      A550GLOG("","","","","")
   EndIf
   
   //VALIDACAO DO CODIGO DO MOTIVO
   If lTPJexclus .And. !Empty(ST9->T9_MTBAIXA)
      A550GLOG(STR0116+" "+ Alltrim(ST9->T9_MTBAIXA) + " "+STR0108, STR0059, M->TQ2_FILORI,M->TQ2_FILDES, lTPJexclus)   //"TPJ - CODIGO MOTIVO"###"TABELA NAO COMPART.,CODIGO SERA GRAV. EM BRANCO NA FILIAL DEST."###"ST9 - BEM"
      A550GLOG("","","","","")
   EndIf
	
		
   //VALIDACAO DOS CAMPOS DE FROTAS
   If lFROInt  
      If lTQRexclus .And. !Empty(ST9->T9_TIPMOD)
         A550GLOG(STR0117+" "+ Alltrim(ST9->T9_TIPMOD) + " "+STR0108, STR0059, M->TQ2_FILORI,M->TQ2_FILDES, lTQRexclus)   //"TQR - TIPO MODELOS"###"TABELA NAO COMPART.,CODIGO SERA GRAV. EM BRANCO NA FILIAL DEST."###"ST9 - BEM"
         A550GLOG("","","","","")
      EndIf
      
      If lTQYexclus .And. !Empty(ST9->T9_STATUS)
         A550GLOG(STR0118+" "+ Alltrim(ST9->T9_STATUS) + " "+STR0108, STR0059, M->TQ2_FILORI,M->TQ2_FILDES, lTQYexclus)   //"TQY - STATUS"###"TABELA NAO COMPART.,CODIGO SERA GRAV. EM BRANCO NA FILIAL DEST."###"ST9 - BEM"
         A550GLOG("","","","","")
      EndIf
                 
      If lM7SX5exclus .And. !Empty(ST9->T9_CORVEI)
         A550GLOG(STR0119+" "+ Alltrim(ST9->T9_CORVEI) + " "+STR0108, STR0059, M->TQ2_FILORI,M->TQ2_FILDES, lM7SX5exclus)   //"M7(SX5) - COR VEICULO"###"TABELA NAO COMPART.,CODIGO SERA GRAV. EM BRANCO NA FILIAL DEST."###"ST9 - BEM"
         A550GLOG("","","","","")
      EndIf
       
      If l12SX5exclus .And. !Empty(ST9->T9_UFEMPLA)
         A550GLOG(STR0120+" "+ Alltrim(ST9->T9_UFEMPLA) + " "+STR0108, STR0059, M->TQ2_FILORI,M->TQ2_FILDES, l12SX5exclus)   //"12(SX5) - UNID.FEDERAT."###"TABELA NAO COMPART.,CODIGO SERA GRAV. EM BRANCO NA FILIAL DEST."###"ST9 - BEM"
         A550GLOG("","","","","")
      EndIf
               
      If lDA3exclus .And. !Empty(ST9->T9_CODTMS)
         A550GLOG(STR0121+" "+ Alltrim(ST9->T9_CODTMS) + " "+STR0108, STR0059, M->TQ2_FILORI,M->TQ2_FILDES, lDA3exclus)   //"DA3 - VEICULOS"###"TABELA NAO COMPART.,CODIGO SERA GRAV. EM BRANCO NA FILIAL DEST."###"ST9 - BEM"
         A550GLOG("","","","","")
      EndIf
      
      If lDUTexclus .And. !Empty(ST9->T9_TIPVEI)
         A550GLOG(STR0122+" "+ Alltrim(ST9->T9_TIPVEI) + " "+STR0108, STR0059,M->TQ2_FILORI,M->TQ2_FILDES, lDUTexclus)   //"DUT - TIPO VEIC."###"TABELA NAO COMPART.,CODIGO SERA GRAV. EM BRANCO NA FILIAL DEST."###"ST9 - BEM"
         A550GLOG("","","","","")
      EndIf     
      //Carrega Filial de Origem do TS3
      If !Empty(ST9->T9_PLACA)
			dbSelectArea("TS3")
			cFilOriTS3 := A525FILIAL(ST9->T9_PLACA)
      EndIf
		
      //Carrega Filial de Origem do TSJ
      If !Empty(ST9->T9_PLACA)
			dbSelectArea("TSJ")
			cFilOriTSJ := A755FILIAL(ST9->T9_PLACA)
      EndIf
   EndIf
EndIf
    
//Valida os componentes da Estrutura 
For zz := 1 To Len(aBEMTRA)
    dbSelectArea("ST9")
    dbSetOrder(01)
    If dbSeek(xFilial("ST9")+aBEMTRA[zz])

       //Validação comentada pois o processo é realizado corretamente, não gravando em "branco" na filial Destino.
		//VALIDACAO DO CODIGO DO IMOBILIZADO
//		If lSN1exclus .And. !Empty(ST9->T9_CODIMOB)
//			A550GLOG(STR0107+" "+ Alltrim(ST9->T9_CODIMOB) + " "+STR0123+Alltrim(aBEMTRA[zz]), STR0059, M->TQ2_FILORI,M->TQ2_FILDES, lSN1exclus)   //"SN1/SN3 - CODIGO IMOBILIZADO"###"TABELA NAO COMPART.,COD.SERA GRAV. EM BRANCO FILIAL DEST. PARA COMP: "###"ST9 - BEM"
//			A550GLOG("","","","","")
//		EndIf
   
       //VALIDACAO DO CODIGO DO RECURSO/FERRAMENTA
       If !Empty(ST9->T9_RECFERR)
          If ST9->T9_FERRAME == "F" //Ferramenta
             If lSH4exclus 
                A550GLOG(STR0109+" "+ Alltrim(ST9->T9_RECFERR) + " "+STR0123+Alltrim(aBEMTRA[zz]), STR0059,M->TQ2_FILORI,M->TQ2_FILDES, lSH4exclus)   //"SH4 - CODIGO FERRAMENTA"###"TABELA NAO COMPART.,COD.SERA GRAV. EM BRANCO FILIAL DEST. PARA COMP: "###"ST9 - BEM"
                A550GLOG("","","","","")
             EndIf         
          Else                      //Recurso  
             If lSH1exclus 
                A550GLOG(STR0110+" "+ Alltrim(ST9->T9_RECFERR) + " "+STR0123+Alltrim(aBEMTRA[zz]), STR0059, M->TQ2_FILORI,M->TQ2_FILDES, lSH1exclus)   //"SH1 - CODIGO RECURSO"###"TABELA NAO COMPART.,COD.SERA GRAV. EM BRANCO FILIAL DEST. PARA COMP: "###"ST9 - BEM"
                A550GLOG("","","","","")
             EndIf 
          EndIf         
       EndIf   
   
	   
	    //VALIDACAO DO CODIGO DO FORNECEDOR
	    If lSA2exclus .And. !Empty(ST9->T9_FORNECE)
	       A550GLOG(STR0112+" "+ Alltrim(ST9->T9_FORNECE) + " "+STR0123+Alltrim(aBEMTRA[zz]), STR0059, M->TQ2_FILORI,M->TQ2_FILDES, lSA2exclus)   //"SA2 - CODIGO FORNECEDOR"###"TABELA NAO COMPART.,COD.SERA GRAV. EM BRANCO FILIAL DEST. PARA COMP: "###"ST9 - BEM"
	       A550GLOG("","","","","")
	    EndIf
	                                         
	    //VALIDACAO DO CODIGO DO FABRICANTE
	    If lST7exclus .And. !Empty(ST9->T9_FABRICA)
	       A550GLOG(STR0113+" "+ Alltrim(ST9->T9_FABRICA) + " "+STR0123+Alltrim(aBEMTRA[zz]), STR0059, M->TQ2_FILORI,M->TQ2_FILDES, lST7exclus)   //"ST7 - CODIGO FABRICANTE"###"TABELA NAO COMPART.,COD.SERA GRAV. EM BRANCO FILIAL DEST. PARA COMP: "###"ST9 - BEM"
	       A550GLOG("","","","","")
	    EndIf
	                                            
	    //VALIDACAO DO CODIGO DO ESTOQUE
	    If lSB1exclus .And. !Empty(ST9->T9_CODESTO)
	       A550GLOG(STR0114+" "+ Alltrim(ST9->T9_CODESTO) + " "+STR0123+Alltrim(aBEMTRA[zz]), STR0059, M->TQ2_FILORI,M->TQ2_FILDES, lSB1exclus)   //"SB1 - CODIGO ESTOQUE"###"TABELA NAO COMPART.,COD.SERA GRAV. EM BRANCO FILIAL DEST. PARA COMP: "###"ST9 - BEM"
	       A550GLOG("","","","","")
	    EndIf
	  
	    //VALIDACAO DO CODIGO DO CLIENTE
	    If lSA1exclus .And. !Empty(ST9->T9_CLIENTE)
	       A550GLOG(STR0115+" "+ Alltrim(ST9->T9_CLIENTE) + " "+STR0123+Alltrim(aBEMTRA[zz]), STR0059, M->TQ2_FILORI,M->TQ2_FILDES, lSA1exclus)   //"SA1 - CODIGO CLIENTE"###"TABELA NAO COMPART.,COD.SERA GRAV. EM BRANCO FILIAL DEST. PARA COMP: "###"ST9 - BEM"
	       A550GLOG("","","","","")
	    EndIf
	   
	    //VALIDACAO DO CODIGO DO MOTIVO
	    If lTPJexclus .And. !Empty(ST9->T9_MTBAIXA)
	       A550GLOG(STR0116+" "+ Alltrim(ST9->T9_MTBAIXA) + " "+STR0123+Alltrim(aBEMTRA[zz]), STR0059, M->TQ2_FILORI,M->TQ2_FILDES, lTPJexclus)   //"TPJ - CODIGO MOTIVO"###"TABELA NAO COMPART.,COD.SERA GRAV. EM BRANCO FILIAL DEST. PARA COMP: "###"ST9 - BEM"
	       A550GLOG("","","","","")
	    EndIf 
	        
	    //VALIDACAO DOS CAMPOS DE FROTAS
	    If lFROInt  
	       If lTQRexclus .And. !Empty(ST9->T9_TIPMOD)
	          A550GLOG(STR0117+" "+ Alltrim(ST9->T9_TIPMOD) + " "+STR0123+Alltrim(aBEMTRA[zz]), STR0059, M->TQ2_FILORI,M->TQ2_FILDES, lTQRexclus)   //"TQR - TIPO MODELOS"###"TABELA NAO COMPART.,COD.SERA GRAV. EM BRANCO FILIAL DEST. PARA COMP: "###"ST9 - BEM"
	          A550GLOG("","","","","")
	       EndIf
	      
	       If lTQYexclus .And. !Empty(ST9->T9_STATUS)
	          A550GLOG(STR0118+" "+ Alltrim(ST9->T9_STATUS) + " "+STR0123+Alltrim(aBEMTRA[zz]), STR0059, M->TQ2_FILORI,M->TQ2_FILDES, lTQYexclus)   //"TQY - STATUS"###"TABELA NAO COMPART.,COD.SERA GRAV. EM BRANCO FILIAL DEST. PARA COMP: "###"ST9 - BEM"
	          A550GLOG("","","","","")
	       EndIf
          
	       If lM7SX5exclus .And. !Empty(ST9->T9_CORVEI)
	          A550GLOG(STR0119+" "+ Alltrim(ST9->T9_CORVEI) + " "+STR0123+Alltrim(aBEMTRA[zz]), STR0059, M->TQ2_FILORI,M->TQ2_FILDES, lM7SX5exclus)   //"M7(SX5) - COR VEICULO"###"TABELA NAO COMPART.,COD.SERA GRAV. EM BRANCO FILIAL DEST. PARA COMP: "###"ST9 - BEM"
	          A550GLOG("","","","","")
	       EndIf
	       
	       If l12SX5exclus .And. !Empty(ST9->T9_UFEMPLA)
	          A550GLOG(STR0120+" "+ Alltrim(ST9->T9_UFEMPLA) + " "+STR0123+Alltrim(aBEMTRA[zz]), STR0059, M->TQ2_FILORI,M->TQ2_FILDES, l12SX5exclus)   //"12(SX5) - UNID.FEDERAT."###"TABELA NAO COMPART.,COD.SERA GRAV. EM BRANCO FILIAL DEST. PARA COMP: "###"ST9 - BEM"
	          A550GLOG("","","","","")
	       EndIf
	               
	       If lDA3exclus .And. !Empty(ST9->T9_CODTMS)
	          A550GLOG(STR0121+" "+ Alltrim(ST9->T9_CODTMS) + " "+STR0123+Alltrim(aBEMTRA[zz]), STR0059, M->TQ2_FILORI,M->TQ2_FILDES, lDA3exclus)   //"DA3 - VEICULOS"###"TABELA NAO COMPART.,COD.SERA GRAV. EM BRANCO FILIAL DEST. PARA COMP: "###"ST9 - BEM"
	          A550GLOG("","","","","")
	       EndIf
	      
	       If lDUTexclus .And. !Empty(ST9->T9_TIPVEI)
	          A550GLOG(STR0122+" "+ Alltrim(ST9->T9_TIPVEI) + " "+STR0123+Alltrim(aBEMTRA[zz]), STR0059, M->TQ2_FILORI,M->TQ2_FILDES, lDUTexclus)   //"DUT - TIPO VEIC."###"TABELA NAO COMPART.,COD.SERA GRAV. EM BRANCO FILIAL DEST. PARA COMP: "###"ST9 - BEM"
	          A550GLOG("","","","","")
	       EndIf     
	    EndIf    
    EndIf      
Next zz

Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A550STCT  ³ Autor ³ Ricardo Dal Ponte     ³ Data ³26/12/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Validacao STC - ESTRUTURA                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A550STCT()

Local zz := 0

If !lTPSexclus .And. !lSHBexclus  
   Return .T.
EndIf 

//Valida os componentes da Estrutura 
For zz := 1 To Len(aBEMTRA)
    dbSelectArea("STC")
    dbSetOrder(3)
    If dbSeek(xFilial("STC")+aBEMTRA[zz])
    
       If lTPSexclus .And. !Empty(STC->TC_LOCALIZ)
	       A550GLOG(STR0124+" "+ Alltrim(STC->TC_LOCALIZ) + " "+STR0123+Alltrim(aBEMTRA[zz]), STR0125, M->TQ2_FILORI, M->TQ2_FILDES, lTPSexclus)   //"TPS - COD.LOCALIZ."###"TABELA NAO COMPART.,COD.SERA GRAV. EM BRANCO FILIAL DEST. PARA COMP: "###"STC - ESTRUTURA"
	       A550GLOG("","","","","")
	    EndIf  
	        
    EndIf 
Next zz

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A550STFT  ³ Autor ³ Ricardo Dal Ponte     ³ Data ³26/12/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Validacao STF - MANUTENCAO                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A550STFT()  

Local zz := 0        

If !lQDHexclus
   Return .T.
EndIf 

dbSelectArea("STF")
dbSetOrder(1)
dbSeek(xFilial("STF")+M->TQ2_CODBEM)
While !Eof() .And. STF->TF_FILIAL == xFilial("STF") .And. STF->TF_CODBEM == M->TQ2_CODBEM

   //VALIDACAO DO DOCUMENTO
   If lQDHexclus .And. !Empty(STF->TF_DOCTO)
      A550GLOG(STR0127+" "+ Alltrim(STF->TF_DOCTO) + " "+STR0108, STR0128, M->TQ2_FILORI, M->TQ2_FILDES, lQDHexclus)   //"QDH - COD.PROCED."###"TABELA NAO COMPART.,CODIGO SERA GRAV. EM BRANCO NA FILIAL DEST."###"STF - MANUTENCAO"
      A550GLOG("","","","","")
   EndIf
   dbSkip()
   
End

//Valida os componentes da Estrutura 
For zz := 1 To Len(aBEMTRA)
     
    dbSelectArea("STF")
    dbSetOrder(1)
    dbSeek(xFilial("STF")+aBEMTRA[zz])
    While !Eof() .And. STF->TF_FILIAL == xFilial("STF") .And. STF->TF_CODBEM == aBEMTRA[zz]

       //VALIDACAO DO DOCUMENTO
       If lQDHexclus .And. !Empty(STF->TF_DOCTO)
          A550GLOG(STR0127+" "+ Alltrim(STF->TF_DOCTO) + " "+STR0123+Alltrim(aBEMTRA[zz]), STR0128, M->TQ2_FILORI, M->TQ2_FILDES, lQDHexclus)   //"QDH - COD.PROCED."###"TABELA NAO COMPART.,COD.SERA GRAV. EM BRANCO FILIAL DEST. PARA COMP: "###"STF - MANUTENCAO"
          A550GLOG("","","","","")
       EndIf
       dbSkip()
    End 
    
Next zz
     
Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A550ST5T  ³ Autor ³ Ricardo Dal Ponte     ³ Data ³26/12/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Validacao ST5 - TAREFAS DA MANUTENCAO                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A550ST5T()

Local zz := 0      

If !lQDHexclus
   Return .T. 
EndIf

dbSelectArea("ST5")
dbSetOrder(1)
dbSeek(xFilial("ST5")+M->TQ2_CODBEM)
While !Eof() .And. ST5->T5_FILIAL == xFilial("ST5") .And. ST5->T5_CODBEM == M->TQ2_CODBEM

   //VALIDACAO DO DOCUMENTO
   If lQDHexclus .And. !Empty(ST5->T5_DOCTO)
      A550GLOG(STR0127+" "+ Alltrim(ST5->T5_DOCTO) + " "+STR0108, STR0129, M->TQ2_FILORI, M->TQ2_FILDES, lQDHexclus)   //"QDH - COD.PROCED."###"TABELA NAO COMPART.,CODIGO SERA GRAV. EM BRANCO NA FILIAL DEST."###"ST5 - TAREFAS"
      A550GLOG("","","","","")
   EndIf
   dbSkip()
   
End

//Valida os componentes da Estrutura 
For zz := 1 To Len(aBEMTRA)
     
    dbSelectArea("ST5")
    dbSetOrder(1)
    dbSeek(xFilial("ST5")+aBEMTRA[zz])
    While !Eof() .And. ST5->T5_FILIAL == xFilial("ST5") .And. ST5->T5_CODBEM == aBEMTRA[zz]

       //VALIDACAO DO DOCUMENTO
       If lQDHexclus .And. !Empty(ST5->T5_DOCTO)
          A550GLOG(STR0127+" "+ Alltrim(ST5->T5_DOCTO) + " "+STR0123+Alltrim(aBEMTRA[zz]), STR0129,M->TQ2_FILORI, M->TQ2_FILDES, lQDHexclus)   //"QDH - COD.PROCED."###"TABELA NAO COMPART.,COD.SERA GRAV. EM BRANCO FILIAL DEST. PARA COMP: "###"ST5 - TAREFAS"
          A550GLOG("","","","","")
       EndIf
       dbSkip()
    End 
    
Next zz

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A550STGT  ³ Autor ³ Ricardo Dal Ponte     ³ Data ³26/12/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Validacao STG - DETALHES DA MANUTENCAO                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A550STGT()
Local zz := 0
Local lCOMST1 := .F., lCOMST0 := .F., lCOMSB1 := .F., lCOMSH4 := .F., lCOMSA2 := .F.,lCOMSAH := .F.  

If !lST1exclus  .And.  !lST0exclus .And. !lSB1exclus .And. !lSAHexclus .And. !lSH4exclus .And. !lSA2exclus
   Return .T.
EndIf 

dbSelectArea("STG")
dbSetOrder(1)
dbSeek(xFilial("STG")+M->TQ2_CODBEM)
While !Eof() .And. STG->TG_FILIAL == xFilial("STG") .And. STG->TG_CODBEM == M->TQ2_CODBEM
    
   If lCOMST1 .And. lCOMST0 .And. lCOMSB1 .And. lCOMSH4 .And. lCOMSA2 .And. lCOMSAH
      Exit   
   EndIf 
      
   If !lCOMST1 .And. lST1exclus .And. STG->TG_TIPOREG == "M" //Mao de obra 
      lCOMST1 := .T.
      A550GLOG(STR0130, STR0131, M->TQ2_FILORI, M->TQ2_FILDES, lST1exclus)   //"ST1 - FUNCION.-TABELA N/ COMPART.,NAO SERA GRAV.INSUMO MAO OBRA NA FILIAL DEST., MANUT. FICARA INATIVA."###"STG - INSUMOS."
      A550GLOG("","","","","")
   EndIf 
   
   If !lCOMST0 .And. lST0exclus .And. STG->TG_TIPOREG == "E" //Especialidade 
      lCOMST0 := .T.
      A550GLOG(STR0132, STR0131, M->TQ2_FILORI, M->TQ2_FILDES, lST0exclus)   //"ST0 - ESPECIAL.-TABELA N/ COMPART.,NAO SERA GRAV.INSUMO ESPEC. NA FILIAL DEST., MANUT. FICARA INATIVA."###"STG - INSUMOS."
      A550GLOG("","","","","")
   EndIf  
  
   If STG->TG_TIPOREG == "P" //Produto 
      If !lCOMSB1 .And. lSB1exclus 
         lCOMSB1 := .T.
         A550GLOG(STR0133, STR0131, M->TQ2_FILORI, M->TQ2_FILDES, lSB1exclus)   //"SB1 - PRODUTO-TABELA N/ COMPART.,NAO SERA GRAV.INSUMO PRODUTO NA FILIAL DEST., MANUT. FICARA INATIVA."###"STG - INSUMOS."
         A550GLOG("","","","","")
      EndIf   
      
      If !lCOMSAH .And. lSAHexclus 
         lCOMSAH := .T.
         A550GLOG(STR0134, STR0131, M->TQ2_FILORI, M->TQ2_FILDES, lSAHexclus)   //"SAH - UNIDADE MED.-TABELA N/ COMPART.,NAO SERA GRAV.INSUMO PRODUTO NA FILIAL DEST., MANUT. FICARA INATIVA."###"STG - INSUMOS."
         A550GLOG("","","","","")
      EndIf              
   EndIf  
   
   If !lCOMSH4 .And. lSH4exclus .And. STG->TG_TIPOREG == "F" //Ferramenta
      lCOMSH4 := .T.
      A550GLOG(STR0135, STR0131, M->TQ2_FILORI, M->TQ2_FILDES, lSH4exclus)   //"SH4 - FERRAMENTA-TABELA N/ COMPART.,NAO SERA GRAV.INSUMO FERRAM. NA FILIAL DEST., MANUT. FICARA INATIVA."###"STG - INSUMOS."
      A550GLOG("","","","","")
   EndIf  
   
   If !lCOMSA2 .And. lSA2exclus .And. STG->TG_TIPOREG == "T" //Terceiros
      lCOMSA2 := .T.
      A550GLOG(STR0136, STR0131, M->TQ2_FILORI, M->TQ2_FILDES, lSA2exclus)   //"SA2 - FORNECEDORES-TABELA N/ COMPART.,NAO SERA GRAV.INSUMO TERC. NA FILIAL DEST., MANUT. FICARA INATIVA."###"STG - INSUMOS."
      A550GLOG("","","","","")
   EndIf  
     
   dbSkip()
End 

//Valida os componentes da Estrutura 
For zz := 1 To Len(aBEMTRA)  
   
   If lCOMST1 .And. lCOMST0 .And. lCOMSB1 .And. lCOMSH4 .And. lCOMSA2 .And. lCOMSAH
      Exit   
   EndIf 
      
   dbSelectArea("STG")
   dbSetOrder(1)
   dbSeek(xFilial("STG")+aBEMTRA[zz])
   While !Eof() .And. STG->TG_FILIAL == xFilial("STG") .And. STG->TG_CODBEM == aBEMTRA[zz]
    
      If lCOMST1 .And. lCOMST0 .And. lCOMSB1 .And. lCOMSH4 .And. lCOMSA2 .And. lCOMSAH
         Exit   
      EndIf 
      
      If !lCOMST1 .And. lST1exclus .And. STG->TG_TIPOREG == "M" //Mao de obra 
         lCOMST1 := .T.
         A550GLOG(STR0130, STR0131, M->TQ2_FILORI, M->TQ2_FILDES, lST1exclus)   //"ST1 - FUNCION.-TABELA N/ COMPART.,NAO SERA GRAV.INSUMO MAO OBRA NA FILIAL DEST., MANUT. FICARA INATIVA."###"STG - INSUMOS."
         A550GLOG("","","","","")
      EndIf 
   
      If !lCOMST0 .And. lST0exclus .And. STG->TG_TIPOREG == "E" //Especialidade 
	      lCOMST0 := .T.
	      A550GLOG(STR0132, STR0131, M->TQ2_FILORI, M->TQ2_FILDES, lST0exclus)   //"ST0 - ESPECIAL.-TABELA N/ COMPART.,NAO SERA GRAV.INSUMO ESPEC. NA FILIAL DEST., MANUT. FICARA INATIVA."###"STG - INSUMOS."
	      A550GLOG("","","","","")
	   EndIf  
	  
	   If STG->TG_TIPOREG == "P" //Produto 
	      If !lCOMSB1 .And. lSB1exclus 
	         lCOMSB1 := .T.
	         A550GLOG(STR0133, STR0131, M->TQ2_FILORI, M->TQ2_FILDES, lSB1exclus)   //"SB1 - PRODUTO-TABELA N/ COMPART.,NAO SERA GRAV.INSUMO PRODUTO NA FILIAL DEST., MANUT. FICARA INATIVA."###"STG - INSUMOS."
	         A550GLOG("","","","","")
	      EndIf   
	      
	      If !lCOMSAH .And. lSAHexclus 
	         lCOMSAH := .T.
	         A550GLOG(STR0134, STR0131, M->TQ2_FILORI, M->TQ2_FILDES, lSAHexclus)   //"SAH - UNIDADE MED.-TABELA N/ COMPART.,NAO SERA GRAV.INSUMO PRODUTO NA FILIAL DEST., MANUT. FICARA INATIVA."###"STG - INSUMOS."
	         A550GLOG("","","","","")
	      EndIf        
	   EndIf  
	   
	   If !lCOMSH4 .And. lSH4exclus .And. STG->TG_TIPOREG == "F" //Ferramenta
	      lCOMSH4 := .T.
	      A550GLOG(STR0135, STR0131, M->TQ2_FILORI, M->TQ2_FILDES, lSH4exclus)   //"SH4 - FERRAMENTA-TABELA N/ COMPART.,NAO SERA GRAV.INSUMO FERRAM. NA FILIAL DEST., MANUT. FICARA INATIVA."###"STG - INSUMOS."
	      A550GLOG("","","","","")
	   EndIf  
	   
	   If !lCOMSA2 .And. lSA2exclus .And. STG->TG_TIPOREG == "T" //Terceiros
	      lCOMSA2 := .T.
	      A550GLOG(STR0137, STR0131, M->TQ2_FILORI, M->TQ2_FILDES, lSA2exclus)   //"SA2 - FORNECEDORES-TABELA NAO COMPART.,NAO SERA GRAV.INSUMO TERC. NA FILIAL DEST., MANUT. FICARA INATIVA."###"STG - INSUMOS."
	      A550GLOG("","","","","")
	   EndIf 
	   dbSelectArea("STG") 
	   dbSkip()
   End 
Next zz  

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A550STHT  ³ Autor ³ Ricardo Dal Ponte     ³ Data ³26/12/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Validacao STH - ETAPAS DA MANUTENCAO                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A550STHT()

Local lCOMPTPA := .F.  
Local zz := 0  

If !lTPAexclus .And. !lQDHexclus
   Return .T. 
EndIf 

dbSelectArea("STH")
dbSetOrder(1)
If dbSeek(xFilial("STH")+M->TQ2_CODBEM)
   
   If lTPAexclus 
      lCOMPTPA := .T.
      A550GLOG(STR0138, STR0139, M->TQ2_FILORI, M->TQ2_FILDES,lTPAexclus)   //"TPA/TPC - ETAPAS GENEN. - TABELA NAO COMPART.,NAO SERA GRAV.ETAPAS NA FILIAL DEST.,MANUT. FICARA INATIVA."###"STH - ETAPAS."
      A550GLOG("","","","","")
   EndIf  
         
EndIf            
 
If !lTPAexclus .And. lQDHexclus .And. lDOCTSTH 
   dbSelectArea("STH")
   dbSetOrder(1)
   If dbSeek(xFilial("STH")+M->TQ2_CODBEM)
      While !Eof() .And. STH->TH_FILIAL == xFilial("STH") .And. STH->TH_CODBEM == M->TQ2_CODBEM
         If !Empty(STH->TH_DOCTO)
            A550GLOG(STR0127+" "+ Alltrim(STH->TH_DOCTO) + " "+STR0108, STR0140,M->TQ2_FILORI, M->TQ2_FILDES, lQDHexclus)   //"QDH - COD.PROCED."###"TABELA NAO COMPART.,CODIGO SERA GRAV. EM BRANCO NA FILIAL DEST."###"STH - ETAPAS"
            A550GLOG("","","","","")
         EndIf 
         dbSelectArea("STH")
         dbSkip()
      End
   EndIf    
EndIf 
 
//Valida os componentes da Estrutura 
For zz := 1 To Len(aBEMTRA)  
      
    If lTPAexclus .And. lCOMPTPA
       Exit
    EndIf
    
    dbSelectArea("STH")
    dbSetOrder(1)
    If dbSeek(xFilial("STH")+aBEMTRA[zz])
   
       If lTPAexclus 
          lCOMPTPA := .T.
          A550GLOG(STR0141, STR0139, M->TQ2_FILORI, M->TQ2_FILDES,lTPAexclus)   //"TPA/TPC - ETAPAS GENEN. - TABELA NAO COMPART.,NAO SERA GRAV.ETAPAS NA FILIAL DEST., MANUT. FICARA INATIVA."###"STH - ETAPAS."
          A550GLOG("","","","","")
       EndIf  
         
    EndIf     
    
    If !lTPAexclus .And. lQDHexclus .And. lDOCTSTH 
       dbSelectArea("STH")
       dbSetOrder(1)
       If dbSeek(xFilial("STH")+aBEMTRA[zz])
          While !Eof() .And. STH->TH_FILIAL == xFilial("STH") .And. STH->TH_CODBEM == aBEMTRA[zz]
             If !Empty(STH->TH_DOCTO)
                A550GLOG(STR0127+" "+ Alltrim(STH->TH_DOCTO) + " "+STR0108, STR0140, M->TQ2_FILORI, M->TQ2_FILDES, lQDHexclus)   //"QDH - COD.PROCED."###"TABELA NAO COMPART.,CODIGO SERA GRAV. EM BRANCO NA FILIAL DEST."###"STH - ETAPAS"
                A550GLOG("","","","","")
             EndIf 
             dbSelectArea("STH")
             dbSkip()
          End
       EndIf    
    EndIf 
Next zz                                                                           

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A550TP1T  ³ Autor ³ Ricardo Dal Ponte     ³ Data ³26/12/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Validacao TP1 - OPCOES DA ETAPA DA MANUTENCAO               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A550TP1T()
Local lCOMPTPA := .F.  
Local zz := 0

If !lTPAexclus .And. !lST9exclus
   Return .T. 
EndIf 

dbSelectArea("TP1")
dbSetOrder(1)
If dbSeek(xFilial("TP1")+M->TQ2_CODBEM)
   
   If lTPAexclus 
      lCOMPTPA := .T.
      A550GLOG(STR0142, STR0143, M->TQ2_FILORI, M->TQ2_FILDES,lTPAexclus)   //"TPA/TPC - ETAPAS GENEN. - TABELA NAO COMPART.,NAO SERA GRAV.OPCOES ETAPA NA FILIAL DEST., MANUT. FICARA INATIVA."###"TP1 - OPCOES ETAPA."
      A550GLOG("","","","","")
   EndIf  
         
EndIf 
           
If !lTPAexclus .And. lST9exclus
   dbSelectArea("TP1")
   dbSetOrder(1)
   If dbSeek(xFilial("TP1")+M->TQ2_CODBEM)
      While !Eof() .And. TP1->TP1_FILIAL == xFilial("TP1") .And. TP1->TP1_CODBEM == M->TQ2_CODBEM
         If !Empty(TP1->TP1_BEMIMN)
            dbSelectArea("ST9")
            dbSetOrder(1)
            If !dbSeek(cFilTrST9+TP1->TP1_BEMIMN)
               A550GLOG(STR0144+" "+ Alltrim(TP1->TP1_BEMIMN) + " "+STR0145, STR0143, M->TQ2_FILORI, M->TQ2_FILDES, lQDHexclus)   //"ST9 - COD.BEM MANUT."###"NAO ENCONTRADO,OPCAO DA ETAPA NAO SERA GRAVADA NA FILIAL DEST., MANUT. FICARA INATIVA."###"TP1 - OPCOES ETAPA."
               A550GLOG("","","","","")
            EndIf         
         EndIf 
         dbSelectArea("STH")
         dbSkip()
      End
   EndIf    
EndIf 
 
//Valida os componentes da Estrutura 
For zz := 1 To Len(aBEMTRA)  
      
    If lTPAexclus .And. lCOMPTPA
       Exit
    EndIf
    
    dbSelectArea("TP1")
    dbSetOrder(1)
    If dbSeek(xFilial("TP1")+aBEMTRA[zz])
       If lTPAexclus 
          lCOMPTPA := .T.
          A550GLOG(STR0142, STR0143, M->TQ2_FILORI, M->TQ2_FILDES,lTPAexclus)   //"TPA/TPC - ETAPAS GENEN. - TABELA NAO COMPART.,NAO SERA GRAV.OPCOES ETAPA NA FILIAL DEST., MANUT. FICARA INATIVA."###"TP1 - OPCOES ETAPA."
          A550GLOG("","","","","")
       EndIf           
    EndIf     
    
    If !lTPAexclus .And. lST9exclus  
       dbSelectArea("TP1")
       dbSetOrder(1)
       If dbSeek(xFilial("TP1")+aBEMTRA[zz])
          While !Eof() .And. TP1->TP1_FILIAL == xFilial("TP1") .And. TP1->TP1_CODBEM == aBEMTRA[zz]
             If !Empty(TP1->TP1_BEMIMN)
                dbSelectArea("ST9")
                dbSetOrder(1)
                If !dbSeek(cFilTrST9+TP1->TP1_BEMIMN)
                   A550GLOG(STR0144+" "+ Alltrim(TP1->TP1_BEMIMN) + " "+STR0145, STR0143, M->TQ2_FILORI, M->TQ2_FILDES, lST9exclus)   //"ST9 - COD.BEM MANUT."###"NAO ENCONTRADO,OPCAO DA ETAPA NAO SERA GRAVADA NA FILIAL DEST., MANUT. FICARA INATIVA."###"TP1 - OPCOES ETAPA."
                   A550GLOG("","","","","")
                EndIf         
             EndIf 
             dbSelectArea("STH")
             dbSkip()
          End
       EndIf    
    EndIf 
Next zz  
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A550STBT  ³ Autor ³ Ricardo Dal Ponte     ³ Data ³26/12/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Validacao STB - DETALHES DO BEM                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A550STBT()

Local zz := 0
Local lCOMPTPR := .F.

If !lTPRexclus .And. !lSAHexclus   
   Return .T. 
EndIf 

dbSelectArea("STB")
dbSetOrder(1)
If dbSeek(xFilial("STB")+M->TQ2_CODBEM)
   //VALIDACAO DO CODIGO DA CARACTERISTICA
   If lTPRexclus
      lCOMPTPR := .T.  
      A550GLOG(STR0146, STR0147, M->TQ2_FILORI, M->TQ2_FILDES, lTPRexclus)   //"TPR - CARACTERISTICAS - TABELA NAO COMPART.,NAO SERA GRAV. CARACT. NA FILIAL DEST."###"STB - CARACT.BEM"
      A550GLOG("","","","","")
   EndIf
EndIf  
         
If !lTPRexclus .And. lSAHexclus 
   dbSelectArea("STB")
   dbSetOrder(1)
   If dbSeek(xFilial("STB")+M->TQ2_CODBEM)
      While !Eof() .And. STB->TB_FILIAL = xFILIAL("STB") .And. STB->TB_CODBEM  == M->TQ2_CODBEM
         If !Empty(STB->TB_UNIDADE)
            A550GLOG(STR0148+" "+ Alltrim(STB->TB_UNIDADE) + " "+STR0149, STR0147, M->TQ2_FILORI, M->TQ2_FILDES, lSAHexclus)   //"SAH - UNIDADE MED."###"TABELA NAO COMPART.,NAO SERA GRAV. UNIDAD.MED. NA FILIAL DEST."###"STB - CARACT.BEM"
            A550GLOG("","","","","")
         EndIf 
         dbSkip()         
      End   
   EndIf
EndIf 

//Valida os componentes da Estrutura 
For zz := 1 To Len(aBEMTRA)  
    
    If lCOMPTPR .And. lTPRexclus
       Exit
    EndIf 
    
    dbSelectArea("STB")
    dbSetOrder(1)
    If dbSeek(xFilial("STB")+aBEMTRA[zz])
       //VALIDACAO DO CODIGO DA CARACTERISTICA
       If lTPRexclus .And. !lCOMPTPR 
          lCOMPTPR := .T.  
          A550GLOG(STR0146, STR0147, M->TQ2_FILORI, M->TQ2_FILDES, lTPRexclus)   //"TPR - CARACTERISTICAS - TABELA NAO COMPART.,NAO SERA GRAV. CARACT. NA FILIAL DEST."###"STB - CARACT.BEM"
          A550GLOG("","","","","")
       EndIf
    EndIf 
    
    If !lTPRexclus .And. lSAHexclus 
       dbSelectArea("STB")
       dbSetOrder(1)
       If dbSeek(xFilial("STB")+aBEMTRA[zz])
          While !Eof() .And. STB->TB_FILIAL = xFILIAL("STB") .And. STB->TB_CODBEM  == aBEMTRA[zz]
             If !Empty(STB->TB_UNIDADE)
                A550GLOG(STR0148+" "+ Alltrim(STB->TB_UNIDADE) + " "+STR0150+Alltrim(aBEMTRA[zz]), STR0147, M->TQ2_FILORI, M->TQ2_FILDES, lSAHexclus)   //"SAH - UNIDADE MED."###"TABELA NAO COMPART.,NAO SERA GRAV. UNIDAD.MED. NA FILIAL DEST. PARA COMP:"###"STB - CARACT.BEM"
                A550GLOG("","","","","")
             EndIf 
             dbSkip()         
          End   
       EndIf
    EndIf
        
Next zz

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A550TPYT  ³ Autor ³ Ricardo Dal Ponte     ³ Data ³26/12/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Validacao TPY - PECAS DE REPOSICAO DO BEM                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A550TPYT()  
Local zz := 0
Local lCOMSB1 := .F.,lCOMSAH := .F. 

If !lSB1exclus .And. !lSAHexclus .And. lTPSexclus 
   Return .T.
EndIf 

dbSelectArea("TPY")
dbSetOrder(1)
If dbSeek(xFilial("TPY")+M->TQ2_CODBEM)
   
   //VALIDACAO DO PRODUTO
   If lSB1exclus 
      lCOMSB1 := .T.
      A550GLOG(STR0151, STR0152, M->TQ2_FILORI, M->TQ2_FILDES, lTPRexclus)   //"SB1 - PRODUTO - TABELA NAO COMPART.,NAO SERA GRAV. PECAS REPOSICAO NA FILIAL DEST."###"TPY - PECAS REPOS."
      A550GLOG("","","","","")
   EndIf 
   
   //VALIDACAO DA UNIDADE DA CARACTERISTICA
   If lSAHexclus 
      lCOMSAH := .T.
      A550GLOG(STR0153, STR0152, M->TQ2_FILORI, M->TQ2_FILDES, lSAHexclus)   //"SAH - UNIDADE MED. - TABELA NAO COMPART.,NAO SERA GRAV.PECAS REPOSICAO NA FILIAL DEST."###"TPY - PECAS REPOS."
      A550GLOG("","","","","")   
   EndIf 
    
EndIf
      
//Validacao da localizacao
If !lSB1exclus  .And. !lSAHexclus .And. lTPSexclus 
   dbSelectArea("TPY")
   dbSetOrder(1)
   dbSeek(xFilial("TPY")+M->TQ2_CODBEM)
   While !Eof() .And. TPY->TPY_FILIAL == xFILIAL("TPY") .And. TPY->TPY_CODBEM == M->TQ2_CODBEM
      If !Empty(TPY->TPY_LOCGAR) 
         A550GLOG(STR0154+" "+ Alltrim(TPY->TPY_LOCGAR) + " "+STR0108, STR0155, M->TQ2_FILORI, M->TQ2_FILDES, lTPSexclus)   //"SA2 - COD.LOCAL GARAN."###"TABELA NAO COMPART.,CODIGO SERA GRAV. EM BRANCO NA FILIAL DEST."###"TPY - PECAS REPOS"
         A550GLOG("","","","","")
      EndIf
      dbSelectArea("TPY")
      dbSkip() 
   End 
EndIf   

//Valida os componentes da Estrutura 
For zz := 1 To Len(aBEMTRA)  
      
    If (lSB1exclus .And. lCOMSB1) .And. (lSAHexclus .And. lCOMSAH)
       Exit
    ElseIf (lSB1exclus .And. lCOMSB1) .And. !lSAHexclus 
       Exit       
    ElseIf (lSAHexclus .And. lCOMSAH) .And. !lSB1exclus
       Exit     
    EndIf 
    
    dbSelectArea("TPY")
    dbSetOrder(1)
    If dbSeek(xFilial("TPY")+aBEMTRA[zz])
       //VALIDACAO DO PRODUTO
       If lSB1exclus .And. !lCOMSB1
          lCOMSB1 := .T.
          A550GLOG(STR0151, STR0152, M->TQ2_FILORI, M->TQ2_FILDES, lTPRexclus)   //"SB1 - PRODUTO - TABELA NAO COMPART.,NAO SERA GRAV. PECAS REPOSICAO NA FILIAL DEST."###"TPY - PECAS REPOS."
          A550GLOG("","","","","")
       EndIf 
   
       //VALIDACAO DA UNIDADE DA CARACTERISTICA
       If lSAHexclus .And. !lCOMSAH
          lCOMSAH := .T.
          A550GLOG(STR0153, STR0152, M->TQ2_FILORI, M->TQ2_FILDES, lSAHexclus)   //"SAH - UNIDADE MED. - TABELA NAO COMPART.,NAO SERA GRAV.PECAS REPOSICAO NA FILIAL DEST."###"TPY - PECAS REPOS."
          A550GLOG("","","","","")   
       EndIf 
    EndIf 

    //Validacao da localizacao
    If !lSB1exclus  .And. !lSAHexclus .And. lTPSexclus 
       dbSelectArea("TPY")
       dbSetOrder(1)
       dbSeek(xFilial("TPY")+aBEMTRA[zz])
       While !Eof() .And. TPY->TPY_FILIAL == xFILIAL("TPY") .And. TPY->TPY_CODBEM == aBEMTRA[zz]
          If !Empty(TPY->TPY_LOCGAR) 
             A550GLOG(STR0154+" "+ Alltrim(TPY->TPY_LOCGAR) + " "+STR0108, STR0155, M->TQ2_FILORI, M->TQ2_FILDES, lTPSexclus)   //"SA2 - COD.LOCAL GARAN."###"TABELA NAO COMPART.,CODIGO SERA GRAV. EM BRANCO NA FILIAL DEST."###"TPY - PECAS REPOS"
             A550GLOG("","","","","")
          EndIf
          dbSelectArea("TPY")
          dbSkip() 
       End 
    EndIf 
                 
Next zz  

Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A550TQST  ³ Autor ³ Ricardo Dal Ponte     ³ Data ³26/12/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Validacao TQS - PNEUS                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A550TQST()  

Local zz
                      
If !lTQUexclus .And. lTPSexclus
   Return .T. 
EndIf 

dbSelectArea("TQS")
dbSetOrder(1)
If dbSeek(xFilial("TQS")+M->TQ2_CODBEM)
   
   //VALIDACAO DO DESENHO DE PNEUS
   If lTQUexclus .And. !Empty(TQS->TQS_DESENH)
      A550GLOG(STR0156+" "+ Alltrim(TQS->TQS_DESENH) + " "+STR0108, STR0157, M->TQ2_FILORI, M->TQ2_FILDES, lTQUexclus)   //"TQU - CODIGO DESENHO"###"TABELA NAO COMPART.,CODIGO SERA GRAV. EM BRANCO NA FILIAL DEST."###"TQS - PNEUS"
      A550GLOG("","","","","")
   EndIf 
   
   //VALIDACAO DA LOCALIZACAO
   If lTPSexclus .And. !Empty(TQS->TQS_POSIC)
      A550GLOG(STR0158+" "+ Alltrim(TQS->TQS_POSIC) + " "+STR0108, STR0157, M->TQ2_FILORI, M->TQ2_FILDES, lTPSexclus)   //"TPS - CODIGO POSICAO"###"TABELA NAO COMPART.,CODIGO SERA GRAV. EM BRANCO NA FILIAL DEST."###"TQS - PNEUS"
      A550GLOG("","","","","")
   EndIf 
      
EndIf 

//Valida os componentes da Estrutura 
For zz := 1 To Len(aBEMTRA)  
    
    dbSelectArea("TQS")
    dbSetOrder(1)
    If dbSeek(xFilial("TQS")+aBEMTRA[zz])
   
       //VALIDACAO DO DESENHO DE PNEUS
       If lTQUexclus .And. !Empty(TQS->TQS_DESENH)
          A550GLOG(STR0156+" "+ Alltrim(TQS->TQS_DESENH) + " "+STR0123+Alltrim(aBEMTRA[zz]), STR0157, M->TQ2_FILORI, M->TQ2_FILDES, lTQUexclus)   //"TQU - CODIGO DESENHO"###"TABELA NAO COMPART.,COD.SERA GRAV. EM BRANCO FILIAL DEST. PARA COMP: "###"TQS - PNEUS"
          A550GLOG("","","","","")
       EndIf 
   
       //VALIDACAO DA LOCALIZACAO
       If lTPSexclus .And. !Empty(TQS->TQS_POSIC)
          A550GLOG(STR0158+" "+ Alltrim(TQS->TQS_POSIC) + " "+STR0123+Alltrim(aBEMTRA[zz]), STR0157, M->TQ2_FILORI, M->TQ2_FILDES, lTPSexclus)   //"TPS - CODIGO POSICAO"###"TABELA NAO COMPART.,COD.SERA GRAV. EM BRANCO FILIAL DEST. PARA COMP: "###"TQS - PNEUS"
          A550GLOG("","","","","")
       EndIf 
    EndIf 

Next zz

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A550CHKINC³ Autor ³ Ricardo Dal Ponte     ³ Data ³26/12/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verificacao se houveram inconsistencias para a transferencia³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A550CHKINC(lTESIMP)
dbSelectArea(cAliTRBIn)
dbGotop() 

If Reccount() > 0
   If !lTESIMP
      If MSGYESNO(STR0159 +CHR(13);  //"Encontrado inconsistencias no processo de transferencia de bens,"
                  +STR0160+CHR(13)+CHR(13);  //"a tranferencia sera cancelada."
                  +STR0161,STR0002)  //"Deseja Imprimir o relatorio de inconsitencias?(SIM/NAO)"###"ATENCAO"
         
         //Impressao do relatorio de erros 
         cBEMREL:= M->TQ2_CODBEM

         If FindFunction("TRepInUse") .And. TRepInUse()
             //-- Interface de impressao
            oReport := ReportDef()
       	   oReport:SetLandscape()  //Default Paisagem
            oReport:PrintDialog()
         Else
            A550RIMP() 
         EndIf
      EndIf
      Return .F.
   Else
      If MSGYESNO(STR0162 +CHR(13)+CHR(13);  //"Encontrado inconsistencias no processo de transferencia de bens."
                  +STR0163+CHR(13); //"Deseja Imprimir o relatorio de inconsitencias antes de"
                  +STR0164,STR0002)  //"confirmar a transferencia? (SIM/NAO)"###"ATENCAO"
      
         //Impressao do relatorio de erros 
         cBEMREL:= M->TQ2_CODBEM

         If FindFunction("TRepInUse") .And. TRepInUse()
             //-- Interface de impressao
            oReport := ReportDef()
       	   oReport:SetLandscape()  //Default Paisagem
            oReport:PrintDialog()
         Else
            A550RIMP() 
         EndIf    
         
         If MSGYESNO(STR0165,STR0002)  //"Cofirma a transferencia? (SIM/NAO)"###"ATENCAO"
            Return .T.
         Else
            Return .F.
         EndIf             
      Else
         If MSGYESNO(STR0165,STR0002)  //"Cofirma a transferencia? (SIM/NAO)"###"ATENCAO"
            Return .T.
         Else
            Return .F.
         EndIf    
      EndIf    
   EndIf    
EndIf
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A550GRAV  ³ Autor ³ Ricardo Dal Ponte     ³ Data ³26/12/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Efetiva Gravacao da transferencia                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A550GRAV()
	Local i, nn
	Local nCONTAD1 , nCONTAD2, cCENTRAB
	Private lBemAtivo := GetMv("MV_NGMNTAT") $ "1#3"

	If !A550ATIVFI() //Faz a transferencia do Ativo Fixo
		Return .f.
	Endif

	//Inativa os conjustos hidráulicos relacionados ao bem (TKS)
	If NGCADICBASE("TKS_BEM","A","TKS",.F.)
		fIniCjnHdr(M->TQ2_CODBEM,M->TQ2_FILORI,M->TQ2_FILDES)
	Endif
      
	//Grava Contador 1   
	If TIPOACOM .And. M->TQ2_POSCON > 0
		NGTRETCON(M->TQ2_CODBEM,M->TQ2_DATATR,M->TQ2_POSCON,M->TQ2_HORATR,1,,.F.,"C")
	EndIf
           
	//Grava Contador 2
	If TIPOACOM2 .And. M->TQ2_POSCO2 > 0
		NGTRETCON(M->TQ2_CODBEM,M->TQ2_DATATR,M->TQ2_POSCO2,M->TQ2_HORATR,2,,.F.,"C")
	EndIf

	//ARQUIVO DE HISTORICO DE TRANSFERENCIA
	dbSelectArea("TQ2")
	RecLock("TQ2",.T.)
	TQ2->TQ2_FILIAL := Xfilial("TQ2")
	TQ2->TQ2_CODBEM := M->TQ2_CODBEM
	TQ2->TQ2_FILORI := M->TQ2_FILORI
	TQ2->TQ2_FILDES := M->TQ2_FILDES
	TQ2->TQ2_DATATR := M->TQ2_DATATR
	TQ2->TQ2_HORATR := M->TQ2_HORATR
	TQ2->TQ2_POSCON := M->TQ2_POSCON
	TQ2->TQ2_POSCO2 := M->TQ2_POSCO2
	TQ2->TQ2_MOTTRA := M->TQ2_MOTTRA
	TQ2->TQ2_CCUSTO := M->TQ2_CCUSTO
	TQ2->TQ2_CENTRA := If(lSH1exclus,Space(6),M->TQ2_CENTRA)
	dbSelectArea("TQ2")
	If FieldPos("TQ2_CTRAOR") > 0
		dbSelectArea("ST9")
		dbSetOrder(1)
		If dbSeek(Xfilial("ST9")+M->TQ2_CODBEM)
			TQ2->TQ2_CTRAOR := ST9->T9_CENTRAB
			TQ2->TQ2_CCORIG := ST9->T9_CCUSTO
		EndIf
	EndIf
	MsUnLock("TQ2")

	nREGCONT1 := 0
	nREGCONT2 := 0

	dbSelectArea("ST9")
	dbSetOrder(1)
	If !dbSeek(cFilTrST9+M->TQ2_CODBEM)
		dbSelectArea("ST9")
		dbSetOrder(1)
		If dbSeek(Xfilial("ST9")+M->TQ2_CODBEM)

			//faz uma copia do ST9
			dbSelectArea(cAliTRBST9)
			RecLock(cAliTRBST9,.T.)
			For i := 1 To Fcount()
          
				pp   := "ST9->"+ FieldName(i)
				vl   := "(cAliTRBST9)->"+ FieldName(i)
				&vl. := &pp.
          
			Next i
			MsUnLock(cAliTRBST9)
          
			//Altera o status do ST9
			dbSelectArea("ST9")
			RecLock("ST9",.F.)
			ST9->T9_SITMAN := "I"
			ST9->T9_SITBEM := "T"
			If lFROInt .And. !Empty(cBEMTR)
				ST9->T9_STATUS := cBEMTR
			EndIf
			MsUnLock("ST9")

			//Cria um novo st9 com a nova filial
			dbSelectArea("ST9")
			RecLock("ST9",.T.)
			For i := 1 To Fcount()
      
				nn := FieldName(i)
				pp := "ST9->"+ FieldName(i)
				vl := "(cAliTRBST9)->"+ FieldName(i)
         
				If nn == "T9_CODIMOB"
					If !lSN1exclus .And. lBemAtivo
						&pp. := &vl.
					Else
						ST9->T9_CODIMOB := ""
					EndIf
             
				ElseIf nn == "T9_RECFERR"
        
					If (cAliTRBST9)->T9_FERRAME == "F" .And. !lSH4exclus
						&pp. := &vl.
					ElseIf (cAliTRBST9)->T9_FERRAME == "R" .And. !lSH1exclus
						&pp. := &vl.
					EndIf
             
				ElseIf nn == "T9_CENTRAB"
					&pp. := &vl.
             
				ElseIf nn == "T9_FORNECE"
					If !lSA2exclus
						&pp. := &vl.
					EndIf
             
				ElseIf nn == "T9_FABRICA"
					If !lST7exclus
						&pp. := &vl.
					EndIf
             
				ElseIf nn == "T9_CODESTO"
					If !lSB1exclus
						&pp. := &vl.
					EndIf
          
				ElseIf nn == "T9_CLIENTE"
					If !lSA1exclus
						&pp. := &vl.
					EndIf
             
				ElseIf nn == "T9_MTBAIXA"
					If !lTPJexclus
						&pp. := &vl.
					EndIf
				ElseIf nn == "T9_TIPMOD" .Or.  nn == "T9_STATUS" .Or.  nn == "T9_CORVEI";//FROTAS
					.Or. nn == "T9_UFEMPLA" .Or. nn == "T9_CODTMS" .Or. nn == "T9_TIPVEI"
                    
					If nn == "T9_TIPMOD"
						If !lTQRexclus
							&pp. := &vl.
						Else
							ST9->T9_TIPMOD := ""
						EndIf
                                    
					ElseIf nn == "T9_STATUS"
						If !lTQYexclus
							&pp. := &vl.
						EndIf
                
					ElseIf nn == "T9_CORVEI"
						If !lM7SX5exclus
							&pp. := &vl.
						EndIf
                    
					ElseIf nn == "T9_UFEMPLA"
						If !l12SX5exclus
							&pp. := &vl.
						EndIf
                
					ElseIf nn == "T9_CODTMS"
						If !lDA3exclus
							&pp. := &vl.
						EndIf
                
					ElseIf nn == "T9_TIPVEI"
						If !lDUTexclus
							&pp. := &vl.
						EndIf
					EndIf
				Else
					&pp. := &vl.
				EndIf
			Next i
			ST9->T9_FILIAL  := cFilTrST9
			If lBemAtivo
				ST9->T9_CODIMOB := SN1->N1_CBASE + SN1->N1_ITEM
			Else
				ST9->T9_CODIMOB := ""
			EndIf
			ST9->T9_CCUSTO  := M->TQ2_CCUSTO
			ST9->T9_CENTRAB := M->TQ2_CENTRA
      
			MsUnLock("ST9")
      
			If ExistBlock("MNTA5501")
				ExecBlock("MNTA5501",.F.,.F.,{ST9->T9_FILIAL, ST9->T9_CODBEM})
			EndIf
      
			//Integracao com TMS
			If ST9->T9_CATBEM == "2"
				//Altera DA3_FILBAS da filial Origem
				If !lDA3exclus
					dbSelectArea("DA3")
					dbSetOrder(03)
					If dbSeek(xFilial("DA3")+ST9->T9_PLACA)
						RecLock("DA3",.F.)
						DA3->DA3_FILBAS := cFilTrST9
						MsUnLock("DA3")
					EndIf
				EndIf
				//Altera T9_CODTMS se houver TMS associado no destino
				If lDA3exclus
					dbSelectArea("DA3")
					dbSetOrder(03)
					If dbSeek(M->TQ2_FILDES+ST9->T9_PLACA)
						RecLock("ST9",.F.)
						ST9->T9_CODTMS := DA3->DA3_COD
						MsUnLock("ST9")
					EndIf
				EndIf
			EndIf
      
			//Contador 1 /////////////////////multiempresa
			nCONTAD1 := ST9->T9_POSCONT
			If ST9->T9_TEMCONT = "S"
      	
				nREGCONT1 := Recno()
         
				If !lMultEmp //lMultEmp - nesse caso STP E TPP sao compartilhadas
					dbSelectArea("STP")
					dbSetOrder(02)
					If !dbSeek(cFilTrSTP+ST9->T9_CODBEM)
						If ST9->T9_POSCONT > 0
							A550GRVHIS(ST9->T9_CODBEM,ST9->T9_POSCONT,ST9->T9_VARDIA,;
								ST9->T9_DTULTAC,ST9->T9_CONTACU,ST9->T9_VIRADAS,;
								M->TQ2_HORATR,1,"I")
						EndIf
					Else
						If ST9->T9_POSCONT > 0
							A550GRVHIS(ST9->T9_CODBEM,ST9->T9_POSCONT,ST9->T9_VARDIA,;
								ST9->T9_DTULTAC,ST9->T9_CONTACU,ST9->T9_VIRADAS,;
								M->TQ2_HORATR,1,"C")
						EndIf
					EndIf
				EndIf
	      
			EndIf
      
			//Contador2 
			nCONTAD2 := 0
			dbSelectArea("TPE")
			dbSetOrder(1)
			If dbSeek(Xfilial("TPE")+M->TQ2_CODBEM)
         
				nREGCONT2 := Recno()
				nCONTAD2  := TPE->TPE_POSCON
         
				//Faz uma copia do TPE
				dbSelectArea(cAliTRBTPE)
				RecLock(cAliTRBTPE,.T.)
				For i := 1 TO FCOUNT()
					pp   := "TPE->"+ FieldName(i)
					vl   := "(cAliTRBTPE)->"+ FieldName(i)
					&vl. := &pp.
				Next i
				MsUnLock(cAliTRBTPE)
        
				//Cria um novo tpe com a nova filial
				dbSelectArea("TPE")
				RecLock("TPE",.T.)
				For i := 1 TO FCOUNT()
					pp   := "TPE->"+ FieldName(i)
					vl   := "(cAliTRBTPE)->"+ FieldName(i)
					&pp. := &vl.
				Next i
				TPE->TPE_FILIAL := cFilTrTPE
				MsUnLock("TPE")
      
				If !lMultEmp //lMultEmp - nesse caso STP E TPP sao compartilhadas
					dbSelectArea("TPP")
					dbSetOrder(02)
					If !dbSeek(cFilTrTPP+TPE->TPE_CODBEM)
						If TPE->TPE_POSCON > 0
							A550GRVHIS(TPE->TPE_CODBEM,TPE->TPE_POSCON,TPE->TPE_VARDIA,;
								TPE->TPE_DTULTA,TPE->TPE_CONTACU,TPE->TPE_VIRADA,;
								M->TQ2_HORATR,2,"I")
						EndIf
					Else
	
						If TPE->TPE_POSCON > 0
							A550GRVHIS(TPE->TPE_CODBEM,TPE->TPE_POSCON,TPE->TPE_VARDIA,;
								TPE->TPE_DTULTA,TPE->TPE_CONTACU,TPE->TPE_VIRADA,;
								M->TQ2_HORATR,2,"C")
						EndIf
					EndIf
				EndIf
			
			EndIf
      
			//---Movimentacao de centro de custo
			cCENTRAB := M->TQ2_CENTRA
			dbSelectArea("TPN")
			dbSetOrder(1)
			If !dbSeek(cFilTrTPN+M->TQ2_CODBEM+M->TQ2_CCUSTO+cCENTRAB+DTOS(M->TQ2_DATATR)+M->TQ2_HORATR)
				RecLock("TPN",.T.)
				TPN->TPN_FILIAL := cFilTrTPN
				TPN->TPN_CODBEM := M->TQ2_CODBEM
				TPN->TPN_DTINIC := M->TQ2_DATATR
				TPN->TPN_HRINIC := M->TQ2_HORATR
				TPN->TPN_CCUSTO := M->TQ2_CCUSTO
				TPN->TPN_CTRAB  := cCENTRAB
				TPN->TPN_UTILIZ := "U"
				TPN->TPN_POSCON := nCONTAD1
				TPN->TPN_POSCO2 := nCONTAD2
				MsUnLock("TPN")
		   
				//Funcao de integracao com o PIMS atraves do EAI
				If SuperGetMV("MV_PIMSINT",.F.,.F.) .And. FindFunction("NGIntPIMS")
					NGIntPIMS("TPN",TPN->(RecNo()),3)
				EndIf
			EndIf
		
			//Cria Historico de Movimentacao da Estrutura Organizacional
			aAreaTCJ := GetArea()
			If NGCADICBASE('TCJ_CODNIV','D','TCJ',.F.)
				If NGIFDBSEEK('TAF',"X1"+ST9->T9_CODBEM,6)
					If !NGIFDBSEEK('TCJ',TAF->TAF_CODNIV+TAF->TAF_NIVSUP+"T"+DTOS(dDataBase)+Time(),1)
						RecLock("TCJ",.T.)
						TCJ->TCJ_FILIAL := xFilial("TCJ")
						TCJ->TCJ_CODNIV := TAF->TAF_CODNIV
						TCJ->TCJ_DESNIV := SubStr(TAF->TAF_NOMNIV,1,40)
						TCJ->TCJ_NIVSUP := TAF->TAF_NIVSUP
						TCJ->TCJ_TIPROC := "T"
						TCJ->TCJ_DATA   := dDatabase
						TCJ->TCJ_HORA   := Time()
						MsUnLock("TCJ")
					EndIf
				EndIf
			EndIf
			RestArea(aAreaTCJ)
		
   	
		EndIf

		A550TCARA(M->TQ2_CODBEM) //Faz a tranferencia das caracteristicas
		A550TREPO(M->TQ2_CODBEM) //Faz a tranferencia das pecas de reposicao
		A550BANCON(M->TQ2_CODBEM,"ST9",xFilial("ST9"),cFilTrST9)//Faz a tranferencia do banco do conhecimento
		If lFROInt
			A550TANQUE(M->TQ2_CODBEM) //Faz tranferencia do tanque de combustivel
			If lTS3Table
				A550PENHOR(M->TQ2_CODBEM) //Faz transferencia dos registros de veiculo penhorado
			Endif
			If lTSJTable
				A550LEASIN(M->TQ2_CODBEM) //Faz transferencia dos registros de leasing de veiculos
			Endif
			If lTQSInt .AND. lFROInt
				A550PNEUS(M->TQ2_CODBEM)//Faz a tranferencia de pneus quando integrado com frotas
			EndIf
		EndIf
		A550TMANU(M->TQ2_CODBEM) //Faz a tranferencia da manutencao
		A550TRAS(nREGCONT1,nREGCONT2)  //Faz a tranferencia dos componentes da estrutura de bens
	Else
		If dbSeek(xFilial("ST9")+M->TQ2_CODBEM)

			//faz uma copia do ST9
			dbSelectArea(cAliTRBST9)
			RecLock(cAliTRBST9,.T.)
			For i := 1 TO FCOUNT()
				pp   := "ST9->"+ FieldName(i)
				vl   := "(cAliTRBST9)->"+ FieldName(i)
				&vl. := &pp.
			Next i
			MsUnLock(cAliTRBST9)
      
			If (lAtfExecAuto .And. lSN1exclus) .Or. !lAtfExecAuto
				dbSelectArea("ST9")
				RecLock("ST9",.F.)
      
				ST9->T9_SITMAN := "I"
				ST9->T9_SITBEM := "T"
				MsUnLock("ST9")
			EndIf
      
			dbSelectArea("ST9")
			If dbSeek(cFilTrST9+M->TQ2_CODBEM)
				//Cria um novo st9 com a nova filial

				dbSelectArea("ST9")
				RecLock("ST9",.F.)
				For i := 1 TO FCOUNT()
         
					nn := FieldName(i)
					pp := "ST9->"+ FieldName(i)
					vl := "(cAliTRBST9)->"+ FieldName(i)
             
					If nn == "T9_CODIMOB"
						If !lSN1exclus .And. lBemAtivo
							&pp. := &vl.
						Else
							ST9->T9_CODIMOB := ""
						EndIf
             
					ElseIf nn == "T9_RECFERR"
						If (cAliTRBST9)->T9_FERRAME == "F"
							If !lSH4exclus
								&pp.  := &vl.
							Else
								ST9->T9_RECFERR := ""
							EndIf
						ElseIf (cAliTRBST9)->T9_FERRAME == "R"
							If !lSH1exclus
								&pp.  := &vl.
							Else
								ST9->T9_RECFERR := ""
							EndIf
						EndIf
             
					ElseIf nn == "T9_CENTRAB"
						ST9->T9_CENTRAB := M->TQ2_CENTRA
             
					ElseIf nn == "T9_FORNECE"
						If !lSA2exclus
							&pp.  := &vl.
						Else
							ST9->T9_FORNECE := ""
						EndIf
          
					ElseIf nn == "T9_FABRICA"
						If !lST7exclus
							&pp.  := &vl.
						Else
							ST9->T9_FABRICA := ""
						EndIf
          
					ElseIf nn == "T9_CODESTO"
						If !lSB1exclus
							&pp.  := &vl.
						Else
							ST9->T9_CODESTO := ""
						EndIf
          
					ElseIf nn == "T9_CLIENTE"
						If !lSA1exclus
							&pp.  := &vl.
						Else
							ST9->T9_CLIENTE := ""
						EndIf
                        
					ElseIf nn == "T9_MTBAIXA"
						If !lTPJexclus
							&pp.  := &vl.
						Else
							ST9->T9_MTBAIXA := ""
						EndIf
                  
					ElseIf nn == "T9_TIPMOD" .Or.  nn == "T9_STATUS" .Or.  nn == "T9_CORVEI";//FROTAS
						.Or. nn == "T9_UFEMPLA" .Or. nn == "T9_CODTMS" .Or. nn == "T9_TIPVEI"
                    
						If  nn == "T9_TIPMOD"
							If !lTQRexclus
								&pp.  := &vl.
							Else
								ST9->T9_TIPMOD := ""
							EndIf
                                    
						ElseIf nn == "T9_STATUS"
							If !lTQYexclus
								&pp.  := &vl.
							Else
								ST9->T9_STATUS := ""
							EndIf
                
						ElseIf nn == "T9_CORVEI"
							If !lM7SX5exclus
								&pp.  := &vl.
							Else
								ST9->T9_CORVEI := ""
							EndIf
                    
						ElseIf nn == "T9_UFEMPLA"
							If !l12SX5exclus
								&pp.  := &vl.
							Else
								ST9->T9_UFEMPLA := ""
							EndIf
                
						ElseIf nn == "T9_CODTMS"
							If !lDA3exclus
								&pp.  := &vl.
							Else
								ST9->T9_CODTMS := ""
							EndIf
                
						ElseIf nn == "T9_TIPVEI"
							If !lDUTexclus
								&pp.  := &vl.
							Else
								ST9->T9_TIPVEI := ""
							EndIf
						EndIf
                
					ElseIf nn <> "T9_FILIAL"
						&pp.  := &vl.
					EndIf
				Next i
				ST9->T9_CCUSTO  := M->TQ2_CCUSTO
				If lBemAtivo
					ST9->T9_CODIMOB := SN1->N1_CBASE + SN1->N1_ITEM
				Else
					ST9->T9_CODIMOB := ""
				EndIf
				MsUnLock("ST9")
         
				//Ponto de entrada para gravar campos da tabela ST9
				If ExistBlock("MNTA5501")
					ExecBlock("MNTA5501",.F.,.F.,{ST9->T9_FILIAL, ST9->T9_CODBEM})
				EndIf
         
				//Integracao com TMS
				If ST9->T9_CATBEM == "2"
					//Altera DA3_FILBAS da filial Origem
					If !lDA3exclus
						dbSelectArea("DA3")
						dbSetOrder(03)
						If dbSeek(xFilial("DA3")+ST9->T9_PLACA)
							RecLock("DA3",.F.)
							DA3->DA3_FILBAS := cFilTrST9
							MsUnLock("DA3")
						EndIf
					EndIf
					//Altera T9_CODTMS se houver TMS associado no destino
					If lDA3exclus
						dbSelectArea("DA3")
						dbSetOrder(03)
						If dbSeek(M->TQ2_FILDES+ST9->T9_PLACA)
							RecLock("ST9",.F.)
							ST9->T9_CODTMS := DA3->DA3_COD
							MsUnLock("ST9")
						EndIf
					EndIf
				EndIf
         
				//Contador 1            
				nCONTAD1 := ST9->T9_POSCONT
				If ST9->T9_TEMCONT = "S"
           
					nREGCONT1 := Recno()
          	
					If !lMultEmp //lMultEmp - nesse caso STP E TPP sao compartilhadas
						dbSelectArea("STP")
						dbSetOrder(02)
						If !dbSeek(cFilTrSTP+ST9->T9_CODBEM)
							If ST9->T9_POSCONT > 0
								A550GRVHIS(ST9->T9_CODBEM,ST9->T9_POSCONT,ST9->T9_VARDIA,;
									ST9->T9_DTULTAC,ST9->T9_CONTACU,ST9->T9_VIRADAS,;
									M->TQ2_HORATR,1,"I")
							EndIf
						Else
							If ST9->T9_POSCONT > 0
								A550GRVHIS(ST9->T9_CODBEM,ST9->T9_POSCONT,ST9->T9_VARDIA,;
									ST9->T9_DTULTAC,ST9->T9_CONTACU,ST9->T9_VIRADAS,;
									M->TQ2_HORATR,1,"C")
							EndIf
						EndIf
					EndIf
            
				EndIf
          
				//Contador 2
				nCONTAD2 := 0
				dbSelectArea("TPE")
				dbSetOrder(01)
				If dbSeek(xFilial("TPE")+M->TQ2_CODBEM)
         
					nREGCONT2 := Recno()
					nCONTAD2  := TPE->TPE_POSCON

					dbSelectArea(cAliTRBTPE)
					RecLock(cAliTRBTPE,.T.)
					For i := 1 TO FCOUNT()
						pp   := "TPE->"+ FieldName(i)
						vl   := "(cAliTRBTPE)->"+ FieldName(i)
						&vl. := &pp.
					Next i
					MsUnLock(cAliTRBTPE)
           
					dbSelectArea("TPE")
					If dbSeek(cFilTrTPE+M->TQ2_CODBEM)
						//Cria um novo tpe com a nova filial
						RecLock("TPE",.F.)
						For i := 1 TO FCOUNT()
							If Fieldname(i) <> "TPE_FILIAL"
								pp   := "TPE->"+ FieldName(i)
								vl   := "(cAliTRBTPE)->"+ FieldName(i)
								&pp. := &vl.
							EndIf
						Next i
						MsUnLock("TPE")
					EndIf
            
					If !lMultEmp //lMultEmp - nesse caso STP E TPP sao compartilhadas
						dbSelectArea("TPP")
						dbSetOrder(02)
						If !dbSeek(cFilTrTPP+TPE->TPE_CODBEM)
							If TPE->TPE_POSCON > 0
								A550GRVHIS(TPE->TPE_CODBEM,TPE->TPE_POSCON,TPE->TPE_VARDIA,;
									TPE->TPE_DTULTA,TPE->TPE_CONTACU,TPE->TPE_VIRADA,;
									M->TQ2_HORATR,2,"I")
							EndIf
						Else
							If TPE->TPE_POSCON > 0
								A550GRVHIS(TPE->TPE_CODBEM,TPE->TPE_POSCON,TPE->TPE_VARDIA,;
									TPE->TPE_DTULTA,TPE->TPE_CONTACU,TPE->TPE_VIRADA,;
									M->TQ2_HORATR,2,"C")
							EndIf
						EndIf
					EndIf
            
				EndIf
			EndIf
      
			//---Movimentacao de centro de custo
			cCENTRAB := M->TQ2_CENTRA
			dbSelectArea("TPN")
			dbSetOrder(1)
			If !dbSeek(cFilTrTPN+M->TQ2_CODBEM+M->TQ2_CCUSTO+cCENTRAB+DTOS(M->TQ2_DATATR)+M->TQ2_HORATR)
				RecLock("TPN",.T.)
				TPN->TPN_FILIAL := cFilTrTPN
				TPN->TPN_CODBEM := M->TQ2_CODBEM
				TPN->TPN_DTINIC := M->TQ2_DATATR
				TPN->TPN_HRINIC := M->TQ2_HORATR
				TPN->TPN_CCUSTO := M->TQ2_CCUSTO
				TPN->TPN_CTRAB  := cCENTRAB
				TPN->TPN_UTILIZ := "U"
				TPN->TPN_POSCON := nCONTAD1
				TPN->TPN_POSCO2 := nCONTAD2
				MsUnLock("TPN")
		   
				//Funcao de integracao com o PIMS atraves do EAI
				If SuperGetMV("MV_PIMSINT",.F.,.F.) .And. FindFunction("NGIntPIMS")
					NGIntPIMS("TPN",TPN->(RecNo()),3)
				EndIf
			EndIf
     
			A550TCARA(M->TQ2_CODBEM) //Faz a tranferencia das caracteristicas
			A550TREPO(M->TQ2_CODBEM) //Faz a tranferencia das pecas de reposicao
			A550BANCON(M->TQ2_CODBEM,"ST9",xFilial("ST9"),cFilTrST9)//Faz a tranferencia do banco do conhecimento
			If lFROInt
				A550TANQUE(M->TQ2_CODBEM) //Faz tranferencia do tanque de combustivel
				If lTS3Table
					A550PENHOR(M->TQ2_CODBEM) //Faz transferencia dos registros de veiculo penhorado
				Endif
				If lTSJTable
					A550LEASIN(M->TQ2_CODBEM) //Faz transferencia dos registros de leasing de veiculos
				Endif
				If lTQSInt .AND. lFROInt
					A550PNEUS(M->TQ2_CODBEM)//Faz a tranferencia de pneus quando integrado com frotas
				EndIf
			EndIf
			A550TMANU(M->TQ2_CODBEM) //Faz a tranferencia da manutencao
			A550TRAS(nREGCONT1,nREGCONT2)  //Faz a tranferencia dos componentes da estrutura de bens
		EndIf
	EndIf
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A550OPEN  ³ Autor ³ Ricardo Dal Ponte     ³ Data ³29/12/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Cria  arquivos temporarios                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A550OPEN()

	//Array que conterá campos utilizados na TRB de inconsistências
	Local aCampos  := {}
	
	//Verifica se o campo Tipo de Contador existe
	Local lTT8Cont := NGCADICBASE("TT8_TPCONT","A","TT8",.F.)

	//Arquivo de inconsistências
	aAdd(aCampos, {"INCONS", "C", 150, 0} )
	aAdd(aCampos, {"ORIGEM", "C", 030, 0} )
	aAdd(aCampos, {"FILORI", "C", 002, 0} )
	aAdd(aCampos, {"FILDES", "C", 002, 0} )
	aAdd(aCampos, {"MODO"  , "C", 001, 0} )

	cInd := {"INCONS"}
	cARQTRB := NGCRIATRB(aCampos, cInd, cAliTRBIn)

	//-------------------------------------------------
	//Cadastro de Bens
	//-------------------------------------------------

	//Cria arquivo temporario do ST9
	cIndST9 := {"T9_FILIAL+T9_CODBEM"}
	cARQST9 := NGCRIATRB( Nil, cIndSt9, cAliTRBST9, 'ST9' )

	//Cria arquivo temporario do STB
	cIndStb := {"TB_FILIAL+TB_CODBEM+TB_CARACTE"}
	cARQSTB := NGCRIATRB( Nil, cIndSTB, cAliTRBSTB, 'STB' )

	//Cria arquivo temporario do TPY
	cIndTPY := {"TPY_FILIAL+TPY_CODBEM+TPY_CODPRO+TPY_LOCGAR"}
	cARQTPY := NGCRIATRB( Nil, cIndTPY, cAliTRBTPY, 'TPY' )

	If lTQSInt .And. lFroInt
		
		//Cria arquivo temporario do TQS
		cIndTQS := {"TQS_FILIAL + TQS_CODBEM"}
		cARQTQS := NGCRIATRB( Nil, cIndTQS, cAliTRBTQS, 'TQS' )
   
		If lTQVTable
			//Cria arquivo temporario do TQV
			cIndTQV := {"TQV_FILIAL + TQV_CODBEM + DTOS(TQV_DTMEDI) + TQV_HRMEDI + TQV_BANDA"}
			cARQTQV := NGCRIATRB( Nil, cIndTQV, cAliTRBTQV, 'TQV' )
		EndIf
   
		If lTQZTable
			//Cria arquivo temporario do TQZ
			cIndTQZ := {"TQZ_FILIAL + TQZ_CODBEM + DTOS(TQZ_DTSTAT) + TQZ_HRSTAT + TQZ_STATUS"}
			cARQTQZ := NGCRIATRB( Nil, cIndTQZ, cAliTRBTQZ, 'TQZ' )
		EndIf
   
	EndIf
                       
	//Cria arquivo temporario do AC9
	cIndAC9 := {"AC9_FILIAL+AC9_CODOBJ+AC9_ENTIDA+AC9_FILENT+AC9_CODENT"}
	cARQAC9 := NGCRIATRB( Nil, cIndAC9, cAliTRBAC9, 'AC9')

	//Cria arquivo temporario do ACB
	cIndACB := {"ACB_FILIAL+ACB_CODOBJ"}
	cARQACB := NGCRIATRB( Nil, cIndACB, cAliTRBACB, 'ACB' )

	//Cria arquivo temporario do tpe
	cIndTPE := {"TPE_FILIAL+TPE_CODBEM"}
	cARQTPE := NGCRIATRB( Nil, cIndTPE, cAliTRBTPE, 'TPE' )
   
	//-------------------------------------------------
	//Estrutura de Bens
	//-------------------------------------------------

	//Cria arquivo temporario do STC
	cIndSTC := {"TC_FILIAL+TC_CODBEM+TC_COMPONE+TC_TIPOEST+TC_LOCALIZ"}
	cARQSTC := NGCRIATRB( Nil, cIndSTC, cAliTRBSTC, 'STC' )

	//Cria arquivo temporario do STZ
	cIndSTZ := {"TZ_FILIAL+TZ_CODBEM+TZ_TIPOMOV"}
	cARQSTZ := NGCRIATRB( Nil, cIndSTZ, cAliTRBSTZ, 'STZ' )

	//-------------------------------------------------
	//Manutenções do Bem
	//-------------------------------------------------

	//Cria arquivo temporario do STF
	cIndSTF := {"TF_FILIAL+TF_CODBEM+TF_SERVICO+TF_SEQRELA"}
	cARQSTF := NGCRIATRB( Nil, cIndSTF, cAliTRBSTF, 'STF' )

	//Cria arquivo temporario do ST5
	cIndST5 := {"T5_FILIAL+T5_CODBEM+T5_SERVICO+T5_SEQRELA+T5_TAREFA"}
	cARQST5 := NGCRIATRB( Nil, cIndST5, cAliTRBST5, 'ST5' )

	//Cria arquivo temporario do STM
	cIndSTM := {"TM_FILIAL+TM_CODBEM+TM_SERVICO+TM_SEQRELA+TM_TAREFA+TM_DEPENDE"}
	cARQSTM := NGCRIATRB( Nil, cIndSTM, cAliTRBSTM, 'STM' )

	//Cria arquivo temporario do STG
	cIndSTG := {"TG_FILIAL+TG_CODBEM+TG_SERVICO+TG_SEQRELA+TG_TAREFA+TG_TIPOREG+TG_CODIGO"}
	cARQSTG := NGCRIATRB( Nil, cIndSTG, cAliTRBSTG, 'STG' )

	//Cria arquivo temporario do STH
	cIndSTH := {"TH_FILIAL+TH_CODBEM+TH_SERVICO+TH_SEQRELA+TH_TAREFA+TH_ETAPA"}
	cARQSTH := NGCRIATRB( Nil, cIndSTH, cAliTRBSTH, 'STH' )

	//Cria arquivo temporario do TP1
	cIndTP1 := {"TP1_FILIAL+TP1_CODBEM+TP1_SERVIC+TP1_SEQREL+TP1_TAREFA+TP1_ETAPA+TP1_OPCAO"}
	cARQTP1 := NGCRIATRB( Nil, cIndTP1, cAliTRBTP1, 'TP1' )

	//Cria arquivo temporario do TT8
	If lTT8Tanque
		cIndTT8 := {"TT8_FILIAL+TT8_CODBEM+TT8_CODCOM" + IIf(lTT8Cont, "+TT8_TPCONT", "") }
		cARQTT8 := NGCRIATRB( Nil, cIndTT8, cAliTRBTT8, 'TT8' )
	EndIf

	//Cria arquivo temporario do TS3
	If lTS3Table
		cIndTS3 := {"TS3_FILIAL+TS3_CODBEM"}
		cARQTS3 := NGCRIATRB( Nil, cIndTS3, cAliTRBTS3, 'TS3' )
	Endif

	//Cria arquivo temporario do TSJ
	If lTSJTable
		cIndTSJ := {"TSJ_FILIAL+TSJ_CODBEM"}
		cARQTSJ := NGCRIATRB( Nil, cIndTSJ, cAliTRBTSJ, 'TSJ' )
	Endif

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A550CLOSE ³ Autor ³ Ricardo Dal Ponte     ³ Data ³29/12/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Fecha arquivos temporarios                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A550CLOSE()

	NGDELETRB(cAliTRBIn, cARQTRB)

	NGDELETRB(cAliTRBST9,cARQST9)
   
	NGDELETRB(cAliTRBSTB,cARQSTB)
   
	NGDELETRB(cAliTRBTPY,cARQTPY)

	If lTQSInt .And. lFROInt

		NGDELETRB(cAliTRBTQS,cARQTQS)
   
		If lTQVTable
			NGDELETRB(cAliTRBTQV,cARQTQV)
		EndIf
		
		If lTQZTable
			NGDELETRB(cAliTRBTQZ,cARQTQZ)
		EndIf
	EndIf
   
	NGDELETRB(cAliTRBAC9,cARQAC9)

	NGDELETRB(cAliTRBACB,cARQACB)

	NGDELETRB(cAliTRBTPE,cARQTPE)

	NGDELETRB(cAliTRBSTC,cARQSTC)
 
	NGDELETRB(cAliTRBSTZ,cARQSTZ)
 
	NGDELETRB(cAliTRBSTF,cARQSTF)
 
	NGDELETRB(cAliTRBST5,cARQST5)

	NGDELETRB(cAliTRBSTM,cARQSTM)
 
	NGDELETRB(cAliTRBSTG,cARQSTG)

	NGDELETRB(cAliTRBSTH,cARQSTH)

	NGDELETRB(cAliTRBTP1,cARQTP1)

	If lTS3Table
		NGDELETRB(cAliTRBTS3,cARQTS3)
	Endif

	If lTSJTable
		NGDELETRB(cAliTRBTSJ,cARQTSJ)
	Endif

	If lTT8Tanque
		NGDELETRB(cAliTRBTT8,cARQTT8)
	EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A550X2MOD ³ Autor ³ Ricardo Dal Ponte     ³ Data ³26/12/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Carrega X2_modo das tabelas                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A550X2MOD()

	dbSelectArea("SX2")
	dbSetOrder(1)

	//---------------------------------------------------------
	//Tabelas do Manutenção Padrão
	//---------------------------------------------------------
	lST0exclus := ( dbSeek("ST0") .And. SX2->X2_MODO == "E" ) //NGSX2MODO
	lST1exclus := ( dbSeek("ST1") .And. SX2->X2_MODO == "E" )
	lST4exclus := ( dbSeek("ST4") .And. SX2->X2_MODO == "E" )
	lST5exclus := ( dbSeek("ST5") .And. SX2->X2_MODO == "E" )
	lST6exclus := ( dbSeek("ST6") .And. SX2->X2_MODO == "E" )
	lST7exclus := ( dbSeek("ST7") .And. SX2->X2_MODO == "E" )
	lST9exclus := ( dbSeek("ST9") .And. SX2->X2_MODO == "E" )
	lSTBexclus := ( dbSeek("STB") .And. SX2->X2_MODO == "E" )
	lSTCexclus := ( dbSeek("STC") .And. SX2->X2_MODO == "E" )
	lSTFexclus := ( dbSeek("STF") .And. SX2->X2_MODO == "E" )
	lSTGexclus := ( dbSeek("STG") .And. SX2->X2_MODO == "E" )
	lSTHexclus := ( dbSeek("STH") .And. SX2->X2_MODO == "E" )
	lSTMexclus := ( dbSeek("STM") .And. SX2->X2_MODO == "E" )
	lSTPexclus := ( dbSeek("STP") .And. SX2->X2_MODO == "E" )
	lSTZexclus := ( dbSeek("STZ") .And. SX2->X2_MODO == "E" )
	lTP1exclus := ( dbSeek("TP1") .And. SX2->X2_MODO == "E" )
	lTPAexclus := ( dbSeek("TPA") .And. SX2->X2_MODO == "E" )
	lTPAexclus := ( dbSeek("TPC") .And. SX2->X2_MODO == "E" )
	lTPEexclus := ( dbSeek("TPE") .And. SX2->X2_MODO == "E" )
	lTPYexclus := ( dbSeek("TPY") .And. SX2->X2_MODO == "E" )
	lTPJexclus := ( dbSeek("TPJ") .And. SX2->X2_MODO == "E" )
	lTPNexclus := ( dbSeek("TPN") .And. SX2->X2_MODO == "E" )
	lTPPexclus := ( dbSeek("TPP") .And. SX2->X2_MODO == "E" )
	lTPRexclus := ( dbSeek("TPR") .And. SX2->X2_MODO == "E" )
	lTPSexclus := ( dbSeek("TPS") .And. SX2->X2_MODO == "E" )
	lTP2exclus := ( dbSeek("TP2") .And. SX2->X2_MODO == "E" )
	lTS3exclus := ( dbSeek("TS3") .And. SX2->X2_MODO == "E" )
	lTSJexclus := ( dbSeek("TSJ") .And. SX2->X2_MODO == "E" )

	//---------------------------------------------------------
	//Tabelas do Gestão de Frotas
	//---------------------------------------------------------
	lTQQexclus := ( dbSeek("TQQ") .And. SX2->X2_MODO == "E" )
	lTQSexclus := ( dbSeek("TQS") .And. SX2->X2_MODO == "E" )
	lTQVexclus := ( dbSeek("TQV") .And. SX2->X2_MODO == "E" )
	lTQZexclus := ( dbSeek("TQZ") .And. SX2->X2_MODO == "E" )
	lTQTexclus := ( dbSeek("TQT") .And. SX2->X2_MODO == "E" )
	lTQRexclus := ( dbSeek("TQR") .And. SX2->X2_MODO == "E" )
	lTQYexclus := ( dbSeek("TQY") .And. SX2->X2_MODO == "E" )
	lTQUexclus := ( dbSeek("TQU") .And. SX2->X2_MODO == "E" )
	lDA3exclus := ( dbSeek("DA3") .And. SX2->X2_MODO == "E" )
	lTT8exclus := ( dbSeek("TT8") .And. SX2->X2_MODO == "E" )
	lTQMexclus := ( dbSeek("TQM") .And. SX2->X2_MODO == "E" )
	lDUTexclus := ( dbSeek("DUT") .And. SX2->X2_MODO == "E" )

	l12SX5exclus := lM7SX5exclus := ( dbSeek("SX5") .And. SX2->X2_MODO == "E" )

	//---------------------------------------------------------
	//Tabelas da Microsiga
	//---------------------------------------------------------
	lAC9exclus := ( dbSeek("AC9") .And. SX2->X2_MODO == "E" )
	lACBexclus := ( dbSeek("ACB") .And. SX2->X2_MODO == "E" )
	lCTTexclus := ( dbSeek("CTT") .And. SX2->X2_MODO == "E" )
	lSI3exclus := ( dbSeek("SI3") .And. SX2->X2_MODO == "E" )
	lQDHexclus := ( dbSeek("QDH") .And. SX2->X2_MODO == "E" )
	lSA1exclus := ( dbSeek("SA1") .And. SX2->X2_MODO == "E" )
	lSA2exclus := ( dbSeek("SA2") .And. SX2->X2_MODO == "E" )
	lSAHexclus := ( dbSeek("SAH") .And. SX2->X2_MODO == "E" )
	lSB1exclus := ( dbSeek("SB1") .And. SX2->X2_MODO == "E" )
	lSHBexclus := ( dbSeek("SHB") .And. SX2->X2_MODO == "E" )
	lSH1exclus := ( dbSeek("SH1") .And. SX2->X2_MODO == "E" )
	lSH4exclus := ( dbSeek("SH4") .And. SX2->X2_MODO == "E" )
	lSH7exclus := ( dbSeek("SH7") .And. SX2->X2_MODO == "E" )
	lSN1exclus := ( dbSeek("SN1") .And. SX2->X2_MODO == "E" )

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A550XFILI ³ Autor ³ Ricardo Dal Ponte     ³ Data ³26/12/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Carrega Filial de Destino das tabelas                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A550XFILI()
Private cFilOriSTF  := "" 

//FILIAL DESTINO
//---------------Tabelas do manutencao padrao 
cFilTrST0 := IIf(lST0exclus,M->TQ2_FILDES, xFILIAL("ST0"))
cFilTrST1 := IIf(lST1exclus,M->TQ2_FILDES, xFILIAL("ST1"))
cFilTrST4 := IIf(lST4exclus,M->TQ2_FILDES, xFILIAL("ST4"))
cFilTrST5 := IIf(lST5exclus,M->TQ2_FILDES, xFILIAL("ST5"))
cFilTrST6 := IIf(lST6exclus,M->TQ2_FILDES, xFILIAL("ST6"))
cFilTrST7 := IIf(lST7exclus,M->TQ2_FILDES, xFILIAL("ST7"))
cFilTrST9 := IIf(lST9exclus,M->TQ2_FILDES, xFILIAL("ST9"))
cFilTrSTB := IIf(lSTBexclus,M->TQ2_FILDES, xFILIAL("STB"))
cFilTrSTC := IIf(lSTCexclus,M->TQ2_FILDES, xFILIAL("STC"))
cFilTrSTF := IIf(lSTFexclus,M->TQ2_FILDES, xFILIAL("STF"))
cFilTrSTG := IIf(lSTGexclus,M->TQ2_FILDES, xFILIAL("STG"))
cFilTrSTH := IIf(lSTHexclus,M->TQ2_FILDES, xFILIAL("STH"))
cFilTrSTM := IIf(lSTMexclus,M->TQ2_FILDES, xFILIAL("STM"))
cFilTrSTP := IIf(lSTPexclus,M->TQ2_FILDES, xFILIAL("STP"))
cFilTrSTZ := IIf(lSTZexclus,M->TQ2_FILDES, xFILIAL("STZ"))

cFilTrTP1 := IIf(lTP1exclus,M->TQ2_FILDES, xFILIAL("TP1"))
cFilTrTPA := IIf(lTPAexclus,M->TQ2_FILDES, xFILIAL("TPA"))
cFilTrTPC := IIf(lTPCexclus,M->TQ2_FILDES, xFILIAL("TPC"))
cFilTrTPE := IIf(lTPEexclus,M->TQ2_FILDES, xFILIAL("TPE"))
cFilTrTPY := IIf(lTPYexclus,M->TQ2_FILDES, xFILIAL("TPY"))
cFilTrTPJ := IIf(lTPJexclus,M->TQ2_FILDES, xFILIAL("TPJ"))
cFilTrTPN := IIf(lTPNexclus,M->TQ2_FILDES, xFILIAL("TPN"))
cFilTrTPP := IIf(lTPPexclus,M->TQ2_FILDES, xFILIAL("TPP"))
cFilTrTPR := IIf(lTPRexclus,M->TQ2_FILDES, xFILIAL("TPR"))
cFilTrTPS := IIf(lTPSexclus,M->TQ2_FILDES, xFILIAL("TPS"))

//------------------------Tabelas de Gestao de Frotas
If lFROInt

   If lTS3Table
      cFilTrTS3 := IIf(lTS3exclus,M->TQ2_FILDES, xFILIAL("TS3"))
   Endif
   If lTSJTable
      cFilTrTSJ := IIf(lTSJexclus,M->TQ2_FILDES, xFILIAL("TSJ"))
   Endif
   cFilTrTQQ := IIf(lTQQexclus,M->TQ2_FILDES, xFILIAL("TQQ"))  
   cFilTrTQR := IIf(lTQRexclus,M->TQ2_FILDES, xFILIAL("TQR"))
   cFilTrTQY := IIf(lTQYexclus,M->TQ2_FILDES, xFILIAL("TQY")) 
   
	If lTT8Tanque
		cFilTrTT8 := If(lTPYexclus,M->TQ2_FILDES, xFILIAL("TT8"))   
	EndIf
   
   If lTMSInt //TMS
      cFilTrDA3 := IIf(lDA3exclus,M->TQ2_FILDES, xFILIAL("DA3"))
      cFilTSX5M7 := IIf(lM7SX5exclus,M->TQ2_FILDES,"  ") 
      cFilTSX512 := IIf(l12SX5exclus,M->TQ2_FILDES,"  ") 
      cFilTrDUT := IIf(lDUTexclus,M->TQ2_FILDES, xFILIAL("DUT"))
   EndIf 
   
   If lTQSInt //Pneus
      cFilTrTQS := IIf(lTQSexclus,M->TQ2_FILDES, xFILIAL("TQS"))
      cFilTrTQT := IIf(lTQTexclus,M->TQ2_FILDES, xFILIAL("TQT")) 
      cFilTrTQU := IIf(lTQUexclus,M->TQ2_FILDES, xFILIAL("TQU"))
      cFilTrTQV := IIf(lTQVexclus,M->TQ2_FILDES, xFILIAL("TQV"))
      cFilTrTQZ := IIf(lTQZexclus,M->TQ2_FILDES, xFILIAL("TQZ"))
   EndIf 

EndIf                                                   

//----------Tabelas da Microsiga
cFilTrAC9 := IIf(lAC9exclus,M->TQ2_FILDES, xFILIAL("AC9"))
cFilTrACB := IIf(lACBexclus,M->TQ2_FILDES, xFILIAL("ACB"))
cFilTrCTT := IIf(lCTTexclus,M->TQ2_FILDES, xFILIAL("CTT"))
cFilTrSI3 := IIf(lSI3exclus,M->TQ2_FILDES, xFILIAL("SI3"))
cFilTrQDH := IIf(lQDHexclus,M->TQ2_FILDES, xFILIAL("QDH"))
cFilTrSA1 := IIf(lSA1exclus,M->TQ2_FILDES, xFILIAL("SA1"))
cFilTrSA2 := IIf(lSA2exclus,M->TQ2_FILDES, xFILIAL("SA2"))
cFilTrSAH := IIf(lSAHexclus,M->TQ2_FILDES, xFILIAL("SAH"))
cFilTrSB1 := IIf(lSB1exclus,M->TQ2_FILDES, xFILIAL("SB1"))
cFilTrSHB := IIf(lSHBexclus,M->TQ2_FILDES, xFILIAL("SHB"))
cFilTrSH1 := IIf(lSH1exclus,M->TQ2_FILDES, xFILIAL("SH1"))
cFilTrSH4 := IIf(lSH4exclus,M->TQ2_FILDES, xFILIAL("SH4"))
cFilTrSH7 := IIf(lSH7exclus,M->TQ2_FILDES, xFILIAL("SH7"))
cFilTrSN1 := IIf(lSN1exclus,M->TQ2_FILDES, xFILIAL("SN1"))

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A550GLOG  ³ Autor ³ Ricardo Dal Ponte     ³ Data ³26/12/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Grava Log de Inconsistencias                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAMNT                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A550GLOG(cINCONS, cORIGEM, cFILORI, cFILDES, cMODO)

	dbSelectArea(cAliTRBIn)
	
	(cAliTRBIn)->( dbAppend() )
	
	(cAliTRBIn)->INCONS := cIncons
	(cAliTRBIn)->ORIGEM := cOrigem
	(cAliTRBIn)->FILORI := cFilOri
	(cAliTRBIn)->FILDES := cFilDes
	
	If Empty(cModo)
		(cAliTRBIn)->MODO := ""
	Else
		If cModo
			(cAliTRBIn)->MODO   := "E"
		Else
			(cAliTRBIn)->MODO   := "C"
		EndIf
	EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A550RIMP  ³ Autor ³ Ricardo Dal Ponte     ³ Data ³ 29/12/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Imprime os problemas encontrados na transferencia           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³A550CONOK                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A550RIMP()

Local cString  := "SA1"
Local cdesc1   := STR0167 //"Geracao de inconsistencias encontradas durante o processo de Checagem"
Local cdesc2   := STR0168 //"dos registros relacionados a filial origem/destino"
Local cdesc3   := " "
Local wnrel    := "MNTA550"

Private aReturn  := {STR0169,1,STR0170, 1, 2, 1, "",1 }  //"Zebrado"###"Administracao"
Private nLastKey := 0
Private Tamanho  := "G"
Private nomeprog := "MNTA550"
Private Titulo   := STR0171+" " + Alltrim(cBEMREL)  //"Inconsistencias Encontradas para a Transferencia do Bem:"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:=SetPrint(cString,wnrel,,titulo,cDesc1,cDesc2,cDesc3,.F.,"")
If nLastKey == 27
   Set Filter To
   Return
EndIf
SetDefault(aReturn,cString)
RptStatus({|lEnd| A550RIT(@lEnd,wnRel,titulo,tamanho)},titulo)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A550RIT   ³ Autor ³ Ricardo Dal Ponte     ³ Data ³29/12/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Chamada do Relat¢rio                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³A550RIMP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A550RIT(lEnd,wnRel,titulo,tamanho)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cRodaTxt := ""
nCntImpr := 0
nAtual   := 0
contador := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis para controle do cursor de progressao do relatorio ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTotRegs := 0
nMult    := 1
nPosAnt  := 4
nPosAtu  := 4
nPosCnt  := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
li := 80
m_pag := 1
lEnd := .f.

CABEC1 := STR0172 //"Tabela                           Inconsistencia                                                                                                                                             FilOri?  FilDes?  Modo Arq"
CABEC2 := " "
ntipo  := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se deve comprimir ou nao                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo  := IIF(aReturn[4]==1,15,18)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta os Cabecalhos                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

/*/
          1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         20        210     220
01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
*****************************************************************************************************************************************************************************************************************************
                                                                                                                       																														  xxxxx.:   xx
xxx/xxxxxxx/xxxxx                                                      Inconsitencias Encontradas na Filial Destino                                   															 			  xxxxx: xx/xx/xx
xxxx...: xx:xx:xx                                                                                              																													       xxxxxx: xx/xx/xx
*****************************************************************************************************************************************************************************************************************************
 Tabela                           Inconsistencia                                                                                                                                             FilOri?  FilDes?  Modo Arq
 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX   XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX     XXXX     XXXX     XXXXXXXX
                                  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX     XXXX     XXXX     XXXXXXXX
                                  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX     XXXX     XXXX     XXXXXXXX

 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX   XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX     XXXX     XXXX     XXXXXXXX
                                  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX     XXXX     XXXX     XXXXXXXX
                                  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX     XXXX     XXXX     XXXXXXXX
******************************************************************************************************************************************************************************************************************************
*/

cBEMREL  := " "
lPRIMEI  := .T.
dbSelectArea(cAliTRBIn)
dbGoTop()
SetRegua(LastRec())
While !Eof()
   IncRegua()

   NgSomali(58)

   @li,000 Psay Substr((cAliTRBIn)->ORIGEM, 1, 30)
   @li,033 Psay Substr((cAliTRBIn)->INCONS, 1, 150)
   
   If (cAliTRBIn)->FILORI == "X"
      @li,188 Psay "XX"
   Else
      @li,188 Psay (cAliTRBIn)->FILORI
   EndIf

   If (cAliTRBIn)->FILDES == "X"
      @li,197 Psay "XX"
   Else
      @li,197 Psay (cAliTRBIn)->FILDES
   EndIf

   If (cAliTRBIn)->MODO = "E"
      @li,124 Psay STR0173 //"EXCLUSIV."
	  
   ElseIf (cAliTRBIn)->MODO = "C"
      @li,125 Psay STR0174 //"COMPART."
	EndIf   
   
   dbSelectArea(cAliTRBIn)
   dbskip()  
End

RODA(nCNTIMPR,cRODATXT,TAMANHO) 

Set Filter To
Set Device To Screen   
If aReturn[5] == 1
   Set Printer To
   dbCommitAll()
   OurSpool(wnrel)
EndIf

MS_FLUSH()

Return Nil    

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ReportDef ³ Autor ³ Ricardo Dal Ponte     ³ Data ³12/01/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Define as secoes impressas no relatorio                     ³±±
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
Static Function ReportDef()

	Local oReport
	Local oSection1
	Local oSection2
	Local oCell

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Criacao do componente de impressao                                      ³
	//³                                                                        ³
	//³TReport():New                                                           ³
	//³ExpC1 : Nome do relatorio                                               ³
	//³ExpC2 : Titulo                                                          ³
	//³ExpC3 : Pergunte                                                        ³
	//³ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ³
	//³ExpC5 : Descricao                                                       ³
	//³                                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	oReport := TReport():New("MNTA550",OemToAnsi(STR0175),"",{|oReport| ReportPrint(oReport)},STR0176)  //"Transferência de Bens entre Filiais"###"Destina-se a imprimir as inconsistencias encontradas durante o processo de checagem dos registros relacionados a filial origem/destino"

	Pergunte(oReport:uParam,.F.)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Criacao da secao utilizada pelo relatorio                               ³
	//³                                                                        ³
	//³TRSection():New                                                         ³
	//³ExpO1 : Objeto TReport que a secao pertence                             ³
	//³ExpC2 : Descricao da seçao                                              ³
	//³ExpA3 : Array com as tabelas utilizadas pela secao. A primeira tabela   ³
	//³        sera considerada como principal para a seção.                   ³
	//³ExpA4 : Array com as Ordens do relatório                                ³
	//³ExpL5 : Carrega campos do SX3 como celulas                              ³
	//³        Default : False                                                 ³
	//³ExpL6 : Carrega ordens do Sindex                                        ³
	//³        Default : False                                                 ³
	//³                                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Criacao da celulas da secao do relatorio                                ³
	//³                                                                        ³
	//³TRCell():New                                                            ³
	//³ExpO1 : Objeto TSection que a secao pertence                            ³
	//³ExpC2 : Nome da celula do relatório. O SX3 será consultado              ³
	//³ExpC3 : Nome da tabela de referencia da celula                          ³
	//³ExpC4 : Titulo da celula                                                ³
	//³        Default : X3Titulo()                                            ³
	//³ExpC5 : Picture                                                         ³
	//³        Default : X3_PICTURE                                            ³
	//³ExpC6 : Tamanho                                                         ³
	//³        Default : X3_TAMANHO                                            ³
	//³ExpL7 : Informe se o tamanho esta em pixel                              ³
	//³        Default : False                                                 ³
	//³ExpB8 : Bloco de código para impressao.                                 ³
	//³        Default : ExpC2                                                 ³
	//³                                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	oSection1 := TRSection():New( oReport,, {cAliTRBIn} )
	
		TRCell():New(oSection1, cAliTRBIn + "->ORIGEM"	,(cAliTRBIn)	,STR0177	,"@!" ,30, /*lPixel*/,/*{|| code-block de impressao }*/) //"Tabela"
		TRCell():New(oSection1, ""							,""				,""			,"@!" ,2, /*lPixel*/,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1, cAliTRBIn + "->INCONS"	,(cAliTRBIn)	,STR0178	,"@!" ,150,/*lPixel*/,/*{|| code-block de impressao }*/)  //"Inconsistencia"
		TRCell():New(oSection1, ""							,""				,""	       ,"@!" ,2, /*lPixel*/,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1, "cFILORI"         		,""				,STR0179	,"@!" ,7,,{||cFILORI})  //"FilOri?"
		TRCell():New(oSection1, ""							,""				,""	       ,"@!" ,2, /*lPixel*/,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1, "cFILDES"         		,""				,STR0180	,"@!" ,7,,{||cFILDES})  //"FilDes?"
		TRCell():New(oSection1, ""							,""				,""	       ,"@!" ,2, /*lPixel*/,/*{|| code-block de impressao }*/)
		TRCell():New(oSection1, "cMODO"           		,""				,STR0181	,"@!" ,8,,{||cMODO})  //"Modo Arq"

Return oReport 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ReportPrint³ Autor ³ Ricardo Dal Ponte     ³ Data ³13/09/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Chamada do Relat¢rio                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMNT                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportPrint(oReport)

	Local oSection1 := oReport:Section(1)
	Local oSection2 := oReport:Section(2)
	Local cCUSTO, cTRABALHO, cFAMILIA, cBEM, cIRREGU

	Private cOBS
	
	Processa({|lEND|},STR0182+"...")  //"Processando Arquivo"

	dbSelectArea(cAliTRBIn)
	dbGoTop()

	oReport:cTitle := STR0171+" " + Alltrim(cBEMREL)  //"Inconsistencias Encontradas para a Transferencia do Bem:"
	oReport:SetMeter( LastRec() )

	lPVEZ := .T.
	
	While !EoF() .And. !oReport:Cancel()
		oReport:IncMeter()
		
		If lPVEZ = .T.
			oSection1:Init()
			lPVEZ := .f.
		EndIf

		cFilOri := ""
		cFilDes := ""
		cModo   := ""
		cFilOri := IIf( (cAliTRBIn)->FILORI == "X", "XX", (cAliTRBIn)->FILORI )
		cFILDES := IIf( (cAliTRBIn)->FILDES == "X", "XX", (cAliTRBIn)->FILDES )

		If (cAliTRBIn)->MODO == "E"
			
			cModo := STR0173 //"EXCLUSIV."
			
		ElseIf (cAliTRBIn)->MODO == "C"
			
			cModo := STR0174 //"COMPART."
			
		EndIf

		oSection1:PrintLine()

		dbSKIP()
	End

	oSection1:Finish()
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A550CRECOM³ Autor ³ Ricardo Dal Ponte     ³ Data ³29/12/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Faz a validacao da causa da remocao do componente           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA550                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A550CRECOM()    
    
If !Empty(cCAUSAREMC)
	dbSelectArea("ST8")
	dbSetOrder(01)
	If !dbSeek(xFilial("ST8")+cCAUSAREMC+"C")
	   MsgStop(STR0183,STR0022)  //"Causa de Remocao invalida."###"NAO CONFORMIDADE"
	   Return .F.
	EndIf
	cNOMECAU := ST8->T8_NOME
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A550ATIVFI³ Autor ³ Ricardo Dal Ponte     ³ Data ³ 25/08/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Faz a transferencia do Ativo Fixo 					           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA550                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A550ATIVFI()
Local aDadosAuto := {}		// Array com os dados a serem enviados pela MsExecAuto() para gravacao automatica 
Local aOldArea := GetArea()

Private lMsHelpAuto := .t.	// Determina se as mensagens de help devem ser direcionadas para o arq. de log
Private lMsErroAuto := .f.	// Determina se houve alguma inconsistencia na execucao da rotina em relacao aos

_nRecnoSN1 := MNT550ATFI(xFilial("SN1"))

If _nRecnoSN1 <> 0
	dbSelectArea("SN1")
	dbGoTo(_nRecnoSN1)

	dbSelectArea("SN3")
	dbSetOrder(01)
	dbSeek(xFilial("SN3")+SN1->N1_CBASE+SN1->N1_ITEM)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ O exemplo abaixo foi considerado passando somente dados de conta contabil e centro de custo, caso ³
	//³ necessario passar os campos referentes a itens contabeis e classes de valores.                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aDadosAuto:= {	{'N3_CBASE', SN1->N1_CBASE		, Nil},;	// Codigo base do ativo //"0000000002"
					{'N3_ITEM'    , SN1->N1_ITEM 		, Nil},;	// Item sequencial do codigo bas do ativo //"0001"
					{'N4_DATA' 	  , dDATABASE			, Nil},;	// Data de aquisicao do ativo
					{'N3_CCUSTO'  , SN3->N3_CCUSTO	, Nil},;	// Centro de Custo de Despesa
					{'N3_CCONTAB' , SN3->N3_CCONTAB	, Nil},;	// Conta Contabil
					{'N3_CCORREC' , SN3->N3_CCORREC	, Nil},;	// Conta de Correcao do Bem
					{'N3_CDEPREC' , SN3->N3_CDEPREC	, Nil},;	// Conta Despesa Depreciacao
					{'N3_CCDEPR'  , SN3->N3_CCDEPR	, Nil},;	// Conta Depreciacao Acumulada
					{'N3_CDESP'   , SN3->N3_CDESP		, Nil},;	// Conta Correcao Depreciacao
					{'N3_CUSTBEM' , SN3->N3_CUSTBEM	, Nil},;	// Centro de Custo da Conta do Bem
					{'N3_CCCORR'  , SN3->N3_CCCORR	, Nil},;	// Centro Custo Correcao Monetaria
					{'N3_CCDESP'  , SN3->N3_CCDESP	, Nil},;	// Centro Custo Despesa Depreciacao  
					{'N3_CCCDEP'  , SN3->N3_CCCDEP	, Nil},;	// Centro Custo Despesa Acumulada
					{'N3_CCCDES'  , SN3->N3_CCCDES	, Nil},;	// Centro Custo Correcao Depreciacao 
					{'N1_GRUPO'   , SN1->N1_GRUPO	  	, Nil},;	// Codigo do Grupo do Bem
					{'N1_LOCAL'   , SN1->N1_LOCAL	  	, Nil},;	// Localizacao do Bem
					{'N1_NFISCAL' , SN1->N1_NFISCAL	, Nil},;	// Numero da NF
					{'N1_NSERIE'  , SN1->N1_NSERIE 	, Nil},;	// Serie da NF
					{'N3_FILIAL'  , M->TQ2_FILDES 	, Nil}}
	If !lAtfExecAuto
		MSExecAuto({|x, y, z| AtfA060(x, y, z)},aDadosAuto, 4)
	EndIf
	
	dbSelectArea("SN4")
	dbSetOrder(1)
	If dbSeek(xFilial("SN4")+SN1->N1_CBASE+SN1->N1_ITEM)
		While !EoF() .And. SN4->N4_CBASE+SN4->N4_ITEM == SN1->N1_CBASE+SN1->N1_ITEM
			If FieldPos("N4_HORA") > 0
				RecLock("SN4", .F.)
				SN4->N4_HORA := M->TQ2_HORATR
				MsUnLock("SN4")
			EndIf
			dbSelectArea("SN4")
			dbSkip(1)
		End While
	EndIf
	If lMsErroAuto
		_nRecnoSN1 := MNT550ATFI(xFilial("SN1",M->TQ2_FILDES))
		If _nRecnoSN1 == 0 //Se a inconsistencia for impeditiva para transferencia, mostra a mensagem. Caso contrario, o ATF ja foi transferido
			MostraErro()
			RestArea(aOldArea)
			Return .f.
		Endif
	Endif
Endif

RestArea(aOldArea)

Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A550ATIVFI³ Autor ³ Ricardo Dal Ponte     ³ Data ³ 25/08/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Faz a transferencia do Ativo Fixo 					           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA550                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MNT550ATFI(_cFilSN1)
Local aOldArea := GetArea()
Local _nRecnoSN1 := 0

#IFNDEF TOP
	cIndex := CriaTrab(NIL,.F.)
	cQuery := ' SN1->N1_CODBEM == "' + M->TQ2_CODBEM + '" .AND. SN1->N1_FILIAL == "' + _cFilSN1 + '"'
	IndRegua('SN1',cIndex,'N1_CODBEM',,cQuery) //-- "Selecionando Registros..."

	dbSelectArea('SN1')
	dbGoTop()
	If !Eof()
		_nRecnoSN1 := SN1->(Recno())
	Endif

	If File(cIndex+OrdBagExt())
		Ferase(cIndex+OrdBagExt())
	EndIf
#ELSE
	cAliasQry := GetNextAlias()
	cQuery := " SELECT R_E_C_N_O_ FROM "+RetSQLName("SN1")
	cQuery += " WHERE N1_CODBEM = '" + M->TQ2_CODBEM + "'"
	cQuery += " AND D_E_L_E_T_ = '' "
	cQuery += " AND N1_FILIAL  = '" + _cFilSN1 + "'"
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)

	dbSelectArea(cAliasQry)
	dbGoTop()
	If !Eof()
		_nRecnoSN1 := (cAliasQry)->R_E_C_N_O_
	Endif

	(cAliasQry)->(dbCloseArea())
#ENDIF

RestArea(aOldArea)

Return _nRecnoSN1
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fIniCjnHdr³ Autor ³ Jackson Machado       ³ Data ³ 06/12/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Deixa inativos os conjuntos hidraulicos relacionados ao bem.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA550                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fIniCjnHdr(cCodBem,cFilAnt,cFilPos)
Local aArea     := GetArea()
Local cFamilia  := ""
Local cTurno    := ""
Local cFornec   := ""
Local cLojaFor  := ""
Local dDataComp := ""
Local cAnoFab   := ""
Local cFabric   := ""
Local cModelo   := ""
Default cCodBem := ""

dbSelectArea("ST9")
dbSetOrder(1)
If dbSeek(cFilAnt+cCodBem)
	cFamilia  := ST9->T9_CODFAMI
	cTurno    := ST9->T9_CALENDA
	cFornec   := ST9->T9_FORNECE
	cLojaFor  := ST9->T9_LOJA
	dDataComp := ST9->T9_DTCOMPR
	cAnoFab   := ST9->T9_ANOFAB
	cFabric   := ST9->T9_FABRICA
	cModelo   := ST9->T9_MODELO	
Endif

dbSelectArea("TKS")
dbSetOrder(6)
If dbSeek(cFilAnt+cCodBem)
	While !Eof() .and. AllTrim(TKS->TKS_BEM) == AllTrim(cCodBem)
		RecLock("TKS",.F.)
		TKS->TKS_SITUAC := "2"
		MsUnLock("TKS")
	
		dbSelectArea("TLD")
		dbSetOrder(2)
		If dbSeek(xFilial("TLD")+TKS->TKS_CODCJN)
			While !Eof() .and. TLD->TLD_CODEXT == TKS->TKS_CODCJN
				If TLD->TLD_CATEGO <> "2"
					dbSkip()
					Loop
				Endif
				If !Empty(TLD->TLD_DTREAL)
					dbSkip()
					Loop
				Endif
				RecLock("TLD",.F.)
				TLD->TLD_SITUAC := "3"
				TLD->(MsUnLock())
				dbSkip()
			End
		Endif
		
		dbSelectArea("TKS")
		dbSkip()
	End
Elseif dbSeek(cFilPos+cCodBem)
	While !Eof() .and. AllTrim(TKS->TKS_BEM) == AllTrim(cCodBem)
		RecLock("TKS",.F.)
		TKS->TKS_FAMCJN := If(!Empty(cFamilia) .and. AllTrim(TKS->TKS_FAMCJN) <> AllTrim(cFamilia),cFamilia,TKS->TKS_FAMCJN)
		TKS->TKS_TURCJN := If(!Empty(cTurno) .and. AllTrim(TKS->TKS_TURCJN) <> AllTrim(cTurno),cTurno,TKS->TKS_TURCJN)
		TKS->TKS_FORNEC := If(!Empty(cFornec) .and. AllTrim(TKS->TKS_FORNEC) <> AllTrim(cFornec),cFornec,TKS->TKS_FORNEC)
		TKS->TKS_LOJA   := If(!Empty(cLojaFor) .and. AllTrim(TKS->TKS_LOJA) <> AllTrim(cLojaFor),cLojaFor,TKS->TKS_LOJA)
		TKS->TKS_DTCOMP := If(!Empty(dDataComp) .and. AllTrim(TKS->TKS_DTCOMP) <> AllTrim(dDataComp),dDataComp,TKS->TKS_DTCOMP)
		TKS->TKS_ANOFAB := If(!Empty(cAnoFab) .and. AllTrim(TKS->TKS_ANOFAB) <> AllTrim(cAnoFab),cAnoFab,TKS->TKS_ANOFAB)
		TKS->TKS_FABRIC := If(!Empty(cFabric) .and. AllTrim(TKS->TKS_FABRIC) <> AllTrim(cFabric),cFabric,TKS->TKS_FABRIC)
		TKS->TKS_MODELO := If(!Empty(cModelo) .and. AllTrim(TKS->TKS_MODELO) <> AllTrim(cModelo),cModelo,TKS->TKS_MODELO)
		TKS->TKS_CCCJN  := M->TQ2_CCUSTO
		TKS->TKS_SITUAC := "1"
		MsUnLock("TKS")
		dbSelectArea("TLD")
		dbSetOrder(2)
		If dbSeek(xFilial("TLD")+TKS->TKS_CODCJN)
			While !Eof() .and. TLD->TLD_CODEXT == TKS->TKS_CODCJN
				If TLD->TLD_CATEGO <> "2"
					dbSkip()
					Loop
				Endif
				If !Empty(TLD->TLD_DTREAL)
					dbSkip()
					Loop
				Endif
				RecLock("TLD",.F.)
				TLD->TLD_SITUAC := "1"
				TLD->(MsUnLock())
				dbSkip()
			End
		Endif
		
		dbSelectArea("TKS")
		dbSkip()
	End
Endif

RestArea(aArea)
Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³fTrocaFil ³ Autor ³ Jackson Machado       ³ Data ³ 21/12/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Troca a variavel cFilAnt.											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³MNTA550                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fTrocaFil(nTip)

If nTip == 1
	cFilAnt := cOldFil
Elseif nTip == 2
	cFilAnt := M->TQ2_FILDES
Endif

Return .T.

//---------------------------------------------------------------------
/*/{Protheus.doc} A550CTTT

Validação CTT - CENTROS DE CUSTO, se a tabela CTT estiver exclusiva,
verifica se a filial destino contém os centros de custo correspondentes ao 
da filial origem.

@author Felipe Helio dos Santos
@since 13/08/13
@version MP11
@return Lógico
/*/
//---------------------------------------------------------------------
Function A550CTTT(aAutoTrans)

	Local aArea := GetArea()
	Local cCcCusto := SN3->N3_CCUSTO
	Local cCUSTBem := SN3->N3_CUSTBEM
	Local cCcOrr   := SN3->N3_CCCORR
	Local cCcDep   := SN3->N3_CCCDEP
	Local cCcDes   := SN3->N3_CCCDES

	Local lBemAtivo := GetMv("MV_NGMNTAT") $ "1#3"

	If lAtfExecAuto
		If lTAuto
			cCcCusto := aAutoTrans[5][1]
			cCUSTBem := aAutoTrans[5][2][2]
			cCcOrr   := aAutoTrans[5][2][3]
			cCcDep   := aAutoTrans[5][2][4]
			cCcDes   := aAutoTrans[5][2][5]
		Else
			cCcCusto := aAutoTrans[5][1]
			cCUSTBem := aAutoTrans[5][2]
			cCcOrr   := aAutoTrans[5][3]
			cCcDep   := aAutoTrans[5][4]
			cCcDes   := aAutoTrans[5][5]
		EndIF
	EndIf

//verifica se o bem possui um ativo
	dbSelectArea("ST9")
	dbSetOrder(1)
	If dbSeek(M->TQ2_FILORI + M->TQ2_CODBEM)
	
		dbSelectArea("CTT")
		dbSetOrder(01)
	
	//Verifica se o centro de custo do ativo existe na filial de transferencia
		If lBemAtivo .And. !Empty(ST9->T9_CODIMOB) .And. !Empty(aAutoTrans)
		
			If !DbSeek(M->TQ2_FILDES+cCcCusto)
				A550GLOG(STR0197+" "+AllTrim(cCcCusto)+" "+STR0202, STR0203, M->TQ2_FILORI, M->TQ2_FILDES, lCTTexclus)
			EndIf
		
			If !DbSeek(M->TQ2_FILDES+cCUSTBem)
				A550GLOG(STR0198+" "+AllTrim(cCUSTBem)+" "+STR0202, STR0203, M->TQ2_FILORI, M->TQ2_FILDES, lCTTexclus)
			EndIf
		
			If !DbSeek(M->TQ2_FILDES+cCcOrr)
				A550GLOG(STR0199+" "+AllTrim(cCcOrr)+" "+STR0202, STR0203, M->TQ2_FILORI, M->TQ2_FILDES, lCTTexclus)
			EndIf
		
			If !DbSeek(M->TQ2_FILDES+cCcDep)
				A550GLOG(STR0200+" "+AllTrim(cCcDep)+" "+STR0202, STR0203, M->TQ2_FILORI, M->TQ2_FILDES, lCTTexclus)
			EndIf
		
			If !DbSeek(M->TQ2_FILDES+cCcDes)
				A550GLOG(STR0201+" "+AllTrim(cCcDes)+" "+STR0202, STR0203, M->TQ2_FILORI, M->TQ2_FILDES, lCTTexclus)
			EndIf
		
		Else
	
			If !dbSeek(M->TQ2_FILDES + M->TQ2_CCUSTO)
				A550GLOG(STR0197+" "+AllTrim(M->TQ2_CCUSTO)+" "+STR0202, STR0203, M->TQ2_FILORI, M->TQ2_FILDES, lCTTexclus)
			EndIf
		
		EndIf
	
	EndIf

	RestArea(aArea)

Return .T.

//--------------------------------------------------------------------
/*/{Protheus.doc} A550VLDCAN
Função chamada no ATFA060, faz as consistências e apaga os registros
causados pela transferência.

@param Código do bem que está na SN1
@param Código do ativo
@param Data da movimentação
@param Hora da movimentação
@param Filial Origem
@param Filial Destino
@param Indica se é trasnferencia(.F.) ou movimentação(.T.)

@author NG Informática
@since 18/11/14
@version MP11
@return aRet: array de duas posições sendo a 1ª lógica, indicando
sucesso ou erro e a segunda posição string, contendo uma mensagem.
/*/
//--------------------------------------------------------------------
Function A550VLDCAN(cCodBem, cCBase, dData, cHora, cFilOri, cFilDest, lMovim)

	Local aRet := {.T., ""}
	Local lContador1 := lContador2 := .F.
	Local aArea := GetArea()
	Default cFilOri := ""
	Default cFilDest := ""
	Default lMovim := .F.

	dbSelectArea("STP")
	dbSetOrder(2)
	If dbSeek( xFilial("STP") + cCodBem)
		lContador1 := .T.
	EndIf

	dbSelectArea("TPP")
	dbSetOrder(2)
	If dbSeek( xFilial("TPP") + cCodBem)
		lContador2 := .T.
	EndIf

	//Consiste contador 1, se existir...
	If lContador1
		If !lMovim
			dbSelectArea("STP")
			dbSetOrder(9)
			If dbSeek( cCodBem + DtoS(dData) + cHora )
				While !EoF() .And. STP->TP_CODBEM == cCodBem .And. STP->TP_DTLEITU == dData .And. STP->TP_HORA == cHora
					IF STP->TP_FILIAL == cFilOri .Or. STP->TP_FILIAL == cFilDest
						RecLock("STP", .F.)
						dbDelete()
						MsUnlock("STP")
					EndIf
					STP->(dbSkip())
				End While
			EndIf
		Else
			dbSelectArea("STP")
			dbSetOrder(5)
			If dbSeek( xFilial("STP") + cCodBem + DtoS(dData) + cHora )
				dbSkip()
				If STP->TP_CODBEM <> cCodBem
					dbSkip(-1)
					RecLock("STP", .F.)
					dbDelete()
					MsUnlock("STP")
				Else
					aRet[1] := .F.
					aRet[2] := "Existe um lançamento de contador 1"+;
				              " posterior a esta Transferência, sendo"+;
				              " assim, não é possível cancelar a mesma."
				EndIf
			EndIf
		EndIf
	EndIf

	//Consiste contador 2, se existir...
	If lContador2 .And. aRet[1]
		dbSelectArea("TPP")
		dbSetOrder(5)
		If dbSeek( IIf(!lMovim, cFilDest, xFilial("TPP")) + cCodBem + DtoS(dData) + cHora )
			dbSkip()
			If TPP->TPP_CODBEM <> cCodBem
				dbSkip(-1)
				RecLock("TPP", .F.)
				dbDelete()
				MsUnlock("TPP")
			Else
				aRet[1] := .F.
				aRet[2] := "Existe um lançamento de contador 2"+;
							" posterior a esta Transferência, sendo"+;
							" assim, não é possível cancelar a mesma."
			EndIf
		EndIf
	EndIf

	If aRet[1]
		dbSelectArea("TPN")
		dbSetOrder(01)
		If dbSeek( IIf(!lMovim, cFilDest, xFilial("TPN")) + cCodBem + DtoS(dData) + cHora )
			dbSkip()
			If TPN->TPN_CODBEM <> cCodBem
				dbSkip(-1)
				RecLock("TPN", .F.)
				dbDelete()
				MsUnlock("TPN")
				dbSkip(-1)
				If TPN->TPN_CODBEM == cCodBem
					dbSelectArea("ST9")
					dbSetOrder(1)
					If dbSeek(xFilial("ST9")+TPN->TPN_CODBEM)
						Reclock("ST9",.F.)
						ST9->T9_CCUSTO := TPN->TPN_CCUSTO
						MsUnlock("ST9")
					EndIf
				EndIf
			Else
				cLogErro := "Existe uma Movimentação posterior a"+;
			 	            " que está sendo cancelada, não é"+;
				            " possível completar o Cancelamento."
			EndIf
		EndIf
	EndIf
	
	// Verifica TQ2 só se for transferencia.
	If aRet[1] .And. !lMovim
		dbSelectArea("TQ2")
		dbSetOrder(1)
		If dbSeek( xFilial("TQ2") + cCodBem + DtoS(dData) + cHora )
			dbSkip()
			If TQ2->TQ2_CODBEM <> cCodBem
				dbSkip(-1)
				RecLock("TQ2", .F.)
				dbDelete()
				MsUnlock("TQ2")
			Else	
				aRet[1] := .F.
				aRet[2] := "Existe uma Transferência posterior a"+;
				           " que está sendo cancelada, não é"+;
				           " possível completar o cancelamento."
			EndIf
		EndIf
	EndIf
	
	// Atualiza a tabela de bens.
	If aRet[1] .And. !lMovim
		dbSelectArea("ST9")
		dbSetOrder(1)
		If dbSeek( cFilOri + cCodBem)
			RecLock("ST9", .F.)
			ST9->T9_STATUS := Space(TAMSX3("T9_STATUS")[1])
			ST9->T9_SITBEM := "A"
			MsUnlock("ST9")
		EndIf
		If dbSeek( cFilDest + cCodBem)
			RecLock("ST9", .F.)
			dbDelete()
			MsUnlock("ST9")	
		EndIf
	EndIf

	RestArea(aArea)

Return aRet