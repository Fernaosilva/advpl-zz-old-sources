#Include "Protheus.ch"
#Include "Acaa715.ch"
                 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA715  ³ Autor ³ Karen Honda          ³ Data ³ 17/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ativar aluno matriculado no período letivo atual, que não  ³±±
±±³ foram ativos na promoção do aluno automaticamente, pois ainda estavam ³±±
±±³ cursando o período anterior                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Void                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAESP                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametros ³ cBxNumRA : Numero do RA                                  ³±±
±±³              cBxCurso : Codigo do Curso		                          ³±±
±±³              cBxPerLet : Período letivo que o aluno está ativo  	  ³±±
±±³              cBxHabili : Habilitacao		                          ³±±
±±³              cBxTurma : Turma       		                          ³±±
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
Function Acaa715(cBxNumRA, cBxCurso, cBxPerLet, cBxHabili, cBxTurma )

Local aSays     := {}
Local aButtons  := {}
Local nOpca     := 0
Local cCadastro := STR0001 // "Ativar alunos matriculados" 

Default cBxNumRA  := ""
Default cBxCurso  := ""
Default cBxPerLet := ""
Default cBxHabili := ""
Default cBxTurma  := ""

//Funcao de Ajuste SX
AjustaSX()                       

Pergunte("ACA715", .F.)

If Empty( cBxNumRA ) .or. Empty( cBxCurso ) .or. Empty( cBxPerLet ) .or. ( Empty( cBxTurma ) .and. Upper(AllTrim(FunName())) == "ACAA715")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ mv_par01 - Regime (Anual, Semestral, Bimestral, Outros)        ³
	//³ mv_par02 - Ano Letivo                                          ³
	//³ mv_par03 - Periodo Letivo                                      ³
	//³ mv_par04 - Curso de                                            ³
	//³ mv_par05 - Curso ate                                           ³
	//³ mv_par06 - Unidade de                                          ³
	//³ mv_par07 - Unidade ate                                         ³
	//³ mv_par08 - Ra de                                               ³
	//³ mv_par09 - RA ate                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desenha a tela do programa.                                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AADD(aSays,STR0002 ) // "  O objetivo deste programa ‚ é ativar os alunos que estão matriculados no "
	AADD(aSays,STR0003 ) // " período atual, porém não estão ativos devido a promoção ter sido feita antes do término "
	AADD(aSays,STR0004 ) //	"do período anterior. "		

	AADD(aButtons, { 5,.T.,{|| Pergunte("ACA715", .T. ) } } )
	AADD(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
	AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

	FormBatch( cCadastro, aSays, aButtons )
	
	if nOpca <> 1
		Return
	endif

Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa as variaveis e as perguntas.                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nOpca := 1
                                            
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa o Arquivo Header do Curso Vigente.                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JAH->( dbSetOrder(1) ) // JAH_FILIAL+JAH_CODIGO                                                                                                                                           
	JAH->( dbSeek( xFilial("JAH")+cBxCurso ) )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ mv_par01 - Regime (Anual, Semestral, Bimestral, Outros)        ³
	//³ mv_par02 - Ano Letivo                                          ³
	//³ mv_par03 - Periodo Letivo                                      ³
	//³ mv_par04 - Curso de                                            ³
	//³ mv_par05 - Curso ate                                           ³
	//³ mv_par06 - Unidade de                                          ³
	//³ mv_par07 - Unidade ate                                         ³
	//³ mv_par08 - Ra de                                               ³
	//³ mv_par09 - RA ate                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	mv_par01 := Posicione("JAF",1,xFilial("JAF") + JAH->JAH_CURSO + JAH->JAH_VERSAO,"JAF_REGIME")
	mv_par02 := Posicione("JAR",1,xFilial("JAR") + cBxCurso + cBxPerLet + cBxHabili,"JAR_ANOLET")
	mv_par03 := Posicione("JAR",1,xFilial("JAR") + cBxCurso + cBxPerLet + cBxHabili,"JAR_PERIOD")
	mv_par04 := cBxCurso
	mv_par05 := cBxCurso
	mv_par06 := JAH->JAH_UNIDAD
	mv_par07 := JAH->JAH_UNIDAD
	mv_par08 := cBxNumRA
	mv_par09 := cBxNumRA


Endif

     
If nOpca == 1
	Processa( {|| Ac715Proc() }, STR0005)// "Ativando alunos... Por favor aguarde."
EndIf

Return   

      
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Ac715Proc³ Autor ³Karen Honda           ³ Data ³ 17/01/07   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ativa os alunos matriculados no período atual, conforme filtro. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Ac715Proc                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nil                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAESP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
                         
Function Ac715Proc()

Local cQuery
Local cPerProx
Local dDataIni
Local lACPromo  := GetNewPar( "MV_ACPromo", .F. ) // promove o aluno para o proximo periodo automaticamente, quando tiver bolsa 100%

If lACPromo

	// seleciona os alunos matriculados e ativo
	cQuery := " SELECT JBE.JBE_NUMRA, JBE.JBE_SITUAC, JBE.JBE_ATIVO,JBE.JBE_CODCUR,JBE.JBE_PERLET,JBE.JBE_HABILI, JBE.JBE_TURMA "
	cQuery += "  from " + RetSqlName("JBE") + " JBE, "
	cQuery +=             RetSqlName("JAH") + " JAH, "
	cQuery +=             RetSqlName("JAF") + " JAF "
	cQuery += " where JBE_FILIAL = '" + xFilial("JBE") + "' "
	cQuery += "   and JAH_FILIAL = '" + xFilial("JAH") + "' "
	cQuery += "   and JAF_FILIAL = '" + xFilial("JAF") + "' "
	cQuery += "   and JBE_CODCUR between '" + mv_par04 + "' and '" + mv_par05 + "' "
	cQuery += "   and JAH_UNIDAD between '" + mv_par06 + "' and '" + mv_par07 + "' "
	cQuery += "   and JBE_NUMRA  between '" + mv_par08 + "' and '" + mv_par09 + "' "
	cQuery += "   and JBE_ANOLET = '" + mv_par02 + "' "
	cQuery += "   and JBE_PERIOD = '" + mv_par03 + "' "
	cQuery += "   AND JBE.JBE_SITUAC = '2' AND JBE.JBE_ATIVO = '1' "
	cQuery += "   and JBE_TIPO in ('1','3','4','6') "
	cQuery += "   and JBE_CODCUR = JAH_CODIGO "
	cQuery += "   and JAH_CURSO  = JAF_COD "
	cQuery += "   and JAH_VERSAO = JAF_VERSAO "
	if !Empty(mv_par01)
		cQuery += "   and JAF_REGIME = '" + mv_par01 + "' "
	endif
	cQuery += "   and JBE.D_E_L_E_T_ <> '*' "
	cQuery += "   and JAH.D_E_L_E_T_ <> '*' "
	cQuery += "   and JAF.D_E_L_E_T_ <> '*' "
	cQuery += "   and JBE_NUMRA NOT IN ( "
	cQuery += "   SELECT JBE_NUMRA FROM " + RetSQLName("JBE") + " WHERE "
	cQuery += "   JBE_FILIAL = '" + xFilial("JBE") + "' "
	cQuery += "   AND D_E_L_E_T_ =  ' ' "
	cQuery += "   AND JBE_CODCUR = JBE.JBE_CODCUR  "
	cQuery += "   AND JBE_NUMRA = JBE.JBE_NUMRA "
	cQuery += "   AND JBE_PERLET > JBE.JBE_PERLET "
	cQuery += "   AND JBE_ATIVO IN ('4', '5','6','7') )"
	cQuery += "   AND JBE_PERLET < ( "
	cQuery += "   SELECT MAX(JAR_PERLET) FROM " + RetSQLName("JAR") + " WHERE "
	cQuery += "   JBE_FILIAL = '" + xFilial("JBE") + "' "
	cQuery += "   AND D_E_L_E_T_ =  ' ' "
	cQuery += "   AND JAR_CODCUR = JBE_CODCUR )"
	cQuery += " order by JBE_CODCUR, JBE_PERLET "
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TMP1",.T.,.T.)

	While TMP1->( !Eof() )
                                           
	
		cPerProx := StrZero( Val(TMP1->JBE_PERLET)+1, TamSX3("JBE_PERLET")[1] ) //Pega o proximo periodo letivo 
			
		dDataIni := Posicione("JAR",1,xfilial("JAR")+TMP1->JBE_CODCUR+cPerProx+TMP1->JBE_HABILI,"JAR_DATA1") // pega a data de inicio do proximo periodo letivo
	
		If dDataBase >=dDataIni  // verifica se o próximo periodo já iniciou
			//localiza o proximo periodo e verifica se o aluno esta matriculado e nao ativo                              
			JBE->(DbSetOrder(1)) //JBE_FILIAL, JBE_NUMRA, JBE_CODCUR, JBE_PERLET, JBE_HABILI, JBE_TURMA, R_E_C_N_O_, D_E_L_E_T_
			If JBE->( DBSeek( xFilial( "JBE" ) + TMP1->JBE_NUMRA + TMP1->JBE_CODCUR + cPerProx + TMP1->JBE_HABILI + TMP1->JBE_TURMA ) )
	    		If JBE->JBE_ATIVO = "2" .and. JBE->JBE_SITUAC = "2"
	
					RecLock("JBE", .F.)
					JBE->JBE_ATIVO  := "1" // Ativo
					JBE->JBE_MENSAG := "" //Limpa mensagem
					JBE->(MsUnLock())                   
			
			
		    		//desativa o periodo anterior
					If JBE->( DBSeek( xFilial( "JBE" ) + TMP1->JBE_NUMRA + TMP1->JBE_CODCUR + TMP1->JBE_PERLET + TMP1->JBE_HABILI + TMP1->JBE_TURMA ) )
						RecLock("JBE", .F.)
						JBE->JBE_ATIVO  := "2" // nao Ativo
						JBE->(MsUnLock())
						If TCCanOpen(RetSqlName("JJ2"))
							JJ2->( dbSetOrder( 1 ) )
				   			If JJ2->( dbSeek( xFilial( "JJ2" ) + JBE->JBE_NUMRA + JBE->JBE_CODCUR ) )
				   				While xFilial( "JJ2" )+ JBE->JBE_NUMRA + JBE->JBE_CODCUR  == AllTrim( JJ2->JJ2_FILIAL + JJ2->JJ2_NUMRA + JJ2->JJ2_CURSO ) .and. !JJ2->(Eof())
									RecLock( "JJ2", .F. )	
									JJ2->JJ2_ATIVO  := "2"	
					   				JJ2->( MsUnlock() )
					   			   
					   				JJ2->(dbSkip())
					   			End
						    Endif
						Endif
    				EndIf                           
	
				EndIf	
			Endif                  
		EndIf

		TMP1->(DBSkip())
	
	EndDo
         
	TMP1->( dbCloseArea() )
	
EndIf
	
Return                

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³AjustaSX ³ Autor ³Karen honda   ³ Data ³23/01/2007          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta perguntas no SX1.                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSx()

//-- Criação de Perguntas
                        

PutSx1("ACA715","01","Regime ?"," "," ","mv_ch1" ,"C",3,0,0,"G","ExistCpo('SX5','FI' + mv_par01)","FI",,,"mv_par01","","",""," ","","","","","","","","","","","","")
PutSx1("ACA715","02","Ano Letivo ?"," "," ","mv_ch2" ,"C",4,0,0,"G","","",,,"mv_par02","","",""," ","","","","","","","","","","","","")
PutSx1("ACA715","03","Periodo do Ano ?"," "," ","mv_ch3" ,"C",2,0,0,"G","","",,,"mv_par03","","",""," ","","","","","","","","","","","","")
PutSx1("ACA715","04","Curso de ?"," "," ","mv_ch4" ,"C",6,0,0,"G","","JAH",,,"mv_par04","","",""," ","","","","","","","","","","","","")
PutSx1("ACA715","05","Curso ate ?"," "," ","mv_ch5" ,"C",6,0,0,"G","","JAH",,,"mv_par05","","",""," ","","","","","","","","","","","","")
PutSx1("ACA715","06","Unidade inicial ?"," "," ","mv_ch6" ,"C",6,0,0,"G","","JA3",,,"mv_par06","","",""," ","","","","","","","","","","","","")
PutSx1("ACA715","07","Unidade final ?"," "," ","mv_ch7" ,"C",6,0,0,"G","","JA3",,,"mv_par07","","",""," ","","","","","","","","","","","","")
PutSx1("ACA715","08","Aluno de ?"," "," ","mv_ch8" ,"C",15,0,0,"G","","JA2",,,"mv_par08","","",""," ","","","","","","","","","","","","")
PutSx1("ACA715","09","Aluno ate ?"," "," ","mv_ch9" ,"C",15,0,0,"G","","JA2",,,"mv_par09","","",""," ","","","","","","","","","","","","")


Return                                                                                                             
