#INCLUDE "TmsA340.ch" 
#Include 'Protheus.ch'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSA340  ³ Autor ³ Alex Egydio           ³ Data ³26.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Encerramento de Viagem                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA340(cSer340,cTra340,nInd340,cFilOri,cViagem)

Local aCores		:= {}
Local cFiltro     := ""

Private cCadastro	:= STR0001 //'Encerramento de Viagem'
Private aIndex    := {}
Private bFiltraBrw
						
DEFAULT nInd340	:= 3
DEFAULT cFilOri	:= ''
DEFAULT cViagem	:= ''
DEFAULT cSer340	:= ' '
DEFAULT cTra340	:= ' '

Private cSerTms	:= cSer340
Private cTipTra	:= cTra340        

If Type("aRotina") == "U"
	Private aRotina	   := MenuD340()
EndIf


//-- Cria as Perguntas do TMA340 
//mv_par01 = Indica a quantidade de pernoites
//mv_par02 = Indica se libera automaticamente véiculo e motorista
TMSA340SX1()
                
Pergunte("TMA340",.F.)

Aadd(aCores,{"DTQ_STATUS=='1'",'BR_VERDE'		})	//-- Em Aberto
Aadd(aCores,{"DTQ_STATUS=='5'",'BR_VERMELHO'	})	//-- Fechada
Aadd(aCores,{"DTQ_STATUS=='2'",'BR_AMARELO'		}) //-- Em Transito
Aadd(aCores,{"DTQ_STATUS=='4'",'BR_LARANJA'		})	//-- Chegada em Filial
Aadd(aCores,{"DTQ_STATUS=='3'",'BR_AZUL'		})	//-- Encerrada
Aadd(aCores,{"DTQ_STATUS=='9'",'BR_PRETO'		})	//-- Cancelada

DbSelectArea('DTQ')

If	Empty( cViagem )
	DbSetOrder( nInd340 )

	cFiltro := "DTQ_FILIAL == '" + xFilial("DTQ") + "' .And. "
	cFiltro += "DTQ_SERTMS == '" + cSer340 + "' .And. "
	cFiltro += "DTQ_TIPTRA == '" + cTra340 + "'"

	CursorWait()
	bFiltraBrw := {|| FilBrowse("DTQ",@aIndex,@cFiltro) }
	Eval(bFiltraBrw)
	CursorArrow()

	//-- Endereca a funcao de BROWSE
	mBrowse( 6,1,22,75,'DTQ', , , , , ,aCores )

	EndFilBrw("DTQ",aIndex)
Else
	// Em Transito ou Chegada Parcial
	If DTQ->DTQ_STATUS != "2" .And. DTQ->DTQ_STATUS != "4"
		Help("",1,"TMSA34012") //"Encerramento somente permitido em viagens em Transito ou Chegada Parcial"
		Return
	EndIf		
	TMSA340Grv()
EndIf

RetIndex('DTQ')

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA340Mnt³ Autor ³ Alex Egydio           ³ Data ³26.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Encerramento de Viagem                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA340Mnt(ExpC1,ExpN1,ExpN2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function TMSA340Mnt( cAlias, nReg, nOpcx, aStruct, lEstAuto )

Local cSeek      := ''
Local aSays	     := {}
Local aButtons   := {}
Local aDoc       := {}
Local aRegioes   := {}
Local lContVei   := SuperGetMV('MV_CONTVEI',,.T.) // Parametro para verificar se o sistema devera' controlar veiculo/motorista
Local cAtivCHG   := SuperGetMv("MV_ATIVCHG",," ") // Atividade de Chegada.
Local lContinua  := .T. 
Local cEncVDoc   := SuperGetMv("MV_ENCVDOC",,"0") // Permite encerrar uma viagem, com documentos em transito, em uma filial diferente da filial Origem.
Local lEncVDoc   := .F.  
Local cViagem    := ""   
Local cFilOri    := ""
Local lLibCTC    := SuperGetMV( 'MV_LIBCTC',, .F. )
Local cFilCTC    := IF(Empty(FwFilial('DTY')), xFilial('DTY'), DTQ->DTQ_FILORI)
Local lTMSOPdg   := SuperGetMV('MV_TMSOPDG',,'0') == '2' //-- Integracao com Operadoras de Frota
Local lFrotaProp := .F.
Local aMsgErr    := {}
Local lEncRepom  := SuperGetMV("MV_ENREPOM",,"1") // -- Encerra Repom pela 1=Ocorrencia / 2=Encerramento  
Local lRetPE     := .F.  
Local lTM340OPE  := ExistBlock('TM340OPE')
Local lChegFil	 := .F.
Local cAliasQry  := GetNextAlias()
Local cQuery     := ''
Local lTM340MNT  := ExistBlock('TM340MNT')
Local lFilAtuOk  := .F.
Default lEstAuto := .F.

Private aValInf  := {}

/* Verifica se o registro n„o est  em uso por outra esta‡„o. */
If !SoftLock("DTQ")
	Return Nil
EndIf

If nOpcx == 3                
	SX1->(DbSetOrder(1))
	If SX1->( MsSeek( Pad("TMA340", Len(X1_GRUPO)) + "01"))
		Reclock("SX1",.F.)
		SX1->X1_CNT01 := '0' // Inicializa a Quantidade de Pernoite com 'Zero'
		SX1->( MsUnlock() )
	EndIf
EndIf    

AjustaHelp()
Pergunte("TMA340",.F.)

If nOpcx == 4   // Estornar 
	If DTQ->DTQ_STATUS <> StrZero(3,Len(DTQ->DTQ_STATUS)) //-- Encerrado
		Help("",1,"TMSA34008")  // O Estorno so' sera' efetuado em Viagens Encerradas ...
		Return .F.
	EndIf        
   
	If DTQ->DTQ_FILATU <> cFilAnt
		Help( ' ', 1, 'TMSA31006',, DTQ->DTQ_FILATU, 2, 8 ) // Estorno habilitado somente para a filial 
		Return .F.
	EndIf   		
	
   //-- Se nao for Transporte Aereo/Fluvial, so permite Estornar o Encerramento da Viagem, se todos os Veiculos / Motoristas
   //-- utilizados na Viagem, estejam com Status == '1' (Em Aberto)   
   If A340AtuStat(DTQ->DTQ_FILORI, DTQ->DTQ_VIAGEM, nOpcx) 
  		If !TMSA340Vei()
			Return .F.
		EndIf
	EndIf
	
	If !A340VerDUD()
		Help( ' ', 1,"TMSA34013")  // O Estorno nao sera realizado, pois existem documentos da viagem atual já vinculados em uma outra viagem
	   Return .F.
	EndIf  	
		
	//-- Ponto de Entrada para validar estorno
	If	ExistBlock('TMA340EST')
		lContinua := ExecBlock('TMA340EST',.F.,.F.)
		If ValType(lContinua) == 'L' .And. !lContinua
			Return .F.
		ElseIf ValType(lContinua) <> 'L'
			//-- Forca o valor de lContinua para .T. pois o ponto de entrada nao retornou um valor logico
			lContinua := .T.
		EndIf
	EndIf

	//-- Verifica a Situacao do Contrato de Carreteiro (Caso Exista)
	If lLibCTC .Or. lTMSOPdg
		DTY->(DbSetOrder(2)) //-- DTY_FILIAL+DTY_FILORI+DTY_VIAGEM+DTY_NUMCTC
		If DTY->(MsSeek(cFilCTC + DTQ->(DTQ_FILORI + DTQ_VIAGEM)))
			//-- Se o contrato de Carreteiro estiver com o status 'Liberado para Pagamento' ou 
			//-- 'Contrato Quitado', nao permitir o estorno do encerramento da viagem.
			If DTY->DTY_STATUS == '3' .Or. DTY->DTY_STATUS == '5'
				Help('',1,'TMSA34014') // 'O Encerramento da Viagem nao podera ser estornado, pois o Contrato de Carreteiro vinculado a viagem ja foi baixado!'
				Return(.F.)
			EndIf
		EndIf
	EndIf

	If	DUD->(FieldPos("DUD_NUMRED")) > 0
		If	T340VerRdp()
    		Help( ' ', 1,"TMSA34015")  // Existe contrato de redespacho gerado para esta viagem.
			Return .F.
		EndIf
	EndIf

  	If	lEstAuto .Or. MsgYesNo( STR0012  + DTQ->DTQ_FILORI + '/' + DTQ->DTQ_VIAGEM + " ?" )  //'Confirma Estorno do Encerramento da Viagem '###'Sim'###'Nao'
			//-- Ponto de Entrada para processar o estorno.
			If	ExistBlock('TMA340PRC')
				lContinua := ExecBlock('TMA340PRC',.F.,.F., { nOpcx })
				If ValType(lContinua) == 'L' .And. !lContinua
					Return .F.
				EndIf
			EndIf
		Begin Transaction
	
			If lContinua
				RecLock('DTQ',.F.)
				DTQ->DTQ_DATENC := CriaVar('DTQ_DATENC', .F.)
				DTQ->DTQ_HORENC := CriaVar('DTQ_HORENC', .F.)
				
				DbSelectArea("DTW")
				DTW->(DbSeek(xFilial("DTW")+DTQ->DTQ_FILORI+DTQ->DTQ_VIAGEM))
				While DTW->(!EOF()) .And. xFilial("DTW")+DTQ->DTQ_FILORI+DTQ->DTQ_VIAGEM == DTW->(DTW_FILIAL + DTW_FILORI + DTW_VIAGEM)
					If DTW->DTW_ATIVID == cAtivCHG .And. !Empty(DTW->DTW_DATINI)
						lChegFil := .T.
						Exit 
					EndIf
					DTW->(DbSkip())
				EndDo
				
				If lChegFil
					DTQ->DTQ_STATUS := StrZero(4,Len(DTQ->DTQ_STATUS))	//-- Chegada Em Filial
				Else
					DTQ->DTQ_STATUS := StrZero(2,Len(DTQ->DTQ_STATUS))	//-- Em Transito
				EndIf       
				
				DTQ->DTQ_QTDPER := 0  // Quantidade de pernoite	
				MsUnLock()
			
				DTW->(dbSetOrder(3))
				DTW->(MsSeek( cSeek := xFilial('DTW')+DTQ->DTQ_FILORI+DTQ->DTQ_VIAGEM ))
				While DTW->(! Eof() .And. DTW_FILIAL+DTW_FILORI+DTW_VIAGEM == cSeek )
				   If DTW->DTW_STATUS == StrZero( 9, Len(DTW->DTW_STATUS)) // Cancelado ### Chegada de Viagem
						cQuery := " SELECT (COUNT(*)) TOTREG FROM " + RetSqlName("DTW") + " DTW "
						cQuery += "  WHERE DTW.DTW_FILIAL = '" + xFilial("DTW") + "' "
						cQuery += " 	AND DTW.DTW_FILORI = '" + DTW->DTW_FILORI + "' "
						cQuery += " 	AND DTW.DTW_VIAGEM = '" + DTW->DTW_VIAGEM + "' "
						cQuery += " 	AND DTW.DTW_STATUS = '" + StrZero(2, Len(DTW->DTW_STATUS)) + "' "
						cQuery += " 	AND DTW.DTW_SEQUEN > '" + DTW->DTW_SEQUEN + "' "
						cQuery += " 	AND DTW.D_E_L_E_T_ = ' '"
						cQuery := ChangeQuery(cQuery)
						
						dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)   							
						////////////////////////////////////////////////////////////////////////////////						
						// SOMENTE RE-ABRIR A OPERACAO, CASO NAO EXISTAM OPERACOES ENCERRADAS ADIANTE //
						////////////////////////////////////////////////////////////////////////////////
						If (cAliasQry)->TOTREG == 0
							DTW->( RecLock('DTW',.F.) )
							DTW->DTW_DATREA := CriaVar('DTW_DATREA', .F.)
							DTW->DTW_HORREA := CriaVar('DTW_HORREA', .F.)
							DTW->DTW_STATUS := StrZero(1,Len(DTW->DTW_STATUS))	//-- Aberto
							DTW->( MsUnLock() )
						EndIf
						(cAliasQry)->( dbCloseArea() )
					EndIf	
					DTW->(dbSkip())	
				EndDo
	 
				If lContVei		
					If mv_par02 == 1  //Libera automaticamente o veiculo/motorista
						TMSA340Sta(DTQ->DTQ_FILORI, DTQ->DTQ_VIAGEM, '2', '3')
					Else
						TMSA340Sta(DTQ->DTQ_FILORI, DTQ->DTQ_VIAGEM, '1', '3')
					EndIf	
				EndIf
	     	
		     	//-- Retorna o Status do Contrato de Carreteiro para 'Em Aberto'
	    		If lLibCTC .Or. lTMSOPdg
		    		DTY->(DbSetOrder(2)) //-- DTY_FILIAL+DTY_FILORI+DTY_VIAGEM+DTY_NUMCTC 
		    		DTY->(MsSeek(cFilCTC + DTQ->(DTQ_FILORI + DTQ_VIAGEM)))    
					While DTY->(DTY_FILIAL+DTY_FILORI+DTY_VIAGEM) == cFilCTC + DTQ->(DTQ_FILORI + DTQ_VIAGEM)
						If DTY->DTY_STATUS == '2'
							RecLock('DTY',.F.)
							DTY->DTY_STATUS := '1'
							MsUnLock()
						EndIf  
						DTY->(DbSkip())
					EndDo
				EndIf		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³REALIZA A INTEGRACAO COM OPERADORAS DE FROTA³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lTMSOPdg .And. lEncRepom == "1" // -- Encerramento na Repom pela Rotina de Encerramento
					DTR->(DbSetOrder(1))
					If DTR->(MsSeek(xFilial('DTR')+ DTQ->DTQ_FILORI + DTQ->DTQ_VIAGEM)) .And. !Empty(DTR->DTR_CODOPE) .And. !Empty(DTR->DTR_PRCTRA)
						lFrotaProp := Posicione('DA3',1,xFilial('DA3')+DTR->DTR_CODVEI,'DA3_FROVEI') == '1'
						If !lEstAuto
							CursorWait()
							MsgRun( If( !lFrotaProp, STR0025, STR0026 ) ,; //-- 'Solicitando Autorizacao para Quitacao do Contrato na Operadora...' ## 'Baixa da Viagem junto a Operadora de Frotas...'
									STR0001,; //-- 'Encerramento de Viagem'
									{|| lContinua := TMA340Oper( DTR->DTR_CODOPE, DTQ->DTQ_FILORI, DTQ->DTQ_VIAGEM, @aMsgErr, lFrotaProp, nOpcx )} )
							CursorArrow()     
						Else
							lContinua := TMA340Oper( DTR->DTR_CODOPE, DTQ->DTQ_FILORI, DTQ->DTQ_VIAGEM, @aMsgErr, lFrotaProp, nOpcx )
						EndIf
						
						//-- Ponto de Entrada para tratar a quitacao do contrato efetuada no Posto pelo Carreteiro
						If lTM340OPE
							lRetPE := ExecBlock('TM340OPE',.F.,.F., { DTR->DTR_CODOPE, cFilOri, cViagem, @aMsgErr, lFrotaProp, nOpcx, lContinua})
							If ValType(lRetPE) == 'L' 
								lContinua:= lRetPE	
			  				EndIf
						EndIf
					EndIf
				EndIf
				
		      If lContinua
					If __lSX8
						ConfirmSX8()
					EndIf
				Else // Se der Problema com a Repom rotina operacao no TMS
					If	__lSX8
						RollBackSX8()
					EndIf
					DisarmTransaction()
				EndIf

			EndIf
		End Transaction
	EndIf

	If !Empty(aMsgErr) .And. !lEstAuto
		TmsMsgErr( aMsgErr )
	EndIf
	
Else  // Encerrar

	If DTQ->DTQ_FILATU <> cFilAnt 
		Help( ' ', 1, 'TMSA34011',, DTQ->DTQ_FILATU, 2, 8 ) // Encerramento habilitado somente para a filial 
	   Return .F.
	Else
		lFilAtuOk := .T.
	EndIf   		
	
	// Em Transito ou Chegada Parcial
	If DTQ->DTQ_STATUS != "2" .And. DTQ->DTQ_STATUS != "4"
		Help("",1,"TMSA34012") //"Encerramento somente permitido em viagens em Transito ou Chegada Parcial"
		Return
	EndIf		
	
	//-- Somente permite encerrar viagem de transporte com documentos "Em Transito" devido a necessidade da ocorrencia
	//-- nas viagens de coleta e entrega
	DUD->(dbSetOrder(4))
	If DTQ->DTQ_SERTMS == "2" .And. ( DUD->(MsSeek(xFilial("DUD")+DTQ->DTQ_FILORI+StrZero(2,Len(DUD->DUD_STATUS))+DTQ->DTQ_VIAGEM)) .Or. DTQ->DTQ_TIPVIA == "2")
		If cEncVDoc == "0" //Nao encerra a viagem 
			lEncVDoc := .F.
		ElseIf cEncVDoc == "1" //Encerra a viagem
			lEncVDoc := .T.                             
		ElseIf cEncVDoc == "2"
			If (Aviso(STR0016 ,STR0027,{STR0013,STR0014}) == 1) //'Aviso'###'"Existem Documentos em trânsito para esta viagem. Confirma o Encerramento?" '###'Sim'###'Nao'
				lEncVDoc := .T.		
			Else
				lEncVDoc := .F.
			EndIf	
		EndIf	
	EndIf		
	
	If !lFilAtuOk .And. !lEncVDoc .And. DTQ->DTQ_SERTMS == StrZero(2,Len(DTQ->DTQ_SERTMS)) // Transporte
		aRegioes := TMSRegDca( DTQ->DTQ_ROTA )
		If Ascan( aRegioes, { | e | e[3] == cFilAnt } ) == 0
			Help(' ', 1, 'TMSA34003')	//-- Somente as Filiais na Rota desta Viagem podem encerra-la.
			Return 
		EndIf
	EndIf		
	
	//-- Inicializa aValInf
	TmsValInf(aValInf,'10',DTQ->DTQ_FILORI,,,,,,,,,,,3,DTQ->DTQ_VIAGEM)

	Aadd( aSays, OemToAnsi(STR0006) ) //'Este programa tem como objetivo, efetuar o Encerramento da viagem. '
	Aadd( aSays, OemToAnsi(STR0007) ) //'Apos a confirmacao, a viagem ficara com status ( Encerrada ) .'
	    
	Aadd( aButtons, { 1, .T., {|o| TMSA340Grv(.F.,aValInf,lEncVDoc, nOpcx), o:oWnd:End() } } )
	Aadd( aButtons, { 2, .T., {|o| o:oWnd:End() } } )
		
	//-- Valor informado
	Aadd( aButtons, { 11, .T., {|o| TmsValInf(aValInf,'9',DTQ->DTQ_FILORI,,,,,,,,,,,3,DTQ->DTQ_VIAGEM) } } )

	Aadd( aButtons, { 5, .T., {|o| Pergunte("TMA340",.T.)} } )
	
	FormBatch( cCadastro, aSays, aButtons )

EndIf

MsUnLockAll()

If lTM340MNT
	ExecBlock("TM340MNT",.F.,.F.,{nOPcx,DTQ->DTQ_FILORI,DTQ->DTQ_VIAGEM })
EndIf
MbrChgLoop()
Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA340Grv³ Autor ³ Alex Egydio           ³ Data ³26.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gravacao                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA340Grv()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function TMSA340Grv(lEncAuto,aValInf,lEncvDoc, nOpcx, lHelpAuto)

Local aAreaDTQ    := DTQ->( GetArea() )
Local aAreaDTW    := DTW->( GetArea() ) 
Local aAreaDTO    := DTO->( GetArea() )
Local aAreaDTU    := DTU->( GetArea() )
Local aAreaDTR    := DTR->( GetArea() )
Local aAreaDTY    := DTY->( GetArea() )
Local aAreaDA3    := DA3->( GetArea() )
Local cFilOri     := DTQ->DTQ_FILORI
Local cViagem     := DTQ->DTQ_VIAGEM
Local cHoraEnc    := ''
Local cSeek       := ''
Local cStatus     := StrZero( 1, Len( DTW->DTW_STATUS ) )
Local lEncerrar   := .T. 
Local lCancelaDTW := .F.
Local nA          := 0 
Local aDoc        := {}
Local aSemDUA     := {}
Local lContVei    := GetMV('MV_CONTVEI',,.T.) // Parametro para verificar se o sistema devera' controlar veiculo/motorista
Local cArmazem, aCab, aItSD1, lColeta
Local cSemDocto   := Space(FWGETTAMFILIAL+Len(DUD->DUD_DOC)+Len(DUD->DUD_SERIE))
Local cStatusDUD  := "'" + StrZero(1,Len(DUD->DUD_STATUS)) + "/" + StrZero(2,Len(DUD->DUD_STATUS)) + "'"
Local lLibCTC     := SuperGetMV( 'MV_LIBCTC',, .F. )
Local cFilCTC     := IF(Empty(FwFilial('DTY')), xFilial('DTY'), DTQ->DTQ_FILORI)
Local lTMSOPdg    := SuperGetMV('MV_TMSOPDG',,'0') == '2' //-- Integracao com Operadoras de Frota
Local lFrotaProp  := .F.
Local aMsgErr     := {}
Local lFoundDF6   := .F.
Local lRet        := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Opcoes do parametro "MV_PCANOP" :                    ³
//³ 0 = Cancelar Operacao.                               ³
//³ 1 = Perguntar se a operacao deve ser cancelada.      ³
//| 2 = Nao Cancelar									 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nPCanOp 		:= GetMv('MV_PCANOP',,1) // Opcoes para o cancelamento de operacoes de transportes. 1=Perg.Antes de Canc.;2=Nao Canc.;3=Apont.Obrigat.
Local lPergOp 		:= nPCanOp == 1          // Exibe pergunta(Cancela operacoes Sim/Nao)
Local lEncRepom  	:= SuperGetMV('MV_ENREPOM',,"1")  //-- Encerra Repom pela Ocorrencia = 2 / Rotina de Encerramento = 1
Local cAtivChg	 	:= GetMV('MV_ATIVCHG',,'')
Local cAtivSai	 	:= GetMV('MV_ATIVSAI',,'') 
Local cSeqDTW    	:= ""
Local lRetPE     	:= .F.  
Local lTM340OPE 	:= ExistBlock('TM340OPE')   
Local lLibVgBlq  	:= SuperGetMV('MV_LIBVGBL',,.F.)  //-- Libera Encerramento de viagens com ocorrencia do tipo Bloqueia Documento.
Local lTma340TOk 	:= ExistBlock('TMA340TOK')
Local cRem			:= ""
Local cDes			:= ""
Local nCnt			:= 0
Local cAliasQry  	:= GetNextAlias()
Local cQuery     	:= ''
Local cServEnt      := Padr(GetMV("MV_SVCENT",,""),Len(DC5->DC5_SERVIC))
Local cVsRepom      := SuperGetMV( 'MV_VSREPOM',, '1' )  //-- Versao 2- Contempla nova Legislacao (Encerramento viagem no Posto)
Local cLocalQuit    := ''    //0-Filial, 1-Posto     
Local lFilial		:= .T.
//-- unitizador 
Local nRetExec		:= 0
Local cSeekDIZ		:= ""
Local cFilOriDIZ	:= ""
Local cViagemDIZ	:= ""
Local aUnitVgm		:= {}
Local cTRUNITI		:= SuperGetMv("MV_TRUNITI",,'') // (0 = chegada de viagem; 1 = encerramento da viagem ; 2=manual)
Local nUnitiz       := 1 
Local lExistDiz		:= AliasInDic('DIZ')
//--

IF Type("cSerTms") == "U"
	Private cSerTms	:= " "
EndIF

IF Type("cTipTra") == "U"
	Private cTipTra := " "
EndIF

Default lEncAuto 	:= .F. //-- Verifica a origem da chamada
Default aValInf  	:= {}    
Default lEncVDoc 	:= .F. //-- Informa se a viagem foi encerrada em uma filial diferente da filial de origem
Default nOpcx    	:= 3
Default lHelpAuto := .F. 
                 
Pergunte("TMA340",.F.)

If lHelpAuto
	//-- Grava Help´s em arquivo de LOG
	If ( Type("lMsHelpAuto") <> "L" )
		lMsHelpAuto := .T.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de Entrada para validar a gravacao do Encerramen³
//³to da Viagem                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                 
If lTma340TOk 
	lRet := ExecBlock("TMA340TOK",.F.,.F., {cFilOri, cViagem, lEncAuto, nOpcx, cSerTms, cTipTra} )
	If ValType(lRet) # "L"
		lRet := .F.
	EndIf         
	If !lRet
		Return(.F.)
	EndIf
EndIf

If DTQ->DTQ_STATUS != "2" .And. DTQ->DTQ_STATUS != "4"
	Help("",1,"TMSA34012") //"Encerramento somente permitido em viagens em Transito ou Chegada Parcial"
	Return(.F.)
EndIf		

Begin Transaction 
	CursorWait()
	
	// Operacoes de Transporte
	If !lEncAuto .And. nPCanOp <> 2 
		lCancelaDTW := .T.
		DTW->( DbSetOrder( 3 ) )
		If	DTW->( MsSeek( cSeek := xFilial('DTW') + cFilOri + cViagem + cStatus ) )
			If lPergOp // Exibe pergunta(Cancela operacoes Sim/Nao)
				If (Aviso(STR0016,STR0008,{STR0009,STR0010},,STR0004) <> 1) //'Existem operacoes de transporte em aberto para esta viagem. Estas operacoes serao canceladas.'###'Continua'###'Sair'###'Encerramento' //'AVISO'
					lCancelaDTW := .F.
					lEncerrar   := .F.
				EndIf
			ElseIf nPCanOp == 3 			
  			   Help("",1,"TMSA34016") 			
				lEncerrar := .F.
			EndIf
		EndIf 
   Else
   	If nPCanOp == 0 .Or. nPCanOp == 1
			lCancelaDTW := .T.
		ElseIf nPCanOp == 3 .And. DTQ->DTQ_SERTMS == StrZero(2, Len(DTQ->DTQ_SERTMS))
			DTW->( DbSetOrder( 3 ) )
			If	DTW->( MsSeek( cSeek := xFilial('DTW') + cFilOri + cViagem + cStatus ) )	
				lEncerrar := .F.
			ElseIf !DTW->( MsSeek( cSeek := xFilial('DTW') + cFilOri + cViagem ) )
				lEncerrar := .F.
			ElseIf DTW->DTW_SERVIC == cServEnt
				lEncerrar := .F.
			EndIf
			
			If lEncerrar
				If lLibVgBlq 
					If !T340VerDoc() //-- Com parametro habilitado pode encerrar a viagem, caso os doc tenham ocorrencia <> de informativa.
						lEncerrar := .T.
					EndIf
				Else			
					Help("",1,"TMSA34016") 			
					lEncerrar := .F.
				EndIf
			EndIf	
   	Else // 2 OU 3
			cQuery := " SELECT (COUNT(*)) TOTREG FROM " + RetSqlName("DTW") + " DTW "
			cQuery += "  WHERE DTW.DTW_FILIAL =  '" + xFilial("DTW") + "' "
			cQuery += " 	AND DTW.DTW_FILORI = '" + cFilOri + "' "
			cQuery += " 	AND DTW.DTW_VIAGEM = '" + cViagem + "' "
			cQuery += " 	AND DTW.DTW_STATUS = '" + cStatus + "' "
			cQuery += " 	AND DTW.D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)   							

			If (cAliasQry)->(!Eof()) .And. (cAliasQry)->TOTREG > 0
				If nPCanOp == 2
					lCancelaDTW := .F.
				Else
					lCancelaDTW := .F.
					lEncerrar 	:= .F.
				EndIf
			EndIf
			
			(cAliasQry)->( dbCloseArea() )
		EndIf		
	EndIf  
		      
	//-- Verificar se o fornecedor entrega em Filial ou Posto
	DUP->(DbSetOrder(1))                                    //-- Motorista da viagem
	If DUP->(DbSeek(xFilial("DUP")+cFilOri+cViagem))  .And. lTMSOPdg
		DA4->(DbSetOrder(1))                                 //-- Motorista
		If DA4->(DbSeek(xFilial("DA4")+DUP->DUP_CODMOT)) 
			SA2->(DbSetOrder(1))                         //-- Fornecedores
			If SA2->(DbSeek(xFilial("SA2")+DA4->DA4_FORNEC+DA4->DA4_LOJA)) 
				cLocalQuit	:= SA2->A2_LOCQUIT 		// Entrega Filial = Nao pode quitar em posto
			EndIf
				
			//-- Viagem Vazia, o local de quitacao sera sempre em Filial, por nao haver baixa antecipada
			If DTQ->DTQ_TIPVIA == StrZero( 2, Len( DTQ->DTQ_TIPVIA ) ) 
				cLocalQuit := StrZero( 0, Len( SA2->A2_LOCQUIT ) ) 	//Filial
			EndIf
		EndIf
	EndIf	
	
	If lEncerrar 
		//-- Grava o valor informado
		TmsGrvInf(aValInf,'4',DTQ->DTQ_FILORI,,,,,,,,3,DTQ->DTQ_VIAGEM)
		// Verificar se existem ocorrencias para documentos de viagem de coleta ou entrega
		If DTQ->DTQ_SERTMS $ "1|3" // Coleta & Entrega
			lColeta := DTQ->DTQ_SERTMS == StrZero(1, Len(DTQ->DTQ_SERTMS))
	
			If DTQ->DTQ_SERTMS == '1' //-- Coleta
				DF6->(DbSetOrder(1))
				If DF6->(MsSeek(xFilial('DF6')+cFilOri+cViagem)) .And. DF6->DF6_QTDENF == DF6->DF6_QTDDIG
					lFoundDF6 := .T.
				Else
					lFoundDF6 := .F.
				EndIf
			EndIf
	
		   If !lFoundDF6
				DUD->(DbSetOrder(2))  // DUD_FILIAL+DUD_FILORI+DUD_VIAGEM+DUD_FILDOC+DUD_DOC+DUD_SERIE
			    DUD->( MsSeek( xFilial() + cFilOri + cViagem ) )
		    	While DUD->( !Eof() .And. (DUD_FILIAL+DUD_FILORI+DUD_VIAGEM == xFilial("DUD")+cFilOri+cViagem) )
					If DUD->DUD_STATUS $ cStatusDUD .And. !TMSA340Rdp() 
						If DTQ->DTQ_SERTMS == StrZero(1, Len(DTQ->DTQ_SERTMS))
							// Posiciona o DT5(Solicitacao de Coleta).
							DT5->(dbSetOrder(4))
							DT5->(MsSeek(xFilial("DT5") + DUD->DUD_FILDOC + DUD->DUD_DOC + DUD->DUD_SERIE))
							
							// Posiciona o DUE(Cadastro de Solicitantes).
							DUE->(dbSetOrder(1))
							DUE->(MsSeek(xFilial("DUE") + DT5->DT5_DDD + DT5->DT5_TEL))
							
							Aadd( aSemDUA, { DUD->(DUD_FILDOC + "-" + DUD_DOC + "/" + DUD_SERIE), DUE->DUE_NOME } )
						Else
							If !lLibVgBlq .Or. !T340VerDoc() //-- Com parametro habilitado pode encerrar a viagem, caso os doc tenham ocorrencia <> de informativa.
								cRem := Posicione("SA1", 1, xFilial("SA1")+Posicione( "DTC", 3, xFilial("DTC") + (DUD->(DUD_FILDOC+DUD_DOC+DUD_SERIE)), "DTC_CLIREM+DTC_LOJREM"), "A1_NOME") 
								cDes := Posicione("SA1", 1, xFilial("SA1")+Posicione( "DTC", 3, xFilial("DTC") + (DUD->(DUD_FILDOC+DUD_DOC+DUD_SERIE)), "DTC_CLIDES+DTC_LOJDES"), "A1_NOME")
		
								Aadd( aSemDUA, { DUD->(DUD_FILDOC + "-" + DUD_DOC + "/" + DUD_SERIE), cRem, cDes } )
			     			EndIf
						EndIf					
	      		EndIf
	      		
					DUD->( DbSkip() )
				EndDo
			EndIf
		EndIf
				
		//Unitizador 
  		If	lExistDiz
		  	DbSelectArea("DIZ")
			DIZ->( DbSetOrder(1) ) // DIZ_FILIAL + DIZ_FILORI + DIZ_VIAGEM + DIZ_CODUNI + DIZ_CODANA
					
			DbSelectArea("DCO")
			DCO->( DbSetOrder(1) ) // DCO_FILIAL+DCO_UNITIZ+DCO_CODANA
					
			If DIZ->( DbSeek(cSeekDIZ := xFilial("DIZ") + DTQ->(DTQ_FILORI + DTQ_VIAGEM)) )
				cFilOriDIZ := DIZ->DIZ_FILORI
				cViagemDIZ := DIZ->DIZ_VIAGEM
				
				While DIZ->( !Eof() ) .AND. DIZ->(DIZ_FILIAL + DIZ_FILORI + DIZ_VIAGEM) == cSeekDIZ
				
					If DCO->( DbSeek(xFilial("DCO") + DIZ->(DIZ_CODUNI + DIZ_CODANA)) )				
				
						If	DCO->DCO_FILORI == cFilOriDIZ .AND. DCO->DCO_VIAGEM == cViagemDIZ .AND.;
							DCO->DCO_STATUS == "3" .AND. !Empty(DCO->DCO_DTFIM) .AND. !Empty(DCO->DCO_HRFIM)
						
							AAdd( aUnitVgm , {DCO->DCO_FILORI, DCO->DCO_VIAGEM, DCO->DCO_UNITIZ, DCO->DCO_CODANA} )
						EndIf
					EndIf
				
					DIZ->( DbSkip() )
				
				EndDo
						
			EndIf
		Endif	
			//--
		
		If Len( aSemDUA ) > 0
			//-- Apresenta os Documentos sem Ocorrencias.
			If !lEncAuto
				TMSA340Doc(aSemDUA, lColeta)
			EndIf
			lRet := .F.
		EndIf   
		
		//-- unitizador 
		If	lExistDiz
			Pergunte("TMB144",.F.)
			If Type("MV_PAR04") == "N"
				nUnitiz := mv_par04
			EndIf	  
			If (Len(aUnitVgm) > 0 .OR. nUnitiz == 1) .AND. lRet .AND. cTRUNITI == '1'  //Encerramento
				If MsgYesNo( STR0032 )//STR0032 "Deseja identificar quais Unitizadores retornaram de viagem?"
					If !Empty(cViagemDIZ)
						DIZ->( DbSetOrder(1) ) // DIZ_FILIAL + DIZ_FILORI + DIZ_VIAGEM + DIZ_CODUNI + DIZ_CODANA
						If DIZ->( DbSeek(xFilial("DIZ") + cFilOriDIZ + cViagemDIZ ) )
							FWExecView(STR0033, 'TmsA149', 4, , { || .T. } )  //STR0033 "Retorno de Unitizadores"
						EndIf		      
					Else
						FWExecView(STR0033, 'TmsA149', 3, , { || .T. } )  //STR0033 "Retorno de Unitizadores"	 
					Endif
											
				EndIf
		
			EndIf                              
		Endif
		//--
		
		If lRet
			If lEncAuto	.And. nPCanOp == 3 
	 			DTW->( DbSetOrder( 3 ) )
				If DTW->( MsSeek( cSeek := xFilial('DTW') + cFilOri + cViagem + cStatus ) )	
 			 		Help("",1,"TMSA34016") 	 
	 				lRet     := .F.	
	 				lEncerrar:= .F.		
	 			EndIf	
			EndIf
		EndIf 
		
		If !lRet
			RestArea( aAreaDTW )
			RestArea( aAreaDTQ )
		EndIf
		
		//-- Ponto de Entrada para processar no encerramento da viagem.
		If	lRet .And. ExistBlock('TMA340PRC')
			lContinua := ExecBlock('TMA340PRC',.F.,.F., { nOpcx })
			If ValType(lContinua) == 'L' .And. !lContinua
				lRet := .F.
			EndIf
		EndIf
	
		cHoraEnc	:= StrTran(Left(Time(),5),':','')
		If lRet     	              
			If lCancelaDTW //Cancela operacoes com pendencia de apontamento
			
				//Posiciona na primeira operacoao da Viagem 
				DTW->( DbSetOrder( 1 ) ) //DTW_FILIAL+DTW_FILORI+DTW_VIAGEM+DTW_SEQUEN
				DTW->( MsSeek( cSeek := xFilial('DTW') + cFilOri + cViagem ) )	
				
	            While DTW->( !Eof()) .And. DTW->(DTW_FILIAL+DTW_FILORI+DTW_VIAGEM) == cSeek
	                                  
					//Cancelas operacoes abertas (DTW_STATUS = cStatus), nao deve cancelar operacoes de Chegada/Saida, essas devem ser apontadas manualmente, mesmo apos o encerramento da viagem
					IF DTW->DTW_STATUS = cStatus .AND. !(DTW->DTW_ATIVID = cAtivChg .Or. DTW->DTW_ATIVID = cAtivSai)
  	  					DTW->( RecLock('DTW',.F.) ) 
  						DTW->DTW_DATREA := dDataBase
				      	DTW->DTW_HORREA := cHoraEnc
				      	DTW->DTW_STATUS := StrZero(9,Len(DTW->DTW_STATUS))		//-- Cancelado   
				      	DTW->( MsUnLock() )						 
				   	EndIf                      

					DTW->( DbSkip() )
				EndDo					
			EndIf  	      	   							    
	    
			RecLock('DTQ',.F.)     
			DTQ->DTQ_DATENC := dDataBase
			DTQ->DTQ_HORENC := cHoraEnc
			DTQ->DTQ_STATUS := StrZero(3,Len(DTQ->DTQ_STATUS))	//-- Encerrado
			If DTQ->DTQ_SERTMS == StrZero( 1, Len( DTQ->DTQ_SERTMS ) ) .Or. ;
				DTQ->DTQ_SERTMS == StrZero( 3, Len( DTQ->DTQ_SERTMS ) ) 
				If !lEncAuto
					DTQ->DTQ_QTDPER := mv_par01  // Quantidade de pernoite
				EndIf
			EndIf	
			
			MsUnLock()
	
			//-- Verifica se deve atualizar o status do veiculo/motorista.
			If lContVei .And. A340AtuStat(DTQ->DTQ_FILORI, DTQ->DTQ_VIAGEM, 3)
				If mv_par02 == "1"  //Libera automaticamente o veiculo/motorista
					TMSA340Sta(DTQ->DTQ_FILORI, DTQ->DTQ_VIAGEM, '3', '2')	
				Else	
					TMSA340Sta(DTQ->DTQ_FILORI, DTQ->DTQ_VIAGEM, '3', '1')	
				EndIf	
			EndIf     
		
			If lEncVDoc   
	  			//Modifica o Status do DUD do documento para Cancelado e Cria um novo registro no DUD para o documento.
		     	A340AtuDUD()
			EndIf	 
	    
			//-- Atualiza o Status do Contrato de Carreteiro (Se Houver)
			If lLibCTC .Or. lTMSOPdg
				DTY->(DbSetOrder(2)) //-- DTY_FILIAL+DTY_FILORI+DTY_VIAGEM+DTY_NUMCTC    
				DTY->(MsSeek(cFilCTC + DTQ->(DTQ_FILORI + DTQ_VIAGEM))) 
				While DTY->(DTY_FILIAL+DTY_FILORI+DTY_VIAGEM) == cFilCTC + DTQ->(DTQ_FILORI + DTQ_VIAGEM)
					If DTY->DTY_STATUS == '1'
						RecLock('DTY',.F.)
						If DTY->(FieldPos("DTY_LOCQUI")) > 0 .And. cVsRepom == '2'
							DTY->DTY_LOCQUI:= cLocalQuit
						EndIf 
				  		If cLocalQuit == '1' // Posto ?
				   			DTY->DTY_STATUS := '1' //-- Aberto, aguardando WS quitaContrato
				   		Else                 // Filial ?
							DTY->DTY_STATUS := '2' //-- Aguardando Liberacao para Pagamento 
				   		EndIf	
						MsUnLock()
					EndIf 
					DTY->(DbSkip())
				EndDo				
			EndIf
	
			//-- Ponto de Entrada apos o encerramento de viagem
			If	ExistBlock('TMA340GRV')
				lRet := ExecBlock('TMA340GRV',.F.,.F.)
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³REALIZA A INTEGRACAO COM OPERADORAS DE FROTA³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lTMSOPdg .And. lEncRepom == "1" // -- Encerra Repom pela Rotina de Encerramento  
				// Controle de quitação posto ou filial
				If cVsRepom == '2'
					DUP->(DbSetOrder(1))                                    //-- Motorista da viagem
					If DUP->(DbSeek(xFilial("DUP")+cFilOri+cViagem))
					   DA4->(DbSetOrder(1))                                 //-- Motorista
					   If DA4->(DbSeek(xFilial("DA4")+DUP->DUP_CODMOT)) 
							SA2->(DbSetOrder(1))                         //-- Fornecedores
							If SA2->(DbSeek(xFilial("SA2")+DA4->DA4_FORNEC+DA4->DA4_LOJA)) 
								cLocalQuit	:= SA2->A2_LOCQUIT 		// Entrega Filial = Nao pode quitar em posto
							EndIf
							//-- Viagem Vazia, o local de quitacao sera sempre em Filial, por nao haver baixa antecipada
							If DTQ->DTQ_TIPVIA == StrZero( 2, Len( DTQ->DTQ_TIPVIA ) ) 
								cLocalQuit := StrZero( 0, Len( SA2->A2_LOCQUIT ) ) 	//Filial
							EndIf
				        EndIf
					EndIf
					If	cLocalQuit == '1'
					  //	lFilial := MsgYesNo('Deseja efetuar a quitacao na Filial?') //-- Retirado por solicitacao do cliente
					  lFilial := .F.
					EndIf
				EndIF  
				
				DTR->(DbSetOrder(1))
				If DTR->(MsSeek(xFilial('DTR')+ DTQ->DTQ_FILORI + DTQ->DTQ_VIAGEM)) .And. DTR->DTR_CODOPE == '01' //.And. !Empty(DTR->DTR_PRCTRA)
					CursorWait()
					If !lFilial   
						MsgRun( 'Baixa Antecipada do Contrato junto a Operadora de Frotas...' ,;
						STR0001,; //-- 'Encerramento de Viagem' 
						{|| lEncerrar := TMA340Oper( DTR->DTR_CODOPE, cFilOri, cViagem, @aMsgErr, , nOpcx, .F. )} )  
					Else	
						lFrotaProp := Posicione('DA3',1,xFilial('DA3')+DTR->DTR_CODVEI,'DA3_FROVEI') == '1'
						MsgRun( If( !lFrotaProp, STR0025, STR0026 ) ,; //-- 'Quitacao do Contrato junto a Operadora de Frotas...' ## 'Baixa da Viagem junto a Operadora de Frotas...'
								STR0001,; //-- 'Encerramento de Viagem'
								{|| lEncerrar := TMA340Oper( DTR->DTR_CODOPE, cFilOri, cViagem, @aMsgErr, lFrotaProp, nOpcx )} )
					EndIf	
					CursorArrow()  					
					//-- Ponto de Entrada para tratar a quitacao do contrato efetuada no Posto pelo Carreteiro
					If lTM340OPE
						lRetPE := ExecBlock('TM340OPE',.F.,.F., { DTR->DTR_CODOPE, cFilOri, cViagem, @aMsgErr, lFrotaProp, nOpcx, lEncerrar})
						If ValType(lRetPE) == 'L' 
							lEncerrar:= lRetPE	
			  			EndIf
					EndIf
				EndIf
			EndIf   
			
		   If lEncerrar
				If __lSX8
					ConfirmSX8()
				EndIf
			Else // Se der Problema com a Repom estorna a gravacao no TMS
				If	__lSX8
					RollBackSX8()
				EndIf
				DisarmTransaction()
			EndIf
		EndIf
		
	EndIf
End Transaction 
	
If !lEncerrar .And. !Empty( aMsgErr )
	If lHelpAuto
		For nCnt := 1 To Len(aMsgErr)
			AutoGrLog(aMsgErr[nCnt,1])
		Next nCnt
	Else
		TmsMsgErr( aMsgErr )
	EndIf
EndIf

RestArea( aAreaDTW )
RestArea( aAreaDTQ )
RestArea( aAreaDTY )
RestArea( aAreaDA3 )

CursorArrow()

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA340Doc³ Autor ³ Antonio C Ferreira    ³ Data ³17.06.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Apresentacao dos Documentos sem Ocorrencias registradas.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA340Doc()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
STATIC Function TMSA340Doc(aSemDUA, lColeta)

Local oDlgEsp
Local aButtons  := {}
Local cSemDua   := ""
Local oBut1      
Local oSemDUA             

DEFINE MSDIALOG oDlgEsp TITLE STR0017 FROM 9.8,00 TO 28,80 OF oMainWnd  //"Documentos sem Ocorrencias"

	If lColeta
		// Coleta.
		@ .5,.7 LISTBOX oSemDUA VAR cSemDUA FIELDS HEADER STR0018, STR0019 SIZE 280,130  //"Documento"###"Solicitante"
		oSemDUA:SetArray(aSemDUA)
		oSemDUA:bLine := {|| {aSemDUA[oSemDUA:nAt,1] , aSemDUA[oSemDUA:nAt,2] }}
	Else
		// Entrega.
		@ .5,.7 LISTBOX oSemDUA VAR cSemDUA FIELDS HEADER STR0018, STR0020, STR0021 SIZE 280,130  //"Documento"###"Remetente"###"Destinatario"
		oSemDUA:SetArray(aSemDUA)
		oSemDUA:bLine := {|| {aSemDUA[oSemDUA:nAt,1] , aSemDUA[oSemDUA:nAt,2], aSemDUA[oSemDUA:nAt,3]} }
	EndIf		

	DEFINE SBUTTON oBut1 FROM 4,287  TYPE 1 ACTION oDlgEsp:End() ONSTOP STR0022 ENABLE OF oDlgEsp //"Sair"
ACTIVATE MSDIALOG oDlgEsp CENTERED


Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA340Sta³ Autor ³Patricia A. Salomao    ³ Data ³17.09.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza Status dos Motoristas e Veiculos                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA340Sta(ExpC1,ExpC2,ExpC3,ExpC4)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Filial Origem                                      ³±±
±±³          ³ ExpC2 - Viagem                                             ³±±
±±³          ³ ExpC3 - Status Atual do Motorista / Veiculo                ³±±
±±³          ³ ExpC3 - Novo Status do Motorista / Veiculo                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSA340                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA340Sta(cFilOri,cViagem,cOldStatus,cNewStatus,lLibEntr)
	
Local aAreaDTO   := DTO->( GetArea() )
Local aAreaDTU   := DTU->( GetArea() )
Local aAreaDTR   := DTR->( GetArea() )
Local lLiberVei  := .T.
Local lLiberRbq  := .T.
Local cAliasQry  := GetNextAlias()
Local cNumLib    := ""
Default lLibEntr := .F.

// Procura veiculos e/ou motoristas relacionados e muda status para em aberto	
DTO->(dbSetOrder(2))
DTU->(dbSetOrder(2))
DTR->(dbSetOrder(1))
DTR->(MsSeek(xFilial("DTR")+cFilOri+cViagem))
While !DTR->(Eof()) .And. DTR->(DTR_FILIAL+DTR_FILORI+DTR_VIAGEM) ==  xFilial("DTR")+cFilOri+cViagem
	//-- Verifica se deverá liberar cavalo e motorista na entrada do veiculo na chegada final da viagem
	If lLibEntr
		lLiberRbq := .F.
		DA3->(DbSetOrder(1))
		If DA3->(MsSeek(xFilial("DA3")+DTR->DTR_CODVEI))
			DUT->(DbSetOrder(1))
			If DUT->(MsSeek(xFilial("DUT")+DA3->DA3_TIPVEI))
				If DUT->DUT_CATVEI <> StrZero(2,Len(DUT->DUT_CATVEI)) //-- Cavalo
					lLiberVei := .F.
				EndIf
			EndIf
		EndIf
	EndIf
	// Verifica STATUS dos VEICULOS
	If lLiberVei .And. !Empty(DTR->DTR_CODVEI) .And. DTU->(MsSeek(xFilial("DTU")+DTR->DTR_CODVEI+cOldStatus))
		cQuery := " SELECT MAX(DTU_NUMLIB) NUMLIB "
		cQuery += " FROM " + RetSqlName("DTU")
		cQuery += " WHERE DTU_FILVGS = '" + DTR->DTR_FILORI + "' "
		cQuery += " 	AND DTU_NUMVGS = '" + DTR->DTR_VIAGEM + "' "
		cQuery += " 	AND DTU_CODVEI = '" + DTR->DTR_CODVEI + "' "
		cQuery += " 	AND D_E_L_E_T_ = ' ' "
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.T.,.T.)
		If (cAliasQry)->(!Eof())
			cNumLib := (cAliasQry)->NUMLIB
		EndIf
		(cAliasQry)->(DbCloseArea())
		DbSelectArea("DTU")
		Reclock("DTU",.f.)
		DTU->DTU_STATUS := cNewStatus
		DTU->DTU_NUMLIB := cNumLib
		If cNewStatus == StrZero(2,Len(DTU->DTU_STATUS))  // Liberado
			DTU->DTU_DATLIB := dDataBase
			DTU->DTU_HORLIB := StrTran(Left(Time(),5),':','')
		EndIf
		MsUnlock()
	EndIf
	If lLiberRbq .And. !Empty(DTR->DTR_CODRB1) .And. DTU->(MsSeek(xFilial("DTU")+DTR->DTR_CODRB1+cOldStatus))
		cQuery := " SELECT MAX(DTU_NUMLIB) NUMLIB "
		cQuery += " FROM " + RetSqlName("DTU")
		cQuery += " WHERE DTU_FILVGS = '" + DTR->DTR_FILORI + "' "
		cQuery += " 	AND DTU_NUMVGS = '" + DTR->DTR_VIAGEM + "' "
		cQuery += " 	AND DTU_CODVEI = '" + DTR->DTR_CODRB1 + "' "
		cQuery += " 	AND D_E_L_E_T_ = ' ' "
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.T.,.T.)
		If (cAliasQry)->(!Eof())
			cNumLib := (cAliasQry)->NUMLIB
		EndIf
		(cAliasQry)->(DbCloseArea())
		DbSelectArea("DTU")
		Reclock("DTU",.f.)
		DTU->DTU_STATUS := cNewStatus
		DTU->DTU_NUMLIB := cNumLib
		If cNewStatus == StrZero(2,Len(DTU->DTU_STATUS))  // Liberado
			DTU->DTU_DATLIB := dDataBase
			DTU->DTU_HORLIB := StrTran(Left(Time(),5),':','')
		EndIf
		MsUnlock()
	EndIf
	If lLiberRbq .And. !Empty(DTR->DTR_CODRB2) .And. DTU->(MsSeek(xFilial("DTU")+DTR->DTR_CODRB2+cOldStatus))
		cQuery := " SELECT MAX(DTU_NUMLIB) NUMLIB "
		cQuery += " FROM " + RetSqlName("DTU")
		cQuery += " WHERE DTU_FILVGS = '" + DTR->DTR_FILORI + "' "
		cQuery += " 	AND DTU_NUMVGS = '" + DTR->DTR_VIAGEM + "' "
		cQuery += " 	AND DTU_CODVEI = '" + DTR->DTR_CODRB2 + "' "
		cQuery += " 	AND D_E_L_E_T_ = ' ' "
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.T.,.T.)
		If (cAliasQry)->(!Eof())
			cNumLib := (cAliasQry)->NUMLIB
		EndIf
		(cAliasQry)->(DbCloseArea())
		DbSelectArea("DTU")
		Reclock("DTU",.f.)
		DTU->DTU_STATUS := cNewStatus
		DTU->DTU_NUMLIB := cNumLib
		If cNewStatus == StrZero(2,Len(DTU->DTU_STATUS))  // Liberado
			DTU->DTU_DATLIB := dDataBase
			DTU->DTU_HORLIB := StrTran(Left(Time(),5),':','')
		EndIf
		MsUnlock()
	EndIf
	If lLiberVei
		DUP->(dbSetOrder(1))
		DUP->(MsSeek(xFilial("DUP")+cFilOri+cViagem+DTR->DTR_ITEM))
		// Verifica STATUS dos MOTORISTAS 
		While !DUP->(Eof()) .And. DUP->(DUP_FILIAL+DUP_FILORI+DUP_VIAGEM+DUP_ITEDTR) == xFilial("DUP")+cFilOri+cViagem+DTR->DTR_ITEM
			If !Empty(DUP->DUP_CODMOT) .And. DTO->(MsSeek(xFilial("DTO")+DUP->DUP_CODMOT+cOldStatus))
				cQuery := " SELECT MAX(DTO_NUMLIB) NUMLIB "
				cQuery += " FROM " + RetSqlName("DTO")
				cQuery += " WHERE DTO_FILVGS = '" + DUP->DUP_FILORI + "' "
				cQuery += " 	AND DTO_NUMVGS = '" + DUP->DUP_VIAGEM + "' "
				cQuery += " 	AND DTO_CODMOT = '" + DUP->DUP_CODMOT + "' "
				cQuery += " 	AND D_E_L_E_T_ = ' ' "
				cQuery := ChangeQuery(cQuery)
				DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.T.,.T.)
				If (cAliasQry)->(!Eof())
					cNumLib := (cAliasQry)->NUMLIB
				EndIf
				(cAliasQry)->(DbCloseArea())
				DbSelectArea("DTO")
				Reclock("DTO",.F.)
				DTO->DTO_STATUS := cNewStatus
				DTO->DTO_NUMLIB := cNumLib
				If cNewStatus == StrZero(2,Len(DTO->DTO_STATUS))  // Liberado
					DTO->DTO_DATLIB := dDataBase
					DTO->DTO_HORLIB := StrTran(Left(Time(),5),':','')
				EndIf
				MsUnlock()
			EndIf
			DUP->(dbSkip())
		EndDo
	EndIf
	DTR->(dbSkip())
EndDo

// Restaura areas originais
RestArea(aAreaDTO)
RestArea(aAreaDTU)
RestArea(aAreaDTR)

Return .T.          

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA340Vis³ Autor ³Patricia A. Salomao    ³ Data ³17.04.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Visualizacao do Encerramento                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA340Vis()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSA340                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA340Vis()

Private l140Auto := .F.
Private lPergF12 := .F.

If DTQ->DTQ_SERTMS == StrZero(1,Len(DTQ->DTQ_SERTMS)) .Or. DTQ->DTQ_SERTMS == StrZero(3,Len(DTQ->DTQ_SERTMS))
   TMSA141Mnt('DTQ', Recno(), 2)
Else
   TMSA140Mnt('DTQ', Recno(), 2)	
EndIf     

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A340AtuStat³ Autor ³Eduardo de Souza      ³ Data ³ 06/08/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se devera atualizar o status do veiculo/motorista.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A340AtuStat(ExpC1,ExpC2)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Filial Origem                                      ³±±
±±³          ³ ExpC2 - Viagem                                             ³±±
±±³          ³ ExpN3 - Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSA340                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function A340AtuStat(cFilOri, cViagem, nOpcx)

Local aAreaDTR := DTR->(GetArea())
Local aAreaDTQ := DTQ->(GetArea())
Local aAreaDTU := DTU->(GetArea())
Local cFilVge  := cFilOri
Local cVgeInt  := ""  
Local lAtuStat := .T.
Local aViagens := {} //Somente as Viagens Encerradas ou Somente as Viagens Não encerradas
Local aViagOri := {} //Todas as Viagens interligadas e a Viagem Original
Local nPos     := 0     
Local lExistInt:= .F.  
Local cCodVei  := ""  //Codigo do veiculo

DTQ->(DbSetOrder(2))
DTR->(DbSetOrder(1))

If DTR->(MsSeek(xFilial("DTR")+cFilOri+cViagem))
	cVgeInt := Iif(Empty(DTR->DTR_NUMVGE), DTR->DTR_FILORI+DTR->DTR_VIAGEM, DTR->DTR_FILVGE+DTR->DTR_NUMVGE) 
	cCodVei := DTR->DTR_CODVEI 
	// Verifica se existem viagens interligadas.
	DTR->(DbSetOrder(2))
	DTR->(MsSeek(xFilial("DTR")+cVgeInt))
	While DTR->(!Eof()) .And. (DTR->DTR_FILIAL+DTR->DTR_FILVGE+DTR->DTR_NUMVGE) == (xFilial("DTR")+cVgeInt) 
		//Não permite adicionar a viagem que esta sendo Encerrada 
    	If (DTR->DTR_FILORI+DTR->DTR_VIAGEM) <> (cFilOri+cViagem) .Or. nOpcx == 4
	 		If DTQ->(MsSeek(xFilial("DTQ")+DTR->DTR_FILORI+DTR->DTR_VIAGEM))
  				If  nOpcx == 3  //Encerramento     
	  				//No Encerramento se o Status da Viagem for diferente de Encerrada ou Cancelada 
  					If DTQ->DTQ_STATUS  <> StrZero(3 ,Len(DTQ->DTQ_STATUS)) .And.;
  					   DTQ->DTQ_STATUS  <> StrZero(9 ,Len(DTQ->DTQ_STATUS))
						Aadd(aViagens, {DTR->DTR_FILORI, DTR->DTR_VIAGEM})
					EndIf	 
  				Else  //Estorno   
	  				//No Estorno se o Status da Viagem for igual a Encerrada ou Cancelada  
  					If DTQ->DTQ_STATUS  == StrZero(3 ,Len(DTQ->DTQ_STATUS)) .Or.;
  					   DTQ->DTQ_STATUS  == StrZero(9 ,Len(DTQ->DTQ_STATUS))
						Aadd(aViagens, {DTR->DTR_FILORI, DTR->DTR_VIAGEM})
			 		EndIf
				EndIf
			EndIf
		EndIf
		lExistInt := .T.
		DTR->(dbSkip())
	EndDo
	
	//Verifica status da viagem original.  
	If lExistInt   
   		//Nao verifica  a viagem que está sendo encerrada.
    	If cVgeInt <> (cFilOri+cViagem) .Or. nOpcx == 4 //Quando existe viagem interligada e estorno da viagem original preenche o vetor aViagOri, que será usado na rotina logo abaixo
			DTR->(DbSetOrder(1))    
			If DTR->(MsSeek(xFilial("DTR")+cVgeInt))
				If DTQ->(MsSeek(xFilial("DTQ")+DTR->DTR_FILORI+DTR->DTR_VIAGEM))
					If  nOpcx == 3  //Encerramento
						If DTQ->DTQ_STATUS  <> StrZero(3 ,Len(DTQ->DTQ_STATUS)) .And.;
  					   	   DTQ->DTQ_STATUS  <> StrZero(9 ,Len(DTQ->DTQ_STATUS))  
							Aadd(aViagens, {DTR->DTR_FILORI, DTR->DTR_VIAGEM})
						EndIf	 
  			   		Else  //Estorno
						If DTQ->DTQ_STATUS  == StrZero(3 ,Len(DTQ->DTQ_STATUS)) .Or.;
  					   	   DTQ->DTQ_STATUS  == StrZero(9 ,Len(DTQ->DTQ_STATUS))  
							Aadd(aViagens, {DTR->DTR_FILORI, DTR->DTR_VIAGEM})
				   		EndIf 
					EndIf	
					Aadd(aViagOri, {DTR->DTR_FILORI, DTR->DTR_VIAGEM})
				EndIf
			EndIf			
		EndIf	
	EndIf
  
	//Se Encerramento, nao libera o veículo quando alguma viagem interligada ou original tem o Status diferente de encerrada ou cancelada
    //Se Estorno, não checa e não muda o Status do veículo quando alguma viagem interligada ou encerrada tem o status igual a Encerrada ou cancelada
	If Len(aViagens) > 0  
    	If nOpcx == 3 //Quando Encerramento mostrar Help
			Help(" ",1,"TMSA43016",,aViagens[1,1]+"-"+aViagens[1,2],3,1) // O Veiculo/Motorista digitado esta sendo utilizado na viagem :
		Endif
	    lAtuStat := .F. 
  	EndIf
EndIf   

//Quando Estorno de Viagens Interligadas, Verifica se o Veiculo esta reservado para uma viagem diferente 
//da viagem original.
If nOpcx == 4 .And. lExistInt 
	DTU->(dbSetOrder(2))
	If DTU->(MsSeek (xFilial("DTU")+cCodVei+StrZero(3 ,Len(DTU->DTU_STATUS)))) 
		If Ascan(aViagOri, {|x| x[1]+x[2] == DTU->DTU_FILVGE+DTU->DTU_NUMVGE}) == 0	
			lAtuStat := .T.  // Veiculo reservado para outra viagem diferente da viagem original
		EndIf
	Else
		lAtuStat := .T. //Veiculo nao está reservado mas pode ter sido liberado por uma outra viagem.		
	EndIf
EndIf

RestArea(aAreaDTR)
RestArea(aAreaDTQ)
RestArea(aAreaDTU)

Return lAtuStat

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA340Vei ³ Autor ³Eduardo de Souza      ³ Data ³ 10/08/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o veiculo/motorista esta 'Em Aberto'           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA340Vei()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSA340                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA340Vei(lHelp)
Local lContVei := GetMV('MV_CONTVEI',,.T.) // Parametro para verificar se o sistema devera' controlar veiculo/motorista
Local lEmViag  := GetMV("MV_EMVIAG",,.F.) // Utilizado para verificar se o veiculo esta em uso em outra viagem.
Local lRet     := .T.
Default lHelp  := .T.

DTR->(DbSetOrder(1))
If DTR->(MsSeek(xFilial('DTR') + DTQ->(DTQ_FILORI + DTQ_VIAGEM)))
	While !DTR->(Eof()) .And. DTR->(DTR_FILIAL + DTR_FILORI + DTR_VIAGEM) == xFilial('DTR') + DTQ->(DTQ_FILORI + DTQ_VIAGEM)
		If lRet .And. (lContVei .Or. lEmViag)
			//-- Veiculo Principal
			If !TMSEmViag(,,DTR->DTR_CODVEI, 1, lHelp)
				lRet := .F.
			EndIf
			//-- 1.o Reboque			
			If lRet .And. !Empty(DTR->DTR_CODRB1) .And. !TMSEmViag(,,DTR->DTR_CODRB1, 1, lHelp)
				Return(.F.)
			EndIf
			//-- 2.o Reboque
			If lRet .And. !Empty(DTR->DTR_CODRB2) .And. !TMSEmViag(,,DTR->DTR_CODRB2, 1, lHelp)
				Return(.F.)
			EndIf
			//-- Motoristas
			If lRet
				DUP->(DbSetOrder(1))
				If DUP->(MsSeek(xFilial('DUP') + DTQ->(DTQ_FILORI + DTQ_VIAGEM) + DTR->DTR_ITEM))
					Do While !DUP->(Eof()) .And. DUP->(DUP_FILIAL + DUP_FILORI + DUP_VIAGEM + DUP_ITEDTR) == xFilial("DUP") + DTQ->(DTQ_FILORI + DTQ_VIAGEM) + DTR->DTR_ITEM
						If lRet .And. !TMSEmViag(,,DUP->DUP_CODMOT, 2, lHelp)
							lRet := .F.
						EndIf
						DUP->(DbSkip())
					EndDo
				EndIf
			EndIf
		EndIf
		DTR->(DbSkip())
	EndDo
EndIf

Return(lRet)		

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSA340SX1³ Autor ³Gilson da Silva        ³ Data ³20/01/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inclui pergunta no sx1                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA340                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA340SX1()

Local aHelpPor := {}
Local aHelpSpa := {}
Local aHelpEng := {}

Aadd( aHelpPor, "Digite a quantidade de pernoite a ser ")
Aadd( aHelpPor, "paga ao proprietario do veiculo.      ")

Aadd( aHelpSpa, "Digite cuantas noches (pernoctacion)  ")
Aadd( aHelpSpa, "se pagara al dueño del vehiculo.      ")
	
Aadd( aHelpEng, "Type the overnight quantity to be paid")  
Aadd( aHelpEng, " to the owner of the vehicle.         ") 
PutSx1( "TMA340","01","Qtd. de Pernoite ?","¿Cant. de Noches ?","No. of overnights ?","mv_ch1","N",3,0,0,"G",;
		"Positivo()","","","","mv_par01","","","","","","","","","","","","","","","","",;
		aHelpPor,aHelpEng,aHelpSpa)  

    
aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
Aadd( aHelpPor, "Informe se libera  veículo e motorista")
Aadd( aHelpPor, " quando o parâmetro MV_CONTVEI estiver") 
Aadd( aHelpPor, " ativo.			                   ") 

Aadd( aHelpSpa, "Informe si Libera vehículo y conductor")
Aadd( aHelpSpa, "cuando el parámetro MV_CONTVEI        ") 
Aadd( aHelpSpa, "estuviera activo.                     ")
	
Aadd( aHelpEng, "Enter if releases vehicle and driver  ") 
Aadd( aHelpEng, " when parameter MV_CONTVEI is enable. ")
PutSx1( "TMA340","02","Libera Veículo/Motorista ?","¿Libera Veículo/Motorista ?","Libera Veículo/Motorista ?",;
        "mv_ch2","N",1,0,1,"C","",""   ,"","","mv_par02","Sim","Si","Yes","","Não","No","No",;
        "","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
Return   
 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A340VerDUD³ Autor ³Gilson da Silva		  ³ Data ³11.07.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se os novos registros que foram criados no DUD no ³±±
±±³          ³ momento do encerramento da viagem estão com o status em    ³±±
±±³          ³ aberto e verifica se o campo DUD_VIAGEM desses registros   ³±±
±±³          ³ está vazio.																  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A340VerDUD()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Filial onde encontra-se o documento.		   		  ³±±
±±³			 ³ ExpC2 - Viagem onde encontra-se o documento.	   			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lRet                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSA340                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function A340VerDUD()
Local aArea 	 := GetArea() 
Local cAliasTop := GetNextAlias()
Local cQuery    := ""
Local lRet      := .T. 

cQuery := "SELECT COUNT(*) NCOUNT FROM "+RetSqlName("DUD")+" DUD1 "
cQuery += " WHERE DUD1.DUD_FILIAL = '"+xFilial("DUD")+"'"
cQuery += "   AND DUD1.DUD_FILORI = '"+DTQ->DTQ_FILORI+"'"
cQuery += "   AND DUD1.DUD_VIAGEM = '"+DTQ->DTQ_VIAGEM+"'"
cQuery += "   AND EXISTS ( SELECT 1 FROM "+RetSqlName("DUD")+" DUD2"
cQuery += "                 WHERE DUD2.DUD_FILIAL  = '"+xFilial("DUD")+"'"
cQuery += "                   AND DUD2.DUD_FILDOC  = DUD1.DUD_FILDOC"
cQuery += "                   AND DUD2.DUD_DOC     = DUD1.DUD_DOC   "
cQuery += "                   AND DUD2.DUD_SERIE   = DUD1.DUD_SERIE "
cQuery += "                   AND DUD2.DUD_FILVGE  = '"+DTQ->DTQ_FILORI+"'"
cQuery += "                   AND DUD2.DUD_NUMVGE  = '"+DTQ->DTQ_VIAGEM+"'"
cQuery += "                   AND DUD2.DUD_VIAGEM <> ' ' "
cQuery += "                   AND DUD2.D_E_L_E_T_  = ' ')"
cQuery += " 	AND DUD1.D_E_L_E_T_ = ' '"
cQuery := ChangeQuery(cQuery)
DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasTop,.T.,.T.)
If (cAliasTop)->NCOUNT > 0 
	lRet := .F.   
EndIf	
(cAliasTop)->( DbCloseArea() )
RestArea(aArea)		
Return lRet		

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A340AtuDUD³ Autor ³Gilson da Silva		  ³ Data ³11.07.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Modifica o status do DUD para Cancelado e cria um novo     ³±±
±±³          ³ registro no DUD com o Status em aberto, vinculando-os      ³±±
±±³          ³ através dos campos DUD_FILVGE e DUD_NUMVGE.				     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A340AtuDUD()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSA340                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function A340AtuDUD()

Local aArea 	 := GetArea() 
Local cAliasTop := GetNextAlias()
Local cQuery    := ""                    
Local nCntFor   := 0
Local bCampo    := { |nCpo| Field(nCpo) } 
Local aCampos   := {}
Local cFilOri   := DTQ->DTQ_FILORI
Local cViagem   := DTQ->DTQ_VIAGEM
Local lDTX_SERMAN := DTX->(FieldPos("DTX_SERMAN")) > 0
Local lCpoCpl      := DUD->(FieldPos("DUD_SITCPL")) > 0

cQuery := "SELECT R_E_C_N_O_ NRECDUD FROM "
cQuery += RetSqlName("DUD")+" DUD "
cQuery += " WHERE DUD_FILIAL  = '"+xFilial("DUD")+"'" 
cQuery += "   AND DUD_FILORI  = '"+cFilOri+"'"
cQuery += "   AND DUD_VIAGEM  = '"+cViagem+"'" 
cQuery += "   AND DUD_STATUS  = '2'"   
cQuery += "   AND D_E_L_E_T_  = ' '" 
cQuery := ChangeQuery(cQuery)
DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasTop,.T.,.T.)

While (cAliasTop)->( !Eof() )

	DUD->(dbGoTo((cAliasTop)->NRECDUD))
	RecLock('DUD',.F.)
	DUD->DUD_STATUS := StrZero(9,Len(DUD->DUD_STATUS)) //--Cancelado
	MsUnLock()
     
   //-- Gerar um Novo DUD
	dbSelectArea("DUD")
	aCampos  := {}
	Aadd( aCampos, { 'DUD_FILORI', cFilAnt } )
	Aadd( aCampos, { 'DUD_FILATU', cFilAnt } )
	Aadd( aCampos, { 'DUD_FILVGE', cFilOri } )
	Aadd( aCampos, { 'DUD_NUMVGE', cViagem } )
	Aadd( aCampos, { 'DUD_STATUS', StrZero(1,Len(DUD->DUD_STATUS)) } )
	Aadd( aCampos, { 'DUD_VIAGEM', CriaVar('DUD_VIAGEM', .F.) } )  
	Aadd( aCampos, { 'DUD_MANIFE', CriaVar('DUD_MANIFE', .F.) } )
	If lDTX_SERMAN
		Aadd( aCampos, { 'DUD_SERMAN', CriaVar('DUD_SERMAN', .F.) } )
	EndIf
	Aadd( aCampos, { 'DUD_FILMAN', CriaVar('DUD_FILMAN', .F.) } )
	Aadd( aCampos, { 'DUD_SEQUEN', CriaVar('DUD_SEQUEN', .F.) } )
	
	If lCpoCpl
		Aadd( aCampos, { 'DUD_SITCPL', '1'           } )
		Aadd( aCampos, { 'DUD_MSGCPL', ''            } )
		Aadd( aCampos, { 'DUD_DATCPL', STOD(Space(8))} )
		Aadd( aCampos, { 'DUD_HORCPL', ''            } )
	EndIf
	
	TmsCopyReg( aCampos )
  
  	(cAliasTop)->( DbSkip() )  							
EndDo
(cAliasTop)->( DbCloseArea() )		
RestArea(aArea)		
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMA340Oper³ Autor ³ Vitor Raspa           ³ Data ³ 15.Nov.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Baixa a Viagem (Propria) ou Autoriza a Quitacao do Contrato ³±±
±±³          ³(Terceiro) junto a Operadora de Frotas                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³lRet := TMA340Oper(cExpC1, cExpC2, cExpC3, @aExpA1, nExpN1) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cExpC1 - Codigo da Operadora de Frotas                      ³±±
±±³          ³cExpC2 - Filial de Origem                                   ³±±
±±³          ³cExpC3 - Numero da Viagem                                   ³±±
±±³          ³aExpA1 - Array com as Mensagens de Erro (Por Referencia)    ³±±
±±³          ³lExpL1 - Indicador de Frota Propria (.T.)                   ³±±
±±³          ³nExpN1 - Opcao Selecionada (3-Encerramento / 5-Estorno      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico - .T. indica sucesso no processamento do metodo      ³±±    
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMA340Oper( cCodOpe, cFilOri, cViagem, aMsgErr, lFrotaProp, nOpcx, lFilial )
Local oObj
Local cXML      := '' 
Local cXmlNew   := ''
Local lRet      := .F.
Local cNumPc    := ''
Local aArea     := GetArea()
Local aAreaDTR  := DTR->(GetArea())
Local aAreaDT6  := DT6->(GetArea())
Local cTipo   := ''
Local lTMSXML   := GetMV( 'MV_TMSXML',, .F. )
Local nDocsOpe  := GetMV( 'MV_DOCSOPE',,999999) //-- Qtde. de Documentos que devem compor o XML de envio para a Operadora
Local nCount    := 0
Local lGerPdgPc := SuperGetMv("MV_TMSPDGP",,.F.) // Gera Pedido de Compra referente a Prestacao de servicos da Operadora
Local lTM340XML := ExistBlock('TM340XML')
Local cVsRepom  := SuperGetMV( 'MV_VSREPOM',, '1' ) 
Local aDocs		:= {}

Default lFilial   := .T.  //-- Identificacao para Local de quitacao

//-- Configura o tamanho do nome das Variaveis
SetVarNameLen( 255 )

DEG->(DbSetOrder(1))
lRet := DEG->(MsSeek(xFilial('DEG')+cCodOpe))

IF lRet .And. !lFilial .And. cVsRepom == '2' // Baixa antecipada --> Recebe documentos na filial porem irá quitar no posto
	If cCodOpe == '01' .And. nOpcx == 3		 // REPOM Tecnologia ## Encerramento da Viagem
		DUA->(DbSetOrder( 2 ))
		If DUA->( DbSeek( xFilial( 'DUA' ) + cFilOri + cViagem ) )  
			//-- Documentos da viagem para a Baixa Antecipada
			While DUA->( !Eof() .And. DUA_FILIAL = xFilial('DUA') .And. DUA_FILORI = cFilOri .And. DUA_VIAGEM = cViagem )
				
				DUD->(DbSetOrder(1))
				If DUD->(MsSeek(xFilial('DUD')+ DUA->DUA_FILDOC + DUA->DUA_DOC + DUA->DUA_SERIE))
					If DUD->DUD_SERTMS == StrZero(1,Len(DTQ->DTQ_SERTMS))
						cTipo:= '6'   //Ordem de Coleta
					Else
						DTC->(DbSetOrder(7))
						If DTC->(DbSeek(xFilial('DTC')+DUD->(DUD_DOC+DUD_SERIE+DUD_FILDOC)))
							cTipo:= Posicione('DC5',1,xFilial('DC5')+DTC->DTC_SERVIC,'DC5_DOCTMS')
							If cTipo $ ( '5', 'D', 'F', 'G')
								cTipo:= '3'  //Nota Fiscal
							Else
								cTipo:= '0'  //CTRC
							EndIf
						EndIf
					EndIf	
				EndIf
				Aadd( aDocs , {DUA->DUA_DOC,DUA->DUA_SERIE,DUA->DUA_FILDOC,cTipo} )						
				DUA->( DbSkip() )
			EndDo
		EndIf
		
		// Metodo de envio dos documentos para a operadora
		If !Empty(aDocs) 
			lRet := EnvDocOper( DEG->DEG_IDOPE, DEG->DEG_CODACE, DEG->DEG_URLWS, cFilOri+cViagem, , cFilOri, .F., , aDocs )
		Else             
			If DTQ->DTQ_TIPVIA == StrZero( 2, Len( DTQ->DTQ_TIPVIA ) ) 	//Vazia
				lRet:= .T.	
			EndIf	
		EndIf	
	Endif
	
ElseIf lRet .And. lFilial
	If cCodOpe == '01' //-- REPOM Tecnologia
		If nOpcx == 3 //-- Encerramento da Viagem
			If !lFrotaProp
				//-- XML para Autorizacao da Quitacao do contrato
				cXML += '<processo_transporte>'
				cXML += 	'<cliente_codigo>' + AllTrim(DEG->DEG_IDOPE) + '</cliente_codigo>'
				cXML += 	'<processo_cliente_codigo>' + cFilOri + cViagem + '</processo_cliente_codigo>'
				cXML += 	'<filial_codigo_cliente>' + cFilOri + '</filial_codigo_cliente>'
				cXML += 	'<processo_transporte_codigo>' + AllTrim(DTR->DTR_PRCTRA) + '</processo_transporte_codigo>'
				cXML += '</processo_transporte>'
			Else
				//-- XML para Baixa do Controle de Viagem
				cXML += '<processo_transporte>'
				cXML += 	'<processo_transporte_codigo>' + AllTrim(DTR->DTR_PRCTRA) + '</processo_transporte_codigo>'
				cXML += 	'<processo_cliente_codigo>' + cFilOri + cViagem + '</processo_cliente_codigo>
				cXML += 	'<processo_cliente_filial_codigo_cliente>' + cFilOri + '</processo_cliente_filial_codigo_cliente>
				cXML += 	'<filial_codigo_cliente/>'
				cXML +=		'<documentos>'
				DUD->(DbSetOrder(2))
				If DUD->(MsSeek(xFilial('DUD')+ cFilOri + cViagem))
					While DUD->(DUD_FILIAL+DUD_FILORI+DUD_VIAGEM) == xFilial('DTR')+DTR->(DTR_FILORI+DTR_VIAGEM)
						If nCount < nDocsOpe
							cXML += 		'<documento>'
							cXML += 			'<documento_codigo>' + AllTrim(DUD->DUD_DOC) + '</documento_codigo>'
							cXML += 			'<serie>' +AllTrim(DUD->DUD_SERIE) + '</serie>'
							cXML += 			'<filial_codigo_cliente>' + DUD->DUD_FILORI + '</filial_codigo_cliente>'
							
							
							If DUD->DUD_SERTMS == StrZero(1,Len(DTQ->DTQ_SERTMS))
								cTipo:= '6'   //Ordem de Coleta
							Else
								DTC->(DbSetOrder(7))
								If DTC->(DbSeek(xFilial('DTC')+DUD->(DUD_DOC+DUD_SERIE+DUD_FILDOC)))
									cTipo:= Posicione('DC5',1,xFilial('DC5')+DTC->DTC_SERVIC,'DC5_DOCTMS')
									If cTipo $ ( '5', 'D', 'F', 'G')
										cTipo:= '3'  //Nota Fiscal
									Else
										cTipo:= '0'  //CTRC
									EndIf
								EndIf
							EndIf	
							
							cXML +=				'<tipo>' + cTipo + '</tipo>'								
							cXML +=				'<data>' + DtoC(DT6->DT6_DATEMI) + '</data>'
							cXML +=				'<ocorrencia_data/>'
							cXML +=				'<ocorrencia_codigo/>'
							cXML += 		'</documento>'
						EndIf
						DUD->(DbSkip())
						nCount++
					EndDo
				EndIf
				cXML +=		'</documentos>'
				cXML += '</processo_transporte>'
			EndIf
				
		Else //-- Estorno do Encerramento
			If !lFrotaProp
				If Aviso(STR0024, STR0028 + DTR->DTR_PRCTRA, {STR0013,STR0014},,STR0016) == 1 //-- "Apos o estorno do encerramento desta viagem, deve ser realizado o estorno da Autoriazacao de Quitacao e da Quitacao deste Contrato pelo site da Operadora de Frotas. Processo No.: "
					lRet := .T.
				EndIf
			Else
				//-- XML para estorno da Baixa de Controle de Viagem
				cXML += '<processo_transporte>'
				cXML += 	'<processo_transporte_codigo>' + AllTrim(DTR->DTR_PRCTRA) + '</processo_transporte_codigo>'
				cXML += 	'<processo_cliente_codigo>' + cFilOri + cViagem + '</processo_cliente_codigo>'
				cXML +=		'<processo_cliente_filial_codigo_cliente/>'
				cXML += '</processo_transporte>'
			EndIf
		EndIf  
		
		If lTM340XML   	
			cXmlNew := Execblock("TM340XML",.F.,.F.,{cXML})
			If ValType( cXmlNew ) == 'C'
				cXML := cXmlNew
			EndIf			 	           
		EndIf
		
		//-- Remove os Acentos e Caracteres especiais
		cXML := TMSNoAcento( cXML )
		
		//-- Gera XML em disco
		If lTMSXML
			If nOpcx == 3 
				If !lFrotaProp
					TMSLogXML( cXML, 'AutorizaQuitacao.XML' )
				Else
					TMSLogXML( cXML, 'BaixaControleViagem.XML' )
				EndIf
			Else
            	If lFrotaProp
            		TMSLogXML( cXML, 'EstornoBaixaControleViagem.XML' )
            	EndIf
			EndIf
		EndIf		

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ACIONA O WEBSERVICE PARA CANCELAR O CONTROLE DE VIAGEM³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oObj := WSIntegracao():New()
		oObj:cStrCliente           := AllTrim(DEG->DEG_IDOPE)
		oObj:cStrAssinaturaDigital := AllTrim(DEG->DEG_CODACE)
		oObj:cStrXMLIn             := cXML
		oObj:_URL                  := DEG->DEG_URLWS //-- Seta a URL conforme cadastro da Operadora
		
		If nOpcx == 3
			If !lFrotaProp
				If oObj:AutorizaQuitacao()
					If oObj:lAutorizaQuitacaoResult
						//-- Atualiza Log de Transacoes
						TMSGerLog( cCodOpe, 'AT', 'E', DTQ->(DTQ_FILIAL+DTQ_VIAGEM), 'DTQ', '0' )
						//-- Caso a quitacao seja autorizada, processa a quitacao:
						lRet := TMA251Oper( cCodOpe, cFilOri, cViagem, @aMsgErr,,,,.T.)
						If lRet .And. lGerPdgPc
							//-- Gera Pedido de Compra referente a Prestacao de servicos da Operadora
							cNumPc := TMSOPdgPC( cCodOpe, cFilOri, cViagem, 3 )
							If !Empty(cNumPc)
								DTR->(DbSetOrder(1))
								If DTR->(MsSeek(xFilial('DTR') + cFilOri + cViagem))
									RecLock('DTR',.F.)
									DTR->DTR_OPERPC := cNumPc
									MsUnLock()
								EndIf
							EndIf
						EndIf
	        		Else
						aMsgErr := TMSErrOper(cCodOpe, oObj:cStrXMLErr, '1')
						lRet := .F.
					EndIf
				Else
					aMsgErr := TMSErrOper(cCodOpe,, '2')
					lRet := .F.
				EndIf
			Else
				If oObj:BaixaControleViagem()
					If oObj:lBaixaControleViagemResult
						//-- Atualiza Log de Transacoes
						TMSGerLog( cCodOpe, 'BX', 'E', DTQ->(DTQ_FILIAL+DTQ_VIAGEM), 'DTQ', '0' )
						//-- Gera Pedido de Compra referente a Prestacao de servicos da Operadora
						If lGerPdgPc
							cNumPc := TMSOPdgPC( cCodOpe, cFilOri, cViagem, 3 )
							If !Empty(cNumPc)
								DTR->(DbSetOrder(1))
								If DTR->(MsSeek(xFilial('DTR') + cFilOri + cViagem))
									RecLock('DTR',.F.)
									DTR->DTR_OPERPC := cNumPc
									MsUnLock()
								EndIf
							EndIf
						EndIf
						lRet := .T.
	        		Else
						aMsgErr := TMSErrOper(cCodOpe, oObj:cStrXMLErr, '1')
						lRet := .F.
					EndIf
				Else
					aMsgErr := TMSErrOper(cCodOpe,, '2')
					lRet := .F.
				EndIf
			EndIf
        
		Else
			If lFrotaProp
				If oObj:EstornoBaixaControleViagem()
					If oObj:lEstornoBaixaControleViagemResult
						//-- Atualiza Log de Transacoes
						TMSGerLog( cCodOpe, 'BX', 'E', DTQ->(DTQ_FILIAL+DTQ_VIAGEM), 'DTQ', '1' )
						//-- Exclui o Pedido de compra
						If lGerPdgPc
							TMSOPdgPC( cCodOpe, cFilOri, cViagem, 5 )
							DTR->(DbSetOrder(1))
							If DTR->(MsSeek(xFilial('DTR') + cFilOri + cViagem))
								RecLock('DTR',.F.)
								DTR->DTR_OPERPC := Space(Len(DTR->DTR_OPERPC))
								MsUnLock()
							EndIf
						EndIf	
						lRet := .T.
					Else
						aMsgErr := TMSErrOper(cCodOpe, oObj:cStrXMLErr, '1')
						lRet := .F.
					EndIf
				Else
					aMsgErr := TMSErrOper(cCodOpe,, '2')
					lRet := .F.
				EndIf
			Else
				//-- Exclui o Pedido de compra
				If lGerPdgPc
					TMSOPdgPC( cCodOpe, cFilOri, cViagem, 5 )
					DTR->(DbSetOrder(1))
					If DTR->(MsSeek(xFilial('DTR') + cFilOri + cViagem))
						RecLock('DTR',.F.)
						DTR->DTR_OPERPC := Space(Len(DTR->DTR_OPERPC))
						MsUnLock()
					EndIf
				EndIf	

				//-- Elimina as informacoes processadas pela quitacao do contrato na Operadora
				DES->(DbSetOrder(1))
				If DES->(MsSeek(xFilial('DES') + cFilOri + cViagem))
					RecLock('DES',.F.)
					DES->DES_DATQTC := CtoD(Space(08))
					DES->DES_HORQTC := ''
					DES->DES_VALSAQ := 0
					DES->DES_VALCON := 0
					DES->DES_SALPAG := 0
					DES->DES_STATUS := '1' //-- Quitacao em Aberto
					MsUnLock()
				EndIf
			EndIf
		EndIf
	EndIf
EndIf

//-- Configura o tamanho do nome das Variaveis
SetVarNameLen( 10 )

RestArea(aArea)
RestArea(aAreaDTR)
RestArea(aAreaDT6)
Return( lRet )				


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuD340  ³ Autor ³ Marco Bianchi         ³ Data ³01/09/2006³±±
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
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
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

Function MenuD340()
     
Private aRotina	:= {	{ STR0002 ,'TMSXPesqui',0,1,0,.F.},;		 	//'Pesquisar'
								{ STR0003 ,'TMSA340Vis',0,2,0,NIL},; 			//'Visualizar'
								{ STR0004 ,'TMSA340Mnt',0,4,0,NIL},; 			//'Encerrar'
								{ STR0011 ,'TMSA340Mnt',0,5,0,NIL},; 			//'Estornar'
								{ STR0023 ,'TMSA140Fbr',0,1,0,NIL},; 			//'Status'
								{ STR0005 ,'TMSA140Leg',0,6,0,.F.} } 			//'Legenda'


If ExistBlock("TMA340MNU")
	ExecBlock("TMA340MNU",.F.,.F.)
EndIf

Return(aRotina)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA340Rdp³ Autor ³Andre Godoi				  ³ Data ³04.10.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se os documentos pertence ao redespacho e se 	  ³±±
±±³          ³ o mesmo esta em status de "Indicado para Entrega"			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³  					                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. Em caso de pertencer	                                ³±±
±±³			 ³ .F. Em caso de Nao pertencer	                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSA340Grv                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSA340Rdp()
Local aAreaDT6 := DT6->(GetArea())    
Local cCodOco  := PadR(SuperGetMv('MV_OCORRDP',,""), TamSx3('DUA_CODOCO')[1])
Local lRet     := .F.
Local lRedesp  := AliasInDic('DFV')

If lRedesp
	DFV->( DbSetOrder( 2 ) )	//-- Qdo existe doc de redespacho, a viagem pode ser encerrada normalmente.
	If DFV->( MsSeek( xFilial("DFV") + DUD->(DUD_FILDOC+DUD_DOC+DUD_SERIE)))
		DUA->(DbSetOrder(3))
		If DUA->(MsSeek(xFilial('DUA') + cCodOco + DUD->(DUD_FILDOC+DUD_DOC+DUD_SERIE)))
			//-- Documento indicado p/ entrega
			lRet	:= .T.
		EndIf
	EndIf
EndIf

RestArea(aAreaDT6)
Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³T340VerRdp³ Autor ³Andre Godoi            ³ Data ³29.10.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se os documentos pertence ao redespacho e se 	  ³±±
±±³          ³ o mesmo esta em status de "Indicado para Entrega"		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A340RetDUD()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. Em caso de pertencer	                                  ³±±
±±³			 ³ .F. Em caso de Nao pertencer	                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSA340                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function T340VerRdp()    
Local lRet		 	:= .F.
Local cAliasQry  	:= GetNextAlias()
Local cQuery		:= ''
Local nQtdDoc		:= 0 
	
DTY->(DbSetOrder(2))

If DTY->(MsSeek( xFilial('DTY') + DTQ->(DTQ_FILORI + DTQ_VIAGEM)))

	cQuery :=" SELECT COUNT(*) DUDQTD FROM " + RetSqlName('DUD')
	cQuery +=" 		WHERE DUD_FILIAL = '" + xFilial('DUD') + "' "
	cQuery +=" 		  AND	DUD_FILORI = '" + DTQ->(DTQ_FILORI) + "' "
	cQuery +=" 		  AND	DUD_VIAGEM = '" + DTQ->(DTQ_VIAGEM) + "' "   
	cQuery +=" 		  AND	DUD_NUMRED <> ' ' "
	cQuery +=" 		  AND D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.T.,.T.)
	nQtdDoc	:=	(cAliasQry)->DUDQTD
	(cAliasQry)->(DbCloseArea())

	If nQtdDoc > 0
		lRet := .T.
	EndIf

EndIf

Return ( lRet )         
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³T340VerDoc³ Autor ³Andre Godoi            ³ Data ³29.10.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se existe apontento de ocorrencia diferente de 	  ³±±
±±³			 ³	informativa para o documento.									 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ 				                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. Em caso de Existir		                                ³±±
±±³			 ³ .F. Em caso de Nao Existir		                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSA340                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function T340VerDoc()    
Local lRet		 	:= .F.
Local cAliasQry  	:= GetNextAlias()
Local cQuery		:= ''
Local nQtdDoc		:= 0
Local lTM340OCO   := ExistBlock("TM340OCO")	
Local nQtdPe      := 0

cQuery :=" SELECT COUNT(*) DUAQTD "
cQuery += "     FROM " + RetSqlName('DUA') + " DUA, " + RetSqlName("DT2") + " DT2"
cQuery +=" 		WHERE DUA.DUA_FILIAL = '" + xFilial('DUA') + "' "
cQuery +=" 		  AND	DUA.DUA_FILORI = '" + DUD->(DUD_FILORI) + "' "
cQuery +=" 		  AND	DUA.DUA_VIAGEM = '" + DUD->(DUD_VIAGEM) + "' "   
cQuery +=" 		  AND DUA.DUA_FILDOC = '" + DUD->(DUD_FILDOC) + "' "
cQuery +=" 		  AND DUA.DUA_DOC	   = '" + DUD->(DUD_DOC) 	 + "' "
cQuery +=" 		  AND DUA.DUA_SERIE  = '" + DUD->(DUD_SERIE) 	 + "' "
cQuery +=" 		  AND DT2.DT2_FILIAL = '" + xFilial('DT2') + "' "
cQuery +=" 		  AND DT2.DT2_CODOCO = DUA.DUA_CODOCO "
cQuery +=" 		  AND DT2.DT2_TIPOCO <>'05'"	// Tem que ser diferente de informativa.
cQuery +=" 		  AND DT2.D_E_L_E_T_ <> '*'"
cQuery +=" 		  AND DUA.D_E_L_E_T_ <> '*'"
cQuery := ChangeQuery(cQuery)
DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.T.,.T.)
nQtdDoc	:=	(cAliasQry)->DUAQTD

(cAliasQry)->(DbCloseArea())    

If lTM340OCO
  nQtdPe := ExecBlock("TM340OCO",.F.,.F., {DUD->DUD_FILORI, DUD->DUD_VIAGEM, DUD->DUD_FILDOC, DUD->DUD_DOC, DUD->DUD_SERIE, nQtdDoc })
  If ValType(nQtdPe) == "N"
    nQtdDoc := nQtdPe
  EndIf
EndIf		

If nQtdDoc >= 1
	lRet := .T.
EndIf

Return ( lRet )
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³AjustaHelp    ³ Autor ³ Katia                 ³ Data ³ 20.05.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ajuste de Help's de campos e rotina                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaHelp()

Local aHlpPor1    :=  {"Encerramento somente permitido em ","viagens em Trânsito ou Chegada Parcial"}
Local aHlpIng1    :=  {"Closure allowed only in","trips in Partial Transit or Arrival"}
Local aHlpEsp1    :=  {"Cierre solamente permitido em","viaje en transito o llegada Parcial"}

Local aHlpPor3    :=  {"Estorno nao sera realizado, pois existem"," documentos da viagem atual já"," vinculados em uma outra viagem."}
Local aHlpIng3    :=  {"Estorno nao sera realizado, pois existem"," documentos da viagem atual já"," vinculados em uma outra viagem."}
Local aHlpEsp3    :=  {"Estorno nao sera realizado, pois existem"," documentos da viagem atual já"," vinculados em uma outra viagem."}

Local aHlpPor4    :=  {'O Encerramento da Viagem não poderá','ser estornado, pois o Contrato de','Carreteiro vinculado a viagem já','foi baixado!'}
Local aHlpIng4    :=  {'The Closing of the Trip could not','be reversed, therefore the Contract of','entailed Carreteiro the trip already',' was lowered!' }
Local aHlpEsp4    :=  {'¡El cierre del viaje no podría ser','invertido, por lo tanto el contrato de','Carreteiro exigido el viaje fue',' bajado ya!'}

Local aHlpPor5    :=  {'A viagem nao será encerrada','automaticamente pois existem Operações',' nao Apontadas.'}
Local aHlpIng5    :=  {}
Local aHlpEsp5    :=  {} 

Local aHlpPor6    :=  {'Apontar as operações em aberto ou','verifique o parametro MV_PCANOP.'}
Local aHlpIng6    :=  {}
Local aHlpEsp6    :=  {}

Local aHlpPor7    :=  {'Existe contrato de redespacho','gerado para esta viagem.'}
Local aHlpIng7    :=  {'There is a redispach contract','generated for this trip.'}
Local aHlpEsp7    :=  {'Existe contrato de redespacho','generado para este viaje.'} 

Local aHlpPor8    :=  {'Verifique o contrato do redespacho.'}
Local aHlpIng8    :=  {}
Local aHlpEsp8    :=  {}

PutHelp("PTMSA34012",aHlpPor1,aHlpIng1,aHlpEsp1,.F.)
PutHelp("PTMSA34013",aHlpPor3,aHlpIng3,aHlpEsp3,.F.)
PutHelp('PTMSA34014',aHlpPor4,aHlpIng4,aHlpEsp4,.F.)
PutHelp('PTMSA34015',aHlpPor7,aHlpIng7,aHlpEsp7,.T.)
PutHelp('STMSA34015',aHlpPor8,aHlpIng8,aHlpEsp8,.T.)
PutHelp('PTMSA34016',aHlpPor5,aHlpIng5,aHlpEsp5,.F.)
PutHelp('STMSA34016',aHlpPor6,aHlpIng6,aHlpEsp6,.F.)

Return
