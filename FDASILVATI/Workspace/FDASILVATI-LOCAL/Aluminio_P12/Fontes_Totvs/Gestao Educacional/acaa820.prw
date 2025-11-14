#Include "ACAA820.CH"   
#Include "PROTHEUS.ch"
#Include "TOPCONN.CH"



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACAA820  ºAutor  ³ Gustavo Henrique   º Data ³  20/01/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verificar quais alunos que nao compareceram na avaliacao   º±±
±±º          ³ e calcular suas respectivas medias.                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAA820(cBxNumRA, cBxCurso, cBxPerLet, cBxHabili, cBxTurma, lBatch, aMsgs )
Local oDlg
Local nOpca		 := 0
Local nTamAva    := 0
Local aArea		 := GetArea()
Local cPath      := __RelDir
Local cNomeArq   := "Ac820Log"
Local cExtArq    := ".##R"
Local cArquivo   := cPath + cNomeArq + cExtArq
Local lOk        := .T.
Local lNovoCM    := GetNewPar( "MV_ACCALCM",.F.)
Local lMVSimu    := GetNewPar( "MV_ACSIMUL",.F.)
Local lSimula    := .F.                                                           
      
Private nTamDISCIP := TamSx3("JAE_CODIGO")[1]

Default lBatch   := .F.
Default aMsgs    := {} // armazena as mensagens que serao utilizadas por outras funcoes

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()


AjustaSXB()
AjustaSX1()

Pergunte( "ACA820", .F. )
     
If Empty( cBxNumRA ) .or. Empty( cBxCurso ) .or. Empty( cBxPerLet ) .or. ( Empty( cBxTurma ) .and. Upper(AllTrim(FunName())) == "ACAA820")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para parametros :                       ³
	//³                                                              ³
	//³ mv_par01  // Curso Padrao de                                 ³
	//³ mv_par02  // Curso Padrao ate                                ³
    //³ mv_par03  // Curso Vigente ate                               ³
    //³ mv_par04  // Curso Vigente ate                               ³
    //³ mv_par05  // Ano Letivo de                                   ³
	//³ mv_par06  // Ano Letivo ate                                  ³
	//³ mv_par07  // Periodo do Ano de                               ³
	//³ mv_par08  // Periodo do Ano ate                              ³
	//³ mv_par09  // Periodo Letivo de                               ³
	//³ mv_par10  // Periodo Letivo ate                              ³
	//³ mv_par11  // Turma de                                        ³
	//³ mv_par12  // Turma ate                                       ³
	//³ mv_par13  // Disciplina de                                   ³
	//³ mv_par14  // Disciplina ate                                  ³
	//³ mv_par15  // RA de                                           ³
	//³ mv_par16  // RA ate                                          ³
	//³ mv_par17  // Unidade de                                      ³
	//³ mv_par18  // Unidade ate                                     ³
	//³ mv_par19  // Area de                                         ³
	//³ mv_par20  // Area ate                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	DEFINE MSDIALOG oDlg TITLE STR0001 FROM  165,145 TO 315,495 PIXEL OF oMainWnd  // "Encerramento de Notas"
	
	@ 10,10 SAY STR0002 SIZE 157, 07 OF oDlg PIXEL  //"Esta rotina procura todos os alunos nos parâmetros informados,"
	@ 20,10 SAY STR0003 SIZE 151, 07 OF oDlg PIXEL  //"que não possuem nota apontada, e gera apontamento como não"
	@ 30,10 SAY STR0004 SIZE 158, 07 OF oDlg PIXEL  //"compareceu recalculando a média para estes alunos."
	
	DEFINE SBUTTON FROM 60, 70 TYPE 5 ACTION Pergunte("ACA820",.T.) ENABLE OF oDlg
	DEFINE SBUTTON FROM 60,109 TYPE 1 ACTION (nOpca := 1, oDlg:End()) ENABLE OF oDlg
	DEFINE SBUTTON FROM 60,140 TYPE 2 ACTION oDlg:End() ENABLE OF oDlg
	
	ACTIVATE MSDIALOG oDlg CENTERED
	
else
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa as variaveis e as perguntas.                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nOpca := 1            
	                                            
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa o Arquivo Header do Curso Vigente.                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JAH->( dbSetOrder(1) )
	JAH->( dbSeek( xFilial("JAH")+cBxCurso ) )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para parametros :                       ³
	//³                                                              ³
	//³ mv_par01  // Curso Padrao de                                 ³
	//³ mv_par02  // Curso Padrao ate                                ³ 
	//³ mv_par03  // Curso Vigente de                                ³
	//³ mv_par04  // Curso Vigente ate                               ³
	//³ mv_par05  // Ano Letivo de                                   ³
	//³ mv_par06  // Ano Letivo ate                                  ³
	//³ mv_par07  // Periodo do Ano de                               ³
	//³ mv_par08  // Periodo do Ano ate                              ³
	//³ mv_par09  // Periodo Letivo de                               ³
	//³ mv_par10  // Periodo Letivo ate                              ³
	//³ mv_par11  // Turma de                                        ³
	//³ mv_par12  // Turma ate                                       ³
	//³ mv_par13  // Disciplina de                                   ³
	//³ mv_par14  // Disciplina ate                                  ³
	//³ mv_par15  // RA de                                           ³
	//³ mv_par16  // RA ate                                          ³
	//³ mv_par17  // Unidade de                                      ³
	//³ mv_par18 // Unidade ate                                     ³
	//³ mv_par19  // Area de                                         ³
	//³ mv_par20  // Area ate                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	           
	mv_par01 := JAH->JAH_CURSO
	mv_par02 := JAH->JAH_CURSO
	mv_par03 := JAH->JAH_CODIGO
	mv_par04 := JAH->JAH_CODIGO
	mv_par05 := Posicione("JAR",1,xFilial("JAR") + cBxCurso + cBxPerLet + cBxHabili,"JAR_ANOLET")
	mv_par06 := Posicione("JAR",1,xFilial("JAR") + cBxCurso + cBxPerLet + cBxHabili,"JAR_ANOLET")		
	mv_par07 := Posicione("JAR",1,xFilial("JAR") + cBxCurso + cBxPerLet + cBxHabili,"JAR_PERIOD")
	mv_par08 := Posicione("JAR",1,xFilial("JAR") + cBxCurso + cBxPerLet + cBxHabili,"JAR_PERIOD")
	mv_par09 := cBxPerLet
	mv_par10 := cBxPerLet
	mv_par11 := cBxTurma
	mv_par12 := cBxTurma
	mv_par13 := Replicate(" ",nTamDISCIP)                                  
	mv_par14 := Replicate("Z",nTamDISCIP)                                  
	mv_par15 := cBxNumRA
	mv_par16 := cBxNumRA
	mv_par17 := JAH->JAH_UNIDAD
	mv_par18 := JAH->JAH_UNIDAD
	mv_par19 := Posicione("JAF",1,xFilial("JAF") + JAH->JAH_CURSO + JAH->JAH_VERSAO,"JAF_AREA")
	mv_par20 := Posicione("JAF",1,xFilial("JAF") + JAH->JAH_CURSO + JAH->JAH_VERSAO,"JAF_AREA")
	
	lMVSimu := .F. // nao ativar simulacao quando o processo for inicializado por outra rotina	
	
	
endif

If nOpca == 1
	if ! lNovoCM
		if lMVSimu
			//Efetua simulção de Encerramento de Notas
			if MsgYesNo(STR0021) //"Deseja efetuar a Simulção de Encerramento de Notas antes da efetivação da mesma ?"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Função que efetua a montagem de interface diferenciada   ³
				//³demonstrando registros e situação enterior e posterior a ³
				//³geração do Encerramento de Notas.                        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				MsgRun(STR0022 ,STR0023 , { || ACMensVali(mv_par17,mv_par18,mv_par01,mv_par02,mv_par11,mv_par12,mv_par13,mv_par14,mv_par15,mv_par16,mv_par07,mv_par08,mv_par09,mv_par10,.F.) }) //"Processando seleção de Alunos"###"Aguarde"
				lSimula := .T.
			endif
		endif
		if !lSimula
			Processa( { || lOk := ACA820GerTRB(cArquivo, , , , lBatch, aMsgs ) }, "Encerramento de Notas", if(!Empty(cBxNumRA),"Encerrando Notas do Aluno "+cBxNumRA,"Selecionando Registros...") )  //Encerramento de Notas###Selecionando Registros

			if lOk .AND. ! lBatch .AND. Alltrim(Upper(FunName())) == "ACAA820"
				MsgInfo( STR0014 )	// Processamento concluido
			else
				if ! lOk .And. ! lBatch .and. Alltrim(Upper(FunName())) == "ACAA820" .AND. MsgYesNo(STR0016)	// "Visualiza o Arquivo de Log ?"
					AcaLog( cArquivo, space(30) )
					OurSpool(cNomeArq)
				endif
			endIf
		endif
	else
		Processa( { || lOk := ACA820GerTRB( cArquivo, lNovoCM, , , lBatch, aMsgs ) }, STR0001, STR0005 )  //Encerramento de Notas###Selecionando Registros
		if lOk
			MsgInfo( STR0014 )	// Processamento concluido
		else
			if ! lOk .And. lLog .And. MsgYesNo(STR0016) .and. Alltrim(Upper(FunName())) == "ACAA820"	// "Visualiza o Arquivo de Log ?"
				AcaLog( cArquivo, space(30) )
				OurSpool(cNomeArq)
			endif
		endIf
	endif
EndIf

RestArea( aArea )

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ACA820GerTRB º Autor ³ Gustavo Henrique º Data ³  21/01/03 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Busca todos os alunos dentro das condicoes especificadas   º±±
±±º          ³ no pergunte.                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPC1 - Nome do arquivo para gerar log quando utilizado o  º±±
±±º          ³         novo calculo de media (lNovoCM igual a .T.)        º±±
±±º          ³ EXPL2 - Flag para indicar se estah utilizando o novo       º±±
±±º          ³         calculo de media.                                  º±±
±±º          ³ EXPL3 - Flag para indicar se deve exibir gauge.            º±±
±±º          ³ EXPA4 - Array que indica as avaliacoes encerradas          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Menu Encerraento de notas e Encerramento automatico chamadoº±±
±±º          ³ da funcao ACEncNota()                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACA820GerTRB( cArquivo, lNovoCM, lGauge, aEncAva, lBatch, aMsgs )
Local nCont1 	:= 0
Local nCont2 	:= 1
Local nPosRA 	:= 0
Local nAlunos   := 0
Local nPosAva   := 0
Local nX		:= 0
Local aMed		:= {}
Local aTipoAva  := {}
Local lRet      := .T.		// Flag para indicar se o processamento ocorreu normalmente
Local lLog		:= .T.		// Flag para indicar se deve gerar log de processamento
Local cAvaEnc	:= ""		// Variavel auxiliar para criacao do array aEncAva
Local cCurso    := ""
Local cPerlet   := ""
Local cTurma    := ""
Local cHabilit  := ""
Local lMsg		:= .F.

Default aEncAva  := {}		// Flag para indicar se encerrou o apontamento para a disciplina
Default cArquivo := ""
Default lGauge   := .T. 
Default lBatch   := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se for processo batch desliga o log³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lGauge := ! lBatch

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso a geracao de log esteja ativada, verifica se o nome do arquivo foi passado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lLog
   lLog := !Empty( cArquivo )
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca os alunos que estao cursando para gerar o apontamento ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AC820Qry(.F.,lNovoCM)

JBQ->( dbSetOrder(1) )

QRY820->( dbEval( {|| nCont1++ } ) )
QRY820->( dbGoTop() )

if lGauge 
	ProcRegua( nCont1 )
endif

if lNovoCM
	
	while QRY820->( !eof() )
		
		if lGauge
			IncProc( STR0025+ Alltrim(Str(nCont2++))+"/"+Alltrim(Str(nCont1)) )	// Analisando a situacao do aluno
		endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³  Caso esteja em branco o tipo de nota da disciplina, aborta o processamento da disciplina e gera log para correcao do cadastro. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if lLog .and. Empty( QRY820->JAS_TIPNOT )
			// Tipo de nota da disciplina XXXX deve ser cadastrado para o curso vigente XXXXX, no periodo letivo XX e habilitação XXXXXX
			AcaLog( cArquivo, DToC(Date()) + " - "+Time()+": " + STR0017 + AllTrim( QRY820->JC7_DISCIP ) + STR0018 + AllTrim( QRY820->JBK_CODCUR ) + STR0019 + "," + AllTrim( QRY820->JBK_PERLET ) + STR0020 + AllTrim(QRY820->JBK_HABILI) )
			AADD( aMsgs, { QRY820->JC7_NUMRA, STR0017 + AllTrim( QRY820->JC7_DISCIP ) + STR0018 + AllTrim( QRY820->JBK_CODCUR ) + STR0019 + "," + AllTrim( QRY820->JBK_PERLET ) + STR0020 + AllTrim(QRY820->JBK_HABILI) } )
			lRet := .F.
			QRY820->( dbSkip() )
			loop
		endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria array aTipoAva com as avaliacoes e tipos para o curso vigente e periodo letivo posicionados. Com isso |
		//³ as avaliacoes do curso e periodo ficam em memoria, acessando a tabela de avaliacoes (JBQ) apenas uma vez.  |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nPosAva := aScan( aTipoAva, { |x| x[1]+x[2] == QRY820->( JBK_CODCUR+JBK_PERLET+JBK_HABILI ) } )
		if nPosAva == 0
			nPosAva := AC820RetAva( QRY820->JBK_CODCUR, QRY820->JBK_PERLET, QRY820->JBK_HABILI, @aTipoAva, nPosAva )
		endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se a disciplina for por Nota Unica, processa apenas as avaliacoes por nota unica ou se ³
		//³ a disciplina for por avaliacao, processa as avaliacoes do tipo regular ou integrada    |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		for nX := 1 to aTipoAva[nPosAva,4]
			if (QRY820->JAS_TIPNOT == "1" .and. aTipoAva[nPosAva,5,nX,3] == "4") .or. (QRY820->JAS_TIPNOT $ "23" .and. aTipoAva[nPosAva,5,nX,3] $ "13")
				// Gera apontamento como nao compareceu e adiciona no array o codigo a avaliacao que foi encerrada
				cAvaEnc := A820GerApo( QRY820->JAS_TIPNOT, aTipoAva[nPosAva,5,nX,1], aTipoAva[nPosAva,5,nX,2], lNovoCM )
				if !Empty(cAvaEnc) .and. aScan( aEncAva, cAvaEnc ) == 0
					AAdd( aEncAva, cAvaEnc )
				endif
			endif
		next nX
		
		// Alimenta array para calculo da media
		nPosRA := aScan( aMed, { |x| x[1] == QRY820->JC7_NUMRA } )
		if nPosRA == 0
			QRY820->( aAdd( aMed, { JC7_NUMRA, { { JBK_CODCUR, JBK_PERLET, JBK_HABILI, JBK_TURMA, JC7_DISCIP, OUTRAT == '1' } }, .F. } ) )
		else
			QRY820->( aAdd( aMed[nPosRA,2], { JBK_CODCUR, JBK_PERLET, JBK_HABILI, JBK_TURMA, JC7_DISCIP, OUTRAT == '1' } ) )
		endif
		
		QRY820->( dbSkip() )
	end
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calcula a media de todos os alunos para atualizar as situacoes para aprovado, reprovado ou exame ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if nCont1 > 0
		ACCalcMed( aMed, !lGauge )
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa novamente a query para selecionar apenas os alunos que estao em exame ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nCont1 := 0
	nCont2 := 1
	aMed   := {}
	
	QRY820->( dbCloseArea() )
	
	dbSelectArea("JBQ")
	
	AC820Qry( .T., lNovoCM )
	
	QRY820->( dbEval( {|| nCont1++ } ) )
	QRY820->( dbGoTop() )
	
	if lGauge
		ProcRegua( 0 )
		ProcRegua( nCont1 )
	endif
	
	while QRY820->( !eof() )
		
		if lGauge
			IncProc( STR0015+" "+Alltrim(Str(nCont2++))+"/"+Alltrim(Str(nCont1)) )	// Processando avaliacoes de exame
		endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³  Caso esteja em branco o tipo de nota da disciplina, aborta o processamento da disciplina e gera log para correcao do cadastro. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if lLog .and. Empty( QRY820->JAS_TIPNOT )
			// Tipo de nota da disciplina XXXX deve ser cadastrado para o curso vigente XXXXX, no periodo letivo XX e habilitação XXXXXX
			AcaLog( cArquivo, DToC(Date()) + " - "+Time()+": " + STR0017 + AllTrim( QRY820->JC7_DISCIP ) + STR0018 + AllTrim( QRY820->JBK_CODCUR ) + STR0019 + "," + AllTrim( QRY820->JBK_PERLET ) + STR0020 + AllTrim(QRY820->JBK_HABILI) )
			AADD( aMsgs, { QRY820->JC7_NUMRA, STR0017 + AllTrim( QRY820->JC7_DISCIP ) + STR0018 + AllTrim( QRY820->JBK_CODCUR ) + STR0019 + "," + AllTrim( QRY820->JBK_PERLET ) + STR0020 + AllTrim(QRY820->JBK_HABILI) } )
			lRet := .F.
			QRY820->( dbSkip() )
			loop
		endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria array aTipoAva com as avaliacoes e tipos para o curso vigente e periodo letivo posicionados. Com isso |
		//³ as avaliacoes do curso e periodo ficam em memoria, acessando a tabela de avaliacoes (JBQ) apenas uma vez.  |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nPosAva := aScan( aTipoAva, { |x| x[1]+x[2] == QRY820->( JBK_CODCUR+JBK_PERLET+JBK_HABILI ) } )
		if nPosAva == 0
			nPosAva := AC820RetAva( QRY820->JBK_CODCUR, QRY820->JBK_PERLET, QRY820->JBK_HABILI, @aTipoAva, nPosAva )
		endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Processa apenas avaliacoes do tipo exame que nao sao nota unica ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		for nX := 1 to aTipoAva[nPosAva,4]
			if QRY820->JAS_TIPNOT # "1" .and. aTipoAva[nPosAva,5,nX,3] == "2"
				// Gera apontamento como nao compareceu e adiciona no array o codigo a avaliacao de exame que foi encerrada
				cAvaEnc := A820GerApo( QRY820->JAS_TIPNOT, aTipoAva[nPosAva,5,nX,1], aTipoAva[nPosAva,5,nX,2], lNovoCM )
				if !Empty(cAvaEnc) .and. aScan( aEncAva, cAvaEnc ) == 0
					AAdd( aEncAva, cAvaEnc )
				endif
			endif
		next nX
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Alimenta array para calculo da media apenas dos alunos em exame. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nPosRA := aScan( aMed, { |x| x[1] == QRY820->JC7_NUMRA } )
		if nPosRA == 0
			QRY820->( aAdd( aMed, { JC7_NUMRA, { { JBK_CODCUR, JBK_PERLET, JBK_HABILI, JBK_TURMA, JC7_DISCIP, OUTRAT == '1' } }, .F. } ) )
		else
			QRY820->( aAdd( aMed[nPosRA,2], { JBK_CODCUR, JBK_PERLET, JBK_HABILI, JBK_TURMA, JC7_DISCIP, OUTRAT == '1' } ) )
		endif
		
		QRY820->( dbSkip() )
		
	enddo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa o calculo das medias para os apontamentos dos alunos em exame. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if nCont1 > 0
		ACCalcMed( aMed, !lGauge )
	endif
	
else
	if File(cArquivo)
		FErase(cArquivo)
	endif

	//Caso a Query retorne resultados em branco gera arquivo de Log
	if QRY820->( eof() )
		lMsg := .T.
	endif

	if lRet
		while QRY820->( !eof() )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica Avaliações cadastradas para o Curso Vigente³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//Verifica se a Data de Apontamento é menor do que a Data
			//Atual caso contrario não executa o Encerramento mostrando
			//Arquivo de Log
			if QRY820->JBQ_DTAPON >= Dtos(dDatabase) 
				if lLog
					AcaLog( cArquivo, DToC(Date()) + " - "+Time()+": " + "Data de Apontamento menor do que a cadastrada no Curso X Avaliações / Disciplina: "+;
					AllTrim( Substr(QRY820->JC7_DISCIP,1,Tamsx3("JAE_CODIGO")[1]));
					+" "+Substr(Posicione("JAE",1,xFilial("JAE")+QRY820->JC7_DISCIP,"JAE_DESC"),1,50)+Space(50 - Len(Substr(Posicione("JAE",1,xFilial("JAE")+QRY820->JC7_DISCIP,"JAE_DESC"),1,50)));
					+ " Curso: " + AllTrim( QRY820->JBK_CODCUR+" "+Substr(Posicione("JAH",1,xFilial("JAH")+QRY820->JBK_CODCUR,"JAH_DESC"),1,30) );
					+ " Perlet: " + AllTrim( QRY820->JBK_PERLET ) )
					lRet := .F.
					QRY820->( dbSkip() )
					loop
				endif
			endif		
			IncProc( STR0010+Alltrim(Str(nCont2++))+"/"+Alltrim(Str(nCont1)) )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³  Caso esteja em branco o tipo de nota da disciplina, aborta o processamento da disciplina e gera log para correcao do cadastro. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if lLog .and. Empty( QRY820->JAS_TIPNOT )
				// Tipo de nota da disciplina XXXX deve ser cadastrado para o curso vigente XXXXX, no periodo letivo XX e habilitação XXXXXX
				AcaLog( cArquivo, DToC(Date()) + " - "+Time()+": " + STR0017 + AllTrim( QRY820->JC7_DISCIP ) + STR0018 + AllTrim( QRY820->JBK_CODCUR ) + STR0019 + "," + AllTrim( QRY820->JBK_PERLET ) + STR0020 + AllTrim(QRY820->JBK_HABILI) )
				AADD( aMsgs, { QRY820->JC7_NUMRA, STR0017 + AllTrim( QRY820->JC7_DISCIP ) + STR0018 + AllTrim( QRY820->JBK_CODCUR ) + STR0019 + "," + AllTrim( QRY820->JBK_PERLET ) + STR0020 + AllTrim(QRY820->JBK_HABILI) } )
				lRet := .F.
				QRY820->( dbSkip() )
				loop
			endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se lançamento de Notas não foi efetuado em Outra Grade     ³
			//³Curricular gerando informações para a mesma no Apontamento de Notas.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if !Empty(QRY820->JC7_OUTCUR) // Curso relativo a Outras Grades Curriculares
				cCurso   := QRY820->JC7_OUTCUR
				cPerlet  := QRY820->JC7_OUTPER
				cTurma   := QRY820->JC7_OUTTUR
				cHabilit := QRY820->JC7_OUTHAB
			else  //Curso onde o Aluno tem Matricula
				cCurso   := QRY820->JBK_CODCUR
				cPerlet  := QRY820->JBK_PERLET
				cTurma   := QRY820->JBK_TURMA
				cHabilit := QRY820->JBK_HABILI
			endif
			
			//Caso não haja inconsistência, realiza o processamento, linha a linha
			if lRet
				JBQ->( dbSeek( xFilial("JBQ")+cCurso+cPerlet+cHabilit ) )
				while JBQ->( !eof() .and. JBQ_FILIAL+JBQ_CODCUR+JBQ_PERLET+JBQ_HABILI == xFilial("JBQ")+cCurso+cPerlet+cHabilit )
					if JBQ->JBQ_TIPO # "2"
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Se a disciplina for por Nota Unica, processa apenas as avaliacoes por nota unica ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						if QRY820->JAS_TIPNOT == "1" .and. JBQ->JBQ_TIPO == "4"
							A820GerApo( QRY820->JAS_TIPNOT, JBQ->JBQ_CODAVA, JBQ->JBQ_ATIVID, lNovoCM )
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Se a disciplina for por avaliacao, processa as avaliacoes do tipo regular ou integrada |
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						elseif QRY820->JAS_TIPNOT $ "23" .and. JBQ->JBQ_TIPO $ "13"
							A820GerApo( QRY820->JAS_TIPNOT, JBQ->JBQ_CODAVA, JBQ->JBQ_ATIVID, lNovoCM )
						endif
					endif
					JBQ->( dbSkip() )
				end 	
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Processa para alunos em exame ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Nao processa disciplinas de nota unica ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				if QRY820->JAS_TIPNOT # "1"
					JBQ->( dbSeek( xFilial("JBQ")+cCurso+cPerlet+cHabilit ) )
					while JBQ->( !eof() .and. JBQ_FILIAL+JBQ_CODCUR+JBQ_PERLET+JBQ_HABILI == xFilial("JBQ")+cCurso+cPerlet+cHabilit )
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Soh processa avaliacoes de exame. |
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						if JBQ->JBQ_TIPO == "2"
							A820GerApo( QRY820->JAS_TIPNOT, JBQ->JBQ_CODAVA, JBQ->JBQ_ATIVID, lNovoCM )
						endif
						JBQ->( dbSkip() )
					end
				endif
			endif
			QRY820->( dbSkip() )			
		end
	endif
endif
QRY820->( dbCloseArea() )
A820QryFrq(@lMsg)
If lMsg
	AcaLog( cArquivo, DToC(Date()) + " - "+Time()+": " + STR0026 ) //"Não foram encontradas ocorrências para o(s) Aluno(s) (Disciplinas com status de Cursando ou Exame) com os parâmetros selecionados anteriormente ! Retorne e refaça a consulta ! "
	lRet := .F.
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±                      
±±ºPrograma  ³ AC820Qry ºAutor  ³ Gustavo Henrique º Data ³  12/05/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Realiza a consulta dos alunos em situacao cursando ou    º±±
±±º          ³ exame para os parametros informados                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPL1 - Flag para indicar se eh para tratar apenas       º±±
±±º          ³ avaliacao de exame.                                      º±±
±±º          ³ EXPL2 - Flag para indicar se eh para utilizar as regras  º±±
±±º          ³ do novo calculo de media.                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Encerramento de Notas                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AC820Qry( lExame, lNovoCM )

Local cQuery   := ""

Default lExame := .F.

cQuery := " select  distinct "
cQuery += "         jbk_codcur, "
cQuery += "         jbk_perlet, "
cQuery += "         jbk_habili, "
cQuery += "         jbk_turma, "
cQuery += "         jc7_discip, "
cQuery += "         jas_tipnot, "
cQuery += "         '2' outrat, "
cQuery += "         jc7_numra, "
cQuery += "         jc7_codprf, "
cQuery += "         jc7_outcur, "
cQuery += "         jc7_outper, "
cQuery += "         jc7_outhab, "
cQuery += "         jc7_outtur, "
cQuery += "         jbq_dtapon  "
cQuery += "    from "+RetSqlName("jbe")+" jbe, "
cQuery += "         "+RetSqlName("jc7")+" jc7, "
cQuery += "         "+RetSqlName("jaf")+" jaf, "
cQuery += "         "+RetSqlName("jah")+" jah, "
cQuery += "         "+RetSqlName("jbk")+" jbk, "
cQuery += "         "+RetSqlName("jar")+" jar, "
cQuery += "         "+RetSqlName("jas")+" jas, "
cQuery += "         "+RetSqlName("jbq")+" jbq "
cQuery += "   where jbe.jbe_filial='"+xFilial("JBE")+"' "
cQuery += "    and  jc7.jc7_filial='"+xFilial("JC7")+"' "
cQuery += "    and  jaf.jaf_filial='"+xFilial("JAF")+"' "
cQuery += "    and  jah.jah_filial='"+xFilial("JAH")+"' "
cQuery += "    and  jbk.jbk_filial='"+xFilial("JBK")+"' "
cQuery += "    and  jas.jas_filial='"+xFilial("JAS")+"' "
cQuery += "    and  jbq.jbq_filial='"+xFilial("JBQ")+"' "
cQuery += "    and  jbe.jbe_numra  = jc7.jc7_numra "
cQuery += "    and  jbe.jbe_codcur = jc7.jc7_codcur "
cQuery += "    and  jbe.jbe_perlet = jc7.jc7_perlet "
cQuery += "    and  jbe.jbe_turma  = jc7.jc7_turma "
cQuery += "    and  jbe.jbe_habili = jc7.jc7_habili "
cQuery += "    and  jc7.jc7_codcur = jbk.jbk_codcur "
cQuery += "    and  jc7.jc7_perlet = jbk.jbk_perlet "
cQuery += "    and  jc7.jc7_turma  = jbk.jbk_turma "
cQuery += "    and  jc7.jc7_habili = jbk.jbk_habili "
cQuery += "    and  jbk.jbk_codcur = jar.jar_codcur "
cQuery += "    and  jbk.jbk_perlet = jar.jar_perlet "
cQuery += "    and  jbk.jbk_habili = jar.jar_habili "
cQuery += "    and  jbe.jbe_codcur = jah.jah_codigo "
cQuery += "    and  jar.jar_codcur = jas.jas_codcur "
cQuery += "    and  jar.jar_perlet = jas.jas_perlet "
cQuery += "    and  jar.jar_habili = jas.jas_habili "
cQuery += "    and  jbk.jbk_codcur = jbq.jbq_codcur "
cQuery += "    and  jbk.jbk_perlet = jbq.jbq_perlet "
cQuery += "    and  jbk.jbk_habili = jbq.jbq_habili "
cQuery += "    and  jah.jah_curso  = jaf.jaf_cod "
cQuery += "    and  jah_curso  Between '"+mv_par01+"' and '"+mv_par02+"' " 
cQuery += "    and  jah_codigo Between '"+mv_par03+"' and '"+mv_par04+"' " 
cQuery += "    and  jar_anolet Between '"+mv_par05+"' and '"+mv_par06+"' "
cQuery += "    and  jar_period Between '"+mv_par07+"' and '"+mv_par08+"' "
cQuery += "    and  jar_perlet Between '"+mv_par09+"' and '"+mv_par10+"' "
cQuery += "    and  jbk_perlet Between '"+mv_par09+"' and '"+mv_par10+"' "
cQuery += "    and  jbk_turma  Between '"+mv_par11+"' and '"+mv_par12+"' "
cQuery += "    and  jc7_discip Between '"+mv_par13+"' and '"+mv_par14+"' "
cQuery += "    and  jc7_numra  Between '"+mv_par15+"' and '"+mv_par16+"' "
cQuery += "    and  jah_unidad Between '"+mv_par17+"' and '"+mv_par18+"' "
cQuery += "    and  jaf_area   Between '"+mv_par19+"' and '"+mv_par20+"' "
//cQuery += "    and  jbq_dtapon < '"+dtos(dDatabase)+"' "
cQuery += "    and  jc7_outcur = '"+space(TamSX3("JC7_OUTCUR")[1])+"' "
cQuery += "    and  jc7_numpro = '"+space(TamSX3("JC7_NUMPRO")[1])+"' "
if lNovoCM
	cQuery += "   and jc7_situac = '" + if( lExame, "6", "1" ) + "' "
else
	cQuery += "   and jc7_situac in ('1','6') "
endif	
cQuery += "    and  ((jbq_tipo = '4' and jas_tipnot = '1' ) or (jbq_tipo <> '4' and jas_tipnot <> '1' ) )  "
if lNovoCM
	cQuery += " and ( jc7_situac = '" + if( lExame, "6", "1" ) + "' "
else
	cQuery += " and ( jc7_situac in ('1','6') "	
endif
cQuery += "    or   jc7_numra not in (select  "
cQuery += "                               jbs_numra "
cQuery += "                          from "+RetSqlName("jbs")+" jbs  "
cQuery += "                         where jbs_filial = '"+xFilial("JBS")+"'  "
cQuery += "                           and jbs_numra  = jc7_numra "
cQuery += "                           and jbs_codcur = jc7_codcur "
cQuery += "                           and jbs_perlet = jc7_perlet  "
cQuery += "                           and jbs_habili = jc7_habili  "
cQuery += "                           and jbs_turma  = jc7_turma  "
cQuery += "                           and jbs_coddis = jc7_discip  "
cQuery += "                           and jbs_codava = jbq_codava  "
cQuery += "                           and d_e_l_e_t_ = ' ' ) )  " 
cQuery += "    and  jbe.d_e_l_e_t_=' ' "
cQuery += "    and  jc7.d_e_l_e_t_=' ' "
cQuery += "    and  jaf.d_e_l_e_t_=' ' "
cQuery += "    and  jah.d_e_l_e_t_=' ' "
cQuery += "    and  jbk.d_e_l_e_t_=' ' "
cQuery += "    and  jas.d_e_l_e_t_=' ' "
cQuery += "    and  jbq.d_e_l_e_t_=' ' "
cQuery += "    and  jar.d_e_l_e_t_=' ' "
cQuery += " union "
cQuery += " select  distinct "
cQuery += "         jbk_codcur, "
cQuery += "         jbk_perlet, "
cQuery += "         jbk_habili, "
cQuery += "         jbk_turma, "
cQuery += "         jc7_discip, "
cQuery += "         jas_tipnot, "
cQuery += "         '1' outrat, "
cQuery += "         jc7_numra, "
cQuery += "         jc7_codprf, "
cQuery += "         jc7_outcur, "
cQuery += "         jc7_outper, "
cQuery += "         jc7_outhab, "
cQuery += "         jc7_outtur,  "
cQuery += "         jbq_dtapon  "
cQuery += "    from "+RetSqlName("jbe")+" jbe, "
cQuery += "         "+RetSqlName("jc7")+" jc7, "
cQuery += "         "+RetSqlName("jaf")+" jaf, "
cQuery += "         "+RetSqlName("jah")+" jah, "
cQuery += "         "+RetSqlName("jbk")+" jbk, "
cQuery += "         "+RetSqlName("jar")+" jar, "
cQuery += "         "+RetSqlName("jas")+" jas, "
cQuery += "         "+RetSqlName("jbq")+" jbq "
cQuery += "   where jbe.jbe_filial='"+xFilial("JBE")+"' "
cQuery += "    and  jc7.jc7_filial='"+xFilial("JC7")+"' "
cQuery += "    and  jaf.jaf_filial='"+xFilial("JAF")+"' "
cQuery += "    and  jah.jah_filial='"+xFilial("JAH")+"' "
cQuery += "    and  jbk.jbk_filial='"+xFilial("JBK")+"' "
cQuery += "    and  jas.jas_filial='"+xFilial("JAS")+"' "
cQuery += "    and  jbq.jbq_filial='"+xFilial("JBQ")+"' "
cQuery += "    and  jbe.jbe_numra  = jc7.jc7_numra "
cQuery += "    and  jbe.jbe_codcur = jc7.jc7_codcur "
cQuery += "    and  jbe.jbe_perlet = jc7.jc7_perlet "
cQuery += "    and  jbe.jbe_turma  = jc7.jc7_turma "
cQuery += "    and  jbe.jbe_habili = jc7.jc7_habili "
cQuery += "    and  jc7.jc7_outcur = jbk.jbk_codcur "
cQuery += "    and  jc7.jc7_outper = jbk.jbk_perlet "
cQuery += "    and  jc7.jc7_outtur = jbk.jbk_turma "
cQuery += "    and  jc7.jc7_outhab = jbk.jbk_habili "
cQuery += "    and  jbk.jbk_codcur = jar.jar_codcur "
cQuery += "    and  jbk.jbk_perlet = jar.jar_perlet "
cQuery += "    and  jbk.jbk_habili = jar.jar_habili "
cQuery += "    and  jc7.jc7_codcur = jah.jah_codigo "
cQuery += "    and  jar.jar_codcur = jas.jas_codcur "
cQuery += "    and  jar.jar_perlet = jas.jas_perlet "
cQuery += "    and  jar.jar_habili = jas.jas_habili "
cQuery += "    and  jbk.jbk_codcur = jbq.jbq_codcur "
cQuery += "    and  jbk.jbk_perlet = jbq.jbq_perlet "
cQuery += "    and  jbk.jbk_habili = jbq.jbq_habili "
cQuery += "    and  jah.jah_curso  = jaf.jaf_cod "
cQuery += "    and  jah_curso  Between '"+mv_par01+"' and '"+mv_par02+"' " 
cQuery += "    and  jah_codigo Between '"+mv_par03+"' and '"+mv_par04+"' " 
cQuery += "    and  jar_anolet Between '"+mv_par05+"' and '"+mv_par06+"' "
cQuery += "    and  jar_period Between '"+mv_par07+"' and '"+mv_par08+"' "
cQuery += "    and  jar_perlet Between '"+mv_par09+"' and '"+mv_par10+"' "
cQuery += "    and  jbk_perlet Between '"+mv_par09+"' and '"+mv_par10+"' "
cQuery += "    and  jbk_turma  Between '"+mv_par11+"' and '"+mv_par12+"' "
cQuery += "    and  jc7_discip Between '"+mv_par13+"' and '"+mv_par14+"' "
cQuery += "    and  jc7_numra  Between '"+mv_par15+"' and '"+mv_par16+"' "
cQuery += "    and  jah_unidad Between '"+mv_par17+"' and '"+mv_par18+"' "
cQuery += "    and  jaf_area   Between '"+mv_par19+"' and '"+mv_par20+"' "
//cQuery += "    and  jbq_dtapon < '"+dtos(dDatabase)+"' "
cQuery += "    and  jc7_numpro = '"+space(TamSX3("JC7_NUMPRO")[1])+"' "
if lNovoCM
	cQuery += "   and jc7_situac = '" + if( lExame, "6", "1" ) + "' "
else
	cQuery += "   and jc7_situac in ('1','6') "
endif	
cQuery += "    and  ((jbq_tipo = '4' and jas_tipnot = '1' ) or (jbq_tipo <> '4' and jas_tipnot <> '1' ) )  "
if lNovoCM
	cQuery += " and ( jc7_situac = '" + if( lExame, "6", "1" ) + "' "
else
	cQuery += " and ( jc7_situac in ('1','6') "	
endif
cQuery += "    or   jc7_numra not in (select  "
cQuery += "                               jbs_numra "
cQuery += "                          from "+RetSqlName("jbs")+" jbs  "
cQuery += "                         where jbs_filial = '"+xFilial("JBS")+"'  "
cQuery += "                           and jbs_numra  = jc7_numra "
cQuery += "                           and jbs_codcur = jc7_outcur  "
cQuery += "                           and jbs_perlet = jc7_outper  "
cQuery += "                           and jbs_habili = jc7_outhab  "
cQuery += "                           and jbs_turma  = jc7_outtur  "
cQuery += "                           and jbs_coddis = jc7_discip  "
cQuery += "                           and jbs_codava = jbq_codava  "
cQuery += "                           and d_e_l_e_t_ = ' ' ) )    " 
cQuery += "    and  jbe.d_e_l_e_t_=' ' "
cQuery += "    and  jc7.d_e_l_e_t_=' ' "
cQuery += "    and  jaf.d_e_l_e_t_=' ' "
cQuery += "    and  jah.d_e_l_e_t_=' ' "
cQuery += "    and  jbk.d_e_l_e_t_=' ' "
cQuery += "    and  jas.d_e_l_e_t_=' ' "
cQuery += "    and  jbq.d_e_l_e_t_=' ' "
cQuery += "    and  jar.d_e_l_e_t_=' ' "
cQuery += " order by  "
cQuery += "       jbk_codcur, "
cQuery += "       jbk_perlet,  "
cQuery += "       jbk_turma,  "
cQuery += "       jc7_discip,  "
cQuery += "       outrat,  "
cQuery += "       jc7_numra, "
cQuery += "       jc7_codprf  " 

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery),"QRY820", .F., .F. )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ A820GerApo º Autor  ³ Gustavo Henrique º Data ³ 22/01/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Gera apontamento de nota como nao compareceu, para a       º±±
±±º          ³ disciplina que nao tem nota apontada.                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPC1 - Tipo de disciplina 1 - Nota Unica                  º±±
±±º          ³                            2 - Avaliacao                   º±±
±±º          ³                            3 - Atividade                   º±±
±±º          ³ EXPC2 - Codigo da avaliacao atualmente processada          º±±
±±º          ³ EXPC3 - Avaliacao tem atividades (1=Sim;2=Nao)             º±±
±±º          ³ EXPL4 - Flag para indicar se estah sendo utilizado o novo  º±±
±±Ì          ³         calculo de media                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ EXPA1 - Codigo da avaliacao que foi encerrada              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A820GerApo( cTipo, cCodAva, cTemAtivid, lNovoCM )
Local aAlunos   := {}
Local aAreaJBQ  := JBQ->( GetArea() )
Local aAreaJBR  := JBR->( GetArea() )
Local aAreaJBS  := JBS->( GetArea() )
Local aAreaJDA  := JDA->( GetArea() )
Local aAreaJDB  := JDB->( GetArea() )
Local aAreaJDC  := JDC->( GetArea() )
Local lEncerra  := .T.
Local bChave    := {|| .T.}
Local bChave2   := {|| .T.} 
Local aArea		:= {}
Local cChave    := ""
Local cCurso    := ""
Local cPerlet   := ""
Local cTurma    := ""
Local cHabilit  := ""
Local cQuery 	:= ""
Default lNovoCM := .F.

if !lNovoCM
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se avaliacao for EXAME e o aluno nao estiver em situacao de exame, ignora ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if JBQ->JBQ_TIPO == "2"
		JC7->( dbSetOrder( if( QRY820->OUTRAT == "2", 1, 8 ) ) )
		JC7->( dbSeek( xFilial("JC7")+ QRY820->( JC7_NUMRA+JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA+JC7_DISCIP ) ) )  
		
		if JC7->JC7_SITUAC <> "6"
			return
		endif
	endif
	
endif  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Para avaliacoes que nao possuem atividades, mesmo que o tipo de nota seja por atividade, sera apontada nota regular³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTipo := if( cTipo == "3" .and. cTemAtivid <> "1", "2", cTipo )

Begin Transaction

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso seja por nota unica ou por avaliacao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTipo $ "12"		// 1=Nota Unica; 2=Por Avaliacao
	if !Empty(QRY820->JC7_OUTCUR)
		//Nos casos onde o Apontamento de Notas será efetuado no Curso da Outra Grade Curricular
		bChave  := {|| QRY820->( JC7_OUTCUR+JC7_OUTPER+JC7_OUTHAB+JC7_OUTTUR+JC7_DISCIP+cCodAva ) }
		bChave2 := {|| QRY820->( JC7_OUTCUR+JC7_OUTPER+JC7_OUTHAB+JC7_OUTTUR+JC7_DISCIP+cCodAva+JC7_NUMRA ) }
		cCurso   := QRY820->JC7_OUTCUR
		cPerlet  := QRY820->JC7_OUTPER
		cTurma   := QRY820->JC7_OUTTUR
		cHabilit := QRY820->JC7_OUTHAB
	else
		bChave  := {|| QRY820->( JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA+JC7_DISCIP+cCodAva ) }
		bChave2 := {|| QRY820->( JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA+JC7_DISCIP+cCodAva+JC7_NUMRA ) }
		cCurso   := QRY820->JBK_CODCUR
		cPerlet  := QRY820->JBK_PERLET
		cTurma   := QRY820->JBK_TURMA
		cHabilit := QRY820->JBK_HABILI
	endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera header de apontamento caso nao exista ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JBR->( dbSetOrder(1) )
	if JBR->( !dbSeek( xFilial("JBR")+Eval(bChave) ) )
		RecLock( "JBR", .T. )
		JBR->JBR_FILIAL := xFilial( "JBR" )
		JBR->JBR_CODCUR := cCurso
		JBR->JBR_PERLET := cPerlet
		JBR->JBR_HABILI := cHabilit
		JBR->JBR_TURMA  := cTurma
		JBR->JBR_CODAVA := cCodAva
		JBR->JBR_CODDIS := QRY820->JC7_DISCIP
		JBR->JBR_MATPRF := QRY820->JC7_CODPRF
		JBR->( MsUnlock() )
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso nao exista item do apontamento, gera apontamento como nao compareceu ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JBS->( dbSetOrder(1) )
	lEncerra := JBS->( !dbSeek( xFilial("JBS")+Eval(bChave2) ) )
	if lEncerra
		
		RecLock( "JBS", .T. )
		JBS->JBS_FILIAL := xFilial( "JBS" )
		JBS->JBS_CODCUR := cCurso
		JBS->JBS_PERLET := cPerlet
		JBS->JBS_HABILI := cHabilit
		JBS->JBS_TURMA  := cTurma
		JBS->JBS_CODDIS := QRY820->JC7_DISCIP
		JBS->JBS_CODAVA := cCodAva
		JBS->JBS_MATPRF := QRY820->JC7_CODPRF
		JBS->JBS_NUMRA  := QRY820->JC7_NUMRA
		JBS->JBS_CONCEI := ""
		JBS->JBS_NOTA   := 0
		JBS->JBS_COMPAR := "2"	// Nao compareceu
		JBS->JBS_OUTRAT := QRY820->OUTRAT
		JBS->JBS_DTAPON := dDataBase
		JBS->( MsUnlock() )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Gera histohrico de apontamento de notas ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		A820GerHis( cTipo, cCodAva )
		
	endif
	
	if ! lNovoCM
		AAdd( aAlunos, { QRY820->JC7_NUMRA, QRY820->OUTRAT } )
	endif
	
Elseif cTipo == "3"		// 3=Por Atividade
	
	JDA->( dbSetOrder(1) )
	JDA->( dbSeek( xFilial("JDA")+QRY820->( JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA+JC7_DISCIP+cCodAva ) ) )
	
	while JDA->( !eof() .and. JDA_FILIAL+JDA_CODCUR+JDA_PERLET+JDA_HABILI+JDA_TURMA+JDA_CODDIS+JDA_CODAVA == xFilial("JDA")+QRY820->( JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA+JC7_DISCIP+cCodAva ) )
		
		JDB->( dbSetOrder(1) )
		if JDB->( !dbSeek( xFilial("JDB")+QRY820->( JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA+JC7_DISCIP+cCodAva+JDA->JDA_ATIVID ) ) )
			
			RecLock( "JDB", .T. )
			JDB->JDB_FILIAL := xFilial( "JDB" )
			JDB->JDB_CODCUR := QRY820->JBK_CODCUR
			JDB->JDB_PERLET := QRY820->JBK_PERLET
			JDB->JDB_HABILI := QRY820->JBK_HABILI
			JDB->JDB_TURMA  := QRY820->JBK_TURMA
			JDB->JDB_CODDIS := QRY820->JC7_DISCIP
			JDB->JDB_CODAVA := cCodAva
			JDB->JDB_ATIVID := JDA->JDA_ATIVID
			JDB->( msUnlock() ) 
			
		endif
		
		JDC->( dbSetOrder(2) ) // JDC_FILIAL+JDC_NUMRA+JDC_CODCUR+JDC_PERLET+JDC_HABILI+JDC_TURMA+JDC_CODDIS+JDC_CODAVA+JDC_ATIVID
		lEncerra := JDC->( !dbSeek( xFilial("JDC")+QRY820->( JC7_NUMRA+JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA+JC7_DISCIP+cCodAva+JDA->JDA_ATIVID ) ) )
		if lEncerra
			
			RecLock( "JDC", .T. )
			JDC->JDC_FILIAL := xFilial("JDC")
			JDC->JDC_CODCUR := QRY820->JBK_CODCUR
			JDC->JDC_PERLET := QRY820->JBK_PERLET
			JDC->JDC_HABILI := QRY820->JBK_HABILI
			JDC->JDC_TURMA  := QRY820->JBK_TURMA
			JDC->JDC_CODDIS := QRY820->JC7_DISCIP
			JDC->JDC_CODAVA := cCodAva
			JDC->JDC_ATIVID := JDA->JDA_ATIVID
			JDC->JDC_NUMRA  := QRY820->JC7_NUMRA
			JDC->JDC_CONCEI := ""
			JDC->JDC_NOTA   := 0
			JDC->JDC_COMPAR := "2"		// Nao compareceu
			JDC->JDC_OUTRAT := QRY820->OUTRAT
			JDC->( msUnlock() )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gera histohrico de apontamento de notas x atividade ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			A820GerHis( cTipo, cCodAva )
			
		endif
		
		JDA->( dbSkip() )
		
	end
	
	if !lNovoCM
		AAdd( aAlunos, { QRY820->JC7_NUMRA, QRY820->OUTRAT } )
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava JBS e JBR para as atividades                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	A820Ativ( cCodAva, @aAlunos, lNovoCM )
endif

end Transaction

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recalcula a media dos alunos no curso, periodo, turma e disciplina da avalicacao atual |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !lNovoCM .And. Len( aAlunos ) > 0
	// Encerrameneto de Notas // Aguarde, recalculando média dos alunos...
	AcaCalcMedia( QRY820->JBK_CODCUR, QRY820->JBK_PERLET, QRY820->JBK_HABILI, QRY820->JBK_TURMA, QRY820->JC7_DISCIP, aAlunos, JBQ->JBQ_TIPO, .T., 3 )
endif   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se avaliacao for EXAME e o aluno nao compareceu, entao reprova³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aArea := getArea() 
cQuery := "SELECT R_E_C_N_O_ REC FROM " + retsqlname('JC7')
cQuery += " WHERE JC7_FILIAL = '" + xFilial('JC7') + "'"
cQuery += " AND JC7_NUMRA    = '" + QRY820->JC7_NUMRA  + "'"
cQuery += " AND JC7_CODCUR   = '" + QRY820->JBK_CODCUR + "'"
cQuery += " AND JC7_PERLET   = '" + QRY820->JBK_PERLET + "'"
cQuery += " AND JC7_HABILI   = '" + QRY820->JBK_HABILI + "'"
cQuery += " AND JC7_TURMA    = '" + QRY820->JBK_TURMA  + "'"
cQuery += " AND JC7_DISCIP   = '" + QRY820->JC7_DISCIP + "'"
cQuery += " AND JC7_SITUAC   = '5'" //SITUAC == 5 REPROVADO EXAME
cQuery += " AND D_E_L_E_T_  <> '*' " 
TCQuery cQuery NEW ALIAS 'TCQUPD'
dbSelectArea('TCQUPD')
dbSelectArea('JC7') 
TCQUPD->(dbGoTop())
While TCQUPD->(!Eof())
	JC7->(dbGoTo(TCQUPD->REC))
	RecLock("JC7",.F.)
 	JC7->JC7_SITUAC := '3'  //SITUAC == 3 Reprovado por nota  
    JC7->(msUnlock())
	TCQUPD->(dbSkip())	
EndDo 
TCQUPD->(dbCloseArea())	
RestArea(aArea)  

// Restaura ordem e recno das tabelas
JBQ->( RestArea( aAreaJBQ ) )
JBR->( RestArea( aAreaJBR ) )
JBS->( RestArea( aAreaJBS ) )
JDA->( RestArea( aAreaJDA ) )
JDB->( RestArea( aAreaJDB ) )
JDC->( RestArea( aAreaJDC ) )

Return if( lEncerra, cCodAva, "" )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ A820GerHis º Autor ³ Gustavo Henrique   º Data ³  24/01/03 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Gera historico de apontamento de notas                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPC1 - Tipo de disciplina: 1=Nota Unica                   º±±
±±º          ³                             2=Por Avaliacao                º±±
±±º          ³                             3=Por Atividade                º±±
±±º          ³ EXPC2 - Codigo da avaliacao                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A820GerHis( cTipo, cCodAva )

RecLock( "JD7", .T. )

JD7->JD7_FILIAL := xFilial( "JD7" )
JD7->JD7_CODCUR := QRY820->JBK_CODCUR
JD7->JD7_PERLET := QRY820->JBK_PERLET
JD7->JD7_HABILI := QRY820->JBK_HABILI
JD7->JD7_TURMA  := QRY820->JBK_TURMA
JD7->JD7_CODDIS := QRY820->JC7_DISCIP
JD7->JD7_CODAVA := cCodAva
JD7->JD7_ATIVID	:= If( cTipo == "3", JDA->JDA_ATIVID, "" )
JD7->JD7_MATPRF := QRY820->JC7_CODPRF
JD7->JD7_NUMRA  := QRY820->JC7_NUMRA
JD7->JD7_DTALTE := MsDate()
JD7->JD7_HORA   := Time()
JD7->JD7_NOTA   := 0
JD7->JD7_COMPAR := "2"
JD7->JD7_OUTRAT := QRY820->OUTRAT
JD7->JD7_USUA   := SubStr( cUsuario, 7, 15 )

// Inclusao pela rotina de Encerramento de Notas
MSMM( , TamSx3("JD7_MOTALT")[1],, STR0012, 1,,, "JD7", "JD7_CODMOT" ) 

// Alteração da Situação do Aluno
If JBQ->JBQ_TIPO == "2" .AND. JD7->JD7_COMPAR =="2"
	JD7->JD7_SITUAC = "5"
Endif

JD7->( MsUnlock() )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ A820Ativ   º Autor ³ Rafael Rodrigues   º Data ³  12/02/03 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Grava a JBS apos apontamento de notas de atividades.       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPC1 - Codigo da avaliacao de atividades                  º±±
±±º          ³ EXPA2 - Alunos para o calculo da media antigo, utilizado   º±±
±±º          ³         apenas com o parametro MV_ACCALCM desativado.      º±±
±±º          ³ EXPL3 - Flag para indicar se estah sendo utilizado o novo  º±±
±±º          ³         calculo de media.                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A820Ativ( cCodAva, aAlunos, lNovoCM )
Local lFezTodas := .T.
Local cNumRADC  := JDC->JDC_NUMRA
Local nNotas	:= 0
Local nPesos	:= 0
Local aAtivids	:= {}
Local aAreaJDA	:= JDA->( GetArea() )
Local aAreaJDC	:= JDC->( GetArea() )
Local aAreaJBS  := JBS->( GetArea() )
Local aAreaJBR  := JBR->( GetArea() )
Local lConceito := Posicione("JAR",1,xFilial("JAR")+JDB->JDB_CODCUR+JDB->JDB_PERLET+JDB->JDB_HABILI,"JAR_CRIAVA") == "2"
Local cEqvCon	:= if( !lConceito, "", Posicione("JAR",1,xFilial("JAR")+JDB->JDB_CODCUR+JDB->JDB_PERLET+JDB->JDB_HABILI,"JAR_EQVCON") )
Local j			:= 0

JDA->( dbSetOrder(1) )
JDA->( dbSeek( xFilial("JDA") + QRY820->( JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA+JC7_DISCIP+cCodAva ) ) )
While JDA->( !Eof() ) .and. JDA->( JDA_FILIAL+JDA_CODCUR+JDA_PERLET+JDA_HABILI+JDA_TURMA+JDA_CODDIS+JDA_CODAVA ) == xFilial("JDA")+QRY820->( JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA+JC7_DISCIP+cCodAva )
	aAdd( aAtivids, {JDA->JDA_ATIVID, JDA->JDA_PESO} )
	JDA->( dbSkip() )
EndDo

JDC->( dbSetOrder( 2 ) )
For j := 1 To Len(aAtivids)
	lFezTodas := lFezTodas .and. JDC->( dbSeek( xFilial("JDC")+QRY820->( JC7_NUMRA+JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA+JC7_DISCIP+cCodAva )+aAtivids[j][1] ) )
	
	If lFezTodas
		nNotas += ( JDC->JDC_NOTA * aAtivids[j,2] )
		nPesos += aAtivids[j,2]
	EndIf
Next j

JDC->( RestArea( aAreaJDC ) )

If lFezTodas		// Grava o apontamento no JBS.
	JBS->( dbSetOrder(1) )	// JBS_FILIAL+JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS+JBS_CODAVA+JBS_NUMRA
	if JBS->( !dbSeek(xFilial("JBS") + JDC->( JDC_CODCUR + JDC_PERLET + JDC_HABILI + JDC_TURMA + JDC_CODDIS + JDC_CODAVA + JDC_NUMRA ) ) )
		nNota := nNotas / nPesos
		
		If ExistBlock("ACAA760N")
			nNota := U_ACAA760N(nNota, JDC->JDC_CODCUR, JDC->JDC_PERLET, JDC->JDC_HABILI ) // Criterios de arredondamento
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso Criterio de Avaliacao for por conceito grava media da tabela de equivalencia ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lConceito
			dbSelectArea("JDF")
			dbSeek(xFilial("JDF")+cEqvCon)
			
			While JDF->JDF_FILIAL+JDF->JDF_CODIGO == xFilial("JDF")+cEqvCon
				If (nNota >= JDF->JDF_NOTINI) .and. (nNota <= JDF->JDF_NOTFIN)
					nNota := JDF->JDF_NOTAPO
					
					Exit
				EndIf
				
				JDF->(dbSkip())
			EndDo
		EndIf
		
		RecLock("JBS", .T.)
		
		JBS->JBS_FILIAL := xFilial("JBS")
		JBS->JBS_CODCUR := JDC->JDC_CODCUR
		JBS->JBS_PERLET := JDC->JDC_PERLET
		JBS->JBS_HABILI := JDC->JDC_HABILI
		JBS->JBS_TURMA  := JDC->JDC_TURMA
		JBS->JBS_CODDIS := JDC->JDC_CODDIS
		JBS->JBS_MATPRF := QRY820->JC7_CODPRF
		JBS->JBS_CODAVA := JDC->JDC_CODAVA
		JBS->JBS_NUMRA  := JDC->JDC_NUMRA
		JBS->JBS_DTCHAM	:= ctod( Space(8) )
		If lConceito
			JBS->JBS_CONCEI := JDF->JDF_CONCEI
		EndIf
		
		JBS->JBS_NOTA   := nNota
		JBS->JBS_COMPAR := if( nNota > 0, "1", "2" )
		JBS->JBS_OUTRAT := JDC->JDC_OUTRAT
		
		JBS->( msUnlock() )
		
		// Verifica se ainda nao existe cabecalho para estes apontamentos no JBR e cria se necessario.
		JBR->( dbSetOrder(1) )
		
		If JBR->( !dbSeek(xFilial("JBR") + JDC->( JDC_CODCUR + JDC_PERLET + JDC_HABILI + JDC_TURMA + JDC_CODDIS + JDC_CODAVA ) ) )
			RecLock("JBR", .T.)
			JBR->JBR_FILIAL := xFilial("JBR")
			JBR->JBR_CODCUR := JDC->JDC_CODCUR
			JBR->JBR_PERLET := JDC->JDC_PERLET
			JBR->JBR_HABILI := JDC->JDC_HABILI
			JBR->JBR_TURMA  := JDC->JDC_TURMA
			JBR->JBR_CODAVA := JDC->JDC_CODAVA
			JBR->JBR_CODDIS := JDC->JDC_CODDIS
			JBR->JBR_MATPRF := QRY820->JC7_CODPRF
			JBR->( msUnlock() )
		EndIf
		
		if !lNovoCM .and. aScan( aAlunos, {|x| x[1] == QRY820->JC7_NUMRA } ) == 0
			aAdd( aAlunos, { QRY820->JC7_NUMRA, QRY820->OUTRAT } )
		endif
	EndIf
EndIf

JDA->( RestArea( aAreaJDA ) )
JBR->( RestArea( aAreaJBR ) )
JBS->( RestArea( aAreaJBS ) )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AjustaSX1 º Autor ³ Rafael Rodrigues  º Data ³  07/04/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Ajusta as perguntas faltantes no grupo ACA820              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1()
Local nTam := 0    

DbSelectArea("SX1")
DbSetOrder(1)
nTam:=Len(SX1->X1_GRUPO)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inclusão do Pergunte Curso Vigente e alteração da ordem dos parâmetros         " ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


SX1->( dbSetOrder( 1 ) )
If SX1->( dbSeek( Padr("ACA820",nTam)+"03" )  ) .And. SX1->X1_F3 <> "JAH"   
		RecLock( "SX1", .F. )
		SX1->X1_GRUPO   	:= "ACA820"
		SX1->X1_ORDEM   	:= "03"
		SX1->X1_PERGUNT 	:= "Curso Vigente de ?"
		SX1->X1_VARIAVL		:= "mv_ch3" 
		SX1->X1_TIPO		:= "C"
		SX1->X1_TAMANHO  	:= 6
		SX1->X1_GSC	        := "G"
		SX1->X1_VAR01		:= "mv_par03"
		SX1->X1_CNT01		:= "      "
		SX1->X1_F3		    := "JAH"
		SX1->( msUnlock() )
	                         
	
	If SX1->( dbSeek( Padr("ACA820",nTam)+"04" )  )    
		RecLock( "SX1", .F. )
		SX1->X1_GRUPO   	:= "ACA820"
		SX1->X1_ORDEM   	:= "04"
		SX1->X1_PERGUNT 	:= "Curso Vigente ate ?"
		SX1->X1_VARIAVL		:= "mv_ch4" 
		SX1->X1_TIPO		:= "C"
		SX1->X1_TAMANHO  	:= 6
		SX1->X1_GSC	        := "G"
		SX1->X1_VAR01		:= "mv_par04" 
		SX1->X1_CNT01		:= "      "
		SX1->X1_F3		    := "JAH"
		SX1->( msUnlock() )
	endif                       
	
	If SX1->( dbSeek( Padr("ACA820",nTam)+"05" )  )    
		RecLock( "SX1", .F. )
		SX1->X1_GRUPO   	:= "ACA820"
		SX1->X1_ORDEM   	:= "05"
		SX1->X1_PERGUNT 	:= "Ano Letivo de ?"
		SX1->X1_VARIAVL		:= "mv_ch5" 
		SX1->X1_TIPO		:= "C"
		SX1->X1_TAMANHO  	:= 4
		SX1->X1_GSC	        := "G"
		SX1->X1_VAR01		:= "mv_par05" 
		SX1->X1_CNT01		:= "      "
		SX1->( msUnlock() )
	endif
	
	If SX1->( dbSeek( Padr("ACA820",nTam)+"06" )  )    
		RecLock( "SX1", .F. )
		SX1->X1_GRUPO   	:= "ACA820"
		SX1->X1_ORDEM   	:= "06"
		SX1->X1_PERGUNT 	:= "Ano Letivo ate ?"
		SX1->X1_VARIAVL		:= "mv_ch6" 
		SX1->X1_TIPO		:= "C"
		SX1->X1_TAMANHO  	:= 4
		SX1->X1_GSC	        := "G"
		SX1->X1_VAR01		:= "mv_par06" 
		SX1->X1_CNT01		:= "      "
		SX1->( msUnlock() )
	endif                               
	
	If SX1->( dbSeek( Padr("ACA820",nTam)+"07" )  )    
		RecLock( "SX1", .F. )
		SX1->X1_GRUPO   	:= "ACA820"
		SX1->X1_ORDEM   	:= "07"
		SX1->X1_PERGUNT 	:= "Periodo do Ano de ?"
		SX1->X1_VARIAVL     := "mv_ch7" 
		SX1->X1_TIPO        := "C"
		SX1->X1_TAMANHO  	:= 2
		SX1->X1_GSC	        := "G"
		SX1->X1_VAR01		:= "mv_par07" 
		SX1->X1_CNT01       := "      "
		SX1->( msUnlock() )
	endif   
	
	If SX1->( dbSeek( Padr("ACA820",nTam)+"08" )  )    
		RecLock( "SX1", .F. )
		SX1->X1_GRUPO   	:= "ACA820"
		SX1->X1_ORDEM   	:= "08"
		SX1->X1_PERGUNT 	:= "Periodo do Ano ate ?"
		SX1->X1_VARIAVL		:= "mv_ch8" 
		SX1->X1_TIPO		:= "C"
		SX1->X1_TAMANHO  	:= 2
		SX1->X1_GSC	        := "G"
		SX1->X1_VAR01		:= "mv_par08" 
		SX1->X1_CNT01		:= "      "
		SX1->( msUnlock() )
	endif   
	
	If SX1->( dbSeek( Padr("ACA820",nTam)+"09" )  )    
		RecLock( "SX1", .F. )
		SX1->X1_GRUPO   	:= "ACA820"
		SX1->X1_ORDEM   	:= "09"
		SX1->X1_PERGUNT 	:= "Periodo Letivo de ?"
		SX1->X1_VARIAVL		:= "mv_ch9" 
		SX1->X1_TIPO		:= "C"
		SX1->X1_TAMANHO  	:= 2
		SX1->X1_GSC	        := "G"
		SX1->X1_VAR01		:= "mv_par09" 
		SX1->X1_CNT01		:= "      "
		SX1->( msUnlock() )
	endif   
	
	If SX1->( dbSeek( Padr("ACA820",nTam)+"10" )  )    
		RecLock( "SX1", .F. )
		SX1->X1_GRUPO   	:= "ACA820"
		SX1->X1_ORDEM   	:= "10"
		SX1->X1_PERGUNT		:= "Periodo Letivo ate ?"
		SX1->X1_VARIAVL		:= "mv_cha" 
		SX1->X1_TIPO		:= "C"
		SX1->X1_TAMANHO  	:= 2
		SX1->X1_GSC	        := "G"
		SX1->X1_VAR01		:= "mv_par10" 
		SX1->X1_CNT01		:= "      "
		SX1->( msUnlock() )
	endif   
	
	If SX1->( dbSeek( Padr("ACA820",nTam)+"11" )  )    
		RecLock( "SX1", .F. )
		SX1->X1_GRUPO   	:= "ACA820"
		SX1->X1_ORDEM   	:= "11"
		SX1->X1_PERGUNT 	:= "Turma de ?"
		SX1->X1_VARIAVL    	:= "mv_chb" 
		SX1->X1_TIPO       	:= "C"
		SX1->X1_TAMANHO  	:= 3
		SX1->X1_GSC	        := "G"
		SX1->X1_VAR01		:= "mv_par11" 
		SX1->X1_CNT01		:= "      "
		SX1->X1_F3			:= "   "
		SX1->( msUnlock() )
	endif   
	
	If SX1->( dbSeek( Padr("ACA820",nTam)+"12" )  )    
		RecLock( "SX1", .F. )
		SX1->X1_GRUPO   	:= "ACA820"
		SX1->X1_ORDEM   	:= "12"
		SX1->X1_PERGUNT 	:= "Turma ate ?"
		SX1->X1_VARIAVL		:= "mv_chc" 
		SX1->X1_TIPO		:= "C"
		SX1->X1_TAMANHO  	:= 3
		SX1->X1_GSC	        := "G"
		SX1->X1_VAR01		:= "mv_par12" 
		SX1->X1_CNT01		:= "      "
		SX1->X1_F3			:= "   "
		SX1->( msUnlock() )
	endif   
	
	If SX1->( dbSeek( Padr("ACA820",nTam)+"13" )  )    
		RecLock( "SX1", .F. )
		SX1->X1_GRUPO   	:= "ACA820"
		SX1->X1_ORDEM   	:= "13"
		SX1->X1_PERGUNT 	:= "Disciplina de ?"
		SX1->X1_VARIAVL		:= "mv_chd" 
		SX1->X1_TIPO		:= "C"
		SX1->X1_TAMANHO  	:= 15
		SX1->X1_GSC	        := "G"
		SX1->X1_VAR01		:= "mv_par13" 
		SX1->X1_CNT01		:= "      "            
		SX1->X1_F3			:= "JAC"
		SX1->( msUnlock() )
	endif   
	
	If SX1->( dbSeek( Padr("ACA820",nTam)+"14" )  )    
		RecLock( "SX1", .F. )
		SX1->X1_GRUPO   	:= "ACA820"
		SX1->X1_ORDEM   	:= "14"
		SX1->X1_PERGUNT 	:= "Disciplina ate ?"
		SX1->X1_VARIAVL  	:= "mv_che" 
		SX1->X1_TIPO       	:= "C"
		SX1->X1_TAMANHO  	:= 15
		SX1->X1_GSC	        := "G"
		SX1->X1_VAR01		:= "mv_par14" 
		SX1->X1_CNT01		:= "      "
		SX1->X1_F3	   		:= "JAC"
		SX1->( msUnlock() )
	endif                    
	
	If SX1->( dbSeek( Padr("ACA820",nTam)+"15" )  )    
		RecLock( "SX1", .F. )
		SX1->X1_GRUPO   	:= "ACA820"
		SX1->X1_ORDEM   	:= "15"
		SX1->X1_PERGUNT 	:= "RA de ?"
		SX1->X1_VARIAVL    	:= "mv_chf" 
		SX1->X1_TIPO       	:= "C"
		SX1->X1_TAMANHO  	:= 15
		SX1->X1_GSC	        := "G"
		SX1->X1_VAR01		:= "mv_par15" 
		SX1->X1_CNT01		:= "      "            
		SX1->X1_F3			:= "JAR"
		SX1->( msUnlock() )
	endif   
	
	If SX1->( dbSeek( Padr("ACA820",nTam)+"16" )  )    
		RecLock( "SX1", .F. )
		SX1->X1_GRUPO   	:= "ACA820"
		SX1->X1_ORDEM   	:= "16"
		SX1->X1_PERGUNT 	:= "RA ate ?"
		SX1->X1_VARIAVL    	:= "mv_chg" 
		SX1->X1_TIPO       	:= "C"
		SX1->X1_TAMANHO  	:= 15
		SX1->X1_GSC	        := "G"
		SX1->X1_VAR01		:= "mv_par16" 
		SX1->X1_CNT01		:= "      "
		SX1->X1_F3			:= "JAR"
		SX1->( msUnlock() )
	endif   
	
	If SX1->( dbSeek( Padr("ACA820",nTam)+"17" )  )    
		RecLock( "SX1", .F. )
	Else
		RecLock( "SX1", .T. )
	EndIf	
	
	SX1->X1_GRUPO   	:= "ACA820"
	SX1->X1_ORDEM   	:= "17"
	SX1->X1_PERGUNT 	:= "Unidade de ?"
	SX1->X1_VARIAVL     := "mv_chh" 
	SX1->X1_TIPO        := "C"
	SX1->X1_TAMANHO  	:= 6
	SX1->X1_GSC	        := "G"
	SX1->X1_VAR01		:= "mv_par17" 
	SX1->X1_CNT01       := "      "            
	SX1->X1_F3			:= "JA3"
	SX1->( msUnlock() )
	   
	
	If SX1->( dbSeek( Padr("ACA820",nTam)+"18" )  )    
		RecLock( "SX1", .F. )    
	Else
		RecLock( "SX1", .T. )
	Endif	
	
	SX1->X1_GRUPO   	:= "ACA820"
	SX1->X1_ORDEM   	:= "18"
	SX1->X1_PERGUNT 	:= "Unidade ate ?"
	SX1->X1_VARIAVL     := "mv_chi" 
	SX1->X1_TIPO        := "C"
	SX1->X1_TAMANHO  	:= 6
	SX1->X1_GSC	        := "G"
	SX1->X1_VAR01		:= "mv_par18" 
	SX1->X1_CNT01       := "      "
	SX1->X1_F3		    := "JA3"
	SX1->( msUnlock() )
	
	if SX1->( !dbSeek( Padr("ACA820",nTam)+"19" )  )
		RecLock( "SX1", .T. )
		SX1->X1_GRUPO   	:= "ACA820"
		SX1->X1_ORDEM   	:= "19"
		SX1->X1_PERGUNT 	:= "Area de ?"
		SX1->X1_VARIAVL    	:= "mv_chh" 
		SX1->X1_TIPO       	:= "C"
		SX1->X1_TAMANHO  	:= 6
		SX1->X1_GSC	        := "G"
		SX1->X1_VAR01		:= "mv_par19"
		SX1->X1_F3	   		:= "JAG"
		SX1->( msUnlock() )
	endif
	
	if SX1->( !dbSeek( Padr("ACA820",nTam)+"20" ) )
		RecLock( "SX1", .T. )
		SX1->X1_GRUPO   	:= "ACA820"
		SX1->X1_ORDEM   	:= "20"
		SX1->X1_PERGUNT 	:= "Area ate ?"
		SX1->X1_VARIAVL    	:= "mv_chi" 
		SX1->X1_TIPO       	:= "C"
		SX1->X1_TAMANHO  	:= 6
		SX1->X1_GSC	        := "G"
		SX1->X1_VAR01		:= "mv_par20"
		SX1->X1_F3			:= "JAG"
		SX1->( msUnlock() )
	endif
EndIf

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AC820RetAva ºAutor ³ Gustavo Henrique   º Data ³ 12/05/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Monta o array com as avaliacoes do curso vigente e periodo  º±±
±±º          ³ letivo posicionados.										   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPC1 - Codigo do curso vigente                             º±±
±±º          ³ EXPC2 - Periodo letivo para buscar as avaliacoes junto com oº±±
±±º          ³         parametro EXPC1.                                    º±±
±±º          ³ EXPC3 - Habilitacao para busca das avaliacoes.              º±±
±±º          ³ EXPA4 - Array com as avaliacoes e tipos de acordo com o     º±±
±±º          ³         curso e periodo letivo informados nos parametros    º±±
±±º          ³         EXPC1 e EXPC2.                                      º±±
±±º          ³ EXPN5 - Posicao do array que comecam as avaliacoes do curso º±±
±±º          ³         e periodo dos parametros EXPC1 e EXPC2.             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ Posicao do array que comecam as avaliacoes do curso vigente º±±
±±º          ³ e periodo letivo posicionados.						       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Encerramento de Notas                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AC820RetAva( cCodCur, cPerLet, cHabilitacao, aTipoAva, nPosAva )

local aAreaJBQ := JBQ->( GetArea() )

JBQ->( dbSeek( xFilial("JBQ")+ cCodCur + cPerLet + cHabilitacao ) )            

while JBQ->( !eof() .and. JBQ_FILIAL+JBQ_CODCUR+JBQ_PERLET+JBQ_HABILI == xFilial("JBQ")+cCodCur+cPerLet+cHabilitacao )
	If nPosAva == 0
		JBQ->( AAdd( aTipoAva, { JBQ_CODCUR, JBQ_PERLET, JBQ_HABILI, 0, { {JBQ_CODAVA, JBQ_ATIVID, JBQ_TIPO } } } ) )
		nPosAva := len(aTipoAva)			
	else 
		JBQ->( AAdd( aTipoAva[nPosAva,5], {JBQ_CODAVA, JBQ_ATIVID, JBQ_TIPO } ) )
	endif	                                               
	aTipoAva[nPosAva,4]++
	JBQ->( dbSkip() )
enddo      
                 
JBQ->( RestArea( aAreaJBQ ) )

Return( nPosAva )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±                      
±±ºPrograma  ³A820QryFrqºAutor  ³Bruno Malafaia    º Data ³26/Set/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Realiza a consulta dos alunos cujo curso eh do tipo freq º±±
±±º          ³ uencia (criterio de avaliacao)                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPL1 - Flag para indicar se eh para tratar apenas       º±±
±±º          ³ avaliacao de exame.                                      º±±
±±º          ³ EXPL2 - Flag para indicar se eh para utilizar as regras  º±±
±±º          ³ do novo calculo de media.                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Encerramento de Notas                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÑÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºProgramador ³ Data   ³ BOPS ³  Motivo da Alteracao                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍØÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºFernando A. ³06/08/07³124074³Alteraçao feita para caso o cliente     º±±
±±º            ³        ³      ³informe vazio os param 2 e 4 substituir º±±
±±º            ³        ³      ³por ZZ.                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A820QryFrq(lMsg)

Local cQuery	:= ""
Local aMedia	:= {}
Local aAlunos	:= {}
Local cChave	:= ""
Local nPosChv	:= 0
Local nCont		:= 0
Local nCont1	:= 0
Local aChave	:= {}

cQuery := " select  distinct "
cQuery += "         jbk_codcur, "
cQuery += "         jbk_perlet, "
cQuery += "         jbk_habili, "
cQuery += "         jbk_turma, "
cQuery += "         jc7_discip, "
cQuery += "         jas_tipnot, "
cQuery += "         '2' outrat, "
cQuery += "         jc7_numra, "
cQuery += "         jc7_codprf, "
cQuery += "         jc7_outcur, "
cQuery += "         jc7_outper, "
cQuery += "         jc7_outhab, "
cQuery += "         jc7_outtur "
cQuery += "    from "+RetSqlName("jbe")+" jbe, "
cQuery += "         "+RetSqlName("jc7")+" jc7, "
cQuery += "         "+RetSqlName("jaf")+" jaf, "
cQuery += "         "+RetSqlName("jah")+" jah, "
cQuery += "         "+RetSqlName("jbk")+" jbk, "
cQuery += "         "+RetSqlName("jar")+" jar, "
cQuery += "         "+RetSqlName("jas")+" jas "
cQuery += "   where jbe.jbe_filial ='"+xFilial("JBE")+"' "
cQuery += "    and  jc7.jc7_filial ='"+xFilial("JC7")+"' "
cQuery += "    and  jaf.jaf_filial ='"+xFilial("JAF")+"' "
cQuery += "    and  jah.jah_filial ='"+xFilial("JAH")+"' "
cQuery += "    and  jbk.jbk_filial = '"+xFilial("JBK")+"' "
cQuery += "    and  jas.jas_filial ='"+xFilial("JAS")+"' "
cQuery += "    and  jbe.jbe_numra  = jc7.jc7_numra "
cQuery += "    and  jbe.jbe_codcur = jc7.jc7_codcur "
cQuery += "    and  jbe.jbe_perlet = jc7.jc7_perlet "
cQuery += "    and  jbe.jbe_turma  = jc7.jc7_turma "
cQuery += "    and  jbe.jbe_habili = jc7.jc7_habili "
cQuery += "    and  jc7.jc7_codcur = jbk.jbk_codcur "
cQuery += "    and  jc7.jc7_perlet = jbk.jbk_perlet "
cQuery += "    and  jc7.jc7_turma  = jbk.jbk_turma "
cQuery += "    and  jc7.jc7_habili = jbk.jbk_habili "
cQuery += "    and  jbk.jbk_codcur = jar.jar_codcur "
cQuery += "    and  jbk.jbk_perlet = jar.jar_perlet "
cQuery += "    and  jbk.jbk_habili = jar.jar_habili "
cQuery += "    and  jbe.jbe_codcur = jah.jah_codigo "
cQuery += "    and  jar.jar_codcur = jas.jas_codcur "
cQuery += "    and  jar.jar_perlet = jas.jas_perlet "
cQuery += "    and  jar.jar_habili = jas.jas_habili "
cQuery += "    and  jah.jah_curso  = jaf.jaf_cod "   
If  Empty(mv_par02)
	mv_par02 := "zzzzzz"
Endif                
If  Empty(mv_par04)
	mv_par04 := "zzzzzz"
Endif
cQuery += "    and  jah_curso  Between '"+mv_par01+"' and '"+mv_par02+"' " 
cQuery += "    and  jah_codigo Between '"+mv_par03+"' and '"+mv_par04+"' " 
cQuery += "    and  jar_anolet Between '"+mv_par05+"' and '"+mv_par06+"' "
cQuery += "    and  jar_period Between '"+mv_par07+"' and '"+mv_par08+"' "
cQuery += "    and  jar_perlet Between '"+mv_par09+"' and '"+mv_par10+"' "
cQuery += "    and  jbk_perlet Between '"+mv_par09+"' and '"+mv_par10+"' "
cQuery += "    and  jbk_turma  Between '"+mv_par11+"' and '"+mv_par12+"' "
cQuery += "    and  jc7_discip Between '"+mv_par13+"' and '"+mv_par14+"' "
cQuery += "    and  jc7_numra  Between '"+mv_par15+"' and '"+mv_par16+"' "
cQuery += "    and  jah_unidad Between '"+mv_par17+"' and '"+mv_par18+"' "
cQuery += "    and  jaf_area   Between '"+mv_par19+"' and '"+mv_par20+"' "
cQuery += "    and  jc7_outcur = '"+space(TamSX3("JC7_OUTCUR")[1])+"' "
cQuery += "    and  jc7_numpro = '"+space(TamSX3("JC7_NUMPRO")[1])+"' "
cQuery += "    and  jar_criava = '3' " //Por frequencia
cQuery += "    and  jas.d_e_l_e_t_=' ' "    
cQuery += "    and  jbk.d_e_l_e_t_=' ' " 
cQuery += "    and  jah.d_e_l_e_t_=' ' "
cQuery += "    and  jaf.d_e_l_e_t_=' ' "   
cQuery += "    and  jc7.d_e_l_e_t_=' ' "  
cQuery += "    and  jbe.d_e_l_e_t_=' ' "
cQuery += "    UNION "

cQuery += " select  distinct "
cQuery += "         jbk_codcur, "
cQuery += "         jbk_perlet, "
cQuery += "         jbk_habili, "
cQuery += "         jbk_turma, "
cQuery += "         jc7_discip, "
cQuery += "         jas_tipnot, "
cQuery += "         '1' outrat, "
cQuery += "         jc7_numra, "
cQuery += "         jc7_codprf, "
cQuery += "         jc7_outcur, "
cQuery += "         jc7_outper, "
cQuery += "         jc7_outhab, "
cQuery += "         jc7_outtur "
cQuery += "    from "+RetSqlName("jbe")+" jbe, "
cQuery += "         "+RetSqlName("jc7")+" jc7, "
cQuery += "         "+RetSqlName("jaf")+" jaf, "
cQuery += "         "+RetSqlName("jah")+" jah, "
cQuery += "         "+RetSqlName("jbk")+" jbk, "
cQuery += "         "+RetSqlName("jar")+" jar, "
cQuery += "         "+RetSqlName("jas")+" jas "
cQuery += "   where jbe.jbe_filial='"+xFilial("JBE")+"' "
cQuery += "    and  jc7.jc7_filial='"+xFilial("JC7")+"' "
cQuery += "    and  jaf.jaf_filial='"+xFilial("JAF")+"' "
cQuery += "    and  jah.jah_filial='"+xFilial("JAH")+"' "
cQuery += "    and  jbk.jbk_filial='"+xFilial("JBK")+"' "
cQuery += "    and  jas.jas_filial='"+xFilial("JAS")+"' "
cQuery += "    and  jbe.jbe_numra  = jc7.jc7_numra "
cQuery += "    and  jbe.jbe_codcur = jc7.jc7_codcur "
cQuery += "    and  jbe.jbe_perlet = jc7.jc7_perlet "
cQuery += "    and  jbe.jbe_turma  = jc7.jc7_turma "
cQuery += "    and  jbe.jbe_habili = jc7.jc7_habili "
cQuery += "    and  jc7.jc7_outcur = jbk.jbk_codcur "
cQuery += "    and  jc7.jc7_outper = jbk.jbk_perlet "
cQuery += "    and  jc7.jc7_outtur = jbk.jbk_turma "
cQuery += "    and  jc7.jc7_outhab = jbk.jbk_habili "
cQuery += "    and  jbk.jbk_codcur = jar.jar_codcur "
cQuery += "    and  jbk.jbk_perlet = jar.jar_perlet "
cQuery += "    and  jbk.jbk_habili = jar.jar_habili "
cQuery += "    and  jbe.jbe_codcur = jah.jah_codigo "
cQuery += "    and  jar.jar_codcur = jas.jas_codcur "
cQuery += "    and  jar.jar_perlet = jas.jas_perlet "
cQuery += "    and  jar.jar_habili = jas.jas_habili "
cQuery += "    and  jah.jah_curso  = jaf.jaf_cod "
cQuery += "    and  jah_curso  Between '"+mv_par01+"' and '"+mv_par02+"' " 
cQuery += "    and  jah_codigo Between '"+mv_par03+"' and '"+mv_par04+"' " 
cQuery += "    and  jar_anolet Between '"+mv_par05+"' and '"+mv_par06+"' "
cQuery += "    and  jar_period Between '"+mv_par07+"' and '"+mv_par08+"' "
cQuery += "    and  jar_perlet Between '"+mv_par09+"' and '"+mv_par10+"' "
cQuery += "    and  jbk_perlet Between '"+mv_par09+"' and '"+mv_par10+"' "
cQuery += "    and  jbk_turma  Between '"+mv_par11+"' and '"+mv_par12+"' "
cQuery += "    and  jc7_discip Between '"+mv_par13+"' and '"+mv_par14+"' "
cQuery += "    and  jc7_numra  Between '"+mv_par15+"' and '"+mv_par16+"' "
cQuery += "    and  jah_unidad Between '"+mv_par17+"' and '"+mv_par18+"' "
cQuery += "    and  jaf_area   Between '"+mv_par19+"' and '"+mv_par20+"' "
cQuery += "    and  jc7_outcur = '"+space(TamSX3("JC7_OUTCUR")[1])+"' "
cQuery += "    and  jc7_numpro = '"+space(TamSX3("JC7_NUMPRO")[1])+"' "
cQuery += "    and  jar_criava = '3' "//Por frequencia  
cQuery += "    and  jas.d_e_l_e_t_=' ' "    
cQuery += "    and  jbk.d_e_l_e_t_=' ' " 
cQuery += "    and  jah.d_e_l_e_t_=' ' "
cQuery += "    and  jaf.d_e_l_e_t_=' ' "   
cQuery += "    and  jc7.d_e_l_e_t_=' ' "  
cQuery += "    and  jbe.d_e_l_e_t_=' ' "
cQuery += " order by  "
cQuery += "       jbk_codcur, "
cQuery += "       jbk_perlet,  "
cQuery += "       jbk_habili,  "
cQuery += "       jbk_turma,  "
cQuery += "       jc7_discip,  "
cQuery += "       outrat,  "
cQuery += "       jc7_numra, "
cQuery += "       jc7_codprf  " 

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery),"QRY820Frq", .F., .F. )
QRY820Frq->( dbEval( {|| nCont1++ } ) )
QRY820Frq->( dbGoTop() )

ProcRegua( nCont1 )
QRY820Frq->( dbgotop() )
While QRY820Frq->( !eof() )
	nPosChv := aScan(aMedia, { |x| x[1]+x[2]+x[3]+x[4]+x[5]== QRY820Frq->JBK_CODCUR+QRY820Frq->JBK_PERLET+QRY820Frq->JBK_HABILI+ QRY820Frq->JBK_TURMA+QRY820Frq->JC7_DISCIP } )
	If nPosChv == 0  
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Cria Apontamento de Faltas para o Aluno nos casos onde    ³
		//³o critério de avaliação é por Frequência, automaticamente ³
		//³efetuando o cálculo de sua situação no cálculo de médias. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
		A820GrApFt(QRY820Frq->jc7_numra,QRY820Frq->jbk_codcur, QRY820Frq->jbk_perlet, QRY820Frq->jbk_habili, QRY820Frq->jbk_turma, QRY820Frq->jc7_discip)//jch_numra+jch_codcur+jch_perlet+jch_habili+jch_turma+jch_discip
		
		aAdd(aChave,  {QRY820Frq->JBK_CODCUR, QRY820Frq->JBK_PERLET, QRY820Frq->JBK_HABILI, QRY820Frq->JBK_TURMA, QRY820Frq->JC7_DISCIP } )
		While QRY820Frq->JBK_CODCUR+QRY820Frq->JBK_PERLET+QRY820Frq->JBK_HABILI+ QRY820Frq->JBK_TURMA+QRY820Frq->JC7_DISCIP == aChave[1,1]+aChave[1,2]+aChave[1,3]+aChave[1,4]+aChave[1,5]
		   	aAdd(aAlunos, { QRY820Frq->JC7_NUMRA, QRY820Frq->OUTRAT } )
			QRY820Frq->(DbSkip())			
		End
		aAdd(aMedia, { aChave[1,1], aChave[1,2], aChave[1,3], aChave[1,4], aChave[1,5], aAlunos} )
	Endif
	nPosChv	:= 0
	aChave	:= {}
	aAlunos := {}
	If nPosChv > 0 
		QRY820Frq->( DbSkip() )
	endif
End

If Len(aMedia) > 0
	lMsg := .F.
	For nCont := 1 To Len(aMedia)
		AcaCalcMedia( aMedia[nCont, 1], aMedia[nCont, 2], aMedia[nCont, 3], aMedia[nCont, 4], aMedia[nCont, 5], aMedia[nCont, 6], "" )			
	Next nCont
Endif 

QRY820Frq->( dbCloseArea() )

DbSelectArea("JA2")

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac820Fil  ºAutor  ³Fernando Amorim     º Data ³  03/08/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Filtra a consulta padrão para ser usada no pergunte do     º±±
±±º          ³ Acaa820                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³Nenhum                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³lRet                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA820                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ac820Fil()
Local lRet := .T.

If Alltrim(Upper(FunName())) == "ACAA820"
	lRet := JAH->JAH_CURSO >= MV_PAR01 .AND. JAH->JAH_CURSO <= MV_PAR02
Endif


Return lRet             

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AjustaSXB     ³ Autor ³Fernando Amorim       ³ Data ³03.08.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Cria a consulta padrao JAH tipo 6 para filtro do acaa820       ³±±
±±³          ³												                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AjustaSXB()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Static Function AjustaSXB
Local aArea 	:= GetArea()					// Salva ambiente atual


SXB->(dbSetOrder(1))

If !(SXB->(DbSeek("JAH   " + "6" + "01")))
	RecLock( "SXB", .T. )
	SXB->XB_ALIAS 	:= "JAH"
	SXB->XB_TIPO	:= "6"
	SXB->XB_SEQ		:= "01"
	SXB->XB_CONTEM	:= "Ac820Fil()"
	SXB->(MsUnlock())
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura ambiente                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RestArea( aArea )

Return Nil      


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A820GrApFtºAutor  ³Denis D. Almeida    º Data ³  14/09/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera Apontamentos de Faltas para Disciplinas / Aluno que    º±±
±±º          ³não foram gerados                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A820GrApFt(cNumra,cCodCur,cPerlet,cHabili,cTurma,cDiscip)  

local lItem    := jch->( fieldpos("jch_item") )   > 0
local lMatpr   := jch->( fieldpos("jch_matprf") ) > 0
local lAbon    := jch->( fieldpos("jch_abnqtd") ) > 0
local lHist    := jch->( fieldpos("jch_hisqtd") ) > 0
local cMatrprf := ""

cMatrprf := posicione("jc7",1,xfilial("JC7")+cNumra+cCodCur+cPerlet+cHabili+cTurma+cDiscip,"jc7_codprf")

jch->( dbsetorder(2) )
if !jch->( dbseek( xfilial("JCH")+cNumra+cCodCur+cPerlet+cHabili+cTurma+cDiscip ) )
	reclock( "jch", .t. )
	jch_filial := xfilial("JCH")
	jch_numra  := cNumra
	jch_codcur := cCodCur
	jch_perlet := cPerlet
	jch_turma  := cTurma
	jch_habili := cHabili
	jch_data   := posicione("jd2",5,xfilial("JD2")+cCodCur+cPerlet+cHabili+cTurma+cDiscip+cMatrprf,"jd2_data")
	jch_discip := cDiscip
	jch_hora1  := Space(tamsx3("jch_hora1")[1])
	jch_memo1  := Space(tamsx3("jch_memo1")[1])
	jch_tipo   := Space(tamsx3("jch_tipo")[1])
	jch_qtd    := 0
	jch_codava := Space(tamsx3("jch_codava")[1])	
	if litem
		jch->jch_item := strzero(1,tamsx3("jch_item")[1])
	endif	
	if lmatpr  
		jch->jch_matprf := cMatrprf
	endif 
	if lAbon
		jch_abnqtd := 0
	endif
	if lHist
		jch_hisqtd := 0
	endif
	jch->( msunlock() )
endif

return
