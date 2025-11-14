#Include "PROTHEUS.ch" 
#Include "Fileio.ch"
#Include "Acaa830.ch"
#include "topconn.ch"
#define CR Chr(13)+Chr(10)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Acaa830  ³ Autor ³ Marcos Cesar          ³ Data ³ 12/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Transferir os alunos de uma turma para outra, eliminando a ³±±
±±³          ³ turma de origem em seguida.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Acaa830()                                                  ³±±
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
Function Acaa830()

Local cPesqJAH   := "JAH"
Local cCurOri	:= Space(TamSX3("JAH_CODIGO")[1])
Local cDesOri	:= Space(TamSX3("JAH_DESC")[1])
Local cPerOri	:= Space(TamSX3("JAR_PERLET")[1])
Local cHabOri   := Space(TamSX3("JAR_HABILI")[1])
Local cTurOri	:= Space(TamSX3("JBL_TURMA")[1])
Local cSubTurOri:= Iif(JBL->( FieldPos( 'JBL_SUBTUR')) > 0, Space(TamSX3("JBL_SUBTUR")[1]), "")
Local cCurDes	:= Space(TamSX3("JAH_CODIGO")[1])
Local cDesDes	:= Space(TamSX3("JAH_DESC")[1])
Local cPerDes	:= Space(TamSX3("JAR_PERLET")[1])
Local cHabDes	:= Space(TamSX3("JAR_HABILI")[1])
Local cTurDes	:= Space(TamSX3("JBL_TURMA")[1])
Local cSubTurDes:= Iif(JBL->( FieldPos( 'JBL_SUBTUR')) > 0, Space(TamSX3("JBL_SUBTUR")[1]), "")
Local nQtdOri	:= 0
Local nQtdDes	:= 0
Local nOpca		:= 0
Local aAluOri	:= {}
Local aAluDes	:= {}
Local oDlg
Local oCurOri
Local oDesOri
Local oPerOri
Local oHabOri
Local oTurOri
Local oSubTurOri
Local oCurDes
Local oDesDes
Local oPerDes
Local oHabDes
Local oTurDes
Local oSubTurDes
Local oQtdOri
Local oQtdDes
Local lMarcado  := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para montar o Arquivo de Log de incon- ³
//³ sistencias.                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cPath    := __RelDir
Local cNomeArq := "Ac830Log"
Local cExtArq  := ".##R"
Local cArquivo := cPath + cNomeArq + cExtArq

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para montar o Arquivo de Log dos regis-³
//³ tros deletados.                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cPathDel   := __RelDir
Local cNomArqDel := "Ac830Del"
Local cExtArqDel := ".##R"
Local cArqDel    := cPathDel + cNomArqDel + cExtArqDel
  
//Verifica se existe ou nao tabela nova na base
Private lExistJI6 := TCCanOpen(RetSqlName("JI6")) 
Private lTPParc	 := JAH->( FieldPos("JAH_TPPARC") ) > 0 //Verifica se existe a implementacao de Formas de Pagamento

Private lLog    := .F.
Private lLogDel := .F.

//-- Indica que o conceito de sub-turma esta sendo utilizado.
Private lSubTurma :=	JBL->( FieldPos( 'JBL_SUBTUR' ) ) > 0 .And.;
						JBE->( FieldPos( 'JBE_SUBTUR' ) ) > 0 .And.;
						JC7->( FieldPos( 'JC7_SUBTUR' ) ) > 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

		  
// Faz ajuste no dicionario de dados
AjustaSX()

DEFINE MSDIALOG oDlg FROM 36,1 TO 440,464 TITLE STR0001 PIXEL  // "Transferencia de turma"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dados da Turma de Origem.                                    ³                            
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 05,002 TO 090,231 LABEL STR0002 OF oDlg PIXEL  // "Turma de Origem"

@ 15,007 SAY STR0003 SIZE 38,8 OF oDlg PIXEL  // "Curso Vigente"
@ 15,048 MSGET oCurOri VAR cCurOri SIZE  41,7 OF oDlg PIXEL PICTURE "@!" F3 cPesqJAH VALID if( ExistCpo("JAH", cCurOri), cDesOri := Posicione("JAH",1,xFilial("JAH")+cCurOri,"JAH_DESC"), .F. )
@ 15,088 MSGET oDesOri VAR cDesOri SIZE 140,7 OF oDlg PIXEL WHEN .F.

@ 30,007 SAY STR0004 SIZE 38,8 OF oDlg PIXEL  // "Periodo Letivo"
@ 30,048 MSGET oPerOri VAR cPerOri SIZE  41,7 OF oDlg PIXEL PICTURE "99"

@ 40,007 SAY STR0047 SIZE 38,8 OF oDlg PIXEL  // "Habilitacao"
@ 40,048 MSGET oHabOri VAR cHabOri SIZE  41,7 OF oDlg PIXEL PICTURE "@!" F3 "JDK"

@ 50,007 SAY STR0005 SIZE 38,8 OF oDlg PIXEL  // "Turma"
@ 50,048 MSGET oTurOri  VAR cTurOri  SIZE  41,7 OF oDlg PIXEL PICTURE "@!"

// Tratamento da Sub-Turma caso esteja implantado
If lSubTurma
	@ 60,007 SAY STR0105 SIZE 38,8 OF oDlg PIXEL  // "Sub-Turma"
	@ 60,048 MSGET oSubTurOri  VAR cSubTurOri  SIZE  41,7 OF oDlg PIXEL PICTURE "@!"
EndIf

@ 70,007 SAY STR0006 SIZE 38,8 OF oDlg PIXEL  // "Qtd. de Alunos"
@ 70,048 MSGET oQtdOri    VAR nQtdOri    SIZE  41,7 OF oDlg PIXEL PICTURE "@E 9,999" VALID nQtdOri >= 0

@ 70,090 BUTTON STR0050 SIZE 60,13 ACTION AC830Sel( cCurOri, cPerOri, cHabOri, cTurOri, cSubTurOri, @nQtdOri, @aAluOri, oDlg, lMarcado ) OF oDlg PIXEL  // "Selecionar alunos"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dados da Turma de Destino.                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 095,002 TO 180,231 LABEL STR0008 OF oDlg PIXEL  // "Turma de Destino"

@ 105,007 SAY STR0003 SIZE 38,8 OF oDlg PIXEL  // "Curso Vigente"
@ 105,048 MSGET oCurDes VAR cCurDes SIZE  41,7 OF oDlg PIXEL PICTURE "@!" F3 cPesqJAH VALID if( ExistCpo("JAH", cCurDes), cDesDes := Posicione("JAH",1,xFilial("JAH")+cCurDes,"JAH_DESC"), .F. )
@ 105,088 MSGET oDesDes VAR cDesDes SIZE 140,7 OF oDlg PIXEL WHEN .F.

@ 120,007 SAY STR0004 SIZE 38,8 OF oDlg PIXEL  // "Periodo Letivo"
@ 120,048 MSGET oPerDes VAR cPerDes SIZE  41,7 OF oDlg PIXEL PICTURE "99"

@ 130,007 SAY STR0047 SIZE 38,8 OF oDlg PIXEL  // "Habilitacao"
@ 130,048 MSGET oHabDes VAR cHabDes SIZE  41,7 OF oDlg PIXEL PICTURE "@!" F3 "JDK"

@ 140,007 SAY STR0005 SIZE 38,8 OF oDlg PIXEL  // "Turma"
@ 140,048 MSGET oTurDes  VAR cTurDes  SIZE  41,7 OF oDlg PIXEL PICTURE "@!"

// Tratamento da Sub-Turma caso esteja implantado
If lSubTurma
	@ 150,007 SAY STR0105 SIZE 38,8 OF oDlg PIXEL  // "Sub-Turma" 
	@ 150,048 MSGET oSubTurDes  VAR cSubTurDes  SIZE  41,7 OF oDlg PIXEL PICTURE "@!" 
EndIf
   
@ 160,007 SAY STR0006 SIZE 38,8 OF oDlg PIXEL  // "Qtd. de Alunos"
@ 160,048 MSGET oQtdDes    VAR nQtdDes    SIZE  41,7 OF oDlg PIXEL PICTURE "@E 9,999" VALID nQtdDes >= 0
                                                                                                   

@ 160,090 BUTTON STR0050 SIZE 60,13 ACTION AC830Sel( cCurDes, cPerDes, cHabDes, cTurDes, cSubTurDes, @nQtdDes, @aAluDes, oDlg ) OF oDlg PIXEL  // "Selecionar alunos"

DEFINE SBUTTON FROM 185,170 TYPE 1 ACTION if( A830TudoOk( cCurOri, cPerOri, cHabOri, cTurOri, cSubTurOri, nQtdOri, aAluOri, cCurDes, cPerDes, cHabDes, cTurDes, cSubTurDes, nQtdDes, aAluDes ), (nOpca := 1, oDlg:End()), .F.) ENABLE OF oDlg
DEFINE SBUTTON FROM 185,200 TYPE 2 ACTION (nOpca := 0, oDlg:End()) ENABLE OF oDlg
ACTIVATE MSDIALOG oDlg CENTERED
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dispara o Processamento.                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpca == 1
	Begin Transaction
		Processa( { |lEnd|	A830Proc(cCurOri, cPerOri, cHabOri, cTurOri, cSubTurOri, nQtdOri, aAluOri, cCurDes, cPerDes, cHabDes, cTurDes, cSubTurDes, nQtdDes, aAluDes, cArquivo, cArqDel) }, STR0001)  // "Transferencia de turma"
	End Transaction	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mostra o arquivo de Log.               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lLog
	If Aviso( STR0086, STR0007, {"Sim","Não"} ) == 1 // "Inconsistências"###"Visualiza o Arquivo de Log de inconsistências ?"
		OurSpool(cNomeArq)
	EndIf
EndIf 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Exclui o arquivo de log após a visualização³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if File(cArquivo)
	fErase(cArquivo)
endif

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A830TudoOk ³ Autor ³ Marcos Cesar        ³ Data ³ 12/02/03  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao dos dados para a transferencia de turma.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A830TudoOk(ExpC1, ExpC2, ExpC3, ExpN1, ExpC4, ExpC5, ExpC7) ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Codigo do curso vigente de origem                   ³±±
±±³          ³ ExpC2 : Periodo Letivo de origem                            ³±±
±±³          ³ ExpC3 : Turma de origem                                     ³±±
±±³          ³ ExpN1 : Quantidade de alunos                                ³±±
±±³          ³ ExpC4 : Codigo do curso vigente de destino                  ³±±
±±³          ³ ExpC5 : Periodo Letivo de destino                           ³±±
±±³          ³ ExpC6 : Turma de origem                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa830                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alteracao ³ 20/02/06 - Luis Ricardo									   ³±±
±±³          ³ 	- Foi constatado erro de indice da tabela JCV, sendo	   ³±± 
±±³          ³ 	  alterada para Tabela JCW conforme instrucao da Flavia-IP ³±±
±±³          ³  - Criacao das variaveis locais cChaveOri e cChaveDes sendo ³±±
±±³          ³    compostas pelos seus respectivos parametros recebidos na ³±±
±±³          ³    funcao.												   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A830TudoOk( cCurOri, cPerOri, cHabOri, cTurOri, cSubTurOri, nQtdOri, aAluOri, cCurDes, cPerDes, cHabDes, cTurDes, cSubTurDes, nQtdDes, aAluDes )
Local lRet		 := .T.
Local cChaveOri	 := cCurOri + cPerOri + cHabOri + cTurOri
Local cChaveDes	 := cCurDes + cPerDes + cHabDes + cTurDes
Local nVagasOri  := Posicione("JBO", 1, xFilial("JBO") + cChaveOri, "JBO_LIVRE" )
Local nVagasDes  := Posicione("JBO", 1, xFilial("JBO") + cChaveDes, "JBO_LIVRE" )
Local nVagSubOri := 0
Local nVagSubDes := 0
Local cEscDia    := ""
Local aArea   	 := GetArea()




lRet	:= AC830VLTRA (aAluOri ,cCurDes, cPerDes, cHabDes, cTurDes, cSubTurDes,'1') // 

If lRet
	
	lRet	:= AC830VLTRA (aAluDes ,cCurOri, cPerOri, cHabOri, cTurOri, cSubTurOri,'2')
	
	If lRet
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se as turmas informadas existem³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JBO->( dbSetOrder(1) )
		if JBO->( !dbSeek( xFilial("JBO") + cChaveOri ) )
			Aviso( STR0049, STR0070, {"Ok"} )	//"A turma de origem informada não existe."
			lRet := .F.
		endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se nao é permuta e qtd > 0     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if len(aAluDes)<=0 .and. nQtdDes>0
			Aviso( STR0049, STR0146, {"Ok"} )	//"A turma de origem informada não existe."
			lRet := .F.
			Return(lRet)
		endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica obrigatoriedade de sub-turma   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea('JBL')
		if JBL->(FieldPos("JBL_SUBTUR")) > 0
			cQuery := " SELECT JBL_SUBTUR FROM " + retsqlname('JBL')
			cQuery += " WHERE JBL_FILIAL = '" + xFilial('JBL') + "' "
			cQuery += " AND JBL_CODCUR = '" + cCurDes + "' "
			cQuery += " AND JBL_PERLET = '" + cPerDes + "' "
			cQuery += " AND JBL_HABILI = '" + cHabDes + "' "
			cQuery += " AND JBL_TURMA = '" + cTurDes + "'"
			cQuery += " AND D_E_L_E_T_ <> '*' "
			TCQuery cQuery NEW ALIAS ('TCQ')
			dbSelectArea('TCQ')
			TCQ->(dbGoTop())
			While TCQ->(!Eof())
				If !empty(alltrim(TCQ->JBL_SUBTUR)) .and. empty(cSubTurDes)
					Aviso(STR0049, STR0147 ,{'OK'})
					lRet := .F.
					TCQ->(dbCloseArea())
					dbSelectArea("JBE")
					Return(lRet)
				endif
				TCQ->(dbSkip())
			EndDo
			dbSelectArea("JBE")
			TCQ->(dbCloseArea())
		endif                                 
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		//³Verifica a existência da grade de aula de destino.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
		If lRet 
			DbSelectarea("JBL")
			DbSetOrder(1) 
			If !JBL->(dbSeek( xfilial("JBL")+ cChaveDes )) //cCurDes + cPerDes + cHabDes + cTurDes
				Aviso( STR0049, STR0095 ,{'OK'})
				lRet := .F.
		    Endif		
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verificação da existencia de Sub-Turma³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lRet .AND. lSubTurma   
			DbSelectarea("JBL")
			DbSetOrder(16) 
			If !JBL->(dbSeek( xfilial()+ cChaveDes + cSubTurDes))
				Aviso( STR0049, STR0150 ,{'OK'})	// "Sub-Turma da turma de destino não existe"			
				lRet := .F.
		    Endif
		
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se turma de destino existe  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if lRet .and. JBO->( !dbSeek( xFilial("JBO") + cChaveDes ) )
			Aviso( STR0049, STR0071, {"Ok"} )	//"A turma de destino informada não existe."
			lRet := .F.
		endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a turma de destino e de origem sao diferentes.   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if lRet .and. ( (cChaveOri <> cChaveDes) .or. (cChaveOri + cSubTurOri <> cChaveDes + cSubTurDes) )
			if nQtdOri == 0
				Aviso( STR0049, STR0072, {"Ok"} )  //"Problema"###"A quantidade de alunos da turma de origem não foi informada."
				lRet := .F.
			endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se a turma de origem tem algum lancamento.          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if lRet
				if nQtdOri > len( aAluOri )
					if	!A830VerLanc("JBR", 1, cChaveOri, STR0009) .Or.;	// "Existe Apontamento de Notas para a turma de origem."
						!A830VerLanc("JBU", 2, cChaveOri, STR0010) .Or.;	// "Existe Ocorrência para a turma de origem."
						!A830VerLanc("JCG", 1, cChaveOri, STR0012) .Or.;	// "Existe Apontamento de Faltas para os alunos da turma de origem."
						!A830VerLanc("JCW", 2, cChaveOri, STR0014) .Or.;	// "Existe Apontamentos de Faltas bloqueados na turma de origem."
						!A830VerLanc("JCY", 2, cChaveOri, STR0015) .Or.;	// "Existe Apontamentos de Notas bloqueados na turma de origem."
						!A830VerLanc("JDB", 1, cChaveOri, STR0018)			// "Existe Apontamento de Notas por Atividade na turma de origem."
						lRet := .F.
					endif
				endif
			endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Caso haja permutas, verifica se a turma de destino tem algum lancamento          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if lRet
				if nQtdDes > len( aAluDes )
					If	!A830VerLanc("JBR", 1, cChaveDes, STR0073) .Or.;	// "Existe Apontamento de Notas para a turma de destino."
						!A830VerLanc("JBU", 2, cChaveDes, STR0074) .Or.;	// "Existe Ocorrência para a turma de destino."
						!A830VerLanc("JCG", 1, cChaveDes, STR0075) .Or.;	// "Existe Apontamento de Faltas para a turma de destino."
						!A830VerLanc("JCW", 2, cChaveDes, STR0076) .Or.;	// "Existe Apontamentos de Faltas bloqueados na turma de destino."
						!A830VerLanc("JCY", 2, cChaveDes, STR0077) .Or.;	// "Existe Apontamentos de Notas bloqueados na turma de destino."
						!A830VerLanc("JDB", 1, cChaveDes, STR0078)			// "Existe Apontamento de Notas por Atividade na turma de destino."
						
						lRet := .F.
					endif
				endif
			endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se existe grade de aulas                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lRet
				JBK->(dbSetOrder(1))
				If JBK->( !dbSeek( xFilial("JBK") + cChaveDes ) )
					Aviso( STR0049, STR0095, {"Ok"} )  //"Problema"###"Grade de aulas destino não existe."
					lRet := .F.
				Endif
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica dados Financeiros do Curso Vigente Destino           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lRet
				JAH->( dbSetOrder(1) )
				JAH->( dbSeek( xFilial("JAH") + cCurDes ) )
				
				JB5->( dbSetOrder(1) )
				
				If JAH->JAH_VALOR == "1" .and. if(lTPParc, JAH->JAH_TPPARC != "2", .T.) .and. JB5->( !dbSeek( xFilial("JB5") + cCurDes + cPerDes + cHabDes ) )
					Aviso( STR0049, STR0048, {"Ok"} ) //"Problema"###"Curso Vigente destino sem valor financeiro cadastrado. Verifique C.Vigente x Financeiro."
					lRet := .F.
				Endif
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica a quantidade de alunos selecionados nos arrays³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if lRet
				if len( aAluOri ) > nQtdOri
					Aviso( STR0049, STR0079+CR+CR+STR0049, {"Ok"}, 2 )	//"Problema"###"Há mais alunos selecionados na turma de origem do que a quantidade a transferir informada."###"Refaça a seleção dos alunos da turma de origem."
					lRet := .F.
				elseif len( aAluDes ) > nQtdDes
					Aviso( STR0049, STR0081+CR+CR+STR0082, {"Ok"}, 2 )	//"Problema"###"Há mais alunos selecionados na turma de destino do que a quantidade a transferir informada."###"Refaça a seleção dos alunos da turma de destino."
					lRet := .F.
				endif
			endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica as quantidades de vagas para Sub-Turmas Origem e Destino. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if lRet .and. ! Empty( cSubTurOri )
				aArea := GetArea()
				dbSelectArea("JBL")
				JBL->( dbSetOrder(1) )
				JBL->( dbSeek( xFilial("JBL") + cChaveOri ) )
				while JBL->( !eof() .and. JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA == xFilial("JBL")+cChaveOri );
					.and. lRet
					
					if ! Empty( JBL->JBL_SUBTUR ) .and. JBL->JBL_SUBTUR == cSubTurOri
						cEscDia    := Posicione("JAS",2,xFilial("JAS")+cCurOri+cPerOri+cHabOri+JBL->JBL_CODDIS,"JAS_ESCDIA")
						nVagSubOri := Posicione("JCE",1,xFilial("JCE")+cChaveOri+JBL->(JBL_CODDIS+JBL_CODLOC+JBL_CODPRE+JBL_ANDAR+JBL_CODSAL+iif(cEscDia=="1",JBL_DIASEM+JBL_HORA1+JBL_HORA2,"")), "JCE_LIVRE" )
						If nVagSubOri + nQtdOri - nQtdDes < 0
							Aviso( STR0049, STR0108+Alltrim( Str( nVagSubOri ) )+STR0084, {"Ok"}, 2 )	//"Problema"###"Esta transferência não pode ser feita pois causaria estouro de vagas na sub-turma de origem, que possui "###" vagas livres atualmente."
							lRet := .F.
						EndIf
					EndIf
					JBL->( dbSkip() )
				EndDo
				JBL->( dbSeek( xFilial("JBL") + cChaveDes ) )
				while JBL->( !eof() .and. JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA == xFilial("JBL")+cChaveDes );
					.and. lRet
					if ! Empty( JBL->JBL_SUBTUR ) .and. JBL->JBL_SUBTUR == cSubTurDes
						cEscDia    := Posicione("JAS",2,xFilial("JAS")+cCurDes+cPerDes+cHabDes+JBL->JBL_CODDIS,"JAS_ESCDIA")
						nVagSubDes := Posicione("JCE",1,xFilial("JCE")+cChaveDes+JBL->(JBL_CODDIS+JBL_CODLOC+JBL_CODPRE+JBL_ANDAR+JBL_CODSAL+iif(cEscDia=="1",JBL_DIASEM+JBL_HORA1+JBL_HORA2,"")), "JCE_LIVRE" )
						If nVagSubDes + nQtdDes - nQtdOri < 0
							Aviso( STR0049, STR0109+Alltrim( Str( nVagSubDes ) )+STR0084, {"Ok"}, 2 )	//"Problema"###"Esta transferência não pode ser feita pois causaria estouro de vagas na sub-turma de destino, que possui "###" vagas livres atualmente."
							lRet := .F.
						EndIf
					EndIf
					JBL->( dbSkip() )
				EndDo
				RestArea( aArea )
			EndIf
			
			if lRet  .and. Empty( cSubTurOri )
				if nVagasOri + nQtdOri - nQtdDes < 0
					Aviso( STR0049, STR0083+Alltrim( Str( nVagasOri ) )+STR0084, {"Ok"}, 2 )	//"Problema"###"Esta transferência não pode ser feita pois causaria estouro de vagas na turma de origem, que possui "###" vagas livres atualmente."
					lRet := .F.
				elseif nVagasDes + nQtdDes - nQtdOri < 0
					Aviso( STR0049, STR0085+Alltrim( Str( nVagasDes ) )+STR0084, {"Ok"}, 2 )	//"Problema"###"Esta transferência não pode ser feita pois causaria estouro de vagas na turma de destino, que possui "###" vagas livres atualmente."
					lRet := .F.
				endif
			endif
			
			if lRet .and. Empty( cSubTurDes )
				aArea := GetArea()
				dbSelectArea("JBL")
				JBL->( dbSetOrder(1) )
				
				JBL->( dbSeek( xFilial("JBL") + cChaveDes ) )
				while JBL->( !eof() .and. JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA == xFilial("JBL")+cChaveDes );
					.and. lRet
					if fieldPos("JBL_SUBTUR") > 0 .AND. !Empty( JBL->JBL_SUBTUR ) .and. Empty(cSubTurDes)
						Aviso( STR0049, STR0145, {"Ok"} )  // //"Problema"###"Curso Vigente destino possui Sub-Turma. Favor informar a Sub-Turma de Destino."
						lRet := .F.
					EndIf
					JBL->( dbSkip() )
				EndDo
				RestArea( aArea )
			EndIf
			
		ElseIf lRet .AND. cChaveOri == cChaveDes
			Aviso( STR0049, STR0046, {"Ok"} )  // "Problema"###"A turma de destino deve ser diferente da turma de origem."
			lRet := .F.
		ElseIf lRet .AND. !empty(cSubTurOri) .AND. !empty(cSubTurDes) .AND. cChaveOri + cSubTurOri == cChaveDes + cSubTurDes
			Aviso( STR0049, STR0151, {"Ok"} )  // "Problema"###"A Sub-Turma de destino deve ser diferente da Sub-Turma de origem."
			lRet := .F.
		EndIf
	Endif
Endif

Return lRet



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A830VerLanc³ Autor ³ Marcos Cesar        ³ Data ³ 12/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se existe algum lancamento para a turma de origem.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A830VerLanc(ExpC1, ExpN1, ExpC2, ExpC3)                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Alias do Arquivo                                   ³±±
±±³          ³ ExpN1 : Ordem de pesquisa                                  ³±±
±±³          ³ ExpC2 : Chave de pesquisa                                  ³±±
±±³          ³ ExpC3 : Mensagem caso exista lancamento                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa830                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A830VerLanc(cAlias, nOrdem, cChave, cMensagem)

Local lRet := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa o arquivo para checar a existencia do lancamento.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cAlias)
dbSetOrder(nOrdem)
if dbSeek(xFilial() + cChave)
	Aviso( STR0049, cMensagem, {"Ok"} )	//"Problema"
	lRet := .F.
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A830Proc   ³ Autor ³ Marcos Cesar        ³ Data ³ 14/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processamento para a transferencia de turma.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A830Proc(ExpC1,ExpC2,ExpC3,ExpN1,ExpC4,ExpC5,ExpC6,ExpC7,  ³±±
±±³          ³          ExpC8)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Codigo do curso vigente de origem                  ³±±
±±³          ³ ExpC2 : Periodo Letivo de origem                           ³±±
±±³          ³ ExpC3 : Turma de origem                                    ³±±
±±³          ³ ExpN1 : Quantidade de alunos                               ³±±
±±³          ³ ExpC4 : Codigo do curso vigente de destino                 ³±±
±±³          ³ ExpC5 : Periodo Letivo de destino                          ³±±
±±³          ³ ExpC6 : Turma de origem                                    ³±±
±±³          ³ ExpC7 : Nome do Arquivo de Log de inconsistencias          ³±±
±±³          ³ ExpC8 : Nome do Arquivo de Log de registros deletados      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa830                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A830Proc(cCurOri, cPerOri, cHabOri, cTurOri, cSubTurOri, nQtdOri, aAluOri, cCurDes, cPerDes, cHabDes, cTurDes, cSubTurDes, nQtdDes, aAluDes, cArquivo, cArqDel)
Local aCamposTR1  	:= JBL->(dbStruct())
Local cArqTRB1    	:= ""
Local aEstornaJCE	:= {}
Local aSx3Box     	:= RetSx3Box( Posicione("SX3", 2, "JBL_DIASEM", "X3CBox()" ),,, 1 )
Local cDiaSemana  	:= ""
Local cQuery      	:= ""
Local cEscDia     	:= ""
Local cCodIdent   	:= ""
Local nTamJBM     	:= TamSX3("JBM_CODIDE")[1]
Local lSemVagas   	:= .F.
Local lGradeOk    	:= .F.
Local nA          	:= 0
Local nB
Local nContAlunos 	:= 0
Local xConteudo
Local cMV_1DUP 		:= GetMV("MV_1DUP")
Local cChaveAnt
Local aAlunos 		:= {}
Local aCpos
Local nParcela
Local aAluBol		:= {}
Local lAC830Bol	  	:= ExistBlock("AC830Bol")
Local lA830TRBls	:= ExistBlock("AC830TRBLS")
Local cSeq          := ""
Local lGravaJC7     := .F.
Local nRec          := 0
Local lTraSohSUB 	:= .F.
Local lSequence     := JBE->( FieldPos("JBE_SEQ") ) > 0 .and. JC7->( FieldPos("JC7_SEQ") ) > 0
Local lmv_acdeltr   := GetNewPar('MV_ACDELTR',.F.)
Local cSeque  		:= ''
Local cSeek 		:= ''
Local cCurso		:= Posicione("JAH", 1 , xFilial("JAH") + cCurDes , "JAH_CURSO") 
Local cTipGrd		:= iif(JAF->( FieldPos("JAF_TIPGRD") ) > 0 ,Posicione("JAF", 1 , xFilial("JAF") + cCurso , "JAF_TIPGRD") , "1" ) 

ProcRegua( ( nQtdOri + nQtdDes ) * 3 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o Arquivo de Trabalho TRB1.                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aCamposTR1, { "TR1_NUMRA", "C", TamSX3("JBE_NUMRA")[1], 0 })

//criacao da situacao anterior da disciplina 
aAdd(aCamposTR1, { "TR1_SITDIS", "C", TamSX3("JC7_SITDIS")[1], 0 })
aAdd(aCamposTR1, { "TR1_SITUAC", "C", TamSX3("JC7_SITUAC")[1], 0 })

cArqTRB1 := CriaTrab(aCamposTR1, .T.)
dbUseArea(.T.,, cArqTRB1, "TRB1", .F., .F. )

IndRegua("TRB1",cArqTRB1,"TR1_NUMRA+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA",,,STR0029)  // "Criando Índice Temporário"


JBE->( dbSetOrder(3) )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Analisa se os alunos selecionados poderao ser transferidos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AcaLog( cArquivo, STR0068 )	//"Alunos da turma de origem selecionados pelo usuário com impedimento para transferência:"
for nA := 1 to len( aAluOri )
	IncProc( STR0069 )	//"Analisando grades dos alunos da turma de origem..."

	// Verifica se existe na JBE porque uma alteracao nos GETS depois de selecionar os alunos no MarkBrowse deixaria os
	// alunos do array incompativeis com a turma informada. Neste caso, os alunos serao desconsiderados.
	if ( JBE->( dbSeek( xFilial("JBE")+"1"+aAluOri[nA]+cCurOri+cPerOri+cHabOri+cTurOri ) .or. dbSeek( xFilial("JBE")+"2"+aAluOri[nA]+cCurOri+cPerOri+cHabOri+cTurOri ) ) ) .and. A830Grade( aAluOri[nA], cCurOri, cPerOri, cHabOri, cTurOri, cSubTurOri, cCurDes, cPerDes, cHabDes, cTurDes, cSubTurDes, cArquivo )
		aAdd( aAlunos, { aAluOri[nA], cCurOri, cPerOri, cHabOri, cTurOri, cCurDes, cPerDes, cHabDes, cTurDes, JBE->JBE_SITUAC, cSubTurOri, cSubTurDes } )
	endif
next nA

AcaLog( cArquivo, STR0066 )	//"Alunos da turma de destino selecionados pelo usuário com impedimento para transferência:"
for nA := 1 to len( aAluDes )
	IncProc( STR0067 )	//"Analisando grades dos alunos da turma de destino..."
	
	// Verifica se existe na JBE porque uma alteracao nos GETS depois de selecionar os alunos no MarkBrowse deixaria os
	// alunos do array incompativeis com a turma informada. Neste caso, os alunos serao desconsiderados.
	if ( JBE->( dbSeek( xFilial("JBE")+"1"+aAluDes[nA]+cCurDes+cPerDes+cHabDes+cTurDes ) .or. dbSeek( xFilial("JBE")+"2"+aAluDes[nA]+cCurDes+cPerDes+cHabDes+cTurDes ) ) ) .and. A830Grade( aAluDes[nA], cCurDes, cPerDes, cHabDes, cTurDes, cSubTurDes, cCurOri, cPerOri, cHabOri, cTurOri, cSubTurOri, cArquivo )
		aAdd( aAlunos, { aAluDes[nA], cCurDes, cPerDes, cHabDes, cTurDes, cCurOri, cPerOri, cHabOri, cTurOri, JBE->JBE_SITUAC, cSubTurDes, cSubTurOri } )
	endif
next nA

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Equaliza os arrays de alunos com a quantidade de alunos a transferir selecionada pelo usuario³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JBE->( dbSetOrder(2) )	// CODCUR+PERLET+TURMA

if nQtdOri > len( aAluOri )
	AcaLog( cArquivo, STR0064 )	//"Alunos da turma de origem selecionados pelo sistema com impedimento para transferência:"

	IncProc( STR0065 )	//"Selecionando demais alunos da turma de origem..."
	
	JBE->( dbSeek( xFilial("JBE")+cCurOri+cPerOri+cHabOri+cTurOri ) )
	while JBE->( !eof()  .and. JBE_FILIAL+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA == xFilial("JBE")+cCurOri+cPerOri+cHabOri+cTurOri ) .and. nQtdOri > len( aAluOri )
		if JBE->JBE_ATIVO$"12" .and. aScan( aAluOri, JBE->JBE_NUMRA ) == 0 .and. A830Grade( JBE->JBE_NUMRA, cCurOri, cPerOri, cHabOri, cTurOri, cSubTurOri, cCurDes, cPerDes, cHabDes, cTurDes, cSubTurDes, cArquivo )
			aAdd( aAluOri, JBE->JBE_NUMRA )
			aAdd( aAlunos, { JBE->JBE_NUMRA, cCurOri, cPerOri, cHabOri, cTurOri, cCurDes, cPerDes, cHabDes, cTurDes, JBE->JBE_SITUAC, cSubTurOri, cSubTurDes } )
		endif
		JBE->( dbSkip() )
	end
endif

if nQtdDes > len( aAluDes )
	AcaLog( cArquivo, STR0061 )	//'Alunos da turma de destino selecionados pelo sistema com impedimento para transferência:'

	IncProc( STR0062 )	//"Selecionando demais alunos da turma de destino..."

	JBE->( dbSeek( xFilial("JBE")+cCurDes+cPerDes+cHabDes+cTurDes ) )
	while JBE->( !eof()  .and. JBE_FILIAL+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA == xFilial("JBE")+cCurDes+cPerDes+cHabDes+cTurDes ) .and. nQtdDes > len( aAluDes )
		if JBE->JBE_ATIVO$"12" .and. aScan( aAluDes, JBE->JBE_NUMRA ) == 0 .and. A830Grade( JBE->JBE_NUMRA, cCurDes, cPerDes, cHabDes, cTurDes, cSubTurDes, cCurOri, cPerOri, cHabOri, cTurOri, cSubTurOri, cArquivo )
			aAdd( aAluDes, JBE->JBE_NUMRA )
			aAdd( aAlunos, { JBE->JBE_NUMRA, cCurDes, cPerDes, cHabDes, cTurDes, cCurOri, cPerOri, cHabOri, cTurOri, JBE->JBE_SITUAC, cSubTurDes, cSubTurOri } )
		endif
		JBE->( dbSkip() )
	end
endif

If ExistBlock("AC830Trans") 
	ExecBlock("AC830Trans",.F.,.F.,{ cCurOri, cPerOri, cHabOri, cTurOri,aAluOri, cCurDes, cPerDes, cHabDes, cTurDes, aAluDes  })
EndIf

//Verifica se eh somente uma transferencia de SUBTURMA
if AllTrim(cCurOri+cPerOri+cHabOri+cTurOri) == AllTrim(cCurDes+cPerDes+cHabDes+cTurDes) .and. AllTrim(cSubTurOri) <> AllTrim(cSubTurDes)
	lTraSohSUB := .T.
endif

for nA := 1 to len( aAlunos )
	IncProc( STR0063 )	//"Transferindo alunos..."
	
	aEstornaJCE := {}
	
	// Procura a JBE atual do aluno
	JBE->( dbSetOrder(3) )
	if JBE->( !dbSeek( xFilial("JBE")+"1"+aAlunos[nA,1]+aAlunos[nA,2]+aAlunos[nA,3]+aAlunos[nA,4]+aAlunos[nA,5] ) .and. !dbSeek( xFilial("JBE")+"2"+aAlunos[nA,1]+aAlunos[nA,2]+aAlunos[nA,3]+aAlunos[nA,4]+aAlunos[nA,5] ) )
		loop
	endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Controle de vagas na JAR e JBO³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	// So libera vagas na JAR se for curso/perlet/Habili diferentes
	if aAlunos[nA,2]+aAlunos[nA,3]+aAlunos[nA,4] <> aAlunos[nA,6]+aAlunos[nA,7]+aAlunos[nA,8]
		AcaVerJAR( aAlunos[nA,2], aAlunos[nA,3], aAlunos[nA,4] , if( aAlunos[nA,10] == "1", 2, 5 ) )
	endif
	
	if AllTrim(cCurOri+cPerOri+cHabOri+cTurOri) <> AllTrim(cCurDes+cPerDes+cHabDes+cTurDes)
		// Libera vagas na JBO.
		AcaVerJBO( aAlunos[nA,2], aAlunos[nA,3], aAlunos[nA,4], aAlunos[nA,5], if( aAlunos[nA,10] == "1", 2, 5 ) )
	endif

	
	if !lTraSohSUB //Se nao for somente transferencia de SUBTURMA, cria JBE

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava o novo registro no JBE com a nova turma.               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCpos := {}
		for nB := 1 To JBE->( FCount() )
			aAdd( aCpos, JBE->( FieldGet(nB) ) )
		next nB
			
		if lSequence
			cSeq:= ACSequence(aAlunos[nA,1], aAlunos[nA,6], aAlunos[nA,7], aAlunos[nA,9], aAlunos[nA,8])
		endif
			                                                                                          		
		RecLock("JBE", .T.)
		
		For nB := 1 To JBE->( FCount() )
			If  JBE->( FieldName(nB) ) == "JBE_CODCUR"
				JBE->JBE_CODCUR := aAlunos[nA,6]
			ElseIf JBE->( FieldName(nB) ) == "JBE_PERLET"
				JBE->JBE_PERLET := aAlunos[nA,7]
			ElseIf JBE->( FieldName(nB) ) == "JBE_HABILI"
				JBE->JBE_HABILI := aAlunos[nA,8]
			ElseIf JBE->( FieldName(nB) ) == "JBE_TURMA"
				JBE->JBE_TURMA  := aAlunos[nA,9]  		
			ElseIf lSubTurma .and. JBE->( FieldName(nB) ) == "JBE_SUBTUR"
				JBE->JBE_SUBTUR := aAlunos[nA,12]  		
			ElseIf JBE->( Fieldname(nB) ) == "JBE_SEQ" 		    
		        JBE->JBE_SEQ    := cSeq
			ElseIf JBE->( Fieldname(nB) ) == "JBE_ANOLET" 		    
				JBE->JBE_ANOLET := Posicione("JAR",1,xFilial("JAR")+aAlunos[nA,6]+aAlunos[nA,7]+aAlunos[nA,8], "JAR_ANOLET")
			ElseIf JBE->( Fieldname(nB) ) == "JBE_PERIOD" 		    
				JBE->JBE_PERIOD := Posicione("JAR",1,xFilial("JAR")+aAlunos[nA,6]+aAlunos[nA,7]+aAlunos[nA,8], "JAR_PERIOD")
			ElseIf JBE->( FieldName(nB) ) == "JBE_DTSITU"
				JBE->JBE_DTSITU := dDataBase
            Else
				JBE->( FieldPut( nB, aCpos[nB] ) )			
			EndIf
		Next nB
		
		JBE->( msUnLock() )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Caso o parametro deleta historico seja .T., deixa o campo JBE_DTSITU em branco³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if lmv_acdeltr
			RecLock('JBE',.F.)
			JBE->JBE_DTSITU := stod('  /  /  ')
			JBE->(msUnlock())	
		endif
		
	else
		if lSequence
			cSeq := JBE->JBE_SEQ
		endif
	endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava no Log dos registros deletados os dados do aluno e do  ³
	//³ curso.                                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AcaLog( cArqDel, STR0033 + JBE->JBE_NUMRA + " - " + Posicione("JA2",1,xFilial("JA2") + JBE->JBE_NUMRA, "JA2_NOME" ) )  // "Aluno         : "
	AcaLog( cArqDel, STR0034 + aAlunos[nA,2] + " - " + PadR( Posicione("JAH",1,xFilial("JAH") + aAlunos[nA,2], "JAH_DESC" ), 50 ) + Space(5) + STR0035 + aAlunos[nA,3] + Space(5) + STR0047 + aAlunos[nA,4] + Space(5)+ STR0036 + aAlunos[nA,5] ) // "Curso Vigente : " # "Período Letivo : " # "Turma : "
	lLogDel := .T.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui o JC7 da turma antiga, estornando as vagas de cada    ³
	//³ disciplina.                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	if JC7->(FieldPos('JC7_SEQ')) > 0
 		//Coleta o numero da seq maior.
	 	cQuery := "SELECT MAX(JC7_SEQ) SEQ FROM " + retsqlname('JC7')
		cQuery += " WHERE JC7_FILIAL = '" + xFilial('JC7') + "' " 
		cQuery += " AND JC7_NUMRA = '" + aAlunos[nA,1] + "' " 
		cQuery += " AND JC7_CODCUR = '" + aAlunos[nA,2] + "' " 
		cQuery += " AND JC7_PERLET = '" + aAlunos[nA,3] + "' " 
		cQuery += " AND JC7_HABILI = '" + aAlunos[nA,4] + "' " 
		cQuery += " AND JC7_TURMA = '" + aAlunos[nA,5] + "' " 
		if lSubTurma .and. !Empty(alltrim(cSubTurDes))
		   	cQuery += " AND JC7_SUBTUR = '" + cSubTurDes + "' " 
		endif */                                                     
		cQuery += " AND D_E_L_E_T_ <> '*' " 	 	
    	cQuery := ChangeQuery(cQuery)
	    iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	 	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TCQ", .F., .F. )
	 	cSeque := TCQ->SEQ 
   	    iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	endif
	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Coleta as disciplinas do aluno³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cQuery := " SELECT * FROM " + retsqlname('JC7')
	cQuery += " WHERE JC7_FILIAL = '" + xFilial('JC7') + "' " 
	cQuery += " AND JC7_NUMRA = '" + aAlunos[nA,1] + "' " 
	cQuery += " AND JC7_CODCUR = '" + aAlunos[nA,2] + "' " 
	cQuery += " AND JC7_PERLET = '" + aAlunos[nA,3] + "' " 
	cQuery += " AND JC7_HABILI = '" + aAlunos[nA,4] + "' " 
	cQuery += " AND JC7_TURMA = '" + aAlunos[nA,5] + "' " 
	if lSubTurma .and. !Empty(alltrim(cSubTurDes))
	   	cQuery += " AND JC7_SUBTUR = '" + cSubTurDes + "' " 
	endif                                                     
	if JC7->(FieldPos('JC7_SEQ')) > 0
		cQuery += " AND JC7_SEQ = '" + cSeque + "' "
	endif
	cQuery += " AND D_E_L_E_T_ <> '*' "
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
 	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TCQ", .F., .F. ) 
	TCQ->(dbGoTop())
	
		
	While TCQ->(!EOF()) 
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa o Arquivo JAS.                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cEscDia := Posicione("JAS",2,xFilial("JAS") + cCurOri + cPerOri + cHabOri + TCQ->JC7_DISCIP,"JAS_ESCDIA")
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a vaga da disciplina ja foi estornada.           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cEscDia == "1" .Or. Empty( aScan( aEstornaJCE, { |x| x[1]+x[2]+x[3]+x[4]+x[5] == TCQ->( JC7_DISCIP+JC7_CODLOC+JC7_CODPRE+JC7_ANDAR+JC7_CODSAL ) }))
			
			aAdd( aEstornaJCE, { TCQ->JC7_DISCIP, TCQ->JC7_CODLOC, TCQ->JC7_CODPRE, TCQ->JC7_ANDAR, TCQ->JC7_CODSAL } )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Cancela a reserva ou matricula no JCE da turma antiga.       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AcaVerJCE( aAlunos[nA,2], aAlunos[nA,3], aAlunos[nA,4], aAlunos[nA,5], TCQ->JC7_DISCIP, TCQ->JC7_CODLOC, TCQ->JC7_CODPRE, TCQ->JC7_ANDAR, TCQ->JC7_CODSAL, TCQ->JC7_DIASEM, TCQ->JC7_HORA1, TCQ->JC7_HORA2, if( JBE->JBE_SITUAC == "1", 2, 5) )
		EndIf
		
		cDiaSemana := Upper(AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] == TCQ->JC7_DIASEM } )][3] ))
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Para disciplinas cursadas em outra turma, apenas atualiza a turma atual ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if !Empty( TCQ->JC7_OUTCUR )
			if JC7->(FieldPos('JC7_SEQ')) > 0
				cSeek := xFilial('JC7')+TCQ->JC7_NUMRA+TCQ->JC7_CODCUR+TCQ->JC7_PERLET+TCQ->JC7_HABILI+TCQ->JC7_TURMA+TCQ->JC7_DISCIP+TCQ->JC7_CODLOC+TCQ->JC7_CODPRE+TCQ->JC7_ANDAR+TCQ->JC7_CODSAL+TCQ->JC7_DIASEM+TCQ->JC7_HORA1+cSeque
			else
				cSeek := xFilial('JC7')+TCQ->JC7_NUMRA+TCQ->JC7_CODCUR+TCQ->JC7_PERLET+TCQ->JC7_HABILI+TCQ->JC7_TURMA+TCQ->JC7_DISCIP+TCQ->JC7_CODLOC+TCQ->JC7_CODPRE+TCQ->JC7_ANDAR+TCQ->JC7_CODSAL+TCQ->JC7_DIASEM+TCQ->JC7_HORA1
			endif               
			
			JC7->(dbSetOrder(1))
			if JC7->(dbSeek(cSeek))
				RecLock("JC7", .F.)
				JC7->JC7_CODCUR := aAlunos[nA,6]
				JC7->JC7_PERLET := aAlunos[nA,7]
				JC7->JC7_HABILI := aAlunos[nA,8]
				JC7->JC7_TURMA  := aAlunos[nA,9]
				If lSubTurma
					JC7->JC7_SUBTUR := aAlunos[nA,12]
				EndIf
	
				JC7->( msUnLock() )
			endif
			//nRec:= JC7->(Recno())
			//aArea := JC7->(getArea())
			
			cChaveAnt := xFilial("JC7")+TCQ->( JC7_CURORI+JC7_PERORI+JC7_HABORI+JC7_TURORI+JC7_DISORI )
			JC7->(dbSetOrder(2))
			if JC7->( dbSeek( cChaveAnt ) )
				while JC7->( JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA ) == cChaveAnt
					RecLock("JC7", .F.)
					JC7->JC7_CURDP := aAlunos[nA,6]
					JC7->JC7_PERDP := aAlunos[nA,7]
					JC7->JC7_HABDP := aAlunos[nA,8]
					JC7->JC7_TURDP := aAlunos[nA,9]
					JC7->( msUnLock() )
					JC7->( dbSkip() )
				end
			endif       
			//RestArea(aArea)
			/*If lSubTurma      
				DbGoTo(nRec)
			EndIf*/
		else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava os dados da disciplina no Log dos registros deletados. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AcaLog( cArqDel, STR0037 + TCQ->JC7_DISCIP + " - " + Posicione("JAE",1,xFilial("JAE") + TCQ->JC7_DISCIP,"JAE_DESC") )  // "Disciplina    : "
			AcaLog( cArqDel, STR0038 + TCQ->JC7_SITDIS + " - " + Tabela("F3", TCQ->JC7_SITDIS, .F.) )  // "Situação      : "
			AcaLog( cArqDel, STR0039 + TCQ->JC7_CODLOC + " - " + Posicione("JA3",1,xFilial("JA3") + TCQ->JC7_CODLOC,"JA3_DESLOC") + Space(5) + STR0040 + TCQ->JC7_CODPRE + Space(5) + STR0041 + TCQ->JC7_ANDAR + Space(5) + STR0042 + TCQ->JC7_CODSAL) // "Local         : " # "Prédio : " # "Andar : " # "Sala : "
			AcaLog( cArqDel, STR0043 + cDiaSemana + Space(5) + STR0044 + JC7->JC7_HORA1 + Space(5) + STR0045 + TCQ->JC7_HORA2) // "Dia da semana : " # "Hora 1 : " # "Hora 2 : "
			AcaLog( cArqDel, "" )
			lLogDel := .T.
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Altera a JC7_SITUAC da turma antiga.                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if JC7->(FieldPos('JC7_SEQ')) > 0
				cSeek := xFilial('JC7')+TCQ->JC7_NUMRA+TCQ->JC7_CODCUR+TCQ->JC7_PERLET+TCQ->JC7_HABILI+TCQ->JC7_TURMA+TCQ->JC7_DISCIP+TCQ->JC7_CODLOC+TCQ->JC7_CODPRE+TCQ->JC7_ANDAR+TCQ->JC7_CODSAL+TCQ->JC7_DIASEM+TCQ->JC7_HORA1+cSeque
			else
				cSeek := xFilial('JC7')+TCQ->JC7_NUMRA+TCQ->JC7_CODCUR+TCQ->JC7_PERLET+TCQ->JC7_HABILI+TCQ->JC7_TURMA+TCQ->JC7_DISCIP+TCQ->JC7_CODLOC+TCQ->JC7_CODPRE+TCQ->JC7_ANDAR+TCQ->JC7_CODSAL+TCQ->JC7_DIASEM+TCQ->JC7_HORA1
			endif
			
			JC7->(dbSetOrder(1))
			if JC7->(dbSeek(cSeek))
				RecLock("JC7", .F.)
				If !lmv_acdeltr
					JC7->JC7_SITDIS := '008' //"Transferido"			
					JC7->JC7_SITUAC := '9'   //"Cancelado"
				else
					JC7->(dbDelete())
				endif
				JC7->( MsUnLock() )
			endif
		endif
		 	
		TCQ->(dbSkip())
	EndDo
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)


                                       
	if JBE->(FieldPos('JBE_SEQ')) > 0
 		//Coleta o numero da seq maior.
	 	cQuery := "SELECT MAX(JBE_SEQ) SEQ FROM " + retsqlname('JBE')
		cQuery += " WHERE JBE_FILIAL = '" + xFilial('JBE') + "' " 
		cQuery += " AND JBE_NUMRA = '" + aAlunos[nA,1] + "' " 
		cQuery += " AND JBE_CODCUR = '" + aAlunos[nA,6] + "' " 
		cQuery += " AND JBE_PERLET = '" + aAlunos[nA,7] + "' " 
		cQuery += " AND JBE_HABILI = '" + aAlunos[nA,8] + "' " 
		cQuery += " AND JBE_TURMA = '" + aAlunos[nA,9] + "' " 
		if lSubTurma .and. !Empty(alltrim(cSubTurDes))
		   	cQuery += " AND JBE_SUBTUR = '" + cSubTurDes + "' " 
		endif */                                                     
		cQuery += " AND D_E_L_E_T_ <> '*' " 	 	
    	cQuery := ChangeQuery(cQuery)
	    iif(Select('TBE')>0,TCQ->(dbCloseArea()),Nil)
	 	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TBE", .F., .F. )
	 	cSeque := TBE->SEQ 
   	    iif(Select('TBE')>0,TBE->(dbCloseArea()),Nil)
	endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Le o Arquivo de Trabalho TRB1 p/ gravar o JC7 da nova turma. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
	TRB1->( dbSeek( aAlunos[nA,1]) )

	while TRB1->(!eof()) .AND. alltrim(TRB1->TR1_NUMRA) == alltrim(aAlunos[nA,1]) .AND. alltrim(TRB1->JBL_CODCUR) == alltrim(aAlunos[nA,6]);
			.AND. alltrim(TRB1->JBL_PERLET) == alltrim(aAlunos[nA,7])   .AND. alltrim(TRB1->JBL_HABILI) == alltrim(aAlunos[nA,8]);
			.AND. alltrim(TRB1->JBL_TURMA) == alltrim(aAlunos[nA,9])

	  dbSelectArea("JC7")
	  DbSetOrder(1)	
	  lSeek :=  JC7->(DbSeek(xfilial()+ TRB1->TR1_NUMRA + TRB1->JBL_CODCUR + TRB1->JBL_PERLET + TRB1->JBL_HABILI ;
	  								  + TRB1->JBL_TURMA + TRB1->JBL_CODDIS + TRB1->JBL_CODLOC + TRB1->JBL_CODPRE ; 
   	  						          + TRB1->JBL_ANDAR + TRB1->JBL_CODSAL+ TRB1->JBL_DIASEM + TRB1->JBL_HORA1 + iif(lSequence,cSeque,"")  ))
 	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava os Itens da Alocacao do Aluno.                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lSubTurma 
		   If Empty(TRB1->JBL_SUBTUR)
		   	   lGravaJC7 := .T.
		   ElseIf TRB1->JBL_SUBTUR == aAlunos[nA,12]
		       lGravaJc7 := .T.      
		   EndIf
		Else
		   lGravaJC7 := .T.
		EndIf
		
		If lGravaJC7
			RecLock("JC7", !lSeek )
			
			JC7->JC7_FILIAL := xFilial("JC7")
			JC7->JC7_NUMRA  := aAlunos[nA,1]
			JC7->JC7_CODCUR := aAlunos[nA,6]
			JC7->JC7_PERLET := aAlunos[nA,7]
			JC7->JC7_HABILI := aAlunos[nA,8]
			JC7->JC7_TURMA  := aAlunos[nA,9]
	
			// "Sub-turma MC" Provavelmente devemos gravar JC7->JC7_SUBTUR := TRB1->JBL_SUBTUR
			If lSubTurma
				JC7->JC7_SUBTUR := TRB1->JBL_SUBTUR 			//aAlunos[nA,12]
			EndIf
	
			// verifica se o temporario esta trazendo a situacao anterior ( <> de matriculado )
			JC7->JC7_SITDIS := iif( Empty(TRB1->TR1_SITDIS) ,  "010" , TRB1->TR1_SITDIS )
			JC7->JC7_SITUAC := iif( Empty(TRB1->TR1_SITDIS) ,  "1"   , TRB1->TR1_SITUAC ) 
	
			JC7->JC7_DIASEM := TRB1->JBL_DIASEM
			JC7->JC7_HORA1  := TRB1->JBL_HORA1
			JC7->JC7_HORA2  := TRB1->JBL_HORA2
			JC7->JC7_DISCIP := TRB1->JBL_CODDIS
			JC7->JC7_CODPRF := TRB1->JBL_MATPRF
			JC7->JC7_CODLOC := TRB1->JBL_CODLOC
			JC7->JC7_CODPRE := TRB1->JBL_CODPRE
			JC7->JC7_ANDAR  := TRB1->JBL_ANDAR
			JC7->JC7_CODSAL := TRB1->JBL_CODSAL
			JC7->JC7_CODHOR := TRB1->JBL_CODHOR
			JC7->JC7_CODPR2 := TRB1->JBL_MATPR2
			JC7->JC7_CODPR3 := TRB1->JBL_MATPR3
			JC7->JC7_CODPR4 := TRB1->JBL_MATPR4
			JC7->JC7_CODPR5 := TRB1->JBL_MATPR5
			JC7->JC7_CODPR6 := TRB1->JBL_MATPR6
			JC7->JC7_CODPR7 := TRB1->JBL_MATPR7
			JC7->JC7_CODPR8 := TRB1->JBL_MATPR8
			
			if lSequence
			    JC7->JC7_SEQ    := cSeque
			endif
			
			If cTipGrd == "2" .AND. JC7->( FieldPos( "JC7_AULA" ) ) > 0    
				JC7->JC7_AULA :=  TRB1->JBL_ITEM 
			Endif	
			
			JC7->( MsUnLock() )
		EndIf
	
		lGravaJC7 := .F.
		TRB1->( dbSkip() )
	endDo
	
	if lExistJI6 //grava modelo de componentes
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Varre a tabela JI3 buscando os componentes do curso      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
		dbSelectArea("JI3")
		dbSetOrder(2) //ORDEM: JI3_FILIAL+JI3_CODCUR+JI3_COMP		
		JI3->(dbSeek(xFilial("JI3") + aAlunos[nA,6]))
		JI6->( dbSetOrder(1) ) // JI6_FILIAL+JI6_NUMRA+JI6_CODCUR+JI6_COMP

		While !JI3->(Eof()) .And. JI3->JI3_FILIAL+JI3->JI3_CODCUR == xFilial("JI3")+aAlunos[nA,6]
			if !JI6->( msSeek( xFilial("JI6")+aAlunos[nA,1]+aAlunos[nA,6]+JI3->JI3_COMP ))
				RecLock("JI6", .T.)
				JI6->JI6_FILIAL := xFilial("JI6")
				JI6->JI6_NUMRA  := aAlunos[nA,1]
				JI6->JI6_CODCUR := aAlunos[nA,6]
				JI6->JI6_COMP	:= JI3->JI3_COMP   
				
				If JI3->JI3_FILIAL+JI3->JI3_CODCUR+JI3->JI3_PERLET+JI3->JI3_HABILI == xFilial("JI3")+aAlunos[nA,6]+aAlunos[nA,7]+aAlunos[nA,8]
					JI6->JI6_SITUAC := "1" 	//1-Cursando
				Else 
					JI6->JI6_SITUAC := "A" 	//A-A Cursar						
				EndIf	
						
				JI6->(MsUnLock()) 
			endif
			JI3->(DbSkip())
		EndDo   
		
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava no Log dos registros deletados o separador entre os    ³
	//³ alunos.                                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AcaLog( cArqDel, __PrtThinLine() )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta a variavel com o codigo de identificacao do aluno no   ³
	//³ Arquivo JBM.                                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCodIdent := PadR( aAlunos[nA,1], nTamJBM )
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Altera o Arquivo JBM, caso exista.                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JBM->( dbSetOrder(2) )
	if JBM->( dbSeek( xFilial("JBM") + cCodIdent + "2" + aAlunos[nA,2] + aAlunos[nA,3] + aAlunos[nA,4] + aAlunos[nA,5] ) )
		RecLock("JBM", .F.)
		
		JBM->JBM_CURSO  := aAlunos[nA,6]
		JBM->JBM_PERLET := aAlunos[nA,7]
		JBM->JBM_HABILI := aAlunos[nA,8]
		JBM->JBM_TURMA  := aAlunos[nA,9]
		
		JBM->( MsUnLock() )
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Altera a JBE da turma antiga.                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JBE->( dbSetOrder(3) )
	if JBE->( dbSeek( xFilial("JBE")+"1"+aAlunos[nA,1]+aAlunos[nA,2]+aAlunos[nA,3]+aAlunos[nA,4]+aAlunos[nA,5] ) .or. dbSeek( xFilial("JBE")+"2"+aAlunos[nA,1]+aAlunos[nA,2]+aAlunos[nA,3]+aAlunos[nA,4]+aAlunos[nA,5] ) )
		RecLock("JBE", .F.)
		if lTraSohSUB //Se for somente transferencia de SUBTURMA, atualiza a subturma da JBE
			If lSubTurma
				JBE->JBE_SUBTUR := aAlunos[nA,12]
			EndIf
		else
			if !lmv_acdeltr
				JBE->JBE_ATIVO := '3'
				JBE->JBE_DTSITU:= dDatabase
			else
				JBE->(dbDelete())
			endif
		endif
		JBE->( MsUnLock() )
	endif
     
    //Ponto de entrada executado apos a gravacao da nova JBE e JC7 e atualizacao da JBE e JC7 antiga
	if ExistBlock('AC830Proc')
		ExecBlock("AC830Proc",.F.,.F.,{ cCurOri, cPerOri, cHabOri, cTurOri, aAluOri, cCurDes, cPerDes, cHabDes, cTurDes, aAluDes  })
	endif


	if lExistJI6 .and. aAlunos[nA,2] <> aAlunos[nA,6]
		JI6->( dbSetOrder(1) ) // JI6_FILIAL+JI6_NUMRA+JI6_CODCUR+JI6_COMP
		if JI6->( dbSeek( xFilial("JI6")+aAlunos[nA,1]+cCurOri ))
			while JI6->( JI6_FILIAL+JI6_NUMRA+JI6_CODCUR) == xFilial("JI6")+aAlunos[nA,1]+cCurOri .and. JI6->(!eof())
				RecLock("JI6", .F.)
				JI6->( dbDelete() )
				JI6->( MsUnLock() )
				JI6->( dbSkip() )
			enddo
		endif
	endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui os títulos da turma antiga.                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if aAlunos[nA,2]+aAlunos[nA,3]+aAlunos[nA,4] <> aAlunos[nA,6]+aAlunos[nA,7]+aAlunos[nA,8]

		JBE->( dbSetOrder(1) )
		SE1->( dbOrderNickName("SE116") )	// Ordem: RA + Vencimento + Prefixo
	
		/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se achar titulos, caso estejam 'Em aberto', exclui; caso contrario,³
		//³atualiza o E1_NRDOC.                                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		SE1->( dbSeek( xFilial("SE1") + aAlunos[nA,1] ) )
		while SE1->( !eof() .and. E1_FILIAL+E1_NUMRA == xFilial("SE1")+aAlunos[nA,1] )
			If Substr(SE1->E1_NRDOC,1,TamSX3("JBE_CODCUR")[1] + TamSX3("JBE_PERLET")[1]) == aAlunos[nA,2]+aAlunos[nA,3]
				if Empty( SE1->E1_VALLIQ ) .and. ( !lTPParc .or. ( lTPParc .and. Posicione("JAH", 1, xFilial("JAH")+Substr(SE1->E1_NRDOC,1,TamSX3("JBE_CODCUR")[1]), "JAH_TPPARC") != "2" ) )
					If ACCanExBol()
						If val(SE1->E1_PARCELA) == 0
							if cMV_1DUP == "1"
								nParcela := ASC(SE1->E1_PARCELA)-55
							Else
								nParcela := ASC(SE1->E1_PARCELA)-64
							EndIf
						Else
							nParcela := val(SE1->E1_PARCELA)
						EndIf
						SE1->(RecLock("SE1",.F.))
						SE1->(dbDelete())
						SE1->(MsUnLock())
						
						If nParcela > 0 .and. nParcela <= Len( JBE->JBE_BOLETO ) .and. JBE->( dbSeek(xFilial("JBE")+aAlunos[nA,1]+aAlunos[nA,6]+aAlunos[nA,7]+aAlunos[nA,8]+aAlunos[nA,9]))
							JBE->(RecLock("JBE",.F.))
							JBE->JBE_BOLETO := Substr(JBE->JBE_BOLETO,1,nParcela-1)+" "+Substr(JBE->JBE_BOLETO,nParcela+1)
							JBE->(MsUnLock())
						EndIf
						If aScan( aAluBol, { |x| x[1] + x[2] + x[3] + x[4] + x[5] == JBE->(JBE_NUMRA + JBE_CODCUR + JBE_PERLET + JBE_HABILI + JBE_TURMA) }) == 0
							aAdd( aAluBol, { JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET , JBE->JBE_HABILI , JBE->JBE_TURMA} )
						Endif
					Else
						SE1->(RecLock("SE1",.F.))
						SE1->E1_NRDOC := aAlunos[nA,6]+aAlunos[nA,7]
						SE1->(MsUnLock())					
					Endif
				Else
					SE1->(RecLock("SE1",.F.))
					SE1->E1_NRDOC := aAlunos[nA,6]+aAlunos[nA,7]
					SE1->(MsUnLock())
				EndIf
			EndIf
			SE1->( dbSkip() )
		end
	endif
	
	JAH->(dbSetOrder(1))
	JAH->(dbSeek(xFilial('JAH')+alltrim(cCurOri)))
	if lTPParc .and. alltrim(JAH->JAH_TPPARC) == '2' //Formas de Pagamento
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza as parcelas de plano de pagamento associado ao aluno para o Cur. Vig. e Periodo Letivo.    ³
		//|Somente quando curso + perlet + habili de origem forem diferentes do curso + perlet + habili destino³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (alltrim(aAlunos[nA,2]) + alltrim(aAlunos[nA,3]) + alltrim(aAlunos[nA,4]) != alltrim(aAlunos[nA,6]) + alltrim(aAlunos[nA,7]) + alltrim(aAlunos[nA,8])) 
	   		Ac830Plan(aAlunos[nA,1], aAlunos[nA,2], aAlunos[nA,6], aAlunos[nA,3], aAlunos[nA,7], aAlunos[nA,4], aAlunos[nA,8])
		endif
	endif
	If lAC830Bol
		ExecBlock( "Ac830Bol", .F., .F., {aAlunos[nA,1], aAlunos[nA,2], aAlunos[nA,3], aAlunos[nA,4], aAlunos[nA,5], aAlunos[nA,6], aAlunos[nA,7], aAlunos[nA,8], aAlunos[nA,9] } )
	Endif
	/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³PE para permitir customizacoes referentes a bolsa de estudos³
	//³(transferencias, porcentagens, etc)                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	If aAlunos[nA,2] <> aAlunos[nA,6]
		If lA830TRBls
			ExecBlock("AC830TrBlS", .F., .F., {aAlunos[nA,1], aAlunos[nA,2], aAlunos[nA,6] } )
		Endif
	Endif
next nA

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a chamada para geracao de boletos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
For nA := 1 To Len(aAluBol)
	AC680Bolet(,,aAluBol[nA,1],aAluBol[nA,1],aAluBol[nA,2],aAluBol[nA,2],,aAluBol[nA,3],aAluBol[nA,5],,,,,,,aAluBol[nA,4])
Next nA

ACM010Rec( cCurOri, cPerOri, cTurOri, cHabOri,,,, cSubTurOri )

ACM010Rec( cCurDes, cPerDes, cTurDes, cHabDes,,,, cSubTurDes  )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe ainda aluno na turma antiga. Caso nao     ³
//³ exista, os registros da turma antiga serao excluidos.        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JBE->( dbSetOrder(2) )
If JBE->( !dbSeek( xFilial("JBE") + cCurOri + cPerOri + cHabOri + cTurOri ) ) .and. Aviso( STR0087, STR0088+CRLF+CRLF+STR0089, {STR0090,STR0091}, 2 ) == 1
	A830ExcLanc( "JAU", 2, xFilial("JAU") + cCurOri + cPerOri + cHabOri + cTurOri, "JAU_FILIAL + JAU_CODCUR + JAU_PERLET + JAU_HABILI + JAU_TURMA" )
	A830ExcLanc( "JAT", 2, xFilial("JAT") + cCurOri + cPerOri + cHabOri + cTurOri, "JAT_FILIAL + JAT_CODCUR + JAT_PERLET + JAT_HABILI + JAT_TURMA" )
	A830ExcLanc( "JCE", 1, xFilial("JCE") + cCurOri + cPerOri + cHabOri + cTurOri, "JCE_FILIAL + JCE_CODCUR + JCE_PERLET + JCE_HABILI + JCE_TURMA" )
	A830ExcLanc( "JD2", 1, xFilial("JD2") + cCurOri + cPerOri + cHabOri + cTurOri, "JD2_FILIAL + JD2_CODCUR + JD2_PERLET + JD2_HABILI + JD2_TURMA" )
	A830ExcLanc( "JBL", 1, xFilial("JBL") + cCurOri + cPerOri + cHabOri + cTurOri, "JBL_FILIAL + JBL_CODCUR + JBL_PERLET + JBL_HABILI + JBL_TURMA" )
	A830ExcLanc( "JBK", 1, xFilial("JBK") + cCurOri + cPerOri + cHabOri + cTurOri, "JBK_FILIAL + JBK_CODCUR + JBK_PERLET + JBK_HABILI + JBK_TURMA" )
	A830ExcLanc( "JDA", 1, xFilial("JDA") + cCurOri + cPerOri + cHabOri + cTurOri, "JDA_FILIAL + JDA_CODCUR + JDA_PERLET + JDA_HABILI + JDA_TURMA" )
	A830ExcLanc( "JD9", 1, xFilial("JD9") + cCurOri + cPerOri + cHabOri + cTurOri, "JD9_FILIAL + JD9_CODCUR + JD9_PERLET + JD9_HABILI + JD9_TURMA" )
	A830ExcLanc( "JBO", 1, xFilial("JBO") + cCurOri + cPerOri + cHabOri + cTurOri, "JBO_FILIAL + JBO_CODCUR + JBO_PERLET + JBO_HABILI + JBO_TURMA" )    
Else

If ExistBlock( "AC830Msg" )  //PE para geracao de uma mensagem no momento da Transferencia de Turma
	ExecBlock("AC830Msg",.F.,.F.)// caso haja alunos com Status diferentes de Ativo.
Endif

Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha os Arquivos de Trabalho.                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRB1->( dbCloseArea() )
FErase(cArqTRB1 + GetDBExtension())
FErase(cArqTRB1 + OrdBagExt())

dbSelectArea("JBE")

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A830Grade  ³ Autor ³ Marcos Cesar        ³ Data ³ 14/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Compara a grade curricular da nova turma com a grade atual ³±±
±±³          ³ do aluno, realizando as reservas de vaga.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := A830Grade(ExpC1, ExpC2, ExpC3, ExpC4, ExpC5,      ³±±
±±³          ³                    ExpC6, ExpC7)                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Codigo do curso vigente de origem                  ³±±
±±³          ³ ExpC2 : Periodo Letivo de origem                           ³±±
±±³          ³ ExpC3 : Turma de origem                                    ³±±
±±³          ³ ExpC4 : Codigo do curso vigente de destino                 ³±±
±±³          ³ ExpC5 : Periodo Letivo de destino                          ³±±
±±³          ³ ExpC6 : Turma de origem                                    ³±±
±±³          ³ ExpC7 : Nome do Arquivo de Log                             ³±±
±±³          ³ ExpL1 : Indica se as vagas no Arquivo JBO esgotaram        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 : Indica se esta Ok (.T.) ou nao (.F.)               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa830                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A830Grade(cNumRA,cCurOri,cPerOri,cHabOri,cTurOri,cSubTurOri,cCurDes,cPerDes,cHabDes,cTurDes,cSubTurDes,cArquivo)
Local aSx3Box     := RetSx3Box( Posicione("SX3", 2, "JBL_DIASEM", "X3CBox()" ),,, 1 )
Local aVagasJCE   := {}
Local cFolderName := ""
Local cCampoTRB1  := ""
Local lAlunoOk    := .T.
Local nA          := 0
Local cAnoPerDes  := ""
Local nRecJBL
Local cHora1
Local cHora2
Local dData1
Local dData2
Local aDiscip     := {}   
Local nPos        := 0
Local lAnaConfli  := .T.

JAR->( dbSetOrder(1) )
JAR->( dbSeek( xFilial("JAR")+cCurDes+cPerDes+cHabDes ) )

dbSelectArea("JBL")
JBL->( dbSetOrder(1) )
JBL->( dbSeek( xFilial("JBL")+cCurDes+cPerDes+cHabDes+cTurDes ) )
while JBL->(!eof()) .and. JBL->(JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA) == xFilial("JBL")+cCurDes+cPerDes+cHabDes+cTurDes
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa a Grade Curricular do curso vigente da turma de destino.         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JAS->( dbSetOrder(2) )
	if JAS->( !dbSeek( xFilial("JAS")+cCurDes+cPerDes+cHabDes+JBL->JBL_CODDIS ) .or. JAS->JAS_ESCDIA == "1" )
		JBL->( dbSkip() )
		Loop
	EndIf

	// Se a disciplina for optativa, so matricula caso o aluno ja esteja vinculado a disciplins
	if JAS->JAS_TIPO == "2"
		JC7->( dbSetOrder(1) )
		if JC7->( !dbSeek( xFilial("JC7")+cNumRA+cCurOri+cPerOri+cHabOri+cTurOri+JBL->JBL_CODDIS ) )
			JBL->( dbSkip() )
			Loop
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se a disciplina esta dispensada/cancelada/etc nao realiza analise de conflito de horario³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JC7->(dbSetOrder(1))
	if JC7->(dbSeek(xFilial('JC7')+cNumRA+cCurOri+cPerOri+cHabOri+cTurOri+JBL->JBL_CODDIS ))
	 	if !(alltrim(JC7->JC7_SITDIS) $ "001|002|010")
	 		lAnaConfli := .F.   //Nao Analisa conflito horario
	 	else 
	 		lAnaConfli := .T.   //Analisa conflito horario
	 	endif 
	endif	
		
	dData1 := JBL->JBL_DATA1
	dData2 := JBL->JBL_DATA2
	cHora1 := JBL->JBL_HORA1
	cHora2 := JBL->JBL_HORA2
	
	JC7->( dbSetOrder(12) )
	JC7->( dbSeek( xFilial("JC7")+cNumRA+cCurOri+cPerOri+cHabOri+cTurOri+JBL->JBL_DIASEM ) )
	
	While JC7->(!eof()) .and. JC7->(JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DIASEM) == xFilial("JC7")+cNumRA+cCurOri+cPerOri+cHabOri+cTurOri+JBL->JBL_DIASEM
		if Empty( JC7->JC7_OUTCUR ) .or. JC7->JC7_SITUAC$"789A"
			AADD( aDiscip, { JC7->JC7_DISCIP, JC7->JC7_SITDIS, JC7->JC7_SITUAC } )
			JC7->( dbSkip() )
			Loop
		endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se nao dispensada, verifica se existe conflito de horario.                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nRecJBL := JBL->( Recno() )
		JBL->( dbSeek( xFilial("JBL")+JC7->( JC7_OUTCUR+JC7_OUTPER+JC7_OUTHAB+JC7_OUTTUR+JC7_DISCIP ) ) )
		
		if lAnaConfli .and. ACConflit( cHora1, cHora2, JC7->JC7_HORA1, JC7->JC7_HORA2, JC7->JC7_DIASEM, JC7->JC7_DIASEM, dData1, dData2, JBL->JBL_DATA1, JBL->JBL_DATA2 )
			lAlunoOk    := .F.
			cFolderName := Upper(AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = JC7->JC7_DIASEM } )][3] ))

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ A Disciplina nao pode ser selecionada, pois existe um conflito de horario ³
			//³ com a grade curricular atual.                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AcaLog( cArquivo, STR0019 + cNumRA + STR0020 + cFolderName + Space(5) + STR0021 + JC7->JC7_HORA1 + Space(5) + STR0022 + JC7->JC7_HORA2)  // "O aluno " # " tem conflito de horario. Dia da semana : " # " Hora de : " # " Hora ate : "
			lLog := .T.
		EndIf

		JBL->( dbGoTo( nRecJBL ) )
		JC7->( dbSkip() )
	End

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Efetua a reserva de vaga na disciplina.                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lAlunoOk
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava o Arquivo de Trabalho com os dados do JBL.                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock("TRB1", .T.)
		TRB1->TR1_NUMRA := cNumRA
		for nA := 1 to FCount()
			if TRB1->( FieldName(nA) ) <> "TR1_NUMRA"   .AND. ;
			   TRB1->( FieldName(nA) ) <> "TR1_SITDIS"  .AND. ;
			   TRB1->( FieldName(nA) ) <> "TR1_SITUAC"
				TRB1->( FieldPut( nA, JBL->( FieldGet( FieldPos( FieldName(nA) ) ) ) ) )
			endif
		next nA
		
		// Caso a situacao seja diferente de matriculado e transferido, gravar a situacao para mandar para a nova turma
		nPos := aScan( aDiscip, {|x| x[1] == Jbl->JBL_CODDIS .And. x[2] <> "010" .And. x[2] <> "008" } )
	  
		if nPos > 0	                                                         
			TRB1->TR1_SITDIS := aDiscip[nPos][2]
			TRB1->TR1_SITUAC := aDiscip[nPos][3]
		else
			TRB1->TR1_SITDIS := ""
			TRB1->TR1_SITUAC := ""
		endif   
		
		TRB1->( msUnLock() )
	EndIf
	
	JBL->( dbSkip() )
end

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se houve alguma inconsistencia, desfazendo as reser-³
//³ vas em caso positivo.                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lAlunoOk
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui o registro no Arquivo de Trabalho 1.                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TRB1->( dbSeek(cNumRA) )
	while TRB1->( !eof() .and. TR1_NUMRA == cNumRA )
		RecLock("TRB1", .F.)
		TRB1->( dbDelete() )
		TRB1->( msUnLock() )
		
		TRB1->( dbSkip() )
	end
EndIf

Return lAlunoOk

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A830ExcLanc³ Autor ³ Marcos Cesar        ³ Data ³ 18/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exclui os registros da turma antiga.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A830ExcLanc(ExpC1, ExpN1, ExpC2, ExpC3)                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Alias do Arquivo                                   ³±±
±±³          ³ ExpN1 : Ordem de pesquisa                                  ³±±
±±³          ³ ExpC2 : Chave de pesquisa                                  ³±±
±±³          ³ ExpC3 : Campos do While                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa830                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A830ExcLanc(cAlias, nOrdem, cChave, cWhile)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pesquisa o arquivo para a exclusao dos registros da turma    ³
//³ antiga.                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cAlias)
dbSetOrder(nOrdem)
dbSeek(cChave)

While &(cWhile) == cChave .And. !Eof()
	RecLock(cAlias, .F.)
	dbDelete()
	MsUnLock()
	
	dbSkip()
EndDo

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC830Sel  ºAutor  ³Rafael Rodrigues    º Data ³ 04/Ago/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Janela para selecao de quais alunos da turma serao transfe- º±±
±±º          ³ridos.                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Transferencias de Turmas                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC830Sel( cCodCur, cPerLet, cHabili, cTurma, cSubTurma, nQtd, aAlunos, oDlg, lMarcado )

Local oMark, oDlgSel, oOrder
Local cAlias	 := Alias()
Local nOpca		 := 0
Local cQuery	 := ""
Local aStru		 := {}
Local aCpos		 := {}
Local cMark		 := GetMark()
Local cTrb		 := ""
Local lInverte	 := .f.
Local aCores	 := { {"BR_VERDE", STR0057}, {"BR_AMARELO", STR0058} }	//"Matriculado"###"Pré-matriculado"
Local aButtons 	 := { {"BRANCO", { || BrwLegenda( STR0059, STR0060, aCores ) }, STR0059} }	//"Legenda"###"Situaçào"
Local cOrder	 := STR0092	//"R.A."
Local aOrders	 := {STR0092, STR0093}	//"R.A."###"Nome"
Local aSubTurmas := {}

JBO->( dbSetOrder(1) )
if JBO->( !dbSeek( xFilial("JBO") + cCodCur + cPerLet + cHabili + cTurma ) ) 
	Aviso( STR0049, STR0056, {"Ok"} )	//"Verifique se campos digitados encontram-se coerentes com informações relacionadas ao Curso Vigente."
	Return aAlunos
endif

aAdd( aStru, { "OK"        , "C", 2                      , 0 } )
aAdd( aStru, { "JBE_SITUAC", "C", 10                     , 0 } )
aAdd( aStru, { "JBE_NUMRA" , "C", TamSX3("JBE_NUMRA")[1] , 0 } )
aAdd( aStru, { "JA2_NOME"  , "C", TamSX3("JA2_NOME")[1]  , 0 } )

aAdd( aCpos, { "OK"        ,, " "		  , "" 	 } )
aAdd( aCpos, { "JBE_NUMRA" ,, "RA"		  , "" 	 } )
aAdd( aCpos, { "JA2_NOME"  ,, "Nome"	  , "@!" } )                                                                                                                

cTrb := CriaTrab( aStru, .T. )

If Select("TRB") > 0  // Se a area estiver aberta, fecha e abre novamente
	TRB->( dbCloseArea() )
EndIf

dbUseArea( .T., "DBFCDX", cTrb, "TRB", .F., .F. )
cIndTRB1 := Left(cTrb,7)+"A"
cIndTRB2 := Left(cTrb,7)+"B"

IndRegua("TRB",cIndTRB1,"DESCEND(JBE_SITUAC)+JBE_NUMRA")
IndRegua("TRB",cIndTRB2,"DESCEND(JBE_SITUAC)+JA2_NOME")

dbClearIndex()
dbSetIndex(cIndTRB1 + OrdBagExt())
dbSetIndex(cIndTRB2 + OrdBagExt())
                                                                                                                                                                                                    
cQuery += "select distinct JBE_SITUAC, JBE_NUMRA, JA2_NOME "

If lSubTurma
	cQuery += ", JC7_SUBTUR "
EndIf

cQuery += "  from "
cQuery += RetSQLName("JBE")+" JBE, "
cQuery += RetSQLName("JA2")+" JA2, "  
cQuery += RetSQLName("JC7")+" JC7 "
cQuery += " where JBE_FILIAL = '"+xFilial("JBE")+"' "
cQuery += "   and JA2_FILIAL = '"+xFilial("JA2")+"' "   
cQuery += "   and JC7_FILIAL = '"+xFilial("JC7")+"' "
cQuery += "   and JBE_NUMRA  = JA2_NUMRA "           
cQuery += "   and JBE_NUMRA  = JC7_NUMRA "    
cQuery += "   and JBE_CODCUR  = JC7_CODCUR "
cQuery += "   and JBE_PERLET  = JC7_PERLET "
cQuery += "   and JBE_HABILI  = JC7_HABILI "
cQuery += "   and JBE_TURMA  = JC7_TURMA "      
cQuery += "   and JC7_OUTCUR = '"+Space(TamSX3("JC7_OUTCUR")[1])+"' "                            
cQuery += "   and JBE_CODCUR = '"+cCodCur+"' "
cQuery += "   and JBE_PERLET = '"+cPerLet+"' "
cQuery += "   and JBE_HABILI = '"+cHabili+"' "
cQuery += "   and JBE_TURMA  = '"+cTurma+"' "

if lSubTurma .and. ! Empty( cSubTurma )
	cQuery += "   and JC7_SUBTUR  = '" + cSubTurma + "' "
endif

cQuery += "   and JBE_ATIVO in ('1','2') "
cQuery += "   and JBE.D_E_L_E_T_ <> '*' "
cQuery += "   and JA2.D_E_L_E_T_ <> '*' " 
cQuery += "   and JC7.D_E_L_E_T_ <> '*' " 

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRY", .F., .F. )
                       
If lSubTurma
	while QRY->( !eof() )
    	if aScan( aSubTurmas, QRY->JC7_SUBTUR ) == 0
			aAdd( aSubTurmas, QRY->JC7_SUBTUR )
		EndIf
		QRY->( dbSkip() )
	EndDo

	IF Len( aSubTurmas ) > 1
	    Aviso( STR0049, STR0144, {"Ok"} )	//"Há mais de uma Sub-Turma. Verifique as informações relacionadas ao Curso Vigente."
		QRY->( dbCloseArea() )
		TRB->( dbCloseArea() )
		FErase( cTrb+GetDBExtension() )
		FErase( cIndTRB1+OrdBagExt())
		FErase( cIndTRB2+OrdBagExt())
		dbSelectArea( cAlias )
		Return aAlunos
	EndIf
EndIf

QRY->( DbGoTop() )

while QRY->( !eof() )
	RecLock( "TRB", .T. )
	
	if aScan( aAlunos, QRY->JBE_NUMRA ) > 0
		TRB->OK := cMark
	endif              

	TRB->JBE_SITUAC := if( QRY->JBE_SITUAC == "1", "BR_AMARELO", "BR_VERDE" )
	TRB->JBE_NUMRA  := QRY->JBE_NUMRA
	TRB->JA2_NOME   := QRY->JA2_NOME
	TRB->( msUnlock() )
	
	QRY->( dbSkip() )
end

QRY->( dbCloseArea() )

TRB->( dbGoTop() )

define msDialog oDlgSel title STR0055 from 00,00 to 400,600 pixel	//"Seleção de Alunos"     
@ 15,03 say STR0094 size 200,008 of oDlgSel pixel	//"Ordenar por:"
@ 25,03 combobox oOrder var cOrder items aOrders size 125,08 of oDlgSel pixel valid ( TRB->( dbSetOrder( oOrder:nAt ) ), TRB->( dbGoTop() ), oMark:oBrowse:Refresh(), .T. )
@ 25,155 BUTTON oBotao PROMPT STR0096 SIZE 45,13 ACTION lMarcado:=AC830MarkAll( cMark, cCodCur, cPerLet, cHabili, cTurma, lMarcado ) OF oDlgSel PIXEL  // "Marcar Todos"
@ 40,03 say STR0054 size 200,008 of oDlgSel pixel	//"Selecione os alunos a transferir:"

oMark := MsSelect():New( "TRB", "OK", "JBE_SITUAC = '1'", aCpos, @lInverte, @cMark, { 050, 002, 200, 300 } ,,, oDlgSel )
oMark:oBrowse:lHasMark    := .T.
oMark:oBrowse:lCanAllMark := .F.
oMark:oBrowse:aColumns[1]:bData := {|SETVAL| IF(SETVAL==NIL, TRB->JBE_SITUAC, TRB->JBE_SITUAC:= SETVAL )}
oMark:bAval := {|| AC830Mark( cMark, cCodCur, cPerLet, cHabili, cTurma ), oMark:oBrowse:Refresh() }

oMark:oBrowse:Refresh()

activate msDialog oDlgSel on init EnchoiceBar( oDlgSel, { || (nOpca := 1, oDlgSel:end()) },{|| (nOpca := 0, oDlgSel:end()) },,aButtons) center

if nOpcA > 0
	aAlunos := {}
	
	TRB->( dbGoTop() )
	while TRB->( !eof() )
		if TRB->OK == cMark
			aAdd( aAlunos, TRB->JBE_NUMRA )
		endif
		TRB->( dbSkip() )
	end
	
	nQtd := len(aAlunos)
	
	if oDlg <> nil
		oDlg:Refresh()
	endif
endif

TRB->( dbCloseArea() )
FErase( cTrb+GetDBExtension() )
FErase( cIndTRB1+OrdBagExt())
FErase( cIndTRB2+OrdBagExt())

dbSelectArea( cAlias )

Return aAlunos

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC830Mark ºAutor  ³Rafael Rodrigues    º Data ³ 13/Ago/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Marca ou desmarca um aluno da turma, verificando se este    º±±
±±º          ³possui apontamentos de notas ou faltas.                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Transferencia de turmas                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AC830Mark( cMark, cCodCur, cPerLet, cHabili, cTurma, lMarcado )
Local lOk := TRB->JBE_SITUAC == "1" .or. TRB->OK == cMark

if !lOk
	lOk :=	A830VerLanc("JBS", 2, TRB->JBE_NUMRA + cCodCur + cPerLet + cHabili + cTurma, STR0051 ) .and.;	//"Existe apontamento de notas para este aluno na turma de origem."
			A830VerLanc("JDC", 2, TRB->JBE_NUMRA + cCodCur + cPerLet + cHabili + cTurma, STR0052 ) .and.;	//"Existe apontamento de atividades para este aluno na turma de origem."
			A830VerLanc("JCH", 1, TRB->JBE_NUMRA + cCodCur + cPerLet + cHabili + cTurma, STR0053 )		//"Existe apontamento de faltas para este aluno na turma de origem."
endif

if lOk
	RecLock( "TRB", .F. )
	TRB->OK := if( TRB->OK == cMark, "", cMark )
	TRB->( msUnlock() )
endif

Return lOk

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC830MarkAll ºAutor  ³Alberto Deviciente  º Data ³ 21/12/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Marca todos os alunos da turma que nao possuem apontamentos    º±±
±±º          ³de notas ou faltas.                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Transferencia de turmas                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC830MarkAll( cMark, cCodCur, cPerLet, cHabili, cTurma, lMarcado, oDlgSel )
Local lOk := .F.
Local nRecno := Recno()

if lMarcado
	lMarcado := .F.
else
	lMarcado := .T.
endif

dbSelectarea("JBE")
JBE->( dbGoTop() )
JBE->( dbSetOrder( 1 ) )

While ! TRB->(Eof()) //( !Eof() )

	lOk := TRB->JBE_SITUAC == "1" .or. TRB->OK == cMark
	if !lOk .and. !lMarcado
		lOk := 	A830VerLanc("JBS", 2, TRB->JBE_NUMRA + cCodCur + cPerLet + cHabili + cTurma, STR0098 +TRB->JBE_NUMRA+".")	.and.; 	//"Existe apontamento de notas para o aluno cujo RA "###"."
				A830VerLanc("JDC", 2, TRB->JBE_NUMRA + cCodCur + cPerLet + cHabili + cTurma, STR0099 +TRB->JBE_NUMRA+".")	.and.; 	//"Existe apontamento de atividades para o aluno cujo RA "###"."
				A830VerLanc("JCH", 1, TRB->JBE_NUMRA + cCodCur + cPerLet + cHabili + cTurma, STR0100 +TRB->JBE_NUMRA+".")			//"Existe apontamento de faltas para o aluno cujo RA "###"."
	   	
	endif
	
	if lOk
		RecLock( "TRB", .F. )
		TRB->OK := if( TRB->OK == cMark, "", cMark )
		TRB->( msUnlock() )
	endif
	TRB->( dbSkip() )
EndDo

dbGoTo(nRecno)          

//Atualiza a descricao do botao "oBotao"
oBotao:CCAPTION := Iif(lMarcado, STR0096, STR0097)//"Marcar Todos" ### "Desmarcar"
oBotao:Refresh()

Return lMarcado

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³AjustaSX  ³ Autor ³Icaro Queiroz          ³ Data ³14/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Faz o ajuste do campo JBO_TURMA                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX()
Local nTamTurma := TamSx3("JBL_TURMA")[1]
Local aArea   := GetArea()
 
SX3->( dbSetOrder(2) )
 
If SX3->( dbSeek("JBO_TURMA") ) .and. SX3->X3_TAMANHO <> nTamTurma
	RecLock("SX3", .F.)
	SX3->X3_TAMANHO := nTamTurma
	SX3->( MsUnLock() )
Endif 

dbSelectArea('SXB')
SXB->(dbSetOrder(1))  
if SXB->(dbSeek('JAH   40207')) .and. alltrim(SXB->XB_CONTEM) == 'AC080VLSXB(M->JA6_ANOLET,JAH->JAH_CODIGO)'
	RecLock('SXB',.F.)
	SXB->XB_CONTEM := 'Posicione("JAR",1,xFilial("JAR") + JAH->JAH_CODIGO,"JAR_ANOLET")'
	SXB->(msUnlock())
endif
if SXB->(dbSeek('JAH   40103')) .and. alltrim(SXB->XB_CONTEM) == 'AC080VLSXB(M->JA6_ANOLET,JAH->JAH_CODIGO)'
	RecLock('SXB',.F.)
	SXB->XB_CONTEM := 'Posicione("JAR",1,xFilial("JAR") + JAH->JAH_CODIGO,"JAR_ANOLET")'
	SXB->(msUnlock())
endif

RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac830Plan ºAutor  ³Alberto Deviciente  º Data ³ 22/Nov/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualiza as parcelas de plano de pagamento associado ao    º±±
±±º          ³ aluno para o Cur. Vig. e Periodo Letivo.                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ ExpC1 : RA do Aluno                                        ³±±
±±³          ³ ExpC2 : Curso Vig. de Origem                               ³±±
±±³          ³ ExpC3 : Curso Vig. de Destino                              ³±±
±±³          ³ ExpC4 : Periodo Letivo de Origem                           ³±±
±±³          ³ ExpC5 : Periodo Letivo de Destino                          ³±±
±±³          ³ ExpC6 : Habilitacao de Origem                              ³±±
±±³          ³ ExpC7 : Habilitacao de Destino                             ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ac830Plan(cNumRa, cCodCurOri, cCodCurDest, cPerLetOri, cPerLetDest, cHabiliOri, cHabiliDest)
Local aAreaAnt 		:= GetArea()
Local lAchouJIX 	:= .F.
Local dData			:= dDatabase
Local dDtAnt		:= dDatabase //Data anterior
Local nVlParc 		:= 0
Local nVlrBolsa 	:= 0
Local nInd 			:= 0
Local nX 			:= 0
Local nY 			:= 0
Local nTxBolsa  	:= 0
Local nVlrTmpBolsa 	:= 0
Local nPercent 	 	:= 0
Local nVlrCurso     := 0
Local nPosServ		:= 0
Local cDescServ 	:= ""
Local cPlano 		:= ""
Local cServico		:= ""
Local cChave  		:= ""
Local cUltParcel    := ""
Local cCodForma     := ""
Local cCalend       := "" 
Local cCodFori      := ""
Local lDifCod       := .T.
Local aServs       	:= {}
Local aServicos     := {}
Local aBolsas    	:= {}
Local aBolsaTemp    := {}

cNumRA := PadR( cNumRA , TamSX3("JA2_NUMRA")[1] )

dbSelectArea("JIG")
dbSelectArea("JIF")
dbSelectArea("JIX")
dbSelectArea("JF6")
dbSelectArea("JF7")

JIX->( dbSetOrder(1) ) //JIX_FILIAL+JIX_CODCUR+JIX_PERLET+JIX_HABILI+JIX_FORPAD+JIX_CODFOR
JF6->( dbSetOrder(2) ) //JF6_FILIAL+JF6_CODSER+JF6_CODFOR
JF7->( dbSetOrder(1) ) //JF7_FILIAL+JF7_CODFOR+JF7_PARCEL+JF7_ITEMPA

//Carrega os planos de todos os responsaveis
aServicos:= ACLoadResp( cNumRA, cCodCurOri, cPerLetOri, cHabiliOri )

for nX:=1 to len(aServicos) //Percorre os planos de todos os responsaveis
	nPercent 	:= aServicos[nX][2] //Percentual de responsabilidade no servico
	cPlano 		:= aServicos[nX][5] //Plano
	for nY:=1 to len(aServicos[nX][6]) //Percorre todos os servicos do responsavel
		
		cServico := aServicos[nX][6][nY][1] //Servico
		cChave	 := aServicos[nX][6][nY][2] //Chave
		dData	 := dDatabase
		dDtAnt	 := dDatabase
		
		JIG->( dbSetOrder(2) ) //JIG_FILIAL+JIG_CODPLA+JIG_CODCUR+JIG_PERLET+JIG_HABILI+JIG_CODSER+JIG_CHAVE
		
		//Atualiza tabela JIG - (Servicos)
		if JIG->( dbSeek(xFilial("JIG")+cPlano+cCodCurOri+cPerLetOri+cHabiliOri+cServico) )
			cCODFori := JIG->JIG_CODFOR
			RecLock("JIG",.F.)
			JIG->JIG_CODCUR := cCodCurDest
			JIG->JIG_PERLET := cPerLetDest
			JIG->JIG_HABILI := cHabiliDest
			JIG->JIG_CHAVE  := if( AllTrim(cCodCurOri+cPerLetOri+cHabiliOri) == AllTrim(JIG->JIG_CHAVE), cCodCurDest+cPerLetDest+cHabiliDest, JIG->JIG_CHAVE )
			JIG->(MsUnLock())
		endif
		
		JIF->( dbSetOrder(1) ) //JIF_FILIAL+JIF_CODPLA+JIF_CODSER+JIF_CHAVE+JIF_PARCEL+JIF_ITEMPA
		
		//Atualiza tabela JIF - (Parcelas)
		if JIF->(dbSeek(xFilial("JIF")+cPlano+cServico+cChave))
			
			//JIF_FILIAL+JIF_CODPLA+JIF_CODSER+JIF_CHAVE+JIF_PARCEL+JIF_ITEMPA
			//while JIF->( !EoF() .and. JIF_FILIAL+JIF_CODPLA+JIF_CODSER+JIF_CHAVE == xFilial("JIF")+cPlano+cServico+cChave )
			while JIF->(dbSeek(xFilial("JIF")+cPlano+cServico+cChave))
				
				nVlrTmpBolsa := 0
				cUltParcel := JIF->JIF_PARCEL
				
				if Empty(JIF->JIF_NUMTIT) //Se o titulo nao foi gerado ainda
					
					if cServico == "001" //001=Servico de Mensalidade
					
						if !lAchouJIX
							//Verifica se existe alguma Forma de Pagamento associada ao curso de destino
							//Primeiro verifica se encontra alguma forma de pagamento definida como padrao para o curso de destino
							lAchouJIX := JIX->( dbSeek( xFilial("JIX")+cCodCurDest+cPerLetDest+cHabiliDest+"1" ) )
							
							//Verifica existe alguma forma de pagamento associada ao curso de destino
							if !lAchouJIX
								lAchouJIX := JIX->( dbSeek( xFilial("JIX")+cCodCurDest+cPerLetDest+cHabiliDest ) )
							endif
							
							if lAchouJIX
								cCodForma := JIX->JIX_CODFOR
								nVlrCurso := JIX->JIX_VALOR
								lDifCod   := cCodFori <> cCodForma
							endif
						endif
						
						if lAchouJIX //Se encontrou alguma forma de pagamento associada ao curso de destinno
							
							if JF7->( dbSeek(xFilial("JF7")+cCodForma+JIF->JIF_PARCEL+IIF(lDifCod,"",JIF->JIF_ITEMPA)) )
								
								//Obtem a data de vencimento da parcela, de acordo com os parametros passados
				                cCalend:= Posicione("JAR",1,xFilial("JAR")+cCodCurDest+cPerLetDest+cHabiliDest,"JAR_CALACA")
								dData  := AcDtVtoPar(JF7->JF7_TIPINT,JF7->JF7_DIACOB,JF7->JF7_INTERV,dData,dDtAnt,cCalend)
								
								JF6->( dbSeek(xFilial("JF6")+cServico+cCodForma) )
								
								nVlParc := ( JF7->JF7_PERPAR / 100 ) * nVlrCurso * ( nPercent / 100 ) //Valor da parcela
								
								cDescServ := AllTrim(Posicione("JI7",1,xFilial("JI7")+cServico, "JI7_DESSER"))
								
								if aScan( aServs, cServico ) == 0
									aAdd(aServs, cServico)
									//Verifica se o aluno possui bolsas de estudo
									aBolsaTemp 	:= ACTxBolsa(nVlrCurso, cNumRa, cCodCurOri, cDescServ, , dData, .T.)[2]
									aAdd(aBolsas, {cServico})
									aAdd(aBolsas[len(aBolsas)], aBolsaTemp)
								endif
								
								nPosServ := aScan( aBolsas, { |x| x[1] == cServico } )
								
								if nPosServ > 0
									//Calcula o valor da bolsa a ser aplicado para a parcela
								   	For nInd:=1 To Len(aBolsas[nPosServ][2])
								    	
									   	//Verifica se Aplica bolsa para a parcela
								    	if Val(JF7->JF7_PARCEL) > 1 .or. (Val(JF7->JF7_PARCEL) == 1 .and. JF6->JF6_COBMAT == "1" .and. aBolsas[nPosServ][2][nInd][9] == "1")  //"1"=Sim (Aplica desconto relacionado a bolsa tambem no titulo de MAT)
								    		
								    		//Se estiver dentro da vigencia
									    	If (dData >= stod(aBolsas[nPosServ][2][nInd][6])) .and. (dData <= stod(aBolsas[nPosServ][2][nInd][7]))
									    	   	If !Empty(aBolsas[nPosServ][2][nInd][4]) //Percentual da bolsa
										    		nTxBolsa := aBolsas[nPosServ][2][nInd][4]/100
										    	Else
										    	    nTxBolsa := aBolsas[nPosServ][2][nInd][5]/nVlrCurso
										    	Endif
										    	
												if nVlrTmpBolsa == 0
													nVlrTmpBolsa := nVlParc * nTxBolsa
												else
													nVlrTmpBolsa += (nVlParc-nVlrTmpBolsa) * nTxBolsa
												endif
										    Endif
									    	
									    endif
									Next nInd
								endif
								
								//Desconto de bolsa de estudo
								if nVlrTmpBolsa > 0 //Aplica desconto da bolsa
									nVlrBolsa := nVlrTmpBolsa
								else
									nVlrBolsa := 0
								endif
								
								//Atualiza a parcela
								RecLock("JIF",.F.)
								JIF->JIF_CHAVE	:= cCodCurDest+cPerLetDest+cHabiliDest
								If JIF->JIF_VENCTO > dDataBase
									If lDifCod
										JIF->JIF_VENCTO := dData
										JIF->JIF_VALOR  := nVlParc
										JIF->JIF_VBOLSA := nVlrBolsa
									EndIf
								EndIf
								JIF->(MsUnLock())
							else
								RecLock("JIF",.F.)
								If JIF->JIF_VENCTO > dDataBase
									//Deleta a parcela que ainda nao teve o titulo gerado e que tambem nao existe a parcela na nova forma de pagamento do curso destino
									JIF->(dbDelete())
									cUltParcel := "" 
								Else
									JIF->JIF_CHAVE	:= cCodCurDest+cPerLetDest+cHabiliDest
								EndIf
								JIF->(MsUnLock())
							endif
							
						else
						
							JF6->( dbSeek(xFilial("JF6")+cServico+JIG->JIG_CODFOR) )
							
							nVlParc := JIF->JIF_VALOR  //Valor da parcela
							dData   := JIF->JIF_VENCTO //Data de vencimento da parcela
							
							cDescServ := AllTrim(Posicione("JI7",1,xFilial("JI7")+cServico, "JI7_DESSER"))
							
							if aScan( aServs, cServico ) == 0
								aAdd(aServs, cServico)
								//Verifica se o aluno possui bolsas de estudo
								aBolsaTemp 	:= ACTxBolsa(nVlrCurso, cNumRa, cCodCurOri, cDescServ, , dData, .T.)[2]
								aAdd(aBolsas, {cServico})
								aAdd(aBolsas[len(aBolsas)], aBolsaTemp)
							endif
							
							nPosServ := aScan( aBolsas, { |x| x[1] == cServico } )
							
							if nPosServ > 0
								//Calcula o valor da bolsa a ser aplicado para a parcela
							   	For nInd:=1 To Len(aBolsas[nPosServ][2])
					    			
						    		//Se estiver dentro da vigencia
							    	If (dData >= stod(aBolsas[nPosServ][2][nInd][6])) .and. (dData <= stod(aBolsas[nPosServ][2][nInd][7]))
							    	   	If !Empty(aBolsas[nPosServ][2][nInd][4]) //Percentual da bolsa
								    		nTxBolsa := aBolsas[nPosServ][2][nInd][4]/100
								    	Else
								    	    nTxBolsa := aBolsas[nPosServ][2][nInd][5]/JF6->JF6_VALTOT
								    	Endif
								    	
										if nVlrTmpBolsa == 0
											nVlrTmpBolsa := nVlParc * nTxBolsa
										else
											nVlrTmpBolsa += (nVlParc-nVlrTmpBolsa) * nTxBolsa
										endif
								    Endif
							    	
								Next nInd
							endif
							
							if nVlrTmpBolsa > 0 //Aplica desconto da bolsa
								nVlrBolsa := nVlrTmpBolsa
							else
								nVlrBolsa := 0
							endif
						
							RecLock("JIF",.F.)
							JIF->JIF_CHAVE 	:= if( AllTrim(cCodCurOri+cPerLetOri+cHabiliOri) == AllTrim(JIF->JIF_CHAVE), cCodCurDest+cPerLetDest+cHabiliDest, JIF->JIF_CHAVE )
							If JIF->JIF_VENCTO > dDataBase
								JIF->JIF_VBOLSA := nVlrBolsa
							EndIf
							JIF->(MsUnLock())
						endif
				
					elseif cServico > "499" //Outros Servicos
			
						nVlParc := JIF->JIF_VALOR  //Valor da parcela
						dData   := JIF->JIF_VENCTO //Data de vencimento da parcela
						
						JF6->( dbSeek(xFilial("JF6")+cServico+JIG->JIG_CODFOR) )
						
						cDescServ := AllTrim(Posicione("JI7",1,xFilial("JI7")+cServico, "JI7_DESSER"))
						
						if aScan( aServs, cServico ) == 0
							aAdd(aServs, cServico)
							//Verifica se o aluno possui bolsas de estudo
							aBolsaTemp 	:= ACTxBolsa(nVlrCurso, cNumRa, cCodCurOri, cDescServ, , dData, .T.)[2]
							aAdd(aBolsas, {cServico})
							aAdd(aBolsas[len(aBolsas)], aBolsaTemp)
						endif
						
						nPosServ := aScan( aBolsas, { |x| x[1] == cServico } )
						
						if nPosServ > 0
							//Calcula o valor da bolsa a ser aplicado para a parcela
						   	For nInd:=1 To Len(aBolsas[nPosServ][2])
				    			
					    		//Se estiver dentro da vigencia
						    	If (dData >= stod(aBolsas[nPosServ][2][nInd][6])) .and. (dData <= stod(aBolsas[nPosServ][2][nInd][7]))
						    	   	If !Empty(aBolsas[nPosServ][2][nInd][4]) //Percentual da bolsa
							    		nTxBolsa := aBolsas[nPosServ][2][nInd][4]/100
							    	Else
							    	    nTxBolsa := aBolsas[nPosServ][2][nInd][5]/JF6->JF6_VALTOT
							    	Endif
							    	
									if nVlrTmpBolsa == 0
										nVlrTmpBolsa := nVlParc * nTxBolsa
									else
										nVlrTmpBolsa += (nVlParc-nVlrTmpBolsa) * nTxBolsa
									endif
							    Endif
						    	
							Next nInd
						endif
						
						if nVlrTmpBolsa > 0 //Aplica desconto da bolsa
							nVlrBolsa := nVlrTmpBolsa
						else
							nVlrBolsa := 0
						endif
							
						//Recalcula o valor da Bolsa de estudo para a parcela
						RecLock("JIF",.F.)
						JIF->JIF_CHAVE 	:= if( AllTrim(cCodCurOri+cPerLetOri+cHabiliOri) == AllTrim(JIF->JIF_CHAVE), cCodCurDest+cPerLetDest+cHabiliDest, JIF->JIF_CHAVE )
						If JIF->JIF_VENCTO > dDataBase
							JIF->JIF_VBOLSA := nVlrBolsa
						EndIf
						JIF->(MsUnLock())
					endif
				
				else
					RecLock("JIF",.F.)
					JIF->JIF_CHAVE := if( AllTrim(cCodCurOri+cPerLetOri+cHabiliOri) == AllTrim(JIF->JIF_CHAVE), cCodCurDest+cPerLetDest+cHabiliDest, JIF->JIF_CHAVE )
					JIF->(MsUnLock())
				endif
				
				dData  := JIF->JIF_VENCTO
				dDtAnt := dData
            endDo
			
			//Verifica se existem novas parcelas a serem adicionadas 
			//Isso ocorre qdo. a forma de pagamento associada ao curso de destino possui mais parcelas que ja existiam para o aluno no curso de origem
			if cServico == "001" //001=Servico de Mensalidade
				
				if !lAchouJIX
					//Verifica se existe alguma Forma de Pagamento associada ao curso de destino
					//Primeiro verifica se encontra alguma forma de pagamento definida como padrao para o curso de destino
					lAchouJIX := JIX->( dbSeek( xFilial("JIX")+cCodCurDest+cPerLetDest+cHabiliDest+"1" ) )
					
					//Verifica existe alguma forma de pagamento associada ao curso de destino
					if !lAchouJIX
						lAchouJIX := JIX->( dbSeek( xFilial("JIX")+cCodCurDest+cPerLetDest+cHabiliDest ) )
					endif
					
					if lAchouJIX
						cCodForma := JIX->JIX_CODFOR
						nVlrCurso := JIX->JIX_VALOR
					endif
				endif
						
				if lAchouJIX //Se achou uma forma de pagamento associada ao curso
					
					//Atualiza o cod. da forma de pagamento 
					RecLock("JIG",.F.)
					JIG->JIG_CODFOR := cCodForma
					JIG->(MsUnLock())
					
					if !empty(cUltParcel)
						//JF7_FILIAL+JF7_CODFOR+JF7_PARCEL+JF7_ITEMPA
						if JF7->( dbSeek(xFilial("JF7")+cCodForma) )
							while JF7->(!EoF()) .and. jf7->(JF7_FILIAL+JF7_CODFOR) == xFilial("JF7")+cCodForma
							   		
							   	if JF7->JF7_PARCEL > cUltParcel
							   		
							   		nVlrTmpBolsa := 0
							   		
							   		if !JIF->( dbSeek(xFilial("JIF")+cPlano+cServico+Padr(cCodCurDest+cPerLetDest+cHabiliDest,TamSX3("JIF_CHAVE")[1])+JF7->JF7_PARCEL) )
							   			
										//Obtem a data de vencimento da parcela, de acordo com os parametros passados
						                cCalend:= Posicione("JAR",1,xFilial("JAR")+cCodCurDest+cPerLetDest+cHabiliDest,"JAR_CALACA")
										dData  := AcDtVtoPar(JF7->JF7_TIPINT,JF7->JF7_DIACOB,JF7->JF7_INTERV,dData,dDtAnt,cCalend)
										
							   			JF6->( dbSeek(xFilial("JF6")+cServico+cCodForma) )
							   			
										nVlParc := ( JF7->JF7_PERPAR / 100 ) * nVlrCurso * ( nPercent / 100 ) //Valor da parcela
			
										if aScan( aServs, cServico ) == 0
											aAdd(aServs, cServico)
											//Verifica se o aluno possui bolsas de estudo
											aBolsaTemp 	:= ACTxBolsa(nVlrCurso, cNumRa, cCodCurOri, cDescServ, , dData, .T.)[2]
											aAdd(aBolsas, {cServico})
											aAdd(aBolsas[len(aBolsas)], aBolsaTemp)
										endif
										
										nPosServ := aScan( aBolsas, { |x| x[1] == cServico } )

										if nPosServ > 0
											//Calcula o valor da bolsa a ser aplicado para a parcela
										   	For nInd:=1 To Len(aBolsas[nPosServ][2])
										    	
											   	//Verifica se Aplica bolsa para a parcela
										    	if Val(JF7->JF7_PARCEL) > 1 .or. (Val(JF7->JF7_PARCEL) == 1 .and. JF6->JF6_COBMAT == "1" .and. aBolsas[nPosServ][2][nInd][9] == "1")  //"1"=Sim (Aplica desconto relacionado a bolsa tambem no titulo de MAT)
										    		
										    		//Se estiver dentro da vigencia
											    	If (dData >= stod(aBolsas[nPosServ][2][nInd][6])) .and. (dData <= stod(aBolsas[nPosServ][2][nInd][7]))
											    	   	If !Empty(aBolsas[nPosServ][2][nInd][4]) //Percentual da bolsa
												    		nTxBolsa := aBolsas[nPosServ][2][nInd][4]/100
												    	Else
												    	    nTxBolsa := aBolsas[nPosServ][2][nInd][5]/nVlrCurso
												    	Endif
												    	
														if nVlrTmpBolsa == 0
															nVlrTmpBolsa := nVlParc * nTxBolsa
														else
															nVlrTmpBolsa += (nVlParc-nVlrTmpBolsa) * nTxBolsa
														endif
												    Endif
											    	
											    endif
											Next nInd
										endif
										
										if nVlrTmpBolsa > 0 //Aplica desconto da bolsa
											nVlrBolsa := nVlrTmpBolsa
										else
											nVlrBolsa := 0
										endif
										
										//Atualiza a parcela
										RecLock( "JIF", .T. )
										JIF->JIF_FILIAL	:= xFilial("JIF")
										JIF->JIF_CODPLA	:= cPlano
										JIF->JIF_PARCEL	:= JF7->JF7_PARCEL
										JIF->JIF_VENCTO := dData
										JIF->JIF_VALOR  := nVlParc
										JIF->JIF_CODSER	:= cServico
										JIF->JIF_CHAVE	:= cCodCurDest+cPerLetDest+cHabiliDest
										JIF->JIF_ITEM	:= JIG->JIG_ITEM
										JIF->JIF_ITEMPA	:= JF7->JF7_ITEMPA
										JIF->JIF_VBOLSA := nVlrBolsa
										JIF->(MsUnLock())
							   		endif
							   	
							   	endif		
							   	JF7->( dbSkip() )
							EndDo
						endif
					endif
				endif
			endif
		endif
	next nY
next nX


dbselectArea("JC5")
JC5->( dbSetOrder(1) ) //JC5_FILIAL+JC5_NUMRA+JC5_TIPBOL

//Atualiza o campo JC5_CURSO da tabela JC5 (Alunos x Bolsas) somente para as bolsas que foram associadas aos servicos
for nX:=1 to Len(aBolsas)
	for nY:=1 to Len(aBolsas[nX][2])
		if JC5->( dbSeek( xFilial("JC5")+cNumRa+aBolsas[nX][2][nY][2] ) )
			RecLock("JC5",.F.)
			JC5->JC5_CURSO := cCodCurDest
			JC5->(MsUnLock())		
		endif
	next nY
next nX

RestArea( aAreaAnt )

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC830VLTRA   ºAutor  ³Luis Gustavo         Data ³  07/15/08 ±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se RA ja está ativo no curso de destino para      º±±
±±º          ³ autorizar transferencia de turma.						   ±±º
±±º            No caso de permutação verifica Alunos Destino com relação   ±±º
±±º			   ao curso Origem                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ ExpC1 : RA do Aluno                             			  ³±±
±±³          ³ ExpC2 : Curso Vig. 			                              ³±±
±±³          ³ ExpC3 : Periodo Letivo		                              ³±±
±±³          ³ ExpC4 : Habilitação				                          ³±±
±±³          ³ ExpC5 : Turma					                          ³±±
±±³          ³ ExpC6 : SubTurma				                              ³±±
±±³          ³ ExpC7 : Tipo de operação(1-Origem/Destino,2-Destino/Origem ³±±				  
³±±																		  ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


Function AC830VLTRA( aAluno , cCurso , cPerlet , cHabili , cTurma , cSubTur , cTipo )    

Local 	cAluno		:= ""
Local 	i			:= 0
local 	cMsg		:= ""
local 	lMsg		:= .F.
Local 	lRet		:= .T.


if cTipo == '1'
	cMsg := STR0148
else
	cMsg := STR0149
Endif


For i := 1 to Len (aAluno)

	DbSetOrder(1)
	DbGotop()
	
	If JBE->( dbSeek( xFilial("JBE")+ aAluno[i] + cCurso + cPerlet + cHabili + cTurma ) ) .and. iif(lSubTurma,(  Empty(JBE->JBE_SUBTUR) .or. cSubTur == JBE->JBE_SUBTUR ),.T.)
		while ( JBE->(JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA) == xFilial("JBE")+aAluno[i] + cCurso + cPerlet + cHabili + cTurma ) .and. JBE->( !Eof() ) .and. iif( lSubTurma , (  Empty(JBE->JBE_SUBTUR) .or. cSubTur == JBE->JBE_SUBTUR ), .T.)
			If JBE->JBE_ATIVO == '1'
				cAluno = cAluno + chr(10) + chr(13) + STR0107 +  aAluno[i]
				lMsg := .T.
				lRet := .F.
			Endif
			JBE->(DbSkip())
		End
	Endif
Next i
cMsg += cAluno
If lMsg
	Alert(cMsg)
Endif

return ( lRet )

