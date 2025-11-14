#INCLUDE "TmsA310.ch" 
#Include 'Protheus.ch'
Static lTM310XML := ExistBlock('TM310XML')
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSA310  ³ Autor ³ Alex Egydio           ³ Data ³26.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Fechamento de Viagem                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA310(ExpC1, ExpC2, ExpN1)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Tipo de Servico TMS.                               ³±±
±±³          ³ ExpC2 = Tipo de Transporte TMS.                            ³±±
±±³          ³ ExpC3 - Indice do DTQ                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nil                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gestao de Transporte                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA310(cSer310,cTra310,nInd310)

Local aCores := {}

Private cFiltro   := ""
Private cCadastro := STR0001 //'Fechamento de Viagem'
Private aIndex    := {}
Private bFiltraBrw
Private cSerTms   := cSer310
Private cTipTra   := cTra310  

DEFAULT nInd310	:= 3
DEFAULT cSer310	:= ' '
DEFAULT cTra310	:= ' '

If Type("aRotina") == "U"
	Private aRotina	   := MenuD310()
EndIf

AjustaHlp() 

Aadd(aCores,{"DTQ_STATUS=='1'",'BR_VERDE'		})	//-- Em Aberto
Aadd(aCores,{"DTQ_STATUS=='5'",'BR_VERMELHO' })	//-- Fechada
Aadd(aCores,{"DTQ_STATUS=='2'",'BR_AMARELO'	})	//-- Em Transito
Aadd(aCores,{"DTQ_STATUS=='4'",'BR_LARANJA'	})	//-- Chegada em Filial
Aadd(aCores,{"DTQ_STATUS=='3'",'BR_AZUL'	   })	//-- Encerrada
Aadd(aCores,{"DTQ_STATUS=='9'",'BR_PRETO'		})	//-- Cancelada

dbSelectArea('DTQ')
dbSetOrder( nInd310 )

If !Empty(cSer310)
	cFiltro := "DTQ_FILIAL = '" + xFilial("DTQ") + "' AND "
	cFiltro += "DTQ_SERTMS = '" + cSer310 + "' AND "
	cFiltro += "DTQ_TIPTRA = '" + cTra310 + "'"
EndIf	

//-- Endereca a funcao de BROWSE
mBrowse(6,1,22,75,'DTQ',,,,,,aCores,,,,,,,,cFiltro)
	
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA310Mnt³ Autor ³ Alex Egydio           ³ Data ³26.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Fechamento de Viagem                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA310Mnt(ExpC1,ExpN1,ExpN2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSA310                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function TMSA310Mnt( cAlias, nReg, nOpcx,lReserv,lConfirma )

Local aSays       := {}
Local aButtons    := {}
Local aArea       := GetArea()
Local aAreaDTX    := DTX->( GetArea() )
Local aAreaDTQ    := DTQ->( GetArea() )
Local aAreaDTW    := DTW->( GetArea() )
Local aAreaDUA    := DUA->( GetArea() )
Local aAreaDTR    := DTR->( GetArea() )
Local aAreaDUV    := DUV->( GetArea() )
Local aAreaDA3    := DA3->( GetArea() )
Local cFilOri     := DTQ->DTQ_FILORI
Local cViagem     := DTQ->DTQ_VIAGEM
Local lOk         := .T.
Local lVgeTrav    := .F.
Local lPeTm310TOk := ExistBlock('TM310TOK')
Local lVgeInter   := .F.
Local lTMSOPdg    := AliasInDic('DEG') .And. SuperGetMV('MV_TMSOPDG',,'0') == '2' //-- Integracao com Operadoras de Frota
Local lFrotaProp  := .F.
Local aMsgErr     := {}
Local lContVei    := GetMV('MV_CONTVEI',,.T.) // Verifica se o sistema Controla Motoristas / Veiculos

// Integracao Venture x Conferencia de Volumes
Local lINTVENT	:= SuperGetMv( "MV_INTVENT" , .F. , .F.,  ) .AND. AliasIndic("DDR")	// Habilita a integração das etiquetas geradas com o PACK LOCATOR
Local aEtiqStat	:= {}

Local aListChk    := {}
Local aAreaAnt    := {}   
Local cAliasSE2   := ""
Local cQuery      := "" 

Default lReserv   := .T.
Default lConfirma := .T.

If lINTVENT .AND. DTQ->(FieldPos("DTQ_CNFCOL"))>0

	If DTQ->DTQ_CNFCOL == "0"
		lINTVENT := .F.
	EndIf
	
EndIf

DTX->( DbSetOrder( 3 ) )

// Obtem a opcao do aRotina
nOpcx := aRotina[nOpcx,4] 

If nOpcx == 3 // Fechar
	cCadastro	:= STR0001 //'Fechamento de Viagem'
	If	TMSChkViag( cFilOri, cViagem, .T., .F., .F., .T., .T., .T.,.F. , , .T., , , , , , ,.T.)
		lOk := .T.

		// Obter Status das Etiquetas dos Documentos vinculados a Viagem //
		If lINTVENT
			If FindFunction('TMSEtiqSta')
				aEtiqStat := TMSEtiqSta(/*cFILORI*/, /*cLOTNFC*/, /*FILDOC*/, /*DOC*/, /*SERIE*/, /*cNUMNFC*/, /*cSERNFC*/, /*cCODPRO*/, /*cCLIREM*/, /*cLOJREM*/, cFilOri, cViagem)
			Else
				aEtiqStat := {}
			EndIf
	
			If Len(aEtiqStat) > 0
				// Impedir o Fechamento da Viagem se houver Documentos em Processo de Descarregamento : 9 - Aguardando Conferência Descarregamento  //
				If Ascan( aEtiqStat, { |x| x[ 01 ] == "A"} ) > 0
					IF lConfirma
						Help( ' ', 1, 'TMSA31023' ) //Fechamento não será efetuado pois existem documentos em processo de descarregamento !"
					EndIf	
					lOk := .F.
				EndIf
	
				// Impedir o Estorno se Houver Documentos em Processo de Carregamento : 6 - Aguardando Conferência Carregamento  //
				If Ascan( aEtiqStat, { |x| x[ 01 ] == "A"} ) > 0
					If lConfirma
						Help( ' ', 1, 'TMSA31024' ) //Fechamento não será efetuado pois existem documentos em processo de carregamento !"
					EndIf	
					lOk := .F.
				EndIf
			EndIf
		EndIf

		//-- Executa ponto de entrada
		If	lOk .And. lPeTm310TOk
			lOk := ExecBlock('TM310TOK',.F.,.F.,nOpcx)
		EndIf

		If lOk
			If lConfirma
				Aadd( aSays, STR0006 ) //'Este programa tem como objetivo, efetuar o fechamento da viagem e gerar operacoes '
				Aadd( aSays, STR0007 ) //'de transporte. Apos a confirmacao, a viagem ficara com status ( Em Transito ) .'
	
				Aadd( aButtons, { 1, .T., {|o| Processa({|| TMSA310Grv(nOpcx)},cCadastro), o:oWnd:End() } } )
				Aadd( aButtons, { 2, .T., {|o| o:oWnd:End() } } )
	
				FormBatch( cCadastro, aSays, aButtons )
			Else
				TMSA310Grv(nOpcx)
			EndIf
		EndIf
	
	EndIf
ElseIf nOpcx == 5 // Estornar

	DTW->( DbSetOrder( 3 ) )
	DUA->( DbSetOrder( 2 ) )
	DTR->( DbSetOrder( 1 ) )
	
	If DTR->(MsSeek(xFilial("DTR")+cFilOri+cViagem))
		If !Empty(DTR->DTR_FILVGE) .And. !Empty(DTR->DTR_NUMVGE) .And. DTQ->DTQ_STATUS == StrZero(2,Len(DTQ->DTQ_STATUS)) // Em Transito
			lVgeInter := .T.
		EndIf
	EndIf                                

	If DTQ->DTQ_FILATU <> cFilAnt
		Help( ' ', 1, 'TMSA31006',, cFilOri, 2, 8 ) // Estorno habilitado somente para a filial 
		lOk := .F.
	EndIf
	
	If lOk .AND. DUP->(FieldPos("DUP_PAGDIA")) > 0	.And. AliasInDic('DYS') .AND. FindFunction("A310BusDia")
		cAliasSE2 := GetNextAlias()                        
		cQuery := 'SELECT SE2.E2_NUM FROM '
		cQuery += RetSqlName("DYX") + " DYX INNER JOIN "
		cQuery += RetSqlName("DYV") + " DYV "
		cQuery += " ON DYX_IDCDIA = DYV_IDCDIA INNER JOIN "
		cQuery += RetSqlName("SE2") + " SE2 "
		cQuery += "  ON E2_PREFIXO = DYX.DYX_PRETIT AND E2_NUM = DYX.DYX_NUMTIT "
		cQuery += "  WHERE DYV.DYV_FILIAL = '"  + xFilial("DYV") + "' "
		cQuery += "  AND DYV.DYV_FILORI = '"  + DTQ->DTQ_FILORI  + "' "
		cQuery += "  AND DYV.DYV_VIAGEM = '"  + DTQ->DTQ_VIAGEM  + "' "
		cQuery += "  AND DYX.DYX_FILIAL = '"  + xFilial("DYX")   + "' "
		cQuery += "  AND SE2.E2_FILIAL =  '"  + xFilial("SE2")   + "' "
		cQuery += "  AND DYV.DYV_STATUS = '1' "		
		cQuery += "  AND SE2.E2_BAIXA <> ' ' AND SE2.E2_SALDO = 0 "		
		cQuery += "  AND DYV.D_E_L_E_T_ = ' ' "
		cQuery += "  AND DYX.D_E_L_E_T_ = ' ' "
		cQuery += "  AND SE2.D_E_L_E_T_ = ' ' "
		
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasSE2, .F., .T.)
		If (cAliasSE2)->(!Eof()) .And. !Empty((cAliasSE2)->E2_NUM) 
			Help('', 1,"TMSA31027",, STR0059,1) // Existem títulos de diária ja baixados, favor estornar.
			lOk := .F.
		EndIf		
		(cAliasSE2)->(DbCloseArea())
	EndIf
	
	If lOk .And. !lVgeInter
		If !TMSChkViag( cFilOri, cViagem, .F., .F., .F., .T., .T.,, .F.,,,,,, .T. )
			lOk := .F.
		ElseIf DTQ->DTQ_STATUS # StrZero(5, Len(DTQ->DTQ_STATUS))
			Help( " ", 1,"TMSA31015",, RetTitle("DTQ_STATUS") + " :  " + StrZero(5, Len(DTQ->DTQ_STATUS)), 2, 0)  // Somente poderao ser estornadas viagens com o status informado
			lOk := .F.
		EndIf

		If DTW->( MsSeek( cSeek := xFilial( 'DTW' ) + cFilOri + cViagem ))
			Do While !DTW->(Eof()) .And. DTW->DTW_FILIAL + DTW->DTW_FILORI+ DTW->DTW_VIAGEM == cSeek
				If DTW->DTW_FILATU == cFilAnt .And. DTW->DTW_TIPOPE == StrZero(2,Len(DTW->DTW_TIPOPE)) .And.; 
					( DTW->DTW_STATUS == StrZero( 2, Len( DTW->DTW_STATUS ) ) .Or. DTW->DTW_STATUS == StrZero( 9, Len( DTW->DTW_STATUS ) ) )
					Help( ' ', 1, 'TMSA31004' ) // Ja Existem Operacoes de Transporte Apontadas para a Viagem
					lOk := .F.
					Exit
				EndIf
				DTW->(dbSkip())
			EndDo	
		EndIf
	EndIf
	
	//-- Executa ponto de entrada
	If	lOk .And. lPeTm310TOk
		lOk := ExecBlock('TM310TOK',.F.,.F.,nOpcx)
	EndIf

	If lOk 
	   If lConfirma		
			lOk:= MsgYesNo( STR0011 + cFilOri + ' ' + cViagem) // 'Confirma Estorno de Fechamento da Viagem No. ' # Sim # Nao
      EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³REALIZA A INTEGRACAO COM OPERADORAS DE FROTA³
		//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
		//³Quando o controle de veiculos NAO estiver   ³
		//³ativo, o estorno do controle de viagem com  ³
		//³a Operadora de Frotas ira ocorrer no momento³
		//³do estorno da Operacao de Saida de viagem   ³
		//³Quando o controle de veiculos estiver ativo,³
		//³o estorno do controle de viagem sera        ³
		//³realizado atraves do estorno do fechamento  ³
		//³da viagem.                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lOk .And. lContVei .And. lTMSOPdg .And. DTR->DTR_CODOPE == '01'  
			DTR->(DbSetOrder(1))
			If DTR->(MsSeek(xFilial('DTR')+ DTQ->DTQ_FILORI + DTQ->DTQ_VIAGEM)) 
				lFrotaProp := Posicione('DA3',1,xFilial('DA3')+DTR->DTR_CODVEI,'DA3_FROVEI') == '1'
				If lFrotaProp
					CursorWait()
					MsgRun( STR0034,; //-- 'Realizando comunicacao com a Operadora...'
							STR0035,; //-- 'Aguarde...'
							{|| lOk := TMA310Oper( DTR->DTR_CODOPE, DTQ->DTQ_FILORI, DTQ->DTQ_VIAGEM, @aMsgErr, nOpcx, DTR->DTR_CODVEI, .T. )} ) 
					CursorArrow()
				
					If !lOk .And. !Empty(aMsgErr)
						TmsMsgErr( aMsgErr )
					EndIf
				EndIf
			EndIf
		ElseIf lOk .And.  lTMSOPdg .And. DTR->DTR_CODOPE == '02'  
			DTY->(DbSetOrder(2))
			If DTY->(MsSeek(xFilial('DTY')+ DTQ->DTQ_FILORI + DTQ->DTQ_VIAGEM)) 
				Help(' ', 1, 'TMSXFUNA06')	//-- Manutencoes nao sao permitidas em viagens que ja tenham contrato de carreteiro
				Return .F. 
			EndIf  
			
			DTR->(DbSetOrder(1))
			If DTR->(MsSeek(xFilial('DTR')+ DTQ->DTQ_FILORI + DTQ->DTQ_VIAGEM))
				CursorWait()
				MsgRun( STR0034,; //-- 'Realizando comunicacao com a Operadora...'
						STR0035,; //-- 'Aguarde...'
						{|| lOk := TMA310Oper( DTR->DTR_CODOPE, DTQ->DTQ_FILORI, DTQ->DTQ_VIAGEM, @aMsgErr, nOpcx, DTR->DTR_CODVEI, .T. )} ) 
				CursorArrow()
				
				If !lOk .And. !Empty(aMsgErr)
					TmsMsgErr( aMsgErr )
				EndIf
			EndIf
		EndIf

		If lOk
			Processa( { || lOk:= TMSA310Est( cFilOri, cViagem, lVgeInter ) }, STR0014 ) //'Estornando Fechamento da Viagem'
		EndIf

		//-- Caso exista viagem interliga, atualiza os pesos no registro de entradas/saidas.
		If lOk .And. lVgeInter
			DUV->(DbSetOrder(4))
			If DUV->(MsSeek(xFilial("DUV")+DTR->DTR_FILVGE+DTR->DTR_NUMVGE))
				aPesoVge:= TMSPesoVge(DTR->DTR_FILORI,DTR->DTR_VIAGEM)
				RecLock("DUV",.F.)
				DUV->DUV_PESO   := DUV->DUV_PESO   - aPesoVge[1]
				DUV->DUV_PESOM3 := DUV->DUV_PESOM3 - aPesoVge[2]
				DUV->DUV_PESOST := DUV->DUV_PESOST - aPesoVge[4]
				DUV->DUV_PES3ST := DUV->DUV_PES3ST - aPesoVge[5]
				MsUnlock()
			EndIf
		EndIf	    
	EndIf
EndIf

RestArea( aAreaDUV )
RestArea( aAreaDTR )
RestArea( aAreaDTQ )
RestArea( aAreaDTX )
RestArea( aAreaDTW )
RestArea( aAreaDUA )
RestArea( aAreaDA3 )
RestArea( aArea )
                    
//-- Destrava o registro               
DTQ->(MsUnlock())

//-- Nao chama novamente a tela, qd for inclusao
MBRCHGLoop()

Return lOk 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA310Est³ Autor ³ Richard Anderson      ³ Data ³22.08.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Estorno de Fechamento de Viagem                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA310Est(ExpC1,ExpC2,ExpL1)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Filial de Origem                                   ³±±
±±³          ³ ExpC2 = Viagem                                             ³±±
±±³          ³ ExpL1 = Viagem Interligada                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSA310                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function TMSA310Est( cFilOri, cViagem, lVgeInter )

Local cSeek      := ""
Local aAreaDTQ   := DTQ->( GetArea() )
Local aAreaDT5   := DT5->( GetArea() )
Local aAreaDT6   := DT6->( GetArea() )
Local lRet       := .T.
Local aRot350    := { {,,0,1},{,,0,2},{,,0,3},{,,0,5},{,,0,6} } //-- Utilizada no estorno de Viagens Interligadas
Local aRot310    := aClone(aRotina)
Local lTMA310GRV := ExistBlock('TMA310GRV')
Local lTMA310GER := ExistBlock('TMA310GER')
Local cAtivCHG   := SuperGetMv("MV_ATIVCHG",," ") // Atividade de Chegada.
Local lIntOpt	 := GetMv("MV_INTOPT" , .F. , .F. ) //Liga integração com OpenTech 
// Controle de Diarias
Local aItenEst	 := {} 					// Recebe os itens do controle de diarias
Local nCount	 := 0 					// Recebe o Contador	
Local cMV_TMSRRE  := SuperGetMv("MV_TMSRRE",.F.,"") //-- 1=Calculo Frete, 2=Cotação, 3=Viagem, 4=Sol.Coleta, Em Branco= Nao Utiliza

//-- Executa ponto de entrada antes de efetuar o estorno                     
If	lTma310Grv
	lContinua := ExecBlock('TMA310GRV',.F.,.F., {5, cFilOri, cViagem} )
	If ValType(lContinua) <> "L"
		lContinua := .F.		
	EndIf       
	If !lContinua
		Return .F.
	EndIf
EndIf

Begin Transaction

If DTQ->DTQ_SERTMS $ "2;3" // Transporte;Entrega
	ProcRegua( 2 )
	IncProc()
	// Cancela baixa do estoque dos documentos da viagem
	lRet := TMSDelBxEst( cFilOri, cViagem )
Else
	ProcRegua( 1 )
EndIf

IncProc()

If lRet

	// Exclui Operacoes de Transporte
	DTW->( DbSetOrder( 1 ) )
	DTW->( MsSeek( cSeek := xFilial( 'DTW' ) + cFilOri + cViagem ) )
	Do While DTW->DTW_FILIAL+DTW->DTW_FILORI+DTW->DTW_VIAGEM == cSeek

		// Verifica se a Operacao foi Gerada pelo Fechamento de Viagem e pela Filial Atual
		If DTW->DTW_TIPOPE <> StrZero(2, Len(DTW->DTW_TIPOPE)) .Or. DTW->DTW_FILATU <> cFilAnt
			DTW->(dbSkip())
			Loop
		EndIf

		//-- Caso exista viagem interligada, estorna operacoes da viagem atual
		If lVgeInter
			If DTW->DTW_STATUS == StrZero( 2, Len( DTW->DTW_STATUS ) ) // Encerrado
				aRotina := aClone(aRot350)
				TMSA350Est( "DTW", DTW->(RecNo()), 4, lVgeInter )
				aRotina := aClone(aRot310)
			EndIf
		EndIf

		RecLock( 'DTW', .F. )           
		DbDelete()
		MsUnLock()
		DTW->( DbSkip() )
	EndDo

	// Atualizar viagem
	RecLock("DTQ",.F.)
	DTQ->DTQ_DATFEC := CriaVar( "DTQ_DATFEC", .F. )
	DTQ->DTQ_HORFEC := CriaVar( "DTQ_HORFEC", .F. )
	If !Empty(DTQ->DTQ_FILATU) .And. DTQ->DTQ_FILATU <> DTQ->DTQ_FILORI  
		DTQ->DTQ_STATUS := StrZero( 4, Len( DTQ->DTQ_STATUS ) ) // Chegada Em Filial
	Else
		DTQ->DTQ_STATUS := StrZero( 1, Len( DTQ->DTQ_STATUS ) ) // Em Aberto	
	EndIf	
	If DTQ->(FieldPos("DTQ_IDCLI")) > 0
		DTQ->DTQ_IDCLI := " "
	EndIf
	MsUnLock()    

	//-- Estorna as operacoes canceladas
	DTW->(dbSetOrder(3))
	DTW->(MsSeek( cSeek := xFilial('DTW')+DTQ->DTQ_FILORI+DTQ->DTQ_VIAGEM))
	While DTW->(! Eof() .And. DTW_FILIAL+DTW_FILORI+DTW_VIAGEM == cSeek )
	   If DTW->DTW_STATUS == StrZero( 9, Len(DTW->DTW_STATUS)) .And. ;
	   	( Empty(DTW->DTW_FILATI) .Or. DTW->DTW_FILATI == cFilAnt ) .And. ;
	   	DTW->DTW_ATIVID <> cAtivCHG // Cancelado ### Chegada de Viagem
			DTW->( RecLock('DTW',.F.) )
			DTW->DTW_DATREA := CriaVar('DTW_DATREA', .F.)
			DTW->DTW_HORREA := CriaVar('DTW_HORREA', .F.)
			DTW->DTW_STATUS := StrZero(1,Len(DTW->DTW_STATUS))	//-- Aberto
			DTW->( MsUnLock() )
		EndIf	
		DTW->(dbSkip())	
	EndDo

	//--- Estorno dos Bloqueios RRE
	If "3" $ cMV_TMSRRE 
		TMA310EstR(5)   //5- Indica que é um Estorno do Fechamento 
	EndIf
		//-- Executa ponto de entrada depois da gravacao do estorno
	If	lTma310Ger
		ExecBlock('TMA310GER',.F.,.F., {5, cFilOri, cViagem} )
	EndIf
	
	//ROTINA DE ESTORNO DE AUTORIZACAO DE EMBARQUE NO OPENSIL    
	If lIntOpt
		TMSOPTCH(5,DTQ->DTQ_FILORI, DTQ->DTQ_VIAGEM)
	EndIf
	
	// Verifica se Controla Diaria do motorista
	dbSelectArea("DUP")
	If DUP->(FieldPos("DUP_PAGDIA")) > 0 .And. AliasInDic('DYS') .AND. FindFunction("A310BusDia")
	
		aItenEst := A310DiaEst(cFilOri, cViagem)
		For nCount := 1 To Len(aItenEst)
			
			If FindFunction("TMSAB30ESI") .And. !TMSAB30ESI(aItenEst[nCount][1],aItenEst[nCount][2],aItenEst[nCount][3])
					DisarmTransaction() 
					Break
			Endif
		
		Next nCount
		
	EndIf
Else
	Help( " ", 1, "TMSA31012",, cFilOri+'/'+cViagem, 2, 8 ) // Nao foram encontrados documentos para a Viagem 
EndIf

End Transaction

RestArea( aAreaDT5 )
RestArea( aAreaDT6 )
RestArea( aAreaDTQ )

Return .T.
	
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA310Grv³ Autor ³ Alex Egydio           ³ Data ³26.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gravacao                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA310Grv()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nil                                                        ³±±    
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA310                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function TMSA310Grv(nOpcx,lFecAuto,lHelpAuto,dDatFec,cHorFec)
Local aAreaAnt	   := GetArea()
Local aAreaDA8	   := DA8->( GetArea() )
Local aAreaDC5	   := DC5->( GetArea() )
Local aAreaDC6	   := DC6->( GetArea() )
Local aAreaDT5	   := DT5->( GetArea() )
Local aAreaDT6 	:= DT6->( GetArea() )
Local aAreaDUV    := DUV->( GetArea() )
Local aAreaDTR    := DTR->( GetArea() )
Local aAreaDA3    := DA3->( GetArea() )
Local aAreaDUD    := {}
Local cSeekDC5	   := ''
Local cSeekDC6	   := ''
Local cHoraPre	   := ''
Local dDataPre	   := dDataBase
Local nSequen	   := 0
Local lRet        := .T.
Local cSeek       := ""
Local aCab        := {}
Local aFilDCA     := {}                                         
Local aServic     := {}
Local aMsgErr	   := {}
Local cAtivChg    := GetMv('MV_ATIVCHG',,'')
Local cAtivSai    := GetMv('MV_ATIVSAI',,'')
Local cAtivDca    := GetMv('MV_ATIVDCA',,'')
Local cAtivRta    := GetMv('MV_ATIVRTA',,'') 
Local cAtivRtp    := GetMv('MV_ATIVRTP',,'')
Local cVeiGen     := GetMv('MV_VEIGEN' ,,'') // Veiculo generico.
Local cMotGen     := GetMv('MV_MOTGEN' ,,'') // Motorista generico.
Local nA          := 0
Local nB          := 0
Local nC          := 0
Local lAtivSai    := .T.
Local lAtivChg    := .T.
Local lAtivOk     := .T.
Local lAtivOk1    := .T.			
Local lAtivOk2    := .T.						
Local lAtivDca    := .T.	//-- Atividade de Descarregamento
Local lAtivRta    := .T.	//-- Atividade de Retorno de Aeroporto
Local lAtivRtp    := .T.	//-- Atividade de Retorno de Porto
Local aOcorrenc   := {}
Local lContinua   := .T.
Local cSeekDTW    := ''
Local aPesoVge    := {}
Local dDatIni     := CtoD("  /  /  ")
Local cHorIni     := ""
Local dDatRea     := CtoD("  /  /  ")
Local cHorRea     := ""
Local aOldAreaDTQ := {}
Local lTMA310GRV  := ExistBlock('TMA310GRV')
Local lTMA310DTW  := ExistBlock('TMA310DTW')
Local cOcoRee     := SuperGetMv('MV_OCORREE',,'') //-- Quais ocorrencias geram reentrega
Local nSeqOco     := 0
Local nQtdOco     := 0
Local cLoteAut    := ""
Local cDocRee     := ""
Local aPerfil     := {}
Local cCdrOri     := AllTrim(SuperGetMv('MV_CDRORI',,''))
Local aLoteAut    := {}
Local nSeek       := 0
Local cDocTMS     := SuperGetMv('MV_TPDCREE',,'')   //-- Quais doctos geram reentrega
Local lUsaNfs     := SuperGetMv('MV_TMSUNFS',,.F.)  //-- Filial utiliza nota fiscal ?
Local aDocImp     := {}
Local aRotAnt     := {}
Local lTMA310GER  := ExistBlock('TMA310GER')
Local nPCanOp     := GetMv('MV_PCANOP',,1) // Opcoes para o param. MV_PCANOP: 0-Cancelar Operacao/1-Pergunta sobre o Canc./2-Nao Cancela
Local lPergOp     := nPCanOp == 1          // Exibe pergunta(Cancela operacoes Sim/Nao)
Local lCancelaDTW := .F.
Local cCmpEnt     := GetMV("MV_COMPENT")
Local lTMSOPdg    := AliasInDic('DEG') .And. SuperGetMV('MV_TMSOPDG',,'0') == '2' //-- Integracao com Operadoras de Frota
Local lFrotaProp  := .F.
Local cQuery      := ""
Local cAliasNew   := ""
Local lContVei    := GetMV('MV_CONTVEI',,.T.) // Verifica se o sistema Controla Motoristas / Veiculos
Local aDocCarr    := {} // Documentos que nao foram carregados
Local aRetPE      := {}
Local lTM310FFL	:= ExistBlock("TM310FFL")       
Local lAddServic  := .T.     
Local lLotExpress	:= TmsExp()
Local lRetExp		:= .T.

//-- Redespacho
Local lDt2TIPRDP	 := DT2->(FieldPos('DT2_TIPRDP'))>0 
Local lCReent     := .F.                      //-- Cancela a geracao Reentrega.
Local nCnt        := 0

Local lAutRee     := .T.                          
Local lTM310AUT   := ExistBlock("TM310AUT")  

Local lOcorRee    := .F.
Local aOcoRetNf   := {} 
Local lIntOpt		:= GetMv("MV_INTOPT" , .F. , .F. ) //Liga integração com OpenTech 
//Diarias do Motorista
Local cCodDia 		:= ""			// Recebe o Codigo da diaria
Local nRecPar 		:= 0			// Recebe o Recno da Parametrização corrente
Local cCodCtrDia	:= ""			// Recebe o codigo do controle de diaria
Local aItensDia		:= {}			// Recebe os itens inseridos no controle de diarias
Local cMV_TMSRRE  := SuperGetMv("MV_TMSRRE",.F.,"") //-- 1=Calculo Frete, 2=Cotação, 3=Viagem, 4=Sol.Coleta, Em Branco= Nao Utiliza
Local lTabRRE     := AliasIndic("DJA")
Local aAreas      := {}
// Integracao Venture x Conferencia de Volumes
Local lINTVENT	:= SuperGetMv( "MV_INTVENT" , .F. , .F.,  ) .AND. AliasIndic("DDR")	// Habilita a integração das etiquetas geradas com o PACK LOCATOR

Default lFecAuto	:= .F.
Default lHelpAuto	:= .F.
Default dDatFec	:= dDataBase
Default cHorFec	:= StrTran(Left(Time(),5),':','')   

If lINTVENT .AND. DTQ->(FieldPos("DTQ_CNFCOL"))>0

	If DTQ->DTQ_CNFCOL == "0"
		lINTVENT := .F.
	EndIf
	
EndIf

//-- ExecBlock TM310OCO
//-- Ponto               : Apos obter as ocorrencias dos parametros MV_OCORREE 
//-- Parametros Enviados : Array com a seguinte informacao:
//--                       PARAMIXB[01] = Codigo das ocorrencias que geram reentrega.
//--
//-- Retorno Esperado    : Array no seguinte formato:
//--                       aRetPE[01] = Codigo das ocorrencias que geram reentrega.
If ExistBlock('TM310OCO')
	aRetPE:= ExecBlock("TM310OCO",.F.,.F., {cOcoRee})         
	If !Empty(aRetPE) .And. len(aRetPE) = 1
		If !Empty(aRetPE[1]) 
		   cOcoRee:=aRetPE[1]
		EndIf
	EndIf
EndIf 

If lFecAuto
	//-- Habilita gravacao do LOG
	If ( Type("lMSErroAuto") <> "L" )
		lMSErroAuto := .T.
	EndIf
EndIf

If lHelpAuto
	//-- Grava Help´s em arquivo de LOG
	If ( Type("lMsHelpAuto") <> "L" )
		lMsHelpAuto := .T.
	EndIf
EndIf     

If(	lLotExpress )
	DTP->(dbSetOrder(3)) //-- Busca lote da viagem.
	If ( DTP->(MsSeek(xFilial("DTP")+DTQ->DTQ_FILORI+DTQ->DTQ_VIAGEM)) )
		//-- Verifica o tipo de lote se é eletrônico.
		If ( DTP->DTP_TIPLOT == "3" .Or. DTP->DTP_TIPLOT == "4")
			lRetExp := TMSA200Tra(.T.,DTP->DTP_FILORI,DTP->DTP_LOTNFC,,,,,"TMSA310")
		EndIf
	EndIf
EndIf                  

If (lRetExp)
	If DTQ->( SimpleLock() )
		RecLock('DTQ',.F. )       
		DUD->(dbSetOrder(2))  
		//-- Se Nao for Viagem Vazia e Nao Encontrar DUD (Documentos da Viagem)
		If DTQ->DTQ_TIPVIA == StrZero(1,Len(DTQ->DTQ_TIPVIA)) .And. !DUD->(MsSeek(xFilial('DUD')+DTQ->DTQ_FILORI+DTQ->DTQ_VIAGEM))
			Help( " ", 1, "TMSA31012",, DTQ->DTQ_FILORI+'/'+DTQ->DTQ_VIAGEM, 2, 8 ) // Nao foram encontrados documentos para a Viagem 
			DTQ->( MsUnLock() ) 	
			Return ( .F. )
		EndIf 
		
		If (DTQ->DTQ_FILATU == DTQ->DTQ_FILDES) .And. DTQ->DTQ_STATUS <> "1"
			Help("", 1, "TMSA31016") //O Fechamento nao sera realizado, pois a Viagem ja chegou no seu Destino Final.     
			DTQ->( MsUnLock() ) 	
			Return ( .F. )
		EndIf
		
		If DTQ->DTQ_SERTMS $ "2;3" //Transporte e Entrega
			/////////////////////////////////////////////////////////////////////////////////////////////
			// Integracao Venture x Conferencia de Volumes													//
			// Não permitir o Fechamento da Viagem quando houver Documentos Carregados (DTA) e estando	//
			// esses com Status igual a "3 = Aguardando Descarregamento" ou "6 = Falha Descarregamento"//
			/////////////////////////////////////////////////////////////////////////////////////////////
			lINTVENT := Iif( lINTVENT .And. (DTA->(FieldPos("DTA_STATUS")) > 0), .T., .F.)
			
			If lINTVENT
				cQuery := ""
				cQuery := " SELECT DTA.DTA_FILDOC, DTA.DTA_DOC, DTA.DTA_SERIE" + CRLF
				cQuery +=   " FROM " + RetSqlName("DTA") + " DTA " + CRLF
				cQuery +=        " INNER JOIN " + RetSqlName("DUD") + " DUD ON (DUD.DUD_FILIAL = '" + xFilial("DUD") + "' AND DUD.DUD_FILORI = DTA.DTA_FILORI AND DUD.DUD_VIAGEM = DTA.DTA_VIAGEM AND DUD.DUD_FILDOC = DTA.DTA_FILDOC AND DUD.DUD_DOC = DTA.DTA_DOC AND DUD.DUD_SERIE = DTA.DTA_SERIE AND DUD.DUD_STATUS = '3' AND DUD.D_E_L_E_T_ = '') " + CRLF 
				cQuery +=  " WHERE DTA.DTA_FILIAL = ' " + xFilial("DTA") + " '" + CRLF
				cQuery +=    " AND DTA.DTA_FILORI = ' " + DTQ->DTQ_FILORI + "'" + CRLF
				cQuery +=    " AND DTA.DTA_VIAGEM = ' " + DTQ->DTQ_VIAGEM + "'" + CRLF
				cQuery +=    " AND (DTA.DTA_STATUS = ' " + StrZero( 3, Len( DTA->DTA_STATUS ) ) + "' OR DTA.DTA_STATUS = ' " + StrZero( 6, Len( DTA->DTA_STATUS ) ) + "')" + CRLF
				cQuery +=    " AND DTA.D_E_L_E_T_ = ' ' " + CRLF
				cQuery    := ChangeQuery(cQuery)
				cAliasNew := GetNextAlias()
				DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasNew,.T.,.T.)
				While (cAliasNew)->(!Eof())
					If Len(aDocCarr) == 0
						aAdd(aDocCarr,{ STR0036 + DTQ->DTQ_FILORI + '-' + DTQ->DTQ_VIAGEM + STR0054 })	//-- "Os documentos da viagem " XX-XXXXXX "relacionados abaixo, encontram-se em processo de Descarregamento"			
					EndIf
						
					aAdd(aDocCarr,{AllTrim((cAliasNew)->DTA_FILDOC+'-'+(cAliasNew)->DTA_DOC)+'-'+(cAliasNew)->DTA_SERIE,'01','TMSA500(.T.)'})
					(cAliasNew)->(dbSkip())
				EndDo
				
				(cAliasNew)->(dbCloseArea())
			EndIf


			//-- Nao Fazer o Fechamento da Viagem, se existirem Documentos ainda nao carregados,
			//-- ou seja,  DUD_STATUS igual a "1" ou "2".  
			cQuery := "" 
			cQuery := " SELECT DUD_FILDOC,DUD_DOC,DUD_SERIE "
			cQuery += "   FROM " + RetSqlName("DUD") + " DUD "
			cQuery += "  WHERE DUD_FILIAL  = '"+ xFilial("DUD")+"' "
			cQuery += "    AND DUD_FILORI  = '"+DTQ->DTQ_FILORI+"' "
			cQuery += "    AND DUD_VIAGEM  = '"+DTQ->DTQ_VIAGEM+"' " 
			cQuery += "    AND DUD_STATUS  = '1' " 
	   		cQuery += "    AND DUD_SERTMS <> '1' " 	  
			cQuery += "    AND DUD.D_E_L_E_T_ = ' ' "
			cQuery    := ChangeQuery(cQuery)
			cAliasNew := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasNew,.T.,.T.)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Nao efetuar fechamento se todos os documentos nao forem informado        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (cAliasNew)->(!Eof()) .And. lINTVENT
				aAdd(aDocCarr,{ STR0036+DTQ->DTQ_FILORI+'-'+DTQ->DTQ_VIAGEM+STR0037 })
			EndIf

			While (cAliasNew)->(!Eof())
				aAdd(aDocCarr,{AllTrim((cAliasNew)->DUD_FILDOC+'-'+(cAliasNew)->DUD_DOC)+'-'+(cAliasNew)->DUD_SERIE,'01','TMSA500(.T.)'})
				(cAliasNew)->(dbSkip())
			EndDo

			If Len(aDocCarr) > 0
				If lFecAuto
					AutoGrLog(STR0036+DTQ->DTQ_FILORI+'-'+DTQ->DTQ_VIAGEM+STR0037)
					For nCnt := 1 To Len(aDocCarr)
						AutoGrLog(aDocCarr[nCnt,1])
					Next nCnt
				Else
					If lINTVENT
						TmsMsgErr(aDocCarr,"") //-- Os documentos da viagem XX-XXXXXX relacionados abaixo, ainda não foram carregados
					Else		
						TmsMsgErr(aDocCarr,STR0036+DTQ->DTQ_FILORI+'-'+DTQ->DTQ_VIAGEM+STR0037) //-- Os documentos da viagem XX-XXXXXX relacionados abaixo, ainda não foram carregados
					EndIf 
			  	EndIf
			  	
		   		(cAliasNew)->(dbCloseArea())
		   		DTQ->(MsUnLock())		  	
	
				Return(.F.)
			Else
			   (cAliasNew)->(dbCloseArea())
			EndIf		   
		  
			//-- Ponto de Entrada
			If lTM310AUT
				lAutRee := ExecBlock('TM310AUT',.F.,.F.,{DTQ->DTQ_FILORI,DTQ->DTQ_VIAGEM})
				If ValType(lAutRee) <> "L"
					lAutRee := .F.		
				EndIf	            
			Else
				lAutRee := .T.	
			EndIf     
			   
			If lAutRee					
				DTC->(dbSetOrder(3)) //DTC_FILIAL+DTC_FILDOC+DTC_DOC+DTC_SERIE+DTC_SERVIC+DTC_CODPRO
				SD1->(dbSetOrder(1)) //D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
				SDA->(dbSetOrder(1)) //DA_FILIAL+DA_PRODUTO+DA_LOCAL+DA_NUMSEQ+DA_DOC+DA_SERIE+DA_CLIFOR+DA_LOJA
				DUA->(dbSetOrder(7)) //DUA_FILIAL+DUA_FILDOC+DUA_DOC+DUA_SERIE+DUA_SEQOCO
						
				DUD->(MsSeek(xFilial('DUD')+DTQ->DTQ_FILORI+DTQ->DTQ_VIAGEM))
				Do While !DUD->(Eof()) .And. DUD->(DUD_FILIAL+DUD_FILORI+DUD_VIAGEM) == xFilial('DUD')+DTQ->DTQ_FILORI+DTQ->DTQ_VIAGEM
					// Verifica se gera documento de reentrega
					lOcorRee := .F.
					If DUA->(dbSeek(xFilial("DUA")+DUD->DUD_FILDOC+DUD->DUD_DOC+DUD->DUD_SERIE))
						While !DUA->(Eof()) .And. DUA->DUA_FILDOC+ DUA->DUA_DOC+DUA->DUA_SERIE == DUD->DUD_FILDOC+DUD->DUD_DOC+DUD->DUD_SERIE
							If AllTrim(DUA->DUA_CODOCO) $ cOcoRee
								If lDt2TIPRDP
									DT2->(dbSetOrder(1)) //DUA_FILIAL+DUA_FILDOC+DUA_DOC+DUA_SERIE+DUA_SEQOCO
									If DT2->(dbSeek(xFilial("DT2")+DUA->DUA_CODOCO)) .And. DT2->DT2_TIPRDP <> StrZero( 2, Len( DT2->DT2_TIPRDP ) )
										lOcorRee := .T.	
									EndIf
								Else
									lOcorRee := .T.
								EndIf
								Exit
							EndIf
							DUA->(DbSkip())
						EndDo
						If DTQ->DTQ_SERTMS == StrZero(3,Len(DTQ->DTQ_SERTMS)) .And. lOcorRee //-- Viagem de entrega
							DT6->(dbSetOrder(1))
							If DT6->(MsSeek(xFilial("DT6")+DUD->(DUD_FILDOC+DUD_DOC+DUD_SERIE))) .And. ;				
								DT6->DT6_DOCTMS $ cDocTMS // Documento existe, filial de destino igual a filial que está rodando, e tipo de docto esta no parametro?
			
								aPerfil := TmsPerfil(DT6->DT6_CLIDEV,DT6->DT6_LOJDEV,,,DT6->DT6_CLIREM,DT6->DT6_LOJREM,DT6->DT6_CLIDES,DT6->DT6_LOJDES)
								If DT6->DT6_VALTOT >= aPerfil[33] // Valor do documento maior ou igual ao minimo do original					
									If DT6->(FieldPos('DT6_REENTR'))>0 .And. aPerfil[25] == "1" // Cliente paga reentrega?
										If Empty(cOcoRee)
											Help("",1,"TMSA31021") //"Preencha o parametro MV_OCORREE"
											Return ( .F. )
										EndIf
										If Empty(cCmpEnt)
											Help("",1,"TMSA31022") //"Preencha o parametro MV_COMPENT"
											Return ( .F. )
										EndIf															
										If (DT6->DT6_REENTR + 1) < aPerfil[32] // Proxima tentativa de entrega menor que a primeira que o cliente paga?
										  	RecLock("DT6",.F.)
											DT6->DT6_REENTR := DT6->DT6_REENTR + 1
											MsUnLock()														
										Else // Proxima tentativa de entrega maior ou igual a primeira que o cliente paga?
											aAreaDUD  := DUD->(GetArea())
											aOcorrenc := TMSVerOco(DT6->DT6_FILDOC,DT6->DT6_DOC,DT6->DT6_SERIE,StrZero(3,Len(DT6->DT6_SERTMS)),StrZero(4,Len(DT2->DT2_TIPOCO)),StrZero(2,Len(DT2->DT2_RESOCO)))
											aOcoRetNf := TMSVerOco(DT6->DT6_FILDOC,DT6->DT6_DOC,DT6->DT6_SERIE,StrZero(3,Len(DT6->DT6_SERTMS)),StrZero(6,Len(DT2->DT2_TIPOCO)),StrZero(2,Len(DT2->DT2_RESOCO)),StrZero(4,Len(DT2->DT2_TIPPND)))
											aEval(aOcoRetNf,{ |x| aadd(aOcorrenc,x ) })
											nQtdOco   := 0
											For nSeqOco := 1 To Len(aOcorrenc)
												If AllTrim(aOcorrenc[nSeqOco][1]) $ cOcoRee // Compara ocorrencia com parametros
													nQtdOco += aOcorrenc[nSeqOco][2]
												EndIf
											Next
											If DT6->DT6_REENTR < nQtdOco
												If lUsaNfs .And. cCdrOri == AllTrim(DT6->DT6_CDRDES)
													cDocRee := "D" //-- Nota fiscal de reentrega
												Else
													cDocRee := "7" //-- CTRC Reentrega
												EndIf
												nSeek := Ascan(aLoteAut,{|x|x[1]==cDocRee})
												If nSeek == 0
													cLoteAut := TmsA500Lot(StrZero(0,Len(DT6->DT6_LOTNFC)))
													Aadd(aLoteAut,{cDocRee,cLoteAut,1,1})
												Else
													cLoteAut := aLoteAut[nSeek][2]
													aLoteAut[nSeek][3] += 1
													aLoteAut[nSeek][4] += 1
												EndIf
												aRotAnt := aClone(aRotina)
												Tmsa500(.F.,cLoteAut,4)
												aRotina := aClone(aRotAnt)
											EndIf
		
											RestArea(aAreaDUD)
		
										EndIf
									EndIf
								EndIf
							EndIf
						EndIf 
					EndIf
					
					DUD->(dbSkip())
				EndDo
		
				For nA := 1 To Len(aLoteAut)
					DTP->(dbSetOrder(2))
					If DTP->(MsSeek(xFilial("DTP")+cFilAnt+aLoteAut[nA][2]))
						RecLock("DTP",.F.)
						DTP->DTP_QTDLOT := aLoteAut[nA][3]
						DTP->DTP_QTDDIG := aLoteAut[nA][4]
						MsUnlock()
						Aadd(aDocImp,{ STR0022 + DTP->DTP_LOTNFC + ', ' + STR0023 +; //"Favor imprimir os documentos do lote " ### "tipo "
							Iif(aLoteAut[nA][1]==StrZero(5,Len(DT6->DT6_DOCTMS)),STR0017,STR0016) + ".",,}) //Nota Fiscal / Conhecimento
					EndIf
				Next nA
			EndIf
			
			DA3->(dbSetOrder(1)) //DA3_FILIAL+DA3_COD
			DTY->(dbSetOrder(2)) //DTY_FILIAL+DTY_FILORI+DTY_VIAGEM+DTY_NUMCTC
			DTR->(dbSetOrder(1)) //DTR_FILIAL+DTR_FILORI+DTR_VIAGEM+DTR_ITEM
			// Viagens de transporte em aberto
			If DTQ->DTQ_SERTMS == StrZero(2,Len(DTQ->DTQ_SERTMS)) .And. DTQ->DTQ_STATUS == StrZero(1,Len(DTQ->DTQ_STATUS))
				If DTR->(!MsSeek(xFilial()+DTQ->DTQ_FILORI+DTQ->DTQ_VIAGEM))
					Help("",1,"TMSA31013") //Complemento de viagem nao encontrado.
					DTQ->( MsUnLock() ) 	
					Return( .F. )
				EndIf
			EndIf    
		EndIf
		
		If DTQ->DTQ_STATUS <> StrZero(1,Len(DTQ->DTQ_STATUS)) // Se a Viagem nao estiver em aberto
			DTW->(dbSetOrder(3)) //DTW_FILIAL+DTW_FILORI+DTW_VIAGEM+DTW_STATUS+DTW_SEQUEN
			While DTW->(MsSeek( cSeekDTW := xFilial('DTW')+DTQ->DTQ_FILORI+DTQ->DTQ_VIAGEM+StrZero(1,Len(DTW->DTW_STATUS)) ))
				If ( Empty(DTW->DTW_FILATI) .Or. DTW->DTW_FILATI == cFilAnt ) .And. DTW->DTW_ATIVID <> cAtivSai 
					If nPCanOp <> 2
						lCancelaDTW := .T.
						If lPergOp .And. !lFecAuto // Exibe pergunta(Cancela operacoes Sim/Nao)
							If Aviso(STR0021,STR0018,{STR0019,STR0020},,STR0001) <> 1 //'Existem operacoes de transporte em aberto para esta viagem. Estas operacoes serao canceladas.'###'Continua'###'Sair'###'Fechamento de Viagem' //'AVISO'
								lCancelaDTW := .F.
							Else
								lPergOp := .F.
							EndIf
						EndIf
					EndIf
					If lCancelaDTW
						DTW->( RecLock('DTW',.F.) )                 
						DTW->DTW_DATREA := dDatFec
						DTW->DTW_HORREA := cHorFec
						DTW->DTW_STATUS := StrZero(9,Len(DTW->DTW_STATUS))		//-- Cancelado
						DTW->( MsUnLock() )
					Else
						Help("",1,"TMSA31014") // Existem Operacoes Anteriores em Aberto ...
						DTQ->( MsUnLock() ) 	
					   Return ( .F. )
					EndIf
				Else
					//-- encontrou a atividade de saida
					Exit
				EndIf
			EndDo	
		EndIf
		
		
		If	DTQ->DTQ_STATUS == StrZero(1,Len(DTQ->DTQ_STATUS)) // Em Aberto.
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Retorna as Filiais / Regioes de Descarga da Rota                      ³
			//³ Elementos contidos por dimensao:                                      ³
			//³ 1. Regiao Origem da Rota                                              ³
			//³ 2. Regioes de Descarga da Rota                                        ³
			//³ 3. Filiais de Descarga da Rota                                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
			aFilDCA := TmsRegDca( DTQ->DTQ_ROTA,,,.F.)
			
			DA8->( DbSetOrder( 1 ) ) //DA8_FILIAL+DA8_COD
			DC5->( DbSetOrder( 1 ) ) //DC5_FILIAL+DC5_SERVIC+DC5_ORDEM
			DC6->( DbSetOrder( 1 ) ) //DC6_FILIAL+DC6_TAREFA+DC6_ORDEM
			
			If DA8->( MsSeek( xFilial( 'DA8' ) + DTQ->DTQ_ROTA,.F. ) )
				If	DC5->( MsSeek( cSeekDC5 := xFilial('DC5') + DA8->DA8_SERVIC, .F.) )
					While DC5->( !Eof() .And. (DC5_FILIAL + DC5_SERVIC == cSeekDC5) )
						DC6->( MsSeek( xFilial("DC6") + DC5->DC5_TAREFA, .F.) )
						While DC6->( !Eof() .And. DC6->DC6_TAREFA == DC5->DC5_TAREFA )
							If lTM310FFL
								lAddServic := ExecBlock("TM310FFL",.F.,.F.,{ DC6->DC6_FILATI, DC6->DC6_ATIVID })
								If ValType(lAddServic) != 'L'
									lAddServic := .T.
								EndIf	 
								If lAddServic
									Aadd(aServic, {DC5->DC5_SERVIC, DC5->DC5_TAREFA, DC6->DC6_ATIVID, DC6->DC6_DURAC, DC6->DC6_FILATI })
								EndIf 
							Else
							Aadd(aServic, {DC5->DC5_SERVIC, DC5->DC5_TAREFA, DC6->DC6_ATIVID, DC6->DC6_DURAC, DC6->DC6_FILATI })
							EndIf   
							DC6->(dbSkip())
						EndDo
						DC5->(dbSkip())
					EndDo
				Else
					Help(' ', 1, 'TMSA31002',,STR0008 + DA8->DA8_SERVIC,5,11)		//-- Servico nao encontrado (DC5). //'Servico : '
					lContinua := .F.
				EndIf
			Else
				Help(' ', 1, 'TMSA31003',,STR0009 + DTQ->DTQ_ROTA,5,11)		//-- Rota nao encontrada (DA8). //'Rota : '
				lContinua := .F.
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Nao efetuar fechamento se foi informado veiculo generico para a viagem.  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lContinua
				If !Empty(cVeiGen)  
					cQuery := "" 
					cQuery := " SELECT DTR_FILORI,DTR_VIAGEM "
					cQuery += " 	FROM " + RetSqlName("DTR") + " DTR "
					cQuery += " WHERE	DTR_FILIAL = '" + xFilial("DTR") + "' "
					cQuery += " 		AND DTR_FILORI = '"+DTQ->DTQ_FILORI +"' "
					cQuery += " 		AND DTR_VIAGEM = '"+DTQ->DTQ_VIAGEM +"' "
					cQuery += " 		AND DTR.D_E_L_E_T_ = ' ' "
					cQuery += " 		AND ( DTR_CODVEI = '"+cVeiGen+"' "
					cQuery += " 		   OR DTR_CODRB1 = '"+cVeiGen+"' "
					cQuery += " 		   OR DTR_CODRB2 = '"+cVeiGen+"') "
					cQuery := ChangeQuery(cQuery)
					
					cAliasNew := GetNextAlias()
					DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasNew,.T.,.T.)
					
					dbSelectArea( cAliasNew )
					( cAliasNew )->( dbGoTop() )
					
					If ( cAliasNew )->( !Eof() )
						Help("", 1, "TMSA31017") //"Nao e permitido efetuar fechamento da viagem com veiculo generico"
						lContinua := .F.
					EndIf
					( cAliasNew )->( dbCloseArea() )
				EndIf
			EndIf
			
			
			If lContinua  
				DUP->(dbSetOrder(2)) //DUP_FILIAL+DUP_FILORI+DUP_VIAGEM+DUP_CODMOT
				If !Empty(cMotGen) .And. DUP->(MsSeek(xFilial('DUP') + DTQ->DTQ_FILORI + DTQ->DTQ_VIAGEM + cMotGen))
					Help("", 1, "TMSA31018") //"Nao e permitido efetuar fechamento da viagem com motorista generico"
					lContinua := .F.
				EndIf
			EndIf		
			
			If lContinua
				For nA := 1 To Len( aFilDCA )
			
					lAtivSai	:= .T.	//-- Atividade de Saida
					lAtivChg	:= .T.	//-- Atividade de Chegada
					lAtivOk	:= .T.
					lAtivOk1 := .T.			
					lAtivOk2 := .T.						
					lAtivDca	:= .T.	//-- Atividade de Descarregamento
					lAtivRta	:= .T.	//-- Atividade de Retorno de Aeroporto
					lAtivRtp	:= .T.	//-- Atividade de Retorno de Porto
		         
					If !lTM310FFL .Or. ExecBlock("TM310FFL",.f.,.f.,{aFilDCA[nA,3],""})
						If nA == 1
							lAtivSai := Ascan( aServic, { | x | x[3] + x[5] == cAtivSai + aFilDCA[nA,3] }) > 0
							lAtivRta := Ascan( aServic, { | x | x[3] + x[5] == cAtivRta + aFilDCA[nA,3] }) > 0
							lAtivRtp := Ascan( aServic, { | x | x[3] + x[5] == cAtivRtp + aFilDCA[nA,3] }) > 0			
							If nA == Len( aFilDCA )
								lAtivChg := Ascan( aServic, { | x | x[3] + x[5] == cAtivChg + aFilDCA[nA,3] }) > 0
								lAtivDca := Ascan( aServic, { | x | x[3] + x[5] == cAtivDca + aFilDCA[nA,3] }) > 0
							EndIf				
						ElseIf nA == Len( aFilDCA )
							lAtivChg := Ascan( aServic, { | x | x[3] + x[5] == cAtivChg + aFilDCA[nA,3] }) > 0
							lAtivOk  := Ascan( aServic, { | x | x[3] + x[5] == cAtivSai + aFilDCA[nA,3] }) == 0 
							lAtivOk1 := Ascan( aServic, { | x | x[3] + x[5] == cAtivRta + aFilDCA[nA,3] }) == 0				 
							lAtivOk2 := Ascan( aServic, { | x | x[3] + x[5] == cAtivRtp + aFilDCA[nA,3] }) == 0				 				                                                                                              				
							lAtivDca := Ascan( aServic, { | x | x[3] + x[5] == cAtivDca + aFilDCA[nA,3] }) > 0
						Else
							lAtivChg := Ascan( aServic, { | x | x[3] + x[5] == cAtivChg + aFilDCA[nA,3] }) > 0
							lAtivSai := Ascan( aServic, { | x | x[3] + x[5] == cAtivSai + aFilDCA[nA,3] }) > 0
							lAtivOk1 := Ascan( aServic, { | x | x[3] + x[5] == cAtivRta + aFilDCA[nA,3] }) == 0				
							lAtivOk2 := Ascan( aServic, { | x | x[3] + x[5] == cAtivRtp + aFilDCA[nA,3] }) == 0								
							lAtivDca := Ascan( aServic, { | x | x[3] + x[5] == cAtivDca + aFilDCA[nA,3] }) > 0
						EndIf	
					EndIf
			
					If !lAtivSai
						AAdd( aMsgErr, { STR0027 + aFilDCA[nA,3], , "DLGA080()"}) //"Nao foi encontrada atividade de saida para filial : "
					EndIf			
					If !lAtivChg
						AAdd( aMsgErr, { STR0028 + aFilDCA[nA,3], , "DLGA080()"}) //"Nao foi encontrada atividade de chegada para filial : "
					EndIf			
					If !lAtivOk
						AAdd( aMsgErr, { STR0029 + aFilDCA[nA,3], , "DLGA080()"}) //"Nao deve existir atividade de saida para filial : "
					EndIf			
		
					If	DTQ->DTQ_SERTMS == StrZero(2,Len(DTQ->DTQ_SERTMS))
						If	DTQ->DTQ_TIPTRA == StrZero(2,Len(DTQ->DTQ_TIPTRA)) // Aereo
							If	!lAtivRta
								AAdd( aMsgErr, { STR0030 + aFilDCA[nA,3], , "DLGA080()"}) //"Nao foi encontrada atividade de retorno do aeroporto para filial : "
							EndIf
											                      
							If !lAtivOk1
								AAdd( aMsgErr, { STR0031 + aFilDCA[nA,3], , "DLGA080()"}) //"Nao deve existir atividade de retorno de aeroporto para filial : "
							EndIf			
											                      
							If !lAtivOk2
								AAdd( aMsgErr, { STR0032 + aFilDCA[nA,3], , "DLGA080()"}) //"Nao deve existir atividade de retorno de porto para filial : "
							EndIf			
											
						ElseIf DTQ->DTQ_TIPTRA == StrZero(3,Len(DTQ->DTQ_TIPTRA)) // Fluvial
							If	!lAtivRtp
								AAdd( aMsgErr, { STR0033 + aFilDCA[nA,3], , "DLGA080()"}) //"Nao foi encontrada atividade de retorno do porto para filial : "
							EndIf

						Else				
							If !lAtivDca .And. DTQ->DTQ_TIPVIA <> STRZERO(2,Len(DTQ->DTQ_TIPVIA)) //So validar se nao for viagem vazia
								AAdd( aMsgErr, { STR0026 + aFilDCA[nA,3], , "DLGA080()"}) //"Nao foi encontrada atividade de descarregamento para filial : "
							EndIf								
						EndIf
					EndIf

				Next nA
				
				/* Essa validacao nao permite que seja informada atividades para filiais que nao pertencem a rota utilizada. */
				For nC := 1 To Len( aServic )
					Do Case
						Case aServic[ nC, 3 ] == cAtivSai .And. Ascan( aFilDca, { | X | X[ 3 ] == aServic[ nC, 5 ] } ) == 0
							AAdd( aMsgErr, { STR0029 + aServic[ nC, 5 ],, "DLGA080()"}) //"Nao deve existir atividade de saida para filial : "
						Case aServic[ nC, 3 ] == cAtivChg .And. Ascan( aFilDca, { | X | X[ 3 ] == aServic[ nC, 5 ] } ) == 0
							AAdd( aMsgErr, { STR0025 + aServic[ nC, 5 ],, "DLGA080()"}) //"Nao deve existir atividade de chegada para filial : "
						Case aServic[ nC, 3 ] == cAtivDca .And. Ascan( aFilDca, { | X | X[ 3 ] == aServic[ nC, 5 ] } ) == 0
							AAdd( aMsgErr, { STR0024 + aServic[ nC, 5 ],, "DLGA080()"}) //"Nao deve existir atividade de descarregamento para filial : "
						Case aServic[ nC, 3 ] == cAtivRta .And. Ascan( aFilDca, { | X | X[ 3 ] == aServic[ nC, 5 ] } ) == 0
							AAdd( aMsgErr, { STR0031 + aServic[ nC, 5 ],, "DLGA080()"}) //"Nao deve existir atividade de retorno de aeroporto para filial : "
						Case aServic[ nC, 3 ] == cAtivRtp .And. Ascan( aFilDca, { | X | X[ 3 ] == aServic[ nC, 5 ] } ) == 0
							AAdd( aMsgErr, { STR0032 + aServic[ nC, 5 ],, "DLGA080()"}) //"Nao deve existir atividade de retorno de porto para filial : "
					End Case				
				Next nC
			EndIf		
		EndIf	
	
		If !Empty( aMsgErr )
			If lFecAuto
				For nCnt := 1 To Len(aMsgErr)
					AutoGrLog(aMsgErr[nCnt,1])
				Next nCnt
			Else
				TmsMsgErr( aMsgErr )
			EndIf
	
			lContinua := .F.
		EndIf
		
		If lContinua
			//-- Executa Chek List da Viagem RRE
			If lTabRRE .And. "3" $ cMV_TMSRRE 
				aAreas:= GetArea()
				lContinua:= TMA310RRE(DTQ->DTQ_FILORI, DTQ->DTQ_VIAGEM, lFecAuto)
				RestArea(aAreas)
			EndIf
		
		EndIf
		
		If lContinua
			
			//-- Executa ponto de entrada antes de efetuar a atualizacao dos dados
			If	lTma310Grv
				lContinua := ExecBlock('TMA310GRV',.F.,.F.,{3, DTQ->DTQ_FILORI, DTQ->DTQ_VIAGEM,lFecAuto} )
				If ValType(lContinua) <> "L"
					lContinua := .T.		
				EndIf       
			EndIf
			                 	                 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³REALIZA A INTEGRACAO COM OPERADORAS DE FROTA³
			//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
			//³Regras p/operadora REPOM:DTR_CODOPE="01"    ³
			//³Quando o controle de veiculos NAO estiver   ³
			//³ativo, a abertura do controle de viagem com ³
			//³a Operadora de Frotas ira ocorrer no momento³
			//³do apontamento da Operacao de Saida de via_ ³
			//³gem. Quando o controle de veiculos estiver  ³
			//³ativo, a abertura do controle de viagem sera³
			//³realizada atraves do fechamento da viagem.  ³
			//³ 										   ³				
			//³ 										   ³		
			//³Regras p/operadora PAMCARD:DTR_CODOPE="02"  ³
			//³No Fechamento da viagem ocorrera a inclusao ³
			//³da viagem no sistema Pamcard com parcela(s) ³
			//³pendente(s) para veiculos Frota Propria. No ³
			//³apontamento da Operacao de Saida da viagem  ³
			//³a parcela sera liberada.                    ³
			//³No Fechamento da viagem ocorrera a inclusao ³
			//³do Contrato de Frete no sistema Pamcard     ³
			//³com parcela(s) pendente(s) para veiculos    ³
			//³Terceiros ou Agregados. No apontamento da   ³
			//³Operacao de Saida da viagem(qdo tem adto) ou³
			//³na geracao do contrato do carreteiro(qdo nao³   				               ³
			//³tem adiantamento) a parcela sera liberada.  ³		
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DTR->(DbSetOrder(1))
			If DTR->(MsSeek(xFilial('DTR')+ DTQ->DTQ_FILORI + DTQ->DTQ_VIAGEM)) .And. !Empty(DTR->DTR_CODOPE) 
				If (lContinua .And. DTR->DTR_CODOPE == "01" .And. lContVei .And. lTMSOPdg) .Or. (lContinua .And. DTR->DTR_CODOPE == "02" .And. lTMSOPdg)
					lFrotaProp := Posicione('DA3',1,xFilial('DA3')+DTR->DTR_CODVEI,'DA3_FROVEI') == '1'
					If (DTR->DTR_CODOPE == "01" .And. lFrotaProp) .Or. DTR->DTR_CODOPE == "02"
						If lFecAuto
							lContinua := TMA310Oper( DTR->DTR_CODOPE, DTQ->DTQ_FILORI, DTQ->DTQ_VIAGEM, @aMsgErr, nOpcx, DTR->DTR_CODVEI, .T. )
						Else
							CursorWait()
							MsgRun( STR0034,; //-- 'Realizando comunicacao com a Operadora...'
									STR0035,; //-- 'Aguarde...'
									{|| lContinua := TMA310Oper( DTR->DTR_CODOPE, DTQ->DTQ_FILORI, DTQ->DTQ_VIAGEM, @aMsgErr, nOpcx, DTR->DTR_CODVEI, .T. )} )
							CursorArrow() 
						EndIf
					EndIf
				EndIf
			EndIf
	
			If !lContinua
				If !Empty( aMsgErr )
					If lFecAuto
						For nCnt := 1 To Len(aMsgErr)
							AutoGrLog(aMsgErr[nCnt,1])
						Next nCnt
					Else					
						TmsMsgErr( aMsgErr )
					EndIf	
				EndIf
			Else
				Begin Transaction	
				
				//-- Nao baixar estoque de entrega aerea, pq a mercadoria esta no aeroporto e nao no estoque da filial
				If	! ( DTQ->DTQ_SERTMS == StrZero(3,Len(DTQ->DTQ_SERTMS)) .And. DTQ->DTQ_TIPTRA == StrZero(2,Len(DTQ->DTQ_TIPTRA)) )
					lRet := TMSBxEstoq( DTQ->DTQ_FILORI, DTQ->DTQ_VIAGEM ) // Baixa Estoque
				EndIf
				
				If lRet
					If	DTQ->DTQ_STATUS == StrZero(1,Len(DTQ->DTQ_STATUS)) //Em Aberto
						dDataPre := dDatFec
						cHoraPre := Transform(cHorFec,"@R 99:99")
	
						For nB := 1 To Len( aServic )
							//-- Calcula a data e hora prevista
							SomaDiaHor( @dDataPre, @cHoraPre, HoraToInt( aServic[nB, 4], 3 ) )
							nSequen += 30
	
							aCab := {}										
							Aadd( aCab, { 'DTW_FILORI'	, DTQ->DTQ_FILORI	, Nil } )
							Aadd( aCab, { 'DTW_VIAGEM'	, DTQ->DTQ_VIAGEM	, Nil } )
							Aadd( aCab, { 'DTW_SEQUEN'	, StrZero(nSequen, Len(DTW->DTW_SEQUEN) ), Nil } )
							Aadd( aCab, { 'DTW_DATPRE'	, dDataPre			, Nil } )
							Aadd( aCab, { 'DTW_HORPRE'	, StrTran(Left(cHoraPre,5),':',''), Nil } )
							Aadd( aCab, { 'DTW_DATREA'	, Ctod('')			, Nil } )
							Aadd( aCab, { 'DTW_HORREA'	, ''					, Nil } )
							Aadd( aCab, { 'DTW_SERVIC'	, aServic[nB, 1]	, Nil } )
							Aadd( aCab, { 'DTW_TAREFA'	, aServic[nB, 2]	, Nil } )
							Aadd( aCab, { 'DTW_ATIVID'	, aServic[nB, 3]	, Nil } )
							Aadd( aCab, { 'DTW_FILATI'	, aServic[nB, 5]	, Nil } )
							Aadd( aCab, { 'DTW_SERTMS'	, DTQ->DTQ_SERTMS	, Nil } )
							Aadd( aCab, { 'DTW_TIPTRA'	, DTQ->DTQ_TIPTRA	, Nil } )
							Aadd( aCab, { 'DTW_STATUS'	, StrZero(1,Len(DTW->DTW_STATUS))	, Nil } )
							Aadd( aCab, { 'DTW_TIPOPE'	, StrZero(2,Len(DTW->DTW_STATUS))	, Nil } ) // Tipo de Operacao == "Transporte"
											
							lRet := TMSCriaDTW( aCab )
							
	                  //-- Executa Ponto de Entrada apos a geracao de cada DTW.
	                  If lRet .And. lTMA310DTW
	                 		lRet := ExecBlock('TMA310DTW',.F.,.F.,{3, DTQ->DTQ_FILORI, DTQ->DTQ_VIAGEM,lFecAuto} )
	
								If ValType(lRet) <> "L"
									lRet := .T.		
								EndIf       					                  
							EndIf
						Next nB
					EndIf
					
					If lRet
						// Este lock foi colocado porque o comando 'End Transaction' executa internamente um MsUnlockAll.
						// A rotina de reentrega executa o TMSA170 automaticamente, a qual executa um 'End Transaction'.
						// Como nem todos os documentos do DUD podem gerar armazenagem, foi conversado com a tecnologia,
						//    a qual informou que se um registro estiver travado, e for executado um Reclock, este ultimo
						//    nao tera efeito.
						RecLock('DTQ',.F.)
						If DTQ->DTQ_STATUS == StrZero(1,Len(DTQ->DTQ_STATUS)) // Em Aberto
							DTQ->DTQ_DATFEC := dDatFec
							DTQ->DTQ_HORFEC := cHorFec
						EndIf			
	
						DTQ->DTQ_STATUS := StrZero(5,Len(DTQ->DTQ_STATUS)) // Fechada
						DTQ->(MsUnLock())
					EndIf			
				EndIf
				
				// Verifica se Controla Diaria do motorista
				dbSelectArea("DUP")
				If DUP->(FieldPos("DUP_PAGDIA")) > 0	.And. AliasInDic('DYS') .AND. FindFunction("A310BusDia")
					// Busca a configuração da Diaria, atraves da Rota
					cCodDia := A310BusDia(DTQ->DTQ_ROTA,DTQ->DTQ_TIPVIA)
					
					// Busca Parametrização de Diaria
					If FindFunction("TMSAB30PARM")
						nRecPar := TMSAB30PARM()			
					EndIf
					
					DUP->( dbSetOrder(1) )
					
					// Busca os Motoristas da Viagem
					If DUP->( dbSeek(FWxFilial("DUP")+DTQ->DTQ_FILORI+ DTQ->DTQ_VIAGEM) ) .AND. !Empty(cCodDia)
					
						While  DUP->( ! EOF() .AND.	DUP_FILIAL == FWxFilial("DUP") .AND.;
									  DUP_FILORI == DTQ->DTQ_FILORI .AND.;
									  DUP_VIAGEM == DTQ->DTQ_VIAGEM )
							  
							If  DUP->DUP_PAGDIA == "1"
							 
								If !Empty(nRecPar)
									aItensDia := {}
										
									// Insere os itens no controle de diarias	  
									cCodCtrDia := A310IncDia(DTQ->DTQ_FILORI,DTQ->DTQ_VIAGEM,DUP->DUP_CODMOT,cCodDia,DUP->DUP_ITEDTR)
									If 	!Empty(cCodCtrDia)
										
										dbSelectArea("DYV")
										DYV->( dbSetOrder(1) )
										
										dbSelectArea("DYX")
										DYX->( dbSetOrder(1) )
										
										// Busca os itens Inseridos no controle de diarias
										If DYV->( dbSeek(FWxFilial("DYV")+cCodCtrDia ) )
											If DYX->( dbSeek(FWxFilial("DYX")+ cCodCtrDia) )
												
												
												While DYX->( ! EOF().AND. DYX_IDCDIA == cCodCtrDia  )
													
													If	DYX->DYX_ORIGEM == "2" .AND. DYX->DYX_STATUS == "1"
														AADD(aItensDia,{DYX->DYX_IDCDIA,DYX->DYX_ITEM})
													EndIf
													
													DYX->( dbSkip() )
												EndDo
												
												// Aprova os itens do controle de diarias
												If FindFunction("TMSAB30API")
													TMSAB30API(nRecPar,aItensDia,.T.)
												EndIf
											EndIf
										EndIf
							
									Else
										DisarmTransaction() 
										Break
										lContinua := .F.
									EndIf
								Else
									Help('', 1,"HELP",, STR0053,1)//"Não possui uma parametrização Vigente."
									DisarmTransaction() 
									Break
									lContinua := .F.
								EndIf	
							EndIf
								
							DUP->(dbSkip())
						EndDo
					EndIf
				EndIf				
				End Transaction
			EndIf
		EndIf
		
		
		If lContinua .And. lRet
		
			DTR->(DbSetOrder(1))
			If DTR->(MsSeek(xFilial("DTR")+DTQ->DTQ_FILORI+DTQ->DTQ_VIAGEM))
		
				//-- Verifica se existe Viagem Interligada "Em Transito"
				If !Empty(DTR->DTR_FILVGE) .And. !Empty(DTR->DTR_NUMVGE)
		
					aOldAreaDTQ := DTQ->(GetArea())
	
					If !lFecAuto
						EndFilBrw("DTQ",aIndex)
					EndIf
	
					DTQ->(DbSetOrder(2))
	
					If DTQ->(MsSeek(xFilial("DTQ")+DTR->DTR_FILVGE+DTR->DTR_NUMVGE))
		
				 		If DTQ->DTQ_STATUS == StrZero(2,Len(DTQ->DTQ_STATUS)) // Em Transito.
							RestArea( aOldAreaDTQ )
		
							//-- Atualizacao dos pesos no registro de entradas/saidas.
							DUV->(DbSetOrder(4))
							If DUV->(MsSeek(xFilial("DUV")+DTR->DTR_FILVGE+DTR->DTR_NUMVGE))
								aPesoVge:= TMSPesoVge(DTR->DTR_FILORI,DTR->DTR_VIAGEM)
								RecLock("DUV",.F.)
								DUV->DUV_PESO   := DUV->DUV_PESO   + aPesoVge[1]
								DUV->DUV_PESOM3 := DUV->DUV_PESOM3 + aPesoVge[2]
								DUV->DUV_PESOST := DUV->DUV_PESOST + aPesoVge[4]
								DUV->DUV_PES3ST := DUV->DUV_PES3ST + aPesoVge[5]
								MsUnlock()
							EndIf
		
							//-- Armazena Data/Hora das operacoes da viagem interligada.
							DTW->(DbSetOrder(4))
							If DTW->(MsSeek(xFilial("DTW") + DTR->DTR_FILVGE + DTR->DTR_NUMVGE + cAtivSai))
								dDatIni := DTW->DTW_DATINI
								cHorIni := DTW->DTW_HORINI
								dDatRea := DTW->DTW_DATREA
								cHorRea := DTW->DTW_HORREA
							EndIf
				
							// Atualiza a operacao de saida.
							If DTW->(MsSeek(xFilial("DTW") + DTR->DTR_FILORI + DTR->DTR_VIAGEM + cAtivSai + cFilAnt))
								TMSA350Grv(3, DTR->DTR_FILORI, DTR->DTR_VIAGEM, cAtivSai, dDatIni, cHorIni, dDatRea, cHorRea )
							EndIf
						EndIf
					EndIf
					
					If !lFecAuto
						CursorWait()
						bFiltraBrw := {|| FilBrowse("DTQ",@aIndex,@cFiltro) }
						Eval(bFiltraBrw)
						CursorArrow()		
					EndIf
	
				EndIf
	
			EndIf
					//-- Executa ponto de entrada depois de efetuar a atualizacao dos dados
			If	lTma310GER
				ExecBlock('TMA310GER',.F.,.F.,{3, DTQ->DTQ_FILORI, DTQ->DTQ_VIAGEM,lFecAuto} )
			EndIf
						
			If lIntOpt
				TMSOPTCH(3,DTQ->DTQ_FILORI, DTQ->DTQ_VIAGEM)
			EndIf
						
			
			
			
		EndIf
		DTQ->( MsUnLock() ) 	
	Else
		Help( ' ', 1, IIf(nOpcx == 3,"TMSA31019","TMSA31020")) //"O Fechamento(nOpcx == 3) / Estorno do Fechamento(nOpcx <> 3 desta viagem esta sendo efetuado por outro usuario"
	EndIf
EndIf     

RestArea( aAreaDTR )
RestArea( aAreaDUV )
RestArea( aAreaDT5 )
RestArea( aAreaDT6 )
RestArea( aAreaDC6 )
RestArea( aAreaDC5 )
RestArea( aAreaDA8 )
RestArea( aAreaDA3 )
RestArea( aAreaAnt )

If !Empty(aDocImp)
	If lFecAuto
		For nCnt := 1 To Len(aDocImp)
			AutoGrLog(aDocImp[nCnt,1])
		Next nCnt
	Else
		TmsMsgErr(aDocImp)
	EndIf
EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA310Vge³ Autor ³ Antonio C Ferreira    ³ Data ³06.06.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Visualiza a viagem                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA310Vge()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nil                                                        ³±±    
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA310Vge()

Local   aAreaDTQ := DTQ->( GetArea() )
Private INCLUI   := .F.

TmsVisViag(DTQ->DTQ_FILORI,DTQ->DTQ_VIAGEM,DTQ->DTQ_SERTMS,DTQ->DTQ_TIPTRA)
						
RestArea( aAreaDTQ )

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuD310  ³ Autor ³ Marco Bianchi         ³ Data ³01/09/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³    1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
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

Function MenuD310()

Private aRotina	:= {	{ STR0002 ,'TMSXPesqui',0,1,0,.F.},;	//'Pesquisar'
						{ STR0003 ,'TMSA310Vge',0,2,0,NIL},; 	//'Visualizar'
						{ STR0004 ,'TMSA310Mnt',0,3,0,NIL},; 	//'Fechar'
						{ STR0010 ,'TMSA310Mnt',0,5,0,NIL},; 	//'Estornar'
						{ STR0015 ,'TMSA140Fbr',0,1,0,NIL},; 	//'Status'
						{ STR0005 ,'TMSA140Leg',0,6,0,.F.} } 	//'Legenda'


If ExistBlock("TMA310MNU")
	ExecBlock("TMA310MNU",.F.,.F.)
EndIf

Return(aRotina)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMA310Oper³ Autor ³ Vitor Raspa           ³ Data ³ 15.Nov.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Gera a Viagem na Operadora de Frotas, quando veiculo proprio³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³lRet := TMA310Oper(cExpC1, cExpC2, cExpC3, @aExpA1, nExpN1) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cExpC1 - Codigo da Operadora de Frotas                      ³±±
±±³          ³cExpC2 - Filial de Origem                                   ³±±
±±³          ³cExpC3 - Numero da Viagem                                   ³±±
±±³          ³aExpA1 - Array com as Mensagens de Erro (Por Referencia)    ³±±
±±³          ³nExpN1 - Opcao Selecionada (3-Fechamento / 5-Estorno)       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico - .T. indica sucesso no processamento do metodo      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMA310Oper( cCodOpe, cFilOri, cViagem, aMsgErr, nOpcx, cCodVei, lFechto )
Local lRet       := .F.
Local nPeso      := 0
Local cXML       := ''
Local cXmlNew    := ''
Local nAux       := 0
Local cAtivPsg   := GetMv( 'MV_ATIVPSG',, '' )
Local cPrcTra    := ''
Local nKmIni     := 0
Local lTMSXML    := GetMV( 'MV_TMSXML',, .F. )
Local lContVei   := GetMV( 'MV_CONTVEI',,.T.) // Verifica se o sistema Controla Motoristas / Veiculos
Local nDocsOpe   := GetMV( 'MV_DOCSOPE',,999999) //-- Qtde. de Documentos que devem compor o XML de envio para a Operadora
Local nCount     := 0
Local cFroVei    := ''
Local cRoteir    := ''
Local cPercur    := ''
Local aAreaSIX   := SIX->(GetArea())
Local nQtdEixo   := 0 // Qtde de Eixos por Veiculo + Reboque
                                          
Local oObj
Local oXML
Local cError     := ''
Local cWarning   := ''
Local aMovtos    := {}
Local aPassagens := {} 
Local aArea      := GetArea()                              
Local nRetPe     := 0            
Local nAdiFre    := 0
Local lTM310ODE  := ExistBlock('TM310ODE')
Local aRetCNPJ   := {}  //Retorna na Primeira posição o CNPJ da Unidade da Empresa Contratante dos servicos do sistema Pamcard, Se a unidade
	                    //da empresa que está utilizando o serviço for igual a unidade que contratou os servicos a Segunda e Terceira posicao
	                    //retornam em branco, se for diferente; a Segunda posicao retornara a informacao que o tipo do documento sera CNPJ e a
	                    //Terceira posição sera o CNPJ da empresa solicitante dos servicos. 
Local aConsCard  := {}	                    
Local lFrotaProp := .T.
Local lRetParLib := .T. //Verifica no sistema Pamcard se existe parcela a liberar para a viagem ou para o contrato.      
Local cCodMot    := ''
Local cIdOpe     := '' 
Local cCodBan    := ''
Local nTxAdBan   := 0
Local lPessoaJur := .F.
Local cQuery	 := ""
Local cAliasQry	 := ""
Local aAreaAux   

DEFAULT lFechto  := .F. //indica se a Rotina foi chamada no fechamento da Viagem = .T., ou chamada no apontamento da operacao de saida da Viagem = .F.     - //GILSON - PAMCARD

//-- Configura o tamanho do nome das Variaveis
SetVarNameLen( 255 )

DEG->(DbSetOrder(1))
If DEG->(MsSeek(xFilial('DEG')+cCodOpe))

	If cCodOpe == '01' //-- REPOM Tecnologia
		
		If nOpcx == 3 //-- Fechamento
			cXML += '<processo_transporte>'
			cXML += 	'<processo_cliente_codigo>' + cFilOri + cViagem + '</processo_cliente_codigo>'
			cXML += 	'<processo_cliente_filial_codigo_cliente>' + PadL(cFilOri, 3, '0') + '</processo_cliente_filial_codigo_cliente>'
			
			DEJ->(DbSetOrder(2))
			If DEJ->(MsSeek(xFilial('DEJ')+cCodOpe+DTQ->(DTQ_SERTMS + DTQ_TIPTRA)))
				cXML += 	'<operacao_codigo>' + DEJ->DEJ_OPERAC + '</operacao_codigo>'
			Else
				cXML += 	'<operacao_codigo></operacao_codigo>'			
			EndIf

			//-- Verifica a amarracao Rota X Roteiro/Percurso
			cFroVei := Posicione('DA3',1,xFilial('DA3') + cCodVei,'DA3_FROVEI')
			SIX->(DbSetOrder(1))
			If SIX->( MsSeek( 'DEK' + '3' ) )
				DEK->(DbSetOrder(3))
				If DEK->(MsSeek(xFilial('DEK')+DTQ->DTQ_ROTA+cFroVei+cCodOpe))
					cRoteir := AllTrim(DEK->DEK_ROTEIR)
					cPercur := AllTrim(DEK->DEK_CODPER)
				ElseIf DEK->( MsSeek(xFilial('DEK')+DTQ->DTQ_ROTA+'0'+cCodOpe) )
					cRoteir := AllTrim(DEK->DEK_ROTEIR)
					cPercur := AllTrim(DEK->DEK_CODPER)
				ElseIf DEK->( MsSeek(xFilial('DEK')+DTQ->DTQ_ROTA+' '+cCodOpe) )
					cRoteir := AllTrim(DEK->DEK_ROTEIR)
					cPercur := AllTrim(DEK->DEK_CODPER)
				EndIf
			Else
				DEK->(DbSetOrder(2))
				If DEK->( MsSeek(xFilial('DEK') + DTQ->DTQ_ROTA + cCodOpe) )
					cRoteir := AllTrim(DEK->DEK_ROTEIR)
					cPercur := AllTrim(DEK->DEK_CODPER)
				EndIf
			EndIf

			If !Empty(cRoteir) .And. !Empty(cPercur)
				cXML += 	'<roteiro_codigo>' + cRoteir + '</roteiro_codigo>'
				cXML += 	'<percurso_codigo>' + cPercur + '</percurso_codigo>'
			Else
				cXML += 	'<roteiro_codigo/>'
				cXML += 	'<percurso_codigo/>'
			EndIf
			cXML += 	'<roteiro_codigo_cliente/>'
			cXML += 	'<filial_codigo_cliente>' + PadL(cFilOri, 3, '0') + '</filial_codigo_cliente>'
		
			DTR->(DbSetOrder(1))
			If DTR->(MsSeek(xFilial('DTR') + cFilOri + cViagem))
				DUP->(DbSetOrder(1))
				If DUP->(MsSeek(xFilial('DUP')+cFilOri + cViagem))

					If DUP->( FieldPos('DUP_CONDUT') ) > 0
						WHILE DUP->(!EOF()) .And. xFilial('DUP')+DTR->DTR_FILORI+DTR->DTR_VIAGEM ==;
					    	  DUP->DUP_FILIAL+DUP->DUP_FILORI+DUP->DUP_VIAGEM
								If DUP->DUP_CONDUT == '1'
									Exit
								EndIf
							DUP->(DbSkip())
						EndDo		      
					EndIf
								
					DA4->(DbSetOrder(1))
					If DA4->(MsSeek(xFilial('DA4')+DUP->DUP_CODMOT))
						cXML += 	'<motorista>' + AllTrim(DA4->DA4_CGC) + '</motorista>'
						DA3->(DbSetOrder(1))
						If DA3->(MsSeek(xFilial('DA3')+DTR->DTR_CODVEI))
						   nQtdEixo += DA3->DA3_QTDEIX
							cXML += 	'<veiculo>' + AllTrim(DA3->DA3_PLACA) + '</veiculo>'
							cXML += 	'<rastreador_tipo>' + IIF( DA3->DA3_CODRAS <> '3', '0', '1') + '</rastreador_tipo>'
							cXML += 	'<rastreador_codigo>'+ AllTrim(DA3->DA3_CODRAS)	+ '</rastreador_codigo>'
							If !Empty(DTR->DTR_CODRB1)
								//-- Posiciona no Cadastro de Veiculos (Reboque)
								DA3->(DbSetOrder(1))
								DA3->(MsSeek(xFilial('DA3')+DTR->DTR_CODRB1))
								nQtdEixo += DA3->DA3_QTDEIX
								cXML += 	'<carreta>' + DA3->DA3_PLACA + '</carreta>'
							Else
								cXML += 	'<carreta/>'
							EndIf
							cXML += 	'<cartao>' + AllTrim(DUP->DUP_IDOPE) + '</cartao>'
							cXML += 	'<produto_codigo>1</produto_codigo>'
							cXML += 	'<observacao>' + AllTrim(Left(MSMM( DTQ->DTQ_CODOBS ),400)) + '</observacao>'
							cXML += 	'<data_saida_efetiva>' + SubStr(DtoS(dDataBase),7,2) + '/' + SubStr(DtoS(dDataBase),5,2) + '/' + SubStr(DtoS(dDataBase),1,4) + '</data_saida_efetiva>'
							cXML += 	'<eixos_suspensos_ida>' + AllTrim(Str(nQtdEixo - DTR->DTR_QTDEIX)) + '</eixos_suspensos_ida>'
							If DTR->(FieldPos('DTR_QTEIXV')) > 0
								cXML += 	'<eixos_suspensos_volta>' + AllTrim(Str(nQtdEixo - DTR->DTR_QTEIXV)) + '</eixos_suspensos_volta>'
							Else
								cXML += 	'<eixos_suspensos_volta>' + AllTrim(Str(nQtdEixo - DTR->DTR_QTDEIX)) + '</eixos_suspensos_volta>'
							EndIf
						EndIf
					EndIf
    	    	EndIf

				cXML += 	'<documentos>'
				DUD->(DbSetOrder(2))
				If DUD->(MsSeek(xFilial('DUD')+ cFilOri + cViagem))
					While DUD->(DUD_FILIAL+DUD_FILORI+DUD_VIAGEM) == xFilial('DTR')+DTR->(DTR_FILORI+DTR_VIAGEM)
						If nCount < nDocsOpe
							cXML += 		'<documento>'
							cXML += 			'<documento_codigo>' + AllTrim(DUD->DUD_DOC) + '</documento_codigo>'
							cXML += 			'<serie>' +AllTrim(DUD->DUD_SERIE) + '</serie>'
							cXML += 			'<filial_codigo_cliente>' + PadL(Trim(DUD->DUD_FILORI),3,'0') + '</filial_codigo_cliente>'
							cXML += 		'</documento>'
							DT6->(DbSetOrder(1)) //--DT6_FILIAL+DT6_FILDOC+DT6_DOC+DT6_SERIE
							If DT6->(MsSeek(xFilial('DT6') + DUD->(DUD_FILDOC+DUD_DOC+DUD_SERIE)))
								nPeso := nPeso + DT6->DT6_PESO
							EndIf
						EndIf
						DUD->(DbSkip())
						nCount++
					EndDo
				EndIf
				cXML += 	'</documentos>'

				cXML += 	'<peso>' + AllTrim(Str(nPeso,10,2)) + '</peso>'
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se o controle de veiculos estiver ativo, sera utilizada a funcao      ³
				//³ TMSOdoSai para obter a ultima quilometragem de entrada do veiculo e   ³
				//³ se o controle de veiculos NAO estiver ativo, sera utilizada a funcao  ³
				//³ TMSOdoEnt para obter a quilometragem atual de saida do veiculo.       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			    
			    If !lContVei
					//Forcamos o commit neste ponto da rotina pois como estamos em uma transacao, em alguns
					//casos este select nao lia todos as informacoes o que causava divergencia nos valores,
					//como este comando apenas forca um Flush, nao grava informacoes no banco a nao ser
					//quando a transacao e efetivada (End Transaction), nao tem nenhum problema utilizar este comando
					//no meio de uma transacao, caso a transacao seja abortada os dados nao serao gravados.
					DUV->(dbCommit())

					//-- Obtem a quilometragem de Entrada
					If lTM310ODE
						nRetPE := ExecBlock( "TM310ODE", .F., .F.,{cFilOri,cViagem,DTR->DTR_CODVEI})
						If ValType(nRetPE)=="N" 
							nKmIni:=nRetPE
						EndIf
					Else
						TMSVOdoEnt(DTR->DTR_CODVEI,,0,.F.,@nKmIni)
					EndIf					

				Else

					//-- Obtem a quilometragem de Saida
					If lTM310ODE
						nRetPE := ExecBlock( "TM310ODE", .F., .F.,{cFilOri,cViagem,DTR->DTR_CODVEI})
						If ValType(nRetPE)=="N" 
							nKmIni:=nRetPE
						EndIf					
					Else
						TMSVOdoSai(DTR->DTR_CODVEI,,0,.F.,@nKmIni)
					EndIf

				EndIf
			
				cXML += 	'<km_inicial>'+ AllTrim( Str( nKmIni ) ) +'</km_inicial>'
				cXML += 	'<movimentos/>'
				cXML += '</processo_transporte>'
			EndIf

		ElseIf nOpcx == 5 //-- Estorno
		
			DTR->(DbSetOrder(1))
			If DTR->(MsSeek(xFilial('DTR') + cFilOri + cViagem))
				cXML += '<processo_transporte>'
				cXML += 	'<processo_transporte_codigo>' + AllTrim(DTR->DTR_PRCTRA) + '</processo_transporte_codigo>'
				cXML += 	'<processo_cliente_codigo>' + cFilOri + cViagem + '</processo_cliente_codigo>'
				cXML += 	'<processo_cliente_filial_codigo_cliente>' + PadL(cFilOri, 3, '0') + '</processo_cliente_filial_codigo_cliente>'
				cXML += '</processo_transporte>'
			EndIf

		EndIf  		
		
		If lTM310XML   	
			cXmlNew := Execblock("TM310XML",.F.,.F.,{cXML})
			If ValType( cXmlNew ) == 'C'
				cXML := cXmlNew
			EndIf			 	           
		EndIf

		cXML := TMSNoAcento( cXML )
		
		//-- Gera XML em Disco
		If lTMSXML
			If nOpcx == 3
				TMSLogXML( cXML, 'EmiteControleViagem.XML' )
			Else
				TMSLogXML( cXML, 'CancelaControleViagem.XML' )
			EndIf
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ACIONA O WEBSERVICE PARA CONTROLE DE VIAGEM³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oObj := WSIntegracao():New()
		oObj:cStrCliente           := AllTrim(DEG->DEG_IDOPE)
		oObj:cStrAssinaturaDigital := AllTrim(DEG->DEG_CODACE)
		oObj:cStrXMLIn             := cXML
		oObj:_URL                  := DEG->DEG_URLWS //-- Seta a URL conforme cadastro da Operadora

		If nOpcx == 3
			If oObj:EmiteControleViagem()
				If oObj:lEmiteControleViagemResult
				
					lRet := .T.

					//-- Gera Log referente a transacao
					TMSGerLog( cCodOpe, 'CV', 'E', xFilial('DTQ') + cViagem, 'DTQ', '0' )

					//-- Remove acentos e caracteres especiais
					oObj:cStrXMLOut := TMSNoAcento( oObj:cStrXMLOut )

					//-- Gera XML em Disco
					If lTMSXML
						TMSLogXML( oObj:cStrXMLOut, 'EmiteControleViagemResult.XML' )
					EndIf

					//-- Coverte em Objeto o XML de retorno enviado pela Operadora
					oXML := XMLParser( oObj:cStrXMLOut, '_', @cError, @cWarning )

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Dados da Movimentacao de Valores                      ³
					//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
					//³ [01]     - Dados da Movimentacao de Valores           ³
					//³ [01][01] - Numero do Contrato                         ³
					//³ [01][02] - Numero do Processo de Transp. (Operadora)  ³
					//³ [01][03] - Codigo do Movimento                        ³
					//³ [01][04] - Valor do Movimento                         ³
					//³ [01][05] - Tipo do Movimento (Debito/Credito/Pedagio) ³
					//³ [01][06] - Operacao (0=Inclusao/1=Exclusao)           ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If XMLChildCount( oXML:_Processo_Transporte:_Movimentos ) > 0
						If ValType ( oXML:_Processo_Transporte:_Movimentos ) == 'A'
							For nAux := 1 To Len(oXML:_Processo_Transporte:_Movimentos:_Movimento)
								AAdd(aMovtos, {	oXML:_Processo_Transporte:_Processo_Cliente_Codigo:Text,;
												oXML:_Processo_Transporte:_Processo_Transporte_Codigo:Text,;
												oXML:_Processo_Transporte:_Movimentos:_Movimento[nAux]:_Movimento_Codigo_Cliente:Text,;
												oXML:_Processo_Transporte:_Movimentos:_Movimento[nAux]:_Valor:Text,;
												oXML:_Processo_Transporte:_Movimentos:_Movimento[nAux]:_Tipo:Text} )
							Next
						Else
							AAdd(aMovtos, {	oXML:_Processo_Transporte:_Processo_Cliente_Codigo:Text,;
											oXML:_Processo_Transporte:_Processo_Transporte_Codigo:Text,;
											oXML:_Processo_Transporte:_Movimentos:_Movimento:_Movimento_Codigo_Cliente:Text,;
											oXML:_Processo_Transporte:_Movimentos:_Movimento:_Valor:Text,;
											oXML:_Processo_Transporte:_Movimentos:_Movimento:_Tipo:Text} )
						EndIf
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Envia os Movimentos para a Operadora³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If !Empty(aMovtos)
							CursorWait()
							MsgRun( STR0034,; //-- 'Realizando comunicacao com a Operadora...'
									STR0035,; //-- 'Aguarde...'
									{|| TMSMovVal( cCodOpe, cFilOri, cViagem, aMovtos, nOpcx, cCodVei ) })
							CursorArrow()
						EndIf
					EndIf

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Estrutura do Array aPassagens                         ³
					//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
					//³ [01] - N.o do Processo de Transporte                  ³
					//³ [02] - Dt. de Previsao da Passagem                    ³
					//³ [03] - Hr. de Previsao da Passagem                    ³
					//³ [04][01] - CNPJ do Posto                              ³
					//³ [04][02] - Razao Social do Posto                      ³
					//³ [04][03] - Endereco                                   ³
					//³ [04][04] - Cidade                                     ³
					//³ [04][05] - Estado                                     ³
					//³ [04][06] - Telefone                                   ³
					//³ [05] - Vlr. do Combustivel                            ³
					//³ [06] - Dt. Real da Passagem                           ³
					//³ [07] - Hr. Real da Passagem                           ³
					//³ [08] - Vlr. Referente ao Consumo                      ³
					//³ [09] - Vlr. Referente ao Saque                        ³
					//³ [10] - Dt. Previsao de Pagto. do Consumo              ³
					//³ [11] - Dt. Previsao de Pagto. do Saque                ³
					//³ [12] - N.o do Documento relacionado a Passagem        ³
					//³ [13] - Indice do Lancto. (Ordem da Passagem)          ³
					//³ [14] - Operacao: 0=Baixa da Passagem                  ³ 
					//³                  1=Estorno da Baixa                   ³
					//³                  2=Nova Passagem em Aberto            ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If XMLChildCount( oXML:_Processo_Transporte:_Passagens ) > 0
						If ValType( oXML:_Processo_Transporte:_Passagens:_Passagem ) == 'A'
							For nAux := 1 To Len( oXML:_Processo_Transporte:_Passagens:_Passagem)
								AAdd( aPassagens, {	oXML:_Processo_Transporte:_Processo_Transporte_Codigo:Text,;
													Left(oXML:_Processo_Transporte:_Passagens:_Passagem[nAux]:_Data_Prevista:Text, 10),;
													Right(oXML:_Processo_Transporte:_Passagens:_Passagem[nAux]:_Data_Prevista:Text, 4),;
													{oXML:_Processo_Transporte:_Passagens:_Passagem[nAux]:_CNPJ:Text,;
													oXML:_Processo_Transporte:_Passagens:_Passagem[nAux]:_Nome_Fantasia:Text,;
													oXML:_Processo_Transporte:_Passagens:_Passagem[nAux]:_Endereco:Text,;
													oXML:_Processo_Transporte:_Passagens:_Passagem[nAux]:_Cidade:Text,;
													oXML:_Processo_Transporte:_Passagens:_Passagem[nAux]:_Estado:Text,;
													oXML:_Processo_Transporte:_Passagens:_Passagem[nAux]:_Telefone:Text},;
													oXML:_Processo_Transporte:_Passagens:_Passagem[nAux]:_Preco_Diesel:Text,;
													'',;
													'',;
													'',;
													'',;
													'',;
													'',;
													'',;
													Str(nAux),;
													'2'} )
							Next
						Else
							AAdd( aPassagens, {	oXML:_Processo_Transporte:_Processo_Transporte_Codigo:Text,;
												Left(oXML:_Processo_Transporte:_Passagens:_Passagem:_Data_Prevista:Text, 10),;
												Right(oXML:_Processo_Transporte:_Passagens:_Passagem:_Data_Prevista:Text, 4),;
												{oXML:_Processo_Transporte:_Passagens:_Passagem:_CNPJ:Text,;
												oXML:_Processo_Transporte:_Passagens:_Passagem:_Nome_Fantasia:Text,;
												oXML:_Processo_Transporte:_Passagens:_Passagem:_Endereco:Text,;
												oXML:_Processo_Transporte:_Passagens:_Passagem:_Cidade:Text,;
												oXML:_Processo_Transporte:_Passagens:_Passagem:_Estado:Text,;
												oXML:_Processo_Transporte:_Passagens:_Passagem:_Telefone:Text},;
												oXML:_Processo_Transporte:_Passagens:_Passagem:_Preco_Diesel:Text,;
												'',;
												'',;
												'',;
												'',;
												'',;
												'',;
												'',;
												Str(nAux),;
												'2'} )
						EndIf						
						//-- Atualiza os dados da Passagem no Posto
						TMSPassag( cCodOpe, cFilOri, cViagem, aPassagens)
            	    EndIf
        		Else
					aMsgErr := TMSErrOper(cCodOpe, oObj:cStrXMLErr, '1')
					lRet := .F.
				EndIf
			Else
				aMsgErr := TMSErrOper(cCodOpe,, '2')
				lRet := .F.
			EndIf
        
        ElseIf nOpcx == 5
			If oObj:CancelaControleViagem()
				If oObj:lCancelaControleViagemResult
					lRet := .T.

					//-- Atualiza o Log de Transacoes
					TMSGerLog(cCodOpe, 'CV', 'E', DTQ->(DTQ_FILIAL+DTQ_VIAGEM), 'DEN', '0' )

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Elimina as Passagens em Postos referente ao Processo de Transporte³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					DEP->(DbSetOrder(1)) //-- DEP_FILIAL+DEP_FILORI+DEP_VIAGEM+DEP_ORDEM
					If DEP->(MsSeek(xFilial('DEP') + cFilOri + cViagem))
						While DEP->(MsSeek(xFilial('DEP') + cFilOri + cViagem))
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³EXCLUI A OPERACAO DE TRANSPORTE³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
							DTW->(DbSetOrder(1))
							DTW->(MsSeek(xFilial('DTW') + cFilOri + cViagem ))
							While DTW->(DTW_FILIAL + DTW_FILORI + DTW_VIAGEM) == xFilial('DTW') + cFilOri + cViagem
								If DTW->DTW_ATIVID = cAtivPsg
									RecLock('DTW',.F.)
									DTW->(DbDelete())
									MsUnLock()
								EndIf
								DTW->(DbSkip())
							EndDo

							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³EXCLUI A PASSAGEM³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							RecLock('DEP',.F.)
							DEP->(DbDelete())
							MsUnLock()
						EndDo
					EndIf
				Else
					aMsgErr := TMSErrOper(cCodOpe, oObj:cStrXMLErr, '1')
					lRet := .F.
				EndIf
			Else
				aMsgErr := TMSErrOper(cCodOpe,, '2')
				lRet := .F.
			EndIf
		EndIf
   ElseIf cCodOpe == '02' //-- PAMCARD

        //Posiciona na tabela de Complementos da viagem (Veiculo da viagem).    
		DTR->(DbSetOrder(1))
		If	DTR->(MsSeek(xFilial('DTR') + cFilOri + cViagem))  
			lRet := .T.                                                 				
			//Posiciona na tabela de veículos.    
	     	DA3->(DbSetOrder(1)) 
			DA3->(MsSeek(xFilial('DA3')+DTR->DTR_CODVEI))   
	    	lFrotaProp := (DA3->DA3_FROVEI == '1')
    		If !lFrotaProp
				SA2->(DbSetOrder(1))
				If SA2->(dbSeek(fwxFilial('SA2')+DA3->(DA3_CODFOR+DA3_LOJFOR))) .And. (SA2->A2_TPRNTRC == '2' .And. SA2->A2_TIPO == 'J'.AND. SA2->A2_EQPTAC == '2' )
					lPessoaJur := .T.
				EndIf
			EndIf
			
			aRetCNPJ   := PamCNPJEmp(cCodOpe, cFilOri) //Função para obter CNPJ da contrante e filial de origem 
	
		   If nOpcx == 3
				If lFechto //Se a rotina foi chamada no fechamento da viagem , faz a inclusão da viagem ou contrato no sistema Pamcard.					
					//Se frota Propria ou Pessoa ETC faz a Inclusao da viagem no sistema Pamcard. 
					If lFrotaProp .Or. lPessoaJur
						lRet:= PamIncViag(cFilOri, cViagem, aRetCNPJ)
					Else //Se Terceiros ou Agregados faz a Inclusao do contrato no sistema Pamcard.                                     
						//Posiciona na tabela de veículos.    
						DUP->(DbSetOrder(1))
						If DUP->(MsSeek(xFilial('DUP')+cFilOri + cViagem))
							//--Carrega as variaveis com o primeiro motorista informado, caso não existir o campo ou não existir um motorista principal será validado o primeiro motorista.
							cCodMot := DUP->DUP_CODMOT
							cIdOpe  := DUP->DUP_IDOPE
							If DUP->( FieldPos('DUP_CONDUT') ) > 0
								While DUP->(!Eof()) .And. xFilial('DUP')+cFIlOri+cViagem ==	DUP->DUP_FILIAL+DUP->DUP_FILORI+DUP->DUP_VIAGEM
									If DUP->DUP_CONDUT == '1' //--Existindo o motorista principal carrega as variaveis com os dados deste.
										cCodMot := DUP->DUP_CODMOT
										cIdOpe  := DUP->DUP_IDOPE
										Exit
									EndIf
									DUP->(DbSkip())
								EndDo		      
							EndIf   
							//-- Montagem Array para Integração com PamCard
							AAdd(aConsCard,{'viagem.contratante.documento.numero',aRetCNPJ[1]})
							AAdd(aConsCard,{'viagem.unidade.documento.tipo'      ,aRetCNPJ[2]})
							AAdd(aConsCard,{'viagem.unidade.documento.numero'    ,aRetCNPJ[3]}) 
							AAdd(aConsCard,{'viagem.cartao.numero',AllTrim(cIdOpe) } )
							DA4->(DbSetOrder(1))
							If DA4->(MsSeek(xFilial('DA4')+cCodMot))
								lRet := PamFindCar(aConsCard, .T.)							
							EndIf	  
							If lRet 
								If AliasInDic("DJL") .And. DTR->(FieldPos("DTR_TPCIOT")) > 0 .And. DTR->DTR_TPCIOT == "2"
									cQuery := " SELECT DJL_CIOT," 
									cQuery += "        DJL_CODVEI, "
									cQuery += "        DJL_DATINI, "
									cQuery += "        DJL_DATFIM, "
									cQuery += "        DJL_STATUS  "
									cQuery += " FROM " + RetSqlName("DJL") 
									cQuery += " WHERE  DJL_CODVEI = '"+DTR->DTR_CODVEI+"'" 
									cQuery += " AND    DJL_STATUS = '"+StrZero(1,Len(DJL->DJL_STATUS))+"'" 
									cQuery += " AND    DJL_DATINI <= '"+DtoS(dDataBase)+"'" 
									cQuery += " AND    DJL_DATFIM >= '"+DtoS(dDataBase)+"'" 
									cQuery += " AND    DJL_FILIAL = '" +xFilial("DJL") +"'"
									cQuery += " AND    D_E_L_E_T_ = ' '"

									cQuery := ChangeQuery(cQuery)
									
									cAliasQry := GetNextAlias()
									aAreaAux := GetArea()
									DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
									If (cAliasQry)->(!Eof() .And. !Empty(DJL_CIOT))
										lRet:= PamAltCont( (cAliasQry)->DJL_CIOT, cFilOri, cViagem, aRetCNPJ)
									Else
										lRet:= PamIncCont( cFilOri, cViagem, aRetCNPJ)
									EndIf
									(cAliasQry)->(DbCloseArea())
									RestArea(aAreaAux)
								Else
									lRet:= PamIncCont( cFilOri, cViagem, aRetCNPJ)
								EndIf
							EndIf	
						EndIf	
					EndIf
				Else  //Se a rotina foi chamada no apontamento da operacao de saida da viagem, muda o Status da parcela do contrato ou da viagem no sistema Pamcard de pendente para liberada.
					If lFrotaProp //Se Frota Propria, verifica se existe parcela para a viagem no sistema Pamcard e muda o status para Liberada.
						//Modificar o status da parcela de pendente para liberada
						lRet := PamAltPaVg(cFilOri, cViagem, aRetCNPJ)
					Else //Apto da saida viagem terceiros/agregados.
						If DUP->(FieldPos('DUP_QTDSAQ')>0)
							cCodBan	:= PamCodBan(DUP->DUP_CODMOT, AllTrim(DUP->DUP_IDOPE))
							nTxAdBan	:= PamTaxTot(cCodBan, DUP->DUP_QTDSAQ, DUP->DUP_QTDTRA)
						EndIf
						nAdiFre := PamAdiFre(cFilOri, cViagem, DTR->DTR_CODVEI)
						nAdiFre += nTxAdBan
						If nAdiFre > 0  //Se existirem despesas que movimentam banco(Adiantamento).
							lRet:= PamLibPaAd(cFilOri, cViagem, aRetCNPJ, nAdiFre) //libera a parcela de adiantamento.
						EndIf
					EndIf
				EndIf
			ElseIf nOpcx == 5 // -- Estorno do Fechamento da viagem ou Estorno do Apontamento da operação de saida no TMS
				If lFechto  //Faz o Estorno da viagem ou do contrato no sistema Pamcard - Chamada no Fechamento da viagem no TMS
					If lFrotaProp //Faz o estorno da viagem no sistema Pamcard -- Fazer consulta para verificar se ja efetivou algum pagto de parcelas ou pedagio, nao estornar caso tenha efetivado.
						lRet := PamExcVge(cFilOri, cViagem, aRetCNPJ)
					Else //Faz o estorno do contrato no sistema Pamcard Fazer consulta para verificar se ja efetivou algum pagto de parcelas ou pedagio, nao estornar caso tenha efetivado.
						If DTR->(FieldPos("DTR_TPCIOT")) > 0 .And. DTR->DTR_TPCIOT == "2" 
							lRet := PamAltCont( DTR->DTR_CIOT, cFilOri, cViagem, aRetCNPJ, .T.)
						Else
							lRet := PamExcCtr(cFilOri, cViagem, aRetCNPJ)
						EndIf
					EndIf
				Else
					If lFrotaProp //Faz o estorno da viagem no sistema Pamcard -- Fazer consulta para verificar se ja efetivou algum pagto de parcelas ou pedagio, nao estornar caso tenha efetivado.
						//Modifica o status da parcela de liberada para Pendente
						lRet := PamEstPaVg(cFilOri, cViagem, aRetCNPJ)
					ElseIf cFilAnt == cFilOri //indica estorno da primeira Saida da viagem
						//Faz o estorno do contrato no sistema Pamcard Fazer consulta para verificar se ja efetivou algum pagto de parcelas ou pedagio, nao estornar caso tenha efetivado.
						lRet := PamEstPaCt(cFilOri, cViagem, aRetCNPJ) //Modifica o status da parcela do adiantamento  de liberada para Bloqueada
					EndIf
				EndIf
			EndIf
		Else 
			Aviso("Atenção", STR0040, {"Continuar"}  ) //Nao existe complemento para a viagem.
			lRet := .F.
		EndIf  
    EndIf
Else
	aMsgErr := TMSErrOper(cCodOpe,STR0039, '3') //-- "Codigo Nao Encontrado da Tabela DEG"
	lRet := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ATUALIZA O COMPLEMENTO DE VIAGEM (DTR)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	If nOpcx == 3  .And. cCodOpe == "01"   
		cPrcTra := AllTrim(oXML:_Processo_Transporte:_Processo_Transporte_Codigo:Text)
	ElseIf nOpcx == 5
		cPrcTra := CriaVar('DTR_PRCTRA')
	EndIf
	RecLock('DTR',.F.)
	DTR->DTR_PRCTRA := cPrcTra
	MsUnLock()
EndIf

//-- Configura o tamanho do nome das Variaveis
SetVarNameLen( 10 )


RestArea( aAreaSIX )
RestArea( aArea )
Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSA310_V  ³ Autor ³ Telso Carneiro       ³ Data ³ 17/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao utilizada para verificar a ultima versao do fonte   ³±±
±±³			 ³ TMSA310.PRW aplicado no rpo do cliente, assim verificando  ³±±
±±³			 ³ a necessidade de uma atualizacao neste fonte.			     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA144Sub 	                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSA310_V()
Local nRet := 20070717 // 17 de julho de 2007
Return nRet 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AjustaHlp  ³ Autor ³ Katia                ³ Data ³ 19/01/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta Helps de campos                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/      
Static Function AjustaHlp()

Local aHlpPor := {}
Local aHlpIng := {}
Local aHlpEsp := {}

//Ajuste de Novos Helps
aHlpPor := {"Não é permitido efetuar fechamento da ","viagem com veículo genérico"}
aHlpIng := {"No closing allowed for the ","trip with general vehicle"}
aHlpEsp := {"No es permitido efectuar cierre del ","viaje con vehiculo generico"}
PutHelp("PTMSA31017",aHlpPor,aHlpIng,aHlpEsp,.F.)

aHlpPor := {"Não é permitido efetuar fechamento da ","viagem com motorista genérico"}
aHlpIng := {"No closing allowed for the ","trip with general driver"}
aHlpEsp := {"No es permitido efectuar cierre del ","viaje con conductor generico"}
PutHelp("PTMSA31018",aHlpPor,aHlpIng,aHlpEsp,.F.)

aHlpPor := {"O Fechamento desta viagem está sendo ","efetuado por outro usuário"}
aHlpIng := {"Closure of this trip is being ","made by another user"}
aHlpEsp := {"El cierre de este viaje se ","efectuara por otro usuario"}
PutHelp("PTMSA31019",aHlpPor,aHlpIng,aHlpEsp,.F.)

aHlpPor := {"O Estorno do Fechamento desta viagem ","está sendo efetuado por outro usuário"}
aHlpIng := {"Reversal of Closure for this trip ","is being done by another user"}
aHlpEsp := {"La devolucion de cierre de este viaje","se efectuara por otro usuario"}
PutHelp("PTMSA31020",aHlpPor,aHlpIng,aHlpEsp,.F.)

aHlpPor := {"Preencha o parâmetro MV_OCORREE"}
aHlpIng := {"Fill in parameter MV_OCORREE"}
aHlpEsp := {"Rellene el parametro MV_OCORREE"}
PutHelp("PTMSA31021",aHlpPor,aHlpIng,aHlpEsp,.F.)

aHlpPor := {"Preencha o parâmetro MV_COMPENT"}
aHlpIng := {"Fill in parameter MV_COMPENT"}
aHlpEsp := {"Rellene el parametro MV_COMPENT"}
PutHelp("PTMSA31022",aHlpPor,aHlpIng,aHlpEsp,.F.)

aHlpPor := {"Existem títulos de diária ","já baixados. Favor estornar."}
aHlpIng := {"Existem títulos de diária ","já baixados. Favor estornar."}
aHlpEsp := {"Existem títulos de diária","já baixados. Favor estornar."}
PutHelp("PTMSA31027",aHlpPor,aHlpIng,aHlpEsp,.F.)
aHlpPor := {"Fechamento não será efetuado ", "pois existem documentos em ", "processo de descarregamento !"}
aHlpIng := {}
aHlpEsp := {}
PutHelp("PTMSA31023",aHlpPor,aHlpIng,aHlpEsp,.F.)


aHlpPor := {"Fechamento não será efetuado ", "pois existem","documentos em ", "processo de carregamento !"}
aHlpIng := {}
aHlpEsp := {}
PutHelp("PTMSA31024",aHlpPor,aHlpIng,aHlpEsp,.F.)

Return Nil


 /*/-----------------------------------------------------------
{Protheus.doc} A310IncDia()
Realiza a inclusão de Diarias

Uso: TMSA310

@sample
//A310IncDia(cFilOrig,cViagem,cCodMot,cCodDia)

@author Paulo Henrique Corrêa Cardoso.
@since 17/01/2014
@version 1.0
-----------------------------------------------------------/*/
Static Function A310IncDia(cFilOrig,cViagem,cCodMot,cCodDia,cItemDTR)
Local aAux			:= {}		// Array auxiliar para a inclusão dos itens
Local aCampPai 	 	:= {}		// Array para armazenar os campos e valores do cabeçalho
Local aCampFilho 	:= {}		// Array para armazenar os campos e valores dos itens
Local aErro			:= {}		// Array para armazenar os detalhes do erro de valiação
Local aItens  		:= {}		// Array para armazenar os campos da estrutura de Itens
Local aMaster 		:= {}		// Array para armazenar os campos da estrutura de cabaçalho
Local lContinua		:= .T.		// Verifica se continua o Processamento
Local cRet 			:= ""		// Recebe o Retorno
Local nItErro 		:= 0 		// Recebe a linha que ocorreu o erro
Local nPos    		:= 0		// recebe a posição dos campos
Local nCount     	:= 0		// Recebe o contador
Local nCount2		:= 0		// Recebe o contador 2 para os itens 
Local oModel		:= NIL		// Recebe o Modelo Principal
Local oModelMast	:= NIL 		// Recebe o Modelo do Cabeçalho
Local oModelItem 	:= NIL		// Recebe o Modelo dos Itens
Local oStrucMast	:= NIL		// Recebe a Estrutura do Cabeçalho
Local oStrucItem	:= NIL		// Recebe a Estrutura dos Itens	
Local cCondut		:= ""		// Recebe o Tipo de Condutor (Principal/Auxiliar)
Local cTipVia		:= ""		// Recebe o Tipo da Viagem	
Local nItem			:= 0		// Recebe o Item do Controle de Viagem
Local cVeiculo		:= ""		// Recebe o Veiculo
Local cTipVei		:= ""		// Recebe o Tipo do veiculo

Default cFilOrig	:= ""		// Filial de Origem
Default cViagem		:= ""		// Viagem
Default cCodMot		:= ""		// Codigo do Motorista
Default cCodDia		:= ""		// Codigo da Diaria


// Cria o array com os valores de cabeçalho
aAdd( aCampPai, { 'DYV_CODMOT', cCodMot } )
aAdd( aCampPai, { 'DYV_FILORI', cFilOrig} )
aAdd( aCampPai, { 'DYV_VIAGEM', cViagem } )

dbSelectArea("DUP")
DUP->(dbSetOrder(2))

dbSelectArea("DYT")
DYT->(dbSetOrder(1))

cTipVia	 := POSICIONE( "DTQ", 2, FWxFilial("DTQ")+ cFilOrig + cViagem , "DTQ_TIPVIA")
cVeiculo := POSICIONE( "DTR", 1, FWxFilial("DTR")+ cFilOrig + cViagem + cItemDTR, "DTR_CODVEI")
cTipVei  := POSICIONE( "DA3", 1, FWxFilial("DA3")+ cVeiculo , "DA3_TIPVEI")
If DUP->( dbSeek(FWxFilial("DUP")+ cFilOrig + cViagem + cCodMot ) )
	
	If ! Empty(DUP->DUP_CONDUT)
		cCondut := DUP->DUP_CONDUT
	Else
		cCondut := "1"
	EndIf

EndIf

If DYT->( dbSeek(FWxFilial("DYT") + cCodDia) )
	// Cria o array com os valores dos itens
	nItem := 1
	While DYT->( ! EOF() .AND. ALLTRIM(DYT_IDDIA) == ALLTRIM(cCodDia) )
		If  DYT->DYT_CONDUT == cCondut .AND. DYT->DYT_TIPVEI == cTipVei
			aAux := {}
			aAdd( aAux, { 'DYX_ITEM'  , STRZERO(nItem,3)} )
			aAdd( aAux, { 'DYX_DATDIA', dDataBase 		} )
			aAdd( aAux, { 'DYX_TIPVIA', cTipVia			} )
			aAdd( aAux, { 'DYX_CONDUT', cCondut 		} )
			aAdd( aAux, { 'DYX_TIPVAL', DYT->DYT_TIPVAL } )
			aAdd( aAux, { 'DYX_TIPVEI', DYT->DYT_TIPVEI } )
			aAdd( aAux, { 'DYX_QTDE'  , DYT->DYT_QTDE } )
			aAdd( aAux, { 'DYX_VLRUNI', DYT->DYT_VLRUNI } )
			aAdd( aAux, { 'DYX_VLRTOT', DYT->DYT_QTDE * DYT->DYT_VLRUNI } )
			aAdd( aAux, { 'DYX_ORIGEM', '2' } )
			aAdd( aCampFilho, aAux )
			nItem += 1 
		EndIf
		DYT->(dbSkip())
	EndDo


	// Carrega o Model
	If FindFunction("TMSAB30")
		oModel := FWLoadModel( 'TMSAB30' )
		oModel:SetOperation( 3 ) //3 - Inclusão / 4 - Alteração / 5 - Exclusão
		
		// Ativa o Model
		oModel:Activate()
		
		
		// Carrega o Model Master
		oModelMast := oModel:GetModel( "MdFieldDYV" )
		oStrucMast := oModelMast:GetStruct()
		aMaster := oStrucMast:GetFields()
		
		// Insere os valores do Cabeçalho
		For nCount := 1 To Len( aCampPai )
			If ( nPos := aScan( aMaster, { |x| AllTrim( x[3] ) == AllTrim( aCampPai[nCount][1] ) } ) ) > 0
				If !(oModel:SetValue( "MdFieldDYV" , aCampPai[nCount][1], aCampPai[nCount][2]))
					lContinua := .F.
					Exit
				EndIf
			EndIf
		Next nCount
	EndIf
	
Else
	lContinua := .F.
EndIf

If lContinua

	// Carrega o Model de Detalhe
	oModelItem := oModel:GetModel( "MdGridDYX" )
	oStrucItem := oModelItem:GetStruct()
	aItens 	   := oStrucItem:GetFields()

	nCount	:= 0
	nPos 	:= 0
	nItErro := 0
	
	// Insere os itens de Detalhe
	For nCount := 1 To Len( aCampFilho )
		
		//Adiciona novas linhas
		If nCount > 1
			If  (nItErro :=oModelItem:AddLine()) <> nCount
				lContinua := .F.
				Exit
			EndIf
		EndIf
		
		nCount2 := 0
		
		// Preenche os campos de Item
		For nCount2 := 1 To Len( aCampFilho[nCount] )
			If ( nPos := aScan( aItens, { |x| AllTrim( x[3] ) == AllTrim( aCampFilho[nCount][nCount2][1] ) } ) ) > 0
				If !(oModel:SetValue( "MdGridDYX", aCampFilho[nCount][nCount2][1], aCampFilho[nCount][nCount2][2] ) )
					lContinua := .F.
					nItErro := nCount
					Exit	
				EndIf
			EndIf
		Next nCount2
		
		If !lContinua
			Exit
		EndIf
		
	Next nCount
EndIf

If lContinua
	// Se o dados foram validados faz-se a gravação efetiva dos dados (commit)
	If ( lContinua := oModel:VldData() )
		oModel:CommitData()
	EndIf
EndIf

If !lContinua
	// Se os dados não foram validados obtemos a descrição do erro para gerar LOG ou mensagem de aviso
	aErro := oModel:GetErrorMessage()

	AutoGrLog( STR0043 + ' [' + AllToChar( aErro[1] ) + ']' ) //"Id do formulário de origem:"
	AutoGrLog( STR0044 + ' [' + AllToChar( aErro[2] ) + ']' ) //"Id do campo de origem: "
	AutoGrLog( STR0045 + ' [' + AllToChar( aErro[3] ) + ']' ) //"Id do formulário de erro: " 
	AutoGrLog( STR0046 + ' [' + AllToChar( aErro[4] ) + ']' ) //"Id do campo de erro: "
	AutoGrLog( STR0047 + ' [' + AllToChar( aErro[5] ) + ']' ) //"Id do erro: " 
	AutoGrLog( STR0048 + ' [' + AllToChar( aErro[6] ) + ']' ) //"Mensagem do erro: "
	AutoGrLog( STR0049 + ' [' + AllToChar( aErro[7] ) + ']' ) //"Mensagem da solução: "
	AutoGrLog( STR0050 + ' [' + AllToChar( aErro[8] ) + ']' ) //"Valor atribuído: " 
	AutoGrLog( STR0051 + ' [' + AllToChar( aErro[9] ) + ']' ) //"Valor anterior: "
	
	//Se o Erro ocorrer nos itens
	If nItErro > 0
		AutoGrLog( STR0052 + ' [' + AllTrim( AllToChar( nItErro ) ) + ']' ) //"Erro no Item: "	
	EndIf
	
	MostraErro()
Else
	cRet := FwFldGet("DYV_IDCDIA")
EndIf

// Desativamos o Model
oModel:DeActivate()
Return cRet

 /*/-----------------------------------------------------------
{Protheus.doc} A310BusDia()
Busca o codigo da Diaria

Uso: TMSA310

@sample
//A310BusDia(cRota,cTipVia)

@author Paulo Henrique Corrêa Cardoso.
@since 29/01/2014
@version 1.0
-----------------------------------------------------------/*/
Static Function A310BusDia(cRota,cTipVia)
Local cRet 		:= "" 		// Recebe o retorno
Local cQuery	:= ""		// Recebe a Query
Local cAliasQRY := ""		// Recebe o Proximo alias disponivel

cAliasQRY := GetNextAlias()

// Busca a diaria para a Rota/Tipo de Viagem

cQuery += " SELECT DYS_IDDIA 				  												" 
cQuery += "  FROM " + RetSqlName( 'DYS' )+ " DYS 											"
cQuery += "  WHERE  DYS.D_E_L_E_T_ = ' '													" 
cQuery += " 		AND (																	"
cQuery += " 			    ( DYS_ROTA = '"+ cRota +"'  AND DYS_TIPVIA = '"+ cTipVia +"')	"
cQuery += " 			 	OR (DYS_ROTA = '"+ cRota +"'  AND   DYS_TIPVIA = '')			"
cQuery += " 			 	OR (DYS_TIPVIA = '"+ cTipVia +"' AND DYS_ROTA = '')				"
cQuery += " 			 )																	"
cQuery += " 	 	AND DYS_FILIAL = '"+ FWxFilial("DYS") +"'								"
cQuery += "  ORDER BY DYS_ROTA  DESC ,DYS_TIPVIA  DESC												"

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cAliasQRY, .F., .T. )

If !(cAliasQRY)->(EOF())
	cRet := (cAliasQRY)->DYS_IDDIA 
EndIf
(cAliasQRY)->( dbCloseArea() )

Return cRet

/*/-----------------------------------------------------------
{Protheus.doc} A310DiaEst()
Busca os itens do controle de diarias de uma viagem para o estorno.

Uso: TMSA310

@sample
//A310DiaEst(cFilOri, cViagem)

@author Paulo Henrique Corrêa Cardoso.
@since 29/01/2014
@version 1.0
-----------------------------------------------------------/*/
Static Function A310DiaEst(cFilOri, cViagem)
Local aRet := {}			// Recebe o Retorno
Local cQuery	:= ""		// Recebe a Query
Local cAliasQRY := ""		// Recebe o Proximo alias disponivel

cQuery += " SELECT DYV_IDCDIA,DYX_ITEM,DYX_NUMTIT "
cQuery += " FROM " + RetSqlName( 'DYV' )+ " DYV "
cQuery += " INNER JOIN " + RetSqlName( 'DYX' )+ " DYX"
cQuery += " ON DYV_IDCDIA = DYX_IDCDIA"

cQuery += " WHERE   DYV.D_E_L_E_T_ = ' ' "
cQuery += " 		AND DYX.D_E_L_E_T_ = ' ' "
cQuery += " 		AND DYV_FILIAL = '"+ FWxFilial("DYV") +"'"
cQuery += " 		AND DYX_FILIAL = '"+ FWxFilial("DYX") +"'"
cQuery += " 		AND DYX_ORIGEM = '2'"
cQuery += " 		AND DYX_STATUS = '3'"
cQuery += " 		AND DYV_VIAGEM = '"+ cViagem +"'"
cQuery += " 		AND DYV_FILORI = '"+ cFilOri +"'"

cAliasQRY := GetNextAlias()
cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cAliasQRY, .F., .T. )

While !(cAliasQRY)->(EOF())
	AADD(aRet,{(cAliasQRY)->DYV_IDCDIA,(cAliasQRY)->DYX_ITEM,(cAliasQRY)->DYX_NUMTIT})
	
	(cAliasQRY)->( dbSkip() )
EndDo

(cAliasQRY)->( dbCloseArea() )

Return aRet
/*/-----------------------------------------------------------
{Protheus.doc} TMA310RRE()
Executa o Chek-List da Viagem e gera o Bloqueio da Viagem
se necessário

Uso: TMSA310

@sample
//TMA310RRE(cFilOri, cViagem)

@author Katia
@since 08/09/2015
@version 1.0
-----------------------------------------------------------/*/
Function TMA310RRE(cFilOri, cViagem, lFecAuto)

Local lRet      := .T.
Local cQryDJ9   := ""
Local cQuery    := ""
Local cMotBlq   := ""
Local aDiverg   := {}
Local cStReg    := ""
Local aArea     := GetArea()
Local lContinua := .F.
Local lTmsa029  := FindFunction("TMSA029USE")

Default cFilOri   := ""
Default cViagem   := ""
Default lFecAuto  := .F.

If lTmsa029 .And. Tmsa029Use("TMSA310")
	cStReg := Tmsa029Blq( 9  ,'TMSA310', 'RR'  ,DTQ->DTQ_FILORI, 'DTQ' , '1' ,DTQ->(DTQ_FILIAL+DTQ_FILORI+DTQ_VIAGEM), DTQ->DTQ_VIAGEM , "", )
	
	If cStReg <> "L" //Liberado Totalmente
	
		TMA310EstR()  //Caso Existam Bloqueios, Limpa Referencia
		//-- Executa Rotina de Validação da RRE para gravar tabela DJ9
		TMSIncoRRE(,,'TMSA310',cFilOri,cViagem)
			
		cQryDJ9:= GetNextAlias()
		cQuery:= " SELECT COUNT(*) NREG FROM " +  RetSqlName("DJ9") + " DJ9 "
		cQuery+= " WHERE DJ9_FILIAL = '" + xFilial("DJ9") + "' "
		cQuery+= " AND DJ9_FILORI = '" + cFilOri + "' "
		cQuery+= " AND DJ9_VIAGEM = '" + cViagem + "' "
		cQuery+= " AND DJ9.D_E_L_E_T_=' ' "
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cQryDJ9, .F., .T.)
		If (cQryDJ9)->NREG > 0
			lContinua:= .T.
		EndIf	
		(cQryDJ9)->(dbCloseArea())
		
		If lContinua
			//-- Executa Tela do Chek List para marcação  
			FWExecView('RRE', 'TMSA034', 4, , { || .T. } )
						
			//-- Verifica itens obrigatorios que nao foram marcados
			cQryDJ9:= GetNextAlias()
			cQuery:= " SELECT DJ9_IDMARK, DJ9_IDCHK, DJ9_DATCHK, DJ9_OBRIGA, DJ3_DESCRI FROM " +  RetSqlName("DJ9") + " DJ9 "
			cQuery+= " INNER JOIN " + RetSqlName("DJ3") + " DJ3 "
			cQuery+= " ON DJ3_FILIAL = '" + xFilial("DJ3") + "' "
			cQuery+= " AND DJ3_CODIGO = DJ9_IDCHK "
			cQuery+= " AND DJ3.D_E_L_E_T_= ' ' "
			cQuery+= " WHERE DJ9_FILIAL = '" + xFilial("DJ9") + "' "
			cQuery+= " AND DJ9_FILORI = '" + cFilOri + "' "
			cQuery+= " AND DJ9_VIAGEM = '" + cViagem + "' "
			cQuery+= " AND DJ9_OBRIGA = '1' "   //Sim
			cQuery+= " AND DJ9_CODUSR = ' ' "
			cQuery+= " AND DJ9.D_E_L_E_T_=' ' "
			cQuery := ChangeQuery(cQuery)
			
			dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cQryDJ9, .F., .T.)
			
			While (cQryDJ9)->(!Eof())
				
				cMotBlq +=	( 		"CHECK-LIST: " + (cQryDJ9)->DJ9_IDCHK + " - "  + (cQryDJ9)->DJ3_DESCRI	+"#"+;
									" " +"#"+;
									" " +"#"+;
									" " +"#"+;
									(cQryDJ9)->DJ3_DESCRI  + "|" ) 
			
				aAdd(aDiverg,{'CHECK-LIST: ' + (cQryDJ9)->DJ9_IDCHK,'RR',(cQryDJ9)->DJ3_DESCRI})
				
				(cQryDJ9)->(dbSkip())
			EndDo
			(cQryDJ9)->(dbCloseArea())
					
			//-- GeraBloqueio RRE
			If !Empty(cMotBlq)
				If !lFecAuto
					SaveInter()
					TmA310LST(aDiverg) //-- Monta Dialog Com RRE
					RestInter()
				Else
					AutoGrLog(STR0057 +cMotBlq)   //-- Tipo de Bloqueio
				EndIf	
				
				If Tmsa029Blq( 3  ,; 			// 01 - nOpc
					'TMSA310',;					// 02 - Rotina
					'RR',;							// 03 - Tipo Bloq
					DTQ->DTQ_FILORI,;				// 04 - Filial Origem
					'DTQ',;						// 05 - Tabela Referencial
					'1',;							// 06 - Indice Da Tabela
					DTQ->(DTQ_FILIAL+DTQ_FILORI+DTQ_VIAGEM),; // 07 - Chave Indexação
					DTQ->DTQ_VIAGEM,;				// 08 - Código Que Será Apresentado Ao Usuário Para Identificação Do Registro
					cMotBlq        ,;				// 09 - Detalhes Adicionais a Respeito Do Bloqueio
					)								// 10 - Opcao Rotina
					
				EndIf		
				lRet:= .F.
			EndIf		
		EndIf	
	EndIf
EndIf
			
RestArea(aArea)		
Return lRet			


/*/-----------------------------------------------------------
{Protheus.doc} TMA310LST()
Lista os itens do Chek List que foram bloqueados

Uso: TMSA310

@sample
//TMA310LST(aDiverg)

@author Katia
@since 08/09/2015
@version 1.0
-----------------------------------------------------------/*/
Function TMA310LST(aDiverg)

Local aArea 			:= GetArea()
Local oDlg 			:= Nil
Local oDiverg  		:= Nil
Local aListTot  		:= {}
Local aCoordenadas	:= MsAdvSize(.T.)
Local lOpcClick 		:= .F.
Local aButtons		:= {}
Local cTitulo			:= STR0055
Local aCab				:= {STR0056,STR0057, STR0058} // { "Codigo","Tp.Bloqueio","Exigencia"}

Default aDiverg      := {}

oDlg		:= TDialog():New(000,000,aCoordenadas[6],aCoordenadas[5],OemToAnsi(cTitulo ),,,,,,,,oMainWnd,.T.)				// Tela Inteira
oDiverg	:= TWBrowse():New(014,003,oDlg:nClientWidth/2-5,oDlg:nClientHeight/2-45,,aCab,,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)

oDiverg:SetArray(aDiverg)

oDiverg:bLine := {||{;
aDiverg[oDiverg:nAt][01],;
aDiverg[oDiverg:nAt][02],;
aDiverg[oDiverg:nAt][03]}}

//Activate MsDialog oDlg On Init EnchoiceBar(oDlg, {|| lOpcClick := .F., oDlg:End()} , {|| oDlg:End() },/*lMsgDel*/,aButtons,/*nRecno*/,/*cAlias*/,/*lMashups*/,/*lImpCad*/,/*lPadrao*/,/*lHasOk*/,/*lWalkThru*/,/*cProfileID*/)
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,,{||oDlg:End()},, aButtons,,,,,,.F. )
	
RestArea(aArea)

Return(lOpcClick)


/*/-----------------------------------------------------------
{Protheus.doc} TMA310EstR()
Estorno do Check List da Viagem

Uso: TMSA310

@sample

@author Katia
@since 08/09/2015
@version 1.0
-----------------------------------------------------------/*/
Function TMA310EstR(nOpcRot)

Local aArea    := GetArea()
Local lRet     := .T.

Default nOpcRot:= 3 

Tmsa029Blq( 5  ,;		//-- 01 - nOpc
	'TMSA310',;			//-- 02 - cRotina
	'RR'  ,;				//-- 03 - cTipBlq
	DTQ->DTQ_FILORI,;		//-- 04 - cFilOri
	'DTQ' ,;				//-- 05 - cTab
	'1' ,;					//-- 06 - cInd
	DTQ->DTQ_FILIAL + DTQ->DTQ_FILORI + DTQ->DTQ_VIAGEM,; //-- 07 - cChave
	"" ,;					//-- 08 - cCod
	"" ,;					//-- 09 - cDetalhe
	nOpcRot)				//-- 10 - Opcao da Rotina 

RestArea(aArea)
Return lRet
