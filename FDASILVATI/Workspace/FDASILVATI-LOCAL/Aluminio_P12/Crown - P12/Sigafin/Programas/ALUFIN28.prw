#Include "PROTHEUS.CH"
#Include "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALUFIN28 ³ AUTOR ³ Fabrício Santos(MRC)                    ³ DATA ³ 27/10/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Rotina Especifica de Apropriacao de Aplicacoes/Emprestimos                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ SIGAFIN - Alumínio - Chamado pelo Menu                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Financeiro                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR ³  DATA  ³CHAMADO ³ ALTERACAO OCORRIDA                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA ³08/01/15³ 312483 ³ VALIDACAO PARA NAO ACONTECER DUAS APROPRIACOES SEGUIDAS ³±±
±±³Alex Borges  ³30/03/15³ 318561  ³Problema no estorno de apropriação                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ALUFIN28
Private cPerg     := "AFI182"
Private cCadastro := "Apropriação Contratos Emprestimo/Aplicacao"
Private _cSeqEst  := ""
Private aRotina := {;
{"Pesquisar","AxPesqui",0,1} ,;
{"Visualizar","AxVisual",0,2},;
{"Apropria",'ExecBlock("ALUFI28A",.F.,.F.,"A")',0,4} ,;
{"Estornar",'ExecBlock("ALUFI28A",.F.,.F.,"E")',0,5} }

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

************************
User Function ALUFI28A()
************************
Local _lConf := .F.
Local aColsEx := {}
LOCAL cPadrao    :="582"
LOCAL lDigita    := If(MV_PAR03==1,.T.,.F.)
LOCAL lPadrao    := VerPadrao(cPadrao)
LOCAL lContabil  := If(MV_PAR04==1,.T.,.F.)
LOCAL nHdlPrv    := 0
LOCAL nTotal     := 0
Local _nVlrVC    := 0
Local _nTam      := 0
LOCAL cArquivo   := ""
Local aFlagCTB	 := {}
Local lUsaFlag	 := SuperGetMV( "MV_CTBFLAG" , .T. /*lHelp*/, .F. /*cPadrao*/)
Local cSequencia := "00"
Local _cQry      := ""
Local _lTemResgate := .F.
Local _lUltMov     := .F.
Local _lTemDuasApr := .F.
Local _cTitulo   := "Existe Resgate"
PRIVATE cLote
LoteCont( "FIN" )

Private cBanco := SEH->EH_BANCO+"/"+SEH->EH_AGENCIA+"/"+SEH->EH_CONTA+"/"+SEH->EH_NBANCO
Private cContrat := SEH->EH_NUMERO
Private dDtOper := SEH->EH_DATA
Private cModelo := SEH->EH_APLEMP
Private nMoeda := SEH->EH_MOEDA
Private cOpera := SEH->EH_TIPO
Private nTxMoeda := SEH->EH_A_TXMOE
Private nTxOper := SEH->EH_TAXA
Private nSaldo := SEH->EH_SALDO
Private nSaldoBrl := SEH->EH_SALDO*nTxMoeda
Private nVlrOpBrl := SEH->EH_VLCRUZ
Private nVlrOper := SEH->EH_VALOR
Private cHist := SEH->EH_A_HIST
Private aButtons := {}
Private _lApropri := PARAMIXB == "A"
Private _lEstorna := PARAMIXB == "E"

If SEH->EH_APLEMP == "EMP"
	Aadd(aButtons, {"RELATORIO", {|| U_F171OK(.T.)}, "Parcelas"})
ElseIf SEH->EH_APLEMP == "APL" .AND. SEH->EH_A_TXESC == "1"
	Aadd(aButtons, {"RELATORIO", {|| U_F171OK(.T.)}, "Taxa"})
EndIf


If _lApropri
	
	// RICARDO LIMA - 08/01/15
	If _lApropri .AND. VldAprPo()
		Aviso( "Já Apropriado" , "Já existe uma Apropriação para esse contrato nessa Data. Verifique!!!" , {"Ok"} )	
		Return nil
	EndIf
	
	If SEH->EH_APLEMP == "EMP"
		ALF28TCL() //Atualiza percentual de curto/longo prazo
	EndIf
	//_nMoeda := Iif(SEH->EH_MOEDA=6,2,SEH->EH_MOEDA)
	//aColsEx := U_ALUFIN29(RecMoeda(dDataBase,SEH->EH_MOEDA))
	MsAguarde({|| aColsEx := U_ALUFIN29(RecMoeda(dDataBase,SEH->EH_MOEDA)) },"Aguarde","Este processamento poderá levar alguns minutos...")
	_nTam := Len(aColsEx)
	If _nTam > 0 
		If aColsEx[_nTam,1] == "XX"
			_nVlrVC := aColsEx[_nTam,5]
			aDel( aColsEx , _nTam )
			aSize( aColsEx , _nTam-1 )
		EndIf
	EndIf
	nTxOper := SEH->EH_TAXA
	_nOpc := GD_DELETE+GD_UPDATE
Else
	_nOpc := 0

	If SEH->EH_APLEMP == "EMP"
	
		_lUltMov := VldUltMov() //Valida se o ultimo movimento foi na data do estorno e se foi uma apropriacao
		If _lUltMov
			
			_lTemDuasApr := VldAprPo() //Valida se ha resgate e duas apropriacoes na mesma data
			If !_lTemDuasApr
			
				_lTemResgate := VldAprDt() //Valida se tem resgate na data ativo
				If !_lTemResgate
				
					If !Empty(SEH->EH_ULTAPR)
						_cQry := " SELECT * FROM "+RetSqlName("SEI")
						_cQry += " WHERE D_E_L_E_T_ = ' '"
						_cQry += " AND EI_FILIAL = '"+SEH->EH_FILIAL+"'"
						_cQry += " AND EI_NUMERO = '"+SEH->EH_NUMERO+"'"
						_cQry += " AND EI_DATA = '"+DToS(SEH->EH_ULTAPR)+"'"
						_cQry += " AND EI_MOTBX = 'APR'"
						_cQry += " AND EI_STATUS <> 'C'"
						_cQry += " ORDER BY EI_TIPODOC"
						TcQuery _cQry New Alias "QRY"
						aColsEx := {}
						While !QRY->(EOF())
							aAdd(aColsEx,{SToD(QRY->EI_DATA),QRY->EI_TIPODOC,QRY->EI_HISTOR,QRY->EI_VLMOED2,QRY->EI_TXMOEDA,QRY->EI_VALOR,.F.})
							aAlterFields := {}
							QRY->(dbSkip())
						EndDo
						QRY->(dbCloseArea())
					Else
						MsgStop("Não existe apropriação para este contrato.")
					EndIf
				
				Else
					Aviso( _cTitulo, "Existe um Resgaste nessa data. Estorne primeiro o Resgaste antes de estornar a Apropriação." , {"Ok"} )	
				EndIf
			
			Else //Duas Apropriacoes
	
				If !Empty(SEH->EH_ULTAPR)
					_cQry := " SELECT * FROM "+RetSqlName("SEI")
					_cQry += " WHERE D_E_L_E_T_ = ' '"
					_cQry += " AND EI_FILIAL = '"+SEH->EH_FILIAL+"'"
					_cQry += " AND EI_NUMERO = '"+SEH->EH_NUMERO+"'"
					_cQry += " AND EI_DATA = '"+DToS(SEH->EH_ULTAPR)+"'"
					_cQry += " AND EI_MOTBX = 'APR'"
					_cQry += " AND EI_STATUS <> 'C'"
	
					_cQry += " AND EI_SEQ = '" + _cSeqEst + "'"
	
					_cQry += " ORDER BY EI_TIPODOC"
					TcQuery _cQry New Alias "QRY"
					aColsEx := {}
					While !QRY->(EOF())
						aAdd(aColsEx,{SToD(QRY->EI_DATA),QRY->EI_TIPODOC,QRY->EI_HISTOR,QRY->EI_VLMOED2,QRY->EI_TXMOEDA,QRY->EI_VALOR,.F.})
						aAlterFields := {}
						QRY->(dbSkip())
					EndDo
					QRY->(dbCloseArea())
				Else
					MsgStop("Não existe apropriação para este contrato.")
				EndIf
	
			EndIf
			
		Else
			Aviso( _cTitulo, "O último movimento do contrato não foi na data atual ou o mesmo não foi uma apropriação. Favor verificar!!!" , {"Ok"} )
		EndIf
	
	Else
	
		_lUltMov := VldUltMov() //Valida se o ultimo movimento foi na data do estorno e se foi uma apropriacao
		If _lUltMov
	
			_lTemResgate := VldAprDt() //Valida se tem resgate na data ativo
			If !_lTemResgate
				
				If !Empty(SEH->EH_ULTAPR)
					_cQry := " SELECT * FROM "+RetSqlName("SEI")
					_cQry += " WHERE D_E_L_E_T_ = ' '"
					_cQry += " AND EI_FILIAL = '"+SEH->EH_FILIAL+"'"
					_cQry += " AND EI_NUMERO = '"+SEH->EH_NUMERO+"'"
					_cQry += " AND EI_DATA = '"+DToS(SEH->EH_ULTAPR)+"'"
					_cQry += " AND EI_MOTBX = 'APR'"
					_cQry += " AND EI_STATUS <> 'C'"
					_cQry += " ORDER BY EI_TIPODOC"
					TcQuery _cQry New Alias "QRY"
					aColsEx := {}
					While !QRY->(EOF())
						aAdd(aColsEx,{SToD(QRY->EI_DATA),QRY->EI_TIPODOC,QRY->EI_HISTOR,QRY->EI_VLMOED2,QRY->EI_TXMOEDA,QRY->EI_VALOR,.F.})
						aAlterFields := {}
						QRY->(dbSkip())
					EndDo
					QRY->(dbCloseArea())
				Else
					MsgStop("Não existe apropriação para este contrato.")
				EndIf
				
			Else
				Aviso( _cTitulo, "Existe um Resgaste nessa data. Estorne primeiro o Resgaste antes de estornar a Apropriação." , {"Ok"} )	
			EndIf

		Else
			Aviso( _cTitulo, "O último movimento do contrato não foi na data atual ou o mesmo não foi uma apropriação. Favor verificar!!!" , {"Ok"} )
		EndIf
	
	EndIf
	
EndIf

While !_lConf .AND. Len(aColsEx) > 0
	DEFINE MSDIALOG oDlg TITLE (IIf(_lEstorna,"Estorno de ","")+"Apropriação") FROM 000, 000  TO 350, 810 COLORS 0, 16777215 PIXEL
//	EnchoiceBar(oDlg, {||_lConf:=.T.,oDlg:End()}, {||oDlg:End()},,aButtons)
	@ 027, 007 MSGET oContrat VAR cContrat SIZE 050, 010 OF oDlg COLORS 0, 16777215 READONLY PIXEL
	@ 020, 007 SAY oSay1 PROMPT "Contrato" SIZE 025, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 020, 062 SAY oSay2 PROMPT "Modelo" SIZE 025, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 027, 062 MSGET oModelo VAR cModelo SIZE 060, 010 OF oDlg COLORS 0, 16777215 READONLY PIXEL
	@ 020, 127 SAY oSay3 PROMPT "Operação" SIZE 025, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 027, 127 MSGET oOpera VAR cOpera SIZE 060, 010 OF oDlg COLORS 0, 16777215 READONLY PIXEL
	@ 027, 192 MSGET oDtOper VAR dDtOper SIZE 050, 010 OF oDlg COLORS 0, 16777215 READONLY PIXEL
	@ 020, 192 SAY oSay4 PROMPT "Data Operação" SIZE 050, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 027, 247 MSGET oTxOper VAR nTxOper SIZE 040, 010 OF oDlg PICTURE "@E 999.99" COLORS 0, 16777215 READONLY PIXEL
	@ 020, 247 SAY oSay5 PROMPT "Taxa Operação" SIZE 040, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 027, 291 MSGET oVlrOper VAR nVlrOper SIZE 050, 010 OF oDlg PICTURE "@E 999,999,999.99" COLORS 0, 16777215 READONLY PIXEL
	@ 020, 292 SAY oSay6 PROMPT "Valor Operação" SIZE 050, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 027, 347 MSGET oSaldo VAR nSaldo SIZE 050, 010 OF oDlg PICTURE "@E 999,999,999.99" COLORS 0, 16777215 READONLY PIXEL
	@ 020, 347 SAY oSay7 PROMPT "Saldo" SIZE 025, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 050, 007 MSGET oBanco VAR cBanco SIZE 150, 010 OF oDlg COLORS 0, 16777215 READONLY PIXEL
	@ 042, 007 SAY oSay8 PROMPT "Banco/Agencia/Conta/Inst.Financ." SIZE 100, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 050, 162 MSGET oMoeda VAR nMoeda SIZE 025, 010 OF oDlg PICTURE "99" COLORS 0, 16777215 READONLY PIXEL
	@ 042, 162 SAY oSay9 PROMPT "Moeda" SIZE 025, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 042, 192 SAY oSay10 PROMPT "Tx. Moeda" SIZE 030, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 050, 192 MSGET oTxMoeda VAR nTxMoeda SIZE 030, 010 OF oDlg PICTURE "@E 999.99" COLORS 0, 16777215 READONLY PIXEL
	@ 050, 226 MSGET oVlrOpBrl VAR nVlrOpBrl SIZE 050, 010 OF oDlg PICTURE "@E 999,999,999.99" COLORS 0, 16777215 READONLY PIXEL
	@ 042, 227 SAY oSay11 PROMPT "Vl. Oper. R$" SIZE 050, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 050, 282 MSGET oSaldoBrl VAR nSaldoBrl SIZE 050, 010 OF oDlg PICTURE "@E 999,999,999.99" COLORS 0, 16777215 READONLY PIXEL
	@ 042, 282 SAY oSay12 PROMPT "Saldo R$" SIZE 025, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 065, 007 SAY oSay13 PROMPT "Historico" SIZE 025, 007 OF oDlg COLORS 0, 16777215 PIXEL
	@ 072, 007 MSGET oHist VAR cHist SIZE 200, 010 OF oDlg COLORS 0, 16777215 READONLY PIXEL
	fGetAprop(aColsEx)
	_bOk     := {|| _nOpc:=1, _lConf:=.T.,oDlg:End()}
	_bCancel := {|| _nOpc:=0, oDlg:End()} 
	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg, {||_lConf:=.T.,oDlg:End()}, {||oDlg:End()},,aButtons) //EnchoiceBar(oDlg,_bOK,_bCancel)
	//EnchoiceBar(oDlg, {||_lConf:=.T.,oDlg:End()}, {||oDlg:End()},,aButtons)
	//ACTIVATE MSDIALOG oDlg CENTERED
	
	If _lConf
		
		If _lApropri
			cPadrao    :="582"
		Else
			cPadrao    :="584"
		EndIf
		lPadrao    := VerPadrao(cPadrao)
		
		dbSelectArea("SEI")
		dbSetOrder(1)
		dbSeek(xFilial("SEI")+SEH->EH_APLEMP+SEH->EH_NUMERO+SEH->EH_REVISAO)
		While Eof() == .F. .And. SEI->EI_FILIAL == xFilial("SEI")	.And.;
			SEI->EI_APLEMP == SEH->EH_APLEMP						.And.;
			SEI->EI_NUMERO == SEH->EH_NUMERO                        .And.;
			SEI->EI_REVISAO== SEH->EH_REVISAO
			
			cSequencia := Iif(cSequencia>SEI->EI_SEQ,cSequencia,SEI->EI_SEQ)
			
			DbSelectArea("SEI")
			DbSkip()
		EndDo
		
		cSequencia := Soma1(cSequencia,2)
		
		
		Begin Transaction
		
		
		If _lApropri
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Lancamento Contabil                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ( lPadrao .And. lContabil )
				nHdlPrv := HeadProva( cLote,;
				"FINA182" /*cPrograma*/,;
				Substr( cUsuario, 7, 6 ),;
				@cArquivo )
			EndIf
			
			_aCols := aClone(oGetAprop:aCols)
			RecLock("SEH",.F.)
			SEH->EH_ULTAPR := dDataBase

			For _I := 1 To Len(_aCols)
				If !_aCols[_I,6] //.AND. Alltrim(_aCols[_I,1]) <> "XX"
					RecLock("SEI",.T.)
					SEI->EI_FILIAL  := xFilial("SEI")
					SEI->EI_NUMERO  := SEH->EH_NUMERO
					SEI->EI_REVISAO := SEH->EH_REVISAO
					SEI->EI_TIPODOC := _aCols[_I,1]
					If Alltrim(_aCols[_I,1]) == "V3" .AND. _nVlrVC > 0
						SEI->EI_A_VLRVC := _nVlrVC
					EndIf
					SEI->EI_DATA    := dDataBase
					SEI->EI_TIPO	:= SEH->EH_TIPO
					SEI->EI_APLEMP  := SEH->EH_APLEMP
					SEI->EI_VALOR   := _aCols[_I,5]
					SEI->EI_DTDIGIT := dDataBase
					SEI->EI_SEQ		:= cSequencia
					If ! lUsaFlag .and. lContabil
						SEI->EI_LA := "S"
					Else
						aAdd( aFlagCTB, {"EI_LA", "S", "SEI", SEI->( Recno() ), 0, 0, 0} )
					Endif
					SEI->EI_VLMOED2 := _aCols[_I,3]
					SEI->EI_MOTBX   := "APR"
					SEI->EI_HISTOR  := _aCols[_I,2]
					SEI->EI_ULTAPR  := dDataBase
					SEI->EI_TXMOEDA := _aCols[_I,4]
					SEI->EI_TAXA 	:= SEH->EH_TAXA
					SEI->(MsUnLock())
					
					If _aCols[_I,1] == "JR"
						SEH->EH_VALJUR := _aCols[_I,5]
					EndIf
					
					If _aCols[_I,1] == "I1"
						SEH->EH_VALIRF := _aCols[_I,5]
					EndIf
					
					If _aCols[_I,1] == "I2"
						SEH->EH_VALIOF := _aCols[_I,5]
					EndIf
					
					If _aCols[_I,1] == "V1"
						SEH->EH_VALVCLP := _aCols[_I,5]
					EndIf
					
					If _aCols[_I,1] == "V2"
						SEH->EH_VALVCCP := _aCols[_I,5]
					EndIf
					
					SA6->(dbSetOrder(1))
					SA6->(dbSeek(xFilial()+SEH->EH_BANCO+SEH->EH_AGENCIA+SEH->EH_CONTA))
					
					If ( lPadrao .And. lContabil )
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Prepara Lancamento Contabil                                      ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						nTotal += DetProva( nHdlPrv,;
						cPadrao,;
						"fina182" /*cPrograma*/,;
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
				EndIf
			Next _I
			SEH->(MsUnLock())
		Else
			SEI->(dbSetOrder(3))
			aMovEst := {}
			If SEI->(dbSeek(SEH->EH_FILIAL+SEH->EH_APLEMP+DToS(SEH->EH_ULTAPR)+SEH->EH_NUMERO+SEH->EH_REVISAO+"APR"))
				While !SEI->(EOF()) .AND. SEI->(EI_FILIAL+EI_APLEMP+DTOS(EI_DTDIGIT)+EI_NUMERO+EI_REVISAO+EI_MOTBX) == SEH->(EH_FILIAL+EH_APLEMP+DToS(EH_ULTAPR)+EH_NUMERO+EH_REVISAO+"APR")
					If SEI->EI_STATUS <> "C"
						
						If _lTemDuasApr
							
							If SEI->EI_SEQ == _cSeqEst
							
								aadd(aMovEst,Array(SEI->(FCount())))
								
								For nCntFor := 1 To SEI->(FCount())
									aMovEst[Len(aMovEst),nCntFor] := SEI->(FieldGet(nCntFor))
								Next nCntFor
								
								RecLock("SEI",.F.)
								SEI->EI_STATUS := "C"
								SEI->(MsUnLock())
							
							EndIf
							
						Else
							aadd(aMovEst,Array(SEI->(FCount())))
							
							For nCntFor := 1 To SEI->(FCount())
								aMovEst[Len(aMovEst),nCntFor] := SEI->(FieldGet(nCntFor))
							Next nCntFor
							
							RecLock("SEI",.F.)
							SEI->EI_STATUS := "C"
							SEI->(MsUnLock())
						
						EndIf
						
					EndIf
					SEI->(dbSkip())
				EndDo
				_dUltApr := CToD("//")
				SEI->(dbSetOrder(2))
				If SEI->(dbSeek(SEH->(EH_FILIAL+EH_APLEMP+EH_NUMERO+EH_REVISAO+"APR")))
					While !SEI->(EOF()) .AND. SEI->(EI_FILIAL+EI_APLEMP+EI_NUMERO+EI_REVISAO+EI_MOTBX) = SEH->(EH_FILIAL+EH_APLEMP+EH_NUMERO+EH_REVISAO+"APR")
						If SEI->EI_STATUS <> "C"
							_dUltApr := SEI->EI_DTDIGIT
						EndIf
						SEI->(dbSkip())
					EndDo
				EndIf
				RecLock("SEH",.F.)
				SEH->EH_ULTAPR := _dUltApr
				SEH->(MsUnLock())
				
				//Estorna a transferencia Curto/Longo
				ALF28ECL(_dUltApr)

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Lancamento Contabil                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lPadrao .AND. lContabil
					nHdlPrv := HeadProva( cLote,;
					"FINA183",;
					substr( cUsuario, 7, 6 ),;
					@cArquivo )
				EndIf
				
				For nCntFor := 1 To Len(aMovEst)
					RecLock("SEI",.T.)
					
					For nCntFor1 := 1 To Len(aMovEst[nCntFor])
						SEI->(FieldPut(nCntFor1,aMovEst[nCntFor,nCntFor1]))
					Next nCntFor1
					
					SEI->EI_DTDIGIT	:= dDatabase
					
					If lPadrao .AND. lContabil .And. nHdlPrv > 0
						//Contabiliza pela variavel VALOR. Nao necessita de controle de flag.
						nTotal += DetProva( nHdlPrv,;
						cPadrao,;
						"FINA183" /*cPrograma*/,;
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
					SEI->EI_LA			:= Iif(lPadrao,"S","")
					SEI->EI_SEQ			:= cSequencia
					SEI->EI_STATUS		:= "C"
					SEI->(MsUnLock())
					
					If lUsaFlag  // Armazena em aFlagCTB para atualizar no modulo Contabil
						aAdd( aFlagCTB, { "EI_LA", "S", "SEI", SEI->( RecNo() ), 0, 0, 0} )
					EndIf
				Next nCntFor
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Lancamento Contabil                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
	Else
		_lConf := .T.
	EndIf
EndDo

Return

//------------------------------------------------
Static Function fGetAprop(aColsEx)
//------------------------------------------------
Local nX
Local aHeaderEx := {}
Local aFields := {"EI_TIPODOC","EI_HISTOR","EI_VLMOED2","EI_TXMOEDA","EI_VALOR"}
Local aAlterFields := {"EI_VLMOED2","EI_TXMOEDA","EI_VALOR"}
Static oGetAprop

If _lEstorna
	aFields := {"EI_DATA","EI_TIPODOC","EI_HISTOR","EI_VLMOED2","EI_TXMOEDA","EI_VALOR"}
EndIf

// Define field properties
DbSelectArea("SX3")
SX3->(DbSetOrder(2))
For nX := 1 to Len(aFields)
	If SX3->(DbSeek(aFields[nX]))
		Aadd(aHeaderEx, {AllTrim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,;
		SX3->X3_USADO,SX3->X3_TIPO,SX3->X3_F3,SX3->X3_CONTEXT,SX3->X3_CBOX,SX3->X3_RELACAO})
	Endif
Next nX

oGetAprop := MsNewGetDados():New( 088, 007, 160, 397, _nOpc, "U_ALFI28VL()", "AllwaysTrue", "", aAlterFields,, 999, "U_ALFI28VC()", "", "U_ALFI28VD()", oDlg, aHeaderEx, aColsEx)

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ALFI28VC ³ Autor ³ Fabricio Santos       ³ Data ³ 28.10.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida os campos na oGetAprop    						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function ALFI28VC
Local _lRet := .F.
Local _cTipoDoc := oGetAprop:aCols[oGetAprop:nAt,1]
Local _nTam := 0
Local _nTxMoe := 0

If SEH->EH_APLEMP == "APL"
	If ReadVar() == "M->EI_VALOR"
		_lRet := .T.
	EndIf
ElseIf SEH->EH_APLEMP == "EMP"
	If SEH->EH_MOEDA == 1
		If ReadVar() == "M->EI_VALOR"
			_lRet := .T.
		EndIf
	Else
		If ReadVar() == "M->EI_TXMOEDA"
			aColsEx := U_ALUFIN29(M->EI_TXMOEDA)
			_nTam := Len(aColsEx)
			If _nTam > 0 
				If aColsEx[_nTam,1] == "XX"
					aDel( aColsEx , _nTam )
					aSize( aColsEx , _nTam-1 )
				EndIf
			EndIf
			nTxOper := SEH->EH_TAXA
			For _I := 1 To Len(aColsEx)
				For _J := 1 To Len(aColsEx[_I])
					If _cTipoDoc == "JR"
						_lRet := .T.
						oGetAprop:aCols[_I,_J] := aColsEx[_I,_J]
					ElseIf (_cTipoDoc == "I1" .AND. oGetAprop:aCols[_I,1] $ "I1.VI") .OR. (_cTipoDoc == "CO" .AND. oGetAprop:aCols[_I,1] $ "CO.VC")
						_lRet := .T.
						oGetAprop:aCols[_I,_J] := aColsEx[_I,_J]
					EndIf
				Next _J
			Next _I
			
			_nTxMoe := M->EI_TXMOEDA
			For _ni:=1 To 3
				If _nTxMoe <> aCols[_ni,4]
					_lRet := .F.
					Aviso( "Taxa Inválida" , "Favor utilizar a mesma taxa em todos os documentos!!!" , {"Ok"} )
					Exit
				EndIf
			Next
			
		EndIf
	EndIf
EndIf
Return(_lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ALFI28VL ³ Autor ³ Fabricio Santos       ³ Data ³ 28.10.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida a linha na oGetAprop      						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function ALFI28VL
Local _lRet := .T.

Return(_lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ALFI28VD ³ Autor ³ Fabricio Santos       ³ Data ³ 28.10.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida a deleção de linha na oGetAprop        			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function ALFI28VD
Local _lRet := .T.

Return(_lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ VldAprDt ³ Autor ³ Felipe Geraldo        ³ Data ³ 30.11.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida se nao ha resgate na data de estorno da apropriacao ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function VldAprDt()

Local _aAreaAtu := GetArea()
Local _lRetorno := .F.
Local _cQuery   := ""

If Select("SEITMP") > 0
	SEITMP->(dbCloseArea())
EndIf
_cQuery := " SELECT * FROM " + RetSqlName("SEI")
_cQuery += " WHERE EI_FILIAL = '" + SEH->EH_FILIAL + "' "
_cQuery += " AND EI_NUMERO = '" + SEH->EH_NUMERO + "' "
_cQuery += " AND EI_DATA = '" + DToS(SEH->EH_ULTAPR) + "' "
_cQuery += " AND EI_MOTBX = 'NOR' "
_cQuery += " AND EI_STATUS <> 'C' "
_cQuery += " AND D_E_L_E_T_ = ' ' "
_cQuery := ChangeQuery(_cQuery)
MemoWrite("\SYSTEM\QUERY\ALUFIN28a.SQL",_cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"SEITMP",.T.,.T.)

dbSelectArea("SEITMP")
SEITMP->(dbGoTop())
If SEITMP->(!Eof())
	_lRetorno := .T.
EndIf

SEITMP->(dbCloseArea())
RestArea(_aAreaAtu)

Return(_lRetorno)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ VldAprop ³ Autor ³ Felipe Geraldo        ³ Data ³ 23.12.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida se ja nao existe uma apropriacao na data			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function VldAprop()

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
_cQuery += " AND EI_MOTBX = 'APR' "
_cQuery += " AND EI_DATA = '" + DtoS(ddatabase)  + "' "
_cQuery := ChangeQuery(_cQuery)
MemoWrite("\SYSTEM\QUERY\ALUFIN28b.SQL",_cQuery)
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
±±³Fun‡„o	 ³ ALF28TCL ³ Autor ³ Felipe Geraldo        ³ Data ³ 05.03.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza percentual de curto/longo prazo     			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ALF28TCL()

Local _aAreaAnt  := GetArea()
Local _aAreaPC1  := PC1->(GetArea())
Local _nVlrCurto := 0
Local _nVlrTotal := 0

dbSelectArea("PC1")
PC1->(dbSetOrder(1))
dbSeek( xFilial("PC1") + SEH->EH_NUMERO + SEH->EH_REVISAO )
While PC1->(!Eof()) .AND. PC1->PC1_FILIAL + PC1->PC1_A_NUM == xFilial("PC1") + SEH->EH_NUMERO + SEH->EH_REVISAO

	//Se parcela ainda nao foi paga
	If Empty(PC1->PC1_A_DTBX)

		If PC1->PC1_A_VENC <= ddatabase + 365
			_nVlrCurto := _nVlrCurto + PC1->PC1_A_VLR
		EndIf
		_nVlrTotal := _nVlrTotal + PC1->PC1_A_VLR

	EndIf
	PC1->(dbSkip())

End

SEH->(Reclock("SEH",.F.))
If _nVlrCurto > 0
	SEH->EH_PERCPLP := Round( ( _nVlrCurto / _nVlrTotal ) * 100 , 2 )
Else
	SEH->EH_PERCPLP := 0
EndIf
SEH->(msUnlock())

RestArea(_aAreaPC1)
RestArea(_aAreaAnt)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ALF28ECL ³ Autor ³ Felipe Geraldo        ³ Data ³ 05.03.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Estorna Transferencia de curto/longo prazo     			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ALF28ECL(_dDtAprAnt)

Local _aAreaAnt  := GetArea()
Local _aAreaPC1  := PC1->(GetArea())
Local _nVlrCurto := 0
Local _nVlrTotal := 0

dbSelectArea("PC1")
PC1->(dbSetOrder(1))
dbSeek( xFilial("PC1") + SEH->EH_NUMERO + SEH->EH_REVISAO )
While PC1->(!Eof()) .AND. PC1->PC1_FILIAL + PC1->PC1_A_NUM == xFilial("PC1") + SEH->EH_NUMERO + SEH->EH_REVISAO

	//Se parcela ainda nao foi paga
	If Empty(PC1->PC1_A_DTBX)

		If PC1->PC1_A_VENC <= _dDtAprAnt + 365
			_nVlrCurto := _nVlrCurto + PC1->PC1_A_VLR
		EndIf
		_nVlrTotal := _nVlrTotal + PC1->PC1_A_VLR

	EndIf
	PC1->(dbSkip())

End

SEH->(Reclock("SEH",.F.))
If _nVlrCurto > 0
	SEH->EH_PERCPLP := Round( ( _nVlrCurto / _nVlrTotal ) * 100 , 2 )
Else
	SEH->EH_PERCPLP := 0
EndIf
SEH->(msUnlock())

RestArea(_aAreaPC1)
RestArea(_aAreaAnt)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ VldUltMov³ Autor ³ Felipe Geraldo        ³ Data ³ 07.03.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida se o ultimo movimento foi nada data do estorno e se ³±±
±±³          ³ foi uma apropriacao										  ³±±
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
MemoWrite("\SYSTEM\QUERY\ALUFIN28c.SQL",_cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"SEITMP",.T.,.T.)

dbSelectArea("SEITMP")
SEITMP->(dbGoTop())
If SEITMP->(!Eof()) .AND. SEITMP->ULTREC > 0
	_nUltRec := SEITMP->ULTREC
	dbSelectArea("SEI")
	dbGoto(_nUltRec)
	If SEI->EI_DATA <> ddatabase .OR. SEI->EI_MOTBX <> "APR"
		_lRet := .F.
	EndIf
Else
	_lRet := .F.
EndIf
SEITMP->(dbCloseArea())

RestArea(_aAreaSEI)
RestArea(_aAreaAnt)

Return _lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ VldAprPo ³ Autor ³ Felipe Geraldo        ³ Data ³ 07.03.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida se ha resgate e duas apropriacoes na mesma data     ³±±
±±³          ³ -Apropriacao - Resgate - Apropriacao-                	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function VldAprPo()

Local _aAreaAnt := GetArea()
Local _cQuery   := ""
Local _cSeqApr  := ""
Local _lRet     := .F.
Local _nRecApr  := 0
Local _nRecRes  := 0

If Select("SEITMP") > 0
	SEITMP->(dbCloseArea())
EndIf
_cQuery := " SELECT EI_SEQ , EI_MOTBX , Max(R_e_C_N_O_) REC "
_cQuery += " FROM " + RetSqlName("SEI") + " SEI "
_cQuery += " WHERE D_E_L_E_T_ = ' ' "
_cQuery += " AND EI_STATUS <> 'C' "
_cQuery += " AND EI_FILIAL = '" + xFilial("SEI") + "' "
_cQuery += " AND EI_NUMERO = '" + SEH->EH_NUMERO + "' "
_cQuery += " AND EI_REVISAO = '" + SEH->EH_REVISAO + "' "
_cQuery += " AND EI_DATA = '" + DtoS(ddatabase) + "' "
_cQuery += " GROUP BY EI_SEQ , EI_MOTBX "
_cQuery += " ORDER BY REC "
_cQuery := ChangeQuery(_cQuery)
MemoWrite("\SYSTEM\QUERY\ALUFIN28d.SQL",_cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,_cQuery),"SEITMP",.T.,.T.)

dbSelectArea("SEITMP")
SEITMP->(dbGoTop())
If SEITMP->(!Eof())

	While SEITMP->(!Eof())

		If SEITMP->EI_MOTBX == "APR"
			_nRecApr := SEITMP->REC
			_cSeqApr := SEITMP->EI_SEQ
			_lRet := .T.  // RICARDO LIMA - 08/01/15
			_cSeqEst := _cSeqApr // Alex Borges - 30/03/2015 - Chamado 318561
		Else
			_nRecRes := SEITMP->REC
		EndIf
		SEITMP->(dbSkip())

	End

EndIf

SEITMP->(dbCloseArea())
RestArea(_aAreaAnt)

Return _lRet
