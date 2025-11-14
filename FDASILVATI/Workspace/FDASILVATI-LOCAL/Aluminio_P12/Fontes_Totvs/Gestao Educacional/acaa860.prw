#INCLUDE "Protheus.ch"
#INCLUDE "Acaa860.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA860  ³ Autor ³ Marco Aurelio F Torres³ Data ³ 18/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Geracao automatica de Avaliacoes/Atividades                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Void                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gestão Educacional                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Acaa860()

Local aSays     := {}		// Array com o texto da FormBatch
Local aButtons  := {}		// Array com os botoes da FormBatch
Local nOpca     := 0		// Opcao selecionada na FormBatch
Local cCadastro := STR0001	// "Geracao de Avaliações e Atividades

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01 - Curso Vigente Origem        ³
//³ mv_par02 - Para Unidade De             ³
//³ mv_par03 - Para Unidade Ate            ³
//³ mv_par04 - Para Curso De               ³
//³ mv_par05 - Para Curso Ate              ³
//³ mv_par06 - Serie De                    ³
//³ mv_par07 - Serie Ate                   ³
//³ mv_par08 - Ano Letivo                  ³
//³ mv_par09 - Periodo do Ano              ³
//³ mv_par10 - Regrava Existente           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()


AjustaSX1( "ACA860" )

Pergunte("ACA860", .F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desenha a tela do programa. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSays,STR0002 ) // "O objetivo desta rotina ‚ o de gerar automaticamente as Avaliações"
AADD(aSays,STR0003 ) // "e as Atividades dos Cursos passados como parâmetros a partir de um"
AADD(aSays,STR0004 ) // "um Curso Vigente origem."

AADD(aButtons, { 5,.T.,{|| Pergunte("ACA860", .T. ) } } )
AADD(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

FormBatch( cCadastro, aSays, aButtons )

If nOpca == 1
	Processa( {|| A860GeraAval() }, OemToAnsi( STR0005 )) // "Gerando Avaliações...  aguarde."
EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A860GeraAval³ Autor ³Marco Aurelio F Torres ³ Data ³ 18/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera Avaliacoes e Atividades.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A860GeraAval()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAESP                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function A860GeraAval()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declaração de variáveis³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aAlias      := {"JBQ","JDA"}					// Alias que serão utilizados na query
Local aAvaliacoes := {}								// Avaliacoes que serao geradas
Local aCpoAval    := {}								// Campos da tabela de avaliacao JBQ
Local aAtividades := {}								// Atividades que serao geradas
Local aCpoAtiv    := {}								// Campos da tabela de atividades JDA
Local cQuery      := ""								// Variavel utilizada na montagem da query
Local cFileName   := "Ac860Log"						// Arquivo de LOG
Local cLogFile    := __RelDir+cFileName+".##R"		// Arquivo e patch de LOG
Local cRegime     := ""								// Código do regime do curso (001-Anual|002-Semest.|...)
Local lOracle     := "ORACLE"$Upper( TCGetDB() ) 	// Define qual banco de dados esta sendo utilizado
Local lFirst      := .T.							// Variavel utilizada para geracao da clausula Select da query
Local lAtuAval    := .T.							// Atualiza as avaliacoes
Local lTemAti     := .F.							// Variavel logica para verificar se a query retornou atividades
Local lTemAva     := .F.							// Variavel logica para verificar se a query retornou avaliacoes
Local nCntFor1    := 0								// Controle de laco For/Next
Local nCntFor2    := 0								// Controle de laco For/Next
Local nCont       := 0								// Contador de registros da area temporaria
Local nLen	      := Len(aAlias)					// Tamanho do array aAlias
Local nPos        := 0								// Posicao do array

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Apaga arquivo de log caso existe³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If File( cLogFile )
	FErase( cLogFile )
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria query com as avaliacoes e atividades que devem ser replicadas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery += "SELECT "

SX3->( dbSetOrder(1) )
For nCntFor1 := 1 to nLen
	SX3->( dbSeek( aAlias[nCntFor1] ) )
	While SX3->( !Eof() ) .and. SX3->X3_ARQUIVO == aAlias[nCntFor1]
		If SX3->X3_CONTEXT != "V"
			If lFirst
				cQuery += SX3->X3_CAMPO
				lFirst := .F.
			Else
				cQuery += ", " + SX3->X3_CAMPO
			Endif
		Endif
		SX3->( dbSkip() )
	End
Next nCntFor1

cQuery += " "

cQuery += "FROM"
cQuery += " " + RetSQLName("JAR") + " JAR,"
cQuery += " " + RetSQLName("JBQ") + " JBQ"
cQuery += " LEFT JOIN " + RetSQLName("JDA") + " JDA ON"
cQuery += " JDA_CODCUR = JBQ_CODCUR and JDA_PERLET = JBQ_PERLET and JDA_HABILI = JBQ_HABILI and JDA_CODAVA = JBQ_CODAVA and"
cQuery += " JDA_FILIAL = '" + xFilial("JDA") + "' and JDA.D_E_L_E_T_ = ''"
cQuery += " "

cQuery += " where JAR_FILIAL = '" + xFilial("JAR") + "' and JAR.D_E_L_E_T_ = ''"
cQuery += " and JBQ_FILIAL = '" + xFilial("JBQ") + "' and JBQ.D_E_L_E_T_ = ''"
cQuery += " and JAR_CODCUR = '" + mv_par01 + "' "
cQuery += " and JAR_ANOLET = '" + mv_par08 + "' " 
cQuery += " and JAR_PERIOD = '" + mv_par09 + "' "
cQuery += " and JAR_HABILI Between '" + mv_par11 + "' and '" + mv_par12 + "' "
cQuery += " and JBQ_CODCUR = JAR_CODCUR "
cQuery += " and JBQ_PERLET = JAR_PERLET "
cQuery += " and JBQ_HABILI = JAR_HABILI"
cQuery += " "

cQuery += "ORDER BY JBQ_FILIAL, JBQ_CODCUR, JBQ_PERLET, JBQ_HABILI, JBQ_CODAVA, JDA_FILIAL, JDA_CODCUR, JDA_PERLET,"
cQuery += " JDA_HABILI, JDA_TURMA, JDA_CODDIS, JDA_CODAVA, JDA_ATIVID"

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "QRYAVA", .T. )
QRYAVA->( dbGoTop() )
While QRYAVA->( !Eof() )
	If aScan(aAvaliacoes, { |x| x[1]+x[2]+x[3]+x[4] == QRYAVA->(JBQ_CODCUR+JBQ_PERLET+JBQ_HABILI+JBQ_CODAVA)}) == 0
		aCpoAval := {}
		For nCntFor1 := 1 to QRYAVA->( FCount() )
			If Left(QRYAVA->(FieldName(nCntFor1)),3) == "JBQ"    
				aAdd( aCpoAval, { QRYAVA->(FieldName(nCntFor1)), QRYAVA->(FieldGet(nCntFor1)) } )
			Endif
		Next nCntFor1
		aAdd( aAvaliacoes, { QRYAVA->JBQ_CODCUR, QRYAVA->JBQ_PERLET, QRYAVA->JBQ_HABILI, QRYAVA->JBQ_CODAVA, aCpoAval } )
    Endif

	If QRYAVA->JBQ_ATIVID == "1" .and. !Empty(QRYAVA->JDA_ATIVID) .and. aScan( aAtividades, { |x| x[1] + x[2] + x[3]  == QRYAVA->(JDA_CODDIS+JDA_CODAVA+JDA_ATIVID)} ) == 0
		aCpoAtiv := {}
		For nCntFor1 := 1 to QRYAVA->( FCount() )
			If Left(QRYAVA->(FieldName(nCntFor1)),3) == "JDA"
				aAdd( aCpoAtiv, { QRYAVA->(FieldName(nCntFor1)), QRYAVA->(FieldGet(nCntFor1))} )
			Endif
		Next nCntFor1
		aAdd( aAtividades, { QRYAVA->JDA_CODDIS, QRYAVA->JDA_CODAVA, QRYAVA->JDA_ATIVID, aCpoAtiv } )
	Endif
	QRYAVA->( dbSkip() )
End
QRYAVA->( dbCloseArea() )
lTemAti := !Empty(aAtividades)
lTemAva := !Empty(aAvaliacoes)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procura o regime do curso de origem para utilizar no filtro do curso de destino³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbselectarea("JAF") // posicione

JAH->( dbSetOrder(1) )		// Ordem: Curso
JAH->( dbSeek(xFilial("JAH")+mv_par01) )
cRegime := Posicione("JAF",1,xFilial("JAF")+JAH->JAH_CURSO+JAH->JAH_VERSAO,"JAF_REGIME")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria query com os cursos onde as avaliações / atividades serão replicadas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "Select JAR.* "
cQuery += "  from " + RetSQLName("JAR") + " JAR, " + RetSQLName("JAH") + " JAH, " + RetSQLName("JAF") + " JAF "
cQuery += " where JAR_FILIAL  = '" + xFilial("JAR") + "' "
cQuery += "   and JAH_FILIAL  = '" + xFilial("JAH") + "' "
cQuery += "   and JAF_FILIAL  = '" + xFilial("JAF") + "' "
cQuery += "   and JAR_CODCUR != '" + mv_par01 + "' "
cQuery += "   and JAR_ANOLET  = '" + mv_par08 + "' "
cQuery += "   and JAR_PERIOD  = '" + mv_par09 + "' "
cQuery += "   and JAH_CODIGO  = JAR_CODCUR "
cQuery += "   and JAF_COD     = JAH_CURSO "
cQuery += "   and JAR_PERLET  Between '" + mv_par06 + "' and '" + mv_par07 + "' "
cQuery += "   and JAH_UNIDAD  Between '" + mv_par02 + "' and '" + mv_par03 + "' "
cQuery += "   and JAF_COD     Between '" + mv_par04 + "' and '" + mv_par05 + "' "
cQuery += "   and JAF_ATIVO   = '1' "
cQuery += "   and JAF_REGIME  = '" + cRegime + "' "
cQuery += "   and JAR.D_E_L_E_T_ = '' "
cQuery += "   and JAH.D_E_L_E_T_ = '' "
cQuery += "   and JAF.D_E_L_E_T_ = '' "
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "QRYCUR", .T. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seta indices que serão utilizados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JBQ->( dbSetOrder(1) )		// Ordem: Cod. Curso + Per. Letivo + Item + Data Inicial
JBR->( dbSetOrder(2) )   	// Ordem: Curso + Periodo Letivo + Avaliacao + Turma
JDB->( dbSetOrder(1) )  	// Ordem: Curso+Per.Letivo+Turma+Disciplina+Avaliacao+Atividade+Tipo Aluno
JDA->( dbSetOrder(1) )   	// Ordem: Curso + Periodo Letivo + Turma + Disciplina + Avaliacao
JD9->( dbSetOrder(1) )  	// Ordem: Curso + Periodo Letivo + Turma + Disciplina + Avaliacao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicia processamento da replicação³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
QRYCUR->( dbGoTop() )
QRYCUR->( dbEval( { || nCont++ } ) )
QRYCUR->( dbGoTop() )
ProcRegua( nCont )
While QRYCUR->( !Eof() ) .and. lTemAva

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Incrementa regua de processamento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IncProc(STR0013 + QRYCUR->JAR_CODCUR) // "Processando curso vigente: "
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso exista avaliacoes ou atividades cadastradas para este     ³
	//³ periodo letivo, eh verificado se ja houve apontamento de       ³
	//³ notas para alguma destas, nao permitindo nenhuma manutencao    ³
	//³ neste caso. Caso contrario verifica se o parametro "Regrava    ³
	//³ Existentes" esta como "Sim" para permitir que as atualizacoes  ³
	//³ sejam efetuadas. Neste caso elimina as avaliacoes e atividades ³
	//³ cadastradas para inclui-las novamente com as caracterisitcas do³
	//³ curso origem.												   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lAtuAval := .T.
	If JBQ->( dbSeek(xFilial("JBQ")+QRYCUR->(JAR_CODCUR+JAR_PERLET+JAR_HABILI)) )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica apontamento de notas existentes³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If JBR->( dbSeek(xFilial("JBR")+JBQ->JBQ_CODCUR+JBQ->JBQ_PERLET+JBQ->JBQ_HABILI) ) .or. JDB->( dbSeek(xFilial("JDB")+JBQ->JBQ_CODCUR+JBQ->JBQ_PERLET+JBQ->JBQ_HABILI) )
			AcaLog( cLogFile, STR0009+JBQ->JBQ_CODCUR+STR0010 )	// "As avaliações do curso "###" não serão replicadas pois existe apontamento de notas para o mesmo."
			lAtuAval := .F.
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Regrava Existente(1=Sim, 2=Nao)³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lAtuAval .and. mv_par10 == 1

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Apaga Itens de Ativid. por Avaliacao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			While JDA->( dbSeek(xFilial("JDA")+QRYCUR->(JAR_CODCUR+JAR_PERLET+JAR_HABILI)) )
				RecLock("JDA", .f.)
				JDA->( dbDelete() )
				JDA->( MsUnLock() )
			End

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Apaga Atividades por Avaliacao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			While JD9->( dbSeek(xFilial("JD9")+QRYCUR->(JAR_CODCUR+JAR_PERLET+JAR_HABILI)) )
				RecLock("JD9")
				JD9->( dbDelete() )
				JD9->( MsUnLock() )
			End

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Apaga Curso x Avaliacoes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			While JBQ->( dbSeek(xFilial("JBQ")+QRYCUR->(JAR_CODCUR+JAR_PERLET+JAR_HABILI)) )
				RecLock("JBQ")
				JBQ->( dbDelete() )
				JBQ->( MsUnLock() )
			End
        Else
			If lAtuAval
				AcaLog( cLogFile, STR0009+JBQ->JBQ_CODCUR+STR0011 )	// "As avaliações do curso "###" não serão replicadas pois já existem avaliações cadastradas para o mesmo."
			EndIf
			lAtuAval := .F.
        Endif
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se deve efetuar a gravação³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lAtuAval
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inicia a gravação das avaliações e atividades³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Begin Transaction
			For nCntFor1 := 1 To Len(aAvaliacoes)
				RecLock("JBQ",.T.)
				For nCntFor2 := 1 To JBQ->( fCount() )
					If JBQ->(FieldName(nCntFor2)) == "JBQ_CODCUR"
						JBQ->JBQ_CODCUR := QRYCUR->JAR_CODCUR
					ElseIf JBQ->(FieldName(nCntFor2)) == "JBQ_PERLET"
						JBQ->JBQ_PERLET := QRYCUR->JAR_PERLET   
					ElseIf JBQ->(FieldName(nCntFor2)) == "JBQ_HABILI"
						JBQ->JBQ_HABILI := QRYCUR->JAR_HABILI   
					Else
						nPos := aScan( aAvaliacoes[nCntFor1,5], { |x| x[1] == JBQ->(FieldName(nCntFor2)) } )
						JBQ->( FieldPut(nCntFor2, aAvaliacoes[nCntFor1][5][nPos][2] ) )
					EndIf
				Next nCntFor2
				JBQ->( MsUnLock("JBQ") )

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Caso a avaliacao seja por atividade cria as atividades³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If JBQ->JBQ_ATIVID == "1" .and. lTemAti
					A860GravaAti( aAtividades )
				Endif
			Next nCntFor1
		End Transaction
	Endif	

	QRYCUR->( dbSkip() )
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se não existem registros a serem processados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nCont == 0
	AcaLog( cLogFile, STR0007+mv_par01+STR0008+mv_par08+"/"+mv_par09+"." )	// "Não existe nenhum período letivo do curso "###" durante o ano/período "
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Fecha area de trabalho  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
QRYCUR->( dbCloseArea() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se arquivo de log existir verifica se o usuário deseja visualizar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if File( cLogFile )
	If MsgYesNo(STR0012)	//"Visualiza arquivo de Log ?"
		OurSpool( cFileName )
	Endif
endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A860GravaAti³ Autor ³Marco Aurelio F Torres ³ Data ³ 21/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava as atividades.                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A860GravaAti()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ EXPA1 - Array com as atividades das avaliacoes do curso de   ³±±
±±³          ³ origem.                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAESP                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function A860GravaAti( aAtividades )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declaracao de variaveis³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nPos1    := 0  					//Linha no array aAtividades
Local nPos2    := 0						//Linha do subarray da posicao 4 de aAtividades
Local nLenAtv  := len( aAtividades )		//Tamanho do array aAtividades
Local nCntFor2 := 0
Local cCodDis  := ""						//Codigo da Disciplina

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seta a ordem dos arquivos a serem utilizados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JD9->( dbSetOrder(1) )		// Curso + Periodo Letivo + Habilitacao + Turma + Disciplina + Avaliacao
JBO->( dbSetOrder(1) )		// Curso + Periodo Letivo + Habilitacao + Turma + Local + Predio + Andar + Sala
JAS->( dbSetOrder(1) )		// Curso + Periodo Letivo + Habilitacao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona no arquivo de curso vigente x disciplinas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JAS->( dbSeek(xFilial("JAS")+QRYCUR->(JAR_CODCUR+JAR_PERLET+JAR_HABILI) ) )
While JAS->( !Eof() ) .And. JAS->(JAS_FILIAL+JAS_CODCUR+JAS_PERLET+JAS_HABILI) == xFilial("JAS")+QRYCUR->(JAR_CODCUR+JAR_PERLET+JAR_HABILI)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Nota por atividades³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If JAS->JAS_TIPNOT # "3"
		JAS->( dbSkip() )
		Loop
	EndIf
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona arquivo de turmas para validar todas as turmas do Curso Vigente. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JBO->( dbSeek(xFilial("JBO")+QRYCUR->(JAR_CODCUR+JAR_PERLET+JAR_HABILI) ) )
	While JBO->( !Eof() ) .And. JBO->(JBO_FILIAL+JBO_CODCUR+JBO_PERLET+JBO_HABILI) == xFilial("JBO")+QRYCUR->(JAR_CODCUR+JAR_PERLET+JAR_HABILI)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se existe a disciplina de atividade no curso de origem.  ³
		//³Se nao encontrou utiliza a primeira disciplina posicionada        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nPos1    := aScan( aAtividades, { |x| x[1] == JAS->JAS_CODDIS } )
		nPos1    := iif( nPos1 == 0, 1, nPos1 )
		cCodDis  := aAtividades[ nPos1, 1 ]
		nPos1    := aScan( aAtividades, { |x| x[1] + x[2] == cCodDis + JBQ->JBQ_CODAVA } )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava Header Atividades caso ainda nao exista. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbselectarea("JBL") // utilizado no posicione
		
		If	JD9->( !dbSeek(xFilial("JD9")+QRYCUR->JAR_CODCUR+QRYCUR->JAR_PERLET+QRYCUR->JAR_HABILI+JBO->JBO_TURMA+JAS->JAS_CODDIS+JBQ->JBQ_CODAVA) ) .And. nPos1 # 0
			RecLock("JD9",.T.)
			JD9->JD9_FILIAL := xFilial("JD9")
			JD9->JD9_CODCUR := QRYCUR->JAR_CODCUR
			JD9->JD9_PERLET := QRYCUR->JAR_PERLET
			JD9->JD9_HABILI := QRYCUR->JAR_HABILI
			JD9->JD9_TURMA  := JBO->JBO_TURMA
			JD9->JD9_CODDIS := JAS->JAS_CODDIS
			JD9->JD9_CODAVA := JBQ->JBQ_CODAVA
			JD9->JD9_MATPRF := Posicione("JBL",1,xFilial("JBL")+QRYCUR->JAR_CODCUR+QRYCUR->JAR_PERLET+QRYCUR->JAR_HABILI+JBO->JBO_TURMA+JAS->JAS_CODDIS,"JBL_MATPRF")
			JD9->( MsUnLock() )
                 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza as atividades do curso de destino, a partir das atividades do curso de origem ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			While nPos1 <= nLenAtv .And. aAtividades[nPos1,1] == cCodDis .And. aAtividades[nPos1, 2] == JBQ->JBQ_CODAVA
				RecLock("JDA",.T.)
				For nCntFor2 := 1 To JDA->( FCount() )
					If JDA->(FieldName(nCntFor2)) == "JDA_FILIAL"
						JDA->JDA_FILIAL := xFilial("JDA")
					ElseIf JDA->(FieldName(nCntFor2)) == "JDA_CODCUR"
						JDA->JDA_CODCUR := QRYCUR->JAR_CODCUR
					ElseIf JDA->(FieldName(nCntFor2)) == "JDA_PERLET"
						JDA->JDA_PERLET := QRYCUR->JAR_PERLET
					ElseIf JDA->(FieldName(nCntFor2)) == "JDA_HABILI"
						JDA->JDA_HABILI := QRYCUR->JAR_HABILI
					ElseIf JDA->(FieldName(nCntFor2)) == "JDA_TURMA"
						JDA->JDA_TURMA  := JBO->JBO_TURMA
					ElseIf JDA->(FieldName(nCntFor2)) == "JDA_CODDIS"
						JDA->JDA_CODDIS := JAS->JAS_CODDIS
					ElseIf JDA->(FieldName(nCntFor2)) == "JDA_CODAVA"
						JDA->JDA_CODAVA := JBQ->JBQ_CODAVA
					Else
						nPos2 := aScan( aAtividades[nPos1,4], { |x| x[1] == JDA->(FieldName(nCntFor2)) } )
						JDA->( FieldPut(nCntFor2, aAtividades[nPos1][4][nPos2][2] ) )
					EndIf
				Next nCntFor2
				JDA->( MsUnlock() )
				nPos1++
			End
		EndIf
		JBO->( dbSkip() )
	End
	JAS->( dbSkip() )
End

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ AjustaSX1 º Autor ³ Wilker Valladares º Data ³ 02/05/2004  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cria algumas perguntas a mais caso elas nao existam        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAR580                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX1( cPerg )

Local aPerg  := {}
Local nInd   := 0
Local nLen   := 0 
Local nTam := 0    

DbSelectArea("SX1")
DbSetOrder(1)
nTam:=Len(SX1->X1_GRUPO)


Aadd(aPerg,{"11","Habilitação De ?","C",06,0,"G","","","","","","","JDK"})
Aadd(aPerg,{"12","Habilitação Até ?","C",06,0,"G","","ZZZZZZ","","","","","JDK"})

nLen := Len( aPerg )            

SX1->( dbSetOrder(1) )          
                  
for nInd := 1 To nLen        
	if SX1->( ! dbSeek( Padr(cPerg,nTam) + aPerg[nInd,1], .F. ) )
		RecLock( "SX1", .T. )
		SX1->X1_GRUPO	:= cPerg
		SX1->X1_ORDEM	:= aPerg[nInd,1]
		SX1->X1_PERGUNT	:= aPerg[nInd,2]
		SX1->X1_VARIAVL	:= "mv_ch" + if( Val(aPerg[nInd,1]) < 10, Str(Val(aPerg[nInd,1]),1), Lower(chr(55+Val(aPerg[nInd,1]))) )
		SX1->X1_TIPO	:= aPerg[nInd,3]
		SX1->X1_TAMANHO	:= aPerg[nInd,4]
		SX1->X1_DECIMAL	:= aPerg[nInd,5]
		SX1->X1_GSC		:= aPerg[nInd,6]
		SX1->X1_VAR01	:= "mv_par" + aPerg[nInd,1]
		SX1->X1_DEF01	:= aPerg[nInd,7]
		SX1->X1_CNT01	:= aPerg[nInd,8]
		SX1->X1_DEF02	:= aPerg[nInd,9]
		SX1->X1_DEF03	:= aPerg[nInd,10]
		SX1->X1_DEF04	:= aPerg[nInd,11]
		SX1->X1_DEF05	:= aPerg[nInd,12]
		SX1->X1_F3		:= aPerg[nInd,13]
		SX1->( msUnlock() )
	endif
next nInd

Return( .T. )
