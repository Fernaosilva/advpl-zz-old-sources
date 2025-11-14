#Include "protheus.ch"
#Include "TopConn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLCTP02   ºAutor  ³IP Saude            º Data ³  13/06/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Busca dinamica da conta, conforme configuracao flexivel    º±±
±±º          ³ no arquivos especificos B0H.                               º±±
±±º          ³ Conta débito, lancamento P21 - Despesa Prod.Médica         º±±
±±º          ³ Conta crébito, lancamento PA9 - Transit.Desp.Prod.Médica   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Contabilizacao ANS                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Este programa fara uma busca de conta conforme a string busca³
//³(cBusca) que será montada. Esta string ira variar conforme a ³
//³combinacao de informacoes que serao avaliadas.               ³
//³Os arquivos estao sempre posicionados no momento do          ³
//³lancamento, portanto somente sera posicionado o arquivo de   ³
//³combinacoes de contas.                                       ³
//³Roger Cangianeli.                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Function PLSCTP02(lLog,cAliasCab)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializa Parametros:                                            ³
//³MV_PLCT01 --> Classes de Procedimentos para Consultas            ³
//³MV_PLCT02 --> Classes de Procedimentos para Exames / Terapias    ³
//³MV_PLCT03 --> Classes de Procedimentos para Demais Despesas      ³
//³MV_PLCT04 --> Codigo do RDA para o SUS                           ³
//³MV_PLCT11 --> Classes de Procedimentos para HM                   ³
//³MV_PLCT14 --> Codigo do Tipo de Prestador existente p/Operadoras.³
//³MV_PLCT19 --> Codigo dos RDA's para desconsiderar Tipo Prestador.³
//³MV_PLCT20 --> Tipo de Prestador fixo nos RDAs param. MV_PLCT19. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cCtpl01 := GetNewPar('MV_PLCT01','000001')
Local cCtpl04 := GetNewPar('MV_PLCT04','SUS')
Local cCtpl11 := GetNewPar('MV_PLCT11','000004')
Local cCtpl14 := GetNewPar('MV_PLCT14','OPE/UNI')
Local cCtpl19 := GetNewPar('MV_PLCT19','')
Local cCtpl20 := GetNewPar('MV_PLCT20','PAT')

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializa as variaveis neste ambiente³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cRet, cBusca, aArea, cProc
Local cClasse    := ""
//Private cBauEst    := ""
Local cBauTipPre := ""
Local cBauCopCre := ""
Local cBauRecPro := ""
Local lAchou	:= .F.
Local cCodPla   := Space(4)
Local cPlano	:= ''

Default lLog		:= .F.
Default cAliasCab	:= 'BMS'

IF FUNNAME() == 'CTBA080'
	RETURN('1')
EndIf

aArea	:= GetArea()
aAreaBAU:= BAU->(GetArea())		// Alteracao em 07/12/06 pois perdeu posicionamento no BAU. Roger C.
aAreaBA1:= BA1->(GetArea())		// Alteracao em 30/07/07. Roger C.

// Indices para Posicionamento das Tabelas
BA1->(dbSetOrder(2))
BA3->(dbSetOrder(1))
BAU->(dbSetOrder(1))
B0H->(dbSetOrder(1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Incluida condição para contemplar lançamentos deb/crd, que não ³
//³tem como buscar o beneficiário.                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cAliasCab == 'BMS'
	cBusca	:= '1'
	cBauTipPre	:= BAU->BAU_TIPPRE
	cBauCopCre	:= BAU->BAU_COPCRE
	cBauRecPro	:= BAU->BAU_RECPRO
	
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³POSICIONAR USUARIO E/OU FAMILIA PARA BUSCAR BI3  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If BD7->BD7_OPEUSR+BD7->BD7_CODEMP+BD7->BD7_MATRIC+BD7->BD7_TIPREG <> BA1->BA1_CODINT+BA1->BA1_CODEMP+BA1->BA1_MATRIC+BA1->BA1_TIPREG
		BA1->(MsSeek(xFilial("BA1")+BD7->BD7_OPEUSR+BD7->BD7_CODEMP+BD7->BD7_MATRIC+BD7->BD7_TIPREG))
		cPlano	:= BA1->(BA1_CODPLA+BA1_VERSAO)
		cCodPla := BA1->BA1_CODPLA
		
		// Identifica se o plano esta no usuario ou na familia
		If Empty(cPlano)
			BA3->(MsSeek(xFilial("BA3")+BD7->BD7_OPEUSR+BD7->BD7_CODEMP+BD7->BD7_MATRIC))
			cPlano	:= BA3->(BA3_CODPLA+BA3_VERSAO)
			cCodPla := BA3->BA3_CODPLA
		EndIf
		
	Else
		If !Empty(BA1->BA1_CODPLA+BA1->BA1_VERSAO)
			cPlano	:= BA1->(BA1_CODPLA+BA1_VERSAO)
			cCodPla := BA1->BA1_CODPLA
		Else
			BA3->(MsSeek(xFilial("BA3")+BD7->BD7_OPEUSR+BD7->BD7_CODEMP+BD7->BD7_MATRIC))
			cPlano	:= BA3->(BA3_CODPLA+BA3_VERSAO)
			cCodPla := BA3->BA3_CODPLA
		EndIf
		
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³TIPO DO BENEFICIARIO                                                    ³
	//³Verifica conteudo do campo BI3_TPBEN ( Char(1) ), especifico que indica ³
	//³o tipo de beneficiario do contrato. As opcoes sao:                      ³
	//³1 - BE - Beneficiario Exposto                                           ³
	//³2 - ENB - Exposto Nao Beneficiario                                      ³
	//³3 - BNE - Beneficiario Nao Exposto                                      ³
	//³4 - PS - Prestacao de Servicos                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Select('TRBBI3') > 0
		TRBBI3->(dbCloseArea())
	EndIf
	cSqlBI3	:= "SELECT BI3_TPBEN FROM "+RetSqlName('BI3')+" WHERE BI3_FILIAL = '"
	cSqlBI3	+= xFilial('BI3')+"' AND BI3_CODINT = '"+PLSINTPAD()+"' AND "
	csqlBI3	+= "BI3_CODIGO = '"+cCodPla+"' AND BI3_VERSAO = '"+SUBS(cPlano, Len(cCodPla)+1 )
	cSqlBI3	+= "' AND D_E_L_E_T_ = ' ' "
	TcQuery cSqlBI3 New Alias 'TRBBI3'

	cBusca	:= TRBBI3->BI3_TPBEN
	TRBBI3->(dbCloseArea())
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄe
	//³Verifica se BAU esta posicionado e reposiciona, caso não esteja.³
	//³07/12/06 - Roger C.                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄe
	If BD7->BD7_CODRDA <> BAU->BAU_CODIGO
		If Select('TRBBAU') > 0
			TRBBAU->(dbCloseArea())
		EndIf
		cSqlTmp := "SELECT BAU_TIPPRE, BAU_COPCRE, BAU_RECPRO FROM "
		cSqlTmp += RetSqlName('BAU')+" WHERE BAU_FILIAL = '"
		cSqlTmp	+= xFilial('BAU')+"' AND BAU_CODIGO = '"+BD7->BD7_CODRDA
		cSqlTmp	+= "' AND D_E_L_E_T_ = ' ' "
		TcQuery cSqlTmp New Alias 'TRBBAU'
		
		cBauTipPre	:= TRBBAU->BAU_TIPPRE
		cBauCopCre	:= TRBBAU->BAU_COPCRE
		cBauRecPro	:= TRBBAU->BAU_RECPRO
		
		TRBBAU->(dbCloseArea())
		
    Else
		cBauTipPre	:= BAU->BAU_TIPPRE
		cBauCopCre	:= BAU->BAU_COPCRE
		cBauRecPro	:= BAU->BAU_RECPRO

	EndIf
	
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³CLASSE DO PROCEDIMENTO                             ³
//³Verifica a classe do procedimento da tabela padrao.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select('TRBBR8') > 0
	TRBBR8->(dbCloseArea())
EndIf
cSqlBR8	:= "SELECT BR8_CLASSE, BR8_TPPROC FROM "+RetSqlName('BR8')+" WHERE BR8_FILIAL = '"
cSqlBR8	+= xFilial('BR8')+"' AND BR8_CODPAD = '"+BD7->BD7_CODPAD+"' AND "
csqlBR8	+= "BR8_CODPSA = '"+BD7->BD7_CODPRO+"' AND D_E_L_E_T_ = ' ' "
TcQuery cSqlBR8 New Alias 'TRBBR8'

cClasse	:= TRBBR8->BR8_CLASSE
TRBBR8->(dbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³CLASSE DA RDA                                      ³
//³Assume a classe da RDA configurada em RDA Cadastro.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Inclusão de tratamento específico via parâmetro, para necessidade de clientes
If AllTrim( &(cAliasCab+'->'+cAliasCab+'_CODRDA') ) $ cCtpl19
	cBusca += cCtpl20
Else
	cBusca	+= cBauTipPre
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³TIPO DE PRESTADOR                                                          						³
//³Analisa o vinculo do prestador com a cooperativa e a classe do procedimento						³
//³executado. As opcoes sao:                                                  						³
//³0 - Nulo --> Para atendimento pelo SUS ou Exterior                         						³
//³1 - Proprio/Assalariado --> Para Funcionarios em atendimento a consultas   						³
//³2 - Cooperados --> Para Cooperados em atendimento a consultas              						³
//³3 - Nao Cooperados --> Para Nao Cooperados, qualquer atendimento           						³
//³4 - Rede Propria --> Para Cooperados, em atendimento a exames/terapias e demais despesas			³
//³5 - Rede Conveniada --> Para Credenciados, em atendimento a exames/terapias e demais despesas	³
//³6 - Intec ambio --> Atendimento em Intercambio                              						³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	// SUS e Exterior
	Case AllTrim(BAU->BAU_CODIGO) $ cCtpl04 .or. BAU->BAU_EST == 'EX'
		cBusca	+= '0'
		
		// Intercambio, NAO CONSIDERAR USUARIOS -> Minou, 27/03/06
	Case cBauTipPre $ cCtpl14
		cBusca	+= '6'
		
		// Funcionario e Consultas/Honorarios Medicos
	Case cBauCopCre $ '3' .and. AllTrim(cClasse) $ cCtpl01+'/'+cCtpl11
		cBusca	+= '1'
		
		// Cooperados e Consultas/Honorarios Medicos
	Case cBauCopCre $ '1' .and. AllTrim(cClasse) $ cCtpl01+'/'+cCtpl11
		cBusca	+= '2'
		
		// Funcionarios, Cooperados e Exames/Demais despesas
		// Permitido todas as classes a partir de 19/02/08, por serem classificados na mesma conta
		// 04/09/12 - Verifica se a rda eh credenciada e recurso próprio
	Case cBauCopCre $ '1/3' .or. (cBauCopCre $ '2' .and. cBauRecPro == '1') //.and. AllTrim(cClasse) $ cCtpl02+'/'+cCtpl03
		cBusca	+= '4'
		
		// Credenciados e Exames/Demais despesas
		// Permitido todas as classes a partir de 24/10/07, por ser classificados da mesma forma.
	Case cBauCopCre $ '2' //.and. AllTrim(cClasse) $ cCtpl01+'/'+cCtpl02+'/'+cCtpl03
		cBusca	+= '5'
		
		// Nao Cooperados - Todas as classes...
	Case cBauCopCre $ '4'
		cBusca	+= '3'
		
		// Outras opcoes
	OtherWise
		cBusca	+= ' '
		
EndCase

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ(
//³Tratamento ao Grupo de Operadoras.                        ³
//³Valido somente para Tipo de Beneficiario igual a          ³
//³Exposto Nao Beneficiario (2) ou Prestacao de Servicos (4).³
//³RC - 06/08/07                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ(
If Subs(cBusca,1,1) $ '2/4'			// Tipo do Beneficiario

	If Select('TRBBA0') > 0
		TRBBA0->(dbCloseArea())
	EndIf
	cSqlBA0	:= "SELECT BA0_GRUOPE FROM "+RetSqlName('BA0')+" WHERE BA0_FILIAL = '"
	cSqlBA0	+= xFilial('BA0')+"' AND BA0_CODIDE = '"+SUBS(BA1->BA1_OPEORI,1,1)+"' AND "
	csqlBA0	+= "BA0_CODINT = '"+SUBS(BA1->BA1_OPEORI,2,3)+"' AND D_E_L_E_T_ = ' ' "
	TcQuery cSqlBA0 New Alias 'TRBBA0'
	
	cGruOpe	:= TRBBA0->BA0_GRUOPE
	TRBBA0->(dbCloseArea())
	
	// Procura combinacao com Grupo de Operadora
	If B0H->(DBSeek(xFilial('B0H')+cBusca+cCodPla+cGruOpe, .F.))
		cRet   := If(Empty(B0H->B0H_CONTA), 'C->'+cBusca, B0H->B0H_CONTA)
		lAchou := .T.
	ElseIf B0H->(DBSeek(xFilial('B0H')+cBusca+Space(4)+cGruOpe, .F.))
		cRet   := If(Empty(B0H->B0H_CONTA), 'C->'+cBusca, B0H->B0H_CONTA)
		lAchou := .T.
	EndIf
EndIf

// Se não achou, procura combinacao sem Grupo de Operadora
If !lAchou
	If B0H->(DBSeek(xFilial('B0H')+cBusca+cCodPla, .F.))
		cRet := IIf(Empty(B0H->B0H_CONTA), 'C->'+cBusca, B0H->B0H_CONTA)
	ElseIf B0H->(DBSeek(xFilial('B0H')+cBusca+Space(4), .F.))
		cRet := IIf(Empty(B0H->B0H_CONTA), 'C->'+cBusca, B0H->B0H_CONTA)
	Else
		// Se for operadora, despreza o tipo de cooperado e tenta achar a conta novamente
		If Subs(cBusca,2,3) $ cCtpl14
			If B0H->(dbSeek(xFilial('B0H')+Subs(cBusca,1,4),.F.))
				cRet	:= IIf(Empty(B0H->B0H_CONTA), 'C->'+cBusca, B0H->B0H_CONTA )
			Else
				If ' ' $ cBusca
					cRet	:= 'L->'+cBusca
				Else
					cRet	:= 'N->'+cBusca
				EndIf
			EndIf
		Else
			If ' ' $ cBusca
				cRet	:= 'L->'+cBusca
			Else
				cRet	:= 'N->'+cBusca
			EndIf
		EndIf
	EndIf
EndIf

// Grava em memoria o procedimento
cProc	:= BD7->BD7_CODPAD+'/'+BD7->BD7_CODPRO

// Aciona gravacao de Log
cLog	:= 'Chave:'+cBusca+'|Conta:'+cRet
If cAliasCab $ 'BD5/BE4'
	If cAliasCab == 'BD5'
		cLog	+= '|Imp:'+BD5->BD5_NUMIMP+'|LDP:'+BD5->BD5_CODLDP+'|PEG:'+BD5->BD5_CODPEG+'|Guia:'+BD5->BD5_NUMERO+"|Proc:"+cProc+"|Comp:"+BD5->BD5_MESPAG+"/"+BD5->BD5_ANOPAG
	Else
		cLog	+= '|Int:'+BE4->BE4_NUMINT+'|LDP:'+BE4->BE4_CODLDP+'|PEG:'+BE4->BE4_CODPEG+'|Guia:'+BE4->BE4_NUMERO+"|Proc:"+cProc+"|Comp:"+BE4->BE4_MESPAG+"/"+BE4->BE4_ANOPAG
	EndIf
Else			// SE VIER DO P22 (BMS)
	cLog	+= '|Imp:'+BD7->BD7_NUMIMP+'|LDP:'+BD7->BD7_CODLDP+'|PEG:'+BD7->BD7_CODPEG+'|Guia:'+BD7->BD7_NUMERO+"|Proc:"+cProc+"|Comp:"+BD7->BD7_MESPAG+"/"+BD7->BD7_ANOPAG
EndIf
cLog	+= '|Classe Proc.:|'+IIf( Empty(cClasse), 'Em branco', cClasse )

// Adicao dos campos Valor, Codigo Novo e Antigo do Usuario, Plano, Grupo Empresa, Contrato e Subcontrato
// conforme solicitacao de Minou em 27/03/06 - Roger / Raquel

cLog1	:= '|Valor:|'+ Stuff( StrZero(BD7->BD7_VLRPAG,14,2), AT('.',StrZero(BD7->BD7_VLRPAG,14,2)), 1, ',' )
cLog1	+= '|Matric:'+BD7->BD7_OPEUSR+BD7->BD7_CODEMP+BD7->BD7_MATRIC+BD7->BD7_TIPREG
cLog1	+= '|Cod.Plano:'+cPlano
cLog1	+= '|Cod.RDA:'+BD7->BD7_CODRDA
cLog1	+= '|Centro de Custo:'+IIF(BA3->BA3_TIPOUS=="1",BI3->BI3_CC,(IIF(EMPTY(BT6->BT6_CC),BI3->BI3_CC,BT6->BT6_CC)))

// Identifica tipo de log conforme origem

If cAliasCab $ 'BD5/BE4'
	cTpLog	:= 'CRD/EVT'
Else				// se vier do P21-P22-P23 (BMS)
	cTpLog	:= 'DEB/PRD'
EndIf

// Aciona gravacao de Log

If Subs(cRet,1,1) $ 'CLN'
	If Subs(cRet,1,1) $ 'C'
		cLog1	+= '|Falta Conta para Combinacao'
	ElseIf Subs(cRet,1,1) $ 'N'
		cLog1	+= '|Falta Combinacao'
	Else
		cLog1	+= '|Combinacao Invalida'
	EndIf
	
	// Grava log de registro com problema
	PlGrvLog(cLog+cLog1,cTpLog)
	
ElseIf lLog
	// Grava registro ok
	PlGrvLgB(cLog+cLog1,cTpLog)
	
EndIf

RestArea(aAreaBA1)		// Alteracao em 07/12/06
RestArea(aAreaBAU)		// Alteracao em 07/12/06 pois perdeu posicionamento no BAU. Roger C.
RestArea(aArea)
Return(cRet)
