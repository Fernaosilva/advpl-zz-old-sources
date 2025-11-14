#INCLUDE "PROTHEUS.CH"
#INCLUDE "GPER008.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    	³ GPER008    ³ Autor ³ Mauricio Takakura     	      ³ Data ³ 05/11/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o 	³ Relatorio de Conferencia do Calculo de Planos de Saude       			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   	³ GPER008()                                                    			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      	³ Generico ( DOS e Windows )                                   			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.               			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador  ³ Data     ³ FNC			³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luis Ricardo ³28/11/2011³00000030433/2011³Replica do Fonte. Inclusao de bloqueio caso³±±
±±³Cinalli		³		   ³				³nao exista a tabela RHR - Calculo do Plano	³±±
±±³				³		   ³				³de Saude. Ajuste na query para incluir o 	³±±
±±³				³		   ³				³campo Tp. Fornec. na ordem e corrigir a se-³±±
±±³				³		   ³				³quencia de impressao dos agregados no rel.	³±±
±±³Luis Ricardo ³03/01/2012³00000000180/2012³Ajuste para permitir a impressao de acordo	³±±
±±³Cinalli		³		   ³Chamado: TEGZCA	³com a data de referencia, independente de	³±±
±±³				³		   ³				³ser maior que o param MV_FOLMES.			³±±
±±³				³		   ³				³Ao trocar Origem limpa o Codigo Usuario	³±±
±±³				³		   ³				³para forcar impressao do 1o nome.			³±±
±±³Luis Ricardo	³15/02/2012³00000003849/2012³Incluido tratamento para reg deletado da	³±±
±±³Cinalli		³		   ³Chamado: TENRU7 ³tabela CTT para nao duplicar informacao no ³±±
±±³				³		   ³				³relatorio.									³±±
±±³				³		   ³				³Ajustes na chamada do fPosTab para tratar o³±±
±±³				³		   ³				³retorno como numerico e nao ocasionar error³±±
±±³				³		   ³				³log na utilizacao com a var cAux. 			³±±
±±³				³		   ³				³Ajuste na condicao da Filial das tabelas	³±±
±±³				³		   ³				³SRA e CTT na query.			 			³±±
±±³Gustavo M.	³08/05/2012³TEUURL  		³Ajuste para correta impressao independente	³±±
±±³				³		   ³00000009403/2012³da ordem selecionada. (DBF)				³±±
±±³Luis Artuso	³31/07/2012³TFKSMR  		³Ajuste no relatorio de Assistencia odonto-	³±±
±±³				³		   ³00000018645/2012³logica. Verificar se a tabela de centro de	³±±
±±³				³		   ³				³custo esta preenchida para impressao corre-³±±
±±³				³		   ³				³ta do relatorio.							³±±
±±³Gustavo M.	³06/09/2012³TFQPGP  		³Ajuste para imprimir total por centro de 	³±±
±±³				³		   ³                ³custo apenas se a ordem for por CC.		³±±
±±³Luis Artuso	³24/09/2012³TFV418  		³Ajuste no relatorio do Calculo de Plano de	³±±
±±³				³		   ³00000024252/2012³Saude. A filial do Centro de Custo nao era	³±±
±±³				³		   ³				³verificada se a tabela CTT fosse comparti-	³±±
±±³				³		   ³				³lhada, replicando informacoes do funciona-	³±±
±±³				³		   ³				³rio.                                       ³±±
±±³Luis Artuso	³18/10/2012³TFVVE2  		³Ajuste na quebra de pagina do totalizador,	³±±
±±³				³		   ³00000024726/2012³e correcao no totalizador por centro de   	³±±
±±³				³		   ³				³custo, quando ha impressao de diversas fi  ³±±
±±³				³		   ³				³liais.                                     ³±±
±±³Luis Artuso	³26/10/2012³TGACDK  		³Ajuste na exibicao da descricao do centro 	³±±
±±³				³		   ³00000027616/2012³de custo, ao ocorrer mudanca de filial.    ³±±
±±³M. Silveira  ³03/12/2012³TGCVTB  		³Ajuste p/ passar a Filial atraves de param.³±±
±±³				³		   ³                ³para as funcoes: fTabela e fPosTab.        ³±±
±±³Allyson M    ³26/07/2013³THPKEH  		³Ajuste p/ buscar os lanctos de reembolso e ³±±
±±³				³		   ³                ³coparticipacao da tabela RHP.              ³±±
±±³Allyson M    ³22/05/2014³TPQENP          ³Ajuste p/ tratar as novas tabelas S059 e   ³±±
±±³				³		   ³				³S060 de faixa etaria/salarial.             ³±±
±±³M. Silveira  ³08/08/2014³TQGPNO  		³Incluido tratamento para Filtro do usuario.³±±
±±³Wag Mobile   ³27/11/2014³TQDEZ4  		³Inclusão das perguntas  de  filtragem  Tipo³±± 
±±³				³		   ³				³Fornecedor, “Fornecedor Médico de”,         ±±
±±³				³		   ³				³“Fornecedor Médico até”,                    ±±
±±³				³		   ³				³“Fornecedor Odontologico de”,               ±±
±±³				³		   ³				³“Fornecedor Odontologico até”,              ±± 
±±³				³		   ³				³“Tipo de Plano de ?”,“Tipo de Plano até ?”, ±± 
±±³				³		   ³				³“Codigo Plano de ?” e “Codigo Plano até ?”³ ±±
±±³Wag Mobile   ³19/12/2014³TQXWBC          ³Correção no  tratamento  do  relatório  para±±
±±³				³		   ³				³funcionamento em CodeBase                   ±±
±±³Mariana M    ³23/12/2014³TRASMI          ³Ajuste p/ tratar sequencia do plano  saude ³±±
±±³Wag Mobile   ³28/01/2015³TRJUR4          ³Considerar registros com tipo de plano e/ou³±±
±±³				³		   ³				³plano em branco referente a cooparticipacao ±±
±±³Allyson M    ³03/02/2015³TRJUR4          ³Ajuste p/ impressao dos lanctos da tabela  ³±±
±±³				³		   ³				³RHP.             							³±±
±±³Mariana M    ³04/03/15  ³TRNOFM	   		³Ajuste no grupo de perguntas GPER008 para  ³±±
±±³             ³          ³                ³nao mostrar consulta padrao da ordem 20/21 ³±±
±±³Thiago Y.M.N ³11/03/2015³TRSNGI  		³Ajuste p/ quando periodo a ser impresso for³±±
±±³				³		   ³                ³diferente do folmes, pois a tabela RHS,    ³±±
±±³				³		   ³                ³estava sendo utilizada de modo incorreto.  ³±±
±±³Mariana M    ³06/04/15  ³TRUWWO	   		³Ajuste para que a descrição do Codigo do   ³±±
±±³             ³          ³                ³Plano venha completo e não trunque			³±±
±±³Henrique V.  ³08/04/15  ³TSABHR	   		³Ajuste na função fImpFun para que o Nome do³±±
±±³             ³          ³                ³Agregado do Funcionário seja  impresso    	³±±
±±³             ³          ³                ³mesmo se ele ja tiver sido excluído.		³±±
±±³Henrique V.  ³23/04/15  ³TS0067          ³Corrigido fonte para não gerar error.log	³±±
±±³             ³          ³                ³quando ambiente for DBF                   	³±±
±±³Henrique V.  ³04/05/15  ³TSABHR	   		³Melhorada a solução apresentada anteriormen³±±
±±³             ³          ³                ³te                                        	³±±
±±³Luis Artuso  ³29/05/15  ³TRUWWO	   		³Ajuste para considerar o filtro do tipo de ³±±
±±³             ³          ³                ³plano.                            			³±±
±±³Mariana M    ³30/06/15  ³TSGYTM	   		³Ajuste no relatório de Plano de Saude para ³±±
±±³             ³          ³                ³que o relatório busque a descrição correta ³±±
±±³             ³          ³                ³do plano de saúde quando for faixa etária  ³±±
±±³Mariana M    ³31/07/15  ³TSVTQ9	   		³Ajuste no relatório de Plano de Saude para ³±±
±±³             ³          ³                ³quando escolhido como assistência medica,  ³±±
±±³             ³          ³                ³seja emitido somente o que é assistência   ³±±
±±³             ³          ³                ³medica (o mesmo p/ Assitencia odontologica)³±±
±±³Allyson M    ³18/02/2016³TTK029          ³Ajuste p/ considerar o salario incorporado/³±±
±±³				³		   ³				³base, de acordo com o calculo do plano.	³±±
±±³Allyson M    ³29/02/2016³TUAPU8          ³Ajuste p/ considerar a faixa do plano do   ³±±
±±³				³		   ³				³tipo faixa salarial/etaria corretamente	³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GPER008()

	Local aArea		:= SRA->(GetArea())
	Local aOrd    	:= {OemToAnsi(STR0004), OemToAnsi(STR0006), OemToAnsi(STR0007)	} // "Centro de Custo + Matricula"###"Matricula"###"Nome"

	Local cDesc1  	:= OemToAnsi( STR0001 ) // "Relatorio do Calculo de Planos de Saude"
	Local cDesc2  	:= OemToAnsi( STR0002 ) // "Sera impresso de acordo com os parametros solicitados "
	Local cDesc3  	:= OemToAnsi( STR0003 ) // "pelo usuario."
	Local cAliasSRA	:= "SRA"  				// Alias do arquivo principal (Base)
	
	Local cFolMes 	:= GetMv( "MV_FOLMES",,Space(08) ) 
	
	If ( CTT->(LASTREC()) = 0 )
		
		MsgStop(STR0033)	// "NAO HA CENTRO DE CUSTO CADASTRADO"
		Return
	
	EndIf	

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Define Variaveis Private(Basicas)                            ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	Private aReturn  := {"Zebrado",1,"Administracao",2,2,1,"",1 }	//"Zebrado"###"Administra‡„o"
	Private NomeProg := "GPER008"
	Private aLinha   := {}
	Private nLastKey := 0
	Private cPerg    := "GPER008   "
	Private lCabec	:= .T.	
	Private cCcDesc	:= ""
	Private nSalCalc := 0

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Define Variaveis Private(Programa)                           ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	Private aInfo     := {}
	Private aRoteiro  := {}
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Variaveis Utilizadas na funcao IMPR                          ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	Private Titulo
	Private AT_PRG   := "GPER008"
	
	Private wCabec0  := 1
	Private wCabec1  := OemToAnsi(STR0009) // "Tipo            Matr/Seq Nome                           Lancamento          Tp Fornec          Fornecedor               Tp Plano              Cod Plano         Vlr. Func        Vlr. Empresa    Total"
	Private Li       := 0
	Private nTamanho := "G"
	Private CONTFL	 := 1

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica existencia da nova tabela Calculo do Plano de Saude - RHR.		³
	//³ Se Nao Existir apresenta mensagem informando a necessidade da execucao	³
	//³ do update para criacao e aborta o acesso ate que o update seja executado³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty( RetTableName( "RHR" ) )
		Aviso( STR0028, STR0029, { STR0030 } ) // "Atenção"## "Execute a opção do compatibilizador referente ao Novo Plano de Saúde. Para maiores informações, verifique respectivo Boletim Técnico." ## "OK"
		Return
	EndIf

	AjustaSX1(cPerg)
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Verifica as perguntas selecionadas                           ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	Pergunte(cPerg,.F.)
	
	Titulo := OemToAnsi( STR0001 ) // "Relatorio do Calculo de Planos de Saude"
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Envia controle para a funcao SETPRINT                        ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	wnrel	:=	"GPER008"            //Nome Default do relatorio em Disco
	wnrel	:=	SetPrint(cAliasSRA, wnrel, cPerg, Titulo, cDesc1, cDesc2, cDesc3, .F., aOrd,,nTamanho)
	
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Carregando variaveis mv_par?? para Variaveis do Sistema.     ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	nOrdem     	:= aReturn[8]
	dDataRef	:=	mv_par01	//	Data de Referencia - Competencia
	cAnoMes		:=	Substr(DTOS( dDataRef ), 1, 6)
	cFilDe     	:= mv_par02 	// Filial De
	cFilAte    	:= mv_par03		// Filial Ate
	cMatDe     	:= mv_par04		// Matricula De
	cMatAte    	:= mv_par05		// Matricula Ate
	cNomeDe    	:= mv_par06		// Nome De
	cNomeAte   	:= mv_par07		// Nome Ate
	cCcDe      	:= mv_par08		// Centro de Custo De
	cCcAte     	:= mv_par09		// Centro de Custo Ate
	cCategoria 	:= mv_par10 	// Categoria do Funcionario
	cSituacao  	:= mv_par11		// Situacao do Funcionario
	lAnalitico	:= If(mv_par12==1,.T., .F.) // Se a impressao e analitica
	nTpPlan    	:= mv_par13		// Tipo 1-Assistencia Médica, 2-Assistencia Odontologica ou 3-Ambos
	cForMedDe   := mv_par14		// Fornecedor Medico De
	cForMedAte  := mv_par15		// Fornecedor Medico Ate
	cForOdoDe   := mv_par16		// Fornecedor Odontologico De
	cForOdoAte  := mv_par17		// Fornecedor Odontologico Ate
	cTpPlanDe   := mv_par18		// Tipo de Plano De
	cTpPlanAte  := mv_par19		// Tipo de Plano Ate
	cPlanoDe    := mv_par20		// Cod. Plano De
	cPlanoAte   := mv_par21		// Cod. Plano Ate
	
	Pergunte("GPCALPL", .F.)
	nSalCalc  	:= mv_par10		// Calcular sobre salario ?
	
	lMovAberto 	:= .T.

	If cAnoMes < cFolMes
		lMovAberto := .F.
	EndIf
	
	If nLastKey = 27
		Return
	Endif
	
	SetDefault(aReturn,cAliasSRA)
	
	If nLastKey = 27
		Return
	Endif
	
	Titulo += "    "  + OemToAnsi(STR0027) + Substr(cAnoMes,5,2) + " / " + Substr(cAnoMes,1,4)
	
	RptStatus({|lEnd| ProcImp(@lEnd,wnRel,cAliasSRA)},Titulo)
	
	RestArea(aArea)

Return

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ ProcImp		³Autor³ Mauricio Takakura ³ Data ³05/11/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Impressao do Relatorio                                      ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ALL			                                                ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function ProcImp(lEnd, WnRel, cAliasSRA)

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Define Variaveis Locais (Programa)                           ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	Local cArqRHP	 	:= ""
	Local cQuery	 	:= ""
	Local cOrder	 	:= ""
	Local cIndKeyMov	:= cArqMov := cFiltro := ""
	Local aStru     	:= {}, aStruM := {}
	Local cFilSRACTT	:= FWJoinFilial( "SRA", "CTT" )
	Local cFilter		:= aReturn[7]
	Local nIndexRHP		:= 0
	Local nX			:= 0
	
	Private cAliasQ		:= "QSRA"
	Private cFilialAnt 	:= "  "
	Private cCcAnt     	:= Space(20)
	Private cMatAnt    	:= space(08)
	Private cTpOrigem	:= "" 
	Private cCodUsu		:= ""
	Private cAntMat 	:= ""
	Private lExeQry 	:= .F.

	Private aCC			:= {}
	Private aFil		:= {}
	Private aEmp		:= {}
	Private cAliasRHP 	:= "RHP"
	Private cAliasMov 	:= "RHR"
	Private cSvMov	 	:= "RHR"

	If !lMovAberto
		cAliasMov := "RHS"
		cSvMov 	  := "RHS"
	EndIf
	
	#IFDEF TOP
		lExeQry		:= 	!ExeInAs400()
	#ENDIF
    
    DbSelectArea( "SRA" )
	If !lExeQry
		DbSelectArea( cAliasRHP )
		DbSetOrder( 1 ) 
		cIndKeyRHP	:= "RHP_FILIAL+RHP_MAT+RHP_COMPPG+RHP_ORIGEM+RHP_CODIGO+RHP_TPLAN+RHP_TPFORN+RHP_CODFOR+RHP_PD" 

		cArqRHP		:= CriaTrab( Nil, .F. )
		IndRegua( "RHP", cArqRHP, cIndKeyRHP, , , , .F. )

		DbSelectArea( cAliasMov )
		DbSetOrder( 1 ) 
		
		If cAliasMov == "RHP"
			cIndKeyMov := "RHP_FILIAL+RHP_COMPPG"
		ElseIf cAliasMov == "RHR"
			cIndKeyMov := "RHR_FILIAL+RHR_COMPPG"	
		ElseIf cAliasMov == "RHS"
			cIndKeyMov := "RHS_FILIAL+RHS_COMPPG"	
		EndIf
		 
		cArqMov := CriaTrab( Nil, .F. )
		IndRegua( cAliasMov, cArqMov, cIndKeyMov)

		aStru := (cAliasMov)->( DbStruct() )
		aStruM := AClone(aStru)
		Aadd(aStru, { "RA_FILIAL", "C", Len(SRA->RA_FILIAL), 0 })
		Aadd(aStru, { "RA_MAT", "C", Len(SRA->RA_MAT), 0 })
		Aadd(aStru, { "RA_NOME", "C", Len(SRA->RA_NOME), 0 })
		Aadd(aStru, { "RA_CC", "C", Len(SRA->RA_CC), 0 })
		Aadd(aStru, { "RA_NASC", "D", Len(SRA->RA_NASC), 0 })
		Aadd(aStru, { "CTT_DESC01", "C", Len(CTT->CTT_DESC01), 0 })
		
		If nOrdem == 1	//-- Centro de Custo + Matricula
			cIndKeyMov := "RA_FILIAL+RA_CC+RA_MAT" 
		ElseIf nOrdem == 2	//-- Matricula
			cIndKeyMov := "RA_FILIAL+RA_MAT"
		ElseIf nOrdem == 3	//-- Nome
			cIndKeyMov := "RA_FILIAL+RA_NOME"
		Endif
		cIndKeyMov += "+" + cAliasMov + "_ORIGEM+" + cAliasMov + "_CODIGO+" + cAliasMov + "_TPFORN"

		cArqNome := CriaTrab(,.F.)
		cArqNome := RetArq(__LocalDriver,cArqNome,.T.)

		dbCreate(cArqNome,aStru,__LocalDriver)
		dbUseArea( .T.,__LocalDriver, cArqNome, cAliasQ, If(.F. .OR. .T., !.T., NIL), .F. )
		IndRegua(cAliasQ,FileNoExt(cArqNome)+"1",cIndKeyMov)
		
		DbSelectArea(cAliasMov)
		DbGoTop()
		While ! Eof()
			SRA->(DbSeek( ( cAliasMov )->&(cAliasMov + "_FILIAL") + ( cAliasMov )->&(cAliasMov + "_MAT") ))

			If ( SRA->RA_NOME < cNomeDe ) .Or. ( SRA->RA_NOME > cNomeAte ) .Or. ;
				( SRA->RA_MAT < cMatDe ) .Or. ( SRA->RA_MAT > cMatAte ) .Or. ;
				( SRA->RA_CC < cCcDe ) .Or. ( SRA->RA_CC > cCcAte ) .Or. ;
				!( SRA->RA_SITFOLH $ cSituacao ) .Or. ;
				!( SRA->RA_CATFUNC $ cCategoria )

				DbSkip()
				Loop
			EndIf

			If 	! ( ( cAliasMov )->&(cAliasMov + "_FILIAL") >= cFilDe .And. ( cAliasMov )->&(cAliasMov + "_FILIAL") <= cFilAte) .Or.;
				! ( ( cAliasMov )->&(cAliasMov + "_COMPPG") >= cAnoMes .And. ( cAliasMov )->&(cAliasMov + "_COMPPG") <= cAnoMes) .Or.;					
				If (nTpPlan == 1 .Or. nTpPlan == 2, ( cAliasMov )->&(cAliasMov + "_TPFORN") <> Str(nTpPlan, 1), .F.) .Or.;  
				If (( cAliasMov )->&(cAliasMov + "_TPFORN") = "1", ! ( ( cAliasMov )->&(cAliasMov + "_CODFOR") >= cForMedDe .And.;
									  			 	 				   ( cAliasMov )->&(cAliasMov + "_CODFOR") <= cForMedAte), .F.) .Or.;  
				If (( cAliasMov )->&(cAliasMov + "_TPFORN") = "2", ! ( ( cAliasMov )->&(cAliasMov + "_CODFOR") >= cForOdoDe .And.;
														 			   ( cAliasMov )->&(cAliasMov + "_CODFOR") <= cForOdoAte), .F.) .Or.;  
				! ((( cAliasMov )->&(cAliasMov + "_TPPLAN") >= Str(cTpPlanDe, 1) .And. ( cAliasMov )->&(cAliasMov + "_TPPLAN") <= Str(cTpPlanAte, 1)) .Or.;
			  Empty(( cAliasMov )->&(cAliasMov + "_TPPLAN")) ) .Or.;  
				! ((( cAliasMov )->&(cAliasMov + "_PLANO") >= cPlanoDe .And. ( cAliasMov )->&(cAliasMov + "_PLANO") <= cPlanoAte) .Or.;
			  Empty(( cAliasMov )->&(cAliasMov + "_PLANO")) )  
				DbSkip()
				Loop
			EndIf
			
			RecLock(cAliasQ, .T.)
			For nX := 1 To Len(aStruM)
				&("(cAliasQ)->" + aStruM[nX][1]) := (cAliasMov)->(FieldGet(nX))
			Next
			(cAliasQ)->(RA_FILIAL) := SRA->RA_FILIAL
			(cAliasQ)->(RA_MAT) := SRA->RA_MAT
			(cAliasQ)->(RA_NOME) := SRA->RA_NOME
			(cAliasQ)->(RA_CC) := SRA->RA_CC
			(cAliasQ)->(CTT_DESC01) := fDesc("CTT",(cAliasQ)->RA_CC,"CTT->CTT_DESC01",30)			

			DbSelectArea(cAliasMov)
			DbSkip()
		EndDo
	
		DbSelectArea(cAliasMov)
		If File(cArqMov+OrdBagExt())
			fErase(cArqMov+OrdBagExt())
		Endif
		(cAliasMov)->( retIndex() )
		
		DbSelectArea(cAliasQ)
		DbGoTop()
	Else
		cAliasQ	:= "QSRA"
		If nOrdem == 1	//-- Centro de Custo + Matricula
			cOrder	:= "1, 4, 2, 9, 10, 11"	// RA_FILIAL, RA_CC, RA_MAT, _ORIGEM, _CODIGO, _TPFORN 
		ElseIf nOrdem == 2	//-- Matricula
			cOrder	:= "1, 2, 9, 10, 11"	// RA_FILIAL, RA_MAT, _ORIGEM, _CODIGO, _TPFORN
		ElseIf nOrdem == 3	//-- Nome
			cOrder	:= "1, 3, 9, 10, 11"	// RA_FILIAL, RA_NOME, _ORIGEM, _CODIGO, _TPFORN
		Endif
		
		// Converter string en condicao de IN (Query)
		cSituacao  	:= fSqlIN( cSituacao, 1 )	// Situacao do Funcionario
		cCategoria 	:= fSqlIN( cCategoria, 1 ) 	// Categoria do Funcionario
	
		//-- Monta query de selecao da informacao
		cQuery	:= "SELECT DISTINCT SRA.RA_FILIAL, SRA.RA_MAT, SRA.RA_NOME, SRA.RA_CC, SRA.RA_ADMISSA, SRA.RA_NASC, SRA.R_E_C_N_O_ AS RA_RECNO, "
		cQuery	+= "CTT.CTT_CUSTO, CTT.CTT_DESC01 CTT_DESC01, MOV." + cAliasMov + "_ORIGEM ORIGEM, " 
		cQuery  += "MOV." + cAliasMov + "_CODIGO CODIGO, MOV." + cAliasMov + "_TPFORN TPFORN, MOV.* "
		cQuery	+= "FROM "+RetSqlName(cAliasMov)+" MOV "
		cQuery  += "INNER JOIN " + RetSqlName("SRA") + " SRA "
		cQuery  += "ON MOV." + cAliasMov + "_FILIAL = SRA.RA_FILIAL "
		cQuery  += "AND MOV." + cAliasMov + "_MAT = SRA.RA_MAT "
		cQuery  += "LEFT JOIN " + RetSqlName("CTT") + " CTT "
	
		If ! Empty( xFilial( "CTT" ) )
			cQuery  += "ON " + %exp:cFilSRACTT% + " AND "
		Else
			cQuery	+= "ON "
		EndIf
	
		cQuery	+= "SRA.RA_CC = CTT.CTT_CUSTO "
		cQuery	+= "WHERE SRA.RA_FILIAL BETWEEN '"	+ cFilDe	+"' AND '" + cFilAte	+ "' "
		cQuery	+=   "AND SRA.RA_MAT BETWEEN '"	+ cMatDe	+"' AND '" + cMatAte	+ "' "
		cQuery	+=   "AND SRA.RA_NOME BETWEEN '"	+ cNomeDe	+"' AND '" + cNomeAte	+ "' "
		cQuery	+=   "AND SRA.RA_CC BETWEEN '"	+ cCcDe		+"' AND '" + cCcAte		+ "' "
		cQuery	+=   "AND SRA.RA_SITFOLH IN("		+ cSituacao	+") "
		cQuery	+=   "AND SRA.RA_CATFUNC IN("		+ cCategoria+") "

		If nTpPlan == 1 .Or. nTpPlan == 2	// 1-Assistencia Médica ou 2-Assistencia Odontologica
			cQuery	+= "AND MOV." + cAliasMov + "_TPFORN = '" + Str(nTpPlan, 1) + "' "
		EndIf 
	
		//-- Filtra o parametro de/Até de Assistencia médica de acordo com o tipo do plano
		cQuery	+= "AND CASE WHEN MOV." + cAliasMov + "_TPFORN = '1' THEN " +;
		               "CASE WHEN MOV." + cAliasMov + "_CODFOR BETWEEN '" + cForMedDe + "' AND '" + cForMedAte + "' THEN 1 ELSE 0 END ELSE 1 END = 1 "
	
		//-- Filtra o parametro de/Até de Assistencia Odontologica de acordo com o tipo do plano
		cQuery	+= "AND CASE WHEN MOV." + cAliasMov + "_TPFORN = '2' THEN " +;
		               "CASE WHEN MOV." + cAliasMov + "_CODFOR BETWEEN '" + cForOdoDe + "' AND '" + cForOdoAte + "' THEN 1 ELSE 0 END ELSE 1 END = 1 "
		
		// Filtra o parametro do tipo de plano de/até
		cQuery	+= "AND (MOV." + cAliasMov + "_TPPLAN BETWEEN '" + Str(cTpPlanDe, 1) + "' AND '" + Str(cTpPlanAte, 1) + "' OR MOV." + cAliasMov + "_TPPLAN = '') "
	
		// Filtra o parametro do Código do Plano de/até
		cQuery	+= "AND (MOV." + cAliasMov + "_PLANO BETWEEN '" + cPlanoDe + "' AND '" + cPlanoAte + "' OR MOV." + cAliasMov + "_PLANO = '') "
	
		cQuery	+= "AND MOV." + cAliasMov + "_COMPPG = '" + cAnoMes + "' "
		
		cQuery	+= "AND MOV.D_E_L_E_T_ = ' ' "
		cQuery	+= "AND SRA.D_E_L_E_T_ = ' ' "
		cQuery	+= "AND CTT.D_E_L_E_T_ = ' '  "
		cQuery	+= "ORDER BY " + cOrder

		cQuery	:= ChangeQuery( cQuery )
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasQ, .F., .T.)
		TcSetField(cAliasQ, "RA_NASC", "D", 8,0)
	EndIf

	dbSelectArea( cAliasQ )
	SetRegua((cAliasQ)->(RecCount()))
	
	cAntMat := ""
                              
	While !(cAliasQ)->(Eof())
		
		cCcDesc	:= "" // Ao ocorrer a troca de filiais, nao sera 'carregado' a descricao do centro de custo utilizado anteriormente.

		If lExeQry
			SRA->(DbGoto((cAliasQ)->(RA_RECNO)))
		Else
			SRA->(DbSeek( ( cAliasQ )->RA_FILIAL + ( cAliasQ )->RA_MAT ))
		EndIf
			 
		If ! Empty(cFilter)
			If ! SRA->(&(cFilter))
				(cAliasQ)->(DbSkip())
				Loop
			EndIf
		EndIf
	
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Movimenta Regua Processamento                                ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		IncRegua()
	
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Cancela ImpresÆo ao se pressionar <ALT> + <A>                ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		If lEnd
			@Prow()+1,0 PSAY cCancel
			Exit
		EndIf
	
		If cAntMat <> ( cAliasQ )->RA_FILIAL + ( cAliasQ )->RA_MAT
			cAntMat := ( cAliasQ )->RA_FILIAL + ( cAliasQ )->RA_MAT
			cCodUsu		:= ""
			cTpOrigem	:= "" 
			//Se a competencia selecionada ja estiver fechada
			If !lMovAberto
				If lExeQry
					//-- Monta query de selecao da informacao
					cQuery	:= "SELECT *"
					cQuery	+= "FROM "+RetSqlName(cAliasRHP)+" RHP "
					cQuery	+= "WHERE "
					cQuery	+= "RHP.RHP_FILIAL = '"	+ ( cAliasQ )->RA_FILIAL +"'"
					cQuery	+= "AND RHP.RHP_MAT = '"	+ ( cAliasQ )->RA_MAT + "' "
					cQuery	+= "AND RHP.RHP_COMPPG = '" + cAnoMes + "' "
	
					If nTpPlan == 1 .Or. nTpPlan == 2	// 1-Assistencia Médica ou 2-Assistencia Odontologica
						cQuery	+= "AND RHP.RHP_TPFORN = '" + Str(nTpPlan, 1) + "' "
					EndIf 
				
					//-- Filtra o parametro de/Até de Assistencia médica de acordo com o tipo do plano
					cQuery	+= "AND CASE WHEN RHP.RHP_TPFORN = '1' THEN " +;
					               "CASE WHEN RHP.RHP_CODFOR BETWEEN '" + cForMedDe + "' AND '" + cForMedAte + "' THEN 1 ELSE 0 END ELSE 1 END = 1 "
				
					//-- Filtra o parametro de/Até de Assistencia Odontologica de acordo com o tipo do plano
					cQuery	+= "AND CASE WHEN RHP.RHP_TPFORN = '2' THEN " +;
					               "CASE WHEN RHP.RHP_CODFOR BETWEEN '" + cForOdoDe + "' AND '" + cForOdoAte + "' THEN 1 ELSE 0 END ELSE 1 END = 1 "
					
					// Filtra o parametro do tipo de plano de/até
					cQuery	+= "AND RHP.RHP_TPLAN BETWEEN '" + Str(cTpPlanDe, 1) + "' AND '" + Str(cTpPlanAte, 1) + "' "
				
					// Filtra o parametro do Código do Plano de/até
					cQuery	+= "AND RHP.RHP_CODIGO BETWEEN '" + cPlanoDe + "' AND '" + cPlanoAte + "' "
	
					cQuery	+= "AND RHP.D_E_L_E_T_ = ' '"
			
					cQuery	:= ChangeQuery( cQuery )
					
					If Select("RHP") > 0
						(cAliasRHP)->(dbclosearea())
					EndIf
					
					dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasRHP, .F., .T.)
				Else
					RHP->(DbSeek( ( cAliasQ )->(RA_FILIAL + RA_MAT + cAnoMes) ))
				EndIf
					
				While !(cAliasRHP)->(Eof()) .And. (cAliasRHP)->(RHP_FILIAL+RHP_MAT+RHP_COMPPG) == ( cAliasQ )->(RA_FILIAL + RA_MAT + cAnoMes)  
					fImpFun(cAliasRHP, 2)
					fTestaTotal(2)
				End Do
				(cAliasRHP)->(dbclosearea())
				dbSelectArea( cAliasQ )
			EndIf 
		EndIf
		
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Impressao do Funcionario                                     ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		fImpFun(cAliasQ)
		
		fTestaTotal()

	EndDo
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Termino do Relatorio                                         ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	(cAliasQ)->(dbclosearea())
	If ! lExeQry
		FErase(cArqNome)
		FErase(FileNoExt(cArqNome)+"1"+OrdBagExt())

		RHP->( retIndex() )
		If File(cArqRHP+OrdBagExt())
			fErase(cArqRHP+OrdBagExt())
		Endif
	EndIf

	dbSelectArea("SRA")
	Set Filter to
	dbSetOrder(1)
	Set Device To Screen
	If aReturn[5] = 1
		Set Printer To
		Commit
		ourspool(wnrel)
	EndIf
	MS_FLUSH()

Return

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ fImpFun		³Autor³ Mauricio Takakura ³ Data ³05/11/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Impressao do Funcionario                                    ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ALL			                                                ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function fImpFun(cAliasImp, nOpcao)
	
	Local cAux 
	Local cAtCodUsu 
	Local cNome		:= "" 
	Local cTab 		:= "S008"
	Local nCol 		:= 13
    Local nPosTab
	Local lHasDep	
	Local nBusca	:= 0
	Local nLinTab
	Local cMesAno	:= ""
	Local nSal		:= 0
	Local nSalario	:= 0
	Local nSalHora	:= 0 
	Local nSalDia	:= 0 
	Local nSalMes	:= 0 	

	Default nOpcao := 1

	//Tipo			Matr/Seq Nome							Lancamento  		Tp Fornec		  Fornecedor 			   Tp Plano              Cod Plano  	   Vlr. Func		Vlr. Empresa
	//1-Titular		xxxxxx - xxxxxxxxxxxxxxxxxxxxxxxxxxxxx  1-Co-participacao   1-Ass. Odontol.   xx-xxxxxxxxxxxxxxxxxxxx  x-Vlr Fixo por vida   xx-xxxxxxxxxxxxX  999,999,999.99   999,999,999.99
	//2-Dependente
	//3-Agregado
	
	If !Empty(cAnoMes)
		cMesAno := Substr(cAnoMes,5,6) + Substr(cAnoMes,1,4)
	EndIf

	If nOpcao == 1
		cAliasMov := cSvMov
	Else
		cAliasMov := cAliasRHP
	EndIf

	fTestaLinha()
	//-- Imprime o cabecalho inicial do primeiro registro a ser impresso.
	If Empty(cMatAnt) .And. Empty(cFilialAnt) .And. Empty(cCcAnt)
		fCabec(1,(cAliasQ)->RA_FILIAL)	//-- Filial
		If nOrdem == 1
			cCcDesc := (cAliasQ)->CTT_DESC01
			fCabec(2,(cAliasQ)->RA_CC,cCcDesc)	//-- Centro de custo
		EndIf
	EndIf
	
	cMatAnt	:= (cAliasQ)->RA_FILIAL + (cAliasQ)->RA_MAT
	If lAnalitico
		cDet := "" 
		
		// Impressao do Tipo
		If cTpOrigem <> (cAliasImp)->( &(cAliasMov + "_ORIGEM" ) )
			cTpOrigem	:= (cAliasImp)->( &(cAliasMov + "_ORIGEM" ) )
			cCodUsu		:= ""	// Ao trocar Origem limpa o Cod. Usuario para forcar impressao do 1o nome
			
			If cTpOrigem == "1" 
				cDet += cTpOrigem + "-" + OemToAnsi(STR0012) //"Titular"
			ElseIf cTpOrigem == "2" 
				cDet += cTpOrigem + "-" + OemToAnsi(STR0013) //"Dependente"
			Else
				cDet += cTpOrigem + "-" + OemToAnsi(STR0014) //"Agregado"
			EndIf
			cDet := If( Len(cDet) > 12, Substr(cDet,1,12), cDet+Space(12-Len(cDet)))
		Else
			cDet := Space(12)
		EndIf
		cDet += "  "

		// Impressao da matricula/Sequencia + Nome
		If cTpOrigem == "1" //Titular
			cAtCodUsu := (cAliasQ)->RA_MAT
		Else
			cAtCodUsu := (cAliasImp)->( &(cAliasMov + "_CODIGO" ) )
		EndIf

		If cCodUsu <> cAtCodUsu
			cCodUsu 	:= cAtCodUsu
			If cTpOrigem == "1" //Titular
				cNome := (cAliasQ)->RA_NOME
			ElseIf cTpOrigem == "2" //Dependente
				DbSelectArea( "SRB" )
				DbSetOrder( RetOrdem( "SRB", "RB_FILIAL+RB_MAT" ) )
				DbSeek( (cAliasQ)->RA_FILIAL + (cAliasQ)->RA_MAT, .F. )
				lHasDep := .F.
				While SRB->( !EOF() ) .and. SRB->RB_FILIAL + SRB->RB_MAT == (cAliasQ)->RA_FILIAL + (cAliasQ)->RA_MAT
					If SRB->RB_COD == cCodUsu
						lHasDep := .T.
						Exit
					EndIf
					SRB->( DbSkip() )
				EndDo
                cNome := SRB->RB_NOME
			Else
				DbSelectArea( "RHM" ) 
				DbSetOrder( RetOrdem( "RHM", "RHM_FILIAL+RHM_MAT+RHM_TPFORN+RHM_CODFOR+RHM_CODIGO"))
				DbSeek( (cAliasQ)->RA_FILIAL + (cAliasQ)->RA_MAT + (cAliasImp)->(&(cAliasMov + "_TPFORN")) + (cAliasImp)->(&(cAliasMov + "_CODFOR")) + (cAliasImp)->(&(cAliasMov + "_CODIGO")), .F.)
				If !Eof()
					cNome := RHM->RHM_NOME
				Else						
					DbSelectArea( "RHN" ) 
					DbSetOrder( RetOrdem( "RHN", "RHN_FILIAL+RHN_MAT+DTOS(RHN_DATA)"))
					DbSeek( (cAliasQ)->RA_FILIAL + (cAliasQ)->RA_MAT , .F.)
					While !Eof() 
						If RHN->RHN_CODIGO == cCodUsu .And. RHN->RHN_ORIGEM == cTpOrigem .And. RHN->RHN_TPFORN + RHN->RHN_CODFOR + RHN_PERFIM == (cAliasImp)->(&(cAliasMov + "_TPFORN")) + (cAliasImp)->(&(cAliasMov + "_CODFOR")) + cMesAno
							Exit
						EndIf
						RHN->( DbSkip() )
					EndDo
					cNome := RHN->RHN_NOME
				EndIf
			EndIf
			cAux := cCodUsu + "-" + cNome
			If Len(cAux) > 39
				cAux := Substr( cAux, 1, 39 )
			Else
				cAux := cAux + Space( 39 - Len(cAux) )
			EndIf
			cDet += cAux
		Else 
			cDet += Space(39)
		EndIf
		cDet += "  "
		
		// Impressao do Tipo de Lancamentos 
		If nOpcao == 1
			If (cAliasImp)->( &(cAliasMov + "_TPLAN")) == "1"
				cAux := (cAliasImp)->( &(cAliasMov + "_TPLAN")) + "-" + OemToAnsi(STR0015) //Planos
			ElseIf (cAliasImp)->( &(cAliasMov + "_TPLAN")) == "2"
				cAux := (cAliasImp)->( &(cAliasMov + "_TPLAN")) + "-" + OemToAnsi(STR0016) //Co-Participacao
			Else
				cAux := (cAliasImp)->( &(cAliasMov + "_TPLAN")) + "-" + OemToAnsi(STR0017) //Reembolso
			EndIf
		Else
			If (cAliasImp)->( &(cAliasMov + "_TPLAN")) == "1"
				cAux := "2-" + OemToAnsi(STR0016) //Co-Participacao
			Else
				cAux := "3-" + OemToAnsi(STR0017) //Reembolso
			EndIf		
		EndIf
		If Len(cAux) > 17
			cAux := Substr(cAux, 1, 17)
		Else
			cAux := cAux + Space( 17-Len(cAux) )
		EndIf
		cDet += cAux + "   "
		
		// Impressao do Tipo do Fornecedor
		If (cAliasImp)->( &(cAliasMov + "_TPFORN")) == "1"
			cAux := (cAliasImp)->( &(cAliasMov + "_TPFORN")) + "-" + OemToAnsi(STR0018) //"Ass. Medica"
		Else
			cAux := (cAliasImp)->( &(cAliasMov + "_TPFORN")) + "-" + OemToAnsi(STR0019) //"Ass. Odontol."
		EndIf
		If Len(cAux) > 15
			cAux := Substr(cAux, 1, 15)
		Else
			cAux := cAux + Space( 15-Len(cAux) )
		EndIf
		cDet += cAux + "   "
		
		// Impressao do Fornecedor 
		If (cAliasImp)->( &(cAliasMov + "_TPFORN")) == "1" 
			If ( nPosTab := fPosTab( "S016", (cAliasImp)->( &(cAliasMov + "_CODFOR")),"=", 4, ,,,,,,, (cAliasQ)->RA_FILIAL ) ) > 0
				cAux := fTabela("S016",nPosTab,5,,(cAliasQ)->RA_FILIAL)
			Else 
				cAux := " " 
			EndIf
		Else
			If ( nPosTab := fPosTab( "S017" , (cAliasImp)->( &(cAliasMov + "_CODFOR")),"=", 4, ,,,,,,, (cAliasQ)->RA_FILIAL ) ) > 0
				cAux := fTabela("S017",nPosTab,5,,(cAliasQ)->RA_FILIAL)
			Else 
				cAux := " " 
			EndIf
		EndIf
		cAux := (cAliasImp)->( &(cAliasMov + "_CODFOR")) + "-" + cAux 
		If Len( cAux ) > 23
			cAux := Substr(cAux, 1, 23 )
		Else
			cAux := cAux + Space( 23 - Len(cAux) )
		EndIf
		cDet += cAux + "  "
                        
		// Impressao do Tipo do Plano
		cAux := ""
		If nOpcao == 1 .And. ! Empty((cAliasImp)->( &(cAliasMov + "_TPPLAN")))
			If (cAliasImp)->( &(cAliasMov + "_TPPLAN")) == "1"
				cAux := (cAliasImp)->( &(cAliasMov + "_TPPLAN")) + "-" + OemToAnsi(STR0020) //"Faixa Salarial" 
			ElseIf (cAliasImp)->( &(cAliasMov + "_TPPLAN")) == "2"
				cAux := (cAliasImp)->( &(cAliasMov + "_TPPLAN")) + "-" + OemToAnsi(STR0021) //"Faixa Etaria" 
			ElseIf (cAliasImp)->( &(cAliasMov + "_TPPLAN")) == "3"
				cAux := (cAliasImp)->( &(cAliasMov + "_TPPLAN")) + "-" + OemToAnsi(STR0022) //"Vlr Fixo por vida" 
			ElseIf (cAliasImp)->( &(cAliasMov + "_TPPLAN")) == "4"
				cAux := (cAliasImp)->( &(cAliasMov + "_TPPLAN")) + "-" + OemToAnsi(STR0023) //"% Sobre salario" 
			ElseIf (cAliasImp)->( &(cAliasMov + "_TPPLAN")) == "5"
				cAux := (cAliasImp)->( &(cAliasMov + "_TPPLAN")) + "-" + OemToAnsi(STR0034) //"Salarial/Etaria"
			EndIf
		EndIf
		If Len(cAux) > 20
			cAux := Substr(cAux, 1, 20)
		Else
			cAux := cAux + Space( 20-Len(cAux) )
		EndIf
		cDet += cAux + "   "
		
		// Impressao do Plano
		cAux := ""
		If nOpcao == 1 .And. ! Empty((cAliasImp)->( &(cAliasMov + "_TPPLAN")))
			If (cAliasImp)->( &(cAliasMov + "_TPFORN")) == "1" 
				If (cAliasImp)->( &(cAliasMov + "_TPPLAN")) == "1" 
					cTab := "S008"
					nCol := 13
				ElseIf (cAliasImp)->( &(cAliasMov + "_TPPLAN")) == "2" 
					cTab := "S009"
					nCol := 13
				ElseIf (cAliasImp)->( &(cAliasMov + "_TPPLAN")) == "3" 
					cTab := "S028" 
					nCol := 12
				ElseIf (cAliasImp)->( &(cAliasMov + "_TPPLAN")) == "4" 
					cTab := "S029" 
					nCol := 15
				ElseIf (cAliasImp)->( &(cAliasMov + "_TPPLAN")) == "5" 
					cTab := "S059"
					nCol := 14
				EndIf
			ElseIf (cAliasImp)->( &(cAliasMov + "_TPFORN")) == "2"
				If (cAliasImp)->( &(cAliasMov + "_TPPLAN")) == "1" 
					cTab := "S013" 
					nCol := 13
				ElseIf (cAliasImp)->( &(cAliasMov + "_TPPLAN")) == "2" 
					cTab := "S014" 
					nCol := 13
				ElseIf (cAliasImp)->( &(cAliasMov + "_TPPLAN")) == "3" 
					cTab := "S030" 
					nCol := 12
				ElseIf (cAliasImp)->( &(cAliasMov + "_TPPLAN")) == "4" 
					cTab := "S031" 
					nCol := 15
				ElseIf (cAliasImp)->( &(cAliasMov + "_TPPLAN")) == "5" 
					cTab := "S060" 
					nCol := 14
				EndIf
			EndIf
			
			nLinTab := 0
			
			//Ajuste para verificar se utiliza salario base ou salario incorporado
			If nSalCalc == 1
				fSalario(@nSalario,@nSalHora,@nSalDia,@nSalMes,"A")
				If (SRA->RA_CATFUNC = "H")
					nBusca := SRA->RA_HRSMES * SRA->RA_SALARIO
				Else
					nBusca := nSalMes
				EndIf
			ElseIf nSalCalc == 2	
				fSalInc(@nSalario,@nSalMes,@nSalHora,@nSalDia)
				nBusca := nSalMes
			EndIf

			fTabela(cTab,1,4,,)
			
			If (cAliasImp)->( &(cAliasMov + "_TPPLAN")) == "1" 
				If ( nPosTab := fPosTab( cTab, (cAliasImp)->( &(cAliasMov + "_CODFOR")),"=", nCol, (cAliasImp)->( &(cAliasMov + "_PLANO")),"=", 4, ,@nLinTab,,, (cAliasQ)->RA_FILIAL ) ) > 0
					If ( nPosTab := fPosTab(cTab, (cAliasImp)->( &(cAliasMov + "_PLANO")),"=",4,nBusca,"<=",6,,nLinTab,,,(cAliasQ)->RA_FILIAL ) ) > 0
						cAux := fTabela(cTab,nPosTab,5,,(cAliasQ)->RA_FILIAL)
					EndIf
				Else 
					cAux := " " 
				EndIf
			ElseIf (cAliasImp)->( &(cAliasMov + "_TPPLAN")) == "5"
				nSal	:= nBusca
				nBusca	:= Year( dDataBase ) - Year( (cAliasQ)->RA_NASC )
				If Month( (cAliasQ)->RA_NASC ) > Month( dDataBase ) .OR. ((Month( (cAliasQ)->RA_NASC )== Month( dDataBase )))
					nBusca--
				EndIf				
				If ( nPosTab := fPosTab( cTab, (cAliasImp)->( &(cAliasMov + "_CODFOR")),"=", nCol, (cAliasImp)->( &(cAliasMov + "_PLANO")),"=", 4, ,@nLinTab,,, (cAliasQ)->RA_FILIAL ) ) > 0
					If ( nPosTab := fPosTab(cTab, (cAliasImp)->( &(cAliasMov + "_PLANO")),"=",4,nSal,"<=",6,,nLinTab,,,(cAliasQ)->RA_FILIAL, nBusca, "<=", 7 ) ) > 0
						cAux := fTabela(cTab,nPosTab,5,,(cAliasQ)->RA_FILIAL)
					EndIf
				Else 
					cAux := " " 
				EndIf				
			ElseIf (cAliasImp)->( &(cAliasMov + "_TPPLAN")) == "2"
				If ( nPosTab := fPosTab( cTab, (cAliasImp)->( &(cAliasMov + "_CODFOR")), "=", 13, (cAliasImp)->( &(cAliasMov + "_PLANO")), "=", 4, ,@nLinTab,,, (cAliasQ)->RA_FILIAL ) ) > 0
				
					If cTpOrigem == "1" 
						nBusca := Year( dDataBase ) - Year( (cAliasQ)->RA_NASC )
						If Month( (cAliasQ)->RA_NASC ) > Month( dDataBase ) .OR. ((Month( (cAliasQ)->RA_NASC )== Month( dDataBase )))
							nBusca--
						EndIf
					ElseIf cTpOrigem == "2" 
						nBusca := Year( dDataBase ) - Year( SRB->RB_DTNASC )
						If Month( SRB->RB_DTNASC ) > Month( dDataBase ) .OR. ((Month( SRB->RB_DTNASC )== Month( dDataBase )))
							nBusca--
						EndIf
					Else
						nBusca := Year( dDataBase ) - Year( RHM->RHM_DTNASC )
						If Month( RHM->RHM_DTNASC ) > Month( dDataBase ) .OR. ((Month( RHM->RHM_DTNASC )== Month( dDataBase )))
							nBusca--
						EndIf
					EndIf

					If ( nPosTab := fPosTab(cTab, (cAliasImp)->( &(cAliasMov + "_PLANO")),"=",4,nBusca,"<=",6,,nLinTab,,,(cAliasQ)->RA_FILIAL ) ) > 0
						cAux := fTabela(cTab,nPosTab,5,,(cAliasQ)->RA_FILIAL)
					Else 
						cAux := " " 
					EndIf
				EndIf
			Else
				If ( nPosTab := fPosTab( cTab, (cAliasImp)->( &(cAliasMov + "_CODFOR")),"=", nCol, (cAliasImp)->( &(cAliasMov + "_PLANO")),"=", 4, ,@nLinTab,,, (cAliasQ)->RA_FILIAL ) ) > 0
					cAux := fTabela(cTab,nPosTab,5,,(cAliasQ)->RA_FILIAL)
				Else 
					cAux := " " 
				EndIf
			EndIf	
	
			cAux := (cAliasImp)->( &(cAliasMov + "_PLANO")) + "-" + cAux 
		EndIf
		If Len( cAux ) > 23
			cAux := Substr(cAux, 1, 23 )
		Else
			cAux := cAux + Space( 23 - Len(cAux) )
		EndIf
		cDet += cAux + "  "

		cDet += Str( (cAliasImp)->( &(cAliasMov + "_VLRFUN")) , 12,2) + Space(3) 
		cDet += Str( (cAliasImp)->( &(cAliasMov + "_VLREMP")) , 12,2) + Space(4)
		
		cDet += Str( (cAliasImp)->( &(cAliasMov + "_VLRFUN")) + (cAliasImp)->( &(cAliasMov + "_VLREMP")), 12,2)
		
		Impr(cDet,"C")
	EndIf
	
	//-- Acumula Centro de custo / filial / empresa
	If ( nPos := Ascan(aCC,{|x| x[1] == (cAliasQ)->RA_CC}) ) > 0
		aCC[nPos,2]		+= 1
		aCC[nPos,3]		+= (cAliasImp)->( &(cAliasMov + "_VLRFUN"))
		aCC[nPos,4]		+= (cAliasImp)->( &(cAliasMov + "_VLREMP"))
	Else
		Aadd(aCC,{(cAliasQ)->RA_CC, 1, (cAliasImp)->( &(cAliasMov + "_VLRFUN")), (cAliasImp)->( &(cAliasMov + "_VLREMP"))})
	EndIf

	If ( nPos	:= Ascan(aFil,{|x| x[1] == (cAliasQ)->RA_FILIAL}) ) > 0
		aFil[nPos,2]	+= 1
		aFil[nPos,3]	+= (cAliasImp)->( &(cAliasMov + "_VLRFUN"))
		aFil[nPos,4]	+= (cAliasImp)->( &(cAliasMov + "_VLREMP"))
	Else
		Aadd(aFil,{(cAliasQ)->RA_FILIAL, 1, (cAliasImp)->( &(cAliasMov + "_VLRFUN")), (cAliasImp)->( &(cAliasMov + "_VLREMP"))})
	EndIf

	If ( nPos	:= Ascan(aEmp,{|X| X[1] == cEmpAnt}) ) > 0
		aEmp[nPos,2]	+= 1
		aEmp[nPos,3]	+= (cAliasImp)->( &(cAliasMov + "_VLRFUN"))
		aEmp[nPos,4]	+= (cAliasImp)->( &(cAliasMov + "_VLREMP"))
	Else
		Aadd(aEmp,{cEmpAnt, 1, (cAliasImp)->( &(cAliasMov + "_VLRFUN")), (cAliasImp)->( &(cAliasMov + "_VLREMP"))})
	EndIf

Return Nil

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ fTestaTotal	³Autor³ Mauricio Takakura ³ Data ³05/11/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Impressao do Totalizador                                    ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ALL			                                                ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function fTestaTotal(nOpcao)
	
	Default nOpcao := 1
	
	If nOpcao == 1
		dbSelectArea( cAliasQ )
	Else
		dbSelectArea( cAliasRHP )
	EndIf

	cFilialAnt := (cAliasQ)->RA_FILIAL              // Iguala Variaveis
	cCcAnt     := (cAliasQ)->RA_CC
	dbSkip()
	If nOpcao == 1
		If Eof()
			fImpCc(cCcAnt)
			fTestaLinha()
			fImpFil(cFilialAnt)
			fImpEmp()
		Elseif cFilialAnt # (cAliasQ)->RA_FILIAL
			lCabec	:= .F.
			fImpCc(cCcAnt)
			lCabec	:= 	.T.
			fTestaLinha()
			fImpFil(cFilialAnt)
		Elseif cCcAnt # (cAliasQ)->RA_CC .and. !(nOrdem == 2 .Or. nOrdem == 3)
			fImpCc(cCcAnt)   
		EndIf
	Else
		fTestaLinha()
	EndIf

Return

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ fImpCc     	³Autor³ Mauricio Takakura ³ Data ³05/11/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Impressao do Totalizador por Centro de Custo                ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ALL			                                                ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function fImpCc(cCcAnt)
	Local cDet		:= ""	
	Local nPos		:= 0
	Local nPos1		:= 0
	Local nx		:= 0
	
	If nOrdem == 2 .Or. nOrdem == 3
		Return Nil
	EndIf
	
	If ( nPos	:= Ascan(aCC,{|X| X[1] == cCcAnt}) ) == 0
		Return Nil
	Endif
	
	cDet := Space(1)
	Impr(cDet,"C")
	
	cDet := OemToAnsi(STR0024)  //" T O T A L  C E N T R O  D E  C U S T O S" ## " Funcionário(s) "
	
	cDet += Space(126) + Transform(aCC[nPos,3],"@E 9,999,999.99") + " "
	cDet += Space(2) + Transform(aCC[nPos,4],"@E 9,999,999.99") + " "
	cDet += Space(3) + Transform(aCC[nPos,3]+aCC[nPos,4],"@E 9,999,999.99") + " "
	Impr(cDet,"C")
	
	cDet := Repl("-",220)
	Impr(cDet,"C")

	cDet := ""
	Impr(cDet,"C")
	Impr(cDet,"C")
	
	fTestaLinha()
	//-- Imprime cabecalho para o proximo centro de custos
	cCcDesc := (cAliasQ)->CTT_DESC01
	
	If ( lCabec )		
		fCabec(2,(cAliasQ)->RA_CC,cCcDesc)	//-- Centro de custo
	EndIf	
	aCc	:=	{} // Limpa o Array, para evitar que sejam somados Centro de Custo com o mesmo codigo, de outras filiais.

Return Nil

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ fImpFil     	³Autor³ Mauricio Takakura ³ Data ³05/11/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Impressao do Totalizador por Filial                         ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ALL			                                                ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function fImpFil(cFilialAnt)

	Local cDescFil
	Local cDet		:= ""
	Local nPos		:= 0
	Local aInfo		:= {}
	Local nx		:= 0
	
	If ( nPos	:= Ascan(aFil,{|x| x[1] == cFilialAnt}) ) == 0
		Return Nil
	EndIf
	fInfo(@aInfo,cFilialAnt)

	cDet := Space(1)
	Impr(cDet,"C")

	cDet := OemToAnsi(STR0010) + aFil[nPos,1] + " - " + aInfo[1] //"Filial : "
	Impr(cDet,"C")

	cDet := Space(1)
	Impr(cDet,"C")

	cDet :=  OemToAnsi(STR0026) //" T O T A L    D A    F I L I A L         " ### "Funcionarios: " 
	cDet += Space(125) + Transform(aFil[nPos,3],"@E 9,999,999.99") + " "
	cDet += Space(2) + Transform(aFil[nPos,4],"@E 9,999,999.99") + " "
	cDet += Space(3) + Transform(aFil[nPos,3]+aFil[nPos,4],"@E 9,999,999.99") + " "

	Impr(cDet,"C")

	cDet := Repl("-",220)
	Impr(cDet,"C")

	Impr("","P")

	//-- Imprime cabecalho da proxima filial
	fCabec(1,(cAliasQ)->RA_FILIAL)	//-- Filial
	If ( lCabec )
		fCabec(2,(cAliasQ)->RA_CC,cCcDesc)	//-- Centro de custo	
	EndIf

Return Nil

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ fImpEmp    	³Autor³ Mauricio Takakura ³ Data ³05/11/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Impressao do Totalizador por Empresa                        ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ALL			                                                ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function fImpEmp()

	Local cDet	:= ""
	Local nPos	:= 0
	Local aInfo	:= {}
	Local nx	:= 0

	If ( nPos	:= Ascan(aEmp,{|X| X[1] == cEmpAnt}) ) == 0
		Return Nil
	EndIf
	fInfo(@aInfo,aFil[len(aFil),1])

	cDet := Space(1)
	Impr(cDet,"C")

	cDet := OemToAnsi(STR0005)+aEmp[nPos,1]+" - "+aInfo[2] //"Empresa: "
	Impr(cDet,"C")

	cDet := Space(1)
	Impr(cDet,"C")

	cDet := OemToAnsi(STR0025)  //" T O T A L    D A    E M P R E S A       " ### "Funcionarios" 
	cDet += Space(126) + Transform(aEmp[nPos,3],"@E 9,999,999.99") + " "
	cDet += Space(2) + Transform(aEmp[nPos,4],"@E 9,999,999.99") + " "
	cDet += Space(3) + Transform(aEmp[nPos,3]+aEmp[nPos,4],"@E 9,999,999.99") + " "
	Impr(cDet,"C")

	cDet := Repl("-",220)
	Impr(cDet,"C")

	Impr("","F")

Return Nil

/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ fCabec			³Autor³ Mauricio Takakura ³ Data ³05/11/2011³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Impressao do Cabecalho                                      ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ALL			                                                ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function	fCabec(nTipo, cCod, cDesc)

	Local cDet	:= ""
	Local aInfo	:= {}

	If Empty(cCod)
		Return
	EndIf

	If nTipo == 1
		fInfo(@aInfo, cCod)
		cDet := OemToAnsi(STR0010) + cCod + " - " + aInfo[1] // " Filial : "
		Impr(cDet,"C")
		cDet := Space(1)
		Impr(cDet,"C")
	ElseIf nTipo == 2
		cDet := OemToAnsi(STR0011) + cCod + " - " + cDesc //"C.Custo: "
		Impr(cDet,"C")
		cDet := Space(1)
		Impr(cDet,"C")
	EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPER008   ºAutor  ³Luis Artuso         º Data ³  10/17/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Efetua quebra na pagina para melhor visualizacao do relato-º±±
±±º          ³ rio.                                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fTestaLinha()
If Li > 55
	Li := 0
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AjustaSx1 ³ Autor ³Wagner Mobile Costa    ³ Data ³ 25.11.14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza grupo GPER008  									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³GPER008                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSx1(cPerg)

Local aArea    	:= GetArea()
Local aRegs		:= {}

dbSelectArea("SX1")
dbSetOrder(1)

aAdd(aRegs,{cPerg,"13" ,"Tipo Fornecedor","","","MV_CHD" ,"N",1,0,0,"C","","MV_PAR13","Assist Medica","","","","","As Odontologica","","",""   ,""   ,"Ambos"    ,""      ,""      ,""   ,""   ,""   ,""     ,""     ,""   ,""    ,""    ,""     ,""     ,""   ,""  ,""    ,"S"  ,""   ,""   ,""})
Aadd(aRegs,{cPerg,"14", "Fornecedor Medico de ?", "", "", "mv_che", "C", 3, 0, 0, "G" , "", "MV_PAR14" , ""     ,    ""   ,    ""   ,"","","","","","","","","","","","","","","","","","","","","","S008",""   ,"S"})
Aadd(aRegs,{cPerg,"15", "Fornecedor Medico ate ?", "", "", "mv_chf", "C", 3, 0, 0, "G" , "", "MV_PAR15" , ""     ,    ""   ,    ""   ,"","","","","","","","","","","","","","","","","","","","","","S008",""   ,"S"})
Aadd(aRegs,{cPerg,"16", "Fornecedor Odontologico De ?", "", "", "mv_chg", "C", 3, 0, 0, "G" , "", "MV_PAR16" , ""     ,    ""   ,    ""   ,"","","","","","","","","","","","","","","","","","","","","","S008",""   ,"S"})
Aadd(aRegs,{cPerg,"17", "Fornecedor Odontologico Ate ?", "", "", "mv_chh", "C", 3, 0, 0, "G" , "", "MV_PAR17" , ""     ,    ""   ,    ""   ,"","","","","","","","","","","","","","","","","","","","","","S008",""   ,"S"})
aAdd(aRegs,{cPerg,"18" ,"Tipo de Plano De ?","","","MV_CHI" ,"C",1,0,0,"C","","MV_PAR18","Faixa Salarial","","","","","Faixa Etaria","","",""   ,""   ,"Valor Fixo", "", "", "", "", "% S/ Salario", "", "", "", "", "Salarial/Etaria"    ,""     ,""     ,""   ,""  ,""    ,"S"  ,""   ,""   ,""})
aAdd(aRegs,{cPerg,"19" ,"Tipo de Plano ate ?","","","MV_CHJ" ,"C",1,0,0,"C","","MV_PAR19","Faixa Salarial","","","","","Faixa Etaria","","",""   ,""   ,"Valor Fixo", "", "", "", "", "% S/ Salario", "", "", "", "", "Salarial/Etaria"    ,""     ,""     ,""   ,""  ,""    ,"S"  ,""   ,""   ,""})
Aadd(aRegs,{cPerg,"20", "Codigo Plano de ?", "", "", "mv_chl", "C", 2, 0, 0, "G" , "", "MV_PAR20" , ""     ,    ""   ,    ""   ,"","","","","","","","","","","","","","","","","","","","","","",""   ,"S"})
Aadd(aRegs,{cPerg,"21", "Codigo Plano ate ?", "", "", "mv_chhm", "C", 2, 0, 0, "G" , "", "MV_PAR21" , ""     ,    ""   ,    ""   ,"","","","","","","","","","","","","","","","","","","","","","",""   ,"S"})

ValidPerg(aRegs, cPerg, .F.)

RestArea(aArea)

Return