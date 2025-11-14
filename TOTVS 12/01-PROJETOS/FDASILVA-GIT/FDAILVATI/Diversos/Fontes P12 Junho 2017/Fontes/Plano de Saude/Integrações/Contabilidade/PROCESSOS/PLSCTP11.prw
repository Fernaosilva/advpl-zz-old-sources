#Include 'protheus.ch'
#Include 'TopConn.ch'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSCTP11  ºAutor  ³IP SAUDE            º Data ³  13/06/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Busca dinamica da conta, conforme configuracao flexivel    º±±
±±º          ³ no arquivo especifico BAZ. (Faturamento)          		  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ CONTABILIZACAO ANS                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±º31/10/07  ³ A partir desta data o programa passa a considerar somente  º±±
±±º          ³ co-participação e compra de procedimento. Os demais movi-  º±±
±±º          ³ mentos referentes a mensalidade (PP ou CO) e  lancamentos  º±±
±±º          ³ de custo operacional (em planos Demais Modalidades) serão  º±±
±±º          ³ executados no programa CTBPLS05. RC.                       º±±
±±º26/03/08  ³ A partir desta data o programa passa a considerar o Custo  º±±
±±º          ³ operacional (em planos Demais Modalidades). RC.			  º±±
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

Function PLSCTP11(lLogUsu, cNatLct, cTipLct, cTipCo, cTipAto )		//, nPosLct )

Local nTmp		:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializa as variaveis neste ambiente³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cRet, cBusca, aArea, aAreaBA1, aAreaBA3, aAreaBSP, cDtEmis, cDtComp
Local cBi3ModPag,cBi3ApoSrg,cBi3TipCon,cBi3Tipo,cBi3CodSeg, cTipoBG9, cBi3TpBen, cProc
Local cGruOpe := ''

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializa Parametros:                                            ³
//³MV_PLCT06 --> Codigo de Consultas                                 ³
//³MV_PLCT11 --> Classe de Procedimentos para HM                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cCtpl06 := GetNewPar('MV_PLCT06','000010014')
Local cCtpl11 := GetNewPar('MV_PLCT11','000004')
Local cGruGen := GetNewPar('MV_PLSCTGR','0001')
Local cCodPla := Space(4)

Default lLogUsu	:= .F.		// Habilita gravacao do Log Bom para nao replicar no retorno 4 do CTBPLS06
Default cNatLct	:= 'D'		// Natureza do lançamento: D-Débito / C-Crédito
Default cTipLct	:= 'I'		// Tipo do Lançamento: I-Inclusão / P-Provisão / C-Cancelamento

Default cTipCo	:= '0'		// Tipo de Participação Financeira: 0-Custo Operacional em Demais Modalidades
//									1-Custo Operacional por compras
//									2-Co-Participação
//									3-Taxa Admin. s/Custo Operacional por compras
//									4-Taxa Admin. s/Co-Participação
//									5-Taxa Admin. s/Custo Operacional Demais Modal.

Default cTipAto	:= ''		// Tipo de Ato: 0-Ato Coop Aux / 1-Ato Coop Princ / 2-Ato Nao Coop
// Identifica se deve tratar tipo de ato especifico ou pelo processo normal (não passa parâmetro).
// Utilizado para divisão de atos no BM1 - BM1_VLACP/BM1_VLACA/BM1_VLANC

IF FUNNAME() == 'CTBA080'
	RETURN('1')
EndIf

aArea	:= GetArea()
aAreaBA1:= BA1->(GetArea())
aAreaBA3:= BA3->(GetArea())
aAreaBFQ:= BFQ->(GetArea())
aAreaBSP:= BSP->(GetArea())

// PREPARAR TRATAMENTO PARA O BMO
If cTipLct == 'I'
	cAlias	:= 'BD6'
Else
	cAlias	:= 'BMO'
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inserida validacao do posicionamento do usuario e tentativa de localizacao³
//³pelo codigo antigo deste.                                                 ³
//³Roger Cangianeli - 24/05/06                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// Verifica se o programa nao achou o usuario ou se parou em usuario diferente, para procurar pelo codigo antigo.
If BA1->(Eof()) .or. BA3->(Eof()) //.or. Subs(BM1->BM1_NOMUSR,1,40) <> Subs(BA1->BA1_NOMUSR,1,40)
	lAchouBA1 := .F.
	dbSelectArea('BA1')
	BA1->(dbSetOrder(2))
	If BA1->(dbSeek(xFilial('BA1')+AllTrim(&(cAlias+'->('+cAlias+'_CODINT+'+cAlias+'_CODEMP+'+cAlias+'_MATRIC+'+cAlias+'_TIPREG+'+cAlias+'_DIGITO)') ),.F.))
		lAchouBA1:= .T.
	Else
		If BA1->(dbSeek(xFilial('BA1')+&(cAlias+'->'+cAlias+'_MATUSU'), .F.))
			lAchouBA1:= .T.
		Else
			dbSelectArea('BA1')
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
		cProc	:= 'Lt.Cobr:'+AllTrim(Subs(&(cAlias+'->'+cAlias+'_NUMFAT'),5,8))+'|Tit:'+AllTrim(&(cAlias+'->'+cAlias+'_PREFIX'))+AllTrim(&(cAlias+'->'+cAlias+'_NUMTIT'))+AllTrim(&(cAlias+'->'+cAlias+'_PARCEL'))+AllTrim(&(cAlias+'->'+cAlias+'_TIPTIT'))
		cProc	+= '|Matr:'+AllTrim(&(cAlias+'->('+cAlias+'_OPEUSR+'+cAlias+'_CODEMP+'+cAlias+'_MATRIC+'+cAlias+'_TIPREG)') )+IIf(cAlias=='BD6','|Nome:'+AllTrim(Subs(&(cAlias+'->'+cAlias+'_NOMUSR'),1,40)),'')
		cProc	+= '|Prod: N/Enc. |Grp.Emp:'+AllTrim(&(cAlias+'->'+cAlias+'_CODEMP'))
		cProc	+= '|Contr:'+AllTrim(BA1->BA1_CONEMP)+'/'+AllTrim(BA1->BA1_VERCON)+'|Sub:'+AllTrim(BA1->BA1_SUBCON)+'/'+AllTrim(BA1->BA1_VERSUB)
		cProc	+= '|Vl.Tit.:|'+StrZero(SE1->E1_VALOR,10,2)
		cProc	+= '|Usuario nao encontrado|CTBPLS11'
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
cSqlTmp	:= "SELECT BI3_TPBEN, BI3_MODPAG, BI3_APOSRG, BI3_TIPCON, BI3_TIPO, BI3_CODSEG FROM "+RetSqlName('BI3')+" WHERE BI3_FILIAL = '"
cSqlTmp	+= xFilial('BI3')+"' AND BI3_CODINT = '"+PLSINTPAD()+"' AND "
csqlTmp	+= "BI3_CODIGO = '"+cCodPla+"' AND BI3_VERSAO = '"+SUBS(cPlano, Len(cCodPla)+1 )
cSqlTmp	+= "' AND D_E_L_E_T_ = ' ' "
cSqlTmp	:= ChangeQuery(cSqlTmp)
TcQuery cSqlTmp New Alias 'TRBBI3'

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
	cSqlTmp	:= "SELECT BG9_TIPO FROM "
	cSqlTmp += RetSqlName('BG9')+" WHERE BG9_FILIAL = '"
	cSqlTmp	+= xFilial('BG9')+"' AND BG9_CODINT = '"+BA1->BA1_CODINT+"' AND "
	csqlTmp	+= "BG9_CODIGO = '"+BA1->BA1_CODEMP+"' "
	cSqlTmp	+= " AND D_E_L_E_T_ = ' ' "
	cSqlTmp	:= ChangeQuery(cSqlTmp)
	TcQuery cSqlTmp New Alias 'TRBBG9'

	cTipoBG9:= TRBBG9->BG9_TIPO

	TRBBG9->(dbCloseArea())
Else
	cTipoBG9:= BG9->BG9_TIPO
EndIf



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava em memoria a composicao da cobranca.³
//³Sera utilizado nos arquivos de log.       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cProc	:= 'Lt.Cobr:'+AllTrim(Subs(&(cAlias+'->'+cAlias+'_NUMFAT'),5,8))+'|Tit:'+AllTrim(&(cAlias+'->'+cAlias+'_PREFIX'))+AllTrim(&(cAlias+'->'+cAlias+'_NUMTIT'))+AllTrim(&(cAlias+'->'+cAlias+'_PARCEL'))+AllTrim(&(cAlias+'->'+cAlias+'_TIPTIT'))
cProc	+= '|Matr:'+AllTrim(&(cAlias+'->('+cAlias+'_OPEUSR+'+cAlias+'_CODEMP+'+cAlias+'_MATRIC+'+cAlias+'_TIPREG)') )+IIf(cAlias=='BD6','|Nome:'+AllTrim(Subs(&(cAlias+'->'+cAlias+'_NOMUSR'),1,40)),'')
cProc	+= '|Prod:'+Subs(cPlano,1,4)+'/'+Subs(cPlano,5,3)+'|Grp.Emp:'+AllTrim(&(cAlias+'->'+cAlias+'_CODEMP'))
cProc	+= '|Contr:'+AllTrim(BA1->BA1_CONEMP)+'/'+AllTrim(BA1->BA1_VERCON)+'|Sub:'+AllTrim(BA1->BA1_SUBCON)+'/'+AllTrim(BA1->BA1_VERSUB)
//cProc	+= '|Vl.Evto:|'+StrZero(IIf(cAlias=='BD6',IIf(cTipCo$'0/1/2', aRetVlr[nPosLct], aRetTxa[nPosLct]),BMK->BMK_VALOR),10,2)
cProc	+= '|Vl.Tit.:|'+StrZero(SE1->E1_VALOR,10,2)
cProc	+= IIf(cTipLct=='D','|Deb/Cred:D',IIf(cTipLct=='C','|Deb/Cred:C',''))




//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³TIPO DO CONTRATO PARA FATURAMENTO                                 ³
//³Este campo analisa condicoes para classificar o tipo de contrato, ³
//³conforme segue:                                                   ³
//³1 - Demais Modalidades                                            ³
//³4 - CO em PP        } somente estas situações são tratadas        ³
//³5 - Participacao    } neste programa. RC.                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	Case cTipCo $ '0/5'
		// Lancamentos exclusivos de Custo Operacional em contrato Demais Modalidades
		cBusca += '1'
		
	Case cTipCo $ '1/3'
		// Lancamentos exclusivos de Custo Operacional -> 1->Custo Operacional / 3->Taxa Adm.s/Custo Oper.
		cBusca += '4'
		
	Case cTipCo $ '2/4'
		// Lancamentos exclusivos de Co-Participação -> 2->Co-Participação / 4->Taxa Adm.s/Co-Participação
		cBusca += '5'
		
	Otherwise
		cBusca	+= 'X'
		
EndCase


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³TIPO DO SERVICO UNIMED                                              ³
//³Este campo analisa condicoes para classificar o tipo de servico,    ³
//³conforme segue:                                                     ³
//³1 - AMBULATORIAL													   ³
//³No caso de guias ambulatoriais, deve-se localizar o procedimento ou ³
//³o seu grupo no cadastro de Natureza de Saude.					   ³
//³2 - INTERNACAO													   ³
//³No caso de guias de internacao, deve-se obedecer as regras abaixo:  ³
//³- Honorario Medico: Todo procedimento pago a Rda PF.				   ³
//³- Exames: Procedimentos classificados cfme natureza de saude		   ³
//³- Terapias: Procedimentos classificados cfme natureza de saude      ³
//³- Material: Procedimentos da classe do parametro MV_PLCT06		   ³
//³- Medicamento: Procedimentos da classe do parametro MV_PLCT09	   ³
//³- Outros: Caso nao se enquadre em nenhuma das combinacoes anteriores³
//³                                                                    ³
//³Obs.: Caso o material ou medicamento seja pago para um rda que foi  ³
//³      pago um procedimento, o material ou medicamento deve ser con- ³
//³      tabilizado na mesma conta do procedimento. Regra valida para  ³
//³      guias Ambulatoriais e guias de Internacao.                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cCodPad	:= &(cAlias+'->'+cAlias+'_CODPAD')		//BD6->BD6_CODPAD
cCodPro	:= &(cAlias+'->'+cAlias+'_CODPRO')		//BD6->BD6_CODPRO

BFA->(DbSetOrder(2))
BF0->(DbSetOrder(1))

If Select('TRBBR8') > 0
	TRBBR8->(dbCloseArea())
EndIf
cSqlBR8	:= "SELECT BR8_CLASSE, BR8_TPPROC FROM "+RetSqlName('BR8')+" WHERE BR8_FILIAL = '"
cSqlBR8	+= xFilial('BR8')+"' AND BR8_CODPAD = '"+cCodPad+"' AND "
csqlBR8	+= "BR8_CODPSA = '"+cCodPro+"' AND D_E_L_E_T_ = ' ' "
TcQuery cSqlBR8 New Alias 'TRBBR8'

cClasse	:= TRBBR8->BR8_CLASSE
cTpProc	:= TRBBR8->BR8_TPPROC
If cTipCO $ '0/5'
	// Fixo espaço duplo para o Tipo de Faturamento, que só é utilizado nos lançamentos
	// do tipo 4-CO em PP e tipo 5-Co-Participação.
	cBusca	+= Space(2)
	
ElseIf &(cAlias+'->'+cAlias+'_ORIMOV') == "1" .and. cAlias == 'BD6'			//Guias Ambulatoriais
	
	// Se for Mat/Med/Txas e Consulta
	If cTpProc $ '1/2/3/4/5/7/8' .and. cCodPro $ cCtpl06
		cBusca += "13" //Demais despesas
	Else
		
		If BFA->(MsSeek(xFilial("BFA")+cCodPro+cGruGen))
			If BF0->(MsSeek(xFilial("BF0")+cGruGen+BFA->BFA_CODIGO))
				cBusca += BF0->BF0_TPUNIM
			Else
				cBusca += Space(2)
			Endif
		Else
			lAchou  := .F.
			aNivPro := PLSESPNIV(cCodPad)
			
			For nTmp := 1 to aNivPro[1]
				
				cTmp := substr(cCodPro,aNivPro[2][nTmp][1],aNivPro[2][nTmp][2])
				cTmp += Replicate("0",(7 - aNivPro[2][nTmp][2]))
				
				If BFA->(MsSeek(xFilial("BFA")+cTmp+cGruGen))
					If BF0->(MsSeek(xFilial("BF0")+cGruGen+BFA->BFA_CODIGO))
						cBusca += BF0->BF0_TPUNIM
						lAchou := .T.
						Exit
					Endif
				Endif
				
			Next
			
			If ! lAchou
				cBusca += "12" //Outros Atendimentos Ambulatoriais
			Endif
			
		Endif
		
	Endif
	
Else //Guias de Internacao
	
	lAchou  := .F.
	
	If cClasse $ cCtpl11			// Classe de Procedimentos para HM
		cBusca += "06" //Honorario Medico
		lAchou  := .T.
	Endif
	
	If ! lAchou
		
		If BFA->(MsSeek(xFilial("BFA")+cCodPro+cGruGen))
			If BF0->(MsSeek(xFilial("BF0")+cGruGen+BFA->BFA_CODIGO))
				If substr(BF0->BF0_CODIGO,1,3) == "1.2"
					cBusca += "07" //Exames
					lAchou := .T.
				ElseIf substr(BF0->BF0_CODIGO,1,3) == "1.3"
					cBusca += "08" //Terapias
					lAchou := .T.
					
					//Inserida em 19/02/08 para contemplar personalização
				ElseIf !Empty(BF0->BF0_TPUNIM)
					cBusca += BF0->BF0_TPUNIM
					lAchou := .T.
				Endif
			Endif
		Endif
		
		If ! lAchou
			aNivPro := PLSESPNIV(cCodPad)
			
			For nTmp := 1 to aNivPro[1]
				
				cTmp := substr(cCodPro,aNivPro[2][nTmp][1],aNivPro[2][nTmp][2])
				cTmp += Replicate("0",(7 - aNivPro[2][nTmp][2]))
				
				If BFA->(MsSeek(xFilial("BFA")+cTmp+cGruGen))
					If BF0->(MsSeek(xFilial("BF0")+cGruGen+BFA->BFA_CODIGO))
						If substr(BF0->BF0_CODIGO,1,3) == "1.2"
							cBusca += "07" //Exames
							lAchou := .T.
							Exit
						ElseIf substr(BF0->BF0_CODIGO,1,3) == "1.3"
							cBusca += "08" //Terapias
							lAchou := .T.
							Exit
							
							//Inserida em 19/02/08 para contemplar personalização
						ElseIf !Empty(BF0->BF0_TPUNIM)
							cBusca += BF0->BF0_TPUNIM
							lAchou := .T.
							Exit
							
						Endif
					Endif
				Endif
				
			Next
			
		Endif
		
	Endif
	
	If ! lAchou
		Do Case
			Case cTpProc == '1/5/7'
				cBusca += "09" //Materiais Medicos
			Case cTpProc == "2"
				cBusca += "10" //Medicamentos
			Otherwise
				cBusca += "11" //Outras Despesas
		EndCase
	Endif
	
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³TIPO DE ATO                                                          ³
//³0 = Ato Cooperativo Auxiliar                                         ³
//³1 = Ato Cooperativo Principal                                        ³
//³2 = Ato Nao Cooperativo                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(cTipAto)
	cBusca	+= BFQ->BFQ_ATOCOO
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
	cSqlTmp	+= xFilial('BII')+"' AND BII_CODIGO = '"+cBi3TipCon+"' "
	cSqlTmp	+= " AND D_E_L_E_T_ = ' ' "
    cSqlTmp	:= ChangeQuery(cSqlTmp)
	TcQuery cSqlTmp New Alias 'TRBBII'

	cBusca	+= TRBBII->BII_TIPPLA		// 1=Individual/familiar;2=Coletivo Empresarial;3=Coletivo Adesao

	TRBBII->(dbCloseArea())
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³PATROCINIO                                              ³
//³Analisa se o plano tem patrocinio ou nao. As opcoes sao:³
//³0 - Sem patrocinio                                      ³
//³1 - Com patrocinio                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPatroc	:= ''
//Plano tipo Ambos e contrato Pessoa Fisica ou produto Individual/Familiar nunca tera patrocinio
If ( cBi3Tipo == "3" .and. cTipoBG9 == "1" ) .or. AllTrim(cBi3Tipo) == '1'
	cBusca	+= "0"
Else
	// Plano coletivo, forca que o campo esteja preenchido ou retorna sem patrocinio
	cPatroc	:= Posicione("BQC",1,xFilial("BQC")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB),"BQC_PATROC")
	cBusca	+= IIf( cPatroc == '1', '1', '0' )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³SEGMENTACAO                                                ³
//³Segue a segmentacao conforme o cadastro no proprio produto.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cBusca	+= cBi3CodSeg


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Analisa condição do faturamento, se foi realizado no mês da competência, ³
//³se foi adiantado ou postergado, para definir qual conta pegar, conforme a³
//³condição da variável lMesFat.                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lMesFat	:= .T.

// Em lançamento a débito, verifica se a guia é de competência anterior a emissão do título
// ou seja, faturamento postergado.
// A crédito, seria utilizado para faturamento antecipado de mensalidades, não aplicável neste programa.
If cNatLct == 'D'
	// PARAMETROS: DATA / OPERADORA / EXIBE HELP / TABELA / PROCEDIMENTO
	aRetAux := PLSXVLDCAL(SE1->E1_EMISSAO,PLSINTPAD(),.F.,&(cAlias+'->'+cAlias+'_CODPAD'),&(cAlias+'->'+cAlias+'_CODPRO'))
	// Retorno
	// cAno := aRetAux[4]
	// cMes := aRetAux[5]
	
	// Verifica se foi possível obter a competência com base na data enviada, senão mantém lMesFat = TRUE
	If Len(aRetAux) >= 5
		cDtEmis	:= aRetAux[4]+aRetAux[5]
		cDtComp	:= &(cAlias+'->('+cAlias+'_ANOPAG+'+cAlias+'_MESPAG)')				// BD6->BD6_ANOPAG+BD6->BD6_MESPAG
		If cDtComp < cDtEmis
			lMesFat	:= .F.
		EndIf
	Endif
EndIf

dbSelectArea('BAZ')
dbSetOrder(1)
lAchou	:= .F.
lLocBAZ := .F.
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
	If !(lLocBAZ := BAZ->(DBSeek(xFilial("BAZ")+cBusca+cCodPla+cGruOpe, .F.)))
		lLocBAZ := BAZ->(DBSeek(xFilial("BAZ")+cBusca+Space(4)+cGruOpe, .F.))
	EndIf
	If lLocBAZ
		Do Case
			Case cNatLct == 'D' .and. cTipLct $ 'I/P' .and. lMesFat
				cRet	:= IIf(Empty(BAZ->BAZ_CTADB1), 'C->'+cBusca, BAZ->BAZ_CTADB1 )
			Case cNatLct == 'D' .and. cTipLct $ 'I/P' .and. !lMesFat
				cRet	:= IIf(Empty(BAZ->BAZ_CTADB2), 'C->'+cBusca, BAZ->BAZ_CTADB2 )
			Case cNatLct == 'C' .and. cTipLct $ 'I/P' //.and. lMesFat
				cRet	:= IIf(Empty(BAZ->BAZ_CTACR1), 'C->'+cBusca, BAZ->BAZ_CTACR1 )
			Case cNatLct == 'D' .and. cTipLct == 'C' .and. lMesFat
				cRet	:= IIf(Empty(BAZ->BAZ_CANDB1), 'C->'+cBusca, BAZ->BAZ_CANDB1 )
			Case cNatLct == 'D' .and. cTipLct == 'C' .and. !lMesFat
				cRet	:= IIf(Empty(BAZ->BAZ_CANDB2), 'C->'+cBusca, BAZ->BAZ_CANDB2 )
			Case cNatLct == 'C' .and. cTipLct == 'C' //.and. lMesFat
				cRet	:= IIf(Empty(BAZ->BAZ_CANCR1), 'C->'+cBusca, BAZ->BAZ_CANCR1 )
			OtherWise
				cRet	:= "L->"+cBusca+"|Param.Invalida:|Nat.Lancto:|'"+cNatLct+"'|Tipo Lancto:|'"+cTipLct+"'|"
		EndCase
	Else                   
		cRet	:= 'N->'+cBusca
		lAchou:=.F.
	EndIf
	
EndIf
lLocBAZ := .F.
// Se não achou, procura combinacao sem Grupo de Operadora
If !lAchou
	If !(lLocBAZ := BAZ->(DBSeek(xFilial('BAZ')+cBusca+cCodPla, .F.)))
		lLocBAZ := BAZ->(DBSeek(xFilial('BAZ')+cBusca+Space(4), .F.))
	EndIf
	
	If lLocBAZ
		Do Case
			Case cNatLct == 'D' .and. cTipLct $ 'I/P' .and. lMesFat
				cRet	:= IIf(Empty(BAZ->BAZ_CTADB1), 'C->'+cBusca, BAZ->BAZ_CTADB1 )
			Case cNatLct == 'D' .and. cTipLct $ 'I/P' .and. !lMesFat
				cRet	:= IIf(Empty(BAZ->BAZ_CTADB2), 'C->'+cBusca, BAZ->BAZ_CTADB2 )
			Case cNatLct == 'C' .and. cTipLct $ 'I/P' //.and. lMesFat
				cRet	:= IIf(Empty(BAZ->BAZ_CTACR1), 'C->'+cBusca, BAZ->BAZ_CTACR1 )
			Case cNatLct == 'D' .and. cTipLct == 'C' .and. lMesFat
				cRet	:= IIf(Empty(BAZ->BAZ_CANDB1), 'C->'+cBusca, BAZ->BAZ_CANDB1 )
			Case cNatLct == 'D' .and. cTipLct == 'C' .and. !lMesFat
				cRet	:= IIf(Empty(BAZ->BAZ_CANDB2), 'C->'+cBusca, BAZ->BAZ_CANDB2 )
			Case cNatLct == 'C' .and. cTipLct == 'C' //.and. lMesFat
				cRet	:= IIf(Empty(BAZ->BAZ_CANCR1), 'C->'+cBusca, BAZ->BAZ_CANCR1 )
			OtherWise
				cRet	:= "L->"+cBusca+"|Param.Invalida:|Nat.Lancto:|'"+cNatLct+"'|Tipo Lancto:|'"+cTipLct+"'|"
		EndCase
	Else
		If 'X' $ cBusca
			cRet	:= 'L->'+cBusca
		Else
			cRet	:= 'N->'+cBusca
		EndIf
	EndIf

EndIf

// Aciona gravacao de Log
If Subs(cRet,1,1) $ 'CLN'
	cProc	+= IIf(!Empty(cGruOpe),'|Grupo Oper:'+cGruOpe,'')
	cProc	+= IIf(lMesFat, '|Mes Faturamento', '|Mes Faturamento Postergado')
	If Subs(cRet,1,1) $ 'C'
		cProc	+= '|Chave:'+cBusca+'|Sem Conta na Combinacao     |Retorno:'+cRet
	ElseIf Subs(cRet,1,1) $ 'N'
		cProc	+= '|Chave:'+cBusca+'|Falta Cadastrar Combinacao  |Retorno:'+cRet
	Else
		cProc	+= '|Chave:'+cBusca+'|Impossivel Montar Combinacao|Retorno:'+cRet
	EndIf
	// Grava log de registro com problema
	PlGrvLog(cProc,'FAT')
	
ElseIf lLogUsu
	// Chama funcao para gravacao de log bom
	PlGrvLgB(cProc+'|Comb:'+cBusca+'|Conta:'+cRet,'FAT')
EndIf

BSP->(RestArea(aAreaBSP))
BA3->(RestArea(aAreaBA3))
BA1->(RestArea(aAreaBA1))
RestArea(aArea)
Return(cRet)

