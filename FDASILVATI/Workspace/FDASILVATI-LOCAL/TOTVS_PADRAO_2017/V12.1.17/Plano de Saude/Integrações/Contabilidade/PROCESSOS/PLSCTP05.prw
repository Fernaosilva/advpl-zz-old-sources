#Include 'protheus.ch'
#Include 'TopConn.ch'
/*           
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBPLS05  ºAutor  ³Roger Cangianeli    º Data ³  13/06/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Busca dinamica da conta, conforme configuracao flexivel    º±±
±±º          ³ no arquivo especifico BAZ. (Faturamento)          		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Contabilizacao ANS                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º31/10/07  ³ A partir desta data o programa passa a considerar somente  º±±
±±º          ³ movimentos referentes a mensalidade (PP ou CO) e lancamentoº±±
±±º          ³ de custo operacional (em planos Demais Modalidades).       º±±
±±º          ³ O tratamento a classe do procedimento passa a ser feito em º±±
±±º          ³ outro lancamento, pelo programa CTBPLS11. RC.              º±±
±±º26/03/08  ³ A partir desta data o programa passa a considerar somente  º±±
±±º          ³ movimentos referentes a mensalidade (PP ou CO).			  º±±
±±º          ³ Os demais tratamentos passam a ser feitos pelo  programa   º±±
±±º          ³ CTBPLS11. RC.             								  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Este programa fara uma busca de conta conforme a string busca³
//³(cBusca) que será montada. Esta string ira variar conforme a ³
//³combinacao de informacoes que serao avaliadas.               ³
//³Alguns arquivos estao sempre posicionados no momento do      ³
//³lancamento, portanto somente sera posicionado o arquivo de   ³
//³combinacoes de contas e especificos.                         ³
//³Roger Cangianeli.                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//
Function PLSCTP05( lLogUsu, cNatLct, cTipLct, lConAnt, lAtuFlag, cTipAto, lConComp )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializa Parametros:                                            ³
//³MV_PLCT05 --> Codigo dos Tipos de Planos Individuais / Familiares³
//³MV_PLCT07 --> Codigo dos planos do opcional Usimed               ³
//³MV_PLCT13 --> Conta para contabilizar Tx.Adm. em conta unica     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cCtpl05	:= GetNewPar('MV_PLCT05','1')
Local cCtpl07	:= GetNewPar('MV_PLCT07','0086')
Local cCtpl13	:= GetNewPar('MV_PLCT13','3311810100001')
Local cCodPla   := Space(4)
Local cPatroc	:= ''
Local cCompBus	:= ''
Local nInd		:= 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializa as variaveis neste ambiente³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cRet, cBusca, aArea, aAreaBA1, aAreaBA3, aAreaBSP, cDtEmis, cDtComp, lMensal
//, cClasse, cBauEst, cBauTipPre, cBauCopCre, nHand, cFile
Local cBi3ModPag,cBi3ApoSrg,cBi3TipCon,cBi3Tipo,cBi3CodSeg, cTipoBG9, cBi3TpBen, cProc		//,cBi3XModPg

local lProcPatr := IIF(BAZ->(FieldPos("BAZ_CPATCR")) > 0, .T., .F.) .AND. IIF(BAZ->(FieldPos("BAZ_CPATDB")) > 0, .T., .F.)

Default lLogUsu	:= .T.		// Habilita gravacao do Log. Bom para nao replicar no retorno 4 do CTBPLS06.
Default cNatLct	:= 'D'		// Natureza do lançamento: D-Débito / C-Crédito. Esta natureza é relativa ao
// retorno do programa, se deve retornar a conta crédito ou débito.

Default cTipLct	:= 'I'		// Tipo do Lançamento: I-Inclusão / C-Cancelamento / P-Provisão (para títulos excluídos antes de contabilizar) / R - Patrocinadora
Default lConAnt	:= .T.		// Considerar faturamento antecipado? .T. - Considera / .F. - Não Considera

Default lAtuFlag:= .T.		// Atualiza flag contabilização? .T. - Atualiza / .F. - Não atualiza
// Utilizado para identificar registros de faturamento antecipado.

Default cTipAto	:= ''		// Tipo de Ato: 0-Ato Coop Aux / 1-Ato Coop Princ / 2-Ato Nao Coop
// Identifica se deve tratar tipo de ato especifico ou pelo processo normal (não passa parâmetro).
// Utilizado para divisão de atos no BM1 - BM1_VLACP/BM1_VLACA/BM1_VLANC

Default lConComp := .F.		// Contabiliza parcial por competência? .T. - Contabiliza / .F. - Não Contabiliza
// Permite ao usuário contabilizar parte do recebimento na competência atual e parte do recebimento
// na próxima competência. Semelhante ao faturamento antecipado, porém não depende da validação de 
// datas de competência e emissão. 

IF FUNNAME() == 'CTBA080'
	RETURN('1')
EndIf


aArea	:= GetArea()
aAreaBA1:= BA1->(GetArea())
aAreaBA3:= BA3->(GetArea())
aAreaBFQ:= BFQ->(GetArea())
aAreaBSP:= BSP->(GetArea())

// Define qual arquivo irá tratar
If cTipLct == 'I' .OR. cTipLct == 'R'
	cAlias	:= 'BM1'
Else
	cAlias	:= 'BMN'
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inserida validacao do posicionamento do usuario e tentativa de localizacao³
//³pelo codigo antigo deste.                                                 ³
//³Roger Cangianeli - 24/05/06                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// Verifica se o programa nao achou o usuario ou se parou em usuario diferente, para procurar pelo codigo antigo.
If BA1->(Eof()) .or. BA3->(Eof())
	lAchouBA1 := .F.
	dbSelectArea('BA1')
	BA1->(dbSetOrder(2))
	If BA1->(MsSeek(xFilial('BA1')+&(cAlias+'->('+cAlias+'_CODINT +'+cAlias+'_CODEMP+ '+cAlias+'_MATRIC + '+cAlias+'_TIPREG)') ) )
		lAchouBA1:= .T.
	Else
		If BA1->(dbSeek(xFilial('BA1')+&(cAlias+'->'+cAlias+'_MATUSU'), .F.))
			lAchouBA1:= .T.
		Else
			BA1->(dbSetOrder(5))
			If dbSeek(xFilial('BA1')+&(cAlias+'->'+cAlias+'_MATUSU'), .F.)
				lAchouBA1:= .T.
			EndIf
		EndIf
	EndIf
	
	If lAchouBA1
		dbSelectArea('BA3')
		BA3->(dbSetOrder(1))
		BA3->(dbSeek(xFilial('BA3')+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC),.F.))
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Grava em memoria a composicao da cobranca.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cProc	:= 'Lt.Cobr:'+Subs(&(cAlias+'->'+cAlias+'_PLNUCO'),5,8)+'|Seq:'+&(cAlias+'->'+cAlias+'_SEQ')+'|Tit:'+&(cAlias+'->'+cAlias+'_NUMTIT')
		cProc	+= '|Matr:'+&(cAlias+'->('+cAlias+'_CODINT+'+cAlias+'_CODEMP+'+cAlias+'_MATRIC+'+cAlias+'_TIPREG+'+cAlias+'_DIGITO)')+'|Nome:'+Subs(&(cAlias+'->'+cAlias+'_NOMUSR'),1,20)
		cProc	+= '|Prod: N/Enc. |Grp.Emp:'+&(cAlias+'->'+cAlias+'_CODEMP')
		cProc	+= '|Contr:'+BA1->BA1_CONEMP+'/'+BA1->BA1_VERCON+'|Sub:'+BA1->BA1_SUBCON+'/'+BA1->BA1_VERSUB
		cProc	+= '|Tp.Fat:'+&(cAlias+'->'+cAlias+'_CODTIP')+'|Evto:'+&(cAlias+'->'+cAlias+'_CODEVE')
		cProc	+= '|Vl.Evto:|'+StrZero(&(cAlias+'->'+cAlias+'_VALOR'),10,2)+'|Vl.Tit.:|'+StrZero(SE1->E1_VALOR,10,2)
		cProc	+= IIf(&(cAlias+'->'+cAlias+'_TIPO')=='1','|Deb/Cred:D',IIf(&(cAlias+'->'+cAlias+'_TIPO')=='2','|Deb/Cred:C',''))
		cProc	+= '|Usuario nao encontrado|CTBPLS05'
		cRet	:= 'X'
		
		// Grava log de registro com problema
		PlGrvLog(cProc,'FAT')
		
		BSP->(RestArea(aAreaBSP))
		BA3->(RestArea(aAreaBA3))
		BA1->(RestArea(aAreaBA1))
		RestArea(aArea)
		Return(cRet)
		
	EndIf
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³POSICIONAR PRODUTO - BUSCAR BI3               	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Identifica se o plano esta no usuario ou na familia
If Empty(BA1->BA1_CODPLA)
	cPlano	:= BA3->BA3_CODPLA+BA3->BA3_VERSAO
	cCodPla := BA3->BA3_CODPLA
Else
	cPlano	:= BA1->BA1_CODPLA+BA1->BA1_VERSAO
	cCodPla := BA1->BA1_CODPLA
EndIf


If Select('TRBBI3') > 0
	TRBBI3->(dbCloseArea())
EndIf
cSqlBI3	:= "SELECT BI3_TPBEN, BI3_MODPAG, BI3_APOSRG, BI3_TIPCON, BI3_TIPO, BI3_CODSEG FROM "+RetSqlName('BI3')+" WHERE BI3_FILIAL = '"
cSqlBI3	+= xFilial('BI3')+"' AND BI3_CODINT = '"+PLSINTPAD()+"' AND "
csqlBI3	+= "BI3_CODIGO = '"+cCodPla+"' AND BI3_VERSAO = '"+SUBS(cPlano, Len(cCodPla)+1 )
cSqlBI3	+= "' AND D_E_L_E_T_ = ' ' "
TcQuery cSqlBI3 New Alias 'TRBBI3'

cBi3ModPag		:= TRBBI3->BI3_MODPAG
cBi3ApoSrg		:= TRBBI3->BI3_APOSRG
cBi3TipCon		:= TRBBI3->BI3_TIPCON
cBi3Tipo		:= TRBBI3->BI3_TIPO
cBi3CodSeg		:= TRBBI3->BI3_CODSEG
cBi3TpBen		:= TRBBI3->BI3_TPBEN
TRBBI3->(dbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³TIPO DO BENEFICIARIO                                                    ³
//³Verifica conteudo do campo BI3_TPBEN ( Char(1) ), especifico que indica³
//³o tipo de beneficiario do contrato. As opcoes sao:                      ³
//³1 - BE - Beneficiario Exposto                                           ³
//³2 - ENB - Exposto Nao Beneficiario                                      ³
//³3 - BNE - Beneficiario Nao Exposto                                      ³
//³4 - PS - Prestacao de Servicos                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cBusca	:= cBi3TpBen


// Posiciona Contrato, caso nao esteja posicionado
If AllTrim(BG9->BG9_CODINT)+AllTrim(BG9->BG9_CODIGO) <> AllTrim(BA1->BA1_CODINT)+AllTrim(BA1->BA1_CODEMP)
	If Select('TRBBG9') > 0
		TRBBG9->(dbCloseArea())
	EndIf
	cSqlBG9	:= "SELECT BG9_TIPO FROM "+RetSqlName('BG9')+" WHERE BG9_FILIAL = '"
	cSqlBG9	+= xFilial('BG9')+"' AND BG9_CODINT = '"+BA1->BA1_CODINT+"' AND "
	csqlBG9	+= "BG9_CODIGO = '"+BA1->BA1_CODEMP+"' AND D_E_L_E_T_ = ' ' "
	TcQuery cSqlBG9 New Alias 'TRBBG9'
	If !TRBBG9->(EOF())
		cTipoBG9	:= TRBBG9->BG9_TIPO
	Else 
		cTipoBG9	:= ' '
	EndIf
	TRBBG9->(dbCloseArea())
Else
	cTipoBG9:= BG9->BG9_TIPO
EndIf



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava em memoria a composicao da cobranca.³
//³Sera utilizado nos arquivos de log.       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cProc	:= 'Lt.Cobr:'+Subs(&(cAlias+'->'+cAlias+'_PLNUCO'),5,8)+'|Seq:'+&(cAlias+'->'+cAlias+'_SEQ')+'|Tit:'+&(cAlias+'->'+cAlias+'_NUMTIT')
cProc	+= '|Matr:'+&(cAlias+'->('+cAlias+'_CODINT+'+cAlias+'_CODEMP+'+cAlias+'_MATRIC+'+cAlias+'_TIPREG+'+cAlias+'_DIGITO)')+'|Nome:'+Subs(BA1->BA1_NOMUSR,1,20)
cProc	+= '|Prod:'+Subs(cPlano,1,4)+'/'+Subs(cPlano,5,3)+'|Grp.Emp:'+BA1->BA1_CODEMP
cProc	+= '|Contr:'+BA1->BA1_CONEMP+'/'+BA1->BA1_VERCON+'|Sub:'+BA1->BA1_SUBCON+'/'+BA1->BA1_VERSUB
cProc	+= '|Tp.Fat:'+&(cAlias+'->'+cAlias+'_CODTIP')+'|Evto:'+&(cAlias+'->'+cAlias+'_CODEVE')
cProc	+= '|Vl.Evto:|'+StrZero(&(cAlias+'->'+cAlias+'_VALOR'),10,2)+'|Vl.Tit.:|'+StrZero(SE1->E1_VALOR,10,2)
cProc	+= IIf(&(cAlias+'->'+cAlias+'_TIPO')=='1','|Deb/Cred:D',IIf(&(cAlias+'->'+cAlias+'_TIPO')=='2','|Deb/Cred:C',''))



// Posiciona para tratamento a conta fixa no BFQ
If AllTrim(&(cAlias+'->'+cAlias+'_CODTIP')) <> AllTrim(BFQ->BFQ_PROPRI)+AllTrim(BFQ->BFQ_CODLAN)
	BFQ->(dbSetOrder(1))
	BFQ->(dbSeek(xFilial('BFQ')+PlsIntPad()+AllTrim(&(cAlias+'->'+cAlias+'_CODTIP')),.F.))
EndIf



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³TIPO DO CONTRATO PARA FATURAMENTO                                 ³
//³Este campo analisa condicoes para classificar o tipo de contrato, ³
//³conforme segue:                                                   ³
//³1 - Demais Modalidades (CO) --> alterado para programa CTBPLS11.  ³
//³2 - Mensalidade PP                                                ³
//³3 - Mensalidade CO                                                ³
//³4 - CO em PP        } estas situações são descartadas             ³
//³5 - Participacao    } neste programa. RC.                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lMensal	:= .F.
Do Case
	
	// Tratamento a conta fixa no BFQ para qualquer tipo de lançamento, exceto Outros Débitos/Créditos
	Case !Empty(BFQ->BFQ_CONTA) .and. !Alltrim(&(cAlias+'->'+cAlias+'_CODTIP')) $ '113,128,129,130,131,132,135,136,180'
		cRet	:= BFQ->BFQ_CONTA
		// Chama funcao para gravacao de log
		If lLogUsu
			PlGrvLgB(cProc+'|Comb:'+cBusca+'|Conta:'+cRet,'FAT')
		EndIf
		BFQ->(RestArea(aAreaBFQ))
		BSP->(RestArea(aAreaBSP))
		BA3->(RestArea(aAreaBA3))
		BA1->(RestArea(aAreaBA1))
		RestArea(aArea)
		Return(cRet)
		
		// Lancamentos exclusivos de Custo Operacional -> retorna Demais modalidades (CO)
	Case AllTrim(&(cAlias+'->'+cAlias+'_CODTIP')) $ '104,127,134,137,138,139,140,141,142,143,144,145,156,157,158,159,160,161,162,163,164,165,166,167'
		// 104	Custo Operac. Servicos Medicos			// 127- Custo Operacional Serv.Acessorios
		// 134- Custo Operacional outros servicos		// 137-	Producao de coop / PF
		// 138-	Producao de coop / PJ					// 139- Servico coop PF outras operadoras
		// 140-	Servico coop PJ outras operadoras		// 141-	SERV.AUXILI.DE DIAGN. E TER
		// 142-	SERV.AUXILIARES OUTRAS UNIM				// 143-	Prod nao cooperados
		// 144- Prod nao coop outras operadoras			// 145- Custos em servicos proprios
		// 156- Taxa custo oper serv medicos			// 157- Taxa adm serv acessorios
		// 158- Taxa outros servicos					// 159- Taxa prod coop / PF
		// 160- Taxa prod coop / PJ						// 161- Taxa serv coop PF / outras operadoras
		// 162- Taxa serv coop PJ / outras operadoras	// 163- Taxa SADT
		// 164- Taxa SADT / outras operadoras			// 165- Taxa prod nao coop
		// 166- Taxa prod nao coop / outras operadoras	// 167- Taxa custo serv proprios
		cBusca	+= '1'
		
		
		// Lancamentos de Mensalidade -> retorna 2-Mensalidade PP ou 3-Mensalidade C.O.
	Case AllTrim(&(cAlias+'->'+cAlias+'_CODTIP')) $ '101,107,110,118' .or.;
		(Alltrim(&(cAlias+'->'+cAlias+'_CODTIP')) $ '102,133,146' .and. !AllTrim(&(cAlias+'->'+cAlias+'_CODEVE')) $ cCtPl07)
		// 101- Mensalidade								// 102- Opcional
		// 107- Cartao de Identificacao					// 110- Valor do Agravo
		// 118- Mensalidade Retroativa
		// 133- Taxa de Adesao do Opcional				// 146- Opcional Retroativo
		cBusca	+= IIf( AllTrim(cBi3ModPag) $ '1', '2', '3' )
		lMensal	:= .T.
		
		// Opcional Usimed
	Case Alltrim(&(cAlias+'->'+cAlias+'_CODTIP')) $ '102,133,146' .and. AllTrim(&(cAlias+'->'+cAlias+'_CODEVE')) $ cCtPl07
		// 102- Opcional		// 133- Taxa de Adesao do Opcional		// 146- Opcional Retroativo
		If Select('TRBBI3') > 0
			TRBBI3->(dbCloseArea())
		EndIf
		cSqlBI3	:= "SELECT BI3_CONTA FROM "+RetSqlName('BI3')+" WHERE BI3_FILIAL = '"
		cSqlBI3	+= xFilial('BI3')+"' AND BI3_CODINT = '"+PLSINTPAD()+"' AND "
		csqlBI3	+= "BI3_CODIGO = '"+AllTrim(&(cAlias+'->'+cAlias+'_CODEVE'))
		cSqlBI3	+= "' AND D_E_L_E_T_ = ' ' "
		TcQuery cSqlBI3 New Alias 'TRBBI3'
		cRet		:= TRBBI3->BI3_CONTA
		TRBBI3->(dbCloseArea())
		If Empty(cRet)
			cRet	:= 'C->Opc:'+AllTrim(&(cAlias+'->'+cAlias+'_CODEVE'))
			cProc	+= '|Cadastrar Cta no Opcional'
			// Grava log de registro com problema
			PlGrvLog(cProc,'FAT')
		ElseIf lLogUsu
			// Chama funcao para gravacao de log bom
			PlGrvLgB(cProc+'|Comb:'+cBusca+'|Conta:'+cRet,'FAT')
		EndIf
		BFQ->(RestArea(aAreaBFQ))
		BSP->(RestArea(aAreaBSP))
		BA3->(RestArea(aAreaBA3))
		BA1->(RestArea(aAreaBA1))
		RestArea(aArea)
		Return(cRet)
		
		// Taxa de Inscricao -> retorna 2-Mensalidade PP ou 3-Mensalidade CO
	Case Alltrim(&(cAlias+'->'+cAlias+'_CODTIP')) $ '103'
		// 103- Taxa de Inscricao
		cBusca	+= IIf( AllTrim(cBi3ModPag) $ '1', '2', '3' )
		
		// revisado RN136 - 31/10/07 - RC ==> CREIO NECESSITAR ALTERACAO, VERIFICAR REGRA COM TULIO
		// Lancamentos de Taxa Adm sobre compra de procedimento - trata somente se a conta for fixa
	Case AllTrim(&(cAlias+'->'+cAlias+'_CODTIP')) $ '117,122,125'
		// 117- Taxa Administrativa
		// 122- Taxa administrativa compras pagamento no ato
		// 125- Taxa administrativa compras pagamento a faturar
		// Se for conta fixa para taxa administrativa, pega a conta via parametro
		If !Empty(cCtpl13)
			cRet	:= cCtpl13
			If lLogUsu
				// Chama funcao para gravacao de log bom
				PlGrvLgB(cProc+'|Comb:'+cBusca+'|Conta:'+cRet,'FAT')
			EndIf
			BFQ->(RestArea(aAreaBFQ))
			BSP->(RestArea(aAreaBSP))
			BA3->(RestArea(aAreaBA3))
			BA1->(RestArea(aAreaBA1))
			RestArea(aArea)
			Return(cRet)
		Else
			cBusca	+= ' '
		EndIf
		
		// Outros Debitos / Creditos diversos -> busca conta na tabela BSQ ou BSP
	Case Subs(&(cAlias+'->'+cAlias+'_CODTIP'),1,1) = '9' .or. Alltrim(&(cAlias+'->'+cAlias+'_CODTIP')) $ '111,113,128,129,130,131,132,135,136,180'
		// 111- Juros do Mes Anterior
		// 113- Debitos servicos medicos		// 128- Debito servicos acessorios
		// 129- Credito servicos medicos		// 130- Credito servicos acessorios
		// 131- Credito odontologico			// 132- Debito odontologico
		// 135- Debito outros servicos			// 136- Credito outros servicos
		// 180- Debito servicos medicos			// Codigo do Tipo iniciando com '9' é lançto usuário
		If !Empty(BSQ->BSQ_CONTA)
			cRet	:= BSQ->BSQ_CONTA
		Else
			If AllTrim(BSP->BSP_CODSER) <> AllTrim(&(cAlias+'->'+cAlias+'_CODEVE'))
				BSP->(dbSetOrder(1))
				BSP->(dbSeek(xFilial('BSP')+AllTrim(&(cAlias+'->'+cAlias+'_CODEVE')),.F.))
			EndIf
			If !Empty(BSP->BSP_CONTA)
				cRet	:= BSP->BSP_CONTA
				
			ElseIf !Empty(BFQ->BFQ_CONTA)
				cRet	:= BFQ->BFQ_CONTA
				
			Else
				cRet	:= 'C->Eve:'+AllTrim(&(cAlias+'->'+cAlias+'_CODEVE'))
				cProc	+= '|Cadastrar Cta Tp.Deb/Cred'
				// Grava log de registro com problema
				If lLogUsu
					PlGrvLog(cProc,'FAT')
				EndIf
				BFQ->(RestArea(aAreaBFQ))
				BSP->(RestArea(aAreaBSP))
				BA3->(RestArea(aAreaBA3))
				BA1->(RestArea(aAreaBA1))
				RestArea(aArea)
				Return(cRet)
			EndIf
		EndIf
		If lLogUsu
			// Chama funcao para gravacao de log bom
			PlGrvLgB(cProc+'|Comb:'+cBusca+'|Conta:'+cRet,'FAT')
		EndIf
		BFQ->(RestArea(aAreaBFQ))
		BSP->(RestArea(aAreaBSP))
		BA3->(RestArea(aAreaBA3))
		BA1->(RestArea(aAreaBA1))
		RestArea(aArea)
		Return(cRet)
		
		
		// revisado RN136 - 31/10/07 - RC ==> NECESSITA ALTERACAO, AGUARDANDO DEFINIÇÃO TULIO
		// Reembolso de livre escolha -- arquivos BKD / BKE
	Case AllTrim(&(cAlias+'->'+cAlias+'_CODTIP')) $ '108'
		// 108- Reembolso de livre escolha
		cBusca += ' '
		
		// revisado RN136 - 31/10/07 - RC ==> NECESSITA ALTERACAO, AGUARDANDO REGRA CLIENTES
		// Via de boleto -- arquivo BEE
	Case AllTrim(&(cAlias+'->'+cAlias+'_CODTIP')) $ '109'
		// 109- Via de boleto
		cBusca += ' '
		
	Otherwise
		cBusca	+= ' '
		
EndCase

// Fixo espaço duplo para o Tipo de Faturamento, que só é utilizado nos lançamentos
// do tipo 4-CO em PP e tipo 5-Co-Participação, QUE SÃO CONTABILIZADOS NO PROGRAMA CTBPLS11.
// RC - 31/10/07.
cBusca	+= Space(2)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³TIPO DE ATO                                                          ³
//³0 = Ato Cooperativo Auxiliar                                         ³
//³1 = Ato Cooperativo Principal                                        ³
//³2 = Ato Nao Cooperativo                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(cTipAto)
	cBusca	+= &(cAlias+'->'+cAlias+'_ATOCOO')
Else
	cBusca	+= cTipAto
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³PLANO REGULAMENTADO                                   ³
//³Analisa se o plano do usuario e regulamentado. Opcoes:³
//³0 - Nao                                               ³
//³1 - Sim                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cBusca	+= IIf( AllTrim(cBi3ApoSrg) == '1', '1', '0' )


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³TIPO DE PLANO / CONTRATO                                     ³
//³Analisa o tipo de plano / contrato do usuario. As opcoes sao:³
//³1 - Individual / Familiar                                    ³
//³2 - Coletivo Empresarial                                     ³
//³3 - Coletivo por Adesáo                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cBi3Tipo == "1"	//BI3_TIPO => 1=Pessoa Fisica;2=Pessoa Juridica;3=Ambas
	cBusca	+= "1"	// 1 - Individual / Familiar
Else
	If Select('TRBBII') > 0
		TRBBII->(dbCloseArea())
	EndIf
	cSqlTmp := "SELECT BII_TIPPLA FROM "
	cSqlTmp += RetSqlName('BII')+" WHERE BII_FILIAL = '"
	cSqlTmp	+= xFilial('BII')+"' AND BII_CODIGO = '"+cBi3TipCon
	cSqlTmp	+= "' AND D_E_L_E_T_ = ' ' "
    cSqlTmp	:= ChangeQuery(cSqlTmp)
	TcQuery cSqlTmp New Alias 'TRBBII'
	If !TRBBII->(EOF())
		cBusca	+= TRBBII->BII_TIPPLA		// 1=Individual/familiar;2=Coletivo Empresarial;3=Coletivo Adesao
	Else
		cBusca	+= ' '
	EndIf
	TRBBII->(dbCloseArea())
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³PATROCINIO                                              ³
//³Analisa se o plano tem patrocinio ou nao. As opcoes sao:³
//³0 - Sem patrocinio                                      ³
//³1 - Com patrocinio                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Plano tipo Ambos e contrato Pessoa Fisica ou produto Individual/Familiar nunca tera patrocinio
If ( cBi3Tipo == "3" .and. cTipoBG9 == "1" ) .or. cBi3Tipo == '1'
	cBusca	+= "0"
Else
	// Plano coletivo, forca que o campo esteja preenchido ou retorna sem patrocinio
	If Select('TRBBQC') > 0
		TRBBQC->(dbCloseArea())
	EndIf
	cSqlBQC	:= "SELECT BQC_PATROC FROM "+RetSqlName('BQC')+" WHERE BQC_FILIAL = '"
	cSqlBQC	+= xFilial('BQC')+"' AND BQC_CODIGO = '"+BA1->(BA1_CODINT+BA1_CODEMP)+"' AND "
	csqlBQC	+= "BQC_NUMCON = '"+BA1->BA1_CONEMP+"' AND "
	csqlBQC	+= "BQC_VERCON = '"+BA1->BA1_VERCON+"' AND "
	csqlBQC	+= "BQC_SUBCON = '"+BA1->BA1_SUBCON+"' AND "
	csqlBQC	+= "BQC_VERSUB = '"+BA1->BA1_VERSUB+"' AND D_E_L_E_T_ = ' ' "
	TcQuery cSqlBQC New Alias 'TRBBQC'
	If !TRBBQC->(EOF())	
		cPatroc	:= TRBBQC->BQC_PATROC
	EndIf
	TRBBQC->(dbCloseArea())
	cBusca	+= IIf( cPatroc == '1', '1', '0' )
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Analisa condição do faturamento, se foi realizado no mês da competência, ³
//³se foi adiantado ou postergado, para definir qual conta pegar, conforme a³
//³condição da variável lMesFat.                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lMesFat	:= .T.
// Verifica se o faturamento é de competência posterior a emissão do título, ou seja, faturamento antecipado.
// A débito é utilizado somente em guias, não aplicável neste programa.
// Incluído tratamento opcional, para contemplar lançamento P03 criado em 19/12/07. RC.
If lConAnt .and. !lConComp			//	cNatLct == 'C'
	cDtEmis	:= StrZero(Year(SE1->E1_EMISSAO),4)+StrZero(Month(SE1->E1_EMISSAO),2)
	cDtComp	:= SE1->E1_ANOBASE+SE1->E1_MESBASE
	If cDtComp > cDtEmis
		lMesFat	:= .F.
	EndIf
ElseIf lConComp						// Se contabiliza competência parcial, vai pegar conta do faturamento antecipado
	lMesFat := .F.
EndIf

dbSelectArea('BAZ')
dbSetOrder(1)
lAchou	:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄq¿
//³Ponto de entrada para complementar a busca³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄqÙ
If ExistBlock("PCTP05COM")
	aRetPE:=Execblock("PCTP05COM",.F.,.F.)
	If Valtype(aRetPE)=="A"
		cCompbus:= aRetPE[1]
		nInd    := aRetPE[2]
		BAZ->(dbsetOrder(nInd))
	Endif
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ(
//³Tratamento ao Grupo de Operadoras.                        ³
//³Valido somente para Tipo de Beneficiario igual a          ³
//³Exposto Nao Beneficiario (2) ou Prestacao de Servicos (4).³
//³RC - 06/08/07                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ(
If cBi3TpBen $ '2/4'
	If Select('TRBBA0') > 0
		TRBBA0->(dbCloseArea())
	EndIf
	cSqlBA0	:= "SELECT BA0_GRUOPE FROM "+RetSqlName('BA0')+" WHERE BA0_FILIAL = '"
	cSqlBA0	+= xFilial('BA0')+"' AND BA0_CODIDE = '"+SUBS(BA1->BA1_OPEORI,1,1)+"' AND "
	csqlBA0	+= "BA0_CODINT = '"+SUBS(BA1->BA1_OPEORI,2)+"' AND D_E_L_E_T_ = ' ' "
	TcQuery cSqlBA0 New Alias 'TRBBA0'
	
	cGruOpe	:= TRBBA0->BA0_GRUOPE
	TRBBA0->(dbCloseArea())
	// Procura combinacao com Grupo de Operadora
	If !(lLocBAZ := BAZ->(DBSeek(xFilial("BAZ")+cBusca+cBi3CodSeg+cCodPla+cGruOpe+cCompbus, .F.)))
		If !(lLocBAZ := BAZ->(DBSeek(xFilial("BAZ")+cBusca+Space(3)+cCodPla+cGruOpe+cCompbus, .F.)))
			lLocBAZ := BAZ->(DBSeek(xFilial("BAZ")+cBusca+Space(7)+cGruOpe+cCompbus, .F.))
		EndIf
	EndIf
	If lLocBAZ
		Do Case
			Case cNatLct == 'D' .and. cTipLct $ 'I/P' .and. lMesFat
				cRet	:= IIf(Empty(BAZ->BAZ_CTADB1), 'C->'+cBusca, BAZ->BAZ_CTADB1 )
			Case cNatLct == 'D' .and. cTipLct == 'C' .and. lMesFat
				cRet	:= IIf(Empty(BAZ->BAZ_CANDB1), 'C->'+cBusca, BAZ->BAZ_CANDB1 )
			Case cNatLct == 'D' .and. cTipLct $ 'I/P' .and. !lMesFat
				cRet	:= IIf(Empty(BAZ->BAZ_CTADB2), 'C->'+cBusca, BAZ->BAZ_CTADB2 )
			Case cNatLct == 'D' .and. cTipLct == 'C' .and. !lMesFat
				cRet	:= IIf(Empty(BAZ->BAZ_CANDB2), 'C->'+cBusca, BAZ->BAZ_CANDB2 )
			case lProcPatr .and. cNatLct == 'D' .and. cTipLct == 'R'
				cRet	:= IIf(Empty(BAZ->BAZ_CPATDB), 'C->'+cBusca, BAZ->BAZ_CPATDB)		   
			Case cNatLct == 'C' .and. cTipLct $ 'I/P' .and. lMesFat
				cRet	:= IIf(Empty(BAZ->BAZ_CTACR1), 'C->'+cBusca, BAZ->BAZ_CTACR1 )
			Case cNatLct == 'C' .and. cTipLct $ 'I/P' .and. !lMesFat
				cRet	:= IIf(Empty(BAZ->BAZ_CTACR2), 'C->'+cBusca, BAZ->BAZ_CTACR2 )
			Case cNatLct == 'C' .and. cTipLct == 'C' .and. lMesFat
				cRet	:= IIf(Empty(BAZ->BAZ_CANCR1), 'C->'+cBusca, BAZ->BAZ_CANCR1 )
			Case cNatLct == 'C' .and. cTipLct == 'C' .and. !lMesFat
				cRet	:= IIf(Empty(BAZ->BAZ_CANCR2), 'C->'+cBusca, BAZ->BAZ_CANCR2 )
			case lProcPatr .and. cNatLct == 'C' .and. cTipLct == 'R'
				cRet	:= IIf(Empty(BAZ->BAZ_CPATCR), 'C->'+cBusca, BAZ->BAZ_CPATCR)
			OtherWise
				cRet	:= "L->"+cBusca+"|Param.Invalida:|Nat.Lancto:|'"+cNatLct+"'|Tipo Lancto:|'"+cTipLct+"'|"
		EndCase
		lAchou :=.T.
	Else
		cRet	:= 'N->'+cBusca
	    lAchou :=.F.
	EndIf
	
EndIf

// Se não achou, procura combinacao sem Grupo de Operadora
If !lAchou
	lLocBAZ := .F.
	//Procura combinacao com Produto
	If !(lLocBAZ := BAZ->(DBSeek(xFilial("BAZ")+cBusca+cBi3CodSeg+cCodPla+Space(2)+cCompbus, .F.)))
		If !(lLocBAZ := BAZ->(DBSeek(xFilial("BAZ")+cBusca+Space(3)+cCodPla+Space(2)+cCompbus, .F.)))
			lLocBAZ := BAZ->(DBSeek(xFilial("BAZ")+cBusca+Space(9)+cCompbus, .F.))
		EndIf
	EndIf
	
	If lLocBAZ
		Do Case
			Case cNatLct == 'D' .and. cTipLct $ 'I/P' .and. lMesFat
				cRet	:= IIf(Empty(BAZ->BAZ_CTADB1), 'C->'+cBusca, BAZ->BAZ_CTADB1 )
			Case cNatLct == 'D' .and. cTipLct == 'C' .and. lMesFat
				cRet	:= IIf(Empty(BAZ->BAZ_CANDB1), 'C->'+cBusca, BAZ->BAZ_CANDB1 )  
			Case cNatLct == 'D' .and. cTipLct $ 'I/P' .and. !lMesFat
				cRet	:= IIf(Empty(BAZ->BAZ_CTADB2), 'C->'+cBusca, BAZ->BAZ_CTADB2 )
			Case cNatLct == 'D' .and. cTipLct == 'C' .and. !lMesFat
				cRet	:= IIf(Empty(BAZ->BAZ_CANDB2), 'C->'+cBusca, BAZ->BAZ_CANDB2 )
			case lProcPatr .and. cNatLct == 'D' .and. cTipLct == 'R'
				cRet	:= IIf(Empty(BAZ->BAZ_CPATDB), 'C->'+cBusca, BAZ->BAZ_CPATDB)		   	
			Case cNatLct == 'C' .and. cTipLct $ 'I/P' .and. lMesFat
				cRet	:= IIf(Empty(BAZ->BAZ_CTACR1), 'C->'+cBusca, BAZ->BAZ_CTACR1 )
			Case cNatLct == 'C' .and. cTipLct $ 'I/P' .and. !lMesFat
				cRet	:= IIf(Empty(BAZ->BAZ_CTACR2), 'C->'+cBusca, BAZ->BAZ_CTACR2 )
			Case cNatLct == 'C' .and. cTipLct == 'C' .and. lMesFat
				cRet	:= IIf(Empty(BAZ->BAZ_CANCR1), 'C->'+cBusca, BAZ->BAZ_CANCR1 )
			Case cNatLct == 'C' .and. cTipLct == 'C' .and. !lMesFat
				cRet	:= IIf(Empty(BAZ->BAZ_CANCR2), 'C->'+cBusca, BAZ->BAZ_CANCR2 )
			case lProcPatr .and. cNatLct == 'C' .and. cTipLct == 'R'
				cRet	:= IIf(Empty(BAZ->BAZ_CPATCR), 'C->'+cBusca, BAZ->BAZ_CPATCR)
			OtherWise
				cRet	:= "L->"+cBusca+"|Param.Invalida:|Nat.Lancto:|'"+cNatLct+"'|Tipo Lancto:|'"+cTipLct+"'|"
		EndCase
	Else
		If ' ' $ Subs(cBusca,1,2)+Subs(cBusca,5)
			cRet	:= 'L->'+cBusca
		Else
			cRet	:= 'N->'+cBusca
		EndIf
	EndIf
EndIf

// Aciona gravacao de Log
If Substr(cRet,1,1) $ 'CLN'
	If Substr(cRet,1,1) $ 'C'
		cProc	+= '|Chave:'+cBusca+cCompbus+'|Sem Cta Combinacao'
	ElseIf Substr(cRet,1,1) $ 'N'
		cProc	+= '|Chave:'+cBusca+cCompbus+'|Falta Combinacao  '
	Else
		cProc	+= '|Chave:'+cBusca+cCompbus+'|Impossivel Montar Combinacao'
	EndIf
	// Grava log de registro com problema
	PlGrvLog(cProc,'FAT')
	
EndIf
	
// Atualiza flag para contabilizar no faturamento antecipado - fica com status de A - "Aguardando"
// até que seja contabilizado no programa PLSCTB02. Somente para mensalidades. 18/12/07 - RC.
// Se for lancamento de cancelamento, desmarca para registrar que já cancelou. 21/02/08 - RC.
If !lMesFat .and. lMensal .and. lAtuFlag //.and. cTipLct $ 'I/P'
	RecLock(cAlias,.F.)
	&(cAlias+'->'+cAlias+'_LAFAT') := IIf( cTipLct $ 'I/P', 'A', IIf(&(cAlias+'->'+cAlias+'_LAFAT')=='A','C',&(cAlias+'->'+cAlias+'_LAFAT')) )
	//		&(cAlias+'->'+cAlias+'_LAFAT') := 'A'
	&(cAlias+'->(msUnlock())')
EndIf

// Chama funcao para gravacao de log bom
If lLogUsu
	PlGrvLgB(cProc+'|Comb:'+cBusca+'|Conta:'+cRet,'FAT')
EndIf

BSP->(RestArea(aAreaBSP))
BA3->(RestArea(aAreaBA3))
BA1->(RestArea(aAreaBA1))
RestArea(aArea)
Return(cRet)

