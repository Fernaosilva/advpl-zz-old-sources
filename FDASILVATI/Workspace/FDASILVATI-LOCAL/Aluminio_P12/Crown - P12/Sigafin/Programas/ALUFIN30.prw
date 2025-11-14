#Include "PROTHEUS.CH"
#Include "HBUTTON.CH"
#Include "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALUFIN30 ³ AUTOR ³ Fabrício Santos(MRC)  ³ DATA ³ 07/11/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Rotina Especifica de Resgate de Aplicacoes/Emprestimos     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ SIGAFIN - Alumínio - Chamado pelo Menu                 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Financeiro					         	                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³27/12/13³ Chamado 285690 - Permite exportar o historico³±±
±±³               ³        ³de movimentacoes para excel tanto na aplicacao³±±
±±³               ³        ³quanto no emprestimo  						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³25/09/15³ Chamado 331324 - Correção ao estornar várias ³±±
±±³               ³        ³parcelas.                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ALUFIN30()

Private cPerg   := "AFI181"
Private cCadastro := "Resgate/Pagamento"
Private aRotina := {;
{"Pesquisar","AxPesqui",0,1} ,;
{"Visualizar","AxVisual",0,2},;
{"Resgate"  ,'ExecBlock("ALUFI30A",.F.,.F.)',0,4} ,;
{"Estornar" ,'ExecBlock("ALUFI30B",.F.,.F.)',0,5} }

Private cDelFunc := ".T."
Private cString := "SEH"

dbSelectArea("SEH")
dbSetOrder(1)

Pergunte(cPerg,.F.)
SetKey(123,{|| Pergunte(cPerg,.T.)})

dbSelectArea(cString)
mBrowse( 6,1,22,75,cString,,,,,,Fa181Legenda())

Set Key 123 To

Return

User Function ALUFI30A
Local cPadrao    := "585"
Local lDigita    := If(MV_PAR01==1,.T.,.F.)
Local nHdlPrv    := 0
Local lPadrao    := VerPadrao(cPadrao)
Local lContabil  := (MV_PAR02==1)
Local nTotal     := 0
LOCAL cArquivo   := ""
Local aFlagCTB	 := {}
Local lUsaFlag	 := SuperGetMV( "MV_CTBFLAG" , .T. /*lHelp*/, .F. /*cPadrao*/)
Local csequencia := "00"

Private oFolder1
Private oToolBox
Private oOk := LoadBitmap( GetResources(), "LBOK")
Private oNo := LoadBitmap( GetResources(), "LBNO")
Private oGet1
Private oGet2
Private oGet3
Private oGet4
Private oGet5
Private oGet6
Private cMoeda1    := GetMv("MV_SIMB1")
Private cMoeda2    := GetMv("MV_SIMB"+AllTrim(Str(SEH->EH_MOEDA,2)))
Private cNum := SEH->EH_NUMERO+"/"+SEH->EH_REVISAO
Private nTaxa := SEH->EH_TAXA
Private dDtApr := SEH->EH_ULTAPR
Private nVlMoed := 0 //IIF(SEH->EH_MOEDA==1,0,RecMoeda(dDataBase,SEH->EH_MOEDA))
Private nSldPriM1 := SEH->EH_VLCRUZ
Private nSldPriM2 := IIF(SEH->EH_MOEDA==1,0,SEH->EH_VALOR)
Private nPagPriM1 := 0
Private nPagPriM2 := 0
Private nSldJurM1 := 0
Private nSldJurM2 := 0
Private nPagJurM1 := 0
Private nPagJurM2 := 0
Private nSldComM1 := 0
Private nSldComM2 := 0
Private nPagComM1 := 0
Private nPagComM2 := 0
Private nSldIRFM1 := 0
Private nSldIRFM2 := 0
Private nPagIRFM1 := 0
Private nPagIRFM2 := 0
Private nSVCPri := 0
Private nSVCJur := 0
Private nPVCPri := 0
Private nPVCJur := 0
Private nSTOT1 := 0
Private nSTOT2 := 0
Private nPTOT1 := 0
Private nPTOT2 := 0
Private dDtDeb := dDataBase
Private dCred := dDataBase
Private cNat := ""
Private cBco := SEH->EH_BANCO
Private cAge := SEH->EH_AGENCIA
Private cCta := SEH->EH_CONTA
Private nVLDeb := 0
Private cHistor := IIF(SEH->EH_APLEMP=="APL","Resgate de Aplicacao "+SEH->EH_TIPO,"Pagamento de Emprestimo "+SEH->EH_TIPO)
Private nSldAplAtu := 0
Private nRegAplPRI := 0
Private nRegAplJUR := 0
Private nRegAplIRF := 0
Private nRegAplIOF := 0
Private nSldPriAtu := 0
Private nSldJurAtu := 0
Private nSldPriNew := 0
Private nSldJurNew := 0
Private nSldAplNew := 0
Private nVlrCrd := 0
Private nOpca:=0
Private nTxJuros := 0
Private nTxComis := 0
Private nTxImpRe := 0
Private nVcTxJur := 0
Private nVcTxCom := 0
Private nVcTxImp := 0
Private cLote
Private nVlrDesc := 0
Private nTotDesc := 0
LoteCont( "FIN" )

If ( SEH->EH_APLEMP=="APL" )
	cNat := &(GetMv("MV_NATRAPL"))
EndIf
If ( SEH->EH_APLEMP=="EMP" )
	cNat := &(GetMv("MV_NATREMP"))
EndIf

aBrwParc := {}
Private oBrwParc

If !VldResgate()
	Aviso( "ATENÇÃO" , "Esse contrato já possui um resgate nessa data. Verifique a database do sistema!!!" , {"Ok"} )	
	Return
EndIf

If SEH->EH_APLEMP == "EMP"
	DEFINE MSDIALOG oDlg TITLE "Pagamento Emprestimo" FROM 000, 000  TO 600, 800 COLORS 0, 16777215 PIXEL
	@ 0, 0 MSPANEL oTbxPage1 SIZE 0, 0 OF oDlg COLORS 0, 16777215
	@ 0, 0 MSPANEL oTbxPage2 SIZE 0, 0 OF oDlg COLORS 0, 16777215
ElseIf SEH->EH_APLEMP == "APL"
	DEFINE MSDIALOG oDlg TITLE "Resgate Aplicação" FROM 000, 000  TO 600, 800 COLORS 0, 16777215 PIXEL
	@ 0, 0 MSPANEL oTbxPage3 SIZE 0, 0 OF oDlg COLORS 0, 16777215
	@ 0, 0 MSPANEL oTbxPage4 SIZE 0, 0 OF oDlg COLORS 0, 16777215
EndIf
@ 001, 001 TOOLBOX oToolBox SIZE 397, 297 OF oDlg
If SEH->EH_APLEMP == "EMP"
	oToolBox:AddGroup(oTbxPage1, "Pagamento Emprestimo")
	fPagEmp()
	oToolBox:AddGroup(oTbxPage2, "Detalhe Movimentação Emprestimo")
	If SEH->EH_MOEDA == 1
		@ 000, 000 FOLDER oFolder1 SIZE 390, 280 OF oTbxPage2 ITEMS "Real (R$)" COLORS 0, 16777215 PIXEL
		fDetEmpNac()
	Else
		@ 000, 000 FOLDER oFolder1 SIZE 390, 280 OF oTbxPage2 ITEMS "Real (R$)","Dolar (US$)" COLORS 0, 16777215 PIXEL
		fDetEmpNac()
		fDetEmpEst()
	EndIf
ElseIf SEH->EH_APLEMP == "APL"
	oToolBox:AddGroup(oTbxPage3, "Resgate Aplicação")
	fResApl()
	oToolBox:AddGroup(oTbxPage4, "Detalhe Movimentação Aplicação")
	fDetApl()
EndIf
ACTIVATE MSDIALOG oDlg CENTERED

If nOpca == 1
	
	dbSelectArea("SEI")
	dbSetOrder(1)
	dbSeek(xFilial("SEI")+SEH->EH_APLEMP+SEH->EH_NUMERO+SEH->EH_REVISAO)
	While ( !Eof() .And. SEI->EI_FILIAL == xFilial("SEI") .And.;
		SEI->EI_APLEMP == SEH->EH_APLEMP .And.;
		SEI->EI_REVISAO== SEH->EH_REVISAO )
		csequencia := If(cSequencia>SEI->EI_SEQ,cSequencia,SEI->EI_SEQ)
		dbSelectArea("SEI")
		dbSkip()
	EndDo
	cSequencia := Soma1(cSequencia,2)
	Begin Transaction
	
	
	_aGrvSEI := {}
	Reclock("SE5",.T.)
	SE5->E5_FILIAL  := xFilial("SE5")
	SE5->E5_BANCO   := cBco
	SE5->E5_AGENCIA := cAge
	SE5->E5_CONTA   := cCta
	
	RecLock("SEH",.F.)
	
	If SEH->EH_APLEMP == "EMP"
		aAdd(_aGrvSEI,	{"JR","Valor  dos Juros"		, nPagJurM2								, nTxJuros ,nPagJurM1})
		aAdd(_aGrvSEI,	{"BL","Baixa do Longo Prazo"	, nPagPriM2*(100-SEH->EH_PERCPLP)/100	, nVlMoed  ,nPagPriM1*(100-SEH->EH_PERCPLP)/100})
		aAdd(_aGrvSEI,	{"BC","Baixa do Curto Prazo"	, nPagPriM2*SEH->EH_PERCPLP/100			, nVlMoed  ,nPagPriM1*SEH->EH_PERCPLP/100})
		aAdd(_aGrvSEI,	{"BJ","Baixa do Juro"			, nPagJurM2								, nTxJuros ,nPagJurM1})
		aAdd(_aGrvSEI,	{"CO","Baixa da Comissao"		, nPagComM2								, nTxComis ,nPagComM1})
		aAdd(_aGrvSEI,	{"I1","Pagto do Valor do IRF"	, nPagIRFM2								, nTxImpRe ,nPagIRFM1})
		aAdd(_aGrvSEI,	{"VL","Valor do Debito"			, 0										, nVlMoed  ,nVLDeb})
		
		SEH->EH_SALDO	:= (SEH->EH_SALDO-IIF(SEH->EH_MOEDA > 1,nPagPriM2,nPagPriM1))
		
		SE5->E5_DATA    := dDtDeb
		SE5->E5_VALOR   := nVLDeb
		SE5->E5_RECPAG  := "P"
		SE5->E5_TIPODOC := "PE"
	ElseIf SEH->EH_APLEMP == "APL"
		aAdd(_aGrvSEI,	{"BP","Baixa Valor do Principal"	, 0, 0, nRegAplPRI})
		aAdd(_aGrvSEI,	{"JR","Valor dos Juros"				, 0, 0, nRegAplJUR})
		aAdd(_aGrvSEI,	{"RG","Baixa do Valor do Resgate"	, 0, 0, nVlrCrd})
		aAdd(_aGrvSEI,	{"I1","Valor do IRF"				, 0, 0, nRegAplIRF})
		aAdd(_aGrvSEI,	{"I2","Valor do IOF"				, 0, 0, nRegAplIOF})
		
		SEH->EH_SALDO	:= nSldPriNew
		
		SE5->E5_DATA    := dCred
		SE5->E5_VALOR   := nVlrCrd
		SE5->E5_RECPAG  := "R"
		SE5->E5_TIPODOC := "RF"
	EndIf
	
	SEH->EH_STATUS	:= Iif(SEH->EH_SALDO<0.01,"B","A")
	SEH->EH_A_ULTRP := dDataBase
	SEH->(MsUnLock())
	
	SE5->E5_LA      := ""
	SE5->E5_NATUREZ := cNat
	SE5->E5_HISTOR  := cHistor
	SE5->E5_DTDIGIT := dDataBase
	SE5->E5_DTDISPO := SE5->E5_DATA
	SE5->E5_DOCUMEN := SEH->EH_NUMERO+SEH->EH_REVISAO+cSequencia
	SE5->(MsUnLock())
	AtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,SE5->E5_DATA,SE5->E5_VALOR,IIf(SE5->E5_RECPAG=="R","+","-"))
	
	If SEH->EH_APLEMP == "EMP"
		For _I := 1 To Len(aBrwParc)
			If aBrwParc[_I,1]
				PC1->(dbSetOrder(1))
				If PC1->(dbSeek(xFilial()+SEH->(EH_NUMERO+EH_REVISAO)+aBrwParc[_I,2]))
					RecLock("PC1",.F.)
					PC1->PC1_A_DTBX := dDataBase
					PC1->PC1_A_SEQ := cSequencia
					PC1->(MsUnLock())
				EndIf
			EndIf
		Next _I
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Lancamento Contabil                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lPadrao .AND. lContabil
		nHdlPrv := HeadProva( cLote,;
		"FINA181",;
		substr( cUsuario, 7, 6 ),;
		@cArquivo )
	EndIf
	
	
	For _I := 1 To Len(_aGrvSEI)
		RecLock("SEI",.T.)
		SEI->EI_FILIAL  := xFilial("SEI")
		SEI->EI_NUMERO  := SEH->EH_NUMERO
		SEI->EI_REVISAO := SEH->EH_REVISAO
		SEI->EI_TIPODOC := _aGrvSEI[_I,1]
		SEI->EI_DATA    := dDataBase
		SEI->EI_TIPO	:= SEH->EH_TIPO
		SEI->EI_APLEMP  := SEH->EH_APLEMP
		SEI->EI_VALOR   := _aGrvSEI[_I,5]
		SEI->EI_DTDIGIT := dDataBase
		SEI->EI_LA		:= Iif(lContabil,"S","")
		SEI->EI_VLMOED2 := _aGrvSEI[_I,3]
		SEI->EI_MOTBX   := "NOR"
		SEI->EI_HISTOR  := _aGrvSEI[_I,2]
		SEI->EI_ULTAPR  := dDataBase
		SEI->EI_TXMOEDA := _aGrvSEI[_I,4]
		SEI->EI_TAXA 	:= SEH->EH_TAXA
		SEI->EI_SEQ     := cSequencia
		SEI->EI_A_TXORI := nVlMoed
		If Alltrim(_aGrvSEI[_I,1]) == "VL"
			SEI->EI_A_DESJR := nVlrDesc
		EndIf
		SEI->(MsUnLock())
		
		SA6->(dbSetOrder(1))
		SA6->(dbSeek(xFilial()+cBco+cAge+cCta))
		
		If lPadrao .AND. lContabil .And. nHdlPrv > 0
			//Contabiliza pela variavel VALOR. Nao necessita de controle de flag.
			nTotal += DetProva( nHdlPrv,;
			cPadrao,;
			"FINA181" /*cPrograma*/,;
			cLote,;
			/*nLinha*/,;
			/*lExecuta*/,;
			/*cCriterio*/,;
			/*lRateio*/,;
			/*cChaveBusca*/,;
			/*aCT5*/,;
			/*lPosiciona*/,;
			@aFlagCTB,;
			/*aTabRecOri*/,;
			/*aDadosProva*/ )
		EndIf
		
	Next _I
	
	If ( lPadrao .And. lContabil )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Efetiva Lan‡amento Contabil                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RodaProva( nHdlPrv,;
		nTotal)
		
		cA100Incl( cArquivo,;
		nHdlPrv,;
		3 /*nOpcx*/,;
		cLote,;
		lDigita,;
		.F. /*lAglut*/,;
		/*cOnLine*/,;
		/*dData*/,;
		/*dReproc*/,;
		@aFlagCTB,;
		/*aDadosProva*/,;
		/*aDiario*/ )
		aFlagCTB := {}  // Limpa o coteudo apos a efetivacao do lancamento
	EndIf
	
	End Transaction
EndIf

Return

**********************
User Function ALUFI30B
**********************
Local _dDtaUlVl := CToD("//")
Local _nVlrUlVl := 0
Local _cSeqEst := ""
Local _lAchou := .F.
Local _cMsg := "Tem certeza que deseja estornar o "
Local cSimb		:= GetMv("MV_SIMB"+AllTrim(Str(SEH->EH_MOEDA,2)))
Local cPadrao   := "586"
Local lDigita   := If(MV_PAR01==1,.T.,.F.)
Local nHdlPrv   := 0
Local lPadrao   := VerPadrao(cPadrao)
Local lContabil  := (MV_PAR02==1)
LOCAL cArquivo   := ""
Local nTotal    := 0
Local aFlagCTB	 := {}
Local lUsaFlag	 := SuperGetMV( "MV_CTBFLAG" , .T. /*lHelp*/, .F. /*cPadrao*/)
Local nAbSaldo1	:=  0
Local nAbSaldo2	:=  0
Local csequencia 	:= "00"
Local cBcoEst := ""
Local cAgeEst := ""
Local cCntEst := ""
Local nValEst := ""
Local cNat := ""
Local _cLastPagto := ""
Local _lUltMov := .F.
PRIVATE cLote
LoteCont( "FIN" )

If ( SEH->EH_APLEMP=="APL" )
	cNat := &(GetMv("MV_NATRAPL"))
EndIf
If ( SEH->EH_APLEMP=="EMP" )
	cNat := &(GetMv("MV_NATREMP"))
EndIf

_lUltMov := VldUltMov() //Valida se o ultimo movimento foi um resgate
If !_lUltMov
	Aviso( "Não Permitido" , "O último movimento do contrato não é um resgate. Favor verificar!!!" , {"Ok"} )
	Return
EndIf

dbSelectArea("SEI")
dbSetOrder(1)
dbSeek(xFilial("SEI")+SEH->EH_APLEMP+SEH->EH_NUMERO+SEH->EH_REVISAO)

While ( !Eof() .And. xFilial("SEI")  == SEI->EI_FILIAL .And.;
	SEH->EH_APLEMP  == SEI->EI_APLEMP .And.;
	SEH->EH_NUMERO  == SEI->EI_NUMERO .And.;
	SEH->EH_REVISAO == SEI->EI_REVISAO )
	If SEH->EH_APLEMP == "APL"
		If ( SEI->EI_TIPODOC == "RG" .And. SEI->EI_MOTBX=="NOR" .And. ;
			SEI->EI_STATUS != "C" )
			_dDtaUlVl := SEI->EI_DATA
			_nVlrUlVl := SEI->EI_VALOR
			_cSeqEst := SEI->EI_SEQ
			_lAchou := .T.
		EndIf
	ElseIf SEH->EH_APLEMP == "EMP"
		If ( SEI->EI_TIPODOC == "VL" .And. SEI->EI_MOTBX=="NOR" .And. ;
			SEI->EI_STATUS != "C" )
			_dDtaUlVl := SEI->EI_DATA
			_nVlrUlVl := SEI->EI_VALOR
			_cSeqEst := SEI->EI_SEQ
			_lAchou := .T.
		EndIf	
	EndIf
	csequencia := If(cSequencia>SEI->EI_SEQ,cSequencia,SEI->EI_SEQ)
	dbSelectArea("SEI")
	dbSkip()
EndDo
cSequencia := Soma1(cSequencia,2)

_cQry := " SELECT E5_BANCO, E5_AGENCIA, E5_CONTA, E5_VALOR, E5_DOCUMEN"
_cQry += " FROM "+RetSqlName("SE5")
_cQry += " WHERE D_E_L_E_T_ = ' ' "
_cQry += " AND E5_FILIAL = '"+xFilial("SE5")+"'"
_cQry += " AND E5_DATA >= '"+DToS(_dDtaUlVl)+"'"
If SEH->EH_APLEMP == "APL"
	_cQry += " AND E5_TIPODOC = 'RF'"
	_cQry += " AND E5_RECPAG = 'R'"
Else
	_cQry += " AND E5_TIPODOC = 'PE'"
	_cQry += " AND E5_RECPAG = 'P'"
EndIf
_cQry += " AND E5_DOCUMEN = '"+SEH->(EH_NUMERO+EH_REVISAO)+_cSeqEst+"'"
TcQuery _cQry New Alias "QRY"
If !QRY->(EOF())
	cBcoEst := QRY->E5_BANCO
	cAgeEst := QRY->E5_AGENCIA
	cCntEst := QRY->E5_CONTA
	nValEst := SE5->E5_VALOR
	QRY->(dbCloseArea())
Else
	QRY->(dbCloseArea())
	MsgStop("Erro na identificação do banco para estorno!")
	Return
EndIf

If _lAchou
	If SEH->EH_APLEMP=="EMP"
		_cMsg += " pagamento "
	Else
		_cMsg += " resgate "
	EndIf
	_cMsg += " realizado no dia "+DToC(_dDtaUlVl)+" no valor de R$ "+AllTrim(Transform(_nVlrUlVl,"@e 999,999,999.99"))+"?"
	If MsgYesNo(_cMsg)
		Begin Transaction
		SEI->(dbSetOrder(3))
		aMovEst := {}
		If SEI->(dbSeek(SEH->EH_FILIAL+SEH->EH_APLEMP+DToS(_dDtaUlVl)+SEH->EH_NUMERO+SEH->EH_REVISAO+"NOR"))
			While !SEI->(EOF()) .AND. SEI->(EI_FILIAL+EI_APLEMP+DTOS(EI_DTDIGIT)+EI_NUMERO+EI_REVISAO+EI_MOTBX) == SEH->(EH_FILIAL+EH_APLEMP+DToS(_dDtaUlVl)+EH_NUMERO+EH_REVISAO+"NOR")
				If SEI->EI_STATUS <> "C"
					aadd(aMovEst,Array(SEI->(FCount())))
					
					For nCntFor := 1 To SEI->(FCount())
						aMovEst[Len(aMovEst),nCntFor] := SEI->(FieldGet(nCntFor))
					Next nCntFor
					
					
					If SEI->EI_APLEMP == "EMP"
						If SEI->EI_TIPODOC $ "BL.BC"
							nAbSaldo1 +=  SEI->EI_VALOR
							nAbSaldo2 +=  SEI->EI_VLMOED2
						EndIf
					Else
						If SEI->EI_TIPODOC $ "BP"
							nAbSaldo1 +=  SEI->EI_VALOR
							nAbSaldo2 +=  SEI->EI_VLMOED2
						EndIf
					EndIf
					
					RecLock("SEI",.F.)
					SEI->EI_STATUS := "C"
					SEI->(MsUnLock())
				EndIf
				SEI->(dbSkip())
			EndDo
			
			If SEH->EH_APLEMP == "APL"
				RecLock("SEH",.F.)
				SEH->EH_SALDO	:= SEH->EH_SALDO + nAbSaldo1
				SEH->EH_STATUS	:= Iif(SEH->EH_SALDO<0.01,"B","A")
				SEH->(MsUnLock())
			Else
				RecLock("SEH",.F.)
				SEH->EH_SALDO	:= (SEH->EH_SALDO+IIF(SEH->EH_MOEDA>1,nAbSaldo2,nAbSaldo1))
				SEH->EH_STATUS	:= Iif(SEH->EH_SALDO<0.01,"B","A")
				SEH->(MsUnLock())
			EndIf
			
			Reclock("SE5",.T.)
			SE5->E5_FILIAL  := xFilial("SE5")
			SE5->E5_BANCO   := cBcoEst
			SE5->E5_AGENCIA := cAgeEst
			SE5->E5_CONTA   := cCntEst
			SE5->E5_DATA    := dDataBase
			SE5->E5_VALOR   := nValEst
			If SEH->EH_APLEMP == "APL"
				SE5->E5_RECPAG  := "P"
				SE5->E5_TIPODOC := "RF"
				SE5->E5_HISTOR  := "Est.Resg. Aplicacao "+SEH->EH_TIPO
			Else
				SE5->E5_RECPAG  := "R"
				SE5->E5_TIPODOC := "PE"
				SE5->E5_HISTOR  := "Est.Pagto Emprestimo "+SEH->EH_TIPO
			EndIf
			SE5->E5_LA      := Iif(lContabil,"S","")
			SE5->E5_NATUREZ := cNat
			SE5->E5_DTDIGIT := dDataBase
			SE5->E5_DTDISPO := SE5->E5_DATA
			SE5->E5_DOCUMEN := SEH->EH_NUMERO+SEH->EH_REVISAO+cSequencia
			MsUnlock()
			AtuSalBco(SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA,SE5->E5_DATA,SE5->E5_VALOR,IIf(SE5->E5_RECPAG=="R","+","-"))
			
			If SEH->EH_APLEMP == "EMP"
				/*PC1->(dbSetOrder(2))
				PC1->(dbSeek(xFilial()+SEH->(EH_NUMERO+EH_REVISAO)+_cSeqEst))
				While !PC1->(EOF()) .AND. PC1->PC1_FILIAL == xFilial("PC1") .AND. PC1->PC1_A_NUM == SEH->(EH_NUMERO+EH_REVISAO) .AND. PC1->PC1_A_SEQ == _cSeqEst
					RecLock("PC1",.F.)
					PC1->PC1_A_DTBX := CToD("//")
					PC1->PC1_A_SEQ := ""
					PC1->(MsUnLock())
					PC1->(dbSkip())
				EndDo*/ //Alex Borges - 25/09/15 - Chamado 331324
				
	        	//Alex Borges - 25/09/15 - Chamado 331324
	        	//Foi alterado para UPDATE pois a atualização do campo PC1_A_SEQ para branco disposicionava o índice e o While disposicionou.
	        	_cUpdate := " UPDATE "+RetSqlName('PC1')+" SET PC1_A_DTBX = ' ', PC1_A_SEQ = ' ' "
				_cUpdate += "  WHERE PC1_FILIAL = '"+xFilial("PC1")+"' "
				_cUpdate += "    AND PC1_A_NUM = '"+Alltrim(SEH->(EH_NUMERO+EH_REVISAO))+"' 
				_cUpdate += "    AND PC1_A_SEQ = '"+Alltrim(_cSeqEst)+"' "
				_cUpdate += "    AND D_E_L_E_T_ <> '*' "
								           
				If TCSQLExec(_cUpdate) != 0
					MsgAlert("Erro ao atualizar os campos PC1_A_DTBX e PC1_A_SEQ na Tabela PC1. '"+TCSQLERROR())
				Else
					TcSqlExec( "COMMIT" )
				EndIf			
				
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Lancamento Contabil                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lPadrao .AND. lContabil
				nHdlPrv := HeadProva( cLote,;
				"FINA181",;
				substr( cUsuario, 7, 6 ),;
				@cArquivo )
			EndIf
			
			For nCntFor := 1 To Len(aMovEst)
				RecLock("SEI",.T.)
				
				For nCntFor1 := 1 To Len(aMovEst[nCntFor])
					SEI->(FieldPut(nCntFor1,aMovEst[nCntFor,nCntFor1]))
				Next nCntFor1
				
				SEI->EI_DTDIGIT	:= dDatabase
				
				SA6->(dbSetOrder(1))
				SA6->(dbSeek(xFilial()+cBcoEst+cAgeEst+cCntEst))
				
				If lPadrao .AND. lContabil .And. nHdlPrv > 0
					//Contabiliza pela variavel VALOR. Nao necessita de controle de flag.
					nTotal += DetProva( nHdlPrv,;
					cPadrao,;
					"FINA181" /*cPrograma*/,;
					cLote,;
					/*nLinha*/,;
					/*lExecuta*/,;
					/*cCriterio*/,;
					/*lRateio*/,;
					/*cChaveBusca*/,;
					/*aCT5*/,;
					/*lPosiciona*/,;
					@aFlagCTB,;
					/*aTabRecOri*/,;
					/*aDadosProva*/ )
				EndIf
				
				SEI->EI_VALOR		*= (-1)
				SEI->EI_VLMOED2		*= (-1)
				SEI->EI_LA			:= Iif(lContabil,"S","")
				SEI->EI_SEQ			:= cSequencia
				SEI->EI_STATUS		:= "C"
				SEI->(MsUnLock())
				
				If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil
					aAdd( aFlagCTB, { "EI_LA", "S", "SEI", SEI->( RecNo() ), 0, 0, 0} )
				EndIf
			Next nCntFor
		EndIf
		
		//Grava a data do pagamento/resgate Anterior
		_cLastPagto := LastPgto()
		SEH->(Reclock("SEH",.F.))
		SEH->EH_A_ULTRP := StoD(_cLastPagto)
		SEH->(Msunlock())
		
		If ( lPadrao .And. lContabil )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Efetiva Lan‡amento Contabil                                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			RodaProva( nHdlPrv,;
			nTotal)
			
			cA100Incl( cArquivo,;
			nHdlPrv,;
			3 /*nOpcx*/,;
			cLote,;
			lDigita,;
			.F. /*lAglut*/,;
			/*cOnLine*/,;
			/*dData*/,;
			/*dReproc*/,;
			@aFlagCTB,;
			/*aDadosProva*/,;
			/*aDiario*/ )
			aFlagCTB := {}  // Limpa o coteudo apos a efetivacao do lancamento
		EndIf
		
		End Transaction
	EndIf
Else
	MsgStop("Não foi localizado nenhum "+Iif(SEH->EH_APLEMP=="EMP","pagamento","resgate")+" para este contrato de "+Iif(SEH->EH_APLEMP=="EMP","Emprestimo.","Aplicação."))
EndIf
Return

***********************
Static Function fPagEmp
***********************

nTxJuros := nVlMoed
nTxComis := nVlMoed
nTxImpRe := nVlMoed

_cQry := " SELECT * FROM "+RetSqlName("PC1")
_cQry += " WHERE D_E_L_E_T_ = ' '"
_cQry += " AND PC1_FILIAL = '"+SEH->EH_FILIAL+"'"
_cQry += " AND PC1_A_NUM = '"+SEH->EH_NUMERO+SEH->EH_REVISAO+"'"
_cQry += " ORDER BY PC1_A_PARC"
TcQuery _cQry New Alias "QRY"
While !QRY->(EOF())
	aAdd(aBrwParc,{.F.,QRY->PC1_A_PARC,StoD(QRY->PC1_A_VENC),Transform(QRY->PC1_A_VLR,"@E 999,999,999.99"),SToD(QRY->PC1_A_DTBX)})
	QRY->(dbSkip())
EndDo
QRY->(dbCloseArea())

If Len(aBrwParc) > 0
	@ 010, 050 LISTBOX oBrwParc Fields HEADER "","Parcela","Dt. Vencimento","Valor","Dt. Baixa" SIZE 301, 80 OF oTbxPage1 PIXEL ColSizes 50,50
	oBrwParc:SetArray(aBrwParc)
	oBrwParc:bLine := {|| {;
	IIf(aBrwParc[oBrwParc:nAT,1],oOk,oNo),;
	aBrwParc[oBrwParc:nAt,2],;
	aBrwParc[oBrwParc:nAt,3],;
	aBrwParc[oBrwParc:nAt,4],;
	aBrwParc[oBrwParc:nAt,5];
	}}
	oBrwParc:bLDblClick := {|| bSelParc()}
EndIf

@ 90, 049 MSPANEL oPnlPagEmp PROMPT "" SIZE 301, 170 OF oTbxPage1 COLORS 0, 16777215
@ 001.5,002.0 TO 035.0,299.5 PIXEL PROMPT "Dados do Emprestimo" OF oPnlPagEmp
@ 008.0,009.0 SAY "Codigo"				SIZE 18.0,09.0  OF oPnlPagEmp PIXEL
@ 008.0,042.0 MSGET cNum				SIZE 59.0,09.0  OF oPnlPagEmp PIXEL WHEN .F.
@ 008.0,119.0 SAY "Taxa"				SIZE 18.0,09.0  OF oPnlPagEmp PIXEL
@ 008.0,142.0 MSGET nTaxa				SIZE 52.0,09.0  OF oPnlPagEmp PIXEL PICTURE PesqPict("SEH","EH_TAXA",14) WHEN .F.
@ 008.0,206.5 SAY "Dt. Ult. Aprop."		SIZE 30.0,09.0  OF oPnlPagEmp PIXEL
@ 008.0,240.0 MSGET dDtApr				SIZE 32.0,09.0  OF oPnlPagEmp PIXEL WHEN .F.
@ 021.0,009.0 SAY "Valor da Moeda"		SIZE 50.0,09.0  OF oPnlPagEmp PIXEL
//@ 021.0,054.0 MSGET nVlMoed			SIZE 50.0,09.0  OF oPnlPagEmp Hasbutton PIXEL PICTURE PesqPict("SM2","M2_MOEDA2",14) WHEN .F. VALID CalcTela()
@ 021.0,054.0 MSGET nVlMoed				SIZE 50.0,09.0  OF oPnlPagEmp Hasbutton PIXEL PICTURE PesqPict("SEH","EH_A_TXMOE",14) WHEN .F. VALID CalcTela()

@ 036.0,002.0 TO 128.5,299.5 PIXEL PROMPT "Dados do Pagto" OF oPnlPagEmp
@ 043.0,004.0 SAY "Operacao"         	SIZE 52.5,07.5  OF oPnlPagEmp PIXEL
@ 043.0,061.5 SAY "Saldo"+" "+cMoeda1   SIZE 52.5,07.5  OF oPnlPagEmp PIXEL
@ 043.0,121.5 SAY "Saldo"+" "+cMoeda2   SIZE 52.5,07.5  OF oPnlPagEmp PIXEL
@ 043.0,180.5 SAY "Pagto"+" "+cMoeda1 	SIZE 52.5,07.5  OF oPnlPagEmp PIXEL
@ 043.0,240.5 SAY "Pagto"+" "+cMoeda2 	SIZE 52.5,07.5  OF oPnlPagEmp PIXEL

@ 051.0,004.0 SAY "Valor Principal"		SIZE 52.5,09.0  OF oPnlPagEmp PIXEL
@ 051.0,060.5 MSGET nSldPriM1			SIZE 57.0,09.0  OF oPnlPagEmp PIXEL PICTURE PesqPict("SEH","EH_SALDO",18) 	WHEN .F.
@ 051.0,120.0 MSGET nSldPriM2			SIZE 57.0,09.0  OF oPnlPagEmp PIXEL PICTURE PesqPict("SEH","EH_SALDO",18)	WHEN .F.
@ 051.0,179.5 MSGET oGet1 VAR nPagPriM1	SIZE 57.0,09.0  OF oPnlPagEmp PIXEL PICTURE PesqPict("SEH","EH_SALDO",18)	WHEN .F.
@ 051.0,239.0 MSGET oGet2 VAR nPagPriM2	SIZE 57.0,09.0  OF oPnlPagEmp PIXEL PICTURE PesqPict("SEH","EH_SALDO",18)	WHEN .F.

@ 055.0,050.0 SAY "Tx."					SIZE 52.5,09.0  OF oPnlPagEmp PIXEL
@ 062.0,004.0 SAY "Juros"				SIZE 52.5,09.0  OF oPnlPagEmp PIXEL
//@ 062.0,027.0 MSGET nTxJuros            SIZE 45.0,09.0  OF oPnlPagEmp Hasbutton PIXEL PICTURE PesqPict("SM2","M2_MOEDA2",14) WHEN .T. VALID CalcTela()
@ 062.0,025.0 MSGET nTxJuros            SIZE 47.0,09.0  OF oPnlPagEmp Hasbutton PIXEL PICTURE PesqPict("SEH","EH_A_TXMOE",14) WHEN .T. VALID CalcTela()
@ 062.0,060.5 MSGET nSldJurM1			SIZE 57.0,09.0  OF oPnlPagEmp PIXEL PICTURE PesqPict("SEH","EH_SALDO",18)	WHEN .F.
@ 062.0,120.0 MSGET nSldJurM2			SIZE 57.0,09.0  OF oPnlPagEmp PIXEL PICTURE PesqPict("SEH","EH_SALDO",18)	WHEN .F.
@ 062.0,179.5 MSGET nPagJurM1			SIZE 57.0,09.0  OF oPnlPagEmp PIXEL Hasbutton PICTURE PesqPict("SEH","EH_SALDO",18)	VALID CalcTela()
@ 062.0,239.0 MSGET nPagJurM2			SIZE 57.0,09.0  OF oPnlPagEmp PIXEL Hasbutton PICTURE PesqPict("SEH","EH_SALDO",18)	WHEN SEH->EH_MOEDA!=1 VALID CalcTela()

@ 073.0,004.0 SAY "Comis."			SIZE 52.5,09.0  OF oPnlPagEmp PIXEL
//@ 073.0,027.0 MSGET nTxComis            SIZE 45.0,09.0  OF oPnlPagEmp Hasbutton PIXEL PICTURE PesqPict("SM2","M2_MOEDA2",14) WHEN .T. VALID CalcTela()
@ 073.0,025.0 MSGET nTxComis            SIZE 47.0,09.0  OF oPnlPagEmp Hasbutton PIXEL PICTURE PesqPict("SEH","EH_A_TXMOE",14) WHEN .T. VALID CalcTela()
@ 073.0,060.5 MSGET nSldComM1			SIZE 57.0,09.0  OF oPnlPagEmp PIXEL PICTURE PesqPict("SEH","EH_SALDO",18)	WHEN .F.
@ 073.0,120.0 MSGET nSldComM2			SIZE 57.0,09.0  OF oPnlPagEmp PIXEL PICTURE PesqPict("SEH","EH_SALDO",18) 	WHEN .F.
@ 073.0,179.5 MSGET nPagComM1			SIZE 57.0,09.0  OF oPnlPagEmp PIXEL Hasbutton PICTURE PesqPict("SEH","EH_SALDO",18)	VALID CalcTela()
@ 073.0,239.0 MSGET nPagComM2			SIZE 57.0,09.0  OF oPnlPagEmp PIXEL Hasbutton PICTURE PesqPict("SEH","EH_SALDO",18)	WHEN SEH->EH_MOEDA!=1 VALID CalcTela()

@ 084.0,004.0 SAY "I.R."   				SIZE 52.5,09.0  OF oPnlPagEmp PIXEL
//@ 084.0,027.0 MSGET nTxImpRe            SIZE 45.0,09.0  OF oPnlPagEmp Hasbutton PIXEL PICTURE PesqPict("SM2","M2_MOEDA2",14) WHEN .T. VALID CalcTela()
@ 084.0,025.0 MSGET nTxImpRe            SIZE 47.0,09.0  OF oPnlPagEmp Hasbutton PIXEL PICTURE PesqPict("SEH","EH_A_TXMOE",14) WHEN .T. VALID CalcTela()
@ 084.0,060.5 MSGET nSldIRFM1			SIZE 57.0,09.0  OF oPnlPagEmp PIXEL PICTURE PesqPict("SEH","EH_SALDO",18)	WHEN .F.
@ 084.0,120.0 MSGET nSldIRFM2			SIZE 57.0,09.0  OF oPnlPagEmp PIXEL PICTURE PesqPict("SEH","EH_SALDO",18) 	WHEN .F.
@ 084.0,179.5 MSGET nPagIRFM1			SIZE 57.0,09.0  OF oPnlPagEmp PIXEL Hasbutton PICTURE PesqPict("SEH","EH_SALDO",18)	VALID CalcTela()
@ 084.0,239.0 MSGET nPagIRFM2			SIZE 57.0,09.0  OF oPnlPagEmp PIXEL Hasbutton PICTURE PesqPict("SEH","EH_SALDO",18)	WHEN SEH->EH_MOEDA!=1 VALID CalcTela()

@ 095.0,004.0 SAY "VC Principal"   		SIZE 52.5,09.0  OF oPnlPagEmp PIXEL
@ 095.0,060.5 MSGET nSVCPri             SIZE 57.0,09.0  OF oPnlPagEmp PIXEL PICTURE PesqPict("SEH","EH_SALDO",18) WHEN .F.
@ 095.0,179.5 MSGET nPVCPri             SIZE 57.0,09.0  OF oPnlPagEmp PIXEL PICTURE PesqPict("SEH","EH_SALDO",18) WHEN .F.

@ 106.0,004.0 SAY "VC Jr/Com./I.R. "    SIZE 52.5,09.0  OF oPnlPagEmp PIXEL
@ 106.0,060.5 MSGET nSVCJur             SIZE 57.0,09.0  OF oPnlPagEmp PIXEL PICTURE PesqPict("SEH","EH_SALDO",18)  WHEN .F.
@ 106.0,179.5 MSGET nPVCJur             SIZE 57.0,09.0  OF oPnlPagEmp PIXEL PICTURE PesqPict("SEH","EH_SALDO",18) WHEN .F.

@ 117.0,004.0 SAY "(=) Totais"       	SIZE 52.5,09.0  OF oPnlPagEmp PIXEL
@ 117.0,060.5 MSGET nSTOT1              SIZE 57.0,09.0  OF oPnlPagEmp PIXEL Hasbutton PICTURE PesqPict("SEH","EH_SALDO",18) 	WHEN .F.
@ 117.0,120.0 MSGET nSTOT2              SIZE 57.0,09.0  OF oPnlPagEmp PIXEL Hasbutton PICTURE PesqPict("SEH","EH_SALDO",18)		WHEN .F.
@ 117.0,179.5 MSGET oGet3 VAR nPTOT1    SIZE 57.0,09.0  OF oPnlPagEmp PIXEL Hasbutton PICTURE PesqPict("SEH","EH_SALDO",18)		WHEN .F.
@ 117.0,239.0 MSGET oGet4 VAR nPTOT2    SIZE 57.0,09.0  OF oPnlPagEmp PIXEL Hasbutton PICTURE PesqPict("SEH","EH_SALDO",18)	 	WHEN .F.

@ 129.0,002.0 TO 168.0,299.5 PIXEL PROMPT "Dados do Debito"     OF oPnlPagEmp
@ 135.0,006.0 SAY "Dt.Debito"        SIZE 23.0,09.0  OF oPnlPagEmp PIXEL
@ 146.0,006.0 SAY "Natureza"         SIZE 23.0,09.0  OF oPnlPagEmp PIXEL
@ 157.0,006.0 SAY "Banco"            SIZE 23.0,09.0  OF oPnlPagEmp PIXEL
@ 135.0,052.5 MSGET dDtDeb           SIZE 35.0,09.0  OF oPnlPagEmp Hasbutton PIXEL VALID dDtDeb >= dDataBase
@ 146.0,052.5 MSGET cNat             SIZE 35.0,09.0  OF oPnlPagEmp Hasbutton PIXEL PICTURE "@!" Valid ExistCpo("SED",cNat) F3 "SED"
@ 157.0,052.5 MSGET cBco             SIZE 35.0,09.0  OF oPnlPagEmp Hasbutton PIXEL PICTURE "@!" F3 "SA6"     VALID ExistCpo("SA6",cBco)
@ 135.0,099.0 SAY "Agencia"          SIZE 23.0,09.0  OF oPnlPagEmp PIXEL
@ 146.0,099.0 SAY "Conta"            SIZE 23.0,09.0  OF oPnlPagEmp PIXEL
@ 157.0,099.0 SAY "Vlr.Debito"       SIZE 23.0,09.0  OF oPnlPagEmp PIXEL
@ 135.0,123.5 MSGET cAge             SIZE 45.0,09.0  OF oPnlPagEmp Hasbutton PIXEL PICTURE "@!" VALID ExistCpo("SA6",cBco+cAge)
@ 146.0,123.5 MSGET cCta             SIZE 45.0,09.0  OF oPnlPagEmp Hasbutton PIXEL PICTURE "@!" VALID ExistCpo("SA6",cBco+cAge+CCta)
@ 157.0,123.5 MSGET oGet5 VAR nVLDeb SIZE 57.0,09.0  OF oPnlPagEmp Hasbutton PIXEL PICTURE PesqPict("SEH","EH_SALDO",18) WHEN .F.
@ 135.0,170.5 SAY "Vlr.Desc/Acresc"  SIZE 52.5,09.0  OF oPnlPagEmp PIXEL
@ 135.0,205.0 MSGET nVlrDesc         SIZE 57.0,09.0  OF oPnlPagEmp PIXEL Hasbutton PICTURE PesqPict("SEH","EH_SALDO",18) WHEN .T. VALID CalcTela()
@ 146.0,170.5 SAY "Total C/Desc."    SIZE 52.5,09.0  OF oPnlPagEmp PIXEL
@ 146.0,205.0 MSGET oGet6 VAR nTotDesc SIZE 57.0,09.0  OF oPnlPagEmp PIXEL Hasbutton PICTURE PesqPict("SEH","EH_SALDO",18) WHEN .F. 

DEFINE SBUTTON FROM 135,270 TYPE 1 ENABLE ACTION (nOpca:=1,oDlg:End()) OF oPnlPagEmp
DEFINE SBUTTON FROM 146,270 TYPE 2 ENABLE ACTION oDlg:End() OF oPnlPagEmp

Return

*************************
Static Function fResApl()
*************************
@ 001,004 TO 036,276 PROMPT "Dados da Operacao" OF oTbxPage3  PIXEL
@ 010,010 SAY "Codigo"					SIZE 18,09  OF oTbxPage3 PIXEL
@ 010,033 MSGET cNum					SIZE 33,09  OF oTbxPage3 PIXEL WHEN .F.
@ 010,072 SAY "Inst.Financeira"			SIZE 45,09  OF oTbxPage3 PIXEL
@ 010,115 MSGET SEH->EH_NBANCO			SIZE 63,09  OF oTbxPage3 PIXEL WHEN .F.
@ 010,183 SAY "Emissao"					SIZE 21,09  OF oTbxPage3 PIXEL
@ 010,206 MSGET SEH->EH_DATA			SIZE 18,09  OF oTbxPage3 PIXEL WHEN .F.
@ 023,010 SAY "Vlr.Principal"			SIZE 39,09  OF oTbxPage3 PIXEL
@ 023,052 MSGET SEH->EH_SALDO			SIZE 66,09  OF oTbxPage3 PIXEL PICTURE PesqPict("SEH","EH_SALDO",18) 	WHEN .F.
@ 023,127 SAY "Sld. Aplicado Atual"		SIZE 42,09  OF oTbxPage3 PIXEL
@ 023,173 MSGET nSldAplAtu				SIZE 66,09  OF oTbxPage3 PIXEL PICTURE PesqPict("SEH","EH_VALOR",18) 	WHEN .F.
@ 038,004 TO 140,132 PROMPT "Dados do Resgate" OF oTbxPage3  PIXEL
@ 047,010 SAY "Banco"					SIZE 18,08  OF oTbxPage3 PIXEL
@ 047,031 MSGET cBco					SIZE 18,08  OF oTbxPage3 Hasbutton PIXEL VALID VALID ExistCpo("SA6",cBco) F3 "SA6"
@ 047,062 SAY "Agencia"					SIZE 24,08  OF oTbxPage3 PIXEL
@ 047,092 MSGET cAge					SIZE 36,08  OF oTbxPage3 PIXEL VALID ExistCpo("SA6",cBco+cAge)
@ 058,010 SAY "Conta"					SIZE 18,08  OF oTbxPage3 PIXEL
@ 058,031 MSGET cCta					SIZE 33,08  OF oTbxPage3 PIXEL VALID ExistCpo("SA6",cBco+cAge+CCta)
@ 058,077 SAY "Crd."					SIZE 36,08  OF oTbxPage3 PIXEL
@ 058,092 MSGET dCred					SIZE 36,08  OF oTbxPage3 Hasbutton PIXEL VALID dCred >= dDataBase
@ 069,010 SAY "Natureza"				SIZE 36,08  OF oTbxPage3 PIXEL
@ 069,060 MSGET cNat					SIZE 68,08  OF oTbxPage3 Hasbutton PIXEL VALID ExistCpo("SED",cNat) F3 "SED"
@ 080,010 SAY "Histor."					SIZE 21,08  OF oTbxPage3 PIXEL
@ 080,037 MSGET cHistor					SIZE 91,08  OF oTbxPage3 PIXEL
@ 091,010 SAY "(+)Vlr.Resgate"			SIZE 46,08  OF oTbxPage3 PIXEL
@ 091,060 MSGET nRegAplPRI				SIZE 68,08  OF oTbxPage3 Hasbutton PIXEL PICTURE PesqPict("SEH","EH_VALOR",18) 	VALID CalcTela()
@ 102,010 SAY "(+)Vlr. Juros"			SIZE 46,08  OF oTbxPage3 PIXEL
@ 102,060 MSGET oGet01 VAR nRegAplJUR	SIZE 68,08  OF oTbxPage3 PIXEL PICTURE PesqPict("SEH","EH_VALJUR",18) WHEN .T. VALID CalcTela()
@ 113,010 SAY "(-)Vlr. I.R."			SIZE 46,08  OF oTbxPage3 PIXEL
@ 113,060 MSGET oGet02 VAR nRegAplIRF	SIZE 68,08  OF oTbxPage3 PIXEL PICTURE PesqPict("SEH","EH_VALIRF",18) WHEN .T. VALID CalcTela()
@ 124,010 SAY "(-)Vlr. IOF"				SIZE 46,08  OF oTbxPage3 PIXEL
@ 124,060 MSGET oGet03 VAR nRegAplIOF	SIZE 68,08  OF oTbxPage3 PIXEL PICTURE PesqPict("SEH","EH_VALIOF",18) WHEN .T. VALID CalcTela()
@ 038,132 TO 140,276 PROMPT "Dados do Saldo" OF oTbxPage3 PIXEL
@ 047,138 SAY "Saldo Principal Atual"	SIZE 51,08 	OF oTbxPage3 PIXEL
@ 047,204 MSGET oGet04 VAR nSldPriAtu	SIZE 68,08  OF oTbxPage3 PIXEL PICTURE PesqPict("SEH","EH_VALREG",18)	WHEN .F.
@ 058,138 SAY "Saldo Juros Atual"		SIZE 51,08 	OF oTbxPage3 PIXEL
@ 058,204 MSGET oGet05 VAR nSldJurAtu	SIZE 68,08  OF oTbxPage3 PIXEL PICTURE PesqPict("SEH","EH_VALREG",18)	WHEN .F.
@ 069,138 SAY "Saldo Principal Novo"	SIZE 51,08 	OF oTbxPage3 PIXEL
@ 069,204 MSGET oGet06 VAR nSldPriNew	SIZE 68,08  OF oTbxPage3 PIXEL PICTURE PesqPict("SEH","EH_SALDO",18)	WHEN .F.
@ 080,138 SAY "Saldo Juros Novo"		SIZE 51,08 	OF oTbxPage3 PIXEL
@ 080,204 MSGET oGet07 VAR nSldJurNew	SIZE 68,08  OF oTbxPage3 PIXEL PICTURE PesqPict("SEH","EH_VALJUR",18) 	WHEN .F.
@ 091,138 SAY "Saldo Aplicado Final"	SIZE 51,08 	OF oTbxPage3 PIXEL
@ 091,204 MSGET oGet08 VAR nSldAplNew	SIZE 68,08  OF oTbxPage3 PIXEL PICTURE PesqPict("SEH","EH_SALDO",18) 	WHEN .F.
@ 124,138 SAY "(=)Vlr.do Credito"		SIZE 51,08  OF oTbxPage3 PIXEL
@ 124,204 MSGET oGet12 VAR nVlrCrd		SIZE 68,08  OF oTbxPage3 PIXEL PICTURE PesqPict("SEH","EH_VALCRED",18) 	WHEN .F.
DEFINE SBUTTON FROM 009,245 TYPE 1 ENABLE ACTION (nOpca:=1,oDlg:End()) OF oTbxPage3
DEFINE SBUTTON FROM 023,245 TYPE 2 ENABLE ACTION oDlg:End() OF oTbxPage3
Return

//------------------------------------------------
Static Function fDetEmpNac()
//------------------------------------------------
Local oDetEmpNac
Local aDetEmpNac := {}
Local nVcTaxa := 0
Local nAcVcTx := 0

_cQry := " SELECT EI_DATA, EI_VALOR, EI_TIPODOC, EI_MOTBX, EI_VLMOED2, EI_TXMOEDA, EI_STATUS, EI_A_TXORI , EI_A_VLRVC , EI_A_DESJR"
_cQry += " FROM "+RetSqlName("SEI")
_cQry += " WHERE D_E_L_E_T_ = ' '"
_cQry += " AND EI_STATUS <> 'C'"
_cQry += " AND EI_FILIAL = '"+xFilial("SEI")+"'"
_cQry += " AND EI_NUMERO = '"+SEH->EH_NUMERO+"'"
_cQry += " AND EI_REVISAO = '"+SEH->EH_REVISAO+"'"
_cQry += " ORDER BY EI_DATA, EI_TIPODOC"
TcQuery _cQry New Alias "QRY"


If SEH->EH_MOEDA == 1
	aAdd(aDetEmpNac,{SEH->EH_DATA,SEH->EH_VLCRUZ,0,0,0,0,0,0,0})
Else
	aAdd(aDetEmpNac,{SEH->EH_DATA,SEH->EH_VLCRUZ,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0})
EndIf
While !QRY->(EOF())
	_nPos := aScan(aDetEmpNac, {|x| x[1] == SToD(QRY->EI_DATA)})
	If SEH->EH_MOEDA == 1 .AND. QRY->EI_STATUS != "C"
		If _nPos <= 0
			aAdd(aDetEmpNac,{SToD(QRY->EI_DATA),0,0,0,0,0,0,0,0})
			_nPos := Len(aDetEmpNac)
		EndIf
		If QRY->EI_MOTBX == "APR"
			If QRY->EI_TIPODOC == "JR"
				aDetEmpNac[_nPos,3] += QRY->EI_VALOR
				nSldJurM1 += QRY->EI_VALOR
			EndIf
		ElseIf QRY->EI_MOTBX == "NOR"
			If QRY->EI_TIPODOC $ "BC.BL"
				aDetEmpNac[_nPos,4] += (QRY->EI_VALOR *-1)
				nSldPriM1 += (QRY->EI_VALOR *-1)
			EndIf
			If QRY->EI_TIPODOC == "JR"
				aDetEmpNac[_nPos,5] += (QRY->EI_VALOR *-1)
				nSldJurM1 += (QRY->EI_VALOR *-1)
			EndIf
			If QRY->EI_TIPODOC == "VL"
				aDetEmpNac[_nPos,8] += QRY->EI_A_DESJR
				aDetEmpNac[_nPos,9] += QRY->EI_VALOR - QRY->EI_A_DESJR
			EndIf
		EndIf
	ElseIf QRY->EI_STATUS != "C"
		If _nPos <= 0
			aAdd(aDetEmpNac,{SToD(QRY->EI_DATA),0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0})
			_nPos := Len(aDetEmpNac)
		EndIf
		If QRY->EI_MOTBX == "APR"
			If QRY->EI_TIPODOC == "JR"
				aDetEmpNac[_nPos,7] += QRY->EI_VALOR
				nSldJurM1 += QRY->EI_VALOR
			EndIf
			If QRY->EI_TIPODOC == "CO"
				aDetEmpNac[_nPos,9] += QRY->EI_VALOR
				nSldComM1 += QRY->EI_VALOR
			EndIf
			If QRY->EI_TIPODOC == "I1"
				aDetEmpNac[_nPos,8] += QRY->EI_VALOR
				nSldIRFM1 += QRY->EI_VALOR
			EndIf
			If QRY->EI_TIPODOC == "V0"
				aDetEmpNac[_nPos,4] += QRY->EI_VALOR
				nSVCPri += QRY->EI_VALOR
			EndIf
			If QRY->EI_TIPODOC $ "V3.VC.VI"
				aDetEmpNac[_nPos,13] += QRY->EI_VALOR
				If QRY->EI_A_VLRVC > 0
					If nAcVcTx > 0
						aDetEmpNac[_nPos,13] += ( QRY->EI_A_VLRVC * -1)
					Else
						aDetEmpNac[_nPos,13] += QRY->EI_A_VLRVC
					EndIf
				EndIf
				nSVCJur += QRY->EI_VALOR
			EndIf
		ElseIf QRY->EI_MOTBX == "NOR"
			If QRY->EI_TIPODOC $ "BC.BL"
				nSldPriM1 += (QRY->EI_VALOR *-1)
				aDetEmpNac[_nPos,3] += (QRY->EI_VALOR *-1)
			EndIf
			If QRY->EI_TIPODOC == "JR"
				aDetEmpNac[_nPos,10] += (QRY->EI_VALOR *-1)
				nSldJurM1 += (QRY->EI_VALOR *-1)
			EndIf
			If QRY->EI_TIPODOC == "CO"
				aDetEmpNac[_nPos,12] += (QRY->EI_VALOR *-1)
				nSldComM1 += (QRY->EI_VALOR *-1)
			EndIf
			If QRY->EI_TIPODOC == "I1"
				aDetEmpNac[_nPos,11] += (QRY->EI_VALOR *-1)
				nSldIRFM1 += (QRY->EI_VALOR *-1)
			EndIf
			If QRY->EI_TIPODOC == "VL"
				aDetEmpNac[_nPos,16] += QRY->EI_A_DESJR
				aDetEmpNac[_nPos,17] += QRY->EI_VALOR - QRY->EI_A_DESJR
			EndIf
			
			If QRY->EI_TXMOEDA <> QRY->EI_A_TXORI
				nVcTaxa := (QRY->EI_TXMOEDA - QRY->EI_A_TXORI) * QRY->EI_VLMOED2
				nAcVcTx := nAcVcTx + nVcTaxa
				aDetEmpNac[_nPos,13] += nVcTaxa
				nSVCJur += nVcTaxa
			EndIf
			
		EndIf
	EndIf
	QRY->(dbSkip())
EndDo
QRY->(dbCloseArea())


//Realiza o calculo das colunas
If SEH->EH_MOEDA == 1
	For _I := 1 To Len(aDetEmpNac)
		If _I > 1 //Se não for a primeira linha, busca o saldo final da linha anterior
			aDetEmpNac[_I,2] := aDetEmpNac[_I-1,7]
		EndIf
		aDetEmpNac[_I,6] := aDetEmpNac[_I,5]+aDetEmpNac[_I,6] //Calculo Prestacao
		aDetEmpNac[_I,7] := aDetEmpNac[_I,6]+aDetEmpNac[_I,2]+aDetEmpNac[_I,3]+aDetEmpNac[_I,4] //Calculo Saldo Final Principal
	Next _I
Else
	For _I := 1 To Len(aDetEmpNac)
		If _I > 1 //Se não for a primeira linha, busca o saldo final da linha anterior
			aDetEmpNac[_I,2] := aDetEmpNac[_I-1,5]
			aDetEmpNac[_I,6] := aDetEmpNac[_I-1,14]
		EndIf
		aDetEmpNac[_I,5] := aDetEmpNac[_I,2]+aDetEmpNac[_I,3]+aDetEmpNac[_I,4] //Calculo Saldo Final Principal
		aDetEmpNac[_I,14] := aDetEmpNac[_I,6]+aDetEmpNac[_I,7]+aDetEmpNac[_I,8]+aDetEmpNac[_I,9]+aDetEmpNac[_I,10]+aDetEmpNac[_I,11]+aDetEmpNac[_I,12]+aDetEmpNac[_I,13]
		aDetEmpNac[_I,15] := aDetEmpNac[_I,5]+aDetEmpNac[_I,14]
	Next _I
EndIf
//Coloca Mascara nos valores
For _I := 1 To Len(aDetEmpNac)
	For _J := 2 To Len(aDetEmpNac[_I])
		aDetEmpNac[_I,_J] := Transform(aDetEmpNac[_I,_J],"@E 999,999,999.99")
	Next _J
Next _I

CalcTela()

If SEH->EH_MOEDA == 1
	@ 000, 000 LISTBOX oDetEmpNac Fields;
	HEADER   "Data","Saldo Principal", "Juros", "Pagto Principal", "Pagto Juros", "Prestacao Paga", "Saldo Devedor", "Desconto Sobre Juros", "Total com Desconto" SIZE 375, 235 OF oFolder1:aDialogs[1] PIXEL ;
	ColSizes 30    ,40               ,40      ,40                ,40            ,40               ,40
	oDetEmpNac:SetArray(aDetEmpNac)
	oDetEmpNac:bLine := {|| {;
	aDetEmpNac[oDetEmpNac:nAt,1],;
	aDetEmpNac[oDetEmpNac:nAt,2],;
	aDetEmpNac[oDetEmpNac:nAt,3],;
	aDetEmpNac[oDetEmpNac:nAt,4],;
	aDetEmpNac[oDetEmpNac:nAt,5],;
	aDetEmpNac[oDetEmpNac:nAt,6],;
	aDetEmpNac[oDetEmpNac:nAt,7],;
	aDetEmpNac[oDetEmpNac:nAt,8],;
	aDetEmpNac[oDetEmpNac:nAt,9];
	}}
Else
	@ 000, 000 LISTBOX oDetEmpNac Fields;
	HEADER   "Data","Saldo Princ. Ini.","Pagto Principal","Variação Cambial","Saldo Princ. Final","Saldo Ini. Juros","Juros","IR","Comissao","Pagto Juros","Pagto IR","Pagto Comissao","VC Juros,IR e Comis.","Saldo Final Juros","Saldo Final Princ.+JRs", "Desconto Sobre Juros", "Total com Desconto" SIZE 375, 235 OF oFolder1:aDialogs[1] PIXEL ;
	ColSizes 30    ,40                 ,40               ,40                ,40                  ,40                ,30     ,30  ,30        ,30           ,30        ,30              ,40                    ,40                 ,40
	oDetEmpNac:SetArray(aDetEmpNac)
	oDetEmpNac:bLine := {|| {;
	aDetEmpNac[oDetEmpNac:nAt,1],;
	aDetEmpNac[oDetEmpNac:nAt,2],;
	aDetEmpNac[oDetEmpNac:nAt,3],;
	aDetEmpNac[oDetEmpNac:nAt,4],;
	aDetEmpNac[oDetEmpNac:nAt,5],;
	aDetEmpNac[oDetEmpNac:nAt,6],;
	aDetEmpNac[oDetEmpNac:nAt,7],;
	aDetEmpNac[oDetEmpNac:nAt,8],;
	aDetEmpNac[oDetEmpNac:nAt,9],;
	aDetEmpNac[oDetEmpNac:nAt,10],;
	aDetEmpNac[oDetEmpNac:nAt,11],;
	aDetEmpNac[oDetEmpNac:nAt,12],;
	aDetEmpNac[oDetEmpNac:nAt,13],;
	aDetEmpNac[oDetEmpNac:nAt,14],;
	aDetEmpNac[oDetEmpNac:nAt,15],;	
	aDetEmpNac[oDetEmpNac:nAt,16],;
	aDetEmpNac[oDetEmpNac:nAt,17];
	}}
EndIf
oDetEmpNac:bLDblClick := {|| aDetEmpNac[oDetEmpNac:nAt,1] := !aDetEmpNac[oDetEmpNac:nAt,1],;
oDetEmpNac:DrawSelect()}

//Felipe - 27/12/13 - Botao que exporta os dados para o Excel
DEFINE SBUTTON FROM 240,350 TYPE 14 ENABLE ACTION U_FIN32EXC(aDetEmpNac,"E",SEH->EH_MOEDA,oFolder1:nOption) OF oFolder1:aDialogs[1]

Return



//------------------------------------------------
Static Function fDetApl()
//------------------------------------------------
Local oDetApl
Local aDetApl := {}
Local _dDtCtr := SEH->EH_DATA
Local _nDiasIOF := 0
Local _nDiasIR  := 0
Local _nTotJuro := 0
Local _nTotRend := 0

_cQry := " SELECT EI_DATA, EI_VALOR, EI_TIPODOC, EI_MOTBX, EI_VLMOED2, EI_TXMOEDA, EI_STATUS"
_cQry += " FROM "+RetSqlName("SEI")
_cQry += " WHERE D_E_L_E_T_ = ' '"
_cQry += " AND EI_FILIAL = '"+xFilial("SEI")+"'"
_cQry += " AND EI_NUMERO = '"+SEH->EH_NUMERO+"'"
_cQry += " AND EI_REVISAO = '"+SEH->EH_REVISAO+"'"
_cQry += " AND EI_STATUS <> 'C'"
_cQry += " ORDER BY EI_DATA, EI_TIPODOC"
TcQuery _cQry New Alias "QRY"

//"Data","Saldo Inicial","Vlr. Resgate","Rsgt. Juros","Rsgt. IR","Rsgt. IOF" ,"Rendimento","IOF","IR","Saldo Final"
/*
aAdd(aDetApl,{SEH->EH_DATA,SEH->EH_VLCRUZ,0,0,0,0,0,0,0,0})
nRegAplPRI := SEH->EH_VLCRUZ
While !QRY->(EOF())
	_nPos := aScan(aDetApl, {|x| x[1] == SToD(QRY->EI_DATA)})
	If _nPos <= 0
		aAdd(aDetApl,{SToD(QRY->EI_DATA),0,0,0,0,0,0,0,0,0})
		_nPos := Len(aDetApl)
	EndIf
	If QRY->EI_MOTBX == "APR" .AND. QRY->EI_STATUS != "C"
		If QRY->EI_TIPODOC == "JR"
			aDetApl[_nPos,7] += QRY->EI_VALOR
			nRegAplJUR += QRY->EI_VALOR
		EndIf
		If QRY->EI_TIPODOC == "I1"
			aDetApl[_nPos,9] += QRY->EI_VALOR
			nRegAplIRF += QRY->EI_VALOR
		EndIf
		If QRY->EI_TIPODOC == "I2"
			aDetApl[_nPos,8] += QRY->EI_VALOR
			nRegAplIOF += QRY->EI_VALOR
		EndIf
	ElseIf QRY->EI_MOTBX == "NOR" .AND. QRY->EI_STATUS != "C"
		If QRY->EI_TIPODOC == "BP"
			aDetApl[_nPos,7] += (QRY->EI_VALOR *-1)
			nRegAplPRI += (QRY->EI_VALOR *-1)
		EndIf
		If QRY->EI_TIPODOC == "JR"
			aDetApl[_nPos,4] += (QRY->EI_VALOR *-1)
			nRegAplJUR += (QRY->EI_VALOR *-1)
		EndIf
		If QRY->EI_TIPODOC == "I2"
			aDetApl[_nPos,6] += (QRY->EI_VALOR *-1)
			nRegAplIOF += (QRY->EI_VALOR *-1)
		EndIf
		If QRY->EI_TIPODOC == "I1"
			aDetApl[_nPos,5] += (QRY->EI_VALOR *-1)
			nRegAplIRF += (QRY->EI_VALOR *-1)
		EndIf
	EndIf
	QRY->(dbSkip())
EndDo
QRY->(dbCloseArea())
*/

aAdd(aDetApl,{SEH->EH_DATA,SEH->EH_VLCRUZ,0,0,0,0,0,0,0,0,0})
nRegAplPRI := SEH->EH_VLCRUZ
While !QRY->(EOF())
	_nPos := aScan(aDetApl, {|x| x[1] == SToD(QRY->EI_DATA)})
	If _nPos <= 0
		aAdd(aDetApl,{SToD(QRY->EI_DATA),0,0,0,0,0,0,0,0,0,0})
		_nPos := Len(aDetApl)
	EndIf
	If QRY->EI_MOTBX == "APR" .AND. QRY->EI_STATUS != "C"
		If QRY->EI_TIPODOC == "JR"
			aDetApl[_nPos,7] += QRY->EI_VALOR
			nRegAplJUR += QRY->EI_VALOR
		EndIf
		If QRY->EI_TIPODOC == "I1"
			aDetApl[_nPos,10] += QRY->EI_VALOR
			nRegAplIRF += QRY->EI_VALOR
		EndIf
		If QRY->EI_TIPODOC == "I2"
			//aDetApl[_nPos,9] += QRY->EI_VALOR
			nRegAplIOF += QRY->EI_VALOR
		EndIf
	ElseIf QRY->EI_MOTBX == "NOR" .AND. QRY->EI_STATUS != "C"
		If QRY->EI_TIPODOC == "BP"
			aDetApl[_nPos,3] += (QRY->EI_VALOR *-1)
			nRegAplPRI += (QRY->EI_VALOR *-1)
		EndIf
		If QRY->EI_TIPODOC == "JR"
			aDetApl[_nPos,4] += (QRY->EI_VALOR *-1)
			nRegAplJUR += (QRY->EI_VALOR *-1)
		EndIf
		If QRY->EI_TIPODOC == "I2"
			aDetApl[_nPos,6] += QRY->EI_VALOR
			nRegAplIOF += (QRY->EI_VALOR *-1)
		EndIf
		If QRY->EI_TIPODOC == "I1"
			aDetApl[_nPos,5] += QRY->EI_VALOR
			nRegAplIRF += (QRY->EI_VALOR *-1)
		EndIf
	EndIf
	QRY->(dbSkip())
EndDo
QRY->(dbCloseArea())

//Recalculo o valor do IOF e do IR
_nNDiasRF := 0
_nNDiasIOF := 0
_nNDiasIOF := ddatabase - _dDtCtr
If _nNDiasIOF <= 0
	_nNDiasRF := 0
ElseIf _nNDiasIOF <= 180
	_nNDiasRF := 180
ElseIf _nNDiasIOF <= 360
	_nNDiasRF := 360
ElseIf _nNDiasIOF <= 720
	_nNDiasRF := 720
Else
	_nNDiasRF := 721
EndIf
If _nNDiasIOF <= 29 .AND. SEH->EH_A_IOF == "1"
	_cTxIOF := Posicione( "SX5" , 1 , xFilial("SX5") + "A0" + STRZERO(_nNDiasIOF,2) , "X5_DESCRI" )
	_nTxIOF := Val(Alltrim(_cTxIOF))
	nRegAplIOF := nRegAplJUR * (_nTxIOF / 100)
Else
	nRegAplIOF := 0
EndIf
_cTxIRF := Posicione( "SX5" , 1 , xFilial("SX5") + "AR" + Alltrim(Str(_nNDiasRF)) , "X5_DESCRI" )
_nTxIRF := Val(Alltrim(_cTxIRF))
nRegAplIRF := (nRegAplJUR - nRegAplIOF) * (_nTxIRF / 100)

//Realiza o calculo das colunas
dbSelectArea("SX5")
For _I := 1 To Len(aDetApl)

	_nTotJuro := _nTotJuro + aDetApl[_I,4]
	_nTotRend := _nTotRend + aDetApl[_I,7]
	_nDiasIOF := aDetApl[_I,1] - _dDtCtr
	If _nDiasIOF <= 0
		_nDiasIR := 0
	ElseIf _nDiasIOF <= 180
		_nDiasIR := 180
	ElseIf _nDiasIOF <= 360
		_nDiasIR := 360
	ElseIf _nDiasIOF <= 720
		_nDiasIR := 720
	Else
		_nDiasIR := 721
	EndIf
	
	//Se não for a primeira linha, busca o saldo final da linha anterior
	If _I > 1
		aDetApl[_I,2] := aDetApl[_I-1,8]
	EndIf
	
	//Calculo Saldo Bruto
	aDetApl[_I,8] := aDetApl[_I,2]+aDetApl[_I,3]+aDetApl[_I,4]+aDetApl[_I,7]

	If _I > 1 //Se não for a primeira linha, busca o saldo final da linha anterior
	
		If _nDiasIOF <= 29
			If _nTotJuro < 0
				//aDetApl[_I,9] := ( _nTotRend + _nTotJuro ) * VAL(TABELA("A0", STRZERO(_nDiasIOF+1,2)))/100
				aDetApl[_I,9] := ( _nTotRend + _nTotJuro ) * VAL(TABELA("A0", STRZERO(_nDiasIOF,2)))/100
			Else
				//aDetApl[_I,9] := ( _nTotRend - _nTotJuro ) * VAL(TABELA("A0", STRZERO(_nDiasIOF+1,2)))/100
				aDetApl[_I,9] := ( _nTotRend - _nTotJuro ) * VAL(TABELA("A0", STRZERO(_nDiasIOF,2)))/100
			EndIf
		Else
			aDetApl[_I,9] := 0
		EndIf

		If _nTotJuro < 0
			aDetApl[_I,10] := ( (( _nTotRend + _nTotJuro ) - aDetApl[_I,9]) * VAL(TABELA("AR" , Alltrim(Str(_nDiasIR))))/100 )
		Else	
			aDetApl[_I,10] := ( (( _nTotRend - _nTotJuro ) - aDetApl[_I,9]) * VAL(TABELA("AR" , Alltrim(Str(_nDiasIR))))/100 )
		EndIf
	
	EndIf	

	aDetApl[_I,11] := aDetApl[_I,8] - aDetApl[_I,9] - aDetApl[_I,10]
	
	If aDetApl[_I,9] > 0
		aDetApl[_I,9] := aDetApl[_I,9] * -1
	EndIf
	
	If aDetApl[_I,10] > 0
		aDetApl[_I,10] := aDetApl[_I,10] * -1
	EndIf
	
Next _I

CalcTela()

//Coloca Mascara nos valores
For _I := 1 To Len(aDetApl)
	For _J := 2 To Len(aDetApl[_I])
		aDetApl[_I,_J] := Transform(aDetApl[_I,_J],"@E 999,999,999.99")
	Next _J
Next _I


@ 000, 000 LISTBOX oDetApl Fields;
HEADER   "Data","Saldo Inicial","Rsgt. Principal","Rsgt. Juros","Rsgt. IR","Rsgt. IOF" ,"Rendimento","Saldo Bruto","IOF","IR","Saldo Final" SIZE 375, 250 OF oTbxPage4 PIXEL ;
ColSizes 30    ,40             ,40               ,40           ,40        ,40          ,40          ,40           ,40   ,40  ,40
oDetApl:SetArray(aDetApl)
oDetApl:bLine := {|| {;
aDetApl[oDetApl:nAt,1],;
aDetApl[oDetApl:nAt,2],;
aDetApl[oDetApl:nAt,3],;
aDetApl[oDetApl:nAt,4],;
aDetApl[oDetApl:nAt,5],;
aDetApl[oDetApl:nAt,6],;
aDetApl[oDetApl:nAt,7],;
aDetApl[oDetApl:nAt,8],;
aDetApl[oDetApl:nAt,9],;
aDetApl[oDetApl:nAt,10],;
aDetApl[oDetApl:nAt,11];
}}
oDetApl:bLDblClick := {|| aDetApl[oDetApl:nAt,1] := !aDetApl[oDetApl:nAt,1],;
oDetApl:DrawSelect()}

DEFINE SBUTTON FROM 255,350 TYPE 6  ENABLE ACTION U_ALUFIN32(aDetApl) OF oTbxPage4
DEFINE SBUTTON FROM 255,300 TYPE 14 ENABLE ACTION U_FIN32EXC(aDetApl,"A",SEH->EH_MOEDA,1) OF oTbxPage4 //Felipe - 27/12/13 - Botao que exporta os dados para o Excel

Return

//------------------------------------------------
Static Function fDetEmpEst()
//------------------------------------------------
Local oDetEmpEst
Local aDetEmpEst := {}

_cQry := " SELECT EI_DATA, EI_VALOR, EI_TIPODOC, EI_MOTBX, EI_VLMOED2, EI_TXMOEDA"
_cQry += " FROM "+RetSqlName("SEI")
_cQry += " WHERE D_E_L_E_T_ = ' '"
_cQry += " AND EI_FILIAL = '"+xFilial("SEI")+"'"
_cQry += " AND EI_NUMERO = '"+SEH->EH_NUMERO+"'"
_cQry += " AND EI_REVISAO = '"+SEH->EH_REVISAO+"'"
_cQry += " AND EI_STATUS <> 'C'"
_cQry += " ORDER BY EI_DATA, EI_TIPODOC"
TcQuery _cQry New Alias "QRY"

aAdd(aDetEmpEst,{SEH->EH_DATA,SEH->EH_A_TXMOE,SEH->EH_VALOR,0,0,0,0,0,0,0,0})

While !QRY->(EOF())
	_nPos := aScan(aDetEmpEst, {|x| x[1] == StoD(QRY->EI_DATA)})
	If _nPos <= 0
		aAdd(aDetEmpEst,{StoD(QRY->EI_DATA),QRY->EI_TXMOEDA,0,0,0,0,0,0,0,0,0})
		_nPos := Len(aDetEmpEst)
	EndIf
	If QRY->EI_MOTBX == "APR"
		If QRY->EI_TIPODOC == "JR"
			aDetEmpEst[_nPos,4] += QRY->EI_VLMOED2
			nVlMoed := QRY->EI_TXMOEDA
			nTxJuros := QRY->EI_TXMOEDA
			nTxComis := QRY->EI_TXMOEDA
			nTxImpRe := QRY->EI_TXMOEDA
			nSldJurM2 += QRY->EI_VLMOED2
		EndIf
		If QRY->EI_TIPODOC == "CO"
			aDetEmpEst[_nPos,6] += QRY->EI_VLMOED2
			nSldComM2 += QRY->EI_VLMOED2
		EndIf
		If QRY->EI_TIPODOC == "I1"
			aDetEmpEst[_nPos,5] += QRY->EI_VLMOED2
			nSldIRFM2 += QRY->EI_VLMOED2
		EndIf
	ElseIf QRY->EI_MOTBX == "NOR"
		If QRY->EI_TIPODOC $ "BC.BL"
			aDetEmpEst[_nPos,7] += (QRY->EI_VLMOED2 *-1)
			nSldPriM2 += (QRY->EI_VLMOED2 *-1)
		EndIf
		If QRY->EI_TIPODOC == "JR"
			aDetEmpEst[_nPos,8] += (QRY->EI_VLMOED2 *-1)
			nSldJurM2 += (QRY->EI_VLMOED2 *-1)
		EndIf
		If QRY->EI_TIPODOC == "CO"
			aDetEmpEst[_nPos,10] += (QRY->EI_VLMOED2 *-1)
			nSldComM2 += (QRY->EI_VLMOED2 *-1)
		EndIf
		If QRY->EI_TIPODOC == "I1"
			aDetEmpEst[_nPos,9] += (QRY->EI_VLMOED2 *-1)
			nSldIRFM2 += (QRY->EI_VLMOED2 *-1)
		EndIf
	EndIf
	QRY->(dbSkip())
EndDo

QRY->(dbCloseArea())

CalcTela()

For _I := 1 To Len(aDetEmpEst)
	If _I > 1
		aDetEmpEst[_I,3] := aDetEmpEst[_I-1,11]
	EndIf
	aDetEmpEst[_I,11] := aDetEmpEst[_I,3]+aDetEmpEst[_I,7]
Next _I

//Coloca Mascara nos valores
For _I := 1 To Len(aDetEmpEst)
	For _J := 2 To Len(aDetEmpEst[_I])
		If _J == 2
			aDetEmpEst[_I,_J] := Transform(aDetEmpEst[_I,_J],"@E 999.9999")
		Else
			aDetEmpEst[_I,_J] := Transform(aDetEmpEst[_I,_J],"@E 999,999,999.99")
		EndIf
	Next _J
Next _I

//                                             1        2            3         4     5       6              7               8            9           10                  11
@ 000, 000 LISTBOX oDetEmpEst Fields ;
HEADER   "Data","Taxa Dolar","Principal","Juros","IR","Comissao","Pagto Princ.","Pagto Juros","Pagto IR","Pagto Comissao","Saldo Final Princ." SIZE 375, 235 OF oFolder1:aDialogs[2] PIXEL;
ColSizes 30    ,30          ,40         ,30     ,30  ,30        ,40            ,30           ,30        ,30              ,40
oDetEmpEst:SetArray(aDetEmpEst)
oDetEmpEst:bLine := {|| {;
aDetEmpEst[oDetEmpEst:nAt,1],;
aDetEmpEst[oDetEmpEst:nAt,2],;
aDetEmpEst[oDetEmpEst:nAt,3],;
aDetEmpEst[oDetEmpEst:nAt,4],;
aDetEmpEst[oDetEmpEst:nAt,5],;
aDetEmpEst[oDetEmpEst:nAt,6],;
aDetEmpEst[oDetEmpEst:nAt,7],;
aDetEmpEst[oDetEmpEst:nAt,8],;
aDetEmpEst[oDetEmpEst:nAt,9],;
aDetEmpEst[oDetEmpEst:nAt,10],;
aDetEmpEst[oDetEmpEst:nAt,11];
}}
oDetEmpEst:bLDblClick := {|| aDetEmpEst[oDetEmpEst:nAt,1] := !aDetEmpEst[oDetEmpEst:nAt,1],;
oDetEmpEst:DrawSelect()}

//Felipe - 27/12/13 - Botao que exporta os dados para o Excel
DEFINE SBUTTON FROM 240,350 TYPE 14 ENABLE ACTION U_FIN32EXC(aDetEmpEst,"E",SEH->EH_MOEDA,oFolder1:nOption) OF oFolder1:aDialogs[2]

Return

**************************
Static Function CalcTela()
**************************
Local _lRet := .T.
//If ReadVar() <> "" .AND. &(ReadVar()) < 0
//	MsgStop("Digite um valor maior ou iguel a Zero.")
//	Return(.F.)
//EndIf
If SEH->EH_APLEMP == "EMP"
	If AllTrim(Upper(ReadVar())) == ""
		nPagPriM2 := nPagPriM1/nVlMoed
		If SEH->EH_MOEDA > 1
			nPagJurM2 := nSldJurM2
			nPagComM2 := nSldComM2
			nPagIRFM2 := nSldIRFM2
			nPVCPri := nSVCPri
			nPVCJur := nSVCJur
			nSTOT2 := nSldPriM2+nSldJurM2+nSldComM2+nSldIRFM2
			nPTOT2 := nPagPriM2+nPagJurM2+nPagComM2+nPagIRFM2
			nSldPriM1 := nSldPriM2*nVlMoed
			nPagPriM1 := nPagPriM2*nVlMoed
			nSldJurM1 := nSldJurM2*nVlMoed
			nPagJurM1 := nPagJurM2*nVlMoed
			nSldComM1 := nSldComM2*nVlMoed
			nPagComM1 := nPagComM2*nVlMoed
			nSldIRFM1 := nSldIRFM2*nVlMoed
			nPagIRFM1 := nPagIRFM2*nVlMoed
			nSTOT1 := nSTOT2*nVlMoed
			nPTOT1 := nPTOT2*nVlMoed
			nVLDeb := nPTOT1
			If nVlrDesc = 0
				nTotDesc := nVLDeb
			Else
				nTotDesc := nVLDeb - nVlrDesc
			EndIf
		Else
			nPagJurM1 := nSldJurM1
			nPagComM1 := nSldComM1
			nPagIRFM1 := nSldIRFM1
			nPVCPri := nSVCPri
			nPVCJur := nSVCJur
			nSTOT1 := nSldPriM1+nSldJurM1+nSldComM1+nSldIRFM1+nSVCPri+nSVCJur
			nPTOT1 := nPagPriM1+nPagJurM1+nPagComM1+nPagIRFM1+nPVCPri+nPVCJur
			nVLDeb := nPTOT1
			If nVlrDesc = 0
				nTotDesc := nVLDeb
			Else
				nTotDesc := nVLDeb - nVlrDesc
			EndIf
		EndIf
	EndIf
	If AllTrim(Upper(ReadVar())) == "NVLMOED"
		nSldPriM2 := nSldPriM1/nVlMoed
		nPagPriM2 := nPagPriM1/nVlMoed
		nSldJurM2 := nSldJurM1/nVlMoed
		nPagJurM2 := nPagJurM1/nVlMoed
		nSldComM2 := nSldComM1/nVlMoed
		nPagComM2 := nPagComM1/nVlMoed
		nSldIRFM2 := nSldIRFM1/nVlMoed
		nPagIRFM2 := nPagIRFM1/nVlMoed
		nSTOT2 := nSTOT1/nVlMoed
		nPTOT2 := nPTOT1/nVlMoed
	ElseIf AllTrim(Upper(ReadVar())) == "NTXJUROS"
		
		If nTxJuros <> nVlMoed
			nVcTxJur := (nTxJuros - nVlMoed) * nPagJurM2
			nSVCJur  := nSVCJur + nVcTxJur
			nPVCJur  := nPVCJur + nVcTxJur
		EndIf
		
		nSldJurM1 := nSldJurM2 * nTxJuros
		nPagJurM1 := nPagJurM2 * nTxJuros
		nSTOT1 := nSldPriM1 + nSldJurM1 + nSldComM1 + nSldIRFM1 //+ nSVCPri + nSVCJur
		nPTOT1 := nPagPriM1 + nPagJurM1 + nPagComM1 + nPagIRFM1 //+ nPVCPri + nPVCJur
		nVLDeb := nPTOT1
		If nVlrDesc = 0
			nTotDesc := nVLDeb
		Else
			nTotDesc := nVLDeb - nVlrDesc
		EndIf
		
	ElseIf AllTrim(Upper(ReadVar())) == "NTXCOMIS"
	
		If nTxComis <> nVlMoed
			nVcTxCom := (nTxComis - nVlMoed) * nPagComM2
			nSVCJur  := nSVCJur + nVcTxCom
			nPVCJur  := nPVCJur + nVcTxCom
		EndIf
	
		nSldComM1 := nSldComM2 * nTxComis
		nPagComM1 := nPagComM2 * nTxComis
		nSTOT1 := nSldPriM1 + nSldJurM1 + nSldComM1 + nSldIRFM1 //+ nSVCPri + nSVCJur
		nPTOT1 := nPagPriM1 + nPagJurM1 + nPagComM1 + nPagIRFM1 //+ nPVCPri + nPVCJur
		nVLDeb := nPTOT1
		If nVlrDesc = 0
			nTotDesc := nVLDeb
		Else
			nTotDesc := nVLDeb - nVlrDesc
		EndIf
		
	ElseIf AllTrim(Upper(ReadVar())) == "NTXIMPRE"
	
		If nTxImpRe <> nVlMoed
			nVcTxImp := (nTxImpRe - nVlMoed) * nPagIRFM2
			nSVCJur  := nSVCJur + nVcTxImp
			nPVCJur  := nPVCJur + nVcTxImp
		EndIf

		nSldIRFM1 := nSldIRFM2 * nTxImpRe
		nPagIRFM1 := nPagIRFM2 * nTxImpRe
		nSTOT1 := nSldPriM1 + nSldJurM1 + nSldComM1 + nSldIRFM1 //+ nSVCPri + nSVCJur
		nPTOT1 := nPagPriM1 + nPagJurM1 + nPagComM1 + nPagIRFM1 //+ nPVCPri + nPVCJur
		nVLDeb := nPTOT1
		If nVlrDesc = 0
			nTotDesc := nVLDeb
		Else
			nTotDesc := nVLDeb - nVlrDesc
		EndIf

	ElseIf AllTrim(Upper(ReadVar())) == "NVLRDESC"

		nTotDesc := nVLDeb - nVlrDesc

	EndIf

	If SubStr(AllTrim(Upper(ReadVar())),1,8) $ "NPAGJURM|NPAGCOMM|NPAGIRFM" .AND. SEH->EH_MOEDA > 1 .AND. nVlMoed > 0
		
		If SubStr(AllTrim(Upper(ReadVar())),1,8) == "NPAGJURM"
		
			If SubStr(ReadVar(),9,1) == "1"
				&(SubStr(ReadVar(),1,8)+"2") := &(ReadVar())/nTxJuros
			Else
				&(SubStr(ReadVar(),1,8)+"1") := &(ReadVar())*nTxJuros
			EndIf
			nPTOT2 := nPagPriM2 + nPagJurM2 + nPagComM2 + nPagIRFM2
			//nPTOT1 := nPTOT2*nVlMoed
			nPTOT1 := nPagPriM1 + nPagJurM1 + nPagComM1 + nPagIRFM1 
			nVLDeb := nPTOT1
			If nVlrDesc = 0
				nTotDesc := nVLDeb
			Else
				nTotDesc := nVLDeb - nVlrDesc
			EndIf

		ElseIf SubStr(AllTrim(Upper(ReadVar())),1,8) == "NPAGCOMM"

			If SubStr(ReadVar(),9,1) == "1"
				&(SubStr(ReadVar(),1,8)+"2") := &(ReadVar())/nTxComis
			Else
				&(SubStr(ReadVar(),1,8)+"1") := &(ReadVar())*nTxComis
			EndIf
			nPTOT2 := nPagPriM2+nPagJurM2+nPagComM2+nPagIRFM2		
			//nPTOT1 := nPTOT2*nVlMoed
			nPTOT1 := nPagPriM1 + nPagJurM1 + nPagComM1 + nPagIRFM1			
			nVLDeb := nPTOT1
			If nVlrDesc = 0
				nTotDesc := nVLDeb
			Else
				nTotDesc := nVLDeb - nVlrDesc
			EndIf

		ElseIf SubStr(AllTrim(Upper(ReadVar())),1,8) == "NPAGIRFM"
		
			If SubStr(ReadVar(),9,1) == "1"
				&(SubStr(ReadVar(),1,8)+"2") := &(ReadVar())/nTxImpRe
			Else
				&(SubStr(ReadVar(),1,8)+"1") := &(ReadVar())*nTxImpRe
			EndIf
			nPTOT2 := nPagPriM2+nPagJurM2+nPagComM2+nPagIRFM2		
			//nPTOT1 := nPTOT2*nVlMoed
			nPTOT1 := nPagPriM1 + nPagJurM1 + nPagComM1 + nPagIRFM1
			nVLDeb := nPTOT1
			If nVlrDesc = 0
				nTotDesc := nVLDeb
			Else
				nTotDesc := nVLDeb - nVlrDesc
			EndIf
		
		Else

			If SubStr(ReadVar(),9,1) == "1"
				&(SubStr(ReadVar(),1,8)+"2") := &(ReadVar())/nVlMoed
			Else
				&(SubStr(ReadVar(),1,8)+"1") := &(ReadVar())*nVlMoed
			EndIf
			nPTOT2 := nPagPriM2+nPagJurM2+nPagComM2+nPagIRFM2
			nPTOT1 := nPTOT2*nVlMoed
			nVLDeb := nPTOT1
			If nVlrDesc = 0
				nTotDesc := nVLDeb
			Else
				nTotDesc := nVLDeb - nVlrDesc
			EndIf
		
		EndIf
		
	EndIf
	
ElseIf SEH->EH_APLEMP == "APL"
	If AllTrim(Upper(ReadVar())) == "NREGAPLPRI"
		_aCalc := U_ALUFIN29(0, nRegAplPRI,SEH->EH_DATA,.T.)
		For _I := 1 To Len(_aCalc)
			nRegAplJUR := IIf(_aCalc[_I,1]=="JR",_aCalc[_I,5],nRegAplJUR)
			nRegAplIRF := IIf(_aCalc[_I,1]=="I1",_aCalc[_I,5],nRegAplIRF)
			nRegAplIOF := IIf(_aCalc[_I,1]=="I2",_aCalc[_I,5],nRegAplIOF)
		Next _I
	ElseIf AllTrim(Upper(ReadVar())) == "NREGAPLJUR" .OR. AllTrim(Upper(ReadVar())) == "NREGAPLIRF" .OR. AllTrim(Upper(ReadVar())) == "NREGAPLIOF"
		nSldJurNew := nSldJurAtu - nRegAplJUR
		nSldAplNew := nSldAplAtu - (nRegAplPRI+nRegAplJUR)
		nVlrCrd    := nRegAplPRI + nRegAplJUR - nRegAplIRF - nRegAplIOF
		Return(_lRet)
	Else
		nSldAplAtu := nRegAplPRI+nRegAplJUR
		nSldPriAtu := nRegAplPRI
		nSldJurAtu := nRegAplJUR
	EndIf
	nSldAplNew := nSldAplAtu-(nRegAplPRI+nRegAplJUR)
	nSldPriNew := nSldPriAtu-nRegAplPRI
	nSldJurNew := nSldJurAtu-nRegAplJUR
	nVlrCrd := nRegAplPRI+nRegAplJUR-nRegAplIRF-nRegAplIOF
EndIf
Return(_lRet)

**************************
Static Function bSelParc()
**************************
If nVlMoed > 0 .OR. SEH->EH_MOEDA == 1
	If !Empty(aBrwParc[oBrwParc:nAt,5])
		MsgStop("Parcela já baixada. Selecione outra parcela!!!")
		Return
	EndIf
	If Len(AllTrim(aBrwParc[oBrwParc:nAt,5])) <= 0
		aBrwParc[oBrwParc:nAt,1] := !aBrwParc[oBrwParc:nAt,1]
	EndIf
	nPagPriM1 := 0
	For _I :=  1 To Len(aBrwParc)
		If aBrwParc[_I,1]
			nPagPriM1 += Val(StrTran(StrTran(aBrwParc[_I,4],".",""),",","."))
		EndIf
	Next _I
	If SEH->EH_MOEDA > 1
		nPagPriM1 := nPagPriM1*nVlMoed
	EndIf
	oBrwParc:DrawSelect()
	CalcTela()
	nTotDesc := nVLDeb - nVlrDesc
	oGet1:Refresh()
	oGet2:Refresh()
	oGet3:Refresh()
	oGet4:Refresh()
	oGet5:Refresh()
	oGet6:Refresh()
Else
	MsgStop("Informe o valor da moeda.")
EndIf

Return

**************************
Static Function LastPgto()
**************************
Local _aAreaAnt := GetArea()
Local _cRet := ""
Local _cQuery := ""

If Select("SEITMP") > 0
	SEITMP->(dbCloseArea())
EndIf
_cQuery := " SELECT MAX(EI_DATA) DTPAGTO "
_cQuery += " FROM " + RetSqlName("SEI") + " SEI "
_cQuery += " WHERE D_E_L_E_T_ = ' ' "
_cQuery += " AND EI_STATUS <> 'C' "
_cQuery += " AND EI_FILIAL = '" + xFilial("SEI") + "' "
_cQuery += " AND EI_NUMERO = '" + SEH->EH_NUMERO + "' "
_cQuery += " AND EI_REVISAO = '" + SEH->EH_REVISAO + "' "
_cQuery += " AND EI_MOTBX = 'NOR' "
_cQuery += " AND EI_DATA <> '" + DtoS(ddatabase)  + "' "
_cQuery += " GROUP BY EI_DATA
_cQuery := ChangeQuery(_cQuery)
MemoWrite("\SYSTEM\QUERY\ALUFIN30a.SQL",_cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"SEITMP",.T.,.T.)

dbSelectArea("SEITMP")
SEITMP->(dbGoTop())
If SEITMP->(!Eof())
	_cRet := SEITMP->DTPAGTO
EndIf
SEITMP->(dbCloseArea())

RestArea(_aAreaAnt)

Return _cRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³VldResgate³ Autor ³ Felipe Geraldo        ³ Data ³ 23.12.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida se ja nao existe um resgate na data				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function VldResgate()

Local _aAreaAnt := GetArea()
Local _cQuery := ""
Local _lRet := .T.

If Select("SEITMP") > 0
	SEITMP->(dbCloseArea())
EndIf
_cQuery := " SELECT * "
_cQuery += " FROM " + RetSqlName("SEI") + " SEI "
_cQuery += " WHERE D_E_L_E_T_ = ' ' "
_cQuery += " AND EI_STATUS <> 'C' "
_cQuery += " AND EI_FILIAL = '" + xFilial("SEI") + "' "
_cQuery += " AND EI_NUMERO = '" + SEH->EH_NUMERO + "' "
_cQuery += " AND EI_REVISAO = '" + SEH->EH_REVISAO + "' "
_cQuery += " AND EI_MOTBX = 'NOR' "
_cQuery += " AND EI_DATA = '" + DtoS(ddatabase)  + "' "
_cQuery := ChangeQuery(_cQuery)
MemoWrite("\SYSTEM\QUERY\ALUFIN30b.SQL",_cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"SEITMP",.T.,.T.)

dbSelectArea("SEITMP")
SEITMP->(dbGoTop())
If SEITMP->(!Eof())
	_lRet := .F.
EndIf
SEITMP->(dbCloseArea())

RestArea(_aAreaAnt)

Return _lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ VldUltMov³ Autor ³ Felipe Geraldo        ³ Data ³ 13.03.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida se o ultimo movimento foi um resgate				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function VldUltMov()

Local _aAreaAnt := GetArea()
Local _aAreaSEI := SEI->(GetArea())
Local _cQuery   := ""
Local _lRet     := .T.
Local _nUltRec  := 0

If Select("SEITMP") > 0
	SEITMP->(dbCloseArea())
EndIf
_cQuery := " SELECT MAX(R_E_C_N_O_) ULTREC "
_cQuery += " FROM " + RetSqlName("SEI") + " SEI "
_cQuery += " WHERE D_E_L_E_T_ = ' ' "
_cQuery += " AND EI_STATUS <> 'C' "
_cQuery += " AND EI_FILIAL = '" + xFilial("SEI") + "' "
_cQuery += " AND EI_NUMERO = '" + SEH->EH_NUMERO + "' "
_cQuery += " AND EI_REVISAO = '" + SEH->EH_REVISAO + "' "
_cQuery := ChangeQuery(_cQuery)
MemoWrite("\SYSTEM\QUERY\ALUFIN30c.SQL",_cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"SEITMP",.T.,.T.)

dbSelectArea("SEITMP")
SEITMP->(dbGoTop())
If SEITMP->(!Eof()) .AND. SEITMP->ULTREC > 0
	_nUltRec := SEITMP->ULTREC
	dbSelectArea("SEI")
	dbGoto(_nUltRec)
	If SEI->EI_MOTBX <> "NOR"
		_lRet := .F.
	EndIf
Else
	_lRet := .F.
EndIf
SEITMP->(dbCloseArea())

RestArea(_aAreaSEI)
RestArea(_aAreaAnt)

Return _lRet