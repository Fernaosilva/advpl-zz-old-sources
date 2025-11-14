#INCLUDE "sm3m100.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "IsamQry.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} SM3M100

Recalcula os saldos em estoque

@author Wanderley Goncalves
@since 10/05/2002
@version 1.0
/*/
//-------------------------------------------------------------------
Function SM3M100()

Local nOpca			:= 0
Local aPerg 		:= {}
Local oDados 		:= SmRestContent()
Local lRet			:= .T.
Local dUltFec
Local oDlg

Private cCadastro 	:= STR0001 //"Ajuste de Saldos em Estoque"

If EMPTY(oDados) //Chamada pelo First
	
	dUltFec := GetMv("MV_ULMES")
	
	If dDataBase() >= dUltFec

		M3100PERG("M3M100")

		DEFINE MSDIALOG oDlg FROM 150,220 TO 388,600 TITLE cCadastro PIXEL
		DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD
		
		@ 1,1 SAY STR0002 of oDlg  //"Este programa tem como objetivo  recalcular o saldo atual no  estoque"
		@ 2,1 SAY STR0003 of oDlg //"dos itens selecionados  por armazém. Ele partirá do  saldo inicial do"
		@ 3,1 SAY STR0004 of oDlg //"período e considerará todas as Notas Fiscais de Entrada, Notas Fiscais"
		@ 4,1 SAY STR0005 of oDlg  //"de Saída, Requisições, Devoluções  e Produções  feitas até o  momento."
	
		@ 100,070 BUTTON STR0006 SIZE 35 ,10   FONT oDlg:oFont  OF oDlg PIXEL ACTION Pergunte("M3M100",.T. )  //'Parâmetros'
		@ 100,107 BUTTON STR0007 SIZE 35 ,10   FONT oDlg:oFont ACTION (oDlg:End())  OF oDlg PIXEL   //'<< Cancela'
		@ 100,145 BUTTON STR0008 SIZE 35 ,10   FONT oDlg:oFont ACTION (nOpca:=1,oDlg:End())  OF oDlg PIXEL   //'Confirma >>'
	
		ACTIVATE MSDIALOG oDlg //CENTERED
	
		If nOpca == 1
			Processa({|lEnd| M3100Processa(dUltFec)})  // Chamada da funcao de recalculo
		Endif	
	Else  
		HELP(2, STR0012, STR0013+" ("+DTOC(dUltFec)+").")
	EndIf

Else
	
	Begin Transaction
		If !SMRESTSTART("SM3M100", 1, "M3100REST", oDados)
			HELP(2, "NOLOCK", "Não foi possível iniciar o processo.", "Verifique se ele já está em execução.")
			lRet := .F.
		EndIf

	End Transaction
	
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M3100REST

Chamada para a função de recalculo dos saldos em estoque

@author Allan Constantino Bonfim
@since 17/12/2015
@version 1.0
/*/
//-------------------------------------------------------------------
Function M3100REST(cDados, cNewEmp, cNewFil)

Return SmRestBackground(cDados, "SM3M100", STR0001, "RecalculationofBalancesinStock", cNewEmp, cNewFil, {|| M3100PROCESSA() })

//-------------------------------------------------------------------
/*/{Protheus.doc} M3100Processa

Recalcula os saldos em estoque

@author Wanderley Goncalves
@since 10/05/2002
@version 1.0
/*/
//-------------------------------------------------------------------
Function M3100Processa(dUltFec, aInvent)

Local lRet      := .T.
Local aRecSB2	:= {}
Local aQuantTT	:= {} // {CODPROD,LOCAL,QATU,SALSC,SALPC,SALPV,QFIM,Lote,Validade do lote )
Local nSaldoIni	:= 0
Local nQtdAux   := 0 
Local cLoteDe	:= ""
Local cLoteAte	:= ""
Local cLocalDe	:= ""
Local cLocalAte	:= ""
Local cLocal	:= Space(Len(SB2->B2_LOCAL))
Local cLote		:= Space(Len(SB2->B2_LOTE))
Local nQTER		:= 0
Local nQNPT		:= 0
Local nQTNP		:= 0
Local nPesq     := 0
Local lTela		:= .T.
Local oDados    := SmRestContent()
Local cResulPrc	:= ""
Local cArqTmp	:= "\LogErr.txt"
Local nPos
Local nIndex
Local nRegSB9
Local nQtdFec
Local cCond
Local cIndex
Local cDescProd
Local aParams
Local aFilial    := XSELECT #(XX2_GRUPO), #(XX2_CODFIL) FROM (TAB XX2 WHERE XX2_GRUPO == ?cEmpAnt?) GROUP BY XX2_GRUPO+XX2_CODFIL
Local aFilExe
Local nI
Local cFantBKP   := cFilAnt
Local cEantBKP   := cEmpAnt
Local aFilAtual  := {{cEmpAnt, SubStr(cFilAnt, 3)}}
Local cMsExp
Default aInvent	:= {}

Private cFilSB1 := xFilial("SB1")
Private cFilSB2 := xFilial("SB2")
Private cFilSB9 := xFilial("SB9")
Private cFilSC1 := xFilial("SC1")
Private cFilSC2 := xFilial("SC2")
Private cFilSC5 := xFilial("SC5")
Private cFilSC6 := xFilial("SC6")
Private cFilSC8 := xFilial("SC8")
Private cFilSD4 := xFilial("SD4")

lTela := EMPTY(oDados)

If Empty(aInvent)
M3100PERG("M3M100")
Else
	MV_PAR01 := aInvent[1,1]
	MV_PAR02 := aInvent[2,1]
	MV_PAR03 := aInvent[1,2]
	MV_PAR04 := aInvent[2,2]
	MV_PAR05 := aInvent[1,3]
	MV_PAR06 := aInvent[2,3]
EndIf

DbSelectArea("SB1") // Constroi a partir do SB1.
DbSetOrder(1) //B1_FILIAL+B1_CODPROD
DbSeek(xFilial("SB1")+mv_par01,.T.)

aQuantTT := {}

cLocalDe := MV_PAR03
cLocalAte := MV_PAR04

If lTela

	cLoteDe		:= mv_par05
	cLoteAte	:= mv_par06
	ProcRegua(RecCount())

Else

	dUltFec 	:= GetMv("MV_ULMES")		
	cLoteDe		:= mv_par05
	cLoteAte	:= mv_par06

	If dDataBase() < dUltFec
		lRet := .F.				
	EndIf
	
EndIf

If lRet

	#IFDEF TOP
		FWMsgRun(, {|| M3100Busca(@aQuantTT, dUltFec, lTela)}, "Executando recálculo...")
	#ELSE
		Do While SB1->(B1_CODPROD <= mv_par02 .And. !Eof()) .And. cFilSB1 == SB1->B1_FILIAL
			
			If lTela
				IncProc(STR0009) //"Atualizando Saldo do Estoque"
			EndIf
		
			aFilExe := ChkCentr(aFilial, aFilAtual,"COM")
			For nI := 1 To Len(aFilExe)
				cFilAnt   := aFilExe[nI][1]+aFilExe[nI][2]
				cEmpAnt   := aFilExe[nI][1]
				cAliasEsp := GetAliasEsp()	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Ajusta Saldo em Solicitacao de Compras no SB2                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SC0->(DbSetOrder(1))  // C0_NUMSOL
				DbselectArea( "SC1" )
				DbSetOrder(2) // C1_CODPROD+C1_NUMSOL+C1_ITEM
				DbSeek(xFilial("SC1")+SB1->B1_CODPROD)
				Do While SC1->(C1_CODPROD == SB1->B1_CODPROD .And. ! Eof()) .And. cFilSC1 == SC1->C1_FILIAL
					
					   IF SC0->(DbSeek(xFilial("SC0")+SC1->C1_NUMSOL) .And. C0_EMISSAO <= dDataBase()) ;
						   .And. SC1->C1_LOCAL >= mv_par03 .And. SC1->C1_LOCAL <= mv_par04
							nPos := Ascan(aQuantTT,{|x| x[1] == SC1->C1_CODPROD .And.;
							x[2] == SC1->C1_LOCAL})
							If nPos > 0
								aQuantTT[nPos, 4] += (SC1->C1_QUANT - SC1->C1_QUJE)
							Else
								aadd(aQuantTT,{SC1->C1_CODPROD,SC1->C1_LOCAL,0,(SC1->C1_QUANT - SC1->C1_QUJE),0,0,0,0,0,Space(Len(SB2->B2_LOTE)),StoD(""),0,0,0,StoD("")})
							EndIf
						EndIf
					
					SC1->(DbSkip())
				EndDo
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Ajusta Saldo em Pedido de Compras no SB2                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				SC7->(DbSetOrder())  //C7_NUMPED
				DbselectArea( "SC8" )
				DbSetOrder(3)
				DbSeek(xFilial("SC8")+SB1->B1_CODPROD)
				Do While SC8->(C8_CODPROD == SB1->B1_CODPROD .And. !Eof()) .And. cFilSC8 == SC8->C8_FILIAL
				    If SC7->(DbSeek(xFilial("SC7")+SC8->C8_NUMPED) .And. C7_EMISSAO <= dDataBase()) .And. ;
					   SC8->C8_LOCAL >= mv_par03 .And. SC8->C8_LOCAL <= mv_par04
						nPos := Ascan(aQuantTT,{|x| x[1] == SC8->C8_CODPROD .And.;
						x[2] == SC8->C8_LOCAL})
						If nPos > 0
							aQuantTT[nPos, 5] += (SC8->C8_QUANT - SC8->C8_QUJE)
						Else
							aadd(aQuantTT,{SC8->C8_CODPROD,SC8->C8_LOCAL,0,0,(SC8->C8_QUANT - SC8->C8_QUJE),0,0,0,0,Space(Len(SB2->B2_LOTE)),StoD(""),0,0,0,StoD("")})
						EndIf
					EndIf
					SC8->(DbSkip())
				EndDo
			Next
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Ajusta Saldo em Pedido de Venda no SC6                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aFilExe := ChkCentr(aFilial, aFilAtual,"FAT")
			For nI := 1 To Len(aFilExe)
				cFilAnt   := aFilExe[nI][1]+aFilExe[nI][2]
				cEmpAnt   := aFilExe[nI][1]
				cAliasEsp := GetAliasEsp()	
			
				DbSelectArea("SF4")
				DbSetOrder(1)
				dbSelectArea("SC6") //Localizo todas as ocorrencias de pedido de venda do produto
				cIndex 	:= CriaTrab(nil,.f.)
				SC6->(dbSetOrder(2))
				aParams := {	{ "cLoteDe",	PadR(AllTrim(cLoteDe),Len(Criavar("SB2","B2_LOTE") ) ) } ;
							,	{ "cLoteAte",	PadR(AllTrim(cLoteAte),Len(Criavar("SB2","B2_LOTE") ) ) } ;
							,	{ "cLocalDe",	PadR(AllTrim(cLocalDe),Len(Criavar("SB2","B2_LOCAL") ) ) } ;
							,	{ "cLocalAte",PadR(AllTrim(cLocalAte),Len(Criavar("SB2","B2_LOCAL") ) ) } ;
				}
				cCond := UnquotTran("C6_CODPROD == ?SB1->B1_CODPROD? .And. C6_FILIAL = ?xFilial('SC6')?" ;
							+" .And. (C6_LOTE >= ?cLoteDe? .And. C6_LOTE <= ?cLoteAte?)";
							+" .And. (C6_LOCAL >= ?cLocalDe? .And. C6_LOCAL <= ?cLocalAte?)", aParams)
				
				If GetRemoteType() <> -1
					cArqErro := "C:\LogErr.txt"
				Else
					cArqErro := cArqTmp
				EndIf
			
				Str2File(cCond+CRLF, cArqErro, 1)
				
				If !("'" $ SB1->B1_CODPROD .Or. '"' $ SB1->B1_CODPROD)
					DbSetFilter({||&cCond},cCond)
				Else
					DbClearFilter()
				EndIf
				dbGoTop()
				Do While !SC6->(Eof())
					If SC6->(&cCond)
						DbSelectArea("SC5") //Procuro o PV equivalente e verifico se existe NF cadastrada
						DbSetOrder(1)
						DbSeek(xFilial("SC5")+SC6->C6_NUM)
						If !SC5->(Eof()) .And. SC5->C5_STATUS != "2" .And. SC5->C5_STATUS != "3" //PV ENC
					       If SC5->C5_STATUS $ "7/8"  //PV classificado, ou seja, tem um remito correspondente / 7 - 8 se o pedido nao e um orcamento somente
					          SC6->(DbSkip())
					          Loop
						    EndIf		
						    
							SF4->( MSSeek(xFilial("SF4")+SC6->C6_TES) )
							
							If SF4->F4_ESTOQUE == "2"
								SC6->(DbSkip())
								Loop
							EndIf
				
							If SC5->(C5_EMISSAO <= dDataBase()) .And. ;
								SC6->(C6_LOCAL >= mv_par03 .And.C6_LOCAL <= mv_par04) .And. (SC6->C6_LOTE >= PadR(AllTrim(cLoteDe),Len(Criavar("SB2","B2_LOTE") ) ) .Or. SC6->C6_LOTE <= PadR(AllTrim(cLoteAte),Len(Criavar("SB2","B2_LOTE") ) ) )
								If SmUseLote(SC6->C6_CODPROD, .T.) $ "L/F"
									nPos := Ascan(aQuantTT,{|x| x[1]== SC6->C6_CODPROD .And.;
									x[2]== SC6->C6_LOCAL .And.;
									x[10]== SC6->C6_LOTE })			
				
								Else
									nPos := Ascan(aQuantTT,{|x| x[1]== SC6->C6_CODPROD .And.;
									x[2]== SC6->C6_LOCAL })
								EndIf
											
								If nPos > 0
									aQuantTT[nPos, 6] += SC6->C6_QUANT - SC6->C6_QTDFAT
								Else
									aadd(aQuantTT,{SC6->C6_CODPROD,SC6->C6_LOCAL,0,0,0,(SC6->C6_QUANT - SC6->C6_QTDFAT),0,0,0,SC6->C6_LOTE,SC6->C6_DTVALID,0,0,0,SC6->C6_DTFABRI})
								EndIf 
								
							EndIf
						EndIf
					EndIf
					DbSelectArea("SC6")
					DbSkip()
				EndDo
			
				dbSelectArea("SC6")
				RetIndex("SC6")
				DbClearFilter()
				If !Empty(cIndex)
					ferase( cIndex+OrdBagExt())
				EndIf
			Next
			
			cFilAnt := cFantBKP 
			cEmpAnt := cEantBKP 
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Ajusta Saldo ORDEM PRODUCAO ENTRADA                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			dbSelectArea("SC2") 
			dbSetOrder(2)   // ordem de PRODUTO
			dbSeek(xFilial("SC2")+SB1->B1_CODPROD)
				
			Do While SC2->(! Eof().And. C2_CODPROD == SB1->B1_CODPROD) .And. cFilSC2 == SC2->C2_FILIAL
				If SC2->(C2_EMISSAO <= dDataBase()) .And. ;
					SC2->(C2_LOCAL >= mv_par03 .And.C2_LOCAL <= mv_par04) .And. (SC2->C2_LOTE >= PadR(AllTrim(cLoteDe),Len(Criavar("SB2","B2_LOTE") ) ) .And. SC2->C2_LOTE <= PadR(AllTrim(cLoteAte),Len(Criavar("SB2","B2_LOTE") ) ) )
					If SmUseLote(SC2->C2_CODPROD, .T.) $ "L/F"
						nPos := Ascan(aQuantTT,{|x| x[1]== SC2->C2_CODPROD .And.;
						x[2]== SC2->C2_LOCAL .And.;
						x[10]== SC2->C2_LOTE })
					Else
						nPos := Ascan(aQuantTT,{|x| x[1]== SC2->C2_CODPROD .And.;
						x[2]== SC2->C2_LOCAL })
					EndIf
		
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica se OP esta finalizada.                              ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					DbSelectArea("SD3")
					dbSetOrder(3)
					If dbSeek(xFilial("SD3")+SC2->(C2_NUM+C2_ITEM+C2_SEQUEN+C2_CODPROD))
						Do While SD3->(! Eof().And. SD3->D3_CODPROD == SB1->B1_CODPROD)
							nQtdAux := If((SC2->C2_QUANT - SC2->C2_QUJE - SC2->C2_PERDA - SC2->C2_RESIDUO) > 0, (SC2->C2_QUANT - SC2->C2_QUJE - SC2->C2_PERDA - SC2->C2_RESIDUO), 0)
						 	If SD3->D3_ESTORNO <> '1' .and. SD3->D3_PARCTOT == "2"
						 		nQtdAux := 0
						 	EndIf
						 	SD3->(dbSkip())
						EndDo
					Else
						nQtdAux := If((SC2->C2_QUANT - SC2->C2_QUJE - SC2->C2_PERDA - SC2->C2_RESIDUO) > 0, (SC2->C2_QUANT - SC2->C2_QUJE - SC2->C2_PERDA - SC2->C2_RESIDUO), 0)
					EndIf
		
					If nPos > 0
						aQuantTT[nPos, 8] += nQtdAux
					Else
						aadd(aQuantTT,{SC2->C2_CODPROD,SC2->C2_LOCAL,0,0,0,0,0,nQtdAux,0,SC2->C2_LOTE,SC2->C2_DTVALID,0,0,0,SC2->C2_DTFABRI})
					EndIf
				EndIf
				DbSelectArea("SC2")
				DbSkip()
			EndDo
			
			dbSelectArea("SC2")
			dbSetOrder(1)
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Ajusta Saldo ORDEM PRODUCAO SAIDA (EMPENHOS P/ OP)           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			dbSelectArea("SD4") 
			dbSetOrder(1)   // ordem de PRODUTO
			dbSeek(xFilial("SD4")+SB1->B1_CODPROD)
			Do While SD4->(! Eof().And. D4_CODPROD == SB1->B1_CODPROD) .And. cFilSD4 == SD4->D4_FILIAL
				If 	SD4->(D4_LOCAL >= mv_par03 .And.D4_LOCAL <= mv_par04) .And. (SD4->D4_LOTE >= PadR(AllTrim(cLoteDe),Len(Criavar("SB2","B2_LOTE") ) ) .And. SD4->D4_LOTE <= PadR(AllTrim(cLoteAte),Len(Criavar("SB2","B2_LOTE") ) ))
					If SmUseLote(SD4->D4_CODPROD, .T.) $ "L/F"
						nPos := Ascan(aQuantTT,{|x| x[1]== SD4->D4_CODPROD .And.;
						x[2]== SD4->D4_LOCAL .And.;
						x[10]== SD4->D4_LOTE})
						
					Else
						nPos := Ascan(aQuantTT,{|x| x[1]== SD4->D4_CODPROD .And.;
						x[2]== SD4->D4_LOCAL})
					EndIf
					
					If nPos > 0
						aQuantTT[nPos, 9] += D4_QUANT
					Else
						aadd(aQuantTT,{SD4->D4_CODPROD,SD4->D4_LOCAL,0,0,0,0,0,0,D4_QUANT,SD4->D4_LOTE,SD4->D4_DTVALID,0,0,0,SD4->D4_DTFABRI})
					EndIf
				EndIf
				
				DbSelectArea("SD4")
				DbSkip()
				
			EndDo
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Inicia recalculo do saldo em estoque                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica as entradas                                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			aFilExe := ChkCentr(aFilial, aFilAtual, "COM")
			For nI := 1 To Len(aFilExe)
				cFilAnt   := aFilExe[nI][1]+aFilExe[nI][2]
				cEmpAnt   := aFilExe[nI][1]
				cAliasEsp := GetAliasEsp()
				
				dbSelectArea("SD1") //Seleciono todas as entradas a partir da data especificada
				cIndex 	:= CriaTrab(nil,.f.)
											
				aParams := {	{ "cLoteDe",	PadR(AllTrim(cLoteDe),Len(Criavar("SB2","B2_LOTE") ) ) } ;
							,	{ "cLoteAte",	PadR(AllTrim(cLoteAte),Len(Criavar("SB2","B2_LOTE") ) ) } ;
							,	{ "dUltFec",	dUltFec } ;
							,	{ "cLocalDe",	PadR(AllTrim(cLocalDe),Len(Criavar("SB2","B2_LOCAL") ) ) } ;
							,	{ "cLocalAte",PadR(AllTrim(cLocalAte),Len(Criavar("SB2","B2_LOCAL") ) ) } ;
				}
				cCond := UnquotTran('D1_FILIAL == ?xFilial("SD1")? .And. D1_CODPROD == ?SB1->B1_CODPROD? .And. DTOS(D1_DTDIGIT) > ?dUltFec? .And. DTOS(D1_DTDIGIT) <= ?dDataBase()?' ;
										+ ' .And. (D1_LOTE >= ?cLoteDe? .And. D1_LOTE <= ?cLoteAte?)';
										+' .And. (D1_LOCAL >= ?cLocalDe? .And. D1_LOCAL <= ?cLocalAte?)', aParams)
				
				If GetRemoteType() <> -1
					cArqErro := "C:\LogErr.txt"
				Else
					cArqErro := cArqTmp
				EndIf
			
				Str2File(cCond+CRLF, cArqErro, 1)		
				
				If !("'" $ SB1->B1_CODPROD .Or. '"' $ SB1->B1_CODPROD) 
					DbSetFilter({||&cCond},cCond)
				Else
					dbClearFilter()
				EndIf
				dbGoTop()
				Do While !SD1->(Eof())
					If SD1->(&cCond)
					    If cPaisLoc != "BRA"
						   If SD1->D1_TIPO == "1"   //Normal
						      If !Empty(SD1->D1_REMITO)  //NF gerada a partir de um remito, logo, nao deve considerar no recalculo
						         DbSkip()
						         Loop
						      EndIf
						   EndIf
						EndIf		    	
						If AllTrim(Posicione("SF1",1,SD1->(D1_DOC+D1_SERIE+D1_PESSOA+D1_TIPO),"F1_STATUS")) == "2"
							dbSelectArea("SD1")
							dbSkip()
							Loop
						EndIf
						DbSelectArea("SF4")
						DbSetOrder(1)
						DbSeek(xFilial("SF4")+SD1->D1_TES)
						If SF4->F4_ESTOQUE == "1"
							If SD1->D1_LOCAL >= mv_par03 .And. SD1->D1_LOCAL <= mv_par04 .And. SD1->D1_LOTE >= PadR(AllTrim(cLoteDe),Len(Criavar("SB2","B2_LOTE") ) ) .And. SD1->D1_LOTE <= PadR(AllTrim(cLoteAte),Len(Criavar("SB2","B2_LOTE") ) )
								If SmUseLote(SD1->D1_CODPROD, .T.) $ "L/F"
									nPos := Ascan(aQuantTT,{|x| x[1]== SD1->D1_CODPROD .And.;
									x[2]== SD1->D1_LOCAL .And.;
									x[10]== SD1->D1_LOTE})				
								Else
									nPos := Ascan(aQuantTT,{|x| x[1]== SD1->D1_CODPROD .And.;
									x[2]== SD1->D1_LOCAL})
								EndIf				
								
								If nPos > 0
									aQuantTT[nPos, 3] += SD1->D1_QUANT
								Else
									aadd(aQuantTT,{SD1->D1_CODPROD,SD1->D1_LOCAL,SD1->D1_QUANT,0,0,0,0,0,0,SD1->D1_LOTE,SD1->D1_DTVALID,0,0,0,SD1->D1_DTFABRI})
								EndIf
							EndIf
						EndIf
					EndIf
					DbSelectArea("SD1")
					SD1->(DbSkip())
				EndDo
				
				dbSelectArea("SD1")
				RetIndex("SD1")
				DbClearFilter()
				Set Filter To
				If !Empty(cIndex)
					ferase( cIndex+OrdBagExt())
				EndIf
			Next
			
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica as saidas                                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			aFilExe := ChkCentr(aFilial, aFilAtual,"FAT")
			For nI := 1 To Len(aFilExe)
				cFilAnt   := aFilExe[nI][1]+aFilExe[nI][2]
				cEmpAnt   := aFilExe[nI][1]
				cAliasEsp := GetAliasEsp()
				
				dbSelectArea("SD2") //Seleciono todas as saidas a partir da data especificada
				cIndex 	:= CriaTrab(nil,.f.)
				
				aParams := {	{ "cLoteDe",	PadR(AllTrim(cLoteDe),Len(Criavar("SB2","B2_LOTE") ) ) } ;
						,	{ "cLoteAte",	PadR(AllTrim(cLoteAte),Len(Criavar("SB2","B2_LOTE") ) ) } ;
						,	{ "dUltFec",	dUltFec } ;
						,	{ "cLocalDe",	PadR(AllTrim(cLocalDe),Len(Criavar("SB2","B2_LOCAL") ) ) } ;
						,	{ "cLocalAte",PadR(AllTrim(cLocalAte),Len(Criavar("SB2","B2_LOCAL") ) ) } ;
				}
				cCond := UnquotTran('D2_FILIAL == ?xFilial("SD2")? .And. D2_CODPROD == ?SB1->B1_CODPROD? .And. DTOS(D2_DTDIGIT) > ?dUltFec? .And. DTOS(D2_DTDIGIT) <= ?dDataBase()?' ;
										+' .And. ( D2_LOTE >= ?cLoteDe? .And. D2_LOTE <= ?cLoteAte?)';
										+' .And. (D2_LOCAL >= ?cLocalDe? .And. D2_LOCAL <= ?cLocalAte?)', aParams)
				
				If GetRemoteType() <> -1
					cArqErro := "C:\LogErr.txt"
				Else
					cArqErro := cArqTmp
				EndIf
			
				Str2File(cCond+CRLF, cArqErro, 1)
				
				If !("'" $ SB1->B1_CODPROD .Or. '"' $ SB1->B1_CODPROD)
					DbSetFilter({||&cCond},cCond)
				Else
					DbClearFilter()
				EndIf
				dbGoTop()
				Do While !SD2->(Eof())
					If SD2->(&cCond)
					    If cPaisLoc != "BRA"
						   If SD2->D2_TIPO == "1"   //Normal
						      If !Empty(SD2->D2_REMITO)  //NF gerada a partir de um remito, logo, nao deve considerar no recalculo
						         DbSkip()
						         Loop
						      EndIf
						   EndIf
						EndIf		    		
						If AllTrim(Posicione("SF2",1,SD2->(D2_DOC+D2_SERIE+D2_PESSOA+D2_TIPO),"F2_STATUS")) == "2"
							dbSelectArea("SD2")                                                             	
							dbSkip()
							Loop
						EndIf
						DbSelectArea("SF4")
						DbSetOrder(1)
						DbSeek(xFilial("SF4")+SD2->D2_TES)
						If SF4->F4_ESTOQUE == "1"
							If SD2->(D2_LOCAL >= mv_par03 .And. D2_LOCAL <= mv_par04 .And. D2_LOTE >= PadR(AllTrim(cLoteDe),Len(Criavar("SB2","B2_LOTE") ) ) .And. D2_LOTE <= PadR(AllTrim(cLoteAte),Len(Criavar("SB2","B2_LOTE") ) ))
								If SmUseLote(SD2->D2_CODPROD, .T.) $ "L/F"
									nPos := Ascan(aQuantTT,{|x| x[1]== SD2->D2_CODPROD .And.;
									x[2]== SD2->D2_LOCAL .And.;
									x[10]== SD2->D2_LOTE })	
								Else
									nPos := Ascan(aQuantTT,{|x| x[1]== SD2->D2_CODPROD .And.;
									x[2]== SD2->D2_LOCAL })
								EndIf
												
								If nPos > 0
									aQuantTT[nPos, 3] -= SD2->D2_QUANT
								Else
									aadd(aQuantTT,{SD2->D2_CODPROD,SD2->D2_LOCAL,SD2->D2_QUANT*(-1),0,0,0,0,0,0,SD2->D2_LOTE,SD2->D2_DTVALID,0,0,0,SD2->D2_DTFABRI})
								EndIf
							EndIf
						EndIf
					EndIf
					DbSelectArea("SD2")
					SD2->(DbSkip())
				EndDo
				
				dbSelectArea("SD2")
				RetIndex("SD2")
				DbClearFilter()
				Set Filter To
				If !Empty(cIndex)
					ferase( cIndex+OrdBagExt())
				EndIf
			Next
			
			cFilAnt := cFantBKP 
			cEmpAnt := cEantBKP
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica as movimentacoes internas                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SD3") //Seleciono todas as mov.internas a partir da data especificada
			cIndex 	:= CriaTrab(nil,.f.)
			
			aParams := {	{ "cLoteDe",	PadR(AllTrim(cLoteDe),Len(Criavar("SB2","B2_LOTE") ) ) } ;
					,	{ "cLoteAte",	PadR(AllTrim(cLoteAte),Len(Criavar("SB2","B2_LOTE") ) ) } ;
					,	{ "dUltFec",	dUltFec } ;
					,	{ "cLocalDe",	PadR(AllTrim(cLocalDe),Len(Criavar("SB2","B2_LOCAL") ) ) } ;
					,	{ "cLocalAte",PadR(AllTrim(cLocalAte),Len(Criavar("SB2","B2_LOCAL") ) ) } ;
			}
			cCond := UnquotTran('D3_FILIAL == ?xFilial("SD3")? .And. D3_CODPROD == ?SB1->B1_CODPROD? .And. DTOS(D3_EMISSAO) > ?dUltFec? .And. DTOS(D3_EMISSAO) <= ?dDataBase()? .And. D3_ESTORNO<>"1"' ;
								+" .And. ( D3_LOTE >= ?cLoteDe? .And. D3_LOTE <= ?cLoteAte?)";
								+" .And. (D3_LOCAL >= ?cLocalDe? .And. D3_LOCAL <= ?cLocalAte?)", aParams)
			
			If GetRemoteType() <> -1
				cArqErro := "C:\LogErr.txt"
			Else
				cArqErro := cArqTmp
			EndIf
			
			Str2File(cCond+CRLF, cArqErro, 1)
			
			If !("'" $ SB1->B1_CODPROD .Or. '"' $ SB1->B1_CODPROD) 
				DbSetFilter({||&cCond},cCond)
			Else
				DbClearFilter()
			EndIf
			dbGoTop()
			Do While SD3->(D3_CODPROD == SB1->B1_CODPROD ;
				 .And. DtoS(D3_EMISSAO) > DtoS(dUltFec) .And. !Eof())
				//
				If SD3->(&cCond)
					If SD3->(D3_LOCAL >= mv_par03 .And. D3_LOCAL <= mv_par04 .And. D3_LOTE >= PadR(AllTrim(cLoteDe),Len(Criavar("SB2","B2_LOTE") ) ) .And. D3_LOTE <= PadR(AllTrim(cLoteAte),Len(Criavar("SB2","B2_LOTE") ) ))
						If SmUseLote(SD3->D3_CODPROD, .T.) $ "L/F"
							nPos := Ascan(aQuantTT,{|x| x[1]== SD3->D3_CODPROD .And.;
							x[2]== SD3->D3_LOCAL.And.;
							x[10]== SD3->D3_LOTE})
						Else
							nPos := Ascan(aQuantTT,{|x| x[1]== SD3->D3_CODPROD .And.;
							x[2]== SD3->D3_LOCAL})
						EndIf
						If SD3->D3_CODTM > "500" //Saidas
							If nPos > 0
								aQuantTT[nPos, 3] -= SD3->D3_QUANT
							Else
								aadd(aQuantTT,{SD3->D3_CODPROD,SD3->D3_LOCAL,SD3->D3_QUANT*(-1),0,0,0,0,0,0,SD3->D3_LOTE,SD3->D3_DTVALID,0,0,0,SD3->D3_DTFABRI})
							EndIf
						Else  //Entradas
							If nPos > 0
								aQuantTT[nPos, 3] += SD3->D3_QUANT
							Else
								aadd(aQuantTT,{SD3->D3_CODPROD,SD3->D3_LOCAL,SD3->D3_QUANT,0,0,0,0,0,0,SD3->D3_LOTE,SD3->D3_DTVALID,0,0,0,SD3->D3_DTFABRI})
							EndIf
						EndIf
					EndIf
				EndIf
				SD3->(DbSkip())
			EndDo
			
			dbSelectArea("SD3")
			RetIndex("SD3")
			DbClearFilter()
			Set Filter To
			If !Empty(cIndex)
				ferase( cIndex+OrdBagExt())
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica os saldos iniciais                                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("SB9")
			DbSetOrder(1)
			DbSeek(xFilial("SB9")+SB1->B1_CODPROD)
			cFilSB9 := xFilial("SB9")
			Do While SB9->(B9_CODPROD == SB1->B1_CODPROD .And. ! Eof()) .And. cFilSB9 == SB9->B9_FILIAL
			
				cLocal := SB9->B9_LOCAL
				cLote := SB9->B9_LOTE
				If cLocal >= mv_par03 .And. cLocal <= mv_par04 .And. ( cLote >= PadR(AllTrim(cLoteDe),Len(Criavar("SB2","B2_LOTE") ) ) .And. cLote <= PadR(AllTrim(cLoteAte),Len(Criavar("SB2","B2_LOTE") ) )) ;
					.And. SB9->B9_DATA <= dDataBase() //.And. B9_DATA >= dUltFec 
					
		            nRegSB9 := SB9->(RECNO())
					//DbSeek(SB9->B9_CODPROD+SB9->B9_LOCAL+DTOS(dUltFec) , .T.)
					cFilSB9 := xFilial("SB9")
					While SB9->(B9_CODPROD == SB1->B1_CODPROD .And. B9_LOCAL == cLocal .And. B9_LOTE == cLote;
							.And. B9_DATA <= dDataBase().And. ! Eof())  .And. cFilSB9 == SB9->B9_FILIAL //.And. B9_DATA >= dUltFec 
						DBSkip()
					EndDo	
					DbSkip(-1)
								
					If  SB9->(! BOF().And. B9_CODPROD == SB1->B1_CODPROD ;
								.And. B9_LOCAL == cLocal .And. ( B9_LOTE >= PadR(AllTrim(cLoteDe),Len(Criavar("SB2","B2_LOTE") ) ) .And. B9_LOTE <= PadR(AllTrim(cLoteAte),Len(Criavar("SB2","B2_LOTE") ) )); //.And. B9_DATA >= dUltFec 
								.And. B9_DATA <= dDataBase() .And. ! Eof()) 
								
						nSaldoIni := SB9->B9_QINI
			
						nQtdFec   := If(SB9->B9_DATA == dUltFec, nSaldoIni, 0)
						If SmUseLote(SB9->B9_CODPROD, .T.) $ "L/F"
							nPos := Ascan(aQuantTT,{|x| x[1]== SB9->B9_CODPROD .And.;
										x[2]== SB9->B9_LOCAL .And.;
										x[10]== SB9->B9_LOTE})     
						Else
							nPos := Ascan(aQuantTT,{|x| x[1]== SB9->B9_CODPROD .And.;
							x[2]== SB9->B9_LOCAL})     
						EndIf
						If nPos > 0
							aQuantTT[nPos, 3] += nSaldoIni
							aQuantTT[nPos, 7] := nQtdFec
						Else
							aadd(aQuantTT,{SB9->B9_CODPROD,SB9->B9_LOCAL,nSaldoIni,0,0,0,nQtdFec,0,0,SB9->B9_LOTE,SB9->B9_DTVALID,0,0,0,SB9->B9_DTFABRI})
						EndIf
					EndIf
					
					If SB9->(BOF())
						SB9->(DbGoto(nRegSB9))
					EndIf
				EndIf
			
				SB9->(DbSkip())
			EndDo
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica Poder De/Em Terceiros                               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DbSelectArea("SB6")
			DbSetOrder(1)
			DbSeek(xFilial("SB6")+SB1->B1_CODPROD)
			cFilSB6 := xFilial("SB6")
			Do While SB6->(B6_PRODUTO == SB1->B1_CODPROD .And. ! Eof()) .And. cFilSB6 == SB6->B6_FILIAL
			
				cLocal := SB6->B6_LOCAL
				cLote  := SB6->B6_LOTE
				
				If cLocal >= mv_par03 .And. cLocal <= mv_par04 .And. (cLote >= PadR(AllTrim(cLoteDe),Len(Criavar("SB2","B2_LOTE") ) ) .And. cLote <= PadR(AllTrim(cLoteAte),Len(Criavar("SB2","B2_LOTE") ) )) ;
					.And. SB6->B6_EMISSAO <= dDataBase()
					
		            nRegSB6 := SB6->(Recno())
								
					If  SB6->(! BOF().And. B6_PRODUTO == SB1->B1_CODPROD ;
								.And. B6_LOCAL == cLocal .And. ( B6_LOTE >= PadR(AllTrim(cLoteDe),Len(Criavar("SB2","B2_LOTE") ) ) .And. B6_LOTE <= PadR(AllTrim(cLoteAte),Len(Criavar("SB2","B2_LOTE") ) ));
								.And. B6_EMISSAO <= dDataBase() .And. ! Eof()) 
		
						If SB6->B6_TES < "500" .And. SB6->B6_PODER3 == "R"
							nQNPT := 0
							nQTNP := SB6->B6_QUANT
						ElseIf SB6->B6_TES < "500" .And. SB6->B6_PODER3 == "D"
							nQNPT := -(SB6->B6_QUANT)
							nQTNP := 0
						ElseIf SB6->B6_TES >= "500" .And. SB6->B6_PODER3 == "R"
							nQNPT := SB6->B6_QUANT
							nQTNP := 0					
						ElseIf SB6->B6_TES >= "500" .And. SB6->B6_PODER3 == "D"
							nQNPT := 0
							nQTNP := -(SB6->B6_QUANT)
						EndIf					
								
						If SmUseLote(SB6->B6_PRODUTO, .T.) $ "L/F"
							nPos := Ascan(aQuantTT,{|x| x[1]== SB6->B6_PRODUTO .And.;
										x[2]== SB6->B6_LOCAL .And.;
										x[10]== SB6->B6_LOTE})
						Else
							nPos := Ascan(aQuantTT,{|x| x[1]== SB6->B6_PRODUTO .And.;
							x[2]== SB6->B6_LOCAL})
						EndIf
						If nPos > 0
							aQuantTT[nPos, 12] += 0
							aQuantTT[nPos, 13] += nQNPT
							aQuantTT[nPos, 14] += nQTNP
						Else
							aadd(aQuantTT,{SB6->B6_PRODUTO,SB6->B6_LOCAL,0,0,0,0,0,0,0,SB6->B6_LOTE,SB6->B6_DTVALID,0,nQNPT,nQTNP,SB6->B6_DTFABRI})
						EndIf
					EndIf
		
					If SB6->(BOF())
						SB6->(DbGoto(nRegSB6))
					EndIf
				EndIf
			
				SB6->(DbSkip())
			EndDo	
			
			// proximo produto
			DbSelectArea("SB1")
			DbSkip()
		
		EndDo
	#ENDIF
	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Guarda os RECNOs-SB2 para aproveitamento posterior (aRecSB2) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SB2->(DbSetOrder(1))
	SB2->(DbSeek(xFilial("SB2")+mv_par01+mv_par03+mv_par05,.T.))
	cFilSB2 := xFilial("SB2")
	Do While SB2->(B2_CODPROD <= mv_par02 .And. !Eof()) .And. cFilSB2 == SB2->B2_FILIAL
	 	If SB2->(B2_LOCAL >= mv_par03 .And. B2_LOCAL <= mv_par04 .And. (B2_LOTE >= PadR(AllTrim(cLoteDe),Len(Criavar("SB2","B2_LOTE") ) ) .And. B2_LOTE <= PadR(AllTrim(cLoteAte),Len(Criavar("SB2","B2_LOTE") ) )))
			aAdd(aRecSB2,{ SB2->( Recno() ) , xFilial("SB2") + SB2->B2_CODPROD + SB2->B2_LOCAL + SB2->B2_LOTE , .T.} )
		EndIf	
		SB2->(dbSkip())
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava SB2 aproveitando os registros ja existentes (aRecSB2)  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SB2->( DbSetOrder(1) ) //B2_FILIAL+B2_CODPROD+B2_LOCAL+B2_LOTE
	SB1->( DbSetOrder(1) )
	Begin transaction
		For nPos := 1 to Len(aQuantTT)
		
			If SB2->( MsSeek( xFilial("SB2") + aQuantTT[nPos,1] + aQuantTT[nPos,2] + aQuantTT[nPos,10] ) )
				If aQuantTT[nPos,10] >= PadR(AllTrim(MV_PAR05),Len(Criavar("SB2","B2_LOTE") ) ) .AND.;
							aQuantTT[nPos,10] <= PadR(AllTrim(MV_PAR06),Len(Criavar("SB2","B2_LOTE") ) )
					RecLock("SB2",.F.)
				Else
					Loop
				EndIF
			Else
				RecLock("SB2",.T.)
			EndIf
			cMsExp := SB2->B2_MSEXP
			nPesq :=Ascan(aRecSB2,{|x| x[2]== xFilial("SB2") + aQuantTT[nPos,1] + aQuantTT[nPos,2] + aQuantTT[nPos,10] })	
			If nPesq > 0
				aRecSB2[nPesq,3] := .F.
			EndIf
			If SB1->(dbSeek(xFilial("SB1")+aQuantTT[nPos,1]))
				cDescProd := SB1->B1_DESCRI
			Else
				cDescProd := ""
			EndIf	
			SB2->B2_FILIAL      := xFilial("SB2")
			SB2->B2_CODPROD 	:= aQuantTT[nPos,1]
			SB2->B2_LOCAL		:= aQuantTT[nPos,2]
			If SB2->B2_QATU		!= aQuantTT[nPos,3] //Mudou quantidade atual? atualiza estoque integração
				lRet := .T.
			EndIf
			SB2->B2_QATU		:= aQuantTT[nPos,3] //nSaldoIni +nEntradas - nSaidas
			SB2->B2_SALSC		:= aQuantTT[nPos,4]
			SB2->B2_SALPC		:= aQuantTT[nPos,5]
			If SB2->B2_SALPV	!= aQuantTT[nPos,6] //Mudou quantidade empenhada em pv? atualiza estoque integração
				lRet := .T.
			EndIf
			SB2->B2_SALPV		:= aQuantTT[nPos,6]
			SB2->B2_QFIM    	:= aQuantTT[nPos,7]
			SB2->B2_SALOPE		:= aQuantTT[nPos,8]
			If SB2->B2_SALOPS	!= aQuantTT[nPos,9] //Mudou quantidade empenhada em op? atualiza estoque integração
				lRet := .T.
			EndIf
			SB2->B2_SALOPS		:= aQuantTT[nPos,9]
			SB2->B2_LOTE		:= aQuantTT[nPos,10]
			SB2->B2_DTVALID		:= aQuantTT[nPos,11]
			SB2->B2_QTER		:= Abs(aQuantTT[nPos,12])
			SB2->B2_QNPT		:= Abs(aQuantTT[nPos,13])
			SB2->B2_QTNP		:= Abs(aQuantTT[nPos,14])
			SB2->B2_DTFABRI		:= aQuantTT[nPos,15]
			If !lRet //Não há alterações no estoque disponível? Mantém msexp
				SB2->B2_MSEXP := cMsExp
			EndIf
			MsUnLock()
		Next
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Exclui os registros excedentes no SB2 que ja existiam mas    ³
		//³ nao foram calculadas no periodo                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		For nPos := 1 to Len(aRecSB2)
			If aRecSB2[nPos,3]
				SB2->(dbGoto(aRecSB2[nPos,1]))
				RecLock("SB2",.F.,.T.)
				SB2->(dbDelete())
				SB2->( MsUnlock() )
			EndIf
		Next
	End Transaction

EndIf

If lRet
	SmIntegEst()//Envia Saldo em Estoque dos produtos para PDV
EndIf

If lTela
	MsgInfo(STR0011)  //"Operação concluída com sucesso!"
Else	
	If lRet
		cResulPrc := SmTrimJson(STR0011)
		SmRestResponse(cResulPrc)		
	Else
		cResulPrc := ALLTRIM(STR0013+" ("+DTOC(dUltFec)+").")
		HELP(2, "ERROR", cResulPrc)
	EndIf

EndIf

Return lRet

/*/{Protheus.doc} ChkCentr()
Retorna o código da empresa e filial de acordo com a combinação do módulo (centralização) na tabela XX1
@author Rafael Santos Machado
@since 22/05/2014
/*/

Function ChkCentr(aFilial, aFilAtual, cModulo)
Local cModCent
Local aRet

cModCent := POSICIONE("XX1",1,cEmpAnt,"XX1_MODULO")

If cModulo == "FAT"
	If 	Substr(cModCent,3,1) == "S" .And. Right(cModCent,1) == "N"
		aRet := aFilial 
	Else
		aRet := aFilAtual
	EndIf
EndIf

If cModulo == "COM"			
	If 	Substr(cModCent,3,1) == "S" .And. Substr(cModCent,2,1) == "N"
		aRet := aFilial 
	Else
		aRet := aFilAtual
	EndIf
EndIf

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M3100PERG

Criação das Perguntas da rotina

@author Allan Constantino Bonfim
@since 15/12/2015
@version 1.0
/*/
//------------------------------------------------------------------- 
Function M3100PERG(cPerg, nOpcRest)

Local aPerg		:= {}
Local oDados 	:= SmRestContent()
Local lRet		:= .T.
Local cResp		:= ""
Local aValParam	:= {}
Local cMensagem
Local nA

Default cPerg	:= "M3M100"
Default nOpcRest:= 0

//FDelSX1(cPerg)

Aadd(aPerg,{cPerg,"01","De produto         ?","De Producto        ?","From Product       ?","mv_ch1","C",Len( SB1->B1_CODPROD ) ,0,0,"G"," ","MV_PAR01"," "," "," ","               "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SB1"})
Aadd(aPerg,{cPerg,"02","Ate produto        ?","A Producto         ?","To Product         ?","mv_ch2","C",Len( SB1->B1_CODPROD ) ,0,0,"G"," ","MV_PAR02"," "," "," ","ZZZZZZZZZZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ","SB1"})
Aadd(aPerg,{cPerg,"03","De armazém         ?","De Deposito        ?","From Warehouse     ?","mv_ch3","C",02,0,0,"G"," ","MV_PAR03"," "," "," ",""," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{cPerg,"04","Ate armazém        ?","A Deposito         ?","To Warehouse       ?","mv_ch4","C",02,0,0,"G"," ","MV_PAR04"," "," "," ","ZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{cPerg,"05","Lote de            ?","Lote de            ?","Lote de            ?","mv_ch5","C",Len( SB2->B2_LOTE ) ,0,0,"G"," ","MV_PAR05"," "," "," ",""," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{cPerg,"06","Lote ate           ?","Lote ate           ?","Lote ate           ?","mv_ch6","C",Len( SB2->B2_LOTE ) ,0,0,"G"," ","MV_PAR06"," "," "," ","ZZZZZZZZZZZZZZZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})

CreateSX1(aPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg, .F.)

If !Empty(oDados)
	If nOpcRest == 1 //GET
	
		cResp := '{'			
		cResp += ' "initproduct":' + SmTrimJson(MV_PAR01)
		cResp += ',"finalproduct":' + SmTrimJson(MV_PAR02)
		cResp += ',"initwarehouse":' + SmTrimJson(MV_PAR03)
		cResp += ',"finalwarehouse":' + SmTrimJson(MV_PAR04)
		cResp += ',"initproductbatch":' + SmTrimJson(MV_PAR05)
		cResp += ',"finalproductbatch":' + SmTrimJson(MV_PAR06)
		cResp += '}'
		
		SmRestResponse(cResp)	
	
	ElseIf nOpcRest == 2 //PUT
		
		AADD(aValParam, oDados[#"initproduct"])
		AADD(aValParam, oDados[#"finalproduct"])
		AADD(aValParam, oDados[#"initwarehouse"])
		AADD(aValParam, oDados[#"finalwarehouse"])
		AADD(aValParam, oDados[#"initproductbatch"])
		AADD(aValParam, oDados[#"finalproductbatch"])
				
		lRet := WritePergunte(cPerg, aValParam, @cMensagem, @nA)

		If !lRet
			Help(2, "Parametros", cMensagem+" "+STR(nA), "")
		EndIf
	
	EndIf
Endif

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} M3100Busca

Pesquisa dos registros a serem processados durante o recálculo de base TopConnect

@param aQuantTT, array, Lista das movimentações a serem recalculadas
@param dUltFec, date, Data do último fechamento

@author Roberto Tadashi Wakita Soares
@since 12/09/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function M3100Busca(aQuantTT, dUltFec, lTela)
Local cTmp
Local cCodigo
Local nRegSB6
Local nRegSB9
Local nSaldoIni
Local nQtdFec
Local nPos
Local nQtdAux
Local nQNPT
Local nQTNP
Local nFor
Local dData := dDataBase()
Local aSaldoAux := {}
Local aSaldoIni := {}

// Caso a data do último fechamento seja depois da data base, o sistema puxa a data do fechamento anterior
DbSelectArea("SB9")
DbSetOrder(1) // B9_CODPROD+B9_LOCAL+B9_LOTE+DTOS(B9_DATA)
cTmp := GetNextAlias()
BeginSql Alias cTmp
	SELECT TOP 1 B9_DATA
	FROM %Table:SB9% SB9
	WHERE
	SB9.B9_FILIAL = %xFilial:SB9% AND
	SB9.B9_DATA < %Exp:dData% AND
	SB9.%NotDel%
	ORDER BY SB9.B9_DATA DESC
EndSql

If DtoS(dUltFec) != (cTmp)->B9_DATA .AND. ! Empty((cTmp)->B9_DATA) 
	dUltFec := StoD((cTmp)->B9_DATA)
EndIf

DbSelectArea("SB1")
DbSetOrder(1)

// Busca os registros das tabelas SC0 e SC1 (Solicitação de Compras)
DbSelectArea("SC0")
DbSetOrder(1) // C0_NUMSOL
DbSelectArea("SC1")
DbSetOrder(2) // C1_CODPROD+C1_NUMSOL+C1_ITEM
cTmp := GetNextAlias()
BeginSql Alias cTmp
	SELECT C1_NUMSOL, C1_CODPROD, C1_LOCAL, C1_QUANT, C1_QUJE
	FROM %Table:SC1% SC1
	WHERE
	SC1.C1_FILIAL = %xFilial:SC1% AND
	SC1.C1_NUMSOL IN (
		SELECT C0_NUMSOL
		FROM %Table:SC0% SC0
		WHERE
		SC0.C0_FILIAL = %xFilial:SC0% AND
		SC0.C0_EMISSAO <= %Exp:dData% AND
		SC0.%NotDel%
	) AND
	SC1.C1_CODPROD >= %Exp:mv_par01% AND
	SC1.C1_CODPROD <= %Exp:mv_par02% AND
	SC1.C1_LOCAL >= %Exp:mv_par03% AND
	SC1.C1_LOCAL <= %Exp:mv_par04% AND
	SC1.%NotDel%
	ORDER BY %Order:SC1%
EndSql

Do While !(cTmp)->(EoF())
	If SB1->( MSSeek(xFilial("SB1")+(cTmp)->C1_CODPROD) )
		nPos := Ascan(aQuantTT,{|x| x[1] == (cTmp)->C1_CODPROD .And. x[2] == (cTmp)->C1_LOCAL})
		
		If nPos > 0
			aQuantTT[nPos, 4] += ((cTmp)->C1_QUANT - (cTmp)->C1_QUJE)
		Else
			aadd(aQuantTT,{(cTmp)->C1_CODPROD,(cTmp)->C1_LOCAL,0,((cTmp)->C1_QUANT - (cTmp)->C1_QUJE),0,0,0,0,0,Space(Len(SB2->B2_LOTE)),StoD(""),0,0,0,StoD("")})
		EndIf
	EndIf
	
	(cTmp)->(DbSkip())
EndDo

(cTmp)->(dbCloseArea())


// Busca os registros das tabelas SC7 e SC8 (Pedido de Compra)
DbSelectArea("SC7")
DbSetOrder(1) // C7_NUMPED
DbSelectArea("SC8")
DbSetOrder(3) // C8_CODPROD+C8_PESSOA+C8_NUMPED
cTmp := GetNextAlias()
BeginSql Alias cTmp
	SELECT C8_NUMPED, C8_CODPROD, C8_LOCAL, C8_QUANT, C8_QUJE
	FROM %Table:SC8% SC8
	WHERE
	SC8.C8_FILIAL = %xFilial:SC8% AND
	SC8.C8_NUMPED IN (
		SELECT C7_NUMPED
		FROM %Table:SC7% SC7
		WHERE
		SC7.C7_FILIAL = %xFilial:SC7% AND
		SC7.C7_EMISSAO <= %Exp:dData% AND
		SC7.%NotDel%
	) AND
	SC8.C8_CODPROD >= %Exp:mv_par01% AND
	SC8.C8_CODPROD <= %Exp:mv_par02% AND
	SC8.C8_LOCAL >= %Exp:mv_par03% AND
	SC8.C8_LOCAL <= %Exp:mv_par04% AND
	SC8.%NotDel%
	ORDER BY %Order:SC8%
EndSql

Do While !(cTmp)->(EoF())
	If SB1->( MSSeek(xFilial("SB1")+(cTmp)->C8_CODPROD) )
		nPos := Ascan(aQuantTT,{|x| x[1] == (cTmp)->C8_CODPROD .And. x[2] == (cTmp)->C8_LOCAL})
		
		If nPos > 0
			aQuantTT[nPos, 5] += ((cTmp)->C8_QUANT - (cTmp)->C8_QUJE)
		Else
			aadd(aQuantTT,{(cTmp)->C8_CODPROD,(cTmp)->C8_LOCAL,0,0,((cTmp)->C8_QUANT - (cTmp)->C8_QUJE),0,0,0,0,Space(Len(SB2->B2_LOTE)),StoD(""),0,0,0,StoD("")})
		EndIf
	EndIf
	
	(cTmp)->(DbSkip())
EndDo

(cTmp)->(dbCloseArea())


// Busca os registros das tabelas SC5 e SC6 (Pedido de Venda)
DbSelectArea("SC5")
DbSetOrder(1) // C5_NUM
DbSelectArea("SC6")
DbSetOrder(2) // C6_CODPROD+C6_NUM+C6_ITEM
DbSelectArea("SF4")
DbSetOrder(1) // F4_COD
cTmp := GetNextAlias()
BeginSql Alias cTmp
	SELECT C6_NUM, C6_CODPROD, C6_LOCAL, C6_QUANT, C6_QTDFAT, C6_LOTE, C6_DTVALID, C6_DTFABRI, C6_TES
	FROM %Table:SC6% SC6
	WHERE
	SC6.C6_FILIAL = %xFilial:SC6% AND
	SC6.C6_CODPROD >= %Exp:mv_par01% AND
	SC6.C6_CODPROD <= %Exp:mv_par02% AND
	SC6.C6_NUM IN (
		SELECT C5_NUM
		FROM %Table:SC5% SC5
		WHERE
		SC5.C5_FILIAL = %xFilial:SC5% AND
		SC5.C5_STATUS NOT IN ('2', '3', '7', '8') AND
		SC5.C5_EMISSAO <= %Exp:dData% AND
		SC5.%NotDel%
	) AND
	SC6.C6_LOCAL >= %Exp:mv_par03% AND
	SC6.C6_LOCAL <= %Exp:mv_par04% AND
	SC6.C6_LOTE >= %Exp:mv_par05% AND
	SC6.C6_LOTE <= %Exp:mv_par06% AND
	SC6.%NotDel%
	ORDER BY %Order:SC6%
EndSql

Do While !(cTmp)->(EoF())
	If SB1->( MSSeek(xFilial("SB1")+(cTmp)->C6_CODPROD) )
		SF4->( MSSeek(xFilial("SF4")+(cTmp)->C6_TES) )
		
		If SF4->F4_ESTOQUE == "2"
			(cTmp)->(DbSkip())
			Loop
		EndIf
	
		If SmUseLote((cTmp)->C6_CODPROD) $ "L/F"
			nPos := Ascan(aQuantTT,{|x| x[1]== (cTmp)->C6_CODPROD .And. x[2] == (cTmp)->C6_LOCAL .And. x[10]== (cTmp)->C6_LOTE })
		Else
			nPos := Ascan(aQuantTT,{|x| x[1]== (cTmp)->C6_CODPROD .And. x[2] == (cTmp)->C6_LOCAL })
		EndIf
					
		If nPos > 0
			aQuantTT[nPos, 6] += (cTmp)->C6_QUANT - (cTmp)->C6_QTDFAT
		Else
			aadd(aQuantTT,{(cTmp)->C6_CODPROD,(cTmp)->C6_LOCAL,0,0,0,((cTmp)->C6_QUANT - (cTmp)->C6_QTDFAT),0,0,0,(cTmp)->C6_LOTE,StoD((cTmp)->C6_DTVALID),0,0,0,StoD((cTmp)->C6_DTFABRI)})
		EndIf
	EndIf

	(cTmp)->(DbSkip())
EndDo

(cTmp)->(dbCloseArea())


// Busca os registros da tabela SC2 (Ordem de Produção) 
DbSelectArea("SC2")
DbSetOrder(2) // C2_CODPROD+DTOS(C2_DATPRF)
cTmp := GetNextAlias()
BeginSql Alias cTmp
	SELECT C2_NUM, C2_ITEM, C2_SEQUEN, C2_CODPROD, C2_LOCAL, C2_LOTE, C2_QUANT, C2_QUJE, C2_PERDA, C2_RESIDUO, C2_DTVALID, C2_DTFABRI 
	FROM %Table:SC2% SC2
	WHERE
	SC2.C2_FILIAL = %xFilial:SC2% AND
	SC2.C2_EMISSAO <= %Exp:dData% AND
	SC2.C2_CODPROD >= %Exp:mv_par01% AND
	SC2.C2_CODPROD <= %Exp:mv_par02% AND
	SC2.C2_LOCAL >= %Exp:mv_par03% AND
	SC2.C2_LOCAL <= %Exp:mv_par04% AND
	SC2.C2_LOTE >= %Exp:mv_par05% AND
	SC2.C2_LOTE <= %Exp:mv_par06% AND
	SC2.%NotDel%
	ORDER BY %Order:SC2%
EndSql

DbSelectArea("SD3")
dbSetOrder(3) // D3_OP+D3_CODPROD

Do While !(cTmp)->(Eof())
	If SB1->( MSSeek(xFilial("SB1")+(cTmp)->C2_CODPROD) )
		If SmUseLote((cTmp)->C2_CODPROD) $ "L/F"
			nPos := Ascan(aQuantTT,{|x| x[1]== (cTmp)->C2_CODPROD .And. x[2]== (cTmp)->C2_LOCAL .And. x[10]== (cTmp)->C2_LOTE })
		Else
			nPos := Ascan(aQuantTT,{|x| x[1]== (cTmp)->C2_CODPROD .And. x[2]== (cTmp)->C2_LOCAL })
		EndIf
	
		If SD3->(MsSeek(xFilial("SD3")+(cTmp)->(C2_NUM+C2_ITEM+C2_SEQUEN+C2_CODPROD)))
			Do While SD3->(! Eof().And. SD3->D3_CODPROD == SB1->B1_CODPROD)
				nQtdAux := If(((cTmp)->C2_QUANT - (cTmp)->C2_QUJE - (cTmp)->C2_PERDA) - (cTmp)->C2_RESIDUO > 0, ((cTmp)->C2_QUANT - (cTmp)->C2_QUJE - (cTmp)->C2_PERDA) - (cTmp)->C2_RESIDUO, 0)
			 	
			 	If SD3->D3_ESTORNO <> '1' .and. SD3->D3_PARCTOT == "2"
			 		nQtdAux := 0
			 	EndIf
			 	
			 	SD3->(dbSkip())
			EndDo
		Else
			nQtdAux := If(((cTmp)->C2_QUANT - (cTmp)->C2_QUJE - (cTmp)->C2_PERDA) - (cTmp)->C2_RESIDUO > 0, ((cTmp)->C2_QUANT - (cTmp)->C2_QUJE - (cTmp)->C2_PERDA) - (cTmp)->C2_RESIDUO, 0)
		EndIf
	
		If nPos > 0
			aQuantTT[nPos, 8] += nQtdAux
		Else
			aadd(aQuantTT,{(cTmp)->C2_CODPROD,(cTmp)->C2_LOCAL,0,0,0,0,0,nQtdAux,0,(cTmp)->C2_LOTE,StoD((cTmp)->C2_DTVALID),0,0,0,StoD((cTmp)->C2_DTFABRI)})
		EndIf
	EndIf
	
	(cTmp)->(DbSkip())
EndDo

(cTmp)->(dbCloseArea())


// Busca os registros da tabela SD4 (Empenhos)
DbSelectArea("SD4")
DbSetOrder(1) // D4_CODPROD+D4_OP+D4_TRT
cTmp := GetNextAlias()
BeginSql Alias cTmp
	SELECT D4_CODPROD, D4_LOCAL, D4_LOTE, D4_QUANT, D4_DTVALID, D4_DTFABRI
	FROM %Table:SD4% SD4
	WHERE
	SD4.D4_FILIAL = %xFilial:SD4% AND
	SD4.D4_DATA <= %Exp:dData% AND
	SD4.D4_CODPROD >= %Exp:mv_par01% AND
	SD4.D4_CODPROD <= %Exp:mv_par02% AND
	SD4.D4_LOCAL >= %Exp:mv_par03% AND
	SD4.D4_LOCAL <= %Exp:mv_par04% AND
	SD4.D4_LOTE >= %Exp:mv_par05% AND
	SD4.D4_LOTE <= %Exp:mv_par06% AND
	SD4.%NotDel%
	ORDER BY %Order:SD4%
EndSql

Do While !(cTmp)->(EoF())
	If SB1->( MSSeek(xFilial("SB1")+(cTmp)->D4_CODPROD) )
		If SmUseLote((cTmp)->D4_CODPROD) $ "L/F"
			nPos := Ascan(aQuantTT,{|x| x[1]== (cTmp)->D4_CODPROD .And. x[2]== (cTmp)->D4_LOCAL .And. x[10]== (cTmp)->D4_LOTE})
		Else
			nPos := Ascan(aQuantTT,{|x| x[1]== (cTmp)->D4_CODPROD .And. x[2]== (cTmp)->D4_LOCAL})
		EndIf
		
		If nPos > 0
			aQuantTT[nPos, 9] += D4_QUANT
		Else
			aadd(aQuantTT,{(cTmp)->D4_CODPROD,(cTmp)->D4_LOCAL,0,0,0,0,0,0,D4_QUANT,(cTmp)->D4_LOTE,StoD((cTmp)->D4_DTVALID),0,0,0,StoD((cTmp)->D4_DTFABRI)})
		EndIf
	EndIf
	
	(cTmp)->(DbSkip())
EndDo

(cTmp)->(dbCloseArea())


// Busca os registros das tabelas SF1 e SD1 (Documento de Entrada)
DbSelectArea("SF1")
DbSetOrder(1) // F1_DOC+F1_SERIE+F1_PESSOA+F1_TIPO
DbSelectArea("SD1")
DbSetOrder(2) // D1_CODPROD+D1_DOC+D1_SERIE+D1_PESSOA+D1_ITEM
cTmp := GetNextAlias()
BeginSql Alias cTmp
	SELECT D1_DOC, D1_CODPROD, D1_QUANT, D1_TES, D1_TIPO, D1_LOTE, D1_DTVALID, D1_DTFABRI, D1_LOCAL
	FROM %Table:SD1% SD1
	WHERE
	SD1.D1_FILIAL = %xFilial:SD1% AND
	SD1.D1_CODPROD >= %Exp:mv_par01% AND
	SD1.D1_CODPROD <= %Exp:mv_par02% AND
	SD1.D1_DOC IN (
		SELECT F1_DOC
		FROM %Table:SF1% SF1
		WHERE
		SF1.F1_FILIAL = %xFilial:SF1% AND
		SF1.F1_DTDIGIT > %Exp:dUltFec% AND
		SF1.F1_DTDIGIT <= %Exp:dData% AND
		SF1.F1_STATUS != '2' AND
		SF1.%NotDel%
	) AND
	SD1.D1_SERIE IN (
		SELECT F1_SERIE
		FROM %Table:SF1% SF1
		WHERE
		SF1.F1_FILIAL = %xFilial:SF1% AND
		SF1.F1_DTDIGIT > %Exp:dUltFec% AND
		SF1.F1_DTDIGIT <= %Exp:dData% AND
		SF1.F1_STATUS != '2' AND
		SF1.%NotDel%
	) AND
	SD1.D1_DTDIGIT > %Exp:dUltFec% AND
	SD1.D1_LOCAL >= %Exp:mv_par03% AND
	SD1.D1_LOCAL <= %Exp:mv_par04% AND
	SD1.D1_LOTE >= %Exp:mv_par05% AND
	SD1.D1_LOTE <= %Exp:mv_par06% AND
	SD1.%NotDel%
	ORDER BY %Order:SD1%
EndSql

Do While !(cTmp)->(EoF())
	If SB1->( MSSeek(xFilial("SB1")+(cTmp)->D1_CODPROD) )
		SF4->( MSSeek(xFilial("SF4")+(cTmp)->D1_TES) )
		
		If SF4->F4_ESTOQUE == "1"
			If (cTmp)->D1_LOCAL >= mv_par03 .And. (cTmp)->D1_LOCAL <= mv_par04 .And. (cTmp)->D1_LOTE >= PadR(AllTrim(mv_par05),Len(Criavar("SB2","B2_LOTE") ) ) .And. (cTmp)->D1_LOTE <= PadR(AllTrim(mv_par06),Len(Criavar("SB2","B2_LOTE") ) )
				If SmUseLote((cTmp)->D1_CODPROD) $ "L/F"
					nPos := Ascan(aQuantTT,{|x| x[1]== (cTmp)->D1_CODPROD .And. x[2]== (cTmp)->D1_LOCAL .And. x[10]== (cTmp)->D1_LOTE})				
				Else
					nPos := Ascan(aQuantTT,{|x| x[1]== (cTmp)->D1_CODPROD .And. x[2]== (cTmp)->D1_LOCAL})
				EndIf
				
				If nPos > 0
					aQuantTT[nPos, 3] += (cTmp)->D1_QUANT
				Else
					aadd(aQuantTT,{(cTmp)->D1_CODPROD,(cTmp)->D1_LOCAL,(cTmp)->D1_QUANT,0,0,0,0,0,0,(cTmp)->D1_LOTE,StoD((cTmp)->D1_DTVALID),0,0,0,StoD((cTmp)->D1_DTFABRI)})
				EndIf
			EndIf
		EndIf
	EndIf
	
	(cTmp)->(DbSkip())
EndDo

(cTmp)->(dbCloseArea())


// Busca os registros das tabelas SF2 e SD2 (Documento de Saída)
DbSelectArea("SD2")
DbSetOrder(2) // D2_CODPROD+D2_DOC+D2_SERIE+D2_PESSOA+D2_ITEM
DbSelectArea("SF2")
DbSetOrder(1) // F2_DOC+F2_SERIE+F2_PESSOA+F2_TIPO
cTmp := GetNextAlias()
BeginSql Alias cTmp
	SELECT D2_DOC, D2_CODPROD, D2_QUANT, D2_TES, D2_TIPO, D2_LOTE, D2_DTVALID, D2_DTFABRI, D2_LOCAL
	FROM %Table:SD2% SD2
	WHERE
	SD2.D2_FILIAL = %xFilial:SD2% AND
	SD2.D2_CODPROD >= %Exp:mv_par01% AND
	SD2.D2_CODPROD <= %Exp:mv_par02% AND
	SD2.D2_DOC IN (
		SELECT F2_DOC
		FROM %Table:SF2% SF2
		WHERE
		SF2.F2_FILIAL = %xFilial:SF2% AND
		SF2.F2_DTDIGIT > %Exp:dUltFec% AND
		SF2.F2_DTDIGIT <= %Exp:dData% AND
		SF2.F2_STATUS != '2' AND
		SF2.%NotDel%
	) AND
	SD2.D2_SERIE IN (
		SELECT F2_SERIE
		FROM %Table:SF2% SF2
		WHERE
		SF2.F2_FILIAL = %xFilial:SF2% AND
		SF2.F2_DTDIGIT > %Exp:dUltFec% AND
		SF2.F2_DTDIGIT <= %Exp:dData% AND
		SF2.F2_STATUS != '2' AND
		SF2.%NotDel%
	) AND
	SD2.D2_LOCAL >= %Exp:mv_par03% AND
	SD2.D2_LOCAL <= %Exp:mv_par04% AND
	SD2.D2_LOTE >= %Exp:mv_par05% AND
	SD2.D2_LOTE <= %Exp:mv_par06% AND
	SD2.%NotDel%
	ORDER BY %Order:SD2%
EndSql

Do While !(cTmp)->(Eof())
	If SB1->( MSSeek(xFilial("SB1")+(cTmp)->D2_CODPROD) )
		SF4->( MSSeek(xFilial("SF4")+(cTmp)->D2_TES) )
						
		If SF4->F4_ESTOQUE == "1"
			If SmUseLote((cTmp)->D2_CODPROD) $ "L/F"
				nPos := Ascan(aQuantTT,{|x| x[1]== (cTmp)->D2_CODPROD .And. x[2]== (cTmp)->D2_LOCAL .And. x[10]== (cTmp)->D2_LOTE })	
			Else
				nPos := Ascan(aQuantTT,{|x| x[1]== (cTmp)->D2_CODPROD .And. x[2]== (cTmp)->D2_LOCAL })
			EndIf
							
			If nPos > 0
				aQuantTT[nPos, 3] -= (cTmp)->D2_QUANT
			Else
				aadd(aQuantTT,{(cTmp)->D2_CODPROD,(cTmp)->D2_LOCAL,(cTmp)->D2_QUANT*(-1),0,0,0,0,0,0,(cTmp)->D2_LOTE,StoD((cTmp)->D2_DTVALID),0,0,0,StoD((cTmp)->D2_DTFABRI)})
			EndIf
		EndIf
	EndIf
	
	(cTmp)->(DbSkip())
EndDo

(cTmp)->(dbCloseArea())


// Busca os registros da tabela SD3 (Movimentações Internas)
SD3->(DbSetOrder(1)) // D3_CODPROD+D3_LOCAL+DTOS(D3_EMISSAO)+D3_LOTE
cTmp := GetNextAlias()
BeginSql Alias cTmp
	SELECT D3_CODPROD, D3_LOCAL, D3_LOTE, D3_QUANT, D3_DTVALID, D3_DTFABRI, D3_CODTM
	FROM %Table:SD3% SD3
	WHERE
	SD3.D3_FILIAL = %xFilial:SD3% AND
	SD3.D3_CODPROD >= %Exp:mv_par01% AND
	SD3.D3_CODPROD <= %Exp:mv_par02% AND
	SD3.D3_LOCAL >= %Exp:mv_par03% AND
	SD3.D3_LOCAL <= %Exp:mv_par04% AND
	SD3.D3_LOTE >= %Exp:mv_par05% AND
	SD3.D3_LOTE <= %Exp:mv_par06% AND
	SD3.D3_ESTORNO != %Exp:"1"% AND
	SD3.D3_EMISSAO > %Exp:Dtos(dUltFec)% AND
	SD3.D3_EMISSAO <= %Exp:dData% AND
	SD3.%NotDel%
	ORDER BY %Order:SD3%
EndSql

Do While !(cTmp)->(Eof())
	If SB1->( MSSeek(xFilial("SB1")+(cTmp)->D3_CODPROD) )
		If SmUseLote((cTmp)->D3_CODPROD) $ "L/F"
			nPos := Ascan(aQuantTT,{|x| x[1]== (cTmp)->D3_CODPROD .And. x[2]== (cTmp)->D3_LOCAL .And. x[10]== (cTmp)->D3_LOTE})
		Else
			nPos := Ascan(aQuantTT,{|x| x[1]== (cTmp)->D3_CODPROD .And. x[2]== (cTmp)->D3_LOCAL})
		EndIf
		
		If (cTmp)->D3_CODTM > "500" //Saidas
			If nPos > 0
				aQuantTT[nPos, 3] -= (cTmp)->D3_QUANT
			Else
				aadd(aQuantTT,{(cTmp)->D3_CODPROD,(cTmp)->D3_LOCAL,(cTmp)->D3_QUANT*(-1),0,0,0,0,0,0,(cTmp)->D3_LOTE,StoD((cTmp)->D3_DTVALID),0,0,0,StoD((cTmp)->D3_DTFABRI)})
			EndIf
		Else  //Entradas
			If nPos > 0
				aQuantTT[nPos, 3] += (cTmp)->D3_QUANT
			Else
				aadd(aQuantTT,{(cTmp)->D3_CODPROD,(cTmp)->D3_LOCAL,(cTmp)->D3_QUANT,0,0,0,0,0,0,(cTmp)->D3_LOTE,StoD((cTmp)->D3_DTVALID),0,0,0,StoD((cTmp)->D3_DTFABRI)})
			EndIf
		EndIf
	EndIf
	
	(cTmp)->(DbSkip())
EndDo

(cTmp)->(dbCloseArea())


// Busca os registros da tabela SB9 (Saldos Iniciais)
cTmp := GetNextAlias()
BeginSql Alias cTmp
	SELECT B9_FILIAL, B9_CODPROD, B9_LOCAL, B9_DATA, B9_QINI, B9_LOTE, B9_DTVALID, B9_DTFABRI
	FROM %Table:SB9% SB9
	WHERE
	SB9.B9_FILIAL = %xFilial:SB9% AND
	SB9.B9_CODPROD >= %Exp:mv_par01% AND
	SB9.B9_CODPROD <= %Exp:mv_par02% AND
	SB9.B9_LOCAL >= %Exp:mv_par03% AND
	SB9.B9_LOCAL <= %Exp:mv_par04% AND
	SB9.B9_LOTE >= %Exp:mv_par05% AND
	SB9.B9_LOTE <= %Exp:mv_par06% AND
	(SB9.B9_DATA >= %Exp:dUltFec% OR
	SB9.B9_DATA = '') AND
	SB9.%NotDel%
	ORDER BY SB9.B9_DATA
EndSql

Do While !(cTmp)->(Eof())
	aAdd(aSaldoAux, {(cTmp)->B9_FILIAL,;		// 1
					   (cTmp)->B9_CODPROD,;		// 2
					   (cTmp)->B9_LOCAL,;		// 3
					   (cTmp)->B9_DATA,;			// 4
					   (cTmp)->B9_QINI,;			// 5
					   (cTmp)->B9_LOTE,;			// 6
					   (cTmp)->B9_DTVALID,;		// 7
					   (cTmp)->B9_DTFABRI})		// 8
	(cTmp)->(dbSkip())
EndDo

(cTmp)->(dbCloseArea())

For nFor := 1 to Len(aSaldoAux)
	cCodigo := aSaldoAux[nFor][2]

	nPos := Ascan(aSaldoIni, {|x| x[2] == cCodigo})
	
	If nPos > 0 .AND. ! Empty(aSaldoIni)
		If aSaldoIni[nPos][4] < aSaldoAux[nFor][4] .AND. aSaldoIni[nPos][3] == aSaldoAux[nFor][3] .AND. aSaldoIni[nPos][6] == aSaldoAux[nFor][6];
			.AND. aSaldoIni[nPos][7] == aSaldoAux[nFor][7] .AND. aSaldoIni[nPos][8] == aSaldoAux[nFor][8] 
				aSaldoIni[nPos][4] := aSaldoAux[nFor][4]
				aSaldoIni[nPos][5] := aSaldoAux[nFor][5]
		Else
			aAdd(aSaldoIni, aSaldoAux[nFor])
		EndIf
	Else
		aAdd(aSaldoIni, aSaldoAux[nFor])
	EndIf
Next

For nFor := 1 to Len(aSaldoIni)
	nSaldoIni := aSaldoIni[nFor][5]
	nQtdFec   := If(StoD(aSaldoIni[nFor][4]) == dUltFec, nSaldoIni, 0)
	
	If SmUseLote(aSaldoIni[nFor][2]) $ "L/F"
		nPos := Ascan(aQuantTT,{|x| x[1] == aSaldoIni[nFor][2] .And. x[2] == aSaldoIni[nFor][3] .And. x[10] == aSaldoIni[nFor][6]})
	Else
		nPos := Ascan(aQuantTT,{|x| x[1] == aSaldoIni[nFor][2] .And. x[2] == aSaldoIni[nFor][3]})
	EndIf
	
	If nPos > 0
		aQuantTT[nPos, 3] += nSaldoIni
		aQuantTT[nPos, 7] := nQtdFec
	Else
		aadd(aQuantTT,{aSaldoIni[nFor][2],aSaldoIni[nFor][3],nSaldoIni,0,0,0,nQtdFec,0,0,aSaldoIni[nFor][6],StoD(aSaldoIni[nFor][7]),0,0,0,StoD(aSaldoIni[nFor][8])})
	EndIf
Next

// Busca os registros da tabela SB6 (Saldo em Poder de Terceiros)
DbSelectArea("SB6")
DbSetOrder(1) // B6_PRODUTO+B6_CLIFOR+B6_IDENT+B6_LOTE
cTmp := GetNextAlias()
BeginSql Alias cTmp
	SELECT B6_PRODUTO, B6_LOCAL, B6_EMISSAO, B6_QUANT, B6_LOTE, B6_DTVALID, B6_DTFABRI, B6_PODER3, B6_TES
	FROM %Table:SB6% SB6
	WHERE
	SB6.B6_FILIAL = %xFilial:SB6% AND
	SB6.B6_PRODUTO >= %Exp:mv_par01% AND
	SB6.B6_PRODUTO <= %Exp:mv_par02% AND
	SB6.B6_LOCAL >= %Exp:mv_par03% AND
	SB6.B6_LOCAL <= %Exp:mv_par04% AND
	SB6.B6_LOTE >= %Exp:mv_par05% AND
	SB6.B6_LOTE <= %Exp:mv_par06% AND
	SB6.B6_EMISSAO > %Exp:dUltFec% AND
	SB6.B6_EMISSAO <= %Exp:dData% AND
	SB6.%NotDel%
	ORDER BY %Order:SB6%
EndSql

Do While !(cTmp)->(Eof())
	If SB1->( MSSeek(xFilial("SB1")+(cTmp)->B6_PRODUTO) )
		nRegSB6 := (cTmp)->(Recno())
	
		If (cTmp)->B6_TES < "500" .And. (cTmp)->B6_PODER3 == "R"
			nQNPT := 0
			nQTNP := (cTmp)->B6_QUANT
		ElseIf (cTmp)->B6_TES < "500" .And. (cTmp)->B6_PODER3 == "D"
			nQNPT := -((cTmp)->B6_QUANT)
			nQTNP := 0
		ElseIf (cTmp)->B6_TES >= "500" .And. (cTmp)->B6_PODER3 == "R"
			nQNPT := (cTmp)->B6_QUANT
			nQTNP := 0					
		ElseIf (cTmp)->B6_TES >= "500" .And. (cTmp)->B6_PODER3 == "D"
			nQNPT := 0
			nQTNP := -((cTmp)->B6_QUANT)
		EndIf					
	
		If SmUseLote((cTmp)->B6_PRODUTO) $ "L/F"
			nPos := Ascan(aQuantTT,{|x| x[1] == (cTmp)->B6_PRODUTO .And. x[2] == (cTmp)->B6_LOCAL .And. x[10] == (cTmp)->B6_LOTE})
		Else
			nPos := Ascan(aQuantTT,{|x| x[1] == (cTmp)->B6_PRODUTO .And. x[2] == (cTmp)->B6_LOCAL})
		EndIf
		
		If nPos > 0
			aQuantTT[nPos, 12] += 0
			aQuantTT[nPos, 13] += nQNPT
			aQuantTT[nPos, 14] += nQTNP
		Else
			aadd(aQuantTT,{(cTmp)->B6_PRODUTO,(cTmp)->B6_LOCAL,0,0,0,0,0,0,0,(cTmp)->B6_LOTE,StoD((cTmp)->B6_DTVALID),0,nQNPT,nQTNP,StoD((cTmp)->B6_DTFABRI)})
		EndIf
	
		If (cTmp)->(BOF())
			(cTmp)->(DbGoto(nRegSB6))
		EndIf
	EndIf

	(cTmp)->(DbSkip())
EndDo

(cTmp)->(dbCloseArea())

Return