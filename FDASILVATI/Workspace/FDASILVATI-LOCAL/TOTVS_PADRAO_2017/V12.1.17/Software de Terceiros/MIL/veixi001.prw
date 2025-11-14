// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 60     º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#Include "PROTHEUS.CH"
#Include "VEIXI001.CH"

/*/{Protheus.doc} mil_ver()
    Versao do fonte modelo novo

    @author Andre Luis Almeida
    @since  27/10/2017
/*/
Static Function mil_ver()
	If .F.
		mil_ver()
	EndIf
Return "007396_1"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ VEIXI001 º Autor ³ Andre Luis / Rubens º Data ³  30/03/10  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Fases do Atendimento Modelo 2 - Novo                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Veiculos                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VEIXI001( cNumAte , nOpc )
Local cMsg        := ""
Local nCntFor     := 0
Local cFaseAte    := ""
Local nRet        := 0
Local lInterrompe := .f. // Interromper o processo
Local lImprimir   := .f.
Local lRet        := .f.
Local cSerie      := ""
Local nRecVVA     := 0
Local aVVAs       := {}
Local nPosVVA     := 0
Local cObsAnt     := ""
Local lOkTit      := .f.
Local lVV0_GERFIN := ( VV0->(FieldPos("VV0_GERFIN")) > 0 ) // Campo que controla se gerou FINANCEIRO (Titulos)
Private lCPagPad  := ( GetNewPar("MV_MIL0016","0") == "1" ) //Utiliza no Atendimento de Veículos, Condição de Pagamento da mesma forma que no Faturamento Padrão do ERP? (0=Não / 1= Sim) - Chamado CI 001985
Private lIntLoja  := ( Substr(GetNewPar("MV_LOJAVEI","NNN"),3,1) == "S" )
Private cTitAten  := IIf(lIntLoja,"2",left(GetNewPar("MV_TITATEN","0"),1))

// Configura integração com LOJA e Momento de criacao do titulo no financeiro 
If lCPagPad // Condição de Pagto Padrão (igual ao Faturamento)
	//
 	lIntLoja := .f.
	cTitAten := "0" // geração de Títulio na Finalização do Atendimento
	//
EndIf
//

DbSelectArea("VV9")
DbSetOrder(1)
If !DbSeek(xFilial("VV9")+cNumAte)
	MsgStop(STR0001+" "+cNumAte,STR0003+" - VV9") // Atendimento nao encontrado: / Atencao
	Return .f.
EndIf
DbSelectArea("VV0")
DbSetOrder(1)
If !DbSeek(xFilial("VV0")+cNumAte)
	MsgStop(STR0001+" "+cNumAte,STR0003+" - VV0") // Atendimento nao encontrado: / Atencao
	Return .f.
EndIf
DbSelectArea("VVA")
DbSetOrder(1)
If !DbSeek(xFilial("VVA")+cNumAte)
	MsgStop(STR0001+" "+cNumAte,STR0003+" - VVA") // Atendimento nao encontrado: / Atencao
	Return .f.
EndIf
nRecVVA := VVA->(Recno())
While !VVA->(Eof()) .and. VVA->VVA_FILIAL == xFilial("VVA") .and. VVA->VVA_NUMTRA == cNumAte
	aAdd(aVVAs,{ VVA->VVA_CHAINT , VVA->VVA_CHASSI , VVA->(RecNo()) , VVA->VVA_CODTES })
	VVA->(dbSkip())
EndDo
VVA->(dbGoTo(nRecVVA))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cancelamento do Atendimento                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 5 // Cancelar
	VXI001CANCEL(cNumAte,nOpc,aVVAs)
	Return .t.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validar se o(s) Veiculo(s) esta(o): VENDIDO ou EM REMESSA ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !VXI001VLVEI(aVVAs)
	Return .f.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Quando integrado com o Venda Direta validar VENDEDOR      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lIntLoja
	If VV0->(FieldPos("VV0_VENVDI")) > 0 .and. Empty(VV0->VV0_VENVDI)
		MsgStop(STR0029,STR0003) // Necessario informar o vendedor a ser utilizado na Venda Direta. Este campo sera considerado na integracao do Atendimento com a rotina de Venda Direta. / Atencao
		Return .f.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicio da Validacao das Fases do Atendimento              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFaseAte := VXI001GETFASE() // "AX1PXOXLXFX" // X=Chamada do Ponto de Entrada entre as Fases

cFaseAtu := VV9->VV9_STATUS
If cFaseAtu == "R" // Reprovado
	cFaseAtu := "1" // Validar novamente Limite Credito / Minimo Comercial e passar para Pendente Aprovacao
ElseIf cFaseAtu == "F" // Finalizado
	MsgStop(STR0002+" "+cNumAte,STR0003) // O atendimento ja esta faturado. / Atencao
	return .f.
EndIf
nPos := At(VV9->VV9_STATUS,cFaseAte)
if nPos < 1
	nPos := 1
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se o atendimento nao estiver com STATUS A (Aberto), avanca uma fase automaticamente ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cFaseAtu <> "A"
	nPos ++
EndIf

For nCntFor := nPos to Len(cFaseAte)
	
	
	lInterrompe := .f.
	lImprimir   := .f.
	
	
	cFaseAtu := Subs(cFaseAte,nCntFor,1) // "AX1PXOXLXFX" // X=Chamada do Ponto de Entrada entre as Fases
	

	If cFaseAtu $ "A1POLF"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verificar se o(s) Veiculo(s) esta(o): VENDIDO ou EM REMESSA em TODAS as FASES (A1POLF) do Atendimento ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !VXI001VLVEI(aVVAs)
			Return .f.
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verificar se o Cliente esta Bloqueado em TODAS as FASES (A1POLF) do Atendimento                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !VXI001VLCLI()
			Return .f.
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Chama Ponto de Entrada ( Customizacao antes de cada fase do Atendimento )                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ExistBlock("VX001AFA")
			lInterrompe := ExecBlock("VX001AFA",.f.,.f.,{VV9->VV9_NUMATE,VV9->VV9_STATUS})
			If lInterrompe
				Return .f.
			EndIf
		EndIf
	
	EndIf
	
	
	
	Do Case
		
		
		
		Case cFaseAtu == "A" // ATENDIMENTO ABERTO
			If VXI001VLCEV(VV0->VV0_CODVEN)
				Begin Transaction
				VEIVM130TAR(VV9->VV9_NUMATE,"1","1",VV9->VV9_FILIAL) // Tarefas:  1-Gravacao / 1-Atendimento
				End Transaction
			Else
				Return .f.
			EndIf
			
			
		Case cFaseAtu == "1" // Checar Limite de Credito do Cliente
			If "V" $ GetMv("MV_CHKCRE") // Veiculos
				If !FGX_AVALCRED(VV9->VV9_CODCLI,VV9->VV9_LOJA,VV0->VV0_VALTOT,.t.)
					Help("  ",1,"LIMITECRED")
					Return .f.
				EndIf
			EndIf
			
			
			
		Case cFaseAtu == "P" // ATENDIMENTO PENDENTE APROVACAO
			If VX002DTTIT(VV9->VV9_NUMATE) // Valida as Datas dos Titulos
				Begin Transaction
				VEIVM130TAR(VV9->VV9_NUMATE,"4","1",VV9->VV9_FILIAL) // Tarefas: 4-Pendente Aprovacao / 1-Atendimento
				// Reserva do Veiculo na Fase 2-Pendente Aprovacao
				For nPosVVA := 1 to len(aVVAs)
					If !Empty(aVVAs[nPosVVA,1]) // Possui VVA_CHAINT
						VEIXX004(nOpc,VV9->VV9_NUMATE,aVVAs[nPosVVA,1],"2") 
					EndIf
				Next
				//
				VXI001ATU(VV9->VV9_NUMATE,cFaseAtu)
				End Transaction
			Else
				Return .f.
			EndIf
			
			
			
		Case cFaseAtu == "O" // ATENDIMENTO PRE-APROVADO
			If VX002DTTIT(VV9->VV9_NUMATE) // Valida as Datas dos Titulos
				nRet := VEIXX013(VV9->VV9_NUMATE,1) // Pre-Aprovacao
				If nRet > 0
					Begin Transaction
					If nRet == 1 // Pre-Aprovou
						VEIVM130TAR(VV9->VV9_NUMATE,"5","1",VV9->VV9_FILIAL) // Tarefas: 5-Pre-Aprovado / 1-Atendimento
						// Reserva do Veiculo na Fase 3-Pre-Aprovado
						For nPosVVA := 1 to len(aVVAs)
							If !Empty(aVVAs[nPosVVA,1]) // Possui VVA_CHAINT
								VEIXX004(nOpc,VV9->VV9_NUMATE,aVVAs[nPosVVA,1],"3") 
							EndIf
						Next
						// 
						If cTitAten == "1" // Geracao de Titulos na 1=Pre-Aprovacao
							If !VEIXI002(VV9->VV9_NUMATE,.f.,.f.,.t.,"",.f.,cFaseAtu) // Geracao de Pedido (.F.) , NF (.F.) e Titulos (.T.)
								lInterrompe := .t.
							EndIf
						EndIf
						If !lInterrompe
							VXI001ATU(VV9->VV9_NUMATE,cFaseAtu)
						EndIf
					Else // Reprovou a Pre-Aprovacao
						VXI001ATU(VV9->VV9_NUMATE,"R")
						lInterrompe := .t.
					EndIf
					End Transaction
				Else // Cancelou a Pre-Aprovacao
					Return .f.
				EndIf
			Else // Datas dos Titulos com Divergencias
				Return .f.
			EndIf
			
			
			
		Case cFaseAtu == "L" // ATENDIMENTO APROVADO
			If VX002DTTIT(VV9->VV9_NUMATE) // Valida as Datas dos Titulos
				If !VEIVM130TAR(VV9->VV9_NUMATE,"0A","1",VV9->VV9_FILIAL) // 0A-Verifica/Valida na Aprovacao / 1-Atendimento
					Return .f.
				EndIf
				nRet :=  VEIXX013(VV9->VV9_NUMATE,2) // Aprovacao
				If nRet > 0
					Begin Transaction
					If nRet == 1 // Aprovou
						VEIVM130TAR(VV9->VV9_NUMATE,"6","1",VV9->VV9_FILIAL) // Tarefas: 6-Aprovado / 1-Atendimento
						// Reserva do Veiculo na Fase 4-Aprovado
						For nPosVVA := 1 to len(aVVAs)
							If !Empty(aVVAs[nPosVVA,1]) // Possui VVA_CHAINT
								VEIXX004(nOpc,VV9->VV9_NUMATE,aVVAs[nPosVVA,1],"4") 
							EndIf
						Next
						// 
						If VX002ORC(VV9->VV9_NUMATE) // Gerar Orcamento na Acao de Vendas
							If cTitAten == "2" .or. ( lIntLoja .and. Empty(VV0->VV0_PESQLJ) ) // Geracao de Titulos na 2=Aprovacao ou Integrado com o Loja
								If !VEIXI002(VV9->VV9_NUMATE,.f.,.f.,.t.,"",.f.,cFaseAtu) // Geracao de Pedido (.F.) , NF (.F.) e Titulos (.T.)
									lInterrompe := .t.
								EndIf
							EndIf
						Else // Cancelou a Aprovacao
							lInterrompe := .t.
						EndIf
						If !lInterrompe
							VXI001ATU(VV9->VV9_NUMATE,cFaseAtu)
						EndIf
					Else // Reprovou a Aprovacao
						VXI001ATU(VV9->VV9_NUMATE,"R")
						lInterrompe := .t.
					EndIf
					End Transaction
				Else // Cancelou a Aprovacao
					Return .f.
				EndIf
			Else // Datas dos Titulos com Divergencias
				Return .f.
			EndIf
			
			
			
		Case cFaseAtu == "F" // ATENDIMENTO FINALIZADO
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Integrado com o Loja - Verifica venda finalizada  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lIntLoja .and. !Empty(VV0->VV0_PESQLJ)
				SL1->(DbSetOrder(1))
				If SL1->(DbSeek( xFilial("SL1") + VV0->VV0_PESQLJ ))
					If Empty(SL1->L1_DOCPED+SL1->L1_SERPED)
						MsgInfo(STR0024,STR0003) // Para faturar este Atendimento, favor Finalizar o Orcamento de Venda Direta! / Atencao
						Return .f.
					EndIf
				EndIf
			EndIf
			
			For nPosVVA := 1 to len(aVVAs)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se existe VVA_CHAINT                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Empty(aVVAs[nPosVVA,1]) // Nao Possui VVA_CHAINT
					MsgStop(STR0006,STR0003) // Impossivel faturar Atendimento sem chassi! / Atencao
					Return .f.
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verificar se o Veiculo esta Consignado ou Remessa ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cMsg := ""
				VV1->(DbSetOrder(1))
				VV1->(DbSeek(xFilial("VV1")+aVVAs[nPosVVA,1]))
				If VV1->VV1_SITVEI == "3" // Remessa
					cMsg := STR0007 // Veiculo em Remessa!
				ElseIf VV1->VV1_SITVEI == "4" // Consignado
					cMsg := STR0008 // Veiculo Consignado!
				EndIf
				If !Empty(cMsg)
					Aviso(STR0004,cMsg, {STR0009} , 3) // Impossivel continuar! / OK
					Return .f.
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Validacao do Veiculo                              ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !VEIXX012(2,,aVVAs[nPosVVA,1],aVVAs[nPosVVA,4],VV9->VV9_NUMATE) // Validar Veiculo
					Return .f.
				EndIf
					
			Next
		
			If !VX002DTTIT(VV9->VV9_NUMATE) // Valida as Datas dos Titulos
				Return .f.
			EndIf
			If !(FGX_USERVL(xFilial("VAI"),__cUserID,"VAI_EMINFI","==","1") .and. MsgYesNo(STR0010,STR0003)) // Deseja Faturar o Veiculo? / Atencao
				Return .f.
			EndIf
			If !VEIVM130TAR(VV9->VV9_NUMATE,"0F","1",VV9->VV9_FILIAL) // 0F-Verifica/Valida na Finalizacao / 1-Atendimento
				Return .f.
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Declarar variavel 'cNumero' qdo existir o PE 'M460NUM'. Variavel necessaria no 'MATA461' ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ExistBlock("M460NUM",.F.,.F.)
				cNumero := ""
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se for Faturar, exibir janela para escolher SERIE ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lRet := SX5NumNota(@cSerie, GetNewPar("MV_TPNRNFS","1"))
			If !lRet
				Return .f.
			EndIf
			
			Begin Transaction

			//////////////////////////////////////////////////////////
			// Gravar MEMO do Historico de Alteracao do Atendimento //
			//////////////////////////////////////////////////////////
			DbSelectArea("VV0")
			cObsAnt := MSMM(VV0->VV0_OBSMEM,TamSx3("VV0_OBSERV")[1]) // neste caso eh necessario o MSMM, pois o E_MSMM nao estava retornado o MEMO
			If !Empty(cObsAnt)
				cObsAnt += Chr(13)+Chr(10)
			EndIf
			cObsAnt += Repl("_",TamSx3("VV0_OBSERV")[1])+Chr(13)+Chr(10)+"***  "+left(Alltrim(UsrRetName(__CUSERID)),15)+"  "+Transform(dDataBase,"@D")+" - "+Transform(time(),"@R 99:99")+"  ***"+Chr(13)+Chr(10)
			cObsAnt += STR0028 // Atendimento FINALIZADO!
			MSMM(VV0->VV0_OBSMEM,TamSx3("VV0_OBSERV")[1],,cObsAnt,1,,,"VV0","VV0_OBSMEM")
			//////////////////////////////////////////////////////////

			VX002CEV("F",VV9->VV9_NUMATE) // Geracao do CEV ( Pos-Venda )
			VX008ATUAL("1",VV9->VV9_NUMATE,VV9->VV9_FILIAL) // 1-Atualiza VAZ ( Avaliacoes de Veiculos Usados )
			VEIVM130TAR(VV9->VV9_NUMATE,"2","1",VV9->VV9_FILIAL) // Tarefas: 2-Finalizacao / 1-Atendimento

			For nPosVVA := 1 to len(aVVAs)
				
				VEIXX016(nOpc,"3",VV9->VV9_NUMATE,aVVAs[nPosVVA,1]) // Prioridade de Venda -> Reserva Temporaria (3=Finalizacao do Atendimento)
				VX002VC3("F",VV9->VV9_NUMATE,aVVAs[nPosVVA,2]) // Inserir VC3 - Frota do Cliente
				
			Next

			// NF Geracao 
			If lVV0_GERFIN .and. !lCPagPad// Se existir o campo de controle de geracao do Financeiro, sera chamado separado apos Finalizar a Transacao da NF e
																		// Não é condição Padrão (ou seja, é condição Tipo A)
			
				If !VEIXI002(VV9->VV9_NUMATE,.t.,.t.,.f.,cSerie,.f.,cFaseAtu) // Geracao de Pedido (.T.) , NF (.T.) e Titulos (.F.)
					DisarmTransaction()
					Return .f.
				EndIf
				VV0->(DbSetOrder(1))
				If VV0->(MsSeek(xFilial("VV0")+VV9->VV9_NUMATE))
					Reclock("VV0",.f.)
					VV0->VV0_GERFIN := "0" // Gerou Financeiro (Titulos)? ( 1=Sim / 0=Nao, deu problema na geracao )
					MsUnLock()
				EndIf

			Else // Se nao existr o campo de controle de geracao do Financeiro, sera chamado junto com a Transacao da NF (como era anteriormente)
			
				If !VEIXI002(VV9->VV9_NUMATE,.t.,.t.,.t.,cSerie,.f.,cFaseAtu) // Geracao de Pedido (.T.) , NF (.T.) e Titulos (.T.)
					DisarmTransaction()
					Return .f.
				EndIf
				If lVV0_GERFIN // Se existir o campo de controle de geracao do Financeiro, sera chamado separado apos Finalizar a Transacao da NF e
					VV0->(DbSetOrder(1))
					If VV0->(MsSeek(xFilial("VV0")+VV9->VV9_NUMATE))
						Reclock("VV0",.f.)
						VV0->VV0_GERFIN := "1" // Gerou Financeiro (Titulos)? ( 1=Sim / 0=Nao, deu problema na geracao )
						MsUnLock()
					EndIf
				EndIf
			
			EndIf

			lImprimir := .t.

			VXI001ATU(VV9->VV9_NUMATE,cFaseAtu)

			End Transaction

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ TEMPORARIO - Desbloqueia SX6 pois a MAPVLNFS esta na dentro da Transacao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SX6")
			MsRUnLock()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza Ultima Movimentacao e Proprietario Atual do Veiculo             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nPosVVA := 1 to len(aVVAs)
				
				FGX_AMOVVEI(xFilial("VV1"),aVVAs[nPosVVA,2])

			Next

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Ponto de Entrada apos a geracao da NF           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ExistBlock("VM011DNF")
				ExecBlock("VM011DNF",.f.,.f.)
			EndIf

			// Somente criar outra Transacao para os Titulos se existir o campo de controle de geracao do Financeiro
			If lVV0_GERFIN .and. !lCPagPad

				Begin Transaction

				lOkTit := .t.
				If !VEIXI002(VV9->VV9_NUMATE,.f.,.f.,.t.,cSerie,.f.,cFaseAtu) // Geracao de Pedido (.F.) , NF (.F.) e Titulos (.T.)
					DisarmTransaction()
					lOkTit := .f.
				EndIf
				DbSelectArea("VV0")
				RecLock("VV0",.f.)
					VV0->VV0_GERFIN := IIf(lOkTit,"1","0") // Gerou Financeiro (Titulos)? ( 1=Sim / 0=Nao, deu problema na geracao )
				MsUnLock()
				If !lOkTit
					MsgAlert(STR0025,STR0003) // O Atendimento foi Finalizado gerando NF, porem existe(m) inconsistencia(s) na Geração dos Titulos. Favor corrigir a(s) pendencia(s) e solicitar novamente a Geração dos Titulos. / Atencao
				EndIf

				End Transaction

			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Ponto de Entrada apos a geracao de Titulos      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ-ÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ExistBlock("VXI02TIT")
				ExecBlock("VXI02TIT",.f.,.f.)
			EndIf

		OtherWise
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Chama Ponto de Entrada ( Customizacao X apos cada fase do Atendimento )  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ExistBlock("VX001DFA")
				lInterrompe := ExecBlock("VX001DFA",.f.,.f.,{VV9->VV9_NUMATE,VV9->VV9_STATUS})
			EndIf


	EndCase
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Sair do Laco das Fases do Atendimento      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lInterrompe
		Return .f.
	EndIf
	
	If lImprimir // IMPRIMIR
		If substr(GetMv("MV_LOJAVEI",,"NNN"),3,1) <> "S"
			If !VV0->VV0_OPEMOV $ "234" // Venda/Remessa/Transferencia/Devolucao
				If ExistBlock("NFSAIVEI")
					ExecBlock("NFSAIVEI",.f.,.f.,{SF2->F2_DOC,SF2->F2_SERIE})
					dbSelectArea("SA6")
					dbSetOrder(1)
					If dbSeek(xFilial("SA6")+VV0->VV0_CODBCO)
						If ExistBlock("BLQCOB")
							ExecBlock("BLQCOB",.f.,.f.,{SF2->F2_DOC,,,,SF2->F2_PREFIXO,"1",substr(SA6->A6_MENSAGE,1,49),substr(SA6->A6_MENSAGE,50,49),substr(SA6->A6_MENSAGE,100,50),VV0->VV0_CODBCO})
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf
		lImprimir := .f.
	EndIf
	
	
Next
//
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VXI001ATU º Autor ³ Andre Luis / Rubens º Data ³  30/03/10  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Grava a Fase Atual do Atendimento Modelo 2 - Novo          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Veiculos                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VXI001ATU(cNumAte,cFaseAtu)
DBSelectArea("VV9")
DBSetOrder(1)
If DBSeek(xFilial("VV9")+cNumAte)
	Reclock("VV9",.f.)
		VV9->VV9_STATUS := cFaseAtu
	MsUnLock()
	M->VV9_STATUS := cFaseAtu
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VXI001GETFASEº Autor ³ Andre Luis / Rubens º Data ³30/03/10 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Fases do Atendimento Modelo 2 - Novo                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Veiculos                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VXI001GETFASE()
Local cFases := "AX1PXOXLXFX"// X=Chamada do Ponto de Entrada entre as Fases
Return cFases

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VXI001CANCEL º Autor ³ Andre Luis / Rubens º Data ³30/03/10 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cancelamento do Atendimento Modelo 2 - Novo                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Veiculos                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VXI001CANCEL(cNumAte,nOpc,aVVAs)
Local xRet          := ""
Local cMsg          := ""
Local lCancTit      := .f.
Local cOrcto        := ""
Local nOpcao        := 0
Local ni            := 0
Local cQueryAux     := ""
Local cQuery        := ""
Local cSQLAlias     := "SQLAlias"
Local cFaseAtu      := ""
Local cFasePrx      := "C" // Cancelar o Atendimento
Local cNumTit       := "V"+Right(VV9->VV9_NUMATE,TamSx3("E1_NUM")[1]-1)
Local cNumNFI       := ""
Local cSerNFI       := ""
Local cPreNFI       := Space(TamSx3("E1_PREFIXO")[1])
Local cNumPed       := ""
Local cGruVei       := PadR(AllTrim(GetMv("MV_GRUVEI")),TamSx3("B1_GRUPO")[1]," ") // Grupo do Veiculo
Local aRegSD2       := {}
Local aRegSE1       := {}
Local aRegSE2       := {}
Local aParcelas     := {}
Local cPrefOri      := GetNewPar("MV_PREFVEI","VEI")
Local lCancVAI      := .t. // Permissao do VAI para cancelamento
Local nPosVVA       := 0
Local cCancVAI      := "222222" // Permissao: ( 0=Nao faz nada / 1=Volta / 2=Cancela/Volta )
Local cObsAnt       := ""
Local cObsMot       := ""
Local lTitLoja      := .f.	// Controla se o numero do titulo é do Loja 
Local cPreTit       := ""
Local lVQ1          := TCCanOpen(RetSQLName("VQ1"))
Local lVVA_CODPED   := ( VVA->(FieldPos("VVA_CODPED")) > 0 ) // Codigo do Pedido Fabrica
Local lVV0_CFFINA   := ( VV0->(FieldPos("VV0_CFFINA")) > 0 ) // Cliente/Financeira - Finame
Local lVQ0_ITETRA   := ( VQ0->(FieldPos("VQ0_ITETRA")) > 0 ) // Item Atendimento
Local lVV1_DTUVEN   := ( VV1->(FieldPos("VV1_DTUVEN")) > 0 ) // Data da Ultima Venda
Local aMata410Cab   := {}
Local aMata410Itens := {}
Local aMotCancel    := {}
Local lLimpaParc    := .f.

Local lNFeCancel  := SuperGetMV('MV_CANCNFE',.F.,.F.) .AND. SF2->(FieldPos("F2_STATUS")) > 0

If VAI->(FieldPos("VAI_CANVEI")) > 0
	cCancVAI := FGX_USERVL(xFilial("VAI"),__cUserID,"VAI_CANVEI","?")
EndIf
If lIntLoja .and. !Empty(VV0->VV0_PESQLJ)
	SL1->(DbSetOrder(1))
	If SL1->(DbSeek( xFilial("SL1") + VV0->VV0_PESQLJ ))
		lTitLoja := .t. 
		cNumTit  := SL1->L1_DOCPED // Numero dos Titulos ja gerados pelo Loja
		cPreTit  := SL1->L1_SERPED // Serie dos Titulos Gerados pelo Loja 
	EndIf
EndIf
cNumNFI := VV0->VV0_NUMNFI
cSerNFI := VV0->VV0_SERNFI
// Se tiver finalizado procura o prefixo do titulo para exclusao 
If VV9->VV9_STATUS == "F" .and. !Empty(cNumNFI+cSerNFI)// ATENDIMENTO FINALIZADO
	SF2->(dbSetOrder(1))
	If SF2->(DbSeek(xFilial("SF2") + cNumNFI + cSerNFI ))
		cPreNFI := SF2->F2_PREFIXO
	EndIf
EndIf
//
cNumPed := VV0->VV0_NUMPED
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verificar se ja existe Titulos Baixados ou Parcialmente Baixados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/////////
// SE1 //
/////////
cQuery := "SELECT SE1.R_E_C_N_O_ AS RECSE1 FROM "+RetSQLName("SE1")+" SE1 WHERE SE1.E1_FILIAL='"+xFilial("SE1")+"'"
If lTitLoja // Titulo gerado pelo Loja 
	cQuery += " AND ( ( SE1.E1_NUM='"+cNumTit+"' AND SE1.E1_PREFIXO = '" + cPreTit + "' ) "
Else
	cQuery += " AND ( SE1.E1_NUM='"+cNumTit+"' "
EndIf
If !Empty(cNumNFI) // Titulos gerados com o Nro da Nota Fiscal
	cQuery += "OR ( SE1.E1_NUM='"+cNumNFI+"' AND SE1.E1_PREFIXO = '" + cPreNFI + "' )"
EndIf
cQuery += " ) AND SE1.E1_PREFORI='"+cPrefOri+"' AND ( SE1.E1_BAIXA <> ' ' OR SE1.E1_SALDO <> SE1.E1_VALOR )"
cQuery += " AND SE1.E1_FILORIG='"+xFilial("VV9")+"' AND SE1.D_E_L_E_T_=' '"
If FM_SQL(cQuery) > 0
	MsgStop(STR0011,STR0003) // Ha titulo(s) de Contas a Receber ja baixado(s) referente(s) a este Atendimento! / Atencao
	Return .f.
EndIf
/////////
// SE2 //
/////////
cQuery := "SELECT SE2.R_E_C_N_O_ AS RECSE2 FROM "+RetSQLName("SE2")+" SE2 WHERE SE2.E2_FILIAL='"+xFilial("SE2")+"' "
If lTitLoja // Titulo gerado pelo Loja 
	cQuery += " AND ( ( SE2.E2_NUM='"+cNumTit+"' AND SE2.E2_PREFIXO = '" + cPreTit + "' ) "
Else
	cQuery += " AND ( SE2.E2_NUM='"+cNumTit+"' "
EndIf
If !Empty(cNumNFI) // Titulos gerados com o Nro da Nota Fiscal
	cQuery += "OR ( SE2.E2_NUM='"+cNumNFI+"' AND SE2.E2_PREFIXO = '" + cPreNFI + "' )"
EndIf
cQuery += " ) AND SE2.E2_TIPO IN ('TC ','RBT','NCF') AND " // ( TAC, Rebate ou NCF )
If FGX_SA1SA2(VV9->VV9_CODCLI,VV9->VV9_LOJA,.f.) // Cliente como Fornecedor
	cQuery += "SE2.E2_FORNECE='"+SA2->A2_COD+"' AND SE2.E2_LOJA='"+SA2->A2_LOJA+"' AND "
EndIf
cQuery += "( SE2.E2_BAIXA <> ' ' OR SE2.E2_SALDO <> SE2.E2_VALOR )"
cQuery += " AND SE2.E2_FILORIG='"+xFilial("VV9")+"' AND SE2.D_E_L_E_T_=' '"
If FM_SQL(cQuery) > 0
	MsgStop(STR0012,STR0003) // Ha titulo(s) de Contas a Pagar ja baixado(s) referente(s) a este Atendimento! / Atencao
	Return .f.
EndIf
If lVV0_CFFINA .and. VV0->VV0_CFFINA == "2" // Finame 2=Financeira/Banco
	cQuery := "SELECT SE2.R_E_C_N_O_ AS RECSE2 FROM "+RetSQLName("SE2")+" SE2 WHERE SE2.E2_FILIAL='"+xFilial("SE2")+"' "
	If lTitLoja // Titulo gerado pelo Loja 
		cQuery += " AND ( ( SE2.E2_NUM='"+cNumTit+"' AND SE2.E2_PREFIXO = '" + cPreTit + "' ) "
	Else
		cQuery += " AND ( SE2.E2_NUM='"+cNumTit+"' "
	EndIf
	If !Empty(cNumNFI) // Titulos gerados com o Nro da Nota Fiscal
		cQuery += "OR ( SE2.E2_NUM='"+cNumNFI+"' AND SE2.E2_PREFIXO = '" + cPreNFI + "' )"
	EndIf
	cQuery += " ) AND SE2.E2_TIPO IN ('FF ','FR ') AND " // ( Finame Flat, Finame Risco )
	If FGX_SA1SA2(VV0->VV0_CLFINA,VV0->VV0_LJFINA,.f.) // Cliente como Fornecedor
		cQuery += "SE2.E2_FORNECE='"+SA2->A2_COD+"' AND SE2.E2_LOJA='"+SA2->A2_LOJA+"' AND "
	EndIf
	cQuery += "( SE2.E2_BAIXA <> ' ' OR SE2.E2_SALDO <> SE2.E2_VALOR )"
	cQuery += " AND SE2.E2_FILORIG='"+xFilial("VV9")+"' AND SE2.D_E_L_E_T_=' '"
	If FM_SQL(cQuery) > 0
		MsgStop(STR0012,STR0003) // Ha titulo(s) de Contas a Pagar ja baixado(s) referente(s) a este Atendimento! / Atencao
		Return .f.
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verificar se existem Orcamentos em Aberto                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT VS1.VS1_NUMORC FROM "+RetSQLName("VS1")+" VS1 WHERE VS1.VS1_FILIAL='"+xFilial("VS1")+"' AND VS1.VS1_STATUS NOT IN ('0','C') AND VS1.VS1_NUMATE='"+VV9->VV9_NUMATE+"' AND VS1.D_E_L_E_T_=' '"
cOrcto := ""
dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cSQLAlias, .F., .T. )
While !(cSQLAlias)->(Eof())
	cOrcto += "'"+(cSQLAlias)->( VS1_NUMORC )+"' , "
	(cSQLAlias)->(DbSkip())
Enddo
(cSQLAlias)->(DbCloseArea())
If !Empty(cOrcto)
	MsgStop(STR0013+CHR(13)+CHR(10)+CHR(13)+CHR(10)+left(cOrcto,len(cOrcto)-3),STR0003) // Existe(m) Orcamento(s) em Aberto para este Atendimento! / Atencao
	Return .f.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verificar STATUS do Atendimento e Permissao do Usuario no VAI    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMsg     := STR0020 // Usuario sem permissao para Cancelar/Voltar Atendimento!
cFaseAtu := VV9->VV9_STATUS
Do Case
	Case cFaseAtu == "A" // Aberto
		If substr(cCancVAI,1,1) $ "2/3" // VAI - Permite Cancelar/Voltar ou Permite somente Cancelar
			nOpcao   := 2   // Cancelar
			cFasePrx := "C" // Cancelar o Atendimento
		Else
			lCancVAI := .f. // Usuario sem permissao
			If substr(cCancVAI,1,1) == "1" // VAI - Permite Voltar
				cMsg := STR0023 // Impossivel Voltar o Atendimento, pois o mesmo se encontra Aberto!
			EndIf
		EndIf
	Case cFaseAtu $ "POLR" // Pendente Aprovacao / Pre-Aprovado / Aprovado / Reprovado
		If ( cFaseAtu=="P" .and. substr(cCancVAI,2,1) == "3" ) .or. ; // VAI - Permite somente Cancelar
			( cFaseAtu=="O" .and. substr(cCancVAI,3,1) == "3" ) .or. ;
			( cFaseAtu=="L" .and. substr(cCancVAI,4,1) == "3" ) .or. ;
			( cFaseAtu=="R" .and. substr(cCancVAI,5,1) == "3" )
			nOpcao   := 2   // Cancelar
			cFasePrx := "C" // Cancelar o Atendimento
		ElseIf ( cFaseAtu=="P" .and. substr(cCancVAI,2,1) == "2" ) .or. ; // VAI - Permite Cancelar/Voltar
			( cFaseAtu=="O" .and. substr(cCancVAI,3,1) == "2" ) .or. ;
			( cFaseAtu=="L" .and. substr(cCancVAI,4,1) == "2" ) .or. ;
			( cFaseAtu=="R" .and. substr(cCancVAI,5,1) == "2" )
			nOpcao := Aviso(STR0014,"- "+STR0015+CHR(13)+CHR(10)+"- "+STR0017, { STR0018 , STR0019 } ) // Cancelamento do Atendimento / Voltar Atendimento para Aberto / Cancelar Total o Atendimento / Voltar / Cancelar
			If nOpcao == 1 // Voltar para Aberto
				cFasePrx := "A" // Voltar o Atendimento para Aberto
			ElseIf nOpcao == 2 // Cancelar
				cFasePrx := "C" // Cancelar o Atendimento
			EndIf
		ElseIf ( cFaseAtu=="P" .and. substr(cCancVAI,2,1) == "1" ) .or. ; // VAI - Permite Voltar
			( cFaseAtu=="O" .and. substr(cCancVAI,3,1) == "1" ) .or. ;
			( cFaseAtu=="L" .and. substr(cCancVAI,4,1) == "1" ) .or. ;
			( cFaseAtu=="R" .and. substr(cCancVAI,5,1) == "1" )
			nOpcao   := 1   // Voltar para Aberto
			cFasePrx := "A" // Voltar o Atendimento para Aberto
		Else
			lCancVAI := .f. // Usuario sem permissao
		EndIf
	Case cFaseAtu == "F" // Finalizado
		// Se tiver integrado com o LOJA, volta o atendimento para aberto ...
		If lIntLoja .and. !Empty(VV0->VV0_PESQLJ)
			If substr(cCancVAI,6,1) == "3" // VAI - Permite somente Cancelar
				nOpcao   := 2   // Cancelar
				cFasePrx := "C" // Cancelar o Atendimento
			ElseIf substr(cCancVAI,6,1) == "2" // VAI - Permite Cancelar/Voltar
				nOpcao := Aviso(STR0014,"- "+STR0015+CHR(13)+CHR(10)+"- "+STR0017, { STR0018 , STR0019 } ) // Cancelamento do Atendimento / Voltar Atendimento para Aberto / Cancelar Total o Atendimento / Voltar / Cancelar
				If nOpcao == 1 // Voltar para Aberto
					cFasePrx := "A" // Voltar o Atendimento para Aberto
				ElseIf nOpcao == 2 // Cancelar
					cFasePrx := "C" // Cancelar o Atendimento
				EndIf
			ElseIf substr(cCancVAI,6,1) == "1" // VAI - Permite Voltar
				nOpcao   := 1   // Voltar para Aprovado
				cFasePrx := "A" // Voltar o Atendimento para Aberto
			Else
				lCancVAI := .f. // Usuario sem permissao
			EndIf	
		Else
			If substr(cCancVAI,6,1) == "3" // VAI - Permite somente Cancelar
				nOpcao   := 2   // Cancelar
				cFasePrx := "C" // Cancelar o Atendimento
			ElseIf substr(cCancVAI,6,1) == "2" // VAI - Permite Cancelar/Voltar
				nOpcao := Aviso(STR0014,"- "+STR0016+CHR(13)+CHR(10)+"- "+STR0017, { STR0018 , STR0019 } ) // Cancelamento do Atendimento / Voltar Atendimento para Aprovado / Cancelar Total o Atendimento / Voltar / Cancelar
				If nOpcao == 1 // Voltar para Aberto
					cFasePrx := "L" // Voltar o Atendimento para Aprovado
				ElseIf nOpcao == 2 // Cancelar
					cFasePrx := "C" // Cancelar o Atendimento
				EndIf
			ElseIf substr(cCancVAI,6,1) == "1" // VAI - Permite Voltar
				nOpcao   := 1   // Voltar para Aprovado
				cFasePrx := "L" // Voltar o Atendimento para Aprovado
			Else
				lCancVAI := .f. // Usuario sem permissao
			EndIf
		EndIf
EndCase
If !lCancVAI
	MsgStop(cMsg,STR0003) // Atencao
	Return .f.
EndIf
If ( cFasePrx == "C" .or. cFasePrx == "A" ) 
	If lVQ1 // Comissoes de Bonus
		cQuery := "SELECT VQ0.R_E_C_N_O_ FROM "+RetSQLName("VQ0")+" VQ0 "
		cQuery += "INNER JOIN "+RetSQLName("VQ1")+" VQ1 ON ( VQ1.VQ1_FILIAL=VQ0.VQ0_FILIAL AND VQ1.VQ1_CODIGO=VQ0.VQ0_CODIGO AND VQ1.VQ1_STATUS='3' AND VQ1.D_E_L_E_T_=' ' ) "
		cQuery += "WHERE VQ0.VQ0_FILATE='"+VV9->VV9_FILIAL+"' AND VQ0.VQ0_NUMATE='"+VV9->VV9_NUMATE+"' AND VQ0.D_E_L_E_T_=' '"
		If FM_SQL(cQuery) > 0
	    	If !MsgNoYes(STR0031,STR0003) // Existe(m) NF(s) gerada(s) referente(s) a comissão(ões) de Bonus. Deseja continuar com o Cancelamento do Atendimento?
	    		Return .f.
			EndIf
		EndIf	
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Perguntar se deseja realmente CANCELAR Atendimento               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cFasePrx == "C"
	nOpcao := 0
	If MsgYesNo(STR0021,STR0003) // Deseja realmente CANCELAR o Atendimento? / Atencao
		nOpcao := 1
	EndIf
EndIf

If nOpcao > 0

	If cFasePrx == "C" // Cancelar
		If ExistBlock("VLDEXC011")
			If !ExecBlock("VLDEXC011",.f.,.f.)
				Return .f.
			EndIf
		EndIf
	EndIf
	
	// Transmite o Cancelamento para o SEFAZ automaticamente	
	If lNFeCancel .and. cFaseAtu == "F" .and. !Empty(cNumNFI+cSerNFI)
		If !FGX_STATF2("D",cSerNFI,cNumNFI,VV0->VV0_CODCLI,VV0->VV0_LOJA,"S") // verifica se NF foi Deletada

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Cancelar NF                                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("SF2")
			DbSetOrder(1)
			If DbSeek(xFilial("SF2") + cNumNFI + cSerNFI )
				If MaCanDelF2("SF2",SF2->(RecNo()),@aRegSD2,@aRegSE1,@aRegSE2) // Verifica se o estorno do documento de saida pode ser feito
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Estorna o documento de saida                                   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					PERGUNTE("MTA521",.f.)
					If lIntLoja .and. !Empty(VV0->VV0_PESQLJ)
						////////////////////////////////////////////////
						// Mudar para Modulo 5 - Faturamento          //
						////////////////////////////////////////////////
						nModulo := 5 
					EndIf
					If !SF2->(MaDelNFS(aRegSD2,aRegSE1,aRegSE2,(mv_par01 == 1), (mv_par02 == 1), (mv_par03 == 1), (mv_par04 == 1)))
						Return .f.
					Endif
					If lIntLoja .and. !Empty(VV0->VV0_PESQLJ)
						////////////////////////////////////////////////
						// Voltar Modulo 11 - Veiculos                //
						////////////////////////////////////////////////
						nModulo := 11
					EndIf
				Else
					// NF nao pode ser excluida //
					Return .f.
				EndIf
			EndIf
			
			If !FGX_STATF2("V",cSerNFI,cNumNFI,VV0->VV0_CODCLI,VV0->VV0_LOJA,"S") /// Verifica STATUS da NF no SEFAZ
				Return .f.
			EndIf

		EndIf
	EndIf
	//
	
	Begin Transaction
	
	If ExistBlock("VXI01ACA")
		If !ExecBlock("VXI01ACA",.f.,.f.,{VV9->VV9_NUMATE,cFasePrx})
			DisarmTransaction()
			Return .f.
		EndIf
	EndIf

	If cFasePrx == "C" // Cancelar
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Motivo do Cancelamento do Atendimento                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aMotCancel := OFA210MOT("000001","1",VV9->VV9_FILIAL,VV9->VV9_NUMATE,.t.) // Filtro da consulta do motivo de Cancelamentos ( 000001 = Atendimento de Veiculos )
		If len(aMotCancel) <= 0
			DisarmTransaction()
			Return .f.
		EndIf
	EndIf
	
	If cFasePrx == "A" .or. cFasePrx == "C" // Voltar o Atendimento para Aberto ou Cancelar o Atendimento
		DbSelectArea("VV0")
		If VV0->(FieldPos("VV0_NUMTIT")) > 0
	  	    RecLock("VV0",.f.)
			VV0->VV0_NUMTIT := ""
	    	MsUnlock()
		EndIf
	EndIf

	For nPosVVA := 1 to len(aVVAs)

		If cFasePrx == "C"
			VX006GRV(nOpc,VV9->VV9_NUMATE,ctod(""),ctod(""),ctod(""),"",aVVAs[nPosVVA,3],0,"","","") // Limpar campos de Entrega e Memo (Observacao)
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Limpar Data de Liberado para Faturemento e Entrega do VVA ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("VVA")
		DbGoTo(aVVAs[nPosVVA,3])
		RecLock("VVA",.f.)
			VVA->VVA_DTLIBF := ctod("")
			VVA->VVA_DTLIBE := ctod("")
		MsUnLock()
	
		If cFasePrx == "A" .or. cFasePrx == "C" // Voltar o Atendimento para Aberto ou Cancelar o Atendimento
		
			If lVVA_CODPED // Codigo do Pedido Fabrica
				If !Empty(VVA->VVA_CODPED)
					DbSelectArea("VQ0")
					DbSetOrder(1)
					If DbSeek(xFilial("VQ0")+VVA->VVA_CODPED) // Limpar campos: Filial e Nro Atendimento
						RecLock("VQ0",.f.)
							VQ0->VQ0_FILATE := ""
							VQ0->VQ0_NUMATE := ""
							If lVQ0_ITETRA
								VQ0->VQ0_ITETRA := ""
							EndIf
						MsUnLock()
					EndIf
					DbSelectArea("VVA")
				EndIf
			EndIf

			If !Empty(aVVAs[nPosVVA,1])
	
				VEIXX004(nOpc,VV9->VV9_NUMATE,aVVAs[nPosVVA,1],"0") // Reserva ( Cancela Reserva do Veiculo )

				If cFasePrx == "C" // Cancelar o Atendimento
	
					VEIXX016(nOpc,"2",VV9->VV9_NUMATE,aVVAs[nPosVVA,1]) // Prioridade de Venda -> Reserva Temporaria (2=Cancelamento do Atendimento)
					
				EndIf

			EndIf
	
		EndIf

	Next

	If cFasePrx == "A" .or. cFasePrx == "C" // Voltar o Atendimento para Aberto ou Cancelar o Atendimento

		If !Empty(VV9->VV9_NUMATE) // SEGURANCA - verifica se existe o nro do atendimento para nao C-cancelar todos Orcamentos sem Atendimento
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Cancelar Orcamentos 0=Digitados       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cQuery := "SELECT VS1.R_E_C_N_O_ AS VS1RECNO FROM "+RetSQLName("VS1")+" VS1 WHERE VS1.VS1_FILIAL='"+xFilial("VS1")+"' AND VS1.VS1_STATUS='0' AND VS1.VS1_NUMATE='"+VV9->VV9_NUMATE+"' AND VS1.D_E_L_E_T_=' '"
			dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cSQLAlias, .F., .T. )
			While !(cSQLAlias)->(Eof())
				DbSelectArea("VS1")
				DbGoTo((cSQLAlias)->( VS1RECNO ))
				RecLock("VS1",.f.)
					VS1->VS1_STATUS := "C"
				MsUnLock()
				If FindFunction("FM_GerLog")
					//grava log das alteracoes das fases do orcamento
					FM_GerLog("F",VS1->VS1_NUMORC)
				EndIf
				(cSQLAlias)->(DbSkip())
			EndDo
			(cSQLAlias)->(DbCloseArea())
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cancelar Progresso de Veiculo ... ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery := "UPDATE "+RetSqlName("VJ1")+" SET VJ1_NUMTRA='"+space(TamSx3("VJ1_NUMTRA")[1])+"' WHERE VJ1_FILIAL='"+xFilial("VJ1")+"' AND VJ1_NUMTRA='"+VV9->VV9_NUMATE+"' AND D_E_L_E_T_=' '"
		TCSqlExec(cQuery)
		
		If cFasePrx == "C" // Cancelar o Atendimento
			
			VX008ATUAL("0T",VV9->VV9_NUMATE,VV9->VV9_FILIAL) // Avaliacoes de Veiculos Usados ( 0-Cancela Total o VAZ )
			
			VEIVM130TAR(VV9->VV9_NUMATE,"9","1",VV9->VV9_FILIAL) // Tarefas: 9-Cancela Atendimento / 1-Atendimento

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Levantar o Motivo do Cancelamento do Atendimento              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cObsMot := STR0022+" "+aMotCancel[2] // Atendimento CANCELADO! Motivo:
			For ni := 1 to len(aMotCancel[4])
				If !Empty(aMotCancel[4,ni,1])
					cObsMot += CHR(13)+CHR(10)+" - "+Alltrim(aMotCancel[4,ni,1])+": "+Transform(aMotCancel[4,ni,2],aMotCancel[4,ni,6])
				EndIf
			Next
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gravar VV9                                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("VV9")
			RecLock("VV9",.f.)
				VV9->VV9_MOTIVO := aMotCancel[1]
				VV9->VV9_DATCAN := dDataBase
			MsUnLock()
			cObsAnt := E_MSMM(VV9->VV9_OBSMEM,TamSx3("VV9_OBSERV")[1])
			If !Empty(cObsAnt)
				cObsAnt += Chr(13)+Chr(10)
			EndIf
			cObsAnt += Replicate("-",TamSx3("VV9_OBSERV")[1])+CHR(13)+CHR(10)
			cObsAnt += cObsMot
			MSMM(VV9->VV9_OBSMEM,TamSx3("VV9_OBSERV")[1],,cObsAnt,1,,,"VV9","VV9_OBSMEM") // Observacao

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gravar VV0                                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("VV0")
			RecLock("VV0",.f.)
				VV0->VV0_SITNFI := "0" // Cancelada
				VV0->VV0_DATAPR := cTod("")
				VV0->VV0_USRAPR := ""
				VV0->VV0_STATUS := "C" // Cancelado
			MsUnlock()
			cObsAnt := E_MSMM(VV0->VV0_OBSMEM,TamSx3("VV0_OBSERV")[1])
			If !Empty(cObsAnt)
				cObsAnt += Chr(13)+Chr(10)
			EndIf
			cObsAnt += Repl("_",TamSx3("VV0_OBSERV")[1])+Chr(13)+Chr(10)+"***  "+left(Alltrim(UsrRetName(__CUSERID)),15)+"  "+Transform(dDataBase,"@D")+" - "+Transform(time(),"@R 99:99")+"  ***"+Chr(13)+Chr(10)
			cObsAnt += cObsMot
			MSMM(VV0->VV0_OBSMEM,TamSx3("VV0_OBSERV")[1],,cObsAnt,1,,,"VV0","VV0_OBSMEM")
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gravar CEV no Cancelamento do Atendimento                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aMotCancel[3] // Motivo do Cancelamento GERA CEV ?
				VX002CEV("CT",VV9->VV9_NUMATE) // Geracao do CEV ( CT - Cancelamento Total do Atendimento )
			EndIf

		EndIf
		
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desposicionar, para considerar em SELECT no meio da transacao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	VV9->(dbGoTo(VV9->(Recno())))
	    
	VEIVM130DEL(VV9->VV9_NUMATE,cFasePrx,VV9->VV9_FILIAL) // "Deleta" Tarefas que deverao ser executadas novamente.

	If cFasePrx == "A" .or. cFasePrx == "L" // Voltar Atendimento para Aberto ou para Aprovado

		//////////////////////////////////////////////////////////
		// Gravar MEMO do Historico de Alteracao do Atendimento //
		//////////////////////////////////////////////////////////
		DbSelectArea("VV0")
		cObsAnt := E_MSMM(VV0->VV0_OBSMEM,TamSx3("VV0_OBSERV")[1])
		If !Empty(cObsAnt)
			cObsAnt += Chr(13)+Chr(10)
		EndIf
		cObsAnt += Repl("_",TamSx3("VV0_OBSERV")[1])+Chr(13)+Chr(10)+"***  "+left(Alltrim(UsrRetName(__CUSERID)),15)+"  "+Transform(dDataBase,"@D")+" - "+Transform(time(),"@R 99:99")+"  ***"+Chr(13)+Chr(10)
		If cFasePrx == "A" // Atendimento Aberto
			cObsAnt += STR0026 // Voltou o Atendimento para ABERTO!
		ElseIf cFasePrx == "L" // Atendimento Aprovado
			cObsAnt += STR0027 // Voltou o Atendimento para APROVADO!
		EndIf
		MSMM(VV0->VV0_OBSMEM,TamSx3("VV0_OBSERV")[1],,cObsAnt,1,,,"VV0","VV0_OBSMEM")
		//////////////////////////////////////////////////////////
		
		If cFasePrx == "A" // Voltar o Atendimento para Aberto
			
			VX008ATUAL("0P",VV9->VV9_NUMATE,VV9->VV9_FILIAL) // Avaliacoes de Veiculos Usados ( 0-Cancela Parcial o VAZ )
			
		EndIf
		
		VX002CEV("CP",VV9->VV9_NUMATE) // Geracao do CEV ( CP - Cancelamento Parcial do Atendimento )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gravar VV0                                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("VV0")
		RecLock("VV0",.f.)
			VV0->VV0_NUMNFI := ""
			VV0->VV0_SERNFI := ""
			VV0->VV0_NUMPED := ""
			VV0->VV0_NNFFDI := ""
			VV0->VV0_SNFFDI := ""
			If cFasePrx == "A" // Voltar o Atendimento para Aberto
				VV0->VV0_DATAPR := cTod("")
				VV0->VV0_USRAPR := ""
				VV0->VV0_STATUS := "I" // Inicializado
				VV0->VV0_NUMTIT := ""
			Else
				VV0->VV0_STATUS := "L" // Liberado
				If cTitAten == "0" // Gera Titulo na Finalizacao
					VV0->VV0_NUMTIT := ""
				EndIf
			EndIf
		MsUnlock()
		
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desposicionar, para considerar em SELECT no meio da transacao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	VV0->(dbGoTo(VV0->(Recno())))

	If cFaseAtu == "F" // ATENDIMENTO FINALIZADO
		
		If !Empty(cNumNFI+cSerNFI)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Cancelar COMISSAO do Vendedor/Superior referente a NF ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If FindFunction("VM510DEL")
				VM510DEL(cNumNFI,cSerNFI)
			EndIf

			If !lNFeCancel
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Cancelar NF                                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DbSelectArea("SF2")
				DbSetOrder(1)
				If DbSeek(xFilial("SF2") + cNumNFI + cSerNFI )
					If MaCanDelF2("SF2",SF2->(RecNo()),@aRegSD2,@aRegSE1,@aRegSE2) // Verifica se o estorno do documento de saida pode ser feito
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Estorna o documento de saida                                   ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						PERGUNTE("MTA521",.f.)
						If lIntLoja .and. !Empty(VV0->VV0_PESQLJ)
							////////////////////////////////////////////////
							// Mudar para Modulo 5 - Faturamento          //
							////////////////////////////////////////////////
							nModulo := 5 
						EndIf
						SF2->(MaDelNFS(aRegSD2,aRegSE1,aRegSE2,(mv_par01 == 1), (mv_par02 == 1), (mv_par03 == 1), (mv_par04 == 1)))
						If lIntLoja .and. !Empty(VV0->VV0_PESQLJ)
							////////////////////////////////////////////////
							// Voltar Modulo 11 - Veiculos                //
							////////////////////////////////////////////////
							nModulo := 11
						EndIf
					Else
						// NF nao pode ser excluida //
						DisarmTransaction()
						Return .f.
					EndIf
				EndIf
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Cancelar PEDIDO                                                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lMsErroAuto := .f.
			DbSelectArea("SC5")
			DbSetOrder(1)
			If DbSeek(xFilial("SC5")+cNumPed)
				aMata410Cab   := {{"C5_NUM"      , cNumPed,Nil}}   //Numero do pedido SC5
				aMata410Itens := {{"C6_NUM"      , cNumPed,Nil}}   //Numero do Pedido SC6
				//Exclui Pedido
				SC9->(dbSetOrder(1))
				SC9->(dbSeek(xFilial("SC9")+cNumPed))
				While !SC9->(Eof()) .And. xFilial("SC9") == SC9->C9_FILIAL .and. cNumPed == SC9->C9_PEDIDO
					SC9->(a460Estorna())
					SC9->(dbSkip())
				EndDo
				MSExecAuto({|x,y,z|Mata410(x,y,z)},aMata410Cab,{aMata410Itens},5)
			EndIf
			If lMsErroAuto

				MostraErro()
				DisarmTransaction()
				Return .f.

			Else

				For nPosVVA := 1 to len(aVVAs)

					If !Empty(aVVAs[nPosVVA,1]) // Possui VVA_CHAINT
					
						FM_LOCVZL(1,aVVAs[nPosVVA,1]) // Credita VZL_QTDATU
					
					EndIf

				Next

			EndIf
			
		EndIf
		
	EndIf
	
	If cFasePrx == "A" .or. cFasePrx == "C" // Voltar o Atendimento para Aberto ou Cancelar o Atendimento
	
		If lIntLoja .and. !Empty(VV0->VV0_PESQLJ)
		
			// So exclui orcamento do loja quando o atendimento nao estiver faturado 
			// senao o orcamento deve ser excluido pela rotina que exclui a NF (MaDelNFS)
			If cFaseAtu != "F"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Qdo Integrado com o LOJA, cancelar Pedido de Venda SL1/L2/L4 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
				////////////////////////////////////////////////
				// Mudar para Modulo 5 - Faturamento          //
				////////////////////////////////////////////////
				nModulo := 5 
	            //
				xRet := LJ140Exc( "SL1" , Nil , Nil , Nil , .t. , xFilial("SL1") , VV0->VV0_PESQLJ )
	            //
				////////////////////////////////////////////////
				// Voltar Modulo 11 - Veiculos                //
				////////////////////////////////////////////////
				nModulo := 11
	
				If ValType(xRet) <> "N" .or. xRet <> 1 // Erro na Funcao LJ140Exc
					MsgInfo(STR0030,STR0003) // Erro na exclusao do orcamento no Loja / Atencao
					DisarmTransaction()
					Return .f.
				EndIf
			EndIf
			
			DbSelectArea("VV0")
			RecLock("VV0",.f.)
				VV0->VV0_PESQLJ := "" // Pedido de Venda do Loja
			MsUnlock()
			
		EndIf
		
	EndIf
	
	If cFasePrx == "A" .or. cFasePrx == "C" .or. ( cFasePrx == "L" .and. cTitAten == "0" ) // Voltar o Atendimento para Aberto ou Cancelar o Atendimento ou ( Voltar Atendimento para Aprovado e Gera Titulo na Finalizacao )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cancelar TITULOS -> CONTAS A RECEBER ( SE1 )                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aParcelas := {}
		cQuery := "SELECT SE1.E1_PREFIXO , SE1.E1_NUM , SE1.E1_PARCELA , SE1.E1_TIPO "
		cQuery +=  " FROM " + RetSQLName("SE1") + " SE1 "
		cQuery += " WHERE SE1.E1_FILIAL='" + xFilial("SE1") + "'"
		If lTitLoja // Titulo gerado pelo Loja 
			cQuery += " AND ( ( SE1.E1_NUM='"+cNumTit+"' AND SE1.E1_PREFIXO = '" + cPreTit + "' ) "
		Else
			cQuery += " AND ( SE1.E1_NUM='"+cNumTit+"' "
		EndIf
		If !Empty(cNumNFI) // Titulos gerados com o Nro da Nota Fiscal
			cQuery += "OR ( SE1.E1_NUM='"+cNumNFI+"' AND SE1.E1_PREFIXO = '" + cPreNFI + "' )"
		EndIf
		cQuery += " ) AND SE1.E1_PREFORI='"+cPrefOri+"'"
		cQuery += " AND SE1.E1_FILORIG='"+xFilial("VV9")+"' AND SE1.D_E_L_E_T_=' '"
		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cSQLAlias, .F., .T. )
		While !(cSQLAlias)->(Eof())
			If (cSQLAlias)->(E1_TIPO) $ MVABATIM+"|"+MVIRABT+"|"+MVINABT+"|"+MVCFABT+"|"+MVCSABT+"|"+MVPIABT // Nao leva para a exclusao os Titulo de Abatimento de Impostos
				(cSQLAlias)->(DbSkip())
				Loop
			EndIf
			aAdd(aParcelas,{{"E1_PREFIXO" , (cSQLAlias)->( E1_PREFIXO ) ,nil},;
							{"E1_NUM"     , (cSQLAlias)->( E1_NUM )     ,nil},;
							{"E1_PARCELA" , (cSQLAlias)->( E1_PARCELA ) ,nil},;
							{"E1_TIPO"    , (cSQLAlias)->( E1_TIPO )    ,nil},;
							{"E1_ORIGEM"  , "MATA460"                    ,nil}})
			(cSQLAlias)->(DbSkip())
		Enddo
		(cSQLAlias)->(DbCloseArea())
		DbSelectArea("SE1")
		Pergunte("FIN040",.F.)
		For ni := 1 to len(aParcelas)
			lCancTit := .t.
			lMsErroAuto := .f.
			MSExecAuto({|x,y| FINA040(x,y)},aParcelas[ni],5)
			If lMsErroAuto
				MostraErro()
				DisarmTransaction()
				Return .f.
			EndIf
		Next
		//////////////////////////////////////////////////////
		// Se CANCELAR titulo do SE1, limpar PARCELA no VS9 //
		//////////////////////////////////////////////////////
		cQuery := "SELECT VS9.R_E_C_N_O_  AS VS9RECNO , VS9.VS9_TIPPAG FROM "+RetSQLName("VS9")+" VS9 WHERE VS9.VS9_FILIAL='"+xFilial("VS9")+"' AND ( VS9.VS9_NUMIDE='"+VV9->VV9_NUMATE+"' OR VS9.VS9_NUMIDE='CFD"+VV9->VV9_NUMATE+"' ) AND VS9.VS9_TIPOPE='V' AND VS9.VS9_PARCEL<>' ' AND VS9.D_E_L_E_T_=' '"
		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cSQLAlias, .F., .T. )
		While !(cSQLAlias)->(Eof())
			DbSelectArea("VS9")
			DbGoTo((cSQLAlias)->( VS9RECNO ))
			lLimpaParc :=.f.
			If Alltrim((cSQLAlias)->(VS9_TIPPAG)) == "NF"
				lLimpaParc :=.t.
			Else
				If lCancTit .or. lCPagPad
					lLimpaParc :=.t.
				Endif
			EndIf
			If lLimpaParc
				RecLock("VS9",.f.)
				VS9->VS9_PARCEL := " "
				MsUnLock()
			Endif
			(cSQLAlias)->(DbSkip())
		Enddo
		(cSQLAlias)->(DbCloseArea())

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cancelar TITULOS -> CONTAS A PAGAR ( SE2 )                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aParcelas := {}
		cQuery := "SELECT SE2.E2_PREFIXO , SE2.E2_NUM , SE2.E2_PARCELA , SE2.E2_TIPO FROM " + RetSQLName("SE2") + " SE2 WHERE E2_FILIAL='" + xFilial("SE2") + "' "
		If lTitLoja // Titulo gerado pelo Loja 
			cQuery += " AND ( ( SE2.E2_NUM='"+cNumTit+"' AND SE2.E2_PREFIXO = '" + cPreTit + "' ) "
		Else
			cQuery += " AND ( SE2.E2_NUM='"+cNumTit+"' "
		EndIf
		If !Empty(cNumNFI) // Titulos gerados com o Nro da Nota Fiscal
			cQuery += "OR ( SE2.E2_NUM='"+cNumNFI+"' AND SE2.E2_PREFIXO = '" + cPreNFI + "' )"
		EndIf
		cQuery += " ) AND ( ( SE2.E2_FORNECE='______' AND SE2.E2_LOJA='__' ) "
		If FGX_SA1SA2(VV9->VV9_CODCLI,VV9->VV9_LOJA,.f.) // Cliente como Fornecedor
			cQuery += " OR ( SE2.E2_FORNECE='"+SA2->A2_COD+"' AND SE2.E2_LOJA='"+SA2->A2_LOJA+"' ) "
		EndIf
		If lVV0_CFFINA .and. VV0->VV0_CFFINA == "2" // Finame 2=Financeira/Banco
			If FGX_SA1SA2(VV0->VV0_CLFINA,VV0->VV0_LJFINA,.f.) // Cliente como Fornecedor
				cQuery += " OR ( SE2.E2_FORNECE='"+SA2->A2_COD+"' AND SE2.E2_LOJA='"+SA2->A2_LOJA+"' ) "
			EndIf
		EndIf
		// Levantar todos os Clientes/Lojas de 1=Financiamento como Fornecedor
		cQueryAux := "SELECT VSA.VSA_CODCLI , VSA.VSA_LOJA FROM "+RetSQLName("VSA")+" VSA "
		cQueryAux += "JOIN "+RetSQLName("VS9")+" VS9 ON ( VS9.VS9_FILIAL='"+xFilial("VS9")+"' AND VS9.VS9_NUMIDE='"+PadR(VV9->VV9_NUMATE,TamSX3("VS9_NUMIDE")[1]," ")+"' AND VS9.VS9_TIPOPE='V' AND VS9.VS9_TIPPAG=VSA.VSA_TIPPAG AND VS9.D_E_L_E_T_=' ' ) "
		cQueryAux += "WHERE VSA.VSA_FILIAL='"+xFilial("VSA")+"' AND VSA.VSA_TIPO='1' AND VSA.D_E_L_E_T_=' '"
		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQueryAux ), cSQLAlias , .F. , .T. )
		While !(cSQLAlias)->( Eof() )
			If FGX_SA1SA2((cSQLAlias)->( VSA_CODCLI ),(cSQLAlias)->( VSA_LOJA ),.f.)
				cQuery += " OR ( SE2.E2_FORNECE='"+SA2->A2_COD+"' AND SE2.E2_LOJA='"+SA2->A2_LOJA+"' ) "
			EndIf
			(cSQLAlias)->(DbSkip())
		EndDo
		(cSQLAlias)->(DbCloseArea())
		cQuery += " ) AND SE2.E2_FILORIG='"+xFilial("VV9")+"' AND SE2.D_E_L_E_T_=' '"
		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cSQLAlias, .F., .T. )
		While !(cSQLAlias)->(Eof())
			aAdd(aParcelas,{{"E2_PREFIXO" , (cSQLAlias)->( E2_PREFIXO ) ,nil},;
							{"E2_NUM"     , (cSQLAlias)->( E2_NUM )     ,nil},;
							{"E2_PARCELA" , (cSQLAlias)->( E2_PARCELA ) ,nil},;
							{"E2_TIPO"    , (cSQLAlias)->( E2_TIPO )    ,nil}})
			(cSQLAlias)->(DbSkip())
		Enddo
		(cSQLAlias)->(DbCloseArea())
		DbSelectArea("SE2")
		Pergunte("FIN050",.F.)
		For ni := 1 to len(aParcelas)
			lMsErroAuto := .f.
			MSExecAuto({|x,y,z| FINA050(x,y,z)},aParcelas[ni],,5)
			If lMsErroAuto
				MostraErro()
				DisarmTransaction()
				Return .f.
			EndIf
		Next


	EndIf
	
	For nPosVVA := 1 to len(aVVAs)

	   	If !Empty(aVVAs[nPosVVA,2])

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Excluir VC3 - Frota do Cliente                               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			VX002VC3("C",VV9->VV9_NUMATE,aVVAs[nPosVVA,2])
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza Ultima Movimentacao e Proprietario Atual do Veiculo ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			FGX_AMOVVEI(xFilial("VV1"),aVVAs[nPosVVA,2])

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Limpar DATA de VENDA do Veiculo                              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("VV1")
			DbSetOrder(1)
			If DbSeek(xFilial("VV1")+aVVAs[nPosVVA,1])
				If VV0->VV0_TIPFAT <> "1" .or. ( lVV1_DTUVEN .and. VV1->VV1_DATVEN == VV1->VV1_DTUVEN) // Novo ou Dt.1a.Venda eh igual a Dt.Ult.Venda
					RecLock("VV1",.f.)
					VV1->VV1_DATVEN := ctod("")
					MsUnlock()
					DbSelectArea("VO5")
					DbSetOrder(1)
					If DbSeek(xFilial("VO5")+VV1->VV1_CHAINT)
						RecLock("VO5",.f.)
						VO5->VO5_DATVEN := ctod("")
						MsUnlock()
					EndIf
				EndIf
				If lVV1_DTUVEN // Data da Ultima Venda
					RecLock("VV1",.f.)
					VV1->VV1_DTUVEN := VV1->VV1_DATVEN
					MsUnlock()
				EndIf
			EndIf
						
		EndIf
	
	Next
	
	VXI001ATU(VV9->VV9_NUMATE,cFasePrx)

	If ExistBlock("VXI01DCA")
		If !ExecBlock("VXI01DCA",.f.,.f.,{VV9->VV9_NUMATE,cFasePrx})
			DisarmTransaction()
			Return .f.
		EndIf
	EndIf
	
	End Transaction
	
EndIf

Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VXI001VLVEIº Autor ³ Andre Luis Almeida º Data ³  25/06/12  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Valida se o(s) Veiculo(s) esta(o): VENDIDO ou EM REMESSA   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VXI001VLVEI(aVVAs)
Local lRet     := .t.
Local aQUltMov := {}
Local nj       := 0
Local nPosVVA  := 0
For nPosVVA := 1 to len(aVVAs)
	If !Empty(aVVAs[nPosVVA,1]) // Possui VVA_CHAINT
		VV1->(DbSetOrder(1))
		VV1->(DbSeek(xFilial("VV1")+aVVAs[nPosVVA,1]))
		If VV1->VV1_SITVEI == "1" // Veiculo Vendido
			lRet := .f. // Desconsiderar Veiculo ja Vendido
		ElseIf VV1->VV1_SITVEI == "3" // Remessa
			aQUltMov := FGX_VEIMOVS( VV1->VV1_CHASSI , , )
			For nj := 1 to len(aQUltMov)
				If aQUltMov[nj,1] == "E" // Entrada
					Exit
				ElseIf aQUltMov[nj,1] == "S" // Saida por Remessa
					If len(aQUltMov) >= ( nj+1 )
						If aQUltMov[nj+1,1] == "S" .and. aQUltMov[nj+1,5] == "0" // Saida por Venda
							lRet := .f. // Desconsiderar Veiculo ja Vendido e esta em Remessa
							Exit
						EndIf
					EndIf
				EndIf
			Next
		EndIf
		If !lRet
			MsgStop(STR0004+CHR(13)+CHR(10)+CHR(13)+CHR(10)+STR0005+" "+aVVAs[nPosVVA,2],STR0003) // Impossivel continuar! / Veiculo ja Vendido. / Atencao
			Exit
		EndIf
	EndIf
Next
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VXI001VLCLIº Autor ³ Andre Luis Almeida º Data ³  26/11/13  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Valida se o Cliente esta Bloqueado                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VXI001VLCLI()
Local lRet := .t.
SA1->(DbSetOrder(1))
SA1->(DbSeek(xFilial("SA1")+VV9->VV9_CODCLI+VV9->VV9_LOJA))
If SA1->A1_MSBLQL == "1"
	MsgStop(STR0032+CHR(13)+CHR(10)+CHR(13)+CHR(10)+SA1->A1_COD+"-"+SA1->A1_LOJA+" "+SA1->A1_NOME,STR0003) // Cliente bloqueado! / Atencao
	lRet := .f.
EndIf
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VXI001VLCEVº Autor ³ Andre Luis Almeida º Data ³  13/08/14  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Validar se o Vendedor fez as abordagens no CEV             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Avancar o Atendimento somente se o vendedor ja fez a qtde minima de   º±±
±±º abordagens ou se o % de abordagens eh maior que o estabelecido no VAI º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VXI001VLCEV(_cCodVen)
Local lRet      := .t.
Local cQuery    := ""
Local cSQLAlias := "SQLAlias"
Local nDIAAVA   := 0
Local nPERAVA   := 0
Local nQTDAVA   := 0
Local nTotAge   := 0
Local nTotAbo   := 0
If VAI->(FieldPos("VAI_DIAAVA")) > 0
	cQuery := "SELECT VAI_DIAAVA , VAI_PERAVA , VAI_QTDAVA FROM "+RetSQLName("VAI")+" WHERE VAI_FILIAL='"+xFilial("VAI")+"' AND VAI_CODVEN='"+_cCodVen+"' AND D_E_L_E_T_=' '"
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cSQLAlias, .F., .T. )
	If !(cSQLAlias)->(Eof())
		nDIAAVA := (cSQLAlias)->( VAI_DIAAVA ) // dias a retroagir no CEV para saber a qtde de agendas
		nPERAVA := (cSQLAlias)->( VAI_PERAVA ) // % minimo de abordagens CEV
		nQTDAVA := (cSQLAlias)->( VAI_QTDAVA ) // qtde minima de abordagens CEV
	EndIf
	(cSQLAlias)->(DbCloseArea())
	If ( nDIAAVA + nPERAVA + nQTDAVA ) > 0
		nTotAge := FM_SQL("SELECT COUNT(*) FROM "+RetSQLName("VC1")+" WHERE VC1_FILIAL='"+xFilial("VC1")+"' AND VC1_CODVEN='"+_cCodVen+"' AND VC1_DATAGE>='"+dtos(dDataBase-nDIAAVA)+"' AND D_E_L_E_T_=' '")
		nTotAbo := FM_SQL("SELECT COUNT(*) FROM "+RetSQLName("VC1")+" WHERE VC1_FILIAL='"+xFilial("VC1")+"' AND VC1_CODVEN='"+_cCodVen+"' AND VC1_DATAGE>='"+dtos(dDataBase-nDIAAVA)+"' AND VC1_DATVIS<>' ' AND D_E_L_E_T_=' '")
		// Avancar o Atendimento somente se o vendedor ja fez a qtde minima de abordagens ou se o % de abordagens eh maior que o estabelecido no VAI
		If ( nTotAbo >= nQTDAVA ) .or. ( Round( ( ( nTotAbo / nTotAge ) * 100 ) , 2 ) >= nPERAVA )
			lRet := .t.
		Else
			MsgAlert(STR0033,STR0003) // Impossivel continuar! O vendedor informado nao atingiu o limite minimo de abordagens no CEV. / Atencao
			lRet := .f.
		EndIf
	EndIf
	DbSelectArea("VV9")
EndIf
Return lRet
