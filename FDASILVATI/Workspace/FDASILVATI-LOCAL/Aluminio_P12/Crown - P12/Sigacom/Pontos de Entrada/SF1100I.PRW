#include "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³SF1100I   ³AUTOR: ³                       ³DATA: ³               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Ponto de Entrada utilizado apos a geracao da nf.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ SigaCom                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.            ³±±    
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³Chamado³  Motivo da Alteracao                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marion      ³26/01/06³       ³Tratamento de custos de nf de importacao      ³±±
±±³Marion      ³21/02/06³       ³ Tratamento de custo para notas de importacao ³±±
±±³            ³        ³       ³ mudanca de TES confome orientacao de Raquel  ³±±
±±³            ³        ³       ³e Simone                                      ³±±
±±³Marion      ³03/02/06³       ³ Tratamento Selo Nf Entrada CEA               ³±±
±±³Marion      ³09/03/06³       ³ Tratamento da Tes 183 (importacao)           ³±±
±±³Felipe      ³10/03/06³       ³ Tratamento para gerar OP automatica 012      ³±±
±±³			   ³	    ³       ³ atraves do campo F4_CRWGEOP e nao mais pelo  ³±±
±±³			   ³		³       ³ parametro MV_CRWTESU.   			    	   ³±±
±±³Marion      ³03/04/06³       ³ Tratamento das Mensagens NF CEA              ³±±
±±³Felipe	   ³10/05/06³       ³ Caso tenha NF original eo produto nao contro-³±±
±±³			   ³	    ³       ³ localizacao ira baixar o local no SB6        ³±±
±±³Felipe	   ³10/05/06³       ³ Caso o valor do custo seja 0 em produtos que ³±±
±±³      	   ³        ³       ³ nao controlam localizacao ele faz uma mov.nao³±±
±±³      	   ³        ³       ³ valorizada                                   ³±±
±±³Felipe	   ³05/06/06³       ³ Pesquisa no SB6 utilizando o codigo ret e nao³±±
±±³        	   ³        ³       ³ o codigo digitado na NF                      ³±±
±±³Felipe	   ³17/07/06³       ³ Cria variavel para atuazliar DB_X_ORI, pq o  ³±±
±±³        	   ³        ³       ³ esta menor. Char 13, onde deveria ser char 15³±±
±±³Felipe	   ³02/08/06³       ³ Mostra erro caso a rotina automatica retorne ³±±
±±³        	   ³        ³       ³ erro                                         ³±±
±±³Katia (JMJ) ³08/12/06³       ³ Ajuste para gravar a data da emissao da nota ³±±
±±³        	   ³        ³       ³ no sd3                                       ³±±
±±³Katia (JMJ) ³13/12/06³       ³ Ajuste para digitar mensagens da nota.       ³±±
±±³        	   ³        ³       ³                                              ³±±
±±³Alberto     ³14/06/07³       ³ Aproveitamento de etiqueta de Manaus/Cabreuva³±±
±±³        	   ³        ³       ³ na digitacao da nf da Distribuidora          ³±±
±±³Marion      ³17/07/07³       ³ Projeto CEMA                                 ³±±
±±³Alberto     ³30/08/07³       ³ Correcao do tratamento da empresa (CEMA).    ³±±
±±³Alberto     ³30/08/07³       ³ Nao gravar o valor do IPI para nota de       ³±±
±±³        	   ³        ³       ³ importacao.                                  ³±±
±±³Luiz Cesar  ³14/04/08³       ³ Projeto WORKFLOW                             ³±±
±±³Luiz Cesar  ³07/06/08³       ³ Projeto DEPOSITO FECHADO                     ³±±
±±³Luiz Cesar  ³10/06/08³       ³ Correcao de saida do Ponto de Entrada        ³±±
±±³Katia Bugov ³23/06/08³       ³ Correcao para gravar ddatabase na geracao    ³±±
±±³            ³        ³       ³ da requisicao de produto com localizacao.    ³±±
±±³Luiz Cesar  ³14/04/08³       ³ Verificacao de Envio de E-mail               ³±±
±±³Luiz Cesar  ³11/07/08³       ³ Correcao envio de e-mail                     ³±±
±±³Marion      ³07/10/08³       ³ PesoL,PesoB,Volume Nf Importacao Aruma       ³±±
±±³Luiz Cesar  ³28/01/09³       ³ Desconsiderar comentario RCOMW10             ³±±
±±³Alberto     ³17/04/09³       ³ Incluida digitacao dos campos pesobruto,     ³±±
±±³        	   ³        ³       ³ peso liquido e volume para todas as empresas ³±±
±±³        	   ³        ³       ³ em funcao da geracao da nf-e. Antes estava   ³±±
±±³        	   ³        ³       ³ solicitando apenas para ARUMA.               ³±±
±±³Alberto     ³22/07/09³       ³ Projeto req.mat.auxiliar via ACD             ³±±
±±³            ³        ³       ³ Incluido tratamento para efetuar transf.     ³±±
±±³        	   ³        ³       ³ automatica das folhas de aluminio para os    ³±±
±±³        	   ³        ³       ³ codigos origem no parametro CE_CODORI1       ³±±
±±³        	   ³        ³       ³ codigo destino no parametro CE_CODDES1       ³±±
±±³Alberto     ³26/10/09³       ³ Efetua enderecamento no endereco 0500 apenas ³±±
±±³            ³        ³       ³ se o TES atualizar estoque.(projeto on site  ³±±
±±³        	   ³        ³       ³ Jaguariuna)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³22/12/09³       ³ Ponto de entrada criado para o projeto de    ³±±
±±³            ³        ³       ³ integracao EIC X FIN X CONT.                 ³±±
±±³            ³        ³       ³ A primeira nota de importacao gerada         ³±±
±±³            ³        ³       ³ automatimente pelo EIC eh gravada no almox.  ³±±
±±³            ³        ³       ³ de estoque em transito. A segunda nota       ³±±
±±³            ³        ³       ³ incluida manualmente qdo o produto chega ao  ³±±
±±³            ³        ³       ³ estabelecimento,deve requisitar atraves de   ³±±
±±³            ³        ³       ³ mov.interna automatica no SD3 a qtde de      ³±±
±±³            ³        ³       ³ entrada da nota no almox.em transito.        ³±±
±±³            ³        ³       ³ Esse ponto de entrada devera alterar tambem  ³±±
±±³            ³        ³       ³ o tipo do titulos (E2_TIPO) de PR(provisorio)³±±
±±³            ³        ³       ³ para IN2(Invoice) dos titulos de INVOICE,    ³±±
±±³            ³        ³       ³ FRETE e SEGURO gerados pelo EIC.             ³±±
±±³Cristiane   ³18/05/10³       ³ Inclui os parametros CE_CodOri4 e CE_CodDes4 ³±±
±±³Katia Cilene³12/04/10³       ³ Geracao do titulo TSA para notas de entrada  ³±±
±±³            ³        ³       ³ que nao sao notas de complementos.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar  ³31/08/10³       ³ Projeto PIA                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³05/04/11³       ³ Correcao do almox.de retonro do material de  ³±±
±±³            ³        ³       ³de embalagem qdo o cliente for operador       ³±±
±±³            ³        ³       ³logistico.Ajustes no projeto PIA              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³05/04/11³       ³ Correcao na chamado do ExecAuto(mata240)     ³±±
±±³            ³        ³       ³para ser executado quando  a chamada do progr.³±±
±±³            ³        ³       ³for efetuada atraves de um JOB.Projeto PIA    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³18/11/11³       ³ Chamado 229389: Na baixa do almoxarifado do  ³±±
±±³            ³        ³       ³armazem externo (KMC) ou deposito fechado     ³±±
±±³            ³        ³       ³passa a utilizar um TM valorizado com o mesmo ³±±
±±³            ³        ³       ³custo da NF de retorno 					   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³25/02/12³       ³ Chamado 237969 - Inclusão de funcionalidade  ³±±
±±³            ³        ³       ³de digitacao chave da NFe                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto(MRC)³27/03/12³       ³ Chamado 240821 - Inclusão do fonte MATA116   ³±±
±±³            ³        ³       ³no tratamento para digitacao da chave da NFe  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³18/04/12³242190 ³ - Na baixa do almoxarifado do                ³±±
±±³            ³        ³       ³armazem externo (nesse chamado especifico Ma- ³±±
±±³            ³        ³       ³naus) passa a utilizar um TM valorizado com o ³±±
±±³            ³        ³       ³mesmo custo da NF de retorno			       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto(MRC)³03/05/12³242552 ³ Inclusão de validacao da                     ³±±
±±³            ³        ³       ³chave da nf-e digitada.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto(MRC)³09/05/12³243507 ³ Nao validar o cnpj na chave                  ³±±
±±³            ³        ³       ³da nf-e se a nota nao gerar livro fiscal      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cristiane   ³13/03/13³262782 ³Criei o Parametro _nValDesc para valor descon-³±±
±±³            ³        ³       ³to da NFE para o programa AluFin21 - TSA      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto     ³18/04/13³259585 ³ Chamado 259585 - Inibir o preenchimento da   ³±±
±±³            ³        ³       ³chave da nf-e,quando o campo F1_CHVNFE  jah   ³±±
±±³            ³        ³       ³estiver preenchido atraves do recebimento do  ³±±
±±³            ³        ³       ³xml efetuado pelo Totvs Colaboracao.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alberto    ³07/05/13³264820 ³ Projeto melhorias PIA- retirar o controle de ³±±
±±³            ³        ³       ³terceiros para o PIA                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³07/07/13³275364 ³ PROJETO A009/13 SEA                          ³±±
±±³            ³		³       ³- Envia WF ao solicitante e comprador infor-  ³±±
±±³            ³		³       ³ mando a entrada da NF     				   ³±±
±±³            ³        ³       ³- Envia WF ao solicitante e comprador para    ³±±
±±³            ³		³       ³ solucionar a divergencia     				   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³09/09/13³279428 ³Verifica parametro p/ enviar emails de aviso a³±±
±±³            ³		³       ³solicitante, comprador e aprovador			   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³16/04/14³294730 ³ Tratamento do custo em dolar                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alberto(MRC)³02/10/14³279402 ³Chamado 279402 -Projeto SIGAGFE-Incluido tra- ³±±
±±³            ³		³       ³tamento para divergencia GFE.    			   ³±±
±±³            ³		³       ³Gravar tambem a chave da nf-e no documeto de  ³±±
±±³            ³		³       ³carga, qdo ela  for preenchida manualmente.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³02/10/15³332352 ³Nao gerar divergencia se titulo entrar vencido³±±
±±³            ³		³       ³pelo GFE e sim jogar para proxima janela      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³08/10/15³ 332611³vincula TSA a nota correta                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³23/10/15³ 333838³Gera titulo TSA por outro ponto de entrada    ³±±
±±³            ³		³       ³por esse a contabilizacao on-line nao acontece³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³23/12/15³ 337966³ tratamento quando cair no mes 12 jogar para  ³±±
±±³            ³		³       ³ proximo ano                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Alex Borges ³28/12/15³ 337018³Implementação da 2ª classificacao de NF com   ³±±
±±³            ³		³       ³formulario próprio, ref. as mensagens da NF.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³14/01/16³ 337966³ tratamento para no mes 01 ao 09              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³25/02/16³ 342120³ retirada da melhoria implamentada pelo       ³±±
±±³            ³		³       ³ chamado: 337018                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima³06/07/16³ 350681³ Inclusao das novas filiais Cema Estancia e   ³±±
±±³            ³		³       ³ Teresina.                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Alex Borges ³20/02/18³ 362811³ Protheus 12. Mudança de Indice na tabela SDA ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function SF1100I()

//Felipe(MRC) - 09/09/13 - Parametro que definem se ira enviar emails de aviso a solicitante, comprador e aprovador
Local _lEnvSoli := GetNewPar("CE_PARWF03",.T.)
Local _lEnvComp := GetNewPar("CE_PARWF04",.T.)
Local _lEnvApro := GetNewPar("CE_PARWF05",.T.)

//Felipe (MRC) - 27/02/12 - Novas variaveis para digitacao da chave da NFe
Private _cChvNFe := Criavar("F1_CHVNFE",.T.)
Private _lChvOk  := .T.
Private _aSZDAnt := SZD->(GetArea())

*-------------------------------------------------------------------------*
*  Alterado por Luiz Cesar - 10/06/2008 - Projeto Deposito Fechado
*-------------------------------------------------------------------------*
IF alltrim(Funname())="ALUFAT24" .OR. alltrim(Funname())="ALUFAT25" .OR. alltrim(Funname())="ALUFAT26" .OR. alltrim(Funname())="ALUFAT27" .OR. alltrim(Funname())="ALUFAT28"  .OR. alltrim(Funname())="ALUFAT29"
	Return
Endif

*-------------------------------------------------------------------------*
* Alberto- 22/12/2009 - Projeto EIC X FIN X CONT
*-------------------------------------------------------------------------*
_lAlteraEIC:=.F.
_cProcEIC  :=" "
*-------------------------------------------------------------------------*
*-------------------------------------------------------------------------*
* Katia- 30/06/2010 - Projeto TSA
*-------------------------------------------------------------------------*
_cTPTSA    := GetMv("CE_TPTSA")
*-------------------------------------------------------------------------*
*-------------------------------------------------------------------------*
*  Alterado por Luiz Cesar - 14/04/2008 - Projeto Workflow
*-------------------------------------------------------------------------*
_cVem:="N"
If SF1->F1_ENVWF<>'S'
	_aOldArea=GetArea()
	
	// Luiz Cesar - 28/01/2009 - Desconsiderado comentario
	U_RCOMW10(_cVem)
	
	RestArea(_aOldArea)
Endif

*-------------------------------------------------------------------------*
*  Alterado por Marion - 03/02/2006 - Tratamento de Selo Fiscal e Mensagens - CEA *
*-------------------------------------------------------------------------*
SetPrvt("_CSERSELO,_NSELO")
*-------------------------------------------------------------------------*

nArea  := Select()
nIndex := IndexOrd()
nRecno := Recno()

*-------------------------------------------------------------------------*
*  Alterado por Marion - 03/02/2006 - Tratamento de Selo Fiscal e Mensagens - CEA *
*-------------------------------------------------------------------------*
If cFormul == 'S' // Alex Borges - 28/12/2015 - Chamado 337018  // Ricardo Lima - 25/02/16
//If cFormul == 'S' .AND. !l103Class  .AND. cTipo <> 'N'// Apresenta a tela caso não for classificação  // Ricardo Lima - 25/02/16
	*-------------------------------------------*
	*  Alterado por Marion - 17/07/07 - Projeto CEMA *
	*-------------------------------------------*
	//If SM0->M0_CODIGO+SM0->M0_CODFIL $ "3301"
	If SM0->M0_CODIGO+SM0->M0_CODFIL $ "0101"
		*-------------------------------------------*
		*-------------------------------------------------------------------------*
		*  Alterado por Marion - 03/04/2006 - Tratamento de Selo Fiscal e Mensagens - CEA *
		*-------------------------------------------------------------------------*
		_cMsg1   := CriaVar("F1_A_MEN01")
		_cMsg2   := CriaVar("F1_A_MEN02")
		_cMsg3   := CriaVar("F1_A_MEN03")
		_nPesoL  := CriaVar("F1_PESOL")
		_nPesoB  := CriaVar("F1_A_PESOB")
		_nVolume := CriaVar("F1_A_VOLUM")
		*-------------------------------------------------------------------------*
		_cSerSelo := GetMV("MV_SERSELO")
		_nSelo    := GetMV("MV_SELOS")
		@ 150,10 to 250,280 DIALOG JanelaNF TITLE "Selo Fiscal"
		@ 012,010 SAY "Serie do Selo      "
		@ 022,010 SAY "No.do proximo Selo "
		@ 012,070 GET _cSerSelo
		@ 022,070 GET _nSelo
		@ 32,100 BMPBUTTON TYPE 1 ACTION Close(JanelaNF)
		ACTIVATE DIALOG JanelaNF CENTERED
		_ca := GetMV("MV_SELOS")
		dbSelectArea("SX6")
		RecLock("SX6",.f.)
		X6_CONTEUDO := _nSelo
		MsUnlock()
		_ca := GetMV("MV_SERSELO")
		dbSelectArea("SX6")
		RecLock("SX6",.f.)
		X6_CONTEUDO := _cSerSelo
		MsUnlock()
		
		@ 150,10 to 350,280 DIALOG JanelaNF TITLE "Mensagens"
		
		@ 012,010 SAY "MSG 1   "
		@ 022,010 SAY "MSG 2   "
		@ 032,010 SAY "MSG 3   "
		@ 042,010 SAY "P.Bruto "
		@ 052,010 SAY "P.Liq.  "
		@ 062,010 SAY "Volumes "
		@ 012,060 GET _cMsg1   Picture "@S40"
		@ 022,060 GET _cMsg2   Picture "@S40"
		@ 032,060 GET _cMsg3   Picture "@S40"
		@ 042,060 GET _nPesoB  Picture "@E 999,999.99"
		@ 052,060 GET _nPesoL  Picture "@E 999,999.99"
		@ 062,060 GET _nVolume Picture "@E 999,999.99"
		
		@ 92,070 BMPBUTTON TYPE 1 ACTION Run_Msg()
		@ 92,100 BMPBUTTON TYPE 2 ACTION Close(JanelaNF)
		ACTIVATE DIALOG JanelaNF CENTERED
		
		*--------------------------------*
		* Incluido por Marion em 07/10/2008 *
		*--------------------------------*
	ElseIf ( SM0->M0_CODIGO+SM0->M0_CODFIL $ "0301" .OR. SM0->M0_CODIGO+SM0->M0_CODFIL $ "0105" ) .and. SF1->F1_HAWB <> ' ' // Ricardo Lima - 06/07/16
		_cMsg1   := CriaVar("F1_A_MEN01")
		_cMsg2   := CriaVar("F1_A_MEN02")
		_cMsg3   := CriaVar("F1_A_MEN03")
		_nPesoL  := CriaVar("F1_PESOL")
		_nPesoB  := CriaVar("F1_A_PESOB")
		_nVolume := CriaVar("F1_A_VOLUM")
		
		
		@ 150,10 to 350,280 DIALOG JanelaNF TITLE "Mensagens"
		@ 012,010 SAY "MSG 1   "
		@ 022,010 SAY "MSG 2   "
		@ 032,010 SAY "MSG 3   "
		@ 042,010 SAY "P.Bruto "
		@ 052,010 SAY "P.Liq.  "
		@ 062,010 SAY "Volumes "
		@ 012,060 GET _cMsg1   Picture "@S40"
		@ 022,060 GET _cMsg2   Picture "@S40"
		@ 032,060 GET _cMsg3   Picture "@S40"
		@ 042,060 GET _nPesoB  Picture "@E 999,999.99"
		@ 052,060 GET _nPesoL  Picture "@E 999,999.99"
		@ 062,060 GET _nVolume Picture "@E 999,999.99"
		@ 91,070 BMPBUTTON TYPE 1 ACTION Run_Msg()
		@ 91,100 BMPBUTTON TYPE 2 ACTION Close(JanelaNF)
		ACTIVATE DIALOG JanelaNF CENTERED
		*--------------------------------*
	Else
		*------------------------------------------------------------------------------*
		*  Alterado por Katia (JMJ) - 13/12/2006 - Tratamento de mensagens para Cabreuva        *
		*------------------------------------------------------------------------------*
		_cMsg1   := CriaVar("F1_MENNOTA")
		_cMsg2   := CriaVar("F1_MENNOT2")
		_cMsg3   := CriaVar("F1_MENNOT3")
		*-------------------------------------------------------------------------*
		*-----------------------*
		* Alberto - 17/04/09    *
		*-----------------------*
		_nPesoL  := CriaVar("F1_PESOL")
		_nPesoB  := CriaVar("F1_A_PESOB")
		_nVolume := CriaVar("F1_A_VOLUM")
		*-----------------------*
		
		@ 150,10 to 350,280 DIALOG JanelaNF TITLE "Mensagens"
		
		@ 012,010 SAY "MSG 1   "
		@ 022,010 SAY "MSG 2   "
		@ 032,010 SAY "MSG 3   "
		
		*-----------------------*
		* Alberto - 17/04/09    *
		*-----------------------*
		@ 042,010 SAY "P.Bruto "
		@ 052,010 SAY "P.Liq.  "
		@ 062,010 SAY "Volumes "
		*-----------------------*
		
		@ 012,060 GET _cMsg1   Picture "@S40"
		@ 022,060 GET _cMsg2   Picture "@S40"
		@ 032,060 GET _cMsg3   Picture "@S40"
		
		*-----------------------*
		* Alberto - 17/04/09    *
		*-----------------------*
		@ 042,060 GET _nPesoB  Picture "@E 999,999.99"
		@ 052,060 GET _nPesoL  Picture "@E 999,999.99"
		@ 062,060 GET _nVolume Picture "@E 999,999.99"
		*-----------------------*
		
		@ 72,070 BMPBUTTON TYPE 1 ACTION Run_Msg()
		@ 72,100 BMPBUTTON TYPE 2 ACTION Close(JanelaNF)
		ACTIVATE DIALOG JanelaNF CENTERED
		
		
	Endif

//Felipe (MRC) - 27/02/12 - Funcionalidade para digitacao da chave da NFe
Else
    //Alberto - 27/03/12- Inclusao do fonte MATA116 (NF CONHECIMENTO FRETE)	
	If Alltrim(FUNNAME()) $ "MATA103/MATA116" .AND. ( Alltrim(SF1->F1_ESPECIE) == "SPED" .OR. Alltrim(SF1->F1_ESPECIE) == "CTE" )

        //Alberto - 18/04/13- Se o campo F1_CHVNFE estiver preenchido nao precisa preencher novamente a chave
        If empty(SF1->F1_CHVNFE)
	        //Alberto - 09/05/12- Se a nota fiscal nao gerar livro fiscal nao precisa preencher a chave
		    //Localiza TES para identificar se gera livro fiscal
			_cTes     := GetAdvFVal("SD1","D1_TES",XFILIAL("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA,1,"")     
			_cFiscal  := GetAdvFVal("SF4","F4_LFICM",XFILIAL("SF4")+_cTES,1,"")     
    	    If _cFiscal <> "N" .and. _cFiscal <> " "
	    
				//A tela sempre eh aberta enquanto nao for informado uma chave valida
				While .T.
					_lRetorno := WndChv()
					If _lRetorno
						Exit
					EndIf
				End
		
				//Grava a Chave da NFe
				SF1->(Reclock("SF1",.F.))
				SF1->F1_CHVNFE := _cChvNFe
				SF1->(MsUnlock())
                //Alberto - 02/10/14- projeto GFE- Gravar a chave da nota no documento de carga
                _lIntGfe:=GetMv("MV_INTGFE") 
                _cCodEmit:= " "
   				IF _lIntGfe
					GU3->(dbOrderNickName("CODERP"))
					If  GU3->(DbSeek(xFilial("GU3")+SF1->F1_FORNECE+SF1->F1_LOJA))
						While ! GU3->(Eof()) .AND. GU3->GU3_CDERP+GU3->GU3_CDCERP =SF1->F1_FORNECE+SF1->F1_LOJA
							If GU3->GU3_FORN = '1'
								_cCodEmit:=GU3->GU3_CDEMIT
							Endif
							GU3->(DbSkip())
						End
					EndIf
	                Dbselectarea("GW1")
    	            Dbsetorder(13)
        	        Dbseek(xfilial("GW1")+_cCodEmit+SF1->F1_SERIE+SF1->F1_DOC)
            	    If found()
						GW1->(Reclock("GW1",.F.))
						GW1->GW1_DANFE := _cChvNFe
						GW1->(MsUnlock())
    	            Endif                                      
    	        Endif
			Endif
		Endif

	Endif
		
EndIf

DBSelectArea("SE2")

nValNF := 0

If E2_Num == SF1->F1_Doc
	nValNF := E2_Valor
	_nValINS := E2_INSS  // Pega o INSS - Carlos 23/09/99
	If RecLock("SF1",.f.)
		SF1->F1_CCTOT := nValNF
		SF1->F1_VALINSS :=_nValINS // Grava o INSS - Carlos 23/09/99
		MsUnlock()
	EndIf

	//Alberto - 02/10/14- projeto GFE -Gerar divergencia para titulo vencido
	//Felipe  - 02/10/15 - Chamado 332352 - Nao gerar divergencia se titulo entrar vencido pelo GFE e sim jogar para proxima janela (dia 2 ou 15)
    If funname()$ "GFEA065/GFEA066/GFEA118"
		
		_nQtdDia := GETMV("CE_QTDVENC")
		_cProxDiaVenc := ""
		_dProxDiaVenc := dDatabase + _nQtdDia
		If SE2->E2_VENCREA <= _dProxDiaVenc
			
			If Day(_dProxDiaVenc) >= 3 .AND. Day(_dProxDiaVenc) < 15
				_cProxDiaVenc := DtoS(_dProxDiaVenc)
				_dProxDiaVenc := StoD( Substr(_cProxDiaVenc,1,4) + Substr(_cProxDiaVenc,5,2) + "15" )
			ElseIf Day(_dProxDiaVenc) > 15
				_cProxDiaVenc := DtoS(_dProxDiaVenc)
				_dProxDiaVenc := StoD( iif( val(Substr(_cProxDiaVenc,5,2))+ 1 = 13 , alltrim(str(val(Substr(_cProxDiaVenc,1,4))+ 1)) + Alltrim("01") , Substr(_cProxDiaVenc,1,4) + Alltrim(Strzero(val(Substr(_cProxDiaVenc,5,2))+1,2)) ) + "02" ) // RICARDO LIMA - 23/12/15  // RICARDO LIMA - 14/01/16
			ElseIf Day(_dProxDiaVenc) < 2
				_cProxDiaVenc := DtoS(_dProxDiaVenc)
				_dProxDiaVenc := StoD( Substr(_cProxDiaVenc,1,4) + Substr(_cProxDiaVenc,5,2) + "02" )
			EndIf

			//Altera a data de vencimento do título
			_aSE2Alt := {	{"E2_FILIAL" 	,xFilial("SE2")  	,Nil},;
							{"E2_PREFIXO" 	,SE2->E2_PREFIXO	,Nil},;
							{"E2_NUM"	  	,SE2->E2_NUM 		,Nil},; 
			           		{"E2_PARCELA" 	,SE2->E2_PARCELA   	,Nil},;
			           		{"E2_TIPO"	  	,SE2->E2_TIPO      	,Nil},;
			           		{"E2_FORNECE" 	,SE2->E2_FORNECE	,Nil},;
			           		{"E2_LOJA"	  	,SE2->E2_LOJA      	,Nil},;
			           		{"E2_VENCTO"	,_dProxDiaVenc   	,Nil}}
						
			MSExecAuto({|x,y,z| Fina050(x,y,z)},_aSE2Alt,,4) //Alteração

		EndIf

    Endif
EndIf

dbSelectArea(Alias(nArea))
dbSetOrder(nIndex)
Go nRecno

_xAlias  := GetArea()
_cNunNf  := SF1->F1_DOC
_cSerNf  := SF1->F1_SERIE
_cClien  := SF1->F1_FORNECE
_cLoja   := SF1->F1_LOJA
_cTesD1  := ""
_cPoder  := ""
_cCliDep := ""
_cAlmox  := ""
_cUsuar  := substr(cUsuario,7,15)
_cCustB2 := 0
_nQuant  := 0
_cQtdD1t := 0
_cEmisD1 := ctod('  /  /  ')
_numOP   := GetSX8Num("SC2","C2_NUM")
aMata650 := {}
*
*-----------------------------------*
* Alberto - 22/07/09 -                  *
* Projeto req.autom.mat.auxiliar        *
*-----------------------------------*
_cDoc := space(6)
*-----------------------------------*

// Programa nao utiliza lotes
IF SB1->B1_RASTRO $ "L/S"
	ALERT("Produto com rastro, não sera feita rotina de transferencia para armazem de terceiros")
	return
Endif

*-------------------------------------------*
*  Alterado por Marion - 17/07/07 - Projeto CEMA *
*-------------------------------------------*
//IF SM0->M0_CODFIL <> "01"
*--------------------------------------------------------------------------*
*  Alterado por Alberto- 30/08/07 - Projeto CEMA Rejeitar apenas quando for Aracaju *
*--------------------------------------------------------------------------*
//IF SM0->M0_CODIGO+SM0->M0_CODFIL <> "0102"
IF SM0->M0_CODIGO+SM0->M0_CODFIL == "0103"
	*-------------------------------------------*
	//ALERT("Apenas para a filial 01 - Cabreuva")
	return
Endif

//Felipe - 07/07/13 - Envia WF
If Alltrim(Upper(FunName())) != "MATA116" .AND. SF1->F1_TIPO == "N"
	
	//Felipe - 07/07/13 - Envia WF ao solicitante e comprador informando a entrada da NF
	If _lEnvSoli .OR. _lEnvComp
		U_ALUCOM47(1,_lEnvSoli,_lEnvComp) //Felipe Geraldo - 09/09/13 - Passa parametros se envia email aos solicitantes e compradores
	EndIf
	
	//Felipe - 07/07/13 - Envia WF ao solicitante e comprador para solucionar a divergencia
	dbSelectArea("SZD")
	dbSetOrder(2)
	If dbSeek( xFilial("SZD") + _cNunNf + _cSerNf + _cClien + _cLoja )
		While SZD->(!Eof()) .AND. SZD->ZD_FILIAL + SZD->ZD_FORNECE + SZD->ZD_LOJA + SZD->ZD_SERIE + SZD->ZD_NUM == xFilial("SZD") + _cClien + _cLoja + _cSerNf + _cNunNf
			If _lEnvSoli .OR. ( !Empty(SZD->ZD_PEDIDO) .AND. _lEnvComp ) .OR. funname()$ "GFEA065/GFEA066/GFEA118" //Alberto - 02/10/14-projeto GFE 
				U_ALUCOM46(1)
			EndIf
			SZD->(dbSkip())
		End
	EndIf
	RestArea(_aSZDAnt)

EndIf

//Utilização de Parametros
_xAlmor := GETMV("MV_X_ALPRO") //(Armazém Padrão)
_xAlmfo := GETMV("MV_X_AL3FO") // (Armazém Terceiro Fornecedor)-51
_xAlmcl := GETMV("MV_X_AL3CL") // (Armazém Terceiro Cliente) -52
_xTmdev := GETMV("MV_X_TMDE") //(Tipo de Movimentação Devolução 3)
_xTmrev := GETMV("MV_X_TMRE") //(Tipo de Movimentação Remessa 3)
_xTmren := GETMV("MV_X_TMRV") //(Tipo de Movimentação Remessa Valorizada)
//Felipe (MRC) - 18/11/11 - Novo TM valorizado especifico para baixa do saldo no Armazem Externo
_xTmSai := GetNewPar("CE_BXAMZEX","") //(Tipo de Movimentação Remessa Valorizada - Armazem Externo)
_xEndter:= GETMV("MV_X_END3") //(Endereço de terceiros -0052)
_xTmden := GETMV("MV_X_TMNV")  //(Tipo de Movimentação de Sucata - Nao valorizado) -009.
_ValImp := 0

DbSelectArea("SD1")
DbSetOrder(1)
DbSeek(xFilial()+_cNunNf+_cSerNf+_cClien+_cLoja)
While !eof() .and. D1_DOC == _cNunNf .AND. D1_SERIE == _cSerNf .AND. _cClien == D1_FORNECE .AND. _cLoja == D1_LOJA

	_xAliasD1:= GetArea()
	_cTesD1  := SD1->D1_TES
	_cCodPro := SD1->D1_COD
	_cQtdD1  := SD1->D1_QUANT
	_cQtdD1t := _cQtdD1t + SD1->D1_QUANT
	_cNfOri  := SD1->D1_NFORI
	_cSerOri := SD1->D1_SERIORI
	_cUnMed  := SD1->D1_UM
	_cTipD1  := SD1->D1_TP
	_cCusd1  := SD1->D1_CUSTO
	_cCusd2  := SD1->D1_CUSTO2
	_cItemD1 := SD1->D1_ITEM
	_cOrig   := xFilial()+_cNunNf+_cSerNf+_cItemD1
	_cTipoNf :=	SD1->D1_TIPO
	*---------------------------------------------------------------------------------------*
	*  Alterado por Katia - 08/12/2006 - Ajuste para gravar a mesma data de emissao da nota *
	*  pois na exclusao eh solicitado a data de emissao da nota (sd1100e)                   *
	*---------------------------------------------------------------------------------------*/
	_cEmisD1 := DDATABASE
	*---------------------------------------------------------------------------------------*/
	//Felipe (MRC) - 18/11/11 - Variavel de controle se eh mesmo mes da saida
	_lMesmoMes := .T.
	
	_cCFO	 := substr(SD1->D1_CF,1,1)
	
	If _cTesD1 $ "103/308"
		_ValImp += SD1->D1_VALIMP5 + SD1->D1_VALIMP6 + SD1->D1_VALICM + SD1->D1_VALIPI
	Endif
	
	If _cTesD1 $ "183/309"
		If Reclock("SD1",.f.)
			*----------------------------*
			*Alberto - 30/08/07
			*----------------------------*
			//         SD1->D1_CUSTO += SD1->D1_VALIMP5 + SD1->D1_VALIMP6 + SD1->D1_VALIPI
			SD1->D1_CUSTO += SD1->D1_VALIMP5 + SD1->D1_VALIMP6
			*----------------------------*
			MsUnlock()
		Endif
	Endif

	//Verifica se o retorno e de outro mes
	If !Empty(_cNfOri)
		_aAreaSF2 := SF2->(GetArea())
		dbSelectArea("SF2")
		dbSetOrder(1)
		If dbSeek( xFilial("SF2") + _cNfOri + _cSerOri )
			If Alltrim(Str(Month(SF2->F2_EMISSAO))) + Alltrim(Str(Year(SF2->F2_EMISSAO))) <> Alltrim(Str(Month(SD1->D1_DTDIGIT))) + Alltrim(Str(Year(SD1->D1_DTDIGIT)))			
				_lMesmoMes := .F.
			EndIf
		EndIf
		RestArea(_aAreaSF2)
	EndIf
	
	DbSelectArea("SF4")
	DbSetOrder(1)
	IF DbSeek(xFilial()+_cTesD1)
		_cPoder := F4_PODER3
		_cSiRet := F4_NFRET
		_cGerOp := F4_CRWGEOP

		IF (_cGerOp = "3") .AND. (_cTipoNf $ "D/B")
			dbSelectArea("SD1")
			RecLock("SD1",.F.)
			SD1->D1_OP := _numOP
			MsUnLock()
		ENDIF
		
		IF _cSiRet == "S"
			_cAlmox := _xAlmfo
			//Daniel    - Procurar o codigo destino
			DbSelectArea("SB1")
			DbSetOrder(1)
			IF DbSeek(xFilial()+_cCodPro)
				IF !EMPTY(SB1->B1_CODRET)
					_cCodRET := SB1->B1_CODRET
				ELSE
					_cCodRET :=_cCodPro
				ENDIF
			ENDIF
			//FIM DANIEL
			
			DbSelectArea("SB2")
			DbSetOrder(1)
			IF DbSeek(xFilial()+_cCodret+_cAlmox)
				DbSelectArea("SB2")
				DbSetOrder(1)
				IF DbSeek(xFilial()+_cCodret+_xAlmor)
					_cCustB2 := B2_CM1
				ENDIF
			ELSE
				DbSelectArea("SB2")
				DbSetOrder(1)
				IF DbSeek(xFilial()+_cCodret+_xAlmor)
					_cCustB2 := B2_CM1
					DbSelectArea("SB2")
					Reclock("SB2",.T.)
					SB2->B2_FILIAL  := xFilial()
					SB2->B2_COD     := _cCodRET
					SB2->B2_LOCAL   := _cAlmox
					SB2->B2_CM1     := _cCustB2
					SB2->B2_QATU    := 0
					SB2->B2_VATU1   := 0
					MsUnlock()
				ENDIF
				
			ENDIF
			
			IF SB1->B1_LOCALIZ = 'S'
				IF SB1->B1_TIPO <> 'SC' //SE FOR SUCATA FAZ TUDO IGUAL,EXCETO Q NAO CRIA A MOV. SDB LOCAL 01, LOCALIZ. 0001
					
					DbSelectArea("SB6")
					//DbSetOrder(5) Alex Borges - 24/02/18 - Chamado 362811
					dbOrderNickName("SB6NFPROD")
					/*-------------------------------------------------------------------------*
					* Alterado por Felipe em 05/06/06 - Atualiza cod. rete nao o cod digitado *
					*-------------------------------------------------------------------------*/
					
					/*---------------------------------------------------------------------------------------*
					*  Alterado por Katia - 23/06/2008-Ajuste para gravar a mesma data de digitacao da nota *
					*  pois na exclusao eh solicitado a data de emissao da nota (sd1100e)                   *
					*---------------------------------------------------------------------------------------*/
					
					IF DbSeek(xFilial("SB6")+SD1->D1_NFORI+SD1->D1_SERIORI+_cCodret)
					    
					    DbSelectArea("SA1")
					    DbSetOrder(1)
					    DbSeek(xFilial("SA1")+SD1->D1_FORNECE+SD1->D1_LOJA)
					     IF !EMPTY(SA1->A1_A_OPER) // Projeto PIA -  Ricardo Lima
						  _cAlmox := SA1->A1_DEPFECH
						 ELSE
						  _cAlmox := SB6->B6_LOCAL
						 ENDIF                            

					ELSE
                        //Alberto - 07/05/13- Gerar o movimento do PIA mesmo se nao tiver controle pode terceiros 
     				    DbSelectArea("SA1")
					    DbSetOrder(1)
					    DbSeek(xFilial("SA1")+SD1->D1_FORNECE+SD1->D1_LOJA)
					    IF !EMPTY(SA1->A1_A_OPER) // Projeto PIA -  Ricardo Lima
						  _cAlmox := SA1->A1_DEPFECH
					    ELSE
							Alert("NAO ENCONTROU A NF NO PODER DE TERCEIROS (SB6) PARA BAIXAR O LOCAL CORRETO!!")
						ENDIF                            
					ENDIF
					/*-------------------------------------------------------------------------*/
					lMsErroAuto := .F.
					cProxDoc    := U_ProxDoc()
					
					//Felipe (MRC) - 18/11/11 - Se o TM estiver no parametro e for mes diferente da siada executa movimento valorizado, senao executa como antes (custo pelo medio)					
					If !Empty(_xTmSai) .AND. !_lMesmoMes
						aVetor:={{"D3_CF","RE6"     ,NIL},;
								{"D3_FILIAL"     ,xFilial() ,NIL},;
								{"D3_UM"         ,_cUnMed   ,NIL},;
								{"D3_LOCAL"      ,_cAlmox   ,NIL},;
								{"D3_LOCALIZ"    ,"0008           ",NIL},;
								{"D3_COD"        ,_cCodRET  ,NIL},;
								{"D3_DOC"        ,cProxDoc  ,NIL},;
								{"D3_QUANT"      ,_cQtdD1   ,NIL},;
								{"D3_CUSTO1"     ,_cCusd1   ,NIL},;					
								{"D3_CUSTO2"     ,_cCusd2   ,NIL},;
								{"D3_EMISSAO"    ,_cEmisD1  ,NIL},;
								{"D3_TIPO"       ,_cTipD1   ,NIL},;
								{"D3_USUARIO"    ,_cUsuar   ,NIL},;
								{"D3_TM"         ,_xTmSai   ,NIL},;
								{"D3_CHAVE"      ,"E0"      ,NIL},;
								{"D3_ORIGEM"     ,_cOrig    ,NIL},;
								{"AUTEXPLODE"    ,"S"       ,NIL}}
					Else
						aVetor:={{"D3_CF","RE6"     ,NIL},;
								{"D3_FILIAL"     ,xFilial() ,NIL},;
								{"D3_UM"         ,_cUnMed   ,NIL},;
								{"D3_LOCAL"      ,_cAlmox   ,NIL},;
								{"D3_LOCALIZ"    ,"0008           ",NIL},;
								{"D3_COD"        ,_cCodRET  ,NIL},;
								{"D3_DOC"        ,cProxDoc  ,NIL},;
								{"D3_QUANT"      ,_cQtdD1   ,NIL},;
								{"D3_EMISSAO"    ,_cEmisD1  ,NIL},;
								{"D3_TIPO"       ,_cTipD1   ,NIL},;
								{"D3_USUARIO"    ,_cUsuar   ,NIL},;
								{"D3_TM"         ,_xTmren   ,NIL},;
								{"D3_CHAVE"      ,"E0"      ,NIL},;
								{"D3_ORIGEM"     ,_cOrig    ,NIL},;
								{"AUTEXPLODE"    ,"S"       ,NIL}}
					EndIf
	                
					_aAreaSF4 := SF4->(GetArea()) //Alex Borges 20/02/2018 - Chamado 362811 // Com a requisição estava desposicionando o SF4 
					
					conout("SF1100I: Efetuando baixa do armazem "+_cAlmox )  //Alberto - 05/04/11 - Alteracao na chamada do ExecAuto para que a rotina funcione pelo JOB ALUEST11
	                MATA240(aVetor,3)
	                
//					MsgRun("Efetuando a Baixa do Armazem "+_cAlmox+"...",,{|| MSExecAuto({|x,y| Mata240(x,y)},aVetor,3) })
					
					RestArea(_aAreaSF4)
					/*------------------------------------------------------------------*
					* Alterado por Felipe - 02/08/2006 - Mostra erro caso retorne erro *
					*------------------------------------------------------------------*/
					If lMsErroAuto
							conout("SF1100I: Nao foi possivel baixar a quantidade no armazem de origem. Favor verificar.Armazem:"+_cAlmox )
							MsgAlert("Nao foi possivel baixar a quantidade no armazem de origem. Favor verificar.")
					Else
						/*------------------------------------------------------------------*/
                        *--------------------------------------------------------------------------*
                        * Alberto - 26/10/09                                                                *
                        * Efetua o enderecamento se o TES atualizar estoque                                 *
                        * Quando for um tes de retorno do on site que gera op, o TES nao atualiza estoque   *
                        * e tambem nao deve atualizar o endereco pois o estoque ser atualizado pela geracao *
                        * da nova etiqueta atraves da op criada automaticamente na entrada da nota.         *
                        *--------------------------------------------------------------------------*
                        If SF4->F4_ESTOQUE ='S'
							DBSELECTAREA("SDA")
							//DBSETORDER(2)
							dbOrderNickName("SDADOC") //Alex Borges 20/02/2018 - Chamado 362811
							IF DBSEEK(XFILIAL("SDA")+_CNUNNF)
								WHILE _CNUNNF = SDA->DA_DOC
									IF SDA->DA_SALDO > 0 .AND. SDA->DA_PRODUTO = _cCodRET
                                    /*---------------------------------------*
                                     * Luiz Cesar - 31/08/2010 - Projeto PIA *
									 *---------------------------------------*/
                                        DBSELECTAREA("SA1")
                                        dbsetorder(1)
                                        dbseek(xfilial("SA1")+SDA->DA_CLIFOR+SDA->DA_LOJA)

//										RECLOCK("SDA",.F.)
//										SDA->DA_DOC   := cProxDoc
//										cProxNum      := SDA->DA_NUMSEQ
// 										  SDA->DA_LOCAL := IF(ALLTRIM(SA1->A1_A_OPER) <> "",'01',SDA->DA_LOCAL)  //Inibido por Alberto -16/03/11 
//										MSUNLOCK()
										/*-----------------------------------*/
										_aQuant   := 0
										_aQuant   := SDA->DA_SALDO
										_aCabec   := {}
										_aItem    := {}
										_aDBLocaliz := IF(ALLTRIM(SA1->A1_A_OPER) <> "",'0008','0500')
										
										 DBSELECTAREA("SBE")  
	                                     DBSETORDER(1)
                                         DBSEEK(XFILIAL("SBE")+SDA->DA_LOCAL+_aDBLocaliz)
										/*---------------------------------------------------------------*
										*  Alterado por Felipe - 17/07/2006 - Trata Campo Origem do SDB *
										*---------------------------------------------------------------*/
//										_cOrigAux := SUBSTR(_cOrig,1,11) + SUBSTR(_cOrig,14,2)
										_cOrigAux := SUBSTR(_cOrig,1,11) + SUBSTR(_cOrig,15,4)
										/*---------------------------------------------------------------*/
									
										Aadd(_aCabec, {"DA_PRODUTO"	, SDA->DA_PRODUTO	, nil})
										Aadd(_aCabec, {"DA_QTDORI"  , SDA->DA_QTDORI	, nil})
										Aadd(_aCabec, {"DA_SALDO"	, SDA->DA_SALDO		, nil})
										Aadd(_aCabec, {"DA_DATA"	, SDA->DA_DATA		, nil})
										Aadd(_aCabec, {"DA_LOCAL"	, SDA->DA_LOCAL		, nil})
										Aadd(_aCabec, {"DA_DOC"		, SDA->DA_DOC		, nil})
										Aadd(_aCabec, {"DA_SERIE"	, SDA->DA_SERIE		, nil})
										Aadd(_aCabec, {"DA_CLIFOR"	, SDA->DA_CLIFOR	, nil})
										Aadd(_aCabec, {"DA_LOJA"	, SDA->DA_LOJA		, nil})
										Aadd(_aCabec, {"DA_TIPONF"	, SDA->DA_TIPONF	, nil})
										Aadd(_aCabec, {"DA_ORIGEM"	, SDA->DA_ORIGEM	, nil})
										Aadd(_aCabec, {"DA_NUMSEQ"	, SDA->DA_NUMSEQ	, nil})
									
										Aadd(_aItem, {"DB_ITEM"		, '0001'			, nil})
										Aadd(_aItem, {"DB_LOCALIZ"	, SBE->BE_LOCALIZ   ,nil})
										Aadd(_aItem, {"DB_QUANT"	, _aQuant			, nil})
										Aadd(_aItem, {"DB_HRINI"	, Time()			, nil})
										Aadd(_aItem, {"DB_DATA"		, ddatabase			, nil})
										Aadd(_aItem, {"DB_ESTORNO"	, ''				, nil})
										Aadd(_aItem, {"DB_QTSEGUM"	, 0					, nil})
										Aadd(_aItem, {"DB_X_ORI"	, _cOrigAux         , nil})
									
										lMSHelpAuto := .T.
										lMSErroAuto := .F.
										MsExecAuto({|x,y,z| mata265(x,y,z)}, _aCabec, {_aItem}, 3 )  // 3-Distribui, 4-Estorna
									
										IF lMsErroAuto
											Break
										ENDIF
									
										DBSELECTAREA("SDA")
										DBSKIP()
										LOOP
									
									ELSE
										DBSELECTAREA("SDA")
										DBSKIP()
										LOOP
									ENDIF
								END
							ENDIF
                        Endif 
					EndIf
				ELSE
					
					DbSelectArea("SB6")
					//DbSetOrder(5)Alex Borges - 24/02/18 - Chamado 362811
					dbOrderNickName("SB6NFPROD")
					/*-------------------------------------------------------------------------*
					* Alterado por Felipe em 05/06/06 - Atualiza cod. rete nao o cod digitado *
					*-------------------------------------------------------------------------*/
					IF DbSeek(xFilial("SB6")+SD1->D1_NFORI+SD1->D1_SERIORI+_cCodret)
						_cAlmox :=  SB6->B6_LOCAL
					ELSE
						Alert("NAO ENCONTROU A NF NO PODER DE TERCEIROS (SB6) PARA BAIXAR O LOCAL CORRETO!!")
					ENDIF
					/*-------------------------------------------------------------------------*/
					lMsErroAuto := .F.
					aVetor:={{"D3_CF" ,"RE6"          ,NIL},;
					{"D3_FILIAL"      ,xFilial()      ,NIL},;
					{"D3_UM"          ,_cUnMed        ,NIL},;
					{"D3_LOCAL"       ,_cAlmox        ,NIL},;
					{"D3_LOCALIZ"     ,"0052"         ,NIL},;
					{"D3_COD"         ,_cCodRET       ,NIL},;
					{"D3_QUANT"       ,_cQtdD1        ,NIL},;
					{"D3_EMISSAO"     ,ddatabase      ,NIL},;
					{"D3_TIPO"        ,_cTipD1		  ,NIL},;
					{"D3_DOC"         ,_cNunNf        ,NIL},;
					{"D3_USUARIO"     ,_cUsuar        ,NIL},;
					{"D3_TM"          ,_xTmren        ,NIL},;
					{"D3_CHAVE"       ,"E0"           ,NIL},;
					{"D3_ORIGEM"      ,_cOrig         ,NIL},;
					{"AUTEXPLODE"     ,"S"            ,NIL}}
					
					MsgRun("Efetuando a Baixa do Armazem "+_cAlmox+"...",,{|| MSExecAuto({|x,y| Mata240(x,y)},aVetor,3) })
					
				ENDIF
				
				IF lMsErroAuto
					
					cFileLog := ""
					cPath := ""
					
					AutoGrLog("INICIANDO O LOG")
					AutoGrLog("---------------")
					AutoGrLog("DATABASE...........: "+Dtoc(dDataBase))
					AutoGrLog("DATA...............: "+Dtoc(MsDate()))
					AutoGrLog("HORA...............: "+Time())
					AutoGrLog("PRODUTO............: "+SD1->D1_COD)
					AutoGrLog("ENVIRONMENT........: "+GetEnvServer())
					AutoGrLog("PATCH..............: "+GetSrvProfString("Startpath",""))
					AutoGrLog("ROOT...............: "+GetSrvProfString("SourcePath",""))
					AutoGrLog("VERSÃO.............: "+GetVersao())
					AutoGrLog("MÓDULO.............: "+"SIGA"+cModulo)
					AutoGrLog("EMPRESA / FILIAL...: "+SM0->M0_CODIGO+"/"+SM0->M0_CODFIL)
					AutoGrLog("NOME EMPRESA.......: "+Capital(Trim(SM0->M0_NOME)))
					AutoGrLog("NOME FILIAL........: "+Capital(Trim(SM0->M0_FILIAL)))
					AutoGrLog("USUÁRIO............: "+SubStr(cUsuario,7,15))
					
					cFileLog := NomeAutoLog()
					
					If cFileLog <> ""
						MostraErro(cPath,cFileLog)
					Endif
					
				ENDIF
				
			ELSE
				
				/*---------------------------------------------------------------*
				*  Alterado por Felipe - 10/05/2006                             *
				*---------------------------------------------------------------*/
				
				DbSelectArea("SB6")
				//DbSetOrder(5)Alex Borges - 24/02/18 - Chamado 362811
				dbOrderNickName("SB6NFPROD")
				IF DbSeek(xFilial("SB6")+SD1->D1_NFORI+SD1->D1_SERIORI+_cCodret)
                        *------------------------------------------------------------------------*
                        *Alberto 05/04/11- Quando for operador logistico utilizar o almox. do dep.fechado *
                        *------------------------------------------------------------------------*
					    DbSelectArea("SA1")
					    DbSetOrder(1)
					    DbSeek(xFilial("SA1")+SD1->D1_FORNECE+SD1->D1_LOJA)
					     IF !EMPTY(SA1->A1_A_OPER) // Projeto PIA -  Ricardo Lima
						  _cAlmox := SA1->A1_DEPFECH
						 ELSE
						  _cAlmox := SB6->B6_LOCAL
						 ENDIF
                        *------------------------------------------------------------------------*
				ELSE
                        //Alberto - 07/05/13- Gerar o movimento do PIA mesmo se nao tiver controle pode terceiros 
     				    DbSelectArea("SA1")
					    DbSetOrder(1)
					    DbSeek(xFilial("SA1")+SD1->D1_FORNECE+SD1->D1_LOJA)
					    IF !EMPTY(SA1->A1_A_OPER) // Projeto PIA -  Ricardo Lima
						  _cAlmox := SA1->A1_DEPFECH
					    ELSE
							Alert("NAO ENCONTROU A NF NO PODER DE TERCEIROS (SB6) PARA BAIXAR O LOCAL CORRETO!!")
						ENDIF                            
				ENDIF

				//Felipe (MRC) - 18/04/12 - Se o TM estiver no parametro e for mes diferente da saida executa movimento valorizado, senao executa como antes (custo pelo medio)
				If !Empty(_xTmSai) .AND. !_lMesmoMes .AND. SM0->M0_CODIGO == "01" .AND. SM0->M0_FILIAL == "01"				
					lMsErroAuto := .F.
					aVetor := {}
					aVetor :={{"D3_CF","RE6"     ,NIL},;
					{"D3_FILIAL"     ,xFilial() ,NIL},;
					{"D3_UM"         ,_cUnMed   ,NIL},;
					{"D3_LOCAL"      ,_cAlmox   ,NIL},;
					{"D3_COD"        ,_cCodRET  ,NIL},;
					{"D3_QUANT"      ,_cQtdD1   ,NIL},;
					{"D3_EMISSAO"    ,ddatabase ,NIL},;
					{"D3_CUSTO1"     ,_cCusd1   ,NIL},;	
					{"D3_TIPO"       ,_cTipD1   ,NIL},;
					{"D3_DOC"        ,_cNunNf   ,NIL},;
					{"D3_USUARIO"    ,_cUsuar   ,NIL},;
					{"D3_TM"         ,_xTmSai   ,NIL},;
					{"D3_CHAVE"      ,"E0"      ,NIL},;
					{"D3_ORIGEM"     ,_cOrig    ,NIL},;
					{"AUTEXPLODE"    ,"S"       ,NIL}}
					
				Else
					
					aVetor := {}
					lMsErroAuto := .F.
					aVetor:={{"D3_CF" ,"RE6"          ,NIL},;
					{"D3_FILIAL"      ,xFilial()      ,NIL},;
					{"D3_UM"          ,_cUnMed        ,NIL},;
					{"D3_LOCAL"       ,_cAlmox        ,NIL},;
					{"D3_COD"         ,_cCodRET       ,NIL},;
					{"D3_QUANT"       ,_cQtdD1        ,NIL},;
					{"D3_EMISSAO"     ,ddatabase      ,NIL},;
					{"D3_TIPO"        ,_cTipD1        ,NIL},;
					{"D3_DOC"         ,_cNunNf        ,NIL},;
					{"D3_USUARIO"     ,_cUsuar        ,NIL},;
					{"D3_TM"          ,_xTmren        ,NIL},;
					{"D3_CHAVE"       ,"E0"           ,NIL},;
					{"D3_ORIGEM"      ,_cOrig         ,NIL},;
					{"AUTEXPLODE"     ,"S"            ,NIL}}
					
				ENDIF
				
				/*---------------------------------------------------------------*/
				
				MsgRun("Efetuando Transferencia - Armazem "+_cAlmox+"...",,{|| MSExecAuto({|x,y| Mata240(x,y)},aVetor,3) })
				
				If lMsErroAuto
					cFileLog := ""
					cPath := ""
					
					AutoGrLog("INICIANDO O LOG")
					AutoGrLog("---------------")
					AutoGrLog("DATABASE...........: "+Dtoc(dDataBase))
					AutoGrLog("DATA...............: "+Dtoc(MsDate()))
					AutoGrLog("HORA...............: "+Time())
					AutoGrLog("PRODUTO............: "+SD1->D1_COD)
					AutoGrLog("ENVIRONMENT........: "+GetEnvServer())
					AutoGrLog("PATCH..............: "+GetSrvProfString("Startpath",""))
					AutoGrLog("ROOT...............: "+GetSrvProfString("SourcePath",""))
					AutoGrLog("VERSÃO.............: "+GetVersao())
					AutoGrLog("MÓDULO.............: "+"SIGA"+cModulo)
					AutoGrLog("EMPRESA / FILIAL...: "+SM0->M0_CODIGO+"/"+SM0->M0_CODFIL)
					AutoGrLog("NOME EMPRESA.......: "+Capital(Trim(SM0->M0_NOME)))
					AutoGrLog("NOME FILIAL........: "+Capital(Trim(SM0->M0_FILIAL)))
					AutoGrLog("USUÁRIO............: "+SubStr(cUsuario,7,15))
					cFileLog := NomeAutoLog()
					
					If cFileLog <> ""
						MostraErro(cPath,cFileLog)
					Endif
				EndIf
			ENDIF
			
			DBSelectArea("SB6")
			DBSetOrder(5)
			IF DbSeek(xFilial()+_cNfOri+_cSerOri+_cCodRET)
				cPreRet := B6_PRUNIT
				cLocRet := B6_LOCAL
				cUmRet  := B6_UM
				cIdb6   := B6_IDENT
				cQtB6   := B6_QUANT
				cSdB6   := B6_SALDO
				_cCusB6 := B6_CUSTO1
				cFor    := B6_CLIFOR
				cLja    := B6_LOJA
				cFor    := B6_CLIFOR
				cLja    := B6_LOJA
			ENDIF
		ElSEIF  _cSiRet == "N" .and. _cPoder == "D"
			_cAlmox:= _xAlmfo
			aVetor := {}
			lMsErroAuto := .F.
			
			//Felipe (MRC) - 18/11/11 - Se o TM estiver no parametro e for mes diferente da siada executa movimento valorizado, senao executa como antes (custo pelo medio)
			If !Empty(_xTmSai) .AND. !_lMesmoMes			
			
				aVetor:={ {"D3_CF"   ,"RE6"    ,NIL},;
						{"D3_FILIAL" ,xFilial(),NIL},;
						{"D3_UM"     ,_cUnMed  ,NIL},;
						{"D3_LOCAL"  ,_cAlmox  ,NIL},;
						{"D3_COD"    ,_cCodPro ,NIL},;
						{"D3_QUANT"  ,_cQtdD1  ,NIL},;
						{"D3_EMISSAO",ddatabase,NIL},;
						{"D3_CUSTO1" ,_cCusd1  ,NIL},;
						{"D3_CUSTO2" ,_cCusd2   ,NIL},;
						{"D3_TIPO"   ,_cTipD1  ,NIL},;
						{"D3_DOC"    ,_cNunNf  ,NIL},;
						{"D3_USUARIO",_cUsuar  ,NIL},;
						{"D3_TM"     ,_xTmSai  ,NIL},;
						{"D3_CHAVE"  ,"E0"     ,NIL},;
						{"D3_ORIGEM" ,_cOrig   ,NIL},;
						{"AUTEXPLODE","S"      ,NIL}}
            
			Else
			
				aVetor:={ {"D3_CF","RE6",NIL},;
						{"D3_FILIAL",xFilial(),NIL},;
						{"D3_UM",_cUnMed,NIL},; //{"D3_OP",_cOrig,NIL},;
						{"D3_LOCAL",_cAlmox,NIL},;
						{"D3_COD",_cCodPro,NIL},;
						{"D3_QUANT",_cQtdD1,NIL},;
						{"D3_EMISSAO",ddatabase,NIL},;
						{"D3_CUSTO1",0,NIL},;//{"D3_CUSTO1",_cCusd1,NIL},;
						{"D3_TIPO",_cTipD1,NIL},;
						{"D3_DOC",_cNunNf,NIL},;
						{"D3_USUARIO",_cUsuar,NIL},;
						{"D3_TM",_xTmren,NIL},;
						{"D3_CHAVE","E0",NIL},;
						{"D3_ORIGEM",_cOrig,NIL},;
						{"AUTEXPLODE","S",NIL}}
			
			EndIf
			
			MsgRun("Retirando do Armazem "+_cAlmox+"...",,{|| MSExecAuto({|x,y| Mata240(x,y)},aVetor,3) })
			
			If lMsErroAuto
				cFileLog := ""
				cPath := ""
				
				AutoGrLog("INICIANDO O LOG")
				AutoGrLog("---------------")
				AutoGrLog("DATABASE...........: "+Dtoc(dDataBase))
				AutoGrLog("DATA...............: "+Dtoc(MsDate()))
				AutoGrLog("HORA...............: "+Time())
				AutoGrLog("ENVIRONMENT........: "+GetEnvServer())
				AutoGrLog("PATCH..............: "+GetSrvProfString("Startpath",""))
				AutoGrLog("ROOT...............: "+GetSrvProfString("SourcePath",""))
				AutoGrLog("VERSÃO.............: "+GetVersao())
				AutoGrLog("MÓDULO.............: "+"SIGA"+cModulo)
				AutoGrLog("EMPRESA / FILIAL...: "+SM0->M0_CODIGO+"/"+SM0->M0_CODFIL)
				AutoGrLog("NOME EMPRESA.......: "+Capital(Trim(SM0->M0_NOME)))
				AutoGrLog("NOME FILIAL........: "+Capital(Trim(SM0->M0_FILIAL)))
				AutoGrLog("USUÁRIO............: "+SubStr(cUsuario,7,15))
				
				cFileLog := NomeAutoLog()
				
				If cFileLog <> ""
					MostraErro(cPath,cFileLog)
				Endif
			EndIf
			
		ENDIF
	ENDIF
	DbSelectArea("SD1")
	RestArea(_xAliasD1)
	*------------------------------------------------*
	*Alberto - Projeto req.mat.auxiliar via ACD -22/07/09 *
	*Efetuar transf. automatica das folhas de aluminio     *
	*codigos origem no parametro CE_CODORI1                *
	*codigo destino no parametro CE_CODDES1                *
	*------------------------------------------------*
	*Cristiane - Inclui os parametros para empresa 01/01   *
	* 18/05/10   para tratamento de novos produtos		   *
	*------------------------------------------------*
    _cCodOrig   := " "
	If SM0->M0_CODIGO+SM0->M0_CODFIL $ "0101"  //CEMA MANAUS Verifica 3 parametros
		_cCodOri1  := GETMV("CE_CODORI1") //(Codigo origem1)
		_cCodOri2  := GETMV("CE_CODORI2") //(Codigo origem2)
		_cCodOri3  := GETMV("CE_CODORI3") //(Codigo origem3)
	    _cCodOri4  := GETMV("CE_CODORI4") //(Codigo origem4)
		_nSpace    := 15 - LEN(ALLTRIM(GETMV("CE_CODDES1")))
		If ALLTRIM(SD1->D1_COD) $ _cCodOri1
			_cCodOrig   := _cCodOri1
			_cCodDest  := ALLTRIM(GETMV("CE_CODDES1"))+SPACE(_nSpace) //(Codigo destino)
		Elseif  ALLTRIM(SD1->D1_COD) $ _cCodOri2
			_cCodOrig   := _cCodOri2
			_cCodDest  := ALLTRIM(GETMV("CE_CODDES2"))+SPACE(_nSpace) //(Codigo destino)
		Elseif  ALLTRIM(SD1->D1_COD) $ _cCodOri3
			_cCodOrig   := _cCodOri3
			_cCodDest  := ALLTRIM(GETMV("CE_CODDES3"))+SPACE(_nSpace) //(Codigo destino)
		Elseif  ALLTRIM(SD1->D1_COD) $ _cCodOri4
			_cCodOrig   := _cCodOri4
			_cCodDest  := ALLTRIM(GETMV("CE_CODDES4"))+SPACE(_nSpace) //(Codigo destino)
		Endif
	Else
		_cCodOrig  := GETMV("CE_CODORI1") //(Codigo origem)
		_nSpace    := 15 - LEN(ALLTRIM(GETMV("CE_CODDES1")))
		_cCodDest  := ALLTRIM(GETMV("CE_CODDES1"))+SPACE(_nSpace) //(Codigo destino)
	Endif
	_aTransf := {}
	
	IF ALLTRIM(SD1->D1_COD) $ ALLTRIM(_cCodOrig) .and. SF4->F4_ESTOQUE ='S' .and. SD1->D1_QUANT > 0
		
		If Empty(_cDoc)
			_cDoc      := u_ProxDoc()
			Aadd(_aTransf ,  {_cDoc,SD1->D1_DTDIGIT})
		Endif
		
		DbSelectArea("SB1")
		DbSeek(xFilial("SB1")+_cCoddest)
		_cDescDest:=SB1->B1_DESC
		_cUMDest  :=SB1->B1_UM
		
		DbSeek(xFilial("SB1")+SD1->D1_COD)
		
		Aadd(_aTransf , {SD1->D1_COD,;
		SB1->B1_DESC,;
		SB1->B1_UM,;
		SD1->D1_LOCAL,;
		criavar('D3_LOCALIZ'),;  //Endereco
		_cCodDest,;
		_cDescDest,;
		_cUMDest,;
		SD1->D1_LOCAL,;
		criavar('D3_LOCALIZ'),; //Endereco
		criavar('D3_NUMSERI'),;
		criavar('D3_LOTECTL'),; //lote
		criavar('D3_NUMLOTE'),; //sublote
		SD1->D1_DTDIGIT,;
		criavar("D3_POTENCI"),; //potencia do lote
		SD1->D1_QUANT,;
		criavar("D3_QTSEGUM"),; //Qtde2.Un.Medida
		criavar("D3_ESTORNO"),; //Estorno?
		criavar("D3_NUMSEQ"),;
		criavar('D3_LOTECTL'),; //Lote
		criavar('D3_DTVALID'),;
		criavar('D3_ITEMGRD')})
		
		lMSHelpAuto := .T.
		lMSErroAuto := .F.
		MSExecAuto({|x| MATA261(x)},_aTransf)
		
		If lMsErroAuto
			cFileLog := ""
			cPath := ""
			
			AutoGrLog("INICIANDO O LOG")
			AutoGrLog("---------------")
			AutoGrLog("DATABASE...........: "+Dtoc(dDataBase))
			AutoGrLog("DATA...............: "+Dtoc(MsDate()))
			AutoGrLog("HORA...............: "+Time())
			AutoGrLog("PRODUTO............: "+SD1->D1_COD)
			AutoGrLog("ENVIRONMENT........: "+GetEnvServer())
			AutoGrLog("PATCH..............: "+GetSrvProfString("Startpath",""))
			AutoGrLog("ROOT...............: "+GetSrvProfString("SourcePath",""))
			AutoGrLog("VERSÃO.............: "+GetVersao())
			AutoGrLog("MÓDULO.............: "+"SIGA"+cModulo)
			AutoGrLog("EMPRESA / FILIAL...: "+SM0->M0_CODIGO+"/"+SM0->M0_CODFIL)
			AutoGrLog("NOME EMPRESA.......: "+Capital(Trim(SM0->M0_NOME)))
			AutoGrLog("NOME FILIAL........: "+Capital(Trim(SM0->M0_FILIAL)))
			AutoGrLog("USUÁRIO............: "+SubStr(cUsuario,7,15))
			
			cFileLog := NomeAutoLog()
			
			If cFileLog <> ""
				MostraErro(cPath,cFileLog)
			Endif
			
		EndIf
		_cDoc := space(6)
		
	ENDIF
	//Fim alteracao  Alberto - Projeto req.mat.auxiliar via ACD -22/07/09 *

	*-------------------------------------------------*
	* Alberto - Projeto EIC X FIN X CONT  - 22/12/09        *
	* Efetuar requisicao automatica almox.em transito  e    *
	* para os titulos relacionados ao processo alterar o    *
	* tipo de PR para IN2.                                  *
	*-------------------------------------------------*
    _cCodOrig := " "
	_cEmpresas:= GETMV("CE_EICTRAN") //(Codigo das empresas que utilizam almox. em transito no EIC)
	_cAlmTran := GETMV("CE_ALMTRAN") //(Codigo do almoxarifado em transito do EIC)
	_cTMTran  := GETMV("CE_TMTRAN") //(Codigo do tm de requisicao do almox.em transito)
    _cProcEIC := SD1->D1_CONHEC
	_cEstoque := GetAdvFVal("SF4","F4_ESTOQUE",XFILIAL("SF4")+SD1->D1_TES,1,"")     
    _cCF      := SUBSTR(SD1->D1_CF,1,1)
    _cPedido  := SD1->D1_PEDIDO
	// Essa condicao identifica que se trata de uma nota de importacao incluida manualmente
	// pois na nota gerada automatica pelo EIC o pedido eh preenchido e na nota manual o pedido fica em branco.
	If SM0->M0_CODIGO+SM0->M0_CODFIL $ _cEmpresas .and.  SUBSTR(SD1->D1_CF,1,1) ='3' .AND. EMPTY(SD1->D1_PEDIDO) .AND. SD1->D1_TIPO ='N' .and. _cEstoque ='S'
	
		
			lMsErroAuto := .F.
			_cProxDoc    := U_ProxDoc()
			_cOrig   := SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE
		    _cProcEIC:= SD1->D1_CONHEC
            
//					_aVetor:={{"D3_CF","RE1"     ,NIL},;
//					{"D3_LOCALIZ"    ,"0008           ",NIL},;
			_aVetor:={{"D3_FILIAL"     ,xFilial()      ,NIL},;
    				  {"D3_UM"         ,SD1->D1_UM     ,NIL},;
			          {"D3_LOCAL"      ,_cAlmTran      ,NIL},;                         
					  {"D3_COD"        ,SD1->D1_COD    ,NIL},;
					  {"D3_DOC"        ,_cProxDoc      ,NIL},;
					  {"D3_QUANT"      ,SD1->D1_QUANT  ,NIL},;
					  {"D3_CUSTO1"     ,SD1->D1_CUSTO  ,NIL},;
					  {"D3_EMISSAO"    ,SD1->D1_DTDIGIT,NIL},;
					  {"D3_TIPO"       ,SD1->D1_TIPO   ,NIL},;
					  {"D3_USUARIO"    ,_cUsuar        ,NIL},;
					  {"D3_TM"         ,_cTmTran       ,NIL},;
					  {"D3_CHAVE"      ,"E6"           ,NIL},;
					  {"D3_ORIGEM"     ,_cOrig         ,NIL},;
					  {"AUTEXPLODE"    ,"S"            ,NIL}}
					
					MsgRun("Efetuando requisicao almox.em transito "+_cAlmTran+"...",,{|| MSExecAuto({|x,y| Mata240(x,y)},_aVetor,3) })
		
			lMSHelpAuto := .T.
		
			If lMsErroAuto
				cFileLog := ""
				cPath := ""
			
				AutoGrLog("INICIANDO O LOG")
				AutoGrLog("---------------")
				AutoGrLog("DATABASE...........: "+Dtoc(dDataBase))
				AutoGrLog("DATA...............: "+Dtoc(MsDate()))
				AutoGrLog("HORA...............: "+Time())
				AutoGrLog("PRODUTO............: "+SD1->D1_COD)
				AutoGrLog("ENVIRONMENT........: "+GetEnvServer())
				AutoGrLog("PATCH..............: "+GetSrvProfString("Startpath",""))
				AutoGrLog("ROOT...............: "+GetSrvProfString("SourcePath",""))
				AutoGrLog("VERSÃO.............: "+GetVersao())
				AutoGrLog("MÓDULO.............: "+"SIGA"+cModulo)
				AutoGrLog("EMPRESA / FILIAL...: "+SM0->M0_CODIGO+"/"+SM0->M0_CODFIL)
				AutoGrLog("NOME EMPRESA.......: "+Capital(Trim(SM0->M0_NOME)))
				AutoGrLog("NOME FILIAL........: "+Capital(Trim(SM0->M0_FILIAL)))
				AutoGrLog("USUÁRIO............: "+SubStr(cUsuario,7,15))
			
				cFileLog := NomeAutoLog()
			
				If cFileLog <> ""
					MostraErro(cPath,cFileLog)
				Endif
            Else 
			    _lAlteraEIC:=.T.
			EndIf
			_cDoc := space(6)
		
	ENDIF
	//Fim alteracao  Alberto - Projeto EIC X FIN X CONT
	
	DbSelectArea("SD1")
	DBSKIP()
ENDDO

*-------------------------------------------------*
* Alberto - Projeto EIC X FIN X CONT  - 22/12/09        *
* Para os titulos relacionados ao processo de importacao *
* da nota alterar o tipo do titulo na tabela SE1 de     *
* PR(Provisorio) para IN2(Invoice).                    *
*-------------------------------------------------*
_cEmpresas := GETMV("CE_EICTRAN") //(Codigo das empresas que utilizam almox. em transito no EIC)
//If (SM0->M0_CODIGO+SM0->M0_CODFIL $ _cEmpresas .and.  _lAlteraEIC .and. !empty(_cProcEIC) .AND. _cTipoNf ='N') 
//   (!SM0->M0_CODIGO+SM0->M0_CODFIL $ _cEmpresas .and.  !EMPTY(_cProcEIC) .AND. _cTipoNf ='N')    // Condicao para CEMA Manuas
If (SM0->M0_CODIGO+SM0->M0_CODFIL $ _cEmpresas .and. _cCF ='3' .and. empty(_cPedido) .AND. _cTipoNf ='N').OR.; //Condicao para outras empresas 
   (!SM0->M0_CODIGO+SM0->M0_CODFIL $ _cEmpresas .and. _cCF ='3' .and. !empty(_cPedido) .AND. _cTipoNf ='N')    // Condicao para CEMA Manuas
      _cQuery  := "SELECT * FROM " + RetSqlName("SE2") 
      _cQuery  += " WHERE E2_FILIAL = '" + xFilial("SE2") + "'"
      _cQuery  += " AND   E2_A_PREIC = '" + _cProcEIC + "'"
      _cQuery  += " AND   E2_TIPO  = 'PR '"
      _cQuery  += " AND   D_E_L_E_T_ = ' '"
      _cQuery  := ChangeQuery(_cQuery)
      DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBSE2", .F., .F. )
      DbSelectArea("TRBSE2")
      Dbgotop()    
      
      Do While !Eof()
         Dbselectarea("SE2")
         Dbsetorder(1) //E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA
         If dbseek(TRBSE2->E2_FILIAL+TRBSE2->E2_PREFIXO+TRBSE2->E2_NUM+TRBSE2->E2_PARCELA+TRBSE2->E2_TIPO+TRBSE2->E2_FORNECE+TRBSE2->E2_LOJA)
            //Localiza a taxa em dolar do processo(taxa da DI) para atualizar o valor em reais do titulo.Essa atualizacao eh necessaria porque
            //no momento da inclusao do titulo provisorio da invoice o sistema ainda nao tem a taxa da DI. Essa atualicao eh necessaria tambem
            //para que o processamento da variacao cambial funcione corretamente.
			_nTaxa := GetAdvFVal("SW6","W6_TX_US_D",XFILIAL("SW6")+E2_A_PREIC,1,0)

			If RecLock("SE2",.F.)
				SE2->E2_TIPO  := "IN2"
                If _nTaxa <>0
					SE2->E2_TXMOEDA  := _nTaxa
					SE2->E2_VLCRUZ   := SE2->E2_VALOR * _nTaxa
                Endif
				MsUnlock()
			Endif
         Endif   
         DbSelectArea("TRBSE2")
         Dbskip()       
      Enddo
      DbSelectArea("TRBSE2")
      DbCloseArea()
Endif
dbSelectArea(Alias(nArea))
//Fim alteracao  Alberto - Projeto EIC X FIN X CONT

If _cTesD1 $ "103/308"
	RecLock("SF1",.f.)
	SF1->F1_VALBRUT:= SF1->F1_VALMERC + _ValImp
	MsUnlock()
Endif


*------------------------------------------------------------------------*
*  Alterado por Marion - 03/02/2006 - Tratamento de Selo Fiscal e Mensagens - CEA *
*------------------------------------------------------------------------*
*-------------------------------------------*
*  Alterado por Marion - 17/07/07 - Projeto CEMA *
*-------------------------------------------*

If SM0->M0_CODIGO+SM0->M0_CODFIL $ "0101"   

	*-------------------------------------------*
	RecLock("SF1",.f.)
	F1_SERSELO := _cSerSelo
	F1_SELO    := _nSelo
	MsUnlock()  
	
	// Ricardo Lima - 23/10/15
	/*
	*--------------------------------------*
	* Incluido por Katia Cilene 12/04/2010 *
	*--------------------------------------*
	PUBLIC _nValMerc := SF1->F1_VALMERC 
	PUBLIC _nValDesc := SF1->F1_DESCONT 
	PUBLIC _cNumtit  := SF1->F1_DOC
	Private _cTpTSA   := GetMV("CE_TPTSA")
	
	If SF1->F1_TIPO = 'N' .and. Alltrim(SF1->F1_ESPECIE) $ _cTpTSA .and. SF1->F1_EST <> 'AM'
	   U_ALUFIN21(SF1->F1_FORNECE)  // Ricardo Lima - 08/10/15
	Endif   
	*/   
	   
Endif

IF (_cGerOp = "3") .AND. (_cTipoNf $ "D/B")
	lMSErroAuto := .F.
	_cQtdD1t := round(_cQtdD1t*10.4,4)
	aMata650 := {{"C2_NUM"      ,_numOP           ,NIL},;
	{"C2_FILIAL"   ,xFilial("SC2")   ,NIL},;
	{"C2_ITEM"     ,"01"             ,NIL},;
	{"C2_SEQUEN"   ,"001"            ,NIL},;
	{"C2_PRODUTO"  ,"402098003"      ,NIL},;
	{"C2_LOCAL"    ,"25"             ,NIL},;
	{"C2_CLINHA"   ,"1"              ,NIL},;
	{"C2_CTURNO"   ,"A"              ,NIL},;
	{"C2_QUANT"    ,_cQtdD1t         ,NIL},;
	{"C2_UM"       ,"KG"             ,NIL},;
	{"C2_DATPRI"   ,dDataBase        ,NIL},;
	{"C2_DATPRF"   ,dDataBase        ,NIL},;
	{"C2_EMISSAO"  ,dDataBase        ,NIL},;
	{"C2_TPOP"     ,"F"              ,NIL},;
	{"C2_REVISAO"  ,"001"            ,NIL},;
	{"C2_CRWTM"    ,"012"            ,NIL},;
	{"AUTEXPLODE"  ,"S"              ,NIL}}
	//MsExecAuto({|x|mata650(x)},aMata650)  
	msExecAuto({|x,Y| Mata650(x,Y)},aMata650,3)
	IF lMSErroAuto
		ALERT("Falha na geracao da OP de sucata")
	ENDIF
ENDIF

*------------------------------------------------------------------------*
*  Incluido por Alberto - 14/06/2007 - Aproveitamento etiqueta na empresa Distribuidora *
*------------------------------------------------------------------------*
If SM0->M0_CODIGO+SM0->M0_CODFIL $ "0901"
	If SF1->F1_FORNECE $ ("000008","000019") // Alterado por Cristiane - adicionado o fornecedor 000019
		*-------------------------------------------*
		*  Alterado por Marion - 17/07/07 - Projeto CEMA *
		*-------------------------------------------*
		//dbUseArea(.T.,"TOPCONN","CB0330","CB0M")
		//dbSetIndex("CB0330A")
		dbUseArea(.T.,"TOPCONN","CB0010","CB0M")
		dbSetIndex("CB0010A")
		*-------------------------------------------*
		Dbselectarea("CB0M")
		Dbseek("01"+SF1->F1_DOC+SF1->F1_SERIE)
		Do While !eof() .and. CB0M->CB0_FILIAL+CB0M->CB0_NFSAI+CB0M->CB0_SERIES == "01"+SF1->F1_DOC+SF1->F1_SERIE
			Dbselectarea("CB0")
			DBSETORDER(1) //CODETI
			//	     Dbseek(XFILIAL("CB0")+CB0M->CB0_CODETI)
			Dbseek("01"+CB0M->CB0_CODETI)
			If !found()
				RecLock("CB0",.T.)
				CB0_FILIAL := "01"//XFILIAL("CBO")
				CB0_CODETI := CB0M->CB0_CODETI
				CB0_TIPO   := CB0M->CB0_TIPO
				CB0_CODPRO := CB0M->CB0_CODPRO
				CB0_QTDE   := CB0M->CB0_QTDE
				CB0_NFENT  := SF1->F1_DOC
				CB0_FORNECE:= SF1->F1_FORNECE
				CB0_LOJAFO := SF1->F1_LOJA
				CB0_SERIEE := SF1->F1_SERIE
				CB0_LOCAL  := "01"
				CB0_DTNASC := dDatabase
				CB0_NFENT  := SF1->F1_DOC
				MsUnlock()
			Endif
			Dbselectarea("CB0M")
			
			dbskip()
		Enddo
		DbCloseArea("CB0M")
	Elseif SF1->F1_FORNECE == '000007' // Aracaju
		*-------------------------------------------*
		*  Alterado por Marion - 17/07/07 - Projeto CEMA *
		*-------------------------------------------*
		//dbUseArea(.T.,"TOPCONN","SZM020","CB0A")
		//dbSetIndex("SZM0204")
		dbUseArea(.T.,"TOPCONN","SZM010","CB0A")
		dbSetIndex("SZM0104")
		Dbselectarea("CB0A")
		//Dbseek("02"+SF1->F1_DOC+SF1->F1_SERIE)
		Dbseek("03"+SF1->F1_DOC+SF1->F1_SERIE)
		//Do While !eof() .and. CB0A->ZM_FILIAL+CB0A->ZM_NF+CB0A->ZM_SERIE == "02"+SF1->F1_DOC+SF1->F1_SERIE
		Do While !eof() .and. CB0A->ZM_FILIAL+CB0A->ZM_NF+CB0A->ZM_SERIE == "03"+SF1->F1_DOC+SF1->F1_SERIE
			*-------------------------------------------*
			Dbselectarea("CB0")
			DBSETORDER(1) //CODETI
			Dbseek("01"+CB0A->ZM_ETIQ)
			If !found()
				RecLock("CB0",.T.)
				CB0_FILIAL := "01"// XFILIAL("CBO")
				CB0_CODETI := CB0A->ZM_ETIQ
				CB0_TIPO   := "01"
				CB0_CODPRO := CB0A->ZM_COD
				CB0_QTDE   := CB0A->ZM_QTDE
				CB0_NFENT  := SF1->F1_DOC
				CB0_FORNECE:= SF1->F1_FORNECE
				CB0_LOJAFO := SF1->F1_LOJA
				CB0_SERIEE := SF1->F1_SERIE
				CB0_LOCAL  := "01"
				CB0_DTNASC := dDatabase
				CB0_NFENT  := SF1->F1_DOC
				MsUnlock()
			Endif
			Dbselectarea("CB0A")
			
			dbskip()
		Enddo
		DbCloseArea("CB0M")
	Endif
Endif

RestArea(_xAlias)

Return(.T.)


*------------------------------------------------------------------------*
*  Alterado por Marion - 03/02/2006 - Tratamento de Selo Fiscal e Mensagens - CEA *
*------------------------------------------------------------------------*
Static Function Run_Msg()

*-------------------------------------------*
*  Alterado por Marion - 17/07/07 - Projeto CEMA *
*-------------------------------------------*
//If SM0->M0_CODIGO+SM0->M0_CODFIL $ "3301"
If SM0->M0_CODIGO+SM0->M0_CODFIL $ "0101"
	*-------------------------------------------*
	RecLock("SF1",.f.)
	*--------------------*
	* Alberto - 17/04/09 *
	*--------------------*
	//   F1_A_MEN01 := _cMsg1
	//   F1_A_MEN02 := _cMsg2
	//   F1_A_MEN03 := _cMsg3
	F1_MENNOTA := _cMsg1
	F1_MENNOT2 := _cMsg2
	F1_MENNOT3 := _cMsg3
	*--------------------*
	F1_PESOL   := _nPesoL
	F1_A_PESOB := _nPesoB
	F1_A_VOLUM := _nVolume
	MsUnlock()
	*--------------------------------*
	* Incluido por Marion em 07/10/2008 *
	*--------------------------------*
ElseIf ( SM0->M0_CODIGO+SM0->M0_CODFIL = "0301" .OR. SM0->M0_CODIGO+SM0->M0_CODFIL = "0105" ) .and. SF1->F1_HAWB <> ' '  // Ricardo Lima - 06/07/16
	RecLock("SF1",.f.)
	F1_MENNOTA := _cMsg1
	F1_MENNOT2 := _cMsg2
	F1_MENNOT3 := _cMsg3
	F1_PESOL   := _nPesoL
	F1_A_PESOB := _nPesoB
	F1_A_VOLUM := _nVolume
	MsUnlock()
	*--------------------------------*
Else
	RecLock("SF1",.f.)
	F1_MENNOTA := _cMsg1
	F1_MENNOT2 := _cMsg2
	F1_MENNOT3 := _cMsg3
	
	*--------------------*
	* Alberto - 17/04/09 *
	*--------------------*
	F1_PESOL   := _nPesoL
	F1_A_PESOB := _nPesoB
	F1_A_VOLUM := _nVolume
	*--------------------*
	MsUnlock()
Endif
Close(JanelaNF)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³  WndChv  ³ Autor ³ Felipe Geraldo        ³ Data ³ 23.02.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta tela para digitacao da chave da NFe				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function WndChv()

Local _lRet := .T.

@ 150,10 to 250,335 DIALOG WndChvNFe TITLE "Chave NF-e"
@ 012,010 SAY "Informe a Chave da NF-e:"
@ 012,075 GET _cChvNFe  Valid VldChv()
@ 032,130 BMPBUTTON TYPE 1 ACTION Close(WndChvNFe)
ACTIVATE DIALOG WndChvNFe CENTERED

//Se estiver ok variavel de controle fica T e fecha a janela
_lRet := _lChvOk

Return _lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³  VldChv  ³ Autor ³ Felipe Geraldo        ³ Data ³ 23.02.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida a chave informada									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function	VldChv()

Local _lRet := .T.
 
If Empty(_cChvNFe) .OR. Len(Alltrim(_cChvNFe)) <> 44
	_lRet := .F.
	Aviso( "Chave da NFe" , "Informe a chave válida da NF-e !!!" , {"&Ok"} )
EndIf
//Alberto - 03/05/2012 - Chamado 242.552 -Validacao da chave da nf-e
//Composicao da chave  
_cEOL := CHR(13)+CHR(10)
_cUF    :=substr(_cChvNfe,1,2)
_cAAMM  :=substr(_cChvNfe,3,4)
_cCNPJ  :=substr(_cChvNfe,7,14)
_cModelo:=substr(_cChvNfe,21,2)
_cSerie :=substr(_cChvNfe,23,3)
_cNumNFE:=substr(_cChvNfe,26,9)
_cForma :=substr(_cChvNfe,35,1)
_cCodNum:=substr(_cChvNfe,36,43)
_cDigVer:=substr(_cChvNfe,44,1)
If SF1->F1_TIPO $ "B/D"
   _cCNPJF1:=  GetAdvFVal("SA1","A1_CGC",XFILIAL("SA1")+SF1->F1_FORNECE+SF1->F1_LOJA,1,"")     
Else
   _cCNPJF1:=  GetAdvFVal("SA2","A2_CGC",XFILIAL("SA2")+SF1->F1_FORNECE+SF1->F1_LOJA,1,"")     
   If _cCNPJ <> _cCNPJF1
		_lRet := .F.
	    _cMensagem:="CNPJ da nota fiscal digitada na chave invalida(posicao 7 a 20). Informar chave válida."+_cEOL
	    _cMensagem+="CNPJ da nota = " + alltrim(_cCNPJF1)+" - CNPJ na chave = "+ alltrim(_cCNPJ)+ _cEOL
		ALERT(_cMensagem)
   Endif 
Endif                                                         

If _cNumNFE<> SF1->F1_DOC
	_lRet := .F.
    _cMensagem:="Numero da nota fiscal digitada na chave invalida(posicao 26 a 34). Informar chave válida."+_cEOL
    _cMensagem+="Numero da nota = " + alltrim(SF1->F1_DOC)+" - Numero da nota na chave = "+ alltrim(_cNumNFE)+ _cEOL
	ALERT(_cMensagem)
Endif

_cCarInv := "	!@#$%¨&*()_+/?][{}"
_cRetString := ""
For _nX    := 1 To Len(_cChvNFe)
	_cChar := SubStr(_cChvNFe, _nX, 1)
	IF _cChar $ _cCarInv
	   _cRetString += SubStr(_cChvNFe, _nX, 1)
	Endif
Next _nX	   
If !empty(_cRetString)
	_lRet := .F.
    _cMensagem:="Caracter invalido digitado na chave. Informar chave válida."+_cEOL
    _cMensagem+="Caracter invalido: "+ alltrim(_cRetString)+ _cEOL
	ALERT(_cMensagem)
Endif


//Variavel deve conter o mesmo conteudo do retorno da funcao
_lChvOk := _lRet

Return _lRet
