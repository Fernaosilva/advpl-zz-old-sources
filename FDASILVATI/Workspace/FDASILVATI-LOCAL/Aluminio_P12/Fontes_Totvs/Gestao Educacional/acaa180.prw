#INCLUDE "Protheus.ch"   
#INCLUDE "Acaa180.ch"                                                                                           
#INCLUDE "APWEBEX.CH"                                                                                    
                                                                                                         
Static oGreen    := LoadBitmap( GetResources(), "BR_VERDE" )
Static oYellow   := LoadBitmap( GetResources(), "BR_AMARELO" )
Static aDiaSem   := { STR0017, STR0011, STR0012, STR0013, STR0014, STR0015, STR0016 }	//"Domingo"###"Segunda"###"Terca"###"Quarta"###"Quinta"###"Sexta"###"Sabado"
Static lMSSQL    := "MSSQL"$Upper(TCGetDB())
Static lMYSQL    := "MYSQL"$Upper(TCGetDB())
Static nTamChave := 0
Static CR := Chr(13)+Chr(10)
Static cMail     := Space(255)

Static __180F3 := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Documentacao dos leiautes dos arrays auxiliares³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| aGrdA - ALUNOS UTILIZANDO A GRADE             |
//|                                               |
//| aGrdA[n,1] = RA do Aluno                      |
//| aGrdA[n,2] = Aluno de Outra Turma? S/N        |
//| aGrdA[n,3] = Nome do aluno                    |
//| aGrdA[n,4] = Subturma do aluno                |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| aGrdB - GRADES DOS ALUNOS ENVOLVIDOS          |
//|                                               |
//| aGrdB[n, 1] = RA do Aluno                     |
//| aGrdB[n, 2] = Curso Vigente                   |
//| aGrdB[n, 3] = Periodo Letivo                  |
//| aGrdB[n, 4] = Habilitacao                     |
//| aGrdB[n, 5] = Turma                           |
//| aGrdB[n, 6] = Disciplina                      |
//| aGrdB[n, 7] = Codigo do Horario               |
//| aGrdB[n, 8] = Hora Inicio                     |
//| aGrdB[n, 9] = Hora Termino                    |
//| aGrdB[n,10] = Data Inicio da Disciplina       |
//| aGrdB[n,11] = Data Termino da Disciplina      |
//| aGrdB[n,12] = Data Inicio do Periodo Letivo   |
//| aGrdB[n,13] = Data Termino do Periodo Letivo  |
//| aGrdB[n,14] = Item na Grade de Aulas          |
//| aGrdB[n,15] = Dia da Semana 1..7              |
//| aGrdB[n,16] = Flag de Alteracao: S/N          |
//| aGrdB[n,17] = Chave para busca na JC7         |
//| aGrdB[n,18] = Aula que pode conflitar: S/N    |
//| aGrdB[n,19] = Sub-turma                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//| aGrdC - STATUS DAS DISCIPLINAS DOS ALUNOS     |
//|                                               |
//| aGrdC[n, 1] = RA do Aluno                     |
//| aGrdC[n, 2] = Disciplina                      |
//| aGrdC[n, 3] = JC7_SITDIS                      |
//| aGrdC[n, 4] = JC7_SITUAC                      |
//| aGrdC[n, 5] = JC7_OUTCUR                      |
//| aGrdC[n, 6] = JC7_OUTPER                      |
//| aGrdC[n, 7] = JC7_OUTHAB                      |
//| aGrdC[n, 8] = JC7_OUTTUR                      |
//| aGrdC[n, 9] = JC7_MEDFIM                      |
//| aGrdC[n,10] = JC7_MEDANT                      |
//| aGrdC[n,11] = JC7_MEDCON                      |
//| aGrdC[n,12] = JC7_DISDP                       |
//| aGrdC[n,13] = JC7_SITDP                       |
//| aGrdC[n,14] = JC7_BOLETO                      |
//| aGrdC[n,15] = JC7_DPBAIX                      |
//| aGrdC[n,16] = JC7_CURDP                       |
//| aGrdC[n,17] = JC7_PERDP                       |
//| aGrdC[n,18] = JC7_HABDP                       |
//| aGrdC[n,19] = JC7_TURDP                       |
//| aGrdC[n,20] = JC7_CURORI                      |
//| aGrdC[n,21] = JC7_PERORI                      |
//| aGrdC[n,22] = JC7_HABORI                      |
//| aGrdC[n,23] = JC7_TURORI                      |
//| aGrdC[n,24] = JC7_DISORI                      |
//| aGrdC[n,25] = JC7_SITORI                      |
//| aGrdC[n,26] = JC7_CODINS                      |
//| aGrdC[n,27] = JC7_ANOINS                      |
//| aGrdC[n,28] = JC7_DESMCO                      |
//| aGrdC[n,29] = JC7_SEQ                         |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA180  ³ Autor ³ Robson / Marco Aurelio³ Data ³ 06/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grade de Aulas.                                            ³±±
±±³          ³                                                            ³±±
±±³          ³ Monta a grade de aulas para cada curso.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Void                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAESP                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAA180()
Local aCores := { 	{ "JBK_ATIVO == '1'", "BR_VERDE"    },;  // Grade ativa
					{ "JBK_ATIVO == '2'", "BR_VERMELHO" },;  // Grade inativa
					{ "JBK_ATIVO $ '34'", "BR_PRETO"    },;  // Grade bloqueada por conter conflitos
					{ "JBK_ATIVO $ '56'", "BR_AZUL"     } }  // Grade em processo de gravacao
Private nPosDia   := TamSX3("JC7_CODCUR")[1] + TamSX3("JC7_PERLET")[1] + TamSX3("JC7_HABILI")[1] + TamSX3("JC7_TURMA" )[1] + 1
Private nDecCarga := TamSX3("JAS_CARGA")[2]
Private lOutCur		:= JAH->( FieldPos("JAH_OUTCUR") ) > 0 .and. JAR->( FieldPos("JAR_OUTCUR") ) > 0 .and. JBO->( FieldPos("JBO_OUTCUR") ) > 0
Private lSubTurma	:= !Empty( JBL->( FieldPos( "JBL_SUBTUR" ) ) )
Private lJARVer		:= JAR->( FieldPos( "JAR_VERSAO" ) ) > 0
Private lJCGItem	:= JCG->( FieldPos( "JCG_ITEM" ) > 0 )
Private lJCGMatprf	:= JCG->( FieldPos( "JCG_MATPRF" ) > 0 )
					
Private lEscVld     := GetNewPar( "MV_ACESCVL", .F. )	//Utiliza varios tipos de validacao?
Private cValid := STR0127	//"On-line"
Private cValidAnt := STR0127	//"On-line"
Private cCadastro := STR0010 // "Grade de Aulas"
Private aObrig    := {}      // variavel utilizada na funcao ac180obrig chamada apartir da ACAA180 e ACAA180A
Private aRotina   := MenuDef() //Implementa menu funcional
if !lEscVld
	aCores := nil
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajusta o dicionario de dados.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX()

// Traz o e-mail do usuario como sugestao caso exista um cadastrado.
if Empty( cMail )
	PswOrder(1)
	PswSeek(__cUserID)
	aRet := PswRet(1)
	if !Empty( aRet[1,14] )
		cMail := PadR( aRet[1,14], 255 )
	endif
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JBK")
ACmBrowse( 6,1,22,75,"JBK",,,,,,aCores)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve os indices padroes do SIGA.                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RetIndex("JBK")

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC180Manut³ Autor ³ Fernando Salvatori    ³ Data ³ 15/07/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Manutencao na rotina de Grade de Aulas                     ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA180Manut(eXPc1,eXPn1,eXPn2)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Sigaesp                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC180Manut(cAlias, nReg, nOpcao,lDup)
Local aAreaJBK	:= JBK->( GetArea() )
Local lPerg		:= .T.
Private cTipGrd := ""

//Se o curso esta com Status Encerrado habilita visualizacao.
If nOpcao != 2 .AND. nOpcao != 3 .AND. !Ac180verif() 
nOpcao := 2
Aviso(STR0192, STR0193, {"Ok"})//"Curso Encerrado"####"E permitido apenas a visualização da grade"
Endif

if nOpcao == 4 .or. nOpcao == 5
	// Verifica se eh turma compartilhada e impede a manutencao
	if lOutCur .and. !Empty( Posicione("JBO",1,xFilial("JBO")+JBK->( JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA ), "JBO_OUTCUR" ) )
		Aviso("Turma compartilhada", "Não será permitida manutenção pois esta turma está compartilhando a execução de outro curso."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Para maiores detalhes, verifique o cadastro de cursos x salas ou o curso vigente.", {"Ok"}, 2 )
		Return .F.
	endif

	if !SoftLock("JBK") // bloqueia o registro nas rotinas de alteracao e exclusao
		Return
	endif
endif

lDup := If(ValType(lDup)=="L",lDup,.f.) 		// Parametro recebido pela funcao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definicao de Grupo de Perguntas                 ³
//³                                                ³
//³ACA180                                          ³
//³                                                ³
//³mv_par01 - Codigo do Curso                      ³
//³mv_par02 - Periodo Letivo                       ³
//³mv_par03 - Habilitacao                          ³
//³mv_par04 - Turma                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpcao == 3 .and. JAF->( FieldPos( "JAF_TIPGRD" ) ) > 0
	While lPerg
		lPerg := Pergunte("ACA180",.T.)
		If !lPerg
			Return
		Endif	
		JBK->( dbSetOrder(1) )
		JBO->( dbSetOrder(1) )
		if JBO->( !dbSeek( xFilial("JBO")+mv_par01+mv_par02+mv_par03+mv_par04 ) )
			MsgStop( STR0181,STR0008 )//"O curso, período, habilitação e turma informados não foram encontrados no cadastro de Cursos x Salas!"//"Aviso"
		// verifica se a turma eh compartilhada
		elseif lOutCur .and. !Empty( JBO->JBO_OUTCUR )
			Aviso("Turma compartilhada", "Não será permitida manutenção pois esta turma está compartilhando a execução de outro curso."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Para maiores detalhes, verifique o cadastro de cursos x salas ou o curso vigente.", {"Ok"}, 2 )
		elseif JBK->( dbSeek( xFilial("JBK")+mv_par01+mv_par02+mv_par03+mv_par04 ) )
			JBK->( RestArea( aAreaJBK ) )
			Help(' ',1,'ACAA180_08') // Ja existe grade de aula para este curso
		else
			JBK->( RestArea( aAreaJBK ) )
			cTipGrd := Posicione("JAF",1,xFilial("JAF")+Posicione("JAH",1,xFilial("JAH")+mv_par01, "JAH_CURSO")+JAH->JAH_VERSAO, "JAF_TIPGRD") //Retorno da escolha de Grade
			if lDup .and. cTipGrd <> Posicione("JAF",1,xFilial("JAF")+Posicione("JAH",1,xFilial("JAH")+JBK->JBK_CODCUR, "JAH_CURSO")+JAH->JAH_VERSAO, "JAF_TIPGRD")
				MsgStop( STR0182,STR0008 )//"A turma de destino não possui o mesmo tipo de grade da turma de origem!"//"Aviso"
				cTipGrd := ""
			else
				exit
			endif
		endif
	End
Else
	cTipGrd := if( JAF->( FieldPos( "JAF_TIPGRD" ) ) == 0, "1", Posicione("JAF",1,xFilial("JAF")+Posicione("JAH",1,xFilial("JAH")+JBK->JBK_CODCUR, "JAH_CURSO")+JAH->JAH_VERSAO, "JAF_TIPGRD") ) //Retorno da escolha de Grade
EndIf

//Executa as funcoes para grade diaria ou semanal
If cTipGrd == "1" .or. Empty(cTipGrd)
	AC180GrSem(cAlias, nReg, nOpcao,lDup)
ElseIf cTipGrd == "2"
	AC180AGrDia(cAlias, nReg, nOpcao,lDup)
EndIf

msUnlock()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC180GrSem³ Autor ³ Marco Aurelio         ³ Data ³ 18/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Manutencao na rotina de Grade de Aulas(Visualizar,Incluir, ³±±
±±³          ³Alterar,Excluir) por tipo de grade Semanal.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACA180GrSem(eXPc1,eXPn1,eXPn2)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Sigaesp                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AC180GrSem(cAlias, nReg, nOpcao,lDup)
Local aSize      := MsAdvSize()
Local aObjects   := {}
Local aInfo      := {}
Local aPosObj    := {}
Local aGraRet 	 := {}  // Retorno da grade de aulas
Local nOpca      := 0
Local nB         := 0
Local nFolderAtu := 0
Local aTitles    := { STR0011, STR0012, STR0013, STR0014, STR0015, STR0016, STR0017 }	//"Segunda"###"Terca"###"Quarta"###"Quinta"###"Sexta"###"Sabado"###"Domingo"
Local aButtons   := {{ 'BMPCALEN'    , {|| AC180Datas(nOpcao) }, STR0026 , STR0124 }} 	// "Datas de Aulas Especificas" # "Aul.Esp."
Local aStruct    // Array com campos para criacao do TRB
Local oSay
Local oValidHlp
Local cQuery
Local cArqJD2	 // Arquivo temporario
Local cIndJD21	 // Arquivo de indice temporario
Local cIndJD22	 // Arquivo de indice temporario
Local cIndJD23	 // Arquivo de indice temporario
Local cCadastro  := STR0010 // "Grade de Aulas"
Local nCont      := 0
Local lRet       :=.F.

Private oValid
Private aGrdA		// Array para controlar alteracoes na grade: Controla alunos
Private aGrdB		// Array para controlar alteracoes na grade: Controla aulas dos alunos
Private aGrdC		// Array para controlar alteracoes na grade: Controla situacoes e medias dos alunos
Private oGetD
Private nOpc	  := nOpcao
Private bOk		  := {|| }
Private nContDel  := 0
Private aContDel  := {}
Private lConflit  := .F.
Private cTpCurso  := ""
Private aEscDia   := {}
Private lAltLin   := .F.
Private lAlterado := .f.
Private aPerDis   := {}
Private aTela[0][0],aGets[0]
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis Tipo logicas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private lConsultaF3   := .f.
Private lEdita        := .t. 	// Determina se os campos chaves devem ser editados, isto deve ocorrer
// quando o campo Codigo do Curso for digitado em vez de selecionado
// pelo F3
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis Tipo array ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aHeader 	:= {}
Private aCols 		:= {}
Private aColsSeg	:= {}
Private aColsTer	:= {}
Private aColsQua	:= {}
Private aColsQui	:= {}
Private aColsSex	:= {}
Private aColsSab	:= {}
Private aColsDom	:= {}
Private aFolderOK   := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis Tipo objetos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private oGetSeg
Private oGetTer
Private oGetQua
Private oGetQui
Private oGetSex
Private oGetSab
Private oGetDom
Private oFolder
Private oEnch

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis Tipo numericas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nLinhaSeg  := 1
Private nLinhaTer  := 1
Private nLinhaQua  := 1
Private nLinhaQui  := 1
Private nLinhaSex  := 1
Private nLinhaSab  := 1
Private nLinhaDom  := 1
Private nFolderIni := 1  	// Folder inicial paa GetDados
Private lGradeLiv  := .F.	// Indica se o tipo do curso eh 005-GRADE LIVRE

If ExistBlock( "AC180But" )
	aButtons := aClone( ExecBlock( "AC180But",.F., .F., {aButtons,nOpc} ) )
EndIf

if nOpc == 4 .Or. nOpc == 5
	if ! ACNivSec( , JBK->JBK_CODCUR )
		Return
	endif
	
	// verifica se existe validacao off-line pendente
	// caso exista, tenta eliminá-la. caso contrário, impede a alteracao ou exclusao
	if lEscVld .and. !AC180CcOff()
		Return
	endif
	
	if ExistBlock( "AC180Alt" ) .and. !ExecBlock( "AC180Alt" )
		Return
	endif
	
	cTpCurso  := Posicione("JAH",1,xFilial("JAH")+JBK->JBK_CODCUR, "JAH_TIPO")
	lGradeLiv := ( cTpCurso == "005" )
endif

If nOpc == 5
	lRet := AC180VlExc()	
	If !lRet
	    Return
	Endif
EndIf

if nOpc <> 3 .and. AC180Dupli( JBK->JBK_CODCUR, JBK->JBK_PERLET, JBK->JBK_HABILI, JBK->JBK_TURMA ) .and. nOpc <> 2
	Return
endif

lDup := If(ValType(lDup)=="L",lDup,.f.) 		// Parametro recebido pela funcao

aStruct := JD2->( dbStruct() )

Aadd(aStruct, {"ITEMGRADE","C",TamSX3("JBL_ITEM")[1],0})
Aadd(aStruct, {"EXCLUIR","C",1,0})

cArqJD2  := CriaTrab(aStruct,.T.)
cIndJD21 := Left(cArqJD2,7)+"A"
cIndJD22 := Left(cArqJD2,7)+"B"
cIndJD23 := Left(cArqJD2,7)+"C"

if Select("TRB") > 0
	TRB->( dbCloseArea() )
endif
dbUseArea(.T.,, cArqJD2, "TRB", .F., .F. )

IndRegua("TRB",cIndJD21,"DtoS(JD2_DATA)")
IndRegua("TRB",cIndJD22,"EXCLUIR+JD2_DIASEM+ITEMGRADE")
IndRegua("TRB",cIndJD23,"JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_DIASEM+ITEMGRADE+DTOS(JD2_DATA)")

dbClearIndex()
dbSetIndex(cIndJD21 + OrdBagExt())
dbSetIndex(cIndJD22 + OrdBagExt())
dbSetIndex(cIndJD23 + OrdBagExt())

aHeader  := {}
aCols 	 := {}
aColsSeg := {}
aColsTer := {}
aColsQua := {}
aColsQui := {}
aColsSex := {}
aColsSab := {}
aColsDom := {}

RegToMemory(cAlias, INCLUI,.T.)

If INCLUI .and. JAF->( FieldPos("JAF_TIPGRD") ) > 0 // carrega os dados na enchoice altera
	M->JBK_CODCUR  := mv_par01
	M->JBK_DESC    := Posicione("JAH",1,xFilial("JAH") + mv_par01, "JAH_DESC")
	M->JBK_PERLET  := mv_par02
	M->JBK_HABILI  := mv_par03
	M->JBK_DHABIL  := Posicione("JDK",1,xFilial("JDK") + mv_par03, "JDK_DESC")
	M->JBK_TURMA   := mv_par04
	M->JBK_TURNO   := JAH->JAH_TURNO
	M->JBK_DTURNO  := Tabela("F5",M->JBK_TURNO)
	M->JBK_DTINI   := Posicione("JAR",1,xFilial("JAR")+mv_par01+mv_par02+mv_par03,"JAR->JAR_DATA1")
	M->JBK_DTFIM   := Posicione("JAR",1,xFilial("JAR")+mv_par01+mv_par02+mv_par03,"JAR->JAR_DATA2")
	
	if !lDup
		If !AC180VldCh()
			Return
		EndIf
	else
		JAH->( dbSetOrder(1) )
		JAH->( dbSeek(xFilial("JAH")+mv_par01))
		if JAH->JAH_MATSEQ == "2" .or. JAH->JAH_TIPO == "005" .or. mv_par02 == "01" 		// Grade Livre
			M->JBK_ATIVO := "1"  // 1=Sim;2=Nao
		endif
	endif
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Muda caracteristica da manutencao quando opcao Duplicar registro para ³
//³inicializacao de variaveis como sendo alteracao						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lDup
	INCLUI := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Determina quais folders estarao disponiveis para edicao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AC180FldOK()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o aHeader para as colunas da getdados.                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( dbSetOrder(1) )
SX3->( dbSeek("JBL") )

While !SX3->(Eof()) .And. SX3->X3_ARQUIVO == "JBL"
	
	If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL .And. !AllTrim(SX3->X3_CAMPO)$"JBL_DIASEM"
		
		Aadd(aHeader,{ alltrim( X3Titulo() ),;
		SX3->X3_CAMPO	 ,;
		SX3->X3_PICTURE  ,;
		SX3->X3_TAMANHO	 ,;
		SX3->X3_DECIMAL	 ,;
		SX3->X3_VALID    ,;
		SX3->X3_USADO	 ,;
		SX3->X3_TIPO     ,;
		SX3->X3_ARQUIVO	 ,;
		SX3->X3_CONTEXT 	}	 )
	EndIf
	
	SX3->( dbSkip() )
	
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o aCols para os linhas da getdados de todas as Folders ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lDup .or. nOpc <> 3 // Visualizar, Alterar ou Excluir
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Obtem todos os dados em um array so. Depois vai quebrando... ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aGraRet:= WEBGRA(JBK->JBK_CODCUR,JBK->JBK_TURMA,JBK->JBK_PERLET,aHeader,.F.,JBK->JBK_HABILI)
	
	nFolderIni := aScan( aGraRet, {|x| !Empty( x[1,2] ) } )
	nFolderIni := if( nFolderIni == 1, 7, if( nFolderIni == 0, 1, nFolderIni - 1 ) )
	
	JAR->( dbSetOrder(1) )
	JAR->( dbSeek( xFilial("JAR")+JBK->( JBK_CODCUR+JBK_PERLET+JBK_HABILI ) ) )
	
	aColsDom := aClone( aGraRet[1] )
	aColsSeg := aClone( aGraRet[2] )
	aColsTer := aClone( aGraRet[3] )
	aColsQua := aClone( aGraRet[4] )
	aColsQui := aClone( aGraRet[5] )
	aColsSex := aClone( aGraRet[6] )
	aColsSab := aClone( aGraRet[7] )
	
Else // Incluir
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Folder Segunda ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aColsSeg, Array(Len(aHeader) + 1) )
	
	For nB := 1 To Len(aHeader)
		
		If AllTrim(aHeader[nB][2]) == "JBL_ITEM"
			aColsSeg[1][nB] := StrZero(1, TamSX3("JBL_ITEM")[1])
		Else
			aColsSeg[1][nB] := CriaVar(aHeader[nB][2])
		EndIf
		
	Next nB
	
	aColsSeg[Len(aColsSeg)][Len(aHeader) + 1] := .F.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Folder Terca   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aColsTer, Array(Len(aHeader) + 1) )
	
	For nB := 1 To Len(aHeader)
		
		If AllTrim(aHeader[nB][2]) == "JBL_ITEM"
			aColsTer[1][nB] := StrZero(1, TamSX3("JBL_ITEM")[1])
		Else
			aColsTer[1][nB] := CriaVar(aHeader[nB][2])
		EndIf
		
	Next nB
	
	aColsTer[Len(aColsTer)][Len(aHeader) + 1] := .F.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Folder Quarta  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aColsQua, Array(Len(aHeader) + 1) )
	
	For nB := 1 To Len(aHeader)
		
		If AllTrim(aHeader[nB][2]) == "JBL_ITEM"
			aColsQua[1][nB] := StrZero(1, TamSX3("JBL_ITEM")[1])
		Else
			aColsQua[1][nB] := CriaVar(aHeader[nB][2])
		EndIf
		
	Next nB
	
	aColsQua[Len(aColsQua)][Len(aHeader) + 1] := .F.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Folder Quinta  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aColsQui, Array(Len(aHeader) + 1) )
	
	For nB := 1 To Len(aHeader)
		
		If AllTrim(aHeader[nB][2]) == "JBL_ITEM"
			aColsQui[1][nB] := StrZero(1, TamSX3("JBL_ITEM")[1])
		Else
			aColsQui[1][nB] := CriaVar(aHeader[nB][2])
		EndIf
		
	Next nB
	
	aColsQui[Len(aColsQui)][Len(aHeader) + 1] := .F.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Folder Sexta   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aColsSex, Array(Len(aHeader) + 1) )
	
	For nB := 1 To Len(aHeader)
		
		If AllTrim(aHeader[nB][2]) == "JBL_ITEM"
			aColsSex[1][nB] := StrZero(1, TamSX3("JBL_ITEM")[1])
		Else
			aColsSex[1][nB] := CriaVar(aHeader[nB][2])
		EndIf
		
	Next nB
	
	aColsSex[Len(aColsSex)][Len(aHeader) + 1] := .F.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Folder Sabado  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aColsSab, Array(Len(aHeader) + 1) )
	
	For nB := 1 To Len(aHeader)
		
		If AllTrim(aHeader[nB][2]) == "JBL_ITEM"
			aColsSab[1][nB] := StrZero(1, TamSX3("JBL_ITEM")[1])
		Else
			aColsSab[1][nB] := CriaVar(aHeader[nB][2])
		EndIf
		
	Next nB
	
	aColsSab[Len(aColsSab)][Len(aHeader) + 1] := .F.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Folder Domingo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aColsDom, Array(Len(aHeader) + 1) )
	
	For nB := 1 To Len(aHeader)
		
		If AllTrim(aHeader[nB][2]) == "JBL_ITEM"
			aColsDom[1][nB] := StrZero(1, TamSX3("JBL_ITEM")[1])
		Else
			aColsDom[1][nB] := CriaVar(aHeader[nB][2])
		EndIf
		
	Next nB
	
	aColsDom[Len(aColsDom)][Len(aHeader) + 1] := .F.
	lAltLin	:= .T.
Endif

// Se for alteracao, carrega as grades dos alunos no arquivo de trabalho
if nOpc == 4 .or. nOpc == 5 //.or. nOpc == 3
	Processa( {|| AC180GTrb( nOpc ) } )
endif


if nFolderIni == 1
	aCols := aClone( aColsSeg )
elseif nFolderIni == 2
	aCols := aClone( aColsTer )
elseif nFolderIni == 3
	aCols := aClone( aColsQua )
elseif nFolderIni == 4
	aCols := aClone( aColsQui )
elseif nFolderIni == 5
	aCols := aClone( aColsSex )
elseif nFolderIni == 6
	aCols := aClone( aColsSab )
else
	aCols := aClone( aColsDom )
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula as dimensoes dos objetos.                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd( aObjects, { 100,035,.T.,.T. } )
AAdd( aObjects, { 100,065,.T.,.T. } )
aInfo    := { aSize[1],aSize[2],aSize[3],aSize[4], 3, 3 }
aPosObj  := MsObjSize( aInfo, aObjects,.T. )

DEFINE MSDIALOG oDlgEsp TITLE cCadastro FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL

if nOpc == 4 .and. lEscVld .and. !lGradeLiv
	// Joga o início da Enchoice 20 pixels abaixo
	aPosObj[1,1] += 15
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o combo para selecao do tipo de validacao.                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oSay := TSay():Create(oDlgEsp)
	oSay:cName := "oSay"
	oSay:cCaption := STR0130
	oSay:nLeft := oDlgEsp:nWidth - 458
	oSay:nTop := 30
	oSay:nWidth := 165
	oSay:nHeight := 17
	oSay:lShowHint := .F.
	oSay:lReadOnly := .F.
	oSay:Align := 0
	oSay:lVisibleControl := .T.
	oSay:lWordWrap := .F.
	oSay:lTransparent := .F.
	
	oValid := TComboBox():Create(oDlgEsp)
	oValid:cName := "oValid"
	oValid:cCaption := ""
	oValid:nLeft := oDlgEsp:nWidth - 282
	oValid:nTop := 28
	oValid:nWidth := 220
	oValid:nHeight := 21
	oValid:lShowHint := .F.
	oValid:lReadOnly := .F.
	oValid:Align := 0
	oValid:cVariable := "cValid"
	oValid:bSetGet := {|u| If(PCount()>0,(cValidAnt:=cValid, cValid:=u),cValid) }
	oValid:bValid := {|| AC180TPVal()}
	oValid:lVisibleControl := .T.
	oValid:nAt := 1
	oValid:aItems := { STR0127, STR0128, STR0129 } //"On-line"###"Off-line"###"Na confirmação da tela"
	
	oValidHlp := TButton():Create(oDlgEsp)
	oValidHlp:cName := "oValidHlp"
	oValidHlp:cCaption := "Ajuda"
	oValidHlp:nLeft := oDlgEsp:nWidth - 58
	oValidHlp:nTop := 25
	oValidHlp:nWidth := 45
	oValidHlp:nHeight := 26
	oValidHlp:bAction := {|| AC180Help() }
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a Enchoice.                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oEnch := MsMGet():New(cAlias,nReg,nOpc,,,,, aPosObj[1], , nOpc, , , , , , .T. )

oFolder := TFolder():New(aPosObj[2,1],aPosObj[2,2],aTitles,{},oDlgeSP,,,, .T., .F.,aPosObj[2,4]-aPosObj[2,2],aPosObj[2,3]-aPosObj[2,1],)
oFolder:bSetOption := ( {|nNewOption| AC180Opti( nNewOption ) })
oFolder:nOption    := nFolderIni

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados das folders ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oGetSeg := MsGetDados():New(2, 2, aPosObj[2,3]-aPosObj[2,1]-15, aPosObj[2,4]-7, nOpc, 'AC180LOk',,"+JBL_ITEM", .T., , , ,500 , , , ,"AC180AvDel(@nContDel)", oFolder:aDialogs[1] )
AC180When( @oGetSeg )

oGetTer := MsGetDados():New(2, 2, aPosObj[2,3]-aPosObj[2,1]-15, aPosObj[2,4]-7, nOpc, 'AC180LOk',,"+JBL_ITEM", .T., , , ,500 , , , ,"AC180AvDel(@nContDel)", oFolder:aDialogs[2] )
AC180When( @oGetTer )

oGetQua := MsGetDados():New(2, 2, aPosObj[2,3]-aPosObj[2,1]-15, aPosObj[2,4]-7, nOpc, 'AC180LOk',,"+JBL_ITEM", .T., , , ,500 , , , ,"AC180AvDel(@nContDel)", oFolder:aDialogs[3] )
AC180When( @oGetQua )

oGetQui := MsGetDados():New(2, 2, aPosObj[2,3]-aPosObj[2,1]-15, aPosObj[2,4]-7, nOpc, 'AC180LOk',,"+JBL_ITEM", .T., , , ,500 , , , ,"AC180AvDel(@nContDel)", oFolder:aDialogs[4] )
AC180When( @oGetQui )

oGetSex := MsGetDados():New(2, 2, aPosObj[2,3]-aPosObj[2,1]-15, aPosObj[2,4]-7, nOpc, 'AC180LOk',,"+JBL_ITEM", .T., , , ,500 , , , ,"AC180AvDel(@nContDel)", oFolder:aDialogs[5] )
AC180When( @oGetSex )

oGetSab := MsGetDados():New(2, 2, aPosObj[2,3]-aPosObj[2,1]-15, aPosObj[2,4]-7, nOpc, 'AC180LOk',,"+JBL_ITEM", .T., , , ,500 , , , ,"AC180AvDel(@nContDel)", oFolder:aDialogs[6] )
AC180When( @oGetSab )

oGetDom := MsGetDados():New(2, 2, aPosObj[2,3]-aPosObj[2,1]-15, aPosObj[2,4]-7, nOpc, 'AC180LOk',,"+JBL_ITEM", .T., , , ,500 , , , ,"AC180AvDel(@nContDel)", oFolder:aDialogs[7] )
AC180When( @oGetDom )

if lDup
	AC180VldHr(@aColsSeg)
	oGetSeg:Refresh()
	
	AC180VldHr(@aColsTer)
	oGetTer:Refresh()
	
	AC180VldHr(@aColsQua)
	oGetQua:Refresh()
	
	AC180VldHr(@aColsQui)
	oGetQui:Refresh()
	
	AC180VldHr(@aColsSex)
	oGetSex:Refresh()
	
	AC180VldHr(@aColsSab)
	oGetSab:Refresh()
	
	AC180VldHr(@aColsDom)
	oGetDom:Refresh()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Devido a um erro interno do objeto, quando trata-se de ³
//³'Replicação', todos os dias da semana, com exceção de  ³
//³Segunda-Feira, aparecem como deletados. Este laço      ³
//³serve para desmarcar esta opção, uma vez que todas     ³
//³as validações são controlados, ou via atualização      ³
//³de cada linha da getdados ou na confirmação final      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	for nCont = 1 to Len(aCols)
		aCols[nCont,Len(aHeader)+1] := .F.
	next nCount		
	
	oGetSeg:Refresh()
	oGetTer:Refresh()
	oGetQua:Refresh()
	oGetQui:Refresh()
	oGetSex:Refresh()
	oGetSab:Refresh() 
	oGetDom:Refresh()	
endif

If nOpc==3 .and. !lDup
	if JAF->( FieldPos("JAF_TIPGRD") ) == 0
		oGetSeg:oBrowse:Disable()
	endif
Else
	if nOpc == 4 .and. GetNewPar( "MV_ACCFGRD", .T. )
		Processa( {|| AC180Confl( oFolder ) } )
	endif
	oFolder:SetOption(nFolderIni)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Blocos de codigo para a EnchoiceBar³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
bOk := {|| If( ( Obrigatorio( aGets, aTela ) .and. Str(nOpc,1)$"34" .and. AC180TudOk(,,,,lDup) ) .or. ( !Str(nOpc,1)$"34" ), ( nFolderAtu := oFolder:nOption, nOpca := 1, oDlgEsp:End() ), nOpca := 0 )}

ACTIVATE MSDIALOG oDlgEsp ON INIT (CursorWait(),EnchoiceBar( oDlgEsp, bOK, {|| oDlgEsp:End() },, aButtons ),AC180Trigger(),oGetSeg:oBrowse:SetFocus(),CursorArrow()) CENTER

If nOpca == 1 .And. nOpc != 2
	// Se a validacao eh off-line, nao faz a gravacao na hora. Deixa que a job grava.
	if nOpc != 4 .or. cValid <> STR0128	// Off-line
		Processa({|| AC180Grava()})
	else
		JBK->( dbSetOrder(1) )
		JBK->( dbSeek(xFilial("JBK")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA) )
		JBK->( RecLock("JBK", .F.) )
		JBK->JBK_ATIVO := if( M->JBK_ATIVO$"135", "5", "6" )
		JBK->( MsUnlock() )
		
		SetOutCur( M->JBK_CODCUR, M->JBK_PERLET, M->JBK_HABILI, M->JBK_TURMA, if( M->JBK_ATIVO$"135", "5", "6" ) )
	endif
EndIf

TRB->( dbCloseArea() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona uma tabela qualquer apos um dbCloseArea()³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( "JA2" )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada executado antes de finalizar a tela da ³
//³grade de aulas. O nOpcA é passado como parametro        ³
//³informando se houve confirmacao ou cancelamento da tela.³
//³Pode-se utilizar a variavel nOpc para verificar qual    ³
//³rotina foi executada. Inclusao, Alteracao, Exclusao, etc³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("AC180End")
	ExecBlock("AC180End", .F., .F., { nOpcA } )
Endif

// So vai eliminar os arquivos da JD2 se nao for validacao off-line.
// no modo off-line, os mesmos arquivos sao aproveitados pra gravacao.
if cValid <> STR0128	// Off-line
	FErase(cArqJD2+GetDBExtension())
	FErase(cIndJD21+OrdBagExt())
	FErase(cIndJD22+OrdBagExt())
	FErase(cIndJD23+OrdBagExt())
endif

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC180Grav ³ Autor ³Robson / Marco Aurelio ³ Data ³ 18/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava a grade de aulas.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC180Grav(ExpN1)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Opcao do aRotina                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAESP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC180Grava()
Local bCampo	:= {|nCpo| Field(nCpo)}
Local nA		:= 0
Local nB		:= 0
Local nC		:= 0
Local nD        := 0
Local nInd		:= 0
Local cDiaSem	:= ""  	
Local cEscDia	:= ""  			// Informa se a disciplina permite escolha de dia para cursar.
Local cHabili	:=  M->JBK_HABILI	// Recebe o valor de Habilitacao	
Local cQuery 	:= ""
Local cTexto	:= ""
Local lCurPool	:= Posicione("JAH", 1, xFilial("JAH")+M->JBK_CODCUR, "JAH_TIPO") == "006" // verifica se o curso é do tipo pool para alterar a validacao
Local cVersao	:= ""      
Local lJARVer	:= JAR->( FieldPos( "JAR_VERSAO" ) ) > 0    

JA5->(DbSetOrder(1))

Begin Transaction
If nOpc == 5
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ponto de entrada para verificar as movimentacoes de professores e consequentemente³
	//³a geracao das tabelas JDN e JDO responsaveis pela integracao com a folha          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if ExistBlock("AC180GDE")
		lRet := ExecBlock("AC180GDE", .F., .F.)
	endif
	
	// Exclui os registros referentes aa grade.
	// Nao estao sendo tratados os controles de vagas do JBO e JAR, pois parte-se do principio que
	// nao resta mais nenhum aluno matriculado no momento da exclusao da grade.
	
	ProcRegua( 4 )
	
	IncProc( STR0073 )	//"Excluindo datas específicas de aula..."
	
	JD2->( dbSetOrder(1) )
	While JD2->( dbSeek(xFilial("JD2")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA) )
		JD2->( RecLock("JD2", .F.) )
		JD2->( dbDelete() )
		JD2->( MsUnlock() )
	End
	
	IncProc( STR0074 )	//"Excluindo controles de vagas..."
	
	JCE->( dbSetOrder(1) )
	While JCE->( dbSeek(xFilial("JCE")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA) )
		JCE->( RecLock("JCE", .F.) )
		JCE->( dbDelete() )
		JCE->( MsUnlock() )
	End
	
	IncProc( STR0075 )	//"Excluindo itens da grade..."
	
	JBL->( dbSetOrder(1) )
	While JBL->( dbSeek(xFilial("JBL")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA) )
		JBL->( RecLock("JBL", .F.) )
		JBL->( dbDelete() )
		JBL->( MsUnlock() )
	End
	
	IncProc( STR0076 )	//"Excluindo cabeçalho da grade..."
	
	JBK->( dbSetOrder(1) )
	While JBK->( dbSeek(xFilial("JBK")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA) )
		JBK->( RecLock("JBK", .F.) )
		JBK->( dbDelete() )
		JBK->( MsUnlock() )
		
		SetOutCur( M->JBK_CODCUR, M->JBK_PERLET, M->JBK_HABILI, M->JBK_TURMA,, .T. )
	End
	
Else
	
	ProcRegua( len( aFolderOK ) + if( nOpc == 4, 3, 1 ) )
	
	IncProc( STR0092 )	//"Efetuando gravação da grade..."
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inclui,altera ou duplica o cabecalho da grade de aulas JBK(Header Grade   ³
	//³ de Aulas).                                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JBK")	// Header Grade de Aulas
	JBK->( dbSetOrder(1) )		// Curso + Periodo Letivo + Turma
	If JBK->( dbSeek(xFilial("JBK")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA) )
		JBK->( RecLock("JBK", .F.) )
	Else
		JBK->( RecLock("JBK", .T.) )
	EndIf
	
	For nA := 1 To JBK->( FCount() )
		If "FILIAL" $ Field(nA)
			JBK->( FieldPut(nA, xFilial("JBK")) )
		Else
			JBK->( FieldPut(nA, M->&(Eval(bCampo, nA))) )
		EndIf
	Next nA
	// desbloqueia a grade caso esteja bloqueada por conflito
	JBK->JBK_ATIVO := if( M->JBK_ATIVO$"135", "1", "2" )
	JBK->( msUnlock() )
	
	SetOutCur( M->JBK_CODCUR, M->JBK_PERLET, M->JBK_HABILI, M->JBK_TURMA, if( M->JBK_ATIVO$"135", "1", "2" ) )
	
	JBO->(dbSetOrder(1))
	JBO->(dbSeek(xFilial("JBO")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA))
	JCE->(dbSetOrder(1))
	JAR->(dbSetOrder(1))
	JD2->(dbSetOrder(3))
	JBL->(dbSetOrder(3))	// Curso + Periodo Letivo + Turma + Dia da Semana + Item
	
	For nInd:=1 To Len(aFolderOK)
		
		IncProc( STR0092 )	//"Efetuando gravação da grade..."
		
		aCols 	:= aClone(&(aFolderOK[nInd][1]))
		cDiaSem := aFolderOK[nInd][3]
		
		For nB := 1 To Len(aCols)
			
			if !Empty( GDFieldGet("JBL_CODHOR", nB) )
				
				If JBL->( dbSeek(xFilial("JBL")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA+cDiaSem+GDFieldGet("JBL_ITEM", nB)) )
					JBL->( RecLock("JBL", .F.) )
				Else
					JBL->( RecLock("JBL", .T.) )
				EndIf
				
				If !GDDeleted(nB)
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Grava campos chaves ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					JBL->JBL_FILIAL := xFilial("JBL")
					JBL->JBL_CODCUR := M->JBK_CODCUR
					JBL->JBL_PERLET := M->JBK_PERLET
					JBL->JBL_HABILI := M->JBK_HABILI
					JBL->JBL_TURMA  := M->JBK_TURMA
					JBL->JBL_DIASEM := cDiaSem
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄX¿
					//³Caso seja um curso do tipo pool e a disciplina nao estiver na grade de aulas³
					//³grava a disciplina na JAS e na JAY do curso padrão envolvido                ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄXÙ
					if lCurPool
						JAS->( dbSetOrder(2) ) //JAS_FILIAL+JAS_CODCUR+JAS_PERLET+JAS_HABILI+JAS_CODDIS
						if JAS->( !dbSeek(xFilial()+JBL->JBL_CODCUR+JBL->JBL_PERLET+JBL->JBL_HABILI+GDFieldGet("JBL_CODDIS", nB)) )

							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Query para obter o maior item da JAS³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

    						cQuery := " SELECT MAX(JAS_ITEM) ITEM"
							cQuery += "   FROM "+RetSqlName("JAS")+" JAS " 
							cQuery += "  WHERE JAS_FILIAL = '"+xFilial("JAS")+"' " 
							cQuery += "    AND JAS_CODCUR = '"+JBL->JBL_CODCUR+"' "
							cQuery += "    AND JAS_PERLET = '"+JBL->JBL_PERLET+"' "
							cQuery += "    AND JAS_HABILI = '"+JBL->JBL_HABILI+"' "
							cQuery += "    AND JAS.D_E_L_E_T_ = ' ' "
							    						
    						cQuery := ChangeQuery( cQuery )
							dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TRZ", .F., .F. )
    						
    						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Grava a nova disciplina na grade curricular do curso vigente³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    						RecLock("JAS",.T.)
    						JAS->JAS_FILIAL := xFilial("JAS")
    						JAS->JAS_CODCUR := JBL->JBL_CODCUR
   							JAS->JAS_PERLET := JBL->JBL_PERLET
							JAS->JAS_HABILI := JBL->JBL_HABILI
							JAS->JAS_ITEM	:= StrZero(Val(TRZ->ITEM)+1,2)
							JAS->JAS_CODDIS := GDFieldGet("JBL_CODDIS", nB)
							JAS->JAS_CARGA	:= Posicione("JAE", 1, xFilial("JAE")+GDFieldGet("JBL_CODDIS", nB), "JAE_CARGA")
							JAS->JAS_FRQMIN := CriaVar("JAS_FRQMIN")
							JAS->JAS_TIPO	:= "2"
							JAS->JAS_TIPNOT := CriaVar("JAS_TIPNOT")
							JAS->JAS_ESCDIA := "1"
							JAS->JAS_QAULAS := CriaVar("JAS_QAULAS")
                            
                            // gravacao para os campos combo
                            cTexto := MSMM(JAE->JAE_MEMO1,,,,3)
							MSMM(,TamSx3("JAS_MEMO1")[1],,cTexto,1,,,"JAS","JAS_MEMO1")
							
							cTexto := MSMM(JAE->JAE_MEMO2,,,,3)
							MSMM(,TamSx3("JAS_MEMO2")[1],,cTexto,1,,,"JAS","JAS_MEMO3")

    						JAS->( MsUnlock() )
    						
    						// fecha o trb utilizado na query
    						TRZ->( dbCloseArea() )
                            					
    						JAH->( dbSetOrder(1) )
	    					JAH->( dbSeek(xFilial("JAH")+JAS->JAS_CODCUR) )
    						
    						cVersao := if(!lJARVer, JAH->JAH_VERSAO, Posicione("JAR", 1, xFilial("JAR")+JAS->JAS_CODCUR+JAS->JAS_PERLET+JAS->JAS_HABILI, "JAR_VERSAO"))
    						
    						JAY->( dbSetOrder(1) )
    						if JAY->( !dbSeek(xFilial("JAY")+JAH->JAH_CURSO+cVersao+JAS->JAS_PERLET+JAS->JAS_HABILI+JAS->JAS_CODDIS) )

								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Query para obter o maior item da JAY³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		   						cQuery := " SELECT MAX(JAY_ITEM) ITEM"
								cQuery += "   FROM "+RetSqlName("JAY")+" JAY " 
								cQuery += "  WHERE JAY_FILIAL = '"+xFilial("JAY")+"' " 
								cQuery += "    AND JAY_CURSO  = '"+JAH->JAH_CURSO+"' "
								cQuery += "    AND JAY_VERSAO = '"+cVersao+"' "
								cQuery += "    AND JAY_PERLET = '"+JAS->JAS_PERLET+"' "
								cQuery += "    AND JAY_HABILI = '"+JAS->JAS_HABILI+"' "
								cQuery += "    AND JAY.D_E_L_E_T_ = ' ' "

	    						cQuery := ChangeQuery( cQuery )
								dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TRZ", .F., .F. )

	    						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Grava a nova disciplina na grade curricular do curso padrao ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    						RecLock("JAY",.T.)
	    						JAY->JAY_FILIAL := xFilial("JAY")
								JAY->JAY_CURSO	:= JAH->JAH_CURSO
								JAY->JAY_VERSAO	:= cVersao 
								JAY->JAY_ITEM	:= StrZero(Val(TRZ->ITEM)+1,2)
								JAY->JAY_PERLET	:= JAS->JAS_PERLET
								JAY->JAY_CODDIS	:= JAS->JAS_CODDIS
								JAY->JAY_CARGA	:= JAS->JAS_CARGA
								JAY->JAY_TIPO	:= JAS->JAS_TIPO
								JAY->JAY_FRQMIN	:= JAS->JAS_FRQMIN
								JAY->JAY_QTDFAT	:= JAS->JAS_QTDFAT
								JAY->JAY_VALOR	:= JAS->JAS_VALOR
								JAY->JAY_CONSDP	:= CriaVar("JAY_CONSDP")
								JAY->JAY_STATUS	:= "1"
								JAY->JAY_HABILI := JAS->JAS_HABILI
								JAY->JAY_ITEJAW := Posicione("JAW", 1, xFilial("JAW")+JAY->JAY_CURSO+JAY->JAY_VERSAO+JAY->JAY_PERLET+JAY->JAY_HABILI, "JAW_ITEM")
							    
								cTexto := MSMM(JAE->JAE_MEMO1,,,,3)
								MSMM(,TamSx3("JAY_MEMO1")[1],,cTexto,1,,,"JAY","JAY_MEMO1")
								
								cTexto := MSMM(JAE->JAE_MEMO3,,,,3)
 								MSMM(,TamSx3("JAY_MEMO2")[1],,cTexto,1,,,"JAY","JAY_MEMO2")
	
	    						TRZ->( dbCloseArea() )
	    						
	    						JAY->( MsUnlock() )
							endif
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Atualiza a carga horaria do curso vigente  ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							RecLock("JAH",.f.)
							JAH->JAH_CARGA := JAH->JAH_CARGA + JAS->JAS_CARGA	
							JAH->( msUnlock() )

							JAW->( dbSetOrder(1) )
                            JAW->( dbSeek(xFilial("JAW")+JAY->JAY_CURSO+JAY->JAY_VERSAO+JAY->JAY_PERLET+JAY->JAY_HABILI) )

							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Atualiza a carga horaria do periodo letivo do curso padrao³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                            
                            RecLock("JAW",.F.)
                            JAW->JAW_CARGA := JAW->JAW_CARGA + JAY->JAY_CARGA
                            JAW->( msUnlock() )
                            
                            JAF->( dbSetOrder() )
                            JAF->( dbSeek(xFilial("JAF")+JAW->JAW_CURSO+JAW->JAW_VERSAO) )
                            
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Atualiza a carga horaria do curso padrao³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							Reclock("JAF",.F.)
							JAF->JAF_CARGA := JAF->JAF_CARGA + JAY->JAY_CARGA
							JAF->( msUnlock() )        
					    endif
					endif
					
					For nC := 1 To Len(aHeader)
						If aHeader[nC][10] != "V"   
					
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Condicao adicionada para tratamento de nao inicializacao do campo JBL_HABILI³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
							If aHeader[nC][2] == "JBL_HABILI" .And. Empty(aCols[nB][nC])   
						    	aCols[nB][nC] := cHabili
						    endif 
						       
							JBL->( FieldPut(FieldPos(aHeader[nC][2]), aCols[nB][nC]) )
						EndIf
					Next nC
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Grava JD2( Tab de dias especificos de aulas ) com dados do TRB  ³
					//³ Ordem: Curso+Periodo+Turma+Dia da Semana+Local+Predio+Andar+Sala³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					TRB->( dbSetOrder(3) )
					JD2->( dbSetOrder(1) )
					If TRB->( dbSeek( M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + M->JBK_TURMA + cDiaSem + GDFieldGet("JBL_ITEM",nB) ) )
						
						While TRB->(JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_DIASEM+ITEMGRADE) ==;
							M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA+cDiaSem+GDFieldGet("JBL_ITEM",nB)
							
							If TRB->JD2_HORA1 == GDFieldGet("JBL_HORA1", nB) .and. TRB->JD2_HORA2 == GDFieldGet("JBL_HORA2", nB)
								JD2->(dbSeek( xFilial("JD2")+TRB->(JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_DIASEM+ITEMGRADE+DTOS(JD2_DATA)) ))
								If TRB->EXCLUIR == "1" .and. JD2->(Found())
									JD2->( RecLock("JD2",.F. ))
									JD2->(dbDelete())
									JD2->(MsUnLock()) 
								ElseIf TRB->EXCLUIR == "2"     
									JD2->( RecLock("JD2", !JD2->(Found())  ))
/*									
									JD2->JD2_FILIAL := xFilial("JD2")
									JD2->JD2_CODCUR := TRB->JD2_CODCUR
									JD2->JD2_PERLET := TRB->JD2_PERLET
									JD2->JD2_HABILI := TRB->JD2_HABILI
									JD2->JD2_TURMA  := TRB->JD2_TURMA
									JD2->JD2_DIASEM := TRB->JD2_DIASEM
									JD2->JD2_CODDIS := TRB->JD2_CODDIS
									JD2->JD2_CODLOC := TRB->JD2_CODLOC
									JD2->JD2_CODPRE := TRB->JD2_CODPRE 
									JD2->JD2_ANDAR  := TRB->JD2_ANDAR 
									JD2->JD2_CODSAL := GDFieldGet("JBL_CODSAL", nB)
									JD2->JD2_DATA   := TRB->JD2_DATA
									JD2->JD2_HORA1  := TRB->JD2_HORA1
									JD2->JD2_HORA2  := TRB->JD2_HORA2
									JD2->JD2_ITEM   := TRB->ITEMGRADE   
									
*/
									For nD := 1 To JD2->( FCount() )
										If "JD2_FILIAL" $ JD2->(Field(nD))
											JD2->( FieldPut(nD, xFilial("JD2")) )
										ElseIf "JD2_CODSAL" $ JD2->(Field(nD))
											JD2->JD2_CODSAL := GDFieldGet("JBL_CODSAL", nB)	
										ElseIf "JD2_ITEM" $ JD2->(Field(nD))
											JD2->JD2_ITEM   := TRB->ITEMGRADE     
										ElseIf "JD2_MATPRF" $ JD2->(Field(nD))
											JD2->JD2_MATPRF   := JBL->JBL_MATPRF 
										ElseIf "JD2_SUBTUR" $ JD2->(Field(nD))
											JD2->JD2_SUBTUR   := JBL->JBL_SUBTUR 
										Else
											JD2->( FieldPut(nD, TRB->&(Eval(bCampo, nD))) )
										EndIf
									Next nD
									JD2->(MsUnLock())
								EndIf
								
							EndIf
							TRB->(dbSkip())
						End
					EndIf
				Else
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Deleta tabela JD2( Datas especificas de aulas )³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					JD2->( DBSetOrder(1) )
					If JD2->( dbSeek( xFilial("JD2") + JBL->(JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_DIASEM+JBL_ITEM)))
						
						While JD2->(JD2_FILIAL+JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_DIASEM+JD2_ITEM) == JBL->(xFilial("JD2")+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_DIASEM+JBL_ITEM)
							
							If JD2->JD2_HORA1 == JBL->JBL_HORA1 .and. JD2->JD2_HORA2 == JBL->JBL_HORA2
								JD2->( RecLock("JD2", .F.) )
								JD2->( dbDelete() )
								JD2->( MsUnlock() )
							EndIf
							
							JD2->( dbSkip() )
						End
					EndIf
					
					JBL->( dbDelete() )
					
				EndIf
				
				JBL->( MsUnLock() )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Fazer a gravacao do código do professor, no header de apontamento por atividade,³
				//³caso haja necessidade.                                                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbselectarea("JD9")
				dbsetorder(1)
				
				if JD9->( dbseek( xFilial("JBL")+JBL->JBL_CODCUR+JBL->JBL_PERLET+JBL->JBL_HABILI+JBL->JBL_TURMA+JBL->JBL_CODDIS ) )
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³navegar pelas avaliacoes da JD9³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					While ! JD9->( Eof() ) .AND. JD9->(JD9_FILIAL+JD9_CODCUR+JD9_PERLET+JD9_HABILI+JD9_TURMA+JD9_CODDIS) == JBL->(JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_CODDIS)
						if JD9->JD9_MATPRF <> JBL->JBL_MATPRF // ha necessidade de alteracao
							if Reclock("JD9", .F. )
								JD9->JD9_MATPRF := JBL->JBL_MATPRF
								JD9->( MsUnlock() )
							endif
						endif
						JD9->( dbskip() )
					End
				endif
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³final da verificacao³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("JAS") // Cadastro de Periodo Letivo X Disciplinas
				dbSetOrder(2)   	// Curso + Periodo Letivo + Item
				If JAS->( !dbSeek( xFilial("JAS") + JBL->JBL_CODCUR+JBL->JBL_PERLET+JBL->JBL_HABILI+JBL->JBL_CODDIS) )

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se a disciplina é equivalente.                                                     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					JC8->(dbSetOrder(1))
					JC8->(dbSeek(xFilial("JC8") + JBL->JBL_CODDIS))

					While JC8->(!Eof())
						If JAS->(dbSeek( xFilial("JAS") + JBL->JBL_CODCUR+JBL->JBL_PERLET+JBL->JBL_HABILI + JC8->JC8_DISC2 ) )
							cEscDia := JAS->JAS_ESCDIA
							Exit
						EndIf
						JC8->(dbSkip())
					EndDo

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se a disciplina é equivalente.                                                     ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					JC8->(dbSetOrder(2))
					JC8->(dbSeek(xFilial("JC8") + JBL->JBL_CODDIS))

					While JC8->(!Eof())
						If JAS->(dbSeek( xFilial("JAS") + JBL->JBL_CODCUR+JBL->JBL_PERLET+JBL->JBL_HABILI + JC8->JC8_DISC1 ) )
							cEscDia := JAS->JAS_ESCDIA
							Exit
						EndIf
						JC8->(dbSkip())
					EndDo
				Else
					cEscDia := JAS->JAS_ESCDIA
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se nao existir registro no JCE, cria ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				JCE->( dbSetOrder(1) )
				if JCE->( !dbSeek( xFilial("JCE") + JBL->JBL_CODCUR + JBL->JBL_PERLET + JBL->JBL_HABILI + JBL->JBL_TURMA + JBL->JBL_CODDIS + JBL->JBL_CODLOC + JBL->JBL_CODPRE + JBL->JBL_ANDAR + JBL->JBL_CODSAL + if( cEscDia == "1", JBL->JBL_DIASEM + JBL->JBL_HORA1 + JBL->JBL_HORA2, "" ) ) )
					RecLock("JCE", .T.)
					JCE->JCE_FILIAL	:= xFilial("JCE")
					JCE->JCE_CODCUR	:= JBL->JBL_CODCUR
					JCE->JCE_PERLET	:= JBL->JBL_PERLET
					JCE->JCE_HABILI	:= JBL->JBL_HABILI
					JCE->JCE_TURMA	:= JBL->JBL_TURMA
					JCE->JCE_DISCIP	:= JBL->JBL_CODDIS
					JCE->JCE_CODLOC	:= JBL->JBL_CODLOC
					JCE->JCE_CODPRE	:= JBL->JBL_CODPRE
					JCE->JCE_ANDAR	:= JBL->JBL_ANDAR
					JCE->JCE_CODSAL	:= JBL->JBL_CODSAL
					JCE->JCE_LIVRE	:= Posicione( "JA5", 1, xFilial("JA5")+JBL->JBL_CODLOC+JBL->JBL_CODPRE+JBL->JBL_ANDAR+JBL->JBL_CODSAL, "JA5_LUGAR" )
					JCE->JCE_OCUPAD	:= 0
					JCE->JCE_QTDRES	:= 0
					JCE->JCE_TRANSF	:= 0
					if cEscDia == "1"
						JCE->JCE_DIASEM	:= JBL->JBL_DIASEM
						JCE->JCE_HORA1	:= JBL->JBL_HORA1
						JCE->JCE_HORA2	:= JBL->JBL_HORA2
					endif
					JCE->( msUnlock() )
				endif
			endif
		Next nB
	Next Ind
EndIf

if nOpc == 4 //Alteracao
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza os dados dos alunos que estao matriculados no curso³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Ac180AtAlu()

endif

// Recalcula as vagas na JCE
ACM010Rec( M->JBK_CODCUR, M->JBK_PERLET, M->JBK_TURMA, M->JBK_HABILI )

End Transaction

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona uma tabela qualquer apos um dbCloseArea()³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( "JA2" )

if ExistBlock( "AC180Grv" )
	ExecBlock( "AC180Grv", .F., .F., { nOpc, M->JBK_CODCUR, M->JBK_PERLET, M->JBK_HABILI, M->JBK_TURMA } )
endif

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC180LOk  ³ Autor ³Rafael Rodrigues       ³ Data ³ 07/04/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Efetua validacoes ao mudar de linha na GetDados.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³AC180Manut                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC180LOk( lShowMsg, aConflit, cDiaSem )
Local lRet		:= .T.
Local lSeek
Local nRecTRB
Local dData1A
Local dData2A
Local dData1B
Local dData2B
Local cDiscip
Local cCodLoc
Local cCodPre
Local cAndar
Local cCodSal
Local cCodDis
Local cHora1
Local cHora2
Local cItem
Local cItem2
Local nPosTRB
Local cCodHor
Local dData1
Local dData2
Local i
Local lConfl
Local cChave
Local lOutrat
Local lEmpty
Local lTrChave
Local nLinha
Local nPosA
Local nPosC
Local lExisteGrade := .T.
Local lDtEsp
Local nDifCurVig := (TamSX3("JC7_CODCUR")[1] - 6)
Local nDifTurma  := (TamSX3("JC7_TURMA")[1] - 3)
Local nDifTotal  := nDifCurVig + nDifTurma
Local cSubTurma  := ""
Local lCurPool	 := Posicione("JAH", 1, xFilial("JAH")+M->JBK_CODCUR, "JAH_TIPO") == "006" // verifica se o curso é do tipo pool para alterar a validacao
Local lACConGrd   := ExistBlock("AC180ConGrd")
Local lRetConGrd   := .T.  // retorno do bloco "AC180ConGrd" 
Local lTemDispen   := .F.

aConflit := if( ValType(aConflit) <> "A", {}, aConflit )
lShowMsg := if( ValType(lShowMsg) <> "L", .T., lShowMsg )
cDiaSem  := if( ValType(cDiaSem)  <> "C", Str( If( oFolder:nOption == 7, 1, oFolder:nOption + 1 ), 1 ), cDiaSem )


if !GDDeleted()
	
	JBD->( dbSetOrder(2) )	//JBD_FILIAL+JBD_CODIGO+JBD_HORA1+JBD_HORA2
	if !Empty( GDFieldGet("JBL_CODHOR") )
		if JBD->( !dbSeek( xFilial("JBD")+GDFieldGet("JBL_CODHOR")+GDFieldGet("JBL_HORA1")+GDFieldGet("JBL_HORA2") ) )
			lRet := .F.
			Aviso( STR0041, STR0135, {"Ok"}) // Problema ###"O horario informado näo e valido."
		elseif !AC180VldHr()
			lRet := .F.
		endif
	endif
	
	if lRet
		dbSelectArea("JAS") // Cadastro de Periodo Letivo X Disciplinas
		dbSetOrder(2)   	// Curso + Periodo Letivo + Item
		If JAS->( !dbSeek(xFilial("JAS") + M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+alltrim(GDFieldGet("JBL_CODDIS"))))

			lExisteGrade := .F.

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se a disciplina é equivalente.                                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JC8->(dbSetOrder(1))
			JC8->(dbSeek(xFilial("JC8") + Alltrim(GDFieldGet("JBL_CODDIS"))))
		
			While JC8->(!Eof())
				If JAS->(dbSeek( xFilial("JAS") + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + JC8->JC8_DISC2 ) )
					lExisteGrade := .T.
					Exit
				EndIf
				JC8->(dbSkip())
			EndDo
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se a disciplina é equivalente.                                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JC8->(dbSetOrder(2))
			JC8->(dbSeek(xFilial("JC8") + Alltrim(GDFieldGet("JBL_CODDIS"))))
		
			While JC8->(!Eof())
				If JAS->(dbSeek( xFilial("JAS") + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + JC8->JC8_DISC1 ) )
					lExisteGrade := .T.
					Exit
				EndIf
				JC8->(dbSkip())
			EndDo
		EndIf

		//Caso não exista a disciplina na grade de aulas do Curso x Periodo Letivo, permanecer como deletada
		if !lExisteGrade .And. !Empty(M->JBK_TURNO)
			if !lCurPool  // caso o curso seja pool a disciplina que nao faca parte da grade curricular será incluida
				lRet := .F.
				Aviso( STR0041, STR0126, {"Ok"}) // Problema ### Disciplina não pertence a grade curricular do curso selecionado.
			endif
		elseif lAltLin .or. nOpc == 3
			
			JAR->( dbSetOrder(1) )
			JAR->( dbSeek( xFilial("JAR")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI ) )
			
			cCodLoc	:= GDFieldGet("JBL_CODLOC")
			cCodPre	:= GDFieldGet("JBL_CODPRE")
			cAndar	:= GDFieldGet("JBL_ANDAR")
			cCodSal	:= GDFieldGet("JBL_CODSAL")
			cCodDis	:= GDFieldGet("JBL_CODDIS")
			cHora1	:= GDFieldGet("JBL_HORA1")
			cHora2	:= GDFieldGet("JBL_HORA2")
			cItem	:= GDFieldGet("JBL_ITEM")
			dData1  := GDFieldGet("JBL_DATA1")
			dData2  := GDFieldGet("JBL_DATA2")
			dData1B := if( !Empty(GDFieldGet("JBL_DATA1")), GDFieldGet("JBL_DATA1"), JAR->JAR_DATA1 )
			dData2B := if( !Empty(GDFieldGet("JBL_DATA2")), GDFieldGet("JBL_DATA2"), JAR->JAR_DATA2 )
			lEmpty  := Empty( GDFieldGet("JBL_CODHOR") ) .And. Len(aCols) == 1
			
			If lSubTurma
				cSubTurma := GDFieldGet("JBL_SUBTUR")
			EndIf
			
			if Empty( GDFieldGet("JBL_CODHOR") ) .And. !lEmpty
				lRet := .F.
				if lShowMsg
					Help("",1,"ACAA180_14")	// O campo codigo do horario nao foi informado
				endif
			elseif Empty( GDFieldGet("JBL_CODDIS") )  .And. !lEmpty
				lRet := .F.
				if lShowMsg
					Help("",1,"ACAA180_12")	// O campo disciplina nao foi informado
				endif
			elseif Empty( GDFieldGet("JBL_DATA1") ) <> Empty( GDFieldGet("JBL_DATA2") )
				lRet := .F.
				if lShowMsg
					Aviso(STR0041, STR0097, {"Ok"})	//"Problema"###"As datas de início e fim devem ser informadas conjuntamente."
				endif
			elseIf !lEmpty
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³So valida conflito para cursos regulares.                     ³
				//³Cursos de DP e Tutoria so serao conflitados na grade do aluno.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
				cTpCurso := Posicione("JAH",1,xFilial("JAH")+M->JBK_CODCUR, "JAH_TIPO")
				if cTpCurso == "001"// 001 = Regular
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³So verifica conflitos de datas se esta linha nao contiver datas especificas de aulas.                  ³
					//³Se houver datas especificas para esta linha, a consistencia ja foi feita na tela das datas especificas.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					
					TRB->( dbSetOrder(2) )
					lDtEsp := TRB->( dbSeek( "2"+cDiaSem+cItem ) )
					If !lDtEsp .and. ( GDFieldPos("JBL_MODALI") == 0 .or. GDFieldGet("JBL_MODALI")$"  /01" )
						for i := 1 to len( aCols )
							if i <> n
								// se uma das disciplinas nao for presencial, nao verifica conflito
								if !GDDeleted(i) .and. GDFieldGet("JBL_CODDIS") <> GDFieldGet("JBL_CODDIS",i) .and. !AC060NPres( M->JBK_CODCUR, M->JBK_CODCUR, GDFieldGet("JBL_CODDIS",i), GDFieldGet("JBL_CODDIS"), .T. ) .and. AC180Obrig( GDFieldGet("JBL_CODDIS",i) ) .and. AC180Obrig( GDFieldGet("JBL_CODDIS") ) .and. ( nOpc == 3 .or. JBL->(FieldPos("JBL_MODALI")) == 0 .or. ( GDFieldPos("JBL_MODALI") > 0 .and. GdFieldGet("JBL_MODALI") $ "  /01" ) .and. ( GDFieldPos("JBL_MODALI") > 0 .and. GdFieldGet("JBL_MODALI",i) $ "  /01" )  )
									
									dData1A := if( !Empty( GDFieldGet("JBL_DATA1",i) ), GDFieldGet("JBL_DATA1",i), JAR->JAR_DATA1 )
									dData2A := if( !Empty( GDFieldGet("JBL_DATA1",i) ), GDFieldGet("JBL_DATA2",i), JAR->JAR_DATA2 )
									
									if ACConflit( cHora1, cHora2, GDFieldGet("JBL_HORA1", i), GDFieldGet("JBL_HORA2", i),,, dData1B, dData2B, dData1A, dData2A ) .and. (!lSubTurma .or. cSubTurma == GDFieldGet("JBL_SUBTUR", i) .or. Empty(cSubTurma) .or. Empty(GDFieldGet("JBL_SUBTUR", i)) )
										cItem2	:= GDFieldGet("JBL_ITEM",i)
										TRB->( dbSetOrder(3) )
										lConfl := TRB->( !dbSeek( M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA+cDiaSem+cItem2 ) )
										while TRB->( !eof() ) .and. TRB->JD2_CODCUR+TRB->JD2_PERLET+TRB->JD2_HABILI+TRB->JD2_TURMA+TRB->JD2_DIASEM+TRB->ITEMGRADE == M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA+cDiaSem+cItem2
											if TRB->EXCLUIR <> "1" .and. ACConflit( cHora1, cHora2, TRB->JD2_HORA1, TRB->JD2_HORA2,,, dData1B, dData2B, TRB->JD2_DATA, TRB->JD2_DATA )
												lConfl := .T.
												cItem := cItem2
												exit
											endif
											TRB->( dbSkip() )
										end
										
										if lConfl
											lRet := .F.
											if lShowMsg
												Aviso( STR0041, STR0094+GDFieldGet("JBL_ITEM",i)+STR0095, {"Ok"}, 2 )	//"Problema"###"Esta aula conflita com a aula "###" desta mesma grade."
											endif
											exit
										endif
									endif
								elseif !GDDeleted(i)  .AND. !AC060NPres( M->JBK_CODCUR, M->JBK_CODCUR, GDFieldGet("JBL_CODDIS",i), GDFieldGet("JBL_CODDIS"), .T. )
									if cHora1+cHora2 == GDFieldGet("JBL_HORA1",i)+GDFieldGet("JBL_HORA2",i)
										if dtos( dData1 )+dtos( dData2 ) == dtos( GDFieldGet("JBL_DATA1",i) )+dtos( GDFieldGet("JBL_DATA2",i) )
											if cCodLoc+cCodPre+cAndar+cCodSal == GDFieldGet("JBL_CODLOC",i)+GDFieldGet("JBL_CODPRE",i)+GDFieldGet("JBL_ANDAR",i)+GDFieldGet("JBL_CODSAL",i)
												If !lSubTurma .Or. Empty(cSubTurma) .or. ( lSubTurma .And. (GDFieldGet("JBL_SUBTUR",i) == cSubTurma .or. Empty(GDFieldGet("JBL_SUBTUR",i))))
													if lShowMsg
														Aviso( STR0041, STR0120+GDFieldGet("JBL_ITEM",i)+STR0095, {"Ok"}, 2 ) 	//"Esta aula esta identica a aula "###" desta mesma grade"
													endif
													lRet := .F.  
													Exit
												EndIf
											endif
										endif
									endif
									if lRet .and. ACConflit( cHora1, cHora2, GDFieldGet("JBL_HORA1",i), GDFieldGet("JBL_HORA2",i), cDiaSem, cDiaSem, dData1, dData2, GDFieldGet("JBL_DATA1",i), GDFieldGet("JBL_DATA2",i) ) .and. (!lSubTurma .or. cSubTurma == GDFieldGet("JBL_SUBTUR", i) .or. Empty(cSubTurma) .or. Empty(GDFieldGet("JBL_SUBTUR", i)) )
										if !AC180EscDi( cCodDis )
											if cCodLoc+cCodPre+cAndar+cCodSal <> GDFieldGet("JBL_CODLOC",i)+GDFieldGet("JBL_CODPRE",i)+GDFieldGet("JBL_ANDAR",i)+GDFieldGet("JBL_CODSAL",i)
												//-- Veriricacao se existe sub-turma
												//-- Permite que exista aulas de uma mesma materia, em um mesmo horario para salas e subturmas diferentes
												If !lSubTurma .Or. Empty(cSubTurma) .Or. ( lSubTurma .And. (GDFieldGet("JBL_SUBTUR",i) == cSubTurma .or. Empty(GDFieldGet("JBL_SUBTUR",i))))
													lRet := .F.
													if lShowMsg
														Aviso( STR0041, STR0121+GDFieldGet("JBL_ITEM",i)+STR0122+Chr(13)+Chr(10)+Chr(13)+Chr(10)+STR0123, {"Ok"}, 3)	//"Esta aula é realizada simutaneamente à aula "###" desta mesma grade, mas em salas de aula diferentes"###"Por não permitir Escolha de Dia, esta configuração não é permitida, pois obrigaria os alunos a assistirem duas aulas simultâneas em salas de aulas diferentes."
													endif
													Exit
												endif
											else
												lRet := .F.
												if lShowMsg
													Aviso( STR0041, STR0094+GDFieldGet("JBL_ITEM",i)+STR0095, {"Ok"}, 2 )	//"Problema"###"Esta aula conflita com a aula "###" desta mesma grade."
												endif   
												Exit
											endif
										endif
									endif
								endif
							endif
						next i
					endif
				endif
				
				if cValid == STR0127 .or. !lShowMsg		//"On-line" ou chamado em batch
					if lRet .and. nOpc == 4 .and. !lDtEsp .and. Posicione( "JAE", 1, xFilial("JAE")+cCodDis, "JAE_MODALI" ) == "01" .and. ( GDFieldPos("JBL_MODALI") == 0 .or. GDFieldGet("JBL_MODALI")$"  /01" )
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Analisa conflitos desta linha com as grades dos alunos.           ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						// order 1: _CONFL + DIASEM + HORA1 + HORA2 + DISCIP + NUMRA
						// order 2: _DIASEM + _ITEM + DISCIP + NUMRA
						// order 3: _ALTER + CODCUR + PERLET + TURMA + DISCIP + _DIASEM + _ITEM
						i := AC180Seek( 1, { "S", cDiaSem } )
						while i > 0
							
							if !lSubTurma .or. cSubTurma == aGrdB[i,19] .or. Empty(cSubTurma) .or. Empty(aGrdB[i,19])
								  
								nPosC := aScan( aGrdC, {|x| x[1] == aGrdB[i,1] .and. x[2] == cCodDis } )
								nPosA := aScan( aGrdA, {|x| x[1] == aGrdB[i,1]} )
								
								if ( aGrdB[i,6] <> cCodDis .or. aGrdB[i,8] <> cHora1 .or. aGrdB[i,9] <> cHora2 ) .and. !Empty( aGrdB[i,14]+aGrdB[i,15] ) .and. nPosC > 0 .and. !AC180EscDi( cCodDis )
									
									dData1A := if( !Empty( aGrdB[i,10] ), aGrdB[i,10], aGrdB[i,12] )
									dData2A := if( !Empty( aGrdB[i,11] ), aGrdB[i,11], aGrdB[i,13] )
									
									// Verifica conflito de horarios e datas
									if ACConflit( aGrdB[i,8], aGrdB[i,9], cHora1, cHora2,,, dData1A, dData2A, dData1B, dData2B )
										lSeek := .F.
										
										// Se a disciplina conflitante for DP/TUT/ADA, verifica se o horario foi dispensado da disciplina da grade.
										// Nesse caso, a DP/TUT/ADA esta substituindo no mesmo horario e entao não ha problema.
										if aGrdC[nPosC,3] <> "010"
											lSeek := AC180Seek( 1, { "N", aGrdB[i,15], aGrdB[i,8], aGrdB[i,9], cCodDis, aGrdB[i,1], cSubTurma } ) > 0
										endif
										
										if !lSeek
											aAdd( aConflit, { aGrdA[nPosA,2], aGrdB[i,1], cDiaSem, cHora1, cHora2, cCodDis, aGrdB[i,6] } )
										endif
									endif
								EndIf
								
								// Verifica as disciplinas do aluno que nao fazem parte desta grade de aulas
								// no caso de alunos regulares, as aulas regulares nao devem ser verificadas neste
								// trecho, pois estes dados estao sendo atualizados somente em memoria (aGrdB) e se
								// consultarmos a base, a JC7 estara com dados desatualizados. Esta verificacao ja
								// eh feita em outro ponto.
								if aGrdB[i,14] == cItem
									lOutrat  := aGrdA[nPosA,2] == "S"
									lTrChave := .F.
									cChave   := aGrdB[i,1] + Left( aGrdB[i,17], nPosDia )
									nLinha   := aScan( aCols, {|x| x[GDFieldPos("JBL_ITEM")] == cItem } )
									
									If cChave == aGrdB[i,1] + Replicate( 'z', nPosDia )
										cChave := aGrdB[i,1] + aGrdB[i,2] + aGrdB[i,3] + aGrdB[i,4] + aGrdB[i,5] + aGrdB[i,15]
										lTrChave := .T.
									Endif
									
									if lOutrat
										cQuery := "select distinct JC7_DISCIP, JC7_HORA1, JC7_HORA2, JAR_DATA1, JAR_DATA2, JBL_DATA1, JBL_DATA2 "
										cQuery += "  from "+RetSQLName("JC7")+" JC7, "
										cQuery += "       "+RetSQLName("JAR")+" JAR, "
										cQuery += "       "+RetSQLName("JBL")+" JBL "
										cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' "
										cQuery += "   and JAR_FILIAL = '"+xFilial("JAR")+"' "
										cQuery += "   and JBL_FILIAL = '"+xFilial("JBL")+"' "
										cQuery += "   and JC7_NUMRA  = '"+Subs( cChave, 01             , 15 )+"' "
										cQuery += "   and JC7_CODCUR = '"+Subs( cChave, 16             , TamSX3("JC7_CODCUR")[1] )+"' "
										cQuery += "   and JC7_PERLET = '"+Subs( cChave, 22 + nDifCurVig, 02 )+"' "
										cQuery += "   and JC7_HABILI = '"+Subs( cChave, 24 + nDifCurVig, 06 )+"' "
										cQuery += "   and JC7_TURMA  = '"+Subs( cChave, 30 + nDifCurVig, TamSX3("JC7_TURMA")[1]  )+"' "
										cQuery += "   and JC7_DIASEM = '"+Subs( cChave, 33 + nDifTotal , 01 )+"' "
										cQuery += "   and JC7_SITDIS in ('001','002','010') "
										cQuery += "   and JC7_SITUAC <> 'A' "
										cQuery += "   and JC7_OUTCUR = '' "
										cQuery += "   and JC7_DISCIP <> '"+aGrdB[i,6]+"' "
										if !lTrChave
											if lMSSQL
												cQuery += "   and JC7_OUTCUR + JC7_OUTPER + JC7_OUTHAB + JC7_OUTTUR <> '"+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA+"' "
											elseif lMySQL
												cQuery += "   and Concat( JC7_OUTCUR, JC7_OUTPER, JC7_OUTHAB, JC7_OUTTUR ) <> '"+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA+"' "
											else
												cQuery += "   and JC7_OUTCUR || JC7_OUTPER || JC7_OUTHAB || JC7_OUTTUR <> '"+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA+"' "
											endif
										endif
										cQuery += "   and JAR_CODCUR = JC7_CODCUR "
										cQuery += "   and JAR_PERLET = JC7_PERLET "
										cQuery += "   and JAR_HABILI = JC7_HABILI "
										cQuery += "   and JBL_CODCUR = JC7_CODCUR "
										cQuery += "   and JBL_PERLET = JC7_PERLET "
										cQuery += "   and JBL_HABILI = JC7_HABILI "
										cQuery += "   and JBL_TURMA  = JC7_TURMA "
										cQuery += "   and JBL_CODCUR = JAR_CODCUR "
										cQuery += "   and JBL_PERLET = JAR_PERLET "
										cQuery += "   and JBL_HABILI = JAR_HABILI "
										cQuery += "   and JBL_CODDIS = JC7_DISCIP "
										cQuery += "   and JBL_DIASEM = JC7_DIASEM "
										cQuery += "   and JBL_CODHOR = JC7_CODHOR "
										cQuery += "   and JBL_HORA1  = JC7_HORA1 "
										cQuery += "   and JBL_HORA2  = JC7_HORA2 "
										cQuery += "   and JBL_CODLOC = JC7_CODLOC "
										cQuery += "   and JBL_CODPRE = JC7_CODPRE "
										cQuery += "   and JBL_ANDAR  = JC7_ANDAR "
										cQuery += "   and JBL_CODSAL = JC7_CODSAL "
										cQuery += "   and JC7.D_E_L_E_T_ != '*' "
										cQuery += "   and JBL.D_E_L_E_T_ != '*' "
										cQuery += "   and JAR.D_E_L_E_T_ != '*' "
										
										cQuery += " union "
										
										cQuery += "select distinct JC7_DISCIP, JC7_HORA1, JC7_HORA2, JAR_DATA1, JAR_DATA2, JBL_DATA1, JBL_DATA2 "
										cQuery += "  from "+RetSQLName("JC7")+" JC7, "
										cQuery += "       "+RetSQLName("JAR")+" JAR, "
										cQuery += "       "+RetSQLName("JBL")+" JBL "
										cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' "
										cQuery += "   and JAR_FILIAL = '"+xFilial("JAR")+"' "
										cQuery += "   and JBL_FILIAL = '"+xFilial("JBL")+"' "
										cQuery += "   and JC7_NUMRA  = '"+Subs( cChave, 01             , 15 )+"' "
										cQuery += "   and JC7_CODCUR = '"+Subs( cChave, 16             , TamSX3("JC7_CODCUR")[1] )+"' "
										cQuery += "   and JC7_PERLET = '"+Subs( cChave, 22 + nDifCurVig, 02 )+"' "
										cQuery += "   and JC7_HABILI = '"+Subs( cChave, 24 + nDifCurVig, 06 )+"' "
										cQuery += "   and JC7_TURMA  = '"+Subs( cChave, 30 + nDifCurVig, TamSX3("JC7_TURMA")[1] )+"' "
										cQuery += "   and JC7_DIASEM = '"+Subs( cChave, 33 + nDifTotal , 01 )+"' "
										cQuery += "   and JC7_SITDIS in ('001','002','010') "
										cQuery += "   and JC7_SITUAC <> 'A' "
										cQuery += "   and JC7_DISCIP <> '"+aGrdB[i,6]+"' "
										if !lTrChave
											if lMSSQL
												cQuery += "   and JC7_OUTCUR + JC7_OUTPER + JC7_OUTHAB + JC7_OUTTUR <> '"+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA+"' "
											elseif lMySQL
												cQuery += "   and Concat( JC7_OUTCUR, JC7_OUTPER, JC7_OUTHAB, JC7_OUTTUR ) <> '"+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA+"' "
											else
												cQuery += "   and JC7_OUTCUR || JC7_OUTPER || JC7_OUTHAB || JC7_OUTTUR <> '"+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA+"' "
											endif
										endif
										cQuery += "   and JAR_CODCUR = JC7_OUTCUR "
										cQuery += "   and JAR_PERLET = JC7_OUTPER "
										cQuery += "   and JAR_HABILI = JC7_OUTHAB "
										cQuery += "   and JBL_CODCUR = JC7_OUTCUR "
										cQuery += "   and JBL_PERLET = JC7_OUTPER "
										cQuery += "   and JBL_HABILI = JC7_OUTHAB "
										cQuery += "   and JBL_TURMA  = JC7_OUTTUR "
										cQuery += "   and JBL_CODCUR = JAR_CODCUR "
										cQuery += "   and JBL_PERLET = JAR_PERLET "
										cQuery += "   and JBL_HABILI = JAR_HABILI "
										cQuery += "   and JBL_CODDIS = JC7_DISCIP "
										cQuery += "   and JBL_DIASEM = JC7_DIASEM "
										cQuery += "   and JBL_CODHOR = JC7_CODHOR "
										cQuery += "   and JBL_HORA1  = JC7_HORA1 "
										cQuery += "   and JBL_HORA2  = JC7_HORA2 "
										cQuery += "   and JBL_CODLOC = JC7_CODLOC "
										cQuery += "   and JBL_CODPRE = JC7_CODPRE "
										cQuery += "   and JBL_ANDAR  = JC7_ANDAR "
										cQuery += "   and JBL_CODSAL = JC7_CODSAL "
										cQuery += "   and JC7.D_E_L_E_T_ != '*' "
										cQuery += "   and JBL.D_E_L_E_T_ != '*' "
										cQuery += "   and JAR.D_E_L_E_T_ != '*' "
									else
										cQuery := "select distinct JC7_DISCIP, JC7_HORA1, JC7_HORA2, JAR_DATA1, JAR_DATA2, JBL_DATA1, JBL_DATA2 "
										cQuery += "  from "+RetSQLName("JC7")+" JC7, "
										cQuery += "       "+RetSQLName("JAR")+" JAR, "
										cQuery += "       "+RetSQLName("JBL")+" JBL "
										cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' "
										cQuery += "   and JAR_FILIAL = '"+xFilial("JAR")+"' "
										cQuery += "   and JBL_FILIAL = '"+xFilial("JBL")+"' "
										cQuery += "   and JC7_NUMRA  = '"+Subs( cChave, 01             , 15 )+"' "
										cQuery += "   and JC7_CODCUR = '"+Subs( cChave, 16             , TamSX3("JC7_CODCUR")[1] )+"' "
										cQuery += "   and JC7_PERLET = '"+Subs( cChave, 22 + nDifCurVig, 02 )+"' "
										cQuery += "   and JC7_HABILI = '"+Subs( cChave, 24 + nDifCurVig, 06 )+"' "
										cQuery += "   and JC7_TURMA  = '"+Subs( cChave, 30 + nDifCurVig, TamSX3("JC7_TURMA")[1] )+"' "
										cQuery += "   and JC7_DIASEM = '"+Subs( cChave, 33 + nDifTotal , 01 )+"' "
										cQuery += "   and JC7_SITDIS in ('001','002','010') "
										cQuery += "   and JC7_SITUAC <> 'A' "
										cQuery += "   and JC7_OUTCUR <> ' ' "
										cQuery += "   and JC7_DISCIP <> '"+aGrdB[i,6]+"' "
										cQuery += "   and JAR_CODCUR = JC7_OUTCUR "
										cQuery += "   and JAR_PERLET = JC7_OUTPER "
										cQuery += "   and JAR_HABILI = JC7_OUTHAB "
										cQuery += "   and JBL_CODCUR = JC7_OUTCUR "
										cQuery += "   and JBL_PERLET = JC7_OUTPER "
										cQuery += "   and JBL_HABILI = JC7_OUTHAB "
										cQuery += "   and JBL_TURMA  = JC7_OUTTUR "
										cQuery += "   and JBL_CODCUR = JAR_CODCUR "
										cQuery += "   and JBL_PERLET = JAR_PERLET "
										cQuery += "   and JBL_HABILI = JAR_HABILI "
										cQuery += "   and JBL_CODDIS = JC7_DISCIP "
										cQuery += "   and JBL_DIASEM = JC7_DIASEM "
										cQuery += "   and JBL_CODHOR = JC7_CODHOR "
										cQuery += "   and JBL_HORA1  = JC7_HORA1 "
										cQuery += "   and JBL_HORA2  = JC7_HORA2 "
										cQuery += "   and JBL_CODLOC = JC7_CODLOC "
										cQuery += "   and JBL_CODPRE = JC7_CODPRE "
										cQuery += "   and JBL_ANDAR  = JC7_ANDAR "
										cQuery += "   and JBL_CODSAL = JC7_CODSAL "
										cQuery += "   and JC7.D_E_L_E_T_ != '*' "
										cQuery += "   and JBL.D_E_L_E_T_ != '*' "
										cQuery += "   and JAR.D_E_L_E_T_ != '*' "
									endif
									
									cQuery := ChangeQuery( cQuery )
									dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .T.)
									TCSetField("QRY","JAR_DATA1","D")
									TCSetField("QRY","JAR_DATA2","D")
									TCSetField("QRY","JBL_DATA1","D")
									TCSetField("QRY","JBL_DATA2","D")
									
									while QRY->( !eof() )
										
										//Verifica se a disciplina estah dispensada para o aluno. Caso esteja nao precisa verificar conflito para esse aluno nessa disciplina
										dbSelectArea("JCO")
										JCO->( dbSetOrder(1) ) //JCO_FILIAL+JCO_NUMRA+JCO_CODCUR+JCO_PERLET+JCO_HABILI+JCO_DISCIP
										lTemDispen := JCO->( dbseek(xFilial("JCO")+aGrdB[i,1]+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+aGrdB[i,6]) )
										
										if !lTemDispen
											if ACConflit( QRY->JC7_HORA1, QRY->JC7_HORA2, aGrdB[i,8], aGrdB[i,9], cDiaSem, cDiaSem, if( !empty(QRY->JBL_DATA1), QRY->JBL_DATA1, QRY->JAR_DATA1 ), if( !empty(QRY->JBL_DATA2), QRY->JBL_DATA2, QRY->JAR_DATA2 ), if( !empty(aGrdB[i,10]), aGrdB[i,10], aGrdB[i,12] ), if( !empty(aGrdB[i,11]), aGrdB[i,11], aGrdB[i,13] ) ) .and. (!lSubTurma .or. cSubTurma == aGrdB[i,19] .or. Empty(cSubTurma) .or. Empty(aGrdB[i,19]))
												aAdd( aConflit, { aGrdA[nPosA,2], aGrdB[i,1], cDiaSem, aGrdB[i,8], aGrdB[i,9], aGrdB[i,6], QRY->JC7_DISCIP } )
												exit
											endif
										endif
										QRY->( dbSkip() )
									end
									
									QRY->( dbCloseArea() )
									
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³Seleciona uma tabela qualquer apos um dbCloseArea()³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									dbSelectArea( "JA2" )
									
								endif
							endif
							i := AC180Seek( 1, { "S", cDiaSem }, i + 1 )
						end
						
						if len( aConflit ) > 0
							If lACConGrd 
								lRetConGrd := ExecBlock( "AC180ConGrd",.F., .F., { aConflit,M->JBK_CODCUR, M->JBK_PERLET, M->JBK_HABILI, M->JBK_TURMA  } )
						    EndIf
						    If lRetConGrd
								lRet := .F.
								if lShowMsg
									AC180ShowC( aConflit )
								endif
							EndIf	
						endif
					endif
				endif
			endif
			
			if lRet
				lAltLin := .F.
			endif
		endif
	endif
Else
	// verifica se existe aulas especificas para este dia da semana da disciplina
	JD2->(DBSetOrder(1)) //JD2_FILIAL, JD2_CODCUR, JD2_PERLET, JD2_HABILI, JD2_TURMA, JD2_DIASEM, JD2_ITEM, JD2_DATA, JD2_AULA, R_E_C_N_O_, D_E_L_E_T_
	JD2->(dbSeek( xFilial("JD2")+M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + M->JBK_TURMA + cDiaSem + GDFieldGet("JBL_ITEM")))
    If JD2->(!Eof())
    	//verifica se o TRB das aulas especificas esta deletado
		TRB->( dbSetOrder(3) )
		TRB->( dbSeek( M->(JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA)+cDiaSem+JD2->JD2_ITEM) )
		While TRB->( !Eof() ) .and. TRB->(JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_DIASEM+ITEMGRADE) == M->(JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA)+cDiaSem+JD2->JD2_ITEM
        	If TRB->EXCLUIR <> "1"
	    		Aviso(STR0041, STR0196,{"Ok"})//"Problema"#"Existe aula específica cadastrada para esta disciplina neste horário."
    			lret := .f.  
    			Exit
    		EndIf	
    		TRB->( DBSkip() )
    	EndDo	
    EndIf
endif

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC180TudOk ³ Autor ³Rafael Rodrigues      ³ Data ³ 16/04/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua validacoes quando for confirmada a grade de aula.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC180TudOk()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ AC180Manut                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC180TudOk( cArqJD2, cIndJD21, cIndJD22, cIndJD23,lDup )
Local lOk := .F.

Processa( {|| lOk := AC180TOk( cArqJD2, cIndJD21, cIndJD22, cIndJD23,lDup )} )

Return lOk

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC180TOk   ³ Autor ³Rafael Rodrigues      ³ Data ³ 16/04/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua validacoes quando for confirmada a grade de aula.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC180TOk()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ AC180Manut                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC180TOk( cArqJD2, cIndJD21, cIndJD22, cIndJD23,lDup )
Local nCargaTotal := 0  	// Carga total definida para o curso na tabela JAR
Local lRet        := .t.	// Conteudo de retorno
Local lDiaOK      := .t.	// Determina se e um dia valido do periodo de aulas para calculo de horas
Local cDiasOK     := ""		// String com os dias da semana validos
Local nPosDis     := 0		// Posicao do Codigo da Disciplina no aCols
Local nPosDt1     := 0		// Posicao da data inicial do periodo
Local nPosDt2     := 0		// Posicao da data final do periodo
Local nPosHr1     := 0		// Posicao da Hora1 no aCols
Local nPosHr2     := 0 		// Posicao da Hora2 no aCols
Local nHoras      := 0		// Total de horas entre um intervalo de horas
Local nTotHor     := 0		// Total geral de horas apuradas no periodo considerando informado no aCols
Local nPosHrDis   := 0		// Posicao do codigo da disciplina no array aHrDisSem
Local aHrDisSem   := {}		// Array acumulador de horas por disciplina
Local aHrDisTot   := {}		// Array acumulador de horas por disciplina acumulado geral
Local nA          := 0		// Contador de laco For/Next
Local nB          := 0		// Contador de laco For/Next
Local nInd        := 0		// Contador de laco For/Next
Local cCodCal     := ""		// Codigo do calendario academico referente ao periodo letivo
Local aColsAtu
Local nFolderAtu
Local aDisPosGra  := {}		// Array com dados referentes as disciplinas com periodos especificos - Pos-graduacao
Local nDisPosGra  := 0		// Posicao da disciplina no array aDisPosGra
Local lDiaValido  := .t.	// Determina se o dia da semana e valido em relacao periodo
Local nQtdAulas   := 0
Local cTipoHora   := ""  	// Tipo de hora utilizada para o calculo de carga, definido tabela JAR
Local aDiscip     := {}    // Array com as disciplinas que a carga horaria soh soma uma vez
Local lSoma       := .T.   // Permite somar a carga horaria na grade
Local nP          := 0		// Contador de laco For/Next
Local aCalAca     := {}
Local lCargaOK    := .F.
Local aDifCarga   := {}
Local lDifCarga   := .F.
Local oDifCarga
Local oDlgCarga
Local nRet
Local dData1
Local dData2
Local dDataDe
Local dDataAte
Local aFeriados
Local aDados
Local cDiaSem
Local cSituac
Local cItem
Local cDiscip
Local cCodLoc
Local cCodPre
Local cAndar
Local cCodSal
Local cHora1
Local cHora2
Local lNaGrade
Local aExclui
Local lTemNota
Local lTemAtiv
Local lTemFalt
Local aButton
Local oExclui
Local oDlgExcl
Local aExcJC7
Local aTmpJC7
Local nPosA
Local nPosB
Local nPosV
Local i
local aArqOff
local nQtdFta := 0
local lVerMov := .T. // flag para indicar se verifica a movimentacao de disciplinas
local cModaliJAE  := ""
Local nPosSub 	 := 0
Local aDisPosSub := {}	//Array com as disciplinas que possuiem divergencias com relacao a Subturma
Local aDiaSem	 := {STR0017,STR0011,STR0012,STR0013,STR0014,STR0015,STR0016} //Domingo...Sabado
Local cMsgSub	 := ""
Local nPosDisc	 := 0	
Local nPosProf	 := 0
Local cCodAnt	 := ""
Local nX		 := 0
Local cMsg		 := ""	    
Local nCount	 := 0


ProcRegua(4)

nFolderAtu := oFolder:nOption
aColsAtu := aClone(aCols)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Folder atual ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nFolderAtu == 1
	aColsSeg  := aClone(aColsAtu)
ElseIf nFolderAtu == 2
	aColsTer  := aClone(aColsAtu)
ElseIf nFolderAtu == 3
	aColsQua  := aClone(aColsAtu)
ElseIf nFolderAtu == 4
	aColsQui  := aClone(aColsAtu)
ElseIf nFolderAtu == 5
	aColsSex  := aClone(aColsAtu)
ElseIf nFolderAtu == 6
	aColsSab  := aClone(aColsAtu)
ElseIf nFolderAtu == 7
	aColsDom  := aClone(aColsAtu)
Endif

IncProc( STR0086 )	// "Conferindo controle de vagas..."

if nOpc == 4
	// Abate as vagas referentes aas linhas deletadas.
	aDados := { aClone(aColsDom), aClone(aColsSeg), aClone(aColsTer), aClone(aColsQua), aClone(aColsQui), aClone(aColsSex), aClone(aColsSab) }

	for nA := 1 to len( aDados )
		if !Empty( aDados[nA] )
			for nB := 1 to len( aDados[nA] )
				if aDados[nA][nB][len(aHeader)+1]
					cDiaSem	:= Str(nA,1)
					cItem	:= aDados[nA][nB][GDFieldPos("JBL_ITEM")]
					cDiscip	:= aDados[nA][nB][GDFieldPos("JBL_CODDIS")]
					cCodLoc	:= aDados[nA][nB][GDFieldPos("JBL_CODLOC")]
					cCodPre	:= aDados[nA][nB][GDFieldPos("JBL_CODPRE")]
					cAndar	:= aDados[nA][nB][GDFieldPos("JBL_ANDAR")]
					cCodSal	:= aDados[nA][nB][GDFieldPos("JBL_CODSAL")]
					cHora1	:= aDados[nA][nB][GDFieldPos("JBL_HORA1")]
					cHora2	:= aDados[nA][nB][GDFieldPos("JBL_HORA2")]

					dbSelectArea("JAS") // Cadastro de Periodo Letivo X Disciplinas
					dbSetOrder(2)   	// Curso + Periodo Letivo + Item
					If JAS->( !dbSeek( xFilial("JAS") + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + cDiscip) )
	
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica se a disciplina é equivalente.                                                     ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						JC8->(dbSetOrder(1))
						JC8->(dbSeek(xFilial("JC8") + cDiscip))

						While JC8->(!Eof())
							If JAS->(dbSeek( xFilial("JAS") + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + JC8->JC8_DISC2 ) )
								lEscDia := If(JAS->JAS_ESCDIA == "1", .T., .F.)
								Exit
							EndIf
							JC8->(dbSkip())
						EndDo

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica se a disciplina é equivalente.                                                     ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						JC8->(dbSetOrder(2))
						JC8->(dbSeek(xFilial("JC8") + cDiscip))

						While JC8->(!Eof())
							If JAS->(dbSeek( xFilial("JAS") + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + JC8->JC8_DISC1 ) )
								lEscDia := If(JAS->JAS_ESCDIA == "1", .T., .F.)
								Exit
							EndIf
							JC8->(dbSkip())
						EndDo
					Else
						lEscDia := If(JAS->JAS_ESCDIA == "1", .T., .F.)
					EndIf
				endif
			next nB
		endif
	next nA
endif

// Garante que a linha atual da aCols foi validada e se não ha problemas de vagas
if !AC180LOk()
	Return .F.
endif

aDados := { aClone(aColsDom), aClone(aColsSeg), aClone(aColsTer), aClone(aColsQua), aClone(aColsQui), aClone(aColsSex), aClone(aColsSab) }



IncProc( STR0087 )	//"Totalizando carga horária da grade..."

nPosDis  := Ascan(aHeader, {|x| AllTrim(x[2]) == "JBL_CODDIS"})
nPosHr1  := Ascan(aHeader, {|x| AllTrim(x[2]) == "JBL_HORA1"})
nPosHr2  := Ascan(aHeader, {|x| AllTrim(x[2]) == "JBL_HORA2"})
nPosDt1  := Ascan(aHeader, {|x| AllTrim(x[2]) == "JBL_DATA1"})
nPosDt2  := Ascan(aHeader, {|x| AllTrim(x[2]) == "JBL_DATA2"})
nPosSub  := Ascan(aHeader, {|x| AllTrim(x[2]) == "JBL_SUBTUR"}) 

JAH->(dbSetOrder(1))

JAH->(dbSeek(xfilial("JAH")+M->JBK_CODCUR))

lGradeLiv := ( JAH->JAH_TIPO == "005" )

JAR->( dbSetOrder(1) )
JAR->( dbSeek(xFilial("JAR") + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI ) )
nCargaTotal := JAR->JAR_CARGA
dDataDe		:= JAR->JAR_DATA1
dDataAte	:= JAR->JAR_DATA2

/*BEGINDOC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³A função abaixo retorna se todos as disciplinas sa validas³
//³para o curso, ie, pertencem ao mesmo, e se os horarios    ³
//³sao validos para o turno do curso                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ENDDOC*/
IF !AC180VldDs(aDados,JAR->JAR_CODCUR,JAR->JAR_PERLET,JAR->JAR_HABILI ) 
	RETURN .F.
END IF

JBV->( dbSetOrder(1) )
JBV->( dbSeek( xFilial("JBV")+JAR->JAR_CALACA ) )

aFeriados	:= {}
while JBV->( !eof() ) .and. xFilial("JBV")+JAR->JAR_CALACA == JBV->( JBV_FILIAL + JBV_COD )
	dData1 := JBV->JBV_DTINI
	while dData1 <= JBV->JBV_DTFIM
		if aScan( aFeriados, dData1 ) == 0
			aAdd( aFeriados, dData1 )
		endif
		dData1++
	end
	JBV->( dbSkip() )
end

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica quais dias terao aula na semana. Caso o campo Turno esteja em branco, indica que e um Curso Pool de ³
//³ disciplinas incluido atraves do Acaa280.                                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nInd:=1 To 7
	If &("JAR->JAR_AULA"+Str(nInd,1)) == "1" .Or. Empty(M->JBK_TURNO)
		cDiasOK := cDiasOK + Str(nInd,1)
	EndIf
Next nInd

//Verificar se existe subturma na disciplina e existe alguma aula que não foi informada a subturma.
if lSubTurma
	For nA:=1 To Len(aDados)  
		if  !Empty( aDados[nA] ) 
			For nB := 1 to len( aDados[nA] )
				If  !( aDados[nA,nB,Len(aDados[nA,nB])]) .and. !Empty(aDados[nA,nB,nPosSub])
					If Ascan(aDiscip, {|x| x[1] == aDados[nA,nB,nPosDis]}) == 0
						aAdd(aDiscip, { aDados[nA,nB,nPosDis] })
					Endif
				Endif
			Next nB 
		Endif
	Next nA
	
	For nA := 1 To Len(aDiscip)
		For nB := 1 to Len(aDados)
			For nInd := 1 to len( aDados[nB] )
				If !( aDados[nB,nInd,Len(aDados[nB,nInd])]) .and. aDiscip[nA, 1] == aDados[nB,nInd,nPosDis] 
					If Empty(aDados[nB,nInd,nPosSub]) 
						aAdd(aDisPosSub, {aDados[nB,nInd,nPosDis], nB })
					Endif
				Endif
			Next nInd
		Next nB	
	Next nA
	
	If Len(aDisPosSub) > 0
		cMsgSub := STR0189 + CR//A(s) seguinte(s) disciplina(s) possui(em) aula(s) com Sub-Turma não preenchida(s):
		For nA := 1 to Len(aDisPosSub)
			If !(STR0190 + aDisPosSub[nA,1] + STR0191 + aDiaSem[aDisPosSub[nA,2]] ) $ cMsgSub
				cMsgSub+= STR0190 + aDisPosSub[nA,1] + STR0191 + aDiaSem[aDisPosSub[nA,2]] + CR //"	- DISCIP.: xxxxx Folder: XX
	        EndIf
		Next nA
		MsgAlert(cMsgSub)
		Return .F.
	Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Loop para validacao de todas as Folders ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nQtdAulas := 0
For nInd:=1 To Len(aFolderOK)
	if aFolderOK[nInd][3]$cDiasOk
		aCols     := aClone(&(aFolderOK[nInd][1]))
		
		For nA := 1 To Len(aCols)
			If !GDDeleted( nA ) .and. !Empty(aCols[nA,nPosDis])
				nQtdAulas++
				
				If !Empty(aCols[nA][nPosDt1])
					nDisPosGra := Ascan(aDisPosGra, {|x| x[1] == aCols[nA,nPosDis]})
					
					If nDisPosGra == 0
						Aadd( aDisPosGra,{ 	aCols[nA,nPosDis]	,;	// Disciplina
						aFolderOK[nInd][3]  ,;	// String com os dias de aula na semana desta disciplina
						aFolderOK[nInd][1]	,;	// aCols correspondente a Folder do dia da semana
						aFolderOK[nInd][2]	,;	// Numero correspondente a folder do dia da semana
						aCols[nA][nPosDt1]	,;	// Data inicial do periodo
						aCols[nA][nPosDt2]})	// data final do periodo
					Else
						If !aFolderOK[nInd][3]$aDisPosGra[nDisPosGra][2]
							aDisPosGra[nDisPosGra][2] += aFolderOK[nInd][3]
						EndIf
					EndIf
					
				EndIf
				
				nHoras    := ACHoras( M->JBK_CODCUR, aCols[nA][nPosHr1], aCols[nA][nPosHr2],, M->JBK_PERLET , M->JBK_HABILI)
				nPosHrDis := Ascan(aHrDisSem, {|x| x[1]+x[3] == aCols[nA,nPosDis]+aFolderOK[nInd][3]})
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Totaliza a carga horaria de cada disciplina + dia da semana       ³
				//³                                                                   ³
				//³ aHrDisSem = { Codigo Disciplina, Horas, Dia da Semana } 		  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If nPosHrDis == 0
					Aadd(aHrDisSem, {aCols[nA][nPosDis], nHoras, aFolderOK[nInd][3], aCols[nA][nPosDt1], aCols[nA][nPosDt2]})
				Else
					aHrDisSem[nPosHrDis][2] += nHoras
				EndIf
			EndIf
		Next nA
	endif
Next Ind


if nQtdAulas == 0
	If ! lGradeLiv
		Aviso( STR0041, STR0019, {"Ok"} )	//"Problema"###"Nenhuma aula foi cadastrada na grade."
		lRet := .F.
	EndIf
EndIf

If lRet
	JAR->( dbSetOrder(1) )
	JAR->( dbSeek(xFilial("JAR")+ M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI) )
	cCodCal := JAR->JAR_CALACA
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Loop para validar periodo de aulas quanto a dias validos para aula    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JBV->( dbSetOrder(1) )
	JBV->( dbSeek(xFilial("JBV")+cCodCal) )
	while JBV->( !eof() ) .and. JBV->( JBV_FILIAL+JBV_COD ) == xFilial("JBV")+cCodCal
		If Empty(JAR->( FieldPos("JBV_TIPOAT") )) .Or. ( JAR->( FieldPos("JBV_TIPOAT") ) > 0 .And. JBV->JBV_TIPOAT == "1" )
			aAdd( aCalAca, { JBV->JBV_DTINI, JBV->JBV_DTFIM, JBV->JBV_TIPO } )
		Endif
		JBV->( dbSkip() )
	end
	
	While dDataDe <= dDataAte
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Despreza datas do periodo de aulas que estejam cadastradas na tabela de ³
		//³ de feriados ou acumula horas do dia por disciplina conforme grade caso	³
		//³ contrario.                                                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if Str(Dow(dDataDe),1) $ cDiasOK .and. aScan( aCalAca, {|x| dDataDe >= x[1] .and. dDataDe <= x[2] .and. GetMv("MV_ACFERIA") $ x[3] } ) == 0
			For nInd:=1 To Len(aHrDisSem)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Considera somente os dias dentro do periodo estabelecido para a disciplina ³
				//³ quando este nao estiver vazio.                                             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Empty(aHrDisSem[nInd][4]) .or. ( dDataDe >= aHrDisSem[nInd][4] .and. dDataDe <= aHrDisSem[nInd][5] )
					If aHrDisSem[nInd][3] == Str(Dow(dDataDe),1)
						nPosHrDis := Ascan(aHrDisTot, {|x| x[1] == aHrDisSem[nInd][1]} )
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Totaliza a carga horaria de cada disciplina + dia da semana ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄBÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If nPosHrDis == 0
							Aadd(aHrDisTot, {aHrDisSem[nInd][1], aHrDisSem[nInd][2]})
						Else
							aHrDisTot[nPosHrDis][2] += aHrDisSem[nInd][2]
						EndIf
						
						nTotHor += aHrDisSem[nInd][2]
					EndIf
				EndIf
			Next
		EndIf
		
		dDataDe++
	End
	
	if lRet
		For nB := 1 To Len(aHrDisTot)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se a carga horaria de cada disciplina foi ultrapassada.          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JAS->( dbSetOrder(2) )		// Curso + Periodo Letivo + Disciplina
			If JAS->( !dbSeek(xFilial("JAS") + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + aHrDisTot[nB][1]) )

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se a disciplina é equivalente.                                                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				JC8->(dbSetOrder(1))
				JC8->(dbSeek(xFilial("JC8") + aHrDisTot[nB][1]))
		
				While JC8->(!Eof())
					If JAS->(dbSeek( xFilial("JAS") + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + JC8->JC8_DISC2 ) )
						Exit
					EndIf
					JC8->(dbSkip())
				EndDo
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se a disciplina é equivalente.                                                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				JC8->(dbSetOrder(2))
				JC8->(dbSeek(xFilial("JC8") + aHrDisTot[nB][1]))
		
				While JC8->(!Eof())
					If JAS->(dbSeek( xFilial("JAS") + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + JC8->JC8_DISC1 ) )
						Exit
					EndIf
					JC8->(dbSkip())
				EndDo
			EndIf

			aAdd( aDifCarga, { aHrDisTot[nB][1], Round( JAS->JAS_CARGA, nDecCarga ), Round( aHrDisTot[nB][2], nDecCarga ) } )
			
			lDifCarga := lDifCarga .or. Round( aHrDisTot[nB][2], nDecCarga ) <> Round( JAS->JAS_CARGA, nDecCarga )
			lRet      := lRet .and. ( GetMv("MV_CARGAEX") == "S" .or. Round( aHrDisTot[nB][2], nDecCarga ) <= Round( JAS->JAS_CARGA, nDecCarga ) )
		Next nB
		
		lDifCarga := lDifCarga .or. Round( nTotHor, nDecCarga ) <> Round( nCargaTotal, nDecCarga )
		lRet      := lRet .and. ( GetMv("MV_CARGAEX") == "S" .or. Round( nTotHor, nDecCarga ) <= Round( nCargaTotal, nDecCarga ) )
		
		if lDifCarga
			nRet := Aviso( STR0020, STR0115, if( lRet, {STR0110, STR0111, STR0112}, {STR0111, STR0112} ), 2 )	//"Cargas Horãrias"###"A carga horãria alocada na grade difere da carga horãria informada no curso."###"Confirmar"###"Voltar"###"Detalhar"###"Voltar"###"Detalhar"
			nRet += if( lRet, 0, 1 )
			lRet := lRet .and. nRet <> 2
			if nRet == 3
				
				aSort( aDifCarga,,,{|x,y| x[1] < y[1]} )
				aAdd( aDifCarga, {STR0116, Round( nCargaTotal, nDecCarga ), Round( nTotHor, nDecCarga )} )	//"TOTAL"
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Monta a janela para exibicao dos conflitos³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				DEFINE MSDIALOG oDlgCarga TITLE STR0020 FROM 00,00 TO 250,700 PIXEL  //"Cargas Horãrias"
				
				@ 15,05 LISTBOX oDifCarga Fields HEADER STR0030, STR0050, STR0021, STR0114 SIZE 340,100 NOSCROLL OF oDlgCarga PIXEL	//"Disciplina"###"Descrição"###"Horas Previstas"###"Horas Alocadas"
				
				oDifCarga:aColSizes := { 50, 160, 45, 30 }
				oDifCarga:SetArray( aDifCarga )
				oDifCarga:bLine := { ||{aDifCarga[oDifCarga:nAt, 1],;   // Disciplina
				Alltrim( Posicione("JAE",1,xFilial("JAE")+aDifCarga[oDifCarga:nAt, 1],"JAE_DESC") ),;   // Descrição
				aDifCarga[oDifCarga:nAt, 2],;   // Horas Previstas
				aDifCarga[oDifCarga:nAt, 3] } } // Horas Alocadas
				
				ACTIVATE MSDIALOG oDlgCarga ON INIT EnchoiceBar(oDlgCarga, { || lCargaOK := .T., oDlgCarga:End() },{ || oDlgCarga:End() }) CENTER
				
				lRet := lRet .and. lCargaOK
			endif
		endif
	endif
EndIf

IncProc( STR0088 )	//"Verificando datas das aulas..."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se os dias de aula de cada disciplina (Pos-Graduacao) correspondem aos dias ³
//³ da semana, Inicial e Final do periodo de aulas.										 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

For nInd:=1 To Len(aDisPosGra)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Pesquisa o Arquivo JAS (Grade Curricular do Curso Vigente x Periodo Letivo) ³
	//³para validar periodo de aulas da disciplina.                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JAS")
	dbSetOrder(2)
	If JAS->( !dbSeek(xFilial("JAS") + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + aDisPosGra[nInd][1]) )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a disciplina é equivalente.                                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JC8->(dbSetOrder(1))
		JC8->(dbSeek(xFilial("JC8") + aDisPosGra[nInd][1]))
		
		While JC8->(!Eof())
			If JAS->(dbSeek( xFilial("JAS") + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + JC8->JC8_DISC2 ) )
				Exit
			EndIf
			JC8->(dbSkip())
		EndDo
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a disciplina é equivalente.                                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JC8->(dbSetOrder(2))
		JC8->(dbSeek(xFilial("JC8") + aDisPosGra[nInd][1]))

		While JC8->(!Eof())
			If JAS->(dbSeek( xFilial("JAS") + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + JC8->JC8_DISC1 ) )
				Exit
			EndIf
			JC8->(dbSkip())
		EndDo
	EndIf

	If !Empty( aDisPosGra[nInd][5] ) .and. !Empty( aDisPosGra[nInd][6] )
			
		If 	( !(Str(Dow(aDisPosGra[nInd][5]),1) $ aDisPosGra[nInd][2]) )
			lDiaValido := .f.
		ElseIf 	( !(Str(Dow(aDisPosGra[nInd][6]),1) $ aDisPosGra[nInd][2]) )
			lDiaValido := .f.
		EndIf
			
		If !lDiaValido
				
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ O(s) dia(s) de aula(s) informado(s) na grade para a disciplina abaixo nao ³
			//³ corresponde(m) ao(s) da data inicio ou final do periodo de aulas.         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
			if JAE->( FieldPos("JAE_MODALI") ) > 0 
				//Verifica se Disciplinas têm o Status de Presencial caso contrário não efetiva a validação
				cModaliJAE := Posicione("JAE",1,xFilial("JAE")+aDisPosGra[nInd][1],"JAE_MODALI")
			endif		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Disciplinas Presenciais ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if cModaliJAE == "01"
				Help(" ", 1, "ACAA180_30",,STR0008 + aDisPosGra[nInd][1], 5, 0)				
				aCols := aColsAtu
				lRet  := .f.
				Exit 
			endif
		EndIf
	Endif
Next nInd

IncProc( STR0089 )	//"Verificando disciplinas movidas..."

if nOpc == 4 .and. lRet
	
	aExclui := {}
	aExcJC7 := {}
	
	JBS->( dbSetOrder(2) )		// JBS_FILIAL+JBS_NUMRA+JBS_CODCUR+JBS_PERLET+JBS_HABILI+JBS_TURMA+JBS_CODDIS+JBS_CODAVA
	JDC->( dbSetOrder(2) )		// JDC_FILIAL+JDC_NUMRA+JDC_CODCUR+JDC_PERLET+JDC_HABILI+JDC_TURMA+JDC_CODDIS+JDC_CODAVA+
	JCH->( dbSetOrder(2) )		// JCH_FILIAL+JCH_NUMRA+JCH_CODCUR+JCH_PERLET+JCH_HABILI+JCH_TURMA+JCH_DISCIP
	
	for i := 1 to len( aGrdC )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Analisa se a disciplina sera eliminada da JC7 do aluno ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lNaGrade := .F.
		aTmpJC7 := {}
		nPosA := aScan( aGrdA, {|x| x[1] == aGrdC[i,1] } )
		nPosB := AC180Seek( 4, { aGrdC[i,1], aGrdC[i,2] } )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se será executada a analise de eliminacao da JC7. Em alguns casos, como inconsistência na base³
		//³o processo é travado dificultando a operacionalidade do sistema                                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if ExistBlock( "AC180VMV" )
			lVerMov := ExecBlock("AC180VMV",.F.,.F.,{ aGrdC[i,1], M->JBK_CODCUR, M->JBK_PERLET, M->JBK_TURMA, aGrdC[i,2] })
		else
			lVerMov := .T.
		endif
		
		if ! lVerMov
			lNaGrade := .T.
		endif
		
		while nPosB > 0 .and. !lNaGrade
			lNaGrade := !empty( aGrdB[nPosB,15] )	// DIASEM
			If !lNaGrade
				if AC180Dia( nPosB ) <> 'z'
					if AC180EscDi( aGrdC[i,2] )
						If aScan( aExcJC7, { |x| x[1]+x[2]+x[3]+x[4]+x[5]+x[6] == aGrdA[nPosA,2]+aGrdA[nPosA,1]+AC180Dia( nPosB )+aGrdB[nPosB,8]+aGrdB[nPosB,9]+aGrdB[nPosB,6] } ) == 0
							aAdd( aExcJC7, { aGrdA[nPosA,2], aGrdA[nPosA,1], AC180Dia( nPosB ), aGrdB[nPosB,8], aGrdB[nPosB,9], aGrdB[nPosB,6], AC180EscDi( aGrdB[nPosB,6] ) } )
						EndIf
					Else
						If aScan( aTmpJC7, { |x| x[1]+x[2]+x[3]+x[4]+x[5]+x[6] == aGrdA[nPosA,2]+aGrdA[nPosA,1]+AC180Dia( nPosB )+aGrdB[nPosB,8]+aGrdB[nPosB,9]+aGrdB[nPosB,6] } ) == 0
							aAdd( aTmpJC7, { aGrdA[nPosA,2], aGrdA[nPosA,1], AC180Dia( nPosB ), aGrdB[nPosB,8], aGrdB[nPosB,9], aGrdB[nPosB,6], AC180EscDi( aGrdB[nPosB,6] ) } )
						EndIf
					Endif
				EndIf
			Endif
			nPosB := AC180Seek( 4, { aGrdC[i,1], aGrdC[i,2] }, nPosB+1 )
		end
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se a disciplina estiver saindo da grade, verifica se ha movimentacao para ela ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if !lNaGrade
			lTemAtiv := JDC->( dbSeek( xFilial("JDC")+aGrdC[i,1]+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA+aGrdC[i,2] ) )
			lTemNota := JBS->( dbSeek( xFilial("JBS")+aGrdC[i,1]+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA+aGrdC[i,2] ) )
			lTemFalt := JCH->( dbSeek( xFilial("JCH")+aGrdC[i,1]+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA+aGrdC[i,2] ) )
			if lTemNota .or. lTemAtiv .or. lTemFalt
				aAdd( aExclui, { aGrdA[nPosA,2], aGrdC[i,1], aGrdC[i,2], lTemNota, lTemAtiv, lTemFalt } )
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ|¿
			//³Verifica se a disciplina foi totalmente removida da grade e avisa da exclusao                                   ³
			//³Somente verifica as disciplinas com ESCDIA = Nao, pois as com ESCDIA = Sim ja foram verificadas no loop superior³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ|Ù
			If !Empty(aTmpJC7)
				for nP := 1 to len( aTmpJC7 )
					aAdd( aExcJC7, aClone( aTmpJC7[nP] ) )
				next nP
			Endif
		endif
	next i
	
	if !Empty( aExclui )
		
		lRet := .F.
		
		if Aviso( STR0084, STR0085+Chr(13)+Chr(10)+Chr(13)+Chr(10)+STR0068, {STR0069, STR0070}, 2 )	== 1 //"Disciplinas com movimentação"###"As alterações promovidas nesta grade eliminariam disciplinas que já possuem movimentações nas grades dos alunos."###"Deseja visualizar as disciplinas com problemas?"###"Sim"###"Não"
			
			aSort( aExclui,,,{|x,y| x[1]+x[2]+x[3] < y[1]+y[2]+y[3]} )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Monta a janela para exibicao dos conflitos³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aButton	:= {{ 'BRANCO', { || AC180LExcl( ) }, STR0057 },; 						//"Legenda"
			{ 'BMPVISUAL', { || AC180RelAp( aExclui ) }, STR0113 , STR0128 } }  //"Relatório" # "Relat."
			
			DEFINE MSDIALOG oDlgExcl TITLE STR0080 FROM 00,00 TO 250,700 PIXEL  	//"Disciplinas com movimentação"
			
			@ 15,05 LISTBOX oExclui Fields HEADER " ", STR0048, STR0049, STR0030, STR0050, STR0081, STR0083, STR0082 SIZE 340,100 NOSCROLL OF oDlgExcl PIXEL	//"RA"### "Nome"###"Disciplina"###"Descrição"###"Notas"###"Atividades"###"Faltas"
			
			oExclui:SetArray(aExclui)
			oExclui:bLine := { ||{	if( aExclui[oExclui:nAt,1] == "N", oGreen, oYellow ), ;	// verde=aluno regular, amarelo=outra turma
									aExclui[oExclui:nAt, 2],;   // RA
									Alltrim( Posicione("JA2",1,xFilial("JA2")+aExclui[oExclui:nAt,2],"JA2_NOME")),;   // Nome
									aExclui[oExclui:nAt, 3],;   // Disciplina
									Alltrim( Posicione("JAE",1,xFilial("JAE")+aExclui[oExclui:nAt,3],"JAE_DESC")),;   // Descrição
									iif(aExclui[oExclui:nAt, 4], STR0069, " " ),;   // Apontamento de notas: "Sim"
									iif(aExclui[oExclui:nAt, 5], STR0069, " " ),;   // Apontamento de atividades: "Sim"
									iif(aExclui[oExclui:nAt, 6], STR0069, " " )  }} // Apontamento de faltas: "Sim"
			
			ACTIVATE MSDIALOG oDlgExcl ON INIT EnchoiceBar(oDlgExcl, { || oDlgExcl:End() },{ || oDlgExcl:End() },,aButton) CENTER
		endif
	endif
	
	
	If lRet .and. !Empty(aExcJC7)
		
		lRet := .F.
		
		nRet := Aviso( STR0108, STR0109, {STR0110, STR0111, STR0112}, 2 ) //"Estorno de Matrócula"###"As alterações promovidas nesta grade causarão o estorno da matrícula de alunos em uma ou mais disciplinas."###"Confirmar"###"Voltar"###"Detalhar"
		
		if nRet == 3
			
			aSort( aExcJC7,,,{|x,y| x[1]+x[2]+x[3]+x[4]+x[5]+x[6] < y[1]+y[2]+y[3]+y[4]+y[5]+y[6]} )
			
			aButton	:= {{ 'BRANCO'   , { || AC180LExcl( ) }      , STR0057 },;  			//"Legenda"
							{ 'BMPVISUAL', { || AC180RelEx(aExcJC7) }, STR0113 , STR0128 } }  	//"Relatório" # "Relat."
			
			DEFINE MSDIALOG oDlgExcl TITLE STR0108 FROM 00,00 TO 250,700 PIXEL  //"Estorno de Matrócula"
			
			@ 15,05 LISTBOX oExclui Fields HEADER " ", STR0048, STR0049, STR0031, STR0053, STR0054, STR0030, STR0050, STR0107 SIZE 340,100 NOSCROLL OF oDlgExcl PIXEL	//"RA"###"Nome"###"Dia"###"Hora Início"###"Hora Término"###"Disciplina"###"Descrição"###"Escolhe Dia"
			oExclui:SetArray(aExcJC7)
			oExclui:bLine := { ||{	if( aExcJC7[oExclui:nAt,1] == "N", oGreen, oYellow ), ;	// verde=aluno regular, amarelo=outra turma
									aExcJC7[oExclui:nAt, 2],;   // RA
									Alltrim( Posicione("JA2",1,xFilial("JA2")+aExcJC7[oExclui:nAt,2],"JA2_NOME")),;   // Nome
									if( Val(aExcJC7[oExclui:nAt,3]) == 0, " ", aDiaSem[ Val(aExcJC7[oExclui:nAt,3]) ] ),;
									aExcJC7[oExclui:nAt,4],;
									aExcJC7[oExclui:nAt,5],;
									aExcJC7[oExclui:nAt,6],;   // Disciplina
									Alltrim( Posicione("JAE",1,xFilial("JAE")+aExcJC7[oExclui:nAt,6],"JAE_DESC")),;   // Descrição
									iif(aExcJC7[oExclui:nAt,7], STR0069, STR0070 )  }}	//"Sim"###"Não"
			
			ACTIVATE MSDIALOG oDlgExcl ON INIT EnchoiceBar(oDlgExcl, { || lRet := .T., oDlgExcl:End() },{ || oDlgExcl:End() },,aButton) CENTER
		else
			lRet := nRet == 1
		endif
	Endif
endif

oFolder:nOption := nFolderAtu
aCols := aClone(aColsAtu)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada para verificar as movimentacoes de professores e consequentemente³
//³a geracao das tabelas JDN e JDO responsaveis pela integracao com a folha          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if ExistBlock("AC180GDE")
	lRet := ExecBlock("AC180GDE", .F., .F.)
endif

if lRet
	if cValid == STR0128	//"Off-line"
		cMail := AC180Mail( cMail )
		if empty( cMail )
			lRet := .F.
		else
			aArqOff := AC180GrOff( cMail, cArqJD2, cIndJD21, cIndJD22, cIndJD23 )
			if !Empty( aArqOff )
				StartJob( "AC180Off", GetEnvServer(), .f., aArqOff )
			else
				Aviso( STR0041, STR0133+CR+CR+STR0134+CR+CR, {"Ok"} )	//"Problema"###"Não foi possível gerar o arquivo para validação off-line."###"Por favor, utilize a validação na confirmação da tela ou contacte o suporte ao usuário."
				lRet := .F.
			endif
		endif
	elseif cValid == STR0129	//"Na confirmação da tela"
		lRet := Empty( AC180Confl( oFolder ) )
	endif
endif


If JBR->(dbSeek(xFilial("JBR")+If(!lDup,JBK->JBK_CODCUR+JBK->JBK_PERLET+JBK->JBK_HABILI+JBK->JBK_TURMA,M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA))) 

	While JBR->(!Eof()) .And. xFilial("JBK") == JBR->JBR_FILIAL .And.;
							 JBK->JBK_CODCUR == JBR->JBR_CODCUR .And.;
							 JBK->JBK_PERLET == JBR->JBR_PERLET .And.;
							 JBK->JBK_HABILI == JBR->JBR_HABILI .And.;
							 JBK->JBK_TURMA  == JBR->JBR_TURMA

		nCount	:= 0 	
		nPosDisc := Ascan(aHeader, {|x| AllTrim(x[2]) == "JBL_CODDIS"})			
		nPosProf := Ascan(aHeader, {|x| AllTrim(x[2]) == "JBL_MATPRF"})

	
		For nX := 1 To Len(aColsSeg)
			If aColsSeg[nX][nPosProf] == JBR->JBR_MATPRF .AND.  AllTrim(aColsSeg[nX][nPosDisc]) == AllTrim(JBR->JBR_CODDIS) .AND. aColsSeg[nX,Len( aHeader ) + 1] == .F.
				nCount++   				
			EndIf			
		Next nX

		For nX := 1 To Len(aColsTer)
			If aColsTer[nX][nPosProf] == JBR->JBR_MATPRF .AND.  AllTrim(aColsTer[nX][nPosDisc]) == AllTrim(JBR->JBR_CODDIS) .AND. aColsTer[nX,Len( aHeader ) + 1] == .F.
				nCount++   
			EndIf			
		Next nX
		
		For nX := 1 To Len(aColsQua)
			If aColsQua[nX][nPosProf] == JBR->JBR_MATPRF .AND.  AllTrim(aColsQua[nX][nPosDisc]) == AllTrim(JBR->JBR_CODDIS) .AND. aColsQua[nX,Len( aHeader ) + 1] == .F.
				nCount++   
			EndIf			
		Next nX
		
		For nX := 1 To Len(aColsQui)
			If aColsQui[nX][nPosProf] == JBR->JBR_MATPRF .AND.  AllTrim(aColsQui[nX][nPosDisc]) == AllTrim(JBR->JBR_CODDIS) .AND. aColsQui[nX,Len( aHeader ) + 1] == .F.
				nCount++   
			EndIf			
		Next nX
		
		For nX := 1 To Len(aColsSex)
			If aColsSex[nX][nPosProf] == JBR->JBR_MATPRF .AND.  AllTrim(aColsSex[nX][nPosDisc]) == AllTrim(JBR->JBR_CODDIS) .AND. aColsSex[nX,Len( aHeader ) + 1] == .F.
				nCount++   
			EndIf			
		Next nX
		
		For nX := 1 To Len(aColsSab)
			If aColsSab[nX][nPosProf] == JBR->JBR_MATPRF .AND.  AllTrim(aColsSab[nX][nPosDisc]) == AllTrim(JBR->JBR_CODDIS) .AND. aColsSab[nX,Len( aHeader ) + 1] == .F.
				nCount++   
			EndIf			
		Next nX
		
		For nX := 1 To Len(aColsDom)
			If aColsDom[nX][nPosProf] == JBR->JBR_MATPRF .AND.  AllTrim(aColsDom[nX][nPosDisc]) == AllTrim(JBR->JBR_CODDIS) .AND. aColsDom[nX,Len( aHeader ) + 1] == .F.
				nCount++   
			EndIf			
		Next nX					 									 								 

	    If nCount == 0
			cMsg	+=Alltrim(JBR->JBR_CODDIS)+"-"
    	Endif
    	JBR->(DbSkip())
	End
Endif

If  !Empty(cMsg)
	Alert (STR0204+cMsg+STR0205)
	cMsg	:= ""
	lRet := .F.
Endif

If lRet
	If JCG->(dbSeek(xFilial("JCG")+If(!lDup,JBK->JBK_CODCUR+JBK->JBK_PERLET+JBK->JBK_HABILI+JBK->JBK_TURMA,M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA))) 
		While JCG->(!Eof()) .And. xFilial("JBK") == JCG->JCG_FILIAL .And.;
								 JBK->JBK_CODCUR == JCG->JCG_CODCUR .And.;
								 JBK->JBK_PERLET == JCG->JCG_PERLET .And.;
								 JBK->JBK_HABILI == JCG->JCG_HABILI .And.;
								 JBK->JBK_TURMA  == JCG->JCG_TURMA
			nCount	:= 0 	
			nPosDisc := Ascan(aHeader, {|x| AllTrim(x[2]) == "JBL_CODDIS"})			
			nPosProf := Ascan(aHeader, {|x| AllTrim(x[2]) == "JBL_MATPRF"})
	
			For nX := 1 To Len(aColsSeg)
				If aColsSeg[nX][nPosProf] == JCG->JCG_MATPRF .AND.  AllTrim(aColsSeg[nX][nPosDisc]) == AllTrim(JCG->JCG_DISCIP) .AND. aColsSeg[nX,Len( aHeader ) + 1] == .F.
					nCount++   				
				EndIf			
			Next nX
	
			For nX := 1 To Len(aColsTer)
				If aColsTer[nX][nPosProf] == JCG->JCG_MATPRF .AND.  AllTrim(aColsTer[nX][nPosDisc]) == AllTrim(JCG->JCG_DISCIP) .AND. aColsTer[nX,Len( aHeader ) + 1] == .F.
					nCount++   
				EndIf			
			Next nX
			
			For nX := 1 To Len(aColsQua)
				If aColsQua[nX][nPosProf] == JCG->JCG_MATPRF .AND.  AllTrim(aColsQua[nX][nPosDisc]) == AllTrim(JCG->JCG_DISCIP) .AND. aColsQua[nX,Len( aHeader ) + 1] == .F.
					nCount++   
				EndIf			
			Next nX
			
			For nX := 1 To Len(aColsQui)
				If aColsQui[nX][nPosProf] == JCG->JCG_MATPRF .AND.  AllTrim(aColsQui[nX][nPosDisc]) == AllTrim(JCG->JCG_DISCIP) .AND. aColsQui[nX,Len( aHeader ) + 1] == .F.
					nCount++   
				EndIf			
			Next nX
			
			For nX := 1 To Len(aColsSex)
				If aColsSex[nX][nPosProf] == JCG->JCG_MATPRF .AND.  AllTrim(aColsSex[nX][nPosDisc]) == AllTrim(JCG->JCG_DISCIP) .AND. aColsSex[nX,Len( aHeader ) + 1] == .F.
					nCount++   
				EndIf			
			Next nX
			
			For nX := 1 To Len(aColsSab)
				If aColsSab[nX][nPosProf] == JCG->JCG_MATPRF .AND.  AllTrim(aColsSab[nX][nPosDisc]) == AllTrim(JCG->JCG_DISCIP) .AND. aColsSab[nX,Len( aHeader ) + 1] == .F.
					nCount++   
				EndIf			
			Next nX
			
			For nX := 1 To Len(aColsDom)
				If aColsDom[nX][nPosProf] == JCG->JCG_MATPRF .AND.  AllTrim(aColsDom[nX][nPosDisc]) == AllTrim(JCG->JCG_DISCIP) .AND. aColsDom[nX,Len( aHeader ) + 1] == .F.
					nCount++   
				EndIf			
			Next nX					 									 								 
	
		    If nCount == 0
				cMsg	+=Alltrim(JCG->JCG_DISCIP)+"-"
	    	Endif
	    	JCG->(DbSkip())
		End
	Endif
Endif

If  !Empty(cMsg)
	Alert (STR0204+cMsg+STR0206)
	lRet := .F.
Endif

if ExistBlock("AC180TOk")
	lRet := ExecBlock("AC180TOk", .F., .F.)
endif                 

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC180VlDia³ Autor ³Marco Aurelio          ³ Data ³ 07/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o dia da semana informado e valido.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAESP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AC180VlDia( cDia )
Local lRet := .t.

JAR->( dbSetOrder(1) )		// Curso + Periodo Letivo
JAR->( dbSeek(xFilial("JAR") + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Como a grade de aulas pode ser incluida atraves do Acaa280, o campo Turno em bran-³
//³co indica que e um curso Pool de Disciplinas. Portanto, nao ha restricao de dias  ³
//³da semana para as aulas.                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRet := Iif(!Empty(M->JBK_TURNO), JAR->( &("JAR_AULA" + cDia) == "1" ), .T.)
        
If ExistBlock("AC180VDU")
	lRet := Execblock("AC180VDU", .F., .F., {@oFolder,cDia})
EndIf
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC180Opti ³ Autora³ Marco Aurelio         ³ Data ³ 07/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica a mudanca dos folders para identificar qual aCols ³±±
±±³          ³ deve ser utilizado.                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := AC180Opti( ExpN1 )                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 := 1-Dom 2-Seg 3-Ter 4-Qua 5-Qui 6-Sex 7-Sab         ³±±
±±³          ³ ExpN2 := Opcao de manutencao.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA180                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC180Opti( nNewOption )
Local lRet := .f.
Local cDia := Str(If(nNewOption==7,1,nNewOption+1),1)

If Empty(M->JBK_CODCUR) .or. Empty(M->JBK_PERLET) .or. Empty(M->JBK_TURMA)
	Help(" ", 1, "ACAA180_11")	//	Codigo do Curso, Periodo Letivo ou Turma nao informados
	
ElseIf lConflit .or. AC180LOk()	// Valida a linha atual antes de mudar de foder.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o dia informado e valido ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !AC180VlDia(cDia)
		Help(" ", 1, "ACAA180_03")	//	Nao existe aula prevista para este dia
		
	Else
		
		lRet := .t.
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Desabilita os controles ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If oFolder:nOption == 1
			aColsSeg  := aClone(aCols)
			nLinhaSeg := n
			oGetSeg:oBrowse:lDisablePaint := .T.
		ElseIf oFolder:nOption == 2
			aColsTer  := aClone(aCols)
			nLinhaTer := n
			oGetTer:oBrowse:lDisablePaint := .T.
		ElseIf oFolder:nOption == 3
			aColsQua  := aClone(aCols)
			nLinhaQua := n
			oGetQua:oBrowse:lDisablePaint := .T.
		ElseIf oFolder:nOption == 4
			aColsQui  := aClone(aCols)
			nLinhaQui := n
			oGetQui:oBrowse:lDisablePaint := .T.
		ElseIf oFolder:nOption == 5
			aColsSex  := aClone(aCols)
			nLinhaSex := n
			oGetSex:oBrowse:lDisablePaint := .T.
		ElseIf oFolder:nOption == 6
			aColsSab  := aClone(aCols)
			nLinhaSab := n
			oGetSab:oBrowse:lDisablePaint := .T.
		ElseIf oFolder:nOption == 7
			aColsDom  := aClone(aCols)
			nLinhaDom := n
			oGetDom:oBrowse:lDisablePaint := .T.
		Endif
		
		If nNewOption == 1
			aCols := aClone(aColsSeg)
			n 	  := nLinhaSeg
			cDia  := "2"
			oGetSeg:oBrowse:lDisablePaint := .F.
			oGetSeg:ForceRefresh()
		ElseIf nNewOption == 2
			aCols := aClone(aColsTer)
			n 	  := nLinhaTer
			cDia  := "3"
			oGetTer:oBrowse:lDisablePaint := .F.
			oGetTer:ForceRefresh()
		ElseIf nNewOption == 3
			aCols := aClone(aColsQua)
			n 	  := nLinhaQua
			cDia  := "4"
			oGetQua:oBrowse:lDisablePaint := .F.
			oGetQua:ForceRefresh()
		ElseIf nNewOption == 4
			aCols := aClone(aColsQui)
			n 	  := nLinhaQui
			cDia  := "5"
			oGetQui:oBrowse:lDisablePaint := .F.
			oGetQui:ForceRefresh()
		ElseIf nNewOption == 5
			aCols := aClone(aColsSex)
			n 	  := nLinhaSex
			cDia  := "6"
			oGetSex:oBrowse:lDisablePaint := .F.
			oGetSex:ForceRefresh()
		ElseIf nNewOption == 6
			aCols := aClone(aColsSab)
			n 	  := nLinhaSab
			cDia  := "7"
			oGetSab:oBrowse:lDisablePaint := .F.
			oGetSab:ForceRefresh()
		ElseIf nNewOption == 7
			aCols := aClone(aColsDom)
			n 	  := nLinhaDom
			cDia  := "1"
			oGetDom:oBrowse:lDisablePaint := .F.
			oGetDom:ForceRefresh()
		Endif
	EndIf
EndIf

Return lRet



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³AC180VldCh   ³ Autor ³ Marco Aurelio       ³ Data ³ 10/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida chave VALIDs campos:            						³±±
±±³          ³JBK_CODCUR, JBK_PERLET, JBK_HABILI, JBK_TURMA                	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ AC180VldCh()			                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 											                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAA180                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC180VldCh()

Local aArea     := GetArea()
Local cCurso    := Iif(ReadVar() == "M->JBK_CODCUR", &(ReadVar()), M->JBK_CODCUR)
Local cPerLet   := Iif(ReadVar() == "M->JBK_PERLET", &(ReadVar()), M->JBK_PERLET)
Local cHabilitacao := Iif(ReadVar() == "M->JBK_HABILI", &(ReadVar()), M->JBK_HABILI)
Local lRet      := .T.	// Conteudo de retorno
Local lLimpaVar := .f.	// Conteudo de retorno

If  !Empty(M->JBK_PERLET) .And.;
	!Empty(M->JBK_TURMA)  .or.;
	(ReadVar() == "M->JBK_TURMA")
	
	dbSelectArea("JBO") // Itens de Curso X Sala
	dbSetOrder(1)		// Curso + Periodo Letivo + Turma + Local + Predio + Andar + Sala
	
	If MsSeek(xFilial("JBO")+cCurso+cPerLet+cHabilitacao+M->JBK_TURMA)

		if lOutCur .and. !Empty( JBO->JBO_OUTCUR )
			Aviso("Turma compartilhada", "Não será permitida inclusão pois esta turma está compartilhando a execução de outro curso."+Chr(13)+Chr(10)+Chr(13)+Chr(10)+"Para maiores detalhes, verifique o cadastro de cursos x salas ou o de cursos vigentes.", {"Ok"}, 2 )
			Return .F.
		endif
		
		dbSelectArea("JBK") // 	Header de Grade de Aulas
		dbSetOrder(1)		// 	Curso + Periodo Letivo + Turma
		
		If MsSeek(xFilial("JBK")+cCurso+cPerLet+cHabilitacao+M->JBK_TURMA)
			Help(' ',1,'ACAA180_08') // Ja existe grade de aula para este curso
			
			lEdita      := .t.
			lRet        := .F.
			lConsultaF3 := .f.
			lLimpaVar   := .t.
		Else
			dbSelectArea("JAS") // Cadastro de Periodo Letivo X Disciplinas
			dbSetOrder(1)   	// Curso + Periodo Letivo + Item
			
			If !dbSeek(xFilial("JAS") + cCurso + cPerLet + cHabilitacao)
				Help(" ", 1, "ACAA180_06")	//	Nao existem disciplinas definidas para este curso no
				
				lRet      := .F.
				lLimpaVar := .t.
				
			Else
				
				If Len(aCols)+IIf(cTipGrd=="1",Len(aColsSeg)+Len(aColsTer)+Len(aColsQua)+Len(aColsQui)+Len(aColsSex)+Len(aColsSab)+Len(aColsDom),0) > 0
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Determina quais folders estarao disponiveis para edicao ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					AC180FldOK()
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Determina quais disciplinas nos acols estao disponiveis para o curso selecionado ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					AC180AltC( cCurso )
				EndIf
				
				If cTipGrd == "1"
					If nFolderIni == 0
						Help(" ", 1, "ACAA180_10")	//	Nenhum dia definido para aula neste curso
						
						lRet := .F.
						
					Else
						If Type("oFolder") == "O"
							oFolder:nOption := nFolderIni
						EndIf
					EndIf
				EndIf
				
			EndIf
			
		EndIf
		
		If lLimpaVar
			
			dbSelectArea("SX3")
			
			MsSeek("JBK")
			
			While !Eof() .And. (X3_ARQUIVO == "JBK")
				If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL
					&(AllTrim(X3_CAMPO)) := Space(TamSx3(AllTrim(X3_CAMPO))[1])
				Endif
				
				SX3 -> ( dbSkip() )
				
			Enddo
			
			If Type("oEnch") == "O"
				oEnch:EnchRefresAll()
			EndIf
			
		EndIf
		
	Else
		Help(' ',1,'ACAA180_09') // Registro nao encontrado na tabela de Cursos X Sala
		
		lRet := .F.
		
	EndIf
	
	If cTipGrd == "1"
		If Type("oGetSeg") == "O"
			if !lRet
				oGetSeg:oBrowse:Disable()
			else
				oGetSeg:oBrowse:Enable()
			endif
		EndIf
	ElseIf cTipGrd == "2"
		If Type("oGet") == "O"
			if !lRet
				oGet:oBrowse:Disable()
			else
				oGet:oBrowse:Enable()
			endif
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o curso nao requer matricula sequencial, mantem a grade sempre ativa.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JAH->( dbSetOrder( 1 ) )
JAH->( dbSeek( xFilial("JAH") + cCurso ) )

if JAH->JAH_MATSEQ == "2" .or. JAH->JAH_TIPO == "005"		// Grade Livre
	M->JBK_ATIVO := "1"  // 1=Sim;2=Nao
else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa o Arquivo JAR (Curriculo x Periodo Letivo) para determinar se a ³
	//³ grade deve ser inicializada como Ativo ou nao.                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JAR")
	dbSetOrder(1)
	MsSeek(xFilial() + cCurso)
	
	If Found() .And. JAR->JAR_PERLET == cPerLet
		M->JBK_ATIVO := "1"  // 1=Sim;2=Nao
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa o Arquivo JBK (Header da Grade de Aulas) para determinar se a   ³
		//³ grade deve ser inicializada como Ativo ou nao.                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("JBK")
		dbSetOrder(1)
		MsSeek(xFilial() + cCurso + cPerLet + cHabilitacao)
		
		While JBK->JBK_FILIAL == xFilial()    .And.;
			JBK->JBK_CODCUR == cCurso       .And.;
			JBK->JBK_PERLET == cPerLet      .And.;
			JBK->JBK_HABILI == cHabilitacao .And. !Eof()
			
			If JBK->JBK_ATIVO == "1"
				M->JBK_ATIVO := "1"  // 1=Sim;2=Nao
			EndIf
			
			dbSelectArea("JBK")
			dbSkip()
		EndDo
	EndIf
Endif
// Atualiza a variavel privada do tipo do curso
cTpCurso := JAH->JAH_TIPO
aEscDia  := {}
aObrig   := {}
lAltLin  := .F.

RestArea(aArea)

Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³AC180AtuV  ³ Autora³ Marco Aurelio         ³Data³ 11/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualiza varivel lConsultaF3 como .T. determinando que o   ³±±
±±³          ³Codigo do Curso foi selecionado a partir da consulta F3    ³±±
±±³          ³e atualiza a variavel M->JBK_CODCUR                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ AC180AtuV() - Chamada a partir do tipo "5" da consulta    ³±±
±±³       	 ³                "JOB" no SXB                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA180 - Academico                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC180AtuV()

M->JBK_CODCUR := JBO->JBO_CODCUR

lConsultaF3 := .t.
lEdita      := .f.

Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³AC180AtuE  ³ Autora³ Marco Aurelio         ³Data³ 11/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualiza varivel lEdita como .T. para possibilitar edicao  ³±±
±±³          ³dos campos chaves quando o campo Codigo do Curso for       ³±±
±±³          ³didgitado e nao selecionado a partir da consulta F3        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ AC180AtuE() - Chamada a partir da clausula WHEN do campo  ³±±
±±³       	 ³                 JBK_CODCUR                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA180 - Academico                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC180AtuE()

If !lConsultaF3 .and. Readvar()=="M->JBK_CODCUR"
	lEdita := .T.
Else
	lConsultaF3 := .f.
EndIf

Return(.t.)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³AC180PeJBO   ³ Autor ³ Marco Aurelio       ³ Data ³ 11/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Pesquisa se o codigo do curso digitado existe no arquivo JBO  ³±±
±±³          ³e limpa as variaveis de memoria								³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ AC180PeJBO() 		                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 											                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAA180                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC180PeJBO()
Local lRet  := .f.
Local aArea := GetArea()
Local nInd  := 0

If !lConsultaF3
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso o Codigo do Curso foi digitado em vez de selecionado pelo F3, libera campos chaves³
	//³ para edicao, limpa conteudo das variaveis da Enchoice e desabilita temporariamente a   ³
	//³ GetDados para manutencao                                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lEdita := .t.
	
	dbSelectArea("SX3")
	MsSeek("JBK")
	
	While !Eof() .And. (X3_ARQUIVO == "JBK")
		
		If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL .And. !AllTrim(X3_CAMPO)$"JBK_CODCUR|JBK_DESC"
			&(AllTrim(X3_CAMPO)) := Space(TamSx3(AllTrim(X3_CAMPO))[1])
		Endif
		
		SX3 -> ( dbSkip() )
		
	Enddo
	
	If cTipGrd == "1"
		oGetSeg:oBrowse:Disable()
	ElseIf cTipGrd == "2"
		oGet:oBrowse:Disable()
	EndIf
EndIf

dbSelectArea("JBO") // Itens de Curso X Sala
dbSetOrder(1)		// Curso + Periodo Letivo + Turma + Local + Predio + Andar + Sala

If MsSeek(xFilial("JBO")+M->JBK_CODCUR)
	
	lRet := .t.
Else
	MsgAlert(STR0098)  // "Não existe Curso x Sala cadastrado."
EndIf

RestArea(aArea)

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ AC180VldH   ³ Autor ³ Marco Aurelio       ³ Data ³ 11/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida o horario selecionado                                  ³±±
±±³          ³Chamada a partir do VALID do campo JBL_CODHOR                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 											                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Chamada a partir do X3_VALID do campo JBL_CODHOR              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC180VldH()
Local lRet		:= .T.
Local lHorasOk	:= .T.
Local nElem		:= 0
Local aDatas	:= {}
Local cDiaSem 	:= Str(If(oFolder:nOption==7,1,oFolder:nOption+1),1)
Local cHora		:= &( ReadVar() )
Local nInd		:= 0
Local nA

if !( Posicione("JAH",1,xFilial("JAH") + M->JBK_CODCUR,"JAH_TIPO") $ AllTrim(GetMv("MV_ACBLGRA")) )
	Return .T.
endif

TRB->( dbSetOrder(3) )
TRB->( dbSeek(M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + M->JBK_TURMA + cDiaSem + GDFieldGet("JBL_ITEM")) )

While TRB->JD2_CODCUR == M->JBK_CODCUR   		.And.;
	TRB->JD2_PERLET == M->JBK_PERLET   		.And.;
	TRB->JD2_HABILI == M->JBK_HABILI   		.And.;
	TRB->JD2_TURMA  == M->JBK_TURMA           .And.;
	TRB->JD2_DIASEM == cDiaSem                .And.;
	TRB->ITEMGRADE  == GDFieldGet("JBL_ITEM") .And. TRB->( !Eof() )
	
	If TRB->EXCLUIR # "1"
		Aadd(aDatas, Dtos(TRB->JD2_DATA))
	EndIf
	
	TRB->( dbSkip() )
	
EndDo

For nInd := 1 To Len(aCols)
	lHorasOk := .t.
	
	If !GDDeleted(nInd)
		
		If 	nInd != n
			
			If 	GDFieldGet("JBL_CODHOR",nInd) == cHora .and.;
				GDFieldGet("JBL_HORA1", nInd) == GDFieldGet("JBL_HORA2")  .and.;
				GDFieldGet("JBL_HORA2", nInd) == GDFieldGet("JBL_HORA2")  .and.;
				GDFieldGet("JBL_CODLOC",nInd) == GDFieldGet("JBL_CODLOC") .and.;
				GDFieldGet("JBL_CODPRE",nInd) == GDFieldGet("JBL_CODPRE") .and.;
				GDFieldGet("JBL_ANDAR", nInd) == GDFieldGet("JBL_ANDAR")  .and.;
				GDFieldGet("JBL_CODSAL",nInd) == GDFieldGet("JBL_CODSAL") .and.;
				GDFieldGet("JBL_DATA1", nInd) == GDFieldGet("JBL_DATA1")  .and.;
				GDFieldGet("JBL_DATA2", nInd) == GDFieldGet("JBL_DATA2")
				
				If !Empty(aDatas)
					For nA := 1 To Len(aDatas)
						If TRB->(dbSeek(M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + M->JBK_TURMA + cDiaSem + GDFieldGet("JBL_ITEM", nLin) + aDatas[nA]))
							lHorasOk := .f.
							Exit
						Else
							If !Empty(GDFieldGet("JBL_DATA1", nInd)) .and. ( (aDatas[nA] >= GDFieldGet("JBL_DATA1", nInd)) .and. (aDatas[nA] <= GDFieldGet("JBL_DATA2", nInd)))
								lHorasOk := .t.
								Exit
							EndIf
						EndIf
					Next nA
				Else
					lHorasOk := .f.
				EndIf
				
				If !lHorasOk
					Help(" ", 1, "ACAA180_01")	// 	Horario ja selecionado na grade deste dia
					lRet := .F.
					Exit
				EndIf
				
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se nao ha sobreposicao de horarios para o mesmo professor.   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (( GDFieldGet("JBL_HORA1") >= GDFieldGet("JBL_HORA2") ) .or.;
				( GDFieldGet("JBL_HORA1") >= GDFieldGet("JBL_HORA1", nLin) .and. GDFieldGet("JBL_HORA1") < GDFieldGet("JBL_HORA2", nLin)) .or.;
				( GDFieldGet("JBL_HORA2") >  GDFieldGet("JBL_HORA1", nLin) .and. GDFieldGet("JBL_HORA2") < GDFieldGet("JBL_HORA2", nLin))) .and.;
				GDFieldGet("JBL_CODLOC", nInd) == GDFieldGet("JBL_CODLOC") .and.;
				GDFieldGet("JBL_CODPRE", nInd) == GDFieldGet("JBL_CODPRE") .and.;
				GDFieldGet("JBL_ANDAR" , nLin) == GDFieldGet("JBL_ANDAR" ) .and.;
				GDFieldGet("JBL_CODSAL", nLin) == GDFieldGet("JBL_CODSAL") .and.;
				GDFieldGet("JBL_DATA1" , nLin) == GDFieldGet("JBL_DATA1" ) .and.;
				GDFieldGet("JBL_DATA2" , nLin) == GDFieldGet("JBL_DATA2" )
				
				
				For nA := 1 To Len(aDatas)
					
					if TRB->(dbSeek(M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + M->JBK_TURMA + cDiaSem + GDFieldGet("JBL_ITEM", nLin) + aDatas[nA]))
						lHorasOk := .f.
						Exit
					EndIf
				Next nA
				
				If !lHorasOk
					Help(" ", 1, "ACAA180_02")	// 	Nao e permitido sobreposicao de horario na grade
					
					GDFieldPut("JBL_HORA1", Space(TamSx3("JBL_HORA1")[1]) )
					GDFieldPut("JBL_HORA2", Space(TamSx3("JBL_HORA2")[1]) )
					
					lRet := .F.
					
					Exit
				EndIf
			EndIf
			
		EndIf
	EndIf
	
Next nA

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³AC180FldOK   ³ Autor ³ Marco Aurelio         ³ Data ³ 12/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Monta array com as folders validas para manutencao considerando ³±±
±±³          ³os dias que terao aulas no curso                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ AC180FldOK()			                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 											                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAA180                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC180FldOK()

Local nInd := 0

aFolderOK  := {}
nFolderIni := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica quais dias da semana que terao aulas no curso para inicializacao ³
//³ correta da Folder														  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nInd:=2 To 8
	
	If AC180VlDia(Str(If(nInd==8,1,nInd),1))
		
		If nFolderIni == 0
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Aponta Folder a ser inicializada ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nFolderIni := ( nInd-1 )
			
		EndIf
		
		Aadd( aFolderOK, {	Iif(nInd==2,"aColsSeg",;
		Iif(nInd==3,"aColsTer",;
		Iif(nInd==4,"aColsQua",;
		Iif(nInd==5,"aColsQui",;
		Iif(nInd==6,"aColsSex",;
		Iif(nInd==7,"aColsSab","aColsDom")))))),;
		nInd-1,;
		Iif(nInd==8,"1",Str(nInd,1)) } )
		
	EndIf
	
Next nInd

Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ AC180VldP   ³ Autor ³ Marco Aurelio       ³ Data ³ 19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica conflitos de horarios/datas para o professor.        ³±±
±±³          ³                                                              ³±±
±±³          ³Regras aplicadas:                                             ³±±
±±³          ³ . Os conflitos sao verificados para horarios e datas que se  ³±±
±±³          ³   cruzam. Com relacao aas datas, tem prioridade os campos    ³±±
±±³          ³   JBL_DATA1 e JBL_DATA2. Nao estando preenchidos, sao usadas ³±±
±±³          ³   as datas do periodo letivo (JAR_DATA1 e JAR_DATA2).        ³±±
±±³          ³                                                              ³±±
±±³          ³ . O professor pode ter conflito de horarios e datas deste que³±±
±±³          ³   todas as aulas conflitantes sejam ministradas na mesma sala³±±
±±³          ³   de aula.                                                   ³±±
±±³          ³                                                              ³±±
±±³          ³ . Se estiver ativado o parametro MV_ACPRFHR, nao sera feita a³±±
±±³          ³   consistencia com outras grades de aula. Somente com a aCols³±±
±±³          ³                                                              ³±±
±±³          ³ . O mesmo professor nao pode ser alocado como professor      ³±±
±±³          ³   titular e substituto para uma mesma aula.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ X3_VALID dos campos JBL_MATPRF, JBL_MATPR2, JBL_MATPR3,      ³±±
±±³          ³ JBL_MATPR4, JBL_MATPR5, JBL_MATPR6, JBL_MATPR7 e JBL_MATPR8  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC180VldP()
Local lRet      := .T.
Local lTemProf  := .T.
Local aProf     := { "JBL_MATPRF", "JBL_MATPR2", "JBL_MATPR3", "JBL_MATPR4", "JBL_MATPR5", "JBL_MATPR6", "JBL_MATPR7", "JBL_MATPR8" }
Local cHora1	:= GDFieldGet("JBL_HORA1")
Local cHora2	:= GDFieldGet("JBL_HORA2")
Local dData1	:= if( !Empty(GDFieldGet("JBL_DATA1")) .and. !Empty(GDFieldGet("JBL_DATA2")), GDFieldGet("JBL_DATA1"), Posicione("JAR",1,xFilial("JAR")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI,"JAR_DATA1") )
Local dData2	:= if( !Empty(GDFieldGet("JBL_DATA1")) .and. !Empty(GDFieldGet("JBL_DATA2")), GDFieldGet("JBL_DATA2"), JAR->JAR_DATA2 )	// Nessa hora o JAR ja esta posicionado
Local cDiaSem	:= Str( if( oFolder:nOption == 7, 1, oFolder:nOption + 1 ), 1 )
Local cMatPrf	:= &( ReadVar() )
Local nProf		:= 0
Local cCampo
Local i, nInd
Local dData3
Local dData4
Local cTipo

If Empty(cMatPrf)
	Return .T.
EndIf

nProf := aScan( aProf, { |x| x $ ReadVar() } )

// Valida se ja esta informado na mesma linha da aCols
if	( GDFieldGet("JBL_MATPRF") == cMatPrf .and. nProf <> 1 ) .or.;
	( GDFieldGet("JBL_MATPR2") == cMatPrf .and. nProf <> 2 ) .or.;
	( GDFieldGet("JBL_MATPR3") == cMatPrf .and. nProf <> 3 ) .or.;
	( GDFieldGet("JBL_MATPR4") == cMatPrf .and. nProf <> 4 ) .or.;
	( GDFieldGet("JBL_MATPR5") == cMatPrf .and. nProf <> 5 ) .or.;
	( GDFieldGet("JBL_MATPR6") == cMatPrf .and. nProf <> 6 ) .or.;
	( GDFieldGet("JBL_MATPR7") == cMatPrf .and. nProf <> 7 ) .or.;
	( GDFieldGet("JBL_MATPR8") == cMatPrf .and. nProf <> 8 )
	
	Aviso( STR0041, STR0042, {"Ok"} )	//"Problema"###"Professor já alocado para esta aula."
	
	lRet := .f.
	
	// Valida se ja esta informado em outra grade de aulas no mesmo dia/horário
Else
	JBL->( dbSetOrder( if( nProf == 1, 2, if( nProf < 4, 3+nProf, 6+nProf ) ) ) )
	cCampo := "JBL->JBL_MATPR" + if( nProf == 1, "F", Str(nProf,1) )
	
	JBL->( dbSeek(xFilial("JBL")+cMatPrf+cDiaSem) )
	
	While JBL->JBL_FILIAL+JBL->(&(cCampo))+JBL->JBL_DIASEM == xFilial("JBL")+cMatPrf+cDiaSem .and. JBL->( !eof() )
		
		// Ignora os registros da grade atual pois devem ser validados com os dados da aCols
		If JBL->JBL_CODCUR+JBL->JBL_PERLET+JBL->JBL_HABILI+JBL->JBL_TURMA == M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA
			JBL->( dbSkip() )
			Loop
		EndIf
		
		dData3 := if( !Empty(JBL->JBL_DATA1) .and. !Empty(JBL->JBL_DATA2), JBL->JBL_DATA1, Posicione("JAR",1,xFilial("JAR")+JBL->JBL_CODCUR+JBL->JBL_PERLET+JBL->JBL_HABILI, "JAR_DATA1") )
		dData4 := if( !Empty(JBL->JBL_DATA1) .and. !Empty(JBL->JBL_DATA2), JBL->JBL_DATA2, Posicione("JAR",1,xFilial("JAR")+JBL->JBL_CODCUR+JBL->JBL_PERLET+JBL->JBL_HABILI, "JAR_DATA2") )
		
		If ACConflit( cHora1, cHora2, JBL->JBL_HORA1, JBL->JBL_HORA2,,, dData1, dData2, dData3, dData4 )
			If GDFieldGet("JBL_CODLOC")+GDFieldGet("JBL_CODPRE")+GDFieldGet("JBL_ANDAR")+GDFieldGet("JBL_CODSAL") <> JBL->( JBL_CODLOC+JBL_CODPRE+JBL_ANDAR+JBL_CODSAL )
				GDFieldGet(Substr(cCampo,5,Len(cCampo))) := TamSX3("JBL_MATPRF")[1] // zera o campo no acols
				If Empty(JBL->JBL_HABILI)
					Aviso( STR0041, STR0043+Alltrim(JBL->JBL_CODCUR)+STR0044+Alltrim(JBL->JBL_PERLET)+STR0045+Alltrim(JBL->JBL_TURMA)+".", {"Ok"} ) //"Problema"###"Há um conflito de horários/datas para este professor no curso "###", período letivo "###", turma "
				Else
					Aviso( STR0041, STR0043+Alltrim(JBL->JBL_CODCUR)+STR0044+Alltrim(JBL->JBL_PERLET)+STR0101+AllTrim(JBL->JBL_HABILI)+STR0045+Alltrim(JBL->JBL_TURMA)+".", {"Ok"} ) //"Problema"###"Há um conflito de horários/datas para este professor no curso "###", período letivo "###", habilitação "###", turma "
				EndIf
				lRet := .F.
				Exit
			EndIf
		EndIf
		
		JBL->( dbSkip() )
	End
	
	If GetMV("MV_ACPRFHR")
		lRet := .T.
	EndIf
EndIf

// Verifica conflitos com a mesma grade na aCols
if lRet
	for i := 1 to len( aCols )
		
		for nInd := 1 to 8
			if nInd == 1
				lTemProf := ( cMatPrf $ GDFieldGet( "JBL_MATPRF", i ) )
			else
				lTemProf := ( cMatPrf $ GDFieldGet( "JBL_MATPR" + Str(nInd,1), i ) )
			endif
			if lTemProf
				exit
			endif
		next nInd

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica tipo. 						                                                   	   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("JAS") // Cadastro de Periodo Letivo X Disciplinas
		dbSetOrder(2)   	// Curso + Periodo Letivo + Item
		If JAS->( !dbSeek( xFilial("JAS") + M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+GDFieldGet("JBL_CODDIS",i)) )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se a disciplina é equivalente.                                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JC8->(dbSetOrder(1))
			JC8->(dbSeek(xFilial("JC8") + GDFieldGet("JBL_CODDIS",i)))

			While JC8->(!Eof())
				If JAS->(dbSeek( xFilial("JAS") + M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI + JC8->JC8_DISC2 ) )
					cTipo := JAS->JAS_TIPO
					Exit
				EndIf
				JC8->(dbSkip())
			EndDo

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se a disciplina é equivalente.                                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JC8->(dbSetOrder(2))
			JC8->(dbSeek(xFilial("JC8") + GDFieldGet("JBL_CODDIS",i)))

			While JC8->(!Eof())
				If JAS->(dbSeek( xFilial("JAS") + M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI + JC8->JC8_DISC1 ) )
					cTipo := JAS->JAS_TIPO
					Exit
				EndIf
				JC8->(dbSkip())
			EndDo
		Else
			cTipo := JAS->JAS_TIPO
		EndIf
        	
	   	if i <> n .and. !AC060NPres( M->JBK_CODCUR, M->JBK_CODCUR, GDFieldGet("JBL_CODDIS",i) , GDFieldGet("JBL_CODDIS") ) .and. ( JBL->(FieldPos("JBL_MODALI")) == 0 .or. (GDFieldPos("JBL_MODALI") > 0 .and. GdFieldGet("JBL_MODALI") $ "  /01") ) .and.;
		  	cTipo == "1" .and. lTemProf .and.;
		 	GDFieldGet("JBL_CODLOC",i)+GDFieldGet("JBL_CODPRE",i)+GDFieldGet("JBL_ANDAR",i)+GDFieldGet("JBL_CODSAL",i) <> ;
		  	GDFieldGet("JBL_CODLOC")+GDFieldGet("JBL_CODPRE")+GDFieldGet("JBL_ANDAR")+GDFieldGet("JBL_CODSAL") .and. AC180ChkHr( i, cHora1, cHora2, dData1, dData2 )
			
			lRet := .F.
			Aviso( STR0041, STR0046+Alltrim(Str(i))+".", {"Ok"} ) //"Problema"###"Estes horários/datas informados conflitam com os horários/datas da linha "
		
		endif
	next i
endif

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ WEBGRA      ³ Autor ³ Marco Pichiliani    ³ Data ³ 26/03/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function WEBGRA(cCurso,cTurma,cPerLet,aHeader,lWeb,cHabilitacao)

Local aRetorno:= {}
Local aAuxRet := {}
Local aPrfRet := {}
Local nContador:= 0
Local nA:= 0
Local nD:= 0
Local cLocUni:= ''
Local cPredio:= ''
Local cSala  := ''
Local cProf  := ''
Local nInd := 0 
Local aCampo := {}
Local bCampo	:= {|nCpo| Field(nCpo)}
Local cItem := StrZero( 0, TamSX3("JBL_ITEM")[1] )
/* Loop Geral */

For nContador:= 1 to 7
	cItem := StrZero(0,TamSX3("JBL_ITEM")[1])
	dbSelectArea("JBL") // Itens da Grade de Aulas
	dbSetOrder(3)		// Curso + Periodo Letivo + Turma + Dia da Semana + Item
	
	aAuxRet:= {}
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Folder:[nContador]                                            ³
	//³	1=Domingo;2=Segunda;3=Terca;4=Quarta;5=Quinta;6=Sexta;7=Sabado³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If dbSeek(xFilial("JBL") + cCurso+cPerLet+cHabilitacao+cTurma+STR(nContador,1))
		While JBL->JBL_FILIAL+JBL->JBL_CODCUR+JBL->JBL_PERLET+JBL->JBL_HABILI+JBL->JBL_TURMA+JBL->JBL_DIASEM == xFilial("JBL")+cCurso+cPerLet+cHabilitacao+cTurma+STR(nContador,1)
			cItem := Soma1( cItem )
			If lWeb
				// Para a Web , Alguns Dados a mais são necessários...
				
				// Primeiro o nome da Materia...
				cNomeMat := Posicione("JAE",1,xFilial("JAE")+JBL->(JBL_CODDIS), "JAE_DESC")
				
				// Agora os nomes e e-mail dos 8 possiveis professores desta materia
				for nInd := 1 to 8
					cProf := iif( nInd == 1, JBL->JBL_MATPRF, FieldGet( FieldPos( "JBL->JBL_MATPR" + Str(nInd,1) ) ) )
					Aadd( aPrfRet, { Posicione("SRA",1,xFilial("SRA")+cProf, "RA_NOME" ), Posicione("SRA",1,xFilial("SRA")+cProf, "RA_EMAIL") } )
				next nInd
				
				// Agora o  local	(unidade )
				cLocUni:= Posicione("JA3",1,xFilial("JA3")+JBL->JBL_CODLOC,"JA3_DESLOC")
				
				// Predio da aula
				cPredio:=Posicione("JA4",1,xFilial("JA4")+JBL->JBL_CODLOC+JBL->JBL_CODPRE+JBL->JBL_ANDAR,"JA4_DESPRE")
				
				// Sala da aula
				cSala:= Posicione("JA5",1,xFilial("JA5")+JBL->JBL_CODLOC+JBL->JBL_CODPRE+JBL->JBL_ANDAR+JBL->JBL_CODSAL,"JA5_DESCSA")
				
				AADD(aAuxRet,{cPerLet,JBL->JBL_HORA1,JBL->JBL_HORA2,cNomeMat,aPrfRet[1,1],aPrfRet[1,2],aPrfRet[2,1],aPrfRet[2,2],;
				aPrfRet[3,1],aPrfRet[3,2],cLocUni,cPredio,JBL->JBL_TURMA,JBL->JBL_ANDAR,cSala,JBL->JBL_CODDIS,aPrfRet[4,1],;
				aPrfRet[4,2],aPrfRet[5,1],aPrfRet[5,2],aPrfRet[6,1],aPrfRet[6,2],aPrfRet[7,1],aPrfRet[7,2],aPrfRet[8,1],aPrfRet[8,2]} )
				
			Else
				
				Aadd(aAuxRet,Array(Len(aHeader) + 1))
				JBO->(DbSetOrder(1))
				if nOpc = 3 // inclusão
					JBO->(DbSeek(xFilial("JBO")+mv_par01+mv_par02+mv_par03+mv_par04 ) )
				EndIf
				For nA := 1 To Len(aHeader)
					If aHeader[nA,10] != "V"
						If AllTrim(aHeader[nA][2]) == "JBL_CODLOC"
					   		aAuxRet[Len(aAuxRet)][nA]:= If (nOpc == 3,JBO->JBO_CODLOC,JBL->JBL_CODLOC)
					 	Elseif AllTrim(aHeader[nA][2]) == "JBL_CODPRE" 
					   		aAuxRet[Len(aAuxRet)][nA]:= If (nOpc == 3,JBO->JBO_CODPRE,JBL->JBL_CODPRE)
					 	Elseif AllTrim(aHeader[nA][2]) == "JBL_ANDAR" 
					   		aAuxRet[Len(aAuxRet)][nA]:= If (nOpc == 3,JBO->JBO_ANDAR,JBL->JBL_ANDAR)
					  	Elseif AllTrim(aHeader[nA][2]) == "JBL_CODSAL" 
					   		aAuxRet[Len(aAuxRet)][nA]:= If (nOpc == 3,JBO->JBO_CODSAL,JBL->JBL_CODSAL) 
					  	Else 
					 		aAuxRet[Len(aAuxRet)][nA] := FieldGet(FieldPos(aHeader[nA][2]))
						endif
					Else
						If AllTrim(aHeader[nA][2])== "JBL_DLOCAL"
							aAuxRet[Len(aAuxRet)][nA]:= If (nOpc == 3,Posicione("JA3",1,xFilial("JA3")+JBO->JBO_CODLOC, "JA3_DESLOC"),Posicione("JA3",1,xFilial("JA3")+JBL->JBL_CODLOC, "JA3_DESLOC"))
						Elseif AllTrim(aHeader[nA][2])== "JBL_DPREDI"
							aAuxRet[Len(aAuxRet)][nA]:= If (nOpc == 3,Posicione("JA4",1,xFilial("JA4")+JBO->JBO_CODLOC+JBO->JBO_CODPRE+JBO->JBO_ANDAR, "JA4_DESPRE"),Posicione("JA4",1,xFilial("JA4")+JBL->JBL_CODLOC+JBL->JBL_CODPRE+JBL->JBL_ANDAR, "JA4_DESPRE"))
						Elseif AllTrim(aHeader[nA][2])== "JBL_DSALA"
							aAuxRet[Len(aAuxRet)][nA]:= If (nOpc == 3,Posicione("JA5",1,xFilial("JA5")+JBO->JBO_CODLOC+JBO->JBO_CODPRE+JBO->JBO_ANDAR+JBO->JBO_CODSAL, "JA5_DESCSA"),Posicione("JA5",1,xFilial("JA5")+JBL->JBL_CODLOC+JBL->JBL_CODPRE+JBL->JBL_ANDAR+JBL->JBL_CODSAL, "JA5_DESCSA"))
						Else
							aAuxRet[Len(aAuxRet)][nA] := CriaVar(aHeader[nA,2],.T.)  
						Endif
					EndIf
				Next nA
				
				aAuxRet[Len(aAuxRet)][Len(aHeader) + 1] := .F.
				
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gera dados no TRB referente a datas de aulas especificas ³
			//³                                                          ³
			//³ Ordem: Curso+Periodo+Turma+Dia da Semana+Item            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JD2->( dbSetorder(1) )
			JD2->( dbSeek(xFilial("JD2")+JBL->(JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_DIASEM+JBL_ITEM) ))
			
			While JD2->( JD2->JD2_FILIAL+JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_DIASEM+JD2_ITEM) == JBL->( xFilial("JD2")+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_DIASEM+JBL_ITEM )
				
				RecLock("TRB",.T.)
/*				
				TRB->JD2_CODCUR := JD2->JD2_CODCUR
				TRB->JD2_PERLET := JD2->JD2_PERLET
				TRB->JD2_HABILI := JD2->JD2_HABILI
				TRB->JD2_TURMA  := JD2->JD2_TURMA
				TRB->JD2_DIASEM := JD2->JD2_DIASEM
				TRB->JD2_CODDIS := JD2->JD2_CODDIS
				TRB->JD2_CODLOC := JD2->JD2_CODLOC
				TRB->JD2_CODPRE := JD2->JD2_CODPRE
				TRB->JD2_ANDAR  := JD2->JD2_ANDAR
				TRB->JD2_CODSAL := JD2->JD2_CODSAL
				TRB->JD2_DATA   := JD2->JD2_DATA
				TRB->JD2_HORA1  := JD2->JD2_HORA1
				TRB->JD2_HORA2  := JD2->JD2_HORA2
				TRB->ITEMGRADE  := JD2->JD2_ITEM
*/				
				TRB->EXCLUIR	:= "2"
				For nD := 1 To JD2->( FCount() )
					If "JD2_ITEM" $ JD2->(Field(nD))
						TRB->ITEMGRADE  := JD2->JD2_ITEM 
					Else
						TRB->( FieldPut(nD, JD2->&(Eval(bCampo, nD))) )
					EndIf
				Next nD

				TRB->( MsUnLock() )
				
				JD2->( dbSkip() )
				
			Enddo
			
			// alimenta o array aPerDis
			if aScan( aPerDis, {|x| x[1] == JBL->JBL_CODDIS } ) == 0
				aAdd( aPerDis, {JBL->JBL_CODDIS, JBL->JBL_DATA1, JBL->JBL_DATA2} )
			endif
			
			dbSelectArea("JBL") // Itens da Grade de Aulas
			JBL->(dbSkip())
			
		EndDo
		
	Else
		
		If lWeb
			AADD(aAuxRet,'')
		Else
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se nao houver dados, adiciona um elemento em branco ao aCols.             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			Aadd(aAuxRet, Array(Len(aHeader) + 1))
			
			AEval(aHeader, {|aCampo, nI| aAuxRet[1][nI] := JBL->(CriaVar(aHeader[nI][2],.T.))})
			
			aAuxRet[Len(aAuxRet)][Len(aHeader) + 1] := .F.
			aAuxRet[Len(aAuxRet)][aScan(aHeader,{|x| AllTrim(x[2]) == "JBL_ITEM" })] := StrZero(1, TamSX3("JBL_ITEM")[1])
			
		Endif
	EndIf
	aAdd( aRetorno, aClone( aAuxRet ) )
Next

Return aRetorno
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ WEBGRAluno  ³ Autor ³ Marcos Alves        ³ Data ³ 16/04/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³  Grade de aulas do Aluno                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³WEBGRAluno(cNumRa,cCurso,cTurma,cPerLet,lWeb)                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cNumRa  -> Ra do Aluno      									³±±
±±³          ³ cCurso  -> Curso do Aluno   									³±±
±±³          ³ cTurma  -> Turma do Aluno                                  	³±±
±±³          ³ cPerLet -> Periodo Letino                                  	³±±
±±³          ³ lWeb    -> lWeb := .T., processa para WEB                  	³±±
±±³          ³            lWeb := .F., processa para ERP                  	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAESP                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function WEBGRAluno(cNumRa,cCurso,cTurma,cPerLet,lWeb, cHabilitacao)

Local aAuxRet := {}
Local cDiaSem := ''
Local cNmPrf1 := ''
Local cEmPrf1 := ''
Local cLocUni := ''
Local cPredio := ''
Local cSala   := ''
Local cCodPrf := ''
Local cSituac := ''
Local cDia    := ''

//Redefe a variavel com seu tamanho correto
cNumRa  	 := Padr(cNumRa ,TamSx3("JC7_NUMRA")[1])
cCurso  	 := Padr(cCurso ,TamSx3("JC7_CODCUR")[1])
cPerLet 	 := Padr(cPerLet,TamSx3("JC7_PERLET")[1])
cHabilitacao := Padr(cHabilitacao ,TamSx3("JC7_HABILI")[1])
cTurma  	 := Padr(cTurma ,TamSx3("JC7_TURMA")[1])

dbSelectArea('JC7')
dbSetorder(1)
If dbSeek(xFilial("JC7") +cNumRa+cCurso+cPerLet+cHabilitacao+cTurma)
	While JC7->(JC7_FILIAL + JC7_NUMRA + JC7_CODCUR + JC7_PERLET + JC7_HABILI + JC7_TURMA) == xFilial("JC7")+cNumRa+cCurso+cPerLet+cHabilitacao+cTurma
		// Listar somente as disciplinas com situacao: Adaptacao;Dependencia;Tutoria;Normal
		If JC7->JC7_SITDIS $ "001;002;006;010" .And. lWeb
			cDiaSem	:= JC7->JC7_DIASEM
			cSituac	:= Tabela("F3", JC7->JC7_SITDIS, .F.)
			cNomeMat:= Posicione("JAE",1,xFilial("JAE")+JC7->JC7_DISCIP, "JAE_DESC")
			cCodPrf := Posicione("JBL",4,xFilial("JBL")+JC7->JC7_DISCIP+JC7->JC7_CODCUR+JC7->JC7_PERLET+JC7->JC7_HABILI+JC7->JC7_TURMA, "JBL_MATPRF")
			cNmPrf1 := Posicione("SRA",1,xFilial("SRA")+cCodPrf, "RA_NOME")
			cEmPrf1 := Posicione("SRA",1,xFilial("SRA")+cCodPrf, "RA_EMAIL")
			cLocUni := Posicione("JA3",1,xFilial("JA3")+JC7->JC7_CODLOC,"JA3_DESLOC")
			cPredio	:= Posicione("JA4",1,xFilial("JA4")+JC7->JC7_CODLOC+JC7->JC7_CODPRE+JC7->JC7_ANDAR,"JA4_DESPRE")
			cSala	:= Posicione("JA5",1,xFilial("JA5")+JC7->JC7_CODLOC+JC7->JC7_CODPRE+JC7->JC7_ANDAR+JC7->JC7_CODSAL,"JA5_DESCSA")
			If Val(JC7->JC7_DIASEM) == 1
				cDia := STR0017 //"Domingo"
			ElseIf Val(JC7->JC7_DIASEM) == 2
				cDia := STR0011 //"Segunda"
			ElseIf Val(JC7->JC7_DIASEM) == 3
				cDia := STR0012 //"Terca"
			ElseIf Val(JC7->JC7_DIASEM) == 4
				cDia := STR0013 //"Quarta"
			ElseIf Val(JC7->JC7_DIASEM) == 5
				cDia := STR0014 //"Quinta"
			ElseIf Val(JC7->JC7_DIASEM) == 6
				cDia := STR0015 //"Sexta"
			ElseIf Val(JC7->JC7_DIASEM) == 7
				cDia := STR0016 //"Sabado"
			EndIf
			AADD(aAuxRet,{	JC7->JC7_DIASEM,;   //01
			cPerLet        ,;   //02
			JC7->JC7_HORA1 ,;   //03
			JC7->JC7_HORA2 ,;   //04
			cNomeMat       ,;   //05
			cNmPrf1        ,;   //06
			cEmPrf1        ,;   //07
			cLocUni        ,;   //08
			cPredio        ,;   //09
			JC7->JC7_TURMA ,;   //10
			JC7->JC7_ANDAR ,;   //11
			cSala          ,;   //12
			JC7->JC7_DISCIP,;   //13
			cCodPrf        ,;   //14
			cSituac        ,;   //15
			cDia           } )  //16
		EndIf
		JC7->(dbSkip())
	End
	// Ordena o array por ordem do dia da semana + horario inicial da aula
	aSort(aAuxRet,,,{|X,Y| X[1]+X[3]<Y[1]+Y[3]})
EndIf

Return aAuxRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ WEBHistAluno³ Autor ³ Marcos Alves        ³ Data ³ 19/04/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Historico parcial do aluno                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ WEBHistAluno(cNumRa,cCurso,cTurma,cPerLet,lWeb)              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cNumRa  -> Ra do Aluno      									³±±
±±³          ³ cCurso  -> Curso do Aluno   									³±±
±±³          ³ cTurma  -> Turma do Aluno                                  	³±±
±±³          ³ cPerLet -> Periodo Letino                                  	³±±
±±³          ³ lWeb    -> lWeb := .T., processa para WEB                  	³±±
±±³          ³            lWeb := .F., processa para ERP                  	³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³  SIGAESP                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function WEBHistAluno(cNumRa,cCurso,cTurma,cPerLet,lWeb, cHabili )

Local aAuxRet   := {}
Local cNomemat  := ''
Local nFaltas   := 0
Local aGrade    := {}
Local cPeriodo  := ""
Local cPeriodo2 := ""
Local cSituacao := ""
Local nTam      := 0
Local i         := 0
Local aSx3Box   := RetSx3Box( Posicione("SX3", 2, "JC7_SITUAC", "X3CBox()" ),,, 1 )
Local nTotFal	:= 0    // total de aulas da disciplina
Local lSubTur   := JBE->( FieldPos( "JBE_SUBTUR" ) ) > 0
Local cGrade	:= "" // tipo de grade de aula
Local aAulas    := {} // array com todas as aulas da disciplina

Default cHabili := "" 



//Redefe a variavel com seu tamanho correto
cNumRa  := Padr(cNumRa ,TamSx3("JC7_NUMRA")[1])
cCurso  := Padr(cCurso ,TamSx3("JC7_CODCUR")[1])
cPerLet := Padr(cPerLet,TamSx3("JC7_PERLET")[1])
cTurma  := Padr(cTurma ,TamSx3("JC7_TURMA")[1])
cHabili := Padr(cHabili ,TamSx3("JC7_HABILI")[1])

JC7->(dbSetorder(1))    // JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+...
JAR->(dbSetorder(1))	// JAR_FILIAL+JAR_CODCUR+JAR_PERLET+JAR_HABILI
JBE->(dbSetorder(1))
JAE->(dbSetorder(1))
JCH->(dbSetOrder(2))
JAY->(DbSetOrder(1)) //JAY_FILIAL, JAY_CURSO, JAY_VERSAO, JAY_PERLET, JAY_HABILI, JAY_CODDIS, R_E_C_N_O_, D_E_L_E_T_
JAH->(DbSetOrder(1)) //JAH_FILIAL, JAH_CODIGO, R_E_C_N_O_, D_E_L_E_T_


aGrade := w_RetHISTWEB(cNumRA, cCurso, "", cHabili)

nTam   := len(aGrade)

//Verificando se a materia do curso esta com o status  1=Cursando; 2=Aprovad; 8=Dispensado
If nTam > 0
	
	for i := 1 to nTam
		
		// Tipo da situacao da materia
		// 1=Cursando
		// 2=Aprovado
		// 3=Reprovado por Nota
		// 4=Reprovado por Falta
		// 5=Reprovado por Nota e Falta
		// 6=Exame
		// 7=Trancado
		// 8=Dispensado
		
		
		// Primeiro o nome da Materia...
		cNomeMat := Posicione("JAE",1,xFilial("JAE")+if(len(aGrade[i])>13 .and. !empty(aGrade[i][14]),aGrade[i][14],aGrade[i][5]), "JAE_DESC")
		
		// Periodos do Curso Vigente
		JAR->( dbSeek( xFilial("JAR")+aGrade[i][2]+aGrade[i][3]+aGrade[i][8] ) )
		
		//Curso vigente
		JAH->( dbSeek( xFilial("JAH")+aGrade[i][2] ))
		
		//  Carga Horaria  ( JAE_CARGA )
		JAE->(dbSeek(xFilial('JAE')+aGrade[i][5]  ))
		
		//Disciplinas do curso
		JAY->( DbSeek(XFILIAL("JAY") + JAH->JAH_CURSO + JAH->JAH_VERSAO + aGrade[i][3]+aGrade[i][8]+aGrade[i][5]))			
		
		nFaltas := 0
		JCH->(dbSeek(xFilial("JCH")+aGrade[i][1]+aGrade[i][2]+aGrade[i][3]+aGrade[i][8]+aGrade[i][4]+aGrade[i][5]))
		
		While !JCH->( eof() ) .and. xFilial("JCH")+aGrade[i][1]+aGrade[i][2]+aGrade[i][3]+aGrade[i][8]+aGrade[i][4]+aGrade[i][5] == ;
			JCH->JCH_FILIAL+JCH->JCH_NUMRA+JCH->JCH_CODCUR+JCH->JCH_PERLET+JCH->JCH_HABILI+JCH->JCH_TURMA+JCH->JCH_DISCIP
			
			If JCH->JCH_TIPO != "2"
				nFaltas += JCH->JCH_QTD
			EndIf
			
			JCH->(DbSkip())
			
		EndDo
		
		// Periodo e ano Letivo ( JBE->JBE_ANOLET+JBE->JBE_PERIOD )
		JBE->(dbSeek(xFilial('JBE')+cNumRa+aGrade[i][2]+aGrade[i][3]+aGrade[i][8]+aGrade[i][4]))
		
		cPeriodo  := Alltrim( Str( Val( JAR->JAR_PERIOD ), 2, 0 ) )
		cPeriodo2 := Alltrim( Str( Val( JAR->JAR_PERLET ), 2, 0 ) )

		If aGrade[i][6] == '99'
			cSituacao := STR0039
		Else                             
			If aGrade[i][6] $ '79A' //Trancado, cancelado, a cursar
				cSituacao := Upper(AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = 'A' } )][3] ))	// descricao da situacao A Cursar.				
			ElseIf aGrade[i][6] $ '16' //Cursando, Exame  
				cSituacao := Upper(AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = '1' } )][3] ))	// descricao da situacao Cursando.							
			ElseIf  aGrade[i][6] $ '35' // Reprovado nota, reprovado exame
				cSituacao := Upper(AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = '3' } )][3] ))	// descricao da situacao Reprovado Nota.										
			Else   
				cSituacao := Upper(AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = aGrade[i][6] } )][3] ))	// descricao da situacao.
			EndIf	
		EndIf
		nTotfal := 0               
		aAulas  := {}
		cGrade := A590BuscaGrade(aGrade[i][2])
		aAulas:= ACAulas( aGrade[i][2], aGrade[i][3], aGrade[i][4], aGrade[i][8],aGrade[i][5], JAR->JAR_DATA1, JAR->JAR_DATA2, Iif(lSubtur,JBE->JBE_SUBTUR,"" ),, cGrade, .T., JAR->JAR_APFALT)     
		aEval( aAulas, {|x| nTotfal += x[3] } )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ponto de entrada para permitir alterar a descrição da alteração no histórico parcial³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if ExistBlock("ACWHISPARC")
			cSituacao := ExecBlock("ACWHISPARC", .F., .F., { cSituacao } )
		endif
		
		If JAY->JAY_STATUS == '1' .Or. (JAY->JAY_STATUS == '2' .and. !aGrade[i][6] $ '79')
		
			AADD(aAuxRet,{if(len(aGrade[i])>10 .and. !empty(aGrade[i][11]),aGrade[i][11],aGrade[i][3]),; //01
	   		cNomeMat,;    //02
	   		JAR->JAR_ANOLET+cPeriodo,; //03
	   		(((nTotfal-nFaltas)/nTotfal)*100),; //04
	   		aGrade[i][7],;//05
	   		JAE->JAE_CARGA,;//06
	   		cSituacao,;//07
	  		JBE->JBE_ANOLET,;//08
	  		JAR->JAR_DPERLET,;//09
	  		JAR->JAR_PERIOD,;//10
	  		JBE->JBE_ANOLET,;//11
	  		aGrade[i][5],;//12
	  		aGrade[i][9],;//13
	  		JAR->JAR_ANOLET+cPeriodo2,;  //14
	  		aGrade[i][8]} )//15
		EndIf
	next i
	
EndIf
//Ordena o Array por periodo
if len(aAuxRet) > 0
	aAuxRet := aSort( aAuxRet,,,{|X,Y| X[1]+X[3]+X[2]<Y[1]+Y[3]+Y[2]} )
endif
Return aAuxRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ WEBFProf    ³ Autor ³ Marcos Alves        ³ Data ³ 20/04/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Faltas do professor mes a mes                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ WEBFProf(cNumRa,nAno,lWeb)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cNumRa  -> Ra do Professor                                   ³±±
±±³          ³ nAno    -> Curso do Aluno   									³±±
±±³          ³ lWeb    -> lWeb := .T., processa para WEB                  	³±±
±±³          ³            lWeb := .F., processa para ERP                  	³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³  SIGAESP                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function WEBFProf(cNumRa,nAno,lWeb)

Local aAuxMes  := {}

aSize(aAuxMes,12)
Afill(aAuxMes,0)

//Redefe a variavel com seu tamanho correto
cNumRa  := Padr(cNumRa ,TamSx3("JBY_MATPRF")[1])

JBY->(dbSetorder(1))
JBL->(dbSetorder(2))
If JBY->(dbSeek(xFilial('JBY')+cNumRA+strzero(nAno,4)))
	While JBY->JBY_FILIAL+JBY->JBY_MATPRF+StrZero(Year(JBY->JBY_DATA),4) == xFilial('JBY')+cNumRA+StrZero(nAno,4).And. !JBY->(Eof())
		If JBY->JBY_TIPO <> "2"
			aAuxMes[Month(JBY->JBY_DATA)] ++
		EndIf
		JBY->(dbSkip())
	End
EndIf

Return aAuxMes

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ WEBFAulas   ³ Autor ³ Marcos Alves        ³ Data ³ 20/04/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Faltas do professor mes a mes                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ WEBFAulas(cNumRa,nAno,lWeb)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cNumRa  -> Ra do Professor                                   ³±±
±±³          ³ nAno    -> Curso do Aluno   									³±±
±±³          ³ lWeb    -> lWeb := .T., processa para WEB                  	³±±
±±³          ³            lWeb := .F., processa para ERP                  	³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³  SIGAESP                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function WEBFAulas(cNumRa,nAno,nMes,lWeb)

Local aAuxRet  := {}
Local cNomeMat := ''
Local cNomeCur := ''
Local cUnidade := ''
Local cQuery   := Space(1)
Local cSemestr := Space(1)

default nMes := 0
default nAno := 0

//Redefe a variavel com seu tamanho correto
cNumRa  := Padr(cNumRa ,TamSx3("JBY_MATPRF")[1])

cQuery:="SELECT JBY.JBY_MATPRF, JBY.JBY_DATA,JBL.JBL_TURMA,JBY.JBY_HORA1,JBY.JBY_HORA2,"
cQuery+="JAR.JAR_PERIOD,JBL.JBL_CODDIS,JBL.JBL_CODCUR,JBL.JBL_PERLET,JBL.JBL_HABILI "
cQuery+="FROM "
cQuery+= " "+RETSQLNAME("JBY")+' JBY, '
cQuery+= " "+RETSQLNAME("JBL")+' JBL, '
cQuery+= " "+RETSQLNAME("JAR")+' JAR '
cQuery+="WHERE  JBY.JBY_TIPO <> '2'          AND "
cQuery+="(JBY.JBY_MATPRF    = JBL.JBL_MATPRF OR  "
cQuery+="JBY.JBY_MATPRF     = JBL.JBL_MATPR2 OR  "
cQuery+="JBY.JBY_MATPRF     = JBL_MATPR3)    AND "
cQuery+="JBY.JBY_DIASEM     = JBL.JBL_DIASEM AND "
cQuery+="JBY.JBY_CODHOR     = JBL.JBL_CODHOR AND "
cQuery+="JBY.JBY_HORA1      = JBL.JBL_HORA1  AND "
cQuery+="JBY.JBY_HORA2      = JBL.JBL_HORA2  AND "
cQuery+="JBL.JBL_CODCUR     = JAR.JAR_CODCUR AND "
cQuery+="JBL.JBL_PERLET     = JAR.JAR_PERLET AND "
cQuery+="JBL.JBL_HABILI     = JAR.JAR_HABILI AND "
cQuery+="JBY.D_E_L_E_T_ <> '*' AND "

if nAno > 0
	cQuery+=" JBY.JBY_DATA >= " + ValToSql( Str( nAno, 4, 0 ) + "0101" )  + " AND "   // de janeiro
	cQuery+=" JBY.JBY_DATA <= " + ValToSql( Str( nAno, 4, 0 ) + "1231" )  + " AND "   // a  dezembro
endif

if nMes > 0
	if nAno > 0
		cQuery+=" JBY.JBY_DATA >= "+ ValToSql( Str( nAno, 4, 0 ) + Str( nMes, 2, 0 ) + "01" )+ " AND "
		cQuery+=" JBY.JBY_DATA <= "+ ValToSql( dtos( LastDay( stod( Str( nAno, 4, 0 ) + Str( nMes, 2, 0 ) + "01" )  ) )  )
	else
		cQuery+=" JBY.JBY_DATA >= "+ ValToSql( "2000"  + Str( nMes, 2, 0 ) + "01" )+ " AND "
		cQuery+=" JBY.JBY_DATA <= "+ ValToSql( dtos( LastDay( stod( "2000" + Str( nMes, 2, 0 ) + "01" )  ) )  )
	endif
endif

cQuery+="ORDER BY JBY_MATPRF,JBY_DATA, JBY_HORA1"

CLOSE QUERY "WEBFAulas"
OPEN QUERY cQuery ALIAS "WEBFAulas"
TcSetField("WEBFAulas","JBY_DATA","D")

While !Eof()
	if WEBFAulas->JBY_MATPRF <> cNumRA
		dbSkip()
		loop
	endif
	
	If Month(WEBFAulas->JBY_DATA)>0 .and. Month(WEBFAulas->JBY_DATA)<=6
		cSemestr:="01"
	Else
		cSemestr:="02"
	EndIf
	If WEBFAulas->JAR_PERIOD==cSemestr
		// Primeiro o nome da Materia...
		cNomeMat := Posicione("JAE",1,xFilial("JAE")+WEBFAulas->JBL_CODDIS, "JAE_DESC")
		// Primeiro o nome do Curso...
		cNomeCur := Alltrim(Posicione("JAH",1,xFilial("JAH")+WEBFAulas->JBL_CODCUR,"JAH_DESC"))
		cUnidade := Alltrim(Posicione("JAH",1,xFilial("JAH")+WEBFAulas->JBL_CODCUR,"JAH_UNIDAD"))
		cUnidade := AllTrim(Posicione("JA3",1,xFilial("JA3")+cUnidade,"JA3_DESLOC"))
		AADD(aAuxRet,{WEBFAulas->JBY_DATA,cNomeCur, cNomeMat,WEBFAulas->JBL_TURMA,WEBFAulas->JBY_HORA1,;
		WEBFAulas->JBY_HORA2,WEBFAulas->JBL_PERLET,cUnidade,WEBFAulas->JBL_HABILI})
	EndIf
	
	dbSkip()
	
EndDo

Return aAuxRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ AC180VerL   ³ Autor ³ Marco Aurelio       ³ Data ³ 16/05/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Adapta dados referente ao local informado para todas as       ³±±
±±³          ³da disciplina na grade.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³VALID dos campos JBL_CODLOC, JBL_CODPRE, JBL_ANDAR, JBL_CODSAL³±±
±±³          ³VALID dos campos JD2_CODLOC, JD2_CODPRE, JD2_ANDAR, JD2_CODSAL³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC180VerL()
Local lRet		:= .T.
Local cDiaSem
Local lSeek
Local cDiscip
Local cCodLoc
Local cCodPre
Local cAndar
Local cCodSal
Local cHora1
Local cHora2
Local cValor := &( ReadVar() )
Local nPosB
Local nPosV
Local i

If Type( "cTipGrd" ) == "C" .And. cTipGrd == "1"
	// Verifica a existencia dos campos
	if "JBL_CODLOC" $ ReadVar()
		lRet := ExistCpo( "JA3", cValor )
	elseif "JBL_CODPRE" $ ReadVar()
		lRet := ExistCpo( "JA4", GDFieldGet("JBL_CODLOC")+cValor )
	elseif "JBL_ANDAR" $ ReadVar()
		lRet := ExistCpo( "JA5", GDFieldGet("JBL_CODLOC")+GDFieldGet("JBL_CODPRE")+cValor )
	elseif "JBL_CODSAL" $ ReadVar()
		lRet := ExistCpo( "JA5", GDFieldGet("JBL_CODLOC")+GDFieldGet("JBL_CODPRE")+GDFieldGet("JBL_ANDAR")+cValor )
	endif
	
	if lRet
		if "JBL_CODLOC" $ ReadVar() .and. &(ReadVar()) <> Posicione("JAH",1,xFilial("JAH")+M->JBK_CODCUR,"JAH_UNIDAD")
			MsgAlert(STR0040)  // "Esse Local não está relacionado ao curso vigente."
		endif
		
		cDiaSem	:= Str( If( oFolder:nOption == 7, 1, oFolder:nOption + 1 ), 1 )
		cDiscip	:= GDFieldGet("JBL_CODDIS")
		cCodLoc	:= GDFieldGet("JBL_CODLOC")
		cCodPre	:= GDFieldGet("JBL_CODPRE")
		cAndar	:= GDFieldGet("JBL_ANDAR")
		cCodSal	:= GDFieldGet("JBL_CODSAL")
		cHora1	:= GDFieldGet("JBL_HORA1")
		cHora2	:= GDFieldGet("JBL_HORA2")
		
		dbSelectArea("JAS") // Cadastro de Periodo Letivo X Disciplinas
		dbSetOrder(2)   	// Curso + Periodo Letivo + Item
		If JAS->( !dbSeek( xFilial("JAS") + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + cDiscip) )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se a disciplina é equivalente.                                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JC8->(dbSetOrder(1))
			JC8->(dbSeek(xFilial("JC8") + cDiscip))

			While JC8->(!Eof())
				If JAS->(dbSeek( xFilial("JAS") + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + JC8->JC8_DISC2 ) )
					lEscDia := If(JAS->JAS_ESCDIA == "1", .T., .F.)
					Exit
				EndIf
				JC8->(dbSkip())
			EndDo

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se a disciplina é equivalente.                                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JC8->(dbSetOrder(2))
			JC8->(dbSeek(xFilial("JC8") + cDiscip))

			While JC8->(!Eof())
				If JAS->(dbSeek( xFilial("JAS") + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + JC8->JC8_DISC1 ) )
					lEscDia := If(JAS->JAS_ESCDIA == "1", .T., .F.)
					Exit
				EndIf
				JC8->(dbSkip())
			EndDo
		Else
			lEscDia := If(JAS->JAS_ESCDIA == "1", .T., .F.)				
		EndIf

		// Quando altera-se o local, zera-se o predio, andar e sala para nova digitacao e validacao.
		if "JBL_CODLOC" $ ReadVar() .and. M->JBL_CODLOC <> GDFieldGet("JBL_CODLOC")
			GDFieldPut( "JBL_CODPRE", CriaVar("JBL_CODPRE") )
			GDFieldPut( "JBL_DPREDI", CriaVar("JBL_DPREDI") )
			GDFieldPut( "JBL_ANDAR" , CriaVar("JBL_ANDAR" ) )
			GDFieldPut( "JBL_CODSAL", CriaVar("JBL_CODSAL") )
			GDFieldPut( "JBL_DSALA" , CriaVar("JBL_DSALA" ) )
			
			// Quando altera-se o predio, zera-se o andar e sala para nova digitacao e validacao.
		elseif "JBL_CODPRE" $ ReadVar() .and. M->JBL_CODPRE <> GDFieldGet("JBL_CODPRE")
			GDFieldPut( "JBL_ANDAR" , CriaVar("JBL_ANDAR" ) )
			GDFieldPut( "JBL_CODSAL", CriaVar("JBL_CODSAL") )
			GDFieldPut( "JBL_DSALA" , CriaVar("JBL_DSALA" ) )
			
			// Quando altera-se o andar, zera-se a sala para nova digitacao e validacao.
		elseif "JBL_ANDAR" $ ReadVar() .and. M->JBL_ANDAR <> GDFieldGet("JBL_ANDAR")
			JA5->( dbSetOrder(1) )
			if JA5->( !dbSeek( xFilial("JA5")+GDFieldGet("JBL_CODLOC")+GDFieldGet("JBL_CODPRE")+M->JBL_ANDAR+GDFieldGet("JBL_CODSAL") ) )
				GDFieldPut( "JBL_CODSAL", CriaVar("JBL_CODSAL") )
				GDFieldPut( "JBL_DSALA" , CriaVar("JBL_DSALA" ) )
			endif
		elseif "JBL_CODSAL" $ ReadVar() .and. M->JBL_CODSAL <> GDFieldGet("JBL_CODSAL") .and. !Empty(M->JBL_CODSAL)
			GDFieldPut( "JBL_DSALA", Posicione("JA5",1,xFilial("JA5")+GDFieldGet("JBL_CODLOC")+GDFieldGet("JBL_CODPRE")+GDFieldGet("JBL_ANDAR")+M->JBL_CODSAL, "JA5_DESCSA" ) )
		endif
	endif
Else
	// Verifica a existencia dos campos
	if "JD2_CODLOC" $ ReadVar()
		lRet := ExistCpo( "JA3", cValor )
	elseif "JD2_CODPRE" $ ReadVar()
		lRet := ExistCpo( "JA4", GDFieldGet("JD2_CODLOC")+cValor )
	elseif "JD2_ANDAR" $ ReadVar()
		lRet := ExistCpo( "JA5", GDFieldGet("JD2_CODLOC")+GDFieldGet("JD2_CODPRE")+cValor )
	elseif "JD2_CODSAL" $ ReadVar()
		lRet := ExistCpo( "JA5", GDFieldGet("JD2_CODLOC")+GDFieldGet("JD2_CODPRE")+GDFieldGet("JD2_ANDAR")+cValor )
	endif
	
	if lRet
		If "JD2_CODLOC" $ ReadVar() .and. &(ReadVar()) <> Posicione("JAH",1,xFilial("JAH")+M->JBK_CODCUR,"JAH_UNIDAD")
			MsgAlert(STR0040)  // "Esse Local não está relacionado ao curso vigente."
		endif
		
		// Quando altera-se o local, zera-se o predio, andar e sala para nova digitacao e validacao.
		if "JD2_CODLOC" $ ReadVar() .and. M->JD2_CODLOC <> GDFieldGet("JD2_CODLOC")
			GDFieldPut( "JD2_CODPRE", CriaVar("JD2_CODPRE") )
			GDFieldPut( "JD2_DPREDI", Space(TamSX3("JD2_DPREDI")[1]) )
			GDFieldPut( "JD2_ANDAR" , CriaVar("JD2_ANDAR" ) )
			GDFieldPut( "JD2_CODSAL", CriaVar("JD2_CODSAL") )
			GDFieldPut( "JD2_DSALA" , Space(TamSX3("JD2_DSALA")[1]) )
			
			// Quando altera-se o predio, zera-se o andar e sala para nova digitacao e validacao.
		elseif "JD2_CODPRE" $ ReadVar() .and. M->JD2_CODPRE <> GDFieldGet("JD2_CODPRE")
			GDFieldPut( "JD2_ANDAR" , CriaVar("JD2_ANDAR" ) )
			GDFieldPut( "JD2_CODSAL", CriaVar("JD2_CODSAL") )
			GDFieldPut( "JD2_DSALA" , Space(TamSX3("JD2_DSALA")[1]) )
			
			// Quando altera-se o andar, zera-se a sala para nova digitacao e validacao.
		elseif "JD2_ANDAR" $ ReadVar() .and. M->JD2_ANDAR <> GDFieldGet("JD2_ANDAR")
			GDFieldPut( "JD2_CODSAL", CriaVar("JD2_CODSAL") )
			GDFieldPut( "JD2_DSALA" , Space(TamSX3("JD2_DSALA")[1]) )
		elseif "JD2_CODSAL" $ ReadVar() .and. M->JD2_CODSAL <> GDFieldGet("JD2_CODSAL") .and. !Empty(M->JD2_CODSAL)
			GDFieldPut( "JD2_DSALA", Posicione("JA5",1,xFilial("JA5")+GDFieldGet("JD2_CODLOC")+GDFieldGet("JD2_CODPRE")+GDFieldGet("JD2_ANDAR")+M->JD2_CODSAL, "JA5_DESCSA" ) )
			
		endif
	endif
EndIf

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ AC180IniL   ³ Autor ³ Marco Aurelio       ³ Data ³ 16/05/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Inicializa variaveis de memoria referentes a tabela JBK       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³AC180IniL()	     	                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAA180                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC180IniL()

JBO->( dbSetOrder(1) )

If JBO->( dbSeek(xFilial("JBO")+JBK->JBK_CODCUR+JBK->JBK_PERLET+JBK->JBK_HABILI+JBK->JBK_TURMA) )
	M->JBK_CODLOC := JBO->JBO_CODLOC
	M->JBK_CODPRE := JBO->JBO_CODPRE
	M->JBK_ANDAR  := JBO->JBO_ANDAR
	M->JBK_CODSAL := JBO->JBO_CODSAL
EndIf

Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC180VlDis ³ Autor ³ Marcos Cesar        ³ Data ³ 28/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se a disciplina informada pelo usuario pertence a ³±±
±±³          ³ Grade Curricular do Curso Vigente x Periodo Letivo.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC180VlDis()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa180                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC180VlDis()
Local lRet     := .T.
Local lDiscEq  := .F.
Local lFoundMV := .F.
Local aAreaAnt := {}
Local cTipo    := Posicione("JAH",1,xFilial("JAH")+M->JBK_CODCUR, "JAH_TIPO")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso a inclusao da grade de aulas seja pelo Acaa280, atualiza o Local/Predio/Andar/Sala.             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FunName() == "ACAA280"
	If nTipoGrade == 1
		aCols[n][GDFieldPos("JBL_CODLOC")] := SubStr(cItemUnid, 1, TamSX3("JAH_UNIDAD")[1])
	Else
		aCols[n][GDFieldPos("JBL_CODLOC")] := SubStr(cPoolUnid, 1, TamSX3("JAH_UNIDAD")[1])
	EndIf

	aCols[n][GDFieldPos("JBL_DLOCAL")] := Posicione("JA3", 1, xFilial("JA3") + aCols[n][GDFieldPos("JBL_CODLOC")], "JA3_DESLOC")
	aCols[n][GDFieldPos("JBL_CODPRE")] := SubStr(cItemPredio, 1        , TamSX3("JA5_CODPRE")[1])
	aCols[n][GDFieldPos("JBL_DPREDI")] := Posicione("JA4", 1, xFilial("JA4") + aCols[n][GDFieldPos("JBL_CODLOC")] + aCols[n][GDFieldPos("JBL_CODPRE")], "JA4_DESPRE")
	aCols[n][GDFieldPos("JBL_ANDAR")]  := SubStr(cItemPredio, nIniAndar, TamSX3("JA5_ANDAR")[1])
	aCols[n][GDFieldPos("JBL_CODSAL")] := SubStr(cItemSala  , 1        , TamSX3("JA5_CODSAL")[1])
	aCols[n][GDFieldPos("JBL_DSALA")]  := Posicione("JA5", 1, xFilial("JA5") + aCols[n][GDFieldPos("JBL_CODLOC")] + aCols[n][GDFieldPos("JBL_CODPRE")] + aCols[n][GDFieldPos("JBL_ANDAR")] + aCols[n][GDFieldPos("JBL_CODSAL")], "JA5_DESCSA")

	If oFolder:nOption == 1
		oGetSeg:Refresh()
	ElseIf oFolder:nOption == 2
		oGetTer:Refresh()
	ElseIf oFolder:nOption == 3
		oGetQua:Refresh()
	ElseIf oFolder:nOption == 4
		oGetQui:Refresh()
	ElseIf oFolder:nOption == 5
		oGetSex:Refresh()
	ElseIf oFolder:nOption == 6
		oGetSab:Refresh()
	ElseIf oFolder:nOption == 7
		oGetDom:Refresh()
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Permite qye seja incluidas disciplinas mesmo que nao estejam na grade de aulas                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if cTipo == "006" .Or. Empty(cTipo)
	Return .T.
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe o parametro que permite usar uma disciplina na grade de aulas que não pertença ao ³
//³curso vigente.                                                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX6->(dbSetOrder(1))
SX6->(dbSeek(xFilial("SX6") + "MV_ACDISGR"))

lFoundMV := (SX6->(Found()))

JAS->( dbSetOrder(2) )
if JAS->( !dbSeek( xFilial("JAS") + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + &(ReadVar()) ) )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se permite usar uma disciplina na grade de aulas que não pertença ao curso vigente.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lFoundMV .And. GetMv("MV_ACDISGR", .F.) == "1"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a disciplina é equivalente.                                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JC8->(dbSetOrder(1))
		JC8->(dbSeek(xFilial("JC8") + &(ReadVar())))
		
		While JC8->(!Eof())
			If JAS->(dbSeek( xFilial("JAS") + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + JC8->JC8_DISC2 ) )
				lRet    := .T.
				lDiscEq := .T.
				
				Exit
			EndIf
			
			JC8->(dbSkip())
		EndDo
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a disciplina é equivalente.                                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JC8->(dbSetOrder(2))
		JC8->(dbSeek(xFilial("JC8") + &(ReadVar())))
		
		While JC8->(!Eof())
			If JAS->(dbSeek( xFilial("JAS") + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + JC8->JC8_DISC1 ) )
				lRet    := .T.
				lDiscEq := .T.
				
				Exit
			EndIf
			
			JC8->(dbSkip())
		EndDo
	EndIf
	
	If !lDiscEq
		lRet := .F.
		Help("",1,"ACAA180_20")
	EndIf
EndIf

If lRet .And. Select( 'TRBF3' ) > 0
	TRBF3->( dbCloseArea() )
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC180IniC  ³ Autor ³ Marcos Cesar        ³ Data ³ 01/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se deve inicializar o campo com o conteudo.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC180IniC(ExpC1)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Nome do campo                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa180                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC180IniC(cCampo)
Local cReturn := ""
Local cCurso  := Posicione("JAH",1,xFilial("JAH") + JBL->JBL_CODCUR,"JAH_CURSO")
Local cVersao := Posicione("JAH",1,xFilial("JAH") + JBL->JBL_CODCUR,"JAH_VERSAO")
If (Type('Inclui') == 'L' .And. Inclui) .Or.;
	(Type('aCols')  == 'A' .And. Type('N') == 'N' .And. n > 0 .And. n <= Len(aCols) .And. Len(aCols[1]) <> Len(aCols[n]))
	Return (cReturn)
EndIf


If cCampo == "JBL_DDISCI"
	cReturn := if(Inclui, "", Posicione("JAE",1,xFilial("JAE") + JBL->JBL_CODDIS,"JAE_DESC"))
ElseIf cCampo == "JBL_CARGA" 
	cReturn := if(Inclui, "", Posicione("JAY",1,xFilial("JAY") + cCurso + cVersao + JBL->JBL_PERLET + JBL->JBL_HABILI + JBL->JBL_CODDIS,"JAY_CARGA"))
ElseIf cCampo == "JBL_NOME"
	cReturn := if(Inclui, "", Posicione("SRA",1,xFilial("SRA") + JBL->JBL_MATPRF,"RA_NOME"))
ElseIf cCampo == "JBL_NOME2"
	cReturn := if(Inclui, "", Posicione("SRA",1,xFilial("SRA") + JBL->JBL_MATPR2,"RA_NOME"))
ElseIf cCampo == "JBL_NOME3"
	cReturn := if(Inclui, "", Posicione("SRA",1,xFilial("SRA") + JBL->JBL_MATPR3,"RA_NOME"))
ElseIf cCampo == "JBL_NOME4"
	cReturn := if(Inclui, "", Posicione("SRA",1,xFilial("SRA") + JBL->JBL_MATPR4,"RA_NOME"))
ElseIf cCampo == "JBL_NOME5"
	cReturn := if(Inclui, "", Posicione("SRA",1,xFilial("SRA") + JBL->JBL_MATPR5,"RA_NOME"))
ElseIf cCampo == "JBL_NOME6"
	cReturn := if(Inclui, "", Posicione("SRA",1,xFilial("SRA") + JBL->JBL_MATPR6,"RA_NOME"))
ElseIf cCampo == "JBL_NOME7"
	cReturn := if(Inclui, "", Posicione("SRA",1,xFilial("SRA") + JBL->JBL_MATPR7,"RA_NOME"))
ElseIf cCampo == "JBL_NOME8"
	cReturn := if(Inclui, "", Posicione("SRA",1,xFilial("SRA") + JBL->JBL_MATPR8,"RA_NOME"))
ElseIf cCampo == "JBL_DLOCAL"
	cReturn := if(Inclui, "", Posicione("JA3",1,xFilial("JA3") + JBL->JBL_CODLOC,"JA3_DESLOC"))
ElseIf cCampo == "JBL_DPREDI"
	cReturn := if(Inclui, "", Posicione("JA4",1,xFilial("JA4") + JBL->JBL_CODLOC + JBL->JBL_CODPRE,"JA4_DESPRE"))
ElseIf cCampo == "JBL_DSALA"
	cReturn := if(Inclui, "", Posicione("JA5",1,xFilial("JA5") + JBL->JBL_CODLOC + JBL->JBL_CODPRE + JBL->JBL_ANDAR + JBL->JBL_CODSAL,"JA5_DESCSA"))
ElseIf cCampo == "JBL_CODTIT"
	cReturn := if(Inclui, "", Posicione("SRA",1,xFilial("SRA") + JBL->JBL_MATPRF,"RA_CODTIT"))
ElseIf cCampo == "JBL_DTITUL"
	cReturn := if(Inclui, "", Tabela("FF", Posicione("SRA",1,xFilial("SRA") + JBL->JBL_MATPRF,"RA_CODTIT"), .F.))
ElseIf cCampo == "JBL_DATA1"
	If Inclui
		cReturn := ""
	Else
		dbSelectArea("JAS") // Cadastro de Periodo Letivo X Disciplinas
		dbSetOrder(2)   	// Curso + Periodo Letivo + Item
		If JAS->( !dbSeek( xFilial("JAS") + JBK->JBK_CODCUR + JBK->JBK_PERLET + JBK->JBK_HABILI + JBL->JBL_CODDIS) )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se a disciplina é equivalente.                                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JC8->(dbSetOrder(1))
			JC8->(dbSeek(xFilial("JC8") + JBL->JBL_CODDIS))
	
			While JC8->(!Eof())
				If JAS->(dbSeek( xFilial("JAS") + JBK->JBK_CODCUR + JBK->JBK_PERLET + JBK->JBK_HABILI + JC8->JC8_DISC2 ) )
					cReturn := JAS->JAS_DATA1
					Exit
				EndIf
				JC8->(dbSkip())
			EndDo
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se a disciplina é equivalente.                                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JC8->(dbSetOrder(2))
			JC8->(dbSeek(xFilial("JC8") + JBL->JBL_CODDIS))
	
			While JC8->(!Eof())
				If JAS->(dbSeek( xFilial("JAS") + JBK->JBK_CODCUR + JBK->JBK_PERLET + JBK->JBK_HABILI + JC8->JC8_DISC1 ) )
					cReturn := JAS->JAS_DATA1
					Exit
				EndIf
				JC8->(dbSkip())
			EndDo
		Else
			cReturn := JAS->JAS_DATA1
		EndIf
	EndIf
ElseIf cCampo == "JBL_DATA2"
	If Inclui
		cReturn := ""
	Else
		dbSelectArea("JAS") // Cadastro de Periodo Letivo X Disciplinas
		dbSetOrder(2)   	// Curso + Periodo Letivo + Item
		If JAS->( !dbSeek( xFilial("JAS") + JBK->JBK_CODCUR + JBK->JBK_PERLET + JBK->JBK_HABILI + JBL->JBL_CODDIS) )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se a disciplina é equivalente.                                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JC8->(dbSetOrder(1))
			JC8->(dbSeek(xFilial("JC8") + JBL->JBL_CODDIS))
	
			While JC8->(!Eof())
				If JAS->(dbSeek( xFilial("JAS") + JBK->JBK_CODCUR + JBK->JBK_PERLET + JBK->JBK_HABILI + JC8->JC8_DISC2 ) )
					cReturn := JAS->JAS_DATA2
					Exit
				EndIf
				JC8->(dbSkip())
			EndDo
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se a disciplina é equivalente.                                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JC8->(dbSetOrder(2))
			JC8->(dbSeek(xFilial("JC8") + JBL->JBL_CODDIS))
	
			While JC8->(!Eof())
				If JAS->(dbSeek( xFilial("JAS") + JBK->JBK_CODCUR + JBK->JBK_PERLET + JBK->JBK_HABILI + JC8->JC8_DISC1 ) )
					cReturn := JAS->JAS_DATA2
					Exit
				EndIf
				JC8->(dbSkip())
			EndDo
		Else
			cReturn := JAS->JAS_DATA2
		EndIf
	EndIf

ElseIf cCampo == "JD2_DDISCI"
	cReturn := if(Inclui, "", Posicione("JAE",1,xFilial("JAE") + JD2->JD2_CODDIS,"JAE_DESC"))
ElseIf cCampo == "JD2_NOME"
	cReturn := if(Inclui, "", Posicione("SRA",1,xFilial("SRA") + JD2->JD2_MATPRF,"RA_NOME"))
ElseIf cCampo == "JD2_NOME2"
	cReturn := if(Inclui, "", Posicione("SRA",1,xFilial("SRA") + JD2->JD2_MATPR2,"RA_NOME"))
ElseIf cCampo == "JD2_NOME3"
	cReturn := if(Inclui, "", Posicione("SRA",1,xFilial("SRA") + JD2->JD2_MATPR3,"RA_NOME"))
ElseIf cCampo == "JD2_NOME4"
	cReturn := if(Inclui, "", Posicione("SRA",1,xFilial("SRA") + JD2->JD2_MATPR4,"RA_NOME"))
ElseIf cCampo == "JD2_NOME5"
	cReturn := if(Inclui, "", Posicione("SRA",1,xFilial("SRA") + JD2->JD2_MATPR5,"RA_NOME"))
ElseIf cCampo == "JD2_NOME6"
	cReturn := if(Inclui, "", Posicione("SRA",1,xFilial("SRA") + JD2->JD2_MATPR6,"RA_NOME"))
ElseIf cCampo == "JD2_NOME7"
	cReturn := if(Inclui, "", Posicione("SRA",1,xFilial("SRA") + JD2->JD2_MATPR7,"RA_NOME"))
ElseIf cCampo == "JD2_NOME8"
	cReturn := if(Inclui, "", Posicione("SRA",1,xFilial("SRA") + JD2->JD2_MATPR8,"RA_NOME"))
ElseIf cCampo == "JD2_DLOCAL"
	cReturn := if(Inclui, "", Posicione("JA3",1,xFilial("JA3") + JD2->JD2_CODLOC,"JA3_DESLOC"))
ElseIf cCampo == "JD2_DPREDI"
	cReturn := if(Inclui, "", Posicione("JA4",1,xFilial("JA4") + JD2->JD2_CODLOC + JD2->JD2_CODPRE,"JA4_DESPRE"))
ElseIf cCampo == "JD2_DSALA"
	cReturn := if(Inclui, "", Posicione("JA5",1,xFilial("JA5") + JD2->JD2_CODLOC + JD2->JD2_CODPRE + JD2->JD2_ANDAR + JD2->JD2_CODSAL,"JA5_DESCSA"))
ElseIf cCampo == "JD2_CODTIT"
	cReturn := if(Inclui, "", Posicione("SRA",1,xFilial("SRA") + JD2->JD2_MATPRF,"RA_CODTIT"))
ElseIf cCampo == "JD2_DTITUL"
	cReturn := if(Inclui, "", Tabela("FF", Posicione("SRA",1,xFilial("SRA") + JD2->JD2_MATPRF,"RA_CODTIT"), .F.))
EndIf

Return cReturn



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ WebNFCab    ³ Autor ³ Luiz Eduardo Fael   ³ Data ³ 17/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Gera Array com a Header para tela de faltas e notas         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCurso     -  Codigo do curso  (Obrigatorio)                ³±±
±±³          ³ cPeriodo   -  Periodo do curso (Obrigatorio)                ³±±
±±³          ³ cHabilitacao -  Habilitacao do curso (Obrigatorio)          ³±±
±±³          ³ lweb       -  Define tratamento para web                    ³±±
±±³          ³ cDiscip    -  Codigo da diciplina                           ³±±
±±³          ³               verifica se a diciplina e nota unica          ³±±
±±³          ³ cOpca      -  Opcao de motagem                              ³±±
±±³          ³               "1" motagem de lancamento de not              ³±±
±±³          ³               "2" motagem do boletim                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function WebNFCab( cCodCur,cPeriodo,cHabilitacao,lWeb,cDiscip,cOpca,cTurma,cCodAva,lApontOK,lFilExame,cSubTur)

Local   cQuery		:= ""
Local   aReturn		:= {}
Local   cFlag		:= ""
Local   cTipNot		:= "1"
Local   aDataTmp    := {}
Local   dData1      := date()
Local   dData2      := date()
Local	lAtivid		:= .T.
Local	lSubTurma	:= JDA->( FieldPos( "JDA_SUBTUR" ) ) > 0

Default cTipNot		:= "2"
Default cOpca		:= "1"
Default cCodAva		:= ""
Default lApontOK    := .F.
Default lFilExame   := .F.
Default cSubTur := ""

cCodCur := Padr(cCodCur ,TamSx3("JBQ_CODCUR")[1])

dbselectarea("JAS")

If Empty(cCodAva)
	// Apontamento de notas por avaliação
	if empty(cDiscip)
		cTipNot := ""
	else
		cTipNot := Posicione("JAS", 2, xFilial("JAS") + cCodCur +  cPeriodo + cHabilitacao + cDiscip, "JAS_TIPNOT")
	endif
	
	cQuery := " SELECT "
	cQuery += " JBQ.JBQ_ITEM ITEM, JBQ.JBQ_CODCUR CODCUR, JBQ.JBQ_PERLET PERLET, JBQ.JBQ_HABILI HABILI, "
	cQuery += " JBQ.JBQ_DATA DATA1, JBQ.JBQ_DATA2 DATA2 , JBQ.JBQ_CODAVA CODAVA, JBQ.JBQ_DTAPON DTAPON, "
	cQuery += " JBQ.JBQ_DESC DESCRI, JBQ.JBQ_PESO PESO , JBQ.JBQ_TIPO TIPO , JBQ.JBQ_CHAMAD CHAMAD, "
	cQuery += " '' TIPATI "
	cQuery += " FROM  " + RETSQLNAME("JBQ") + " JBQ "
	cQuery += " WHERE "
	cQuery += " JBQ.JBQ_FILIAL = '"+xFilial("JBQ")+"' AND"
	cQuery += " JBQ.JBQ_CODCUR = '"+cCodCur+"' AND"
	cQuery += " JBQ.JBQ_PERLET = '"+cPeriodo+"' AND"
	cQuery += " JBQ.JBQ_HABILI = '"+cHabilitacao+"' AND"
	
	//-- Desconsidera as avaliacoes do tipo 2 - Exame.
	If lFilExame
		cQuery += " JBQ.JBQ_TIPO <> '2' AND"
	EndIf
	
	if !empty(cTipNot)
		If cTipNot == "1"
			// Somente avalizações tipo Nota Única
			cQuery += " JBQ.JBQ_TIPO = '4' AND"
		Else
			// Avalizações que não sejam Nota Única
			cQuery += " JBQ.JBQ_TIPO <> '4' AND"
		Endif
	endif
	cQuery += " JBQ.D_E_L_E_T_ <> '*' "
	cQuery += " ORDER BY ITEM "
	
Else
	
	// Verifica se Avaliação é por atividade
	lAtivid := AcIsAtivid(cCodCur, cPeriodo, cCodAva, cHabilitacao)
	
	If lAtivid
		// Apontamento de notas por atividade
		cQuery := " SELECT "
		cQuery += " JDA.JDA_ATIVID ITEM , JDA.JDA_CODCUR CODCUR , JDA.JDA_PERLET PERLET, JDA.JDA_HABILI HABILI,"
		cQuery += " JDA.JDA_DATA1 DATA1, JDA.JDA_DATA2 DATA2, JDA.JDA_ATIVID CODAVA, JDA.JDA_DTAPON DTAPON, "
		cQuery += " JDA.JDA_DESC DESCRI , JDA.JDA_PESO PESO , JBQ.JBQ_TIPO TIPO , JDA.JDA_CHAMAD CHAMAD, "
		cQuery += " JDA.JDA_TIPO TIPATI "
		//-- Se existir sub-turma, inclui na query
		If ! Empty( cSubTur ) .And. lSubTurma
			cQuery += " , JDA_SUBTUR "
		EndIf
		cQuery += " FROM  " + RETSQLNAME("JDA") + " JDA,  " + RETSQLNAME("JBQ") + " JBQ "
		cQuery += " WHERE "
		cQuery += " JDA.JDA_FILIAL = '"+xFilial("JDA")+"' AND "
		cQuery += " JDA.JDA_CODCUR = '"+cCodCur+"'  AND "
		cQuery += " JDA.JDA_PERLET = '"+cPeriodo+"' AND "
		cQuery += " JDA.JDA_HABILI = '"+cHabilitacao+"' AND"
		cQuery += " JDA.JDA_TURMA  = '"+cTurma+"'   AND "
		cQuery += " JDA.JDA_CODDIS = '"+cDiscip+"'  AND "
		cQuery += " JDA.JDA_CODAVA = '"+cCodAva+"'  AND "
		//-- Se existir sub-turma, filtra apenas os alunos da sub-turma corrente
		If ! Empty( cSubTur ) .And. lSubTurma
			cQuery += " JDA.JDA_SUBTUR = '"+cSubTur+"'  AND "
		EndIf
		cQuery += " JDA.D_E_L_E_T_ <> '*' AND "
		cQuery += " JBQ.JBQ_FILIAL = '"+xFilial("JDA")+"' AND"
		cQuery += " JBQ.JBQ_CODCUR = JDA.JDA_CODCUR AND "
		cQuery += " JBQ.JBQ_PERLET = JDA.JDA_PERLET AND "
		cQuery += " JBQ.JBQ_HABILI = JDA.JDA_HABILI AND"
		cQuery += " JBQ.JBQ_CODAVA = JDA.JDA_CODAVA AND "
		
		//-- Desconsidera as avaliacoes do tipo 2 - Exame.
		If lFilExame
			cQuery += " JBQ.JBQ_TIPO <> '2' AND"
		EndIf
		
		cQuery += " JBQ.D_E_L_E_T_ <> '*' "
		cQuery += " ORDER BY ITEM "
	Else
		// Apontamento de notas por atividade
		// Apenas essa Avaliação não contem atividade
		cQuery := " SELECT "
		cQuery += " JBQ.JBQ_ITEM ITEM, JBQ.JBQ_CODCUR CODCUR, JBQ.JBQ_PERLET PERLET, JBQ.JBQ_HABILI HABILI,"
		cQuery += " JBQ.JBQ_DATA DATA1, JBQ.JBQ_DATA2 DATA2 , JBQ.JBQ_CODAVA CODAVA, JBQ.JBQ_DTAPON DTAPON, "
		cQuery += " JBQ.JBQ_DESC DESCRI, JBQ.JBQ_PESO PESO , JBQ.JBQ_TIPO TIPO , JBQ.JBQ_CHAMAD CHAMAD, "
		cQuery += " '' TIPATI "
		cQuery += " FROM  " + RETSQLNAME("JBQ") + " JBQ "
		cQuery += " WHERE "
		cQuery += " JBQ.JBQ_FILIAL = '"+xFilial("JBQ")+"' AND"
		cQuery += " JBQ.JBQ_CODCUR = '"+cCodCur+"' AND"
		cQuery += " JBQ.JBQ_PERLET = '"+cPeriodo+"' AND"
		cQuery += " JBQ.JBQ_HABILI = '"+cHabilitacao+"' AND"
		cQuery += " JBQ.JBQ_CODAVA = '"+cCodAva+"' AND"
		
		//-- Desconsidera as avaliacoes do tipo 2 - Exame.
		If lFilExame
			cQuery += " JBQ.JBQ_TIPO <> '2' AND"
		EndIf
		
		cQuery += " JBQ.D_E_L_E_T_ <> '*' "
		cQuery += " ORDER BY ITEM "
	Endif
Endif

OPEN QUERY cQuery ALIAS "WEBNFCAB"

TcSetField("WEBNFCAB","DATA1","D")
TcSetField("WEBNFCAB","DATA2","D")
TcSetField("WEBNFCAB","DTAPON","D")

dbSelectArea("WEBNFCAB")

If cOpca == "2"  // motagem de cabecario para coluna dinamica do boletim
	While ! WEBNFCAB->(Eof())
		aadd(aReturn,{	WEBNFCAB->CODCUR,;
						WEBNFCAB->PERLET,;
						WEBNFCAB->CODAVA,;
						WEBNFCAB->DESCRI,;
						WEBNFCAB->ITEM,;
						WEBNFCAB->TIPO,;
						WEBNFCAB->PESO,;
						WEBNFCAB->HABILI})
		dbSkip()
	EndDo
Else  // montagem de cabecalho pra coluna dinamica para lancamento de notas
	
	// no cadastro de avaliacao nao esta previsto por diciplina somente por curso
	
	// VERIFICAR QUAL EH A DATA DO CURSO, CONSIDERANDO JBL OU JAR
	aDataTmp := ACAWPLCTO(cCodCur,cPeriodo,cDiscip,cTurma,cHabilitacao)
	if len(aDataTmp) > 0
		dData1 := aDataTmp[1]
		dData2 := aDataTmp[2]
	endif
	
	While !WEBNFCAB->(Eof())
		
		// ::: VERIFICA SE ABRE AVALIAÇÃO PARA APONTAMENTO SIM OU NAO
		if !Empty(WEBNFCAB->DTAPON) // considerar dt apontamento
			
			if !Empty(WEBNFCAB->DATA1)
				cFlag := Iif(WEBNFCAB->DATA1 <= date() .and. WEBNFCAB->DTAPON >= date(),"1","2")
			else // considera data do curso
				cFlag := Iif( dData1 <= date() .and. dData2 >= date(),"1","2")
			endif
			
		else // considerar data DATA2
			
			if !Empty(WEBNFCAB->DATA1) .OR. !Empty(WEBNFCAB->DATA2)
				cFlag := Iif(WEBNFCAB->DATA1 <= date() .and. WEBNFCAB->DATA2 >= date(),"1","2")
			else
				cFlag := Iif( dData1 <= date() .and. dData2 >= date(),"1","2")
			endif
		endif
		
		
		AADD(aReturn, {	WEBNFCAB->CODAVA,;	// [01]
						WEBNFCAB->DESCRI,;	// [02]
						WEBNFCAB->DATA1,;	// [03]
						WEBNFCAB->DATA2,; 	// [04]
						cFlag,;				// [05]
						WEBNFCAB->PESO,;	// [06]
						WEBNFCAB->TIPO,;	// [07]
						WEBNFCAB->CHAMAD,;	// [08]
						WEBNFCAB->TIPATI,; // [09]
						WEBNFCAB->DTAPON}) // [10]	
		
		dbSkip()
	Enddo
	
EndIf  // If cOpca

CLOSE QUERY "WEBNFCAB"
dbSelectArea("JA2")

Return aReturn


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ WEBDPOIO    ³ Autor ³ Luiz Eduardo Fael   ³ Data ³ 17/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Lista de diciplina para arquivo de apoio                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Webdapo(cNumra,cCurso,cPeriodo,cMatprof,cTurma,lWeb, cHabili)
Local   cQuery     := ""
Local   aReturn    := {}
Local   cDiciplina := Padr(cHabili,TamSx3("JC7_HABILI")[1])

Default lWeb       := .F.
Default cHabili    := ""

If lWeb
	cQuery:= " SELECT "
	If Empty(cTurma)
		cQuery+= " JC7.JC7_NUMRA, JC7.JC7_CODCUR, JC7.JC7_PERLET, JC7.JC7_HABILI, JC7.JC7_TURMA, JC7.JC7_DISCIP "
	Else
		cQuery+= " JC7.JC7_NUMRA , JC7.JC7_CODCUR, JC7.JC7_PERLET, JC7.JC7_HABILI, JC7.JC7_TURMA, "
		cQuery+= " JC7.JC7_CODPRF, JC7.JC7_DISCIP, JC7.JC7_OUTCUR, JC7_OUTPER, "
		cQuery+= "JC7.JC7_OUTHAB, JC7.JC7_OUTTUR "
	EndIf
	cQuery+= " FROM  "
	cQuery+= " "+RETSQLNAME("JC7")+' JC7 '
	cQuery+= " WHERE "
	cQuery+= " JC7.JC7_NUMRA  = '"+cNumra  +"' and "
	cQuery+= " JC7.JC7_CODCUR = '"+cCurso  +"' and "
	cQuery+= " JC7.JC7_PERLET = '"+cPeriodo+"' and "
	cQuery+= " JC7.JC7_HABILI = '"+cHabili+"' and "
	If !Empty(cMatProf)
		cQuery+= " JC7.JC7_CODPRF = '"+cMatProf+"' and "
	EndIf
	If !Empty(cTurma)
		cQuery+= " JC7.JC7_TURMA  = '"+cTurma+  "' and "
	EndIf
	// So seleciona as disciplinas que nao estejam Trancadas/Dispensadas/Canceladas/A Cursar
	cQuery+= " JC7.JC7_SITUAC not in ('7','8','9','A') and "
	cQuery+= " JC7.JC7_FILIAL = '"+xFilial("JC7")+"' and "
	cQuery+= " JC7.D_E_L_E_T_ <> '*' "
	cQuery+= " GROUP BY  "
	If Empty(cTurma)
		cQuery+= " JC7.JC7_NUMRA, JC7.JC7_CODCUR, JC7.JC7_PERLET,JC7.JC7_HABILI, JC7.JC7_TURMA, JC7.JC7_DISCIP "
	Else
		cQuery+= " JC7.JC7_NUMRA , JC7.JC7_CODCUR, JC7.JC7_PERLET, JC7.JC7_HABILI, JC7.JC7_TURMA, "
		cQuery+= " JC7.JC7_CODPRF, JC7.JC7_DISCIP, JC7.JC7_OUTCUR, JC7_OUTPER,JC7.JC7_OUTHAB, "
		cQuery+= " JC7.JC7_OUTTUR "
	EndIf
	cQuery+= " ORDER BY JC7.JC7_CODCUR, JC7.JC7_PERLET, JC7.JC7_HABILI,JC7.JC7_TURMA, JC7.JC7_DISCIP "
	
	OPEN QUERY cQuery ALIAS "Webdapo"
	
	dbSelectArea("Webdapo")
	dbGotop()
	
	While !Eof()
		cDiciplina:=Posicione("JAE",1,xFilial("JAE")+JC7_DISCIP,"JAE_DESC")
		cDiciplina:=Alltrim(cDiciplina)
		If Empty(cTurma)
			aadd(aReturn,{cDiciplina,;
			JC7_DISCIP,;
			JC7_CODCUR,;
			JC7_PERLET,;
			JC7_TURMA,;
			JC7_HABILI})
		Else
			aadd(aReturn,{cDiciplina,;
			JC7_DISCIP,;
			JC7_CODCUR,;
			JC7_PERLET,;
			JC7_CODPRF,;
			JC7_TURMA ,;
			JC7_OUTCUR,;
			JC7_OUTPER,;
			JC7_OUTTUR,;
			JC7_OUTHAB})
		Endif
		
		dbSkip()
	End
	
EndIf

aSort(aReturn,,,{|X,Y| X[1] < Y[1] })
CLOSE QUERY "Webdapo"
Return aReturn

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ WEBCARGAH   ³ Autor ³ Luiz Eduardo Fael   ³ Data ³ 17/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Lista de diciplina para carga horaria                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function WEBCARGAH(cOpt,cMatprof,cCurso,cPeriodo,cTurma,cData,cDisp,cTexto,lWeb,cHabili,cAula)

Local   cQuery     := ""
Local   aReturn    := {}
Local   cDiciplina := ""
Local   cTextPre   := ""
Local   cTextRea   := ""
Local   cStatus    := ""

Default lWeb       := .F.
Default cHabili    := Padr(cHabili,TamSx3("JC7_HABILI")[1])
                                     

If lWeb
	cQuery:= " SELECT "
	cQuery+= " JAU.JAU_CODCUR, JAU.JAU_PERLET,JAU.JAU_HABILI, JAU.JAU_TURMA, JAU.JAU_CODDIS, JAU_DATA, "
 	cQuery+= " JAU.JAU_CODPRE, JAU.JAU_CODREA, JAU.JAU_CODALT, JAU.JAU_STATUS, JAU.R_E_C_N_O_ REGISTRO "
	cQuery+= " FROM  "
	cQuery+= " "+RETSQLNAME("JAU")+' JAU '
	cQuery+= " WHERE "
	If !Empty(cCurso)
		cQuery+= " JAU.JAU_CODCUR = '"+cCurso  +"' and "
	EndIf
	If !Empty(cTurma)
		cQuery+= " JAU.JAU_PERLET = '"+cPeriodo+"' and "
	EndIf
	If !Empty(cTurma)
		cQuery+= " JAU.JAU_TURMA  = '"+cTurma+  "' and "
	EndIf
	
	if !Empty(cData)
		cQuery+= " JAU.JAU_DATA   = '"+cData+    "' and "
	endif
	
	If !Empty(cDisp)
		cQuery+= " JAU.JAU_CODDIS = '"+cDisp+   "' and "
	EndIf
	If !Empty(cHabili)
		cQuery+= " JAU.JAU_HABILI = '"+cHabili+   "' and "
	EndIf

	If !Empty(cAula)
		cQuery+= " JAU.JAU_ITEM = '"+StrZero( Val(cAula), Len( JAU->JAU_ITEM ))+   "' and "
	EndIf
	
	cQuery+= " JAU.JAU_FILIAL = '"+xFilial("JAU")+"' and "
	cQuery+= " JAU.D_E_L_E_T_ <> '*' "
	cQuery+= " ORDER BY JAU_CODCUR, JAU_PERLET, JAU_HABILI, JAU_TURMA, JAU_CODDIS "

	
	OPEN QUERY cQuery ALIAS "WEBCARGAH"
	TcSetField("WEBCARGAH","JAU_DATA","D")
	                      
	
	
	dbSelectArea("WEBCARGAH")
	dbGotop()
	If !Eof()
		cDiciplina:=Posicione("JAE",1,xFilial("JAE")+JAU_CODDIS,"JAE_DESC")
		If cOpt == "1"   // mostra conteudo programatico previsto
			While !Eof()
				cDiciplina:=Posicione("JAE",1,xFilial("JAE")+JAU_CODDIS,"JAE_DESC")
				aadd(aReturn,{cDiciplina,;
				JAU_CODCUR,;
				JAU_PERLET,;
				JAU_TURMA,;
				JAU_CODDIS,;
				JAU_DATA,;
				"",;
				"",;
				JAU_HABILI})
				dbSkip()
			EndDo
		ElseIf cOpt == "2"  // inclui conteudo programatico real   
			cTextPre:= MSMM(JAU_CODPRE)
			If !Empty(JAU_CODREA)
				cTextRea:= MSMM(JAU_CODREA)
			Else
				If Empty(JAU_STATUS)
					cTextRea:= STR0025 // "NAO AUTORIZADO"
					cStatus:= "2"
				Else
					cTextRea:=" "
				EndIf
			EndIf     
			aadd(aReturn,{cDiciplina,;
			JAU_CODCUR,;
			JAU_PERLET,;
			JAU_TURMA,;
			JAU_CODDIS,;
			JAU_DATA,;
			cTextPre,;
			cTextRea,;
			cStatus,;
			JAU_HABILI})
		ElseIf cOpt == "3"  // grava conteudo
			dbSelectArea("JAU")
			dbSetOrder(1)                 
			dbGoTo(WEBCARGAH->REGISTRO)
			cTextPre:=MSMM(JAU_CODPRE)
			If Alltrim(cTextPre)=Alltrim(cTexto)
				RecLock("JAU",.F.)
				JAU->JAU_STATUS := "1"
				JAU->( msUnlock() )
			ENDIF
			MSMM(JAU->JAU_CODREA,80,,cTexto,1,,,"JAU","JAU_CODREA")
		EndIf
	EndIf
	CLOSE QUERY "WEBCARGAH"
EndIf
Return aReturn

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ WebCurLST   ³ Autor ³ Luiz Eduardo Fael   ³ Data ³ 17/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Gera Array com a grade de aula por professor                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nMatricola -  Matricola do Professor                        ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Academico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³L.E.FAEL    ³12/06/02³      ³Alteracao do Array de Pesquisa             ³±±
±±³Eduardo Sz. ³13/12/05³87827 ³Retornar apenas cursos vigentes iniciados  ³±±
±±³            ³        ³      ³e que possuam alunos matriculados          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function WebCurLST( profmat, cStatus, lweb, cDiscip, lContrExib)

Local   cQuery     := ""
Local   aReturn    := {}
Local   cProfMat   := ""
Local   cCurso     := ""
Local   cDLocal    := ""
Local   cDCurso    := ""
Local   cDiciplina := ""
Local   cNotUni    := ""
Local   dData      := dtos(DATE())
Local   aDiscip    := {}         
Local   cStrDis    := ""
Local   i          := 0
Local   lSubTurma  := JBL->( FieldPos('JBL_SUBTUR') ) > 0
Local   lVldVigDc  := GetMV("MV_ACVLDVI", .F.)  // Parametro para validacao da vigencia da disciplina
Default lWeb       := .F.
Default cDiscip	   := ""
Default lContrExib := .F.  //Se a chamada nao for de apontamentos de notas ou faltas, permite exibir o conteudo

if ! Empty( cDiscip )
	
	cDiscip := StrTran(cDiscip, "'", "")
	cDiscip := StrTran(cDiscip, '"', "")
	cDiscip := StrTran(cDiscip, ";", ",")
	aDiscip := Separa(Alltrim(cDiscip),",",.t.)
	
	for i := 1 to len( aDiscip )
		cStrDis := cStrDis + "'"+ alltrim(aDiscip[i]) +"',"
	next i
	
	cStrDis := Substr(cStrDis,1,len(cStrDis)-1)
	
endif                       

cProfMat   := Padr(profmat  ,TamSx3("JBL_MATPRF")[1])

If lWeb
	
	cQuery:= "SELECT DISTINCT "
	cQuery+= "  JBL.JBL_MATPRF, "
	cQuery+= "  JBL.JBL_CODDIS, "
	cQuery+= "  JBL.JBL_CODCUR, "
	cQuery+= "  JBL.JBL_TURMA , "
	cQuery+= "  JBL.JBL_PERLET, "
	cQuery+= "  JBL.JBL_HABILI, "
	cQuery+= "  JBL.JBL_CODLOC, "
	cQuery+= "  JBL.JBL_CODDIS, "
	If lVldVigDc
		cQuery+= "  JBL.JBL_DATA1 , "
		cQuery+= "  JBL.JBL_DATA2 , "
	EndIf	
	If lSubTurma
		cQuery+= "  JBL.JBL_SUBTUR, "
	EndIf
	cQuery+= "  JAH.JAH_TURNO, "
	cQuery+= "  JAH.JAH_UNIDAD, "
	cQuery+= "  JAH.JAH_DESC, "
	cQuery+= "  JAR.JAR_DATA1, "
	cQuery+= "  JAR.JAR_DATA2, "
	cQuery+= "  JAR.JAR_ANOLET, "
	cQuery+= "  JAR.JAR_PERIOD, "
	cQuery+= "  JAR.JAR_APFALT, "
	
	if JAS->( FieldPos( "JAS_AMG_" ) ) > 0
		cQuery+= "  JAH.JAH_CURSO, JAS.JAS_AMG_ "
	else
		cQuery+= "  JAH.JAH_CURSO, '2' AS JAS_AMG_ "
	endif
	
	cQuery+= "FROM  "
	cQuery+= " "+RETSQLNAME("JAR")+' JAR, '
	cQuery+= " "+RETSQLNAME("JAH")+' JAH, '
	cQuery+= " "+RETSQLNAME("JBL")+' JBL, '
	cQuery+= " "+RETSQLNAME("JBQ")+' JBQ,  '
	cQuery+= " "+RETSQLNAME("JAS")+' JAS  '
	cQuery+= " WHERE JAR.JAR_CODCUR = JAH.JAH_CODIGO "
	cQuery+= "  AND JAR.JAR_CODCUR = JBL.JBL_CODCUR "
	cQuery+= "  AND JAR.JAR_PERLET = JBL.JBL_PERLET "
	cQuery+= "  AND JAR.JAR_CODCUR = JAS.JAS_CODCUR "
	cQuery+= "  AND JAR.JAR_PERLET = JAS.JAS_PERLET "
	cQuery+= "  AND JAR.JAR_HABILI = JAS.JAS_HABILI "
	cQuery+= "  AND JBL.JBL_CODCUR = JAS.JAS_CODCUR "
	cQuery+= "  AND JBL.JBL_PERLET = JAS.JAS_PERLET  "
	cQuery+= "  AND JBL.JBL_HABILI = JAS.JAS_HABILI  "
	cQuery+= "  AND JBL.JBL_CODDIS = JAS.JAS_CODDIS  "
	cQuery+= "  AND JAR.JAR_HABILI = JBL.JBL_HABILI "
	cQuery+= "  AND JAH.JAH_STATUS = '1' "
	cQuery+= "  AND JBL.JBL_MATPRF = '"+cProfMat+"'   "
	cQuery+= "  AND JAR.JAR_FILIAL = '"+xFilial("JAR")+"' "
	cQuery+= "  AND JAH.JAH_FILIAL = '"+xFilial("JAH")+"' "
	cQuery+= "  AND JBL.JBL_FILIAL = '"+xFilial("JBL")+"' "
	cQuery+= "  AND JBQ.JBQ_FILIAL = '"+xFilial("JBQ")+"' "
	cQuery+= "  AND JAS.JAS_FILIAL = '"+xFilial("JAS")+"' "
	
	// DATA DO JBQ
	cQuery+= "  AND JBQ.JBQ_CODCUR = JBL.JBL_CODCUR "
	cQuery+= "  AND JBQ.JBQ_PERLET = JBL.JBL_PERLET "
	cQuery+= "  AND JBQ.JBQ_CODCUR = JAS.JAS_CODCUR "
	cQuery+= "  AND JBQ.JBQ_PERLET = JAS.JAS_PERLET "
	cQuery+= "  AND JBQ.JBQ_HABILI = JBL.JBL_HABILI "
	cQuery+= "  AND JBQ.JBQ_DTAPON >= '"+dData+"' "
	
	 // caso tenha disciplinas para serem filtradas
	 if ! Empty( cStrDis )
	    cQuery += "  AND JBL.JBL_CODDIS IN ( " + cStrDis + " ) "
	 endif
	cQuery+= "  AND JAR.D_E_L_E_T_ <> '*' "
	cQuery+= "  AND JAH.D_E_L_E_T_ <> '*' "
	cQuery+= "  AND JBL.D_E_L_E_T_ <> '*' "
	cQuery+= "  AND JBQ.D_E_L_E_T_ <> '*' "
	cQuery+= "  AND JAS.D_E_L_E_T_ <> '*' "
	
	cQuery+= "	Union  "
	
	cQuery+= "SELECT DISTINCT "
	cQuery+= "  JBL.JBL_MATPRF, "
	cQuery+= "  JBL.JBL_CODDIS, "
	cQuery+= "  JBL.JBL_CODCUR, "
	cQuery+= "  JBL.JBL_TURMA , "
	cQuery+= "  JBL.JBL_PERLET, "
	cQuery+= "  JBL.JBL_HABILI, "
	cQuery+= "  JBL.JBL_CODLOC, "
	cQuery+= "  JBL.JBL_CODDIS, "
	If lVldVigDc
		cQuery+= "  JBL.JBL_DATA1 , "
		cQuery+= "  JBL.JBL_DATA2 , "
	EndIf	
	If lSubTurma
		cQuery+= "  JBL.JBL_SUBTUR, "
	EndIf
	cQuery+= "  JAH.JAH_TURNO, "
	cQuery+= "  JAH.JAH_UNIDAD, "
	cQuery+= "  JAH.JAH_DESC, "
	cQuery+= "  JAR.JAR_DATA1, "
	cQuery+= "  JAR.JAR_DATA2, "
	cQuery+= "  JAR.JAR_ANOLET, "
	cQuery+= "  JAR.JAR_PERIOD, "
	cQuery+= "  JAR.JAR_APFALT, "
	
	if JAS->( FieldPos( "JAS_AMG_" ) ) > 0
		cQuery+= "  JAH.JAH_CURSO, JAS.JAS_AMG_ "
	else
		cQuery+= "  JAH.JAH_CURSO, '2' AS JAS_AMG_ "
	endif
	
	cQuery+= "FROM  "
	cQuery+= " "+RETSQLNAME("JAR")+' JAR, '
	cQuery+= " "+RETSQLNAME("JAH")+' JAH, '
	cQuery+= " "+RETSQLNAME("JBL")+' JBL, '
	cQuery+= " "+RETSQLNAME("JAS")+' JAS  '
	cQuery+= " WHERE JAR.JAR_CODCUR = JAH.JAH_CODIGO "
	cQuery+= "  AND JAR.JAR_CODCUR = JBL.JBL_CODCUR "
	cQuery+= "  AND JAR.JAR_PERLET = JBL.JBL_PERLET "
	cQuery+= "  AND JAR.JAR_CODCUR = JAS.JAS_CODCUR "
	cQuery+= "  AND JAR.JAR_PERLET = JAS.JAS_PERLET "
	cQuery+= "  AND JAR.JAR_HABILI = JAS.JAS_HABILI "
	cQuery+= "  AND JBL.JBL_CODCUR = JAS.JAS_CODCUR "
	cQuery+= "  AND JBL.JBL_PERLET = JAS.JAS_PERLET  "
	cQuery+= "  AND JBL.JBL_HABILI = JAS.JAS_HABILI  "
	cQuery+= "  AND JBL.JBL_CODDIS = JAS.JAS_CODDIS  "
	cQuery+= "  AND JAR.JAR_HABILI = JBL.JBL_HABILI "
	cQuery+= "  AND JAH.JAH_STATUS = '1' "
	cQuery+= "  AND JBL.JBL_MATPRF = '"+cProfMat+"'   "
	cQuery+= "  AND JAR.JAR_FILIAL = '"+xFilial("JAR")+"' "
	cQuery+= "  AND JAH.JAH_FILIAL = '"+xFilial("JAH")+"' "
	cQuery+= "  AND JBL.JBL_FILIAL = '"+xFilial("JBL")+"' "
	cQuery+= "  AND JAS.JAS_FILIAL = '"+xFilial("JAS")+"' "
	cQuery+= "  AND JAR.JAR_CRIAVA = '3' "
	cQuery+= "  AND JAR.JAR_DATA2 >= '"+dData+"' " 
	
	 // caso tenha disciplinas para serem filtradas
	 if ! Empty( cStrDis )
	    cQuery += "  AND JBL.JBL_CODDIS IN ( " + cStrDis + " ) "
	 endif
	cQuery+= "  AND JAR.D_E_L_E_T_ <> '*' "
	cQuery+= "  AND JAH.D_E_L_E_T_ <> '*' "
	cQuery+= "  AND JBL.D_E_L_E_T_ <> '*' "
	cQuery+= "  AND JAS.D_E_L_E_T_ <> '*' "
	
	
	OPEN QUERY cQuery ALIAS "WEBPROF"
	
	dbSelectArea("WEBPROF")
	dbGotop()
	
	While WEBPROF->(!Eof())
		//Realiza as operacoes somente se o curso vigente foi iniciado
		If DTOS( dDataBase ) >= WEBPROF->JAR_DATA1 .OR. !lContrExib
			//Exibe as disciplinas somente se o curso possuir alunos cadastrados
			If !lContrExib .OR. AC180ALTR( WEBPROF->JBL_CODCUR, WEBPROF->JBL_PERLET, ;
				WEBPROF->JBL_TURMA, WEBPROF->JBL_CODDIS, profmat )  == .T.
			    //Verifica se utiliza vigencia por disciplinas 
			    If lVldVigDc .And. (!Empty (WEBPROF->JBL_DATA1)) .And. (!Empty (WEBPROF->JBL_DATA2))
				    // Exibe somente se a disciplina estiver dentro da vigencia cadastrada
				   If (DTOS( dDataBase ) >= WEBPROF->JBL_DATA1 .And. DTOS( dDataBase ) <= WEBPROF->JBL_DATA2)  		    

						cDCurso :=Posicione("JAH",4,xFilial("JAH")+WEBPROF->JBL_CODCUR,"JAH_DESC")
						cDLocal :=Posicione("JA3",1,xFilial("JA3")+WEBPROF->JBL_CODLOC,"JA3_DESLOC")
						cDiciplina :=Posicione("JAE",1,xFilial("JAE")+WEBPROF->JBL_CODDIS,"JAE_DESC")
						cNotAtv :=Posicione("JAS",2,xFilial("JAS")+WEBPROF->JBL_CODCUR+WEBPROF->JBL_PERLET+WEBPROF->JBL_HABILI+WEBPROF->JBL_CODDIS,"JAS_TIPNOT")
						cNotAtv   :=iif(cNotAtv=="3","S","N") // se o JAE_NOTUNI = 3 , eh avaliacao por atividade, caso contrario nao
					
						aadd(aReturn,{Alltrim(cDLocal)   +" - "+; // 01
						Alltrim(WEBPROF->JAH_DESC)  +" - "+;
						Alltrim(WEBPROF->JBL_TURMA) +" - "+;
						Alltrim(cDiciplina)+" - "+;
						Alltrim(WEBPROF->JAR_ANOLET)+;
						Alltrim(WEBPROF->JAR_PERIOD),;
						WEBPROF->JBL_CODLOC,;    // 02
						WEBPROF->JBL_CODCUR,;    // 03
						WEBPROF->JBL_TURMA,;    // 04
						WEBPROF->JBL_CODDIS,;    // 05
						WEBPROF->JBL_PERLET,;     // 06
						Alltrim(cDLocal)   ,;    // 07
						Alltrim(WEBPROF->JAH_DESC)  ,;  // 08
						Alltrim(WEBPROF->JBL_TURMA) ,;  // 09
						Alltrim(cDiciplina),;    // 10
						Alltrim(WEBPROF->JAR_ANOLET),;  // 11
						Alltrim(WEBPROF->JAR_PERIOD),;   // 12
						cNotAtv,;                           // 13
						Alltrim(WEBPROF->JAR_APFALT),;      // 14
						Alltrim(WEBPROF->JAH_CURSO),;       // 15
						Alltrim(WEBPROF->JAH_UNIDAD),;      // 16
						Alltrim(WEBPROF->JAH_TURNO),;       // 17
						WEBPROF->JBL_HABILI,;     		  // 18
						Alltrim(WEBPROF->JAS_AMG_),;   // 19
						If( lSubTurma, Alltrim(WEBPROF->JBL_SUBTUR), "" );  // 20
						})
						//-- 20 colunas, caso aumente, alterar a variável local lPE	 no fontes
						//-- prof_f00.aph e prf_a00.aph
						//-- local lPE	 := Iif( len(aTurma) > 0, (Iif(len(aTurma[1])== 20, .F., .T.)), .F.) //Esta eh a qtd. padrao do array retornado pela WEBCURLST
						//-- Fabiana Leal Pereira - 18/07/2006					

					EndIf
				Else                   

					cDCurso :=Posicione("JAH",4,xFilial("JAH")+WEBPROF->JBL_CODCUR,"JAH_DESC")
					cDLocal :=Posicione("JA3",1,xFilial("JA3")+WEBPROF->JBL_CODLOC,"JA3_DESLOC")
					cDiciplina :=Posicione("JAE",1,xFilial("JAE")+WEBPROF->JBL_CODDIS,"JAE_DESC")
					cNotAtv :=Posicione("JAS",2,xFilial("JAS")+WEBPROF->JBL_CODCUR+WEBPROF->JBL_PERLET+WEBPROF->JBL_HABILI+WEBPROF->JBL_CODDIS,"JAS_TIPNOT")
					cNotAtv   :=iif(cNotAtv=="3","S","N") // se o JAE_NOTUNI = 3 , eh avaliacao por atividade, caso contrario nao
				
					aadd(aReturn,{Alltrim(cDLocal)   +" - "+; // 01
					Alltrim(WEBPROF->JAH_DESC)  +" - "+;
					Alltrim(WEBPROF->JBL_TURMA) +" - "+;
					Alltrim(cDiciplina)+" - "+;
					Alltrim(WEBPROF->JAR_ANOLET)+;
					Alltrim(WEBPROF->JAR_PERIOD),;
					WEBPROF->JBL_CODLOC,;    // 02
					WEBPROF->JBL_CODCUR,;    // 03
					WEBPROF->JBL_TURMA,;    // 04
					WEBPROF->JBL_CODDIS,;    // 05
					WEBPROF->JBL_PERLET,;     // 06
					Alltrim(cDLocal)   ,;    // 07
					Alltrim(WEBPROF->JAH_DESC)  ,;  // 08
					Alltrim(WEBPROF->JBL_TURMA) ,;  // 09
					Alltrim(cDiciplina),;    // 10
					Alltrim(WEBPROF->JAR_ANOLET),;  // 11
					Alltrim(WEBPROF->JAR_PERIOD),;   // 12
					cNotAtv,;                           // 13
					Alltrim(WEBPROF->JAR_APFALT),;      // 14
					Alltrim(WEBPROF->JAH_CURSO),;       // 15
					Alltrim(WEBPROF->JAH_UNIDAD),;      // 16
					Alltrim(WEBPROF->JAH_TURNO),;       // 17
					WEBPROF->JBL_HABILI,;     		  // 18
					Alltrim(WEBPROF->JAS_AMG_),;   // 19
					If( lSubTurma, Alltrim(WEBPROF->JBL_SUBTUR), "" );  // 20
					})
					//-- 20 colunas, caso aumente, alterar a variável local lPE	 no fontes
					//-- prof_f00.aph e prf_a00.aph
					//-- local lPE	 := Iif( len(aTurma) > 0, (Iif(len(aTurma[1])== 20, .F., .T.)), .F.) //Esta eh a qtd. padrao do array retornado pela WEBCURLST
					//-- Fabiana Leal Pereira - 18/07/2006

				Endif	
			Endif
		Endif
		WEBPROF->(dbSkip())
	EndDo
	
	If Len(aReturn) > 0
	
		//-- Incluir campo especifico na tela
		//-- Fabiana Leal Pereira - 17/10/2006
		If ExistBlock( "AC180WEB" )
			aReturn := ExecBlock( "AC180WEB", .f., .f., aReturn ) // Modifica prefixos
		EndIf

		Asort( aReturn,,, { | x,y | x[1] < y[1]} )
	Endif
	
EndIf
CLOSE QUERY "WEBPROF"
Return aReturn



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC180Datas³ Autor ³ Marco Aurelio         ³ Data ³ 15/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Permite informar datas especificas de aulas para Mestrado   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AC180Datas()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Sigaesp                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AC180Datas()
Local oDlg
Local oGetd
Local aSize	    := MsAdvSize(.f.,.t.,250)
Local aObjects  := {}
Local aPosObj   := {}
Local cAlias    := Alias()
Local cDis      := aCols[n][GDFieldPos("JBL_CODDIS")]
Local cDDisci   := aCols[n][GDFieldPos("JBL_DDISCI")]
Local cHora1    := aCols[n][GDFieldPos("JBL_HORA1")]
Local cHora2    := aCols[n][GDFieldPos("JBL_HORA2")]
Local cDia      := oFolder:aDialogs[oFolder:nOption]:cCaption
Local nOrdAnt   := IndexOrd()
Local nRegAnt   := Recno()
Local nUsado    := 0
Local nInd      := 0
Local cDiaSem   := Str(Iif(oFolder:nOption==7,1,oFolder:nOption+1),1)
Local cCampos   := "JD2_DATA"	// Campos a serem exibidos na GetDados
Local nOpca     := 0  					// Recebe o valor de saida da DIALOG - Quando "1" operacao foi confirmada

Private nNAnt     := n
Private aColsAnt  := aCols
Private aHeaderAnt:= aHeader

If !Empty(aColsAnt[nNAnt][GDFieldPos("JBL_CODHOR",aHeaderAnt)]) .and. !Empty(aColsAnt[nNAnt][GDFieldPos("JBL_CODDIS",aHeaderAnt)])
	
	AAdd( aObjects, { 100, 45, .t., .f. } )
	AAdd( aObjects, { 100, 55, .t., .t. } )
	
	aInfo   := { aSize[1], aSize[2], aSize[3], aSize[4], 3, 3 }
	aPosObj := MsObjSize( aInfo, aObjects )
	aHeader := {}
	aCols   := {}
	
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("JD2") )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera o aHeader para os campos da GetDados ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "JD2"
		
		If X3USO(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL .and. (alltrim(SX3->X3_CAMPO)$cCampos .or. alltrim(SX3->X3_PROPRI) == "U")
			nUsado++
			
			Aadd(aHeader,{ 	alltrim( X3Titulo() ),;
			SX3->X3_CAMPO,;
			SX3->X3_PICTURE,;
			SX3->X3_TAMANHO,;
			SX3->X3_DECIMAL,;
			Iif(alltrim(SX3->X3_PROPRI) == "U",SX3->X3_VLDUSER,"AC180VldDt()"),;
			SX3->X3_USADO,;
			SX3->X3_TIPO,;
			SX3->X3_ARQUIVO,;
			SX3->X3_CONTEXT } )
		EndIf
		
		SX3->( dbSkip() )
	Enddo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o aCols com dados do TRB referente ao dia da semana e disciplina ³
	//³                                                          			   ³
	//³ Ordem: Curso+Periodo+Turma+Dia da Semana            				   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TRB->( dbSetOrder(3) )
	
	If TRB->( dbSeek( M->(JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA)+cDiaSem+aColsAnt[nNAnt][GDFieldPos("JBL_ITEM",aHeaderAnt)] ) )
		While 	TRB->( JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_DIASEM+ITEMGRADE) == M->(JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA)+cDiaSem+aColsAnt[nNAnt][GDFieldPos("JBL_ITEM",aHeaderAnt)]
			Aadd(aCols,Array(Len(aHeader) + 1))
			
			For nInd := 1 To Len(aHeader)
				If aHeader[nInd,10] !=  "V"
					aCols[Len(aCols)][nInd] := TRB->(FieldGet(FieldPos(aHeader[nInd][2])))
				Else
					aCols[Len(aCols)][nInd] := CriaVar(aHeader[nInd,2],.T.)
				EndIf
			Next nInd
			
			aCols[Len(aCols)][Len(aHeader) + 1] := IIf(TRB->EXCLUIR=="1",.T.,.F.)
			
			TRB->(dbSkip())
		End
	EndIf
	
	If Empty(aCols)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se nao houver dados, adiciona um elemento em branco ao aCols.             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		Aadd(aCols, Array(Len(aHeader) + 1))
		AEval(aHeader, {|aCampo, nI| aCols[1][nI] := JD2->(CriaVar(aHeader[nI][2],.T.))})
		aCols[Len(aCols)][Len(aHeader) + 1] := .F.
		
	Endif
	
	DEFINE MSDIALOG oDlg TITLE STR0026 From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL
	
	@ aPosObj[1,1]+15,005 SAY   STR0027        SIZE  040,10 OF oDlg PIXEL  			// "Curso Vigente"
	@ aPosObj[1,1]+14,040 MSGET M->JBK_CODCUR  SIZE  050,10 OF oDlg PIXEL WHEN .F.
	@ aPosObj[1,1]+14,090 MSGET M->JBK_DESC    SIZE  144,10 OF oDlg PIXEL WHEN .F.
	@ aPosObj[1,1]+15,235 SAY   STR0028        SIZE  020,10 OF oDlg PIXEL
	@ aPosObj[1,1]+14,255 MSGET M->JBK_PERLET  SIZE  005,10 OF oDlg PIXEL WHEN .F.
	@ aPosObj[1,1]+15,270 SAY   STR0029        SIZE  015,10 OF oDlg PIXEL
	@ aPosObj[1,1]+14,289 MSGET M->JBK_TURMA   SIZE  010,10 OF oDlg PIXEL WHEN .F.
	
	@ aPosObj[1,1]+31,005 SAY   STR0030        SIZE  030,10 OF oDlg PIXEL  			// "Disciplina"
	@ aPosObj[1,1]+30,031 MSGET cDis           SIZE  048,10 OF oDlg PIXEL WHEN .F.
	@ aPosObj[1,1]+30,070 MSGET cDDisci        SIZE  196,10 OF oDlg PIXEL WHEN .F.
	@ aPosObj[1,1]+31,272 SAY   STR0031   SIZE  010,10 OF oDlg PIXEL  			// "Dia"
	@ aPosObj[1,1]+30,282 MSGET cDia      SIZE  023,10 OF oDlg PIXEL WHEN .F.
	
	//Parametros   GetDados( nT(1), nL(2), nB(3), nR(4), nOpc(5)                       , cLinhaOk(6) , cTudoOk(7)  , cIniCpos(8), lDeleta(9), aAlter(10), nFreeze(11), lEmpty(12), nMax(13), cFieldOk(14), cSuperDel(15), aTeclas(16), cDelOk(17), oWnd(18))
	oGetd := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpc,"AC180DLOK","AllwaysTrue",,.T.,,1)
	
	ACTIVATE MSDIALOG oDlg ON INIT ( AC180DtEsp(cDiaSem, oGetD), EnchoiceBar(oDlg,{|| nOpca:= 1,oDlg:End()},{||oDlg:End()})) CENTERED
	
	If nOpca == 1
		AC180GrvDt()
	EndIf
	
	aHeader := aHeaderAnt
	aCols   := aColsAnt
	n       := nNAnt
	
	dbSelectArea(cAlias)
	dbSetorder(nOrdAnt)
	dbGoto(nRegAnt)
	
EndIf

Return(Nil)


/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³AC180DLOK  ³ Autor ³ Marco Aurelio       ³ Data ³ 16/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida as informacoes da linha da datas especificas de aula³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ AC180DLOK()     					    				 	 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA180		    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC180DLOK()
Local lRet := .T.	// Conteudo de retorno
Local nPosData  := GDFieldPos("JD2_DATA")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a data foi informada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If	!GDDeleted(n) .and. Empty( aCols[n][nPosData] )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ A data deve ser informada ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Help(" ",1,"ACAA180_23")
	
	lRet := .f.
	
EndIf

Return(lRet)


/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³AC180VldDt ³ Autor ³ Marco Aurelio       ³ Data ³ 16/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida entrada das datas de aulas especificas              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ AC180VldDt()							    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA180		    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC180VldDt( dData )
Local lRet      := .T.	// Conteudo de retorno
Local nInd      := 0	// Controle de laço For/Next
Local i         := 0
Local cDiaSem	:= ""
Local nPosData  := GDFieldPos("JD2_DATA")
Local dData1A
Local dData2A
Local cDis      := ""
Local cLoc      := ""
Local cPre      := ""
Local cAndar    := ""
Local cSala     := ""
Local cHora1    := ""
Local cHora2    := ""
Local nPData1   := 0
Local nPData2   := 0
Local nPHora1   := 0
Local nPHora2   := 0
Local nPItem    := 0
Local nPDis     := 0
Local nPModali  := 0
Local dData1B
Local nPosTRB
Local lSubTurma := !Empty( JBL->( FieldPos( "JBL_SUBTUR" ) ) )
Local cSubTur
Local nPSubTur
Local cQuery    := "" 
Local nPosCoddis:= 0   
Local nPLocal	:= 0
Local nPPredio	:= 0
Local nPAndar	:= 0
Local nPSala	:= 0 
Local aHelpPor	:= {}
Local aHelpEng  := {}
Local aHelpEsp  := {}

Default dData     := &(ReadVar())

If cTipGrd == "1"
	cDiaSem	:= Str( If( oFolder:nOption == 7, 1, oFolder:nOption + 1 ), 1 )
	cDis      := aColsAnt[nNAnt][Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_CODDIS"})]
	cLoc      := aColsAnt[nNAnt][Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_CODLOC"})]
	cPre      := aColsAnt[nNAnt][Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_CODPRE"})]
	cAndar    := aColsAnt[nNAnt][Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_ANDAR"})]
	cSala     := aColsAnt[nNAnt][Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_CODSAL"})]
	cHora1    := aColsAnt[nNAnt][Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_HORA1"})]
	cHora2    := aColsAnt[nNAnt][Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_HORA2"})]
	nPData1   := Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_DATA1"})
	nPData2   := Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_DATA2"})
	nPHora1   := Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_HORA1"})
	nPHora2   := Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_HORA2"})
	nPItem    := Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_ITEM"})
	nPDis     := Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_CODDIS"})
	nPModali  := Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_MODALI"})
	nPLocal   := Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_CODLOC"})
	nPPredio  := Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_CODPRE"})
	nPAndar   := Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_ANDAR"})
	nPSala    := Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_CODSAL"})				
	
	if lSubTurma
	  	nPSubTur := Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_SUBTUR"})
	  	if nPSubTur > 0	//Verifica se existe o campo JBL_SUBTUR na Getdados
	  		cSubTur := aColsAnt[nNAnt][nPSubTur]
		endif
		
	endif
	
	
	If ( Dow(dData)-1 ) # oFolder:nOption
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³A data informada nao corresponde ao dia da semana ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Help(" ",1,"ACAA180_21")
		lRet := .f.
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a data ja foi informada na GetDados ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nInd:=1 To Len(aCols)
			If	( n # nInd )
				If	( dData  == aCols[nInd][nPosData]  )
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Data ja informada ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					Help(" ",1,"ACAA180_22")
					lRet := .f.
					
					Exit
				EndIf
			EndIf
		Next
	EndIf
	
	If lRet
		If !Empty(aColsAnt[nNAnt][GDFieldPos("JBL_DATA1",aHeaderAnt)])
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se a data informada esta dentro do periodo especifico de aulas ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If 	dData < aColsAnt[nNAnt][GDFieldPos("JBL_DATA1",aHeaderAnt)] .or.;
				dData > aColsAnt[nNAnt][GDFieldPos("JBL_DATA2",aHeaderAnt)]
				lRet := .f.
			EndIf
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se a data informada esta dentro do periodo previsto de aulas  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JAR->( dbSetOrder(1) )		// Curso + Periodo Letivo
			JAR->( msSeek( xFilial("JAR")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI ) )
			If	( dData < JAR->JAR_DATA1 .or. dData > JAR->JAR_DATA2 )
				lRet := .f.
			EndIf
		EndIf
		
		If !lRet
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Esta data esta fora do periodo de aula previsto para este curso ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Help(" ", 1, "ACAA180_28")
		EndIf
	EndIf
	
	If lRet
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Seleciona a tabela JD2( Datas Especificas ) para verificar se a Data, Horario, Local e³
		//³ Disciplina ja estao reservados para outro curso e turma 							  ³
		//³                                             										  ³
		//³ Ordem(2): Data                                 										  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JD2->(dbSetOrder(2))
		JD2->( MsSeek(xFilial("JD2")+DtoS(dData)) )
		
		While JD2->( JD2_FILIAL+DtoS(JD2_DATA) ) == xFilial("JD2")+DtoS(dData)
			If 	JD2->( JD2_CODLOC+JD2_CODPRE+JD2_ANDAR+JD2_CODSAL ) == M->(cLoc+cPre+cAndar+cSala )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Se for o mesmo local e mesmo horario³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If JD2->( JD2_HORA1+JD2_HORA2 ) == M->( cHora1+cHora2 )
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Se Curso+Periodo+Turma+Disciplina forem diferentes ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If 	JD2->( JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_CODDIS )#M->(JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA+cDis)
							
							// Espanhol
							Aadd(aHelpEsp,"")
							// Portugues
							Aadd(aHelpPor,"Já existe programacao de aula para esta ")
							Aadd(aHelpPor,"data, horario e local, neste ou ")
							Aadd(aHelpPor,"em outros cursos. ")
							// Ingles    
							Aadd(aHelpEng,"")
							PutHelp("P"+"ACAA180_26",aHelpPor,aHelpEng,aHelpEsp,.T.)
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Ja existe programacao de aula para esta data, horario e local ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							Help(" ",1,"ACAA180_26")
					        Exit
						EndIf
				Else
					If 	! ( cHora2 <= JD2->JD2_HORA1 .or. cHora1 >= JD2->JD2_HORA2 )
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Existe conflito de horario nesta data e local ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						Help(" ",1,"ACAA180_27")
						Exit
					EndIf
				EndIf
			EndIf
			
			JD2->( dbSkip() )
		Enddo
		
		If lRet .and. Posicione("JAH",1,xFilial("JAH")+M->JBK_CODCUR, "JAH_TIPO") == "001"
			
			JAR->( dbSetOrder(1) )
			JAR->( dbSeek( xFilial("JAR")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI ) )
			
			TRB->( dbSetOrder(3) )
			
			for i := 1 to len( aColsAnt )
				
				if !aColsAnt[i, len(aHeaderAnt)+1] .and. !AC060NPres( M->JBK_CODCUR, M->JBK_CODCUR, aColsAnt[nNAnt, nPDis], aColsAnt[i, nPDis], .T. ) .and. AC180Obrig( aColsAnt[i, nPDis] ) .and. ( nPModali == 0 .or. ( aColsAnt[nNAnt, nPModali] $ "  /01" .and. aColsAnt[i, nPModali] $ "  /01" ) )
					
					dData1A := if( !Empty( aColsAnt[i, nPData1] ) .and. !Empty( aColsAnt[i, nPData2] ), aColsAnt[i, nPData1], JAR->JAR_DATA1 )
					dData2A := if( !Empty( aColsAnt[i, nPData1] ) .and. !Empty( aColsAnt[i, nPData2] ), aColsAnt[i, nPData2], JAR->JAR_DATA2 )
					
					if i <> nNAnt .and. ACConflit( aColsAnt[nNAnt, nPHora1], aColsAnt[nNAnt, nPHora2], aColsAnt[i, nPHora1], aColsAnt[i, nPHora2],,, dData, dData, dData1A, dData2A )
						if TRB->( !dbSeek( M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA+cDiaSem+aColsAnt[i, nPItem] ) ) .or. TRB->( dbSeek( M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA+cDiaSem+aColsAnt[i, nPItem]+DTOS(dData) ) )
						
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Verifica se a data informada ja foi informada para essa disciplina e subturma  ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							if !lSubTurma .or. Empty(cSubTur) .or. (lSubTurma .And. !(cDis == aColsAnt[i, nPDis] .And. cSubTur != aColsAnt[i, nPSubTur]))
								If (cLoc == aColsAnt[i, nPLocal] .and. cPre == aColsAnt[i, nPPredio] .and. cAndar == aColsAnt[i, nPAndar] .and. cSala == aColsAnt[i, nPSala]) .and. ;
									TRB->( dbSeek( M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA+cDiaSem+aColsAnt[i, nPItem]+DTOS(dData) ) )
									lRet := .F.
									Aviso( STR0041, STR0094+aColsAnt[i, nPItem]+STR0095, {"Ok"} )	//"Problema"###"Esta aula conflita com a aula "###" desta mesma grade."
									exit
								EndIf	
							endif
						endif
					endif
				endif
			next i
		EndIf
	EndIf
ElseIf cTipGrd == "2"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a data informada esta dentro do periodo previsto de aulas  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JAR->( dbSetOrder(1) )		// Curso + Periodo Letivo
	JAR->( dbSeek( xFilial("JAR")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI ) )
	If	dData < JAR->JAR_DATA1 .or. dData > JAR->JAR_DATA2
		lRet := .f.
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Esta data esta fora do periodo de aula previsto para este curso ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Help(" ", 1, "ACAA180_28")
	EndIf
	
	If lRet
		If &( "JAR->JAR_AULA"+Alltrim( Str( Dow( dData ) ) ) ) == "2"
			lRet := .F.
			Aviso("Data de Aula", "Conforme a configuração do curso vigente, o dia da semana da data informada não é um dia válido para alocação de aulas.", { "Ok" } )
		Endif
	EndIf
EndIf
    
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica para curso com apontamento de faltas mensal se ja existe falta apontada no mes informado ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
If lRet .and. nOpc != 3 .and. cTipGrd == '1'
	DbSelectArea("JAR")
	DbSetOrder(1)
	JAR->( dbSeek( xFilial("JAR")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI ) )
	cDis      := aColsAnt[nNAnt][Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_CODDIS"})]
	if lSubTurma 
		If aColsAnt[nNAnt][Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_SUBTUR"})] != "    "
			cSubTur := aColsAnt[nNAnt][Ascan(aHeaderAnt, {|x| AllTrim(x[2]) == "JBL_SUBTUR"})]
		else   
			cSubTur := "    " 
		endif
	EndIf
	cQuery := "SELECT "
	cQuery += "JCG.JCG_FILIAL FILIAL , JCG.JCG_CODCUR CURSO , JCG.JCG_PERLET PERIODO ,JCG.JCG_HABILI HABILI, "
	cQuery += "JCG.JCG_TURMA TURMA , JCG.JCG_DISCIP  DISCIP "
	
	If lSubTurma
		cQuery +=", JCG.JCG_SUBTUR SUBTUR , JCG.JCG_DATA DAT "
	Else
		cQuery +=", JCG.JCG_DATA DAT "
	Endif                           
	
	cQuery +="FROM  "+RetSQLName("JCG")+" JCG "  
	
	cQuery += "WHERE JCG.D_E_L_E_T_ <> '*' "     
	
	cQuery += "and JCG.JCG_FILIAL  = '" + xFilial("JCG") +"' "  
	cQuery += "and JCG.JCG_CODCUR  = '" + M->JBK_CODCUR + "' "
	cQuery += "and JCG.JCG_PERLET  = '" + M->JBK_PERLET + "' "
	cQuery += "and JCG.JCG_HABILI  = '" + M->JBK_HABILI + "' "
	cQuery += "and JCG.JCG_TURMA   = '" + M->JBK_TURMA  + "' "
	cQuery += "and JCG.JCG_DISCIP  = '" +	cDis + "' "
	
	If lSubTurma
		cQuery += "and JCG.JCG_SUBTUR   = '" +cSubTur+ "' "
	Endif
	
	cQuery := ChangeQuery(cQuery)    
		
		
	If Select("QRB") > 0
		QRB->(dbCloseArea())
	Endif
		
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRB", .F., .T.)
		
	If !Empty("QRB")    
		QRB->(dbgotop()) 
		While QRB->( !eof() )       
			If JAR->JAR_APFALT == '1' // grade diaria
				If  SubStr(QRB->DAT,1,6) == SubStr(DTOS(dData),1,6)
					lRet := .F.
				Endif          
			Else                      
				If JAR->JAR_APFALT == '2' // mensal
					If  Month(dData) == Val(SubStr(QRB->DAT,5,2))
						lRet := .F.
					Endif          
				Else 
					// por periodo letivo e avaliacao
					lRet := .F.
				EndIf	
			EndIf	
			QRB->( Dbskip() )
		End  
	Endif	
		
	If lRet ==.F.
		Aviso(STR0194,STR0195,{ "OK" } ) 
	Endif	
		
Endif	    
	    

Return lRet


/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³AC180GrvDt ³ Autor ³ Marco Aurelio       ³ Data ³ 16/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Grava datas especificas no arquivo TRB                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ AC180GrvDt()							    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA180		    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC180GrvDt()
Local cDiaSem := Str(Iif(oFolder:nOption==7,1,oFolder:nOption+1),1)
Local nInd    := 0
Local cDis	  := aColsAnt[nNAnt][GDFieldPos("JBL_CODDIS",aHeaderAnt)]
Local cLocal  := aColsAnt[nNAnt][GDFieldPos("JBL_CODLOC",aHeaderAnt)]
Local cPredio := aColsAnt[nNAnt][GDFieldPos("JBL_CODPRE",aHeaderAnt)]
Local cAndar  := aColsAnt[nNAnt][GDFieldPos("JBL_ANDAR",aHeaderAnt)]
Local cSala   := aColsAnt[nNAnt][GDFieldPos("JBL_CODSAL",aHeaderAnt)]
Local cHora1  := aColsAnt[nNAnt][GDFieldPos("JBL_HORA1",aHeaderAnt)]
Local cHora2  := aColsAnt[nNAnt][GDFieldPos("JBL_HORA2",aHeaderAnt)]
Local cItem   := aColsAnt[nNAnt][GDFieldPos("JBL_ITEM",aHeaderAnt)]
Local cSubTur := ""
Local cMatprf := ""
Local nX      := 0
If lSubturma                   
	cSubTur := aColsAnt[nNAnt][GDFieldPos("JBL_SUBTUR",aHeaderAnt)]
EndIf
if lJCGMatPrf
    cMatPrf := aColsAnt[nNAnt][GDFieldPos("JBL_MATPRF",aHeaderAnt)]
EndIf 

lAltLin := .T.      

TRB->( dbSetOrder(3) )
TRB->( dbSeek( M->(JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA)+cDiaSem+cItem) )
While TRB->(JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_DIASEM+ITEMGRADE) == M->(JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA)+cDiaSem+cItem
	RecLock("TRB",.F.)
	TRB->EXCLUIR := "1"
	TRB->( dbSkip() )
End
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Varre aCols considerando somente linhas validas  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nInd:=1 To Len(aCols)
	
	If !Empty(aCols[nInd][GDFieldPos("JD2_DATA")])
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza TRB com os dados informados no acols                          	    ³
		//³                                                          			        ³
		//³ Ordem: Curso+Periodo+Turma+Dia da Semana+Item da Grade+Data      			³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TRB->(dbSetOrder(3))
		
		If TRB->( dbSeek( M->(JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA)+cDiaSem+cItem+DtoS(aCols[nInd][GDFieldPos("JD2_DATA")]) ) )
			RecLock("TRB",.F.)
		Else
			RecLock("TRB",.T.)
		EndIf
		
		TRB->JD2_CODCUR := M->JBK_CODCUR
		TRB->JD2_PERLET := M->JBK_PERLET
		TRB->JD2_HABILI := M->JBK_HABILI
		TRB->JD2_TURMA  := M->JBK_TURMA
		TRB->JD2_DIASEM := cDiaSem
		TRB->JD2_CODDIS := cDis
		TRB->JD2_CODLOC := cLocal
		TRB->JD2_CODPRE := cPredio
		TRB->JD2_ANDAR  := cAndar
		TRB->JD2_CODSAL := cSala
		TRB->JD2_HORA1  := cHora1
		TRB->JD2_HORA2  := cHora2
		TRB->JD2_DATA   := GDFieldGet("JD2_DATA", nInd)
		TRB->ITEMGRADE  := cItem
		TRB->EXCLUIR    := IIf( GDDeleted(nInd),"1","2" )
		if lSubTurma 
			TRB->JD2_SUBTUR := cSubTur
		EndIf
		if lJCGMatPrf
			TRB->JD2_MATPRF := cMatPrf
		EndIf
		For nX := 1 To Len(aHeader)
			If aHeader[nX,10] <> "V"
				&("TRB->"+alltrim(aHeader[nX][2])):= GDFieldGet(aHeader[nX][2], nInd)
			endif
		Next nX
		TRB->( MsUnLock() )
		
	EndIf
	
Next nInd

Return

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³AC180HorL  ³ Autor ³ Marco Aurelio       ³ Data ³ 16/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida se houve alteracao de horario ou local referente a  ³±±
±±³          ³a tabela de Datas especificas de Aulas                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ AC180HorL()    				    				 		 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA180		    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC180HorL(cHora1,cHora2,cSala)
Local nPosHor1 := Ascan(aHeader, {|x| AllTrim(x[2]) == "JBL_HORA1"})
Local nPosHor2 := Ascan(aHeader, {|x| AllTrim(x[2]) == "JBL_HORA2"})
Local nPosLoc  := Ascan(aHeader, {|x| AllTrim(x[2]) == "JBL_CODLOC"})
Local nPosPred := Ascan(aHeader, {|x| AllTrim(x[2]) == "JBL_CODPRE"})
Local nPosAnd  := Ascan(aHeader, {|x| AllTrim(x[2]) == "JBL_ANDAR"})
Local nPosSal  := Ascan(aHeader, {|x| AllTrim(x[2]) == "JBL_CODSAL"})
Local nItem    := Ascan(aHeader, {|x| AllTrim(x[2]) == "JBL_ITEM"})
Local cDiaSem  := ""

If Type( "cTipGrd" ) == "C" .And. cTipGrd == "2"
	Return .T.
EndIf

DEFAULT cHora1  := aCols[n][GDFieldPos("JBL_HORA1")]
DEFAULT cHora2  := aCols[n][GDFieldPos("JBL_HORA2")]
DEFAULT cSala   := aCols[n][GDFieldPos("JBL_CODSAL")]

cDiaSem  := Str(If(oFolder:nOption==7,1,oFolder:nOption+1),1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se houve alteracao de horario ou local e avalia datas especificas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRB->(dbSetOrder(3))

If TRB->(dbSeek(M->(JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA)+cDiaSem+aCols[n][nItem])) .and. (TRB->EXCLUIR # "1")
	
	If 	( TRB->(JD2_HORA1+JD2_HORA2+JD2_CODLOC+JD2_CODPRE)) #;
		( cHora1+cHora2+aCols[n][nPosLoc]+aCols[n][nPosPred] )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Houve alteracao de horario ou local na grade.                   ³
		//³ As datas de aulas especificas da disciplina alterada 			³
		//³ deverao ser informadas novamente.                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Help(" ", 1, "ACAA180_29")
		
		While 	( TRB->(JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_DIASEM+ITEMGRADE) ) ==;
			( M->(JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA)+cDiaSem+aCols[n][nItem] )
			
			TRB->(RecLock("TRB",.F.))
			
			TRB->EXCLUIR := "1"
			
			TRB->(MsUnLock())
			TRB->(dbSkip())
			
		EndDo
		
	EndIf
	
EndIf

Return(.t.)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC180Dup  ³ Autor ³ Marco Aurelio         ³ Data ³ 19/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Possibilita a inclusao de um novo Grade a partir de um ja  ³±±
±±³          ³ existente                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC180Dup(cAlias,nReg,nOpc)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias= Alias do arquivo                                   ³±±
±±³          ³ nReg  = Numero do registro                                 ³±±
±±³          ³ nOpc  = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACA110                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC180Dup(cAlias,nReg,nOpc)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua a chamada da rotina de inclusao de Grade ³
//³A replicacao so e possivel se as diciplinas da  ³
//³grade curriculr do curso de origem forem as mes ³
//³mas que o curso de destino  					   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AC180Manut(cAlias,nReg,3,.T.)

Return(Nil)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC180AltC ³ Autor ³ Rafael Rodrigues      ³ Data ³ 29/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica as disciplinas nos aCols pertencem aa grade       ³±±
±±³          ³ curricular do curso selecionado.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAA180                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC180AltC( cCodCur )
local pCols
local aArrays	:= {}
local nPCodHor	:= 0
local nPCodDis	:= 0
local nCodLoc	:= 0
local nDLocal	:= 0
local nCodPre	:= 0
local nDPredi	:= 0
local nAndar	:= 0
local nCodSal	:= 0
local nDSala	:= 0
local cCodLoc	:= ""
local cDLocal	:= ""
local cCodPre	:= ""
local cDPredi	:= ""
local cAndar	:= ""
local cCodSal	:= ""
local cDSala	:= ""
local i, j, k
Local lExisteGrade := .T.

If cTipGrd == "1"
	
	aArrays	:= {"aColsSeg","aColsTer","aColsQua","aColsQui","aColsSex","aColsSab","aColsDom"}
	nPCodHor:= GDFieldPos( "JBL_CODHOR" )
	nPCodDis:= GDFieldPos( "JBL_CODDIS" )
	nCodLoc	:= GDFieldPos( "JBL_CODLOC" )
	nDLocal	:= GDFieldPos( "JBL_DLOCAL" )
	nCodPre	:= GDFieldPos( "JBL_CODPRE" )
	nDPredi	:= GDFieldPos( "JBL_DPREDI" )
	nAndar	:= GDFieldPos( "JBL_ANDAR" )
	nCodSal	:= GDFieldPos( "JBL_CODSAL" )
	nDSala	:= GDFieldPos( "JBL_DSALA" )
	cCodLoc	:= Posicione( "JBO", 1, xFilial("JBO")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA, "JBO_CODLOC" )
	cDLocal	:= Iif(Inclui, "", Posicione("JA3",1,xFilial("JA3") + cCodLoc,"JA3_DESLOC"))
	cCodPre	:= Posicione( "JBO", 1, xFilial("JBO")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA, "JBO_CODPRE" )
	cDPredi	:= Iif(Inclui, "", Posicione("JA4",1,xFilial("JA4") + cCodLoc + cCodPre,"JA4_DESPRE"))
	cAndar	:= Posicione( "JBO", 1, xFilial("JBO")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA, "JBO_ANDAR" )
	cCodSal	:= Posicione( "JBO", 1, xFilial("JBO")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA, "JBO_CODSAL" )
	cDSala	:= Iif(Inclui, "", Posicione("JA5",1,xFilial("JA5") + cCodLoc + cCodPre + cAndar + cCodSal,"JA5_DESCSA"))
	
	If oFolder:nOption == 1
		aColsSeg	:= aClone(aCols)
		pCols		:= @aColsSeg
	ElseIf oFolder:nOption == 2
		aColsTer	:= aClone(aCols)
		pCols		:= @aColsTer
	ElseIf oFolder:nOption == 3
		aColsQua	:= aClone(aCols)
		pCols		:= @aColsQua
	ElseIf oFolder:nOption == 4
		aColsQui	:= aClone(aCols)
		pCols		:= @aColsQui
	ElseIf oFolder:nOption == 5
		aColsSex	:= aClone(aCols)
		pCols		:= @aColsSex
	ElseIf oFolder:nOption == 6
		aColsSab	:= aClone(aCols)
		pCols		:= @aColsSab
	ElseIf oFolder:nOption == 7
		aColsDom	:= aClone(aCols)
		pCols		:= @aColsDom
	Endif
	
	JAS->( dbSetOrder(2) )
	
	for i := 1 to len( aArrays )
		for j := 1 to len( &(aArrays[i]) )

			// Verifica se a disciplina consta no curriculo do curso ou e equivalente
			dbSelectArea("JAS") // Cadastro de Periodo Letivo X Disciplinas
			dbSetOrder(2)   	// Curso + Periodo Letivo + Item
			If JAS->( !dbSeek( xFilial("JAS") + M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+&(aArrays[i])[j][nPCodDis]) )

				lExisteGrade := .F.	

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se a disciplina é equivalente.                                                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				JC8->(dbSetOrder(1))
				JC8->(dbSeek(xFilial("JC8") + &(aArrays[i])[j][nPCodDis]))

				While JC8->(!Eof())
					If JAS->(dbSeek( xFilial("JAS") + M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI + JC8->JC8_DISC2 ) )
						lExisteGrade := .T.
						Exit
					EndIf
					JC8->(dbSkip())
				EndDo

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se a disciplina é equivalente.                                                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				JC8->(dbSetOrder(2))
				JC8->(dbSeek(xFilial("JC8") + &(aArrays[i])[j][nPCodDis]))

				While JC8->(!Eof())
					If JAS->(dbSeek( xFilial("JAS") + M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI + JC8->JC8_DISC1 ) )
						lExisteGrade := .T.
						Exit
					EndIf
					JC8->(dbSkip())
				EndDo
			EndIf

			if !Empty( &(aArrays[i])[j][nPCodDis] ) .and. !lExisteGrade
				&(aArrays[i])[j][len(aHeader)+1] := .T.
				// Verifica se o horario corresponde ao turno do curso
			elseif !Empty( &(aArrays[i])[j][nPCodHor] ) .and. Posicione("JBC",1,xFilial("JBC")+&(aArrays[i])[j][nPCodHor], "JBC_TURNO") <> Posicione("JAH",1,xFilial("JAH")+M->JBK_CODCUR,"JAH_TURNO")
				&(aArrays[i])[j][len(aHeader)+1] := .T.
			endif
			
			if nCodLoc > 0
				&(aArrays[i])[j][nCodLoc] := cCodLoc
				if nDLocal > 0
					&(aArrays[i])[j][nDLocal] := cDLocal
				endif
			endif
			if nCodPre > 0
				&(aArrays[i])[j][nCodPre] := cCodPre
				if nDPredi > 0
					&(aArrays[i])[j][nDPredi] := cDPredi
				endif
			endif
			if nAndar > 0
				&(aArrays[i])[j][nAndar] := cAndar
			endif
			if nCodSal > 0
				&(aArrays[i])[j][nCodSal] := cCodSal
				if nDSala > 0
					&(aArrays[i])[j][nDSala] := cDSala
				endif
			endif
			
		next j
	next i
	
	aCols := aClone( pCols )
	
	oGetSeg:Refresh()
	oGetTer:Refresh()
	oGetQua:Refresh()
	oGetQui:Refresh()
	oGetSex:Refresh()
	oGetSab:Refresh()
	oGetDom:Refresh()
	oFolder:Refresh()
	oEnch:Refresh()
ElseIf cTipGrd == "2"
	nPCodDis:= GDFieldPos( "JD2_CODDIS" )
	i := 1
	
	// Desativa na aCols as linhas cuja disciplina nao faca parte da grade curricular do curso
	JAS->( dbSetOrder(2) )	//Curso+Serie+Habili+Discip
	aEval( aCols, {|x| if( !Empty(x[nPCodDis]) .and. JAS->( !dbSeek( xFilial("JAS")+mv_par01+mv_par02+mv_par03+x[nPCodDis] ) ), aCols[i,len(aCols[i])] := .T., nil ), i++ } )
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC180Filt    ³ Autor ³ Marcos Cesar      ³ Data ³ 26/08/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Faz um filtro no F3 usado na disciplina da Grade de Aulas. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC180Filt()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa180                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC180Filt()
return (xFilial("JAS")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI)

////////////////////////////////////////////////////////////////////////////
Function A180AltJC7()
Return .T.

/////////////////////////////////////////////////////////////////////////////
Function A180AltJCE()
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC180GTrb ºAutor  ³Rafael Rodrigues    º Data ³  05/Abr/03  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta matrizes de trabalho com as grades dos alunos alocadosº±±
±±º          ³nesta grade, para uso na validacao dos conflitos de horariosº±±
±±º          ³(aGrdA, aGrdB e aGrdC)                                      º±±
±±º          ³                                                            º±±
±±º          ³Monta, tambem uma matriz de trabalho para controlar os      º±±
±±º          ³estouros de vagas no JCE em virtude das alteracoes na grade.º±±
±±º          ³(aVagA)                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³AC180Manut                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC180GTrb( nOpc, lBatch )
Local aArea		:= GetArea()
Local cQuery
Local lSeek
Local aStru		:= {}
Local i
Local bWhile
Local nTotal	:= 0
Local nPos
Local nPosC
Local cTipo
Local lSubTurOk := .F. 
Local cSitdis 	:= ""
Local cSitu		:= ""
Local lSeq		:= JC7->(FieldPos('JC7_SEQ')) > 0
Local cSeq      := ""
Default lBatch := .F.

if nOpc == 4
	if nTamChave == 0
		nTamChave += TamSX3("JC7_CODCUR")[1]
		nTamChave += TamSX3("JC7_PERLET")[1]
		nTamChave += TamSX3("JC7_HABILI")[1]
		nTamChave += TamSX3("JC7_TURMA")[1]
		nTamChave += TamSX3("JC7_DIASEM")[1]
		nTamChave += TamSX3("JC7_HORA1")[1]
		nTamChave += TamSX3("JC7_HORA2")[1]
		nTamChave += TamSX3("JC7_CODLOC")[1]
		nTamChave += TamSX3("JC7_CODPRE")[1]
		nTamChave += TamSX3("JC7_ANDAR")[1]
		nTamChave += TamSX3("JC7_CODSAL")[1]
		nTamChave += TamSX3("JC7_DISCIP")[1]
	endif
	
	//
	// aGrdA - ALUNOS UTILIZANDO A GRADE
	//
	// aGrdA[n,1] = RA do Aluno
	// aGrdA[n,2] = Aluno de Outra Turma? S/N
	// aGrdA[n,3] = Nome do aluno
	// aGrdA[n,4] = Subturma do aluno
	aGrdA	:= {}
	
	//
	// aGrdB - GRADES DOS ALUNOS ENVOLVIDOS
	//
	// aGrdB[n, 1] = RA do Aluno
	// aGrdB[n, 2] = Curso Vigente
	// aGrdB[n, 3] = Periodo Letivo
	// aGrdB[n, 4] = Habilitacao
	// aGrdB[n, 5] = Turma
	// aGrdB[n, 6] = Disciplina
	// aGrdB[n, 7] = Codigo do Horario
	// aGrdB[n, 8] = Hora Inicio
	// aGrdB[n, 9] = Hora Termino
	// aGrdB[n,10] = Data Inicio da Disciplina na JBL
	// aGrdB[n,11] = Data Termino da Disciplina na JBL
	// aGrdB[n,12] = Data Inicio do Periodo Letivo na JAR
	// aGrdB[n,13] = Data Termino do Periodo Letivo na JAR
	// aGrdB[n,14] = Item na Grade de Aulas
	// aGrdB[n,15] = Dia da Semana 1..7
	// aGrdB[n,16] = Flag de Alteracao: S/N
	// aGrdB[n,17] = Chave para busca na JC7
	// aGrdB[n,18] = Flag de Aula que pode conflitar: S/N
	// aGrdB[n,19] = Sub-turma
	aGrdB	:= {}
	
	//
	// aGrdC - STATUS DAS DISCIPLINAS DAS GRADES DOS ALUNOS
	//
	// aGrdC[n, 1] = RA do Aluno
	// aGrdC[n, 2] = Disciplina
	// aGrdC[n, 3] = JC7_SITDIS
	// aGrdC[n, 4] = JC7_SITUAC
	// aGrdC[n, 5] = JC7_OUTCUR
	// aGrdC[n, 6] = JC7_OUTPER
	// aGrdC[n, 7] = JC7_OUTHAB
	// aGrdC[n, 8] = JC7_OUTTUR
	// aGrdC[n, 9] = JC7_MEDFIM
	// aGrdC[n,10] = JC7_MEDANT
	// aGrdC[n,11] = JC7_MEDCON
	// aGrdC[n,12] = JC7_DISDP
	// aGrdC[n,13] = JC7_SITDP
	// aGrdC[n,14] = JC7_BOLETO
	// aGrdC[n,15] = JC7_DPBAIX
	// aGrdC[n,16] = JC7_CURDP
	// aGrdC[n,17] = JC7_PERDP
	// aGrdC[n,18] = JC7_HABDP
	// aGrdC[n,19] = JC7_TURDP
	// aGrdC[n,20] = JC7_CURORI
	// aGrdC[n,21] = JC7_PERORI
	// aGrdC[n,22] = JC7_HABORI
	// aGrdC[n,23] = JC7_TURORI
	// aGrdC[n,24] = JC7_DISORI
	// aGrdC[n,25] = JC7_SITORI
	// aGrdC[n,26] = JC7_CODINS
	// aGrdC[n,27] = JC7_ANOINS
	// aGrdC[n,28] = JC7_DESMCO
	// aGrdC[n,29] = JC7_SEQ
	aGrdC	:= {}
	
	cQuery := "SELECT DISTINCT"
	cQuery += " JC7.JC7_NUMRA  NUMRA,"
	cQuery += " JC7.JC7_CODCUR CODCUR,"
	cQuery += " JC7.JC7_PERLET PERLET,"
	cQuery += " JC7.JC7_HABILI HABILI,"
	cQuery += " JC7.JC7_TURMA  TURMA,"
	cQuery += " JC7.JC7_DISCIP DISCIP,"
	cQuery += " JC7.JC7_SITDIS SITDIS,"
	cQuery += " JC7.JC7_CODHOR CODHOR,"
	cQuery += " JC7.JC7_HORA1  HORA1,"
	cQuery += " JC7.JC7_HORA2  HORA2,"
	cQuery += " JC7.JC7_SITUAC SITUAC,"
	cQuery += " JC7.JC7_MEDFIM MEDFIM,"
	cQuery += " JC7.JC7_MEDCON MEDCON,"
	cQuery += " JC7.JC7_MEDANT MEDANT,"
	cQuery += " JC7.JC7_OUTCUR OUTCUR,"
	cQuery += " JC7.JC7_OUTPER OUTPER,"
	cQuery += " JC7.JC7_OUTHAB OUTHAB,"
	cQuery += " JC7.JC7_OUTTUR OUTTUR,"
	cQuery += " JC7.JC7_DISDP  DISDP,"
	cQuery += " JC7.JC7_SITDP  SITDP,"
	cQuery += " JC7.JC7_BOLETO BOLETO,"
	cQuery += " JC7.JC7_DPBAIX DPBAIX,"
	cQuery += " JC7.JC7_CURDP  CURDP,"
	cQuery += " JC7.JC7_PERDP  PERDP,"
	cQuery += " JC7.JC7_HABDP  HABDP,"
	cQuery += " JC7.JC7_TURDP  TURDP,"
	cQuery += " JC7.JC7_CURORI CURORI,"
	cQuery += " JC7.JC7_PERORI PERORI,"
	cQuery += " JC7.JC7_HABORI HABORI,"
	cQuery += " JC7.JC7_TURORI TURORI,"
	cQuery += " JC7.JC7_DISORI DISORI,"
	cQuery += " JC7.JC7_SITORI SITORI,"
	cQuery += " JC7.JC7_CODINS CODINS,"
	cQuery += " JC7.JC7_ANOINS ANOINS,"
	cQuery += " JC7.JC7_DESMCO DESMCO,"
	cQuery += " 'N'            OUTRAT,"
	cQuery += " JBL.JBL_DATA1  DATA1,"
	cQuery += " JBL.JBL_DATA2  DATA2,"
	cQuery += " JBL.JBL_ITEM   ITEM_,"
	cQuery += " JBL.JBL_DIASEM DIASEM_,"
	cQuery += " JC7.JC7_CODCUR CHAVE_1,"
	cQuery += " JC7.JC7_PERLET CHAVE_2,"
	cQuery += " JC7.JC7_HABILI CHAVE_3,"
	cQuery += " JC7.JC7_TURMA  CHAVE_4,"
	cQuery += " JC7.JC7_DIASEM CHAVE_5,"
	cQuery += " JC7.JC7_HORA1  CHAVE_6,"
	cQuery += " JC7.JC7_HORA2  CHAVE_7,"
	cQuery += " JC7.JC7_CODLOC CHAVE_8,"
	cQuery += " JC7.JC7_CODPRE CHAVE_9,"
	cQuery += " JC7.JC7_ANDAR  CHAVE_10,"
	cQuery += " JC7.JC7_CODSAL CHAVE_11,"
	cQuery += " JC7.JC7_DISCIP CHAVE_12,"
	cQuery += " JBL.JBL_CODLOC CODLOC,"
	cQuery += " JBL.JBL_CODPRE CODPRE,"
	cQuery += " JBL.JBL_ANDAR  ANDAR,"
	cQuery += " JBL.JBL_CODSAL CODSAL,"
	cQuery += " JBL.JBL_MATPRF MATPRF,"
	cQuery += " JC7.JC7_CODPRF CODPRF,"   

	if JBL->( FieldPos("JBL_MODALI") ) > 0
		cQuery += " JBL.JBL_MODALI MODALI,"
	else
		cQuery += " '01' MODALI,"
	endif

	if lSubTurma
		cQuery += " JBL.JBL_SUBTUR SUBTUR,"
	else
		cQuery += " '    ' SUBTUR,"
	endif
	if lSeq
		cQuery += " JC7.JC7_SEQ SEQ "
	else
		cQuery += " '   ' SEQ "
	endif
	
	cQuery += " "
	
	cQuery += "FROM"
	cQuery += " "+RetSQLName("JC7")+" JC7 LEFT JOIN"
	cQuery += " "+RetSQLName("JBL")+" JBL ON"
	cQuery += " JC7.JC7_CODCUR = JBL.JBL_CODCUR AND JC7.JC7_PERLET = JBL.JBL_PERLET AND JC7.JC7_HABILI = JBL.JBL_HABILI AND JC7.JC7_TURMA  = JBL.JBL_TURMA AND"
	cQuery += " JC7.JC7_DISCIP = JBL.JBL_CODDIS AND JC7.JC7_DIASEM = JBL.JBL_DIASEM AND JC7.JC7_CODHOR = JBL.JBL_CODHOR AND JC7.JC7_HORA1  = JBL.JBL_HORA1 AND"
	cQuery += " JC7.JC7_HORA2  = JBL.JBL_HORA2  AND JC7.JC7_CODPRF = JBL.JBL_MATPRF AND JC7.JC7_CODPR2 = JBL.JBL_MATPR2 AND JC7.JC7_CODPR3 = JBL.JBL_MATPR3 AND"
	cQuery += " JC7.JC7_CODPR4 = JBL.JBL_MATPR4 AND JC7.JC7_CODPR5 = JBL.JBL_MATPR5 AND JC7.JC7_CODPR6 = JBL.JBL_MATPR6 AND JC7.JC7_CODPR7 = JBL.JBL_MATPR7 AND"
	cQuery += " JC7.JC7_CODPR8 = JBL.JBL_MATPR8 AND JBL.JBL_FILIAL = '" + xFilial("JBL") + "' AND JBL.D_E_L_E_T_ <> '*' AND"
	cQuery += " JBL.JBL_CODCUR = '" + JBK->JBK_CODCUR + "' AND JBL.JBL_PERLET = '" + JBK->JBK_PERLET + "' AND"
	cQuery += " JBL.JBL_HABILI = '" + JBK->JBK_HABILI + "' AND JBL.JBL_TURMA  = '" + JBK->JBK_TURMA + "'"
	if lSubTurma
		cQuery += " AND JBL.JBL_SUBTUR in (' ', JC7.JC7_SUBTUR)"
	endif
	cQuery += " "
	
	cQuery += "WHERE"
	cQuery += " JC7.JC7_FILIAL = '"+xFilial("JC7")+"' and JC7.D_E_L_E_T_ <> '*'"
	cQuery += " and JC7.JC7_CODCUR = '"+JBK->JBK_CODCUR+"'"
	cQuery += " and JC7.JC7_PERLET = '"+JBK->JBK_PERLET+"'"
	cQuery += " and JC7.JC7_HABILI = '"+JBK->JBK_HABILI+"'"
	cQuery += " and JC7.JC7_TURMA  = '"+JBK->JBK_TURMA +"'"
	cQuery += " and JC7.JC7_OUTCUR = ' '"
	cQuery += " "
	If lSeq
		cQuery += " AND JC7.JC7_SEQ = ( SELECT MAX(JC71.JC7_SEQ) SEQ FROM "
		cQuery += RetSqlName("JC7") + " JC71 WHERE JC71.JC7_FILIAL = '" + xFilial("JC7") + "' "
		cQuery += " AND JC71.JC7_NUMRA = JC7.JC7_NUMRA "
		cQuery += " AND JC71.JC7_CODCUR = JC7.JC7_CODCUR "
		cQuery += " AND JC71.JC7_PERLET = JC7.JC7_PERLET "
		cQuery += " AND JC71.JC7_HABILI = JC7.JC7_HABILI "
		cQuery += " AND JC71.JC7_TURMA = JC7.JC7_TURMA   "
		cQuery += " AND JC71.JC7_DISCIP = JC7.JC7_DISCIP "
		cQuery += " AND JC71.D_E_L_E_T_ = ' ' ) "		
	EndIf
	
	cQuery += "UNION"
	cQuery += " "
	
	cQuery += "SELECT DISTINCT"
	cQuery += " JC7.JC7_NUMRA  NUMRA,"
	cQuery += " JC7.JC7_CODCUR CODCUR,"
	cQuery += " JC7.JC7_PERLET PERLET,"
	cQuery += " JC7.JC7_HABILI HABILI,"
	cQuery += " JC7.JC7_TURMA  TURMA,"
	cQuery += " JC7.JC7_DISCIP DISCIP,"
	cQuery += " JC7.JC7_SITDIS SITDIS,"
	cQuery += " JC7.JC7_CODHOR CODHOR,"
	cQuery += " JC7.JC7_HORA1  HORA1,"
	cQuery += " JC7.JC7_HORA2  HORA2,"
	cQuery += " JC7.JC7_SITUAC SITUAC,"
	cQuery += " JC7.JC7_MEDFIM MEDFIM,"
	cQuery += " JC7.JC7_MEDCON MEDCON,"
	cQuery += " JC7.JC7_MEDANT MEDANT,"
	cQuery += " JC7.JC7_OUTCUR OUTCUR,"
	cQuery += " JC7.JC7_OUTPER OUTPER,"
	cQuery += " JC7.JC7_OUTHAB OUTHAB,"
	cQuery += " JC7.JC7_OUTTUR OUTTUR,"
	cQuery += " JC7.JC7_DISDP  DISDP,"
	cQuery += " JC7.JC7_SITDP  SITDP,"
	cQuery += " JC7.JC7_BOLETO BOLETO,"
	cQuery += " JC7.JC7_DPBAIX DPBAIX,"
	cQuery += " JC7.JC7_CURDP  CURDP,"
	cQuery += " JC7.JC7_PERDP  PERDP,"
	cQuery += " JC7.JC7_HABDP  HABDP,"
	cQuery += " JC7.JC7_TURDP  TURDP,"
	cQuery += " JC7.JC7_CURORI CURORI,"
	cQuery += " JC7.JC7_PERORI PERORI,"
	cQuery += " JC7.JC7_HABORI HABORI,"
	cQuery += " JC7.JC7_TURORI TURORI,"
	cQuery += " JC7.JC7_DISORI DISORI,"
	cQuery += " JC7.JC7_SITORI SITORI,"
	cQuery += " JC7.JC7_CODINS CODINS,"
	cQuery += " JC7.JC7_ANOINS ANOINS,"
	cQuery += " JC7.JC7_DESMCO DESMCO,"
	cQuery += " 'S' OUTRAT,"
	cQuery += " JBL.JBL_DATA1  DATA1,"
	cQuery += " JBL.JBL_DATA2  DATA2,"
	cQuery += " JBL.JBL_ITEM   ITEM_,"
	cQuery += " JBL.JBL_DIASEM DIASEM_,"
	cQuery += " JC7.JC7_CODCUR CHAVE_1,"
	cQuery += " JC7.JC7_PERLET CHAVE_2,"
	cQuery += " JC7.JC7_HABILI CHAVE_3,"
	cQuery += " JC7.JC7_TURMA  CHAVE_4,"
	cQuery += " JC7.JC7_DIASEM CHAVE_5,"
	cQuery += " JC7.JC7_HORA1  CHAVE_6,"
	cQuery += " JC7.JC7_HORA2  CHAVE_7,"
	cQuery += " JC7.JC7_CODLOC CHAVE_8,"
	cQuery += " JC7.JC7_CODPRE CHAVE_9,"
	cQuery += " JC7.JC7_ANDAR  CHAVE_10,"
	cQuery += " JC7.JC7_CODSAL CHAVE_11,"
	cQuery += " JC7.JC7_DISCIP CHAVE_12,"
	cQuery += " JBL.JBL_CODLOC CODLOC,"
	cQuery += " JBL.JBL_CODPRE CODPRE,"
	cQuery += " JBL.JBL_ANDAR  ANDAR,"
	cQuery += " JBL.JBL_CODSAL CODSAL,"
	cQuery += " JBL.JBL_MATPRF MATPRF," 
	cQuery += " JC7.JC7_CODPRF CODPRF,"
	if JBL->( FieldPos("JBL_MODALI") ) > 0
		cQuery += " JBL.JBL_MODALI MODALI,"
	else
		cQuery += " '01' MODALI,"
	endif
	
	if lSubTurma
		cQuery += " JBL.JBL_SUBTUR SUBTUR,"
	else
		cQuery += " '    ' SUBTUR,"
	endif
	if lSeq
		cQuery += " JC7.JC7_SEQ SEQ "
	else
		cQuery += " '   ' SEQ "
	endif
	
	cQuery += " "
	
	cQuery += "FROM"
	cQuery += " "+RetSQLName("JC7")+" JC7 LEFT JOIN"
	cQuery += " "+RetSQLName("JBL")+" JBL ON"
	cQuery += " JC7.JC7_OUTCUR = JBL.JBL_CODCUR AND JC7.JC7_OUTPER = JBL.JBL_PERLET AND JC7.JC7_OUTHAB = JBL.JBL_HABILI AND JC7.JC7_OUTTUR = JBL.JBL_TURMA AND"
	cQuery += " JC7.JC7_DISCIP = JBL.JBL_CODDIS AND JC7.JC7_DIASEM = JBL.JBL_DIASEM AND JC7.JC7_CODHOR = JBL.JBL_CODHOR AND JC7.JC7_HORA1  = JBL.JBL_HORA1 AND"
	cQuery += " JC7.JC7_HORA2  = JBL.JBL_HORA2  AND JC7.JC7_CODPRF = JBL.JBL_MATPRF AND JC7.JC7_CODPR2 = JBL.JBL_MATPR2 AND JC7.JC7_CODPR3 = JBL.JBL_MATPR3 AND"
	cQuery += " JC7.JC7_CODPR4 = JBL.JBL_MATPR4 AND JC7.JC7_CODPR5 = JBL.JBL_MATPR5 AND JC7.JC7_CODPR6 = JBL.JBL_MATPR6 AND JC7.JC7_CODPR7 = JBL.JBL_MATPR7 AND"
	cQuery += " JC7.JC7_CODPR8 = JBL.JBL_MATPR8 AND JBL.JBL_FILIAL = '" + xFilial("JBL") + "' AND JBL.D_E_L_E_T_ <> '*' AND"
	cQuery += " JBL.JBL_CODCUR = '" + JBK->JBK_CODCUR + "' AND JBL.JBL_PERLET = '" + JBK->JBK_PERLET + "' AND"
	cQuery += " JBL.JBL_HABILI = '" + JBK->JBK_HABILI + "' AND JBL.JBL_TURMA  = '" + JBK->JBK_TURMA + "'"
	if lSubTurma
		cQuery += " AND JBL.JBL_SUBTUR in (' ', JC7.JC7_SUBTUR)"
	endif
	cQuery += " "
	
	cQuery += "WHERE"
	cQuery += " JC7.JC7_FILIAL = '"+xFilial("JC7")+"' and JC7.D_E_L_E_T_ <> '*'"
	cQuery += " and JC7.JC7_OUTCUR = '"+JBK->JBK_CODCUR+"'"
	cQuery += " and JC7.JC7_OUTPER = '"+JBK->JBK_PERLET+"'"
	cQuery += " and JC7.JC7_OUTHAB = '"+JBK->JBK_HABILI+"'"
	cQuery += " and JC7.JC7_OUTTUR = '"+JBK->JBK_TURMA +"'"
	If lSeq
		cQuery += " AND JC7.JC7_SEQ = ( SELECT MAX(JC71.JC7_SEQ) SEQ FROM "
		cQuery += RetSqlName("JC7") + " JC71 WHERE JC71.JC7_FILIAL = '" + xFilial("JC7") + "' "
		cQuery += " AND JC71.JC7_NUMRA = JC7.JC7_NUMRA  " 
		cQuery += " AND JC71.JC7_CODCUR = JC7.JC7_CODCUR "
		cQuery += " AND JC71.JC7_PERLET = JC7.JC7_PERLET "
		cQuery += " AND JC71.JC7_HABILI = JC7.JC7_HABILI "
		cQuery += " AND JC71.JC7_TURMA = JC7.JC7_TURMA   "
		cQuery += " AND JC71.JC7_DISCIP = JC7.JC7_DISCIP "
		cQuery += " AND JC71.D_E_L_E_T_ = ' ' ) "
	EndIf

	cQuery += " UNION "

	cQuery += "SELECT DISTINCT"
	cQuery += " JBE.JBE_NUMRA  NUMRA,"
	cQuery += " JBE.JBE_CODCUR CODCUR,"
	cQuery += " JBE.JBE_PERLET PERLET,"
	cQuery += " JBE.JBE_HABILI HABILI,"
	cQuery += " JBE.JBE_TURMA  TURMA,"
	cQuery += " ' '            DISCIP,"
	cQuery += " ' '            SITDIS,"
	cQuery += " ' '            CODHOR,"
	cQuery += " ' '            HORA1,"
	cQuery += " ' '            HORA2,"
	cQuery += " ' '            SITUAC,"
	cQuery += " 0              MEDFIM,"
	cQuery += " ' '            MEDCON,"
	cQuery += " 0              MEDANT,"
	cQuery += " ' '            OUTCUR,"
	cQuery += " ' '            OUTPER,"
	cQuery += " ' '            OUTHAB,"
	cQuery += " ' '            OUTTUR,"
	cQuery += " ' '            DISDP,"
	cQuery += " ' '            SITDP,"
	cQuery += " ' '            BOLETO,"
	cQuery += " ' '            DPBAIX,"
	cQuery += " ' '            CURDP,"
	cQuery += " ' '            PERDP,"
	cQuery += " ' '            HABDP,"
	cQuery += " ' '            TURDP,"
	cQuery += " ' '            CURORI,"
	cQuery += " ' '            PERORI,"
	cQuery += " ' '            HABORI,"
	cQuery += " ' '            TURORI,"
	cQuery += " ' '            DISORI,"
	cQuery += " ' '            SITORI,"
	cQuery += " ' '            CODINS,"
	cQuery += " ' '            ANOINS,"
	cQuery += " ' '            DESMCO,"
	cQuery += " 'N'            OUTRAT,"
	cQuery += " ' '            DATA1,"
	cQuery += " ' '            DATA2,"
	cQuery += " ' '            ITEM_,"
	cQuery += " ' '            DIASEM_,"
	cQuery += " JBE.JBE_CODCUR CHAVE_1,"
	cQuery += " JBE.JBE_PERLET CHAVE_2,"
	cQuery += " JBE.JBE_HABILI CHAVE_3,"
	cQuery += " JBE.JBE_TURMA  CHAVE_4,"
	cQuery += " ' '            CHAVE_5,"
	cQuery += " ' '            CHAVE_6,"
	cQuery += " ' '            CHAVE_7,"
	cQuery += " ' '            CHAVE_8,"
	cQuery += " ' '            CHAVE_9,"
	cQuery += " ' '            CHAVE_10,"
	cQuery += " ' '            CHAVE_11,"
	cQuery += " ' '            CHAVE_12,"
	cQuery += " ' '            CODLOC,"
	cQuery += " ' '            CODPRE,"
	cQuery += " ' '            ANDAR,"
	cQuery += " ' '            CODSAL,"
	cQuery += " ' '            MODALI,"
	cQuery += " ' ' 		   MATPRF,"
	cQuery += " ' ' 		   CODPRF,"   
	if lSubTurma
		cQuery += " JBE.JBE_SUBTUR SUBTUR,"
	else
		cQuery += " '    ' SUBTUR,"
	endif
	if lSeq
		cQuery += " JBE.JBE_SEQ SEQ "
	else
		cQuery += " '   ' SEQ "
	endif

	cQuery += " "
	
	cQuery += "FROM"
	cQuery += " "+RetSQLName("JBE")+" JBE "
	cQuery += "WHERE"
	cQuery += " JBE.JBE_FILIAL = '"+xFilial("JBE")+"' and JBE.D_E_L_E_T_ <> '*'"
	cQuery += " and JBE.JBE_CODCUR = '"+JBK->JBK_CODCUR+"'"
	cQuery += " and JBE.JBE_PERLET = '"+JBK->JBK_PERLET+"'"
	cQuery += " and JBE.JBE_HABILI = '"+JBK->JBK_HABILI+"'"
	cQuery += " and JBE.JBE_TURMA  = '"+JBK->JBK_TURMA +"'"
	cQuery += " and JBE.JBE_NUMRA not in ( SELECT JC7.JC7_NUMRA "
	cQuery += "                          FROM "+RetSQLName("JC7")+" JC7 "
	cQuery += "                         WHERE JC7.JC7_FILIAL = '"+xFilial("JC7")+"' and JC7.D_E_L_E_T_ = ' ' "
	cQuery += "                           and JC7.JC7_NUMRA  = JBE.JBE_NUMRA "
	cQuery += "                           and JC7.JC7_CODCUR = JBE.JBE_CODCUR "
	cQuery += "                           and JC7.JC7_PERLET = JBE.JBE_PERLET "
	cQuery += "                           and JC7.JC7_HABILI = JBE.JBE_HABILI "
	cQuery += "                           and JC7.JC7_TURMA  = JBE.JBE_TURMA ) "
	If lSeq
		cQuery += " AND JBE.JBE_SEQ = ( SELECT MAX(JBE1.JBE_SEQ) SEQ FROM "
		cQuery += RetSqlName("JBE") + " JBE1 WHERE JBE1.JBE_FILIAL = '"+  xFilial("JBE") + "' "
		cQuery += " AND JBE1.JBE_NUMRA = JBE.JBE_NUMRA "
		cQuery += " AND JBE1.JBE_CODCUR = JBE.JBE_CODCUR "
		cQuery += " AND JBE1.JBE_PERLET = JBE.JBE_PERLET "
		cQuery += " AND JBE1.JBE_HABILI = JBE.JBE_HABILI "
		cQuery += " AND JBE1.JBE_TURMA = JBE.JBE_TURMA   "
		cQuery += " AND JBE1.D_E_L_E_T_ = ' ' ) "
	EndIf
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F., .T.)
	TCSetField("QRY","DATA1","D")
	TCSetField("QRY","DATA2","D")
	
	QRY->( dbEval( {|| nTotal++ } ) )
	QRY->( dbGoTop() )
	
	if !lBatch
		ProcRegua( nTotal )
	endif
	
	while QRY->( !eof() )
		
		if !lBatch
			IncProc( STR0052 )	//"Carregando grades dos alunos..."
		endif
		
		if ( nPos := aScan( aGrdA, {|x| x[1] == QRY->NUMRA } ) ) == 0
			if lSubTurma .and. QRY->OUTRAT <> "S"
				aAdd( aGrdA, { QRY->NUMRA, QRY->OUTRAT, Posicione("JA2",1,xFilial("JA2")+QRY->NUMRA,"JA2_NOME"), Posicione("JBE",1,xFilial("JBE")+QRY->(NUMRA+CHAVE_1+CHAVE_2+CHAVE_3+CHAVE_4),"JBE_SUBTUR") } )
			else
				aAdd( aGrdA, { QRY->NUMRA, QRY->OUTRAT, Posicione("JA2",1,xFilial("JA2")+QRY->NUMRA,"JA2_NOME"), Space(4) } )
			endif
			nPos := Len( aGrdA )
		endif
		
		if !Empty( QRY->DISCIP )
			if !Empty( QRY->SUBTUR ) 
				aGrdA[nPos,4] := QRY->SUBTUR
			endif
			
			JC7->( DbSetOrder(1) )
			If lSeq
				nPosC := aScan( aGrdC, {|x| x[1] == QRY->NUMRA .and. x[2] == QRY->DISCIP .and. x[29] <= QRY->SEQ } )			
			Else
				nPosC := aScan( aGrdC, {|x| x[1] == QRY->NUMRA .and. x[2] == QRY->DISCIP } )
			Endif	
			if nPosC == 0
				aAdd( aGrdC, array( 29 ) )
				aGrdC[len(aGrdC), 1] := QRY->NUMRA
				aGrdC[len(aGrdC), 2] := QRY->DISCIP
				aGrdC[len(aGrdC), 3] := if( !Empty(QRY->SITDIS), QRY->SITDIS, '010' )
				aGrdC[len(aGrdC), 4] := if( !Empty(QRY->SITUAC), QRY->SITUAC, if( AC180Ativo(QRY->NUMRA) == '1', '1', 'A' ) )
				aGrdC[len(aGrdC), 5] := QRY->OUTCUR
				aGrdC[len(aGrdC), 6] := QRY->OUTPER
				aGrdC[len(aGrdC), 7] := QRY->OUTHAB
				aGrdC[len(aGrdC), 8] := QRY->OUTTUR
				aGrdC[len(aGrdC), 9] := QRY->MEDFIM
				aGrdC[len(aGrdC),10] := QRY->MEDANT
				aGrdC[len(aGrdC),11] := QRY->MEDCON
				aGrdC[len(aGrdC),12] := QRY->DISDP
				aGrdC[len(aGrdC),13] := QRY->SITDP
				aGrdC[len(aGrdC),14] := QRY->BOLETO
				aGrdC[len(aGrdC),15] := QRY->DPBAIX
				aGrdC[len(aGrdC),16] := QRY->CURDP
				aGrdC[len(aGrdC),17] := QRY->PERDP
				aGrdC[len(aGrdC),18] := QRY->HABDP
				aGrdC[len(aGrdC),19] := QRY->TURDP
				aGrdC[len(aGrdC),20] := QRY->CURORI
				aGrdC[len(aGrdC),21] := QRY->PERORI
				aGrdC[len(aGrdC),22] := QRY->HABORI
				aGrdC[len(aGrdC),23] := QRY->TURORI
				aGrdC[len(aGrdC),24] := QRY->DISORI
				aGrdC[len(aGrdC),25] := QRY->SITORI
				aGrdC[len(aGrdC),26] := QRY->CODINS
				aGrdC[len(aGrdC),27] := QRY->ANOINS
				aGrdC[len(aGrdC),28] := QRY->DESMCO
				aGrdC[len(aGrdC),29] := QRY->SEQ
				nPosC := len(aGrdC)
			Else
				aGrdC[nPosC, 3] := if( !Empty(QRY->SITDIS), QRY->SITDIS, '010' )
				aGrdC[nPosC, 4] := if( !Empty(QRY->SITUAC), QRY->SITUAC, if( AC180Ativo(QRY->NUMRA) == '1', '1', 'A' ) )			
				aGrdC[nPosC, 9] := QRY->MEDFIM
				aGrdC[nPosC,10] := QRY->MEDANT
				aGrdC[nPosC,11] := QRY->MEDCON
			endif
				
			if !lSubturma .or. aGrdA[nPos,4] == QRY->SUBTUR .or. Empty(QRY->SUBTUR) .or. Empty(aGrdA[nPos,4])
				//if aScan( aGrdB, {|x| x[1]+x[6]+x[7]+x[8]+x[9]+dtos(x[10])+dtos(x[11]) == QRY->(NUMRA+DISCIP+CODHOR+HORA1+HORA2+dtos(DATA1)+dtos(DATA2)) } ) == 0
				if AC180Seek( 2, { QRY->DIASEM_, QRY->ITEM_, QRY->NUMRA, QRY->DISCIP, if(lSubTurma, QRY->SUBTUR, Space(4)) } ) == 0
					aAdd( aGrdB, array( 19 ) )
					aGrdB[len(aGrdB), 1] := QRY->NUMRA
					aGrdB[len(aGrdB), 2] := QRY->CODCUR
					aGrdB[len(aGrdB), 3] := QRY->PERLET
					aGrdB[len(aGrdB), 4] := QRY->HABILI
					aGrdB[len(aGrdB), 5] := QRY->TURMA
					aGrdB[len(aGrdB), 6] := QRY->DISCIP
					aGrdB[len(aGrdB), 7] := QRY->CODHOR
					aGrdB[len(aGrdB), 8] := QRY->HORA1
					aGrdB[len(aGrdB), 9] := QRY->HORA2
					aGrdB[len(aGrdB),10] := QRY->DATA1
					aGrdB[len(aGrdB),11] := QRY->DATA2
					aGrdB[len(aGrdB),12] := Posicione("JAR", 1, xFilial("JAR")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI, "JAR_DATA1")
					aGrdB[len(aGrdB),13] := JAR->JAR_DATA2
					aGrdB[len(aGrdB),14] := QRY->ITEM_
					aGrdB[len(aGrdB),15] := QRY->DIASEM_
					aGrdB[len(aGrdB),16] := if( Empty( QRY->DIASEM_ ) .or. QRY->( CODLOC+CODPRE+ANDAR+CODSAL+MATPRF <> CHAVE_8+CHAVE_9+CHAVE_10+CHAVE_11+CODPRF ), "S", "N")
					aGrdB[len(aGrdB),17] := PadR( QRY->CHAVE_1 , TamSX3("JC7_CODCUR")[1] ) + ;
											PadR( QRY->CHAVE_2 , TamSX3("JC7_PERLET")[1] ) + ;
											PadR( QRY->CHAVE_3 , TamSX3("JC7_HABILI")[1] ) + ;
											PadR( QRY->CHAVE_4 , TamSX3("JC7_TURMA" )[1] ) + ;
											PadR( QRY->CHAVE_5 , TamSX3("JC7_DIASEM")[1] ) + ;
											PadR( QRY->CHAVE_6 , TamSX3("JC7_HORA1" )[1] ) + ;
											PadR( QRY->CHAVE_7 , TamSX3("JC7_HORA2" )[1] ) + ;
											PadR( QRY->CHAVE_8 , TamSX3("JC7_CODLOC")[1] ) + ;
											PadR( QRY->CHAVE_9 , TamSX3("JC7_CODPRE")[1] ) + ;
											PadR( QRY->CHAVE_10, TamSX3("JC7_ANDAR" )[1] ) + ;
											PadR( QRY->CHAVE_11, TamSX3("JC7_CODSAL")[1] ) + ;
											PadR( QRY->CHAVE_12, TamSX3("JC7_DISCIP")[1] )
					aGrdB[len(aGrdB),18] := if( aGrdC[nPosC,4]$"789A" .or. aGrdC[nPosC,3] == "006" .or. Posicione("JAE", 1, xFilial("JAE")+aGrdC[nPosC,2], "JAE_MODALI") <> "01" .or. !(QRY->MODALI$"  /01"), "N", "S" )
					aGrdB[len(aGrdB),19] := QRY->SUBTUR
				endif
				
				if Empty( QRY->CODHOR )
					DefAulas( nPos, nPosC )
				endif
			endif
		endif
		QRY->( dbSkip() )
	end
	
	QRY->( dbCloseArea() )
	
	dbSelectArea("JBL")	// Nao tire este dbSelectArea, pois depois de um dbCloseArea, o Posicione daria problema.
	
	//
	// Somente adiciona as demais disciplinas no arquivo se conflitos se o curso for regular e cursos de EAD
	//
	if Posicione( "JAH", 1, xFilial("JAH")+M->JBK_CODCUR, "JAH_TIPO" ) $ "001/004"
		JBL->( dbSetOrder(3) )
		JBL->( dbSeek( xFilial("JBL")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA ) )
		while JBL->( !eof() ) .and. JBL->( JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA ) == xFilial("JBL")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica tipo. 						                                                   	   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("JAS") // Cadastro de Periodo Letivo X Disciplinas
			dbSetOrder(2)   	// Curso + Periodo Letivo + Item
			If JAS->( !dbSeek( xFilial("JAS") + JBL->JBL_CODCUR+JBL->JBL_PERLET+JBL->JBL_HABILI+JBL->JBL_CODDIS) )
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se a disciplina é equivalente.                                                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				JC8->(dbSetOrder(1))
				JC8->(dbSeek(xFilial("JC8") + JBL->JBL_CODDIS))
	
				While JC8->(!Eof())
					If JAS->(dbSeek( xFilial("JAS") + JBL->JBL_CODCUR+JBL->JBL_PERLET+JBL->JBL_HABILI + JC8->JC8_DISC2 ) )
						cTipo := JAS->JAS_TIPO
						Exit
					EndIf
					JC8->(dbSkip())
				EndDo
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se a disciplina é equivalente.                                                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				JC8->(dbSetOrder(2))
				JC8->(dbSeek(xFilial("JC8") + JBL->JBL_CODDIS))
	
				While JC8->(!Eof())
					If JAS->(dbSeek( xFilial("JAS") + JBL->JBL_CODCUR+JBL->JBL_PERLET+JBL->JBL_HABILI + JC8->JC8_DISC1 ) )
						cTipo := JAS->JAS_TIPO
						Exit
					EndIf
					JC8->(dbSkip())
				EndDo
			Else
				cTipo := JAS->JAS_TIPO
			EndIf

			if cTipo <> "1"
				JBL->( dbSkip() )
				loop
			endif
	        
			
			i := aScan( aGrdA, {|x| x[2] <> "S" } )
			while i > 0
				cSitdis := ""
				cSitu	:= ""
		   		AC180Situa( aGrdA[i,1], JBK->JBK_CODCUR, JBK->JBK_PERLET, JBK->JBK_HABILI, JBK->JBK_TURMA, @cSitdis, @cSitu)
				if Posicione("JAS",2,xFilial("JAS")+JBL->(JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_CODDIS),"JAS_TIPO") == "1" .or. aScan( aGrdC, {|x| x[1] == aGrdA[i,1] .and. x[2] == JBL->JBL_CODDIS } ) > 0
					nPosC := aScan( aGrdC, {|x| x[1] == aGrdA[i,1] .and. x[2] == JBL->JBL_CODDIS } )
					if nPosC == 0 .and. AC180Obrig( JBL->JBL_CODDIS ) .and. !AC180EscDi( JBL->JBL_CODDIS )
						aAdd( aGrdC, array( 29 ) )
						aGrdC[len(aGrdC), 1] := aGrdA[i,1]
						aGrdC[len(aGrdC), 2] := JBL->JBL_CODDIS
						aGrdC[len(aGrdC), 3] := If ( !Empty(cSitdis).and. JC7->( !DbSeek( xfilial("JC7")+aGrdA[i,1]+JBK->JBK_CODCUR+JBK->JBK_PERLET+JBK->JBK_HABILI+JBK->JBK_TURMA+JBL->JBL_CODDIS)),cSitdis,'010')
				   		aGrdC[len(aGrdC), 4] := If ( !Empty(cSitu).and. JC7->( !DbSeek( xfilial("JC7")+aGrdA[i,1]+JBK->JBK_CODCUR+JBK->JBK_PERLET+JBK->JBK_HABILI+JBK->JBK_TURMA+JBL->JBL_CODDIS)),cSitu,if( AC180Ativo( aGrdA[i,1]  ) == '1' .Or. (AC180Ativo( aGrdA[i,1]  ) == '2' .and. Posicione("JBE", 1, xFilial("JBE")+aGrdA[i,1]+aGrdB[len(aGrdB),2]+aGrdB[len(aGrdB),3]+aGrdB[len(aGrdB),4]+aGrdB[len(aGrdB),5], "JBE_SITUAC") == '1')  , '1', 'A' )) //SITUAC
						aGrdC[len(aGrdC), 5] := space( TamSX3("JC7_OUTCUR")[1] )
						aGrdC[len(aGrdC), 6] := space( TamSX3("JC7_OUTPER")[1] )
						aGrdC[len(aGrdC), 7] := space( TamSX3("JC7_OUTHAB")[1] )
						aGrdC[len(aGrdC), 8] := space( TamSX3("JC7_OUTTUR")[1] )
						aGrdC[len(aGrdC), 9] := 0
						aGrdC[len(aGrdC),10] := 0
						aGrdC[len(aGrdC),11] := space( TamSX3("JC7_MEDCON")[1] )
						aGrdC[len(aGrdC),12] := space( TamSX3("JC7_DISDP" )[1] )
						aGrdC[len(aGrdC),13] := space( TamSX3("JC7_SITDP" )[1] )
						aGrdC[len(aGrdC),14] := space( TamSX3("JC7_BOLETO")[1] )
						aGrdC[len(aGrdC),15] := space( TamSX3("JC7_DPBAIX")[1] )
						aGrdC[len(aGrdC),16] := space( TamSX3("JC7_CURDP" )[1] )
						aGrdC[len(aGrdC),17] := space( TamSX3("JC7_PERDP" )[1] )
						aGrdC[len(aGrdC),18] := space( TamSX3("JC7_HABDP" )[1] )
						aGrdC[len(aGrdC),19] := space( TamSX3("JC7_TURDP" )[1] )
						aGrdC[len(aGrdC),20] := space( TamSX3("JC7_CURORI")[1] )
						aGrdC[len(aGrdC),21] := space( TamSX3("JC7_PERORI")[1] )
						aGrdC[len(aGrdC),22] := space( TamSX3("JC7_HABORI")[1] )
						aGrdC[len(aGrdC),23] := space( TamSX3("JC7_TURORI")[1] )
						aGrdC[len(aGrdC),24] := space( TamSX3("JC7_DISORI")[1] )
						aGrdC[len(aGrdC),25] := space( TamSX3("JC7_SITORI")[1] )
						aGrdC[len(aGrdC),26] := space( TamSX3("JC7_CODINS")[1] )
						aGrdC[len(aGrdC),27] := space( TamSX3("JC7_ANOINS")[1] )
						aGrdC[len(aGrdC),28] := space( TamSX3("JC7_DESMCO")[1] )
						aGrdC[len(aGrdC),29] := space( 3 )						
						nPosC := len(aGrdC)
					endif
					
					lSubTurOk := .F.
					
					if lSubTurma .and. JBL->JBL_SUBTUR == aGrdA[i,4]
						lSubTurOk := .T.
					endif
						
					if iif(lSubTurma, lSubTurOk, .T.) .and. AC180Seek( 2, { JBL->JBL_DIASEM, JBL->JBL_ITEM, aGrdA[i,1], JBL->JBL_CODDIS, Iif(lSubTurma, JBL->JBL_SUBTUR, Space(4)) } ) == 0
						if nPosC > 0 .and. !AC180EscDi( JBL->JBL_CODDIS )
							aAdd( aGrdB, array( 19 ) )
							aGrdB[len(aGrdB), 1] := aGrdA[i,1]
							aGrdB[len(aGrdB), 2] := M->JBK_CODCUR
							aGrdB[len(aGrdB), 3] := M->JBK_PERLET
							aGrdB[len(aGrdB), 4] := M->JBK_HABILI
							aGrdB[len(aGrdB), 5] := M->JBK_TURMA
							aGrdB[len(aGrdB), 6] := JBL->JBL_CODDIS
							aGrdB[len(aGrdB), 7] := JBL->JBL_CODHOR
							aGrdB[len(aGrdB), 8] := JBL->JBL_HORA1
							aGrdB[len(aGrdB), 9] := JBL->JBL_HORA2
							aGrdB[len(aGrdB),10] := JBL->JBL_DATA1
							aGrdB[len(aGrdB),11] := JBL->JBL_DATA2
							aGrdB[len(aGrdB),12] := Posicione("JAR", 1, xFilial("JAR")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI, "JAR_DATA1")
							aGrdB[len(aGrdB),13] := JAR->JAR_DATA2
							aGrdB[len(aGrdB),14] := JBL->JBL_ITEM
							aGrdB[len(aGrdB),15] := JBL->JBL_DIASEM
							aGrdB[len(aGrdB),16] := "S"						// ALTER
							aGrdB[len(aGrdB),17] := repl( 'z', nTamChave )	// CHAVE
							aGrdB[len(aGrdB),18] := if( aGrdC[nPosC,4]$"789A"  .or. aGrdC[nPosC,3] == "006" .or. Posicione("JAE", 1, xFilial("JAE")+JBL->JBL_CODDIS, "JAE_MODALI") <> "01" .or. ( JBL->( FieldPos("JBL_MODALI") ) > 0 .and. !(JBL->JBL_MODALI$"  /01") ) , "N", "S" )	// CONFL
							aGrdB[len(aGrdB),19] := Iif(lSubTurma, JBL->JBL_SUBTUR, "    ")
						endif
					endif
				endif
				i := aScan( aGrdA, {|x| x[2] <> "S" }, i+1 )
			end
			
			JBL->( dbSkip() )
		end
	endif
	
	for i := 1 to len( aGrdA )
		
		if aGrdA[i,2] <> "S"
			JC7->( dbSetOrder(1) )		//JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA
			bWhile := {|| JC7->(JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA) == xFilial("JC7")+aGrdA[i,1]+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA }
		else
			JC7->( dbSetOrder(8) )		//JC7_FILIAL+JC7_NUMRA+JC7_OUTCUR+JC7_OUTPER+JC7_OUTHAB+JC7_OUTTUR
			bWhile := {|| JC7->(JC7_FILIAL+JC7_NUMRA+JC7_OUTCUR+JC7_OUTPER+JC7_OUTHAB+JC7_OUTTUR) == xFilial("JC7")+aGrdA[i,1]+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA }
		endif
		
		JC7->( dbSeek( xFilial("JC7")+aGrdA[i,1]+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA ) )
		If lSeq
			cSeq := ACSequence(JC7->JC7_NUMRA, JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_TURMA, JC7->JC7_HABILI, .F.) 
		EndIf	
		while JC7->( !eof() ) .and. Eval( bWhile )
			
			if !Empty( JC7->JC7_OUTCUR ) .and. JC7->( IndexOrd() ) == 1
				JC7->( dbSkip() )
				loop
			endif
			if lSeq .and.  JC7->JC7_SEQ <> cSeq
				JC7->( dbSkip() )
				loop
			endif
			
			if AC180Seek( 3, { "N", aGrdA[i,1], JC7->( JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DIASEM+JC7_HORA1+JC7_HORA2+JC7_CODLOC+JC7_CODPRE+JC7_ANDAR+JC7_CODSAL+JC7_DISCIP ) } ) == 0
				cSitdis := ""
		   		cSitu	:= ""
		   		AC180Situa( aGrdA[i,1], JBK->JBK_CODCUR, JBK->JBK_PERLET, JBK->JBK_HABILI, JBK->JBK_TURMA, @cSitdis, @cSitu)
				nPosC := aScan( aGrdC, {|x| x[1] == aGrdA[i,1] .and. x[2] == JC7->JC7_DISCIP } )
				if nPosC == 0
					aAdd( aGrdC, array( 29 ) )
					aGrdC[len(aGrdC), 1] := aGrdA[i,1]
					aGrdC[len(aGrdC), 2] := JC7->JC7_DISCIP 
					aGrdC[len(aGrdC), 3] := If ( !Empty(cSitdis).and. JC7->( !DbSeek( xfilial("JC7")+aGrdA[i,1]+JBK->JBK_CODCUR+JBK->JBK_PERLET+JBK->JBK_HABILI+JBK->JBK_TURMA+JC7->JC7_DISCIP)),cSitdis,'010')
				   	aGrdC[len(aGrdC), 4] := If ( !Empty(cSitu).and. JC7->( !DbSeek( xfilial("JC7")+aGrdA[i,1]+JBK->JBK_CODCUR+JBK->JBK_PERLET+JBK->JBK_HABILI+JBK->JBK_TURMA+JC7->JC7_DISCIP)),cSitu,if( AC180Ativo( aGrdA[i,1]  ) == '1' .Or. (AC180Ativo( aGrdA[i,1]  ) == '2' .and. Posicione("JBE", 1, xFilial("JBE")+aGrdA[i,1]+aGrdB[len(aGrdB),2]+aGrdB[len(aGrdB),3]+aGrdB[len(aGrdB),4]+aGrdB[len(aGrdB),5], "JBE_SITUAC") == '1')  , '1', 'A' )) //SITUAC
					aGrdC[len(aGrdC), 5] := space( TamSX3("JC7_OUTCUR")[1] )
					aGrdC[len(aGrdC), 6] := space( TamSX3("JC7_OUTPER")[1] )
					aGrdC[len(aGrdC), 7] := space( TamSX3("JC7_OUTHAB")[1] )
					aGrdC[len(aGrdC), 8] := space( TamSX3("JC7_OUTTUR")[1] )
					aGrdC[len(aGrdC), 9] := 0
					aGrdC[len(aGrdC),10] := 0
					aGrdC[len(aGrdC),11] := space( TamSX3("JC7_MEDCON")[1] )
					aGrdC[len(aGrdC),12] := space( TamSX3("JC7_DISDP" )[1] )
					aGrdC[len(aGrdC),13] := space( TamSX3("JC7_SITDP" )[1] )
					aGrdC[len(aGrdC),14] := space( TamSX3("JC7_BOLETO")[1] )
					aGrdC[len(aGrdC),15] := space( TamSX3("JC7_DPBAIX")[1] )
					aGrdC[len(aGrdC),16] := space( TamSX3("JC7_CURDP" )[1] )
					aGrdC[len(aGrdC),17] := space( TamSX3("JC7_PERDP" )[1] )
					aGrdC[len(aGrdC),18] := space( TamSX3("JC7_HABDP" )[1] )
					aGrdC[len(aGrdC),19] := space( TamSX3("JC7_TURDP" )[1] )
					aGrdC[len(aGrdC),20] := space( TamSX3("JC7_CURORI")[1] )
					aGrdC[len(aGrdC),21] := space( TamSX3("JC7_PERORI")[1] )
					aGrdC[len(aGrdC),22] := space( TamSX3("JC7_HABORI")[1] )
					aGrdC[len(aGrdC),23] := space( TamSX3("JC7_TURORI")[1] )
					aGrdC[len(aGrdC),24] := space( TamSX3("JC7_DISORI")[1] )
					aGrdC[len(aGrdC),25] := space( TamSX3("JC7_SITORI")[1] )
					aGrdC[len(aGrdC),26] := space( TamSX3("JC7_CODINS")[1] )
					aGrdC[len(aGrdC),27] := space( TamSX3("JC7_ANOINS")[1] )
					aGrdC[len(aGrdC),28] := space( TamSX3("JC7_DESMCO")[1] )
					aGrdC[len(aGrdC),29] := space( 3 )					
					nPosC := len(aGrdC)
				endif
				
				aAdd( aGrdB, array( 19 ) )
				aGrdB[len(aGrdB), 1] := aGrdA[i,1]
				aGrdB[len(aGrdB), 2] := M->JBK_CODCUR
				aGrdB[len(aGrdB), 3] := M->JBK_PERLET
				aGrdB[len(aGrdB), 4] := M->JBK_HABILI
				aGrdB[len(aGrdB), 5] := M->JBK_TURMA
				aGrdB[len(aGrdB), 6] := JC7->JC7_DISCIP
				aGrdB[len(aGrdB), 7] := JC7->JC7_CODHOR
				aGrdB[len(aGrdB), 8] := JC7->JC7_HORA1
				aGrdB[len(aGrdB), 9] := JC7->JC7_HORA2
				aGrdB[len(aGrdB),10] := ctod( space(8) )
				aGrdB[len(aGrdB),11] := ctod( space(8) )
				aGrdB[len(aGrdB),12] := Posicione("JAR", 1, xFilial("JAR")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI, "JAR_DATA1")
				aGrdB[len(aGrdB),13] := JAR->JAR_DATA2
				aGrdB[len(aGrdB),14] := posicione('JBL',7,xFilial("JBL")+M->(JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA)+JC7->(JC7_DISCIP+JC7_CODLOC+JC7_CODPRE+JC7_ANDAR+JC7_CODSAL+JC7_DIASEM+JC7_CODHOR+JC7_HORA1+JC7_HORA2),"JBL_ITEM")
				aGrdB[len(aGrdB),15] := JC7->JC7_DIASEM
				aGrdB[len(aGrdB),16] := "S"						// ALTER
				aGrdB[len(aGrdB),17] := JC7->(JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DIASEM+JC7_HORA1+JC7_HORA2+JC7_CODLOC+JC7_CODPRE+JC7_ANDAR+JC7_CODSAL+JC7_DISCIP)	// CHAVE
				aGrdB[len(aGrdB),18] := if( aGrdC[nPosC,4]$"789A" .or. aGrdC[nPosC,3] == "006" .or. Posicione("JAE", 1, xFilial("JAE")+JC7->JC7_DISCIP, "JAE_MODALI") <> "01", "N", "S" )	// CONFL
				aGrdB[len(aGrdB),19] := Iif(lSubTurma, JC7->JC7_SUBTUR, "    ")
			endif
			
			JC7->( dbSkip() )
		end
		
	next i
endif

///
RestArea( aArea )

Return nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC180ChkHrºAutor  ³Rafael Rodrigues    º Data ³  05/Abr/03  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se existe conflito de horarios na aCols entre a    º±±
±±º          ³linha atual e a linha passada como parametro                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC180ChkHr( nLin, cHora1, cHora2, dData1, dData2 )
Return ACConflit( cHora1, cHora2, GDFieldGet("JBL_HORA1", nLin), GDFieldGet("JBL_HORA2", nLin),,, dData1, dData2, if( !Empty(GDFieldGet("JBL_DATA1", nLin)) .and. !Empty(GDFieldGet("JBL_DATA2", nLin)), GDFieldGet("JBL_DATA1", nLin), Posicione("JAR",1,xFilial("JAR")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI,"JAR_DATA1") ), if( !Empty(GDFieldGet("JBL_DATA1", nLin)) .and. !Empty(GDFieldGet("JBL_DATA2", nLin)), GDFieldGet("JBL_DATA2", nLin), JAR->JAR_DATA2 ))


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³AC180PerD  ³ Autor ³ Marco Aurelio       ³ Data ³ 01/04/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida a data a ser retornada no gatilho para o periodo de ³±±
±±³          ³datas por disciplina                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ AC180PerD()		    				    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA180 - Chamada a partir do X3_VALID do campo JBL_CODDIS³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC180PerD()
Local nInd       := 0 				// Auxiliar para controle de laco For/Next
Local cCodDis    := &(ReadVar())	// Codigo da disciplina informada
Local nPosDis    := aScan( aHeader, { |x| Alltrim(x[2])=="JBL_CODDIS" } )
Local nPosData1  := aScan( aHeader, { |x| Alltrim(x[2])=="JBL_DATA1" } )
Local nPosData2  := aScan( aHeader, { |x| Alltrim(x[2])=="JBL_DATA2" } )

if cCodDis <> aCols[n,nPosDis]
	nInd := aScan( aPerDis, {|x| x[1] == cCodDis} )
	if nInd == 0
		JAS->(dbSetOrder(2)) // Ordem: Curso Vigente + Periodo Letivo + Disciplina
		If JAS->( !dbSeek(xFilial("JAS") + M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+cCodDis))

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se a disciplina é equivalente.                                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JC8->(dbSetOrder(1))
			JC8->(dbSeek(xFilial("JC8") + cCodDis))
		
			While JC8->(!Eof())
				If JAS->(dbSeek( xFilial("JAS") + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + JC8->JC8_DISC2 ) )
					Exit
				EndIf
				JC8->(dbSkip())
			EndDo
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se a disciplina é equivalente.                                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JC8->(dbSetOrder(2))
			JC8->(dbSeek(xFilial("JC8") + cCodDis))
		
			While JC8->(!Eof())
				If JAS->(dbSeek( xFilial("JAS") + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI + JC8->JC8_DISC1 ) )
					Exit
				EndIf
				JC8->(dbSkip())
			EndDo
		EndIf

		aAdd( aPerDis, {cCodDis, JAS->JAS_DATA1, JAS->JAS_DATA2} )
		nInd := len( aPerDis )
	endif
	
	aCols[n,nPosData1] := aPerDis[nInd,2]
	aCols[n,nPosData2] := aPerDis[nInd,3]
endif

Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³AC180AltG  ³ Autor ³ Rafael Rodrigues    ³ Data ³ 10/04/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Realiza as alteracoes da grade no arquivo de trabalho.     ³±±
±±³          ³                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA180 - Chamada a partir do X3_VALID dos campos em uso  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAESP                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Eduardo Sz  ³14/07/06³103318³Colocado validacao para cliente com sub  ³±±
±±³            ³        ³      ³turma que, porem, nao tem a mesma cadas- ³±±
±±³            ³        ³      ³trada                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC180AltG()
Local cVar	:= ReadVar()
Local cDiaSem
Local cItem
Local cDiscip
Local cCodHor
Local cHora1
Local cHora2
Local dData1
Local dData2
Local cCodLoc
Local cCodPre
Local cAndar
Local cCodSal
Local cModali
Local cSituac
Local i,j
Local nCont
Local nPosB
Local nPosC
Local nInd
Local cSubTurma  := Space(4)
Local cSubTurNew := Space(4)
Local aSubTurmas := {}  
Local cSitdis	:= ""
Local cSitu		:= ""

if "JBL_CODHOR"$cVar .or. "JBL_DATA1"$cVar .or. "JBL_DATA2"$cVar .or. "JBL_CODDIS"$cVar .or. "JBL_MODALI"$cVar .or. "JBL_SUBTUR"$cVar .or.;
	"JBL_CODLOC"$cVar .or. "JBL_CODPRE"$cVar .or. "JBL_ANDAR"$cVar .or. "JBL_CODSAL"$cVar
	lAltLin	:= .T.
	if nOpc == 4
		lAlterado := cValid <> STR0127	// Se nao estiver selecionado On-Line, marca como alterada.
	endif
endif

if nOpc == 4 .and. ( &( ReadVar() ) <> GDFieldGet( StrTran( ReadVar(), "M->", "" ) ) .or. "JBL_CODHOR"$ReadVar() )
	
	cDiaSem	:= Str( If( oFolder:nOption == 7, 1, oFolder:nOption + 1 ), 1 )
	cItem	:= GDFieldGet("JBL_ITEM")
	cDiscip	:= GDFieldGet("JBL_CODDIS")
	cDisNew	:= if( "JBL_CODDIS"$cVar, &( cVar ), GDFieldGet("JBL_CODDIS") )
	cCodHor	:= if( "JBL_CODHOR"$cVar, &( cVar ), GDFieldGet("JBL_CODHOR") )
	cHora1	:= if( "JBL_HORA1" $cVar, &( cVar ), GDFieldGet("JBL_HORA1") )
	cHora2	:= if( "JBL_HORA2" $cVar, &( cVar ), GDFieldGet("JBL_HORA2") )
	dData1	:= if( "JBL_DATA1" $cVar, &( cVar ), GDFieldGet("JBL_DATA1") )
	dData2	:= if( "JBL_DATA2" $cVar, &( cVar ), GDFieldGet("JBL_DATA2") )
	cCodLoc	:= if( "JBL_CODLOC"$cVar, &( cVar ), GDFieldGet("JBL_CODLOC") )
	cCodPre := if( "JBL_CODPRE"$cVar, &( cVar ), GDFieldGet("JBL_CODPRE") )
	cAndar 	:= if( "JBL_ANDAR" $cVar, &( cVar ), GDFieldGet("JBL_ANDAR") )
	cCodSal	:= if( "JBL_CODSAL"$cVar, &( cVar ), GDFieldGet("JBL_CODSAL") )
	cModali	:= if( "JBL_MODALI"$cVar, &( cVar ), if( GDFieldPos("JBL_MODALI") > 0, GDFieldGet("JBL_MODALI"), "01" ) )
	
	If lSubTurma
		cSubTurma  := GDFieldGet("JBL_SUBTUR")		
		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se o tipo de cSubTurma estiver como "U", signfica que nao ha³
		//³sub-turma para a grade.                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		cSubTurma  := If( ValType(cSubTurma) <> "U", cSubTurma, Space(4))
		cSubTurNew := if( "JBL_SUBTUR"$cVar, &( cVar ), GDFieldGet("JBL_SUBTUR") )		
	EndIf

	if "JBL_CODHOR"$cVar
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Trata o posicionamento da JBD para pegar a Hora1 e Hora2 corretas, ³
		//³quando a mudanca de horario for feita via F3                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if !lConsultaF3
			JBD->( dbSetOrder(2) )
			JBD->( dbSeek( xFilial("JBD")+cCodHor ) )
			cHora1 := JBD->JBD_HORA1
			cHora2 := JBD->JBD_HORA2
			lConsultaF3 := .T.
		endif
		
		for i := 1 to len( aGrdA )
			nPosB := AC180Seek( 2, { cDiaSem, cItem, aGrdA[i,1], cDiscip, cSubTurma } )

			if nPosB > 0			
				//Verifica se foi alterado o horario da aula
				if aGrdB[nPosB,7] <> cCodHor .or. aGrdB[nPosB,8] <> cHora1 .or. aGrdB[nPosB,9] <> cHora2
					aGrdB[nPosB,15]	:= " "								// DIASEM
					aGrdB[nPosB,14]	:= Space(TamSX3("JBL_ITEM")[1])		// ITEM
					aGrdB[nPosB,16]	:= "S"	// ALTER

					cSitdis := ""
					cSitu	:= ""
		   			AC180Situa( aGrdA[i,1], JBK->JBK_CODCUR, JBK->JBK_PERLET, JBK->JBK_HABILI, JBK->JBK_TURMA, @cSitdis, @cSitu)
					nPosC := aScan( aGrdC, {|x| x[1] == aGrdA[i,1] .and. x[2] == cDiscip } )
					if aGrdA[i,2] <> "S"
						if nPosC == 0 .and. !AC180EscDi( cDisNew ) .and. AC180Obrig( cDisNew )
							aAdd( aGrdC, array( 29 ) )
							aGrdC[len(aGrdC), 1] := aGrdA[i,1]
							aGrdC[len(aGrdC), 2] := cDisNew
							aGrdC[len(aGrdC), 3] := If ( !Empty(cSitdis).and. JC7->( !DbSeek( xfilial("JC7")+aGrdA[i,1]+JBK->JBK_CODCUR+JBK->JBK_PERLET+JBK->JBK_HABILI+JBK->JBK_TURMA+cDisNew)),cSitdis,'010')
				   			aGrdC[len(aGrdC), 4] := If ( !Empty(cSitu).and. JC7->( !DbSeek( xfilial("JC7")+aGrdA[i,1]+JBK->JBK_CODCUR+JBK->JBK_PERLET+JBK->JBK_HABILI+JBK->JBK_TURMA+cDisNew)),cSitu,if( AC180Ativo( aGrdA[i,1]  ) == '1' .Or. (AC180Ativo( aGrdA[i,1]  ) == '2' .and. Posicione("JBE", 1, xFilial("JBE")+aGrdA[i,1]+aGrdB[len(aGrdB),2]+aGrdB[len(aGrdB),3]+aGrdB[len(aGrdB),4]+aGrdB[len(aGrdB),5], "JBE_SITUAC") == '1')  , '1', 'A' )) //SITUAC
							aGrdC[len(aGrdC), 5] := space( TamSX3("JC7_OUTCUR")[1] )
							aGrdC[len(aGrdC), 6] := space( TamSX3("JC7_OUTPER")[1] )
							aGrdC[len(aGrdC), 7] := space( TamSX3("JC7_OUTHAB")[1] )
							aGrdC[len(aGrdC), 8] := space( TamSX3("JC7_OUTTUR")[1] )
							aGrdC[len(aGrdC), 9] := 0
							aGrdC[len(aGrdC),10] := 0
							aGrdC[len(aGrdC),11] := space( TamSX3("JC7_MEDCON")[1] )
							aGrdC[len(aGrdC),12] := space( TamSX3("JC7_DISDP" )[1] )
							aGrdC[len(aGrdC),13] := space( TamSX3("JC7_SITDP" )[1] )
							aGrdC[len(aGrdC),14] := space( TamSX3("JC7_BOLETO")[1] )
							aGrdC[len(aGrdC),15] := space( TamSX3("JC7_DPBAIX")[1] )
							aGrdC[len(aGrdC),16] := space( TamSX3("JC7_CURDP" )[1] )
							aGrdC[len(aGrdC),17] := space( TamSX3("JC7_PERDP" )[1] )
							aGrdC[len(aGrdC),18] := space( TamSX3("JC7_HABDP" )[1] )
							aGrdC[len(aGrdC),19] := space( TamSX3("JC7_TURDP" )[1] )
							aGrdC[len(aGrdC),20] := space( TamSX3("JC7_CURORI")[1] )
							aGrdC[len(aGrdC),21] := space( TamSX3("JC7_PERORI")[1] )
							aGrdC[len(aGrdC),22] := space( TamSX3("JC7_HABORI")[1] )
							aGrdC[len(aGrdC),23] := space( TamSX3("JC7_TURORI")[1] )
							aGrdC[len(aGrdC),24] := space( TamSX3("JC7_DISORI")[1] )
							aGrdC[len(aGrdC),25] := space( TamSX3("JC7_SITORI")[1] )
							aGrdC[len(aGrdC),26] := space( TamSX3("JC7_CODINS")[1] )
							aGrdC[len(aGrdC),27] := space( TamSX3("JC7_ANOINS")[1] )
							aGrdC[len(aGrdC),28] := space( TamSX3("JC7_DESMCO")[1] )
							aGrdC[len(aGrdC),29] := space( 3 )							
							nPosC := len(aGrdC)
						endif
					endif
					
					if nPosC > 0 .and. ( !AC180EscDi( cDisNew ) .or. !Empty(cSubTurma) )
						aAdd( aGrdB, array( 19 ) )
						aGrdB[len(aGrdB), 1] := aGrdA[i,1]
						aGrdB[len(aGrdB), 2] := If( aGrdA[i,2] == 'S', AC180GiMe( aGrdA[i,1], M->JBK_CODCUR, M->JBK_PERLET, M->JBK_HABILI, M->JBK_TURMA, cDisNew, aGrdC[nPosC,4], "JC7_CODCUR", .T. ), M->JBK_CODCUR )
						aGrdB[len(aGrdB), 3] := If( aGrdA[i,2] == 'S', AC180GiMe( aGrdA[i,1], M->JBK_CODCUR, M->JBK_PERLET, M->JBK_HABILI, M->JBK_TURMA, cDisNew, aGrdC[nPosC,4], "JC7_PERLET", .T. ), M->JBK_PERLET )
						aGrdB[len(aGrdB), 4] := If( aGrdA[i,2] == 'S', AC180GiMe( aGrdA[i,1], M->JBK_CODCUR, M->JBK_PERLET, M->JBK_HABILI, M->JBK_TURMA, cDisNew, aGrdC[nPosC,4], "JC7_HABILI", .T. ), M->JBK_HABILI )
						aGrdB[len(aGrdB), 5] := If( aGrdA[i,2] == 'S', AC180GiMe( aGrdA[i,1], M->JBK_CODCUR, M->JBK_PERLET, M->JBK_HABILI, M->JBK_TURMA, cDisNew, aGrdC[nPosC,4], "JC7_TURMA" , .T. ), M->JBK_TURMA  )
						aGrdB[len(aGrdB), 6] := cDisNew
						aGrdB[len(aGrdB), 7] := cCodHor
						aGrdB[len(aGrdB), 8] := cHora1
						aGrdB[len(aGrdB), 9] := cHora2
						aGrdB[len(aGrdB),10] := dData1
						aGrdB[len(aGrdB),11] := dData2
						aGrdB[len(aGrdB),12] := Posicione("JAR", 1, xFilial("JAR")+aGrdB[len(aGrdB),2]+aGrdB[len(aGrdB),3]+aGrdB[len(aGrdB),4], "JAR_DATA1")
						aGrdB[len(aGrdB),13] := JAR->JAR_DATA2
						aGrdB[len(aGrdB),14] := cItem
						aGrdB[len(aGrdB),15] := cDiaSem
						aGrdB[len(aGrdB),16] := "S"						// ALTER
						aGrdB[len(aGrdB),17] := repl( 'z', nTamChave )	// CHAVE
						aGrdB[len(aGrdB),18] := if( aGrdC[nPosC,4]$"789A" .or. aGrdC[nPosC,3] == "006" .or. Posicione("JAE", 1, xFilial("JAE")+cDisNew, "JAE_MODALI") <> "01" .or. !(cModali $ "  /01"), "N", "S" )	// CONFL
						aGrdB[len(aGrdB),19] := cSubTurma
					endif
				endif
			endif
		next i
		
		TRB->( dbSetOrder(3) )
		TRB->( dbSeek( M->(JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA)+cDiaSem+cItem) )
		While TRB->(JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_DIASEM+ITEMGRADE) == M->(JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA)+cDiaSem+cItem
			RecLock("TRB",.F.)
			TRB->JD2_HORA1  := cHora1
			TRB->JD2_HORA2  := cHora2
			TRB->( dbSkip() )
		End
	elseif "JBL_DATA1"$cVar .or. "JBL_DATA2"$cVar
		for i := 1 to len( aGrdA )
			if AC180EscDi( cDiscip )
				nPosB := AC180Seek( 2, { cDiaSem, cItem, aGrdA[i,1], cDiscip, cSubTurma } )
				if nPosB > 0
					aGrdB[nPosB,15]	:= " "								// DIASEM
					aGrdB[nPosB,14]	:= Space(TamSX3("JBL_ITEM")[1])		// ITEM
					aGrdB[nPosB,16]	:= "S"	// ALTER
				else
					nPosB := AC180Seek( 2, { space(len(cDiaSem)), space(len(cItem)), aGrdA[i,1], cDiscip, cSubTurma } )
					if nPosB > 0 .and. AC180Dia( nPosB )+aGrdB[nPosB,8]+aGrdB[nPosB,9]+dtos(aGrdB[nPosB,10])+dtos(aGrdB[nPosB,11]) == cDiaSem+cHora1+cHora2+dtos(dData1)+dtos(dData2)
						aGrdB[nPosB,15]	:= cDiaSem		// DIASEM
						aGrdB[nPosB,14]	:= cItem		// ITEM
						aGrdB[nPosB,16]	:= "S"	// ALTER
					endif
				endif
			else
				nPosB := AC180Seek( 2, { cDiaSem, cItem, aGrdA[i,1], cDiscip, cSubTurma } )
				if nPosB == 0
					nPosB := AC180Seek( 2, { space(len(cDiaSem)), space(len(cItem)), aGrdA[i,1], cDiscip, cSubTurma } )
				endif
				if nPosB > 0
					aGrdB[nPosB,10]	:= dData1		// DATA1
					aGrdB[nPosB,11]	:= dData2		// DATA2
				endif
			endif
			
			nInd := aScan( aPerDis, {|x| x[1] == cDiscip} )
			if nInd == 0
				aAdd( aPerDis, {cDiscip, JAS->JAS_DATA1, JAS->JAS_DATA2} )
			else
				aPerDis[nInd,2] := if( "JBL_DATA1"$cVar, &cVar, aPerDis[nInd,2] )
				aPerDis[nInd,3] := if( "JBL_DATA2"$cVar, &cVar, aPerDis[nInd,3] )
			endif
		next i
	elseif "JBL_MODALI"$cVar
		for i := 1 to len( aGrdA )
			nPosC := aScan( aGrdC, {|x| x[1] == aGrdA[i,1] .and. x[2] == cDiscip } )
			nPosB := AC180Seek( 2, { cDiaSem, cItem, aGrdA[i,1], cDiscip, cSubTurma } )
			if nPosB > 0
				aGrdB[nPosB,16]	:= "S"	// ALTER
				aGrdB[nPosB,18]	:= if( aGrdC[nPosC,4]$"789A" .or. aGrdC[nPosC,3] == "006" .or. Posicione("JAE", 1, xFilial("JAE")+cDiscip, "JAE_MODALI") <> "01" .or. !(cModali $ "  /01"), "N", "S" )	// CONFL
			endif
		next i
	elseif "JBL_CODDIS"$cVar
		for i := 1 to len( aGrdA )
			// Se foi alterada a disciplina, desassocia a linha antiga...
			nPosB := AC180Seek( 2, { cDiaSem, cItem, aGrdA[i,1], cDiscip, cSubTurma } )
			if nPosB > 0
				aGrdB[nPosB,15]	:= " "								// DIASEM
				aGrdB[nPosB,14]	:= Space(TamSX3("JBL_ITEM")[1])		// ITEM
				aGrdB[nPosB,16]	:= "S"	// ALTER
			endif
			cSitdis := ""
			cSitu	:= ""
			AC180Situa( aGrdA[i,1], JBK->JBK_CODCUR, JBK->JBK_PERLET, JBK->JBK_HABILI, JBK->JBK_TURMA, @cSitdis, @cSitu)
			nPosC := aScan( aGrdC, {|x| x[1] == aGrdA[i,1] .and. x[2] == cDisNew } )
			if aGrdA[i,2] <> "S"
				if nPosC == 0 .and. !AC180EscDi( cDisNew ) .and. AC180Obrig( cDisNew )
					aAdd( aGrdC, array( 29 ) )
					aGrdC[len(aGrdC), 1] := aGrdA[i,1]
					aGrdC[len(aGrdC), 2] := cDisNew
					aGrdC[len(aGrdC), 3] := If ( !Empty(cSitdis).and. JC7->( !DbSeek( xfilial("JC7")+aGrdA[i,1]+JBK->JBK_CODCUR+JBK->JBK_PERLET+JBK->JBK_HABILI+JBK->JBK_TURMA+cDisNew)),cSitdis,'010')
					aGrdC[len(aGrdC), 4] := If ( !Empty(cSitu).and. JC7->( !DbSeek( xfilial("JC7")+aGrdA[i,1]+JBK->JBK_CODCUR+JBK->JBK_PERLET+JBK->JBK_HABILI+JBK->JBK_TURMA+cDisNew)),cSitu,if( AC180Ativo( aGrdA[i,1]  ) == '1' .Or. (AC180Ativo( aGrdA[i,1]  ) == '2' .and. Posicione("JBE", 1, xFilial("JBE")+aGrdA[i,1]+aGrdB[len(aGrdB),2]+aGrdB[len(aGrdB),3]+aGrdB[len(aGrdB),4]+aGrdB[len(aGrdB),5], "JBE_SITUAC") == '1')  , '1', 'A' )) //SITUAC
					aGrdC[len(aGrdC), 5] := space( TamSX3("JC7_OUTCUR")[1] )
					aGrdC[len(aGrdC), 6] := space( TamSX3("JC7_OUTPER")[1] )
					aGrdC[len(aGrdC), 7] := space( TamSX3("JC7_OUTHAB")[1] )
					aGrdC[len(aGrdC), 8] := space( TamSX3("JC7_OUTTUR")[1] )
					aGrdC[len(aGrdC), 9] := 0
					aGrdC[len(aGrdC),10] := 0
					aGrdC[len(aGrdC),11] := space( TamSX3("JC7_MEDCON")[1] )
					aGrdC[len(aGrdC),12] := space( TamSX3("JC7_DISDP" )[1] )
					aGrdC[len(aGrdC),13] := space( TamSX3("JC7_SITDP" )[1] )
					aGrdC[len(aGrdC),14] := space( TamSX3("JC7_BOLETO")[1] )
					aGrdC[len(aGrdC),15] := space( TamSX3("JC7_DPBAIX")[1] )
					aGrdC[len(aGrdC),16] := space( TamSX3("JC7_CURDP" )[1] )
					aGrdC[len(aGrdC),17] := space( TamSX3("JC7_PERDP" )[1] )
					aGrdC[len(aGrdC),18] := space( TamSX3("JC7_HABDP" )[1] )
					aGrdC[len(aGrdC),19] := space( TamSX3("JC7_TURDP" )[1] )
					aGrdC[len(aGrdC),20] := space( TamSX3("JC7_CURORI")[1] )
					aGrdC[len(aGrdC),21] := space( TamSX3("JC7_PERORI")[1] )
					aGrdC[len(aGrdC),22] := space( TamSX3("JC7_HABORI")[1] )
					aGrdC[len(aGrdC),23] := space( TamSX3("JC7_TURORI")[1] )
					aGrdC[len(aGrdC),24] := space( TamSX3("JC7_DISORI")[1] )
					aGrdC[len(aGrdC),25] := space( TamSX3("JC7_SITORI")[1] )
					aGrdC[len(aGrdC),26] := space( TamSX3("JC7_CODINS")[1] )
					aGrdC[len(aGrdC),27] := space( TamSX3("JC7_ANOINS")[1] )
					aGrdC[len(aGrdC),28] := space( TamSX3("JC7_DESMCO")[1] )
					aGrdC[len(aGrdC),29] := space( 3 )					
					nPosC := len(aGrdC)
				endif
			endif
			
			if nPosC > 0 .and. ( !AC180EscDi( cDisNew ) .or. !Empty(cSubTurma) )
				aAdd( aGrdB, array( 19 ) )
				aGrdB[len(aGrdB), 1] := aGrdA[i,1]
				aGrdB[len(aGrdB), 2] := If( aGrdA[i,2] == 'S', AC180GiMe( aGrdA[i,1], M->JBK_CODCUR, M->JBK_PERLET, M->JBK_HABILI, M->JBK_TURMA, cDisNew, aGrdC[nPosC,4], "JC7_CODCUR", .T. ), M->JBK_CODCUR )
				aGrdB[len(aGrdB), 3] := If( aGrdA[i,2] == 'S', AC180GiMe( aGrdA[i,1], M->JBK_CODCUR, M->JBK_PERLET, M->JBK_HABILI, M->JBK_TURMA, cDisNew, aGrdC[nPosC,4], "JC7_PERLET", .T. ), M->JBK_PERLET )
				aGrdB[len(aGrdB), 4] := If( aGrdA[i,2] == 'S', AC180GiMe( aGrdA[i,1], M->JBK_CODCUR, M->JBK_PERLET, M->JBK_HABILI, M->JBK_TURMA, cDisNew, aGrdC[nPosC,4], "JC7_HABILI", .T. ), M->JBK_HABILI )
				aGrdB[len(aGrdB), 5] := If( aGrdA[i,2] == 'S', AC180GiMe( aGrdA[i,1], M->JBK_CODCUR, M->JBK_PERLET, M->JBK_HABILI, M->JBK_TURMA, cDisNew, aGrdC[nPosC,4], "JC7_TURMA" , .T. ), M->JBK_TURMA  )
				aGrdB[len(aGrdB), 6] := cDisNew
				aGrdB[len(aGrdB), 7] := cCodHor
				aGrdB[len(aGrdB), 8] := cHora1
				aGrdB[len(aGrdB), 9] := cHora2
				aGrdB[len(aGrdB),10] := dData1
				aGrdB[len(aGrdB),11] := dData2
				aGrdB[len(aGrdB),12] := Posicione("JAR", 1, xFilial("JAR")+aGrdB[len(aGrdB),2]+aGrdB[len(aGrdB),3]+aGrdB[len(aGrdB),4], "JAR_DATA1")
				aGrdB[len(aGrdB),13] := JAR->JAR_DATA2
				aGrdB[len(aGrdB),14] := cItem
				aGrdB[len(aGrdB),15] := cDiaSem
				aGrdB[len(aGrdB),16] := "S"						// ALTER
				aGrdB[len(aGrdB),17] := repl( 'z', nTamChave )	// CHAVE
				aGrdB[len(aGrdB),18] := if( aGrdC[nPosC,4]$"789A" .or. aGrdC[nPosC,3] == "006" .or. Posicione("JAE", 1, xFilial("JAE")+cDisNew, "JAE_MODALI") <> "01" .or. !(cModali $ "  /01"), "N", "S" )	// CONFL
				aGrdB[len(aGrdB),19] := cSubTurma
			endif
		next i
		
		TRB->( dbSetOrder(3) )
		TRB->( dbSeek( M->(JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA)+cDiaSem+cItem) )
		While TRB->(JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_DIASEM+ITEMGRADE) == M->(JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA)+cDiaSem+cItem
			RecLock("TRB",.F.)
			TRB->EXCLUIR  := "1"
			TRB->( dbSkip() )
		End
	elseif "JBL_SUBTUR"$cVar
		// Verifica se existe algum aluno sem subturma definida
		if (!Empty( cSubTurma ) .or. !Empty( cSubTurNew ) ) .and. aScan( aGrdA, {|x| Empty(x[4]) } ) > 0
			// Ordena alunos alfabeticamente
			aGrdA := aSort(aGrdA,,,{|x,y| x[3] < y[3]})
			nCont := 0
			
			// Verifica quantas subturmas ja estao definidas e conta quantos alunos ha em cada uma
			// Na variavel nCont, conta quantos alunos ainda estao sem subturma
			for i := 1 to len(aGrdA)
				if Empty( aGrdA[i,4] )
					nCont++
				elseif ( nInd := aScan( aSubTurmas, {|x| x[1] == aGrdA[i,4]}) ) == 0
					aAdd( aSubTurmas, {aGrdA[i,4], 1, 0} )
				else
					aSubTurmas[nInd,2]++
				endif
			next i
			
			// Se existe ainda alguem sem subturma
			if nCont > 0
				// Se nao existe nenhuma subturma, adiciona a subturma que acaba de ser digitada
			   if len( aSubTurmas ) == 0
			   	aAdd( aSubTurmas, {cSubTurNew,0,0} )
			   endif
            
				// Ordena por subturma
				aSubTurmas := aSort( aSubTurmas,,,{|x,y| x[1] < y[1]} )
				
				
				// Analisa quantos alunos devem ir para cada subturma de forma que elas fiquem com quantidade
				// equilibrada de alunos
				for i := 1 to len( aSubTurmas )
					if i == len( aSubTurmas )
						aSubTurmas[i,3] := nCont
					else
						aSubTurmas[i,3] := (Int(Len(aGrdA)/Len(aSubTurmas)))-aSubTurmas[i,2]
						nCont := nCont - aSubTurmas[i,3]
					endif
				next i
				
				// Distribui os alunos nas subturmas de acordo com as quantidades calculadas antes
				for i := 1 to len( aSubTurmas )
					for j := 1 to aSubTurmas[i,3]
						if ( nInd := aScan( aGrdA, {|x| Empty(x[4]) } ) ) > 0
							aGrdA[nInd,4] := aSubTurmas[i,1]
						endif
					next j
				next i
			endif
		endif
      
		for i := 1 to len( aGrdA )
			// Se foi alterada a subturma, desassocia a linha antiga...
			nPosB := AC180Seek( 2, { cDiaSem, cItem, aGrdA[i,1], cDiscip, cSubTurma } )
			if nPosB > 0
				aGrdB[nPosB,15]	:= " "								// DIASEM
				aGrdB[nPosB,14]	:= Space(TamSX3("JBL_ITEM")[1])		// ITEM
				aGrdB[nPosB,16]	:= "S"	// ALTER
			endif

			if aGrdA[i,4] == cSubTurNew .or. Empty( cSubTurNew )
				// ...e associa uma linha perdida ou adiciona uma nova linha para esta disciplina
				nPosB := AC180Seek( 2, { space(len(cDiaSem)), space(len(cItem)), aGrdA[i,1], cDiscip, cSubTurNew } )
				if nPosB > 0
					if !AC180EscDi( cDiscip ) .or. !Empty(cSubTurNew) .or. ( AC180Dia( nPosB )+aGrdB[nPosB,8]+aGrdB[nPosB,9]+dtos(aGrdB[nPosB,10])+dtos(aGrdB[nPosB,11]) == cDiaSem+cHora1+cHora2+dtos(dData1)+dtos(dData2) )
						aGrdB[nPosB,15]	:= cDiaSem		// DIASEM
						aGrdB[nPosB,14]	:= cItem		// ITEM
						aGrdB[nPosB,16]	:= "S"			// ALTER
						aGrdB[nPosB, 8]	:= cHora1		// HORA1
						aGrdB[nPosB, 9]	:= cHora2		// HORA2
						aGrdB[nPosB,10]	:= dData1		// DATA1
						aGrdB[nPosB,11]	:= dData2		// DATA2
					endif
				Else
				
					cSitdis := ""
					cSitu	:= ""
		   			AC180Situa( aGrdA[i,1], JBK->JBK_CODCUR, JBK->JBK_PERLET, JBK->JBK_HABILI, JBK->JBK_TURMA, @cSitdis, @cSitu)
					nPosC := aScan( aGrdC, {|x| x[1] == aGrdA[i,1] .and. x[2] == cDiscip } )
					if aGrdA[i,2] <> "S"
						if nPosC == 0 .and. !AC180EscDi( cDiscip ) .and. AC180Obrig( cDiscip )
							aAdd( aGrdC, array( 29 ) )
							aGrdC[len(aGrdC), 1] := aGrdA[i,1]
							aGrdC[len(aGrdC), 2] := cDiscip 
							aGrdC[len(aGrdC), 3] := If ( !Empty(cSitdis).and. JC7->( !DbSeek( xfilial("JC7")+aGrdA[i,1]+JBK->JBK_CODCUR+JBK->JBK_PERLET+JBK->JBK_HABILI+JBK->JBK_TURMA+cDisNew)),cSitdis,'010')
				   			aGrdC[len(aGrdC), 4] := If ( !Empty(cSitu).and. JC7->( !DbSeek( xfilial("JC7")+aGrdA[i,1]+JBK->JBK_CODCUR+JBK->JBK_PERLET+JBK->JBK_HABILI+JBK->JBK_TURMA+cDisNew)),cSitu,if( AC180Ativo( aGrdA[i,1]  ) == '1' .Or. (AC180Ativo( aGrdA[i,1]  ) == '2' .and. Posicione("JBE", 1, xFilial("JBE")+aGrdA[i,1]+aGrdB[len(aGrdB),2]+aGrdB[len(aGrdB),3]+aGrdB[len(aGrdB),4]+aGrdB[len(aGrdB),5], "JBE_SITUAC") == '1')  , '1', 'A' )) //SITUAC
							aGrdC[len(aGrdC), 5] := space( TamSX3("JC7_OUTCUR")[1] )
							aGrdC[len(aGrdC), 6] := space( TamSX3("JC7_OUTPER")[1] )
							aGrdC[len(aGrdC), 7] := space( TamSX3("JC7_OUTHAB")[1] )
							aGrdC[len(aGrdC), 8] := space( TamSX3("JC7_OUTTUR")[1] )
							aGrdC[len(aGrdC), 9] := 0
							aGrdC[len(aGrdC),10] := 0
							aGrdC[len(aGrdC),11] := space( TamSX3("JC7_MEDCON")[1] )
							aGrdC[len(aGrdC),12] := space( TamSX3("JC7_DISDP" )[1] )
							aGrdC[len(aGrdC),13] := space( TamSX3("JC7_SITDP" )[1] )
							aGrdC[len(aGrdC),14] := space( TamSX3("JC7_BOLETO")[1] )
							aGrdC[len(aGrdC),15] := space( TamSX3("JC7_DPBAIX")[1] )
							aGrdC[len(aGrdC),16] := space( TamSX3("JC7_CURDP" )[1] )
							aGrdC[len(aGrdC),17] := space( TamSX3("JC7_PERDP" )[1] )
							aGrdC[len(aGrdC),18] := space( TamSX3("JC7_HABDP" )[1] )
							aGrdC[len(aGrdC),19] := space( TamSX3("JC7_TURDP" )[1] )
							aGrdC[len(aGrdC),20] := space( TamSX3("JC7_CURORI")[1] )
							aGrdC[len(aGrdC),21] := space( TamSX3("JC7_PERORI")[1] )
							aGrdC[len(aGrdC),22] := space( TamSX3("JC7_HABORI")[1] )
							aGrdC[len(aGrdC),23] := space( TamSX3("JC7_TURORI")[1] )
							aGrdC[len(aGrdC),24] := space( TamSX3("JC7_DISORI")[1] )
							aGrdC[len(aGrdC),25] := space( TamSX3("JC7_SITORI")[1] )
							aGrdC[len(aGrdC),26] := space( TamSX3("JC7_CODINS")[1] )
							aGrdC[len(aGrdC),27] := space( TamSX3("JC7_ANOINS")[1] )
							aGrdC[len(aGrdC),28] := space( TamSX3("JC7_DESMCO")[1] )
							aGrdC[len(aGrdC),29] := space( 3 )							
							nPosC := len(aGrdC)
						endif
					endif
					
					if nPosC > 0 .and. ( !AC180EscDi( cDiscip ) .or. !Empty(cSubTurNew) )
						aAdd( aGrdB, array( 19 ) )
						aGrdB[len(aGrdB), 1] := aGrdA[i,1]
						aGrdB[len(aGrdB), 2] := If( aGrdA[i,2] == 'S', AC180GiMe( aGrdA[i,1], M->JBK_CODCUR, M->JBK_PERLET, M->JBK_HABILI, M->JBK_TURMA, cDiscip, aGrdC[nPosC,4], "JC7_CODCUR", .T. ), M->JBK_CODCUR )
						aGrdB[len(aGrdB), 3] := If( aGrdA[i,2] == 'S', AC180GiMe( aGrdA[i,1], M->JBK_CODCUR, M->JBK_PERLET, M->JBK_HABILI, M->JBK_TURMA, cDiscip, aGrdC[nPosC,4], "JC7_PERLET", .T. ), M->JBK_PERLET )
						aGrdB[len(aGrdB), 4] := If( aGrdA[i,2] == 'S', AC180GiMe( aGrdA[i,1], M->JBK_CODCUR, M->JBK_PERLET, M->JBK_HABILI, M->JBK_TURMA, cDiscip, aGrdC[nPosC,4], "JC7_HABILI", .T. ), M->JBK_HABILI )
						aGrdB[len(aGrdB), 5] := If( aGrdA[i,2] == 'S', AC180GiMe( aGrdA[i,1], M->JBK_CODCUR, M->JBK_PERLET, M->JBK_HABILI, M->JBK_TURMA, cDiscip, aGrdC[nPosC,4], "JC7_TURMA" , .T. ), M->JBK_TURMA  )
						aGrdB[len(aGrdB), 6] := cDiscip
						aGrdB[len(aGrdB), 7] := cCodHor
						aGrdB[len(aGrdB), 8] := cHora1
						aGrdB[len(aGrdB), 9] := cHora2
						aGrdB[len(aGrdB),10] := dData1
						aGrdB[len(aGrdB),11] := dData2
						aGrdB[len(aGrdB),12] := Posicione("JAR", 1, xFilial("JAR")+aGrdB[len(aGrdB),2]+aGrdB[len(aGrdB),3]+aGrdB[len(aGrdB),4], "JAR_DATA1")
						aGrdB[len(aGrdB),13] := JAR->JAR_DATA2
						aGrdB[len(aGrdB),14] := cItem
						aGrdB[len(aGrdB),15] := cDiaSem
						aGrdB[len(aGrdB),16] := "S"						// ALTER
						aGrdB[len(aGrdB),17] := repl( 'z', nTamChave )	// CHAVE
						aGrdB[len(aGrdB),18] := if( aGrdC[nPosC,4]$"789A" .or. aGrdC[nPosC,3] == "006" .or. Posicione("JAE", 1, xFilial("JAE")+cDiscip, "JAE_MODALI") <> "01" .or. !(cModali $ "  /01"), "N", "S" )	// CONFL
						aGrdB[len(aGrdB),19] := cSubTurNew
					endif
				endif
			endif
		next i
	else
		for i := 1 to len( aGrdA )
			nPosB := AC180Seek( 2, { cDiaSem, cItem, aGrdA[i,1], cDiscip } )
			if nPosB > 0
				aGrdB[nPosB,16] := "S"	// ALTER
			endif
		next i
		
		if "JBL_CODLOC"$cVar .or. "JBL_CODPRE"$cVar .or. "JBL_ANDAR"$cVar .or. "JBL_CODSAL"$cVar
			TRB->( dbSetOrder(3) )
			TRB->( dbSeek( M->(JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA)+cDiaSem+cItem) )
			While TRB->(JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_DIASEM+ITEMGRADE) == M->(JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA)+cDiaSem+cItem
				RecLock("TRB",.F.)
				TRB->JD2_CODLOC  := cCodLoc
				TRB->JD2_CODPRE  := cCodPre
				TRB->JD2_ANDAR   := cAndar
				TRB->JD2_CODSAL  := cCodSal
				TRB->( dbSkip() )
			End
		endif
	endif
	lConsultaF3 := .F.
endif

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC180LConf   ³ Autor ³ Rafael Rodrigues  ³ Data ³ 11/04/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe a legenda dos conflitos                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC180LConf()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa180                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC180LConf()

BrwLegenda( STR0057, STR0058,{	{ "BR_VERDE"   , STR0078},;  //"Legenda"###"Conflitos"###"Grade atual do aluno"
{ "BR_AMARELO" , STR0079}})  //"Grade com alterações"

Return nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC180LExcl   ³ Autor ³ Rafael Rodrigues  ³ Data ³ 16/04/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe a legenda das disciplinas excluidas                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC180LExcl()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ AC180TudOk                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC180LExcl()

BrwLegenda( STR0057, STR0077,{	{ "BR_VERDE"   , STR0078},;  //"Legenda"###"Tipos de Aluno"###"Aluno regular"
{ "BR_AMARELO" , STR0079}})  //"Aluno de outra turma"

Return nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC180GiMe    ³ Autor ³ Rafael Rodrigues  ³ Data ³ 13/04/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o campo desejado do JC7 de uma determinada         ³±±
±±³          ³ disciplina de um aluno.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa180                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC180GiMe( cNumRA, cCodCur, cPerLet, cHabili, cTurma, cDiscip, cSituac, cCampo, lOutrat )

Local uRet		:= CriaVar( cCampo )
Local aAreaJC7	:= JC7->( GetArea() )
Local bWhile    := {|| }

Default lOutrat := .F.

cCampo := Upper( AllTrim( cCampo ) )

If lOutrat
	JC7->( dbSetOrder(8) )
	bWhile := {|| JC7->(JC7_FILIAL+JC7_NUMRA+JC7_OUTCUR+JC7_OUTPER+JC7_OUTHAB+JC7_OUTTUR+JC7_DISCIP) ==  xFilial("JC7")+cNumRA+cCodCur+cPerLet+cHabili+cTurma+cDiscip }
Else
	JC7->( dbSetOrder(1) )
	bWhile := {|| JC7->(JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP) ==  xFilial("JC7")+cNumRA+cCodCur+cPerLet+cHabili+cTurma+cDiscip }
Endif

JC7->( dbSeek(xFilial("JC7")+cNumRA+cCodCur+cPerLet+cHabili+cTurma+cDiscip) )
while JC7->( !eof() ) .and. Eval( bWhile )
	
	if JC7->JC7_SITUAC == cSituac
		uRet := JC7->( FieldGet( FieldPos( cCampo ) ) )
		exit
	endif
	JC7->( dbSkip() )
end

JC7->( RestArea( aAreaJC7 ) )

Return uRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC180SituaºAutor  ³Rafael Rodrigues    º Data ³  13/Abr/03  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna a Situacao do aluno 1=Pre-Matricula ou 2=Matricula  º±±
±±º          ³no curso/periodo/turma informados.                          º±±
±±º          ³Se nao existir registro em curso no JBE (jbe_ativo$'125'),  º±±
±±º          ³entao um espaco em branco eh retornado.                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³AC180Grava                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC180Situa( cNumra, cCodcur, cPerlet, cHabili, cTurma, cSitdis, cSituac)

Default cSitDis := " "  
Default cSituac := " "

JBE->( dbSetOrder(1) ) // 
JBE->( dbSeek( xFilial("JBE")+cNumra+cCodcur+cPerlet+cHabili+cTurma ) )
while JBE->( !eof() ) .and. JBE->( JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA ) == xFilial("JBE")+cNumra+cCodcur+cPerlet+cHabili+cTurma
	If JBE->JBE_ATIVO == "3"
		cSitDis := "008"
		cSituac := "9"
	Elseif JBE->JBE_ATIVO == "6" 
	    cSitDis := "009"
	    cSituac := "9"
	Endif
	if JBE->JBE_ATIVO $ "125" 
		Return JBE->JBE_SITUAC
	endif
	JBE->( dbSkip() )
end

Return " "

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³AC180DtDis ³ Autor ³ Marco Aurelio       ³ Data ³ 01/04/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida entrada das datas informadas nos periodos por       ³±±
±±³          ³disciplina.                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ A180DataDis()						    				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ ACAA180		    										 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC180DtDis()
Local nFolderAtu := oFolder:nOption	// Numero da folder atual
Local lRet       := .T.	// Conteudo de retorno
Local nInd       := 0	// Auxiliar para controle de laco For/Next
Local nInd2      := 0	// Auxiliar para controle de laco For/Next
Local nPosDis    := aScan( aHeader, { |x| Alltrim(x[2])=="JBL_CODDIS" } )
Local nPosData1  := aScan( aHeader, { |x| Alltrim(x[2])=="JBL_DATA1" } )
Local nPosData2  := aScan( aHeader, { |x| Alltrim(x[2])=="JBL_DATA2" } )
Local cCodDis    := aCols[n][nPosDis]
Local aColsAnt   := aCols
Local nAnt       := n
Local nAltera    := 0
Local nMVAltDT   := GetMV("MV_ACALTDT")

if !Empty( &(ReadVar()) )
	JAR->(dbSetOrder(1))
	JAR->(dbSeek(xFilial("JAR")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI))
	
	If	( ( &(ReadVar()) < JAR->JAR_DATA1 ) .or. ( &(ReadVar()) > JAR->JAR_DATA2 ) )
		
		Aviso(STR0041,STR0096, {"Ok"})	//"Problema"###"A data informada se encontra fora do periodo de aulas."
		
		lRet := .f.
		
	EndIf
	
	If lRet
		
		If ( ( "DATA1" $ ReadVar() )  .and. ( !Empty(aCols[n][nPosData2]) ) .and. ( &(ReadVar()) > aCols[n][nPosData2] ) ) .or.;
			( ( "DATA2" $ ReadVar() )  .and. ( &(ReadVar()) < aCols[n][nPosData1] ) )
			
			Aviso(STR0041,STR0091, {"Ok"})	//"Problema"###"A data final nao pode ser menor que a data inicial."
			
			lRet := .f.
			
		EndIf
		
	EndIf
endif

If lRet
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza os periodos referentes a disciplina em todas as ocorrencias desta na grade. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nInd:=1 To Len(aFolderOK)
		
		If aFolderOK[nInd][2] # nFolderAtu
			aCols := aClone(&(aFolderOK[nInd][1]))
		Else
			aCols := aColsAnt
		EndIf
		
		For nInd2:=1 To Len(aCols)
			
			if aCols[nInd2][nPosDis] == cCodDis .and. ( nInd2 != n .or. aFolderOK[nInd][2] != nFolderAtu )
				
				if nAltera == 0 .and. nMVALTDT == 3
					nAltera := Aviso(STR0099,STR0100, {STR0069, STR0070} )	//"Alteração de Datas"###"Deseja alterar as datas das demais aulas desta disciplina?"###"Sim"###"Não"
				endif
				
				if nMVALTDT == 1 .or. nAltera == 1
					If  "DATA1" $ ReadVar()
						If aFolderOK[nInd][2] # nFolderAtu
							aCols[nInd2][nPosData1] := &( ReadVar() )
						Else
							aColsAnt[nInd2][nPosData1] := &( ReadVar() )
						EndIf
					Else
						If aFolderOK[nInd][2] # nFolderAtu
							aCols[nInd2][nPosData2] := &( ReadVar() )
						Else
							aColsAnt[nInd2][nPosData2] := &( ReadVar() )
						EndIf
					EndIf
					
					If aFolderOK[nInd][2] # nFolderAtu
						
						If aFolderOK[nInd][2] == 1
							aColsSeg	:= aClone(aCols)
						ElseIf aFolderOK[nInd][2] == 2
							aColsTer	:= aClone(aCols)
						ElseIf aFolderOK[nInd][2] == 3
							aColsQua	:= aClone(aCols)
						ElseIf aFolderOK[nInd][2] == 4
							aColsQui	:= aClone(aCols)
						ElseIf aFolderOK[nInd][2] == 5
							aColsSex	:= aClone(aCols)
						ElseIf aFolderOK[nInd][2] == 6
							aColsSab	:= aClone(aCols)
						ElseIf aFolderOK[nInd][2] == 7
							aColsDom	:= aClone(aCols)
						Endif
						
					endif
				else
					exit
				endif
			endif
			
		Next nInd2
		
	Next nInd
	
EndIf

aCols := aColsAnt
n     := nAnt

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC180AtivoºAutor  ³Rafael Rodrigues    º Data ³  17/04/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o conteudo do JBE_ATIVO do aluno.                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³AC180LOk, AC180GTrb                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC180Ativo( cNumRA )
Local aArea	:= JBE->( GetArea() )
Local cRet	:= '2'

JBE->( dbSetOrder(1) )
JBE->( dbSeek( xFilial("JBE")+cNumRA+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA ) )

while JBE->( !eof() ) .and. JBE->( JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA ) == xFilial("JBE")+cNumRA+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA
	if JBE->JBE_ATIVO $ "125" 
		cRet := JBE->JBE_ATIVO
		exit
	endif
	JBE->( dbSkip() )
end

JBE->( RestArea( aArea ) )
Return cRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC180DupliºAutor  ³Rafael Rodrigues    º Data ³  03/Out/03  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se existem chaves duplicadas na JBL.               º±±
±±º          ³Retorna .T. se existir.                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC180Dupli( cCodCur, cPerLet, cHabilitacao, cTurma, lShow )
Local lRet		:= .F.
Local cQuery
Local aDupl		:= {}
Local oDupl, oDlgDupl
Local aDias		:= {"Domingo","Segunda","Terça","Quarta","Quinta","Sexta","Sábado"}

Default lShow := .T.

cQuery := "Select JBL_DIASEM, JBL_ITEM, Count(*) QUANT "
cQuery += "From "+RetSQLName("JBL")+" JBL "
cQuery += "Where JBL_FILIAL = '"+xFilial("JBL")+"' "
cQuery += "and D_E_L_E_T_ <> '*' "
cQuery += "and JBL_CODCUR = '"+cCodCur+"' "
cQuery += "and JBL_PERLET = '"+cPerLet+"' "
cQuery += "and JBL_HABILI = '"+cHabilitacao+"' "
cQuery += "and JBL_TURMA  = '"+cTurma +"' "
cQuery += "Group By JBL_DIASEM, JBL_ITEM "
cQuery += "Having Count(*) > 1 "
cQuery += "Order By JBL_DIASEM, JBL_ITEM "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRYDUP", .F., .T.)
TCSetField("QRYDUP","QUANT","N",5,0)

QRYDUP->( dbGoTop() )
while QRYDUP->( !eof() )
	aAdd( aDupl, { aDias[ Val(QRYDUP->JBL_DIASEM) ], QRYDUP->JBL_ITEM, QRYDUP->QUANT } )
	QRYDUP->( dbSkip() )
end

if len( aDupl ) > 0
	
	lRet := .T.
	
	if lShow .and. Aviso( "Duplicidades", "Foram identificadas duplicidades de chave nesta grade de aulas. A manutenção desta grade com duplicidades acarretaria a perda de dados. Contate o Administrador do sistema para que seja efetuada a correção da base de dados.", {"Ok","Detalhar"} ) == 2
		
		DEFINE MSDIALOG oDlgDupl TITLE "Duplicidades" FROM 00,00 TO 250,380 PIXEL
		
		@ 15,05 LISTBOX oDupl Fields HEADER "Dia", "Aula", "Quantidade" SIZE 180,105 NOSCROLL OF oDlgDupl PIXEL
		
		oDupl:SetArray(aDupl)
		oDupl:bLine := { ||{	aDupl[oDupl:nAt, 1],;	// Dia
		aDupl[oDupl:nAt, 2],;	// Aula
		aDupl[oDupl:nAt, 3]  }}	// Quantidade
		
		ACTIVATE MSDIALOG oDlgDupl ON INIT EnchoiceBar(oDlgDupl, { || oDlgDupl:End() },{ || oDlgDupl:End() },,) CENTER
	endif
endif

QRYDUP->( dbCloseArea() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona uma tabela qualquer apos um dbCloseArea()³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea( "JA2" )

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC180AvDelºAutor  ³Ivan Morelatto Tore º Data ³  20/Jan/04  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Associa ou Desassocia itens do arquivo de trabalho          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC180AvDel(nContDel, cDiaSem, cItem, cCodHor, cHora1, cHora2, dData1, dData2, cDiscip, cModali, cSubTurma)

Local lDel
Local nI
Local nPosA
Local nPosB
Local nPosC
Local aAreaJBR := JBR->(GetArea())
Local nPosDisc := 0
Local nPosProf := 0
Local nX	   := 0
Local cCodAnt  := ""   
Local nCount   := 0	     
Local nAcols   := 1	
Default cDiaSem		:= Str( If( oFolder:nOption == 7, 1, oFolder:nOption + 1 ), 1 )
Default cItem		:= GDFieldGet("JBL_ITEM")
Default cCodHor		:= GDFieldGet("JBL_CODHOR")
Default cHora1		:= GDFieldGet("JBL_HORA1")
Default cHora2		:= GDFieldGet("JBL_HORA2")
Default dData1		:= GDFieldGet("JBL_DATA1")
Default dData2		:= GDFieldGet("JBL_DATA2")
Default cDiscip		:= GDFieldGet("JBL_CODDIS")
Default cModali		:= if( GDFieldPos("JBL_MODALI") > 0, GDFieldGet("JBL_MODALI"), "01" )
Default cSubTurma	:= if( GDFieldPos("JBL_SUBTUR") > 0, GDFieldGet("JBL_SUBTUR"), Space(4) )

if nOpc == 4 .and. !empty(cCodHor) .and. !empty(cDiscip)	//Somente na alteração da grade
  If GDDeleted() .and. !A180DANT() // Verifica se a linha ja estava deletada antes.   
	If JBR->(dbSeek(xFilial("JBR")+JBK->JBK_CODCUR+JBK->JBK_PERLET+JBK->JBK_HABILI+JBK->JBK_TURMA))
		While JBR->(!Eof()) .And. xFilial("JBK") == JBR->JBR_FILIAL .And.;
								 JBK->JBK_CODCUR == JBR->JBR_CODCUR .And.;
								 JBK->JBK_PERLET == JBR->JBR_PERLET .And.;
								 JBK->JBK_HABILI == JBR->JBR_HABILI .And.;
								 JBK->JBK_TURMA  == JBR->JBR_TURMA
	
			nPosDisc := Ascan(aHeader, {|x| AllTrim(x[2]) == "JBL_CODDIS"})			
			nPosProf := Ascan(aHeader, {|x| AllTrim(x[2]) == "JBL_MATPRF"})
			cCodAnt  := GDFieldGet("JBL_MATPRF",N)
			
		
			If AllTrim(aCols[N][nPosDisc]) == AllTrim(JBR->JBR_CODDIS) .And. cCodAnt == JBR->JBR_MATPRF
				//Percorre o acols para verificar se exite outra data para o mesmo professor,
				//caso contrário não deixará fazer a alteração do código.
				For nX := 1 To Len(aColsDom)
					If  aColsDom[nX][nPosProf] == cCodAnt .AND.AllTrim(JBR->JBR_CODDIS) == AllTrim(aColsDom[nX][nPosDisc]) .AND. aColsDom[nX,Len( aHeader ) + 1] == .F.
						nCount++ 						
						nAcols	:= 1
					EndIf			
				Next nX		
				
				For nX := 1 To Len(aColsSeg)
					If aColsSeg[nX][nPosProf] == cCodAnt .AND.  AllTrim(JBR->JBR_CODDIS) == AllTrim(aColsSeg[nX][nPosDisc]) .AND. aColsSeg[nX,Len( aHeader ) + 1] == .F.
						nCount++   
						nAcols	:= 2
					EndIf			
				Next nX
				
				For nX := 1 To Len(aColsTer)
					If aColsTer[nX][nPosProf] == cCodAnt .AND. AllTrim(JBR->JBR_CODDIS) == AllTrim(aColsTer[nX][nPosDisc])  .AND. aColsTer[nX,Len( aHeader ) + 1] == .F.
						nCount++    
						nAcols	:= 3
					EndIf			
				Next nX
	
				For nX := 1 To Len(aColsQua)
					If aColsQua[nX][nPosProf] == cCodAnt .AND. AllTrim(JBR->JBR_CODDIS) == AllTrim(aColsQua[nX][nPosDisc])  .AND. aColsQua[nX,Len( aHeader ) + 1] == .F.
						nCount++
						nAcols	:= 4				
					EndIf			
				Next nX
	
				For nX := 1 To Len(aColsQui)
					If aColsQui[nX][nPosProf] == cCodAnt .AND. AllTrim(JBR->JBR_CODDIS) == AllTrim(aColsQui[nX][nPosDisc])  .AND. aColsQui[nX,Len( aHeader ) + 1] == .F.                                              
						nCount++   
						nAcols	:= 5						
					EndIf			
				Next nX
	
				For nX := 1 To Len(aColsSex)
					If aColsSex[nX][nPosProf] == cCodAnt .AND. AllTrim(JBR->JBR_CODDIS) == AllTrim(aColsSex[nX][nPosDisc])  .AND. aColsSex[nX,Len( aHeader ) + 1] == .F.
						nCount++ 
						nAcols	:= 6
					EndIf			
				Next nX
	
				For nX := 1 To Len(aColsSab)
					If aColsSab[nX][nPosProf] == cCodAnt .AND. AllTrim(JBR->JBR_CODDIS) == AllTrim(aColsSab[nX][nPosDisc]) .AND. aColsSab[nX,Len( aHeader ) + 1] == .F.
						nCount++
						nAcols	:= 7				
					EndIf			
				Next nX
				
				If nCount == 1 
					Aviso(STR0008,STR0202,{"Ok"})   //"A linha não poderá ser deletada, pois existe(m) apontamento(s) de notas deste professor."
		 			JBR->(RestArea(aAreaJBR))
					aCols[N,Len( aHeader ) + 1] := .F.                                              
			    Endif                
                   	
				If oFolder:noption == 1
					aColsSeg := aClone( aCols )																	
					oGetSeg:Refresh()
                Elseif oFolder:noption == 2
					aColsTer := aClone( aCols )																	
					oGetTer:Refresh()
				Elseif oFolder:noption == 3
					aColsQua := aClone( aCols )																	
					oGetQua:Refresh()
				Elseif oFolder:noption == 4
     				aColsQui := aClone( aCols )																	
					oGetQui:Refresh()
				Elseif oFolder:noption == 5
  					aColsSex := aClone( aCols )																	
					oGetSex:Refresh()
				Elseif oFolder:noption == 6
  					aColsSab := aClone( aCols )																	
					oGetSab:Refresh()  
				Elseif oFolder:noption == 7
  					aColsDom := aClone( aCols )																	
					oGetDom:Refresh()  					
                Endif 
				Return ( .F. )																							    																
			EndIf						 
		    JBR->(dbSkip())
		EndDo
	EndIf 
	JCG->(DbSetOrder( 1 ) ) 
	If JCG->(dbSeek(xFilial("JCG")+JBK->JBK_CODCUR+JBK->JBK_PERLET+JBK->JBK_HABILI+JBK->JBK_TURMA))
		While JCG->(!Eof()) .And. xFilial("JCG") == JCG->JCG_FILIAL .And.;
								 JBK->JBK_CODCUR == JCG->JCG_CODCUR .And.;
								 JBK->JBK_PERLET == JCG->JCG_PERLET .And.;
								 JBK->JBK_HABILI == JCG->JCG_HABILI .And.;
								 JBK->JBK_TURMA  == JCG->JCG_TURMA
	            			
			nPosDisc := Ascan(aHeader, {|x| AllTrim(x[2]) == "JBL_CODDIS"})			
			nPosProf := Ascan(aHeader, {|x| AllTrim(x[2]) == "JBL_MATPRF"})
			cCodAnt  := GDFieldGet("JBL_MATPRF",N)
				
			If AllTrim(aCols[N][nPosDisc]) == AllTrim(JCG->JCG_DISCIP) .And. If(lJCGMatprf,cCodAnt == JCG->JCG_MATPRF,.T.)
				//Percorre o acols para verificar se exite outra data para o mesmo professor,
				//caso contrário não deixará fazer a alteração do código.  
				nCount := 0
	                
				For nX := 1 To Len(aColsDom)
					If  aColsDom[nX][nPosProf] == cCodAnt .AND.AllTrim(JCG->JCG_DISCIP) == AllTrim(aColsDom[nX][nPosDisc]) .AND. aColsDom[nX,Len( aHeader ) + 1] == .F.
						nCount++ 
						nAcols	:= 1
					EndIf			
				Next nX
				
				For nX := 1 To Len(aColsSeg)
					If aColsSeg[nX][nPosProf] == cCodAnt .AND.  AllTrim(JCG->JCG_DISCIP) == AllTrim(aColsSeg[nX][nPosDisc]) .AND. aColsSeg[nX,Len( aHeader ) + 1] == .F.
						nCount++
						nAcols	:= 2
					EndIf			
				Next nX
				
				For nX := 1 To Len(aColsTer)
					If aColsTer[nX][nPosProf] == cCodAnt .AND. AllTrim(JCG->JCG_DISCIP) == AllTrim(aColsTer[nX][nPosDisc])  .AND. aColsTer[nX,Len( aHeader ) + 1] == .F.
						nCount++
						nAcols	:= 3
					EndIf			
				Next nX
	
				For nX := 1 To Len(aColsQua)
					If aColsQua[nX][nPosProf] == cCodAnt .AND. AllTrim(JCG->JCG_DISCIP) == AllTrim(aColsQua[nX][nPosDisc])  .AND. aColsQua[nX,Len( aHeader ) + 1] == .F.
						nCount++
						nAcols	:= 4				
					EndIf			
				Next nX
	
				For nX := 1 To Len(aColsQui)
					If aColsQui[nX][nPosProf] == cCodAnt .AND. AllTrim(JCG->JCG_DISCIP) == AllTrim(aColsQui[nX][nPosDisc])  .AND. aColsQui[nX,Len( aHeader ) + 1] == .F.                                              
						nCount++						
						nAcols	:= 5
					EndIf			
				Next nX
	
				For nX := 1 To Len(aColsSex)
					If aColsSex[nX][nPosProf] == cCodAnt .AND. AllTrim(JCG->JCG_DISCIP) == AllTrim(aColsSex[nX][nPosDisc])  .AND. aColsSex[nX,Len( aHeader ) + 1] == .F.
						nCount++
						nAcols	:= 6
					EndIf			
				Next nX
	
				For nX := 1 To Len(aColsSab)
					If aColsSab[nX][nPosProf] == cCodAnt .AND. AllTrim(JCG->JCG_DISCIP) == AllTrim(aColsSab[nX][nPosDisc]) .AND. aColsSab[nX,Len( aHeader ) + 1] == .F.
						nCount++				
						nAcols	:= 7
					EndIf			
				Next nX
			
				If nCount == 1      		
					Aviso(STR0008,STR0203,{"Ok"})  //"A linha não poderá ser deletada, pois existe(m) apontamento(s) de Faltas deste professor."
					JBR->(RestArea(aAreaJBR))
					aCols[N,Len( aHeader ) + 1] := .F.                        			 						                								
				Endif

				If oFolder:noption == 1
					aColsSeg := aClone( aCols )																	
					oGetSeg:Refresh()
                Elseif oFolder:noption == 2
					aColsTer := aClone( aCols )																	
					oGetTer:Refresh()
				Elseif oFolder:noption == 3
					aColsQua := aClone( aCols )																	
					oGetQua:Refresh()
				Elseif oFolder:noption == 4
     				aColsQui := aClone( aCols )																	
					oGetQui:Refresh()
				Elseif oFolder:noption == 5
  					aColsSex := aClone( aCols )																	
					oGetSex:Refresh()
				Elseif oFolder:noption == 6
  					aColsSab := aClone( aCols )																	
					oGetSab:Refresh()  
				Elseif oFolder:noption == 7
  					aColsDom := aClone( aCols )																	
					oGetDom:Refresh()  					
                Endif 
				Return ( .F. )						
			EndIf						 
		    JCG->(dbSkip())
		EndDo
	EndIf 				
  Endif 

	If GDDeleted() .OR. A180DANT()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Desassocia os itens do arquivo de trabalho para a linha deletada, ³
		//³ para que elas sejam associadas a outra linha quando incluída.     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nPosB := AC180Seek( 2, { cDiaSem, cItem } )
		while nPosB > 0
			If aScan( aContDel, { |x| x[1] + x[2] + x[3] == cDiaSem + cItem + aGrdB[nPosB,1] } ) == 0
				aAdd( aContDel, { cDiaSem, cItem, aGrdB[nPosB,1], aGrdB[nPosB,17], nPosB } )
			Endif
			aGrdB[nPosB,14]	:= Space(len(cItem))	// ITEM
			aGrdB[nPosB,15]	:= Space(len(cDiaSem))	// DIASEM
			aGrdB[nPosB,16]	:= "S"					// ALTER
			nPosB := AC180Seek( 2, { cDiaSem, cItem } )
		end
		
		If !A180DANT()
			aCols[N,Len( aHeader ) + 1] := .T.      
		Else
			aCols[N,Len( aHeader ) + 1] := .F.      
		Endif	
		
		If oFolder:noption == 1                        	
			aColsSeg := aClone( aCols )																	
			oGetSeg:Refresh()
        Elseif oFolder:noption == 2
			aColsTer := aClone( aCols )																	
			oGetTer:Refresh()
		Elseif oFolder:noption == 3
			aColsQua := aClone( aCols )																	
			oGetQua:Refresh()
		Elseif oFolder:noption == 4
     		aColsQui := aClone( aCols )																	
			oGetQui:Refresh()
		Elseif oFolder:noption == 5
  			aColsSex := aClone( aCols )																	
			oGetSex:Refresh()
		Elseif oFolder:noption == 6
  			aColsSab := aClone( aCols )																	
			oGetSab:Refresh()  
		Elseif oFolder:noption == 7
			aColsDom := aClone( aCols )																	
			oGetDom:Refresh() 
        Endif  	      								        
	Else
		lAltLin := .T.
		For nI := 1 To Len(aContDel)
			If aContDel[nI][1] + aContDel[nI][2] == cDiaSem+cItem
				nPosB := aContDel[nI][5]
				If Empty( aGrdB[nPosB,14]+aGrdB[nPosB,15] )
					aGrdB[nPosB,14]	:= aContDel[nI][2]	// ITEM
					aGrdB[nPosB,15]	:= aContDel[nI][1]	// DIASEM
					aGrdB[nPosB,16]	:= "S"				// ALTER
					aGrdB[nPosB, 8]	:= cHora1
					aGrdB[nPosB, 9]	:= cHora2
					aGrdB[nPosB,10]	:= dData1
					aGrdB[nPosB,11]	:= dData2
				Else
					nPosA := aScan( aGrdA, {|x| x[1] == aContDel[nI][3] } )
					nPosC := aScan( aGrdC, {|x| x[1] == aContDel[nI][3] .and. x[2] == cDiscip } )
					if aGrdA[nPosA,2] <> "S"
						if nPosC == 0 .and. !AC180EscDi( cDiscip ) .and. AC180Obrig( cDiscip )
							aAdd( aGrdC, array( 29 ) )
							aGrdC[len(aGrdC), 1] := aGrdA[i,1]
							aGrdC[len(aGrdC), 2] := cDiscip
							aGrdC[len(aGrdC), 3] := '010'											// SITDIS
							aGrdC[len(aGrdC), 4] := if( AC180Ativo( aGrdA[i,1]  ) == '1' .Or. (AC180Ativo( aGrdA[i,1]  ) == '2' .and. Posicione("JBE", 1, xFilial("JBE")+aGrdA[i,1]+aGrdB[len(aGrdB),2]+aGrdB[len(aGrdB),3]+aGrdB[len(aGrdB),4]+aGrdB[len(aGrdB),5], "JBE_SITUAC") == '1')  , '1', 'A' ) //SITUAC
							aGrdC[len(aGrdC), 5] := space( TamSX3("JC7_OUTCUR")[1] )
							aGrdC[len(aGrdC), 6] := space( TamSX3("JC7_OUTPER")[1] )
							aGrdC[len(aGrdC), 7] := space( TamSX3("JC7_OUTHAB")[1] )
							aGrdC[len(aGrdC), 8] := space( TamSX3("JC7_OUTTUR")[1] )
							aGrdC[len(aGrdC), 9] := 0
							aGrdC[len(aGrdC),10] := 0
							aGrdC[len(aGrdC),11] := space( TamSX3("JC7_MEDCON")[1] )
							aGrdC[len(aGrdC),12] := space( TamSX3("JC7_DISDP" )[1] )
							aGrdC[len(aGrdC),13] := space( TamSX3("JC7_SITDP" )[1] )
							aGrdC[len(aGrdC),14] := space( TamSX3("JC7_BOLETO")[1] )
							aGrdC[len(aGrdC),15] := space( TamSX3("JC7_DPBAIX")[1] )
							aGrdC[len(aGrdC),16] := space( TamSX3("JC7_CURDP" )[1] )
							aGrdC[len(aGrdC),17] := space( TamSX3("JC7_PERDP" )[1] )
							aGrdC[len(aGrdC),18] := space( TamSX3("JC7_HABDP" )[1] )
							aGrdC[len(aGrdC),19] := space( TamSX3("JC7_TURDP" )[1] )
							aGrdC[len(aGrdC),20] := space( TamSX3("JC7_CURORI")[1] )
							aGrdC[len(aGrdC),21] := space( TamSX3("JC7_PERORI")[1] )
							aGrdC[len(aGrdC),22] := space( TamSX3("JC7_HABORI")[1] )
							aGrdC[len(aGrdC),23] := space( TamSX3("JC7_TURORI")[1] )
							aGrdC[len(aGrdC),24] := space( TamSX3("JC7_DISORI")[1] )
							aGrdC[len(aGrdC),25] := space( TamSX3("JC7_SITORI")[1] )
							aGrdC[len(aGrdC),26] := space( TamSX3("JC7_CODINS")[1] )
							aGrdC[len(aGrdC),27] := space( TamSX3("JC7_ANOINS")[1] )
							aGrdC[len(aGrdC),28] := space( TamSX3("JC7_DESMCO")[1] )
							aGrdC[len(aGrdC),29] := space( 3 )							
							nPosC := len(aGrdC)
						endif
					endif
					
					if nPosC > 0 .and. !AC180EscDi( cDiscip )
						aAdd( aGrdB, array( 19 ) )
						aGrdB[len(aGrdB), 1] := aGrdA[nPosA,1]
						aGrdB[len(aGrdB), 2] := If( aGrdA[nPosA,2] == 'S', AC180GiMe( aGrdA[nPosA,1], M->JBK_CODCUR, M->JBK_PERLET, M->JBK_HABILI, M->JBK_TURMA, cDiscip, aGrdC[nPosC,4], "JC7_CODCUR", .T. ), M->JBK_CODCUR )
						aGrdB[len(aGrdB), 3] := If( aGrdA[nPosA,2] == 'S', AC180GiMe( aGrdA[nPosA,1], M->JBK_CODCUR, M->JBK_PERLET, M->JBK_HABILI, M->JBK_TURMA, cDiscip, aGrdC[nPosC,4], "JC7_PERLET", .T. ), M->JBK_PERLET )
						aGrdB[len(aGrdB), 4] := If( aGrdA[nPosA,2] == 'S', AC180GiMe( aGrdA[nPosA,1], M->JBK_CODCUR, M->JBK_PERLET, M->JBK_HABILI, M->JBK_TURMA, cDiscip, aGrdC[nPosC,4], "JC7_HABILI", .T. ), M->JBK_HABILI )
						aGrdB[len(aGrdB), 5] := If( aGrdA[nPosA,2] == 'S', AC180GiMe( aGrdA[nPosA,1], M->JBK_CODCUR, M->JBK_PERLET, M->JBK_HABILI, M->JBK_TURMA, cDiscip, aGrdC[nPosC,4], "JC7_TURMA" , .T. ), M->JBK_TURMA  )
						aGrdB[len(aGrdB), 6] := cDiscip
						aGrdB[len(aGrdB), 7] := cCodHor
						aGrdB[len(aGrdB), 8] := cHora1
						aGrdB[len(aGrdB), 9] := cHora2
						aGrdB[len(aGrdB),10] := dData1
						aGrdB[len(aGrdB),11] := dData2
						aGrdB[len(aGrdB),12] := Posicione("JAR", 1, xFilial("JAR")+aGrdB[len(aGrdB),2]+aGrdB[len(aGrdB),3]+aGrdB[len(aGrdB),4], "JAR_DATA1")
						aGrdB[len(aGrdB),13] := JAR->JAR_DATA2
						aGrdB[len(aGrdB),14] := cItem
						aGrdB[len(aGrdB),15] := cDiaSem
						aGrdB[len(aGrdB),16] := "S"						// ALTER
						aGrdB[len(aGrdB),17] := aContDel[nI][3]			// CHAVE
						aGrdB[len(aGrdB),18] := if( aGrdC[nPosC,4]$"789A" .or. aGrdC[nPosC,3] == "006" .or. Posicione("JAE", 1, xFilial("JAE")+cDiscip, "JAE_MODALI") <> "01" .or. !(cModali$"  /01") , "N", "S" )	// CONFL
						aGrdB[len(aGrdB),19] := cSubTurma
					endif
				Endif
			Endif
		Next nI
	Endif
endif

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC180Dia  ºAutor  ³Ivan e Rafael       º Data ³ 28/JAN/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o dia da semana original do registro atual na aGrdC º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC180Dia( nPosB )
Return SubStr( aGrdB[nPosB,17], nPosDia, 1 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC180EscDiºAutor  ³Ivan e Rafael       º Data ³ 28/JAN/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna se a disciplina possui escolha de dia               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC180EscDi( cDiscip )
Local cQuery  := ""
Local cArqTrb := CriaTrab(,.F.)
Local nPos    := aScan( aEscDia, {|x| x[1] == cDiscip } )

if nPos > 0
	lRet := aEscDia[nPos,2]
else
	cQuery += "select count(*) QUANT "
	cQuery += "  from "
	cQuery += RetSQLName("JAS") + " JAS "
	cQuery += " where JAS_FILIAL = '"+xFilial("JAS")+"' "
	cQuery += "   and JAS_CODCUR = '"+M->JBK_CODCUR+"' "
	cQuery += "   and JAS_PERLET = '"+M->JBK_PERLET+"' "
	cQuery += "   and JAS_HABILI = '"+M->JBK_HABILI+"' "
	cQuery += "   and JAS_ESCDIA = '1' "
	cQuery += "   and JAS.D_E_L_E_T_ <> '*' "
	cQuery += "   and (JAS.JAS_CODDIS = '"+cDiscip+"' "
	cQuery += "   or "
	cQuery += "   JAS.JAS_CODDIS IN ( "
	cQuery += "						Select JC8.JC8_DISC1 FROM "
	cQuery +=						RetSQLName("JC8") + " JC8 "
	cQuery += "						Where JC8.JC8_FILIAL = '"+xFilial("JC8")+"' "
	cQuery += "						and JC8.D_E_L_E_T_ <> '*' "
	cQuery += "						and JC8.JC8_DISC2 = '"+cDiscip+"' "
	cQuery += "						UNION "
	cQuery += "						Select JC8.JC8_DISC2 FROM "
	cQuery +=						RetSQLName("JC8") + " JC8 "
	cQuery += "						Where JC8.JC8_FILIAL = '"+xFilial("JC8")+"' "
	cQuery += "						and JC8.D_E_L_E_T_ <> '*' "
	cQuery += "						and JC8.JC8_DISC1 = '"+cDiscip+"' ))"

	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
	TCSetField( cArqTrb, "QUANT", "N", 10, 0 )
	
	lRet := (cArqTrb)->QUANT > 0
	
	(cArqTrb)->( dbCloseArea() )
	
	aAdd( aEscDia, { cDiscip, lRet } )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seleciona uma tabela qualquer apos um dbCloseArea()³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea( "JA2" )
endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC180When ºAutor  ³Rafael / Ivan       º Data ³ 29/Jan/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Adicionar no objeto GetDados que os campos da grade não    º±±
±±º          ³ poderão ser alterados caso a linha deletada.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC180When( oGet )
Local i

for i := 1 to len( oGet:aInfo )
	if Empty( oGet:aInfo[i,4] )
		oGet:aInfo[i,4] := "!GDDeleted()"
	else
		oGet:aInfo[i,4] := "( "+oGet:aInfo[i,4]+" ) .and. !GDDeleted()"
	endif
next i

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC180RelExºAutor  ³Ivan Morelatto Tore º Data ³ 29/Jan/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Imprimir relatõrio com os alunos que terão seu movimento   º±±
±±º          ³ excluido devido a alteração na grade de aulas              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC180RelEx( aExclui )

Local cLogFile  := ""
Local aInfoExc  := {}
Local aLogs     := Array( 1 )
Local nModOld   := nModulo
Local nI
Local nLenDia	:= Max( Len(STR0017), Max( Len(STR0011), Max( Len(STR0012), Max( Len(STR0013), Max( Len(STR0014), Max( Len(STR0015), Len(STR0016) ))))))
Local aLogTitle := { STR0106 + Chr(13) + Chr(10) + Chr(13) + Chr(10) }	//"Alunos/Disciplinas que terão a matrícula estornada devido às alterações na grade de aulas."

aLogTitle[1] += STR0103 + Space(2)				//"Outra Turma"
aLogTitle[1] += PadR( STR0104, 55 + 2 )			//"Aluno"
aLogTitle[1] += PadR( STR0031, nLenDia + 2 )	//"Dia"
aLogTitle[1] += STR0053 + Space(2) 				//"Hora Início"
aLogTitle[1] += STR0054 + Space(2) 				//"Hora Término"
aLogTitle[1] += PadR( STR0030, 50 + 2 )			//"Disciplina"
aLogTitle[1] += STR0107 + Space(2)				//"Escolhe dia"

nModulo := 51

For nI := 1 To Len(aExclui)
	aAdd( aInfoExc, PadR( Iif( aExclui[nI][1] == "S", STR0069, STR0070 ), Len(STR0103) ) + Space(2) + ;	//"Sim"##"Não"###"Outra Turma"
			PadR( Alltrim( aExclui[nI][2] ) + " - " + Posicione("JA2",1,xFilial("JA2")+aExclui[nI][2],"JA2_NOME"), 55 ) + Space(2) + ;
			PadR( if( Val(aExclui[nI][3]) == 0, " ", aDiaSem[Val(aExclui[nI][3])] ), nLenDia ) + Space(2) + ;
			PadR( aExclui[nI][4], Len(STR0053) ) + Space(2) + ;
			PadR( aExclui[nI][5], Len(STR0054) ) + Space(2) + ;
			PadR( Alltrim( aExclui[nI][6] ) + " - " + Posicione("JAE",1,xFilial("JAE")+aExclui[nI][6],"JAE_DESC"), 50 ) + Space(2) + ;
			PadR( Iif( aExclui[nI][7], STR0069, STR0070 ), Len(STR0107) ) )	//"Sim"##"Não"###"Escolhe Dia"
Next nI

aLogs[1]  := aClone( aInfoExc )
cLogFile  := fMakeLog( aLogs,  aLogTitle, , , "ACA180" , STR0108, "G" , "L" , , .F.)	//"Matriculas Estornadas"

nModulo := nModOld

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC180RelCfºAutor  ³Ivan Morelatto Tore º Data ³ 29/Jan/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Imprimir relatõrio com os conflitos encontrados            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC180RelCf( aConflit )
Local cLogFile	:= ""
Local aInfo		:= {}
Local aLogs		:= Array( 1 )
Local nModOld	:= nModulo
Local nI
Local nLenDia	:= Max( Len(STR0017), Max( Len(STR0011), Max( Len(STR0012), Max( Len(STR0013), Max( Len(STR0014), Max( Len(STR0015), Len(STR0016) ))))))
Local aLogTitle := { STR0047 + Chr(13) + Chr(10) + Chr(13) + Chr(10) }	//"Conflitos nas grades dos alunos"

aLogTitle[1] += STR0103 + Space(2)				//"Outra Turma"
aLogTitle[1] += PadR( STR0104, 55 + 2 )			//"Aluno"
aLogTitle[1] += PadR( STR0031, nLenDia + 2 )	//"Dia"
aLogTitle[1] += STR0053 + Space(2) 				//"Hora Início"
aLogTitle[1] += STR0054 + Space(2) 				//"Hora Término"
aLogTitle[1] += PadR( STR0030, 50 + 2 )			//"Disciplina"
aLogTitle[1] += PadR( STR0117, 50 )				//"Conflita com"

nModulo := 51

For nI := 1 To Len(aConflit)
	aAdd( aInfo,	PadR( Iif( aConflit[nI][1] == "S", STR0069, STR0070 ), Len(STR0103) ) + Space(2) + ;	//"Sim"##"Não"###"Outra Turma"
	PadR( Alltrim( aConflit[nI][2] ) + " - " + Posicione("JA2",1,xFilial("JA2")+aConflit[nI][2],"JA2_NOME"), 55 ) + Space(2) + ;
	PadR( aDiaSem[Val(aConflit[nI][3])], nLenDia ) + Space(2) + ;
	PadR( aConflit[nI][4], Len(STR0053) ) + Space(2) + ;
	PadR( aConflit[nI][5], Len(STR0054) ) + Space(2) + ;
	PadR( Alltrim( aConflit[nI][6] ) + " - " + Posicione("JAE",1,xFilial("JAE")+aConflit[nI][6],"JAE_DESC"), 50 ) + Space(2) + ;
	PadR( Alltrim( aConflit[nI][7] ) + " - " + Posicione("JAE",1,xFilial("JAE")+aConflit[nI][7],"JAE_DESC"), 50 ) )
Next nI

aLogs[1]  := aClone( aInfo )
cLogFile  := fMakeLog( aLogs,  aLogTitle, , , "ACA180" , STR0047, "G" , "L" , , .F.)	//"Conflitos nas grades dos alunos"

nModulo := nModOld

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC180RelApºAutor  ³Ivan Morelatto Tore º Data ³ 29/Jan/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Imprimir relatõrio com os alunos que possuem apontamentos  º±±
±±º          ³ de notas, faltas ou atividades em disciplinas eliminadas   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC180RelAp( aExclui )

Local cLogFile  := ""
Local aInfoExc  := {}
Local aLogs     := Array( 1 )
Local nModOld   := nModulo
Local nI
Local aLogTitle := { STR0102 + Chr(13) + Chr(10) + Chr(13) + Chr(10) }	//"Alunos/Disciplinas que possuem apontamentos para as disciplinas cujas matrículas estão sendo estornadas devido às alterações na grade de aulas."

aLogTitle[1] += STR0103 + Space(2)				//"Outra Turma"
aLogTitle[1] += PadR( STR0104, 55 + 2 )			//"Aluno"
aLogTitle[1] += PadR( STR0030, 50 + 2 )			//"Disciplina"
aLogTitle[1] += STR0081 + Space(2)				//"Notas"
aLogTitle[1] += STR0083 + Space(2)				//"Atividades"
aLogTitle[1] += STR0082							//"Faltas"

nModulo := 51

For nI := 1 To Len(aExclui)
	aAdd( aInfoExc, PadR( Iif( aExclui[nI][1] == "S", STR0069, STR0070 ), Len(STR0103) ) + Space(2) + ;	//"Sim"##"Não"###"Outra Turma"
	PadR( Alltrim( aExclui[nI][2] ) + " - " + Posicione("JA2",1,xFilial("JA2")+aExclui[nI][2],"JA2_NOME"), 55 ) + Space(2) + ;
	PadR( Alltrim( aExclui[nI][3] ) + " - " + Posicione("JAE",1,xFilial("JAE")+aExclui[nI][3],"JAE_DESC"), 50 ) + Space(2) + ;
	PadR( Iif( aExclui[nI][4], STR0069, "-" ), Len(STR0081) ) + Space(2) + ;	//"Notas"
	PadR( Iif( aExclui[nI][5], STR0069, "-" ), Len(STR0083) ) + Space(2) + ;	//"Atividades"
	PadR( Iif( aExclui[nI][6], STR0069, "-" ), Len(STR0082) ) )			//"Faltas"
	
Next nI

aLogs[1]  := aClone( aInfoExc )
cLogFile  := fMakeLog( aLogs,  aLogTitle, , , "ACA180", STR0105, "G" , "L" , , .F.)	//"Alunos/Disciplinas com apontamentos"

nModulo := nModOld

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC180ObrigºAutor  ³Ivan e Rafael       º Data ³ 31/JAN/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se a disciplina eh obrigatoria na Grade Curricular º±±
±±º          ³do curso.                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC180Obrig( cDiscip )
Local cQuery  := ""
Local cArqTrb := CriaTrab(,.F.)
Local nPos    := aScan( aObrig, {|x| x[1] == cDiscip } )

if nPos > 0
	lRet := aObrig[nPos,2]
else
	cQuery += "select count(*) QUANT "
	cQuery += "  from "
	cQuery += RetSQLName("JAS") + " JAS, "
	cQuery += RetSQLName("JAH") + " JAH "
	cQuery += " where JAS.JAS_FILIAL = '"+xFilial("JAS")+"' "
	cQuery += "   and JAH.JAH_FILIAL = '"+xFilial("JAH")+"' "
	cQuery += "   and JAS.JAS_CODCUR = JAH_CODIGO "
	cQuery += "   and JAH.JAH_CODIGO = '"+M->JBK_CODCUR+"' "
	cQuery += "   and JAS.JAS_CODCUR = '"+M->JBK_CODCUR+"' "
	cQuery += "   and JAS.JAS_PERLET = '"+M->JBK_PERLET+"' "
	cQuery += "   and JAS.JAS_HABILI = '"+M->JBK_HABILI+"' "
	cQuery += "   and JAS.JAS_TIPO   = '1' "
	cQuery += "   and JAH.JAH_TIPO IN ( '001', '004' ) " // cursos regulares e cursos de EAD
	cQuery += "   and JAS.D_E_L_E_T_ <> '*' "
	cQuery += "   and JAH.D_E_L_E_T_ <> '*' "
	cQuery += "   and (JAS.JAS_CODDIS = '"+cDiscip+"' "
	cQuery += "   or "
	cQuery += "   JAS.JAS_CODDIS IN ( "
	cQuery += "						Select JC8.JC8_DISC1 FROM "
	cQuery +=						RetSQLName("JC8") + " JC8 "
	cQuery += "						Where JC8.JC8_FILIAL = '"+xFilial("JC8")+"' "
	cQuery += "						and JC8.D_E_L_E_T_ <> '*' "
	cQuery += "						and JC8.JC8_DISC2 = '"+cDiscip+"' "
	cQuery += "						UNION "
	cQuery += "						Select JC8.JC8_DISC2 FROM "
	cQuery +=						RetSQLName("JC8") + " JC8 "
	cQuery += "						Where JC8.JC8_FILIAL = '"+xFilial("JC8")+"' "
	cQuery += "						and JC8.D_E_L_E_T_ <> '*' "
	cQuery += "						and JC8.JC8_DISC1 = '"+cDiscip+"' ))"
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
	TCSetField( cArqTrb, "QUANT", "N", 10, 0 )
	
	lRet := (cArqTrb)->QUANT > 0
	
	(cArqTrb)->( dbCloseArea() )
	
	aAdd( aObrig, { cDiscip, lRet } )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seleciona uma tabela qualquer apos um dbCloseArea()³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea( "JA2" )
endif

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC180ShowCºAutor  ³Ivan e Rafael       º Data ³ 31/JAN/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Exibe os conflitos contidos no array passado como parametro º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC180ShowC( aConflit )
Local oConflit
Local oDlgConf
Local aButton

if Aviso( STR0041, STR0118, {STR0111, STR0112}, 2 ) == 2	//"Problema"###"Esta configurção gera conflitos nas grades de um ou mais alunos com relação às demais disciplinas de suas próprias grades."###"Voltar"###"Detalhar"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a janela para exibição dos conflitos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aButton	:= {{ 'BRANCO', { || AC180LConf() }, STR0057 },; 							//"Legenda"
	{ 'BMPVISUAL', { || AC180RelCf( aConflit ) }, STR0113, STR0128 } }  	//"Relatório" # "Relat."
	
	DEFINE MSDIALOG oDlgConf TITLE STR0047 FROM 00,00 TO 250,700 PIXEL  //"Conflitos nas grades dos alunos"
	
	@ 15,05 LISTBOX oConflit Fields HEADER " ", STR0048, STR0049, STR0031, STR0053, STR0054, STR0030, STR0050, STR0117, STR0050 SIZE 340,100 NOSCROLL OF oDlgConf PIXEL	//"RA"###"Nome"###"Dia"###"Hora Início"###"Hora Término"###"Disciplina"###"Descrição"###"Conflita com"###"Descrição"
	
	oConflit:SetArray(aConflit)
	oConflit:bLine := { ||{	if( aConflit[oConflit:nAt,1] == "N", oGreen, oYellow ), ;	// verde=aluno regular, amarelo=outra turma
	aConflit[oConflit:nAt, 2],;	// RA
	Alltrim( Posicione("JA2",1,xFilial("JA2")+aConflit[oConflit:nAt,2],"JA2_NOME") ),;   // Nome
	aDiaSem[ Val(aConflit[oConflit:nAt,3]) ],;	// Dia
	aConflit[oConflit:nAt,4],;	// Hora Inicio
	aConflit[oConflit:nAt,5],;	// Hora Termino
	aConflit[oConflit:nAt,6],;	// Disciplina
	Alltrim( Posicione("JAE",1,xFilial("JAE")+aConflit[oConflit:nAt,6],"JAE_DESC")),;   // Descrição
	aConflit[oConflit:nAt,7],;	// Disciplina
	Alltrim( Posicione("JAE",1,xFilial("JAE")+aConflit[oConflit:nAt,7],"JAE_DESC")) } } // Descrição
	
	ACTIVATE MSDIALOG oDlgConf ON INIT EnchoiceBar(oDlgConf, { || oDlgConf:End() },{ || oDlgConf:End() },,aButton) CENTER
endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC180ConflºAutor  ³Ivan e Rafael       º Data ³ 31/JAN/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica conflitos na entrada da Alteracao.                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC180Confl( oFolder, lBatch )
Local aConflit	:= {}
Local nOld		:= n
Local nFoldOld
Local nB
Local nC
Local aArrays := { "aColsSeg", "aColsTer", "aColsQua", "aColsQui", "aColsSex", "aColsSab", "aColsDom" }
Local lACConGrd   := ExistBlock("AC180ConGrd")
Local lRetConGrd   := .T.  // retorno do bloco "AC180ConGrd"

Default lBatch := .F.

nFoldOld := if( lBatch, 0, oFolder:nOption )

if !lBatch
	ProcRegua( 7 )
endif

lConflit := .T.

for nB := 1 to 7
	if !lBatch
		IncProc( STR0119 )	//"Analisando grades dos alunos..."
	endif
	if AC180VlDia( Str( if( nB == 7, 1, nB+1 ), 1 ) )
		// Setta os aCols. Em batch, forca o array, no sistema, usa o objeto Folder pra isso.
		if lBatch
			aCols := aClone( &( aArrays[nB] ) )
		else
			n := 1
			if oFolder:nOption <> nB
				oFolder:SetOption(nB)
			endif
		endif
		
		for nC := 1 to len( aCols )
			n := nC
			lAltLin := .T.
			AC180LOk( .F., @aConflit, Str( if( nB == 7, 1, nB+1 ), 1 ) )
		next nC
	endif
next nB

if !lBatch
	n		:= nOld
	oFolder:SetOption(nFoldOld)
endif
lAltLin	:= .F.

lConflit := .F.

if !Empty( aConflit ) .and. !lBatch
	If lACConGrd
		lRetConGrd := ExecBlock( "AC180ConGrd",.F., .F., { aConflit,M->JBK_CODCUR, M->JBK_PERLET, M->JBK_HABILI, M->JBK_TURMA } )	
	EndIf 
	If lRetConGrd
		AC180ShowC( aConflit )
	EndIf	
endif

Return aConflit


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC180JBD  ºAutor  ³Rafael e Ivan       º Data ³ 02/FEV/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o codigo do horario.                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC180JBD()

lConsultaF3 := .T.

Return JBD->JBD_CODIGO


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC180Seek ºAutor  ³Rafael Rodrigues    º Data ³ 03/MAR/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza uma busca no array aGrdB de controle da rotina      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Controle de Conflitos na alteracao da Grade de Aulas        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC180Seek( nOrder, aChave, nStart )
Local aInd		:= {{ "18", "15", "08", "09", "06", "01", "19" }, { "15", "14", "01", "06", "19" }, { "16", "01", "17", "19" }, { "01", "06", "15", "14", "19" }, { "18", "15", "08","06", "01", "19" }}
Local cSeek		:= "{|x| "
Local i
Local cValor

default nStart := 1

for i := 1 to len( aChave )
	if ValType( aChave[i] ) == "N"
		cValor := Alltrim( Str( aChave[i] ) )
	elseif ValType( aChave[i] ) == "D"
		cValor := "ctod('"+dtoc( aChave[i] )+"')"
	elseif ValType( aChave[i] ) == "L"
		cValor := if( aChave[i], ".T.", ".F." )
	else
		cValor := "'"+aChave[i]+"'"
	endif
	
	cSeek += if( i > 1, " .and. ", "" ) + "x[" + aInd[nOrder,i] + "] == " + cValor + " "
next i
cSeek += " }"

nRet := aScan( aGrdB, &( cSeek ), nStart )

Return nRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC180TriggºAutor  ³Fernando Salvatori  º Data ³ 16/09/2004  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualiza os campos da enchoice.                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA180                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC180Trigger()

if JAF->( FieldPos("JAF_TIPGRD") ) > 0
	JBO->( dbSetOrder(1) )
	JBO->( dbSeek( xFilial("JBO") + M->(JBK_CODCUR+JBK_PERLET+JBK_HABILI+JBK_TURMA) ) )
	
	SX3->( dbSetOrder(1) )
	SX3->( dbSeek("JBK") )
	While SX3->X3_ARQUIVO = "JBK"
		If ExistTrigger(SX3->X3_CAMPO)
			RunTrigger(1)
			oEnch:EnchRefresAll()
			If cTipGrd == "1"
				oGetSeg:oBrowse:Enable()
			ElseIf cTipGrd == "2"
				oGet:oBrowse:Enable()
			EndIf
		Endif
		SX3->( dbSkip() )
	End
endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC180TpValºAutor  ³Rafael Rodrigues    º Data ³ 23/Jul/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida se o usuario pode alterar a forma de validacao da    º±±
±±º          ³grade. Se ja houve alguma alteracao na grade sem estar sele-º±±
±±º          ³cionado o tipo On-Line, nao se podera mais selecionar esta  º±±
±±º          ³forma de validacao.                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Alteracao da Grade de Aulas                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC180TPVal()
Local lRet := cValidAnt == STR0127 .or. cValid <> STR0127 .or. !lAlterado
// Explicacao:
// Se cValid == STR0127, eh porque On-line eh o valor anterio, entao pode mudar pra onde quiser.
// Se oValid:aItems[oValid:nAt] <> STR0127, eh porque esta mudando para uma opcao diferente de On-line, entao pode.
// Se ainda nao foi alterada nenhuma linha da grade, pode mudar pra online tambem.

if !lRet
	Aviso( STR0041, STR0131+CR+CR+STR0132+CR+CR, {"Ok"}, 2 ) 	//"Problema"###"A opção on-line não poderá mais ser selecionada pois já houve alteração na grade com outra forma de validação, e isto fez com que os controles de validação on-line fossem inutilizados."###"Para voltar a validar on-line, cancele a alteração e comece novamente."
endif

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AC180Leg  ºAutor  ³ Rafael Rodrigues   º Data ³ 27/Jul/2004º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Legenda da ACmBrowse da grade.                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ACAA180                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC180Leg()

Local aLegenda := {	{ "BR_VERDE"   , "Grade ativa" },;
{ "BR_VERMELHO", "Grade inativa" },;
{ "BR_PRETO"   , "Grade bloqueada por conter conflitos" },;
{ "BR_AZUL"    , "Grade em processo de gravacao" } }

BrwLegenda( STR0010,STR0057,aLegenda)	// "Grade de Aulas"###"Legenda"

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX  ºAutor  ³Rafael e Ivan       º Data ³ 01/Out/2004 º±±                           123
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta SXB e SX3.                                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Grade de Aulas                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX()

local cUsado
Local aCampos 	:= {} // SX7 - Se necessário faz a montagem do gatilho
Local i       	:= 0
Local cChave	:= ""  // Variavel que recebera chave unica da tabela JD2
Local nTam      := 0    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza o SXB da consulta JBD para corrigir nao-conformidade quando³
//³o usuario tecla F3, sai do F3 e digita o horario manualmente.       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SXB->( dbSetOrder(1) )
if SXB->( dbSeek( "JBD   501" ) ) .and. !("AC180JBD()"$SXB->XB_CONTEM)
	SXB->( RecLock("SXB", .F.) )
	SXB->XB_CONTEM  := "AC180JBD()"
	if SXB->( FieldPos("XB_WCONTEM") ) > 0
		SXB->XB_WCONTEM := "AC180JBD()"
	endif
	SXB->( msUnlock() )
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza o X3_VALID dos campos JBL_DATA1 e JBL_DATA2 para ³
//³incluir a validação das alterações da grade.              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( dbSetOrder(2) )
if SX3->( dbSeek( "JBL_SUBTUR" ) ) .and. !("AC180ALTG()"$Upper(SX3->X3_VALID))
	RecLock("SX3", .F.)
	if Empty( SX3->X3_VALID )
		SX3->X3_VALID := "AC180AltG()"
	elseif ".OR."$Upper(SX3->X3_VALID)
		SX3->X3_VALID := "("+Alltrim(SX3->X3_VALID)+").and.AC180AltG()"
	else
		SX3->X3_VALID := Alltrim(SX3->X3_VALID)+".and.AC180AltG()"
	endif
	SX3->( msUnlock() )
endif


if SX3->( dbSeek( "JBL_DATA1" ) ) .and. !("AC180ALTG()"$Upper(SX3->X3_VALID))
	RecLock("SX3", .F.)
	if Empty( SX3->X3_VALID )
		SX3->X3_VALID := "AC180AltG()"
	elseif ".OR."$Upper(SX3->X3_VALID)
		SX3->X3_VALID := "("+Alltrim(SX3->X3_VALID)+").and.AC180AltG()"
	else
		SX3->X3_VALID := Alltrim(SX3->X3_VALID)+".and.AC180AltG()"
	endif
	SX3->( msUnlock() )
endif

if SX3->( dbSeek( "JBL_DATA2" ) ) .and. !("AC180ALTG()"$Upper(SX3->X3_VALID))
	RecLock("SX3", .F.)
	if Empty( SX3->X3_VALID )
		SX3->X3_VALID := "AC180AltG()"
	elseif ".OR."$Upper(SX3->X3_VALID)
		SX3->X3_VALID := "("+Alltrim(SX3->X3_VALID)+").and.AC180AltG()"
	else
		SX3->X3_VALID := Alltrim(SX3->X3_VALID)+".and.AC180AltG()"
	endif
	SX3->( msUnlock() )
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inverte a ordem das validacoes para corrigir problemas de analise de conflito ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if SX3->( dbSeek( "JBL_CODDIS" ) ) .and. Alltrim(SX3->X3_VALID) <> 'ExistCpo("JAE",M->JBL_CODDIS) .And. AC180VlDis() .and. AC180PerD() .and. AC180AltG()'
	RecLock("SX3", .F.)
	SX3->X3_VALID := 'ExistCpo("JAE",M->JBL_CODDIS) .And. AC180VlDis() .and. AC180PerD() .and. AC180AltG()'
	SX3->( msUnlock() )
endif

//Inclusao da funcao AC180VlPr no X3_VALID para que seja validado o professor selecionado 
if SX3->( dbSeek( "JBL_MATPRF" ) ) .and. !('AC180VlPr' $ SX3->X3_VALID)
	RecLock("SX3",.F.)
	SX3->X3_VALID := '(Vazio() .or. ExistCpo("SRA")) .and. AC180VlPr(M->JBL_MATPRF) .and. AC180VldP() .and. AC180AltG()'
	SX3->(MsUnlock())
	if SX3->( dbSeek( "JBL_MATPR2" ) ) .and. !('AC180VlPr' $ SX3->X3_VALID)
		RecLock("SX3",.F.)
		SX3->X3_VALID := '(Vazio() .or. ExistCpo("SRA")) .and. AC180VlPr(M->JBL_MATPR2) .and. AC180VldP() .and. AC180AltG()'
		SX3->(MsUnlock())
	endif
	if SX3->( dbSeek( "JBL_MATPR3" ) ) .and. !('AC180VlPr' $ SX3->X3_VALID)
		RecLock("SX3",.F.)
		SX3->X3_VALID := '(Vazio() .or. ExistCpo("SRA")) .and. AC180VlPr(M->JBL_MATPR3) .and. AC180VldP() .and. AC180AltG()'
		SX3->(MsUnlock())
	endif
	if SX3->( dbSeek( "JBL_MATPR4" ) ) .and. !('AC180VlPr' $ SX3->X3_VALID)
		RecLock("SX3",.F.)
		SX3->X3_VALID := '(Vazio() .or. ExistCpo("SRA")) .and. AC180VlPr(M->JBL_MATPR4) .and. AC180VldP() .and. AC180AltG()'
		SX3->(MsUnlock())
	endif
	if SX3->( dbSeek( "JBL_MATPR5" ) ) .and. !('AC180VlPr' $ SX3->X3_VALID)
		RecLock("SX3",.F.)
		SX3->X3_VALID := '(Vazio() .or. ExistCpo("SRA")) .and. AC180VlPr(M->JBL_MATPR5) .and. AC180VldP() .and. AC180AltG()'
		SX3->(MsUnlock())
	endif
	if SX3->( dbSeek( "JBL_MATPR6" ) ) .and. !('AC180VlPr' $ SX3->X3_VALID)
		RecLock("SX3",.F.)
		SX3->X3_VALID := '(Vazio() .or. ExistCpo("SRA")) .and. AC180VlPr(M->JBL_MATPR6) .and. AC180VldP() .and. AC180AltG()'
		SX3->(MsUnlock())
	endif
	if SX3->( dbSeek( "JBL_MATPR7" ) ) .and. !('AC180VlPr' $ SX3->X3_VALID)
		RecLock("SX3",.F.)
		SX3->X3_VALID := '(Vazio() .or. ExistCpo("SRA")) .and. AC180VlPr(M->JBL_MATPR7) .and. AC180VldP() .and. AC180AltG()'
		SX3->(MsUnlock())
	endif
	if SX3->( dbSeek( "JBL_MATPR8" ) ) .and. !('AC180VlPr' $ SX3->X3_VALID)
		RecLock("SX3",.F.)
		SX3->X3_VALID := '(Vazio() .or. ExistCpo("SRA")) .and. AC180VlPr(M->JBL_MATPR8) .and. AC180VldP() .and. AC180AltG()'
		SX3->(MsUnlock())
	endif
	if SX3->( dbSeek( "JD2_MATPRF" ) ) .and. !('AC180VlPr' $ SX3->X3_VALID)
		RecLock("SX3",.F.)
		SX3->X3_VALID := 'ExistCpo("SRA") .and. AC180VlPr(M->JD2_MATPRF)'
		SX3->(MsUnlock())
	endif
	if SX3->( dbSeek( "JD2_MATPR1" ) ) .and. !('AC180VlPr' $ SX3->X3_VALID)
		RecLock("SX3",.F.)
		SX3->X3_VALID := 'ExistCpo("SRA") .and. AC180VlPr(M->JD2_MATPR1)'
		SX3->(MsUnlock())
	endif
	if SX3->( dbSeek( "JD2_MATPR2" ) ) .and. !('AC180VlPr' $ SX3->X3_VALID)
		RecLock("SX3",.F.)
		SX3->X3_VALID := 'ExistCpo("SRA") .and. AC180VlPr(M->JD2_MATPR2)'
		SX3->(MsUnlock())
	endif
	if SX3->( dbSeek( "JD2_MATPR3" ) ) .and. !('AC180VlPr' $ SX3->X3_VALID)
		RecLock("SX3",.F.)
		SX3->X3_VALID := 'ExistCpo("SRA") .and. AC180VlPr(M->JD2_MATPR3)'
		SX3->(MsUnlock())
	endif
	if SX3->( dbSeek( "JD2_MATPR4" ) ) .and. !('AC180VlPr' $ SX3->X3_VALID)
		RecLock("SX3",.F.)
		SX3->X3_VALID := 'ExistCpo("SRA") .and. AC180VlPr(M->JD2_MATPR4)'
		SX3->(MsUnlock())
	endif
	if SX3->( dbSeek( "JD2_MATPR5" ) ) .and. !('AC180VlPr' $ SX3->X3_VALID)
		RecLock("SX3",.F.)
		SX3->X3_VALID := 'ExistCpo("SRA") .and. AC180VlPr(M->JD2_MATPR5)'
		SX3->(MsUnlock())
	endif
	if SX3->( dbSeek( "JD2_MATPR6" ) ) .and. !('AC180VlPr' $ SX3->X3_VALID)
		RecLock("SX3",.F.)
		SX3->X3_VALID := 'ExistCpo("SRA") .and. AC180VlPr(M->JD2_MATPR6)'
		SX3->(MsUnlock())
	endif
	if SX3->( dbSeek( "JD2_MATPR7" ) ) .and. !('AC180VlPr' $ SX3->X3_VALID)
		RecLock("SX3",.F.)
		SX3->X3_VALID := 'ExistCpo("SRA") .and. AC180VlPr(M->JD2_MATPR7)'
		SX3->(MsUnlock())
	endif
	if SX3->( dbSeek( "JD2_MATPR8" ) ) .and. !('AC180VlPr' $ SX3->X3_VALID)
		RecLock("SX3",.F.)
		SX3->X3_VALID := 'ExistCpo("SRA") .and. AC180VlPr(M->JD2_MATPR8)'
		SX3->(MsUnlock())
	endif
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza X3_USADO dos campos JBL_CODCUR, JBL_PERLET e JBL_TURMA se necessario ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX3->( dbSeek( "JAH_CURSO" ) )

cUsado := SX3->X3_USADO

if SX3->( dbSeek( "JBK_CODCUR" ) ) .and. SX3->X3_USADO # cUsado
	RecLock("SX3",.F.)
	SX3->X3_USADO := cUsado
	SX3->(MsUnlock())
endif

// Alimenta Array para posterior criação de gatilho SX7-JBK_CODCUR
AADD( aCampos, {"JBK_CODCUR","001","JAH->JAH_DESC","JBK_DESC","P","S","JAH",1,'xFilial("JAH")+M->JBK_CODCUR'," ","S"} )
AADD( aCampos, {"JBK_CODCUR","002",'Posicione("JAR",1,xFilial("JAR")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI,"JAR_ANOLET")',"JBK_ANOLET","P","S","JAH",1,'xFilial("JAH")+M->JBK_CODCUR'," ","S"} )
AADD( aCampos, {"JBK_CODCUR","003","JAH->JAH_TURNO","JBK_TURNO","P","S","JAH",1,'xFilial("JAH")+M->JBK_CODCUR'," ","S"} )
AADD( aCampos, {"JBK_CODCUR","004",'Tabela("F5",M->JBK_TURNO)',"JBK_DTURNO","P","N","   ",0,'xFilial("JAH")+M->JBK_CODCUR'," ","S"} )


SX7->( dbSetOrder(1) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gatilho JBL_CODLOC³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if SX7->( DbSeek("JBL_CODLOC"+"005") ) .AND. Alltrim(SX7->X7_REGRA) # 'Eval({||AC180HorL(,,JA5->JA5_CODSAL),JA5->JA5_CODSAL})'
	SX7->( Reclock("SX7",.F.) )
	SX7->X7_REGRA  := 'Eval({||AC180HorL(,,JA5->JA5_CODSAL),JA5->JA5_CODSAL})'
	SX7->( MsUnlock() )
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gatilho JBK_CODCUR³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if SX7->(! DbSeek("JBK_CODCUR") )
	for i := 1 to len( aCampos )
		SX7->( Reclock("SX7", .T.) )
		SX7->X7_CAMPO   	:= aCampos[i, 1]
		SX7->X7_SEQUENC 	:= aCampos[i, 2]
		SX7->X7_REGRA   	:= aCampos[i, 3]
		SX7->X7_CDOMIN  	:= aCampos[i, 4]
		SX7->X7_TIPO    	:= aCampos[i, 5]
		SX7->X7_SEEK 		:= aCampos[i, 6]
		SX7->X7_ALIAS 		:= aCampos[i, 7]
		SX7->X7_ORDEM 		:= aCampos[i, 8]
		SX7->X7_CHAVE 		:= aCampos[i, 9]
		SX7->X7_CONDIC 		:= aCampos[i, 10]
		SX7->X7_PROPRI 		:= aCampos[i, 11]
		SX7->( MsUnlock() )
	next i
else
	if SX7->( DbSeek("JBK_CODCUR"+"001") ) .AND. Alltrim(SX7->X7_REGRA)+" "+Alltrim(SX7->X7_CDOMIN) # 'JAH->JAH_DESC JBK_DESC'
		SX7->( Reclock("SX7",.F.) )
		SX7->X7_REGRA  := 'JAH->JAH_DESC'
		SX7->X7_CDOMIN := 'JBK_DESC'
		SX7->X7_TIPO   := 'P'
		SX7->X7_SEEK   := 'S'
		SX7->X7_ALIAS  := 'JAH'
		SX7->X7_ORDEM  := 1
		SX7->X7_CHAVE  := 'xFilial("JAH")+M->JBK_CODCUR'
		SX7->X7_PROPRI := 'S'
		SX7->( MsUnlock() )
	endif
	
	if SX7->( DbSeek("JBK_CODCUR"+"002") ) .AND. Alltrim(SX7->X7_REGRA)+" "+Alltrim(SX7->X7_CDOMIN) # 'Posicione("JAR",1,xFilial("JAR")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI,"JAR_ANOLET") JBK_ANOLET'
		SX7->( Reclock("SX7",.F.) )
		SX7->X7_REGRA  := 'Posicione("JAR",1,xFilial("JAR")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI,"JAR_ANOLET")'
		SX7->X7_CDOMIN := 'JBK_ANOLET'
		SX7->X7_TIPO   := 'P'
		SX7->X7_SEEK   := 'S'
		SX7->X7_ALIAS  := 'JAH'
		SX7->X7_ORDEM  := 1
		SX7->X7_CHAVE  := 'xFilial("JAH")+M->JBK_CODCUR'
		SX7->X7_PROPRI := 'S'
		SX7->( MsUnlock() )
	endif
	
	if SX7->( DbSeek("JBK_CODCUR"+"003") ) .AND. Alltrim(SX7->X7_REGRA)+" "+Alltrim(SX7->X7_CDOMIN) # 'JAH->JAH_TURNO JBK_TURNO'
		SX7->( Reclock("SX7",.F.) )
		SX7->X7_REGRA  := 'JAH->JAH_TURNO'
		SX7->X7_CDOMIN := 'JBK_TURNO'
		SX7->X7_TIPO   := 'P'
		SX7->X7_SEEK   := 'S'
		SX7->X7_ALIAS  := 'JAH'
		SX7->X7_ORDEM  := 1
		SX7->X7_CHAVE  := 'xFilial("JAH")+M->JBK_CODCUR'
		SX7->X7_PROPRI := 'S'
		SX7->( MsUnlock() )
	endif
	
	if SX7->( DbSeek("JBK_CODCUR"+"004") ) .AND. Alltrim(SX7->X7_REGRA)+" "+Alltrim(SX7->X7_CDOMIN) # 'Tabela("F5",M->JBK_TURNO) JBK_DTURNO'
		SX7->( Reclock("SX7",.F.) )
		SX7->X7_REGRA  := 'Tabela("F5",M->JBK_TURNO)'
		SX7->X7_CDOMIN := 'JBK_DTURNO'
		SX7->X7_TIPO   := 'P'
		SX7->X7_SEEK   := 'N'
		SX7->X7_ALIAS  := '   '
		SX7->X7_ORDEM  := 0
		SX7->X7_CHAVE  := ''
		SX7->X7_PROPRI := 'S'
		SX7->( MsUnlock() )
	endif
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gatilho JBL_CODHOR³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if SX3->( dbSeek( "JBL_CODHOR" ) ) .and. SX3->X3_VALID <> 'ExistCPO("JBD",M->JBL_CODHOR,2) .and. AC180AltG() .and. AC180VldHr()'
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'ExistCPO("JBD",M->JBL_CODHOR,2) .and. AC180AltG() .and. AC180VldHr()'
	SX3->(MsUnlock())
endif

if SX3->( dbSeek( "JD2_CODHOR" ) ) .and. SX3->X3_VALID <> 'ExistCPO("JBD",M->JD2_CODHOR,2) .and. AC180VldHr()'
	RecLock("SX3",.F.)
	SX3->X3_VALID := 'ExistCPO("JBD",M->JD2_CODHOR,2) .and. AC180VldHr()'
	SX3->(MsUnlock())
endif

if (SX7->( dbSeek("JBL_CODHOR"+"001") ) .and. SX7->X7_CHAVE <> 'xFilial("JBD")+M->JBL_CODHOR') .or. Alltrim( SX7->X7_CONDIC ) <> "AC180VldCP()"
	Reclock("SX7", SX7->( !Found() ) )
	SX7->X7_CAMPO   	:= "JBL_CODHOR"
	SX7->X7_SEQUENC 	:= "001"
	SX7->X7_REGRA   	:= "JBD->JBD_HORA1"
	SX7->X7_CDOMIN  	:= "JBL_HORA1"
	SX7->X7_TIPO    	:= "P"
	SX7->X7_SEEK 		:= "S"
	SX7->X7_ALIAS 		:= "JBD"
	SX7->X7_ORDEM 		:= 1
	SX7->X7_CHAVE 		:= 'xFilial("JBD")+M->JBL_CODHOR'
	SX7->X7_CONDIC 		:= "AC180VldCP()"
	SX7->X7_PROPRI 		:= "S"
	SX7->( MsUnlock() )
endif

if SX7->(!dbSeek("JAW_HABILI"+"001") )
	RecLock("SX7", SX7->( !Found() ) )
	SX7->X7_CAMPO   	:= "JAW_HABILI"
	SX7->X7_SEQUENC 	:= "001"
	SX7->X7_REGRA   	:= "JDK->JDK_DESC"
	SX7->X7_CDOMIN  	:= "JAW_HABIL"
	SX7->X7_TIPO    	:= "P"
	SX7->X7_SEEK 		:= "S"
	SX7->X7_ALIAS 		:= "JDK"
	SX7->X7_ORDEM 		:= 1
	SX7->X7_CHAVE 		:= 'xFilial("JBD")+M->JDK_CODIGO'
	SX7->X7_PROPRI 		:= "S"
	SX7->( MsUnlock() )
endif

//altera gatilho JBL_CODDIS para buscar a carga horaria da disciplina no curso vigente
if SX7->(dbSeek("JBL_CODDIS"+"009") ) .and. Alltrim(SX7->X7_REGRA) != "JAS->JAS_CARGA"
	Reclock("SX7",.f.)
	SX7->X7_REGRA   	:= "JAS->JAS_CARGA"	
	SX7->X7_ALIAS   	:= "JAS"		
	SX7->X7_ORDEM   	:= 2
	SX7->X7_CHAVE		:= 'xFilial("JAS")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBL_CODDIS'                                            	
	SX7->( MsUnlock() )	
EndIf	


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gatilho JD2_CODTIT³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if SX3->( dbSeek("JD2_CODTIT") ) .and. SX3->X3_RELACAO <> 'AC180Inic("JD2_CODTIT")'
	Reclock("SX3",.F.)
	SX3->X3_RELACAO := 'AC180Inic("JD2_CODTIT")'
	SX3->( msUnlock() )
endif 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Consulta padrao no campo habilitacao do Pergunte Inicial    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX1->( dbSetOrder(1) )

nTam:=Len(SX1->X1_GRUPO)

if SX1->( dbSeek(Padr("ACA180",nTam)+"03")) .and. SX1->X1_F3<>"JDK"
	RecLock("SX1",.F.)
	SX1->X1_F3 := "JDK"
	SX1->( MsUnlock() )
endif

// deleta o retorno da descricao da consulta padrao JDK

SXB->( dbSetOrder(1) )
if SXB->( dbSeek("JDK   502") ) .and. alltrim(SXB->XB_CONTEM) == "JDK->JDK_DESC"
	RecLock("SXB",.F.)
	SXB->(dbDelete())
	SXB->(msUnlock())
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Modifica X2_UNICO da tabela JD2							   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cChave := ""
// Verifica e atualiza se necessario os indices JBE_UNQ e JC7_UNQ
SX2->( dbSetOrder(1) )
if SX2->( dbSeek("JD2") )
	if JD2->( FieldPos("JD2_AULA") > 0 ) .and. Alltrim(SX2->X2_UNICO) <> 'JD2_FILIAL+JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_DIASEM+JD2_ITEM+JD2_DATA+JD2_AULA'
		cChave := 'JD2_FILIAL+JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_DIASEM+JD2_ITEM+JD2_DATA+JD2_AULA'
	elseif JD2->( FieldPos("JD2_AULA") == 0 ) .and. Alltrim(SX2->X2_UNICO) <> 'JD2_FILIAL+JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_DIASEM+JD2_ITEM+JD2_DATA'
		cChave := 'JD2_FILIAL+JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_DIASEM+JD2_ITEM+JD2_DATA'
	endif
	
	if !Empty( cChave )
 		Reclock("SX2",.F.)
		SX2->X2_UNICO := cChave
		SX2->( msUnlock() )

		if Select( "JD2" ) > 0
			JD2->( dbCloseArea() )
		endif
		
		if ChkFile("JD2",.T.)
			JD2->( dbCloseArea() )
			
			// Recria indice no Banco de dados com a nova chave
			cQuery := "DROP INDEX "+RetSqlName("JD2")+"."+RetSQLName("JD2")+"_UNQ "
			TcSqlExec( cQuery )
			cChave := StrTran(cChave,"+",",")+",R_E_C_D_E_L_"
			cQuery := "CREATE UNIQUE INDEX "+RetSQLName("JD2")+"_UNQ ON "+RetSQLName("JD2")+" ("+cChave+")" // Recria - indice
			TcSqlExec( cQuery )
		endif
		
		dbSelectArea("JD2")
	endif
endif

SIX->( dbSetOrder(1) )
cChave := ""
if SIX->( dbSeek("JD21") )
	if JD2->( FieldPos("JD2_AULA") > 0 ) .and. Alltrim( SIX->CHAVE ) <> "JD2_FILIAL+JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_DIASEM+JD2_ITEM+DTOS(JD2_DATA)+JD2_AULA"
		cChave := "JD2_FILIAL+JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_DIASEM+JD2_ITEM+DTOS(JD2_DATA)+JD2_AULA"
	elseif JD2->( FieldPos("JD2_AULA") == 0 ) .and. Alltrim( SIX->CHAVE ) <> "JD2_FILIAL+JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_DIASEM+JD2_ITEM+DTOS(JD2_DATA)"
		cChave := "JD2_FILIAL+JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_DIASEM+JD2_ITEM+DTOS(JD2_DATA)"
	endif
	
	if !Empty( cChave )
		Reclock("SIX",.F.)
		SIX->CHAVE := cChave
		SIX->( msUnlock() )

		if Select( "JD2" ) > 0
			JD2->( dbCloseArea() )
		endif

		TcSqlExec( "DROP INDEX "+RetSqlName("JD2")+"."+RetSQLName("JD2")+"1" )
		dbSelectArea("JD2")
	endif
endif

cChave := ""
if SIX->( dbSeek("JD23") )
	if JD2->( FieldPos("JD2_AULA") > 0 ) .and. Alltrim( SIX->CHAVE ) <> "JD2_FILIAL+JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_DIASEM+JD2_AULA"
		cChave := "JD2_FILIAL+JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_DIASEM+JD2_AULA"
	elseif JD2->( FieldPos("JD2_AULA") == 0 ) .and. Alltrim( SIX->CHAVE ) <> "JD2_FILIAL+JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_DIASEM"
		cChave := "JD2_FILIAL+JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_DIASEM"
	endif
	
	if !Empty( cChave )
		Reclock("SIX",.F.)
		SIX->CHAVE := cChave
		SIX->( msUnlock() )

		if Select( "JD2" ) > 0
			JD2->( dbCloseArea() )
		endif

		TcSqlExec( "DROP INDEX "+RetSqlName("JD2")+"."+RetSQLName("JD2")+"3" )
		dbSelectArea("JD2")
	endif
endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC180DtEspºAutor  ³Rafael e Ivan       º Data ³ 01/Out/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Apaga os registros de datas especificas da aCols           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Grade de Aulas                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AC180DtEsp( cDiaSem, oGetD )

Local nLin := 1

TRB->( dbSetOrder(3) )
for nLin :=  1 to len(aCols)
	If TRB->( dbSeek( M->(JBK_CODCUR+JBK_PERLET+JBK_TURMA)+cDiaSem+aColsAnt[nNAnt][GDFieldPos("JBL_ITEM",aHeaderAnt)]+dtos(GDFieldGet("JD2_DATA",nLin))))
		aCols[nLin, Len(aHeader)+1] := TRB->EXCLUIR == "1"
	endif
next nLin

oGetD:Refresh()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC180vldCPºAutor  ³Rodrigo Fazan       º Data ³ 03/08/0504  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ X7 condicao para o gatilho do campo JBL                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Grade de Aulas                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC180VldCP()
Return JBD->JBd_CODIGO <> M->JBL_CODHOR .or. Alltrim( GDFieldGet("JBL_HORA1") ) == ":" .or. Empty(GDFieldGet("JBL_HORA1"))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC180VldHrºAutor  ³Rodrigo Fazan       º Data ³ 03/08/0504  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida horario  						                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Grade de Aulas                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC180VldHr(aColsDias)
Local nCount := 0  // contador para o for
Local aArea := JBC->( GetArea() )
Local lRet  := .T.

if nOpc <> 2
if cTipGrd == "1" 
	if ReadVar() == "M->JBL_CODHOR" 
		lRet := Empty(M->JBK_TURNO) .Or. Posicione("JBC", 1, xFilial("JBC")+M->JBL_CODHOR, "JBC_TURNO") == M->JBK_TURNO
	else
		lRet := Empty(M->JBK_TURNO) .Or. Posicione("JBC", 1, xFilial("JBC")+GdFieldGet("JBL_CODHOR"), "JBC_TURNO") == M->JBK_TURNO
	endif
else
	if ReadVar() == "M->JD2_CODHOR" .AND. ! EMPTY(JD2->JD2_CODHOR)
		lRet := Empty(M->JBK_TURNO) .Or. Posicione("JBC", 1, xFilial("JBC")+M->JD2_CODHOR, "JBC_TURNO") == M->JBK_TURNO
	elseif ReadVar() != "M->JD2_CODHOR" .AND. ! EMPTY(JD2->JD2_CODHOR)
		lRet := Empty(M->JBK_TURNO) .Or. Posicione("JBC", 1, xFilial("JBC")+GdFieldGet("JD2_CODHOR"), "JBC_TURNO") == M->JBK_TURNO
	endif
endif

Default aColsDias := {}

if Len(aColsDias)>0  // verifica se a funcao recebeu o acols... ou se foi chamada do valid
	For nCount := 1 to Len(aColsDias)
		if cTipGrd == "2"
			aColsDias[nCount,Len(aColsDias[nCount])] := aColsDias[nCount,Len(aColsDias[nCount])] .or. (Empty(M->JBK_TURNO)) .or. (Posicione("JBC", 1, xFilial("JBC")+GdFieldGet("JD2_CODHOR",nCount), "JBC_TURNO") <> M->JBK_TURNO)
		endif
	Next nCount
	lRet := .T.
else
	if !lRet
		Aviso( STR0041,STR0183, {"Ok"} )
	endif
endif

endif

JBC->( RestArea( aArea ) )

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC180Moda ºAutor  ³Rodrigo Fazan       º Data ³ 26/Set/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida a digitacao do campo JBL_MODALI                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³X3_VALID do campo JBL_MODALI                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC180Moda()
Local lRet := .T.

if M->JBL_MODALI == "01" .and. Posicione("JAE",1,xFilial("JAE")+GDFieldGet("JBL_CODDIS"), "JAE_MODALI") <> "01"
	Aviso( STR0041, STR0185, {"Ok"} ) //"Problema", "Só é permitido alterar a modalidade para disciplinas presenciais."
	lRet := .F.
endif

Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAA180   ºAutor  ³Eduardo de Souza    º Data ³  10/21/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validar cada discip. em todos os folders, quanto aos itens  º±±
±±º          ³1) se pertence ao curso 2) se horar. sao validos para curso º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MP811                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC180VldDs(aDados,cCodCur, cPerLet, cHabili)
Local nCont	:= 0
Local nCont2:= 0
Local lRet	:=.T.   
Local lCurPool	 := Posicione("JAH", 1, xFilial("JAH")+M->JBK_CODCUR, "JAH_TIPO") == "006" // verifica se o curso é do tipo pool para alterar a validacao
Local nPosDisc   := Ascan(aHeader, {|x| AllTrim(x[2]) == "JBL_CODDIS"}) 

JAH->(DbSeek(xFilial("JAH")+cCodCur))
JAS->(dbSetOrder(2))
JBD->(dbSetOrder(1))
For nCont =1 to Len(aDados) //Contador para varrer todos os folders
    For nCont2 = 1 to Len(aDados[nCont]) //Dentro de cada folder, varre todas as linhas
    	If Substr(aDados[nCont][nCont2][nPosDisc],1,1) <> ' ' //Verifica se o item foi ou nao preenchido
			IF JAS->(DbSeek(xFilial("JAS")+cCodCur+cPerLet+cHabili+AllTrim(aDados[nCont][nCont2][nPosDisc])))==.F. //Valida disciplina
				lRet:=.F.

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se a disciplina é equivalente.                                                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				JC8->(dbSetOrder(1))
				JC8->(dbSeek(xFilial("JC8") + AllTrim(aDados[nCont][nCont2][nPosDisc])))
			
				While JC8->(!Eof())
					If JAS->(dbSeek( xFilial("JAS") + cCodCur + cPerLet + cHabili + JC8->JC8_DISC2 ) )
						lRet := .T.
						Exit
					EndIf
					JC8->(dbSkip())
				EndDo
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se a disciplina é equivalente.                                                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				JC8->(dbSetOrder(2))
				JC8->(dbSeek(xFilial("JC8") + AllTrim(aDados[nCont][nCont2][nPosDisc])))
			
				While JC8->(!Eof())
					If JAS->(dbSeek( xFilial("JAS") + cCodCur + cPerLet + cHabili + JC8->JC8_DISC1 ) )
						lRet := .T.
						Exit
					EndIf
					JC8->(dbSkip())
				EndDo
			EndIf
			
			If !lRet
				// caso o curso nao seja pool a disciplina podera ser incluida na grade. mesmo quando esta nao faca parte da grade curricular do curso
				if !lCurPool .And. !Empty(JAH->JAH_TURNO) .And. !(aDados[nCont][nCont2][len(aHeader)+1])
				        Aviso( STR0041, STR0126, {"Ok"}) // Problema ### Disciplina não pertence a grade curricular do curso selecionado.
					    Return lRet
				else
					lRet := .T.  
    			endif
			EndIf					

			//If JBD->(!DbSeek(Filial+JAH->JAH_TURNO+aDados[nCont][nCont2][1])) //Valida horario do curso
			If !AC180VldHr(aDados[nCont])
				lRet:=.F.
				Return lRet
			EndIf
		Endif
	Next nCont2	
Next nCont

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC180ALTR ºAutor  ³Eduardo de Souza    º Data ³ 13/Dez/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna se existe alunos cadastrados para disciplinas, cur- º±±
±±º          ³sos e professores especificos                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MP811 - Portal WEB                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC180ALTR( cCodCur , cPerLet , cTurma , cCodDis , cProf )
Local lRet		:= .F. 						//Variavel de retorno
Local cQuery    := ""						//String de consulta

cQuery:= "SELECT COUNT(JC7_NUMRA) TOTAL "
cQuery+= "FROM  "
cQuery+= " "+RETSQLNAME("JC7")
cQuery+= " WHERE (JC7_CODCUR = '"+cCodCur+"' "
cQuery+= "  AND  JC7_PERLET  = '"+cPerLet+"'  "
cQuery+= "  AND  JC7_TURMA   = '"+cTurma +"'  "
cQuery+= "  AND  JC7_DISCIP  = '"+cCodDis+"') " 

cQuery+= "   OR  (JC7_OUTCUR = '"+cCodCur+"'  "
cQuery+= "  AND  JC7_OUTPER  = '"+cPerLet+"'  "
cQuery+= "  AND  JC7_OUTTUR  = '"+cTurma +"'  "
cQuery+= "  AND  JC7_DISCIP  = '"+cCodDis+"') "

cQuery+= "  AND (JC7_CODPRF = '"+cProf  +"' "
cQuery+= "  OR   JC7_CODPR2 = '"+cProf  +"' "
cQuery+= "  OR   JC7_CODPR3 = '"+cProf  +"' "
cQuery+= "  OR   JC7_CODPR4 = '"+cProf  +"' "
cQuery+= "  OR   JC7_CODPR5 = '"+cProf  +"' "
cQuery+= "  OR   JC7_CODPR6 = '"+cProf  +"' "
cQuery+= "  OR   JC7_CODPR7 = '"+cProf  +"' "
cQuery+= "  OR   JC7_CODPR8 = '"+cProf  +"')"
cQuery+= "  AND  D_E_L_E_T_ <> '*' "

OPEN QUERY cQuery ALIAS "WEBTOTALU"  

dbSelectArea("WEBTOTALU")

If WEBTOTALU->TOTAL > 0 //Existe alunos cadastrados
	lRet := .T.
Endif

CLOSE QUERY "WEBTOTALU"

Return lRet

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³AC180CONF3³Autor ³ Regiane Rocha Barreira³ Data ³ 17/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Cria consulta padrao do SXB - J99							 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³AC180CONF3()     	                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ACAA180													 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC180CONF3()

Local lFoundMV := .F.
Local cQuery
Local aItens := {}
Local oDlgF3
Local oListF3
Local cListF3
Local nOpc		:= 0
Local c180F3 := ""
Local cSavAlias := Alias()
Local aAreaJAR  := JAR->(GetArea())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe o parametro que permite usar uma disciplina na grade de aulas que não pertença ao ³
//³curso vigente.                                                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX6->(dbSetOrder(1))
SX6->(dbSeek(xFilial("SX6") + "MV_ACDISGR"))

lFoundMV := (SX6->(Found()))

If lFoundMV .And. GetMv("MV_ACDISGR", .F.) == "1"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Processamento para montar arquivo de trabalho.                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " SELECT JAS.JAS_CODDIS CODDIS , '1' AS EQUIV, '' AS DATA1, '' AS DATA2"
	cQuery += " FROM  " + RetSQLName("JAS") + " JAS "
	cQuery += " WHERE JAS.JAS_FILIAL = '" + xFilial("JAS") + "' "
	cQuery += " AND JAS.JAS_CODCUR = '" + M->JBK_CODCUR + "' "
	cQuery += " AND JAS.JAS_PERLET = '" + M->JBK_PERLET + "' "
	cQuery += " AND JAS.JAS_HABILI = '" + M->JBK_HABILI + "' "
	cQuery += " AND JAS.D_E_L_E_T_ <> '*' "
	
	cQuery += " UNION "
	
	cQuery += " SELECT JC8.JC8_DISC1 CODDIS, '2' AS EQUIV, JC8.JC8_DATA1 AS DATA1, JC8.JC8_DATA2 AS DATA2 "
	cQuery += " FROM  " + RetSQLName("JAS") + " JAS, " + RetSQLName("JAH") + " JAH, " + RetSQLName("JC8") + " JC8 "
	cQuery += " WHERE JAS.JAS_FILIAL = '" + xFilial("JAS") + "' "
	cQuery += " AND JAS.JAS_CODCUR = '" + M->JBK_CODCUR + "' "
	cQuery += " AND JAS.JAS_PERLET = '" + M->JBK_PERLET + "' "
	cQuery += " AND JAS.JAS_HABILI = '" + M->JBK_HABILI + "' "
	cQuery += " AND JAS.D_E_L_E_T_ <> '*' "
	cQuery += " AND JAH.JAH_FILIAL = '" + xFilial("JAH") + "' "
	cQuery += " AND JAH.JAH_CODIGO = JAS.JAS_CODCUR "
	cQuery += " AND JAH.D_E_L_E_T_ <> '*' "
	cQuery += " AND JC8.JC8_FILIAL = '" + xFilial("JC8") + "' "
	cQuery += " AND JC8.JC8_CURSO  = JAH.JAH_CURSO "
	cQuery += " AND JC8.JC8_VERSAO = JAH.JAH_VERSAO "
	cQuery += " AND JC8.D_E_L_E_T_ <> '*' "
	cQuery += " AND JC8.JC8_DISC2 = JAS.JAS_CODDIS "
	
	cQuery += " UNION "
	
	cQuery += " SELECT JC8.JC8_DISC2 CODDIS, '2' AS EQUIV, JC8.JC8_DATA1 AS DATA1, JC8.JC8_DATA2 AS DATA2 "
	cQuery += " FROM  " + RetSQLName("JAS") + " JAS, " + RetSQLName("JAH") + " JAH, " + RetSQLName("JC8") + " JC8 "
	cQuery += " WHERE JAS.JAS_FILIAL = '" + xFilial("JAS") + "' "
	cQuery += " AND JAS.JAS_CODCUR = '" + M->JBK_CODCUR + "' "
	cQuery += " AND JAS.JAS_PERLET = '" + M->JBK_PERLET + "' "
	cQuery += " AND JAS.JAS_HABILI = '" + M->JBK_HABILI + "' "
	cQuery += " AND JAS.D_E_L_E_T_ <> '*' "
	cQuery += " AND JAH.JAH_FILIAL = '" + xFilial("JAH") + "' "
	cQuery += " AND JAH.JAH_CODIGO = JAS.JAS_CODCUR "
	cQuery += " AND JAH.D_E_L_E_T_ <> '*' "
	cQuery += " AND JC8.JC8_FILIAL = '" + xFilial("JC8") + "' "
	cQuery += " AND JC8.JC8_CURSO  = JAH.JAH_CURSO "
	cQuery += " AND JC8.JC8_VERSAO = JAH.JAH_VERSAO "
	cQuery += " AND JC8.D_E_L_E_T_ <> '*' "
	cQuery += " AND JC8.JC8_DISC1 = JAS.JAS_CODDIS"

	cQuery += " UNION "
	
	cQuery += " SELECT JC8.JC8_DISC1 CODDIS, '2' AS EQUIV, JC8.JC8_DATA1 AS DATA1, JC8.JC8_DATA2 AS DATA2 "
	cQuery += " FROM  " + RetSQLName("JAS") + " JAS, " + RetSQLName("JC8") + " JC8 "
	cQuery += " WHERE JAS.JAS_FILIAL = '" + xFilial("JAS") + "' "
	cQuery += " AND JAS.JAS_CODCUR = '" + M->JBK_CODCUR + "' "
	cQuery += " AND JAS.JAS_PERLET = '" + M->JBK_PERLET + "' "
	cQuery += " AND JAS.JAS_HABILI = '" + M->JBK_HABILI + "' "
	cQuery += " AND JAS.D_E_L_E_T_ <> '*' "
	cQuery += " AND JC8.JC8_FILIAL = '" + xFilial("JC8") + "' "
	cQuery += " AND JC8.JC8_CURSO  = '' "
	cQuery += " AND JC8.JC8_VERSAO = '' "
	cQuery += " AND JC8.D_E_L_E_T_ <> '*' "
	cQuery += " AND JC8.JC8_DISC2 = JAS.JAS_CODDIS"
	
	cQuery += " UNION "
	
	cQuery += " SELECT JC8.JC8_DISC2 CODDIS, '2' AS EQUIV, JC8.JC8_DATA1 AS DATA1, JC8.JC8_DATA2 AS DATA2 "
	cQuery += " FROM  " + RetSQLName("JAS") + " JAS, " + RetSQLName("JC8") + " JC8 "
	cQuery += " WHERE JAS.JAS_FILIAL = '" + xFilial("JAS") + "' "
	cQuery += " AND JAS.JAS_CODCUR = '" + M->JBK_CODCUR + "' "
	cQuery += " AND JAS.JAS_PERLET = '" + M->JBK_PERLET + "' "
	cQuery += " AND JAS.JAS_HABILI = '" + M->JBK_HABILI + "' "
	cQuery += " AND JAS.D_E_L_E_T_ <> '*' "
	cQuery += " AND JC8.JC8_FILIAL = '" + xFilial("JC8") + "' "
	cQuery += " AND JC8.JC8_CURSO  = '' "
	cQuery += " AND JC8.JC8_VERSAO = '' "
	cQuery += " AND JC8.D_E_L_E_T_ <> '*' "
	cQuery += " AND JC8.JC8_DISC1 = JAS.JAS_CODDIS"

	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "QRYF3", .T., .T. )

	cQuery := "SELECT MIN(JAR.JAR_DATA1) AS DATA1, MAX(JAR.JAR_DATA2) AS DATA2"
	cQuery += " FROM " + RetSqlName("JAR") + " JAR "
	cQuery += " WHERE JAR.JAR_FILIAL = '" + xFilial("JAR") + "' "
	cQuery += "   AND JAR.D_E_L_E_T_ = '' "
	cQuery += "   AND JAR.JAR_CODCUR = '" + M->JBK_CODCUR + "' "
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "QRYTMP", .T., .T. )

 	QRYTMP->(dbGoTop())
	DbSelectArea("QRYF3")
	dbGotop()

	While QRYF3->(!Eof())
		If QRYF3->EQUIV == "2"//Equivalente
			If QRYTMP->DATA1 <= QRYF3->DATA1 .AND. QRYTMP->DATA1 <= QRYF3->DATA2 .AND.;
			   QRYTMP->DATA2 >= QRYF3->DATA1 .AND. QRYTMP->DATA2 >= QRYF3->DATA2
				Aadd(aItens,{QRYF3->CODDIS})	
			Endif
		Else //nao equivalente
			Aadd(aItens,{QRYF3->CODDIS})
		Endif
			
		QRYF3->(dbSkip())
	EndDo
	QRYTMP->(dbCloseArea())
	QRYF3->(dbCloseArea())

	aSort( aItens,,,{|x,y| x[1] < y[1]} )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a janela para exibicao das disciplinas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE MSDIALOG oDlgF3 TITLE STR0186 FROM 00,00 TO 300,700 PIXEL	////"Consulta de Disciplinas"

	@ 15,05 LISTBOX oListF3 VAR cListF3 FIELDS HEADER STR0030, STR0050 SIZE 340,100 NOSCROLL OF oDlgF3 PIXEL	//"Disciplina"###"Descrição"###"Horas Previstas"###"Horas Alocadas"
	
	oListF3:aColSizes := { 20, 60 }
	oListF3:SetArray(aItens)
	oListF3:bLine := { || {aItens[oListF3:nAt,1],;   // Disciplina
							Alltrim( Posicione("JAE",1,xFilial("JAE")+aItens[oListF3:nAt, 1],"JAE_DESC") ) } }	// Descrição
	
	oListF3:blDblClick 	:= { || c180F3 := aItens[oListF3:nAt, 1],nOpc := 1, oDlgF3:End()}
	oListF3:cToolTip	:= STR0187	//"Duplo click para retornar o código da disciplina"

	DEFINE SBUTTON FROM 120, 20 TYPE 1 ACTION (nOpc:=1,c180F3 := aItens[oListF3:nAt, 1],oDlgF3:End()) ENABLE OF oDlgF3
	DEFINE SBUTTON FROM 120, 50 TYPE 2 ACTION (nOpc:=0,oDlgF3:End()) ENABLE OF oDlgF3
	
	ACTIVATE MSDIALOG oDlgF3 CENTERED 
	
	DbSelectArea(cSavAlias)
	
	If nOpc == 1
		__180F3 := c180F3
	EndIf
Else
	ConPad1(,,,"J33",,,.F.)
EndIf
JAR->(RestArea(aAreaJAR))
Return .T.


/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³AC180RETF3³Autor ³ Regiane Rocha Barreira³ Data ³ 30/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Somente retorno da consulta padrao do SXB - J99			 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³AC180RETF3()      	                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ACAA180													 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC180RETF3()
Return __180F3

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SetOutCur ºAutor  ³Rafael Rodrigues    º Data ³ 26/Jan/2006 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza o status das turmas que compartilham da turma      º±±
±±º          ³atual                                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SetOutCur( cCodCur, cPerLet, cHabili, cTurma, cAtivo, lExclui )
Local cQuery

Default cAtivo	:= ""
Default lExclui	:= .F.

if !lOutCur
	Return
endif

cQuery := "select JBO_CODCUR, JBO_PERLET, JBO_HABILI, JBO_TURMA "
cQuery += "  from "+RetSQLName("JBO")+" JBO "
cQuery += " where JBO_FILIAL = '"+xFilial("JBO")+"' and D_E_L_E_T_ = ' ' "
cQuery += "   and JBO_OUTCUR = '"+cCodCur+"' "
cQuery += "   and JBO_OUTPER = '"+cPerLet+"' "
cQuery += "   and JBO_OUTHAB = '"+cHabili+"' "
cQuery += "   and JBO_OUTTUR = '"+cTurma+"' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "OUTCUR", .F., .F. )

JBK->( dbSetOrder(1) )
while OUTCUR->( !eof() )
	if JBK->( !dbSeek( xFilial("JBK")+OUTCUR->( JBO_CODCUR+JBO_PERLET+JBO_HABILI+JBO_TURMA ) ) )
		if !lExclui
			RecLock("JBK",.T.)
			JBK->JBK_FILIAL	:= xFilial("JBK")
			JBK->JBK_CODCUR	:= OUTCUR->JBO_CODCUR
			JBK->JBK_PERLET	:= OUTCUR->JBO_PERLET
			JBK->JBK_HABILI	:= OUTCUR->JBO_HABILI
			JBK->JBK_TURMA	:= OUTCUR->JBO_TURMA
			JBK->JBK_ATIVO	:= cAtivo
			JBK->( msUnlock() )
		endif
	else
		RecLock("JBK",.F.)
		if lExclui
			JBK->( dbDelete() )
		else
			JBK->JBK_ATIVO	:= cAtivo
		endif
		JBK->( msUnlock() )
	endif

	OUTCUR->( dbSkip() )
end

OUTCUR->( dbCloseArea() )
dbSelectArea("JBK")

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAA180   ºAutor  ³Microsiga           º Data ³  02/16/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function DefAulas( i, nPosC )
Local cModali

JBL->( dbSetOrder(1) )
JBL->( dbSeek( xFilial("JBL")+JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA+aGrdC[nPosC,2] ) )
while JBL->( !eof() .and. JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_CODDIS == xFilial("JBL")+JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA+aGrdC[nPosC,2] )
	if AC180Seek( 2, { JBL->JBL_DIASEM, JBL->JBL_ITEM, aGrdA[i,1], JBL->JBL_CODDIS, if(lSubTurma, JBL->JBL_SUBTUR, Space(4)) } ) == 0
		cModali	:= if( JBL->( FieldPos("JBL_MODALI") ) > 0, JBL->JBL_MODALI, Space(2) )
		
		aAdd( aGrdB, array( 19 ) )
		aGrdB[len(aGrdB), 1] := aGrdA[i,1]
		aGrdB[len(aGrdB), 2] := If( aGrdA[i,2] == 'S', AC180GiMe( aGrdA[i,1], M->JBK_CODCUR, M->JBK_PERLET, M->JBK_HABILI, M->JBK_TURMA, JBL->JBL_CODDIS, aGrdC[nPosC,4], "JC7_CODCUR", .T. ), M->JBK_CODCUR )
		aGrdB[len(aGrdB), 3] := If( aGrdA[i,2] == 'S', AC180GiMe( aGrdA[i,1], M->JBK_CODCUR, M->JBK_PERLET, M->JBK_HABILI, M->JBK_TURMA, JBL->JBL_CODDIS, aGrdC[nPosC,4], "JC7_PERLET", .T. ), M->JBK_PERLET )
		aGrdB[len(aGrdB), 4] := If( aGrdA[i,2] == 'S', AC180GiMe( aGrdA[i,1], M->JBK_CODCUR, M->JBK_PERLET, M->JBK_HABILI, M->JBK_TURMA, JBL->JBL_CODDIS, aGrdC[nPosC,4], "JC7_HABILI", .T. ), M->JBK_HABILI )
		aGrdB[len(aGrdB), 5] := If( aGrdA[i,2] == 'S', AC180GiMe( aGrdA[i,1], M->JBK_CODCUR, M->JBK_PERLET, M->JBK_HABILI, M->JBK_TURMA, JBL->JBL_CODDIS, aGrdC[nPosC,4], "JC7_TURMA" , .T. ), M->JBK_TURMA  )
		aGrdB[len(aGrdB), 6] := JBL->JBL_CODDIS
		aGrdB[len(aGrdB), 7] := JBL->JBL_CODHOR
		aGrdB[len(aGrdB), 8] := JBL->JBL_HORA1
		aGrdB[len(aGrdB), 9] := JBL->JBL_HORA2
		aGrdB[len(aGrdB),10] := JBL->JBL_DATA1
		aGrdB[len(aGrdB),11] := JBL->JBL_DATA2
		aGrdB[len(aGrdB),12] := Posicione("JAR", 1, xFilial("JAR")+aGrdB[len(aGrdB),2]+aGrdB[len(aGrdB),3]+aGrdB[len(aGrdB),4], "JAR_DATA1")
		aGrdB[len(aGrdB),13] := JAR->JAR_DATA2
		aGrdB[len(aGrdB),14] := JBL->JBL_ITEM
		aGrdB[len(aGrdB),15] := JBL->JBL_DIASEM
		aGrdB[len(aGrdB),16] := "S"						// ALTER
		aGrdB[len(aGrdB),17] := repl( 'z', nTamChave )	// CHAVE
		aGrdB[len(aGrdB),18] := if( aGrdC[nPosC,4]$"789A" .or. aGrdC[nPosC,3] == "006" .or. Posicione("JAE", 1, xFilial("JAE")+JBL->JBL_CODDIS, "JAE_MODALI") <> "01" .or. !(cModali $ "  /01"), "N", "S" )	// CONFL
		aGrdB[len(aGrdB),19] := if( JBL->( FieldPos("JBL_SUBTUR") ) > 0, JBL->JBL_SUBTUR, Space(4) )
	endif
	
	JBL->( dbSkip() )
end

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC180VlPr ºAutor  ³Alberto Deviciente  º Data ³  14/06/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida se professor selecionado pode ser incluido na grade  º±±
±±º          ³de acordo com a situacao da folha e categoria funcional.    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±± Alteração: Verifica se o professor esta cadastrado                      ±±
±±                                                                         ±±																			
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC180VlPr(cMatPrf)

Local lRet     := .F.
Local aAreaJBR := JBR->(GetArea())
Local nPosDisc := 0
Local nPosProf := 0
Local nX	   := 0
Local cCodAnt  := ""   
Local nCount   := 0	

SRA->( dbSetOrder(1) )
SRA->( dbSeek( xFilial("SRA")+cMatPrf ) )
     
if SRA->RA_SITFOLH == " " .or. ( SRA->RA_SITFOLH $ GetMV("MV_ACSITPR") .and. SRA->RA_CATFUNC $ GetMV("MV_ACCATPR") )
    lRet := .T.
else 
	Aviso(STR0008, STR0188, {"Ok"}) //"Aviso"###"Não é permitido selecionar esse professor. Verifique a situação do mesmo."
endif

If SRA->( dbSeek( xFilial("SRA")+cMatPrf ) ) .Or. Empty(cMatPrf)		//Permitir matricula do professor em branco.
	lRet := .T.
Else
	Aviso(STR0008, STR0197, {"Ok"}) //"Aviso"### "Professor não cadastrado"
	lRet := .F.
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existem apontamentos de notas para o professor alterado.	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If FunName() == "ACAA180"
	If lRet .And. nOpc == 4 	//Alteração
		If ReadVar() == "M->JD2_MATPRF" .Or. ReadVar() == "M->JBL_MATPRF"
			
            If ReadVar() == "M->JD2_MATPRF"
				nPosDisc := Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODDIS"})			
				nPosProf := Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_MATPRF"})
				cCodAnt  := GDFieldGet("JD2_MATPRF",N)
			Elseif ReadVar() == "M->JBL_MATPRF" 
				nPosDisc := Ascan(aHeader, {|x| AllTrim(x[2]) == "JBL_CODDIS"})			
				nPosProf := Ascan(aHeader, {|x| AllTrim(x[2]) == "JBL_MATPRF"})
				cCodAnt  := GDFieldGet("JBL_MATPRF",N)
			Endif
			
			if cCodAnt <> cMatPrf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se tem Notas apontadas pelo Professor ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			    If JBR->(dbSeek(xFilial("JBR")+JBK->JBK_CODCUR+JBK->JBK_PERLET+JBK->JBK_HABILI+JBK->JBK_TURMA))
					While JBR->(!Eof()) .And. xFilial("JBK") == JBR->JBR_FILIAL .And.;
											 JBK->JBK_CODCUR == JBR->JBR_CODCUR .And.;
											 JBK->JBK_PERLET == JBR->JBR_PERLET .And.;
											 JBK->JBK_HABILI == JBR->JBR_HABILI .And.;
											 JBK->JBK_TURMA  == JBR->JBR_TURMA
						
						If AllTrim(aCols[N][nPosDisc]) == AllTrim(JBR->JBR_CODDIS) .And. cCodAnt == JBR->JBR_MATPRF
						
							//Percorre o acols para verificar se exite outra data para o mesmo professor,
							//caso contrário não deixará fazer a alteração do código.
							if ReadVar() == "M->JBL_MATPRF" //Grade Semanal
								For nX := 1 To Len(aColsSeg)
									If aColsSeg[nX][nPosProf] == cCodAnt .AND.  AllTrim(JBR->JBR_CODDIS) == AllTrim(aColsSeg[nX][nPosDisc]) .AND. aColsSeg[nX,Len( aHeader ) + 1] == .F.
										nCount++
									EndIf			
								Next nX
								
								For nX := 1 To Len(aColsTer)
									If aColsTer[nX][nPosProf] == cCodAnt .AND. AllTrim(JBR->JBR_CODDIS) == AllTrim(aColsTer[nX][nPosDisc])  .AND. aColsTer[nX,Len( aHeader ) + 1] == .F.
										nCount++
									EndIf			
								Next nX
		
								For nX := 1 To Len(aColsQua)
									If aColsQua[nX][nPosProf] == cCodAnt .AND. AllTrim(JBR->JBR_CODDIS) == AllTrim(aColsQua[nX][nPosDisc])  .AND. aColsQua[nX,Len( aHeader ) + 1] == .F.
										nCount++				
									EndIf			
								Next nX
		
								For nX := 1 To Len(aColsQui)
									If aColsQui[nX][nPosProf] == cCodAnt .AND. AllTrim(JBR->JBR_CODDIS) == AllTrim(aColsQui[nX][nPosDisc])  .AND. aColsQui[nX,Len( aHeader ) + 1] == .F.                                              
										nCount++						
									EndIf			
								Next nX
		
								For nX := 1 To Len(aColsSex)
									If aColsSex[nX][nPosProf] == cCodAnt .AND. AllTrim(JBR->JBR_CODDIS) == AllTrim(aColsSex[nX][nPosDisc])  .AND. aColsSex[nX,Len( aHeader ) + 1] == .F.
										nCount++
									EndIf			
								Next nX
		
								For nX := 1 To Len(aColsSab)
									If aColsSab[nX][nPosProf] == cCodAnt .AND. AllTrim(JBR->JBR_CODDIS) == AllTrim(aColsSab[nX][nPosDisc]) .AND. aColsSab[nX,Len( aHeader ) + 1] == .F.
										nCount++				
									EndIf			
								Next nX
		
								For nX := 1 To Len(aColsDom)
									If  aColsDom[nX][nPosProf] == cCodAnt .AND.AllTrim(JBR->JBR_CODDIS) == AllTrim(aColsDom[nX][nPosDisc]) .AND. aColsDom[nX,Len( aHeader ) + 1] == .F.
										nCount++
									EndIf			
								Next nX
														
							else //Grade Diaria
								
								For nX := 1 To Len(aCols)
									If aCols[nX][nPosProf] == cCodAnt .and.  AllTrim(JBR->JBR_CODDIS) == AllTrim(aCols[nX][nPosDisc]) .and. aCols[nX,Len( aHeader ) + 1] == .F.
										nCount++
									EndIf			
								Next nX
							endif
							
							If nCount <= 1
								Aviso(STR0008,STR0198,{"Ok"})   //"O código não poderá ser alterado, pois existe(m) apontamento(s) de notas deste professor."
								Return .F.
							Endif
							
							JBR->(RestArea(aAreaJBR))
						EndIf						 
					    JBR->(dbSkip())
					EndDo
			    EndIf 
			    
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se tem Faltas apontadas pelo Professor³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			    nCount := 0
			    JCG->(DbSetOrder( 1 ) ) 
			    If JCG->(dbSeek(xFilial("JCG")+JBK->JBK_CODCUR+JBK->JBK_PERLET+JBK->JBK_HABILI+JBK->JBK_TURMA))
					While JCG->(!Eof()) .And. xFilial("JCG") == JCG->JCG_FILIAL .And.;
											 JBK->JBK_CODCUR == JCG->JCG_CODCUR .And.;
											 JBK->JBK_PERLET == JCG->JCG_PERLET .And.;
											 JBK->JBK_HABILI == JCG->JCG_HABILI .And.;
											 JBK->JBK_TURMA  == JCG->JCG_TURMA
			            
						If AllTrim(aCols[N][nPosDisc]) == AllTrim(JCG->JCG_DISCIP) .And. If(lJCGMatprf,cCodAnt == JCG->JCG_MATPRF,.T.)
						
							//Percorre o acols para verificar se exite outra data para o mesmo professor,
							//caso contrário não deixará fazer a alteração do código.  
							if ReadVar() == "M->JBL_MATPRF" //Grade Semanal
								For nX := 1 To Len(aColsSeg)
									If aColsSeg[nX][nPosProf] == cCodAnt .AND.  AllTrim(JCG->JCG_DISCIP) == AllTrim(aColsSeg[nX][nPosDisc]) .AND. aColsSeg[nX,Len( aHeader ) + 1] == .F.
										nCount++
									EndIf			
								Next nX
								
								For nX := 1 To Len(aColsTer)
									If aColsTer[nX][nPosProf] == cCodAnt .AND. AllTrim(JCG->JCG_DISCIP) == AllTrim(aColsTer[nX][nPosDisc])  .AND. aColsTer[nX,Len( aHeader ) + 1] == .F.
										nCount++
									EndIf			
								Next nX
		
								For nX := 1 To Len(aColsQua)
									If aColsQua[nX][nPosProf] == cCodAnt .AND. AllTrim(JCG->JCG_DISCIP) == AllTrim(aColsQua[nX][nPosDisc])  .AND. aColsQua[nX,Len( aHeader ) + 1] == .F.
										nCount++				
									EndIf			
								Next nX
		
								For nX := 1 To Len(aColsQui)
									If aColsQui[nX][nPosProf] == cCodAnt .AND. AllTrim(JCG->JCG_DISCIP) == AllTrim(aColsQui[nX][nPosDisc])  .AND. aColsQui[nX,Len( aHeader ) + 1] == .F.                                              
										nCount++						
									EndIf			
								Next nX
		
								For nX := 1 To Len(aColsSex)
									If aColsSex[nX][nPosProf] == cCodAnt .AND. AllTrim(JCG->JCG_DISCIP) == AllTrim(aColsSex[nX][nPosDisc])  .AND. aColsSex[nX,Len( aHeader ) + 1] == .F.
										nCount++
									EndIf			
								Next nX
		
								For nX := 1 To Len(aColsSab)
									If aColsSab[nX][nPosProf] == cCodAnt .AND. AllTrim(JCG->JCG_DISCIP) == AllTrim(aColsSab[nX][nPosDisc]) .AND. aColsSab[nX,Len( aHeader ) + 1] == .F.
										nCount++				
									EndIf			
								Next nX
		
								For nX := 1 To Len(aColsDom)
									If  aColsDom[nX][nPosProf] == cCodAnt .AND.AllTrim(JCG->JCG_DISCIP) == AllTrim(aColsDom[nX][nPosDisc]) .AND. aColsDom[nX,Len( aHeader ) + 1] == .F.
										nCount++
									EndIf			
								Next nX
							else //Grade Diaria
								For nX := 1 To Len(aCols)
									If  aCols[nX][nPosProf] == cCodAnt .and. AllTrim(JCG->JCG_DISCIP) == AllTrim(aCols[nX][nPosDisc]) .AND. aCols[nX,Len( aHeader ) + 1] == .F.
										nCount++
									EndIf			
								Next nX
							endif
							
							If nCount <= 1 
							   	Aviso(STR0008,STR0201,{"Ok"})   //"O código não poderá ser alterado, pois existe(m) apontamento(s) de Faltas deste professor."
							   	Return .F.
							Endif
							JBR->(RestArea(aAreaJBR))
							
						EndIf						 
					    JCG->(dbSkip())
					EndDo
			    EndIf
		    
		    endif
		    
	    EndIf
	    JBR->(RestArea(aAreaJBR))
	EndIf
EndIf
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC180J33B ºAutor  ³Rodrigo Fazan       º Data ³  12/Jul/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC180J33B()
Local xRet  := .f.
Local aArea := GetArea()
Local cTipo := Posicione("JAH",1 ,xFilial("JAH")+M->JBK_CODCUR, "JAH_TIPO")

if  cTipo <> "006" .And. !Empty(cTipo)
	xRet := ConPad1(,,,"J33",,,.F.)
else
	xRet := ConPad1( ,,,"JAE")
endif

RestArea( aArea )

Return xRet 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ºAC180VlSbTº Autor º Bruno Lopes Malafaia º Data º 14/06/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ºValida se sub turma ja existe na GetDados.				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       º Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AC180VlSbT()

Local nVarre
Local lRet	:= .T.

for nVarre := 1 to Len( aCols )
	if GDFieldGet("JD2_AULA") <> GDFieldGet("JD2_AULA",nVarre)
		if GDFieldGet("JD2_DATA") == GDFieldGet("JD2_DATA",nVarre)
			if GDFieldGet("JD2_CODHOR") == GDFieldGet("JD2_CODHOR",nVarre)
				if GDFieldGet("JD2_HORA1") == GDFieldGet("JD2_HORA1",nVarre) .AND. GDFieldGet("JD2_HORA2") == GDFieldGet("JD2_HORA2",nVarre)
					if GDFieldGet("JD2_CODDIS") == GDFieldGet("JD2_CODDIS",nVarre)
						if &(ReadVar()) == GDFieldGet("JD2_SUBTUR",nVarre)
							Aviso( STR0041, STR0094+GDFieldGet("JD2_AULA",nVarre)+STR0095, {"Ok"}, 2 )	//"Problema"###"Esta aula conflita com a aula "###" desta mesma grade."
							lRet := .F.
						endif
					endif
				endif
			endif
		endif
	endif	
next nVarre
	
Return lRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ºAC180VlExcº Autor º Cristina S. Souza    º Data º 18/04/07  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ºValida se a grade pode ser excluida.	     				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       º ACAA180 e ACAA180a                          				  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function AC180VlExc()
              
Local cQuery := ""
Local nB     := 0

cQuery := "select count(*) QUANT "
cQuery += "  from " + RetSQLName("JC7") + " JC7 "
cQuery += " where JC7_FILIAL = '" + xFilial("JC7") + "' "
cQuery += "   and JC7_CODCUR = '" + JBK->JBK_CODCUR + "' "
cQuery += "   and JC7_PERLET = '" + JBK->JBK_PERLET + "' "
cQuery += "   and JC7_HABILI = '" + JBK->JBK_HABILI + "' "
cQuery += "   and JC7_TURMA  = '" + JBK->JBK_TURMA  + "' "
cQuery += "   and D_E_L_E_T_ <> '*' "
cQuery += " union "
cQuery += "select count(*) QUANT "
cQuery += "  from " + RetSQLName("JC7") + " JC7 "
cQuery += " where JC7_FILIAL = '" + xFilial("JC7") + "' "
cQuery += "   and JC7_OUTCUR = '" + JBK->JBK_CODCUR + "' "
cQuery += "   and JC7_OUTPER = '" + JBK->JBK_PERLET + "' "
cQuery += "   and JC7_OUTHAB = '" + JBK->JBK_HABILI + "' "
cQuery += "   and JC7_OUTTUR = '" + JBK->JBK_TURMA  + "' "
cQuery += "   and D_E_L_E_T_ <> '*' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRYEXC", .F., .F. )
TCSetField( "QRYEXC", "QUANT", "N", 10, 0 )

nB := 0
while QRYEXC->( !eof() )
	nB += QRYEXC->QUANT
	QRYEXC->( dbSkip() )
end

QRYEXC->( dbCloseArea() )
dbSelectArea("JBK")

if nB > 0
	MsgAlert(STR0032)  // "A grade n†o pode ser excluída ou alterada, pois já existe aluno matriculado."
	Return .F.
endif

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac180AtAluºAutor  ³Alberto Deviciente  º Data ³ 18/Abr/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza os dados dos alunos que estao matriculados no      º±±
±±º          ³curso que foi feita a manutencao.                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ac180AtAlu(aNotInsert)
Local aDelBol		:= {}
Local cSituac
Local lSeek
Local aDelDP 		:= {}
Local cQuery 		:= ""
Local nPosA
Local nPosC
Local i    
Local cAtivo	  	:= ""
Local lDispensada 	:= .F.  
Local cCursoPad 	:= posicione("JAH",1,xfilial("JAH")+M->JBK_CODCUR,"JAH_CURSO")
Local cTipGrd1  	:= Iif(JAF->( FieldPos("JAF_TIPGRD") ) > 0,alltrim(posicione("JAF",1,xfilial("JAF")+cCursoPad,"JAF_TIPGRD")),'1')
Local cMatprf       := ""
Local nPosPrf       := 0
Local lExistDel     := .f. 
Local cChavejc7     := ""
Local nAtt          := 0
Local lDelDiscip 	:= .T.
Local cNumra        := ""
Local nDatajd2      := 0
Local nProfess      := 0
Local aDisp         := {} 
Local nDiscipjd2    := 0
Local aAulasAlt     := {}
Local cProfAnt      := "" 
Local lAluDp 		:= .F.
Local lSeq			:= JC7->(FieldPos('JC7_SEQ')) > 0
Local cSeq			:= ""
Local nRec			:= 0
Local cConcat		:= ""
                    
default aNotInsert  := {} //Disciplinas que não devem sofrer alterações na Jc7 pois já existe apontamento de Notas e Faltas

IncProc( STR0093 )	//"Atualizando grades dos alunos..."

JBL->( dbSetOrder(3) )		// JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_DIASEM+JBL_ITEM
JC7->( dbSetOrder(12) )    // JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DIASEM++JC7_HORA1+JC7_HORA2+JC7_CODLOC+JC7_CODPRE+JC7_ANDAR++JC7_CODSAL+JC7_DISCIP
//Verificando quais Disciplinas realmente devem sofrer alterações na Grade de Aulas dos Alunos
if cTipGrd1 == "2" //Grade Diária
	for i :=1 to len(aCols)
		if (nOpc == 4 .or. nOpc == 5) .and. cTipGrd1 == "2" .and. Ascan( aNotInsert,{|x| x[1]+x[2]+x[3]+x[4]+x[5]+dtos(x[6])+x[7]+x[8] == m->jbk_codcur+m->jbk_perlet+m->jbk_habili+m->jbk_turma+GDFieldGet("JD2_CODDIS",i)+dtos(GDFieldGet("JD2_DATA",i))+GDFieldGet("JD2_MATPRF",i)+GDFieldGet("JD2_AULA",i)} ) > 0
			//Item Aula que possuem apontamento de Faltas e não devem receber alterações 
			aadd( aAulasAlt, { GDFieldGet("JD2_AULA",i) } )
		endif
	next i           
endif

// Elimina os registros com dia e item em branco.
for i := 1 to len( aGrdB )
    if cTipGrd1 == "2"
    	if cNumra != aGrdB[i,1]
    		nAtt 	:= 0
    	endif
    	lDelDiscip 	:= .t.    	
	    lExistDel 	:= .f.
	    if !empty(aGrdB[i,15])
		    if Ascan( aDisp, aGrdB[i,1]+aGrdB[i,6]+aGrdB[i,15]+aGrdB[i,8]+aGrdB[i,9] ) == 0
		    	if aGrdB[i,16] == 'N'
		    		nAtt++	
					lExistDel 	:= aCols[nAtt,len(aCols[nAtt])] //Se a Linha encontra-se Deletada
					aadd( aDisp, aGrdB[i,1]+aGrdB[i,6]+aGrdB[i,15]+aGrdB[i,8]+aGrdB[i,9] )			
				endif
			endif                
		endif
		if !lExistDel
			lDelDiscip := .f.
		endif
		cNumra := aGrdB[i,1]
	endif
	if Empty( aGrdB[i,14] )	.or. lExistDel// ITEM 
		if lExistDel .and. cTipGrd1 == "2"			
			cChavejc7 := aGrdB[i,1]+m->jbk_codcur+m->jbk_perlet+m->jbk_habili+m->jbk_turma+alltrim(Str(Dow(GDFieldGet("JD2_DATA",nAtt))))+GDFieldGet("JD2_HORA1",nAtt)+GDFieldGet("JD2_HORA2",nAtt)+GDFieldGet("JD2_CODLOC",nAtt)+GDFieldGet("JD2_CODPRE",nAtt)+GDFieldGet("JD2_ANDAR",nAtt)+GDFieldGet("JD2_CODSAL",nAtt)+GDFieldGet("JD2_CODDIS",nAtt)			              
			//Nos casos onde exista apontamento de Faltas ou Notas não efetiva a atualização		
			if (nOpc == 4 .or. nOpc == 5) .and. cTipGrd1 == "2" .and. Ascan( aAulasAlt,{|x| x[1] == aGrdB[i,14] } ) > 0
				loop
			endif
		else                                                                   
			cChavejc7 := aGrdB[i,1]+aGrdB[i,17]
		endif
		nPosA := aScan( aGrdA, {|x| x[1] == aGrdB[i,1] } )
		JC7->( dbSeek( xFilial("JC7")+cChavejc7 ) )
		If lSeq
			cSeq := ACSequence(JC7->JC7_NUMRA, JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_TURMA, JC7->JC7_HABILI, .F.)
		EndiF
		while jc7->( !eof() .and. jc7_filial+jc7_numra+jc7_codcur+jc7_perlet+jc7_habili+jc7_turma+jc7_diasem+jc7_hora1+jc7_hora2+jc7_codloc+jc7_codpre+jc7_andar+jc7_codsal+jc7_discip == xFilial("JC7")+cChavejc7 )	// RA e CHAVE
			If JC7->JC7_SITDIS $ "003/011"
               JC7->(DbSkip())
               Loop
   			EndIf 
   			If lSeq .and. JC7->JC7_SEQ <> cSeq
               JC7->(DbSkip())
               Loop
   			EndIf
			if aScan( aDelBol, {|x| x[1]+x[2]+x[3]+x[4]+x[5] == JC7->( JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA )} ) == 0
				JC7->( aAdd( aDelBol, { JC7_NUMRA, JC7_CODCUR, JC7_PERLET, JC7_HABILI, JC7_TURMA, JC7_DISCIP } ) )
			endif
			
			cSituac	:= AC180Situa( aGrdB[i,1], M->JBK_CODCUR, M->JBK_PERLET, M->JBK_HABILI ,M->JBK_TURMA )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se essa disciplina tem relacao com alguma Dependencia do aluno. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JBL->(DBsetOrder(1))
			If !Empty(JC7->JC7_CURORI) .and. JBL->(!DBSeek(xFilial("JBL") + M->JBK_CODCUR + M->JBK_PERLET + M->JBK_HABILI  + M->JBK_TURMA + aGrdB[i,6]))
				If aScan( aDelDP, { |x| x[1] + x[2] + x[3] + x[4] + x[5] + x[6] == JC7->( JC7_NUMRA + JC7_CURORI + JC7_PERORI + JC7_HABORI + JC7_TURORI + JC7_DISORI )  } ) == 0
					aAdd( aDelDP, { JC7->JC7_NUMRA,  JC7->JC7_CURORI, JC7->JC7_PERORI, JC7->JC7_HABORI, JC7->JC7_TURORI, JC7->JC7_DISORI } )
				Endif
			Endif
			if lDelDiscip
				JC7->( RecLock( "JC7", .F. ) )
				JC7->( dbDelete() )
				JC7->( msUnlock() )
			endif
			JC7->( dbskip() )
		end
	elseif aGrdB[i,16] == "S" .or. IIf(cTipGrd1 == "2",AC180DisAl(aGrdB[i,1],aGrdB[i,2],aGrdB[i,3],aGrdB[i,4],aGrdB[i,5],aGrdB[i,6],jbl->jbl_codloc,jbl->jbl_codpre,jbl->jbl_andar,jbl->jbl_codsal,aGrdB[i,15],jbl->jbl_hora1,cTipGrd1), .T.)
		nPosA := aScan( aGrdA, {|x| x[1] == aGrdB[i,1] } )
		//Nos casos onde exista apontamento de Faltas ou Notas não efetiva a atualização		
		if (nOpc == 5) .and. cTipGrd1 == "2" .and. Ascan( aAulasAlt,{|x| x[1] == aGrdB[i,14] } ) > 0
			loop
		endif

		JBE->( dbSetOrder(1) )
		JBL->(DBSetOrder(3))
		if JBL->( dbSeek( xFilial("JBL")+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA+aGrdB[i,15]+aGrdB[i,14] ) )	// DIASEM e ITEM
			nPosC := aScan( aGrdC, {|x| x[1] == aGrdB[i,1] .and. x[2] == aGrdB[i,6] } )	// RA e DISCIPLINA
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica Alocação disponível na tabela JBL, excluindo linha³
			//³indevida gerada na JC7.                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if cTipGrd1 == "2" //Somente na Grade Diária
				A180VlDelT()      
			endif
			
			cSituac	:= AC180Situa( aGrdB[i,1], M->JBK_CODCUR, M->JBK_PERLET, M->JBK_HABILI, M->JBK_TURMA )	// RA
			cAtivo  := AC180Ativo( aGrdB[i,1]  )
						 
			if cTipGrd1 == "1"          
				if lSeq
				    //Define o operador de concatenacao de acordo com o SGDB
				    if "MSSQL" $ Upper(TCGetDB())
				    	cConcat := " + "
				    else
					    cConcat := " || "
				    endif
				    	
				    //Coleta o JC7_MAX
				    cQuery := " SELECT MAX(JC7.JC7_SEQ) SEQ FROM " + retsqlname('JC7') + " JC7 "
				    cQuery += " WHERE JC7.JC7_FILIAL" + cConcat + "JC7.JC7_NUMRA" + cConcat + "JC7.JC7_CODCUR" + cConcat + "JC7.JC7_PERLET" + cConcat 
				    cQuery += " JC7.JC7_HABILI" + cConcat + "JC7.JC7_TURMA" + cConcat + "JC7.JC7_DIASEM" + cConcat + "JC7.JC7_HORA1" + cConcat 
				    cQuery += " JC7.JC7_HORA2" + cConcat + "JC7.JC7_CODLOC" + cConcat + "JC7.JC7_CODPRE" + cConcat + "JC7.JC7_ANDAR" + cConcat 
				    cQuery += " JC7.JC7_CODSAL" + cConcat + "JC7.JC7_DISCIP = '" +  xFilial("JC7")+aGrdB[i,1]+aGrdB[i,17] + "' "
				    cQuery += " AND JC7.D_E_L_E_T_ = ' ' "
				    cQuery := ChangeQuery(cQuery)
				    iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
				    dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)
					cSeq := TCQ->SEQ
					
					//Coleta o R_E_C_N_O_ para posicionar
					cQuery := " SELECT R_E_C_N_O_ REC FROM " + retsqlname('JC7') + " JC7 "
				    cQuery += " WHERE JC7.JC7_FILIAL" + cConcat + "JC7.JC7_NUMRA" + cConcat + "JC7.JC7_CODCUR" + cConcat + "JC7.JC7_PERLET" + cConcat 
				    cQuery += " JC7.JC7_HABILI" + cConcat + "JC7.JC7_TURMA" + cConcat + "JC7.JC7_DIASEM" + cConcat + "JC7.JC7_HORA1" + cConcat 
				    cQuery += " JC7.JC7_HORA2" + cConcat + "JC7.JC7_CODLOC" + cConcat + "JC7.JC7_CODPRE" + cConcat + "JC7.JC7_ANDAR" + cConcat 
				    cQuery += " JC7.JC7_CODSAL" + cConcat + "JC7.JC7_DISCIP = '" + xFilial("JC7")+aGrdB[i,1]+aGrdB[i,17] + "' "
				    cQuery += " AND JC7.JC7_SEQ = '" + cSeq + "'"
				    cQuery += " AND JC7.D_E_L_E_T_ = ' ' "
				    cQuery := ChangeQuery(cQuery)
				    iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
				    dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .T.)					
				    nRec := TCQ->REC
   				    iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)

					//Posiciona na JC7 correta
					if nRec > 0
					    dbSelectArea('JC7')
					    JC7->(dbsetorder(12))
						JC7->(dbGoTo(nRec))	
						lSeek := .T. 
					Else
						lSeek := .F. 						
					endif
				else				
					jc7->( dbsetorder(12) )  
					lSeek	:= jc7->( dbSeek( xFilial("JC7")+aGrdB[i,1]+aGrdB[i,17] ) )	// RA e CHAVE
				endif
			else
				jc7->( dbsetorder(1) )  				
				lSeek   := jc7->( dbseek( xfilial("JC7")+aGrdB[i,1]+aGrdB[i,2]+aGrdB[i,3]+aGrdB[i,4]+aGrdB[i,5]+aGrdB[i,6]+jbl->jbl_codloc+jbl->jbl_codpre+jbl->jbl_andar+jbl->jbl_codsal+aGrdB[i,15]+jbl->jbl_hora1) )
			endif
			lDispensada := .F.
			
			if !lSeek //se for adicionar disciplina na JC7, verifica se esta dispensada para o aluno
				//Verifica se a disciplina estah dispensada para o aluno.
				dbSelectArea("JCO")
				JCO->( dbSetOrder(1) ) //JCO_FILIAL+JCO_NUMRA+JCO_CODCUR+JCO_PERLET+JCO_HABILI+JCO_DISCIP
				lDispensada := JCO->( dbseek(xFilial("JCO")+aGrdB[i,1]+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+aGrdB[i,6]) )
			endif 
			
			nDatajd2   := Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_DATA"})
			nProfess   := Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_MATPRF"})
			nDiscipjd2 := Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_CODDIS"})
			if len(aCols) > 0 .and. cTipGrd1 == "2"
				nPosPrf := Ascan( aCols, {|x| x[nDiscipjd2]+Str(dow(x[nDatajd2]),1) == aGrdB[i,6]+aGrdB[i,15] })
				if empty(jbl->jbl_matprf) .and. nPosPrf > 0 
					cMatprf := aCols[nPosPrf,nProfess]  //Professor
				else
					cMatprf := jbl->jbl_matprf
				endif
			else
				 cMatprf := jbl->jbl_matprf           
			endif
			
			lAluDp :=.F.
			JBE->( DbSetOrder ( 1 ) )
			If JBE->( dbSeek( xFilial("JBE")+aGrdA[nPosA,1]+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA ) )
	    		If JBE->JBE_TIPO $ "25"
	    	    	lAluDp :=.T.
	    		Endif

			Endif
			
			If  ( !Empty(aGrdB[i,2])  .And. !Empty(aGrdB[i,3]) ) .Or. lSeek
				RecLock( "JC7", !lSeek )
				JC7->JC7_FILIAL	:= xFilial("JC7")
				JC7->JC7_NUMRA	:= aGrdB[i,1]
				JC7->JC7_CODCUR	:= aGrdB[i,2] 
				JC7->JC7_PERLET	:= aGrdB[i,3]
				JC7->JC7_HABILI	:= aGrdB[i,4]
				JC7->JC7_TURMA	:= aGrdB[i,5]
				JC7->JC7_DISCIP	:= aGrdB[i,6]
				JC7->JC7_SITDIS	:= if(empty(jc7->jc7_medfim),if(lDispensada, "003", aGrdC[nPosC,3]), iif(!lSeek,aGrdC[nPosC,3],jc7->jc7_sitdis))
				JC7->JC7_SITUAC	:= If( lAluDp .AND. !lSeek, "A",if(empty(jc7->jc7_medfim) .AND. JC7->JC7_SITDIS $ "001/002/003/006/010/011" ,if(lDispensada, "8", Iif( (cAtivo == '1' .or. cAtivo == '2')  .And. cSituac == '1', "1", aGrdC[nPosC,4] )), iif(!lSeek,aGrdC[nPosC,4],jc7->jc7_situac)))
				JC7->JC7_OUTCUR	:= If(aGrdA[nPosA,2] = 'S', M->JBK_CODCUR, aGrdC[nPosC,5])
				JC7->JC7_OUTPER	:= If(aGrdA[nPosA,2] = 'S', M->JBK_PERLET, aGrdC[nPosC,6])
				JC7->JC7_OUTHAB	:= If(aGrdA[nPosA,2] = 'S', M->JBK_HABILI, aGrdC[nPosC,7])
				JC7->JC7_OUTTUR	:= If(aGrdA[nPosA,2] = 'S', M->JBK_TURMA , aGrdC[nPosC,8])
				JC7->JC7_MEDFIM	:= if(lDispensada, JCO->JCO_MEDFIM, aGrdC[nPosC,9])
				JC7->JC7_MEDANT	:= aGrdC[nPosC,10]
				JC7->JC7_MEDCON	:= if(lDispensada, JCO->JCO_MEDCON, aGrdC[nPosC,11])
				JC7->JC7_DISDP	:= aGrdC[nPosC,12]
				JC7->JC7_SITDP	:= aGrdC[nPosC,13]
				JC7->JC7_BOLETO	:= aGrdC[nPosC,14]
				JC7->JC7_DPBAIX	:= aGrdC[nPosC,15]
				JC7->JC7_CURDP	:= aGrdC[nPosC,16]
				JC7->JC7_PERDP	:= aGrdC[nPosC,17]
				JC7->JC7_HABDP	:= aGrdC[nPosC,18]
				JC7->JC7_TURDP	:= aGrdC[nPosC,19]
				JC7->JC7_CURORI	:= aGrdC[nPosC,20]
				JC7->JC7_PERORI	:= aGrdC[nPosC,21]
				JC7->JC7_HABORI	:= aGrdC[nPosC,22]
				JC7->JC7_TURORI	:= aGrdC[nPosC,23]
				JC7->JC7_DISORI	:= aGrdC[nPosC,24]
				JC7->JC7_SITORI	:= aGrdC[nPosC,25]
				JC7->JC7_CODINS	:= aGrdC[nPosC,26]
				JC7->JC7_ANOINS	:= aGrdC[nPosC,27]
				JC7->JC7_DESMCO	:= aGrdC[nPosC,28]
				if JC7->(FieldPos("JC7_SEQ")) > 0
					IF EMPTY(JC7->JC7_SEQ)
						JC7->JC7_SEQ    := ACSequence(JC7->JC7_NUMRA, JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_TURMA, JC7->JC7_HABILI, .F.)
					ENDIF
				endif
				JC7->JC7_DIASEM	:= aGrdB[i,15]
				JC7->JC7_CODHOR	:= JBL->JBL_CODHOR
				JC7->JC7_HORA1	:= JBL->JBL_HORA1
				JC7->JC7_HORA2	:= JBL->JBL_HORA2
				JC7->JC7_CODLOC	:= JBL->JBL_CODLOC
				JC7->JC7_CODPRE	:= JBL->JBL_CODPRE
				JC7->JC7_ANDAR	:= JBL->JBL_ANDAR
				JC7->JC7_CODSAL	:= JBL->JBL_CODSAL
				JC7->JC7_CODPRF	:= cMatprf
				JC7->JC7_CODPR2	:= JBL->JBL_MATPR2
				JC7->JC7_CODPR3	:= JBL->JBL_MATPR3
				JC7->JC7_CODPR4	:= JBL->JBL_MATPR4
				JC7->JC7_CODPR5	:= JBL->JBL_MATPR5
				JC7->JC7_CODPR6	:= JBL->JBL_MATPR6
				JC7->JC7_CODPR7	:= JBL->JBL_MATPR7
				JC7->JC7_CODPR8	:= JBL->JBL_MATPR8
				if lSubTurma
					JC7->JC7_SUBTUR := JBL->JBL_SUBTUR
				endif
				JC7->( msUnlock() ) 
			Endif
			
			TCSQLExec( "commit" )
			jc7->( dbsetorder(12) )
			
			if lSeek .and. AllTrim(cProfAnt) <> AllTrim(cMatprf)
				//Atualizando JCH e JBS
				A180AtFaNo(jc7->jc7_numra,jc7->jc7_codcur,jc7->jc7_perlet,jc7->jc7_habili,jc7->jc7_turma,jc7->jc7_discip,jc7->jc7_codprf,aNotInsert,cProfAnt,cTipGrd1)
			endif
		endif
		
		
	endif
	// Atualiza JBE_SUBTUR do aluno quando nao for de outra turma
	if lSubTurma .and. aGrdA[nPosA,2] == "N"  
		if lSeq
			cSeq := ACSequence(aGrdA[nPosA,1], M->JBK_CODCUR, M->JBK_PERLET, M->JBK_TURMA, M->JBK_HABILI, .F.)
		EndIf	
		JBE->( dbSetOrder(1) )
		if JBE->( dbSeek( xFilial("JBE")+aGrdA[nPosA,1]+M->JBK_CODCUR+M->JBK_PERLET+M->JBK_HABILI+M->JBK_TURMA + Iif(lSeq, cSeq, "") ))
			cQuery := " SELECT DISTINCT JC7_SUBTUR FROM " + RetSqlName("JC7") + " JC7 "
			cQuery += "	WHERE JC7_FILIAL = '" + xFilial("JC7") + "' "
			cQuery += "	AND JC7_NUMRA = '" + aGrdA[nPosA,1] + "' "
			cQuery += "	AND JC7_CODCUR = '" + M->JBK_CODCUR + "' "
			cQuery += "	AND JC7_PERLET = '" + M->JBK_PERLET + "' "
			cQuery += "	AND JC7_HABILI = '" + M->JBK_HABILI + "' "
			cQuery += "	AND JC7_TURMA = '" + M->JBK_TURMA + "' "
			If lSeq
				cQuery += "	AND JC7_SEQ = '" + cSeq + "' "
			EndIf	
			cQuery += "	AND JC7_SUBTUR <> '" + Space(TamSx3("JC7_SUBTUR")[1] )+ "' "
			cQuery += "	AND D_E_L_E_T_ = ' ' "
		    iif(Select('QRYSUB')>0,QRYSUB->(dbCloseArea()),Nil)
		    dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRYSUB", .F., .T.)					
				
			If QRYSUB->( !Eof() )
				If JBE->JBE_SUBTUR <> QRYSUB->JC7_SUBTUR
					RecLock("JBE",.F.)
					JBE->JBE_SUBTUR	:= QRYSUB->JC7_SUBTUR
					JBE->( msUnlock() )
				EndIf						
			Else
				RecLock("JBE",.F.)
				JBE->JBE_SUBTUR	:= Space(TamSx3("JBE_SUBTUR")[1] )
				JBE->( msUnlock() )
			EndIf	
		    QRYSUB->(dbCloseArea())

		endif
	endif
		
next i

If !Empty(aDelDP)
	JC7->( dbSetOrder(1) )
	For i := 1 To Len(aDelDP)
		cQuery := "Select Count(*) QUANT "
		cQuery += "  From " + RetSqlName("JC7") + " JC7 "
		cQuery += " Where JC7_FILIAL = '" + xFilial("JC7") + "' "
		cQuery += "   and JC7_NUMRA  = '" + aDelDP[i][1]  + "' "
		cQuery += "   and JC7_CURORI = '" + aDelDP[i][2]  + "' "
		cQuery += "   and JC7_PERORI = '" + aDelDP[i][3]  + "' "
		cQuery += "   and JC7_HABORI = '" + aDelDP[i][4]  + "' "
		cQuery += "   and JC7_TURORI = '" + aDelDP[i][5]  + "' "
		cQuery += "   and JC7_DISORI = '" + aDelDP[i][6]  + "' "
		cQuery += "   and JC7_OUTCUR = '" + M->JBK_CODCUR + "' "
		cQuery += "   and JC7_OUTPER = '" + M->JBK_HABILI + "' "
		cQuery += "   and JC7_OUTHAB = '" + M->JBK_PERLET + "' "
		cQuery += "   and JC7_OUTTUR = '" + M->JBK_TURMA  + "' "
		cQuery += "   and D_E_L_E_T_ <> '*' "
		
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRBDELDP", .F., .T.)
		TCSetField( "TRBDELDP", "QUANT", "N", 10, 0 )
		
		If TRBDELDP->QUANT == 0
			JC7->( dbSeek(xFilial("JC7")+aDelDP[i][1]+aDelDP[i][2]+aDelDP[i][3]+aDelDP[i][4]+aDelDP[i][5]+aDelDP[i][6]) )
			While !JC7->( Eof() ) .And. JC7->( JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP ) == xFilial("JC7") + aDelDP[i][1] + aDelDP[i][2] + aDelDP[i][3] + aDelDP[i][4] + aDelDP[i][5] + aDelDP[i][6]
				JC7->(RecLock("JC7", .F.))
				JC7->JC7_DPBAIX := ""
				JC7->JC7_DISDP  := ""
				JC7->JC7_SITDP  := ""
				JC7->JC7_CURDP  := ""
				JC7->JC7_PERDP  := ""
				JC7->JC7_HABDP  := ""
				JC7->JC7_TURDP  := ""
				JC7->(MsUnLock())
				JC7->(dbSkip())
			End
		Endif
		TRBDELDP->(dbCloseArea())
	Next i
	JC7->(dbSetOrder(12))
Endif

if !Empty( aDelBol )
	for i := 1 to len( aDelBol )
		AC060ExBol( aDelBol[i,1], aDelBol[i,2], aDelBol[i,3], aDelBol[i,4], aDelBol[i,5] )
		
		// Se conseguir gerar o boleto, chama o ponto de entrada.
		// A funcao AC680Bolet retorna um array (vazio se nao conseguir gerar).
		if !Empty( Ac680Bolet(Posicione("JA2", 1, xFilial("JA2")+aDelBol[i,1], "JA2_PROSEL"),, aDelBol[i,1], aDelBol[i,1], aDelBol[i,2], aDelBol[i,2], 0 , aDelBol[i,3], aDelBol[i,5], , , , , , ,aDelBol[i,4]) ) .and. ExistBlock( "AC060Bol" )
			ExecBlock( "AC060Bol", .F., .F. )
		endif
	next i
endif

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac180verifºAutor  ³Luiz Gustavo        º Data ³ 13/Jul/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica na tabela de cursos vigentes se o curso esta com   º±±
±±º          ³status encerrado.                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Ac180verif()

Local aArea    := GetArea()
Local aAreaJBK := JBK->(GetArea())
Local lRetv    := .T.

dbSelectArea("JAH")
dbSetOrder(1)
If JAH->(dbSeek(xFilial("JAH")+JBK->JBK_CODCUR))
 If JAH->JAH_STATUS == '2'
  lRetv  := .F.
 Endif
Endif

RestArea(aAreaJBK)
RestArea(aArea)

Return lRetv 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC180DisAlºAutor  ³Denis D. Almeida    º Data ³  11/12/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se exitem alterações na Grade de Aulas para poste  º±±
±±º          ³rior atualização de Disciplinas na JC7                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AC180DisAl(cNumra,cCurso,cPerlet,cHabili,cTurma,cDiscip,cCodLoc,cCodPre,cAndar,cCodSal,cDiaSem,cHora1)

local z         := 0
local lRet      := .f.
local aArea     := GetArea()
local cChavejc7 := ""                                                                                                                                                           
local cChavejbl := "" 

jc7->( dbsetorder(1) )
jbl->( dbsetorder(7) )
for z := 1 to len(aCols)
	cChaveCol := aCols[z,GDFieldPos("JD2_CODLOC")]+aCols[z,GDFieldPos("JD2_CODPRE")]+aCols[z,GDFieldPos("JD2_ANDAR")]+aCols[z,GDFieldPos("JD2_CODSAL")]+aCols[z,GDFieldPos("JD2_MATPRF")]+aCols[z,GDFieldPos("JD2_MATPR2")]+aCols[z,GDFieldPos("JD2_MATPR3")]+aCols[z,GDFieldPos("JD2_MATPR4")]+aCols[z,GDFieldPos("JD2_MATPR5")]+aCols[z,GDFieldPos("JD2_MATPR6")]+aCols[z,GDFieldPos("JD2_MATPR7")]+aCols[z,GDFieldPos("JD2_MATPR8")]
	if jc7->( dbseek( xfilial("JC7")+cNumra+cCurso+cPerlet+cHabili+cTurma+GDFieldGet("JD2_CODDIS",z)+GDFieldGet("JD2_CODLOC",z)+GDFieldGet("JD2_CODPRE",z)+GDFieldGet("JD2_ANDAR",z)+GDFieldGet("JD2_CODSAL",z)+Str(Dow(GDFieldGet("JD2_DATA",z)))+GDFieldGet("JD2_HORA1",z)) )
		cChavejc7 := jc7->jc7_codloc+jc7->jc7_codpre+jc7->jc7_andar+jc7->jc7_codsal+jc7->jc7_codprf+jc7->jc7_codpr2+jc7->jc7_codpr3+jc7->jc7_codpr4+jc7->jc7_codpr5+jc7->jc7_codpr6+jc7->jc7_codpr7+jc7->jc7_codpr8
		if jbl->( dbseek( xfilial("JBL")+jc7->jc7_codcur+jc7->jc7_perlet+jc7->jc7_habili+jc7->jc7_turma+jc7->jc7_discip+jc7->jc7_codloc+jc7->jc7_codpre+jc7->jc7_andar+jc7->jc7_codsal+jc7->jc7_diasem+jc7->jc7_codhor+jc7->jc7_hora1+jc7->jc7_hora2) )
			cChavejbl := jbl->jbl_codloc+jbl->jbl_codpre+jbl->jbl_andar+jbl->jbl_codsal+jbl->jbl_matprf+jbl->jbl_matpr2+jbl->jbl_matpr3+jbl->jbl_matpr4+jbl->jbl_matpr5+jbl->jbl_matpr6+jbl->jbl_matpr7+jbl->jbl_matpr8
		endif
		//Pegando realmente alterações relacionadas a Grade Diária
		if !empty(cChavejc7) .and. !empty(cChavejbl) .and. !empty(cChaveCol)
			if (cChavejc7 != cChavejbl) .or. (cChavejc7 != cChaveCol)
				lRet := .t.
				exit
			endif
		endif
	else
		lRet := .t.
	endif
next z
jbl->( dbsetorder(3) )
jc7->( dbsetorder(12) )
RestArea(aArea)

return lRet       


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A180AtFaNoºAutor  ³Denis D. de Almeida º Data ³  11/12/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Efetua atualização de Notas e Faltas nos casos onde a Grade º±±
±±º          ³é Diaria                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A180AtFaNo(cNumra,cCodCur,cPerlet,cHabili,cTurma,cDiscip,cMatPrf,aNotInsert,cProfAnt,cTipGrd1)
local aArea     := GetArea()
local cQuery  	:= ""
local cAlias  	:= GetNextAlias()
local nRecno1 	:= 0
local nPosFlt 	:= 0
local nProfess  := Ascan(aHeader, {|x| AllTrim(x[2]) == "JD2_MATPRF"})

jch->( dbsetorder(2) )
jbr->( dbsetorder(1) )
jbs->( dbsetorder(2) )

if lJCGMatprf .and. lJCGItem //Somente atualiza se existir os campos ITEM e MATPRF na tabelas JCG e JCH
	// Efetuando Atualização de Professor nas tabelas de Faltas
	if jch->( dbseek( xfilial("JCH")+cNumra+cCodCur+cPerlet+cHabili+cTurma+cDiscip ) )
		while jch->( !eof() .and. jch_filial+jch_numra+jch_codcur+jch_perlet+jch_habili+jch_turma+jch_discip == xfilial("JCH")+cNumra+cCodCur+cPerlet+cHabili+cTurma+cDiscip )
	
			if cTipGrd1 == "2" //Grade diaria
				nPosFlt := Ascan(aCols, {|x| dtos(x[GDFieldPos("JD2_DATA")])+x[GDFieldPos("JD2_CODDIS")] == dtos(jch->jch_data)+jch->jch_discip  })		
				if nPosFlt > 0
					if alltrim(jch->jch_matprf) != alltrim(aCols[nPosFlt,nProfess]) 
						if Ascan( aNotInsert,{|x| dtos(x[6]) == dtos(jch->jch_data) } ) == 0					
							//Procurando por cabeçalho de Faltas
							cQuery := " select   jcg.r_e_c_n_o_ recnojcg "
							cQuery += "     from "+retsqlname("jcg")+" jcg "
							cQuery += "    where jcg.jcg_filial='"+xfilial("JCG")+"' "
							cQuery += "      and jcg.d_e_l_e_t_=' ' "
							cQuery += "      and jcg.jcg_codcur='"+cCodCur+"'	 "
							cQuery += "      and jcg.jcg_perlet='"+cPerlet+"' "
							cQuery += "      and jcg.jcg_habili='"+cHabili+"' "
							cQuery += "      and jcg.jcg_turma ='"+cTurma+"' "
							cQuery += "      and jcg.jcg_discip='"+cDiscip+"' " 
							cQuery += "      and jcg.jcg_data  ='"+Dtos(jch->jch_data)+"' "
							cQuery += "      and jcg.jcg_item  ='"+jch->jch_item+"' "
							cQuery := ChangeQuery(cQuery)  
							if select(cAlias) > 0
								(cAlias)->( dbCloseArea() )	
							endif
							dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAlias, .F., .T.)
							If lJCGMatprf
								(cAlias)->( dbgotop() )
								if (cAlias)->( !eof() )
									nRecno1 := (cAlias)->recnojcg	 
									jcg->( dbgoto(nRecno1) )
									reclock("jcg", .f.)
									jcg->jcg_matprf := Padr(aCols[nPosFlt,23],tamsx3("jbl_matprf")[1])	
									jcg->( MsUnlock() )	
								endif  
							Endif
							reclock("jch", .f.)
							jch->jch_matprf := Padr(aCols[nPosFlt,23],tamsx3("jbl_matprf")[1])	
							jch->( MsUnlock() )                                                 
						endif
					endif                                                              
				endif
			else //Tratamento para Grade semanal
	
				if alltrim(JCH->JCH_MATPRF) == alltrim(cProfAnt)
					//Procurando por cabeçalho de Faltas
					cQuery := " select   jcg.r_e_c_n_o_ recnojcg "
					cQuery += "     from "+retsqlname("jcg")+" jcg "
					cQuery += "    where jcg.jcg_filial='"+xfilial("JCG")+"' "
					cQuery += "      and jcg.d_e_l_e_t_=' ' "
					cQuery += "      and jcg.jcg_codcur='"+cCodCur+"'	 "
					cQuery += "      and jcg.jcg_perlet='"+cPerlet+"' "
					cQuery += "      and jcg.jcg_habili='"+cHabili+"' "
					cQuery += "      and jcg.jcg_turma ='"+cTurma+"' "
					cQuery += "      and jcg.jcg_discip='"+cDiscip+"' " 
					If lJCGMatprf
						cQuery += "      and jcg.jcg_matprf  ='"+cProfAnt+"' " 
					Endif
					cQuery += "      and jcg.jcg_item  ='"+jch->jch_item+"' "
					cQuery := ChangeQuery(cQuery)  
					if select(cAlias) > 0
						(cAlias)->( dbCloseArea() )	
					endif
					dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAlias, .F., .T.)
					If lJCGMatprf
						//Atualiza tabela JCG
						while (cAlias)->( !eof() )
							jcg->( dbgoto((cAlias)->recnojcg) )
							reclock("jcg", .f.)
							jcg->jcg_matprf := cMatPrf
							jcg->( MsUnlock() )
							(cAlias)->( dbSkip() )
						end 
	                Endif
					//Atualiza tabela JCH
					RecLock("JCH", .F.)
					JCH->JCH_MATPRF := cMatPrf
					JCH->( MsUnlock() )
				endif
				
			endif
	
			jch->( dbskip() )
		end         
	endif
endif

// Efetuando Atualização de Professor nas tabelas de Cabeçalho de Notas
if jbr->( dbseek( xfilial("JBR")+cCodCur+cPerlet+cHabili+cTurma+cDiscip ) )
	while jbr->( !eof() .and. jbr_filial+jbr_codcur+jbr_perlet+jbr_habili+jbr_turma+jbr_coddis == xfilial("JBR")+cCodCur+cPerlet+cHabili+cTurma+cDiscip )				
		if alltrim(jbr->jbr_matprf) != alltrim(cMatPrf)
			reclock("jbr", .f.)
			jbr->jbr_matprf := Padr(cMatPrf,tamsx3("jbl_matprf")[1])	
			jbr->( MsUnlock() )        
		endif         
		jbr->( dbskip() )
	end
endif
// Efetuando Atualização de Professor nas tabelas de Notas
if jbs->( dbseek( xfilial("JBS")+cNumra+cCodCur+cPerlet+cHabili+cTurma+cDiscip ) )  
	while jbs->( !eof() .and. jbs_filial+jbs_numra+jbs_codcur+jbs_perlet+jbs_habili+jbs_turma+jbs_coddis == xfilial("JBS")+cNumra+cCodCur+cPerlet+cHabili+cTurma+cDiscip )
		if alltrim(jbs->jbs_matprf) != alltrim(cMatPrf)
			reclock("jbs", .f.)
			jbs->jbs_matprf := Padr(cMatPrf,tamsx3("jbl_matprf")[1])	
			jbs->( MsUnlock() )        
		endif 
		jbs->( dbskip() )
	end
endif

if select(cAlias) > 0
	(cAlias)->( dbCloseArea() )	
endif      

RestArea( aArea )

return      


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A180VlDelTºAutor  ³Denis D. Almeida    º Data ³  07/01/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Excluindo linhas que não fazem parte da tabela jbl durante  º±±
±±º          ³atualizações na jc7 e Grade de Aulas Diária                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A180VlDelT()

local cQuery     := ""
local cAlias  	 := GetNextAlias()
local cConcatjc7 := ""
local cConcatjbl := ""
local cQuery2    := ""

if lMSSQL
	cConcatjc7 := "jc7.jc7_discip+jc7.jc7_codloc+jc7.jc7_codpre+jc7.jc7_diasem+jc7.jc7_andar+jc7.jc7_codsal+jc7.jc7_codprf+jc7.jc7_hora1"	
	cConcatjbl := "jbl.jbl_coddis+jbl.jbl_codloc+jbl.jbl_codpre+jbl.jbl_diasem+jbl.jbl_andar+jbl.jbl_codsal+jbl.jbl_matprf+jbl.jbl_hora1"
elseif lMYSQL                                                                                                                         
	cConcatjc7 := "Concat(jc7.jc7_discip,jc7.jc7_codloc,jc7.jc7_codpre,jc7.jc7_diasem,jc7.jc7_andar,jc7.jc7_codsal,jc7.jc7_codprf,jc7.jc7_hora1)"
	cConcatjbl := "Concat(jbl.jbl_coddis,jbl.jbl_codloc,jbl.jbl_codpre,jbl.jbl_diasem,jbl.jbl_andar,jbl.jbl_codsal,jbl.jbl_matprf,jbl.jbl_hora1)"
else
	cConcatjc7 := "jc7.jc7_discip||jc7.jc7_codloc||jc7.jc7_codpre||jc7.jc7_diasem||jc7.jc7_andar||jc7.jc7_codsal||jc7.jc7_codprf||jc7.jc7_hora1"
	cConcatjbl := "jbl.jbl_coddis||jbl.jbl_codloc||jbl.jbl_codpre||jbl.jbl_diasem||jbl.jbl_andar||jbl.jbl_codsal||jbl.jbl_matprf||jbl.jbl_hora1"
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua a seleção de Disciplinas que existam na JC7 mas que  ³
//³não tenham vínculo com a yabela JBL para posterior exclusão.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := " select  distinct "
cQuery += " 	jc7.jc7_codcur, "
cQuery += " 	jc7.jc7_perlet, "
cQuery += " 	jc7.jc7_habili, "
cQuery += " 	jc7.jc7_turma, "
cQuery += " 	jc7.jc7_discip, "
cQuery += " 	jc7.jc7_codprf, "
cQuery += " 	jc7.jc7_diasem, "
cQuery += " 	jc7.jc7_hora1, "
cQuery += " 	jc7.jc7_hora2, "
cQuery += " 	jc7.r_e_c_n_o_, "
cQuery += " 	jc7.jc7_codloc, "
cQuery += " 	jc7.jc7_codpre, "
cQuery += " 	jc7.jc7_andar, "
cQuery += " 	jc7.jc7_codsal "
cQuery += "    from "+retsqlname("jc7")+" jc7 "
cQuery += "   where jc7.jc7_filial='"+xfilial("JC7")+"' "
cQuery += "     and jc7.d_e_l_e_t_=' ' " 
cQuery += "     and jc7.jc7_codcur in ('"+m->jbk_codcur+"') "
cQuery += "     and jc7.jc7_perlet in ('"+m->jbk_perlet+"') "
cQuery += "     and jc7.jc7_habili in ('"+m->jbk_habili+"') "
cQuery += "     and jc7.jc7_turma  in ('"+m->jbk_turma+"') "
cQuery += "     and jc7.jc7_outcur = ' ' "
cQuery += "     and "+cConcatjc7+" not in  "
cQuery += " 	( select "
cQuery += " 		distinct "		
cQuery += " 		"+cConcatjbl+" "
cQuery += " 	   from "+retsqlname("jbl")+" jbl "
cQuery += " 	  where jbl.jbl_filial='"+xfilial("JBL")+"' "
cQuery += " 	    and jbl.d_e_l_e_t_=' ' " 
cQuery += " 	    and jbl.jbl_codcur in ('"+m->jbk_codcur+"') "
cQuery += " 	    and jbl.jbl_perlet in ('"+m->jbk_perlet+"') "
cQuery += " 	    and jbl.jbl_habili in ('"+m->jbk_habili+"') "
cQuery += " 	    and jbl.jbl_turma  in ('"+m->jbk_turma+"') ) " 
cQuery := ChangeQuery(cQuery)  
if select(cAlias) > 0
	(cAlias)->( dbCloseArea() )
endif
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAlias, .F., .T.)
(cAlias)->( dbgotop() )
while (cAlias)->( !eof() )
	//Seta registro na tabela jc7 para posterior exclusão fisica		
	cQuery2 := " DELETE FROM "+retsqlname("JC7")+" WHERE R_E_C_N_O_ = '"+alltrim(str((cAlias)->r_e_c_n_o_))+"' "
	TcSqlExec( cQuery2 )
	TcSqlExec( "commit" )
	(cAlias)->( dbskip() )
end
(cAlias)->( dbCloseArea() )

return (.t.)
                                                                                            
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma   A180DANT  ºAutor  ³Luis Gustavo        º Data ³  05/19/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se a linha ja estava deletada.                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                     	                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A180DANT () 
Local lRet	:= .F.   

If  oFolder:noption == 1 .and. len(aColsSeg) >= N
	lRet := aColsSeg[N,Len( aHeader ) + 1] == .F. 
Elseif oFolder:noption == 2 .and. len(aColsTer) >= N
	lRet := aColsTer[N,Len( aHeader ) + 1] == .F. 
Elseif oFolder:noption == 3 .and. len(aColsQua) >= N
	lRet :=	aColsQua[N,Len( aHeader ) + 1] == .F. 
Elseif oFolder:noption == 4 .and. len(aColsQui) >= N
	lRet := aColsQui[N,Len( aHeader ) + 1] == .F.
Elseif oFolder:noption == 5 .and. len(aColsSex) >= N
	lRet := aColsSex[N,Len( aHeader ) + 1] == .F. 
Elseif oFolder:noption == 6 .and. len(aColsSab) >= N
	lRet := aColsSab[N,Len( aHeader ) + 1] == .F. 
Elseif oFolder:noption == 7 .and. len(aColsDom) >= N
	lRet := aColsDom[N,Len( aHeader ) + 1] == .F. 	
Endif	

Return !lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MenuDEF  º Autor ³Karen Honda         º Data ³05/05/2009   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Implementa menu funcional                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Menus                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MenuDef()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa               ³
//³ ----------- Elementos contidos por dimensao ------------              ³
//³ 1. Nome a aparecer no cabecalho                                       ³
//³ 2. Nome da Rotina associada                                           ³
//³ 3. Usado pela rotina                                                  ³
//³ 4. Tipo de Transa‡„o a ser efetuada                                   ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados                      ³
//³    2 - Simplesmente Mostra os Campos                                  ³
//³    3 - Inclui registros no Bancos de Dados                            ³
//³    4 - Altera o registro corrente                                     ³
//³    5 - Remove o registro corrente do Banco de Dados                   ³
//³    3 - Possibilita a inclusao de um novo Grade a partir de um ja      ³
//³        existente                                                      ³ 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lEscVld   := GetNewPar( "MV_ACESCVL", .F. )	//Utiliza varios tipos de validacao?
Local aRotina	:= {{ STR0001,"AxPesqui"  ,0,1},;		//"Pesquisar"
					{ STR0002,"AC180Manut",0,2},;		//"Visualizar"
					{ STR0003,"AC180Manut",0,3,81},;	//"Incluir"
					{ STR0004,"AC180Manut",0,4,82},;	//"Alterar"
					{ STR0005,"AC180Manut",0,5,3},; 	//"Excluir"
					{ STR0006,"AC180Dup",  0,3}}		//"Duplicar"

if lEscVld
	aAdd( aRotina, { STR0057,"AC180Leg",  0, 3 } )	//"Legenda"
EndIf
Return aRotina
