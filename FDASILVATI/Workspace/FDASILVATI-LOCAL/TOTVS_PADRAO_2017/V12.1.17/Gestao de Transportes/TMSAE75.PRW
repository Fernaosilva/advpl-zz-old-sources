#INCLUDE "protheus.ch"
#INCLUDE "TMSAE75.ch"

#DEFINE EA_MARCA   1
#DEFINE EA_CGCREM  2
#DEFINE EA_NUMNFC  3
#DEFINE EA_SERNFC  4
#DEFINE EA_LOTEDI  5
#DEFINE EA_QTDVOL  6
#DEFINE EA_PESO    7
#DEFINE EA_PESOM3  8
#DEFINE EA_VALOR   9
#DEFINE EA_CGCDES 10
#DEFINE EA_DESPRO 11
#DEFINE EA_STADE5 12
#DEFINE EA_CODPRO 13
#DEFINE EA_CODEMB 14
#DEFINE EA_SERTMS 15
#DEFINE EA_DESSVT 16
#DEFINE EA_TIPTRA 17
#DEFINE EA_DESTPT 18
#DEFINE EA_SERVIC 19
#DEFINE EA_DESSER 20
#DEFINE EA_CODCLI 21
#DEFINE EA_LOJCLI 22
#DEFINE EA_TIPFRE 23
#DEFINE EA_CGCDEV 24
#DEFINE EA_SELORI 25
#DEFINE EA_EMINFC 26
#DEFINE EA_RECDE5 27
#DEFINE EA_NOMREM 28
#DEFINE EA_NOMDES 29
#DEFINE EA_EDIAUT 30
#DEFINE EA_EDILOT 31
#DEFINE EA_EDIFRT 32
#DEFINE EA_FILORI 33
#DEFINE EA_LOTNFC 34
#DEFINE EA_NUMCOT 35
#DEFINE EA_NFEID  36
#DEFINE EA_CGCCON 37
#DEFINE EA_NOMCON 38
#DEFINE EA_CGCDPC 39
#DEFINE EA_NOMDPC 40
#DEFINE EA_SEQEND 41
#DEFINE EA_OBSAUT 42
#DEFINE EA_SQIDES 43
#DEFINE EA_VALSEG 44
#DEFINE EA_FILDPC 45
#DEFINE EA_CTRDPC 46
#DEFINE EA_METRO3 47
#DEFINE EA_BASEIC 48
#DEFINE EA_VALICM 49
#DEFINE EA_BASIST 50
#DEFINE EA_VALIST 51
#DEFINE EA_EMINFE 52
#DEFINE EA_CODNFE 53
#DEFINE EA_NFELET 54

#DEFINE EA_TIPAGD 55
#DEFINE EA_DATAGD 56
#DEFINE EA_PRDAGD 57
#DEFINE EA_INIAGD 58
#DEFINE EA_FIMAGD 59
#DEFINE EA_MOTAGD 60

#DEFINE EA_CODNEG 61
#DEFINE EA_KM     62
#DEFINE EA_PESLIQ 63

//-- added on 2018-02-09
#DEFINE EA_CGCEXP 64
#DEFINE EA_CGCREC 65

#DEFINE LT_QTDLOT  1
#DEFINE LT_CGCREM  2
#DEFINE LT_CGCDES  3
#DEFINE LT_FILORI  4
#DEFINE LT_LOTNFC  5
#DEFINE LT_CALLOT  6
#DEFINE LT_RECDE5  7
#DEFINE LT_LOTEDI  8

#DEFINE GC_LOTEDI  1
#DEFINE GC_FILORI  2
#DEFINE GC_NUMCOT  3
#DEFINE GC_CMPCOT  4
#DEFINE GC_CABCOT  5
#DEFINE GC_ITECOT  6
#DEFINE GC_TIPVEI  7
#DEFINE GC_COTOK   8

#DEFINE DADOSCOT  1
#DEFINE PRODCOT   2
#DEFINE TIPVEICOT 5
#DEFINE FRTCMPCOT 7

#DEFINE CODPASCMP 1
#DEFINE VALPASCMP 2
#DEFINE TIPVALCMP 3
#DEFINE LOTEDICMP 4

Static lTMSItCt := Iif(FindFunction("TmsUniNeg"),TmsUniNeg(),.F.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSAE75  ³ Autor ³ Gustavo Almeida     ³ Data ³ 08/06/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ EDI - Notas Fiscais Importadas - Automatico                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAE75()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGATMS                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSAE75()

Local oSelf
Local cFunction    := "TMSAE75"
Local cPerg        := "TMSAE75"
Local bProcess     := { |oSelf| TMSAE75Prc(oSelf) }
Local cDescription := STR0001   //" Este programa tem como objetivo processar os documentos dos clientes recebidos por EDI, 
                                // gerando documento de transporte do cliente e calculando o frete, conforme as configurações 
                                // de perfil do cliente. "
Private aItensEDI  := {}
Private nTItens    := 65
Private aValInf    := {}
Private cSerTms    := ""
Private cTipTra    := ""
Private cTitle     := STR0002 //"EDI - Automático"
Private cCadastro  := OemToAnsi(STR0002)  //"EDI - Automático"

If FindFunction('TMSChkVer') .And. TMSChkVer('11','R5')
	tNewProcess():New( cFunction, cTitle, bProcess, cDescription, cPerg )
Else
	Aviso(STR0041, STR0042 + Chr(10)+Chr(13) + STR0043, {STR0044}, 1) //"Versão Protheus" "Versão do sistema atual é inferior a 11.5" "Atualize o sistema!" "Ok"
EndIf

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSAE75Prc  ³ Autor ³ Gustavo Almeida   ³ Data ³09/06/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processamento EDI - Automatico                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAE75                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSAE75Prc(oSelf)

//-- Dialog
Local oOk      := LoadBitMap(GetResources(),"LBOK")
Local oNo      := LoadBitMap(GetResources(),"LBNO")
Local oDlg
Local oPanel

//-- Controle de dimensoes de objetos
Local aObjects := {}
Local aInfo    := {}
Local aPosObj  := {}
Local aSize    := {}
Local aButtons := {}
Local aSetKey  := {}
Local lRet     := .T.
Local nOpca    := 0

Local nCntFor  := 0
Local aRetPE   := {}

Private oListBox   := Nil
Private lTodosMark := .F.   // Usado para o controle da marca de todos os documentos

//-- Variaveis totalizadoras
Private nVolumes   := 0
Private nPesReal   := 0
Private nPesCub    := 0
Private nPesLiq    := 0
Private nValMerc   := 0
Private nDoctos    := 0
Private oVolumes   := NIL
Private oPesReal   := NIL
Private oPesCub    := NIL
Private oPesLiq    := NIL
Private oValMerc   := NIL
Private oDoctos    := NIL

/* Seleção de itens do EDI */
TMSAE75Qry()

If Len(aItensEDI) == 0
	Alert(STR0003)  //"Não há documentos em aberto."
	lRet := .F.
EndIf

If lRet
	If mv_par05 == 1 //-- Selecionar as Notas
		//-- Funcoes em acoes relacionadas
		AAdd(aSetKey , { VK_F4    ,{|| TMSAE75Psq() } } )
		AAdd(aButtons, {'COMPTITL',{|| TMSAE75Psq() }, STR0004 , STR0005 }) //"Pesquisa - <F4>"###"Pesquisa"

		//-- Inclusao de botoes especificos
		If ExistBlock("TME75BUT")
			aRetPE := ExecBlock("TME75BUT",.F.,.F.)
			If	ValType(aRetPE) == "A"
				For nCntFor := 1 To Len(aRetPE)
					AAdd(aButtons,aRetPE[nCntFor])
				Next nCntFor
			EndIf
		EndIf
		//-- Dimensoes padroes
		aSize   := MsAdvSize()
		AAdd( aObjects, { 100, 020, .T., .F., .T.  } )
		AAdd( aObjects, { 100, 100, .T., .T. } )
		AAdd( aObjects, { 100, 020, .F., .F. } )
		aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
		aPosObj := MsObjSize( aInfo, aObjects,.T.)
		
		DEFINE MSDIALOG oDlg TITLE cCadastro FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL

		oPanel := TPanel():New(aPosObj[1,1],aPosObj[1,2],"",oDlg,,,,,CLR_WHITE,(aPosObj[1,3]), (aPosObj[1,4]), .T.,.T.)

		@ 005,005 CHECKBOX oAllMark VAR lTodosMark PROMPT STR0006 SIZE 168, 08; //"Marca/Desmarca Todos"
			                          ON CLICK( TMSAE75MRK(.T.) ) OF oPanel PIXEL 
		@ 007,080 SAY   STR0007  SIZE 40,9     OF oPanel PIXEL  //"Volumes:"
		@ 004,105 MSGET oVolumes VAR  nVolumes WHEN .F.  SIZE 30,9 OF oPanel PIXEL

		@ 007,145 SAY   STR0008  SIZE 40,9     OF oPanel PIXEL  //"Peso Real:"
		@ 004,175 MSGET oPesReal VAR  nPesReal PICTURE   PesqPict("DT6","DT6_PESO")   WHEN .F. SIZE 50,9 OF oPanel PIXEL

		@ 007,235 SAY   STR0009  SIZE 40,9     OF oPanel PIXEL  //"Peso Cubado:"
		@ 004,270 MSGET oPesCub  VAR nPesCub   PICTURE   PesqPict("DT6","DT6_PESOM3") WHEN .F. SIZE 50,9 OF oPanel PIXEL
		
		@ 007,325 SAY   STR0045  SIZE 40,9     OF oPanel PIXEL  //"Peso Líquido:"
		@ 004,365 MSGET oPesLiq  VAR nPesLiq   PICTURE   PesqPict("DT6","DT6_PESLIQ") WHEN .F. SIZE 50,9 OF oPanel PIXEL		
		
		@ 007,420 SAY   STR0010  SIZE 40,9     OF oPanel PIXEL  //"Vlr. Merc.:"
		@ 004,450 MSGET oValMerc VAR nValMerc  PICTURE   PesqPict("DT6","DT6_VALMER") WHEN .F. SIZE 50,9 OF oPanel PIXEL

		@ 007,510 SAY   STR0011  SIZE 50,9     OF oPanel PIXEL  //"Doctos.:"
		@ 004,540 MSGET oDoctos  VAR nDoctos   WHEN .F.  SIZE 20,9 OF oPanel PIXEL

		//-- Cabecalho dos campos
		@ aPosObj[2,1],aPosObj[2,2] LISTBOX oListBox Fields HEADER;
		"",;
		RetTitle("DE5_CGCREM"),;
		RetTitle("DE5_NOMREM"),;
		RetTitle("DE5_CGCDES"),;
		RetTitle("DE5_NOMDES"),;
		RetTitle("DTC_NUMNFC"),;
		RetTitle("DTC_SERNFC"),;
		RetTitle("DE5_LOTEDI"),;
		RetTitle("DTC_QTDVOL"),;
		RetTitle("DTC_PESO  "),;
		RetTitle("DTC_PESOM3"),;
		RetTitle("DTC_PESLIQ"),;
		RetTitle("DTC_VALOR "),;
		RetTitle("DTC_DESPRO"),;
		RetTitle("DTC_SERTMS"),;
		RetTitle("DTC_TIPTRA"),;
		RetTitle("DTC_SERVIC") SIZE aPosObj[2,4]-aPosObj[2,2],aPosObj[2,3]-aPosObj[2,1] PIXEL 

		oListBox:SetArray( aItensEDI )
		oListBox:bLDblClick := { || TMSAE75Mrk() }
		oListBox:bLine      := { || {	Iif(aItensEDI[ oListBox:nAT,EA_MARCA ] == "1",oOk,oNo),;
										aItensEDI[ oListBox:nAT,EA_CGCREM],;
										aItensEDI[ oListBox:nAT,EA_NOMREM],;
										aItensEDI[ oListBox:nAT,EA_CGCDES],;
										aItensEDI[ oListBox:nAT,EA_NOMDES],;
										aItensEDI[ oListBox:nAT,EA_NUMNFC],;
										aItensEDI[ oListBox:nAT,EA_SERNFC],;
										aItensEDI[ oListBox:nAT,EA_LOTEDI],;
										aItensEDI[ oListBox:nAT,EA_QTDVOL],;
										aItensEDI[ oListBox:nAT,EA_PESO  ],;
										aItensEDI[ oListBox:nAT,EA_PESOM3],;
										aItensEDI[ oListBox:nAT,EA_PESLIQ],;
										Transform(aItensEDI[ oListBox:nAT,EA_VALOR ], x3Picture( "DET_VALOR" )),;
										aItensEDI[ oListBox:nAT,EA_DESPRO],;
										aItensEDI[ oListBox:nAT,EA_SERTMS]+Iif(!Empty(aItensEDI[ oListBox:nAT,EA_SERTMS]),"=","")+aItensEDI[ oListBox:nAT,EA_DESSVT],;
										aItensEDI[ oListBox:nAT,EA_TIPTRA]+Iif(!Empty(aItensEDI[ oListBox:nAT,EA_TIPTRA]),"=","")+aItensEDI[ oListBox:nAT,EA_DESTPT],;
										aItensEDI[ oListBox:nAT,EA_SERVIC]+Iif(!Empty(aItensEDI[ oListBox:nAT,EA_SERVIC]),"=","")+aItensEDI[ oListBox:nAT,EA_DESSER]}}

		ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{ || Iif(MsgYesNo(STR0016),nOpca:=1,""), oDlg:End() },{||oDlg:End()},, aButtons) CENTERED 

		If nOpca == 1
			TMSAE75Pre(oSelf)
		EndIf

	Else

		TMSAE75Pre(oSelf)

	EndIf

EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAE75Qry³ Autor ³ Gustavo Almeida       ³ Data ³09/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Query - EDI - Automatico                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAE75                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSAE75Qry()

Local nI         := 0
Local cQuery     := ""
Local cQryAux    := ""
Local aAreaAtu   := GetArea()
Local cAliasQry  := GetNextAlias()
Local lTME75WHE  := ExistBlock("TME75WHE")
Local lTME75Qry  := ExistBlock("TME75Qry")
Local lAgdEntr   := Iif(FindFunction("TMSA018Agd"),TMSA018Agd(),.F.) .AND. DYD->(ColumnPos("DYD_DIAATR")) > 0   //-- Agendamento de Entrega.
Local lINSCEDI	:= SuperGetMv( "MV_INSCEDI", .F., .F. ) .And. FindFunction("TMS75IEDI")	//-- Parametro da Importação do EDI pela Incrição estadual do Destinatario.
Local lPEQRY     := .T.
Local lRet 	   := .F.
Local lDE5PESLIQ := DE5->(ColumnPos("DE5_PESLIQ")) > 0

/* Query de seleção de dados de EDI */
cQuery := "SELECT SA1.A1_COD     CODCLI, SA1.A1_LOJA    LOJCLI, DE5.DE5_CGCREM CGCREM, DE5.DE5_CGCDES CGCDES, DE5.DE5_LOTEDI LOTEDI, "
cQuery += "       DE5.DE5_DOC    NUMNFC, DE5.DE5_SERIE  SERNFC, DE5.DE5_QTDVOL QTDVOL, DE5.DE5_PESO   PESO  , DE5.DE5_PESOM3 PESOM3, "
cQuery += "       DE5.DE5_VALOR  VALOR , DE5.DE5_CODPRO CODPRO, DE5.DE5_STATUS STADE5, DE5.DE5_SERVIC SERVIC, DE5.DE5_TIPTRA TPTDE5, "
cQuery += "       DE5.DE5_CODEMB CODEMB, DE5.R_E_C_N_O_ RECDE5, DE5.DE5_SERTMS SERTMS, DE5.DE5_EMINFC EMINFC, DE5.DE5_TIPFRE TIPFRE, "
cQuery += "       DE5.DE5_CGCDEV CGCDEV, DE5.DE5_SELORI SELORI, DE5.DE5_EDIAUT EDIAUT, DE5.DE5_EDILOT EDILOT, DE5.DE5_EDIFRT EDIFRT, "
cQuery += "       DE5.DE5_FILORI FILORI, DE5.DE5_LOTNFC LOTNFC, DE5.DE5_NFEID NFEID  , DE5.DE5_CGCCON CGCCON, DE5.DE5_CGCDPC CGCDPC, "
If lAgdEntr
	cQuery += "	DE5.DE5_TIPAGD TIPAGD, DE5.DE5_DATAGD DATAGD, DE5.DE5_PRDAGD PRDAGD, DE5.DE5_INIAGD INIAGD, DE5.DE5_FIMAGD FIMAGD, "
	If "ORACLE" $ Upper(TCGetDB())
		cQuery += "   UTL_RAW.CAST_TO_VARCHAR2(DBMS_LOB.SUBSTR(DE5_MOTAGD, 4000,1)) MOTAGD,  "
	Else 	
		cQuery += "	CONVERT(VARCHAR(8000),CONVERT(BINARY(8000)  ,DE5_MOTAGD)) As MOTAGD, "
	EndIf 
EndIf 

If "ORACLE" $ Upper(TCGetDB())	
	cQuery += "   UTL_RAW.CAST_TO_VARCHAR2(DBMS_LOB.SUBSTR(DE5_OBSAUT, 4000,1)) OBSAUT,  "
Else 
	cQuery += "   CONVERT(VARCHAR(8000),CONVERT(BINARY(8000)  ,DE5_OBSAUT)) As OBSAUT,  "
EndIf

cQuery += "		 DE5.DE5_VALSEG VALSEG, DE5.DE5_FILDPC FILDPC, DE5.DE5_CTRDPC CTRDPC, DE5.DE5_METRO3 METRO3,DE5.DE5_BASEIC BASEIC, "
cQuery += "       DE5.DE5_VALICM VALICM, DE5.DE5_BASIST BASIST, DE5.DE5_VALIST VALIST, DE5.DE5_EMINFE EMINFE, DE5.DE5_CODNFE CODNFE, "		 
If lDE5PESLIQ
	cQuery += "       DE5.DE5_NFELET NFELET, DE5.DE5_SEQEND SEQEND, DE5.DE5_SQIDES SQIDES, DE5.DE5_PESLIQ PESLIQ "      
Else
	cQuery += "       DE5.DE5_NFELET NFELET, DE5.DE5_SEQEND SEQEND, DE5.DE5_SQIDES SQIDES "
EndIf

If lTMSItCt
	cQuery += "       , DE5.DE5_CODNEG CODNEG "
EndIf

//-- Campos do Expedidor e Recebedor
If DE5->(ColumnPos("DE5_CGCEXP")) > 0
    cQuery += "       , DE5.DE5_CGCEXP CGCEXP "
EndIf
If DE5->(ColumnPos("DE5_CGCRREC")) > 0
    cQuery += "       , DE5.DE5_CGCREC CGCREC "
EndIf

cQuery += "  FROM "+ RetSqlName("DE5") + " DE5 "
cQuery += "  JOIN "+ RetSqlName("SA1") + " SA1 "
cQuery += "    ON SA1.A1_FILIAL  = '"+xFilial('SA1')+"'"
cQuery += "   AND SA1.A1_CGC     = DE5_CGCREM "
cQuery += "   AND SA1.A1_MSBLQL  <> '1' "
cQuery += "   AND SA1.D_E_L_E_T_ = ' ' "
cQuery += " WHERE DE5.DE5_FILIAL = '"+xFilial("DE5")+"'"
cQuery += "   AND DE5.DE5_CGCREM BETWEEN '"+mv_par01+"' AND '"+mv_par02+"'"
cQuery += "   AND DE5.DE5_CGCDES BETWEEN '"+mv_par03+"' AND '"+mv_par04+"'"
If lINSCEDI
	cQuery += " 	AND DE5.DE5_INSCRE = SA1.A1_INSCR "
EndIf
cQuery += "   AND DE5.DE5_STATUS <> '2'"
cQuery += "   AND DE5.D_E_L_E_T_ = ' '"

If lTME75WHE
      cQryAux := ExecBlock("TME75WHE",.F.,.F.,)
      If ValType(cQryAux) == "C"
            If !Empty(cQryAux)
                  cQuery += cQryAux
            EndIf
      EndIf
EndIf

cQuery += " ORDER BY DE5.DE5_LOTEDI "

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAliasQry, .T., .T. ) 

While (cAliasQry)->(!Eof())

	//-- Ponto de entrada("TME75QRY")
	If lTME75Qry
		lPEQRY := ExecBlock("TME75QRY",.F.,.F.,{(cAliasQry)->CGCREM, (cAliasQry)->NUMNFC, (cAliasQry)->SERNFC, (cAliasQry)->CODPRO, (cAliasQry)->RECDE5,cAliasQry})
		If	ValType(lPEQRY) == "L"
			lRet := lPEQRY
		Else
			lRet := .T.
		EndIf
	Else
			lRet := .T.	
	EndIf

	If lRet 

		aAdd(aItensEDI,Array(nTItens))
	
		nI      := Len(aItensEDI)
		cSerTms := (cAliasQry)->SERTMS
		cTipTra := (cAliasQry)->TPTDE5
		If mv_par05 == 2 //-- Selecionar todas os documentos	
			aItensEDI[nI,EA_MARCA]:= "1"
		Else
			aItensEDI[nI,EA_MARCA]:= "2"
		EndIf
		aItensEDI[nI,EA_CGCREM] := (cAliasQry)->CGCREM
		aItensEDI[nI,EA_NOMREM] := Posicione("SA1",3,xFilial("SA1")+(cAliasQry)->CGCREM,"A1_NREDUZ")
		aItensEDI[nI,EA_CODCLI] := (cAliasQry)->CODCLI 
		aItensEDI[nI,EA_LOJCLI] := (cAliasQry)->LOJCLI
		aItensEDI[nI,EA_NUMNFC] := (cAliasQry)->NUMNFC
		aItensEDI[nI,EA_SERNFC] := (cAliasQry)->SERNFC
		aItensEDI[nI,EA_EMINFC] := (cAliasQry)->EMINFC
		aItensEDI[nI,EA_LOTEDI] := (cAliasQry)->LOTEDI
		aItensEDI[nI,EA_QTDVOL] := (cAliasQry)->QTDVOL
		aItensEDI[nI,EA_PESO  ] := (cAliasQry)->PESO
		aItensEDI[nI,EA_PESOM3] := (cAliasQry)->PESOM3
		aItensEDI[nI,EA_PESLIQ] := Iif(lDE5PESLIQ,(cAliasQry)->PESLIQ, 0)
		aItensEDI[nI,EA_VALOR ] := (cAliasQry)->VALOR
		aItensEDI[nI,EA_DESPRO] := Posicione("SB1",1,xFilial("SB1")+(cAliasQry)->CODPRO,"B1_DESC")
		aItensEDI[nI,EA_CGCDES] := (cAliasQry)->CGCDES
		aItensEDI[nI,EA_NOMDES] := Posicione("SA1",3,xFilial("SA1")+(cAliasQry)->CGCDES,"A1_NREDUZ")
		aItensEDI[nI,EA_CGCDEV] := (cAliasQry)->CGCDEV
		aItensEDI[nI,EA_SELORI] := (cAliasQry)->SELORI
		aItensEDI[nI,EA_STADE5] := (cAliasQry)->STADE5
		aItensEDI[nI,EA_CODPRO] := (cAliasQry)->CODPRO
		aItensEDI[nI,EA_CODEMB] := (cAliasQry)->CODEMB
		aItensEDI[nI,EA_TIPFRE] := (cAliasQry)->TIPFRE
		aItensEDI[nI,EA_SERTMS] := cSerTms
		aItensEDI[nI,EA_DESSVT] := TMSValField("cSerTms",.F.)
		aItensEDI[nI,EA_TIPTRA] := cTipTra
		aItensEDI[nI,EA_DESTPT] := TMSValField("cTipTra",.F.)
		aItensEDI[nI,EA_SERVIC] := (cAliasQry)->SERVIC
		aItensEDI[nI,EA_DESSER] := Tabela("L4",(cAliasQry)->SERVIC,.F.)
		aItensEDI[nI,EA_RECDE5] := (cAliasQry)->RECDE5
		aItensEDI[nI,EA_EDIAUT] := (cAliasQry)->EDIAUT
		aItensEDI[nI,EA_EDILOT] := (cAliasQry)->EDILOT
		aItensEDI[nI,EA_EDIFRT] := (cAliasQry)->EDIFRT
		aItensEDI[nI,EA_FILORI] := (cAliasQry)->FILORI
		aItensEDI[nI,EA_LOTNFC] := (cAliasQry)->LOTNFC
		aItensEDI[nI,EA_NUMCOT] := Posicione("DET",1,xFilial("DET")+(cAliasQry)->LOTEDI,"DET_NUMCOT")
		aItensEDI[nI,EA_NFEID ] := (cAliasQry)->NFEID
		aItensEDI[nI,EA_CGCCON] := (cAliasQry)->CGCCON
		aItensEDI[nI,EA_NOMCON] := Posicione("SA1",3,xFilial("SA1")+(cAliasQry)->CGCCON,"A1_NREDUZ")
		aItensEDI[nI,EA_CGCDPC] := (cAliasQry)->CGCDPC
		aItensEDI[nI,EA_NOMDPC] := Posicione("SA1",3,xFilial("SA1")+(cAliasQry)->CGCDPC,"A1_NREDUZ")
		aItensEDI[nI,EA_SEQEND] := (cAliasQry)->SEQEND 			
		aItensEDI[nI,EA_OBSAUT] := (cAliasQry)->OBSAUT
		aItensEDI[nI,EA_SQIDES] := (cAliasQry)->SQIDES
		aItensEDI[nI,EA_VALSEG] := (cAliasQry)->VALSEG
		aItensEDI[nI,EA_FILDPC] := (cAliasQry)->FILDPC
		aItensEDI[nI,EA_CTRDPC] := (cAliasQry)->CTRDPC
		aItensEDI[nI,EA_METRO3] := (cAliasQry)->METRO3
		aItensEDI[nI,EA_BASEIC] := (cAliasQry)->BASEIC
		aItensEDI[nI,EA_VALICM] := (cAliasQry)->VALICM
		aItensEDI[nI,EA_BASIST] := (cAliasQry)->BASIST
		aItensEDI[nI,EA_VALIST] := (cAliasQry)->VALIST
		aItensEDI[nI,EA_EMINFE] := (cAliasQry)->EMINFE
		aItensEDI[nI,EA_CODNFE] := (cAliasQry)->CODNFE
		aItensEDI[nI,EA_NFELET] := (cAliasQry)->NFELET
		If lAgdEntr
			aItensEDI[nI,EA_TIPAGD] := (cAliasQry)->TIPAGD
			aItensEDI[nI,EA_DATAGD] := (cAliasQry)->DATAGD
			aItensEDI[nI,EA_PRDAGD] := (cAliasQry)->PRDAGD
			aItensEDI[nI,EA_INIAGD] := (cAliasQry)->INIAGD
			aItensEDI[nI,EA_FIMAGD] := (cAliasQry)->FIMAGD
			aItensEDI[nI,EA_MOTAGD] := (cAliasQry)->MOTAGD
		Else
			aItensEDI[nI,EA_TIPAGD] := ""
			aItensEDI[nI,EA_DATAGD] := CToD("  /  /  ")
			aItensEDI[nI,EA_PRDAGD] := ""
			aItensEDI[nI,EA_INIAGD] := CToD("  /  /  ")
			aItensEDI[nI,EA_FIMAGD] := CToD("  /  /  ")
			aItensEDI[nI,EA_MOTAGD] := ""
		EndIf 
		If lTMSItCt
			aItensEDI[nI,EA_CODNEG] := (cAliasQry)->CODNEG
		Else
			aItensEDI[nI,EA_CODNEG] := ""
		EndIf
		aItensEDI[nI,EA_KM]     := 0
		
        //-- Expedidor e Recebedor
        If DE5->(ColumnPos("DE5_CGCEXP")) > 0
            aItensEDI[nI,EA_CGCEXP] := (cAliasQry)->CGCEXP
        Else
            aItensEDI[nI,EA_CGCEXP] := ""
        EndIf
        If DE5->(ColumnPos("DE5_CGCREC")) > 0
            aItensEDI[nI,EA_CGCREC] := (cAliasQry)->CGCREC
        Else
            aItensEDI[nI,EA_CGCREC] := ""
        EndIf

	EndIf
		(cAliasQry)->(dbSkip())
EndDo

(cAliasQry)->(dbCloseArea())

RestArea(aAreaAtu)

Return NIL

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAE75Pre³ Autor ³ Gustavo Almeida       ³ Data ³09/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Preparacao da Cotacao/NF                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAE75Pre()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAE75                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSAE75Pre(oSelf)

Local nI       := 0
Local nJ       := 0
Local nSeek    := 0
Local nSeek2   := 0
Local aItem    := {}
Local aCabDTP  := {}
Local aCabDTC  := {}
Local aIteDTC  := {}
Local aItensOk := {}
Local aLotNFC  := {}
Local aPerfil  := {}
Local aGeraCot := {}
Local cRet     := ""
Local cLotNFC  := ""
Local cCliRem  := ""
Local cLojRem  := ""
Local cCliDes  := ""
Local cLojDes  := ""
Local cCliExp  := ""
Local cLojExp  := ""
Local cCliRec  := ""
Local cLojRec  := ""
Local cCliDev  := ""
Local cLojDev  := ""
Local cCliCon  := ""
Local cLojCon  := ""
Local cCliDpc  := ""
Local cLojDpc  := ""
Local cDevFre  := ""
Local cTipFre  := ""
Local cCdrOri  := ""
Local cCdrDes  := ""
Local cFilDoc  := ""
Local cDoc     := ""
Local cSerie   := ""
Local cStatus  := ""
Local cCliServ := ""
Local lTMSCTe  := SuperGetMv( "MV_TMSCTE", .F., .F. )	//-- Parametro do CT-e ativo.
Local aAreaAtu := GetArea()
Local cAliasQry:= GetNextAlias()
Local lRet     := .T.
Local aMsgErr  := {}
Local aVisErr  := {}
Local aErroLog := {}
Local cSeqEnd  := ""
Local nLinMemo := 0
Local nCntMemo := 0
Local cFILDPC := ""
Local cCTRDPC := ""
Local cEMINFE := ""
Local cCODNFE := ""
Local cNFELET := ""
Local nVALSEG := 0
Local nMETRO3 := 0
Local nBASEIC := 0
Local nVALICM := 0
Local nBASIST := 0
Local nVALIST := 0

/*Agendamento de Entrega */
Local cTipAgd := ""
Local dDatAgd := ""
Local cPrdAgd := ""
Local cIniAgd := ""
Local cFimAgd := ""
Local cMotAgd := ""
Local lAgdEntr := Iif(FindFunction("TMSA018Agd"),TMSA018Agd(),.F.) .AND. DYD->(ColumnPos("DYD_DIAATR")) > 0   //-- Agendamento de Entrega.

/* Cotação */
Local cCodProd
Local cCodEmb
Local nCnt        := 0
Local aColsAux    := {}
Local aCmpFrt     := {}
Local aDadosDT4   := {}
Local aTipVei     := {}
Local aItContrat  := {}
Local aProdRep    := {}
Local aCotacao    := {{},{},{},{},{},{},{}}
Local cFilOriDT4  := ""
Local cContriDT4  := ""
Local cMemoDT4OBS := ""
Local nValTotPre  := 0
Local aArea       := GetArea()
Local lMostra     := .F.
Local lProdRep    := .F.
Local aTotFrtCp   := {}
Local lCallExec   := .F.
Local nSeekItem   := 0
Local cNotaFisc   := ""
Local cEDIAut     := ""
Local cEDILot     := ""
Local cEDIFrt     := ""
Local aCpos       := {}
Local nCntFor     := 0
Local lTME75CAB   := ExistBlock("TME75CAB")
Local lTME75ITE   := ExistBlock("TME75ITE")
Local aCpitem     := {}
Local aCli        := {}
Local lINSCEDI    := SuperGetMv( "MV_INSCEDI", .F., .F. ) .And. FindFunction("TMS75IEDI")	//-- Parametro da Importação do EDI pela Incrição estadual do Destinatario.
Local cCdrPar	  := SuperGetMv("MV_CDRORI",.F.,"")

/* Compatibilizar na cotação */
Private aRotina   := {{},{},{"&Incluir","TMSA40Mnt",0,3,0,NIL}}
Private cCadastro := ""
Private cNumCot   := ""
Private Inclui    := .F.

Private lMsErroAuto    := .F.
Private lMsHelpAuto    := .T.
Private lTmsCFec       := TmsCFec()
Private lAutoErrNoFile := .T.

oSelf := oSelf

oSelf:SaveLog(STR0012) //"Processamento iniciado "

If Ascan(aItensEDI,{ | e | e[EA_MARCA] == "1" }) == 0
	AAdd(aMsgErr,{STR0014,'00','TMSAE55()'}) //"Nenhum item foi selecionado!"
	lRet := .F.
Else
	//-- Ordena Array de Itens
	ASort( aItensEDI,,,{|x,y| x[ EA_MARCA ] + x[ EA_CGCREM ] + x[ EA_LOTEDI ] + x[EA_NUMNFC] + x[EA_SERNFC] + x[EA_CODPRO] < y[ EA_MARCA ] + y[ EA_CGCREM ] + y[ EA_LOTEDI ] + y[EA_NUMNFC] + y[EA_SERNFC] + y[EA_CODPRO] } )

	For nI := 1 To Len(aItensEDI)

		If aItensEDI[nI,EA_MARCA] == "1"

			cCliRem := aItensEDI[nI,EA_CODCLI]
			cLojRem := aItensEDI[nI,EA_LOJCLI]

			If !Empty(aItensEDI[nI,EA_EDIAUT]) .And. aItensEDI[nI,EA_EDIAUT] <> "0" 
				cEDIAut := aItensEDI[nI,EA_EDIAUT] //-- 1 = Lote s/ calculo   ou 2 = Lote c/ calculo
				cEDILot := aItensEDI[nI,EA_EDILOT] //-- 1 = Por Processamento ou 2 = Por Destinatário
				cEDIFrt := aItensEDI[nI,EA_EDIFRT] //-- 1 = Assume Frete      ou 2 = Somente Informativo
				//-- Adiciona o Item
				aAdd( aItensOk , nI )
			Else
				//-- Carrega Perfil do Cliente do Item Selecionado
				cCliDev := Posicione("SA1",3,xFilial("SA1")+aItensEDI[nI,EA_CGCDEV],"A1_COD")
				cLojDev := Posicione("SA1",3,xFilial("SA1")+aItensEDI[nI,EA_CGCDEV],"A1_LOJA")
				aPerfil := TmsPerfil(cCliDev,cLojDev,.F.)
				If Empty(aPerfil)
					lRet := .F.
				Else
					cEDIAut := aPerfil[50] //-- 1 = Lote s/ calculo   ou 2 = Lote c/ calculo
					cEDILot := aPerfil[51] //-- 1 = Por Processamento ou 2 = Por Destinatário
					cEDIFrt := aPerfil[52] //-- 1 = Assume Frete      ou 2 = Somente Informativo
				EndIf

				If lRet .And. ( cEDIAut == "0" .Or. cEDILot == "0" .Or. cEDIFrt == "0")
					AAdd(aMsgErr,{STR0019+aItensEDI[nI,EA_CODCLI]+"/"+aItensEDI[nI,EA_LOJCLI],'00','TMSAE55()'}) //"Perfil do Cliente não configurado para EDI Automático: "
					lRet := .F.
				Else
					aItensEDI[nI,EA_EDIAUT] := cEDIAut //-- 1 = Lote s/ calculo   ou 2 = Lote c/ calculo
					aItensEDI[nI,EA_EDILOT] := cEDILot //-- 1 = Por Processamento ou 2 = Por Destinatário
					aItensEDI[nI,EA_EDIFRT] := cEDIFrt //-- 1 = Assume Frete      ou 2 = Somente Informativo
					//-- Atualiza condicoes do perfil em DE5
					DE5->(dbGoTo(aItensEDI[nI,EA_RECDE5]))

					Begin Transaction

						RecLock('DE5',.F.)
						DE5->DE5_EDIAUT := cEDIAut
						DE5->DE5_EDILOT := cEDILot
						DE5->DE5_EDIFRT := cEDIFrt
						MsUnLock()

					End Transaction

					//-- Adiciona o Item
					aAdd( aItensOk , nI )
				EndIf
			EndIf

			//-- Lotes de Notas
			If lRet
				If !Empty(aItensEDI[nI,EA_LOTNFC])
					If Ascan( aLotNFC, {|e| e[LT_FILORI]+e[LT_LOTNFC] == aItensEDI[nI,EA_FILORI]+aItensEDI[nI,EA_LOTNFC] }) == 0
						aAdd(aLotNFC,Array(8))
						aLotNFC[Len(aLotNFC),LT_QTDLOT] := Posicione('DTP',2,xFilial('DTP')+aItensEDI[nI,EA_FILORI]+aItensEDI[nI,EA_LOTNFC],'DTP_QTDLOT')
						aLotNFC[Len(aLotNFC),LT_CGCREM] := aItensEDI[nI,EA_CGCREM]
						aLotNFC[Len(aLotNFC),LT_CGCDES] := aItensEDI[nI,EA_CGCDES]
						aLotNFC[Len(aLotNFC),LT_FILORI] := aItensEDI[nI,EA_FILORI]
						aLotNFC[Len(aLotNFC),LT_LOTNFC] := aItensEDI[nI,EA_LOTNFC]
						aLotNFC[Len(aLotNFC),LT_CALLOT] := .F.
						aLotNFC[Len(aLotNFC),LT_RECDE5] := {}
						aLotNFC[Len(aLotNFC),LT_LOTEDI] := aItensEDI[nI,EA_LOTEDI]
						Aadd(aLotNFC[Len(aLotNFC),LT_RECDE5],aItensEDI[nI,EA_RECDE5])
					EndIf
				Else
					//-- Cria Lote de Documentos conforme Perfil do Cliente
					If cEDILot == "1" //-- Por Processamento
						nSeek := Ascan( aLotNFC, {|e| e[LT_CGCREM] + e[LT_LOTEDI] == aItensEDI[nI,EA_CGCREM] + aItensEDI[nI,EA_LOTEDI] })
						If nSeek == 0
							aAdd(aLotNFC,Array(8))
							nSeek := Len(aLotNFC)
							aLotNFC[Len(aLotNFC),LT_QTDLOT] := 0
							aLotNFC[Len(aLotNFC),LT_CGCREM] := aItensEDI[nI,EA_CGCREM]
							aLotNFC[Len(aLotNFC),LT_CGCDES] := ""
							aLotNFC[Len(aLotNFC),LT_FILORI] := cFilAnt
							aLotNFC[Len(aLotNFC),LT_LOTNFC] := ""
							aLotNFC[Len(aLotNFC),LT_CALLOT] := .F.
							aLotNFC[Len(aLotNFC),LT_RECDE5] := {}
							aLotNFC[Len(aLotNFC),LT_LOTEDI] := aItensEDI[nI,EA_LOTEDI]
						EndIf
						If cNotaFisc <> aItensEDI[nI,EA_NUMNFC] + aItensEDI[nI,EA_SERNFC]
							aLotNFC[nSeek,LT_QTDLOT] += 1
							cNotaFisc := aItensEDI[nI,EA_NUMNFC] + aItensEDI[nI,EA_SERNFC]
						EndIf
						Aadd(aLotNFC[nSeek,LT_RECDE5],aItensEDI[nI,EA_RECDE5])

					ElseIf cEDILOT == "2" //-- Por Destinatário 

						nSeek := Ascan( aLotNFC, {|e| e[LT_CGCREM]+e[LT_CGCDES]+e[LT_LOTEDI]  == aItensEDI[nI,EA_CGCREM]+aItensEDI[nI,EA_CGCDES]+aItensEDI[nI,EA_LOTEDI] })
						If nSeek == 0
							aAdd(aLotNFC,Array(8))
							nSeek := Len(aLotNFC)
							aLotNFC[Len(aLotNFC),LT_QTDLOT] := 0
							aLotNFC[Len(aLotNFC),LT_CGCREM] := aItensEDI[nI,EA_CGCREM]
							aLotNFC[Len(aLotNFC),LT_CGCDES] := aItensEDI[nI,EA_CGCDES]
							aLotNFC[Len(aLotNFC),LT_FILORI] := cFilAnt
							aLotNFC[Len(aLotNFC),LT_LOTNFC] := ""
							aLotNFC[Len(aLotNFC),LT_CALLOT] := .F.
							aLotNFC[Len(aLotNFC),LT_RECDE5] := {}
							aLotNFC[Len(aLotNFC),LT_LOTEDI] := aItensEDI[nI,EA_LOTEDI]
						EndIf
						If cNotaFisc <> aItensEDI[nI,EA_NUMNFC] + aItensEDI[nI,EA_SERNFC]
							aLotNFC[nSeek,LT_QTDLOT] += 1
							cNotaFisc := aItensEDI[nI,EA_NUMNFC] + aItensEDI[nI,EA_SERNFC]
						EndIf
						Aadd(aLotNFC[nSeek,LT_RECDE5],aItensEDI[nI,EA_RECDE5]) 
					EndIf
				EndIf
			EndIf

			//-- Cotacoes
			If lRet .And. !Empty(aItensEDI[nI,EA_LOTEDI]) .And. Empty(aItensEDI[nI,EA_NUMCOT]) .And. cEDIFrt == '1' //-- Assume Frete

				//-- Verifica cotacao para o Lote EDI
				nSeek := Ascan( aGeraCot, {|e| e[GC_LOTEDI] == aItensEDI[nI,EA_LOTEDI] } )

				If nSeek == 0

					aAdd( aGeraCot,Array(8) )
					aGeraCot[Len(aGeraCot),GC_LOTEDI] := aItensEDI[nI,EA_LOTEDI]
					aGeraCot[Len(aGeraCot),GC_FILORI] := cFilAnt
					aGeraCot[Len(aGeraCot),GC_NUMCOT] := ""
					aGeraCot[Len(aGeraCot),GC_COTOK ] := .F.
					aCmpFrt   := {}
					aDadosDT4 := {}

					aTelSol := TMSAF05DUE(aItensEDI[nI,EA_CODCLI],aItensEDI[nI,EA_LOJCLI],aItensEDI[nI,EA_TIPTRA],.T.)//--Codigo do Solicitante	

					If Empty(aTelSol)
						aAdd(aMsgErr,{STR0022+aItensEDI[nI,EA_CODCLI]+"/"+aItensEDI[nI,EA_LOJCLI],'00','TMSAE55()'}) //"Cliente não esta cadastrado como solicitante: "
						lRet:= .F.
					Else

						//-- Composição
						DET->(DbSetOrder(1)) //- DET_FILIAL+DET_LOTEDI
						DET->(MsSeek(xFilial("DET")+aItensEDI[nI,EA_LOTEDI]))
						nJ := 1 //-- Inicia numeração de componentes
						Do While DET->(!Eof()) .And. xFilial("DET")+aItensEDI[nI,EA_LOTEDI] == DET->(DET_FILIAL+DET_LOTEDI)
							aAdd( aCmpFrt, Array(4) )
							aCmpFrt[nJ,CODPASCMP]:= DET->DET_CODPAS
							aCmpFrt[nJ,VALPASCMP]:= DET->DET_VALOR
							aCmpFrt[nJ,TIPVALCMP]:= DET->DET_TIPVAL
							aCmpFrt[nJ,LOTEDICMP]:= DET->DET_LOTEDI
							nJ++
							DET->(DbSkip())
						EndDo

						aGeraCot[Len(aGeraCot),GC_CMPCOT] := AClone(aCmpFrt)

						//-- Cabecalho da cotacao
						aDadosDT4 := {}
						aAdd( aDadosDT4, cFilAnt) // Filial Origem
						aAdd( aDadosDT4, aTelSol[1]    ) //--Codigo do Solicitante						
						aAdd( aDadosDT4, aItensEDI[nI,EA_TIPFRE] ) // Tipo Frete
						aAdd( aDadosDT4, aItensEDI[nI,EA_SELORI] ) // Seleciona Regiao
						If aItensEDI[nI,EA_SELORI] == "1"          // Transportadora
							aAdd( aDadosDT4, cCdrPar ) // Regiao Origem	
						Else
							aAdd( aDadosDT4, Posicione("SA1",3,xFilial("SA1")+aItensEDI[nI,EA_CGCREM],"A1_CDRDES") ) // Regiao Origem
						EndIf
						aAdd( aDadosDT4, Posicione("SA1",3,xFilial("SA1")+aItensEDI[nI,EA_CGCDES],"A1_CDRDES") )    // Regiao Destino
						aAdd( aDadosDT4, aItensEDI[nI,EA_SERTMS] ) // Entrega
						aAdd( aDadosDT4, aItensEDI[nI,EA_TIPTRA] ) // Tipo Transporte
						aAdd( aDadosDT4, aItensEDI[nI,EA_SERVIC] ) // Servico
						aAdd( aDadosDT4, aItensEDI[nI,EA_CODCLI] ) // Remetente
						aAdd( aDadosDT4, aItensEDI[nI,EA_LOJCLI] ) // Loja Remetente
						aAdd( aDadosDT4, Posicione("SA1",3,xFilial("SA1")+aItensEDI[nI,EA_CGCDES],"A1_COD") ) // Destinatario
						aAdd( aDadosDT4, Posicione("SA1",3,xFilial("SA1")+aItensEDI[nI,EA_CGCDES],"A1_LOJA")) // Loja Destinatario
						aAdd( aDadosDT4, Posicione("SA1",3,xFilial("SA1")+aItensEDI[nI,EA_CGCDEV],"A1_COD") ) // Devedor
						aAdd( aDadosDT4, Posicione("SA1",3,xFilial("SA1")+aItensEDI[nI,EA_CGCDEV],"A1_LOJA")) // Loja Devedor
						aAdd( aDadosDT4, "" ) // Solicitacao 
						aAdd( aDadosDT4, aItensEDI[nI,EA_KM] ) // KM
						aAdd( aDadosDT4, "2" ) // Distancia Ida/Volta
						aAdd( aDadosDT4, "0" ) // Tipo de NFC
						aAdd( aDadosDT4, "0" ) // Contribuinte
						aAdd( aDadosDT4, "" ) // Obs
						aAdd( aDadosDT4, "2" ) // Tipo de Documento - Verificar
						aAdd( aDadosDT4, aItensEDI[nI,EA_CODNEG] ) // Código da Negociação

						aGeraCot[Len(aGeraCot),GC_CABCOT] := AClone(aDadosDT4)

						//-- Itens da cotacao
						aGeraCot[Len(aGeraCot),GC_ITECOT] := {}
						aAdd(aGeraCot[Len(aGeraCot),GC_ITECOT], {} )
						aDadosDT4 := {}
						aAdd(aDadosDT4,StrZero(Len(aGeraCot[Len(aGeraCot),GC_ITECOT]),2)) // Item da cotacao
						aAdd(aDadosDT4,aItensEDI[nI,EA_CODPRO]) // Codigo Produto
						aAdd(aDadosDT4,aItensEDI[nI,EA_CODEMB]) // Cod.Embalagem
						aAdd(aDadosDT4,aItensEDI[nI,EA_QTDVOL]) // Volumes
						aAdd(aDadosDT4,  0  ) // Unitizadores
						aAdd(aDadosDT4,aItensEDI[nI,EA_PESO  ]) // Peso Real
						aAdd(aDadosDT4,aItensEDI[nI,EA_PESOM3]) // Peso Cubado
						aAdd(aDadosDT4,aItensEDI[nI,EA_PESLIQ]) // Peso Líquido
						aAdd(aDadosDT4,  0  ) // Metro Cubico
						aAdd(aDadosDT4,aItensEDI[nI,EA_VALOR ]) // Valor da Mercadoria
						aAdd(aDadosDT4, .F. ) // Item deletado ou nao

						aGeraCot[Len(aGeraCot),GC_ITECOT, Len(aGeraCot[Len(aGeraCot),GC_ITECOT])] := AClone(aDadosDT4)

						//-- Tipos de Veiculos
						DEU->(DbSetOrder(1)) //- DEU_FILIAL+DEU_CGCREM+DEU_DOC+DEU_SERIE
						DEU->(MsSeek(xFilial("DEU")+aItensEDI[nI,EA_CGCREM]+aItensEDI[nI,EA_NUMNFC]+aItensEDI[nI,EA_SERNFC]))
						Do While DEU->(!Eof()) .And. xFilial("DEU")+aItensEDI[nI,EA_CGCREM]+aItensEDI[nI,EA_NUMNFC]+aItensEDI[nI,EA_SERNFC] == DEU->(DEU_FILIAL+DEU_CGCREM+DEU_DOC+DEU_SERIE)
							aDadosDT4 := {}
							aAdd( aDadosDT4, DEU->DEU_ITEM   ) // Item
							aAdd( aDadosDT4, DEU->DEU_TIPVEI ) // Tipo Veiculo
							aAdd( aDadosDT4, DEU->DEU_QTDVEI ) // Qtde Veiculo
							aAdd( aDadosDT4, .F. )             // Deletado (T/F)
							aAdd( aTipVei, AClone(aDadosDT4) )
							DEU->(DbSkip())
						EndDo

						aGeraCot[Len(aGeraCot),GC_TIPVEI] := AClone(aTipVei)
					EndIf
				Else

					nSeekItem := Ascan( aGeraCot[nSeek,GC_ITECOT], {|x|  x[2] == aItensEDI[nI,EA_CODPRO]} )
					If nSeekItem == 0

						//-- Itens da cotacao
						aAdd(aGeraCot[Len(aGeraCot),GC_ITECOT], {} )

						aDadosDT4 := {}
						aAdd(aDadosDT4,StrZero(Len(aGeraCot[Len(aGeraCot),GC_ITECOT]),2)) // Item da cotacao
						aAdd(aDadosDT4,aItensEDI[nI,EA_CODPRO]) // Codigo Produto
						aAdd(aDadosDT4,aItensEDI[nI,EA_CODEMB]) // Cod.Embalagem
						aAdd(aDadosDT4,aItensEDI[nI,EA_QTDVOL]) // Volumes
						aAdd(aDadosDT4,  0  ) // Unitizadores
						aAdd(aDadosDT4,aItensEDI[nI,EA_PESO  ]) // Peso Real
						aAdd(aDadosDT4,aItensEDI[nI,EA_PESOM3]) // Peso Cubado
						aAdd(aDadosDT4,aItensEDI[nI,EA_PESLIQ]) // Peso Líquido
						aAdd(aDadosDT4,  0  ) // Metro Cubico
						aAdd(aDadosDT4,aItensEDI[nI,EA_VALOR ]) // Valor da Mercadoria
						aAdd(aDadosDT4, .F. ) // Item deletado ou nao

						aGeraCot[Len(aGeraCot),GC_ITECOT, Len(aGeraCot[Len(aGeraCot),GC_ITECOT])] := AClone(aDadosDT4)
					Else
					//-- Itens da Cotacao
						aGeraCot[nSeek,GC_ITECOT,nSeekItem,4] += aItensEDI[nI,EA_QTDVOL] // Volumes
						aGeraCot[nSeek,GC_ITECOT,nSeekItem,6] += aItensEDI[nI,EA_PESO  ] // Peso Real
						aGeraCot[nSeek,GC_ITECOT,nSeekItem,7] += aItensEDI[nI,EA_PESOM3] // Peso Cubado
						aGeraCot[nSeek,GC_ITECOT,nSeekItem,60] += aItensEDI[nI,EA_PESLIQ] // Peso Líquido
						aGeraCot[nSeek,GC_ITECOT,nSeekItem,9] += aItensEDI[nI,EA_VALOR ] // Valor da Mercadoria
					EndIf
					//-- Tipo de Veiculos
					DEU->(DbSetOrder(1)) //- DEU_FILIAL+DEU_CGCREM+DEU_DOC+DEU_SERIE
					DEU->(MsSeek(xFilial("DEU")+aItensEDI[nI,EA_CGCREM]+aItensEDI[nI,EA_NUMNFC]+aItensEDI[nI,EA_SERNFC]))
					Do While DEU->(!Eof()) .And. xFilial("DEU")+aItensEDI[nI,EA_CGCREM]+aItensEDI[nI,EA_NUMNFC]+aItensEDI[nI,EA_SERNFC] == DEU->(DEU_FILIAL+DEU_CGCREM+DEU_DOC+DEU_SERIE)
						//-- Verifica se tipo de veiculo já foi adicionado no aGeraCot
						nSeek2 := Ascan( aGeraCot[nSeek,GC_TIPVEI], {|e| e[2] == DEU->DEU_TIPVEI })

						If nSeek2 == 0
							aDadosDT4 := {}
							aAdd( aDadosDT4, StrZero(Len(aGeraCot[nSeek,GC_TIPVEI])+1,2)  ) // Item
							aAdd( aDadosDT4, DEU->DEU_TIPVEI ) // Tipo Veiculo
							aAdd( aDadosDT4, DEU->DEU_QTDVEI ) // Qtde Veiculo
							aAdd( aDadosDT4, .F. )             // Deletado (T/F)
							aAdd( aGeraCot[nSeek,GC_TIPVEI], AClone(aDadosDT4) )
						Else
							aGeraCot[nSeek,GC_TIPVEI,nSeek2,3] += DEU->DEU_QTDVEI  // Qtde Veiculo
						EndIf

						DEU->(DbSkip())

					EndDo

				EndIf
			EndIf
		EndIf
	Next nI
EndIf

oSelf:SetRegua1(4)//-- Quantidade de Etapas

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Etapa 1 - Criação de Lotes de Notas Fiscais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSelf:IncRegua1(STR0037)//"Etapa 1 - Criação de Lotes de Notas Fiscais"
oSelf:SaveLog(STR0037) //"Etapa 1 - Criação de Lotes de Notas Fiscais"

If lRet
	oSelf:SetRegua2(Len(aLotNFC))
	Begin Transaction

	For nI := 1 To Len(aLotNFC)
		If Empty(aItensEDI[nI,EA_LOTNFC])
			oSelf:IncRegua2(STR0030)//"Gerando Lotes..."
			lMsErroAuto := .F.
			aAdd(aCabDTP,{"DTP_QTDLOT",aLotNFC[nI,LT_QTDLOT],NIL})
			aAdd(aCabDTP,{"DTP_QTDDIG",0                    ,NIL})
			aAdd(aCabDTP,{"DTP_STATUS","1"                  ,NIL})
			If lTMSCTe
				aAdd(aCabDTP,{"DTP_TIPLOT","3" ,NIL})
			EndIf
			MsExecAuto({|x,y|cRet := TmsA170(x,y)},aCabDTP,3)
			If lMsErroAuto
				AAdd(aMsgErr,{STR0031+TRANSFORM(aLotNFC[nI,LT_CGCREM], x3Picture( "DE5_CGCREM" )),'00','TMSAE55()'}) //"Erro ao criar lote no processamento do CGC: "
				lRet := .F.
				DisarmTransaction()
				Exit
			Else
				aLotNFC[nI,LT_LOTNFC] := cRet
				For nJ := 1 To Len(aLotNFC[nI,LT_RECDE5])
					DE5->(dbGoTo(aLotNFC[nI,LT_RECDE5,nJ]))
					RecLock('DE5',.F.)
					DE5->DE5_FILORI := cFilAnt
					DE5->DE5_LOTNFC := cRet
					MsUnLock()
				Next nJ
			EndIf
		EndIf
	Next nI

	End Transaction
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Etapa 2 - Criação de Cotação de Frete      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
oSelf:IncRegua1(STR0038)//"Etapa 2 - Criação de Cotação de Frete"
oSelf:SaveLog(STR0038)//"Etapa 2 - Criação de Cotação de Frete"

If !Empty(aGeraCot) .And. lRet

	oSelf:SetRegua2(Len(aGeraCot))

	For nI := 1 To Len(aGeraCot)
		aCmpFrt   := {}
		cCodPro   := ""
		aCotacao  := {{},{},{},{},{},{},{}}

		oSelf:IncRegua2(STR0032)//"Gerando Cotações..."

		aCotacao[DADOSCOT]  := AClone(aGeraCot[nI,GC_CABCOT])
		aCotacao[PRODCOT]   := AClone(aGeraCot[nI,GC_ITECOT])
		aCotacao[TIPVEICOT] := AClone(aGeraCot[nI,GC_TIPVEI])
		aCotacao[FRTCMPCOT] := AClone(aGeraCot[nI,GC_CMPCOT])

		Begin Transaction

		cNumCot  := ""
		l040Auto := .T.	
		TMSA040Mnt( "DT4", 0, 3 , , aCotacao,/*M->DTC_NUMSOL*/, CriaVar("DT4_NUMCOT",.F.) , .F.)
		l040Auto := .F.

		//-- Validação da Composição informada
		If !Empty(cNumCot)

			aCmpFrt := AClone(aGeraCot[nI,GC_CMPCOT])
			cCodPro := aGeraCot[nI,GC_ITECOT,1,2] //-- Codigo do Produto
			aTotFrtCp := {}

			DT8->(dbSetOrder(1)) //-- DT8_FILIAL+DT8_FILORI+DT8_NUMCOT+DT8_CODPRO+DT8_CODPAS
			If DT8->(MsSeek(xFilial("DT8")+cFilAnt+cNumCot)) .And. lRet
				While !DT8->(Eof()) .And. DT8->(DT8_FILORI+DT8_NUMCOT) == cFilAnt+cNumCot
					nSeek := aScan( aTotFrtCp, { |x| x[1] == DT8->DT8_CODPAS }  )
					If  nSeek == 0
						aAdd( aTotFrtCp, { DT8->DT8_CODPAS, DT8->DT8_VALPAS, DT8->DT8_VALTOT } )
					Else
						aTotFrtCp[ nSeek, 2 ] += DT8->DT8_VALPAS
						aTotFrtCp[ nSeek, 3 ] += DT8->DT8_VALTOT
					EndIf
					DT8->( DbSkip() )
				EndDo
			Else
				lRet := .F.
			EndIf

			If lRet
				For nJ := 1 To Len(aGeraCot[nI,GC_CMPCOT])
					nSeek := aScan( aTotFrtCp, { |x| x[1] == aCmpFrt[nJ,CODPASCMP] } )
					If nSeek > 0
						If aCmpFrt[nJ,TIPVALCMP] == "1"
							If aTotFrtCp[ nSeek, 3 ] <> aCmpFrt[nJ,VALPASCMP]
								lRet := .F.
							EndIf
						Else
							If aTotFrtCp[ nSeek, 2 ] <> aCmpFrt[nJ,VALPASCMP]
								lRet := .F.
							EndIf
						EndIf
					Else
						lRet := .F.
						Exit
					EndIf
				Next nJ
			EndIf

			If !lRet
				aAdd(aMsgErr,{STR0033+aGeraCot[nI,GC_LOTEDI],'00','TMSAE55()'})//"EDI Automático - Erro em composição informada em Lote EDI: "
				aGeraCot[nI,GC_COTOK ] := .F.
				lRet := .T.
				DisarmTransaction()
			Else
				aGeraCot[nI,GC_NUMCOT] := cNumCot
				aGeraCot[nI,GC_COTOK ] := .T.
				DET->(dbSetOrder(1))
				DET->(MsSeek(xFilial("DET")+aGeraCot[nI,GC_LOTEDI]))
				Do While !DET->(Eof()) .And. DET->DET_FILIAL+DET->DET_LOTEDI == xFilial("DET")+aGeraCot[nI,GC_LOTEDI]
					RecLock('DET',.F.)
					DET->DET_FILORI := aGeraCot[nI,GC_FILORI]
					DET->DET_NUMCOT := cNumCot
					MsUnLock()
					DET->(DbSkip())
				EndDo

			EndIf
		Else

			aAdd(aMsgErr,{STR0023+aGeraCot[nI,GC_LOTEDI],'00','TMSAE55()'}) //"EDI Automático - Erro na geração da cotação de frete do Lote EDI: "
			DisarmTransaction()

		EndIf

		End Transaction

	Next nI
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Etapa 3 - Inclusão de Notas Fiscais        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
oSelf:IncRegua1(STR0039)//"Etapa 3 - Inclusão de Notas Fiscais do Cliente"
oSelf:SaveLog(STR0039)//"Etapa 3 - Inclusão de Notas Fiscais do Cliente"

If lRet
	//-- Regua de processo
	oSelf:SetRegua2(Len(aItensOk))

	//-- Processamento dos itens Ok
	For nI := 1 To Len(aItensOk)
		
		cCliRem := aItensEDI[aItensOk[nI],EA_CODCLI]
		cLojRem := aItensEDI[aItensOk[nI],EA_LOJCLI]

        //-- Expedidor Recebedor
        If DE5->(ColumnPos("DE5_CGCEXP")) > 0
            If !Empty(aItensEDI[aItensOk[nI],EA_CGCEXP])
                aCli := TMS75IEDI(aItensEDI[aItensOk[nI],EA_CGCEXP])
                If !Empty(aCli)
                    cCliExp := aCli[1]
                    cLojExp := aCLi[2]
                EndIf
            EndIf
        EndIf
        If DE5->(ColumnPos("DE5_CGCREC")) > 0
            If !Empty(aItensEDI[aItensOk[nI],EA_CGCREC])
                aCli := TMS75IEDI(aItensEDI[aItensOk[nI],EA_CGCREC])
                If !Empty(aCli)
                    cCliRec := aCli[1]
                    cLojRec := aCLi[2]
                EndIf
            EndIf
        EndIf
		
		If lINSCEDI .And. DE5->(ColumnPos('DE5_INSCRE')) > 0 .And. DE5->(ColumnPos('DE5_INSDES')) > 0 .And. DE5->(ColumnPos('DE5_INSDEV')) > 0 
			
			//-- Posiciona Registro
			//DE5->(DbGoTo(aItensEDI[aItensOk[nI],EA_RECDE5]))
			
			cNumCot := ""
			oSelf:IncRegua2(STR0034)//"Documentos de Transporte de Cliente..."
			
			//--Busca a CNPJ+IE Destinatario
			If !Empty(aItensEDI[aItensOk[nI],EA_CGCDES])
				aCli := TMS75IEDI(aItensEDI[aItensOk[nI],EA_CGCDES],DE5->DE5_INSDES )		
				If !Empty(aCli)
					cCliDes := aCli[1]
					cLojDes := aCli[2]
					cCdrDes := aCli[3]
					//aCli	 := aSize(aCli, 0)
					SA1->(MsGoTo(aCli[4]))								
				EndIf
			EndIf		
			//--Busca a CNPJ+IE Consignatario
			If !Empty(aItensEDI[aItensOk[nI],EA_CGCCON])
				aCli := TMS75IEDI(aItensEDI[aItensOk[nI],EA_CGCCON])
				If !Empty(aCli)		 
					cCliCon := aCli[1]
					cLojCon := aCli[2]					
					SA1->(MsGoTo(aCli[4]))
				EndIf				
			EndIf	
			//--Busca a CNPJ+IE Despachante
			If !Empty(aItensEDI[aItensOk[nI],EA_CGCDPC])			
				aCli := TMS75IEDI(aItensEDI[aItensOk[nI],EA_CGCDPC] )
				If !Empty(aCli)
					cCliDpc :=  aCli[1]
					cLojDpc :=  aCli[2]					
					SA1->(MsGoTo(aCli[4]))			
				EndIf
			EndIf
			
			If Empty(aItensEDI[aItensOk[nI],EA_CGCDEV])
				If Empty(aItensEDI[aItensOk[nI],EA_TIPFRE]) .Or. aItensEDI[aItensOk[nI],EA_TIPFRE] == "1" //-- CIF
					cCliDev := cCliRem
					cLojDev := cLojRem
				Else
					cCliDev := cCliDes
					cLojDev := cLojDes
				EndIf
			Else
				//--Busca a CNPJ+IE Devedor
				aCli := TMS75IEDI(aItensEDI[aItensOk[nI],EA_CGCDEV],,DE5->DE5_INSDEV )
				If !Empty(aCli)			
					cCliDev := aCli[1]
					cLojDev := aCli[2]			
					SA1->(MsGoTo(aCli[4]))
				EndIf
			EndIf
		Else
			cNumCot := ""
			oSelf:IncRegua2(STR0034)//"Documentos de Transporte de Cliente..."
			SA1->(dbSetOrder(3)) //A1_FILIAL+A1_CGC
			If SA1->(dbSeek(xFilial("SA1")+aItensEDI[aItensOk[nI],EA_CGCDES]))
				cCliDes := SA1->A1_COD
				cLojDes := SA1->A1_LOJA
				cCdrDes := SA1->A1_CDRDES
			EndIf
			
			SA1->(dbSetOrder(3)) //A1_FILIAL+A1_CGC
			If !Empty(aItensEDI[aItensOk[nI],EA_CGCCON]) .And. SA1->(dbSeek(xFilial("SA1")+aItensEDI[aItensOk[nI],EA_CGCCON]))
				cCliCon := SA1->A1_COD
				cLojCon := SA1->A1_LOJA			
			EndIf
			
			SA1->(dbSetOrder(3)) //A1_FILIAL+A1_CGC
			If !Empty(aItensEDI[aItensOk[nI],EA_CGCDPC]) .And. SA1->(dbSeek(xFilial("SA1")+aItensEDI[aItensOk[nI],EA_CGCDPC]))
				cCliDpc := SA1->A1_COD
				cLojDpc := SA1->A1_LOJA			
			EndIf
	
			If Empty(aItensEDI[aItensOk[nI],EA_CGCDEV])
				If Empty(aItensEDI[aItensOk[nI],EA_TIPFRE]) .Or. aItensEDI[aItensOk[nI],EA_TIPFRE] == "1" //-- CIF
					cCliDev := cCliRem
					cLojDev := cLojRem
				Else
					cCliDev := cCliDes
					cLojDev := cLojDes
				EndIf
			Else
				If SA1->(dbSeek(xFilial("SA1")+aItensEDI[aItensOk[nI],EA_CGCDEV]))
					cCliDev := SA1->A1_COD
					cLojDev := SA1->A1_LOJA
				EndIf
			EndIf		
		EndIf
		
		If cCliDev+cLojDev == cCliRem+cLojRem
			cDevFre := "1" //-- Remetente
		ElseIf cCliDev+cLojDev == cCliDes+cLojDes
			cDevFre := "2" //-- Destinatário
		ElseIf cCliDev+cLojDev == cCliCon+cLojCon
			cDevFre := "3" //-- Consignatário
		ElseIf cCliDev+cLojDev == cCliDpc+cLojDpc
			cDevFre := "4" //-- Despachante
        ElseIf cClidev+cLojDev == cCliExp+cLojExp
            cDevFre := "6" //-- Expedidor
        ElseIf cClidev+cLojDev == cCliRec+cLojRec
            cDevFre := "7" //-- Recebedor
		Else
			cDevFre := "5" //-- Outros
		EndIf

		//-- Região de Origem
		If aItensEDI[aItensOk[nI],EA_SELORI] == "1"
			cCdrOri := cCdrPar
		Else
			cCdrOri := Posicione("SA1",3,xFilial("SA1")+aItensEDI[aItensOk[nI],EA_CGCREM],"A1_CDRDES")
		EndIf

		//-- Posiciona Registro
		DE5->(DbGoTo(aItensEDI[aItensOk[nI],EA_RECDE5]))

		//-- Verifica se foi gerado o lote de nf
		If aItensEDI[aItensOk[nI],EA_EDILOT] == "1" //-- Por Processamento 
			nSeek := Ascan( aLotNFC, {|e| e[LT_CGCREM]+e[LT_LOTEDI] == aItensEDI[aItensOk[nI],EA_CGCREM]+aItensEDI[aItensOk[nI],EA_LOTEDI] } )
		Else
			nSeek := Ascan( aLotNFC, {|e| e[LT_CGCREM] == aItensEDI[aItensOk[nI],EA_CGCREM] .And. e[LT_CGCDES] == aItensEDI[aItensOk[nI],EA_CGCDES] .And. e[LT_LOTEDI] == aItensEDI[aItensOk[nI],EA_LOTEDI] } )
		EndIf

		If nSeek <> 0
			cLotNFC := aLotNFC[nSeek,LT_LOTNFC]
			If aItensEDI[nI,EA_EDIAUT] == "2" .And. !aLotNFC[nSeek,LT_CALLOT] //-- Lote c/ calculo
				aLotNFC[nSeek,LT_CALLOT] := .T.
			EndIf
		Else
			AAdd(aMsgErr,{STR0024,'00','TMSAE55()'}) //"EDI Automático - Erro ao localizar número do lote"
			lRet := .F.
			Exit
		EndIf

		//-- Verifica se foi gerado cotação para o lotedi
		If Empty(aItensEDI[aItensOk[nI],EA_NUMCOT]) .And. aItensEDI[aItensOk[nI],EA_EDIFRT] == "1" //-- Assume Frete

			nSeek := Ascan( aGeraCot ,{|e| e[GC_LOTEDI] == aItensEDI[aItensOk[nI],EA_LOTEDI] .And. e[GC_COTOK ] == .T. } )

			If nSeek <> 0
				cNumCot := aGeraCot[nSeek,GC_NUMCOT]
			EndIf

		ElseIf aItensEDI[aItensOk[nI],EA_EDIFRT] == "1" //-- Assume Frete

			cNumCot := aItensEDI[aItensOk[nI],EA_NUMCOT]

		EndIf
		
		
		cSeqEnd := aItensEDI[aItensOk[nI],EA_SEQEND]
		cFILDPC := aItensEDI[aItensOk[nI],EA_FILDPC] 
		cCTRDPC := aItensEDI[aItensOk[nI],EA_CTRDPC]
		cEMINFE := aItensEDI[aItensOk[nI],EA_SEQEND]
		cCODNFE := aItensEDI[aItensOk[nI],EA_CODNFE]
		cNFELET := aItensEDI[aItensOk[nI],EA_NFELET]
		
		If lAgdEntr
			cTipAgd := aItensEDI[aItensOk[nI],EA_TIPAGD]
			dDatAgd := aItensEDI[aItensOk[nI],EA_DATAGD]
			cPrdAgd := aItensEDI[aItensOk[nI],EA_PRDAGD]
			cIniAgd := aItensEDI[aItensOk[nI],EA_INIAGD]
			cFimAgd := aItensEDI[aItensOk[nI],EA_FIMAGD]
			cMotAgd := aItensEDI[aItensOk[nI],EA_MOTAGD]	
		EndIf 
		
		cTxtMemo1 := ""
		nLinMemo := MlCount(aItensEDI[aItensOk[nI],EA_OBSAUT],250)		
		For nCntMemo := 1 To nLinMemo
			cTxtMemo1 += MemoLine(aItensEDI[aItensOk[nI],EA_OBSAUT],250,nCntMemo)
		Next nCntMemo
		
		nVALSEG += aItensEDI[aItensOk[nI],EA_VALSEG]
		nMETRO3 := aItensEDI[aItensOk[nI],EA_METRO3]
		nBASEIC := aItensEDI[aItensOk[nI],EA_BASEIC]
		nVALICM := aItensEDI[aItensOk[nI],EA_VALICM]
		nBASIST := aItensEDI[aItensOk[nI],EA_BASIST]		
		nVALIST := aItensEDI[aItensOk[nI],EA_VALIST]		 

		aCabDTC := {	{"DTC_FILORI" ,cFilAnt   , Nil},;
						{"DTC_LOTNFC" ,cLotNFC   , Nil},;
						{"DTC_CLIREM" ,aItensEDI[aItensOk[nI],EA_CODCLI], Nil},;
						{"DTC_LOJREM" ,aItensEDI[aItensOk[nI],EA_LOJCLI], Nil},;
						{"DTC_DATENT" ,dDataBase , Nil},;
						{"DTC_CLIDES" ,cCliDes   , Nil},;
						{"DTC_LOJDES" ,cLojDes   , Nil},;
						{"DTC_CLICON" ,cCliCon   , Nil},;
						{"DTC_LOJCON" ,cLojCon   , Nil},;
						{"DTC_CLIDPC" ,cCliDpc   , Nil},;
						{"DTC_LOJDPC" ,cLojDpc   , Nil},;
						{"DTC_CLIDEV" ,cCliDev   , Nil},;
						{"DTC_LOJDEV" ,cLojDev   , Nil},;
						{"DTC_DEVFRE" ,cDevFre   , Nil},;
						{"DTC_SERTMS" ,aItensEDI[aItensOk[nI],EA_SERTMS], Nil},;
						{"DTC_TIPTRA" ,aItensEDI[aItensOk[nI],EA_TIPTRA], Nil},;
						{"DTC_CODNEG" ,aItensEDI[aItensOk[nI],EA_CODNEG], Nil},;
						{"DTC_SERVIC" ,aItensEDI[aItensOk[nI],EA_SERVIC], Nil},;
						{"DTC_TIPNFC" ,"0"       , Nil},;
						{"DTC_TIPFRE" ,aItensEDI[aItensOk[nI],EA_TIPFRE], Nil},;
						{"DTC_SELORI" ,aItensEDI[aItensOk[nI],EA_SELORI], Nil},;
						{"DTC_CDRORI" ,cCdrOri   , Nil},;
						{"DTC_CDRDES" ,cCdrDes   , Nil},;
						{"DTC_DISTIV" ,"2"       , Nil},;
						{"DTC_NUMCOT" ,Iif(!Empty(cNumCot),cNumCot, CriaVar("DTC_NUMCOT")) , Nil},;
						{"DTC_SQEDES" ,cSeqEnd   , Nil},;
						{"DTC_OBS"    ,cTxtMemo1 , Nil},; 
						{"DTC_FILDPC" ,cFILDPC , Nil},;
						{"DTC_CTRDPC" ,cCTRDPC , Nil},;
						{"DTC_VALSEG" ,nVALSEG , Nil}}
        
        //-- Inclusão dos Campos Expedidor e Recebedor
        If DTC->(ColumnPos("DTC_CLIEXP")) > 0 .And. DE5->(ColumnPos("DE5_CGCEXP")) > 0
            Aadd(aCabDTC,{"DTC_CLIEXP",cCliExp,NIL})
			Aadd(aCabDTC,{"DTC_LOJEXP",cLojExp,NIL})
        EndIf
        If DTC->(ColumnPos("DTC_CLIREC")) > 0 .And. DE5->(ColumnPos("DE5_CGCREC")) > 0
            Aadd(aCabDTC,{"DTC_CLIREC",cCliRec,NIL})
            Aadd(aCabDTC,{"DTC_LOJREC",cLojRec,NIL})
        EndIf

//-- Ponto de entrada para alterar dados do cabeçalho da nota antes do execauto
If lTME75CAB
    aCpos := Execblock("TME75CAB",.F.,.F.,{aCabDTC})
        If Valtype(aCpos) = 'A'
            For nCntFor := 1 To Len(aCpos)
                AAdd( aCabDTC, aCpos[nCntFor] )
            Next nCntFor
        EndIf
EndIf
		If lAgdEntr
			aItem   := {	{"DTC_NUMNFC" ,aItensEDI[aItensOk[nI],EA_NUMNFC], Nil},;
							{"DTC_SERNFC" ,aItensEDI[aItensOk[nI],EA_SERNFC], Nil},;
							{"DTC_CODPRO" ,aItensEDI[aItensOk[nI],EA_CODPRO], Nil},;
							{"DTC_CODEMB" ,aItensEDI[aItensOk[nI],EA_CODEMB], Nil},;
							{"DTC_CF"     ,DE5->DE5_CFOPNF                  , Nil},;
							{"DTC_EMINFC" ,StoD(aItensEDI[aItensOk[nI],EA_EMINFC]), Nil},;
							{"DTC_QTDVOL" ,aItensEDI[aItensOk[nI],EA_QTDVOL], Nil},;
							{"DTC_PESO"   ,aItensEDI[aItensOk[nI],EA_PESO  ], Nil},;
							{"DTC_PESOM3" ,aItensEDI[aItensOk[nI],EA_PESOM3], Nil},;
							{"DTC_PESLIQ" ,aItensEDI[aItensOk[nI],EA_PESLIQ], Nil},;
							{"DTC_VALOR"  ,aItensEDI[aItensOk[nI],EA_VALOR ], Nil},;
							{"DTC_QTDUNI" ,0         , Nil},;
							{"DTC_EDI"    ,"1"       , Nil},;
							{"DTC_NFENTR" ,"2"       , Nil},;
							{"DTC_NFEID"  ,aItensEDI[aItensOk[nI],EA_NFEID ], Nil} ,; 						
							{"DTC_METRO3" ,nMETRO3, Nil},;
							{"DTC_BASICM" ,nBASEIC, Nil},;
							{"DTC_VALICM" ,nVALICM, Nil},;
							{"DTC_BASESU" ,nBASIST, Nil},;
							{"DTC_VALIST" ,nVALIST, Nil},;
							{"DTC_EMINFE" ,cEMINFE , Nil},;
							{"DTC_CODNFE" ,cCODNFE , Nil},;
							{"DTC_NFELET" ,cNFELET , Nil},;
							{"DTC_TIPAGD" ,cTipAgd, Nil},;
							{"DTC_DATAGD" ,dDatAgd, Nil},;
							{"DTC_PRDAGD" ,cPrdAgd, Nil},;
							{"DTC_INIAGD" ,cIniAgd , Nil},;
							{"DTC_FIMAGD" ,cFimAgd , Nil},;
							{"DTC_MOTAGD" ,cMotAgd , Nil}}
		Else 
			aItem   := {	{"DTC_NUMNFC" ,aItensEDI[aItensOk[nI],EA_NUMNFC], Nil},;
							{"DTC_SERNFC" ,aItensEDI[aItensOk[nI],EA_SERNFC], Nil},;
							{"DTC_CODPRO" ,aItensEDI[aItensOk[nI],EA_CODPRO], Nil},;
							{"DTC_CODEMB" ,aItensEDI[aItensOk[nI],EA_CODEMB], Nil},;
							{"DTC_CF"     ,DE5->DE5_CFOPNF                  , Nil},;
							{"DTC_EMINFC" ,StoD(aItensEDI[aItensOk[nI],EA_EMINFC]), Nil},;
							{"DTC_QTDVOL" ,aItensEDI[aItensOk[nI],EA_QTDVOL], Nil},;
							{"DTC_PESO"   ,aItensEDI[aItensOk[nI],EA_PESO  ], Nil},;
							{"DTC_PESOM3" ,aItensEDI[aItensOk[nI],EA_PESOM3], Nil},;
							{"DTC_PESLIQ" ,aItensEDI[aItensOk[nI],EA_PESLIQ], Nil},;
							{"DTC_VALOR"  ,aItensEDI[aItensOk[nI],EA_VALOR ], Nil},;
							{"DTC_QTDUNI" ,0         , Nil},;
							{"DTC_EDI"    ,"1"       , Nil},;
							{"DTC_NFENTR" ,"2"       , Nil},;
							{"DTC_NFEID"  ,aItensEDI[aItensOk[nI],EA_NFEID ], Nil} ,; 						
							{"DTC_METRO3" ,nMETRO3, Nil},;
							{"DTC_BASICM" ,nBASEIC, Nil},;
							{"DTC_VALICM" ,nVALICM, Nil},;
							{"DTC_BASESU" ,nBASIST, Nil},;
							{"DTC_VALIST" ,nVALIST, Nil},;
							{"DTC_EMINFE" ,cEMINFE , Nil},;
							{"DTC_CODNFE" ,cCODNFE , Nil},;
							{"DTC_NFELET" ,cNFELET , Nil}}

		EndIf 
				
		//--P.E. Adiciona novos campos nos Itens da nota
		If lTME75ITE
    		aCpitem := Execblock("TME75ITE",.F.,.F.,{aItem,})
        	If Valtype(aCpitem) = 'A'
              For nCntFor := 1 To Len(aCpitem)
              	AAdd( aItem, aCpitem[nCntFor] )
            	Next nCntFor
        	EndIf
       EndIf
        
		aAdd(aIteDTC,aClone(aItem))
			
		If Len(aItensOk) == nI
			lCallExec := .T.
		ElseIf	cLotNFC+aItensEDI[aItensOk[nI],  EA_CODCLI]+aItensEDI[aItensOk[nI],  EA_LOJCLI]+aItensEDI[aItensOk[nI],  EA_CGCDES]+aItensEDI[aItensOk[nI],  EA_CODNEG]+aItensEDI[aItensOk[nI],  EA_SERVIC]+aItensEDI[aItensOk[nI],  EA_LOTEDI] <> ;
				cLotNFC+aItensEDI[aItensOk[nI+1],EA_CODCLI]+aItensEDI[aItensOk[nI+1],EA_LOJCLI]+aItensEDI[aItensOk[nI+1],EA_CGCDES]+aItensEDI[aItensOk[nI+1],EA_CODNEG]+aItensEDI[aItensOk[nI+1],EA_SERVIC]+aItensEDI[aItensOk[nI+1],EA_LOTEDI]
			lCallExec := .T.
		EndIf

		If lCallExec
			Begin Transaction
			//-- Inclusão da Nf's do cliente
			MSExecAuto({|u,v,x,y,z| TMSA050(u,v,x,y,z)},aCabDTC,aIteDTC,,,3)

			aIteDTC   := {}
			lCallExec := .F.

			If lMsErroAuto
				AAdd(aMsgErr,{STR0034+TRANSFORM(aItensEDI[aItensOk[nI],EA_CGCREM], x3Picture( "DE5_CGCREM" )),'00','TMSAE55()'}) //"EDI Automático - Erro ao incluir documento de transporte do cliente CGC: "
				lRet := .F.
				DisarmTransaction()
			Else
				//-- Grava tipo de veículo em DVU
				TMSAtuTVei(cFilAnt, aItensEDI[aItensOk[nI],EA_CGCREM], aItensEDI[aItensOk[nI],EA_NUMNFC], aItensEDI[aItensOk[nI],EA_SERNFC],cLotNFC)

				//-- Atualiza Status EDI
				AtuSTAuto( aItensEDI , nI )

			EndIf
			End Transaction
			nVALSEG := 0
		EndIf
	Next nI
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Etapa 4 - Lote de NF com calculo           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSelf:IncRegua1(STR0040)//"Etapa 4 - Lote de NF com calculo"
oSelf:SaveLog(STR0040)//"Etapa 4 - Lote de NF com calculo"

If lRet
	oSelf:SetRegua2(Len(aLotNFC))
	For nI := 1 To Len(aLotNFC)
		oSelf:IncRegua2(STR0036)//"Calculando Lotes..."
		If aLotNFC[nI,LT_CALLOT]
			TMSA200Prc(aLotNFC[nI,LT_FILORI],aLotNFC[nI,LT_LOTNFC])
		EndIf
	Next nI
EndIf

//-- Help
aErroLog := GetAutoGrLog()
If !Empty(aErroLog)
	For nI := 1 To Len(aErroLog)
		Aadd(aMsgErr, { NoAcentoCTE(aErroLog[nI] ),'00','TMSAE55()' })
	Next nI
EndIf
If !Empty(aMsgErr)
	AaddMsgErr( aMsgErr, @aVisErr)
	TmsMsgErr( aVisErr )
EndIf

aCli	 := aSize(aCli, 0)
aCli	 := Nil	
oSelf:SaveLog(STR0013) //"Processamento finalizado"

RestArea(aAreaAtu)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAtuTVei³ Autor ³ Gustavo Almeida       ³ Data ³09/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina de Atualização da Tabela DVU                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAE75                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSAtuTVei(cFilOri, cCGCRem, cNumNFC, cSerNFC, cLotNFC)

Local cSeekDEU  := xFilial("DEU")+cCGCRem+cNumNFC+cSerNFC
Local cCliRem   := Posicione("SA1",3,xFilial("SA1")+cCGCRem,"A1_COD")
Local cLojRem   := Posicione("SA1",3,xFilial("SA1")+cCGCRem,"A1_LOJA")

Default cFilOri := ""
Default cCGCRem := ""
Default cNumNFC := ""
Default cSerNFC := ""
Default cLotNFC := ""

DEU->(dbSetOrder(1))
DEU->(MsSeek(cSeekDEU))
Do While !DEU->(Eof()) .And. DEU->DEU_FILIAL+DEU->DEU_CGCREM+DEU->DEU_DOC+DEU->DEU_SERIE == cSeekDEU
	RecLock("DVU", .T.)
	DVU->DVU_FILIAL := xFilial("DVU")
	DVU->DVU_ITEM   := DEU->DEU_ITEM
	DVU->DVU_FILORI := cFilOri
	DVU->DVU_LOTNFC := cLotNFC
	DVU->DVU_NUMNFC := cNumNFC
	DVU->DVU_SERNFC := cSerNFC
	DVU->DVU_CLIREM := cCliRem
	DVU->DVU_LOJREM := cLojRem
	DVU->DVU_TIPVEI := DEU->DEU_TIPVEI
	DVU->DVU_QTDVEI := DEU->DEU_QTDVEI
	DVU->(MsUnLock())
	DEU->(DbSkip())
EndDo

Return NIL

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSAE75MRK ³ Autor ³ Gustavo Almeida     ³ Data ³09/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Marca itens no listbox                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAE75MRK                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAE75                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSAE75MRK(lTodos,nItem)

Local nI       := 0
Local nPosLine := 1
Local bBlock   := { || }
Local lPEMRK   := .T.
Local lTME75MRK  := ExistBlock("TME75MRK")
Local nItens	 	:= 0

Default nItem  := oListBox:nAt
Default lTodos := .F. 

If !lTodos

	CursorWait()
	//-- Todos com o mesmo loteedi serão marcados ou desmarcados
	If !Empty( aItensEDI[nItem,EA_LOTEDI] )
		nPosLine := aScan( aItensEDI, { |x| x[EA_LOTEDI] == aItensEDI[nItem,EA_LOTEDI] } )
		bBlock   := { || aItensEDI[nI,EA_LOTEDI] == aItensEDI[nItem,EA_LOTEDI] }

	Else
		nPosLine := aScan( aItensEDI, { |x| x[EA_CGCREM] + x[EA_NUMNFC] + x[EA_SERNFC] == aItensEDI[nItem,EA_CGCREM] + aItensEDI[nItem,EA_NUMNFC] + aItensEDI[nItem,EA_SERNFC] } )
		bBlock   := { || aItensEDI[nI,EA_NUMNFC] + aItensEDI[nI,EA_SERNFC] + aItensEDI[nI,EA_CGCREM] == aItensEDI[nItem,EA_NUMNFC] + aItensEDI[nItem,EA_SERNFC] + aItensEDI[nItem,EA_CGCREM] }

	EndIf

		For nI := nPosLine To Len(aItensEDI)

			If Eval( bBlock )
			
				//-- Ponto de entrada("TME75MRK")Checkbox.
				If lTME75MRK
					lPEMRK := ExecBlock("TME75MRK",.F.,.F.,{aItensEDI[nI,EA_CGCREM], aItensEDI[nI,EA_NUMNFC], aItensEDI[nI,EA_SERNFC], nPosLine, lTodosMark, aItensEDI[nI]})
					If	ValType(lPEMRK) == "L"
						lTodosMark := lPEMRK						
						If lTodosMark
							aItensEDI[nI,EA_MARCA] := "1"
						Else
							aItensEDI[nI,EA_MARCA] := "2"
						EndIf				
					EndIf
				Else
					aItensEDI[nI,EA_MARCA] := Iif( aItensEDI[nI,EA_MARCA] == "1", "2", "1" )	
				EndIf
				
				nVolumes := 0
				nPesReal := 0
				nValMerc := 0
				nPesReal := 0
				nPesCub  := 0
				nPesLiq  := 0
				nDoctos := 0
				For nItens := 1 to Len (aItensEDI)
					If aItensEDI[nItens,EA_MARCA] == "1"
						nVolumes += aItensEDI[nItens,EA_QTDVOL]
						nPesReal += aItensEDI[nItens,EA_PESO  ]
						nPesCub  += aItensEDI[nItens,EA_PESOM3]
						nPesLiq  += aItensEDI[nItens,EA_PESLIQ]
						nValMerc += aItensEDI[nItens,EA_VALOR ]
						nDoctos  += 1
					EndIf
				Next
			Else
				Exit
			EndIf

		Next nI
	CursorArrow()
Else
	CursorWait()
	nVolumes := 0
	nPesReal := 0
	nPesCub  := 0
	nPesLiq  := 0
	nValMerc := 0
	nDoctos  := 0

	For nI := 1 To Len(aItensEDI)
			
		//-- Ponto de entrada("TME75MRK")Checkbox.
		If lTME75MRK
			lPEMRK := ExecBlock("TME75MRK",.F.,.F.,{aItensEDI[nI,EA_CGCREM], aItensEDI[nI,EA_NUMNFC], aItensEDI[nI,EA_SERNFC], nPosLine, lTodosMark, aItensEDI[nI]})
			If	ValType(lPEMRK) == "L"
				lTodosMark := lPEMRK
			EndIf
		EndIf
			
		If lTodosMark		
			aItensEDI[nI,EA_MARCA] := "1"
			nVolumes += aItensEDI[nI,EA_QTDVOL]
			nPesReal += aItensEDI[nI,EA_PESO  ]
			nPesCub  += aItensEDI[nI,EA_PESOM3]
			nPesLiq  += aItensEDI[nI,EA_PESLIQ]
			nValMerc += aItensEDI[nI,EA_VALOR ]
			nDoctos  += 1
		Else
			aItensEDI[nI,EA_MARCA] := "2"
		EndIf
	Next nI

	CursorArrow()
EndIf

oVolumes:Refresh()
oPesReal:Refresh()
oValMerc:Refresh()
oPesCub:Refresh()
oPesLiq:Refresh()
oDoctos:Refresh()
oListBox:Refresh()

Return NIL

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSAE75Psq ³  Autor ³ Gustavo Almeida     ³ Data ³20.06.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Pesquisa Documentos EDI                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSAE75Psq()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSAE75                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSAE75Psq()

Local aCbx		:= {}
Local cCampo	:= ""
Local cOrd

Local cData		:= ""
Local lSeek		:= .F.
Local nOrdem	:= 1
Local nSeek		:= 0
Local oCbx
Local oDlg
Local oPsqGet

cCampo := AllTrim(Posicione('SX3', 2, 'DE5_CGCREM'	, 'X3Titulo()'))
Aadd( aCbx, cCampo )

cCampo := AllTrim(Posicione('SX3', 2, 'DT6_NOMREM'	, 'X3Titulo()'))
Aadd( aCbx, cCampo ) 

cCampo := AllTrim(Posicione('SX3', 2, 'DE5_CGCDES'	, 'X3Titulo()'))
Aadd( aCbx, cCampo )

cCampo := AllTrim(Posicione('SX3', 2, 'DT6_NOMDES'	, 'X3Titulo()'))
Aadd( aCbx, cCampo )

cCampo := AllTrim(Posicione('SX3', 2, 'DUD_DOC'		, 'X3Titulo()')) + ' + ' + AllTrim(Posicione('SX3', 2, 'DUD_SERIE'	, 'X3Titulo()'))
Aadd( aCbx, cCampo )

cCampo := AllTrim(Posicione('SX3', 2, 'DE5_LOTEDI'	, 'X3Titulo()'))
Aadd( aCbx, cCampo )

cCampo := Space( 40 )

DEFINE MSDIALOG oDlg FROM 00,00 TO 100,490 PIXEL TITLE STR0005 //"Pesquisa"

@ 05,05 COMBOBOX oCbx VAR cOrd ITEMS aCbx SIZE 206,36 PIXEL OF oDlg ON CHANGE nOrdem := oCbx:nAt

@ 22,05 MSGET oPsqGet VAR cCampo SIZE 206,10 PIXEL 

DEFINE SBUTTON FROM 05,215 TYPE 1 OF oDlg ENABLE ACTION (lSeek := .T.,oDlg:End())
DEFINE SBUTTON FROM 20,215 TYPE 2 OF oDlg ENABLE ACTION oDlg:End()

ACTIVATE MSDIALOG oDlg CENTERED

If lSeek
	cCampo := AllTrim( cCampo )
	If nOrdem == 1
		//-- CGC Remetente
		ASort( aItensEDI,,,{|x,y| x[ EA_CGCREM ] < y[ EA_CGCREM ] })
		nSeek := Ascan( aItensEDI,{ | x | PadR( x[ EA_CGCREM ], Len( cCampo ) ) == cCampo } )
		
	ElseIf nOrdem == 2
		//-- Nome Remetente
		ASort( aItensEDI,,,{|x,y| x[ EA_NOMREM ] < y[ EA_NOMREM ] })
		nSeek := Ascan( aItensEDI,{ | x | PadR( x[ EA_NOMREM ], Len( cCampo ) ) == cCampo } )
		
	ElseIf nOrdem == 3
		//-- CGC Destinatário
		ASort( aItensEDI,,,{|x,y| x[ EA_CGCDES ] < y[ EA_CGCDES ] })
		nSeek := Ascan( aItensEDI,{ | x | PadR( x[ EA_CGCDES ], Len( cCampo ) ) == cCampo } )

	ElseIf nOrdem == 4
		//-- Nome Destinatário
		ASort( aItensEDI,,,{|x,y| x[ EA_NOMDES ] < y[ EA_NOMDES ] })
		nSeek := Ascan( aItensEDI,{ | x | PadR( x[ EA_NOMDES ], Len( cCampo ) ) == cCampo } )

	ElseIf nOrdem == 5
		//-- Docto + Serie
		ASort( aItensEDI,,,{|x,y| x[ EA_NUMNFC ] + x[ EA_SERNFC ] <  y[ EA_NUMNFC ] + y[ EA_SERNFC ] })
		nSeek := Ascan( aItensEDI,{ | x | PadR( x[ EA_NUMNFC ] + x[ EA_SERNFC ], Len( cCampo ) ) == cCampo } )

	ElseIf nOrdem == 6
		//-- Lote Edi
		ASort( aItensEDI,,,{|x,y| x[ EA_LOTEDI ] < y[ EA_LOTEDI] })
		nSeek := Ascan( aItensEDI,{ | x | PadR( x[ EA_LOTEDI ], Len( cCampo ) ) == cCampo } )

	EndIf
EndIf

If nSeek > 0
	oListBox:nAT := nSeek
	oListBox:Refresh()
EndIf
oListBox:SetFocus()

Return NIL

//===========================================================================================================
/*------------- Busca a CNPJ e Incrição Estadual-------------------------------------------
@author  	ALEX AMARAL
@version 	P12 R14
@build		
@since 	26/05/2017
@return 	 */                                                                                                         
//===========================================================================================================
Function TMS75IEDI(cCNPJ, cIEDes, cIEDev )

Local cQuery     := ""
Local cAliasSA1  := GetNextAlias()
Local aRet       := {}

Default cCNPJ  := ""
Default cIEDes := ""
Default cIEDev := ""


		cQuery := " SELECT A1_CGC, A1_INSCR, A1_COD, A1_LOJA, A1_CDRDES, SA1.R_E_C_N_O_ RECNOEDI "
		cQuery += "   FROM " + RetSQLTab("SA1")
		cQuery += "   WHERE A1_FILIAL = '" + xFilial("SA1") + "' "
		cQuery += "     AND A1_CGC = '" + cCNPJ + "'" 	
		If !Empty(cIEDes) 
			cQuery += "     AND A1_INSCR = '" + cIEDes +"' " //--Busca o IE do Destinatario
		ElseIf !Empty(cIEDev)
			cQuery += "     AND A1_INSCR = '" + cIEDev +"' " //--Busca o IE do Devedor
		EndIf
		cQuery += "     AND A1_CDRDES <> ' ' "
		cQuery += "     AND D_E_L_E_T_ = ' ' "
		
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TOPCONN", TcGenQry( , , cQuery ), cAliasSA1, .F., .T. )		
		
	
		If !(cAliasSA1)->(Eof())
			aRet := {(cAliasSA1)->A1_COD,(cAliasSA1)->A1_LOJA, (cAliasSA1)->A1_CDRDES,(cAliasSA1)->RECNOEDI }
		EndIf
		(cAliasSA1)->(DbCloseArea())

Return( aRet )
	
/*/{Protheus.doc} AtuSTAuto
//TODO Atualiza Status EDI
@author caio.y
@since 06/10/2017
@version 1.0
@return ${return}, ${return_description}
@param aItensEDI, array, descricao
@param nI, Numeric, descricao
@type function
/*/
Static Function AtuSTAuto(aItensEDI , nI)
Local aAreaDE5		:= DE5->(GetArea())
Local cChave		:= ""
Local nStart		:= 1 

Default aItensEDI		:= {}
Default nI				:= 1

For nStart := 1 To nI 
	//-- Atualiza DE5
	DE5->(dbGoTo(aItensEDI[nStart,EA_RECDE5]))
		
	RecLock("DE5",.F.)
	DE5->DE5_STAUTO := "1" //-- Exec. com Sucesso
	MsUnlock()
	DE5->(dbSkip())
	
Next nStart

RestArea(aAreaDE5)
Return
	
