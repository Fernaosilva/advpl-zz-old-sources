#INCLUDE "Acam010.ch"
#INCLUDE "PROTHEUS.ch"


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Acam010  ³ Autor ³ Marcos Cesar          ³ Data ³ 06/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Recalculo dos acumuladores de vagas ocupadas, livres e re- ³±±
±±³          ³ servadas.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Objetivos ³ Recalcular os acumuladores de vagas ocupadas, livres e re- ³±±
±±³          ³ servadas nos Arquivo JAR (Periodos Letivos por Curso Vigen-³±±
±±³          ³ te), JBO (Curso Vigente x Salas/Turmas) e JCE (Curso Vigen-³±±
±±³          ³ te x Salas x Disciplinas).                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Acam010()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo Gestao Educacional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Acam010()

Local nOpca := 0
Local oDlg     

Private lSubTurma :=	JBL->( FieldPos( 'JBL_SUBTUR' ) ) > 0 .and. JBE->( FieldPos( 'JBE_SUBTUR' ) ) > 0 .and. JC7->( FieldPos( 'JC7_SUBTUR' ) ) > 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

DEFINE MSDIALOG oDlg TITLE STR0001 FROM  165,145 TO 315,495 PIXEL OF oMainWnd  // Recalculo dos acumuladores de vagas

	@ 10,10 SAY STR0002 SIZE 157, 07 OF oDlg PIXEL  // Essa rotina recalcula os acumuladores de vagas livres, ocupadas e 
	@ 20,10 SAY STR0003 SIZE 151, 07 OF oDlg PIXEL  // reservadas por Periodo Letivo, Turma e Disciplina. No final, caso 
	@ 30,10 SAY STR0004 SIZE 158, 07 OF oDlg PIXEL  // exista algum acumulador com valor negativo, sera impresso um Log de
	@ 40,10 SAY STR0005 SIZE 158, 07 OF oDlg PIXEL  // Processamento.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ mv_par01 - Curso Padrao de                                     ³
	//³ mv_par02 - Curso Padrao ate                                    ³
	//³ mv_par03 - Periodo Letivo de                                   ³
	//³ mv_par04 - Periodo Letivo ate                                  ³
	//³ mv_par05 - Ano Letivo de                                       ³
	//³ mv_par06 - Ano Letivo ate                                      ³
	//³ mv_par07 - Periodo do Ano de                                   ³
	//³ mv_par08 - Periodo do Ano ate                                  ³
	//³ mv_par09 - Unidade de                                          ³
	//³ mv_par10 - Unidade ate                                         ³
	//³ mv_par11 - Turno de                                            ³
	//³ mv_par12 - Turno ate                                           ³
	//³ mv_par13 - Area de                                             ³
	//³ mv_par14 - Area ate                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE SBUTTON FROM 60,109 TYPE 1 ACTION (nOpca := Iif(Pergunte("ACM010",.T.), 1, 0), oDlg:End()) ENABLE OF oDlg
	DEFINE SBUTTON FROM 60,140 TYPE 2 ACTION oDlg:End() ENABLE OF oDlg

ACTIVATE MSDIALOG oDlg CENTERED

If nOpca == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Dispara o Processamento.                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Processa( { |lEnd| M010Proc() }, STR0001)  // "Recalculo dos acumuladores de vagas"
EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M010Proc   ³ Autor ³ Marcos Cesar        ³ Data ³ 06/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Dispara o recalculo dos acumuladores de vagas.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Procesca( { |lEnd| M010Proc() })                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acam010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M010Proc()

Local aQtdResJBO  := {}
Local cQuery      := ""
Local cCurso      := ""
Local cPerLet     := ""
Local cHabilitacao:= ""

Local cDisciplina := ""
Local cLocal      := ""
Local cPredio     := ""
Local cAndar      := ""
Local cSala       := ""
Local nTotResJAR  := 0
Local nTotMatJAR  := 0
Local i           := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para montar o Arquivo de Log.          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cPath    := __RelDir
Local cNomeArq := "ACM010Log"
Local cExtArq  := ".##R"
Local cArquivo := cPath + cNomeArq + cExtArq
Local lLog := .F.

cQuery := "select distinct JAR.R_E_C_N_O_ REC "
cQuery += "  from "+RetSqlName("JAF")+" JAF, "
cQuery += "       "+RetSqlName("JAH")+" JAH, "
cQuery += "       "+RetSqlName("JAR")+" JAR "
cQuery += " where JAF_FILIAL = '"+xFilial("JAF")+"' "
cQuery += "   and JAH_FILIAL = '"+xFilial("JAH")+"' "
cQuery += "   and JAR_FILIAL = '"+xFilial("JAR")+"' "
cQuery += "   and JAF_COD    between '"+mv_par01+"' and '"+mv_par02+"' "
cQuery += "   and JAR_PERLET between '"+mv_par03+"' and '"+mv_par04+"' "
cQuery += "   and JAR_ANOLET between '"+mv_par05+"' and '"+mv_par06+"' "
cQuery += "   and JAR_PERIOD between '"+mv_par07+"' and '"+mv_par08+"' "
cQuery += "   and JAH_UNIDAD between '"+mv_par09+"' and '"+mv_par10+"' "
cQuery += "   and JAH_TURNO  between '"+mv_par11+"' and '"+mv_par12+"' "
cQuery += "   and JAF_AREA   between '"+mv_par13+"' and '"+mv_par14+"' "
cQuery += "   and JAH_CURSO  = JAF_COD "
cQuery += "   and JAH_VERSAO = JAF_VERSAO "
cQuery += "   and JAR_CODCUR = JAH_CODIGO "
cQuery += "   and JAF.D_E_L_E_T_ <> '*' "
cQuery += "   and JAH.D_E_L_E_T_ <> '*' "
cQuery += "   and JAR.D_E_L_E_T_ <> '*' "

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "QRY", .F., .F. )
TCSetField( "QRY", "REC", "N", 10, 0 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Le o Arquivo principal.                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
QRY->( dbEval( {|| i++ } ) )
QRY->( dbGoTop() )
ProcRegua( i )

While QRY->( !eof() )
	IncProc()

	JAR->( dbGoTo( QRY->REC ) )
	
	JAR->( ACM010Rec( JAR_CODCUR, JAR_PERLET, , JAR_HABILI,,cArquivo, @lLog ) )

	QRY->( dbSkip() )
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mostra o arquivo de Log.               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lLog
	If MsgYesNo(STR0007)  // "Visualiza o Arquivo de Log ?"
		OurSpool(cNomeArq)
	EndIf
EndIf

QRY->( dbCloseArea() )

dbSelectArea("JAR")

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACM010Rec ºAutor  ³Rafael Rodrigues    º Data ³ 05/Out/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Recalcula as vagas de um determinado curso, serie, turma e  º±±
±±º          ³disciplina.                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ACAA180 e ACAM010.                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACM010Rec( cCodCur, cPerLet, cTurma, cHabili, cCodDis, cArquivo, lLog, cSubTurma )
Local aQtdResJBO	:= {}
Local cLocal		:= ""
Local cPredio		:= ""
Local cAndar		:= ""
Local cSala			:= ""
Local nTotResJAR	:= 0
Local nTotMatJAR	:= 0
Local cChaveJBL     := "" 
Local lSubTurma :=	JBL->( FieldPos( 'JBL_SUBTUR' ) ) > 0 .and. JBE->( FieldPos( 'JBE_SUBTUR' ) ) > 0 .and. JC7->( FieldPos( 'JC7_SUBTUR' ) ) > 0

Default cTurma		:= ''
Default cCodDis		:= ''
Default cArquivo 	:= ''
Default lLog		:= .F.
JA5->( dbSetOrder(1) )

JAR->( dbSetOrder(1) )
if JAR->( dbSeek( xFilial("JAR")+cCodCur+cPerLet+cHabili ) )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa o Arquivo JBO.                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JBO->( dbSetOrder(1) )
	JBO->( dbSeek( xFilial("JBO")+JAR->( JAR_CODCUR+JAR_PERLET+JAR_HABILI ) ) )
	While JBO->( !eof() ) .and. JBO->( JBO_FILIAL+JBO_CODCUR+JBO_PERLET+JBO_HABILI ) == xFilial("JBO")+JAR->( JAR_CODCUR+JAR_PERLET+JAR_HABILI )

		if !Empty( cTurma ) .and. JBO->JBO_TURMA <> cTurma
			nTotResJAR += JBO->JBO_QTDRES
			nTotMatJAR += JBO->JBO_OCUPAD
			JBO->( dbSkip() )
			loop
		endif

		// Antes de processar cada turma, verifica e elimina duplicidades na JCE da turma
		// pois problemas anteriores no sistema causavam esta duplicidade.
		// Com esta acao, um simples recalculo das vagas ja corrige a base afetada.
		JBO->( ACM010Dup( JBO_CODCUR, JBO_PERLET, JBO_HABILI, JBO_TURMA ) )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Calcula a quantidade reservada no Arquivo JBO. Estrutura :         ³
		//³                                                                    ³
		//³ aQtdResJBO[1] : Quantidade de registros no JBM com Tipo "2".       ³
		//³ aQtdResJBO[2] : Quantidade reservada total.                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aQtdResJBO := M010ResJBO()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza os acumuladores do Arquivo JBO.                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock("JBO", .F.)
		JBO->JBO_QTDRES := aQtdResJBO[2]
		JBO->JBO_OCUPAD := M010MatJBO()
		JBO->JBO_LIVRE  := JBO->( JBO_LUGAR - JBO_QTDRES - JBO_OCUPAD )
		JBO->( MsUnLock() )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o Log caso a quantidade livre seja negativo.              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If JBO->JBO_LIVRE < 0 .and. !Empty( cArquivo )
			lLog := .T.
			AcaLog(cArquivo, STR0008 + JBO->JBO_CODCUR + STR0009 + JBO->JBO_PERLET + STR0010 + JBO->JBO_TURMA + STR0011)  // "Arquivo JBO - Curso Vigente " # " Periodo Letivo " # " Turma " # " com Quantidade Livre negativo."
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza os acumuladores do Arquivo JBO.                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nTotResJAR += JBO->JBO_QTDRES
		nTotMatJAR += JBO->JBO_OCUPAD

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza as variaveis que verificam a atualizacao do JCE.          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cDisciplina := ""
		cLocal      := ""
		cPredio     := ""
		cAndar      := ""
		cSala       := ""

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa o Arquivo JBL para atualizar os acumuladores.             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JBL->( dbSetOrder(7) )
		JBL->( dbSeek( xFilial("JBL")+JBO->( JBO_CODCUR+JBO_PERLET+JBO_HABILI+JBO_TURMA ) ) )

		While JBL->( !eof() ) .and. JBL->( JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA ) == xFilial("JBL")+JBO->( JBO_CODCUR+JBO_PERLET+JBO_HABILI+JBO_TURMA )
		
			if !Empty( cCodDis ) .and. cCodDis <> JBL->JBL_CODDIS
				JBL->( dbSkip() )
				loop
			endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Pesquisa o Arquivo JAS.                                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JAS->( dbSetOrder(2) )
			JAS->( dbSeek( xFilial("JAS")+JBL->( JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_CODDIS ) ) ) 

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Quebra por Disciplina/Local/Predio/Andar/Sala.                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If JAS->JAS_ESCDIA == "1" .or. ;
			   JBL->( JBL_CODDIS+JBL_CODLOC+JBL_CODPRE+JBL_ANDAR+JBL_CODSAL ) <> cDisciplina+cLocal+cPredio+cAndar+cSala

				cDisciplina := JBL->JBL_CODDIS
				cLocal      := JBL->JBL_CODLOC
				cPredio     := JBL->JBL_CODPRE
				cAndar      := JBL->JBL_ANDAR
				cSala       := JBL->JBL_CODSAL

				JA5->( dbSeek( xFilial("JA5")+JBL->( JBL_CODLOC+JBL_CODPRE+JBL_ANDAR+JBL_CODSAL ) ) )
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Pesquisa o Arquivo JCE para atualizar os acumuladores.             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cChaveJBL := JBL->( JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_CODDIS+JBL_CODLOC+JBL_CODPRE+JBL_ANDAR+JBL_CODSAL)
				cChaveJBL += if( JAS->JAS_ESCDIA == "1" .or. (lSubTurma .and. !Empty(JBL->JBL_SUBTUR)), JBL->( JBL_DIASEM+JBL_HORA1+JBL_HORA2 ), "" )
				
				JCE->( dbSetOrder(1) )
				if JCE->( dbSeek( xFilial("JCE") + cChaveJBL  ) )	
					RecLock("JCE", .F.)
				Else
					RecLock("JCE", .T.)

					JCE->JCE_FILIAL := xFilial("JCE")
					JCE->JCE_CODCUR := JBL->JBL_CODCUR
					JCE->JCE_PERLET := JBL->JBL_PERLET
					JCE->JCE_HABILI := JBL->JBL_HABILI
					JCE->JCE_TURMA  := JBL->JBL_TURMA
					JCE->JCE_DISCIP := JBL->JBL_CODDIS
					JCE->JCE_CODLOC := JBL->JBL_CODLOC
					JCE->JCE_CODPRE := JBL->JBL_CODPRE
					JCE->JCE_ANDAR  := JBL->JBL_ANDAR
					JCE->JCE_CODSAL := JBL->JBL_CODSAL
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza os acumuladores do Arquivo JCE.                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				JCE->JCE_DIASEM := if( JAS->JAS_ESCDIA == "1" .or. (lSubTurma .and. !Empty(JBL->JBL_SUBTUR)), JBL->JBL_DIASEM, "" )
				JCE->JCE_HORA1  := if( JAS->JAS_ESCDIA == "1" .or. (lSubTurma .and. !Empty(JBL->JBL_SUBTUR)), JBL->JBL_HORA1 , "" )
				JCE->JCE_HORA2  := if( JAS->JAS_ESCDIA == "1" .or. (lSubTurma .and. !Empty(JBL->JBL_SUBTUR)), JBL->JBL_HORA2 , "" )
				JCE->JCE_QTDRES := M010ResJCE( aQtdResJBO[1] )
				JCE->JCE_OCUPAD := M010MatJCE()
				JCE->JCE_LIVRE  := JAR->JAR_QTDVAG - JCE->JCE_QTDRES - JCE->JCE_OCUPAD

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se a disciplina nao controla vagas, zera a quantidade caso esteja  ³
				//³ negativa.                                                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Posicione( "JAE", 1, xFilial("JAE")+JCE->JCE_DISCIP, "JAE_CONVAG" ) <> "1"
					JCE->JCE_LIVRE := if( JCE->JCE_LIVRE < 0, 0, JCE->JCE_LIVRE )
				EndIf

				JCE->( MsUnLock() )

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza o Log caso a quantidade livre seja negativo.              ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If JCE->JCE_LIVRE < 0 .and. !Empty( cArquivo )
					lLog := .T.
					If JAS->JAS_ESCDIA <> "1"
						AcaLog(cArquivo, STR0012 + JCE->JCE_CODCUR + STR0009 + JCE->JCE_PERLET + STR0022 + JCE->JCE_HABILI + STR0010 + JCE->JCE_TURMA + STR0013 + JCE->JCE_DISCIP + STR0014 + JCE->JCE_CODLOC + STR0015 + JCE->JCE_CODPRE + STR0016 + JCE->JCE_ANDAR + STR0017 + JCE->JCE_CODSAL + STR0011)  // "Arquivo JBO - Curso Vigente " # " Periodo Letivo " # " Turma " # " Disciplina " # " Local " # " Predio " # " Andar " # " Sala " # " com Quantidade Livre negativo."
					Else
						AcaLog(cArquivo, STR0012 + JCE->JCE_CODCUR + STR0009 + JCE->JCE_PERLET + STR0022 + JCE->JCE_HABILI + STR0010 + JCE->JCE_TURMA + STR0013 + JCE->JCE_DISCIP + STR0014 + JCE->JCE_CODLOC + STR0015 + JCE->JCE_CODPRE + STR0016 + JCE->JCE_ANDAR + STR0017 + JCE->JCE_CODSAL + STR0018 + JCE->JCE_DIASEM + STR0019 + JCE->JCE_HORA1 + STR0020 + JCE->JCE_HORA2 + STR0011)  // "Arquivo JBO - Curso Vigente " # " Periodo Letivo " # " Turma " # " Disciplina " # " Local " # " Predio " # " Andar " # " Sala " # " Dia da semana " # " Hora 1 " # " Hora 2 " # " com Quantidade Livre negativo."
					EndIf
				EndIf
			EndIf
			JBL->( dbSkip() )
		End
		
		// Elimina da JCE as linhas sem uso na grade de aulas
		ACM010Del( JBO->JBO_CODCUR, JBO->JBO_PERLET, JBO->JBO_HABILI, JBO->JBO_TURMA )
		
		JBO->( dbSkip() )
	End

	RecLock("JAR", .F.)
	JAR->JAR_QTDLIV := JAR->JAR_QTDVAG - nTotResJAR - nTotMatJAR
	JAR->JAR_QTDRES := nTotResJAR
	JAR->JAR_QTDMAT := nTotMatJAR
	JAR->( MsUnLock() )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o Log caso a quantidade livre seja negativo.              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If JAR->JAR_QTDLIV < 0 .and. !Empty( cArquivo )
		lLog := .T.
		AcaLog(cArquivo, STR0021 + JAR->JAR_CODCUR + STR0009 + JAR->JAR_PERLET + STR0022 + JAR->JAR_HABILI + STR0011)  // "Arquivo JAR - Curso Vigente " # " Periodo Letivo " # " com Quantidade Livre negativo."
	EndIf
Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M010ResJBO   ³ Autor ³ Marcos Cesar      ³ Data ³ 06/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Obtem a quantidade reservada para o curso/periodo letivo.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1 := M010ResJBO()                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 : Retorna a Quantidade reservada no JBM e a quantida-³±±
±±³          ³ de total.                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acam010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M010ResJBO()

Local aAreaAnt  := GetArea()
Local cQuery    := ""
Local nTotJBM   := 0
Local nTotRes   := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtem o total de registros no JBM do tipo "2" (Aluno).                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "select JBM_CURSO, JBM_PERLET, JBM_HABILI, JBM_TURMA, count(*) TOTRES "
cQuery += "  from "+RetSqlName("JBM")+" JBM "
cQuery += " where JBM_FILIAL = '"+xFilial("JBM")+"' "
cQuery += "   and JBM_CURSO  = '"+JBO->JBO_CODCUR+"' "
cQuery += "   and JBM_PERLET = '"+JBO->JBO_PERLET+"' "
cQuery += "   and JBM_HABILI = '"+JBO->JBO_HABILI+"' "
cQuery += "   and JBM_TURMA  = '"+JBO->JBO_TURMA+"' "
cQuery += "   and JBM_TIPO   = '2' "
cQuery += "   and JBM_CODIDE not in ( select JBE_NUMRA "
cQuery += "                             from "+RetSqlName("JBE")+" JBE "
cQuery += "                            where JBE_FILIAL = '"+xFilial("JBE")+"' "
cQuery += "                              and JBE_NUMRA  = JBM_CODIDE "
cQuery += "                              and JBE_CODCUR = JBM_CURSO "
cQuery += "                              and JBE_PERLET = JBM_PERLET "          
cQuery += "                              and JBE_HABILI = JBM_HABILI "          
cQuery += "                              and JBE_TURMA  = JBM_TURMA  "
cQuery += "                              and JBE_SITUAC = '2' "
cQuery += "                              and D_E_L_E_T_ <> '*' ) "
cQuery += "   and D_E_L_E_T_ <> '*' "
cQuery += " group by JBM_CURSO, JBM_PERLET, JBM_HABILI, JBM_TURMA "

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QRY2",.T.,.T.)

nTotJBM := QRY2->TOTRES

QRY2->( dbCloseArea() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtem o total de registros no JBE com o JBE_SITUAC == "1" (Pre-Matricula).³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "select JBE_CODCUR, JBE_PERLET, JBE_HABILI, JBE_TURMA, count(*) TOTRES "
cQuery += "  from "+RetSqlName("JBE")+" JBE, "+RetSqlName("JAR")+" JAR"
cQuery += " where JBE_FILIAL = '"+xFilial("JBE")+"' and JBE.D_E_L_E_T_ = ' '"
cQuery += "   and JAR_FILIAL = '"+xFilial("JAR")+"' and JAR.D_E_L_E_T_ = ' '"
cQuery += "   and JBE_CODCUR = JAR_CODCUR "
cQuery += "   and JBE_PERLET = JAR_PERLET "
cQuery += "   and JBE_HABILI = JAR_HABILI "
cQuery += "   and JBE_ANOLET = JAR_ANOLET "		// Deve considerar apenas as matriculas no ano/semestre regular, pois
cQuery += "   and JBE_PERIOD = JAR_PERIOD "		// alunos que ficam com JBE apos o termino do curso nao ocupam vaga
cQuery += "   and JBE_CODCUR = '"+JBO->JBO_CODCUR+"' "
cQuery += "   and JBE_PERLET = '"+JBO->JBO_PERLET+"' "
cQuery += "   and JBE_HABILI = '"+JBO->JBO_HABILI+"' "
cQuery += "   and JBE_TURMA  = '"+JBO->JBO_TURMA+"' "
cQuery += "   and JBE_SITUAC = '1' "
cQuery += "   and JBE_NUMRA not in "
cQuery += "     ( select JBM_CODIDE "
cQuery += "         from "+RetSqlName("JBM")+" JBM "
cQuery += "        where JBM_FILIAL = '"+xFilial("JBM")+"' "
cQuery += "          and JBM_CURSO  = JBE_CODCUR "
cQuery += "          and JBM_PERLET = JBE_PERLET "
cQuery += "          and JBM_HABILI = JBE_HABILI "
cQuery += "          and JBM_TURMA  = JBE_TURMA "
cQuery += "          and JBM_TIPO   = '2' "
cQuery += "          and JBM_CODIDE = JBE_NUMRA "
cQuery += "          and D_E_L_E_T_ <> '*' ) "
cQuery += " group by JBE_CODCUR, JBE_PERLET, JBE_HABILI, JBE_TURMA "

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QRY2",.T.,.T.)

nTotRes := QRY2->TOTRES + nTotJBM

QRY2->( dbCloseArea() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Elimina JBM que estiver indevida na base, quando o aluno ³
//³ja esta devidamente matriculado e nao possui mais reserva³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "select JBM.R_E_C_N_O_ REC "
cQuery += "  from "+RetSqlName("JBM")+" JBM "
cQuery += " where JBM_FILIAL = '"+xFilial("JBM")+"' "
cQuery += "   and JBM_CURSO  = '"+JBO->JBO_CODCUR+"' "
cQuery += "   and JBM_PERLET = '"+JBO->JBO_PERLET+"' "
cQuery += "   and JBM_HABILI = '"+JBO->JBO_HABILI+"' "
cQuery += "   and JBM_TURMA  = '"+JBO->JBO_TURMA+"' "
cQuery += "   and JBM_TIPO   = '2' "
cQuery += "   and JBM_CODIDE in ( select JBE_NUMRA "
cQuery += "                         from "+RetSqlName("JBE")+" JBE "
cQuery += "                        where JBE_FILIAL = '"+xFilial("JBE")+"' "
cQuery += "                          and JBE_NUMRA  = JBM_CODIDE "
cQuery += "                          and JBE_CODCUR = JBM_CURSO "
cQuery += "                          and JBE_PERLET = JBM_PERLET "
cQuery += "                          and JBE_HABILI = JBM_HABILI "
cQuery += "                          and JBE_TURMA  = JBM_TURMA  "
cQuery += "                          and JBE_SITUAC = '2' "
cQuery += "                          and D_E_L_E_T_ <> '*' ) "
cQuery += "   and D_E_L_E_T_ <> '*' "

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"QRY2",.T.,.T.)
TCSetField( "QRY2", "REC", "N", 10, 0 )

while QRY2->( !eof() )
	JBM->( dbGoTo( QRY2->REC ) )
	RecLock("JBM",.F.)
	JBM->( dbDelete() )
	JBM->( msUnlock() )
	
	QRY2->( dbSkip() )
end

QRY2->( dbCloseArea() )

RestArea(aAreaAnt)

Return { nTotJBM, nTotRes }

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M010MatJBO   ³ Autor ³ Marcos Cesar      ³ Data ³ 07/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Obtem a quantidade matriculada para o curso/periodo letivo.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpN1 := M010MatJBO()                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpN1 : Quantidade matriculada.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acam010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M010MatJBO()
Local aAreaAnt  := GetArea()
Local cQuery    := ""
Local nTotMat   := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtem o total de registros no JBE com JBE_ATIVO $ "1;2;5" e JBE_SITUAC == "2". ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "select JBE_CODCUR, JBE_PERLET, JBE_HABILI, JBE_TURMA, count(*) TOTMAT "
cQuery += "  from "+RetSqlName("JBE")+" JBE, "+RetSqlName("JAR")+" JAR"
cQuery += " where JBE_FILIAL = '"+xFilial("JBE")+"' and JBE.D_E_L_E_T_ = ' '"
cQuery += "   and JAR_FILIAL = '"+xFilial("JAR")+"' and JAR.D_E_L_E_T_ = ' '"
cQuery += "   and JBE_CODCUR = JAR_CODCUR "
cQuery += "   and JBE_PERLET = JAR_PERLET "
cQuery += "   and JBE_HABILI = JAR_HABILI "
cQuery += "   and JBE_ANOLET = JAR_ANOLET "		// Deve considerar apenas as matriculas no ano/semestre regular, pois
cQuery += "   and JBE_PERIOD = JAR_PERIOD "		// alunos que ficam com JBE apos o termino do curso nao ocupam vaga
cQuery += "   and JBE_CODCUR = '"+JBO->JBO_CODCUR+"' "
cQuery += "   and JBE_PERLET = '"+JBO->JBO_PERLET+"' "
cQuery += "   and JBE_HABILI = '"+JBO->JBO_HABILI+"' "
cQuery += "   and JBE_TURMA  = '"+JBO->JBO_TURMA+"' "
cQuery += "   and JBE_SITUAC = '2' "
cQuery += "   and JBE_ATIVO IN ('1','2','5') "
cQuery += " group by JBE_CODCUR, JBE_PERLET, JBE_HABILI, JBE_TURMA"

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"SQJ1",.T.,.T.)

nTotMat := SQJ1->TOTMAT

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha a tabela temporaria criada pela query.                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SQJ1->( dbCloseArea() )

RestArea(aAreaAnt)

Return nTotMat

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M010ResJCE   ³ Autor ³ Marcos Cesar      ³ Data ³ 07/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Obtem a quantidade reservada para o curso/periodo letivo/  ³±±
±±³          ³ turma/disciplina.                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpN1 := M010ResJCE(ExpN2)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN2 : Total de registros no Arquivo JBM                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpN1 : Quantidade reservada.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acam010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M010ResJCE(nTotJBM)

Local lSubTurma :=	JBL->( FieldPos( 'JBL_SUBTUR' ) ) > 0 .and. JBE->( FieldPos( 'JBE_SUBTUR' ) ) > 0 .and. JC7->( FieldPos( 'JC7_SUBTUR' ) ) > 0
Local aAreaAnt  := GetArea()
Local cQuery    := ""    
Local nTotRes   := Iif(JAS->JAS_ESCDIA == "1" .or. (lSubTurma .and. !Empty(JBL->JBL_SUBTUR)), 0, nTotJBM)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtem o total de registros no JC7 com o JBE_SITUAC == "1" (Pre-Matricula) ³
//³ e que nao exista no Arquivo JBM.                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "select count( distinct JC7_NUMRA ) TOTRES "
cQuery += "  from "+RetSqlName("JC7")+" JC7, "
cQuery += "       "+RetSqlName("JBE")+" JBE "
cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' "
cQuery += "   and JBE_FILIAL = '"+xFilial("JBE")+"' "
cQuery += "   and JC7_CODCUR = '"+JCE->JCE_CODCUR+"' "
cQuery += "   and JC7_PERLET = '"+JCE->JCE_PERLET+"' "
cQuery += "   and JC7_HABILI = '"+JCE->JCE_HABILI+"' "
cQuery += "   and JC7_TURMA  = '"+JCE->JCE_TURMA+"' "
cQuery += "   and JC7_DISCIP = '"+JCE->JCE_DISCIP+"' "
cQuery += "   and JC7_CODLOC = '"+JCE->JCE_CODLOC+"' "
cQuery += "   and JC7_CODPRE = '"+JCE->JCE_CODPRE+"' "
cQuery += "   and JC7_ANDAR  = '"+JCE->JCE_ANDAR+"' "
cQuery += "   and JC7_CODSAL = '"+JCE->JCE_CODSAL+"' "

If JAS->JAS_ESCDIA == "1" .or. (lSubTurma .and. !Empty(JBL->JBL_SUBTUR))
	cQuery += "   and JC7_DIASEM = '"+JCE->JCE_DIASEM+"' "
	cQuery += "   and JC7_HORA1  = '"+JCE->JCE_HORA1+"' "
	cQuery += "   and JC7_HORA2  = '"+JCE->JCE_HORA2+"' "
EndIf

cQuery += "   and JC7_SITUAC not in ('7','8','9','A') "
cQuery += "   and JBE_NUMRA  = JC7_NUMRA "
cQuery += "   and JBE_CODCUR = JC7_CODCUR "
cQuery += "   and JBE_PERLET = JC7_PERLET "
cQuery += "   and JBE_HABILI = JC7_HABILI "
cQuery += "   and JBE_TURMA  = JC7_TURMA "
cQuery += "   and JBE_SITUAC = '1' "
cQuery += "   and JC7_OUTCUR = ' ' "
If JAS->JAS_ESCDIA <> "1" .or. (lSubTurma .and. !Empty(JBL->JBL_SUBTUR))
	cQuery += "   and JBE_NUMRA not in "
	cQuery += "     ( select JBM_CODIDE "
	cQuery += "         from "+RetSqlName("JBM")+" JBM "
	cQuery += "        where JBM_FILIAL = '"+xFilial("JBM")+"' "
	cQuery += "          and JBM_CURSO  = JBE_CODCUR "
	cQuery += "          and JBM_PERLET = JBE_PERLET "
	cQuery += "          and JBM_HABILI = JBE_HABILI "
	cQuery += "          and JBM_TURMA  = JBE_TURMA "
	cQuery += "          and JBM_TIPO   = '2' "
	cQuery += "          and JBM_CODIDE = JBE_NUMRA "
	cQuery += "          and D_E_L_E_T_ <> '*' ) "
endif

cQuery += "   and JC7.D_E_L_E_T_ <> '*' "
cQuery += "   and JBE.D_E_L_E_T_ <> '*' "

cQuery += " union "

cQuery += "select count( distinct JC7_NUMRA ) TOTRES "
cQuery += "  from "+RetSqlName("JC7")+" JC7, "
cQuery += "       "+RetSqlName("JBE")+" JBE "
cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' "
cQuery += "   and JBE_FILIAL = '"+xFilial("JBE")+"' "
cQuery += "   and JC7_OUTCUR = '"+JCE->JCE_CODCUR+"' "
cQuery += "   and JC7_OUTPER = '"+JCE->JCE_PERLET+"' "
cQuery += "   and JC7_OUTHAB = '"+JCE->JCE_HABILI+"' "
cQuery += "   and JC7_OUTTUR = '"+JCE->JCE_TURMA+"' "
cQuery += "   and JC7_DISCIP = '"+JCE->JCE_DISCIP+"' "
cQuery += "   and JC7_CODLOC = '"+JCE->JCE_CODLOC+"' "
cQuery += "   and JC7_CODPRE = '"+JCE->JCE_CODPRE+"' "
cQuery += "   and JC7_ANDAR  = '"+JCE->JCE_ANDAR+"' "
cQuery += "   and JC7_CODSAL = '"+JCE->JCE_CODSAL+"' "
If JAS->JAS_ESCDIA == "1"  .or. (lSubTurma .and. !Empty(JBL->JBL_SUBTUR))
	cQuery += "   and JC7_DIASEM = '"+JCE->JCE_DIASEM+"' "
	cQuery += "   and JC7_HORA1  = '"+JCE->JCE_HORA1+"' "
	cQuery += "   and JC7_HORA2  = '"+JCE->JCE_HORA2+"' "
EndIf
cQuery += "   and JC7_SITUAC not in ('7','8','9','A') "
cQuery += "   and JBE_NUMRA  = JC7_NUMRA "
cQuery += "   and JBE_CODCUR = JC7_CODCUR "
cQuery += "   and JBE_PERLET = JC7_PERLET "
cQuery += "   and JBE_HABILI = JC7_HABILI "
cQuery += "   and JBE_TURMA  = JC7_TURMA "
cQuery += "   and JBE_SITUAC = '1' "
If JAS->JAS_ESCDIA <> "1"  .or. (lSubTurma .and. !Empty(JBL->JBL_SUBTUR))
	cQuery += "   and JBE_NUMRA not in "
	cQuery += "     ( select JBM_CODIDE "
	cQuery += "         from "+RetSqlName("JBM")+" JBM "
	cQuery += "        where JBM_FILIAL = '"+xFilial("JBM")+"' "
	cQuery += "          and JBM_CURSO  = JBE_CODCUR "
	cQuery += "          and JBM_PERLET = JBE_PERLET "
	cQuery += "          and JBM_HABILI = JBE_HABILI "
	cQuery += "          and JBM_TURMA  = JBE_TURMA "
	cQuery += "          and JBM_TIPO   = '2' "
	cQuery += "          and JBM_CODIDE = JBE_NUMRA "
	cQuery += "          and D_E_L_E_T_ <> '*' ) "
endif
cQuery += "   and JC7.D_E_L_E_T_ <> '*' "
cQuery += "   and JBE.D_E_L_E_T_ <> '*' "

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"SQJ1",.T.,.T.)

while SQJ1->( !eof() )
	nTotRes += SQJ1->TOTRES
	SQJ1->( dbSkip() )
end

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha a tabela temporaria criada pela query.                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SQJ1->( dbCloseArea() )

RestArea(aAreaAnt)

Return nTotRes

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ M010MatJCE   ³ Autor ³ Marcos Cesar      ³ Data ³ 10/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Obtem a quantidade matriculada para o curso/periodo letivo/³±±
±±³          ³ turma/disciplina.                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpN1 := M010MatJCE()                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpN1 : Quantidade matriculada.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acam010                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M010MatJCE()

Local aAreaAnt  := GetArea()
Local cQuery    := ""
Local nTotMat   := 0
Local lSubTurma :=	JBL->( FieldPos( 'JBL_SUBTUR' ) ) > 0 .and. JBE->( FieldPos( 'JBE_SUBTUR' ) ) > 0 .and. JC7->( FieldPos( 'JC7_SUBTUR' ) ) > 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Obtem o total de registros no JC7 com o JBE_SITUAC == "2" (Matricula) e   ³
//³ JBE_ATIVO $ "1;2;5" (1=Sim;2=Nao;5=Formado).                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "select count(distinct JC7_NUMRA) TOTMAT "
cQuery += "  from "+RetSqlName("JC7")+" JC7, "
cQuery += "       "+RetSqlName("JBE")+" JBE "
cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' "
cQuery += "   and JBE_FILIAL = '"+xFilial("JBE")+"' "
cQuery += "   and JC7_CODCUR = '"+JCE->JCE_CODCUR+"' "
cQuery += "   and JC7_PERLET = '"+JCE->JCE_PERLET+"' "
cQuery += "   and JC7_HABILI = '"+JCE->JCE_HABILI+"' "
cQuery += "   and JC7_TURMA  = '"+JCE->JCE_TURMA+"' "
cQuery += "   and JC7_DISCIP = '"+JCE->JCE_DISCIP+"' "
cQuery += "   and JC7_CODLOC = '"+JCE->JCE_CODLOC+"' "
cQuery += "   and JC7_CODPRE = '"+JCE->JCE_CODPRE+"' "
cQuery += "   and JC7_ANDAR  = '"+JCE->JCE_ANDAR+"' "
cQuery += "   and JC7_CODSAL = '"+JCE->JCE_CODSAL+"' "

If JAS->JAS_ESCDIA == "1" .or. (lSubTurma .and. !Empty(JBL->JBL_SUBTUR))
	cQuery += "   and JC7_DIASEM = '"+JCE->JCE_DIASEM+"' "
	cQuery += "   and JC7_HORA1  = '"+JCE->JCE_HORA1+"' "
	cQuery += "   and JC7_HORA2  = '"+JCE->JCE_HORA2+"' "
EndIf

cQuery += "   and JC7_SITUAC not in ('7','8','9','A') "
cQuery += "   and JBE_NUMRA  = JC7_NUMRA "
cQuery += "   and JBE_CODCUR = JC7_CODCUR "
cQuery += "   and JBE_PERLET = JC7_PERLET "
cQuery += "   and JBE_HABILI = JC7_HABILI "
cQuery += "   and JBE_TURMA  = JC7_TURMA "
cQuery += "   and JBE_SITUAC = '2' "
cQuery += "   and JC7_OUTCUR = ' ' "
cQuery += "   and JBE_ATIVO in ('1','2','5') "
cQuery += "   and JC7.D_E_L_E_T_ <> '*' "
cQuery += "   and JBE.D_E_L_E_T_ <> '*' "

cQuery += " union "

cQuery += "select count(distinct JC7_NUMRA) TOTMAT "
cQuery += "  from "+RetSqlName("JC7")+" JC7, "
cQuery += "       "+RetSqlName("JBE")+" JBE "
cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' "
cQuery += "   and JBE_FILIAL = '"+xFilial("JBE")+"' "
cQuery += "   and JC7_OUTCUR = '"+JCE->JCE_CODCUR+"' "
cQuery += "   and JC7_OUTPER = '"+JCE->JCE_PERLET+"' "
cQuery += "   and JC7_OUTHAB = '"+JCE->JCE_HABILI+"' "
cQuery += "   and JC7_OUTTUR = '"+JCE->JCE_TURMA+"' "
cQuery += "   and JC7_DISCIP = '"+JCE->JCE_DISCIP+"' "
cQuery += "   and JC7_CODLOC = '"+JCE->JCE_CODLOC+"' "
cQuery += "   and JC7_CODPRE = '"+JCE->JCE_CODPRE+"' "
cQuery += "   and JC7_ANDAR  = '"+JCE->JCE_ANDAR+"' "
cQuery += "   and JC7_CODSAL = '"+JCE->JCE_CODSAL+"' "

If JAS->JAS_ESCDIA == "1"  .or. (lSubTurma .and. !Empty(JBL->JBL_SUBTUR))
	cQuery += "   and JC7_DIASEM = '"+JCE->JCE_DIASEM+"' "
	cQuery += "   and JC7_HORA1  = '"+JCE->JCE_HORA1+"' "
	cQuery += "   and JC7_HORA2  = '"+JCE->JCE_HORA2+"' "
EndIf

cQuery += "   and JC7_SITUAC not in ('7','8','9','A') "
cQuery += "   and JBE_NUMRA  = JC7_NUMRA "
cQuery += "   and JBE_CODCUR = JC7_CODCUR "
cQuery += "   and JBE_PERLET = JC7_PERLET "
cQuery += "   and JBE_HABILI = JC7_HABILI "
cQuery += "   and JBE_TURMA  = JC7_TURMA "
cQuery += "   and JBE_SITUAC = '2' "
cQuery += "   and JBE_ATIVO in ('1','2','5') "
cQuery += "   and JC7.D_E_L_E_T_ <> '*' "
cQuery += "   and JBE.D_E_L_E_T_ <> '*' "

cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"SQJ1",.T.,.T.)

while SQJ1->( !eof() )
	nTotMat += SQJ1->TOTMAT
	SQJ1->( dbSkip() )
end

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha a tabela temporaria criada pela query.                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SQJ1->( dbCloseArea() )

RestArea(aAreaAnt)

Return nTotMat

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACM010Del ºAutor  ³Rafael Rodrigues    º Data ³ 07/Ago/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Elimina da JCE as linhas que nao possuem mais relacao com a º±±
±±º          ³grade de aulas.                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ACAM010, ACAA180 e ACAA280                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACM010Del( cCodCur, cPerLet, cHabili, cTurma )
Local cAlias := if( !Empty( Alias() ), Alias(), "JCE" )
Local cQuery := ""
Local lSubTurma :=	JBL->( FieldPos( 'JBL_SUBTUR' ) ) > 0 .and. JBE->( FieldPos( 'JBE_SUBTUR' ) ) > 0 .and. JC7->( FieldPos( 'JC7_SUBTUR' ) ) > 0

cQuery += "select JCE.R_E_C_N_O_ REC "
cQuery += "  from "
cQuery += RetSQLName("JCE")+" JCE, "
cQuery += RetSQLName("JAS")+" JAS "
cQuery += " where JCE_FILIAL = '"+xFilial("JCE")+"' "
cQuery += "   and JAS_FILIAL = '"+xFilial("JAS")+"' "
cQuery += "   and JCE_CODCUR = '"+cCodCur+"' "
cQuery += "   and JCE_PERLET = '"+cPerLet+"' "
cQuery += "   and JCE_HABILI = '"+cHabili+"' "
cQuery += "   and JCE_TURMA  = '"+cTurma+"' "
cQuery += "   and JCE_CODCUR = JAS_CODCUR "
cQuery += "   and JCE_PERLET = JAS_PERLET "
cQuery += "   and JCE_HABILI = JAS_HABILI "
cQuery += "   and JCE_DISCIP = JAS_CODDIS "

cQuery += "   and JAS_ESCDIA = '1' "	// Escolhe dia = SIM

cQuery += "   and JCE_DISCIP not in ( select JBL_CODDIS "
cQuery += "                             from "
cQuery +=                             RetSQLName("JBL")+" JBL "
cQuery += "                            where JBL_FILIAL = '"+xFilial("JBL")+"' "
cQuery += "                              and JBL_CODCUR = JCE_CODCUR "
cQuery += "                              and JBL_PERLET = JCE_PERLET "
cQuery += "                              and JBL_HABILI = JCE_HABILI "
cQuery += "                              and JBL_TURMA  = JCE_TURMA "
cQuery += "                              and JBL_CODDIS = JCE_DISCIP "
cQuery += "                              and JBL_CODLOC = JCE_CODLOC "
cQuery += "                              and JBL_CODPRE = JCE_CODPRE "
cQuery += "                              and JBL_ANDAR  = JCE_ANDAR "
cQuery += "                              and JBL_CODSAL = JCE_CODSAL "
cQuery += "                              and JBL_DIASEM = JCE_DIASEM "
cQuery += "                              and JBL_HORA1  = JCE_HORA1 "
cQuery += "                              and JBL_HORA2  = JCE_HORA2 "
cQuery += "                              and D_E_L_E_T_ <> '*' ) "
cQuery += "   and JCE.D_E_L_E_T_ <> '*' "
cQuery += "   and JAS.D_E_L_E_T_ <> '*' "

cQuery += " union "

cQuery += "select JCE.R_E_C_N_O_ REC "
cQuery += "  from "
cQuery += RetSQLName("JCE")+" JCE, "
cQuery += RetSQLName("JAS")+" JAS "
cQuery += " where JCE_FILIAL = '"+xFilial("JCE")+"' "
cQuery += "   and JAS_FILIAL = '"+xFilial("JAS")+"' "
cQuery += "   and JCE_CODCUR = '"+cCodCur+"' "
cQuery += "   and JCE_PERLET = '"+cPerLet+"' "
cQuery += "   and JCE_HABILI = '"+cHabili+"' "
cQuery += "   and JCE_TURMA  = '"+cTurma+"' "
cQuery += "   and JCE_CODCUR = JAS_CODCUR "
cQuery += "   and JCE_PERLET = JAS_PERLET "
cQuery += "   and JCE_HABILI = JAS_HABILI "
cQuery += "   and JCE_DISCIP = JAS_CODDIS "
cQuery += "   and JAS_ESCDIA <> '1' "	// Escolhe dia = NAO
cQuery += "   and JCE_DISCIP not in ( select JBL_CODDIS "
cQuery += "                             from "
cQuery +=                             RetSQLName("JBL")+" JBL "
cQuery += "                            where JBL_FILIAL = '"+xFilial("JBL")+"' "
cQuery += "                              and JBL_CODCUR = JCE_CODCUR "
cQuery += "                              and JBL_PERLET = JCE_PERLET "
cQuery += "                              and JBL_HABILI = JCE_HABILI "
cQuery += "                              and JBL_TURMA  = JCE_TURMA "
cQuery += "                              and JBL_CODDIS = JCE_DISCIP "
cQuery += "                              and JBL_CODLOC = JCE_CODLOC "
cQuery += "                              and JBL_CODPRE = JCE_CODPRE "
cQuery += "                              and JBL_ANDAR  = JCE_ANDAR "
cQuery += "                              and JBL_CODSAL = JCE_CODSAL "
cQuery += "                              and D_E_L_E_T_ <> '*' ) "
cQuery += "   and JCE.D_E_L_E_T_ <> '*' "
cQuery += "   and JAS.D_E_L_E_T_ <> '*' "
  
if lSubTurma
	cQuery += " union "
	
	cQuery += "select JCE.R_E_C_N_O_ REC "
	cQuery += "  from "
	cQuery += RetSQLName("JCE")+" JCE, "
	cQuery += RetSQLName("JAS")+" JAS "
	cQuery += " where JCE_FILIAL = '"+xFilial("JCE")+"' "
	cQuery += "   and JAS_FILIAL = '"+xFilial("JAS")+"' "
	cQuery += "   and JCE_CODCUR = '"+cCodCur+"' "
	cQuery += "   and JCE_PERLET = '"+cPerLet+"' "
	cQuery += "   and JCE_HABILI = '"+cHabili+"' "
	cQuery += "   and JCE_TURMA  = '"+cTurma+"' "
	cQuery += "   and JCE_CODCUR = JAS_CODCUR "
	cQuery += "   and JCE_PERLET = JAS_PERLET "
	cQuery += "   and JCE_HABILI = JAS_HABILI "
	cQuery += "   and JCE_DISCIP = JAS_CODDIS "
	cQuery += "   and JAS_ESCDIA <> '1' "	// Escolhe dia = SIM
	cQuery += "   and JCE_DIASEM = ' ' "
	cQuery += "   and JCE_DISCIP in ( select JBL_CODDIS "
	cQuery += "                             from "
	cQuery +=                             RetSQLName("JBL")+" JBL "
	cQuery += "                            where JBL_FILIAL = '"+xFilial("JBL")+"' "
	cQuery += "                              and JBL_CODCUR = JCE_CODCUR "
	cQuery += "                              and JBL_PERLET = JCE_PERLET "
	cQuery += "                              and JBL_HABILI = JCE_HABILI "
	cQuery += "                              and JBL_TURMA  = JCE_TURMA "
	cQuery += "                              and JBL_CODDIS = JCE_DISCIP "
	cQuery += "                              and JBL_CODLOC = JCE_CODLOC "
	cQuery += "                              and JBL_CODPRE = JCE_CODPRE "
	cQuery += "                              and JBL_ANDAR  = JCE_ANDAR "
	cQuery += "                              and JBL_CODSAL = JCE_CODSAL "
	cQuery += "                              and JBL_SUBTUR <> ' ' "
	cQuery += "                              and D_E_L_E_T_ <> '*' ) "
	cQuery += "   and JCE.D_E_L_E_T_ <> '*' "
	cQuery += "   and JAS.D_E_L_E_T_ <> '*' "
endif
  
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRYM10", .F., .F. )
TCSetField( "QRYM10", "REC", "N", 10, 0 )

while QRYM10->( !eof() )
	JCE->( dbGoTo( QRYM10->REC ) )
	RecLock("JCE", .F.)
	JCE->( dbDelete() )
	JCE->( msUnlock() )
	
	QRYM10->( dbSkip() )
end

QRYM10->( dbCloseArea() )
dbSelectArea( cAlias )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACM010Dup ºAutor  ³Rafael Rodrigues    º Data ³ 07/Ago/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Elimina da JCE as linhas com duplicidade, causadas por pro- º±±
±±º          ³blemas em outras rotinas do sistema.                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ACAM010                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACM010Dup( cCodCur, cPerLet, cHabili, cTurma )
Local cAlias := if( !Empty( Alias() ), Alias(), "JCE" )
Local cQuery := ""
Local i

cQuery += "select JCE_FILIAL, JCE_CODCUR, JCE_PERLET, JCE_HABILI, JCE_TURMA, JCE_DISCIP, JCE_CODLOC, JCE_CODPRE, JCE_ANDAR, JCE_CODSAL, JCE_DIASEM, JCE_HORA1, JCE_HORA2, Count(distinct R_E_C_N_O_) QUANT "
cQuery += "  from "
cQuery += RetSQLName("JCE")+" JCE "
cQuery += " where JCE_FILIAL = '"+xFilial("JCE")+"' "
cQuery += "   and JCE_CODCUR = '"+cCodCur+"' "
cQuery += "   and JCE_PERLET = '"+cPerLet+"' "       
cQuery += "   and JCE_HABILI = '"+cHabili+"' "       
cQuery += "   and JCE_TURMA  = '"+cTurma+"' "
cQuery += "   and D_E_L_E_T_ <> '*' "
cQuery += " group by JCE_FILIAL, JCE_CODCUR, JCE_PERLET, JCE_HABILI, JCE_TURMA, JCE_DISCIP, JCE_CODLOC, JCE_CODPRE, JCE_ANDAR, JCE_CODSAL, JCE_DIASEM, JCE_HORA1, JCE_HORA2 "
cQuery += "having Count(distinct R_E_C_N_O_) > 1 "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRYM10", .F., .F. )
TCSetField( "QRYM10", "QUANT", "N", 10, 0 )

JCE->( dbSetOrder(1) ) //JCE_FILIAL+JCE_CODCUR+JCE_PERLET+JCE_HABILI+JCE_TURMA+JCE_DISCIP+JCE_CODLOC+JCE_CODPRE+JCE_ANDAR+JCE_CODSAL+JCE_DIASEM+JCE_HORA1+JCE_HORA2

while QRYM10->( !eof() )
	for i := 1 to QRYM10->QUANT - 1
		JCE->( dbSeek( QRYM10->( JCE_FILIAL+JCE_CODCUR+JCE_PERLET+JCE_HABILI+JCE_TURMA+JCE_DISCIP+JCE_CODLOC+JCE_CODPRE+JCE_ANDAR+JCE_CODSAL+JCE_DIASEM+JCE_HORA1+JCE_HORA2 ) ) )
		RecLock("JCE", .F.)
		JCE->( dbDelete() )
		JCE->( msUnlock() )
	next i
	
	QRYM10->( dbSkip() )
end

QRYM10->( dbCloseArea() )
dbSelectArea( cAlias )

Return
