#INCLUDE "PROTHEUS.CH"
#INCLUDE "GPEM013.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPEM013	³ Autor ³ Allyson M	                 ³ Data ³ 10/09/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ ROTINA PARA CHAMADA DO CALCULO DA DESONERACAO FOLHA	   	       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 		ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.		           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ Chamado   ³  Motivo da Alteracao			  	       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Renata      ³11/10/12³TFYFIW     ³Ajuste para gravar na tabela S033 c/tipo  ³±±
±±³            ³        ³           ³faturamento 2, qdo possuir apenas valor   ³±±
±±³            ³        ³           ³de produtos nao desonerados.			   ³±±
±±³Allyson M   ³23/10/12³TFZWSM     ³Ajuste para gravar na tabela S033 c/tipo  ³±±
±±³            ³        ³           ³faturamento 1, qdo nao ter base p/ calculo³±±
±±³Allyson M   ³12/11/12³TGCNK8     ³Ajuste p/ verificar o % da receita nao    ³±±
±±³            ³        ³           ³desonerada em relacao a receita total. O %³±±
±±³            ³        ³           ³nao pode ser menor ou igual a 5% p/ o cal-³±±
±±³            ³        ³           ³culo da contribuicao sobre a folha.	   ³±±
±±³Allyson M   ³26/11/12³TGEEZO     ³Ajuste p/ replicar o tratamento efetuado  ³±±
±±³            ³        ³           ³do calculo da contribuicao previdenciaria ³±±
±±³            ³        ³           ³patronal sobre aa folha (SRC) p/ o calculo³±±
±±³            ³        ³           ³sobre a 2a. parcela do 13o. salario (SRI).³±±
±±³Allyson M   ³23/01/13³TGLEDE     ³Ajuste na situacao que so ha uma nota de  ³±±
±±³            ³        ³           ³devolucao de um produto desonerado e que  ³±±
±±³            ³        ³           ³nao gravava o codigo de atividade.		   ³±±
±±³Allyson M   ³16/05/13³THELGF     ³Ajuste p/ nao considerar as bases folha e ³±±
±±³            ³        ³           ³e 13o. do dissidio na desoneracao.		   ³±±
±±³Mohanad Odeh³23/05/13³THDDLM     ³Inclusao da funcao AjustaSx1 para corrigir³±±
±±³            ³        ³           ³o tamanho das "FILIAIS DE/ATE"            ³±±
±±³Allyson M   ³10/09/13³THRKDZ     ³Ajuste p/ integracao com o SIGAFAT, devido³±±
±±³            ³        ³           ³criacao de novos campos na tabela TRB	   ³±±
±±³M. Silveira ³01/11/13³THVYIV     ³Ajuste na geracao da Renda Tp. 2 p/ tratar³±±
±±³            ³        ³           ³casos em que a Atividade gera V.Base zero.³±±
±±³M. Silveira ³14/11/13³THAQUC     ³Ajuste no LOG p/informar ao usuario quando³±±
±±³            ³        ³           ³a Aliq. reduzida nao sera aplicada devido ³±±
±±³            ³        ³           ³ao valor das receitas nao desoneradas.    ³±±
±±³Allyson M   ³22/11/13³TIAPMF     ³Ajuste na geracao da Receita Tipo 2 p/    ³±±
±±³            ³        ³           ³tratar casos gera base negativa.		   ³±±
±±³Allyson M   ³25/11/13³TIBJCZ     ³Ajuste na geracao da Receita Tipo 2 p/    ³±±
±±³            ³        ³           ³tratar casos em que ha devolucao		   ³±±
±±³M. Silveira ³20/12/13³TIBUY0     ³Correcao na validacao de devol./export. p/³±±
±±³            ³        ³           ³gerar a Receita Tipo 2 corretamente.      ³±±
±±|Gustavo M.  |24/01/14|TIGCUW		|Ajuste no retorno da funcao Fp_CodFol.	   ³±±
±±³Allyson M   ³07/04/14³TIHNY6     ³Ajuste p/ tratar nova opcao opcao de      ³±±
±±³            ³        ³           ³preenchimento do campo X14_RECFAT.		   ³±±
±±³Allyson M   ³01/09/14³TQBEOQ     ³Ajuste p/ considerar apenas os valores    ³±±
±±³            ³        ³           ³liquidos p/ o calculo.		   			   ³±±
±±³Allyson M   ³17/09/14³TQBEOQ     ³Ajuste p/ desconsiderar a devolucao de    ³±±
±±³            ³        ³           ³exportacao pois nao faz parte do calculo. ³±±
±±³Allyson M   ³09/03/15³TROUGI     ³Ajuste p/ verificar o MV_RAT0973 que ira  ³±±
±±³            ³        ³           ³definir se a contribuicao previdenciaria  ³±±
±±³            ³        ³           ³sobre a receita bruta sera gravada na SRC ³±±
±±³            ³        ³           ³rateada entre os funcionarios ou se sera  ³±±
±±³            ³        ³           ³gerada na SRZ durante a contabilizacao.   ³±±
±±³M. Silveira ³19/03/15³TROO13     ³Ajuste para gerar o Inss empresa (ID 148) ³±±
±±³            ³        ³           ³de semanalista proporcional a cada semana.³±±
±±|Claudinei S.|04/06/15|TRGETT     |Incluido tratamento para quando a empresa ³±±
±±|            |        |      	    |deixou de ser desonerada MV_FDESFOL.      ³±±
±±|Claudinei S.|16/06/15|TSGUD0     |Tratamento para calculo de INSS Empresa de³±±
±±|            |        |      	    |residentes no exterior.                   ³±±
±±³Allyson M   ³05/08/15³TSZHGL     ³Ajuste p/ efetuar o calculo corretamente  ³±±
±±³            ³        ³           ³quando o parametro MV_FDESFOL nao esta    ³±±
±±³            ³        ³           ³preenchido/nao existe 					   ³±±
±±³Allyson M   ³17/08/15³TSTVPZ     ³Ajuste p/ gravar a receita bruta na S033 e³±±
±±³            ³        ³           ³gravar a diferenca entre a receita bruta e³±±
±±³            ³        ³           ³liquida no novo campo da S033.			   ³±±
±±|Claudinei S.|25/08/15|TRGETT     |Incluido tratamento para gerar o ID 148   ³±±
±±|            |        |      	    |quando a empresa deixou de ser desonerada ³±±
±±|            |        |      	    |e o cRecFatEmp era S. 					   ³±±
±±³Cícero Alves³26/08/15³TRUVSW     ³Alteração para apresentar o valor total   ³±±
±±³            ³        ³           ³com a dedução das exportações.			   ³±±
±±³Cícero Alves³25/09/15³TTKSLK     ³Retira a alteração feita no Chamado TRUVSW³±±
±±³            ³        ³           ³e acrecentado duas linhas no log		   ³±±
±±³Allyson M   ³15/04/16³TUSTMO     ³Ajuste p/ gestao corporativa e MV_RAT0973 ³±±
±±³            ³        ³           ³ativo p/ considerar apenas o salario dos  ³±±
±±³            ³        ³           ³funcionarios da filial processada pois as ³±±
±±³            ³        ³           ³outras podem nao ter contribuicao sobre o ³±±
±±³            ³        ³           ³faturamento e ficaria incoerente gravar a ³±±
±±³            ³        ³           ³verba de contribuicao para os funcionarios³±±
±±³            ³        ³           ³dessa filial que nao possui contribuicao; ³±±
±±³            ³        ³           ³alem disso, foi adicionado validacao da   ³±±
±±³            ³        ³           ³regra dos 95%, para casos em que a receita³±±
±±³            ³        ³           ³desonerada seja maior que 95%, seja consi-³±±
±±³            ³        ³           ³derada a contribuicao sobre a receita nao ³±±
±±³            ³        ³           ³desonerada e caso a receita nao desonerada³±±
±±³            ³        ³           ³seja maior que 95%, nao haja gravacao da  ³±±
±±³            ³        ³           ³verba.  								   ³±±
±±³            ³        ³           ³Para performance, foi substituido o aEval ³±±
±±³            ³        ³           ³da variavel aTabS033 pelo For			   ³±±
±±³M. Silveira ³19/05/16³TUFESH     ³Ajuste para que a base antes da oneracao  ³±±
±±³            ³        ³           ³(ID 1385) seja considerada apenas quando  ³±±
±±³            ³        ³           ³houver salario de contribuicao do 13o.    ³±±
±±³Allyson M   ³20/06/16³TV8494     ³Ajuste p/ validar se a verba está com flag³±±
±±³            ³        ³           ³de deletada em aPd; isso ocorre quando a  ³±±
±±³            ³        ³           ³função de rateio é executada 			   ³±±
±±³Allyson M   ³04/07/16³TVIAV5     ³Ajuste p/ rateio do ID 0973 p/ considerar ³±±
±±³            ³        ³           ³todos os funcionarios da empresa ao inves ³±±
±±³            ³        ³           ³de efetuar verificacao filial a filial    ³±±
±±³            ³        ³TVMXUC     ³Ajuste p/ nao verificar o MV_RECDES na    ³±±
±±³            ³        ³           ³verificação da contribuição sobre a recei-³±±
±±³            ³        ³           ³ta não desonerada pois o conceito desse   ³±±
±±³            ³        ³           ³parametro somente deve ser aplicado no    ³±±
±±³            ³        ³           ³calculo sobre a folha   				   ³±±
±±³Allyson M   ³17/01/17³MRH-4298   ³Ajuste p/ desoneração de 13º p/ gerar o   ³±±
±±³            ³        ³           ³registro de 13/2016 na S033 quando não    ³±±
±±³            ³        ³           ³possui integração com faturamento		   ³±±
±±³Allyson M   ³30/01/17³MRH-5846   ³Ajuste p/ desoneração na verificação dos  ³±±
±±³            ³        ³           ³95% p/ considerar a receita não desonerada³±±
±±³            ³        ³           ³se a receita desonerada é >= 95% do total ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GPEM013() 

Local aArea			:= GetArea()
Local aButtons		:= {} 
Local aSays			:= {}
Local bProcesso 	:= { |oSelf| GPMProcessa(oSelf) }
Local cDescricao 	:= ""
Local nOpcao 		:= 0
         
Private aLog		:= {}
Private aTitle		:= {}
Private lAbortPrint := .F.
Private lVersao101 	:= ( GetRpoRelease("R1.1") )

Private cLayoutGC	:= FWSM0Layout(cEmpAnt)
Private lTemEmp		:= !Empty(FWSM0Layout(cEmpAnt, 1))
Private lTemGC		:= fIsCorpManage( FWGrpCompany() )
Private nIniEmp 	:= At("E", cLayoutGC)
Private nTamEmp		:= Len(FWSM0Layout(cEmpAnt, 1))

cCadastro := OemToAnsi(STR0001) //"Desoneração da Folha de Pagamento"

AjustaSX1()

Begin Sequence
	//Valida atualizacao de perguntas
	If !fValSX1()
		Aviso( STR0035, STR0036, {STR0037} ) //"Alerta"##"Execute a opção do compatibilizador referente a Criação do Grupo de Perguntas para Cálculo da Desoneração da Folha - 13º Salário. Para maiores informações, verifique respectivo Boletim Técnico."##"Ok"
		Break
	EndIf

	Pergunte("GPM013",.F.)
	cDescricao 	:= OemToAnsi(STR0002)//"Este programa atualiza, se configurado, a tabela auxiliar S033 - Faturamento Mensal com as informações da receita obtida no período. Também efetua a apuração da Contribuição Previdenciária Patronal"
	
	If lVersao101
		tNewProcess():New( "GPEM013" , cCadastro , bProcesso , cDescricao , "GPM013", , , , ,.T.,.T.  )  
	Else
		aAdd(aButtons, { 5, .T., { || Pergunte( "GPM013", .T. ) } } )
		aAdd(aButtons, { 1, .T., { |o| nOpcao := 1, IF( GPM013Ok(), FechaBatch(), nOpcao := 0 ) } } )
		aAdd(aButtons, { 2, .T., { |o| FechaBatch() } } )
	
		aAdd(aSays, OemToAnsi(STR0003) )//"Este programa atualiza, se configurado, a tabela auxiliar S033 - Faturamento Mensal"
		aAdd(aSays, OemToAnsi(STR0004) )//"com as informações da receita obtida no período."
		aAdd(aSays, OemToAnsi(STR0005) )//"Também efetua a apuração da Contribuição Previdenciária Patronal"
		
		FormBatch( cCadastro, aSays, aButtons )
	
		IF nOpcao == 1
			ProcGpe( {|lEnd| GPMProcessa()},,,.T. )
		EndIf
	EndIf
	
	fMakeLog(aLog,aTitle,,,STR0006,OemToAnsi(STR0007),"M","P",,.F.) //"Desonera"##"Log de Ocorrências do Cálculo"
End Sequence

RestArea( aArea )

Return()

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o	   ³ GPMProcessa ³ Autor ³ Equipe de RH    	  ³ Data ³10/09/2012³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³ Confirmar as Configuracoes dos Parametros                  ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³ GPMProcessa(oSelf)											³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³                                                            ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso	   ³ Generico 												    ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function GPMProcessa(oSelf)

Local aArea			:= GetArea()
Local aAreaSM0	 	:= SM0->( GetArea() )
Local aAuxS033		:= {}
Local aCalcDes		:= {}
Local aCargFil		:= FwLoadSM0()
Local aCateg		:= {}
Local aFilProc	 	:= {}
Local aSrcFields	:= SRC->( dbStruct() ) 
Local aSriFields	:= SRI->( dbStruct() ) 
Local aTab13Sal  	:= {}
Local aTabInss	 	:= {}
Local aTabS033	 	:= {}
Local aLctoSem 		:= {}
Local aTabOner		:= {}
Local cAliasFat	 	:= ""
Local cAliasTMP 	:= "QNRO"
Local cAliasSRA		:= "SRA"
Local cAliasSRI		:= "SRI"
Local cCatQuery		:= 0
Local cCposQuery	:= ""
Local cCateg	 	:= ""
Local cChave	 	:= ""
Local cCodEmp	 	:= SM0->M0_CODIGO
Local cFilialDe  	:= ""
Local cFilialAte 	:= ""
Local cFolMes 	 	:= GetMv( "MV_FOLMES",,Space(08) ) 
Local cLastEmp		:= "_cLastEmp"
Local cLastFil		:= "_cLastFil"
Local cLimRef		:= Str( Val( SubStr( cFolMes, 1, 4 ) ) - 1, 4 ) + "12"
Local cMatDe	 	:= ""
Local cMatAte	 	:= ""
Local cMesAno		:= SubStr( cFolMes, 5, 2 ) + SubStr( cFolMes, 1, 4 )
Local cOneFol		:= SuperGetMV("MV_FDESFOL",.F.,"999912")
Local cRecFatEmp 	:= ""
Local cRefAux		:= SubStr( cFolMes, 1, 4 ) + "11"
Local cSvFilAnt 	:= cFilAnt
Local cTextoLog		:= ""
Local cTextoLog1	:= ""
Local cTipFat	 	:= ""
Local cTpC			:= ""
Local cWhere		:= ""
Local cWherePd		:= ""
Local dDataPg		:= cToD("//")
Local dDataRef	 	:= cToD("//")
Local lAliqPad		:= .F.
Local lFirst		:= .T.
Local lGera			:= .T.
Local lItemClVl 	:= ( SuperGetMv( "MV_ITMCLVL", .F., "2" ) $ "1*3" )
Local lLogRec		:= .F.
Local lLogRec13		:= .F.
Local lRatDes 	 	:= SuperGetMv( "MV_RAT0973", .F., .F. ) 
Local lRatProv 	 	:= ( SuperGetMv("MV_RATPROV", .F., "N") == "S" )
Local lRecDesTot 	:= .F.
Local lTemClvl		:= ( SRA->( FieldPos( "RA_CLVL" ) ) != 0 )
Local lTemInssAut	:= ( SRA->( FieldPos( "RA_INSSAUT" ) ) != 0 )
Local lTemItem		:= ( SRA->( FieldPos( "RA_ITEM" ) ) != 0 )
Local lOnera		:= .F.
Local nPosOnera 	:= 0
Local nAliq		 	:= 0
Local nAv13Des     	:= 0
Local nAv13Resc   	:= 0
Local nBasDes     	:= 0
Local nBase318     	:= 0
Local nBaseInss     := 0
Local nCalc			:= 0
Local nCont			:= 0
Local nCont13		:= 0
Local nCont973		:= 0
Local nContPd		:= 0
Local nContInss		:= 0
Local nContr		:= 0
Local nContrib		:= 0
Local nEmpFatDes	:= 0
Local nEmpFatFol	:= 0
Local nEmpFatTot	:= 0	
Local nFatBas    	:= 0
Local nFatExc    	:= 0
Local nFatExp    	:= 0
Local nFatFol    	:= 0
Local nFatRecB	 	:= 0
Local nFatRecL	 	:= 0
Local nFatTot		:= 0
Local nFatTotDev	:= 0
Local nFatTotExp	:= 0
Local nFatTotLiq	:= 0
Local nField		:= 0
Local nFilial	 	:= 0
Local nProp	 		:= 0
Local nPer13Sal		:= 0
Local nPerFatEmp	:= 0
Local nRecBruto		:= 0
Local nRecDes		:= 0
Local nExport 		:= 0  // Total das exportações 
Local nRecOut		:= 0
Local nReg			:= 0
Local nPos			:= 0
Local nRegProc		:= 0
Local nSalCont		:= 0
Local nSalCon13		:= 0
Local nTotSem		:= 0
Local nSrcFields 	:= Len( aSrcFields )
Local nSriFields 	:= Len( aSriFields )
Local nTot318		:= 0
Local nTot973		:= 0
Local nTotCLiq		:= 0
Local nTotCont		:= 0
Local nTotDev		:= 0
Local nTotExp		:= 0
Local nTotImp		:= 0
Local nTpContr	 	:= 0
Local nValor		:= 0
Local nVlAux		:= 0
Local nFatRecAux	:= 0
Local nVerFatFin 	:= 0
Local nVl13Des     	:= 0
Local nVl13Resc   	:= 0
Local nValDev 		:= 0
Local nValExp 		:= 0

Private aCodFol		:= {}
Private aEncM013	:= {}
Private aPd			:= {}
Private aPdv		:= {}
Private aRateio		:= {}
Private cAliasSRC	:= "SRC"
Private cSemana 	:= ""
Private lDissidio 	:= .F.
Private lUsaTop  	:= ( IfDefTop() .And. TcSrvType() != "AS/400" )

lEncPatro	:= If( Type("lEncPatro") == "U", .T., lEncPatro)

Aadd( aTitle, OemToAnsi( STR0012 ) )//"Log do Cálculo da Contribuição Previdenciária Patronal"
Aadd( aLog	, {} )
Aadd( aTitle, OemToAnsi( STR0013 ) )//"Avisos"
Aadd( aLog	, {} )
Aadd( aTitle, OemToAnsi( STR0034 ) )//"Log do Cálculo da Contribuição Previdenciária Patronal - 13º Salário"
Aadd( aLog	, {} )

cFilialDe  	:= mv_par01//	Filial De
cFilialAte 	:= mv_par02//	Filial Ate
cMatDe	 	:= mv_par03//	Matricula De
cMatAte	 	:= mv_par04//	Matricula Ate
cCateg	 	:= mv_par05//  	Categorias a serem calculadas
nVerFatFin 	:= mv_par06// 	Vericar Faturamento-Financeiro (1-Nao; 2-Faturamento; 3-Financeiro; 4-Ambos)
nCalc		:= mv_par07// 	Calcular sobre (1-Folha; 2-13o. Salario)

//Monta variavel dDataRef da data de competencia em aberto p/ busca do fCarrTab
dDataRef := cToD( "01/" + SubStr( cFolMes, 5, 2 ) + "/" + SubStr( cFolMes, 1, 4 ) )
//Chama fCarrTab para carregar tabela auxiliar S033
fCarrTab( @aTabS033, "S033", dDataRef )
//Chama fCarrTab para recarregar tabela auxiliar S033 - 13o. salario
fCarrTab( @aTab13Sal, "S033", , SubStr( cFolMes, 1, 4 ) + "13" )

//Se for calculo da folha, verificar faturamento e/ou financeiro
If nCalc == 1 .And. nVerFatFin != 1
	//Monta o array das filiais a processar.
	aEval( aCargFil, { |aCargFil| If( aCargFil[1] == cCodEmp .And. aCargFil[2] >= cFilialDe .And. aCargFil[2] <= cFilialAte, aAdd(aFilProc, { aCargFil[2] } ), Nil ) } )

	//Verifica todas as filiais que foram selecionadas no processamento, 
	//para validar se possuem registro na tabela auxiliar S033
	For nFilial := 1 To Len( aFilProc )
		//Reinicializa variaveis
		nAliq	 	:= 0
		nContr		:= 0
		nFatTot	 	:= 0
		nFatTotDev	:= 0
		nFatTotExp	:= 0
		nFatTotLiq	:= 0
		nFatRecB 	:= 0
		nFatRecL 	:= 0
		nFatExc 	:= 0
		nFatExp 	:= 0
		nFatBas		:= 0
		nTotCLiq 	:= 0 
		nTotCont 	:= 0 
		nTotDev 	:= 0 
		nTotExp 	:= 0 
		nTotImp 	:= 0 
		nVlAux	 	:= 0 
		nFatRecAux	:= 0
		nValDev 	:= 0
		nValExp 	:= 0
		//Busca no parametro 14 se a empresa recolhe contribuicao previdenciaria sobre a receita (X14_RECFAT)
		If fInssEmp( aFilProc[nFilial, 1], @aTabInss, Nil, cFolMes )
			//Verifica os dois tipos de contrato
			For nTpContr := 1 To 2
				cRecFatEmp 	:= aTabInss[27, nTpContr]//X14_RECFAT
				//Se recolher sobre o faturamento ou for recolhimento misto
				If cRecFatEmp $ "S*M*C"
	            	//Se nao encontrar registros para a filial, verificar as funcoes das integracoes
	            	If ( aScan( aTabS033, {|x| x[2] == aFilProc[nFilial, 1] } ) == 0 )
		            	//Se somente verifica Financeiro
		            	If nVerFatFin == 3
							//Entra na funcao do Financeiro para buscar os valores dos titulos de acordo
							//com a filial logada. A funcao nao permite passar a filial como parametro
							//entao a variavel cFilAnt sera alterada de acordo com a filial em processamento.
							//A funcao retorna o valor das receitas financeiras.					
							cSvFilAnt := cFilAnt
							cFilAnt	  := aFilProc[nFilial, 1]
							nFatTot   := FTotF100( Val( SubStr( cFolMes, 5, 2 ) ), Val( SubStr( cFolMes, 1, 4 ) ) )
							cFilAnt	  := cSvFilAnt
			                //Grava o registro da receito de tipo 2
							If nFatTot > 0
								fGravaS033( aFilProc[nFilial, 1], cFolMes, Nil, "2", nFatTot, 0.00, 0.00, nFatTot, 0.00, 0.00, aTabS033 )					
							EndIf	            	
				            cTextoLog := STR0014 + SubStr( cFolMes, 5, 2 )  +  SubStr( cFolMes, 1, 4 ) + STR0016//"- Verifique a tabela do Financeiro FINDES"##" gravada na pasta system"
							IF aScan( aLog[2], {|x| x == cTextoLog } ) == 0
								aAdd( aLog[2], cTextoLog )
							EndIF		
		            	//Se verifica Faturamento e/ou Financeiro
		            	Else
							//Entra na funcao do Faturamento para buscar os valores das notas fiscais de saida
							//na tabela SD2 para verificar o faturamento da filial na competencia. A funcao
							//do faturamento retorna os dados gravados em um alias temporario
							cSvFilAnt := cFilAnt
							cFilAnt	  := aFilProc[nFilial, 1]
							cAliasFat := RhInssPat( cMesAno, aFilProc[nFilial, 1] )
							cFilAnt	  := cSvFilAnt
							If !Empty( cAliasFat )
								dbSelectArea( cAliasFat )
								(cAliasFat)->( dbGoTop() )
								While (cAliasFat)->( !EoF() )
					                cCodAti		:= (cAliasFat)->CODATV
					                cTipFat 	:= "1"
					                nAliq		:= SpedPCCG1( cCodAti, dDataRef )
					                nFatTot 	:= (cAliasFat)->TOTAL 		// Total
					                nFatTotLiq 	:= (cAliasFat)->TOTALLIQ	// Total
					                nFatTotDev 	:= (cAliasFat)->TOTLIQDEV	// Total devolucao
					                nFatTotExp 	:= (cAliasFat)->TOTLIQEXP  	// Total exportacao
					                nFatRecB	:= (cAliasFat)->TOTCODAT	// Total do codigo de atividade bruto
					                nFatRecL	:= (cAliasFat)->TCODATLQ	// Total do codigo de atividade liquido
					                nFatExc		:= (cAliasFat)->TCATVDEV	// Total devolucoes do codigo de atividade
					                nFatExp		:= (cAliasFat)->TLQCATVEXP// Total exportacoes do codigo de atividade
					                nFatBas 	:= (cAliasFat)->TCDEVEXP 	// Total codigo de atividade - devolucoes - exportacoes (base calculo)
                                    //Calcula a contribuicao com base na aliquota encontrada
					                If nAliq > 0
						                nContr	:= ( nFatBas * ( nAliq/100 ) )
						  			EndIf
					                //Grava a informacao do recolhimento devido na tabela auxiliar S033.
									If nFatBas > 0
										fGravaS033( aFilProc[nFilial, 1], cFolMes, cCodAti, cTipFat, nFatBas, nAliq, nContr, nFatRecB, nFatExc, nFatExp, aTabS033, nFatRecB - nFatRecL )
										//Chama fCarrTab para recarregar tabela auxiliar S033
										aTabS033 := {}
										fCarrTab( @aTabS033, "S033", dDataRef )
									Else
									 //Senao tiver faturamento com produtos com cod atividade, mas tiver algum faturamento gravar tabela S033, com tipo 2 (produtos nao desonerados)
										If nFatTot > 0 .Or. nFatTotDev > 0 
											If Empty(cCodAti) 
												cTipFat 	:= "2"
											Else
												cTipFat 	:= "1"
											EndIf
											fGravaS033( aFilProc[nFilial, 1], cFolMes, cCodAti, cTipFat, nFatBas, nAliq, nContr, nFatRecB, nFatExc, nFatExp, aTabS033, nFatRecB - nFatRecL )
											//Chama fCarrTab para recarregar tabela auxiliar S033
											aTabS033 := {}
											fCarrTab( @aTabS033, "S033", dDataRef )   
										EndIf
									EndIf
									
									//Caso algum Codigo de Atividade fique com valor Base zerado devido exportacoes e devolucoes, ou no caso 
									//de haver somente valores nao desonerados, o total da atividade processada sera atribuido a variavel 
									//auxiliar nFatRecAux para posterior deducao do Total Geral para que o valor da Receita Tipo 2 saia correto
									nFatRecAux += If( nFatBas == 0, nFatTotLiq, 0 )
									
									(cAliasFat)->( dbSkip() )
								End While
								//Faz a totalizacao da faturamento da filial gravadas na tabela S033
								For nCont := 1 To Len(aTabS033)
									If aFilProc[nFilial, 1] + "1" == aTabS033[nCont, 2] + aTabS033[nCont, 6]
										nTotCont += aTabS033[nCont, 10]
										nTotCLiq += aTabS033[nCont, 7]
										nTotDev	 += aTabS033[nCont, 11]
										nTotExp	 += aTabS033[nCont, 12]
										nTotImp	 += aTabS033[nCont, 13]
									EndIf
								Next nCont
								//Entra na funcao do Financeiro para buscar os valores dos titulos de acordo
								//com a filial logada. A funcao nao permite passar a filial como parametro
								//entao a variavel cFilAnt sera alterada de acordo com a filial em processamento.
								//A funcao retorna o valor da receita total.						
								If nVerFatFin == 4
									cSvFilAnt := cFilAnt
									cFilAnt	  := aFilProc[nFilial, 1]
									nVlAux    := FTotF100( Val( SubStr( cFolMes, 5, 2 ) ), Val( SubStr( cFolMes, 1, 4 ) ) )
									nFatTot   += nVlAux
									nFatTotLiq+= nVlAux
									cFilAnt	  := cSvFilAnt
						            cTextoLog := STR0014 + SubStr( cFolMes, 5, 2 )  +  SubStr( cFolMes, 1, 4 ) + STR0016//"- Verifique a tabela do Financeiro FINDES"##" gravada na pasta system"
									IF aScan( aLog[2], {|x| x == cTextoLog } ) == 0
										aAdd( aLog[2], cTextoLog )
									EndIF
								EndIf
								//Se o total de faturamento da filial for maior do que os registros gravados
								//significa que ha faturamento de atividades que nao estao enquadradas na Lei
								//Esse registro deve ser gravado na tabela auxiliar com o tipo de receita 2
								nValDev := If( nFatTotDev > nTotDev, nFatTotDev, nTotDev )
								nValExp := If( nFatTotExp > nTotExp, nFatTotExp, nTotExp )
								
								If nFatTotLiq - nValDev - nValExp >= nTotCLiq .And. ( ( nFatTotLiq - nTotCLiq - nFatRecAux - ( nValDev - nTotDev ) - ( nValExp - nTotExp ) ) > 0 .Or. ( nFatTot - nTotCont ) > 0 )
									fGravaS033( aFilProc[nFilial, 1], cFolMes, Nil, "2", ( nFatTotLiq - nTotCLiq - nValExp - nValDev ), 0.00, 0.00, ( nFatTot - nTotCont ), ( nValDev - nTotDev ), ( nValExp - nTotExp ), aTabS033, ( nFatTot - nFatTotLiq - nTotImp ) )
								EndIf

								(cAliasFat)->( dbCloseArea() )
					            cTextoLog := STR0015 + SubStr( cFolMes, 5, 2 )  +  SubStr( cFolMes, 1, 4 ) + STR0016 //"- Verifique a tabela do Faturamento FATDES"##" gravada na pasta system"
								IF aScan( aLog[2], {|x| x == cTextoLog } ) == 0
									aAdd( aLog[2], cTextoLog )
								EndIF
							EndIf
						EndIf			            	
		            	//Sai do For dos tipos de contratos pois ja alimentou a S033 com os valores da competencia
		            	Exit
	            	Else
			            cTextoLog := STR0017 + aFilProc[nFilial, 1] + OemToAnsi(STR0018)//"- Filial: "##" já possui informações na tabela S033. Verifique os registros existentes."
						IF aScan( aLog[2], {|x| x == cTextoLog } ) == 0
							aAdd( aLog[2], cTextoLog )
						EndIF
	            	EndIf
				EndIf
			Next nTpContr	
		EndIf
	Next nFilial

	//Chama fCarrTab para recarregar tabela auxiliar S033
	aTabS033 := {}
	fCarrTab( @aTabS033, "S033", dDataRef )
ElseIf nCalc == 2 .And. nVerFatFin == 1 .And. Empty(aTab13Sal)
	//Faz a busca dos valores da S033 de dezembro do ano anterior até novembro do ano atual
	//para geração do registro de 13/2016 para uso no cálculo da desoneração do 13º salário
	While cRefAux >= cLimRef
		aTabS033 := {}
		fCarrTab( @aTabS033, "S033", , cRefAux )
		
		For nCont := 1 To Len(aTabS033)
			If ( nPosAux := aScan(aAuxS033, {|x| x[1] + x[2] == aTabS033[nCont, 2] + aTabS033[nCont, 5] }) ) == 0
				aAdd( aAuxS033, { aTabS033[nCont, 2], aTabS033[nCont, 5], aTabS033[nCont, 7], aTabS033[nCont, 8], aTabS033[nCont, 9], aTabS033[nCont, 10], aTabS033[nCont, 11], aTabS033[nCont, 12], aTabS033[nCont, 13]  } )
			Else
				aAuxS033[nPosAux, 3] += aTabS033[nCont, 07]
				aAuxS033[nPosAux, 5] += aTabS033[nCont, 09]
				aAuxS033[nPosAux, 6] += aTabS033[nCont, 10]
				aAuxS033[nPosAux, 7] += aTabS033[nCont, 11]
				aAuxS033[nPosAux, 8] += aTabS033[nCont, 12]
				aAuxS033[nPosAux, 9] += aTabS033[nCont, 13]
			EndIf 
		Next nCont
		
		cRefAux := SubMesAno( cRefAux )	
	End While

	//Grava o registro 13/2016 na S033
	For nCont := 1 To Len(aAuxS033)
		fGravaS033( aAuxS033[nCont, 1], SubStr(cFolMes, 1, 4) + "13", aAuxS033[nCont, 2], If(!Empty(aAuxS033[nCont, 2]), "1", "2"), aAuxS033[nCont, 3], aAuxS033[nCont, 4], aAuxS033[nCont, 5], aAuxS033[nCont, 6], aAuxS033[nCont, 7], aAuxS033[nCont, 8], aTabS033, aAuxS033[nCont, 9] )
	Next nCont	

	//Chama fCarrTab para recarregar tabela auxiliar S033 - 13o. salario
	fCarrTab( @aTab13Sal, "S033", , SubStr( cFolMes, 1, 4 ) + "13" )
EndIf

dbSelectArea("SRC")
If lItemClVl
	SRC->( dbSetOrder( RetOrdem( "SRC", "RC_FILIAL+RC_MAT+RC_PD+RC_CC+RC_ITEM+RC_CLVL+RC_SEMANA+RC_SEQ" ) ) )
Else
	SRC->( dbSetOrder( RetOrdem( "SRC", "RC_FILIAL+RC_MAT+RC_PD+RC_CC+RC_SEMANA+RC_SEQ" ) ) )
EndIf

If lUsaTop
	cAliasSRA 	:= "QSRA"
	If ( Select( cAliasSRA ) > 0 )
		( cAliasSRA )->( dbCloseArea() )
	EndIf 
	cCposQuery 	:= "SRA.RA_FILIAL, SRA.RA_MAT, SRA.RA_NOME, SRA.RA_CC, SRA.RA_CATFUNC, SRA.RA_TPCONTR"
	If lTemInssAut
		cCposQuery += ", SRA.RA_INSSAUT"
	EndIf
	If lTemItem
		cCposQuery += ", SRA.RA_ITEM"				
	EndIf
	If lTemClvl
		cCposQuery += ", SRA.RA_CLVL"		
	EndIf
	cCposQuery := "% " + cCposQuery + " %"
	cCatQuery   := "%"

	For nReg := 1 to Len(cCateg) 
		If Subs(cCateg,nReg,1) # "*" .and. Subs(cCateg,nReg,1) # " "
			aAdd(aCateg,Subs(cCateg,nReg,1))
		Endif
		cCatQuery += "'"+Subs(cCateg,nReg,1)+"'"
		If ( nReg+1 ) <= Len(cCateg)
			cCatQuery += "," 
		Endif
	Next nReg

	cCatQuery += "%"		
	
	BeginSql alias cAliasSRA
		SELECT %exp:cCposQuery%
		FROM %table:SRA% SRA
		WHERE  SRA.RA_FILIAL BETWEEN %exp:cFilialDe% AND %exp:cFilialAte% 
			   AND SRA.RA_MAT BETWEEN %exp:cMatDe% AND %exp:cMatAte%
			   AND SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%) 
			   AND SRA.%notDel%
		ORDER BY SRA.RA_FILIAL, SRA.RA_MAT 
	EndSql

	BeginSql alias cAliasTMP
		SELECT COUNT(*) as NROREG 
		FROM %table:SRA% SRA
		WHERE  SRA.RA_FILIAL BETWEEN %exp:cFilialDe% AND %exp:cFilialAte% 
			   AND SRA.RA_MAT BETWEEN %exp:cMatDe% AND %exp:cMatAte%
			   AND SRA.RA_CATFUNC IN (%exp:Upper(cCatQuery)%) 
   			   AND SRA.%notDel%
	EndSql

	While (cAliasTMP)->( !Eof() )
		nRegProc += (cAliasTMP)->(NROREG)
		(cAliasTMP)->( dbSkip() )
	Enddo        
	( cAliasTMP )->( dbCloseArea() )
Else
	dbSelectArea( "SRA" )
	nRegProc := (cAliasSRA)->( RecCount() )		
	( cAliasSRA )->( dbGoTop() )
EndIf

//Inicia a regua de processamento
If lVersao101
	oSelf:SaveLog( STR0001 + " - " + STR0008 ) //"Desoneração da Folha de Pagamento"##"Inicio do processamento"
	oSelf:SetRegua1(nRegProc) 
Else	
	GPProcRegua(nRegProc)
EndIf

If lUsaTop
	cCposQuery := "% "
	If nCalc == 1
	  	For nField := 1 To nSrcFields
			cCposQuery += aSrcFields[ nField , 01 ] + ", "
		Next nField
	Else
  		For nField := 1 To nSriFields
			cCposQuery += aSriFields[ nField , 01 ] + ", "
		Next nField
	EndIf
	cCposQuery += "R_E_C_N_O_ RECNO %"
EndIf

Begin Sequence
	//Faz o While dos funcionarios selecionadas na parametrizacao
	While ( cAliasSRA )->( !EoF() .And. ( cAliasSRA )->RA_FILIAL + ( cAliasSRA )->RA_MAT <= cFilialAte + cMatAte )
		//Aborta o Calculo
		If lVersao101
			If oSelf:lEnd 
				Break
			EndIf
		Else
			If lAbortPrint
				Break
			Endif
	  	EndIf

		//Valida categoria do funcionario	
		If !( ( cAliasSRA )->RA_CATFUNC $ cCateg )
			( cAliasSRA )->( dbSkip() )
			Loop
		Endif

	    //Atualiza regua de processamento
		If lVersao101
			oSelf:IncRegua1( OemToAnsi(STR0019) + ( cAliasSRA )->RA_FILIAL + " - " + ( cAliasSRA )->RA_MAT + " - " + ( cAliasSRA )->RA_NOME )//"Verificando o funcionário: "
	    Else
   			GPIncProc( ( cAliasSRA )->RA_FILIAL + " - " + ( cAliasSRA )->RA_MAT + " - " + ( cAliasSRA )->RA_NOME )
        EndIf

        //Se a filial for diferente da interior, carrega codigo de verbas e parametro 14
		If cLastFil != ( cAliasSRA )->RA_FILIAL
			cFilAnt	 := ( cAliasSRA )->RA_FILIAL
			cLastFil := ( cAliasSRA )->RA_FILIAL
			If !FP_CODFOL( @aCodFol, ( cAliasSRA )->RA_FILIAL )
				( cAliasSRA )->( dbSkip() )
				Loop
			Endif
			fInssEmp( ( cAliasSRA )->RA_FILIAL, @aTabInss, Nil, cFolMes )
			If lUsaTop
				If nCalc == 1
					cWherePd := " SRC.RC_PD IN ('" + aCodFol[013,1] + "', '" + aCodFol[014,1] + "', '" + aCodFol[019,1] + "', '" + aCodFol[020,1] + "', '" +;
												aCodFol[114,1] + "', '" + aCodFol[221,1] + "', '" + aCodFol[225,1] + "', '" + aCodFol[318,1] + "', '" +;
												aCodFol[350,1] + "', '" + aCodFol[353,1] + "', '" + aCodFol[991,1] + "', '" + aCodFol[1385,1] + "' ) ) "
				Else
					cWherePd := " SRI.RI_PD IN ('" + aCodFol[019,1] + "', '" + aCodFol[020,1] + "', '" + aCodFol[024,1] + "', '" + aCodFol[991,1] + "', '" +;
												aCodFol[1385,1] + "' ) ) "
				EndIf
			EndIf
		EndIf
        
		If Empty(aCodFol)
			( cAliasSRA )->( dbSkip() )
		   Loop
		Endif

		If cLastEmp != FwCodEmp()
			cLastEmp	:= FwCodEmp()
			lFirst	 	:= .T.
			lLogRec 	:= .F.
			lLogRec13 	:= .F.
			nBasDes	 	:= 0
			nEmpFatDes	:= 0
			nEmpFatFol	:= 0
			nEmpFatTot	:= 0	
			nFatFol	 	:= 0
			nTot973	 	:= 0
		EndIf

		//Reinicializa variaveis
		aEncM013	:= {}
		aPd			:= {}
		aLctoSem	:= {}
		cSemana		:= "  "
		cTpC		:= If( ( cAliasSRA )->RA_TPCONTR $ " *1", "1", "2" )
		cRecFatEmp 	:= aTabInss[27, Val( cTpC )]//X14_RECFAT
		nAv13Des 	:= 0
		nAv13Resc	:= 0
		nBase318	:= 0
		nBaseINSS	:= 0
		nSalCont    := 0
		nSalCon13	:= 0
		nValBasInss	:= 0
		nVl13Des	:= 0
		nVl13Resc	:= 0
		nTotSem		:= 0

        //Somente faz o calculo quando recolher a contribuicao previdenciaria sobre o faturamento
		If (cRecFatEmp $ "S*M*C" .And. (cFolMes <= cOneFol .Or. Empty(cOneFol) )) .Or. (cFolmes > cOneFol .And. !Empty(cOneFol) .And. SubStr(cOneFol,1,4) == SubStr(cFolMes,1,4)  )
			//Se for calculo sobre folha
			If nCalc == 1
				If lUsaTop
					cAliasSRC 	:= "QSRCDES"
					If ( Select( cAliasSRC ) > 0 )
						( cAliasSRC )->( dbCloseArea() )
					EndIf 

					cWhere	:=	" ( SRC.RC_FILIAL = '" + ( cAliasSRA )->RA_FILIAL + "' AND SRC.RC_MAT = '" + ( cAliasSRA )->RA_MAT + "' AND "
					cWhere	+= cWherePd
					cWhere	:= "%" + cWhere + "%"
					
					BeginSql alias cAliasSRC
						SELECT %exp:cCposQuery%
						FROM %table:SRC% SRC
						WHERE  %exp:cWhere%
			   				   AND SRC.%notDel%
						ORDER BY SRC.RC_FILIAL, SRC.RC_MAT, SRC.RC_PD 
					EndSql
	
					For nField := 1 To nSrcFields
						IF !( aSrcFields[ nField , 02 ] == "C" )
							TcSetField(cAliasSRC,aSrcFields[nField,01],aSrcFields[nField,02],aSrcFields[nField,03],aSrcFields[nField,04])
						EndIF
					Next nField 
				Else
					dbSelectArea( cAliasSRC )
					( cAliasSRC )->( dbGoTop() )
					( cAliasSRC )->( dbSeek( ( cAliasSRA )->RA_FILIAL + ( cAliasSRA )->RA_MAT ) )  
				EndIf
	       
				//Faz o While dos lancamentos mensais do funcionario para encontrar a base de calculo
				//para apuracao da contribuicao previdenciaria
				While ( cAliasSRC )->( !EoF() .And. ( cAliasSRC )->RC_FILIAL + ( cAliasSRC )->RC_MAT == ( cAliasSRA )->RA_FILIAL + ( cAliasSRA )->RA_MAT )
					If ( cAliasSRC )->RC_PD == aCodFol[013,1]//Sal Contr. Ate Limite Base
					    nSalCont +=  ( cAliasSRC )->RC_VALOR
					ElseIf ( cAliasSRC )->RC_PD == aCodFol[014,1]//Sal Contr. Acima Limite Base
						nSalCont +=  ( cAliasSRC )->RC_VALOR
					ElseIf ( cAliasSRC )->RC_PD == aCodFol[019,1]//Base Inss Ate Lim p/ 13o. Sal.
						nSalCon13 +=  ( cAliasSRC )->RC_VALOR
					ElseIf ( cAliasSRC )->RC_PD == aCodFol[020,1]//Base Inss Aci Lim p/ 13o. Sal.
						nSalCon13 +=  ( cAliasSRC )->RC_VALOR
					ElseIf ( cAliasSRC )->RC_PD == aCodFol[114,1]//13§ na Indenizacao Rescisao
						nAv13Resc  :=  Int( ( cAliasSRC )->RC_HORAS )
						nVl13Resc  :=  ( cAliasSRC )->RC_VALOR
					ElseIf ( cAliasSRC )->RC_PD == aCodFol[221,1]//Base Inss Aut./Pro-Labore 15%
						nSalCont +=  ( cAliasSRC )->RC_VALOR
					ElseIf ( cAliasSRC )->RC_PD == aCodFol[225,1]//Base Inss Aut./Pro-Labore 20%
						nSalCont +=  ( cAliasSRC )->RC_VALOR
					ElseIf ( cAliasSRC )->RC_PD == aCodFol[318,1]//Salario do Mes
						cSemana		:= ( cAliasSRC )->RC_SEMANA
						dDataPg 	:= ( cAliasSRC )->RC_DATA
						nBase318	+= ( cAliasSRC )->RC_VALOR
					ElseIf ( cAliasSRC )->RC_PD == aCodFol[350,1]//Base do INSS P.FISICA
						nSalCont +=  ( cAliasSRC )->RC_VALOR
					ElseIf ( cAliasSRC )->RC_PD == aCodFol[353,1]//Base de INSS P.JURIDICA
						nSalCont +=  ( cAliasSRC )->RC_VALOR
					ElseIf ( cAliasSRC )->RC_PD == aCodFol[991,1]//Base Inss Antes Desoneracao p/ 13o. Sal.
						nAv13Des  :=  Int( ( cAliasSRC )->RC_HORAS )
						nVl13Des  :=  ( cAliasSRC )->RC_VALOR
					ElseIf ( cAliasSRC )->RC_PD == aCodFol[1385,1]//Base Inss Antes Oneracao p/ 13o. Sal.
						lOnera := .T.
						nVl13Des +=  ( cAliasSRC )->RC_VALOR                    
                	Endif
                	
					If !Empty( ( cAliasSRC )->RC_SEMANA )
						nPos := Ascan(aLctoSem, {|x|x[1] == ( cAliasSRC )->RC_SEMANA })
						If nPos == 0
							aAdd( aLctoSem, { (cAliasSRC)->RC_SEMANA, (cAliasSRC)->RC_VALOR, (cAliasSRC)->RC_DATA } )
						Else
							aLctoSem[nPos,02] += (cAliasSRC)->RC_VALOR
						EndIf 
						nTotSem += (cAliasSRC)->RC_VALOR
					EndIf					
					
					( cAliasSRC )->( !dbSkip() )
				End While
	
				//Calcula a aliquota reduzida que sera aplicada na base do INSS e os valores das receitas
				aCalcDes 	:= fPerFatEmp( cRecFatEmp, 0, aTabInss[ 1, Val( cTpC ) ], aTabS033, Nil, Nil, cLastEmp )
				nPerFatEmp 	:= aCalcDes[1]//Aliquota reduzida
				nRecOut		:= aCalcDes[2]//Receitas de outras atividades
				nRecBruto	:= aCalcDes[3]//Receita bruta
				nRecDes		:= aCalcDes[4]//Receitas de atividades desoneradas
				nExport		:= aCalcDes[5]//total das exportações 
				lAliqPad	:= nPerFatEmp == aTabInss[ 1, Val( cTpC ) ] //Indica que sera aplicada a aliquota padrao

				If lOnera .Or. (cRecFatEmp $ "S*M*C" .And. (cFolMes <= cOneFol .Or. Empty(cOneFol) ))
					If cFolMes > cOnefol .And. !Empty(cOneFol) .And. SubStr(cOneFol,1,4) == SubStr(cFolMes,1,4)
						//Carrega a tabela S033 com a data do parametro MV_FDESFOL para encontrar o cRecFatEmp da epoca.
						fCarrTab( @aTabOner, "S033", , cOneFol )
						nPosOnera := Ascan(aTabOner, { |X| X[6] == "2" })
						If nPosOnera > 0
							//Empresa atualmente nao e desonerada mas ja foi desonerada mista
							cRecFatEmp := "oM"
						Else
							////Empresa atualmente nao e desonerada mas ja foi desonerada exclusivamente sobre o faturamento
							cRecFatEmp := "oS"
						Endif			
					EndIf
					//
					//Cria o resumo das bases de calculo utilizadas para encontrar a aliquota reduzida no calculo misto
					If (cRecFatEmp $ "M*C*oM" .And. !lLogRec)
						lLogRec := .T.
						If lTemGC .And. lTemEmp
							aAdd( aLog[1], "")
							aAdd( aLog[1], STR0047 + cLastEmp )//"Empresa: "
						EndIf
						//Valida se o percentual reduzido e' maior do que zero e exibe o calculo efetuado para encontrar o %
						If nPerFatEmp > 0
							aAdd( aLog[1], OemToAnsi(STR0020) )//"Composição do cálculo para apurar a alíquota reduzida: "
							aAdd( aLog[1], OemToAnsi(STR0021) + cValToChar( Transform( nRecOut, "@E 99,999,999,999.99" ) ) )//" - Receitas de outras atividades (Tipo 2): R$ "
							aAdd( aLog[1], OemToAnsi(STR0022) + cValToChar( Transform( nRecBruto, "@E 99,999,999,999.99" ) ) )//" - Receita bruta total: R$ "
							aAdd( aLog[1], OemToAnsi(STR0023) + cValToChar( Transform( nRecOut, "@E 99,999,999,999.99" ) ) + " / R$ " + cValToChar( Transform( nRecBruto, "@E 99,999,999,999.99" ) ) + " = " + cValToChar( nRecOut/nRecBruto ) )//" - Receitas de outras atividades / Receita bruta total: R$ "
							aAdd( aLog[1], OemToAnsi(STR0024) + cValToChar( nRecOut/nRecBruto ) )//" - Coeficiente de redução: "
							aAdd( aLog[1], OemToAnsi(STR0025) + cValToChar( aTabInss[ 1, Val( cTpC ) ] * 100 ) + " %" )//" - Alíquota padrão: "
	
							If lAliqPad .And. nRecBruto == 0
								aAdd( aLog[1], OemToAnsi(STR0041) )//" - Será aplicada a Alíquota Padrão, pois não há receita bruta no mês." 
							ElseIf lAliqPad
								aAdd( aLog[1], OemToAnsi(STR0040) )//" - Será aplicada a Alíquota Padrão, pois as Receitas de atividades não desoneradas ultrapassaram o limite de 95%" 
							Else
								aAdd( aLog[1], OemToAnsi(STR0026) + cValToChar( nRecOut/nRecBruto ) + " X " + cValToChar( aTabInss[ 1, Val( cTpC ) ] * 100 ) + " % = " + cValToChar( Round( nPerFatEmp * 100, 6 ) ) + " %" )//" - Coeficiente de redução X Alíquota Padrão: "
								aAdd( aLog[1], OemToAnsi(STR0027) + cValToChar( Round( nPerFatEmp * 100, 6 ) ) + " %" )//" - Alíquota reduzida: "
							EndIf
	
						//Exibe a mensagem que nao sera efetuado o calculo da contribuicao patronal sobre a folha devido o %
						Else
							aAdd( aLog[1], OemToAnsi(STR0028) + " " + OemToAnsi(STR0032) )//"Cálculo sobre a folha de pagamento NÃO será efetuado"##"pois a receita desonerada ultrapassou o limite de 95%"
							aAdd( aLog[1], OemToAnsi(STR0033) )//"em relação a receita total:"
							aAdd( aLog[1], OemToAnsi(STR0029) + cValToChar( Transform( nRecDes, "@E 99,999,999,999.99" ) ) )//" - Receitas de atividades desoneradas (Tipo 1): R$ "
							aAdd( aLog[1], OemToAnsi(STR0022) + cValToChar( Transform( nRecBruto, "@E 99,999,999,999.99" ) ) )//" - Receita bruta total: R$ "
							aAdd( aLog[1], OemToAnsi(STR0030) + cValToChar( Transform( nRecDes, "@E 99,999,999,999.99" ) ) + " / R$ " + cValToChar( Transform( nRecBruto, "@E 99,999,999,999.99" ) ) + " = " + cValToChar( nRecDes/nRecBruto ) )//" - Receitas de atividades desoneradas / Receita bruta total: R$ "
							aAdd( aLog[1], OemToAnsi(STR0031) + cValToChar( ( nRecDes/nRecBruto ) * 100 ) + " %" )//" - Percentual: "
							aAdd( aLog[1], OemToAnsi(STR0045) + cValToChar( Transform( nExport, "@E 99,999,999,999.99" ) ) )//" - Valor das exportações: R$ "
						EndIf
					EndIf
					
			        //Quando a empresa tiver faturamento misto, deve aplicar a aliquota reduzida no salario do mes 
			        //+ os avos de 13 adquiridos apos o inicio da desoneracao da folha
			        If cRecFatEmp $ "M*C*oM*oS"
				        nVl13Des  := If( nSalCon13 > 0, nVl13Des, 0 ) //Nao considera a base antes da Oneracao se nao tiver Salario de Contribuicao 13o.
				        nBaseINSS := Round( nSalCont + ( nSalCon13 - nVl13Des ), 2 )
			        //Quando a empresa tiver faturamento exclusivo sobre o faturamento, nao deve calcular a
			        //contribuicao sobre a folha
			        Else
				        nBaseINSS := 0.00
			        EndIf
					
					If (cRecFatEmp == "oS" .Or. cRecFatEmp == "oM") .Or. lOnera
						//Empresa atualmente nao e desonerada mas ja foi desonerada mista
						If cRecFatEmp $ "M*C*oM"
							//Aplica a base do salario do mes na aliquota padrao
							nContInss := Round( nBaseINSS * aTabInss[1, Val( cTpC )], 2 )
							//O valor dos avos de 13o. adquiridos na desoneracao, que tera a aliquota reduzida
							nCont13  :=  Round( nVl13Des * nPerFatEmp, 2)       
							//A contribuicao previdenciaria sera a soma dos dois calculos        
							nContrib := ( nContInss + nCont13 )
						Else
							//Caso a empresa era desonerada exclusivamente pelo faturamento o valor da contribuicao sera somente o nBaseINSS (subtrai o ID 1385)
							//Aplica a base do salario do mes na aliquota padrao
							nContrib := Round( nBaseINSS * aTabInss[1, Val( cTpC )], 2 )
						Endif 
					Else
						//Aplica a base do salario do mes na aliquota reduzida
						nContInss := Round( nBaseINSS * nPerFatEmp, 2)
						//O valor dos avos de 13o. adquiridos antes do inicio da desoneracao tem tributacao antiga
						nCont13  :=  Round( nVl13Des * aTabInss[1, Val( cTpC )], 2 )       
						//A contribuicao previdenciaria sera a soma dos dois calculos        
						nContrib := ( nContInss + nCont13 )
					Endif
			    	//Somente gera o ID 148 se estiver configurado para calcular a contribuicao previdenciaria
			    	If nContrib > 0 .And. ( !lTemInssAut .Or. ( lTemInssAut .And. ( cAliasSRA )->RA_INSSAUT != "N" ) ) .And. lEncPatro
			    	
				    	If Len(aLctoSem) > 0
				    		For nPos := 1 To Len(aLctoSem)
								If lItemClVl
									fMatriz(aCodFol[148,1], nContrib * (aLctoSem[nPos,02]/nTotSem), Nil, aLctoSem[nPos,01], ( cAliasSRA )->RA_CC, "V", "C", Nil, Nil, aLctoSem[nPos,03], .T., Nil, Nil, ( cAliasSRA )->RA_ITEM, ( cAliasSRA )->RA_CLVL, Nil)  
								Else
									fMatriz(aCodFol[148,1], nContrib * (aLctoSem[nPos,02]/nTotSem), Nil, aLctoSem[nPos,01], ( cAliasSRA )->RA_CC, "V", "C", Nil, Nil, aLctoSem[nPos,03], .T., Nil, Nil, Nil, Nil, Nil)  
								Endif
				    		Next nPos			    	
				    	Else			    	
							If lItemClVl
								fMatriz(aCodFol[148,1], nContrib, Nil, cSemana, ( cAliasSRA )->RA_CC, "V", "C", Nil, Nil, dDataPg, .T., Nil, Nil, ( cAliasSRA )->RA_ITEM, ( cAliasSRA )->RA_CLVL, Nil)  
							Else
								fMatriz(aCodFol[148,1], nContrib, Nil, cSemana, ( cAliasSRA )->RA_CC, "V", "C", Nil, Nil, dDataPg, .T., Nil, Nil, Nil, Nil, Nil)  
							Endif			    	
						EndIf
						
			    	EndIf		
		    	
					If lRatDes .And. lFirst .And. ( Empty(cOneFol) .Or. cFolMes <= cOneFol )
						lFirst	:= .F.
						For nCont := 1 To Len(aTabS033)
							If lTemGC .And. lTemEmp .And. cLastEmp != SubStr( aTabS033[nCont, 2], nIniEmp, nTamEmp )
								Loop
							EndIf	
							//Apura a receita bruta total da empresa
							nEmpFatTot += aTabS033[nCont, 7]		
							If aTabS033[nCont, 6] == "1"
								//Apura a receita bruta que e' sobre as atividades beneficiadas da Lei no. 12.546/2011
								nEmpFatDes += aTabS033[nCont, 7]
							ElseIf  aTabS033[nCont, 10] > 0
								//Apura a receita bruta que nao e' sobre as atividades beneficiadas da Lei no. 12.546/2011
								nEmpFatFol += aTabS033[nCont, 7]
							EndIf
						Next nCont

					    //Verifica se a receita desonerada da empresa e' superior a 95% do total
						lRecDesTot := ( nRecDes / nRecBruto >= 0.95 )						
						//Somente havera recolhimento sobre o Faturamento se o total nao desonerado da empresa for MENOR que 95% do total geral
						lGera := ( nRecOut / nRecBruto < 0.95 )

						If lGera
							If lRecDesTot
								//Se a receita bruta da atividade desonerada for maior do que 95% do total devera ser 
								//considerado a receita bruta da atividade nao desonerada.Sera aplicado a proporcionalidade
								//das aliquotas das atividades desoneradas conforme correspondencia do percentual da receita 
								//desonerada em relacao ao total desonerado
								//Ex: Cod de atividade X possui receita bruta de 45.000 com aliquota de 1%. A receita bruta
								//    total de atividade desonerada e' igual a 98.000 e ha 2.000 de atividade nao desonerada.
								//	  Sera feito a regra de 3 para saber quanto da receita bruta da atividade corresponde
								//    ao total desonerado. Percentual = 45.000 * 100 / 98.000 = 45,91%. O percentual sera
								//    aplicado sobre os 2.000 da receita nao desonerada. Sobre o valorencontrado sera 
								//	  aplicado a aliquota correspondente ao codigo da atividade. Esse valor sera somado ao
								//    que a empresa ja recolhe de contribuicao sobre a atividade desonerada.
								For nCont := 1 To Len(aTabS033)
									If lTemGC .And. lTemEmp .And. cLastEmp != SubStr( aTabS033[nCont, 2], nIniEmp, nTamEmp )
										Loop
									EndIf
									If aTabS033[nCont, 6] == "1"
										//Apura a receita bruta que e' sobre as atividades beneficiadas da Lei no. 12.546/2011
										nBasDes := aTabS033[nCont, 7]
															
										nProp 	 := ( nBasDes / nEmpFatDes )
										nTot973  += ( nProp * nEmpFatFol ) * ( aTabS033[nCont, 8] / 100 )
									EndIf
								Next nCont								
							EndIf
							//Apura o total da contribuicao sobre a receita bruta da filial
							aEval( aTabS033, { |aTabS033| If( (!lTemGC .Or. !lTemEmp .Or. (lTemGC .And. lTemEmp .And. SubStr( aTabS033[2], nIniEmp, nTamEmp ) == cLastEmp )) .And. aTabS033[6] == "1", nTot973 += aTabS033[9], Nil ) } )
						EndIf
						//Apura o total de salario na SRC
						nTot318 := fVerTot318( cLastEmp )
					EndIf

			    	//Se rateia o Id 0973 e a contribuicao sobre a receita bruta e' maior do que 0
			    	If lRatDes .And. nTot973 > 0 .And. (cFolmes <= cOneFol .Or. Empty(cOneFol))
			    		//Verifica quantos % o salario do funcionario corresponde em relacao ao total de salarios
			    		//A % sera a parte do funcionario da contribuicao sobre a receita bruta da empresa
			    		nCont973 := ( ( nBase318 / nTot318 ) * nTot973 )		    	
						If lItemClVl
							fMatriz(aCodFol[973,1], nCont973, Nil, cSemana, ( cAliasSRA )->RA_CC, "V", "C", Nil, Nil, dDataPg, .T., Nil, Nil, ( cAliasSRA )->RA_ITEM, ( cAliasSRA )->RA_CLVL, Nil)  
						Else
							fMatriz(aCodFol[973,1], nCont973, Nil, cSemana, ( cAliasSRA )->RA_CC, "V", "C", Nil, Nil, dDataPg, .T., Nil, Nil, Nil, Nil, Nil)  
						Endif
			    	EndIf
					
					//Se rateia lancamentos por centro de custo, chama a funcao fEncarCc() p/ ratear a contribuicao conforme programao de rateio		    	
			    	If lRatProv
						If lItemClVl
							Aadd(aEncM013, { ( cAliasSRA )->RA_CC, 0.00, nContrib, 0.00, ( cAliasSRA )->RA_ITEM, ( cAliasSRA )->RA_CLVL, "C" })
						Else
							Aadd(aEncM013, { ( cAliasSRA )->RA_CC, 0.00, nContrib, 0.00, "C" })
						Endif
			    		SRA->( dbSeek( ( cAliasSRA )->RA_FILIAL + ( cAliasSRA )->RA_MAT  ) )
			    		fEncarCc(.T.)
			    	EndIf
			    	
			    	//Faz a gravacao das contribuicoes no SRC
			    	For nContPd := 1 To Len(aPd)
						If aPd[nContPd, 9] != "D"
							If lItemClVl
								cChave := ( cAliasSRA )->RA_FILIAL + ( cAliasSRA )->RA_MAT + aPd[nContPd, 1] + aPd[nContPd, 2] + aPd[nContPd, 13] + aPd[nContPd, 14] + aPd[nContPd, 3]
							Else
								cChave := ( cAliasSRA )->RA_FILIAL + ( cAliasSRA )->RA_MAT + aPd[nContPd, 1] + aPd[nContPd, 2] + aPd[nContPd, 3]
							EndIf
							If !SRC->( dbSeek( cChave ) )
			                 	If SRC->( Reclock("SRC", .T., .T.) )
			                 		SRC->RC_FILIAL 	:= ( cAliasSRA )->RA_FILIAL
			                 		SRC->RC_MAT		:= ( cAliasSRA )->RA_MAT   
			                 		SRC->RC_PD		:= aPd[nContPd, 1]
			                 		SRC->RC_TIPO1 	:= aPd[nContPd, 6]
			                 		SRC->RC_VALOR	:= aPd[nContPd, 5] 
			                 		SRC->RC_DATA	:= aPd[nContPd, 10]
			                 		SRC->RC_CC		:= aPd[nContPd, 2]
			                 		SRC->RC_TIPO2	:= aPd[nContPd, 7]
			                 		SRC->RC_SEMANA	:= aPd[nContPd, 3]
			                 		If lTemItem
			                 			SRC->RC_ITEM	:= aPd[nContPd, 13]
			                 		EndIf
			                 		If lTemClvl
			                 			SRC->RC_CLVL   	:= aPd[nContPd, 14]
			                 		EndIf
			                 		SRC->( MsUnlock() )
			                 	EndIF
							Else
			                 	If SRC->( Reclock("SRC", .F., .T.) )
			                 		SRC->RC_VALOR := aPd[nContPd, 5]
			                 		SRC->( MsUnlock() )
			                 	EndIF                 
							EndIf		    		
						EndIf		    		
			    	Next nContPd
				ElseIf cRecFatEmp == "N"
					cTextoLog := STR0017 + ( cAliasSRA )->RA_FILIAL + STR0042//'- Filial: '##" configurada para não recolher contribuição sobre o faturamento."
					If aScan( aLog[2], {|x| x == cTextoLog } ) == 0
						aAdd( aLog[2], cTextoLog )
					EndIF
				Else
					cTextoLog := STR0017 + ( cAliasSRA )->RA_FILIAL + STR0043//'- Filial: '##" configurada para recolher contribuição sobre o faturamento, mas a data preenchida no parâmetro MV_FDESFOL"
					cTextoLog1 := "-" + STR0044 //' informa que a filial não é mais desonerada, verifique a data no parâmetro ou configure corretamente a filial."
					IF aScan( aLog[2], {|x| x == cTextoLog } ) == 0
						aAdd( aLog[2], cTextoLog )
					EndIF
					IF aScan( aLog[2], {|x| x == cTextoLog1 } ) == 0
						aAdd( aLog[2], cTextoLog1 )
					EndIF				
				EndIf
			//Se for calculo sobre 2a. parcela do 13o. salario
            Else
				If lUsaTop
					cAliasSRI 	:= "QSRIDES"
					If ( Select( cAliasSRI ) > 0 )
						( cAliasSRI )->( dbCloseArea() )
					EndIf 

					cWhere	:=	" ( SRI.RI_FILIAL = '" + ( cAliasSRA )->RA_FILIAL + "' AND SRI.RI_MAT = '" + ( cAliasSRA )->RA_MAT + "' AND "
					cWhere	+= cWherePd
					cWhere	:= "%" + cWhere + "%"
					
					BeginSql alias cAliasSRI
						SELECT %exp:cCposQuery%
						FROM %table:SRI% SRI
						WHERE  %exp:cWhere%
			   				   AND SRI.%notDel%
						ORDER BY SRI.RI_FILIAL, SRI.RI_MAT, SRI.RI_PD 
					EndSql
	
					For nField := 1 To nSriFields
						IF !( aSrcFields[ nField , 02 ] == "C" )
							TcSetField(cAliasSRI,aSriFields[nField,01],aSriFields[nField,02],aSriFields[nField,03],aSriFields[nField,04])
						EndIF
					Next nField 

					BeginSql alias cAliasTMP
						SELECT COUNT(*) as NROREG 
						FROM %table:SRI% SRI
						WHERE  %exp:cWhere%
			   				   AND SRI.%notDel%
					EndSql
			
					While (cAliasTMP)->( !Eof() )
						(cAliasTMP)->( dbSkip() )
					Enddo        
					( cAliasTMP )->( dbCloseArea() )

				Else
					dbSelectArea( cAliasSRI )
					( cAliasSRC )->( DbSetOrder( RetOrdem( "SRI", "RI_FILIAL+RI_MAT+RI_PD" ) ) )
					( cAliasSRI )->( dbGoTop() )
					( cAliasSRI )->( dbSeek( ( cAliasSRA )->RA_FILIAL + ( cAliasSRA )->RA_MAT ) )  
				EndIf
	
				//Reinicializa variaveis
				nAv13Des 	:= 0
				nBaseINSS	:= 0
				nSalCon13	:= 0
				nVl13Des	:= 0

				//Faz o While dos lancamentos mensais do funcionario para encontrar a base de calculo
				//para apuracao da contribuicao previdenciaria
				While ( cAliasSRI )->( !EoF() .And. ( cAliasSRI )->RI_FILIAL + ( cAliasSRI )->RI_MAT == ( cAliasSRA )->RA_FILIAL + ( cAliasSRA )->RA_MAT )
					If ( cAliasSRI )->RI_PD == aCodFol[019,1]//Base Inss Ate Lim p/ 13o. Sal.
						nSalCon13 +=  ( cAliasSRI )->RI_VALOR
					ElseIf ( cAliasSRI )->RI_PD == aCodFol[020,1]//Base Inss Aci Lim p/ 13o. Sal.
						nSalCon13 +=  ( cAliasSRI )->RI_VALOR
					ElseIf ( cAliasSRI )->RI_PD == aCodFol[024,1]//Parcela Final 13§ Sal
						dDataPg := ( cAliasSRI )->RI_DATA
					ElseIf ( cAliasSRI )->RI_PD == aCodFol[991,1]//Base Inss Antes Desoneracao p/ 13o. Sal.
						nAv13Des  :=  Int( ( cAliasSRI )->RI_HORAS )
						nVl13Des  :=  ( cAliasSRI )->RI_VALOR
					ElseIf ( cAliasSRI )->RI_PD == aCodFol[1385,1]//Base Inss Apos Desoneracao p/ 13o. Sal.
						nVl13Des +=  ( cAliasSRI )->RI_VALOR                    
						lOnera := .T.						
					EndIf
					( cAliasSRI )->( dbSkip() )
				End While
	
				//Calcula a aliquota reduzida que sera aplicada na base do INSS e os valores das receitas
				aCalc13 	:= fPerFatEmp( cRecFatEmp, 0, aTabInss[ 1, Val( cTpC ) ], aTab13Sal, Nil, .T. )
				nPer13Sal 	:= aCalc13[1]//Aliquota reduzida
				nRecOut13	:= aCalc13[2]//Receitas de outras atividades
				nRecBru13	:= aCalc13[3]//Receita bruta
				nRecDes13	:= aCalc13[4]//Receitas de atividades desoneradas
			
				If lOnera .Or. (cRecFatEmp $ "S*M*C" .And. (cFolMes <= cOneFol .Or. Empty(cOneFol) ) )
					If cFolMes > cOnefol .And. !Empty(cOneFol) .And. SubStr(cOneFol,1,4) == SubStr(cFolMes,1,4)
						//Carrega a tabela S033 com a data do parametro MV_FDESFOL para encontrar o cRecFatEmp da epoca.
						fCarrTab( @aTabOner, "S033", , SubStr(cOneFol, 1, 4) + "13" )
						nPosOnera := Ascan(aTabOner, { |X| X[6] == "2" })
						If nPosOnera > 0
							cRecFatEmp := "oM"
						Else
							cRecFatEmp := "oS"
						Endif			
					Endif
					
					//Cria o resumo das bases de calculo utilizadas para encontrar a aliquota reduzida no calculo misto
					If ( cRecFatEmp $ "M*C*oM*oS" .And. !lLogRec13)
						lLogRec13 := .T.
						If lTemGC .And. lTemEmp
							aAdd( aLog[3], "")
							aAdd( aLog[3], STR0047 + cLastEmp )//"Empresa: "
						EndIf
						//Valida se o percentual reduzido e' maior do que zero e exibe o calculo efetuado para encontrar o %
						If nPer13Sal > 0
							aAdd( aLog[3], OemToAnsi(STR0020) )//"Composição do cálculo para apurar a alíquota reduzida: "
							aAdd( aLog[3], OemToAnsi(STR0021) + cValToChar( Transform( nRecOut13, "@E 99,999,999,999.99" ) ) )//" - Receitas de outras atividades (Tipo 2): R$ "
							aAdd( aLog[3], OemToAnsi(STR0022) + cValToChar( Transform( nRecBru13, "@E 99,999,999,999.99" ) ) )//" - Receita bruta total: R$ "
							aAdd( aLog[3], OemToAnsi(STR0023) + cValToChar( Transform( nRecOut13, "@E 99,999,999,999.99" ) ) + " / R$ " + cValToChar( Transform( nRecBru13, "@E 99,999,999,999.99" ) ) + " = " + cValToChar( nRecOut13/nRecBru13 ) )//" - Receitas de outras atividades / Receita bruta total: R$ "
							aAdd( aLog[3], OemToAnsi(STR0024) + cValToChar( nRecOut13/nRecBru13 ) )//" - Coeficiente de redução: "
							aAdd( aLog[3], OemToAnsi(STR0025) + cValToChar( aTabInss[ 1, Val( cTpC ) ] * 100 ) + " %" )//" - Alíquota padrão: "
							aAdd( aLog[3], OemToAnsi(STR0026) + cValToChar( nRecOut13/nRecBru13 ) + " X " + cValToChar( aTabInss[ 1, Val( cTpC ) ] * 100 ) + " % = " + cValToChar( Round( nPer13Sal * 100, 6 ) ) + " %" )//" - Coeficiente de redução X Alíquota Padrão: "
							aAdd( aLog[3], OemToAnsi(STR0027) + cValToChar( Round( nPer13Sal * 100, 6 ) ) + " %" )//" - Alíquota reduzida: "
						//Exibe a mensagem que nao sera efetuado o calculo da contribuicao patronal sobre a folha devido o %
						Else
							aAdd( aLog[3], OemToAnsi(STR0028) + " " + OemToAnsi(STR0032) )//"Cálculo sobre a folha de pagamento NÃO será efetuado"##"pois a receita desonerada ultrapassou o limite de 95%"
							aAdd( aLog[3], OemToAnsi(STR0033) )//"em relação a receita total:"
							aAdd( aLog[3], OemToAnsi(STR0029) + cValToChar( Transform( nRecDes13, "@E 99,999,999,999.99" ) ) )//" - Receitas de atividades desoneradas (Tipo 1): R$ "
							aAdd( aLog[3], OemToAnsi(STR0022) + cValToChar( Transform( nRecBru13, "@E 99,999,999,999.99" ) ) )//" - Receita bruta total: R$ "
							aAdd( aLog[3], OemToAnsi(STR0030) + cValToChar( Transform( nRecDes13, "@E 99,999,999,999.99" ) ) + " / R$ " + cValToChar( Transform( nRecBru13, "@E 99,999,999,999.99" ) ) + " = " + cValToChar( nRecDes13/nRecBru13 ) )//" - Receitas de atividades desoneradas / Receita bruta total: R$ "
							aAdd( aLog[3], OemToAnsi(STR0031) + cValToChar( ( nRecDes13/nRecBru13 ) * 100 ) + " %" )//" - Percentual: "
							aAdd( aLog[3], OemToAnsi(STR0045) + cValToChar( Transform( nExport, "@E 99,999,999,999.99" ) ) )//" - Valor das exportações:  R$ "
						EndIf
					EndIf
		
			        //Quando a empresa tiver faturamento misto, deve aplicar a aliquota reduzida no salario do mes 
			        //+ os avos de 13 adquiridos apos o inicio da desoneracao da folha
			        If cRecFatEmp $ "M*C*oM*oS"
				        nBaseINSS := Round( nSalCon13 - nVl13Des, 2 )
			        //Quando a empresa tiver faturamento exclusivo sobre o faturamento, nao deve calcular a
			        //contribuicao sobre a folha
			        Else
				        nBaseINSS := 0.00	        
			        EndIf
		
					If cRecFatEmp == "oM" .Or. cRecFatEmp == "oS"
						//Se a desoneracao era M ou C
						If cRecFatEmp == "oM"
							//Aplica a base do salario do mes na aliquota padrao
							nContInss := Round( nBaseINSS * aTabInss[1, Val( cTpC )], 2 )
							//O valor dos avos de 13o. adquiridos na desoneracao, que tera a aliquota reduzida
							nCont13  :=  Round( nVl13Des * nPer13Sal, 2)       
							//A contribuicao previdenciaria sera a soma dos dois calculos        
							nContrib := ( nContInss + nCont13 )
						// Se a desoneracao era S
						Else
							//Aplica a base do salario do mes na aliquota padrao
							nContInss := Round( nBaseINSS * aTabInss[1, Val( cTpC )], 2 )
							//Contribuicao previdenciaria
							nContrib := nContInss
						Endif
					Else
						//Aplica a base do salario do mes na aliquota reduzida
						nContInss := Round( nBaseINSS * nPer13Sal, 2)
						//O valor dos avos de 13o. adquiridos antes do inicio da desoneracao tem tributacao antiga
						nCont13  :=  Round( nVl13Des * aTabInss[1, Val( cTpC )], 2 )       
						//A contribuicao previdenciaria sera a soma dos dois calculos        
						nContrib := ( nContInss + nCont13 )
		            EndIf
		
			    	//Somente gera o ID 148 se estiver configurado para calcular a contribuicao previdenciaria
			    	If nContrib > 0 .And. ( !lTemInssAut .Or. ( lTemInssAut .And. ( cAliasSRA )->RA_INSSAUT != "N" ) ) .And. lEncPatro
						If lItemClVl
							fMatriz(aCodFol[148,1], nContrib, Nil, cSemana, ( cAliasSRA )->RA_CC, "V", "S", Nil, Nil, dDataPg, .T., Nil, Nil, ( cAliasSRA )->RA_ITEM, ( cAliasSRA )->RA_CLVL, Nil)  
						Else
							fMatriz(aCodFol[148,1], nContrib, Nil, cSemana, ( cAliasSRA )->RA_CC, "V", "S", Nil, Nil, dDataPg, .T., Nil, Nil, Nil, Nil, Nil)  
						Endif	
						
						//Se rateia lancamentos por centro de custo, chama a funcao fEncarCc() p/ ratear a contribuicao conforme programao de rateio		    	
				    	If lRatProv
							If lItemClVl
								Aadd(aEncM013, { ( cAliasSRA )->RA_CC, 0.00, nContrib, 0.00, ( cAliasSRA )->RA_ITEM, ( cAliasSRA )->RA_CLVL, "S" })
							Else
								Aadd(aEncM013, { ( cAliasSRA )->RA_CC, 0.00, nContrib, 0.00, "S" })
							Endif
				    		SRA->( dbSeek( ( cAliasSRA )->RA_FILIAL + ( cAliasSRA )->RA_MAT  ) )
				    		fEncarCc(.T.)
				    	EndIf
				    	
				    	//Faz a gravacao das contribuicoes no SRI
				    	For nContPd := 1 To Len(aPd)				    	
							If aPd[nContPd, 9] != "D"
								If lItemClVl
									SRI->( DbSetOrder( RetOrdem( "SRI", "RI_FILIAL+RI_CC+RI_ITEM+RI_CLVL+RI_MAT+RI_PD" ) ) )
									cChave := ( cAliasSRA )->RA_FILIAL + aPd[nContPd, 2] + aPd[nContPd, 13] + aPd[nContPd, 14] + ( cAliasSRA )->RA_MAT + aPd[nContPd, 1]
								Else
									SRI->( DbSetOrder( RetOrdem( "SRI", "RI_FILIAL+RI_CC+RI_MAT+RI_PD" ) ) )
									cChave := ( cAliasSRA )->RA_FILIAL + aPd[nContPd, 2] + ( cAliasSRA )->RA_MAT + aPd[nContPd, 1]
								EndIf
								If !SRI->( dbSeek( cChave ) )
				                 	If SRI->( Reclock("SRI", .T., .T.) )
				                 		SRI->RI_FILIAL 	:= ( cAliasSRA )->RA_FILIAL
				                 		SRI->RI_MAT		:= ( cAliasSRA )->RA_MAT   
				                 		SRI->RI_PD		:= aPd[nContPd, 1]
				                 		SRI->RI_TIPO1 	:= aPd[nContPd, 6]
				                 		SRI->RI_VALOR	:= aPd[nContPd, 5] 
				                 		SRI->RI_DATA	:= aPd[nContPd, 10]
				                 		SRI->RI_CC		:= aPd[nContPd, 2]
				                 		SRI->RI_TIPO2	:= aPd[nContPd, 7]
				                 		If lTemItem
				                 			SRI->RI_ITEM	:= aPd[nContPd, 13]
				                 		EndIf
				                 		If lTemClvl
				                 			SRI->RI_CLVL   	:= aPd[nContPd, 14]
				                 		EndIf
				                 		SRI->( MsUnlock() )
				                 	EndIF
								Else
				                 	If SRI->( Reclock("SRI", .F., .T.) )
				                 		SRI->RI_VALOR := aPd[nContPd, 5]
				                 		SRI->( MsUnlock() )
				                 	EndIF                 
								EndIf		    		
							EndIf		    		
				    	Next nContPd
			    	EndIf            
                ElseIf cRecFatEmp == "N"
					cTextoLog := STR0017 + ( cAliasSRA )->RA_FILIAL + STR0042//'- Filial: '##" configurada para não recolher contribuição sobre o faturamento."
					If aScan( aLog[2], {|x| x == cTextoLog } ) == 0
						aAdd( aLog[2], cTextoLog )
					EndIF
				Else
					cTextoLog := STR0017 + ( cAliasSRA )->RA_FILIAL + STR0043//'- Filial: '##" configurada para recolher contribuição sobre o faturamento, mas a data preenchida no parâmetro MV_FDESFOL"
					cTextoLog1 := "-" + STR0044 //' informa que a filial não é mais desonerada, verifique a data no parâmetro ou configure corretamente a filial."
					IF aScan( aLog[2], {|x| x == cTextoLog } ) == 0
						aAdd( aLog[2], cTextoLog )
					EndIF
					IF aScan( aLog[2], {|x| x == cTextoLog1 } ) == 0
						aAdd( aLog[2], cTextoLog1 )
					EndIF				                	
                EndIf            
            EndIf
		Else
            cTextoLog := STR0017 + ( cAliasSRA )->RA_FILIAL + STR0042//'- Filial: '##" configurada para não recolher contribuição sobre o faturamento."
			IF aScan( aLog[2], {|x| x == cTextoLog } ) == 0
				aAdd( aLog[2], cTextoLog )
			EndIF		
		EndIf
		( cAliasSRA )->( dbSkip() )	
	End While
End Sequence

//Atualiza o log com a mensagem do termino do processamento
If lVersao101
	oSelf:SaveLog( STR0001 + " - " + STR0009 ) //"Desoneração da Folha de Pagamento"##"Termino do processamento"
EndIf	

cFilAnt := cSvFilAnt

RestArea(aArea)
RestArea(aAreaSM0)

Return()

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o	   ³ GPM013Ok ³ Autor ³ Equipe de RH       	  ³ Data ³10/09/2012³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³ Confirmar as Configuracoes dos Parametros                  ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³ GPM013Ok()													³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³                                                            ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso	   ³ GPM013 												    ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function GPM013Ok()
Return( MsgYesNo( OemToAnsi(STR0010), OemToAnsi(STR0011) ) ) //"Confirma configura‡„o dos parƒmetros?"###"Aten‡„o"

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o	   ³ fValSX1  ³ Autor ³ Equipe de RH       	  ³ Data ³26/11/2012³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³ Funcao para validar atualizacao de perguntas p/ desoneracao³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³ fValSX1()													³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³                                                            ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso	   ³ GPEM013 												    ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function fValSX1()

Local aArea  := GetArea()
Local cPerg  := "GPM013"
Local lAchou := .F.               

dbSelectArea( "SX1" )
SX1->( dbSetOrder(1) )
If dbSeek( cPerg + Space( 10 - Len(cPerg) ) + "07")
	lAchou := .T. 
EndIf

RestArea(aArea)

Return(lAchou)

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Funca‡…o	   ³ AJUSTASX1  ³ Autor ³ MOHANAD ODEH        ³ Data ³23/05/13  ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descrica‡…o ³ Correcao de Filial De/Ate no SX1                           ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³ AjustaSx1()										        ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³                                                            ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso	   ³ GPEM013 												    ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function AJUSTASX1()
Local aArea		:= GetArea()
Local cPerg 	:= "GPM013"
Local aSX1Cpos 	:= {}

// ATUALIZA GRUPO DE CAMPOS E TAMANHO PARA PERGUNTAS DE/ATE FILIAL
aAdd( aSX1Cpos, {cPerg,'01','Filial De ?'			,'¿De sucursal ?'				,'From Branch ?'			,'MV_CHA','C',FWGETTAMFILIAL,0,0,'G',''				,'mv_par01','','','','','','','','','','','','','','','','','','','','','','','','','XM0','033'	,'S',{},{},{},'.RHFILDE.'} )
aAdd( aSX1Cpos, {cPerg,'02','Filial Ate ?'			,'¿A Sucursal ?'				,'To Branch ?'				,'MV_CHB','C',FWGETTAMFILIAL,0,0,'G','NaoVazio()'	,'mv_par02','','','','','','','','','','','','','','','','','','','','','','','','','XM0','033'	,'S',{},{},{},'.RHFILAT.'} )

ValidPerg(aSX1Cpos,cPerg, .T.)

RestArea(aArea)
Return

/*{Protheus.doc} fVerTot318

Funcao de busca do total de salarios na SRC atraves do Id 318
 
@author Allyson Mesashi
@since 09/03/2015
@version P11 R8
@param cCodEmp Codigo da empresa desonerada
@Return nTot Retorna o total de valor da verba de Id 318
*/
Static Function fVerTot318( cCodEmp )

Local aArea		:= {}
Local cAliasTmp	:= ""
Local cSRCTop	:= ""  
Local cQrySRC	:= ""  
Local nTot	 	:= 0 

Default cCodEmp := FwCodEmp()

If lUsaTop
	cSRCTop	:= RetSqlName("SRC")
	cQrySRC := "SELECT SUM(" + cSRCTop + ".RC_VALOR) AS RC_VALOR FROM " + cSRCTop + " WHERE "
	If lTemGC .And. lTemEmp 
		cQrySRC += "SUBSTRING(" + cSRCTop + ".RC_FILIAL," + cValToChar(nIniEmp) + "," + cValToChar(nTamEmp) + ") = '" + cCodEmp + "' AND "
	EndIf
	cQrySRC += cSRCTop + ".RC_PD = '" + aCodFol[318,1] + "' " 
	cQrySRC += "AND " + cSRCTop + ".D_E_L_E_T_ = ' '"
	
	cQrySRC	  := ChangeQuery(cQrySRC)
	cAliasTmp := GetNextAlias()
	dbUseArea(.T., "TOPCONN", TcGenQry(,,cQrySRC), cAliasTmp)
	
	If (cAliasTmp)->( !Eof() )
		nTot := ( cAliasTmp )->RC_VALOR
	EndIf
	
	(cAliasTmp)->( dbCloseArea() )
Else
	aArea := (cAliasSRC)->( GetArea() )	
	dbSelectArea( cAliasSRC )	
	( cAliasSRC )->( dbGoTop() )   
	( cAliasSRC )->( dbSetOrder(3) )

	While ( cAliasSRC )->( !EoF() )
		If ( !lTemGC .Or. !lTemEmp .Or. ( lTemGC .And. lTemEmp .And. SubStr( ( cAliasSRC )->RC_FILIAL, nIniEmp, nTamEmp) == cCodEmp ) ) .And. ( cAliasSRC )->RC_PD == aCodFol[318,1]//Salario do Mes
			nTot += ( cAliasSRC )->RC_VALOR
		EndIf
		( cAliasSRC )->( dbSkip() )
	End While
	
	RestArea(aArea)
EndIf	       

Return nTot