#INCLUDE "TbiConn.ch"
#INCLUDE "Protheus.ch"                                                                          
#INCLUDE "ACAA060.ch"
#INCLUDE "APWEBEX.CH"
#INCLUDE "ACADEF.CH"
   
Static cSitADA := "001"          
Static cSitDEP := "002"
Static cSitDIS := "003"
Static cSitTRA := "004"
Static cSitTUT := "006"
Static cSitREG := "010"
Static cSitCPT := "011"
Static aSituac := { {"003", "8"},{"004", "7"},{"008", "9"},{"009", "9"},{"011", "8"} }
Static aPrefixo
Static cForma  := ""	// Deixar essa variavel como Static - ela esta sendo usada como returno de funcao em alguns pontos do sistema

Static lACMSTUR		:= .F. // parametro indica se o sistema deve permitir a matricula de alunos sem o vinculo com turmas
Static lACMSCF		:= .F. // parametro indica se o sistema deve permitir a matricula de alunos em cursos sem Calendario Finaneceiro
Static lACMSVAG		:= .F. // parametro indica se o sistema deve permitir a matricula em turmas sem vaga


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAA060  ³ Autor ³ Robson Alves          ³ Data ³ 10/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Movimentacao de Aluno.                                     ³±±
±±³          ³                                                            ³±±
±±³          ³ Permite que a entidade de ensino tenha acesso a todas as   ³±±
±±³          ³ informacoes do aluno.                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo Academico - Sigagac                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function Acaa060()

Local aCores := {	{ "JA2_STATUS == '1'", "BR_VERDE"		},; // Aluno Efetivo
					{ "JA2_STATUS == '2'", "BR_VERMELHO"	},; // Aluno Provisorio
					{ "JA2_STATUS == '3'", "BR_AZUL"		} } // Aluno Arquivado

Local cParVisib		:= GetNewPar( "MV_ACVISIB", "222222" )  	//Parametro que controla a regra da visibilidade

//Funcao de Ajuste SX
AjustaSX()
                    
//Verifica se existem ou não tabelas novas na base
Private lExistJDW	:= TCCanOpen(RetSqlName("JDW"))
Private lExistJDY	:= TCCanOpen(RetSqlName("JDY"))
Private lExistJE1	:= TCCanOpen(RetSqlName("JE1"))
Private lExistJGO	:= TCCanOpen(RetSqlName("JGO"))
Private lExistJGX	:= TCCanOpen(RetSqlName("JGX"))       
Private lExistJI6	:= TCCanOpen(RetSqlName("JI6")) 
Private lExistJHU	:= TCCanOpen(RetSqlName("JHU"))
Private lExistJHT	:= TCCanOpen(RetSqlName("JHT"))
Private lExistJF6	:= TCCanOpen(RetSqlName("JF6")) // formas de pagto
Private lOutCur		:= JAH->( FieldPos("JAH_OUTCUR") ) > 0 .and. JAR->( FieldPos("JAR_OUTCUR") ) > 0 .and. JBO->( FieldPos("JBO_OUTCUR") ) > 0
Private lSubTurma	:= JBL->( FieldPos("JBL_SUBTUR") ) > 0 .And. JBE->( FieldPos("JBE_SUBTUR") ) > 0 .And. JC7->( FieldPos("JC7_SUBTUR") ) > 0
Private lTPParc		:= JAH->( FieldPos("JAH_TPPARC") ) > 0
Private lVerBol		:= JC5->( FieldPos("JC5_VERBOL") ) > 0
Private lSequence	:= JBE->( FieldPos("JBE_SEQ") ) > 0 .and. JC7->( FieldPos("JC7_SEQ") ) > 0
Private lNaoCic		:= JAH->( FieldPos("JAH_MANCIC")) > 0       

Private cCadastro	 := STR0001 //"Movimentação do Aluno"
Private cCurso       := ""
Private cPerLet   	 := ""
Private cHabilitacao := ""  
Private cTurma    	 := ""
Private cSequence    := ""
Private lSoDP        := .F.
Private cCurAloc	 := ""
Private cPerAloc	 := ""
Private cHabAloc	 := ""
Private cTurAloc	 := ""
Private cJBETipo   	 := ""
Private cSubTur      := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()
 

//-- Indica que o conceito de sub-turma esta sendo utilizado.

aPrefixo := ACPrefixo()
Private aRotina := MenuDef() //Implementa menu funcional


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetuar a chamada da tela para seleção de segmentos se utilizar controle de visibilidade, pois a   ³
//³intervace MDI esta com probelmas em variáveis estáticas                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SubStr(cParVisib,1,1) == "1" .And. Len(AcRetFil()) == 0
	AcSelSeg()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Esta tela não necessita de filtro por isso deve permanecer utilizando a mBrowse³
//³e não a ACmBrowse                                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
mBrowse(6,1,22,75,"JA2",,,,,,aCores)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Devolve os indices padroes do SIGA.                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Aca060Manu³ Autor ³ Robson Alves          ³ Data ³ 10/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Manutencao na rotina de Movimentacao de Aluno(Visualiza e  ³±±
±±³          ³ Altera).                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC060Manut(eXPc1,eXPn1,eXPn2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Opcao selecionada                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function AC060Manut(cAlias, nReg, nOpc)

Local aSize       := MsAdvSize( .T. )
Local aObjects    := {}
Local aInfo       := {}
Local aPages	  := {}
Local aTitles     := {}
Local lOk         := .T.
Local aPosGetD    := {}
Local aListDoc    := {}        
Local aListTit    := {}
Local oEnable     := LoadBitmap( GetResources(), "ENABLE" )
Local oDisable    := LoadBitmap( GetResources(), "DISABLE" )
Local oDlgEsp
Local oFolder
Local oListDoc
Local oListTit
Local cArqTRB     := ""
Local cArqTR1     := ""
Local cArqTR2     := ""
Local cArqTR3     := ""
Local cArqTR5     := ""  // Disciplinas Externas - Aproveitamento de Estudos
Local cInd1TRB    := ""
Local cInd2TRB    := ""
Local cInd3TRB    := ""
Local cInd4TRB    := ""
Local cInd5TRB    := ""
Local cInd1TR1    := ""
Local cInd2TR1    := ""
Local cInd3TR1    := ""
Local cInd1TR2    := ""
Local cInd2TR2    := ""
Local cInd3TR2    := ""
Local cInd1TR3    := ""
Local cInd1TR5    := ""  // Disciplinas Externas - Aproveitamento de Estudos
Local cMarca      := GetMark()
Local nOpca       := 0
Local nCntFor     := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define os campos do Arquivo de Trabalho da Grade Curricular do Aluno.    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCampoTRB := {	{ "TRB_BITMAP", "N",  2, 0						},;
						{ "TRB_OK"    , "C",  2, 0						},;
						{ "TRB_CODCUR", "C", TamSX3("JA7_CODCUR")[1], 0},;
						{ "TRB_PERLET", "C",  2, 0						},;
						{ "TRB_HABILI", "C",  TamSX3("JC7_HABILI")[1],0},;
						{ "TRB_TURMA" , "C",  TamSX3("JC7_TURMA" )[1],0},;
						{ "TRB_DISCIP", "C", TamSX3("JAE_CODIGO")[1], 0},;
						{ "TRB_DDISCI", "C", TamSX3("JAE_DESC")[1], 0 	},;
						{ "TRB_SITDIS", "C",  3, 0 						},;
						{ "TRB_DSITDI", "C", 30, 0 						},;
						{ "TRB_CODLOC", "C",  6, 0 						},;
						{ "TRB_DLOCAL", "C", 30, 0 						},;
						{ "TRB_CODPRE", "C",  6, 0 						},;
						{ "TRB_DPREDI", "C", 30, 0 						},;
						{ "TRB_ANDAR" , "C",  3, 0 						},;
						{ "TRB_CODSAL", "C",  6, 0 						},;
						{ "TRB_DSALA" , "C", 30, 0 						},;
						{ "TRB_TPDISC", "C",  1, 0 						},;
						{ "TRB_SITUAC", "C",  1, 0 						},;
						{ "TRB_DESSIT", "C", 30, 0 						},;
						{ "TRB_DIASEM", "C",  1, 0 						},;
						{ "TRB_CODHOR", "C",  6, 0 						},;
						{ "TRB_HORA1" , "C",  5, 0 						},;
						{ "TRB_HORA2" , "C",  5, 0 						},;
						{ "TRB_CODPRF", "C",  6, 0 						},;
						{ "TRB_NOMPRF", "C", 30, 0 						},;
						{ "TRB_CODPR2", "C",  6, 0 						},;
						{ "TRB_NOMPR2", "C", 30, 0 						},;
						{ "TRB_CODPR3", "C",  6, 0 						},;
						{ "TRB_NOMPR3", "C", 30, 0 						},;
						{ "TRB_CODPR4", "C",  6, 0 						},;
						{ "TRB_NOMPR4", "C", 30, 0 						},;
						{ "TRB_CODPR5", "C",  6, 0 						},;
						{ "TRB_NOMPR5", "C", 30, 0 						},;
						{ "TRB_CODPR6", "C",  6, 0 						},;
						{ "TRB_NOMPR6", "C", 30, 0 						},;
						{ "TRB_CODPR7", "C",  6, 0 						},;
						{ "TRB_NOMPR7", "C", 30, 0 						},;
						{ "TRB_CODPR8", "C",  6, 0 						},;
						{ "TRB_NOMPR8", "C", 30, 0 						},;
						{ "TRB_OUTCUR", "C", TamSX3("JC7_OUTCUR")[1], 0, },;
						{ "TRB_DOUTC" , "C", 30, 0 						},;
						{ "TRB_OUTPER", "C",  2, 0 						},;
						{ "TRB_OUTHAB", "C", TamSX3("JC7_OUTHAB")[1], 0	},;
						{ "TRB_OUTTUR", "C", TamSX3("JC7_OUTTUR")[1], 0	},;
						{ "TRB_CURORI", "C", TamSX3("JC7_CURORI")[1], 0	},;
						{ "TRB_DCUROR", "C", TamSX3("JAH_DESC")[1], 0 	},;
						{ "TRB_DISORI", "C", TamSX3("JAE_CODIGO")[1], 0 },;
						{ "TRB_DDISOR", "C", TamSX3("JAE_DESC")[1], 0 	},;
						{ "TRB_SITORI", "C",  3, 0 						},;
						{ "TRB_DSITOR", "C", 30, 0 						},;
						{ "TRB_PERORI", "C",  2, 0 						},;
						{ "TRB_HABORI", "C", TamSX3("JC7_HABILI")[1], 0 },;
						{ "TRB_MEDFIM", "N", TamSX3("JC7_MEDFIM")[1], TamSX3("JC7_MEDFIM")[2] },;
						{ "TRB_MEDCON", "C", TamSX3("JC7_MEDCON")[1], 0 },;
						{ "TRB_DESMCO", "C", TamSX3("JCO_DESMCO")[1], 0	},;
						{ "TRB_CODINS", "C",  6, 0 						},;
						{ "TRB_ANOINS", "C", TamSX3("JC7_ANOINS")[1], 0},;
						{ "TRB_TURORI", "C", TamSX3("JC7_TURORI")[1], 0	},;
						{ "TRB_TIPCUR", "C",  3, 0	                    },;
						{ "TRB_DTIPCU", "C", 30, 0	                    },;
						{ "TRB_APRCUR", "C",  1, 0 						},;
						{ "TRB_ITEM"  , "C", TamSX3("JBL_ITEM")[1], 0	}  }
						
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define os campos do Arquivo de Trabalho da Grade Curricular de outro cur-³
//³ so.                                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCampoTR1 := {	{ "TR1_OK"    , "C",  2, 0 						},;
						{ "TR1_CURSO" , "C", TamSX3("JC7_CODCUR")[1], 0 },;
						{ "TR1_PERLET", "C",  2, 0 						},;
						{ "TR1_HABILI", "C",  TamSX3("JC7_HABILI")[1], 0},;
						{ "TR1_TURMA" , "C",  TamSX3("JC7_TURMA" )[1], 0},;
						{ "TR1_DISCIP", "C", TamSX3("JAE_CODIGO")[1], 0 },;
						{ "TR1_DDISCI", "C", TamSX3("JAE_DESC")[1], 0 	},;
						{ "TR1_CODLOC", "C",  6, 0 						},;
						{ "TR1_DLOCAL", "C", 30, 0 						},;
						{ "TR1_CODPRE", "C",  6, 0 						},;
						{ "TR1_DPREDI", "C", 30, 0 						},;
						{ "TR1_ANDAR" , "C",  3, 0 						},;
						{ "TR1_CODSAL", "C",  6, 0 						},;
						{ "TR1_DSALA" , "C", 30, 0 						},;
						{ "TR1_SITDIS", "C",  3, 0 						},;
						{ "TR1_DSITDI", "C", 30, 0 						},;
						{ "TR1_DIASEM", "C",  1, 0 						},;
						{ "TR1_CODHOR", "C",  6, 0 						},;
						{ "TR1_HORA1" , "C",  5, 0 						},;
						{ "TR1_HORA2" , "C",  5, 0 						},;
						{ "TR1_CODPRF", "C",  6, 0 						},;
						{ "TR1_NOMPRF", "C", 30, 0 						},;
						{ "TR1_CODPR2", "C",  6, 0 						},;
						{ "TR1_NOMPR2", "C", 30, 0 						},;
						{ "TR1_CODPR3", "C",  6, 0 						},;
						{ "TR1_NOMPR3", "C", 30, 0						},;
						{ "TR1_CODPR4", "C",  6, 0 						},;
						{ "TR1_NOMPR4", "C", 30, 0 						},;
						{ "TR1_CODPR5", "C",  6, 0 						},;
						{ "TR1_NOMPR5", "C", 30, 0 						},;
						{ "TR1_CODPR6", "C",  6, 0 						},;
						{ "TR1_NOMPR6", "C", 30, 0 						},;
						{ "TR1_CODPR7", "C",  6, 0 						},;
						{ "TR1_NOMPR7", "C", 30, 0 						},;
						{ "TR1_CODPR8", "C",  6, 0 						},;
						{ "TR1_NOMPR8", "C", 30, 0 						},; 
						{ "TR1_ITEM"  , "C", TamSX3("JBL_ITEM")[1], 0	} }
						
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define os campos do Arquivo de Trabalho das Dependencias.                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCampoTR2 := { 	{ "TR2_OK"    , "C",  2, 0 						},;
						{ "TR2_DISORI", "C", TamSX3("JAE_CODIGO")[1], 0 },;
						{ "TR2_SITORI", "C",  3, 0 						},;
						{ "TR2_CURSO" , "C", TamSX3("JC7_CODCUR")[1], 0 },;
						{ "TR2_DCURSO", "C", 30, 0 						},;
						{ "TR2_PERLET", "C",  2, 0 						},;
						{ "TR2_HABILI", "C",  TamSX3("JC7_HABILI")[1], 0},;
						{ "TR2_TURMA" , "C",  TamSX3("JC7_TURMA" )[1], 0},;
						{ "TR2_DISCIP", "C", TamSX3("JAE_CODIGO")[1], 0 },;
						{ "TR2_DDISCI", "C", TamSX3("JAE_DESC")[1], 0 	},;
						{ "TR2_CODLOC", "C",  6, 0 						},;
						{ "TR2_DLOCAL", "C", 30, 0 						},;
						{ "TR2_CODPRE", "C",  6, 0 						},;
						{ "TR2_DPREDI", "C", 30, 0 						},;
						{ "TR2_ANDAR" , "C",  3, 0 						},;
						{ "TR2_CODSAL", "C",  6, 0 						},;
						{ "TR2_DSALA" , "C", 30, 0 						},;
						{ "TR2_SITDIS", "C",  3, 0 						},;
						{ "TR2_DSITDI", "C", 30, 0 						},;
						{ "TR2_DIASEM", "C",  1, 0 						},;
						{ "TR2_CODHOR", "C",  6, 0 						},;
						{ "TR2_HORA1" , "C",  5, 0 						},;
						{ "TR2_HORA2" , "C",  5, 0 						},;
						{ "TR2_CODPRF", "C",  6, 0 						},;
						{ "TR2_CODPR2", "C",  6, 0 						},;
						{ "TR2_CODPR3", "C",  6, 0 						},;
						{ "TR2_CODPR4", "C",  6, 0 						},;
						{ "TR2_CODPR5", "C",  6, 0 						},;
						{ "TR2_CODPR6", "C",  6, 0 						},;
						{ "TR2_CODPR7", "C",  6, 0 						},;
						{ "TR2_CODPR8", "C",  6, 0 						},;
						{ "TR2_NOMPRF", "C", 30, 0 						},;
						{ "TR2_NOMPR2", "C", 30, 0 						},;
						{ "TR2_NOMPR3", "C", 30, 0 						},;
						{ "TR2_NOMPR4", "C", 30, 0 						},;
						{ "TR2_NOMPR5", "C", 30, 0 						},;
						{ "TR2_NOMPR6", "C", 30, 0 						},;
						{ "TR2_NOMPR7", "C", 30, 0 						},;
						{ "TR2_NOMPR8", "C", 30, 0 						},;
						{ "TR2_PERORI", "C",  2, 0 						},;
						{ "TR2_HABORI", "C",  TamSX3("JC7_HABILI")[1], 0},;
						{ "TR2_TURORI", "C", TamSX3("JC7_TURORI")[1], 0},;
						{ "TR2_ITEM"  , "C", TamSX3("JBL_ITEM")[1], 0	}  } 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define os campos do Arquivo de Trabalho de Aproveitamento de Estudo      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCampoTR3 := { 	{ "TR3_OK"    , "C",  2						, 0							},;
						{ "TR3_PERLET", "C",  2						, 0							},;
						{ "TR3_HABILI", "C", TamSX3("JC7_HABILI")[1], 0							},;
						{ "TR3_DISCIP", "C", TamSX3("JAE_CODIGO")[1], 0 						},;
						{ "TR3_DDISCI", "C", TamSX3("JAE_DESC")[1]	, 0 						},;
						{ "TR3_MEDFIM", "N", TamSX3("JCO_MEDFIM")[1], TamSX3("JCO_MEDFIM")[2] 	},;
						{ "TR3_MEDCON", "C", TamSX3("JCO_MEDCON")[1], 0 						},;
						{ "TR3_DESMCO", "C", TamSX3("JCO_DESMCO")[1], 0 						},;
						{ "TR3_CODINS", "C",  6						, 0 						},;
						{ "TR3_NOMINS", "C", 40						, 0 						},;
						{ "TR3_TIPCUR", "C",  3						, 0							},;
						{ "TR3_DTIPCU", "C", 30						, 0							},;
						{ "TR3_MEMO1" , "C",  6						, 0							},;
						{ "TR3_ANOINS", "C", TamSX3("JC7_ANOINS")[1], 0 						} }
						
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define os campos do Arquivo de Trabalho de Log                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCampoTR4 := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define os campos do Arquivo de Trabalho das Disciplinas equivalentes de  ³
//³ outras Instituicoes. Disciplinas Externas                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCampoTR5 := {    { "JD1_ITEM", "C", 2, 0 },;
                        { "JD1_NUMRA", "C", 15, 0 },;
						{ "JD1_CODCUR", "C", TamSX3("JD1_CODCUR")[1], 0 },;
						{ "JD1_PERLET", "C", TamSX3("JD1_PERLET")[1], 0 },;
						{ "JD1_HABILI", "C", TamSX3("JD1_HABILI")[1], 0 },;
						{ "JD1_DISCIP", "C", TamSX3("JD1_DISCIP")[1], 0 },;
						{ "JD1_DISEXT", "C", TamSX3("JD1_DISEXT")[1], 0 },;
						{ "JD1_CARGA" , "N", TamSX3("JD1_CARGA")[1] , TamSX3("JD1_CARGA")[2] },;
						{ "JD1_NOTA"  , "N", TamSX3("JD1_NOTA")[1]  , TamSX3("JD1_NOTA")[2]  },;
						{ "JD1_CONCEI", "C", TamSX3("JD1_CONCEI")[1], 0 },;
						{ "JD1_CODINS", "C", TamSX3("JD1_CODINS")[1], 0 },;
						{ "JD1_NOMINS", "C", TamSX3("JD1_NOMINS")[1], 0 }}


Local aButtons := {	{ 'PROJETPMS', { || AC060VERGR(cMarca,nOpc) }, STR0008, STR0112 },;		//"Alocação do Aluno" ### "Aloc. Aluno"
					{ 'BRANCO'   , { || AC060LEGEN(2,oFolder)   }, STR0007 } }				//"Legenda"
Local nTamModali	:= 0  // tamanho do campo Modalidade da disciplina + descricao JBL_MODALI
Local lConfirma		:= .T. //Indica se executa a funcao de gravacao dos dados quando a tela for confirmada

Private aHeader     := {}
Private aCols       := {}
Private aColsJGX	:= {}
Private aHeaderJGX	:= {}
Private aCursos     := {}
Private aListOutGrd := {}
Private nPosCurso   := 0
Private nIndexJBL   := 0
Private lVisual     := ( (nOpc == 2) .or. (nOpc == 5) )
Private lMatricula  := (nOpc == 3)
Private lAltera     := (nOpc == 4)
Private lEstorno    := (nOpc == 5)
Private aDadosCurso := {}
Private aListDP     := {}
Private aSitDisc    := {}
Private aMemoDisp	:= {}		// Vetor com as justificativas de dispensas das disciplinas
Private lAltJBH     := .F.
Private aDadosJBH   := {}
Private aListCur    := {}   // Array com Cursos Vigentes Listados no caso de Filtro pela rotina Alocação Alunos
Private nMat        := 1	//indica a gravacao do log para liberacao da matricula
Private ndis 		:= 0   //indica a gravacao do log para alteracao da grade curricular
Private lGravJE1    := .F. //indica se deve ser gravado a tabela JE1 de logs
Private aGets       := {}
Private aTela       := {}
Private lAtuJC7		:= .F. //Indica se sera atualizada a tabela JC7 quando for alterada a situacao do componente curricular  
Private lVerAtuJI6  := .F. //Indica se sera Verificada e Atualizada a tabela JI6 quando for alterada a situacao da disciplina                  
Private cPerg       := "ACA060" 
Private lOutGrd		:= existblock("OUTGRD060")
Private aRet		:= {}
Private lMatrRetorno:= .F. //Variavel para controlar se permite matricular o aluno novamente no curso como um retorno para o mesmo curso
//Variaveis usadas no ponto de entrada A060GRADE utilizado para adicionar campo especifico (COMBOBOX)
//criado para atender o cliente IBTA - Projeto FS070815 - Alteração da forma de cobrança - Financeiro
Private cCpoGrade   := ""		//Campo

If FunName() == "ACAA241"
	Private cCadastro	 := STR0001 //"Movimentação do Aluno"
	Private cCurso       := ""
	Private cPerLet   	 := ""
	Private cHabilitacao := ""  
	Private cTurma    	 := ""
	Private cSequence    := ""
	Private lSoDP        := .F.
	Private cCurAloc	 := ""
	Private cPerAloc	 := ""
	Private cHabAloc	 := ""
	Private cTurAloc	 := ""
	Private cJBETipo   	 := ""
	Private cSubTur      := ""
	Private Inclui		:= .F.
	Private lExistJDW	:= TCCanOpen(RetSqlName("JDW"))
	Private lExistJDY	:= TCCanOpen(RetSqlName("JDY"))
	Private lExistJE1	:= TCCanOpen(RetSqlName("JE1"))
	Private lExistJGO	:= TCCanOpen(RetSqlName("JGO"))
	Private lExistJGX	:= TCCanOpen(RetSqlName("JGX"))       
	Private lExistJI6	:= TCCanOpen(RetSqlName("JI6")) 
	Private lExistJHU	:= TCCanOpen(RetSqlName("JHU"))
	Private lExistJHT	:= TCCanOpen(RetSqlName("JHT"))
	Private lExistJF6	:= TCCanOpen(RetSqlName("JF6")) // formas de pagto
	Private lOutCur		:= JAH->( FieldPos("JAH_OUTCUR") ) > 0 .and. JAR->( FieldPos("JAR_OUTCUR") ) > 0 .and. JBO->( FieldPos("JBO_OUTCUR") ) > 0
	Private lSubTurma	:= JBL->( FieldPos("JBL_SUBTUR") ) > 0 .And. JBE->( FieldPos("JBE_SUBTUR") ) > 0 .And. JC7->( FieldPos("JC7_SUBTUR") ) > 0
	Private lTPParc		:= JAH->( FieldPos("JAH_TPPARC") ) > 0
	Private lVerBol		:= JC5->( FieldPos("JC5_VERBOL") ) > 0
	Private lSequence	:= JBE->( FieldPos("JBE_SEQ") ) > 0 .and. JC7->( FieldPos("JC7_SEQ") ) > 0
	Private lNaoCic		:= JAH->( FieldPos("JAH_MANCIC")) > 0       
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define os campos do Arquivo de Trabalho de Log                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCampoTR4 := Iif(!lExistJE1, {}, { 	{ "TR4_USER"  , "C", TamSX3("JE1_USER"  )[1], 0},;
											{ "TR4_DTLIB" , "D", TamSX3("JE1_DTLIB" )[1], 0},;
											{ "TR4_HORLIB", "C", TamSX3("JE1_HORLIB")[1], 0},;
											{ "TR4_MOTIVO", "M", TamSX3("JE1_MOTIVO")[1], 0},;
											{ "TR4_CURVIG", "C", TamSX3("JE1_CURVIG")[1], 0},;
											{ "TR4_PERLET", "C", TamSX3("JE1_PERLET")[1], 0},;
											{ "TR4_HABILI", "C", TamSX3("JE1_HABILI")[1], 0},;
											{ "TR4_TURMA" , "C", TamSX3("JE1_TURMA" )[1], 0},;
											{ "TR4_NUMRA" , "C", TamSX3("JE1_NUMRA" )[1], 0},;
											{ "TR4_TIPO"  , "C", TamSX3("JE1_TIPO"  )[1], 0},;
											{ "TR4_DISCIP", "C", TamSX3("JE1_DISCIP")[1], 0},;
											{ "D_E_L_E_T_", "C", 1                      , 0}})


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01 - Promoção conforme grade cur.?                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lMatricula 
	AjustaSx1(cPerg)
	If !Pergunte(cPerg, .T.)
		Return NIL
	EndIf
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existem as tabelas de Estorno³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lExistJHT .or. lExistJHU
	aAdd( aButtons, { 'ALT_CAD'  , { || ACEstorna( JA2->JA2_NUMRA,,,,,,iif(lEstorno,.F.,.T. ) )}, "Log de Operações", "Log Oper." }   ) // Equivalencias Especificas
endif                 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Acrescenta o campo JBL_MODALI nos arquivos de trabalho				³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if JBL->(FieldPos("JBL_MODALI") ) > 0 
	nTamModali := (TamSX3("JBL_MODALI")[1]+TamSX3("JBL_DMODAL")[1])  // tamanho da modalidade + descricao
	aAdd(aCampoTRB, { "TRB_MODALI", "C",  nTamModali, 0 })  
	aAdd(aCampoTR1, { "TR1_MODALI", "C",  nTamModali, 0 })
	aAdd(aCampoTR2, { "TR2_MODALI", "C",  nTamModali, 0 })
endif    											

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Bloquear a alteração deste aluno enquanto estivermos dando manutenção³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( lMatricula .Or. lAltera .Or. lEstorno )
	If !SoftLock("JA2")
		Return(NIL)
	EndIf
EndIf

//-- Cria os campos de sub-turma nos arquivos de trabalho.
If lSubTurma
	Aadd( aCampoTRB, { "TRB_SUBTUR", "C",  TamSX3("JBL_SUBTUR")[1], 0 } )
	Aadd( aCampoTR1, { "TR1_SUBTUR", "C",  TamSX3("JBL_SUBTUR")[1], 0 } )
	Aadd( aCampoTR2, { "TR2_SUBTUR", "C",  TamSX3("JBL_SUBTUR")[1], 0 } )
EndIf

if ( lMatricula .or. lAltera .or. lEstorno ) .and. ExistBlock("AC060Vld")
	lOk := ExecBlock("AC060Vld", .F., .F.)
endif

//Cria campo TOTFAL no arquivo de trabalho de disciplinas externas
If JD1->( FieldPos("JD1_TOTFAL"))>0
	Aadd(aCampoTR5, { "JD1_TOTFAL", "N", TamSX3("JD1_TOTFAL")[1], 0 } )
	Aadd(aCampoTR5, { "JD1_ANOMED", "C", TamSX3("JD1_ANOMED")[1], 0 } )
	Aadd(aCampoTR5, { "JD1_ANOINS", "C", TamSX3("JD1_ANOINS")[1], 0 } )		
	Aadd(aCampoTR5, { "JD1_TIPCUR", "C", TamSX3("JD1_TIPCUR")[1], 0 } )		
EndIf	
Aadd(aCampoTR5, { "JD1_DELET", "C", 1, 0 } )
if lOk
	If nOpc <> 2 .and. ( JA2->JA2_ACAOJU == '1' ) // Acao Judicial
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Esta opcao somente pode ser efetuada para alunos que nao tenham acao judicial ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Help(" ", 1, "ACAA060_22")
		
	ElseIf JA2->JA2_STATUS == "3"
		Aviso( STR0064, STR0102, {"Ok"} )	//"Problema"###"Este aluno já foi arquivado. Para movimentá-lo é necessário recuperá-lo pelo cadastro de alunos."

	Else
		if Select("TRB") > 0
			dbSelectArea("TRB")
			dbCloseArea()
		endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria o Arquivo de Trabalho que tera a Grade Curricular atual do aluno.   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cArqTRB := CriaTrab(aCampoTRB, .T.)
		
		dbUseArea(.T.,,cArqTRB,"TRB",.F.)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria Indice 1 do Arquivo de Trabalho com a Grade Curricular do aluno.    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cInd1TRB := CriaTrab(Nil, .F.)
		
		If lSubTurma
			IndRegua("TRB",cInd1TRB,"TRB_CODCUR + TRB_PERLET + TRB_HABILI + TRB_TURMA + TRB_DIASEM + TRB_HORA1 + TRB_SUBTUR",,,STR0009)  //"Indexando Arquivo de Trabalho"
		Else
			IndRegua("TRB",cInd1TRB,"TRB_CODCUR + TRB_PERLET + TRB_HABILI + TRB_TURMA + TRB_DIASEM + TRB_HORA1",,,STR0009)  //"Indexando Arquivo de Trabalho"
		EndIf
		
		dbClearIndex()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria Indice 2 do Arquivo de Trabalho com a Grade Curricular do aluno.    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cInd2TRB := CriaTrab(Nil, .F.)
		
		IndRegua("TRB",cInd2TRB,"TRB_OK + TRB_DISCIP",,"!Empty(TRB_OK)",STR0009)  //"Indexando Arquivo de Trabalho"
		
		dbClearIndex()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria Indice 3 do Arquivo de Trabalho com a Grade Curricular do aluno.    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cInd3TRB := CriaTrab(Nil, .F.)
		
		If lSubTurma
			IndRegua("TRB",cInd3TRB,"TRB_CODCUR + TRB_PERLET + TRB_HABILI + TRB_TURMA + TRB_DISCIP + TRB_DIASEM + TRB_HORA1 + TRB_HORA2 + TRB_CODLOC + TRB_CODPRE + TRB_ANDAR + TRB_CODSAL + TRB_SUBTUR",,,STR0009)  //"Indexando Arquivo de Trabalho"
		Else
			IndRegua("TRB",cInd3TRB,"TRB_CODCUR + TRB_PERLET + TRB_HABILI + TRB_TURMA + TRB_DISCIP + TRB_DIASEM + TRB_HORA1 + TRB_HORA2 + TRB_CODLOC + TRB_CODPRE + TRB_ANDAR + TRB_CODSAL",,,STR0009)  //"Indexando Arquivo de Trabalho"
		EndIf
		
		dbClearIndex()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria Indice 3 do Arquivo de Trabalho com a Grade Curricular do aluno.    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cInd4TRB := CriaTrab(Nil, .F.)
		
		IndRegua("TRB",cInd4TRB,"TRB_DIASEM",,,STR0009)  //"Indexando Arquivo de Trabalho"
		
		dbClearIndex()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria Indice 5 do Arquivo de Trabalho com a Grade Curricular do aluno.    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cInd5TRB := CriaTrab(Nil, .F.)
		
		IndRegua("TRB",cInd5TRB,"TRB_DISCIP",,,STR0009)  //"Indexando Arquivo de Trabalho"
		
		dbClearIndex()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Abre os indices do Arquivo de Trabalho.                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSetIndex(cInd1TRB + OrdBagExt())
		dbSetIndex(cInd2TRB + OrdBagExt())
		dbSetIndex(cInd3TRB + OrdBagExt())
		dbSetIndex(cInd4TRB + OrdBagExt())
		// Disciplinas cursadas em outras Instituições de Ensino
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Cria o Arquivo de Trabalho relacionado as Disciplinas Externas³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Select("TR5") > 0
			dbSelectArea("TR5")
			dbCloseArea()
		EndIf        
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria o Arquivo de Trabalho das disciplinas equivalentes de outras instituicoes. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cArqTR5 := CriaTrab(aCampoTR5, .T.)
		dbUseArea(.T.,,cArqTR5,"TR5",.F.,.F.)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria Indice 1 do Arquivo de Trabalho.                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cInd1TR5 := CriaTrab(Nil, .F.)
		IndRegua("TR5",cInd1TR5,"JD1_NUMRA + JD1_CODCUR + JD1_PERLET + JD1_HABILI + JD1_DISCIP + JD1_ITEM",,,STR0010)  // "Criando indice do Arquivo de Trabalho"		
		dbClearIndex()  
		
		dbSetIndex(cInd1TR5 + OrdBagExt()) // Disciplinas Externas - Outras Instituições de Ensino
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria o Arquivo de Trabalho que tera as Outras Grades Curriculares.       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cArqTR1 := CriaTrab(aCampoTR1, .T.)
		
		dbUseArea(.T.,,cArqTR1,"TR1",.F.)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria o Indice 1 do Arquivo de Trabalho com as Outras Grades Curriculares.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cInd1TR1 := CriaTrab(Nil, .F.)
		
		IndRegua("TR1",cInd1TR1,"TR1_CURSO + TR1_PERLET + TR1_HABILI + TR1_TURMA + TR1_DIASEM + TR1_HORA1",,,STR0009)  //"Indexando Arquivo de Trabalho"
		
		dbClearIndex()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria o Indice 2 do Arquivo de Trabalho com as Outras Grades Curriculares.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cInd2TR1 := CriaTrab(Nil, .F.)
		
		IndRegua("TR1",cInd2TR1,"TR1_OK + TR1_DIASEM + TR1_HORA1",,,STR0009)  //"Indexando Arquivo de Trabalho"
		
		dbClearIndex()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria o Indice 3 do Arquivo de Trabalho com as Outras Grades Curriculares.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cInd3TR1 := CriaTrab(Nil, .F.)
		
		IndRegua("TR1",cInd3TR1,"TR1_CURSO + TR1_PERLET + TR1_HABILI + TR1_TURMA + TR1_DISCIP + TR1_DIASEM + TR1_HORA1",,,STR0009)  //"Indexando Arquivo de Trabalho"
		
		dbClearIndex()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Abre os indices do Arquivo de Trabalho.                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSetIndex(cInd1TR1 + OrdBagExt())
		dbSetIndex(cInd2TR1 + OrdBagExt())
		dbSetIndex(cInd3TR1 + OrdBagExt())
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria o Arquivo de Trabalho das Dependencias.                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cArqTR2 := CriaTrab(aCampoTR2, .T.)
		
		dbUseArea(.T.,,cArqTR2,"TR2",.F.)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria o Indice 1 do Arquivo de Trabalho das Dependencias.                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cInd1TR2 := CriaTrab(Nil, .F.)
		
		IndRegua("TR2",cInd1TR2,"TR2_DISORI + TR2_DIASEM + TR2_HORA1",,,STR0009)  //"Indexando Arquivo de Trabalho"
		
		dbClearIndex()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria o Indice 2 do Arquivo de Trabalho das Dependencias.                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cInd2TR2 := CriaTrab(Nil, .F.)
		
		IndRegua("TR2",cInd2TR2,"TR2_OK + TR2_DIASEM + TR2_HORA1",,,STR0009)  //"Indexando Arquivo de Trabalho"
		
		dbClearIndex()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria o Indice 3 do Arquivo de Trabalho das Dependencias.                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cInd3TR2 := CriaTrab(Nil, .F.)
		
		IndRegua("TR2",cInd3TR2,"TR2_CURSO + TR2_PERLET + TR2_HABILI + TR2_TURMA + TR2_DISORI + TR2_DISCIP + TR2_DIASEM + TR2_HORA1",,,STR0009)  //"Indexando Arquivo de Trabalho"
		
		dbClearIndex()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Abre os indices do Arquivo de Trabalho.                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSetIndex(cInd1TR2 + OrdBagExt())
		dbSetIndex(cInd2TR2 + OrdBagExt())
		dbSetIndex(cInd3TR2 + OrdBagExt())
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria o Arquivo de Trabalho de Aproveitamento de Estudo ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cArqTR3 := CriaTrab(aCampoTR3, .T.)
		
		dbUseArea(.T.,,cArqTR3,"TR3",.F.)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria o Indice 1 do Arquivo de Aproveitamento de Estudo.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cInd1TR3 := CriaTrab(Nil, .F.)
		
		IndRegua("TR3",cInd1TR3,"TR3_PERLET+TR3_HABILI+TR3_DISCIP",,,STR0009)  //"Indexando Arquivo de Trabalho"
		
		dbClearIndex()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Abre os indices do Arquivo de Trabalho. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSetIndex(cInd1TR3 + OrdBagExt())

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria o Arquivo de Trabalho de Log                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lExistJE1
			cArqTR4 := CriaTrab(aCampoTR4, .T.)
		
			dbUseArea(.T.,,cArqTR4,"TR4",.F.)
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Cria o Indice 1 do Arquivo de Logs.                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cInd1TR4 := CriaTrab(Nil, .F.)
		
			IndRegua("TR4",cInd1TR4,"TR4_CURVIG+TR4_PERLET+TR4_HABILI+TR4_TURMA+TR4_NUMRA+TR4_TIPO+TR4_DISCIP",,,STR0009)  //"Indexando Arquivo de Trabalho"
		
			dbClearIndex()
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Abre os indices do Arquivo de Trabalho. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSetIndex(cInd1TR4 + OrdBagExt())
		EndIf

		dbSelectArea("JA2")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Alimenta as variaveis de memoria da enchoice                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RegToMemory("JA2")
		
		SA1->(dbSetOrder(1))
		SA1->(dbSeek(xFilial("SA1") + JA2->JA2_CLIENT + JA2->JA2_LOJA))
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta Listbox dos Titulos e dos Documentos.                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AC060MTTIT(@aListTit)
		AC060MTDOC(@aListDoc)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Configura variaveis do Objeto Folder.                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Aadd(aTitles,STR0011) //"Dados Financeiros"
		Aadd(aTitles,STR0012) //"Documentos"
		
		Aadd(aPages,"HEADER")
		Aadd(aPages,"HEADER")
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Calcula as dimensoes dos objetos.                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AAdd( aObjects, { 100, 60,.T.,.T. } )
		AAdd( aObjects, { 100,100,.T.,.T.,.T. } )
		
		aInfo    := { aSize[1],aSize[2],aSize[3],aSize[4], 3, 3 }
		aPosObj  := MsObjSize( aInfo, aObjects,.T. )
		aPosGetD := { 5, 5, aPosObj[ 2, 4 ] - 18, aPosObj[ 2, 3 ] - 8 }
		
		DEFINE MSDIALOG oDlgEsp TITLE cCadastro FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta a Enchoice.                                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		EnChoice( cAlias,nReg,nOpc,,,,, aPosObj[1], , nOpc, , , , , ,.T. )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta o Objeto Folder.                                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oFolder := TFolder():New( aPosObj[2,1],aPosObj[2,2],aTitles,aPages,oDlgEsp,,,,.T.,.T.,aPosObj[2,3],aPosObj[2,4])
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Consistencia a cada mudanca de pasta do Objeto Folder                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oFolder:bSetOption := { |nAtu| Aca060Muda(nAtu, oFolder:nOption, @oDlgEsp, @oFolder)}
		
		For nCntFor := 1 To Len(oFolder:aDialogs)
			oFolder:aDialogs[nCntFor]:oFont := oDlgEsp:oFont
		Next nCntFor
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ ListBox com os titulos do aluno.                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ aPosGetD[1] ,aPosGetD[2] LISTBOX oListTit Fields HEADER "",STR0013,STR0014,STR0015,STR0016,STR0017,STR0018,STR0019 SIZE aPosObj[2,3]-13,aPosObj[2,4]-23 NOSCROLL OF oFolder:aDialogs[1] PIXEL //"Número"###"Parcela"###"Prefixo"###"Tipo"###"Valor"###"Vencimento"###"Saldo"
		
		oListTit:SetArray(aListTit)
		oListTit:bLine := { || { If(aListTit[oListTit:nAt][1],oDisable,oEnable), aListTit[oListTit:nAt,2],aListTit[oListTit:nAt,3],aListTit[oListTit:nAt,4],aListTit[oListTit:nAt,5],aListTit[oListTit:nAt,6],aListTit[oListTit:nAt,7],aListTit[oListTit:nAt,8]}}
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ ListBox com a documentacao do aluno.                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ aPosGetD[1] ,aPosGetD[2] LISTBOX oListDoc Fields HEADER "",STR0020,STR0021,STR0022 SIZE aPosObj[2,3]-13,aPosObj[2,4]-23 NOSCROLL OF oFolder:aDialogs[2] PIXEL //"Número RA"###"Código Curso"###"Documento"
		
		oListDoc:SetArray(aListDoc)
		oListDoc:bLine := { || {If(aListDoc[oListDoc:nAt,1],oEnable,oDisable),aListDoc[oListDoc:nAt,2],aListDoc[oListDoc:nAt,3],aListDoc[oListDoc:nAt,4]}}
		ACTIVATE MSDIALOG oDlgEsp ON INIT EnchoiceBar(oDlgEsp, { || nOpca := 1, If(AC060VLDIS(cMarca,nOpc) .and. AC060GOk(cCurso, cPerLet, cHabilitacao, cTurma, lMatricula), oDlgEsp:End(), nOpca := 0) }, { || oDlgEsp:End() },,aButtons)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava as informacoes da tela de Movimentacao de Aluno.                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (nOpca == 1) .And. !Empty(aCursos) .and. (nOpc # 2) .and. nPosCurso > 0
			
			If (lMatricula .or. lEstorno) //Somente se for matricula e se confirmou a tela [OK]				
				A060AtuCurso(lEstorno,cCurso,cPerlet) // Atualiza curso selecionado para a bolsa de estudos
			Endif

		//PE que permite acoes especificas antes da gravacão da alocacao de alunos
			If ExistBlock("AC060AGR")
				lConfirma := ExecBlock("AC060AGR", .F., .F., { nOpc, cCurso, cPerlet, cHabilitacao, cTurma } )
			EndIf
			If lConfirma
				AC060GRVMV(cMarca, nOpc, cArqTRB, cInd1TRB, cInd2TRB, cInd3TRB, cInd4TRB, cInd5TRB, aMemoDisp)
			endif
			if ExistBlock("AC060GRV")
				ExecBlock( "AC060GRV", .F., .F., { nOpc } )
			endif
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializa variaveis utilizadas pelo Calendario de Matriculas.           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aDadosJBH := {}
		lAltJBH   := .F.

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Apaga o Arquivo de Trabalho TRB e o Indice.                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TRB->(dbCloseArea())
		
		FErase(cArqTRB  + ".DBF")
		FErase(cInd1TRB + OrdBagExt())
		FErase(cInd2TRB + OrdBagExt())
		FErase(cInd3TRB + OrdBagExt())
		FErase(cInd4TRB + OrdBagExt())
		FErase(cInd5TRB + OrdBagExt())
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Apaga o Arquivo de Trabalho TR1 e o Indice.                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TR1->(dbCloseArea())
		
		FErase(cArqTR1  + ".DBF")
		FErase(cInd1TR1 + OrdBagExt())
		FErase(cInd2TR1 + OrdBagExt())
		FErase(cInd3TR1 + OrdBagExt())
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Apaga o Arquivo de Trabalho TR2 e o Indice.                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TR2->(dbCloseArea())
		
		FErase(cArqTR2  + ".DBF")
		FErase(cInd1TR2 + OrdBagExt())
		FErase(cInd2TR2 + OrdBagExt())
		FErase(cInd3TR2 + OrdBagExt())
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Apaga o Arquivo de Trabalho TR3 e o Indice. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TR3->(dbCloseArea())
		
		FErase(cArqTR3  + ".DBF")
		FErase(cInd1TR3 + OrdBagExt())
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Apaga o Arquivo de Trabalho TR4 e o Indice. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lExistJE1
			TR4->(dbCloseArea())
		
			FErase(cArqTR4  + ".DBF")
			FErase(cInd1TR4 + OrdBagExt())
		EndIf

		dbSelectArea("JA2")
	EndIf
	    // Disciplinas Externas
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Apaga o Arquivo de Trabalho TR5 e o Indice. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TR5->(dbCloseArea())
		
		FErase(cArqTR5  + ".DBF")
		FErase(cInd1TR5 + OrdBagExt())
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Bloquear a alteração deste aluno enquanto estivermos dando manutenção³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( lMatricula .Or. lAltera .Or. lEstorno )
	JA2->( MsUnlock() )
EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060GRVMV     ³ Autor ³ Marcos Cesar    ³ Data ³ 23/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava os dados da tela de Movimentacao de Aluno.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC060GRVMV(ExpC1,ExpN1,ExpC2,ExpC3,ExpC4,ExpC5)            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Marca da MsSelect                                  ³±±
±±³          ³ ExpN1 : Opcao selecionada pelo usuario na ACmBrowse        ³±±
±±³          ³ ExpC2 : Nome do Arquivo de Trabalho TRB                    ³±±
±±³          ³ ExpC3 : Nome do Indice 1 do Arquivo de Trabalho TRB        ³±±
±±³          ³ ExpC4 : Nome do Indice 2 do Arquivo de Trabalho TRB        ³±±
±±³          ³ ExpC5 : Nome do Indice 3 do Arquivo de Trabalho TRB        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function AC060GRVMV(cMarca, nOpc, cArqTRB, cInd1TRB, cInd2TRB, cInd3TRB, cInd4TRB, cInd5TRB)

Local aDiscReserv   := {}
Local aReservaEfet	:= {}
Local nElem         := 0
Local lAtuDados     := .t.
Local lDesfazJCE    := .t.
Local cEscDia       := ""
Local lSeekJC7      := .f.
Local lExisteJBE    := .F.
Local cPerAnt 		:= StrZero(Val(cPerLet)-if( lSoDP, 0, 1 ),2)
Local cTipo			:= ""
Local nSaveSX8		:= GetSX8Len()
Local nRecJBE		:= 0
Local nPosJust		:= 0
Local nA          	:= 0
Local aAreaJBE    	:= {}
Local lSeek
Local nItem         := 0       // Criacao de Item na Tabela JD1 para composicao de nova chave unica
Local nInd 			:= 0
Local lAtuJI6		:= .T.
Local aAlunos		:= {}
Local cTipoAva		:= ""
Local aArea			:= {}   
Local cAnoPeriod	:= ""
Local lMSSQL		:= "MSSQL"$Upper(TCGetDB())							//Variaveis para tratamento de Banco de dados
Local lMySQL		:= "MYSQL"$Upper(TCGetDB())							//Variaveis para tratamento de Banco de dados
Local cHabAnt       := ""
Local aDiscipJC8    := {}
Local cQuery		:= ""
Local cAlias		:= GetNextAlias()
Local cAlias1		:= GetNextAlias()
Local lExcluiJIE 	:= .F.
Local cSeekJIF		:= ""
Local lACTITDP		:= GetNewPar("MV_ACTITDP",.F.) // .T. Gerar somente título de matricula, .F. gerar somente titulo de DEP
Local cDispenJCO    := ""
Local aDisExclJCO   := {}
Local cComp			:= ""
Local lForPag 		:= If(lTPParc,JIG->(FIELDPOS("JIG_CODFOR")) > 0, .F.)
Local lNotBol   	:= .F.
Local cTipGrd 		:= ""
Local cModoJA2   	:= "" 
Local lItem			:= .F.
Local nGoto			:= 0
Local lEstDEP		:= .F. // .T. teve estorno de DEP/ADA/TUT, .F. não teve estorno
Local aEstDEP		:= {} // armazenada as disciplinas estornadas de DEP/ADA/TUT 
Local nLaco			:= 0 // utilizado no laço For
Local cMaxperlet	:= "" // Armazena o maior periodo letivo do curso
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna a Habilitacao do Periodo Letivo Anterior. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
If lEstorno 
	cHabAnt := AcTrazHab(cCurso, cPerAnt, cHabilitacao, M->JA2_NUMRA, "1")
Else
	cHabAnt := AcTrazHab(cCurso, cPerAnt, cHabilitacao)
EndIf    

if lNaoCic .and. Posicione("JAH", 1, xFilial("JAH")+cCurso, "JAH_MANCIC") == "1"

	aArea := ( GetArea() )

	JBE->( dbSetOrder(1))
	if JBE->( dbSeek(xFilial("JBE")+M->JA2_NUMRA+cCurso+cPerlet+cHabilitacao+cTurma))
		RestArea( aArea )    

		if lMSSQL
			cQuery := " select max(jbe_perlet+jbe_anolet+jbe_period) cKEY
		elseif lMySQL
			cQuery := " select concat(jbe_perlet,jbe_anolet,jbe_period) cKEY
		else
			cQuery := " select max(jbe_perlet||jbe_anolet||jbe_period) cKEY
		endif	
		cQuery += "	, jbe_numra, jbe_codcur, jbe_habili, jbe_turma
		cQuery += "  from "+RetSqlName("jbe")+" jbe "
		cQuery += " where jbe_filial = '"+xFilial("JBE")+"' "
		cQuery += "   and d_e_l_e_t_ = ' ' "
		cQuery += "   and jbe_numra  = '"+M->JA2_NUMRA+"' "
		cQuery += "   and jbe_codcur = '"+cCurso+"' "
		cQuery += "   and jbe_turma  = '"+cTurma+"' " 
		if lMSSQL
			cQuery += "   and jbe_anolet+jbe_period < '"+JBE->JBE_ANOLET+JBE->JBE_PERIOD+"' "
		elseif lMySQL
			cQuery += "   and concat(jbe_anolet,jbe_period) < '"+JBE->JBE_ANOLET+JBE->JBE_PERIOD+"' "
		else                                                                                  
			cQuery += "   and jbe_anolet||jbe_period < '"+JBE->JBE_ANOLET+JBE->JBE_PERIOD+"' "
		endif
		cQuery += " group by jbe_numra, jbe_codcur, jbe_habili, jbe_turma " 

		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TRU", .F., .F. )

		if TRU->( !eof() )
			cPerAnt := Substr(TRU->cKEY,1,2)
		endif
		
		TRU->( dbCloseArea() )
		dbSelectArea("JBE")
	endif
else
	cPerAnt := StrZero(Val(cPerLet)-1,2)
endif

JAR->(dbSetOrder(1))		// Ordem: Codigo do Curso Vigente + Periodo Letivo
JAR->(dbSeek(xFilial("JAR") + cCurso + cPerLet + cHabilitacao))

JAH->(dbSetOrder(1))		// Ordem: Codigo do Curso Vigente
JAH->(dbSeek(xFilial("JAH") + cCurso))

Begin Transaction

If lMatricula .or. lEstorno .or. IIf(lForPag, JAH->JAH_TPPARC == "2", .F. )
	
	JBE->(dbSetOrder(1))
	if lSequence
		lExisteJBE := JBE->(dbSeek(xFilial("JBE") + M->JA2_NUMRA + cCurso + cPerLet + cHabilitacao + cTurma + cSequence ))
	elseif JBE->(dbSeek(xFilial("JBE") + M->JA2_NUMRA + cCurso + cPerLet + cHabilitacao + cTurma))
		While JBE->(JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA) == xFilial("JBE") + M->JA2_NUMRA + cCurso + cPerLet + cHabilitacao + cTurma .and. ! JBE->(Eof())
			IF JBE->JBE_ATIVO $ "125A" // 1=Ativo;2=Inativo;5=Formado;A=Jubilado
				lExisteJBE := .T.
				Exit
			ElseIf lMatrRetorno .and. JBE->JBE_ATIVO $ "6|B" //6=Cancelado; B=Evadido
				lExisteJBE := .T.
				Exit
			EndIf
			JBE->(dbSkip())
		EndDO
	EndIF
	
	If lExisteJBE
		
		If ExistBlock("ACAtAlu1")
			U_ACAtAlu1("JBE")
		EndIf
		
		RecLock("JBE", .F.)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se nao for estorno altera apenas a situacao do aluno no curso, periodo letivo, habilitacao e turma ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lEstorno .and. !lAltera
			if lMatrRetorno //Indica que o aluno sera matriculado novamente no curso. Sendo assim ficara como ATIVO no curso
				JBE->JBE_ATIVO  := "1" //1=Ativo
				JBE->JBE_SITUAC := "2" //2=Matricula
			else
				JBE->JBE_SITUAC := If(aCursos[nPosCurso][13] <> "PRE", If(lTPParc .and. JAH->JAH_TPPARC == "2", "1", "2"), "1")  // 1=Pre-Matricula;2=Matricula
			endif
		EndIf
		JBE->( MsUnLock() )

		If IIf(lForPag, JAH->JAH_TPPARC == "2", .F. ) 
		    cQuery := " SELECT JIG_CODFOR JIG_CODFOR" 
		    cQuery += " FROM "+RetSQLName("JIG")+" JIG, "+ RetSQLName("JIE")+ " JIE "
		    cQuery += " WHERE 
		    cQuery += "	JIE_FILIAL = '"+xFilial("JIE")+" ' AND
		    cQuery += " JIG_FILIAL = '"+xFilial("JIG")+" ' AND
		    cQuery += " JIE_NUMRA = '"+ M->JA2_NUMRA+"' 
		    cQuery += " AND JIG_CODCUR = '"+cCurso+"'"
			cQuery += " AND JIG_PERLET = '"+cPerLet+"'"
			cQuery += " AND JIG_HABILI = '"+cHabilitacao+"'"
		    cQuery += " AND JIE_CODPLA = JIG_CODPLA  
		    cQuery += " AND JIG.D_E_L_E_T_ <> '*' 
		    cQuery += " AND	JIE.D_E_L_E_T_ <> '*'
			cQuery := ChangeQuery( cQuery )
			dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "JIGFOR", .F., .F. )
	        cForma := JIGFOR->JIG_CODFOR
		    JIGFOR->(dbCloseArea())          
		    If !Empty(cForma)
		    	JF6->(DBSetOrder(1) ) //JF6_FILIAL, JF6_CODFOR, R_E_C_N_O_, D_E_L_E_T_
		    	If JF6->(DBSeek(xFilial("JF6") + cForma)) .and. JF6->JF6_MATPAG == "2" 
		    		RecLock("JBE", .F.)
					JBE->JBE_ATIVO  := "1"  // 1=Sim;2=Nao
					JBE->JBE_SITUAC := "2"  // 1=Pre-matricula;2=Matricula
					JBE->( MsUnLock() )
					//Desativa o periodo anterior.
					ac060DAnt(JBE->(Recno()))	    
				EndIf	
            EndIf
	    EndIf		
	    
	    
	    
	ElseIf lMatricula

 	   if lSequence
	    	lExisteJBE := JBE->(dbSeek(xFilial("JBE") + M->JA2_NUMRA + cCurso + cPerAnt + cHabAnt + cTurma + cSequence ))
	    elseIf JBE->(dbSeek(xFilial("JBE") + M->JA2_NUMRA + cCurso + cPerAnt + cHabAnt + cTurma))
			While JBE->( ! EoF() .And. JBE_FILIAL + JBE_NUMRA + JBE_CODCUR + JBE_PERLET + JBE_HABILI + JBE_TURMA == xFilial("JBE") + M->JA2_NUMRA + cCurso + cPerAnt + cHabAnt + cTurma )
				If JBE->JBE_ATIVO $ "125A" // 1=Ativo;2=Inativo;5=Formado;A=Jubilado
					lExisteJBE := .T.
					Exit
				EndIf
				JBE->(dbSkip())
			EndDo
		EndIf
		
		cTipo := JBE->JBE_TIPO
		
		If ! lExisteJBE
			cTipo := "1"	// Regular
		EndIf
		
		If cPerLet <> "01" 
			//-- Verifica se é aluno novo ou não
			DbSelectArea("JBE")
			dbSetOrder(1) //JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA
			DbGoTop()
			If JBE->(Dbseek(xFilial("JBE")+M->JA2_NUMRA + cCurso ))  //-- + cPerAnt + cHabAnt
				lPrimPerL := .F.
			Else
				lPrimPerL := .T. 
			EndIf
		Else
			lPrimPerL := .T. 
		EndIf
			
		If !lPrimPerL
			MsgStop("Aluno já matriculado nesse curso. Favor realizar promoção para esse curso!")
			Return Nil
	    EndIf
	    If lExistJF6
	    	JF6->( dbSetOrder(1) )
	    EndIf
	  
	    
	    If lForPag 
		    cQuery := " SELECT JIG_CODFOR JIG_CODFOR" 
		    cQuery += " FROM "+RetSQLName("JIG")+" JIG, "+ RetSQLName("JIE")+ " JIE "
		    cQuery += " WHERE 
		    cQuery += "	JIE_FILIAL = '"+xFilial("JIE")+" ' AND
		    cQuery += " JIG_FILIAL = '"+xFilial("JIG")+" ' AND
		    cQuery += " JIE_NUMRA = '"+ M->JA2_NUMRA+"' 
		    cQuery += " AND JIG_CODCUR = '"+cCurso+"'"
			cQuery += " AND JIG_PERLET = '"+cPerLet+"'"
			cQuery += " AND JIG_HABILI = '"+cHabilitacao+"'"
		    cQuery += " AND JIE_CODPLA = JIG_CODPLA  
		    cQuery += " AND JIG.D_E_L_E_T_ <> '*' 
		    cQuery += " AND	JIE.D_E_L_E_T_ <> '*'
			cQuery := ChangeQuery( cQuery )
			dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "JIGFOR", .F., .F. )
	        cForma := JIGFOR->JIG_CODFOR
		    JIGFOR->(dbCloseArea())
	    EndIf
		
	 
		RecLock("JBE", .T.)
		JBE->JBE_FILIAL := xFilial("JBE")
		JBE->JBE_NUMRA  := M->JA2_NUMRA
		JBE->JBE_CODCUR := cCurso
		JBE->JBE_PERLET := cPerLet
		JBE->JBE_HABILI := cHabilitacao
		JBE->JBE_TURMA  := cTurma
		JBE->JBE_TIPO   := cTipo // 1=Série Normal;2=Somente Dependencia;3=Regular-Acao Judicial;4=Regular-Acao Jud. Fin.;5=Somente DP Acao Jud Fin;6=Regular-Acao Jud. DP e Fin.
		JBE->JBE_ATIVO  := If( EmpTy(cForma), If(aCursos[nPosCurso][13] <> "PRE", If(lTPParc .and. JAH->JAH_TPPARC == "2", "2", "1"), "2"), If( Posicione( "JF6", 1, xFilial( "JF6" ) + cForma, "JF6_MATPAG" ) == "2", "1", "2" ) )  // 1=Sim;2=Nao
		JBE->JBE_SITUAC := If( EmpTy(cForma), If(aCursos[nPosCurso][13] <> "PRE", If(lTPParc .and. JAH->JAH_TPPARC == "2", "1", "2"), "1"), If( Posicione( "JF6", 1, xFilial( "JF6" ) + cForma, "JF6_MATPAG" ) == "2", "2", "1" ) )  // 1=Pre-matricula;2=Matricula
		JBE->JBE_DTMATR := dDataBase
		JBE->JBE_ANOLET := JAR->JAR_ANOLET
		JBE->JBE_PERIOD := JAR->JAR_PERIOD
		JBE->JBE_KITMAT := "2"		// Pendente   
		
		
		
		
		if lSequence
            cSequence := ACSequence(M->JA2_NUMRA, cCurso, cPerLet, cTurma, cHabilitacao)
            JBE->JBE_SEQ := cSequence
		EndIf

		If JBE->( FieldPos( "JBE_ORIALU" ) ) > 0
			JBE->JBE_ORIALU := Posicione("JA2",1,xFilial("JA2")+M->JA2_NUMRA,"JA2_ORIALU")
		endif
		
		if lOutCur .and. cCurAloc+cPerAloc+cHabAloc+cTurAloc <> cCurso+cPerLet+cHabilitacao+cTurma
			JBE->JBE_OUTCUR	:= cCurAloc
			JBE->JBE_OUTPER	:= cPerAloc
			JBE->JBE_OUTHAB	:= cHabAloc
			JBE->JBE_OUTTUR	:= cTurAloc
		endif
		
		JBE->( MsUnLock() )
	 
	EndIf
	
	If ExistBlock("ACAtAlu2")
		U_ACAtAlu2("JBE")
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Controla a vaga no JAR³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if lMatricula .and. JBE->JBE_SITUAC == "2"		// 2 - Matriculado
		AcaVerJAR( cCurAloc, cPerAloc, cHabAloc, 6 )				// 6 - Matricula direto
	elseif lMatricula .and. JBE->JBE_SITUAC == "1"	// 1 - Pre-matriculado
		AcaVerJAR( cCurAloc, cPerAloc, cHabAloc, 1 )				// 1 - Reserva de vaga
	elseif lEstorno .and. !lSoDP .and. JBE->JBE_SITUAC == "1"	// 1 - Pre-matriculado
		AcaVerJAR( cCurAloc, cPerAloc, cHabAloc, 2 )				// 2 - Estorna reserva
	elseif lEstorno .and. !lSoDP .and. JBE->JBE_SITUAC == "2"	// 2 - Matriculado
		AcaVerJAR( cCurAloc, cPerAloc, cHabAloc, 5 )				// 5 - Estorna vaga
	endif
	
	If ExistBlock("ACAtAlu1")
		U_ACAtAlu1("JA2")
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Altera o status do aluno, transformando-o de Provisorio em Efetivo.   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JBE->( dbSetOrder(1) )

	If lMatricula .Or. (IIf(lForPag, JAH->JAH_TPPARC == "2", .F. ) .And. !lEstorno)
		RecLock("JA2", .F.)
		If aCursos[nPosCurso][13] <> "PRE"
			If lTPParc .and. JAH->JAH_TPPARC != "2" // Se o fipo de parcelamento nao for por forma de pagamento
				JA2->JA2_STATUS := "1"  // 1=Efetivo
			Else
				JA2->JA2_STATUS := "1"  // 1=Efetivo
			EndIf
		ElseIf !EmpTy( cForma ) .And. Posicione( "JF6", 1, xFilial( "JF6" ) + cForma, "JF6_MATPAG" ) == "2"
			JA2->JA2_STATUS := "1"  // 1=Efetivo
		EndIf

		// -- verificacao do tempo de jubilamento -- //
		if JAH->JAH_TEMPOJ == 0 // caso o tempo de integralizacao esteja zerado, nao gravar o ja2_tempo
			JA2->JA2_TEMPOJ := Posicione("JAR",1,xFilial("JAR") + cCurso + cPerLet + cHabilitacao,"JAR_DATA1")
		endif
		
		JA2->(MsUnLock())
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava os documentos no Arquivo Alunos x Documentos (JC6).      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AcGeraDoc(M->JA2_NUMRA, cCurso)
		
	ElseIf lEstorno .and. Len(aCursos) == 1
		RecLock("JA2", .F.)
		JA2->JA2_STATUS := "2"  // 2=Provisorio
		JA2->( MsUnLock() )
	EndIf
	
	If ExistBlock("ACAtAlu2")
		U_ACAtAlu2("JA2")
	EndIf

	cForma := ""

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui os documentos no Arquivo Alunos x Documentos (JC6).     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lEstorno .and. !lSoDP
		JC6->(dbSetOrder(2))  // Curso Vigente + RA + Documento
		JC6->(dbSeek(xFilial("JC6") + cCurso + M->JA2_NUMRA))
		
		cQuery := "select count(*) QUANT "
		cQuery += "  from "+RetSQLName("JBE")+" JBE "
		cQuery += " where JBE_FILIAL = '"+xFilial("JBE")+"' "
		cQuery += "   and JBE_NUMRA  = '"+ JC6->JC6_NUMRA +"' "
		cQuery += "   and JBE_CODCUR = '"+ JC6->JC6_CODCUR +"' "
		cQuery += "   and D_E_L_E_T_ <> '*' "

		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRY", .F., .F. )
		TCSetField( "QRY", "QUANT", "N", 10, 0 )
		
		If QRY->QUANT <= 1
			While JC6->JC6_FILIAL == xFilial("JC6") .And.;
				JC6->JC6_CODCUR == cCurso         .And.;
				JC6->JC6_NUMRA  == M->JA2_NUMRA   .And. JC6->(!Eof())
				RecLock("JC6", .F.)
				JC6->(dbDelete())
				JC6->(MsUnLock())
				
				JC6->(dbSkip())
			EndDo
		EndIf
		QRY->(DbClosearea())
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza a reserva no Arquivo JBO (Itens de Curso x Salas).     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lEstorno .and. !lSoDP
		AcaVerJBO(cCurAloc, cPerAloc, cHabAloc, cTurAloc, if(JBE->JBE_SITUAC == "1", 2, 5) ) // 5=Desfaz ocupacao da vaga
	ElseIf lMatricula .And. aCursos[nPosCurso][13] <> "PRE"
		AcaVerJBO(cCurAloc, cPerAloc, cHabAloc, cTurAloc, 3) // 3=Efetiva reserva
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava uma reserva no Arquivo JBM (Movimentacao de Reservas).    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aCursos[nPosCurso][13] == "PRE" .and. lMatricula
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava uma movimentacao de reserva.                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JBM->( dbSetOrder(2) )
		If !JBM->(dbSeek(xFilial("JBM") + PADR(M->JA2_NUMRA,TamSX3("JBM_CODIDE")[1]) + "2" + cCurso + cPerLet + cHabilitacao + cTurma))
			RecLock("JBM", .T.)
			JBM->JBM_FILIAL := xFilial("JBM")
			JBM->JBM_NUM    := GetSXENum("JBM", "JBM_NUM")
			JBM->JBM_TIPO   := "2"
			JBM->JBM_CODIDE := JA2->JA2_NUMRA
			JBM->JBM_DATA   := dDataBase
			JBM->JBM_CURSO  := cCurso
			JBM->JBM_PERLET := cPerLet
			JBM->JBM_HABILI := cHabilitacao
			JBM->JBM_TURMA  := cTurma
			JBM->(MsUnLock())
				
			While (GetSX8Len() > nSaveSX8)
				ConfirmSX8()
			End
		Endif	
	ElseIf lEstorno .and. !lSoDP
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Exclui a reserva no Arquivo JBM (Movimentacao de Reservas).     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JBM->(dbSetOrder(2))
		if JBM->(dbSeek(xFilial("JBM") + PADR(M->JA2_NUMRA,TamSX3("JBM_CODIDE")[1]) + "2" + cCurso + cPerLet + cHabilitacao + cTurma))
			
			RecLock("JBM", .F.)
			JBM->(dbDelete())
			JBM->(MsUnLock())
		EndIf
		
		JBS->( dbSetOrder(2))		// RA + Curso + Periodo Letivo + Turma + Disciplina + Avaliacao
		while JBS->( dbSeek( xFilial("JBS")+M->JA2_NUMRA+cCurso+cPerlet+cHabilitacao+cTurma ) )
			RecLock( "JBS", .F. )
			JBS->( dbDelete() )
			JBS->( msUnlock() )
		end
		
		JDC->( dbSetOrder(2) )
		while JDC->( dbSeek( xFilial("JDC")+M->JA2_NUMRA+cCurso+cPerlet+cHabilitacao+cTurma ) )
			RecLock( "JDC", .F. )
			JDC->( dbDelete() )
			JDC->( msUnlock() )
		end
		
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o Log de Liberacao da Matricula, Inclusao ou Exclusao de disciplinas.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lExistJE1
	TR4->(dbGoTop())
	While !TR4->(EOF())
		If TR4->(D_E_L_E_T_) == " "
			RecLock("JE1",.T.)
			JE1->JE1_FILIAL := xFilial("JE1")
			JE1->JE1_USER   := TR4->TR4_USER
			JE1->JE1_DTLIB  := TR4->TR4_DTLIB
			JE1->JE1_HORLIB := TR4->TR4_HORLIB
			JE1->JE1_CURVIG := TR4->TR4_CURVIG
			JE1->JE1_PERLET := TR4->TR4_PERLET
			JE1->JE1_HABILI := TR4->TR4_HABILI
			JE1->JE1_TURMA  := TR4->TR4_TURMA
			JE1->JE1_NUMRA  := TR4->TR4_NUMRA
			JE1->JE1_TIPO   := TR4->TR4_TIPO
			JE1->JE1_DISCIP := TR4->TR4_DISCIP
			MsUnLock()
	
			MSMM(JE1->JE1_CODMOT,,,TR4->TR4_MOTIVO,1,,,"JE1","JE1_CODMOT")
		Endif
		TR4->(dbSkip())
	EndDo
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava a Grade Curricular do Aluno.                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JAS->(dbSetOrder(2))

TRB->(dbSetOrder(1))
TRB->(dbGoTop())

aDiscipJC8 := {}

While ! TRB->(Eof())
	JAS->(dbSeek(xFilial("JAS") + cCurso + cPerLet + cHabilitacao + TRB->TRB_DISCIP))
	If Empty(TRB->TRB_OUTCUR)
		cEscDia := JAS->JAS_ESCDIA
	Else
		cEscDia := Posicione("JAS",2,xFilial("JAS") + TRB->TRB_OUTCUR + TRB->TRB_OUTPER + TRB->TRB_OUTHAB + TRB->TRB_DISCIP,"JAS_ESCDIA")
	EndIf
	
	lSeekJC7 := .F.
	
	JC7->( dbSetOrder(1) )
	JC7->( dbSeek( xFilial("JC7")+M->JA2_NUMRA+cCurso+cPerLet+cHabilitacao+cTurma+TRB->TRB_DISCIP+TRB->TRB_CODLOC+TRB->TRB_CODPRE+TRB->TRB_ANDAR+TRB->TRB_CODSAL+TRB->TRB_DIASEM+TRB->TRB_HORA1 ) )
	While JC7->( !eof() ) .and. JC7->( JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP+JC7_CODLOC+JC7_CODPRE+JC7_ANDAR+JC7_CODSAL+JC7_DIASEM+JC7_HORA1 ) == xFilial("JC7")+M->JA2_NUMRA+cCurso+cPerLet+cHabilitacao+cTurma+TRB->TRB_DISCIP+TRB->TRB_CODLOC+TRB->TRB_CODPRE+TRB->TRB_ANDAR+TRB->TRB_CODSAL+TRB->TRB_DIASEM+TRB->TRB_HORA1
		If (lMatrRetorno .or. JC7->JC7_SITDIS != '008') .and. (!lSubTurma .or. Empty(TRB->TRB_SUBTUR) .or. Alltrim( TRB->TRB_SUBTUR ) == Alltrim( JC7->JC7_SUBTUR ) .or. !Empty(TRB->TRB_OUTCUR)  ) .and. (!lSequence .or. JC7->JC7_SEQ == cSequence)
			lSeekJC7 := .T.
			Exit
		Endif
		JC7->( dbSkip() )
	End
	
	IF lSeekJC7 .And. TRB->TRB_OK <> cMarca .and. !lEstorno
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se essa reserva ja foi desfeita.                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cEscDia == "1"
			nElem := Ascan(aDiscReserv, { |x| x[1] + x[2] + x[3] + x[4] + x[5] + x[6] + x[7] + x[8] + x[9] == TRB->TRB_DISCIP + TRB->TRB_SITDIS + TRB->TRB_CODLOC + TRB->TRB_CODPRE + TRB->TRB_ANDAR + TRB->TRB_CODSAL + TRB->TRB_DIASEM + TRB->TRB_HORA1 + TRB->TRB_HORA2 })
		Else
			nElem := Ascan(aDiscReserv, { |x| x[1] + x[2] + x[3] + x[4] + x[5] + x[6] == TRB->TRB_DISCIP + TRB->TRB_SITDIS + TRB->TRB_CODLOC + TRB->TRB_CODPRE + TRB->TRB_ANDAR + TRB->TRB_CODSAL })
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o array das disciplinas com a reserva desfeita.                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(nElem)
			Aadd(aDiscReserv, { TRB->TRB_DISCIP, TRB->TRB_SITDIS, TRB->TRB_CODLOC, TRB->TRB_CODPRE, TRB->TRB_ANDAR, TRB->TRB_CODSAL, TRB->TRB_DIASEM, TRB->TRB_HORA1, TRB->TRB_HORA2 })
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a disciplina pertence a outro curso.                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(TRB->TRB_OUTCUR) .And. Empty(nElem)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Desfaz a reserva da disciplina na sala de aula para disciplina que  ³
			//³ exija controle de vagas. JAE_CONVAG == "1".							³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(TRB->TRB_OK)
		   		AcaVerJCE(TRB->TRB_OUTCUR, TRB->TRB_OUTPER, TRB->TRB_OUTHAB, TRB->TRB_OUTTUR, TRB->TRB_DISCIP, TRB->TRB_CODLOC, TRB->TRB_CODPRE, TRB->TRB_ANDAR, TRB->TRB_CODSAL, TRB->TRB_DIASEM, TRB->TRB_HORA1, TRB->TRB_HORA2, if( JBE->JBE_SITUAC == "1", 2, 5 ) )
			Endif
		ElseIf Empty(TRB->TRB_OUTCUR) .And. Empty(nElem) .And. aCursos[nPosCurso][9] == "R"
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Desfaz a reserva da disciplina na sala de aula para disciplina que  ³
			//³ exija controle de vagas. JAE_CONVAG == "1".							³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(TRB->TRB_OK)
				AcaVerJCE(cCurAloc, cPerAloc, cHabAloc, cTurAloc, TRB->TRB_DISCIP,TRB->TRB_CODLOC, TRB->TRB_CODPRE, TRB->TRB_ANDAR, TRB->TRB_CODSAL, TRB->TRB_DIASEM, TRB->TRB_HORA1, TRB->TRB_HORA2,2)
			Endif
			
		ElseIf Empty(TRB->TRB_OUTCUR) .and. Empty(nElem) .and. aCursos[nPosCurso][9] <> "R"
			
			lDesfazJCE := JC7->JC7_SITUAC != "8"
			
			If lDesfazJCE
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Desfaz a ocupacao de vaga para o aluno na sala de aula para disciplina que  ³
				//³ exija controle de vagas. JAE_CONVAG == "1".					  				³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty(TRB->TRB_OK)
					AcaVerJCE(cCurAloc, cPerAloc, cHabAloc, cTurAloc, TRB->TRB_DISCIP, TRB->TRB_CODLOC, TRB->TRB_CODPRE, TRB->TRB_ANDAR, TRB->TRB_CODSAL, TRB->TRB_DIASEM, TRB->TRB_HORA1, TRB->TRB_HORA2, if(JBE->JBE_SITUAC == "1", 2, 5) )
				Endif
			EndIf
			
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso a disciplina foi dispensada, grava o status. Caso contrario, deixa  ³
		//³ a disciplina como a cursar na grade curricular.                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock("JC7", .F.)
		
		If TRB->TRB_SITUAC $ "789"
			JC7->JC7_SITUAC := TRB->TRB_SITUAC
			JC7->JC7_MEDFIM := TRB->TRB_MEDFIM
			JC7->JC7_MEDCON := TRB->TRB_MEDCON
			JC7->JC7_DESMCO := TRB->TRB_DESMCO
			JC7->JC7_CODINS := TRB->TRB_CODINS
			JC7->JC7_ANOINS := TRB->TRB_ANOINS
			JC7->JC7_SITDIS := TRB->TRB_SITDIS
			if JC7->( FieldPos( "JC7_TIPCUR" ) ) > 0
				JC7->JC7_TIPCUR := TRB->TRB_TIPCUR
			endif
		Elseif JC7->JC7_SITDIS == cSitREG .and. (JAS->JAS_TIPO == "1" .OR. If(!(nOpc == 3) , .F., mv_par01 == 1)) .and. Empty( JC7->JC7_OUTCUR ) .and. (!lSubTurma .or. Empty(TRB->TRB_SUBTUR))
			JC7->JC7_SITUAC := "A"
		Else
			JC7->(dbDelete())                             
			if lExistJI6 
				// Atualiza o componente quando estornar disciplina
				cComp := AcVerComp( M->JA2_NUMRA, cCurso, , , TRB->TRB_DISCIP )
				JI3->(dbSetOrder(2)) //ORDEM: JI3_FILIAL+JI3_CODCUR+JI3_COMP
				If JI3->(dbSeek(xFilial("JI3") + cCurso + cComp ))
					ACA060AtJI6(cCurso,JI3->JI3_PERLET,JI3->JI3_HABILI,M->JA2_NUMRA) 
				EndIf	
			EndIf	
			
		EndIf
		
		JC7->(MsUnLock())
		
	ElseIf ( TRB->TRB_OK == cMarca) .or. ( TRB->TRB_OK # cMarca .and. TRB->TRB_SITUAC $ "789") // Dispensado
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Efetiva a reserva da disciplina na sala de aula caso seja Matricula, e a ³
		//³ disciplina tenha uma reserva e nao pertenca a outro curso.               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lSeekJC7
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se essa reserva ja foi efetivada.                               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cEscDia == "1"
				nElem := Ascan(aReservaEfet, { |x| x[1] + x[2] + x[3] + x[4] + x[5] + x[6] + x[7] + x[8] + x[9] == TRB->TRB_DISCIP + TRB->TRB_SITDIS + TRB->TRB_CODLOC + TRB->TRB_CODPRE + TRB->TRB_ANDAR + TRB->TRB_CODSAL + TRB->TRB_DIASEM + TRB->TRB_HORA1 + TRB->TRB_HORA2 })
			Else
				nElem := Ascan(aReservaEfet, { |x| x[1] + x[2] + x[3] + x[4] + x[5] + x[6] == TRB->TRB_DISCIP + TRB->TRB_SITDIS + TRB->TRB_CODLOC + TRB->TRB_CODPRE + TRB->TRB_ANDAR + TRB->TRB_CODSAL })
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza o array das disciplinas com a reserva desfeita.                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Empty(nElem)
				
				Aadd(aReservaEfet, { TRB->TRB_DISCIP, TRB->TRB_SITDIS, TRB->TRB_CODLOC, TRB->TRB_CODPRE, TRB->TRB_ANDAR, TRB->TRB_CODSAL, TRB->TRB_DIASEM, TRB->TRB_HORA1, TRB->TRB_HORA2 })
				
				If Empty(TRB->TRB_OUTCUR)
					
					If lMatricula .And. aCursos[nPosCurso][13] <> "PRE"
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Efetiva reserva da disciplina na sala de aula para disciplina que   ³
						//³ exija controle de vagas. JAE_CONVAG == "1".							³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If !Empty(TRB->TRB_OK)
							AcaVerJCE(TRB->TRB_CODCUR, TRB->TRB_PERLET, TRB->TRB_HABILI, TRB->TRB_TURMA, TRB->TRB_DISCIP, TRB->TRB_CODLOC, TRB->TRB_CODPRE, TRB->TRB_ANDAR, TRB->TRB_CODSAL,TRB->TRB_DIASEM, TRB->TRB_HORA1, TRB->TRB_HORA2, 3)
						Endif
						
					ElseIf lEstorno .and. ( TRB->TRB_SITUAC # "8" )
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Desfaz a ocupacao de vaga para o aluno na sala de aula para disciplina que  ³
						//³ exija controle de vagas. JAE_CONVAG == "1".					  				³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					   	If !Empty(TRB->TRB_OK)
							AcaVerJCE(TRB->TRB_CODCUR, TRB->TRB_PERLET, TRB->TRB_HABILI, TRB->TRB_TURMA, TRB->TRB_DISCIP, TRB->TRB_CODLOC, TRB->TRB_CODPRE, TRB->TRB_ANDAR, TRB->TRB_CODSAL, TRB->TRB_DIASEM, TRB->TRB_HORA1, TRB->TRB_HORA2, if(JBE->JBE_SITUAC == "1", 2, 5) )
						Endif
						
					ElseIf JC7->JC7_SITUAC $ "789" .or. lEstorno
						
						If !lEstorno
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Caso a disciplina estava dispensada e foi reconsiderada, refaz reserva e³
							//³ elimina JCO(Aproveitamento de Curso) caso exista registro nesta tabela  ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							RecLock("JC7", .F.)
							JC7->JC7_SITUAC := if(cJBETIPO$"25","A","1")
							JC7->JC7_MEDFIM := 0
							JC7->JC7_MEDCON := Space( TamSX3("JC7_MEDCON")[1] )
							JC7->JC7_DESMCO := Space( TamSX3("JCO_DESMCO")[1] )
							JC7->JC7_CODINS := " "
							JC7->JC7_ANOINS := " "
							JC7->JC7_SITDIS := cSitREG
							JC7->(MsUnLock())
							
						EndIf
						
						JCO->(dbSetOrder(1))		// RA + Curso + Perido Letivo + Disciplina
						while JCO->(dbSeek(xFilial("JCO")+M->JA2_NUMRA + cCurso + cPerLet + cHabilitacao + TRB->TRB_DISCIP))
							RecLock("JCO",.F.)
							JCO->(dbDelete())
							JCO->(MsUnLock())
							
							cDispenJCO += "1" //Para indicar que houve exclusao de disciplina dispensada
							aAdd( aDisExclJCO, TRB->TRB_DISCIP+cCurso+cPerLet+cHabilitacao )
						End
						
					EndIf
					
				ElseIf !Empty(TRB->TRB_OUTCUR) .and. lEstorno
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Desfaz a reserva da disciplina na sala de aula para disciplina que  ³
					//³ exija controle de vagas. JAE_CONVAG == "1" referente a outro curso.	³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
					If !Empty(TRB->TRB_OK)
						AcaVerJCE(TRB->TRB_OUTCUR, TRB->TRB_OUTPER, TRB->TRB_OUTHAB, TRB->TRB_OUTTUR, TRB->TRB_DISCIP, TRB->TRB_CODLOC, TRB->TRB_CODPRE, TRB->TRB_ANDAR, TRB->TRB_CODSAL, TRB->TRB_DIASEM, TRB->TRB_HORA1, TRB->TRB_HORA2, if(JBE->JBE_SITUAC == "1", 2, 5))
					Endif
				EndIf
				
			EndIf
			
		EndIf
		
		cTipGrd := if( JAF->( FieldPos( "JAF_TIPGRD" ) ) == 0, "1", Posicione("JAF",1,xFilial("JAF")+Posicione("JAH",1,xFilial("JAH")+cCurso, "JAH_CURSO")+JAH->JAH_VERSAO, "JAF_TIPGRD") ) //Retorno da escolha de Grade
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava a alteracao ou inclusao da disciplina da grade curricular.         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lItem := .F.
		if lSeekJC7 .or. TRB->TRB_OK == cMarca 
			If lSeekJC7 
				If cTipGrd == "2" .AND. JC7->( FieldPos( "JC7_AULA" ) ) > 0 
			    	If JC7->JC7_AULA == TRB->TRB_ITEM 
			    		lItem := .T.
			    	Endif
			 	Else
			    	lItem := .T. 
			    Endif		
			Endif 
			If If(lSeekJC7,If(lItem,.T.,.F.),.T.) .And. ( TRB->TRB_OK == cMarca .or. !lSubTurma .or. Empty(TRB->TRB_SUBTUR) .or. Alltrim( TRB->TRB_SUBTUR ) == Alltrim( cSubTur ) .or. !Empty(TRB->TRB_OUTCUR) )
                
			
				
				RecLock("JC7", !lSeekJC7)  
			    
				If !lEstorno 
				
				
					JC7->JC7_FILIAL := xFilial("JC7")
					JC7->JC7_NUMRA  := M->JA2_NUMRA
					JC7->JC7_CODCUR := cCurso
					JC7->JC7_PERLET := cPerLet
					JC7->JC7_HABILI := cHabilitacao
					JC7->JC7_TURMA  := cTurma
					JC7->JC7_DISCIP := TRB->TRB_DISCIP
					JC7->JC7_CODLOC := TRB->TRB_CODLOC
					JC7->JC7_CODPRE := TRB->TRB_CODPRE
					JC7->JC7_ANDAR  := TRB->TRB_ANDAR
					JC7->JC7_CODSAL := TRB->TRB_CODSAL
					JC7->JC7_SITDIS := TRB->TRB_SITDIS
					JC7->JC7_SITUAC := TRB->TRB_SITUAC
					JC7->JC7_DIASEM := TRB->TRB_DIASEM
					JC7->JC7_CODHOR := TRB->TRB_CODHOR
					JC7->JC7_HORA1  := TRB->TRB_HORA1
					JC7->JC7_HORA2  := TRB->TRB_HORA2
					JC7->JC7_CODPRF := TRB->TRB_CODPRF
					JC7->JC7_CODPR2 := TRB->TRB_CODPR2
					JC7->JC7_CODPR3 := TRB->TRB_CODPR3
					JC7->JC7_CODPR4 := TRB->TRB_CODPR4
					JC7->JC7_CODPR5 := TRB->TRB_CODPR5
					JC7->JC7_CODPR6 := TRB->TRB_CODPR6
					JC7->JC7_CODPR7 := TRB->TRB_CODPR7
					JC7->JC7_CODPR8 := TRB->TRB_CODPR8
					JC7->JC7_MEDFIM := TRB->TRB_MEDFIM
					JC7->JC7_MEDCON := TRB->TRB_MEDCON
					JC7->JC7_DESMCO := TRB->TRB_DESMCO
					JC7->JC7_CODINS := TRB->TRB_CODINS
					JC7->JC7_ANOINS := TRB->TRB_ANOINS
					if JC7->( FieldPos( "JC7_TIPCUR" ) ) > 0
						JC7->JC7_TIPCUR := TRB->TRB_TIPCUR
					endif
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Se ainda nao existir registro para o aluno gerar o sequencial como "001"³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If JC7->(FieldPos("JC7_SEQ")) > 0
						JC7->JC7_SEQ    := cSequence
					EndIf
					
					JC7->JC7_OUTCUR := TRB->TRB_OUTCUR
					JC7->JC7_OUTPER := TRB->TRB_OUTPER
					JC7->JC7_OUTHAB := TRB->TRB_OUTHAB
					JC7->JC7_OUTTUR := TRB->TRB_OUTTUR
					JC7->JC7_CURORI := TRB->TRB_CURORI
					JC7->JC7_PERORI := TRB->TRB_PERORI
					JC7->JC7_HABORI := TRB->TRB_HABORI
					JC7->JC7_TURORI := TRB->TRB_TURORI
					JC7->JC7_DISORI := TRB->TRB_DISORI
					JC7->JC7_SITORI := TRB->TRB_SITORI
					JC7->JC7_SITDIS := TRB->TRB_SITDIS
					
					If lSubTurma
						JC7->JC7_SUBTUR := TRB->TRB_SUBTUR
					EndIf
					
					If cTipGrd == "2" .AND. JC7->( FieldPos( "JC7_AULA" ) ) > 0  
					  
				   		JD2->(dbSetOrder(6))
				   		If Empty(JC7->JC7_OUTCUR)
					   		JD2->(DbSeek(xFilial("JD2")+cCurso+cPerLet+cHabilitacao+cTurma+TRB->TRB_DISCIP+TRB->TRB_CODLOC+TRB->TRB_CODPRE+TRB->TRB_ANDAR+TRB->TRB_CODSAL+TRB->TRB_DIASEM+TRB->TRB_CODHOR+TRB->TRB_HORA1+TRB->TRB_HORA2))
	                        While !JD2->(EOF()) .AND. JD2->( JD2_FILIAL+JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_CODDIS+JD2_CODLOC+JD2_CODPRE+JD2_ANDAR+JD2_CODSAL+JD2_DIASEM+JD2_CODHOR+JD2_HORA1+JD2_HORA2) ==;
	                        							xFilial("JD2")+cCurso+cPerLet+cHabilitacao+cTurma+TRB->TRB_DISCIP+TRB->TRB_CODLOC+TRB->TRB_CODPRE+TRB->TRB_ANDAR+TRB->TRB_CODSAL+TRB->TRB_DIASEM+TRB->TRB_CODHOR+TRB->TRB_HORA1+TRB->TRB_HORA2
		                        If lSubTurma
			                        If TRB->TRB_SUBTUR == JD2->JD2_SUBTUR
										JC7->JC7_AULA := JD2->JD2_AULA 
										Exit 
									Endif 
								Else
									JC7->JC7_AULA := JD2->JD2_AULA 
									Exit 
								Endif
								JD2->(DbSkip())
							End 
						Else
							JD2->(DbSeek(xFilial("JD2")+TRB->TRB_OUTCUR+TRB->TRB_OUTPER+TRB->TRB_OUTHAB+TRB->TRB_OUTTUR+TRB->TRB_DISCIP+TRB->TRB_CODLOC+TRB->TRB_CODPRE+TRB->TRB_ANDAR+TRB->TRB_CODSAL+TRB->TRB_DIASEM+TRB->TRB_CODHOR+TRB->TRB_HORA1+TRB->TRB_HORA2))
							While !JD2->(EOF()) .AND. JD2->( JD2_FILIAL+JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_CODDIS+JD2_CODLOC+JD2_CODPRE+JD2_ANDAR+JD2_CODSAL+JD2_DIASEM+JD2_CODHOR+JD2_HORA1+JD2_HORA2) ==;
	                        							xFilial("JD2")+TRB->TRB_OUTCUR+TRB->TRB_OUTPER+TRB->TRB_OUTHAB+TRB->TRB_OUTTUR+TRB->TRB_DISCIP+TRB->TRB_CODLOC+TRB->TRB_CODPRE+TRB->TRB_ANDAR+TRB->TRB_CODSAL+TRB->TRB_DIASEM+TRB->TRB_CODHOR+TRB->TRB_HORA1+TRB->TRB_HORA2
		                        If lSubTurma
			                        If TRB->TRB_SUBTUR == JD2->JD2_SUBTUR
										JC7->JC7_AULA := JD2->JD2_AULA 
										Exit 
									Endif 
								Else
									JC7->JC7_AULA := JD2->JD2_AULA 
									Exit 
								Endif
								JD2->(DbSkip())
							End 
						Endif
							
					Endif
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Grava os componentes do curso na tabela JI6 se for "Matricula"³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					if !lSeekJC7 .and. lExistJI6 .and. lAtuJI6 
					
						If lMatricula
						
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Varre a tabela JI3 buscando todos os componentes do curso³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							JI6->(dbSetOrder(1))
							dbSelectArea("JI3")
							dbSetOrder(2) //ORDEM: JI3_FILIAL+JI3_CODCUR+JI3_COMP
							JI3->(dbSeek(xFilial("JI3") + cCurso))
							
							While !JI3->(Eof()) .And. JI3->JI3_FILIAL+JI3->JI3_CODCUR == xFilial("JI3")+cCurso
								If !JI6->(dbSeek(xFilial("JI6")+M->JA2_NUMRA+cCurso+JI3->JI3_COMP))
									RecLock("JI6", .T.)
									JI6->JI6_FILIAL := xFilial("JI6")
									JI6->JI6_NUMRA  := M->JA2_NUMRA
									JI6->JI6_CODCUR := cCurso
									JI6->JI6_COMP	:= JI3->JI3_COMP
								Else
									RecLock("JI6", .F.)								
								EndIf
								If JI3->JI3_FILIAL+JI3->JI3_CODCUR+JI3->JI3_PERLET+JI3->JI3_HABILI == xFilial("JI3")+cCurso+cPerlet+cHabilitacao
									JI6->JI6_SITUAC := "1" 	//1-Cursando
								Else 
									JI6->JI6_SITUAC := "A" 	//A-A Cursar						
								EndIf	
								JI6->(MsUnLock())
								JI3->(DbSkip())
							EndDo
							JI6->( dbCloseArea() )
							
							lAtuJI6 := .F.	//.F. Para indicar que a tabela JI6 (Componentes) ja foi alimentada
						Else    
							If lExistJI6 
								// Atualiza o componente caso seja alocado em DEP colocando o status conforme a JC7
								cComp := AcVerComp( M->JA2_NUMRA, cCurso, , , TRB->TRB_DISCIP )                  
								JI6->( DbSetORder(1) ) //JI6_FILIAL+JI6_NUMRA+JI6_CODCUR+JI6_COMP
								If JI6->( DBSeek( xFilial("JI6") + M->JA2_NUMRA +  cCurso + cComp ) )			
									Reclock("JI6", .F.)
									JI6->JI6_SITUAC = TRB->TRB_SITUAC
									JI6->(MSUnlock())
								EndIf     
							EndIf	

						EndIf
					endif
				Else 
					If JC7->JC7_SITDIS $ '001|002|006' .and. !Empty(JC7->JC7_OUTCUR) //ADA/DEP/TUT
						// se estiver deletando a alocacao na DEP, ADA ou TUT, armazena no array para depois 
						//remover o boleto respectivo
						lEstDEP	:= .T. 
						If aScan( aEstDEP, { |x| x[1]+x[2] == JC7->JC7_SITDIS+JC7->JC7_DISCIP } ) == 0
							aAdd(aEstDEP,{JC7->JC7_SITDIS,JC7->JC7_DISCIP} )
						EndIf	
					EndIf
					JC7->(dbDelete())
				EndIf
			
				JC7->(MsUnLock())
			endIf
			If !lEstorno .And. lSubTurma .And. !Empty( TRB->TRB_SUBTUR )
				aAreaJBE := JBE->( GetArea() )
				JBE->( dbSetOrder( 1 ) )
				If JBE->( MsSeek( xFilial("JBE") + M->JA2_NUMRA + cCurso + cPerLet + cHabilitacao + cTurma ) ) .and. ( Empty(JBE->JBE_SUBTUR) .or. cSubTur <> TRB->TRB_SUBTUR )
					RecLock("JBE", .F. )
					JBE->JBE_SUBTUR := TRB->TRB_SUBTUR
					JBE->( MsUnLock() )
				EndIf
				RestArea( aAreaJBE )
			EndIf

		endif
		
	EndIf
	// gravo as disciplinas que precisam ser verificadas, para atualizar o DPBAIX se necessario
	aadd( aDiscipJC8, { cCurso, cPerlet, cHabilitacao, cTurma, TRB->TRB_DISCIP } )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se essa disciplina tem relacao com alguma Dependencia do aluno. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(TRB->TRB_DISORI)
		JC7->( dbSetOrder(1) )
		JC7->( dbSeek( xFilial("JC7")+M->JA2_NUMRA+TRB->( TRB_CURORI+TRB_PERORI+TRB_HABORI+TRB_TURORI+TRB_DISORI ) ) )
		
		While JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP == xFilial("JC7")+M->JA2_NUMRA+TRB->( TRB_CURORI+TRB_PERORI+TRB_HABORI+TRB_TURORI+TRB_DISORI ) )
			// So atualiza as linhas diferentes das matriculadas agora.
			// Quando um aluno cursa a DP no mesmo perlet da reprovacao, essa verificacao evita que os registros da DP
			// sejam criados com estes campos atualizados indevidamente.
			if JC7->( JC7_OUTCUR+JC7_OUTPER+JC7_OUTHAB+JC7_OUTTUR ) <> TRB->( TRB_OUTCUR+TRB_OUTPER+TRB_OUTHAB+TRB_OUTTUR )
				RecLock("JC7", .F.)
				JC7->JC7_DPBAIX := If( lEstorno .or. (TRB->TRB_OK <> cMarca), " ", "1")
				JC7->JC7_DISDP  := If( lEstorno .or. (TRB->TRB_OK <> cMarca), " ", TRB->TRB_DISCIP)
				JC7->JC7_SITDP  := If( lEstorno .or. (TRB->TRB_OK <> cMarca), " ", TRB->TRB_SITDIS)
				JC7->JC7_CURDP  := If( lEstorno .or. (TRB->TRB_OK <> cMarca), " ", TRB->TRB_CODCUR)
				JC7->JC7_PERDP  := If( lEstorno .or. (TRB->TRB_OK <> cMarca), " ", TRB->TRB_PERLET)
				JC7->JC7_TURDP  := If( lEstorno .or. (TRB->TRB_OK <> cMarca), " ", TRB->TRB_TURMA)
				JC7->( msUnLock() )
			endif
			JC7->( dbSkip() )
		End
		
		// verifica se existe equivalencia do tipo 3 da disciplina 1
		// pois uma vez matriculado na DEP o aluno na disciplina 2, se tiver disciplina 1 equivalente  
		// a mesma fica como DPBAIX = 1
		cQuery := " SELECT JC8.JC8_DISC1 DISCIP FROM " + RetSqlName("JC8") + " JC8 "
		cQuery += " WHERE JC8.JC8_FILIAL = '" + xFilial("JC8") + "' "
		cQuery += " AND JC8.JC8_DISC2 =  '" + TRB->TRB_DISCIP + "' "
		cQuery += " AND JC8.JC8_DISC1 <> '" + TRB->TRB_DISORI + "' "
		cQuery += " AND ( JC8.JC8_CURSO = '      ' OR JC8.JC8_CURSO = '" + JAH->JAH_CURSO + "' ) " 
		cQuery += " AND ( JC8.JC8_VERSAO = '   ' OR JC8.JC8_VERSAO = '" + JAH->JAH_VERSAO + "' ) " 		
		cQuery += " AND ('"+DtoS(dDataBase)+"' BETWEEN JC8.JC8_DATA1 AND JC8.JC8_DATA2 )"
		cQuery += " AND JC8.JC8_TIPO = '3' "
		cQuery += " AND JC8.D_E_L_E_T_ = ' ' "
		// verifica se existe equivalencia do tipo 4 da disciplina 2
		// pois uma vez matriculado na DEP o aluno na disciplina 1, se tiver disciplina 2 equivalente  
		// a mesma fica como DPBAIX = 1
        cQuery += " UNION "
		cQuery += " SELECT JC8.JC8_DISC2 DISCIP  FROM " + RetSqlName("JC8") + " JC8 "
		cQuery += " WHERE JC8.JC8_FILIAL = '" + xFilial("JC8") + "' "
		cQuery += " AND JC8.JC8_DISC1 =  '" + TRB->TRB_DISCIP + "' "
		cQuery += " AND JC8.JC8_DISC2 <> '" + TRB->TRB_DISORI + "' "
		cQuery += " AND ( JC8.JC8_CURSO = '      ' OR JC8.JC8_CURSO = '" + JAH->JAH_CURSO + "' ) " 
		cQuery += " AND ( JC8.JC8_VERSAO = '   ' OR JC8.JC8_VERSAO = '" + JAH->JAH_VERSAO + "' ) " 		
		cQuery += " AND ('"+DtoS(dDataBase)+"' BETWEEN JC8.JC8_DATA1 AND JC8.JC8_DATA2 )"
		cQuery += " AND JC8.JC8_TIPO = '4' "
		cQuery += " AND JC8.D_E_L_E_T_ = ' ' "

		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "EQVJC8", .F., .F. )
		While EQVJC8->( !Eof() )
			cQuery := " SELECT DISTINCT JC7.JC7_DISCIP, JC7.JC7_CODCUR, JC7.JC7_PERLET, JC7.JC7_HABILI, JC7.JC7_TURMA,JC7.JC7_SITDIS, JC7.JC7_SITUAC "
			cQuery += " FROM " + RetSqlName("JC7") + " JC7 "
			cQuery += " WHERE JC7.JC7_FILIAL = '" + xFilial("JC7") + "' "
			cQuery += " AND JC7.JC7_NUMRA = '" + M->JA2_NUMRA + "' "
			cQuery += " AND JC7.JC7_CODCUR = '" + TRB->TRB_CODCUR + "' "
			cQuery += " AND JC7.JC7_DISCIP = '" + EQVJC8->DISCIP + "' "
			cQuery += " AND JC7.JC7_SITDIS IN ( '001','010' ) "
			cQuery += " AND JC7.JC7_SITUAC IN ('3','4','5','A') "
			cQuery += " AND ( JC7.JC7_OUTCUR = '      ' OR JC7.JC7_OUTCUR = '" +  TRB->TRB_OUTCUR + "') "			
			cQuery += " AND JC7.D_E_L_E_T_ = ' ' "  
			cQuery := ChangeQuery( cQuery )
			dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "EQVJC7", .F., .F. )
			
			If EQVJC7->( !Eof() )
				JC7->( dbSeek( xFilial("JC7")+M->JA2_NUMRA+EQVJC7->( JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP ) ) )
		
				While JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP ) == xFilial("JC7")+M->JA2_NUMRA+EQVJC7->( JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP )
					// So atualiza as linhas diferentes das matriculadas agora.
					// Quando um aluno cursa a DP no mesmo perlet da reprovacao, essa verificacao evita que os registros da DP
					// sejam criados com estes campos atualizados indevidamente.
					if JC7->( JC7_OUTCUR+JC7_OUTPER+JC7_OUTHAB+JC7_OUTTUR ) <> TRB->( TRB_OUTCUR+TRB_OUTPER+TRB_OUTHAB+TRB_OUTTUR )
						RecLock("JC7", .F.)
						JC7->JC7_DPBAIX := If( lEstorno .or. (TRB->TRB_OK <> cMarca), " ", "1")
						JC7->JC7_DISDP  := If( lEstorno .or. (TRB->TRB_OK <> cMarca), " ", TRB->TRB_DISCIP)
						JC7->JC7_SITDP  := If( lEstorno .or. (TRB->TRB_OK <> cMarca), " ", TRB->TRB_SITDIS)
						JC7->JC7_CURDP  := If( lEstorno .or. (TRB->TRB_OK <> cMarca), " ", TRB->TRB_CODCUR)
						JC7->JC7_PERDP  := If( lEstorno .or. (TRB->TRB_OK <> cMarca), " ", TRB->TRB_PERLET)
						JC7->JC7_TURDP  := If( lEstorno .or. (TRB->TRB_OK <> cMarca), " ", TRB->TRB_TURMA)
						JC7->( msUnLock() )
					endif
					JC7->( dbSkip() )
				End

		    EndIf
		    EQVJC7->( DBCloseArea() )
			EQVJC8->( DBSkip() )		
		EndDo                  
		
		EQVJC8->( DBCloseArea() )
		
		
		// verifica se tem equivalencia de disciplina do tipo 1
		// se aluno está cursando a DEP da DEP em disciplina equivalente, dá baixa no DPBAIX na DEP anterior
		cQuery := " SELECT JC8.JC8_DISC1 DISCIP  FROM " + RetSqlName("JC8") + " JC8 "
		cQuery += " WHERE JC8.JC8_FILIAL = '" + xFilial("JC8") + "' "
		cQuery += " AND JC8.JC8_DISC1 =  '" + TRB->TRB_DISCIP + "' "
		cQuery += " AND JC8.JC8_DISC2 = '" + TRB->TRB_DISORI + "' "
		cQuery += " AND ( JC8.JC8_CURSO = '      ' OR JC8.JC8_CURSO = '" + JAH->JAH_CURSO + "' ) " 
		cQuery += " AND ( JC8.JC8_VERSAO = '   ' OR JC8.JC8_VERSAO = '" + JAH->JAH_VERSAO + "' ) " 		
		cQuery += " AND ('"+DtoS(dDataBase)+"' BETWEEN JC8.JC8_DATA1 AND JC8.JC8_DATA2 )"
		cQuery += " AND JC8.JC8_TIPO = '1' "
		cQuery += " AND JC8.D_E_L_E_T_ = ' ' "

        cQuery += " UNION "
		cQuery += " SELECT JC8.JC8_DISC2 DISCIP  FROM " + RetSqlName("JC8") + " JC8 "
		cQuery += " WHERE JC8.JC8_FILIAL = '" + xFilial("JC8") + "' "
		cQuery += " AND JC8.JC8_DISC2 =  '" + TRB->TRB_DISCIP + "' "
		cQuery += " AND JC8.JC8_DISC1 = '" + TRB->TRB_DISORI + "' "
		cQuery += " AND ( JC8.JC8_CURSO = '      ' OR JC8.JC8_CURSO = '" + JAH->JAH_CURSO + "' ) " 
		cQuery += " AND ( JC8.JC8_VERSAO = '   ' OR JC8.JC8_VERSAO = '" + JAH->JAH_VERSAO + "' ) " 		
		cQuery += " AND ('"+DtoS(dDataBase)+"' BETWEEN JC8.JC8_DATA1 AND JC8.JC8_DATA2 )"
		cQuery += " AND JC8.JC8_TIPO IN ('1','2') "
		cQuery += " AND JC8.D_E_L_E_T_ = ' ' "
        
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "EQVJC8", .F., .F. )
		While EQVJC8->( !Eof() )
			cQuery := " SELECT DISTINCT JC7.JC7_DISCIP, JC7.JC7_CODCUR, JC7.JC7_PERLET, JC7.JC7_HABILI, JC7.JC7_TURMA,JC7.JC7_SITDIS, JC7.JC7_SITUAC "
			cQuery += " FROM " + RetSqlName("JC7") + " JC7 "
			cQuery += " WHERE JC7.JC7_FILIAL = '" + xFilial("JC7") + "' "
			cQuery += " AND JC7.JC7_NUMRA = '" + M->JA2_NUMRA + "' "
			cQuery += " AND JC7.JC7_CODCUR = '" + TRB->TRB_CODCUR + "' "
			cQuery += " AND JC7.JC7_DISCIP = '" + EQVJC8->DISCIP + "' "
			cQuery += " AND JC7.JC7_SITUAC IN ('3','4','5','A') "
			cQuery += " AND ( JC7.JC7_CURDP = '      ' OR JC7.JC7_DPBAIX = ' ') "			
			cQuery += " AND JC7.D_E_L_E_T_ = ' ' "
			  
			cQuery := ChangeQuery( cQuery )
			dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "EQVJC7", .F., .F. )
			
			If EQVJC7->( !Eof() )
				JC7->( dbSeek( xFilial("JC7")+M->JA2_NUMRA+EQVJC7->( JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP ) ) )
		
				While JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP ) == xFilial("JC7")+M->JA2_NUMRA+EQVJC7->( JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP )
					// So atualiza as linhas diferentes das matriculadas agora.
					// Quando um aluno cursa a DP no mesmo perlet da reprovacao, essa verificacao evita que os registros da DP
					// sejam criados com estes campos atualizados indevidamente.
					if JC7->( JC7_OUTCUR+JC7_OUTPER+JC7_OUTHAB+JC7_OUTTUR ) <> TRB->( TRB_OUTCUR+TRB_OUTPER+TRB_OUTHAB+TRB_OUTTUR )
						RecLock("JC7", .F.)
						JC7->JC7_DPBAIX := If( lEstorno .or. (TRB->TRB_OK <> cMarca), " ", "1")
						JC7->JC7_DISDP  := If( lEstorno .or. (TRB->TRB_OK <> cMarca), " ", TRB->TRB_DISCIP)
						JC7->JC7_SITDP  := If( lEstorno .or. (TRB->TRB_OK <> cMarca), " ", TRB->TRB_SITDIS)
						JC7->JC7_CURDP  := If( lEstorno .or. (TRB->TRB_OK <> cMarca), " ", TRB->TRB_CODCUR)
						JC7->JC7_PERDP  := If( lEstorno .or. (TRB->TRB_OK <> cMarca), " ", TRB->TRB_PERLET)
						JC7->JC7_TURDP  := If( lEstorno .or. (TRB->TRB_OK <> cMarca), " ", TRB->TRB_TURMA)
						JC7->( msUnLock() )
					endif
					JC7->( dbSkip() )
				End

		    EndIf
		    EQVJC7->( DBCloseArea() )
			EQVJC8->( DBSkip() )		
		EndDo                  
		EQVJC8->( DBCloseArea() )
		
	EndIf
	
	TRB->( dbSkip() )
End

//criado para atender o cliente IBTA
//Projeto FS070815 - Alteração da forma de cobrança - Financeiro
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de Entrada Grava a Grade Curricular do Aluno.                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("A060GRVGRA")
	U_A060GRVGRA(cCurso, cPerLet, cHabilitacao, cTurma, cCpoGrade)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se situacao alterada no componente for (7=Trancado ou 8=Dispensado ou 9=Cancelado ou A=A cursar),³
//³atualiza a tabela JC7 (JC7_SITUAC)                                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lExistJI6 .and. lAtuJC7
	for nInd :=1 to Len(aCols)
			if aCols[nInd][3]$"7|8|9|A"
			   	ACA060AtSit(aCols[nInd][1],aCols[nInd][3])
			endif
	next nInd
endif

//-- Grava....SCP, a partir da tab de materias X disciplina, os materias e suas qtdes
If lMatricula
//Parte do codigo foi comentado pois a tabela JF6 e do projeto de supletivos, o qual ainda nao foi 
//assinada pelo cliente UNIVERSO, sendo assim o campo abaixo nao sera exibido
/*	iF !Empty(JBE->(FieldPos("JBE_FORPAG")))
		A060GRVMQ()
	Endif*/
EndIf

cQuery := " SELECT MAX(JBE_PERLET) PERLET  "
cQuery += " FROM " + RetSqlName("JBE") + " JBE "
cQuery += " WHERE JBE.JBE_FILIAL = '" + xFilial("JBE") + "' "
cQuery += " AND JBE.JBE_NUMRA 	= '" + M->JA2_NUMRA + "' "
cQuery += " AND JBE.JBE_CODCUR	= '" + cCurso + "' "
cQuery += " AND JBE.D_E_L_E_T_ = ' ' "  
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "MAXJBE", .F., .F. )

if MAXJBE->( !eof() )
	cMaxperlet := MAXJBE->PERLET
endif
MAXJBE->( dbCloseArea() )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava a dados referentes a Aproveitamento de Estudo  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TR3->(dbSetOrder(1))
TR3->(dbGoTop())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cadastro de Disciplinas Externas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TR5->(dbSetOrder(1))
TR5->(dbGoTop())
nInd	:= 1
While ! TR3->(Eof())
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gravacao de dados referentes ao Arquivo de trabalho das Disciplinas Externas para o Aluno em questao.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TR5->( dbSeek(M->JA2_NUMRA+cCurso+TR3->TR3_PERLET+TR3->TR3_HABILI) )	// Verifica se o registro existe
	
	While TR5->JD1_NUMRA == M->JA2_NUMRA .And.;
		TR5->JD1_CODCUR == cCurso  .And.;
		TR5->JD1_PERLET == TR3->TR3_PERLET .And.;
		TR5->JD1_HABILI == Padr(TR3->TR3_HABILI,TamSX3("JBE_HABILI")[1]) .And. !Eof()
		nItem++     
		JD1->( dbSetOrder(2) )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se exite registro na tabela JD1 (Diisciplinas Cursadas em outras Instituições)³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lSeek := JD1->(dbSeek(xFilial("JD1")+M->JA2_NUMRA+cCurso+TR5->JD1_PERLET+TR5->JD1_HABILI+TR5->JD1_DISCIP+TR5->JD1_ITEM))
		
		if TR5->JD1_DELET == "D"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Exclsao dos registros marcados como Deletados³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Reclock("JD1",.F.)
			JD1->( dbDelete() )
			JD1->( MsUnlock() )
		else
			// Gravacao dos dados referenciados no arquivo de trabalho TR5
			Reclock("JD1",!lSeek)
			JD1->JD1_FILIAL := xFilial("JD1")
			JD1->JD1_ITEM   := TR5->JD1_ITEM // Para posterior composicao de chave unica no Database
			JD1->JD1_NUMREQ	:= Space(TamSX3("JD1_NUMREQ")[1])
			JD1->JD1_NUMRA	:= TR5->JD1_NUMRA
			JD1->JD1_DISCIP	:= TR5->JD1_DISCIP
			JD1->JD1_CODCUR	:= TR5->JD1_CODCUR
			JD1->JD1_DISEXT	:= TR5->JD1_DISEXT
			JD1->JD1_PERLET	:= TR5->JD1_PERLET
			JD1->JD1_CARGA	:= TR5->JD1_CARGA
			JD1->JD1_HABILI	:= TR5->JD1_HABILI
			JD1->JD1_NOTA	:= TR5->JD1_NOTA
			JD1->JD1_CONCEI	:= TR5->JD1_CONCEI
			JD1->JD1_CODINS	:= TR5->JD1_CODINS
			If JD1->( FieldPos("JD1_TOTFAL"))>0
				JD1->JD1_TOTFAL := TR5->JD1_TOTFAL
				JD1->JD1_ANOMED := TR5->JD1_ANOMED
				JD1->JD1_ANOINS := TR5->JD1_ANOINS
				JD1->JD1_TIPCUR := TR5->JD1_TIPCUR												
			EndIf			
			JD1->( MsUnlock() )
		endif
		
		dbSelectArea("TR5")
		dbSkip()
	EndDo
	
	JCO->(dbSetOrder(1))		// RA + Curso + Perido Letivo + Disciplina
	If JCO->(dbSeek(xFilial("JCO")+M->JA2_NUMRA+cCurso+TR3->TR3_PERLET+TR3->TR3_HABILI+TR3->TR3_DISCIP))
		
		RecLock("JCO",.F.)
		
		If lEstorno .or. ( !lEstorno .and. (TR3->TR3_OK <> cMarca))
			
			JCO->(dbDelete())
			JCO->(MsUnLock())
			
			cDispenJCO += "1" //Para indicar que houve exclusao de disciplina dispensada
			aAdd( aDisExclJCO, TR3->TR3_DISCIP+cCurso+TR3->TR3_PERLET+TR3->TR3_HABILI )
			
			lAtuDados := .f.
			
			/* Quando foi dispensado um periodo posterior ao atual e depois a dispensa foi excluida,
			   excluir somente a JCO, pois a JC7 ainda nao foi gerada */ 

			If 	TR3->TR3_PERLET >= cMaxperlet   
			
			
				/************************************************************************************************
				Chama o calculo da Media para ajustar a situacao do aluno, quando foi dispensado em um periodo
				anterior e depois a dispensa foi excluida. Antes, ajusta a situacao para cursar, para efeito 
				no calculo da media
				*************************************************************************************************/
				JC7->( dbSetOrder( 1 ) )
				JC7->(DbSeek(xFilial("JC7")+M->JA2_NUMRA+cCurso+TR3->TR3_PERLET+cHabilitacao+cTurma+TR3->TR3_DISCIP))
				While JC7->(!Eof()) .AND. JC7->(JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_TURMA+JC7_DISCIP) == xFilial("JC7")+M->JA2_NUMRA+cCurso+TR3->TR3_PERLET+cTurma+TR3->TR3_DISCIP
					RecLock("JC7",.F.)
					JC7->JC7_SITUAC := "1"   //Cursando
					JC7->JC7_SITDIS := "010" //Matriculado
					JC7->JC7_MEDFIM := 0
					JC7->JC7_MEDCON := Space( TamSX3("JC7_MEDCON")[1] )
					JC7->JC7_DESMCO := Space( TamSX3("JCO_DESMCO")[1] )
					JC7->JC7_CODINS := " "
					JC7->JC7_ANOINS := " "
					JC7->(MsUnlock())
					JC7->(DbSkip())
				End
				JAS->( dbSetOrder( 2 ) )
				JAS->( dbSeek( xFilial("JAS")+ cCurso+TR3->TR3_PERLET+cHabilitacao+TR3->TR3_DISCIP) )
				cTipoAva := if( JAS->JAS_TIPNOT == "1", "4", "1" )
					
				aAdd( aAlunos, { cCurso, TR3->TR3_PERLET, cTurma, TR3->TR3_DISCIP, {{M->JA2_NUMRA, "2"}}, cTipoAva } )
				AcaCalcMedia(aAlunos[nInd,1], aAlunos[nInd,2], cHabilitacao, aAlunos[nInd,3], aAlunos[nInd,4], aAlunos[nInd,5], aAlunos[nInd,6]) 
				nInd++
			Else
				JC7->( dbSetOrder( 1 ) )
				JC7->(DbSeek(xFilial("JC7")+M->JA2_NUMRA+cCurso+TR3->TR3_PERLET+cHabilitacao+cTurma+TR3->TR3_DISCIP))
				While JC7->(!Eof()) .AND. JC7->(JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_TURMA+JC7_DISCIP) == xFilial("JC7")+M->JA2_NUMRA+cCurso+TR3->TR3_PERLET+cTurma+TR3->TR3_DISCIP
					RecLock("JC7",.F.)
					JC7->JC7_SITUAC := "A"   //A Cursar
					JC7->JC7_SITDIS := "010" //Matriculado
					JC7->JC7_MEDFIM := 0
					JC7->JC7_MEDCON := Space( TamSX3("JC7_MEDCON")[1] )
					JC7->JC7_DESMCO := Space( TamSX3("JCO_DESMCO")[1] )
					JC7->JC7_CODINS := " "
					JC7->JC7_ANOINS := " "
					JC7->(MsUnlock())
					JC7->(DbSkip())
				End				
			EndIf
		Else
			lAtuDados := .t.
		EndIf
		
	Else
		If TR3->TR3_OK <> cMarca
			lAtuDados := .f.
		Else
			
			RecLock("JCO",.T.)
			
			lAtuDados := .t.
			
		Endif
	EndIf
	
	If lAtuDados
		
		JCO->JCO_FILIAL := xFilial("JCO")
		JCO->JCO_NUMRA  := M->JA2_NUMRA
		JCO->JCO_CODCUR := cCurso
		JCO->JCO_PERLET := TR3->TR3_PERLET
		JCO->JCO_HABILI := TR3->TR3_HABILI
		JCO->JCO_DISCIP := TR3->TR3_DISCIP
		JCO->JCO_MEDFIM := TR3->TR3_MEDFIM
		JCO->JCO_MEDCON := TR3->TR3_MEDCON
		JCO->JCO_DESMCO := TR3->TR3_DESMCO
		JCO->JCO_CODINS := TR3->TR3_CODINS
		JCO->JCO_ANOINS := TR3->TR3_ANOINS
		if JCO->( FieldPos( "JCO_TIPCUR" ) ) > 0
			JCO->JCO_TIPCUR := TR3->TR3_TIPCUR
		endif
		if JCO->( FieldPos( "JCO_MEMO1" ) ) > 0 
			nPosJust := aScan( aMemoDisp, { |x| x[1] == M->JA2_NUMRA + cCurso + TR3->TR3_PERLET + TR3->TR3_HABILI + TR3->TR3_DISCIP } )
			if nPosJust > 0
				MSMM(if(empty(TR3->TR3_MEMO1),,TR3->TR3_MEMO1),TamSx3("JCO_JUSTIF")[1],,aMemoDisp[nPosJust,2],1,,,"JCO","JCO_MEMO1")		// Justificativa de dispensa
			endif	
		endif	      		
		JCO->(MsUnLock())

		cDispenJCO += "2" //Para indicar que houve alteracao em disciplina dispensada

		JC7->( dbSetOrder( 1 ) )
		JC7->(DbSeek(xFilial("JC7")+M->JA2_NUMRA+cCurso+TR3->TR3_PERLET+cHabilitacao+cTurma+TR3->TR3_DISCIP))
		While JC7->(!Eof()) .AND. JC7->(JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILIL+JC7_TURMA+JC7_DISCIP) == xFilial("JC7")+M->JA2_NUMRA+cCurso+TR3->TR3_PERLET+TR3->TR3_HABILI+cTurma+TR3->TR3_DISCIP
			RecLock("JC7",.F.)
			JC7->JC7_SITUAC := "8"   //Dispensado
			JC7->JC7_SITDIS := "003" //Dispensado
			JC7->JC7_MEDFIM := TR3->TR3_MEDFIM
			JC7->JC7_MEDCON := TR3->TR3_MEDCON
			JC7->JC7_DESMCO := TR3->TR3_DESMCO
			JC7->JC7_CODINS := TR3->TR3_CODINS
			JC7->JC7_ANOINS := TR3->TR3_ANOINS			
			JC7->(MsUnlock())
			JC7->(DbSkip())
		End			
	EndIf
	
	TR3->(dbSkip())
End
                                
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gravacao dos dados referentes a equivalencias especificas de disciplinas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lExistJGX
	ACGrvEqvEsp( M->JA2_NUMRA, cCurso )
Endif	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza a situacao do aluno preso por excesso de DP's. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JAR->(dbSetOrder(1)) // JAR_FILIAL+JAR_CODCUR+JAR_PERLET
if !lEstorno .and. cPerAnt >= "01" .and. JAR->(dbSeek(xFilial("JAR") + cCurso + cPerAnt + cHabAnt))
	
	lExisteJBE := .F.
	
	JBE->( dbSetOrder(1) )
	if lSequence 
		JBE->( dbSetOrder(2) )
		lExisteJBE := JBE->( dbSeek( xFilial("JBE")+cCurso + cPerLet + cHabilitacao + cTurma + cSequence ) )
	elseif JBE->( dbSeek( xFilial("JBE") + M->JA2_NUMRA + cCurso + cPerLet + cHabilitacao + cTurma) )
		While JBE->( !eof() .and. JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA == xFilial("JBE")+M->JA2_NUMRA+cCurso+cPerLet+cHabilitacao+cTurma )
			IF JBE->JBE_ATIVO $ "125A" // 1=Ativo;2=Inativo;5=Formado;A=Jubilado
				lExisteJBE := .T.
				Exit
			EndIf
			JBE->(dbSkip())
		End
	EndIF
	
	if lExisteJBE .and. !lSoDP
       // BOLQUEIA O ALUNO CASO EXISTA PENDENCIA FINANCEIRA OU DPS...
        JBE->( dbSetOrder(1) )
		AcBloqAlu(M->JA2_NUMRA,cCurso,cPerlet,cHabilitacao, cTurma,JAR->JAR_DPMAX,cPerAnt,cHabAnt)  
	endif
	
Elseif lEstorno .and. cPerAnt >= "01"
	nRecJBE := JBE->( Recno() )
	If JBE->JBE_TIPO == "2" .and. lSoDP //Dependencia
		JBE->(dbSetOrder(1))
		if JBE->( dbSeek( xFilial("JBE")+ M->JA2_NUMRA +cCurso + cPerLet + cHabilitacao ) )
			while JBE->(JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI) == xFilial("JBE") + M->JA2_NUMRA + cCurso + cPerlet + cHabilitacao .and. ! JBE->(Eof())
				if JBE->JBE_ATIVO $ "2A" // 1=Ativo;2=Inativo;5=Formado
					RecLock( "JBE", .F. )
					JBE->JBE_ATIVO := '1'
					JBE->( msUnlock() )
					exit
				endif
				JBE->(dbSkip())
			end
		endif
	Else
		JBE->(dbSetOrder(1))
		if JBE->(dbSeek(xFilial("JBE") + M->JA2_NUMRA + cCurso + cPerAnt + cHabAnt ))
			while JBE->(JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI) == xFilial("JBE") + M->JA2_NUMRA + cCurso + cPerAnt + cHabAnt .and. ! JBE->(Eof())
				if JBE->JBE_ATIVO $ "2A" // 1=Ativo;2=Inativo;5=Formado
					RecLock( "JBE", .F. )
					JBE->JBE_ATIVO := '1'
					JBE->( msUnlock() )
					exit
				endif
				JBE->(dbSkip())
			end
		endif
	EndIf
	
	JBE->( dbGoTo( nRecJBE ) )
Endif
                  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso for Matricula, se o curso vigente contiver valor e o Tipo de Parcelamento for "Calend. Financeiro", gera o titulo a receber.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (nOpc == 3 .And. JAH->JAH_VALOR == "1" .and. if(lTpParc, JAH->JAH_TPPARC != "2", .T.) )
	// Se conseguir gerar o boleto, chama o ponto de entrada.
	// A funcao AC680Bolet retorna um array (vazio se nao conseguir gerar).
	if !Empty( Ac680Bolet(JA2->JA2_PROSEL, , JA2->JA2_NUMRA, JA2->JA2_NUMRA, cCurso, cCurso, 1, cPerLet, cTurma,,,,,,,cHabilitacao) ) .and. ExistBlock( "AC060Bol" )
		ExecBlock( "AC060Bol", .F., .F. )
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caso seja Estorno, exclui os titulos a receber.                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf ( lEstorno .And. JAH->JAH_VALOR == "1" ) .or. lEstDEP

		if aPrefixo == nil
			aPrefixo := ACPrefixo()
		endif
		
		dbSelectArea("SX2")
		SX2->(DbSetOrder(1))	
		DbSeek("JA2") //Seleciona a tabela que eh padrao do sistema para pegar algumas informacoes
		cModoJA2 := SX2->X2_MODO 
		
		SE1->(dbSetOrder(18))	// Ordem: RA + Vencimento + Prefixo
		SE5->(dbSetOrder(7))	// Ordem: Prefixo + Numero + Parcela + Tipo + Cliente + Loja + Seq.
		
		cQuery := "SELECT E1_NUMRA, E1_PREFIXO, E1_NUM, E1_NRDOC, E1_PARCELA, E1_TIPO, E1_CLIENTE, E1_LOJA, E1_SALDO, R_E_C_N_O_ RECSE1 "
		cQuery += "  FROM " + RetSQLName("SE1")
		cQuery += " WHERE "
		if cModoJA2 == "E"
			cQuery += " E1_FILIAL = '" + xFilial("SE1") + "' AND "
		endif
		cQuery += "E1_NUMRA = '" +JA2->JA2_NUMRA+"' AND "
		If lEstorno
			If lSoDp
				//pega todos os boletos com *
				cQuery += "E1_NRDOC like '"+ AllTrim(cCurso+cPerLet)+ "%*%' AND "			
			Else
				//Pega todos os boletos MAT/MES/DEP/ADA
				cQuery += "E1_NRDOC like '"+ AllTrim(cCurso+cPerLet)+ "%' AND "
			EndIf	
		ElseIf lEstDEP
			// houve desalocacao de DEP/ADA/TUT
			cQuery += "E1_NRDOC IN (" 
			For nLaco := 1 To Len(aEstDep)
				cQuery += "'" + AllTrim(cCurso+cPerLet) + Alltrim(aEstDep[nLaco,2]) + "'" 
				If nLaco < Len(aEstDep)
					cQuery += ","
				Else	         
					cQuery += ") "
				EndIf
			Next nLaco
			cQuery += " AND E1_PREFIXO IN ('" + aPrefixo[1] + "','"+ aPrefixo[2] +"','"+ aPrefixo[3] +"' ) AND " 		         
		endif 
		cQuery += "D_E_L_E_T_ = ' ' "
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
	
		While (cAlias)->( !Eof())
			SE1->( dbGoTo( (calias)->RECSE1 ) )
			If !Empty(SE1->E1_SALDO) .and. SE1->E1_SITUACA $ "0|F|G"  .and. Empty(SE1->E1_PORTADO)
				If GetNewPar("MV_ACEXBOL","2") == "1" .and. ( ! ExistBlock( "AC060DLB" ) .or. ExecBlock( "AC060DLB", .F., .F., { lEstorno } ) )
					AC060LimpB()
					
	                if Select(cAlias1) > 0
		                (cAlias1)->( dbCloseArea() )
	                endif
	                cQuery := " SELECT R_E_C_N_O_ RECSE5 "
	                cQuery += " FROM " + RetSQLName("SE5")
	                cQuery += " WHERE "
	                if cModoJA2 == "E"
	                	cQuery += " E5_FILIAL = '"+xFilial("SE5")+"' AND "
	                endif
	                cQuery += " E5_PREFIXO = '" +SE1->E1_PREFIXO+ "' AND "
	                cQuery += " E5_NUMERO = '" +SE1->E1_NUM+ "' AND "
	                cQuery += " E5_PARCELA = '" +SE1->E1_PARCELA+ "' AND "
	                cQuery += " E5_TIPO = '" +SE1->E1_TIPO+ "' AND "
	                cQuery += " E5_CLIFOR = '" +SE1->E1_CLIENTE+ "' AND "
	                cQuery += " E5_LOJA = '" +SE1->E1_LOJA+ "' AND "
	                cQuery += " D_E_L_E_T_ = ' ' "
					cQuery := ChangeQuery( cQuery )
					dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias1, .F., .F. )
					
					While (cAlias1)->( !Eof() )
						nGoto := (calias1)->RECSE5	
						SE5->( dbGoTo( nGoto ))
						RecLock("SE5", .F.)
						SE5->( dbDelete() )
						SE5->( MsUnLock("SE5") )
						SE5->( dbSkip() )
						(cAlias1)->( dbSkip() )					
					EndDo
					RecLock("SE1", .F.)
					SE1->(dbDelete())
					SE1->(MsUnLock())
				EndIf
			EndIf
			SE1->(dbSkip())
			(cAlias)->(dbSkip())		
		EndDo
	
		if Select(cAlias1) > 0
	    	(cAlias1)->( dbCloseArea() )
		endif	
		(cAlias)->( dbCloseArea() )
		dbSelectArea("SE1")
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se existir a melhoria de Formas de Pagamento, exclui os registros das tabelas JIE, JIF e JIG.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if lTpParc
			JIE->( dbSetOrder(2) ) //Ordem: JIE_FILIAL+JIE_NUMRA+JIE_CLIENT+JIE_LOJA
			JIF->( dbSetOrder(1) ) //Ordem: JIF_FILIAL+JIF_CODPLA+JIF_CODSER+JIF_CHAVE+JIF_PARCEL+JIF_ITEMPA
			JIG->( dbSetOrder(2) ) //Ordem: JIG_FILIAL+JIG_CODPLA+JIG_CODCUR+JIG_PERLET+JIG_HABILI+JIG_CODSER+JIG_CHAVE
			
			if JIE->( dbSeek( xFilial("JIE")+JA2->JA2_NUMRA ) )
				while JIE->( !EoF() .and. xFilial("JIE")+JA2->JA2_NUMRA == JIE_FILIAL+JIE_NUMRA )
					
					if JIG->( dbSeek( xFilial("JIG")+JIE->JIE_CODPLA+cCurso+cPerlet+cHabilitacao ) )
						while JIG->( !EoF() .and. xFilial("JIG")+JIE->JIE_CODPLA+cCurso+cPerlet+cHabilitacao == JIG_FILIAL+JIG_CODPLA+JIG_CODCUR+JIG_PERLET+JIG_HABILI )
							
							cSeekJIF := ""
							if JIF->( dbSeek( xFilial("JIF")+JIG->JIG_CODPLA+JIG->JIG_CODSER+PADR(cCurso+cPerlet, TamSX3("JIF_CHAVE")[1]) ) )
								cSeekJIF := xFilial("JIF")+JIG->JIG_CODPLA+JIG->JIG_CODSER+PADR(cCurso+cPerlet, TamSX3("JIF_CHAVE")[1])
							elseif JIF->( dbSeek( xFilial("JIF")+JIG->JIG_CODPLA+JIG->JIG_CODSER+Space(TamSX3("JIF_CHAVE")[1]) ) )
								cSeekJIF := xFilial("JIF")+JIG->JIG_CODPLA+JIG->JIG_CODSER+Space(TamSX3("JIF_CHAVE")[1])
							endif
							
							if !Empty(cSeekJIF)
								while JIF->( !EoF() .and. cSeekJIF == JIF_FILIAL+JIF_CODPLA+JIF_CODSER+JIF_CHAVE )
									RecLock("JIF", .F.)
									JIF->(dbDelete())
									JIF->(MsUnLock())
									JIF->( dbSkip() )
								end
							endif
							
							RecLock("JIG", .F.)
							JIG->(dbDelete())
							JIG->(MsUnLock())
							JIG->( dbSkip() )
						end
					endif
					
					//Verifica se o aluno nao possui mais servicos
					if !JIG->( dbSeek( xFilial("JIG")+JIE->JIE_CODPLA ) )
						lExcluiJIE := .T.
					else
						lExcluiJIE := .F.
					endif
					
					if lExcluiJIE //Verifica se pode excluir o registro da JIE
						RecLock("JIE", .F.)
						JIE->(dbDelete())
						JIE->(MsUnLock())
					endif
					JIE->( dbSkip() )
				end
			
			endif
		
		endif

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso for Matricula de DP, Adaptacao ou Tutoria gera titulo da primeira parcela se no   |
//| Curso Vigente o parcelamento estiver configurado como "Calend. Financeiro" (JAH_TPPARC)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("JC7")
DbSetorder(1)
DbSeek(xfilial()+JA2_NUMRA)

If !lEstorno .and. !lMatricula .and. if(lTpParc, JAH->JAH_TPPARC != "2", .T.)
	// Recalcula a AMG do aluno
	if ExistBlock( "AC290Med" )
		U_AC290Med( JA2->JA2_NUMRA, cCurso, cPerLet, cHabilitacao, cTurma, .T., "1",JC7->JC7_DISCIP)
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Limpa os boletos antigos para gerar novos.                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AC060EXBOL(JA2->JA2_NUMRA, cCurso, cPerLet, cHabilitacao, cTurma)
                          
	If lSoDP                                                                                                    
		//Criação do parametro MV_ACTITDP, se .T. gerar titulo de matricula para DP para aluno formando
		If lACTITDP
			if !Empty( Ac680Bolet(JA2->JA2_PROSEL,"010", JA2->JA2_NUMRA, JA2->JA2_NUMRA, cCurso, cCurso, 1, cPerLet, cTurma,,,,,,,cHabilitacao) ) .and. ExistBlock( "AC060Bol" )
				ExecBlock( "AC060Bol", .F., .F. )
			endif
		Else
            // se MV_ACTITDP = F, gerar boletos do tipo DEP, como não será gerado o titulo de matricula
            // deve-se ativar o aluno no novo periodo da DP e desativar o anterior
			// Desativa o periodo anterior
			JBE->( dbSetOrder(3) )
			if JBE->( dbSeek( xFilial("JBE")+"1"+JA2->JA2_NUMRA+cCurso+cPerLet+cHabilitacao + cTurma) )
				RecLock("JBE",.F.) 
				If JBE->JBE_SITUAC == "1"
					JBE->JBE_ATIVO := "2"
					JBE->( msUnlock() )
                EndIf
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
            
            //Ativar o aluno formando no periodo da DP
			JBE->( dbSetOrder(1) ) //JBE_FILIAL, JBE_NUMRA, JBE_CODCUR, JBE_PERLET, JBE_HABILI, JBE_TURMA, R_E_C_N_O_, D_E_L_E_T_
			if JBE->( dbSeek( xFilial("JBE")+JA2->JA2_NUMRA+cCurso+cPerLet+cHabilitacao + cTurma ) )   
				While JBE->(xFilial("JBE")+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA)== (xFilial("JBE")+JA2->JA2_NUMRA+cCurso+cPerLet+cHabilitacao + cTurma)	.and. JBE->(!Eof())		
					If JBE->JBE_TIPO == "2" //Dependencia
						RecLock("JBE", .f.)			 
						JBE->JBE_ATIVO := "1" // Sim
						JBE->JBE_SITUAC:= "2" //Matriculado			
						JBE->( msUnlock() )
						Exit
					EndIf	
					JBE->(DBSkip())
				EndDo
            EndIf                     
                
			// Gerar boletos do tipo DEP
			if !Empty( Ac680Bolet(JA2->JA2_PROSEL,, JA2->JA2_NUMRA, JA2->JA2_NUMRA, cCurso, cCurso, 0, cPerLet, cTurma,,,,,,,cHabilitacao) ) .and. ExistBlock( "AC060Bol" )
				ExecBlock( "AC060Bol", .F., .F. )
			endif
		EndIf
	Else		 
	    //Ponto de Entrada para cancelar ou nao a geracao os titulos de mensalidade quando da movimentacao do aluno
	    if ExistBlock('AC060BMov') 
	    	lNotBol := ExecBlock('AC060BMov',.F.,.F.,{JA2->JA2_NUMRA, cCurso, cPerLet, cTurma, cHabilitacao}) 
	    endif
	    if !lNotBol
	    	// para alunos não formandos
			// Se conseguir gerar o boleto, chama o ponto de entrada AC060Bol.
			// A funcao AC680Bolet retorna um array (vazio se nao conseguir gerar).	
			if !Empty( Ac680Bolet(JA2->JA2_PROSEL,, JA2->JA2_NUMRA, JA2->JA2_NUMRA, cCurso, cCurso, 0, cPerLet, cTurma,,,,,,,cHabilitacao) ) .and. ExistBlock( "AC060Bol" )     //Gera os boletos de Mensalidade.
					ExecBlock( "AC060Bol", .F., .F. )
			endif
		endif
			
    EndIf

	
EndIf

If lAltJBH //Altera a situacao do requerimento.
	For nA := 1 To Len(aDadosJBH)
		JBH->(dbSetOrder(1))
		JBH->(dbSeek(xFilial("JBH") + aDadosJBH[nA]))
		
		If JBH->(Found())
			RecLock("JBH", .F.)
			JBH->JBH_STDOCU := "4"
			JBH->(MsUnLock())
		EndIf
	Next nA
Endif

If lExisteJBE .And. lEstorno

	if lExistJI6 //Se existir a implementacao de Componentes Curriculares
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Exclui ou Atualiza os Componentes do curso (JI6) se for Estorno  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Ac060AtuComp(JBE->JBE_NUMRA, JBE->JBE_CODCUR, JBE->JBE_PERLET, JBE->JBE_HABILI )
	endif

	RecLock("JBE", .F.)
	JBE->( dbDelete() )
	JBE->( msUnLock() )
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Recalcula as vagas do curso, periodo letivo e turma³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lMatricula .or. lAltera .or. lEstorno
	ACM010Rec( cCurso, cPerlet, cTurma, cHabilitacao )
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso o aluno esteja jubilado e ocorra uma inclusao de disciplina na grade, ³
//³ativar o aluno novamente.                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JBE->( dbSetOrder(3) )
if JBE->( dbSeek( xFilial("JBE")+"A"+M->JA2_NUMRA+cCurso+cPerLet+cHabilitacao+cTurma ) ) // o aluno esta integralizado, verificar se libera o aluno
	// mostrar uma interface para perguntar ao usuario, se desejar ativar a matricula
	if Aviso(STR0149,STR0150,{STR0151,STR0152},1,"") == 1
		Reclock("JBE",.F.)
		JBE->JBE_ATIVO := "1"
		JBE->( msUnlock() )
	endif
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz a verificacao da equivalencia do tipo 4 e caso exista alguma disciplina para ser dispensada,³
//³atualiza o campo JC7_DPBAIX                                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AC060EqTp4( M->JA2_NUMRA, aDiscipJC8 )         

End Transaction
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Recalcula as vagas do curso, periodo letivo e turma do aluno e das alocacoes deste aluno em outras grades³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lMatricula .or. lAltera .or. lEstorno
	ACM010Rec( cCurso, cPerlet, cTurma, cHabilitacao )

	cQuery := "select distinct JC7_OUTCUR, JC7_OUTPER, JC7_OUTHAB, JC7_OUTTUR"
	cQuery += "  from "+RetSQLName("JC7")
	cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' and D_E_L_E_T_ = ' '"
	cQuery += "   and JC7_NUMRA  = '"+M->JA2_NUMRA+"'"
	cQuery += "   and JC7_CODCUR = '"+cCurso+"'"
	cQuery += "   and JC7_PERLET = '"+cPerLet+"'"
	cQuery += "   and JC7_HABILI = '"+cHabilitacao+"'"
	cQuery += "   and JC7_TURMA  = '"+cTurma+"'"
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
	
	while (cAlias)->( !eof() )
		(cAlias)->( ACM010Rec( JC7_OUTCUR, JC7_OUTPER, JC7_OUTTUR, JC7_OUTHAB ) )
		(cAlias)->( dbSkip() )
	end
	
	(cAlias)->( dbCloseArea() )
	dbSelectArea("JA2")
Endif

if lExistJI6 //Se existir a implementacao de Componentes Curriculares

	if lVerAtuJI6
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Faz a Verificacao e Atualizacao na Situacao do aluno no Componente na tabela JI6 (JI6_SITUAC)   |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ACA060AtJI6(cCurso,cPerLet,cHabilitacao)
		lVerAtuJI6  := .F.
	endif
	
	if !Empty(cDispenJCO) //Foi efetuado dispensa ou exclusao da dispensa de disciplina na JCO
	   
	   //Calcula media para componentes
	   ACMedPai( M->JA2_NUMRA, cCurso, cPerLet, cHabilitacao, cTurma, "", "", "", "" ) 

	   //Atualiza os Componentes do curso (JI6) caso existir dispensa de disciplinas
	   A060DispComp(M->JA2_NUMRA, cCurso, cPerlet, cHabilitacao, cTurma, cDispenJCO, aDisExclJCO)

	endif
endif    

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC060DAnt ºAutor  ³Cesar A. Bianchi    º Data ³  01/10/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Desativa o periodo anterior do aluno, quando realizada nova º±±
±±º          ³associacao de plano de pagamento para cursos do tipo PlanPagº±±
±±º          ³que nao realizam cobranca de matricula.                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºObs.      ³Query nao filtra por PERLET para considerar cursos nao-cicliº±±
±±º          ³Para isto, utiiiza R_E_C_N_O_ menor que nRecno.             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP811 - Gestao Educacional - Movimentacao de Alunos        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ac060DAnt(nRecno)
Local cQuery := ""
Local cPerlet := alltrim(JBE->JBE_PERLET)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca pelo periodo anterior deste candidato³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT MAX(JBE.R_E_C_N_O_) REC FROM " + retsqlname('JBE') + " JBE "
cQuery += " WHERE JBE.JBE_FILIAL = '" + xFilial('JBE') + "'"
cQuery += " 	AND JBE.JBE_NUMRA = '" + JBE->JBE_NUMRA + "'"
cQuery += " 	AND JBE.JBE_CODCUR = '" + JBE->JBE_CODCUR + "'" 
if JBE->(FieldPos('JBE_SEQ')) > 0
	cQuery += " 	AND JBE.JBE_SEQ = '" + JBE->JBE_SEQ + "'"
endif
cQuery += " 	AND JBE.R_E_C_N_O_ < " + alltrim(str(nRecno))
cQuery += " 	AND JBE.D_E_L_E_T_ <> '*' "
cQuery := ChangeQuery(cQuery)                      
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "SQL", .F., .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a alteracao do JBE_ATIVO para 2³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if SQL->REC > 0
	JBE->(dbGoTo(SQL->REC))
	if cPerlet != alltrim(JBE->JBE_PERLET)
	 	RecLock('JBE',.F.)	
	 	JBE->JBE_ATIVO := '2' //NAO
	 	JBE->(msUnlock())
	endif
endif                                        

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Fecha area e retorna para o registro da JBE que estava no inicio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
JBE->(dbGoTo(nRecno))

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Aca060Muda ³ Autor ³ Robson Alves        ³ Data ³ 11/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida a troca de folders.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Aca060Muda(ExpN1,ExpN2,ExpO1,ExpO2)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Opcao do aRotina.                                  ³±±
±±³          ³ ExpN2 = Pasta do Folder que esta posicionada.              ³±±
±±³          ³ ExpO1 = Objeto da Dialog principal.                        ³±±
±±³          ³ ExpO2 = Objeto do Folder.                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function ACA060Muda(nIndo, nEstou, oDlgEsp, oFolder)

Local lRet := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza os objetos.                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oDlgEsp:Refresh()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza os objetos.                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oFolder:Refresh()
nEstou := nIndo

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060MTDOC  ³ Autor ³ Robson Alves       ³ Data ³ 17/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta array do ListBox com a documentacao do aluno.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC060MTDOC(ExpA1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Array para adicionar a documentacao                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC060MTDOC(aListDoc)

Local aArea := GetArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Filtro no JC6(Aluo x Documentos).                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JC6->(dbSetOrder(1))
JC6->(DbSeek(xFilial("JC6")+M->JA2_NUMRA))
While JC6->JC6_FILIAL+JC6->JC6_NUMRA == xFilial("JC6")+M->JA2_NUMRA .and. ! JC6->(Eof())
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Adiciona ao array a documentacao do aluno.(2 = Documento pendente)       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aListDoc, {JC6->JC6_STATUS == "2", JC6->JC6_NUMRA, JC6->JC6_DOC,TABELA("F0",JC6->JC6_DOC,.F.) })
	JC6->(dbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se nao houver documentacao, adiciona ao array um elemento em branco.     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(aListDoc)
	Aadd(aListDoc, {.T., "", "", ""})
EndIf

RestArea(aArea)

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060MTTIT   ³ Autor ³ Robson Alves      ³ Data ³ 17/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta array do ListBox com os titulos do aluno.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC060MTTIT(ExpA1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Array para adicionar a documentacao                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC060MTTIT(aListTit)

SE1->(dbSetOrder(18)) //Ordem: E1_FILIAL+E1_NUMRA+DTOS(E1_VENCTO)+E1_PREFIXO
SE1->(dbSeek(xFilial("SE1") + M->JA2_NUMRA))

While SE1->E1_FILIAL  == xFilial("SE1") .And. SE1->E1_NUMRA == M->JA2_NUMRA .And. ! SE1->(Eof())
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Adiciona o titulo ao array.                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aListTit, {  Empty(SE1->E1_SALDO),;
	SE1->E1_NUM,;
	SE1->E1_PARCELA,;
	SE1->E1_PREFIXO,;
	SE1->E1_TIPO,;
	SE1->E1_VALOR,;
	SE1->E1_VENCTO,;
	SE1->E1_SALDO })
	SE1->(dbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se nao houver titulo, adiciona ao array um elemento em branco.           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(aListTit)
	Aadd(aListTit, { .T., "", "", "", "", "", "", "" })
EndIf

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060LEGEN   ³ Autor ³ Marco Aurelio     ³ Data ³ 02/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe a legenda referente ao status, aluno, CR, Docs       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC060LEGEN()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nTela   = 1-Aluno, 2-Financeiro/Documentos                 ³±±
±±³          ³ oFolder = Folder atual(Financeiro/Documentos)              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC060LEGEN(nTelaAtu,oFolder)

nTelaAtu := If(ValType(nTelaAtu) == "C",1,nTelaAtu)

If nTelaAtu == 1
	BrwLegenda(STR0007,STR0023,	{	{ "BR_VERDE"   , STR0024},;  //"Legenda"###"Aluno"###"Efetivo"
									{ "BR_VERMELHO", STR0025},;  //"Provisório"
									{ "BR_AZUL"    , STR0101}})  //"Arquivado"
ElseIf nTelaAtu == 2
	
	If  (oFolder:nOption == 1)
		BrwLegenda(STR0007,STR0026,{	{ "BR_VERDE"   , STR0028},;  //"Legenda"###"Financeiro"###"Título em Aberto"
										{ "BR_VERMELHO", STR0027}})  //"Título Baixado"
	Else
		BrwLegenda(STR0007,STR0012,{	{ "BR_VERDE"   , STR0029},;	 //"Legenda"###"Documentos"###"Documento OK"
										{ "BR_VERMELHO", STR0030}})  //"Documento Pendente"
	EndIf
	
ElseIf nTelaAtu == 3
	
	BrwLegenda(STR0007,STR0031,{	{ "BR_VERDE"   , STR0032},;	 //"Legenda"###"Cursos Disponíveis"###"Matriculado"
									{ "BR_AMARELO" , STR0033},;  //"Aluno Pré-Matriculado"
									{ "BR_VERMELHO", STR0034},;  //"Aluno sem Reserva"
									{ "BR_CINZA"   , STR0035}})	 //"Aluno com Reserva"
									
ElseIf nTelaAtu == 4
	BrwLegenda(STR0007,STR0036,{	{ "BR_VERDE"   , STR0037},;	 //"Legenda"###"Disciplinas"###"Normal"
									{ "BR_AMARELO" , STR0204},;  //"Aluno nao alocado"
									{ "BR_VERMELHO", STR0038}})  //"Dispensada"

EndIf

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060VERGR     ³ Autor ³ Marcos Cesar    ³ Data ³ 14/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Mostra a Grade Curricular do Aluno.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpN1 := AC060VERGR(ExpC1,ExpN2)                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Marca da MsSelect                                  ³±±
±±³          ³ ExpN2 : Opcao selecionada pelo usuario                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ AC060VERGR                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC060VERGR(cMarca,nOpc)
Local aSize        := MsAdvSize( .T. )
Local aObjects     := {}
Local aInfo        := {}
Local nA           := 0
Local cCompl       := " - "+If(lVisual,STR0003,If(lMatricula,STR0004,STR0005)) //"Visualizar"###"Matricular"###"Alterar"
Local oDlgGrade
Local oFolderGrade
Local lAC060Gra    := ExistBlock("AC060Gra")
Local nOpca        := 0
Local oMarkSegunda
Local oMarkTerca
Local oMarkQuarta
Local oMarkQuinta
Local oMarkSexta
Local oMarkSabado
Local oMarkDomingo
Local aAlterar := {}
Local cPagto := IiF (Empty(JBE->(FieldPos("JBE_FORPAG"))),"      ",CriaVar("JBE_FORPAG"))//CriaVar("JBE_FORPAG")
Local oPagto
Local aCores := {{"TRB->TRB_BITMAP == 0","BR_VERDE"},{"TRB->TRB_BITMAP == 1","BR_AMARELO"},{"TRB->TRB_BITMAP == 2","BR_VERMELHO"}}

//Variaveis usadas no ponto de entrada A060GRADE utilizado para adicionar campo especifico (COMBOBOX)
//criado para atender o cliente IBTA - projeto de customizações do financeiro junho/07 
Local oGrade
Local cTitGrade	  := "" 	//Titulo do campo
Local aCBoxGrade  := {}		//Opcoes CBOX
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define os botoes da EnchoiceBar.                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aButtons := {}
Local aDiaSemana :=  {  "2",;  // Segunda
						"3",;  // Terca
						"4",;  // Quarta
						"5",;  // Quinta
						"6",;  // Sexta
						"7",;  // Sabado
						"1" }  // Domingo

Local aTitles := {	STR0039,;  //"Segunda"
					STR0040,;  //"Terça"
					STR0041,;  //"Quarta"
					STR0042,;  //"Quinta"
					STR0043,;  //"Sexta"
					STR0044,;  //"Sábado"
					STR0045 }  //"Domingo"

Local aPages := { 	"HEADER","HEADER","HEADER","HEADER","HEADER","HEADER","HEADER" 	}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define os campos que serao mostrados na MsSelect da Grade Curricular do  ³
//³ Aluno.                                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCpoBrw := {	{ "TRB_OK"    ,, " "            , " "     },;
					{ "TRB_HORA1" ,, STR0082        , "99:99" },;  	//"Hora 1"
					{ "TRB_HORA2" ,, STR0083        , "99:99" },; 	//"Hora 2"
					{ "TRB_DISCIP",, STR0084    	, "@!"    },;  	//"Disciplina"
					{ "TRB_DDISCI",, STR0046     	, "@!"    },; 	//"Descrição"
					{ "TRB_SITDIS",, STR0016       	, "@!"    },; 	//"Tipo"
					{ "TRB_DSITDI",, STR0046      	, "@!"    } } 	//"Descrição"

aAdd( aButtons, 	{ 'PEDIDO'    , { || AC060APCURS(cMarca,cCompl)										}, STR0047, STR0113 }	) //"Aproveitamento de Estudo"
aAdd( aButtons,     { 'BMPTABLE'  , { || If(cJBETipo$"1346",AC060OUTRO(aDiaSemana,cMarca,cCompl,nOpc),Aviso( STR0118, STR0140, {STR0128} )) 	}, STR0048, STR0114 }	) //"Outras Grades Curriculares" //"Atenção" //"Não será possível selecionar outras grades antes de efetivar a matrícula do aluno." //"OK"
aAdd( aButtons,     { 'NOVACELULA', { || AC060VERDP(aDiaSemana,cMarca,cCompl,@oFolderGrade)				}, STR0049, STR0115 }	) //"Dependências"
if GetMV("MV_ACDISP")
	aAdd( aButtons,	{ 'ALT_CAD'   , { || If(!lVisual,AC060DISPE(cMarca,.f.,cPerLet,,cHabilitacao),"")	}, STR0050 }			) //"Dispensar"
endif
aAdd( aButtons,     { 'PROCESSA'  , { || If(!lVisual,AC060TRCST(aDiaSemana,cMarca) ,"")    				}, STR0051, STR0116 }	) //"Alteração da Situação da Disciplina"

if lExistJGX
	aAdd( aButtons, { 'S4WB014B'  , { || ACEquivEsp()													}, STR0138, STR0139 }   ) // Equivalencias Especificas
endif                 

if lExistJI6
	aAdd( aButtons, { 'HISTORIC'  , { || If(nOpc<>3,AC060MANCP(nOpc),Aviso( STR0118, STR0194, {STR0128} ))	}, STR0195, STR0196}) //"Atencäo"#"Nao sera possivel alterar o Componente antes de efetivar a matricula do aluno."#"OK" ### "Componentes" ### "Compon."
endif

aAdd( aButtons,     { 'BRANCO'    , { || AC060LEGEN(4)          							}, STR0007 }			) //"Legenda"

aAdd( aButtons,     { 'CHECKED'   , { || AC060MALL(cMarca,oFolderGrade:nOption,@oMarkSegunda,@oMarkTerca,@oMarkQuarta,@oMarkQuinta,@oMarkSexta,@oMarkSabado,@oMarkDomingo) }, STR0213, STR0214 }   ) // Marcar
aAdd( aButtons,     { 'NOCHECKED' , { || AC060DALL(cMarca,oFolderGrade:nOption,@oMarkSegunda,@oMarkTerca,@oMarkQuarta,@oMarkQuinta,@oMarkSexta,@oMarkSabado,@oMarkDomingo) }, STR0215, STR0216 }   ) // Desmarcar

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada para adicionar botoes na enchoice.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock( "AC060But" )
	aButtons := aClone( ExecBlock( "AC060But",.F., .F., { aButtons, nOpc } ) )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Mostra os cursos que o usuario pode alterar ou matricular, montando a    ³
//³ Grade Curricular do curso selecionado pelo usuario.                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(nPosCurso)
	AC060GRADE(cMarca,nOpc)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o aCols e o aHeader das equivalencias especias caso a tabela      ³
//³ exista no dicionario de dados e o vetor de linhas da GetDados esteja vazio ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lExistJGX .and. len(aColsJGX) == 0
	ACCriaJGX( M->JA2_NUMRA, cCurso )
endif

If Empty(nPosCurso) .or. Empty(aDadosCurso)
	Return Nil
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³PE para acao customizada apos a escolha da alocacao do aluno³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if ExistBlock("AC060Alo")
	if !ExecBlock( "AC060Alo", .F., .F., { nOpc } )
		Return nil
	endif
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona botao de plano de pagamento quando o curso estiver configurado para tal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if TCCanOpen(RetSQLName("JIE")) .and. JAH->( FieldPos("JAH_TPPARC") ) > 0 .and. Posicione("JAH",1,xFilial("JAH")+cCurso,"JAH_TPPARC") == "2"
	aAdd( aButtons, { 'PROJETPMS'  , { || cForma := ACSetPlPag( M->JA2_NUMRA, cCurso, cPerLet, cHabilitacao, GetServ(), 1, nOpc) }, "Planos de pagamento", "Pl.Pagto" }   )
endif


If nMat == 0
	Return Nil
EndIf

Aadd(aCpoBrw,	{ "TRB_DESSIT",, STR0058 , "@!" } ) //"Situação"
Aadd(aCpoBrw,	{ "TRB_CODPRF",, STR0085 , "@!" } ) //"Professor"
Aadd(aCpoBrw,	{ "TRB_NOMPRF",, STR0086 , "@!" } ) //"Nome"
Aadd(aCpoBrw,	{ "TRB_CODPR2",, STR0085 , "@!" } ) //"Professor"
Aadd(aCpoBrw,	{ "TRB_NOMPR2",, STR0086 , "@!" } ) //"Nome"
Aadd(aCpoBrw,	{ "TRB_CODPR3",, STR0085 , "@!" } ) //"Professor"
Aadd(aCpoBrw,	{ "TRB_NOMPR3",, STR0086 , "@!" } ) //"Nome"
Aadd(aCpoBrw,	{ "TRB_CODPR4",, STR0085 , "@!" } ) //"Professor"
Aadd(aCpoBrw,	{ "TRB_NOMPR4",, STR0086 , "@!" } ) //"Nome"
Aadd(aCpoBrw,	{ "TRB_CODPR5",, STR0085 , "@!" } ) //"Professor"
Aadd(aCpoBrw,	{ "TRB_NOMPR5",, STR0086 , "@!" } ) //"Nome"
Aadd(aCpoBrw,	{ "TRB_CODPR6",, STR0085 , "@!" } ) //"Professor"
Aadd(aCpoBrw,	{ "TRB_NOMPR6",, STR0086 , "@!" } ) //"Nome"
Aadd(aCpoBrw,	{ "TRB_CODPR7",, STR0085 , "@!" } ) //"Professor"
Aadd(aCpoBrw,	{ "TRB_NOMPR7",, STR0086 , "@!" } ) //"Nome"
Aadd(aCpoBrw,	{ "TRB_CODPR8",, STR0085 , "@!" } ) //"Professor"
Aadd(aCpoBrw,	{ "TRB_NOMPR8",, STR0086 , "@!" } ) //"Nome"
Aadd(aCpoBrw,	{ "TRB_OUTCUR",, STR0053 , "@!" } ) //"Curso"
Aadd(aCpoBrw,	{ "TRB_DOUTC" ,, STR0046 , "@!" } ) //"Descrição"
Aadd(aCpoBrw,	{ "TRB_OUTPER",, STR0059 , "@!" } ) //"Período Letivo"
Aadd(aCpoBrw,	{ "TRB_OUTHAB",, STR0105 , "@!" } ) //"Habilitação"
Aadd(aCpoBrw,	{ "TRB_OUTTUR",, STR0055 , "@!" } ) //"Turma"

if JBL->(FieldPos("JBL_MODALI") ) > 0 
	Aadd(aCpoBrw,	{ "TRB_MODALI",, "Modalidade", "@!" } )
endif

If lSubTurma
	Aadd( aCpoBrw, { "TRB_SUBTUR",, "Sub Turma", "@!"    } )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula as dimensoes dos objetos.                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aObjects, { 100, 70,.T.,.T. } )
Aadd(aObjects, { 100,100,.T.,.T.,.T. } )

aInfo    := { aSize[1],aSize[2],aSize[3],aSize[4], 3, 3 }
aPosObj  := MsObjSize( aInfo, aObjects,.T. )
aPosGetD := { 5, 5, aPosObj[ 2, 4 ] - 18, aPosObj[ 2, 3 ] - 8 }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dialog principal da Grade Curricular.                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlgGrade TITLE STR0008+cCompl FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL  //"Alocação do Aluno"
@ 15,05 TO 117,392 LABEL "" OF oDlgGrade PIXEL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ RA e Nome do Aluno ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 025,008 SAY STR0023 SIZE  50,07 OF oDlgGrade PIXEL  			//"Aluno"
@ 023,050 MSGET M->JA2_NUMRA     SIZE  55,10 OF oDlgGrade PIXEL WHEN .F.
@ 023,105 MSGET M->JA2_NOME      SIZE 282,10 OF oDlgGrade PIXEL WHEN .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Codigo e Descricao do Curso. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 040,008 SAY STR0053 SIZE  50,07 OF oDlgGrade PIXEL  			//"Curso"
@ 038,050 MSGET cCurso           SIZE  55,10 OF oDlgGrade PIXEL WHEN .F.
@ 038,105 MSGET aDadosCurso[1]   SIZE 282,10 OF oDlgGrade PIXEL WHEN .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Periodo Letivo do Curso. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 055,008 SAY STR0059 SIZE  50,07 OF oDlgGrade PIXEL  	//"Período Letivo"
@ 053,050 MSGET cPerLet          SIZE  20,10 OF oDlgGrade PIXEL WHEN .F.
@ 053,070 MSGET aDadosCurso[2]   SIZE 100,10 OF oDlgGrade PIXEL WHEN .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Turma do Curso.                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 055,175 SAY STR0055 SIZE  20,07 OF oDlgGrade PIXEL  //"Turma"
@ 053,195 MSGET cTurma           SIZE  30,10 OF oDlgGrade PIXEL WHEN .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Turno do Curso.                                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 055,230 SAY STR0060 SIZE  20,07 OF oDlgGrade PIXEL  //"Turno"
@ 053,250 MSGET aDadosCurso[3]   SIZE  15,10 OF oDlgGrade PIXEL WHEN .F.
@ 053,267 MSGET aDadosCurso[4]   SIZE 120,10 OF oDlgGrade PIXEL WHEN .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Codigo e Descricao da Habilitacao. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 070,008 SAY STR0105          SIZE   50,07 OF oDlgGrade PIXEL  //"Habilitação"
@ 068,050 MSGET cHabilitacao   SIZE   30,10 OF oDlgGrade PIXEL WHEN .F.
@ 068,080 MSGET aDadosCurso[7] SIZE  307,10 OF oDlgGrade PIXEL WHEN .F.

//ÚÄÄÄÄÄÄÄÄÄÄ¿
//³ Unidade. ³
//ÀÄÄÄÄÄÄÄÄÄÄÙ
@ 085,008 SAY STR0061 SIZE  50,07 OF oDlgGrade PIXEL  //"Unidade"
@ 083,050 MSGET aDadosCurso[5]   SIZE  30,10 OF oDlgGrade PIXEL WHEN .F.
@ 083,080 MSGET aDadosCurso[6]   SIZE 307,10 OF oDlgGrade PIXEL WHEN .F.

//criado para atender o cliente IBTA - Projeto FS070815 - Alteração da forma de cobrança - Financeiro
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de entrada para adicionar campo especifico.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock( "A060GRADE" )
	U_A060GRADE(@cTitGrade, @cCpoGrade, @aCBoxGrade)

	@ 100,008 SAY cTitGrade SIZE  50,07 OF oDlgGrade PIXEL
	@ 098,050 COMBOBOX oGrade VAR cCpoGrade ITEMS aCBoxGrade SIZE  80,10 WHEN lAltera OF oDlgGrade PIXEL
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Forma pagto. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Parte do codigo foi comentado pois a tabela JF6 e do projeto de supletivos, o qual ainda nao foi 
//assinada pelo cliente UNIVERSO, sendo assim o campo abaixo nao sera exibido
/*iF !Empty(JBE->(FieldPos("JBE_FORPAG")))

	@ 100,008 SAY STR0144 SIZE  50,07 OF oDlgGrade PIXEL  //"Forma pagto"
	@ 098,050 MSGET oPagto VAR cPagto SIZE  30,10 OF oDlgGrade PIXEL Picture "@!" F3 "JF6002" VALID ExistCpo("JF6", JAH->JAH_CURSO + cVersao + cPagto ) 
Endif*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o Objeto Folder.                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oFolderGrade := TFolder():New( aPosObj[2,1],aPosObj[2,2],aTitles,aPages,oDlgGrade,,,,.T.,.T.,aPosObj[2,3],aPosObj[2,4])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Consistencia a cada mudanca de pasta do Objeto Folder                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oFolderGrade:bSetOption := { |nAtu| AC060MDDIA(nAtu, oFolderGrade:nOption, @oDlgGrade, @oFolderGrade, aDiaSemana, @oMarkSegunda, @oMarkTerca, @oMarkQuarta, @oMarkQuinta, @oMarkSexta, @oMarkSabado, @oMarkDomingo)}

For nA := 1 To Len(oFolderGrade:aDialogs)
	oFolderGrade:aDialogs[nA]:oFont := oDlgGrade:oFont
Next nA

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MarkBrowse com a grade curricular do aluno na Segunda-feira.             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMarkSegunda := MsSelect():New("TRB","TRB_OK","TRB_SITUAC $ '789'",aCpoBrw,,cMarca,{ aPosGetD[1], aPosGetD[2], aPosGetD[3], aPosGetD[4] },"( '" + cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[1] + "')","( '" + cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[1] + "')",oFolderGrade:aDialogs[1],,aCores)

oMarkSegunda:oBrowse:Default()
oMarkSegunda:oBrowse:Refresh()
oMarkSegunda:bAval               := { || AC060MARCA(cMarca,@oMarkSegunda) }
oMarkSegunda:oBrowse:lhasMark    := .T.
oMarkSegunda:oBrowse:lCanAllmark := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MarkBrowse com a grade curricular do aluno na Terca-feira.               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMarkTerca :=   MsSelect():New("TRB","TRB_OK","TRB_SITUAC $ '789'",aCpoBrw,,cMarca,{ aPosGetD[1], aPosGetD[2], aPosGetD[3], aPosGetD[4] },"( '" + cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[2] + "')","( '" + cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[2] + "')",oFolderGrade:aDialogs[2],,aCores)

oMarkTerca:oBrowse:Refresh()
oMarkTerca:bAval               := { || AC060MARCA(cMarca,@oMarkTerca) }
oMarkTerca:oBrowse:lhasMark    := .T.
oMarkTerca:oBrowse:lCanAllmark := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MarkBrowse com a grade curricular do aluno na Quarta-feira.              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMarkQuarta := MsSelect():New("TRB","TRB_OK","TRB_SITUAC $ '789'",aCpoBrw,,cMarca,{ aPosGetD[1], aPosGetD[2], aPosGetD[3], aPosGetD[4] },"( '" + cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[3] + "')","( '" + cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[3] + "')",oFolderGrade:aDialogs[3],,aCores)

oMarkQuarta:oBrowse:Refresh()
oMarkQuarta:bAval               := { || AC060MARCA(cMarca,@oMarkQuarta) }
oMarkQuarta:oBrowse:lhasMark    := .T.
oMarkQuarta:oBrowse:lCanAllmark := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MarkBrowse com a grade curricular do aluno na Quinta-feira.              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMarkQuinta := MsSelect():New("TRB","TRB_OK","TRB_SITUAC $ '789'",aCpoBrw,,cMarca,{ aPosGetD[1], aPosGetD[2], aPosGetD[3], aPosGetD[4] },"( '" + cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[4] + "')","( '" + cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[4] + "')",oFolderGrade:aDialogs[4],,aCores)

oMarkQuinta:oBrowse:Refresh()
oMarkQuinta:bAval               := { || AC060MARCA(cMarca,@oMarkQuinta) }
oMarkQuinta:oBrowse:lhasMark    := .T.
oMarkQuinta:oBrowse:lCanAllmark := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MarkBrowse com a grade curricular do aluno na Sexta-feira.               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMarkSexta := MsSelect():New("TRB","TRB_OK","TRB_SITUAC $ '789'",aCpoBrw,,cMarca,{ aPosGetD[1], aPosGetD[2], aPosGetD[3], aPosGetD[4] },"( '" + cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[5] + "')","( '" + cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[5] + "')",oFolderGrade:aDialogs[5],,aCores)

oMarkSexta:oBrowse:Refresh()
oMarkSexta:bAval               := { || AC060MARCA(cMarca,@oMarkSexta) }
oMarkSexta:oBrowse:lhasMark    := .T.
oMarkSexta:oBrowse:lCanAllmark := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MarkBrowse com a grade curricular do aluno no Sabado.                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMarkSabado := MsSelect():New("TRB","TRB_OK","TRB_SITUAC $ '789'",aCpoBrw,,cMarca,{ aPosGetD[1], aPosGetD[2], aPosGetD[3], aPosGetD[4] },"( '" + cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[6] + "')","( '" + cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[6] + "')",oFolderGrade:aDialogs[6],,aCores)

oMarkSabado:oBrowse:Refresh()
oMarkSabado:bAval               := { || AC060MARCA(cMarca,@oMarkSabado) }
oMarkSabado:oBrowse:lhasMark    := .T.
oMarkSabado:oBrowse:lCanAllmark := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MarkBrowse com a grade curricular do aluno no Domingo.                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMarkDomingo := MsSelect():New("TRB","TRB_OK","TRB_SITUAC $ '789'",aCpoBrw,,cMarca,{ aPosGetD[1], aPosGetD[2], aPosGetD[3], aPosGetD[4] },"( '" + cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[7] + "')","( '" + cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[7] + "')",oFolderGrade:aDialogs[7],,aCores)

oMarkDomingo:oBrowse:Refresh()
oMarkDomingo:bAval               := { || AC060MARCA(cMarca,@oMarkDomingo) }
oMarkDomingo:oBrowse:lhasMark    := .T.
oMarkDomingo:oBrowse:lCanAllmark := .F.

ACTIVATE MSDIALOG oDlgGrade ON INIT EnchoiceBar(oDlgGrade, { || If( AC060VldGR(cMarca,nOpc) .and. (!lAc060Gra .or. U_AC060Gra(cCurso, cPerLet, cHabilitacao, cTurma, cCpoGrade)), oDlgGrade:End(), nOpca := 0) }, { || oDlgGrade:End() },,aButtons)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060VldGR     ³ Autor ³Rafael Rodrigues ³ Data ³ 06/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida as alteracoes na grade do aluno, para garantir que  ³±±
±±³          ³ nenhuma disciplina obrigatoria ficou desmarcada.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC060VldGR(ExpC1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Marca da MsSelect                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ AC060VERGR                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC060VldGR( cMarca, nOpc )
Local lRet		:= .T.
Local aOk		:= {}
Local aErro		:= {}
Local aArea		:= TRB->( GetArea() )
Local i			:= 0
Local aCoReq    := {}
Local aCoReqOk  := {}

If nOpc <> 5 .and. nOpc <> 2

JAS->( dbSetOrder(2) )
TRB->( dbSetOrder(1) ) //-- TRB->( dbSetOrder(2) ) 
TRB->( dbGoTop() )   


while TRB->( !eof() )

	// Verifica os corequisitos das disciplinas.
	if aScan( aCoReqOk, TRB->TRB_DISCIP ) == 0
		//ACCoReq( TRB->TRB_DISCIP )
		aCoReq := ACCoReq( TRB->TRB_DISCIP )

		nRecTR1 := TRB->( Recno() )
		for i := 1 to len( aCoReq )
			if  TRB->( !dbSeek( cMarca + aCoReq[i] ) )
				TRB->( dbGoTo( nRecTR1 ) )
				Aviso( STR0064, STR0135 + Alltrim(aCoReq[i]) + STR0136 + Alltrim(TRB->TRB_DISCIP)+ STR0137, {"Ok"} )
				lRet := .F.   
			endif
		next i
		TRB->( dbGoTo( nRecTR1 ) )
		
		aAdd( aCoReqOk, TRB->TRB_DISCIP )	// Adiciona Co-Requisitos
	endif
	
	if TRB->TRB_SITDIS <> '010' .or. aScan( aOk, TRB->TRB_DISCIP ) > 0
		TRB->( dbSkip() )
		loop
	endif
	
	if Empty( TRB->TRB_OUTCUR )
		JAS->( dbSeek( xFilial("JAS")+TRB->( TRB_CODCUR+TRB_PERLET+TRB->TRB_HABILI+TRB_DISCIP ) ) )
		
		if JAS->JAS_TIPO == "1"
			if TRB->TRB_OK <> cMarca
				if aScan( aErro, TRB->TRB_DISCIP ) == 0
					aAdd( aErro, TRB->TRB_DISCIP )
				endif
			else
				i := aScan( aErro, TRB->TRB_DISCIP )
				if i > 0
					aDel( aErro, i )
					aSize( aErro, len( aErro ) - 1 )
				endif
				aAdd( aOk, TRB->TRB_DISCIP )
			endif
		else
			aAdd( aOk, TRB->TRB_DISCIP )
		endif
	endif
	
	TRB->( dbSkip() )
end

lRet := Empty( aErro )  

if !lRet
	Aviso(STR0064,STR0094,{'Ok'})	//"Problema"###'Existem disciplinas obrigatórias sem nenhuma aula selecionada na grade.'
endif
TRB->( RestArea( aArea ) )

Endif

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060GRADE     ³ Autor ³ Marcos Cesar    ³ Data ³ 13/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria o Arquivo de Trabalho com a grade do periodo letivo   ³±±
±±³          ³ atual do aluno.                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC060GRADE(ExpC1,ExpN2,ExpA1)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Marca da MsSelect                                  ³±±
±±³          ³ ExpN2 = Opcao escolhida pelo usuario.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±|ÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ|±±
±±|Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         |±±
±±|ÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ|±±
±±|Fernando A³11/07/07³8.11  ³Retirado o tratamento do sequencial ciclico |±±
±±|          ³        ³      ³antes da verificação de apontamento de notas|±±
±±|          ³        ³      ³e faltas para o estorno da matricula.       |±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function AC060GRADE(cMarca,nOpc)
Local aArea
Local oDlgOpcao
Local lEstOK     	:= .T.
Local nOpca      	:= 0
Local aButtons		:= {	{ 'BRANCO' , { || AC060LEGEN(3) }, STR0007 } } //"Legenda"
local lGradeJC7		:= .F.
Local lDispensado	:= .F.
Local aDiscOut		:= {}
Local cQuery
Local lAchou		:= .F. //Flag para procurar apenas em um indice da tabela JDY
Local lMat          := .F. //indica se pode realizar a matricula
Local cMens			:= ""
Local cAcclmat      := Iif(lExistJE1, GetMV("MV_ACCLMAT"), "2")
Local aAlteraJE1    := { "JE1_MOTIVO" }
Local cMatricFora   := "6"
Local cChavTRB      := ""
Local aSitAux     := {}
Local nTmanho1
Local lMatFora      := .F.
Local cOutCur
Local cOutPer
Local cOutHab
Local cOutTur
Local nPos, i		:= 0
Local aDisTRB		:= {}
Local lAchouJC7	:= .F.
Local aDiscRp :={}
Local ncont  
Local cModo 
Local cTipGrd := ""
Local nTot		:= 0  
Local lSeekJC7	:= .F.


Private aTela[0][0]
Private aGets[0]
Private cCursoPdr	:= Space(TamSx3("JAF_COD")[1])    // Para utilizar numa funcao chamada no SXB
Private cCurPdrAnt	:= Space(TamSx3("JAF_COD")[1])    // Guarda o curso padrao selecionado anteriormente na tela de alocao
Private cCursoDesc  := Space(TamSx3("JAF_DESC")[1])   // Para utilizar numa funcao chamada no SXB
Private oListOpcao
Private cCpoVar        
Private oInd
Private cCpoInd			:= ""	
Private aCBoxOpc		:= {} // array com as opções do combo


aListCur    := {}                             // Array com Cursos Vigentes Listados no caso de Filtro pela rotina Alocação Alunos

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o array com os cursos nos quais o aluno pode ser matriculado ou al- ³
//³ terar a Grade Curricular.                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(aCursos)
	
	// Alimenta array de cursos para matricula
	AC060GRCUR(M->JA2_NUMRA,lMatricula,nOpc)
	
	// Alimenta array de cursos para outras grades
	AC060GROUT(M->JA2_NUMRA,lMatricula,nOpc)
	
	aCursos := ASort( aCursos,,, {|x,y| x[14]+x[20]+Str(x[19]) > y[14]+y[20]+Str(y[19]) } )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa o array, caso esteja vazio.                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If Empty(aListOutGrd)
		
		Aadd(aListOutGrd, {	Space(TamSX3("JBK_CODCUR")[1]) 	,;  // Codigo do Curso
							Space(TamSX3("JAH_DESC")[1])  	,;  // Descricao do Curso
							Space(TamSX3("JBK_PERLET")[1]) 	,;  // Codigo do Periodo Letivo
							Space(TamSX3("JAH_TURNO")[1])  	,;  // Codigo do Turno
							Space(TamSX3("JAH_DTURNO")[1]) 	,;  // Descricao do Turno
							Space(TamSX3("JBK_TURMA")[1])  	,;  // Turma
							Space(TamSX3("JAH_UNIDAD")[1]) 	,;  // Codigo da Unidade
							Space(TamSX3("JAH_DUNID")[1])	,;  // Descricao da Unidade
							Space(TamSX3("JBK_HABILI")[1]) 	,;  // Codigo da Habilitacao
							Space(TamSX3("JDK_DESC")[1])})  	// Descricao da Habilitacao
		if lOutGrd
			aRet	:= ExecBlock("OUTGRD060", .F., .F., { 1, aListOutGrd } )  // Inicializa o array, caso esteja vazio.
			aListOutGrd := aRet	
		endif
	EndIf
	
EndIf

If Empty(aCursos)
	
	If lMatricula
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Nao existem cursos disponiveis para matricula.                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Help(" ", 1, "ACAA060_15")
	Else
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ O aluno nao esta matriculado. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Aviso( STR0118, STR0190, {"Ok"} )	//"Atenção"###"Este aluno não está matriculado."
	EndIf
	
	Return Nil
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dialog principal das opcoes de Grades Curriculares.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(nPosCurso) .And. !Empty(aCursos)
	if lMatricula .or. lAltera
		nTmanho1 := 300
		nTmanho2 := 30
	else
		nTmanho1 := 250
		nTmanho2 := 15
	endif
	
	DEFINE MSDIALOG oDlgOpcao TITLE STR0031 FROM 00,00 TO nTmanho1,700 PIXEL  //"Cursos Disponíveis"
	
	if lMatricula .or. lAltera
		@ 15,007 SAY STR0147 SIZE 38,8 OF oDlgOpcao   PIXEL
		@ 15,043 MSGET cCursoPdr SIZE 41,7 OF oDlgOpcao PIXEL F3 "JAF" VALID {||if(cCursoPdr<>cCurPdrAnt,AC060FilCr(@aListCur,cCursoPdr,M->JA2_NUMRA,lMatricula,nOpc),.T.),cCurPdrAnt := cCursoPdr}
		
		@ 15,090 SAY STR0148 SIZE 38,8 OF oDlgOpcao  PIXEL
		@ 15,125 MSGET if(!Empty(cCursoPdr),Posicione("JAF",1,xFilial("JAF")+cCursoPdr,"JAF_DESC"),Space(TamSX3("JAF_DESC")[1])) SIZE 100,7 OF oDlgOpcao PIXEL WHEN .F.

		

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Definição da ComboBox usada para ordenar os cursos ³
		//³disponiveis                                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


		aADD(aCBoxOpc,STR0238) // Item da ComboBox
		aADD(aCBoxOpc,STR0239)//Item da ComboBox
		
		@ 15,235 SAY STR0240 SIZE 38,8 OF oDlgOpcao  PIXEL		
		@ 15, 255 combobox oInd var cCpoInd items aCBoxOpc size 70,08 of oDlgOpcao pixel ON CHANGE ACAINDCUR()


	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta a ListBox com as opcoes de curso.                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ nTmanho2,05 LISTBOX oListOpcao Fields HEADER "",STR0062,"Periodo",STR0053,STR0046,STR0059,STR0105,STR0046,STR0060,STR0046,STR0055,STR0061,STR0046 SIZE 340,100 OF oDlgOpcao PIXEL	//"Ano Letivo"###"Periodo"###"Curso"###"Descrição"###"Período Letivo"###"Habilitação"###"Descrição"###"Turno"###"Descrição"###"Turma"###"Ano"###"Unidade"###"Descrição"
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Na visualização da grade do aluno ordenar os cursos ativos em ordem decrecente de recno³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lVisual .Or. lAltera
		aCursos := aSort( aCursos,,, { |x,y| x[14]+x[20]+Str(x[19]) > y[14]+y[20]+Str(y[19]) } )
	EndIf
	
	if !Len(aListCur) > 0               // Array com filtro por curso padrão
	oListOpcao:SetArray(aCursos)
	oListOpcao:bLine := { || {	aCursos[oListOpcao:nAt,01],;	// Status
								aCursos[oListOpcao:nAt,14],;	// Ano Letivo
								aCursos[oListOpcao:nAt,20],;	// Periodo do ano
								aCursos[oListOpcao:nAt,02],; 	// Codigo do Curso
								aCursos[oListOpcao:nAt,03],; 	// Descricao
								aCursos[oListOpcao:nAt,04],; 	// Periodo Letivo
								aCursos[oListOpcao:nAt,17],; 	// Habilitacao
								aCursos[oListOpcao:nAt,18],; 	// Descricao
								aCursos[oListOpcao:nAt,05],; 	// Turno
								aCursos[oListOpcao:nAt,06],; 	// Descricao
								aCursos[oListOpcao:nAt,07],; 	// Turma
								aCursos[oListOpcao:nAt,10],;	// Codigo da Unidade
								aCursos[oListOpcao:nAt,11] }}   // Descricao da Unidade
	endif
	
	ACTIVATE MSDIALOG oDlgOpcao ON INIT EnchoiceBar(oDlgOpcao, { || nOpca := 1, nPosCurso := oListOpcao:nAt, If(AC060VLJB5(nOpc), oDlgOpcao:End(), nOpca := 0) }, { || nPosCurso := 0, oDlgOpcao:End() },,aButtons) CENTER
	
	If nOpca == 1
		
		if !Len(aCursos) > 0
			aCursos := aClone(aListCur)
		endif
		
		cCurso			:= aCursos[nPosCurso][2]
		cPerLet			:= aCursos[nPosCurso][4]
		cHabilitacao	:= aCursos[nPosCurso][17]
		cTurma			:= aCursos[nPosCurso][7]
		cJBETipo		:= aCursos[nPosCurso][15]
		cSequence		:= aCursos[nPosCurso][21]
		lSoDP			:= aCursos[nPosCurso][14]+aCursos[nPosCurso][20] <> Posicione("JAR",1,xFilial("JAR")+cCurso+cPerLet+cHabilitacao,"JAR_ANOLET")+JAR->JAR_PERIOD
		
		If lMatricula

			JBO->( dbSetOrder(1) )
			JBO->( dbSeek( xFilial("JBO")+cCurso+cPerLet+cHabilitacao+cTurma ) )
			
			cCurAloc	:= if( lOutCur .and. !Empty( JBO->JBO_OUTCUR ), JBO->JBO_OUTCUR, cCurso )
			cPerAloc	:= if( lOutCur .and. !Empty( JBO->JBO_OUTCUR ), JBO->JBO_OUTPER, cPerLet )
			cHabAloc	:= if( lOutCur .and. !Empty( JBO->JBO_OUTCUR ), JBO->JBO_OUTHAB, cHabilitacao )
			cTurAloc	:= if( lOutCur .and. !Empty( JBO->JBO_OUTCUR ), JBO->JBO_OUTTUR, cTurma )
			cOutCur		:= if( cCurAloc+cPerAloc+cHabAloc+cTurAloc == cCurso+cPerLet+cHabilitacao+cTurma, Space(TamSX3("JC7_OUTCUR")[1]), cCurAloc )
			cOutPer		:= if( cCurAloc+cPerAloc+cHabAloc+cTurAloc == cCurso+cPerLet+cHabilitacao+cTurma, Space(TamSX3("JC7_OUTPER")[1]), cPerAloc )
			cOutHab		:= if( cCurAloc+cPerAloc+cHabAloc+cTurAloc == cCurso+cPerLet+cHabilitacao+cTurma, Space(TamSX3("JC7_OUTHAB")[1]), cHabAloc )
			cOutTur		:= if( cCurAloc+cPerAloc+cHabAloc+cTurAloc == cCurso+cPerLet+cHabilitacao+cTurma, Space(TamSX3("JC7_OUTTUR")[1]), cTurAloc )
			
			/*
			25/Jan/2006 - Rafael: Esta validacao foi removida pois, com as opcoes de varias datas
			de prova no processo seletivo, e a possibilidade de um mesmo curso vigente estar associado
			a varios processos seletivos, ela deixa de ser funcional.
			
			JA7->(dbSetOrder(2))		// Codigo do Curso
			JAI->(dbSetOrder(1))		// P.S. + Fase
			If JA7->(DbSeek(xFilial("JA7") + cCurso )) .and. JAI->(DbSeek(xFilial("JAI") + JA7->JA7_CODIGO ))
				
				If JAI->JAI_DTNOR > dDataBase
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ A data do sistema a ser considerada como data de matricula e inferior a data³
					//³ do processo seletivo referente a este curso. Matricula nao podera ser reali-³
					//³ zada.                                                                       ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					Help(" ", 1, "ACAA060_21")
					nPosCurso := 0
					Return NIL
					
				EndIf
			EndIf
			*/
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se o Periodo Letivo utiliza Calendario de Matricula.               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JAR->(dbSetOrder(1))//Filial+codcur+perlet+habili
			JAR->(dbSeek(xFilial("JAR")+cCurso+cPerlet+cHabilitacao))

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Rafael:                                                                        ³
			//³So faz as verificacoes quando todos os campos e tabelas novas existirem na base³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If JAR->( FieldPos("JAR_CALMAT") ) > 0 .and. JBV->( FieldPos( "JBV_TIPOAT" ) ) > 0 .and. lExistJDY .and. lExistJDW .and. JAR->( !eof() ) .and. JAR->JAR_CALMAT == '1'  //Utiliza calendario de matriculas
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se existe no Calendario algum item de Matricula Fora do Prazo.     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cQuery := "select "
				cQuery += "JBV_COD, JBV_ITEM, JBV_TIPOAT, JBV_DTINI, JBV_DTFIM, JDW_TIPREQ, JDW_PAGO, JDW_TIPO "
				cQuery += "from "
				cQuery += RetSQLName("JBV")+" JBV, "
				cQuery += RetSQLName("JDW")+" JDW "
				cQuery += " where JBV_FILIAL = '"+xFilial("JBV")+"' "
				cQuery += "   and JDW_FILIAL = '"+xFilial("JDW")+"' "
				cQuery += "   and JBV_COD = '" + JAR->JAR_CALACA + "' "
				cQuery += "   and JBV_TIPOAT = '" + cMatricFora + "' "
				cQuery += "   and JDW_COD = JBV_COD "
				cQuery += "   and JDW_ITEM = JBV_ITEM "
				cQuery += "   and JBV.D_E_L_E_T_ <> '*' "
				cQuery += "   and JDW.D_E_L_E_T_ <> '*' "
				
				cQuery := ChangeQuery( cQuery )
				dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "JBV060", .F., .F. )

				TCSetField("JBV060", "JBV_DTINI", "D")
				TCSetField("JBV060", "JBV_DTFIM", "D")

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica o Curso Padrao ao qual o Curso Vigente esta relacionado.           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				JAH->(dbSetOrder(1))
				JAH->(dbSeek(xFilial("JAH")+cCurso))
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Pesquisa o Calendario Academico.                                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				JBV->(dbSetOrder(1))//Filial+codcalen+item
				JBV->(dbSeek(xFilial("JBV")+JAR->JAR_CALACA))

				While !lMat .AND. JBV->(!EOF()) .AND. xFilial("JBV")+JAR->JAR_CALACA == JBV->JBV_FILIAL+JBV->JBV_COD
					If JBV->JBV_TIPOAT == "2" .OR. JBV->JBV_TIPOAT == "6" //Matricula
						JDY->(dbSetOrder(2))//Filial+curpad+turno+perlet

						If !lMat .AND. !lAchou .AND. JDY->(DbSeek(xFilial("JDY")+JAH->JAH_CURSO+JAH->JAH_TURNO+JAR->JAR_PERLET))
							lAchou := .T.

							If dDataBase < JBV->JBV_DTINI // Dt inicial de matricula menor que data atual
								cMens := STR0155 //"Matrícula não pode ser realizada, pois a data esta  fora do calendário de matrículas."
								lMat  := .F.
							ElseIF dDataBase <= JBV->JBV_DTFIM //Data base maior que data final do item
								aArea := JBV->(GetArea()) //Guardar posicao da tabela para poder navegar nela.
								JDW->(dbSetOrder(1)) //Filial+Cod+Item

								If JDW->(DbSeek(xFilial("JDW")+JAR->JAR_CALACA+JBV->JBV_ITEM)) //Localiza se existe algum requerimento
									JBH->(dbSetOrder(7)) // Filial+CODIDE+TIPSOL+TIPO
									cChave := xFilial("JBH") + PadR(JA2->JA2_NUMRA, TamSX3("JBH_CODIDE")[1]) + "2" + JDW->JDW_TIPREQ  //2 = Aluno - Procura se o aluno solicito o requerimento
									JBH->(DbSeek(cChave))
									IF JBH->(EOF())   //Aluno nao solicitou o requerimento, matricula nao e permitida
										lMat := .F.
										cMens := STR0156 //"Aluno não solicitou requerimento para a matricula"
									Else
										While !JBH->(EOF()) .AND. JBH->(JBH_FILIAL+JBH_CODIDE+JBH_TIPSOL+JBH_TIPO) == cChave //checa todos os requerimento referentes aquele item.
											If JDW->JDW_PAGO == "2" .AND. JBH->JBH_STATUS == "1" //Nao e requerimento pago e situcao nao e cancelada ou indeferido
												lMat   := .T.
											ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "1" .AND. JBH->JBH_STDOCU <> "4" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, somente 1 requerimento para todas as solicitacoes, nao utilizado ainda e nao esta cancelado ou indeferido
												lMat     := .T.
												lAltJBH  := .T.
											ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "2" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, pode ser usado varias vezes e situacao nao e cancelada ou indeferido.
												lMat    := .T.
												lAltJBH := .T.
											Else
												lMat    := .F.
												lAltJBH := .F.
												cMens   := STR0157 //"O aluno solicitou um requerimento, mas o mesmo esta com pagamento pendente ou já foi utilizado."
											Endif              
											iF lAltJBH
												Aadd(aDadosJBH, JBH->JBH_NUM)
											Endif
											JBH->(dbSkip())
										End
								   Endif
								Else
									lMat := .T.
									lMatFora := .F.
								Endif
									
								RestArea(aArea)
							Else
								cMens := STR0158 //"Prazo para matrícula já ultrapassado."
							Endif
						Endif
							
						JDY->(dbSetOrder(3))//Filial+codcalen+item

						If !lMat .AND. !lAchou .AND. JDY->(DbSeek(xFilial("JDY")+JAH->JAH_CURSO+JAR->JAR_PERLET))
							lAchou := .T.

							If dDataBase < JBV->JBV_DTINI // Dt inicial de matricula menor que data atual
								cMens := STR0155 //"Matrícula não pode ser realizada, pois a data está fora do calendário de matrículas."
								lMat  := .F.
							ElseIF dDataBase <= JBV->JBV_DTFIM //Data base maior que data final do item
								aArea := JBV->(GetArea()) //Guardar posicao da tabela para poder navegar nela.
								JDW->(dbSetOrder(1)) //Filial+Cod+Item

								If JDW->(DbSeek(xFilial("JDW")+JAR->JAR_CALACA+JBV->JBV_ITEM)) //Localiza se existe algum requerimento
									JBH->(dbSetOrder(7)) // Filial+CODIDE+TIPSOL+TIPO
									cChave := xFilial("JBH") + PadR(JA2->JA2_NUMRA, TamSX3("JBH_CODIDE")[1]) + "2" + JDW->JDW_TIPREQ  //2 = Aluno - Procura se o aluno solicito o requerimento
									JBH->(DbSeek(cChave))
									IF JBH->(EOF())   //Aluno nao solicitou o requerimento, matricula nao e permitida
										lMat := .F.
										cMens := STR0156 //"Aluno não solicitou requerimento para a matricula"
									Else
										While !JBH->(EOF()) .AND. JBH->(JBH_FILIAL+JBH_CODIDE+JBH_TIPSOL+JBH_TIPO) == cChave //checa todos os requerimento referentes aquele item.
											If JDW->JDW_PAGO == "2" .AND. JBH->JBH_STATUS == "1" //Nao e requerimento pago e situcao nao e cancelada ou indeferido
												lMat   := .T.
											ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "1" .AND. JBH->JBH_STDOCU <> "4" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, somente 1 requerimento para todas as solicitacoes, nao utilizado ainda e nao esta cancelado ou indeferido
												lMat     := .T.
												lAltJBH  := .T.
											ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "2" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, pode ser usado varias vezes e situacao nao e cancelada ou indeferido.
												lMat    := .T.
												lAltJBH := .T.
											Else
												lMat    := .F.
												lAltJBH := .F.												
												cMens   := STR0157 //"O aluno solicitou um requerimento, mas o mesmo esta com pagamento pendente ou já foi utilizado."
											Endif
											iF lAltJBH
												Aadd(aDadosJBH, JBH->JBH_NUM)
											Endif
											JBH->(dbSkip())
										End
									EndIf
								Else
									lMat := .T.
								Endif

								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Verifica se existe algum item de Matrícula Fora do Prazo.³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								JBV060->(dbGoTop())

								While JBV060->(!Eof()) .And. !lMat
									If dDataBase >= JBV060->JBV_DTINI									
										JBH->(dbSetOrder(7)) // Filial+CODIDE+TIPSOL+TIPO
										cChave := xFilial("JBH") + PadR(JA2->JA2_NUMRA, TamSX3("JBH_CODIDE")[1]) + "2" + JBV060->JDW_TIPREQ  //2 = Aluno - Procura se o aluno solicito o requerimento
										JBH->(DbSeek(cChave))

										If JBH->(EOF())   //Aluno nao solicitou o requerimento, matricula nao e permitida
											lMat := .F.
											cMens := STR0156 //"Aluno não solicitou requerimento para a matricula"
										Else
											While !JBH->(EOF()) .AND. JBH->(JBH_FILIAL+JBH_CODIDE+JBH_TIPSOL+JBH_TIPO) == cChave //checa todos os requerimento referentes aquele item.
												If JBV060->JDW_PAGO == "2" .AND. JBH->JBH_STATUS == "1" //Nao e requerimento pago e situcao nao e cancelada ou indeferido
													lMat   := .T.
												ElseIf JBV060->JDW_PAGO == "1" .AND. JBV060->JDW_TIPO == "1" .AND. JBH->JBH_STDOCU <> "4" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, somente 1 requerimento para todas as solicitacoes, nao utilizado ainda e nao esta cancelado ou indeferido
													lMat     := .T.
													lAltJBH  := .T.
												ElseIf JBV060->JDW_PAGO == "1" .AND. JBV060->JDW_TIPO == "2" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, pode ser usado varias vezes e situacao nao e cancelada ou indeferido.
													lMat    := .T.
													lAltJBH := .T.
												Else
													lMat    := .F.
													lAltJBH := .F.												
													cMens   := STR0157//"O aluno solicitou um requerimento, mas o mesmo esta com pagamento pendente ou já foi utilizado."
												Endif
												iF lAltJBH
													Aadd(aDadosJBH, JBH->JBH_NUM)
												Endif
												JBH->(dbSkip())
											EndDo
										EndIf
									EndIf

									JBV060->(dbSkip())
								EndDo

								RestArea(aArea)
							Else
								cMens := STR0158 //"Prazo para matrícula já ultrapassado."
							Endif
						Endif

						JDY->(dbSetOrder(2))//Filial+codcalen+item

						If  !lMat .AND. !lAchou .AND. JDY->(DbSeek(xFilial("JDY")+JAH->JAH_CURSO+JAH->JAH_TURNO))
							lAchou := .T.

							If dDataBase < JBV->JBV_DTINI // Dt inicial de matricula menor que data atual
								cMens := STR0155 //"Matrícula não pode ser realizada, pois a data está fora do calendário de matrículas."
								lMat  := .F.
							ElseIF dDataBase <= JBV->JBV_DTFIM //Data base maior que data final do item
								aArea := JBV->(GetArea()) //Guardar posicao da tabela para poder navegar nela.
								JDW->(dbSetOrder(1)) //Filial+Cod+Item

								If JDW->(DbSeek(xFilial("JDW")+JAR->JAR_CALACA+JBV->JBV_ITEM)) //Localiza se existe algum requerimento
									JBH->(dbSetOrder(7)) // Filial+CODIDE+TIPSOL+TIPO
									cChave := xFilial("JBH") + PadR(JA2->JA2_NUMRA, TamSX3("JBH_CODIDE")[1]) + "2" + JDW->JDW_TIPREQ  //2 = Aluno - Procura se o aluno solicito o requerimento
									JBH->(DbSeek(cChave))
									IF JBH->(EOF())   //Aluno nao solicitou o requerimento, matricula nao e permitida
										lMat := .F.
										cMens := STR0156 //"Aluno não solicitou requerimento para a matricula"
									Else
										While !JBH->(EOF()) .AND. JBH->(JBH_FILIAL+JBH_CODIDE+JBH_TIPSOL+JBH_TIPO) == cChave //checa todos os requerimento referentes aquele item.
											If JDW->JDW_PAGO == "2" .AND. JBH->JBH_STATUS == "1" //Nao e requerimento pago e situcao nao e cancelada ou indeferido
												lMat   := .T.
											ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "1" .AND. JBH->JBH_STDOCU <> "4" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, somente 1 requerimento para todas as solicitacoes, nao utilizado ainda e nao esta cancelado ou indeferido
												lMat     := .T.
												lAltJBH  := .T.
											ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "2" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, pode ser usado varias vezes e situacao nao e cancelada ou indeferido.
												lMat    := .T.
												lAltJBH := .T.
											Else
												lMat    := .F.
												lAltJBH := .F.												
												cMens   := STR0157 //"O aluno solicitou um requerimento, mas o mesmo esta com pagamento pendente ou já foi utilizado."
											Endif
											iF lAltJBH
												Aadd(aDadosJBH, JBH->JBH_NUM)
											Endif
											JBH->(dbSkip())
										End
								   Endif
								Else //Item nao exige nenhum requerimento
									lMat := .T.
									lMatFora := .F.
								Endif

								RestArea(aArea)
							Else
								cMens := STR0158 //"Prazo para matrícula já ultrapassado."
							Endif
						Endif
					Endif
					lAchou := .F.
					If lMat .AND. JBV->JBV_TIPOAT == "6"//Matricula fora do prazo
						lMatFora := .T.
						lMat := .F.
					Endif
					JBV->(dbSkip())
				ENDDO

				If !lMat .AND. Empty(cMens) .And. !lMatFora
					lMat := .T.
				Endif

				If Empty(cMens) .And. !lMat
					cMens := STR0159 //"Matrícula não pode ser realizada, pois não foram encontrados itens de matrícula e/ou matrícula fora do prazo no Calendário Acadêmico."
				EndIf

				JBV060->( dbCloseArea() )
			Else
				lMat := .T.
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Ponto de entrada para validacao especifica.                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ExistBlock("AC060Mat") .and. ExecBlock("AC060Mat",.F.,.F.,{ cCurso, cPerLet, cHabilitacao, cTurma, M->JA2_NUMRA })
				nPosCurso := 0
				Return
			EndIf
		Else
			if !ACGetJBE( JA2->JA2_NUMRA, cCurso, cPerLet, cHabilitacao, cTurma, {"1","2","5"} , {"1","2"},cSequence )
				ACGetJBE( JA2->JA2_NUMRA, cCurso, cPerLet, cHabilitacao, cTurma, NIL,NIL,cSequence )
			endif
			If JBE->JBE_TIPO == "2"   .And. JBE->JBE_ATIVO == "1" .and. lSoDP
			    JC7->(DbSetOrder(1))
				lSeekJC7 := JC7->( dbSeek( xFilial("JC7")+M->JA2_NUMRA+cCurso+cPerlet+cHabilitacao+cTurma ) )			    
				cCurAloc := if( lSeekjC7, JC7->JC7_OUTCUR, cCurso )
				cPerAloc := if( lSeekjC7, JC7->JC7_OUTPER, cPerLet )
				cHabAloc := if( lSeekjC7, JC7->JC7_OUTHAB, cHabilitacao )
				cTurAloc := if( lSeekjC7, JC7->JC7_OUTTUR, cTurma )
			Else
				cCurAloc := if( lOutCur .and. !Empty( JBE->JBE_OUTCUR ), JBE->JBE_OUTCUR, cCurso )
				cPerAloc := if( lOutCur .and. !Empty( JBE->JBE_OUTCUR ), JBE->JBE_OUTPER, cPerLet )
				cHabAloc := if( lOutCur .and. !Empty( JBE->JBE_OUTCUR ), JBE->JBE_OUTHAB, cHabilitacao )
				cTurAloc := if( lOutCur .and. !Empty( JBE->JBE_OUTCUR ), JBE->JBE_OUTTUR, cTurma )
			EndIf
			cOutCur		:= if( cCurAloc+cPerAloc+cHabAloc+cTurAloc == cCurso+cPerLet+cHabilitacao+cTurma, Space(TamSX3("JC7_OUTCUR")[1]), cCurAloc )
			cOutPer		:= if( cCurAloc+cPerAloc+cHabAloc+cTurAloc == cCurso+cPerLet+cHabilitacao+cTurma, Space(TamSX3("JC7_OUTPER")[1]), cPerAloc )
			cOutHab		:= if( cCurAloc+cPerAloc+cHabAloc+cTurAloc == cCurso+cPerLet+cHabilitacao+cTurma, Space(TamSX3("JC7_OUTHAB")[1]), cHabAloc )
			cOutTur		:= if( cCurAloc+cPerAloc+cHabAloc+cTurAloc == cCurso+cPerLet+cHabilitacao+cTurma, Space(TamSX3("JC7_OUTTUR")[1]), cTurAloc )
		EndIf
		
		If lEstorno
			If (JBE->JBE_TIPO <> "2" .OR. (JBE->JBE_TIPO == "2" .AND. lSeekJC7) )//Dependencia não Alocada em outras grades.
				// Verifica se o estorno pode se efetuado
				If lSequence
					If JBE->JBE_SEQ == JC7->JC7_SEQ  //Dependencia matriculada.
							If ACTemMov( JA2->JA2_NUMRA, cCurAloc, cPerAloc, cHabAloc, cTurAloc )
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³O estorno deste aluno nao pode ser efetuado pois foi encontrado apontamento de	³
								//³notas e faltas para o mesmo.														³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								Help(" ", 1, "ACAA060_20")
								
								nPosCurso := 0
								Return NIL
							Endif
						Endif
					Else
						If ACTemMov( JA2->JA2_NUMRA, cCurAloc, cPerAloc, cHabAloc, cTurAloc )
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³O estorno deste aluno nao pode ser efetuado pois foi encontrado apontamento de	³
							//³notas e faltas para o mesmo.														³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							
							Help(" ", 1, "ACAA060_20")
							
							nPosCurso := 0
							Return NIL
						Endif
					Endif		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Caso o curso vigente tenha valor (JAH_VALOR) e a matrícula esteja atrelada ao pagamento (JB5_MATPAG) ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If	Posicione( "JAH", 1, xFilial( "JAH" ) + cCurso, "JAH_VALOR"  ) == "1" .and.;
					ACVincMat(JA2->JA2_NUMRA, cCurso, cPerLet, cHabilitacao)
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Se a matrícula foi paga, não permite estornar a matrícula. ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

					dbSelectArea("SX2")
					SX2->(DbSetOrder(1))	
					DbSeek("JAH") //Seleciona a tabela que eh padrao do sistema para pegar algumas informacoes
					cModo := SX2->X2_MODO 
					
					If cModo == "E"
						SE1->(dbSetOrder(9)) 	// NumDoc + Prefixo + Cliente + Loja
						If SE1->( dbSeek( xFilial( "SE1" ) + PadR( cCurso + cPerlet+IIF(JBE->JBE_TIPO =="2","*",""), TamSX3( "E1_NRDOC" )[1] ) + "MAT" + JA2->( JA2_CLIENT + JA2_LOJA ) ) )
							lEstOk := ( SE1->E1_SALDO # 0 )
						EndIf
					Else
						nTot := 0
						cQuery := "select "
						cQuery += "E1_SALDO SALDO"
						cQuery += "from "
						cQuery += RetSQLName("SE1")+" SE1 "
						cQuery += " where E1_NRDOC = '" + PadR( cCurso + cPerlet+IIF(JBE->JBE_TIPO =="2","*",""), TamSX3( "E1_NRDOC" )[1] ) + "' "
						cQuery += "   and E1_PREFIXO IN('MAT','MES')"
						cQuery += "   and E1_CLIENTE = '" + JA2->JA2_CLIENT + "' "
						cQuery += "   and E1_LOJA = '" + JA2->JA2_LOJA + "' "
						cQuery += "   and E1_BAIXA <> ' '" 
						cQuery += "   and D_E_L_E_T_ <> '*' "									
						
						cQuery := ChangeQuery( cQuery )
						dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRYSE1", .F., .F. )
						
						QRYSE1->( dbEval( {|| nTot++ } ) )
						QRYSE1->( dbGoTop() )
						
						If nTot > 0
							lEstOk := ( QRYSE1->SALDO # 0 )    
						Endif
						
						QRYSE1->( dbCloseArea() )
						
											
		           	Endif
							
					
				EndIf
				
				If ! lEstOK
					
					If ! ExistBlock( "A060MEST" )
						MsgInfo( STR0088 )
					Else
						ExecBlock( "A060MEST", .F., .F. )	// Exibe mensagem de aviso
					EndIf
					
					nPosCurso := 0
					Return NIL
					
				EndIf
			EndIf
			
		EndIf

		If lMatFora .AND. lMatricula //Matricula nao autorizada segundo o sistema. Verificar parametro de liberacao.

            If cAcclmat == "1" .and. lExistJGO //Permite a alteracao de acordo com o perfil do usuario.
            	JGO->(dbGoTop())
				JGO->(dbSetOrder(1))

	   			If JGO->(dbSeek(xFilial("JGO") + RetCodUsr()))
	   				If JGO->JGO_MATRIC == "1" .AND. lMatFora //Usuario pode liberar a matricula fora do prazo
	   					lMat := .T.
	   					lGravJE1 := .T.
	   				Else
	   					lMat := .F.
	   					lGravJE1 := .F.
	   				Endif
	   			Endif
            Endif

			If lMatFora .AND. !lMat
				If cAcclmat == "2"
					cMens := STR0191 + CHR(10) + STR0192//"O parametro que libera a matricula fora do prazo MV_ACCLMAT," ### "esta com o valor 2 = Não. Com isso a exclusão não é permitia"
					MsgAlert(cMens)
					lMat := .F.
					lGravJE1 := .F.
					Return
				Else
					cMens := STR0160 //"O usuário não possui autorização para realizar essa matrícula fora do prazo."
					lMat := .F.
					lGravJE1 := .F.
				Endif
			Endif
		Endif
		
		If !lMat .AND. nOpc == 3  //VISUALIZAR = 2 - ALTERAR = 4 - EXTORNO = 5 - MATRICULAR = 3
			MsgAlert(cMens)
			Return
		Endif
		
		JAH->(dbSetOrder(1))
		JAH->(dbSeek(xFilial("JAH") + cCurso))
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria array com todas as disciplinas que o aluno esta com DP no curso³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AC060MNTDP()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Array com os dados do curso, como Descricao do Curso e do Perio-³
		//³ do Letivo, que serao mostrados na tela. Estrutura :             ³
		//³                                                                 ³
		//³ aArray[1] : Descricao do Curso                                  ³
		//³ aArray[2] : Descricao do Periodo Letivo                         ³
		//³ aArray[3] : Codigo do Turno                                     ³
		//³ aArray[4] : Descricao do Turno                                  ³
		//³ aArray[5] : Unidade                                             ³
		//³ aArray[6] : Descricao da Unidade                                ³
		//³ aArray[7] : Descricao da Habilitacao                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aDadosCurso := { " ", " ", " ", " ", " ", " ", " " }
		
		aDadosCurso[1] := aCursos[nPosCurso][03]
		aDadosCurso[2] := Posicione("JAR",1,xFilial("JAR") + aCursos[nPosCurso][2] + aCursos[nPosCurso][4] + aCursos[nPosCurso][17],"JAR_DPERLE")
		aDadosCurso[3] := aCursos[nPosCurso][05]
		aDadosCurso[4] := aCursos[nPosCurso][06]
		aDadosCurso[5] := aCursos[nPosCurso][10]
		aDadosCurso[6] := aCursos[nPosCurso][11]
		aDadosCurso[7] := aCursos[nPosCurso][18]
		
		//-- Se existir o conceito de su-turmas, exibe as sub-turmas disponiveis para selecao.
		If lSubTurma
			If lMatricula
				cSubTur := AC060SelSub()
				If ValType(cSubTur) == "L" .and. !cSubTur
					nPosCurso := 0
					Return NIL
				EndIf
			Else
				cSubTur := Posicione("JBE",1,xFilial("JBE") + M->JA2_NUMRA + cCurso + cPerLet + cHabilitacao + cTurma + iif(lSequence, cSequence,"") , "JBE_SUBTUR" )
			EndIf
		EndIf
		
		TRB->(dbSetOrder(1))
		If ! TRB->(dbSeek(cCurso + cPerLet + cHabilitacao + cTurma))
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se existe reserva para o aluno nesse curso e se e uma matricula. ³
			//³ Caso exista, monta o Arquivo de Trabalho com base na Alocacao do aluno.   ³
			//³ Caso contrario, utiliza a Grade de Aulas da turma.                        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If aCursos[nPosCurso][9] == "R" .Or. !lMatricula
				
				JAS->(dbSetOrder(2))
				JCO->(dbSetOrder(1))		// RA + Curso + Perido Letivo + Disciplina
				JC7->(dbSetOrder(1))
				TRB->(dbSetOrder(3))

				JC7->(dbSeek(xFilial("JC7") + M->JA2_NUMRA + cCurso + cPerLet + cHabilitacao + cTurma))
				
				While JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA == xFilial("JC7")+M->JA2_NUMRA+cCurso+cPerLet+cHabilitacao+cTurma )
					
					if lSequence .and. AllTrim(JC7->JC7_SEQ) <> AllTrim(cSequence)
						JC7->( dbSkip() )
						loop
					endif
					
					lGradeJC7 := .T. //Achou o registro na JC7
					
					nPos := aScan( aDisTRB, {|x| x[1] == JC7->JC7_DISCIP } )
					// Se a disciplina ja existe no TRB com situacao Trancado ou Cancelado, e agora achei um registro diferente
					// prevalesce o diferente, e eu elimino do TRB os registros anteriores
					if nPos > 0 .and. aDisTRB[nPos,2]$"7/9" .and. !(JC7->JC7_SITUAC$"7/9")
						for i := 1 to len( aDisTRB[nPos,3] )
							TRB->( dbGoTo( aDisTRB[nPos,3,i] ) )
							RecLock("TRB",.F.)
							TRB->( dbDelete() )
							TRB->( msUnlock() )
						next i
						aDisTRB[nPos,3] := {}
						aDisTRB[nPos,2] := JC7->JC7_SITUAC
					endif						
					
					//if ( JC7->JC7_SITDIS $ "001/002/003/006/010/011" .and. JC7->JC7_SITUAC <> "9" ) .or. ( JC7->JC7_SITDIS $ "009" ) .or. ( JC7->JC7_SITDIS $ "008" .and. aCursos[nPosCurso][16]$"346789AB" )
					
						cChavTRB := JC7->( cCurso+cPerLet+cHabilitacao+cTurma+JC7_DISCIP+JC7_DIASEM+JC7_HORA1+JC7_HORA2+JC7_CODLOC+JC7_CODPRE+JC7_ANDAR+JC7_CODSAL+if( lSubturma, JC7_SUBTUR, "" ) )
						
						if TRB->( !dbSeek( cChavTRB ) )
							if Empty( JC7->JC7_OUTCUR )
								JAS->( dbSeek( xFilial("JAS") + cCurso + cPerLet + cHabilitacao + JC7->JC7_DISCIP ))
							else
								JAS->( dbSeek( xFilial("JAS") + JC7->JC7_OUTCUR + JC7->JC7_OUTPER + JC7->JC7_OUTHAB + JC7->JC7_DISCIP ))
							endif									
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Grava o Arquivo de Trabalho.                                              ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							RecLock("TRB", .T.)
							
							TRB->TRB_BITMAP := If( JC7->JC7_SITUAC$"789", 2, 0 )
							TRB->TRB_OK     := If(JC7->JC7_SITUAC $ "789", " ", cMarca) // 8=Dispensado
							TRB->TRB_CODCUR := cCurso
							TRB->TRB_PERLET := cPerLet
							TRB->TRB_HABILI := cHabilitacao
							TRB->TRB_TURMA  := cTurma
							TRB->TRB_DISCIP := JC7->JC7_DISCIP
							TRB->TRB_DDISCI := Posicione("JAE",1,xFilial("JAE") + JC7->JC7_DISCIP,"JAE_DESC")
							TRB->TRB_CODLOC := JC7->JC7_CODLOC
							TRB->TRB_DLOCAL := Posicione("JA3",1,xFilial("JA3")+JC7->JC7_CODLOC,"JA3_DESLOC")
							TRB->TRB_CODPRE := JC7->JC7_CODPRE
							TRB->TRB_ANDAR  := JC7->JC7_ANDAR
							TRB->TRB_DPREDI := Posicione("JA4",1,xFilial("JA4")+JC7->JC7_CODLOC+JC7->JC7_CODPRE+JC7->JC7_ANDAR,"JA4_DESPRE")
							TRB->TRB_CODSAL := JC7->JC7_CODSAL
							TRB->TRB_DSALA  := Posicione("JA5",1,xFilial("JA5")+JC7->JC7_CODLOC+JC7->JC7_CODPRE+JC7->JC7_ANDAR+JC7->JC7_CODSAL,"JA5_DESCSA")
							TRB->TRB_SITDIS := JC7->JC7_SITDIS
							TRB->TRB_DSITDI := Tabela("F3", JC7->JC7_SITDIS, .F.)
							TRB->TRB_TPDISC := JAS->JAS_TIPO  // 1=Obrigatorio, 2=Optativo
							TRB->TRB_SITUAC := JC7->JC7_SITUAC
							TRB->TRB_DESSIT := AcaX3Combo("JC7_SITUAC",TRB->TRB_SITUAC)
							TRB->TRB_DIASEM := JC7->JC7_DIASEM
							TRB->TRB_CODHOR := JC7->JC7_CODHOR
							TRB->TRB_HORA1  := JC7->JC7_HORA1
							TRB->TRB_HORA2  := JC7->JC7_HORA2
							TRB->TRB_CODPRF := JC7->JC7_CODPRF
							TRB->TRB_NOMPRF := AcNomeProf(JC7->JC7_CODPRF)//Posicione("SRA",1,xFilial("SRA") + JC7->JC7_CODPRF,"RA_NOME")
							TRB->TRB_CODPR2 := JC7->JC7_CODPR2
							TRB->TRB_NOMPR2 := AcNomeProf(JC7->JC7_CODPR2)//Posicione("SRA",1,xFilial("SRA") + JC7->JC7_CODPR2,"RA_NOME")
							TRB->TRB_CODPR3 := JC7->JC7_CODPR3
							TRB->TRB_NOMPR3 := AcNomeProf(JC7->JC7_CODPR3)//Posicione("SRA",1,xFilial("SRA") + JC7->JC7_CODPR3,"RA_NOME")
							TRB->TRB_CODPR4 := JC7->JC7_CODPR4
							TRB->TRB_NOMPR4 := AcNomeProf(JC7->JC7_CODPR4)//Posicione("SRA",1,xFilial("SRA") + JC7->JC7_CODPR4,"RA_NOME")
							TRB->TRB_CODPR5 := JC7->JC7_CODPR5
							TRB->TRB_NOMPR5 := AcNomeProf(JC7->JC7_CODPR5)//Posicione("SRA",1,xFilial("SRA") + JC7->JC7_CODPR5,"RA_NOME")
							TRB->TRB_CODPR6 := JC7->JC7_CODPR6
							TRB->TRB_NOMPR6 := AcNomeProf(JC7->JC7_CODPR6)//Posicione("SRA",1,xFilial("SRA") + JC7->JC7_CODPR6,"RA_NOME")
							TRB->TRB_CODPR7 := JC7->JC7_CODPR7
							TRB->TRB_NOMPR7 := AcNomeProf(JC7->JC7_CODPR7)//Posicione("SRA",1,xFilial("SRA") + JC7->JC7_CODPR7,"RA_NOME")
							TRB->TRB_CODPR8 := JC7->JC7_CODPR8
							TRB->TRB_NOMPR8 := AcNomeProf(JC7->JC7_CODPR8)//Posicione("SRA",1,xFilial("SRA") + JC7->JC7_CODPR8,"RA_NOME")
							TRB->TRB_OUTCUR := JC7->JC7_OUTCUR
							
							If !Empty(TRB->TRB_OUTCUR)
 								  Aadd(aDiscOut,TRB->TRB_DISCIP)								
							Endif
							
							TRB->TRB_DOUTC  := Posicione("JAH",1,xFilial("JAH") + JC7->JC7_OUTCUR,"JAH_DESC")
							TRB->TRB_OUTPER := JC7->JC7_OUTPER
							TRB->TRB_OUTHAB := JC7->JC7_OUTHAB
							TRB->TRB_OUTTUR := JC7->JC7_OUTTUR
							TRB->TRB_DISORI := JC7->JC7_DISORI
							TRB->TRB_DDISOR := Posicione("JAE",1,xFilial("JAE") + JC7->JC7_DISORI,"JAE_DESC")
							TRB->TRB_CURORI := JC7->JC7_CURORI
							TRB->TRB_SITORI := JC7->JC7_SITORI
							TRB->TRB_DSITOR := Tabela("F3", JC7->JC7_SITORI, .F.)
							TRB->TRB_PERORI := JC7->JC7_PERORI
							TRB->TRB_HABORI := JC7->JC7_HABORI
							TRB->TRB_TURORI := JC7->JC7_TURORI
							TRB->TRB_MEDFIM := JC7->JC7_MEDFIM
							TRB->TRB_MEDCON := JC7->JC7_MEDCON
							TRB->TRB_DESMCO := JC7->JC7_DESMCO
							TRB->TRB_CODINS := JC7->JC7_CODINS
							TRB->TRB_ANOINS := JC7->JC7_ANOINS
							if JC7->( FieldPos( "JC7_TIPCUR" ) ) > 0
								TRB->TRB_TIPCUR := JC7->JC7_TIPCUR
							endif
							
							If JC7->JC7_SITUAC == "8"
								TRB->TRB_APRCUR := If(JCO->(DbSeek(xFilial("JCO")+M->JA2_NUMRA + cCurso + cPerLet + cHabilitacao + JC7->JC7_DISCIP)),"1","2")
							EndIf

							// verifica situacao da disciplina se foi reprovado no componente
							aDiscRp := ACVerRPComp( JC7->JC7_NUMRA, JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_HABILI,  JC7->JC7_DISCIP  )
							nCont := 1
							While nCont <= Len(aDiscRp)
								If aDiscRp[nCont][1]== JC7->JC7_DISCIP
									TRB->TRB_SITUAC := aDiscRp[nCont,6]
									TRB->TRB_DESSIT := AcaX3Combo("JC7_SITUAC",aDiscRp[nCont,6])
								EndIf
								ncont++ 
                            Enddo

							
							JBL->(dbSetOrder(7))
							
							if JBL->(FieldPos("JBL_MODALI") ) > 0 .and. JBL->(FieldPos("JBL_DMODAL") ) > 0   // verifica a existencia do campo JBL_MODALI
								if !Empty( TRB->TRB_OUTCUR ) 
								    if JBL->( dbSeek(xFilial("JBL")+TRB->(TRB_OUTCUR+TRB_OUTPER+TRB_OUTHAB+TRB_OUTTUR+TRB->TRB_DISCIP+TRB_CODLOC+TRB_CODPRE+TRB_ANDAR+TRB_CODSAL+TRB_DIASEM+TRB_CODHOR+TRB_HORA1+TRB_HORA2)))
								    	TRB->TRB_MODALI := JBL->JBL_MODALI + " - " + Tabela("FH",JBL->JBL_MODALI,.F.)
									endif
								elseif JBL->( dbSeek(xFilial("JBL")+TRB->(TRB_CODCUR+TRB_PERLET+TRB_HABILI+TRB_TURMA+TRB->TRB_DISCIP+TRB_CODLOC+TRB_CODPRE+TRB_ANDAR+TRB_CODSAL+TRB_DIASEM+TRB_CODHOR+TRB_HORA1+TRB_HORA2)))
								    	TRB->TRB_MODALI := JBL->JBL_MODALI + " - " + Tabela("FH",JBL->JBL_MODALI,.F.)
								endif
							endif 
							
							If lSubTurma
								TRB->TRB_SUBTUR := JC7->JC7_SUBTUR
							EndIf
							
							if aScan( aSitDisc, {|x| x[1] == TRB->TRB_DISCIP } ) == 0
								aAdd( aSitDisc, { TRB->TRB_DISCIP, TRB->TRB_SITUAC } )
							endif
							
							// ACRESCENTEI O ITEM NA TRB - LRC - 02/05/2006
							If !Empty( TRB->TRB_OUTCUR )
							   If JBL->( dbSeek(xFilial("JBL")+TRB->(TRB_OUTCUR+TRB_OUTPER+TRB_OUTHAB+TRB_OUTTUR+TRB->TRB_DISCIP+TRB_CODLOC+TRB_CODPRE+TRB_ANDAR+TRB_CODSAL+TRB_DIASEM+TRB_CODHOR+TRB_HORA1+TRB_HORA2)))
									TRB->TRB_ITEM := JBL->JBL_ITEM
							   EndIf
							elseif JBL->( dbSeek(xFilial("JBL")+TRB->(TRB_CODCUR+TRB_PERLET+TRB_HABILI+TRB_TURMA+TRB->TRB_DISCIP+TRB_CODLOC+TRB_CODPRE+TRB_ANDAR+TRB_CODSAL+TRB_DIASEM+TRB_CODHOR+TRB_HORA1+TRB_HORA2)))
								TRB->TRB_ITEM := JBL->JBL_ITEM
							endif
							TRB->(MsUnLock())
																					
							if ( nPos := aScan( aDisTRB, {|x| x[1] == TRB->TRB_DISCIP } ) ) == 0
								aAdd( aDisTRB, { TRB->TRB_DISCIP, TRB->TRB_SITUAC, {} } )
								nPos := Len( aDisTRB )
							endif
							aAdd( aDisTRB[nPos,3], TRB->( Recno() ) )
						endif
					//elseif JC7->( JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_OUTCUR+JC7_OUTPER+JC7_OUTHAB+JC7_OUTTUR == cCurso+cPerLet+cHabilitacao+cTurma+cOutCur+cOutPer+cOutHab+cOutTur )
					//	aAdd( aDiscOut, JC7->JC7_DISCIP )
					//endif
					JC7->(dbSkip())
				EndDo
			endif
			
			// So faz a adicao de discilpinas da grade quando nao for aluno so de DP (depois do fim do curso)
			if !lSoDP
				
				TRB->(dbSetOrder(3))
				JAS->(dbSetOrder(2))
				JAY->(dbSetOrder(1))		// Ordem: Curso + Versao + Periodo + Disciplina
				JCO->(dbSetOrder(1))		// RA + Curso + Perido Letivo + Disciplina
				
				cQuery := "select distinct "
				cQuery += "       JBL_CODDIS, JAE_DESC, JAS_TIPO, JAS_ESCDIA, "
				cQuery += "       JBL_DIASEM, JBL_CODHOR, JBL_HORA1, JBL_HORA2, JBL_ITEM, " // ACRESCENTEI O ITEM - LRC 02/05/2006
				cQuery += "       JBL_CODLOC, JA3_DESLOC, JBL_CODPRE, JA4_DESPRE, JBL_ANDAR, JBL_CODSAL, JA5_DESCSA, "
				cQuery += "       JBL_MATPRF, JBL_MATPR2, JBL_MATPR3, JBL_MATPR4, JBL_MATPR5, JBL_MATPR6, JBL_MATPR7, JBL_MATPR8 "
				
				If lSubTurma
					cQuery += ", JBL_SUBTUR "
				EndIf
				        
				if JBL->(FieldPos("JBL_MODALI")) > 0 // caso exista no banco o campo
					cQuery+= ", JBL_MODALI "
				endif
				 
				cQuery += "  from "
				cQuery += RetSQLName("JBL")+" JBL, "
				cQuery += RetSQLName("JAE")+" JAE, "
				cQuery += RetSQLName("JAS")+" JAS, "
				cQuery += RetSQLName("JA3")+" JA3, "
				cQuery += RetSQLName("JA4")+" JA4, "
				cQuery += RetSQLName("JA5")+" JA5 "
				cQuery += " where JBL_FILIAL = '"+xFilial("JBL")+"' "
				cQuery += "   and JAE_FILIAL = '"+xFilial("JAE")+"' "
				cQuery += "   and JAS_FILIAL = '"+xFilial("JAS")+"' "
				cQuery += "   and JA3_FILIAL = '"+xFilial("JA3")+"' "
				cQuery += "   and JA4_FILIAL = '"+xFilial("JA4")+"' "
				cQuery += "   and JA5_FILIAL = '"+xFilial("JA5")+"' "
				cQuery += "   and JBL_CODCUR = '"+cCurAloc+"' "
				cQuery += "   and JBL_PERLET = '"+cPerAloc+"' "
				cQuery += "   and JBL_HABILI = '"+cHabAloc+"' "
				cQuery += "   and JBL_TURMA  = '"+cTurAloc+"' "
				cQuery += "   and JAE_CODIGO = JBL_CODDIS "
				cQuery += "   and JAS_CODCUR = JBL_CODCUR "
				cQuery += "   and JAS_PERLET = JBL_PERLET "
				cQuery += "   and JAS_HABILI = JBL_HABILI "
				cQuery += "   and JAS_CODDIS = JBL_CODDIS "
				cQuery += "   and JA3_CODLOC = JBL_CODLOC "
				cQuery += "   and JA4_CODLOC = JBL_CODLOC "
				cQuery += "   and JA4_CODPRE = JBL_CODPRE "
				cQuery += "   and JA5_CODLOC = JBL_CODLOC "
				cQuery += "   and JA5_CODPRE = JBL_CODPRE "
				cQuery += "   and JA5_ANDAR  = JBL_ANDAR "
				cQuery += "   and JA5_CODSAL = JBL_CODSAL "
				cQuery += "   and JBL.D_E_L_E_T_ <> '*' "
				cQuery += "   and JAE.D_E_L_E_T_ <> '*' "
				cQuery += "   and JAS.D_E_L_E_T_ <> '*' "
				cQuery += "   and JA3.D_E_L_E_T_ <> '*' "
				cQuery += "   and JA4.D_E_L_E_T_ <> '*' "
				cQuery += "   and JA5.D_E_L_E_T_ <> '*' "
				
				cQuery := ChangeQuery( cQuery )
				dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "JBL060", .F., .F. )
				
				
				cTipGrd := if( JAF->( FieldPos( "JAF_TIPGRD" ) ) == 0, "1", Posicione("JAF",1,xFilial("JAF")+Posicione("JAH",1,xFilial("JAH")+cCurso, "JAH_CURSO")+JAH->JAH_VERSAO, "JAF_TIPGRD") ) //Retorno da escolha de Grade
				
				While JBL060->( !eof() )
					
					cChavTRB := JBL060->( cCurso+cPerLet+cHabilitacao+cTurma+JBL_CODDIS+JBL_DIASEM+JBL_HORA1+JBL_HORA2+JBL_CODLOC+JBL_CODPRE+JBL_ANDAR+JBL_CODSAL+if( lSubTurma, JBL_SUBTUR, "" ) )
					
					if TRB->( !dbSeek( cChavTRB ) ) 
						
						lDispensado := JCO->( dbSeek( xFilial("JCO")+M->JA2_NUMRA+cCurso+cPerLet+cHabilitacao+JBL060->JBL_CODDIS))
						lAchouJC7   := JC7->( dbSeek( xFilial("JC7")+M->JA2_NUMRA+cCurso+cPerLet+cHabilitacao+cTurma+JBL060->JBL_CODDIS+JBL060->JBL_CODLOC+JBL060->JBL_CODPRE+JBL060->JBL_ANDAR+JBL060->JBL_CODSAL+JBL060->JBL_DIASEM + JBL060->JBL_HORA1 + iif(lSequence,cSequence,"")) )
						
						If cTipGrd == "2"
							//Se for grade diaria, verifica se teve aula realizada durante o dia da semana em questao
							JD2->( DbSetOrder (1) )
           					If JD2->( DBSeek(xFilial("JD2") + cCurso + cPerLet + cHabilitacao + cTurma + JBL060->JBL_DIASEM + JBL060->JBL_ITEM ) )
           						If JD2->JD2_CODDIS == JBL060->JBL_CODDIS .and. JD2->JD2_REALIZ == "2"
									JBL060->(dbSkip())
									Loop            		
           				    	EndIf 
           					Else 
								JBL060->(dbSkip())
								Loop            		
							EndIf
		                 
						EndIf		
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Grava o Arquivo de Trabalho.                                              ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						RecLock("TRB", .T.)
						                     
						If lSubTurma .and. !Empty(JBL060->JBL_SUBTUR) .and. (If(lMatricula, JBL060->JBL_SUBTUR <> cSubTur, JBL060->JBL_SUBTUR <> JC7->JC7_SUBTUR))
							TRB->TRB_OK := " "
						ElseIf lAchouJC7 .and. !lDispensado .and. Ascan( aDiscOut, JBL060->JBL_CODDIS ) == 0 .And. ( if(lSubTurma, JC7->JC7_SUBTUR == JBL060->JBL_SUBTUR .OR. cSubTur == JBL060->JBL_SUBTUR, .T.)  )
							TRB->TRB_OK := cMarca							
						ElseIf Ascan( aDiscOut, JBL060->JBL_CODDIS ) != 0 .or. lDispensado .or. (JBL060->JAS_TIPO == "2" .AND. IIF(nOpc == 3, mv_par01 == 2, .T.)) .or. JBL060->JAS_ESCDIA == "1"
							TRB->TRB_OK := " "
						Elseif !lSubTurma .or. ( lSubTurma .and. (Empty(JC7->JC7_SUBTUR) .OR. cSubTur == JBL060->JBL_SUBTUR) )
							TRB->TRB_OK := cMarca 
						Else
							TRB->TRB_OK := " "
						Endif
                            
						If lSubTurma .and. !Empty(JBL060->JBL_SUBTUR) .and. JBL060->JBL_SUBTUR == cSubTur .and. JC7->JC7_SITUAC$"789"
							TRB->TRB_BITMAP := 2 // 2=Dispensada 
						ElseIf cTipGrd == "2" .And. lSubTurma .and. !Empty(JBL060->JBL_SUBTUR) .and. ( if(lSubTurma, JC7->JC7_SUBTUR == JBL060->JBL_SUBTUR .OR. cSubTur == JBL060->JBL_SUBTUR, .T.)  )
							dbSelectArea('JC7')
							dbSetOrder(1)
							if JC7->(dbSeek(xFilial('JC7')+M->JA2_NUMRA+cCurAloc+cPerAloc+cHabAloc+cTurAloc+JBL060->JBL_CODDIS))  ;
								.and. alltrim(JC7->JC7_SUBTUR) == alltrim(JBL060->JBL_SUBTUR).and.TRB->TRB_OK == cMarca
								TRB->TRB_BITMAP := 0 //0=Normal
							else
								TRB->TRB_BITMAP := 1 //1=Aluno nao alocado no arquivo JC7
							endif								
						ElseIf lSubTurma .and. !Empty(JBL060->JBL_SUBTUR) .and. JBL060->JBL_SUBTUR == cSubTur
							dbSelectArea('JC7')
							dbSetOrder(1)
							if JC7->(dbSeek(xFilial('JC7')+M->JA2_NUMRA+cCurAloc+cPerAloc+cHabAloc+cTurAloc))  ;
								.and. alltrim(JC7->JC7_SUBTUR) == alltrim(JBL060->JBL_SUBTUR).and.TRB->TRB_OK == cMarca
								TRB->TRB_BITMAP := 0 //0=Normal
							else
								TRB->TRB_BITMAP := 1 //1=Aluno nao alocado no arquivo JC7
							endif
						ElseIf lSubTurma .and. !Empty(JBL060->JBL_SUBTUR) .and. JBL060->JBL_SUBTUR <> cSubTur .or. Ascan( aDiscOut, JBL060->JBL_CODDIS ) != 0
							TRB->TRB_BITMAP := 1 //1=Aluno nao alocado no arquivo JC7
						Else
							TRB->TRB_BITMAP :=  if( lAchouJC7 .and. JC7->JC7_SITUAC$"789", 2 , If( !lAchouJC7, 1, 0 ) )  //0=Normal; 1=Aluno nao alocado no arquivo JC7; 2=Dispensada
						Endif
						TRB->TRB_CODCUR := cCurso
						TRB->TRB_PERLET := cPerLet
						TRB->TRB_TURMA  := cTurma
						TRB->TRB_HABILI := cHabilitacao
						TRB->TRB_DISCIP := JBL060->JBL_CODDIS
						TRB->TRB_DDISCI := JBL060->JAE_DESC
						TRB->TRB_CODLOC := JBL060->JBL_CODLOC
						TRB->TRB_DLOCAL := JBL060->JA3_DESLOC
						TRB->TRB_CODPRE := JBL060->JBL_CODPRE
						TRB->TRB_ANDAR  := JBL060->JBL_ANDAR
						TRB->TRB_DPREDI := JBL060->JA4_DESPRE
						TRB->TRB_CODSAL := JBL060->JBL_CODSAL
						TRB->TRB_DSALA  := JBL060->JA5_DESCSA
						TRB->TRB_TPDISC := JBL060->JAS_TIPO
						TRB->TRB_OUTCUR := if( cCurAloc+cPerAloc+cHabAloc+cTurAloc <> cCurso+cPerLet+cHabilitacao+cTurma, cCurAloc, "" )
						TRB->TRB_DOUTC  := if( cCurAloc+cPerAloc+cHabAloc+cTurAloc <> cCurso+cPerLet+cHabilitacao+cTurma, Posicione("JAH",1,xFilial("JAH") + cCurAloc,"JAH_DESC"), "" )
						TRB->TRB_OUTPER := if( cCurAloc+cPerAloc+cHabAloc+cTurAloc <> cCurso+cPerLet+cHabilitacao+cTurma, cPerAloc, "" )
						TRB->TRB_OUTHAB := if( cCurAloc+cPerAloc+cHabAloc+cTurAloc <> cCurso+cPerLet+cHabilitacao+cTurma, cHabAloc, "" )
						TRB->TRB_OUTTUR := if( cCurAloc+cPerAloc+cHabAloc+cTurAloc <> cCurso+cPerLet+cHabilitacao+cTurma, cTurAloc, "" )
						
						if ( ! lAchouJC7 ) .AND. if(TRB->TRB_SITDIS == cSitDIS .or. TRB->TRB_SITDIS == cSitCPT,"8",if(cJBETIPO$"25","A","1")) == "1"
							
							dbSelectAreA("JA2")
							aSitAux := AC060UltSit( M->JA2_NUMRA, JBL060->JBL_CODDIS, cCurso )
							
							if lMatrRetorno //Indica que o aluno sera matriculado novamente no curso como um retorno para o mesmo curso
								TRB->TRB_OK := cMarca
								TRB->TRB_BITMAP := 0 //0=Normal
								TRB->TRB_SITUAC := "1"
								TRB->TRB_SITDIS := "010"
								TRB->TRB_DSITDI := Tabela("F3", TRB->TRB_SITDIS, .F.)
							Elseif Iif( ExistBlock("AC060lRem"), ExecBlock("AC060lRem", .F., .F.) ,.F. ) // PE para customização do IBTA ao rematricular alunos de DEP   
								TRB->TRB_SITUAC := if(lDispensado,"8","1") 
								TRB->TRB_SITDIS := If(lDispensado,cSitDIS,"010")  
								TRB->TRB_DSITDI := Tabela("F3", TRB->TRB_SITDIS, .F.)
							elseif len(aSitAux) > 0 
								TRB->TRB_SITUAC := aSitAux[1,1]
								TRB->TRB_SITDIS := aSitAux[1,2]
								TRB->TRB_DSITDI := Tabela("F3", aSitAux[1,2], .F.)
							else
								TRB->TRB_SITDIS := if(lDispensado,cSitDIS,cSitREG)
								TRB->TRB_SITUAC := if(TRB->TRB_SITDIS == cSitDIS .or. TRB->TRB_SITDIS == cSitCPT,"8",if(cJBETIPO$"25","A","1"))  	// 1=Cursando, 8=Dispensado, A=A Cursar
								TRB->TRB_DSITDI := Tabela("F3", TRB->TRB_SITDIS, .F.)
							endif
						else
							TRB->TRB_SITDIS := if(lDispensado,cSitDIS,cSitREG)
							TRB->TRB_SITUAC := if(TRB->TRB_SITDIS == cSitDIS .or. TRB->TRB_SITDIS == cSitCPT,"8",if(cJBETIPO$"25","A","1"))  	// 1=Cursando, 8=Dispensado, A=A Cursar
							TRB->TRB_DSITDI := Tabela("F3", TRB->TRB_SITDIS, .F.)
						endif
						
						TRB->TRB_DESSIT := AcaX3Combo("JC7_SITUAC",TRB->TRB_SITUAC)
						TRB->TRB_DIASEM := JBL060->JBL_DIASEM
						TRB->TRB_CODHOR := JBL060->JBL_CODHOR
						TRB->TRB_HORA1  := JBL060->JBL_HORA1
						TRB->TRB_HORA2  := JBL060->JBL_HORA2
						TRB->TRB_CODPRF := JBL060->JBL_MATPRF
						TRB->TRB_NOMPRF := AcNomeProf(JBL060->JBL_MATPRF)//Posicione("SRA",1,xFilial("SRA") + JBL060->JBL_MATPRF,"RA_NOME")
						TRB->TRB_CODPR2 := JBL060->JBL_MATPR2
						TRB->TRB_NOMPR2 := AcNomeProf(JBL060->JBL_MATPR2)//Posicione("SRA",1,xFilial("SRA") + JBL060->JBL_MATPR2,"RA_NOME")
						TRB->TRB_CODPR3 := JBL060->JBL_MATPR3
						TRB->TRB_NOMPR3 := AcNomeProf(JBL060->JBL_MATPR3)//Posicione("SRA",1,xFilial("SRA") + JBL060->JBL_MATPR3,"RA_NOME")
						TRB->TRB_CODPR4 := JBL060->JBL_MATPR4
						TRB->TRB_NOMPR4 := AcNomeProf(JBL060->JBL_MATPR4)//Posicione("SRA",1,xFilial("SRA") + JBL060->JBL_MATPR4,"RA_NOME")
						TRB->TRB_CODPR5 := JBL060->JBL_MATPR5
						TRB->TRB_NOMPR5 := AcNomeProf(JBL060->JBL_MATPR5)//Posicione("SRA",1,xFilial("SRA") + JBL060->JBL_MATPR5,"RA_NOME")
						TRB->TRB_CODPR6 := JBL060->JBL_MATPR6
						TRB->TRB_NOMPR6 := AcNomeProf(JBL060->JBL_MATPR6)//Posicione("SRA",1,xFilial("SRA") + JBL060->JBL_MATPR6,"RA_NOME")
						TRB->TRB_CODPR7 := JBL060->JBL_MATPR7
						TRB->TRB_NOMPR7 := AcNomeProf(JBL060->JBL_MATPR7)//Posicione("SRA",1,xFilial("SRA") + JBL060->JBL_MATPR7,"RA_NOME")
						TRB->TRB_CODPR8 := JBL060->JBL_MATPR8
						TRB->TRB_NOMPR8 := AcNomeProf(JBL060->JBL_MATPR8)//Posicione("SRA",1,xFilial("SRA") + JBL060->JBL_MATPR8,"RA_NOME")
						TRB->TRB_APRCUR := If(lDispensado,"1","2")
						
						If lSubTurma
							TRB->TRB_SUBTUR := JBL060->JBL_SUBTUR
						EndIf
	
						// grava o campo modalidade da disciplina no arquivo de trabalho
						if JBL->(FieldPos("JBL_MODALI") ) > 0 .and. JBL->(FieldPos("JBL_DMODAL") ) > 0
							TRB->TRB_MODALI := JBL060->JBL_MODALI + " - "  + Tabela("FH",JBL060->JBL_MODALI, .F.)    // modalidade + descricao
						endif
	
						// ACRESCENTEI O ITEM NA TRB - LRC - 02/05/2006
						TRB->TRB_ITEM := JBL060->JBL_ITEM
						
						TRB->(MsUnLock())
											
						if aScan( aSitDisc, {|x| x[1] == TRB->TRB_DISCIP } ) == 0
							aAdd( aSitDisc, { TRB->TRB_DISCIP, TRB->TRB_SITUAC } )
						endif
					EndIf
					
					JBL060->(dbSkip())
				End
				
				JBL060->( dbCloseArea() )
				
			Endif
		EndIf
		
	EndIf
EndIf

If lGravJE1 //Grava log de matricula em curso fora do calendario academico
	
	cCpoVar := "JE1_USER|JE1_DTLIB|JE1_HORLIB|JE1_CURVIG|JE1_PERLET|JE1_HABILI|JE1_TURMA|JE1_NUMRA|JE1_TIPO|JE1_MOTIVO|JE1_DISCIP"
	
	Inclui := .T.
	Altera := .F.
	nOpc   := 3
	aRotina[3, 4] := 3
	RegToMemory( "JE1", .T. )
	
	M->JE1_USER  := RetCodUsr()
	M->JE1_NOMEU := cUserName
	M->JE1_DTLIB := dDataBase
	M->JE1_HORLIB:= Time()
	M->JE1_CURVIG:= cCurso
	M->JE1_PERLET:= cPerlet
	M->JE1_HABILI:= cHabilitacao
	M->JE1_TURMA := cTurma
	M->JE1_NUMRA := JA2->JA2_NUMRA
	M->JE1_NOME  := JA2->JA2_NOME
	M->JE1_TIPO  := "1"
	aAlterar := {"JE1_MOTIVO"}
	dbSelectArea("JE1")
	DEFINE MSDIALOG oDlg TITLE "Log" FROM 9,0 TO 28,80 OF oMainWnd
	EnChoice( "JE1", JE1->( Recno() ), nOpc, , , , , , , , , , , , ,.T. )
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, { || If(Obrigatorio(aGets, aTela), (nMat := 1, oDlg:End()), nMat := 0) }, { || nMat := 0, oDlg:End()} )
	
	If nMat == 1
		RecLock("TR4", .T.)
		TR4->TR4_USER   := M->JE1_USER
		TR4->TR4_DTLIB  := M->JE1_DTLIB
		TR4->TR4_HORLIB := M->JE1_HORLIB
		TR4->TR4_CURVIG := M->JE1_CURVIG
		TR4->TR4_PERLET := M->JE1_PERLET
		TR4->TR4_HABILI := M->JE1_HABILI
		TR4->TR4_TURMA  := M->JE1_TURMA
		TR4->TR4_NUMRA  := M->JE1_NUMRA
		TR4->TR4_TIPO   := M->JE1_TIPO
		TR4->TR4_MOTIVO := M->JE1_MOTIVO
		TR4->TR4_DISCIP := M->JE1_DISCIP
		TR4->D_E_L_E_T_ := " "
		MsUnlock()
	ElseIf nMat == 0
		lMatricula := .F.
	Endif
	aRotina[3, 4] := 2
	lGravJE1 := .F.
Endif
TRB->(dbSetOrder(1))
TRB->(dbGoTop())

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060VERDP   ³ Autor ³ Marcos Cesar      ³ Data ³ 06/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Mostra todas as Dependencias do aluno e a grade com as dis-³±±
±±³          ³ ciplinas que podem ser cursadas para eliminar a DP.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC060VERDP(ExpA1,ExpA2,ExpC1)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Array com as disciplinas que podem ser cursadas co-³±±
±±³          ³         mo Dependencia.                                    ³±±
±±³          ³ ExpA2 = Array com os dias da semana de cada Folder.        ³±±
±±³          ³ ExpC1 = Marca da MsSelect.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC060VERDP(aDiaSemana,cMarca,cCompl,oFolderGrade)

Local aSize         := MsAdvSize( .T. )
Local aObjects      := {}
Local aInfo         := {}
Local cDiscipDP     := ""
Local nA            := 0
Local nOpca         := 0
Local nRegAnt       := 0
Local oDlgOutros
Local oFolderOutros
Local oListDP
Local oMark1Segunda
Local oMark1Terca
Local oMark1Quarta
Local oMark1Quinta
Local oMark1Sexta
Local oMark1Sabado
Local oMark1Domingo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Configura variaveis do Objeto Folder.                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aTitles := {	STR0039,;  //"Segunda"
					STR0040,;  //"Terça"
					STR0041,;  //"Quarta"
					STR0042,;  //"Quinta"
					STR0043,;  //"Sexta"
					STR0044,;  //"Sábado"
					STR0045 }  //"Domingo"

Local aPages := {"HEADER","HEADER","HEADER","HEADER","HEADER","HEADER","HEADER" }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define os campos que serao mostrados na MsSelect das disciplinas que po- ³
//³ dem ser escolhidas pelo usuario para substituir a dependencia.           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCpoBrw := {	{ "TR2_OK"    ,, " "             , " "     },;
					{ "TR2_HORA1" ,, STR0082, "99:99" },;	//"Hora 1"
					{ "TR2_HORA2" ,, STR0083, "99:99" },;	//"Hora 2"
					{ "TR2_DISCIP",, STR0084, "@!"    },;	//"Disciplina"
					{ "TR2_DDISCI",, STR0046, "@!"    },;	//"Descrição"
					{ "TR2_SITDIS",, STR0058, "@!"    },;	//"Situação"
					{ "TR2_DSITDI",, STR0046, "@!"    },;	//"Descrição"
					{ "TR2_CODLOC",, STR0061, "@!"    },;   //"Unidade"
					{ "TR2_DLOCAL",, STR0046, "@!"    },;   //"Descrição"
					{ "TR2_CODPRF",, STR0085, "@!"    },;   //"Professor"
					{ "TR2_NOMPRF",, STR0086, "@!"    },;   //"Nome"
					{ "TR2_CODPR2",, STR0085, "@!"    },;   //"Professor"
					{ "TR2_NOMPR2",, STR0086, "@!"    },;	//"Nome"
					{ "TR2_CODPR3",, STR0085, "@!"    },;   //"Professor"
					{ "TR2_NOMPR3",, STR0086, "@!"    },;	//"Nome"
					{ "TR2_CODPR4",, STR0085, "@!"    },;   //"Professor"
					{ "TR2_NOMPR4",, STR0086, "@!"    },;	//"Nome"
					{ "TR2_CODPR5",, STR0085, "@!"    },;   //"Professor"
					{ "TR2_NOMPR5",, STR0086, "@!"    },;	//"Nome"
					{ "TR2_CODPR6",, STR0085, "@!"    },;   //"Professor"
					{ "TR2_NOMPR6",, STR0086, "@!"    },;	//"Nome"
					{ "TR2_CODPR7",, STR0085, "@!"    },;   //"Professor"
					{ "TR2_NOMPR7",, STR0086, "@!"    },;	//"Nome"
					{ "TR2_CODPR8",, STR0085, "@!"    },;   //"Professor"
					{ "TR2_NOMPR8",, STR0086, "@!"    },;	//"Nome"
					{ "TR2_CURSO" ,, STR0053, "@!"    },;	//"Curso"
					{ "TR2_DCURSO",, STR0046, "@!"    },;	//"Descrição"
					{ "TR2_PERLET",, STR0059, "99"    },;	//"Período Letivo"
					{ "TR2_HABILI",, STR0105, "@!"    },;	//"Habilitação"
					{ "TR2_TURMA" ,, STR0055, "@!"    },; 	//"Turma"
					{ "TR2_ITEM"  ,, "ITEM" , "@!"    } }  //"Item"

// inclui o campo abaixo na grade de aulas da dp para visualização do usuario
if JBL->(FieldPos("JBL_MODALI") ) > 0 // verifica se existre o campo na base
	Aadd(aCpoBrw,	{ "TR2_MODALI",, STR0161, "@!" } ) //"Modalidade"
endif

If lSubTurma
	Aadd( aCpoBrw, { "TR2_SUBTUR",, STR0162, "@!"    } ) //"Sub Turma"
EndIf

If nPosCurso > 0 .and. !VerifDP(aCursos[nPosCurso,2], aCursos[nPosCurso,4], aCursos[nPosCurso,17])
	Aviso( STR0049, STR0121, {"Ok"} )		//"Dependências"###"Este curso vigente não possui dependência, está configurado como reprovação."

ElseIf ( Len(aListDP) == 1 ) .and. ( Empty(aListDP[1][1]) )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nao foi encontrada nenhuma disciplina que o aluno esteja em DP ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Help(" ", 1, "ACAA060_27")
	
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calcula as dimensoes dos objetos.                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd( aObjects, { 100, 60,.T.,.T. } )
	Aadd( aObjects, { 100,100,.T.,.T.,.T. } )
	
	aInfo    := { aSize[1],aSize[2],aSize[3],aSize[4], 3, 3 }
	aPosObj  := MsObjSize( aInfo, aObjects,.T. )
	aPosGetD := { 5, 5, aPosObj[ 2, 4 ] - 18, aPosObj[ 2, 3 ] - 8 }
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Dialog principal das outras Grades Curriculares.                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE MSDIALOG oDlgOutros TITLE STR0049+cCompl FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL  //"Dependências"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta a ListBox com as dependencias do aluno.                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 15,05 LISTBOX oListDP VAR cDiscipDP Fields HEADER STR0015, STR0046, STR0058, STR0046, STR0059, STR0105, STR0055, STR0061, STR0046 SIZE aPosObj[1,4]-5 ,aPosObj[1,3]-15 NOSCROLL OF oDlgOutros PIXEL //"Prefixo"###"Descrição"###"Situação"###"Descrição"###"Período Letivo"###"Turma"###"Unidade"###"Descrição"
	
	oListDP:blDblClick := { || AC060GRDDP(oListDP:nAt, @oFolderOutros, aDiaSemana) }
	oListDP:bChange := {|| oFolderOutros:SetOption(1)}
	oListDP:SetArray(aListDP)
	oListDP:bLine := { || {	aListDP[oListDP:nAt,1],;	// Codigo da Disciplina
							aListDP[oListDP:nAt,2],;							// Descricao da Disciplina
							aListDP[oListDP:nAt,3],;							// Situacao da Disciplina
							aListDP[oListDP:nAt,4],;							// Descricao da Situacao da Disciplina
							aListDP[oListDP:nAt,5],;							// Codigo do Periodo Letivo
							aListDP[oListDP:nAt,12],;							// Habilitacao
							aListDP[oListDP:nAt,6],;							// Turma
							aListDP[oListDP:nAt,7],;							// Codigo da Unidade
							aListDP[oListDP:nAt,8] }}							// Descricao da Unidade
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o Objeto Folder.                                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oFolderOutros := TFolder():New( aPosObj[2,1],aPosObj[2,2],aTitles,aPages,oDlgOutros,,,,.T.,.T.,aPosObj[2,3],aPosObj[2,4])
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Consistencia a cada mudanca de pasta do Objeto Folder                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oFolderOutros:bSetOption := { |nAtu| aC060MUDDP(nAtu, oFolderOutros:nOption, @oDlgOutros, @oFolderOutros, aDiaSemana, @oMark1Segunda, @oMark1Terca, @oMark1Quarta, @oMark1Quinta, @oMark1Sexta, @oMark1Sabado, @oMark1Domingo, aListDP[oListDP:nAt][1])}
	
	For nA := 1 To Len(oFolderOutros:aDialogs)
		oFolderOutros:aDialogs[nA]:oFont := oDlgOutros:oFont
	Next nA
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ MarkBrowse com as dependencias que podem ser feitas na Segunda-feira.    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oMark1Segunda := MsSelect():New("TR2","TR2_OK",,aCpoBrw,,cMarca,{ aPosGetD[1], aPosGetD[2], aPosGetD[3], aPosGetD[4] },"( '" + aListDP[oListDP:nAt][1] + aListDP[oListDP:nAt][3] + aDiaSemana[1] + "')","( '" + aListDP[oListDP:nAt][1] + aListDP[oListDP:nAt][3] + aDiaSemana[1] + "')",oFolderOutros:aDialogs[1])
	
	oMark1Segunda:oBrowse:Refresh()
	oMark1Segunda:bAval               := { || AC060DPMAR(cMarca,@oMark1Segunda) }
	oMark1Segunda:oBrowse:lhasMark    := .T.
	oMark1Segunda:oBrowse:lCanAllmark := .F.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ MarkBrowse com as dependencias que podem ser feitas na Terca-feira.      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oMark1Terca := MsSelect():New("TR2","TR2_OK",,aCpoBrw,,cMarca,{ aPosGetD[1], aPosGetD[2], aPosGetD[3], aPosGetD[4] },"( '" + aListDP[oListDP:nAt][1] + aDiaSemana[2] + "')","( '" + aListDP[oListDP:nAt][1] + aDiaSemana[2] + "')",oFolderOutros:aDialogs[2])
	
	oMark1Terca:oBrowse:Refresh()
	oMark1Terca:bAval               := { || AC060DPMAR(cMarca,@oMark1Terca) }
	oMark1Terca:oBrowse:lhasMark    := .T.
	oMark1Terca:oBrowse:lCanAllmark := .F.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ MarkBrowse com as dependencias que podem ser feitas na Quarta-feira.     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oMark1Quarta := MsSelect():New("TR2","TR2_OK",,aCpoBrw,,cMarca,{ aPosGetD[1], aPosGetD[2], aPosGetD[3], aPosGetD[4] },"( '" + aListDP[oListDP:nAt][1] + aDiaSemana[3] + "')","( '" + aListDP[oListDP:nAt][1] + aDiaSemana[3] + "')",oFolderOutros:aDialogs[3])
	
	oMark1Quarta:oBrowse:Refresh()
	oMark1Quarta:bAval               := { || AC060DPMAR(cMarca,@oMark1Quarta) }
	oMark1Quarta:oBrowse:lhasMark    := .T.
	oMark1Quarta:oBrowse:lCanAllmark := .F.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ MarkBrowse com as dependencias que podem ser feitas na Quinta-feira.     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oMark1Quinta := MsSelect():New("TR2","TR2_OK",,aCpoBrw,,cMarca,{ aPosGetD[1], aPosGetD[2], aPosGetD[3], aPosGetD[4] },"( '" + aListDP[oListDP:nAt][1] + aDiaSemana[4] + "')","( '" + aListDP[oListDP:nAt][1] + aDiaSemana[4] + "')",oFolderOutros:aDialogs[4])
	
	oMark1Quinta:oBrowse:Refresh()
	oMark1Quinta:bAval               := { || AC060DPMAR(cMarca,@oMark1Quinta) }
	oMark1Quinta:oBrowse:lhasMark    := .T.
	oMark1Quinta:oBrowse:lCanAllmark := .F.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ MarkBrowse com as dependencias que podem ser feitas na Sexta-feira.      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oMark1Sexta := MsSelect():New("TR2","TR2_OK",,aCpoBrw,,cMarca,{ aPosGetD[1], aPosGetD[2], aPosGetD[3], aPosGetD[4] },"( '" + aListDP[oListDP:nAt][1] + aDiaSemana[5] + "')","( '" + aListDP[oListDP:nAt][1] + aDiaSemana[5] + "')",oFolderOutros:aDialogs[5])
	
	oMark1Sexta:oBrowse:Refresh()
	oMark1Sexta:bAval               := { || AC060DPMAR(cMarca,@oMark1Sexta) }
	oMark1Sexta:oBrowse:lhasMark    := .T.
	oMark1Sexta:oBrowse:lCanAllmark := .F.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ MarkBrowse com as dependencias que podem ser feitas no Sabado.           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oMark1Sabado := MsSelect():New("TR2","TR2_OK",,aCpoBrw,,cMarca,{ aPosGetD[1], aPosGetD[2], aPosGetD[3], aPosGetD[4] },"( '" + aListDP[oListDP:nAt][1] + aDiaSemana[6] + "')","( '" + aListDP[oListDP:nAt][1] + aDiaSemana[6] + "')",oFolderOutros:aDialogs[6])
	
	oMark1Sabado:oBrowse:Refresh()
	oMark1Sabado:bAval               := { || AC060DPMAR(cMarca,@oMark1Sabado) }
	oMark1Sabado:oBrowse:lhasMark    := .T.
	oMark1Sabado:oBrowse:lCanAllmark := .F.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ MarkBrowse com as dependencias que podem ser feitas no Domingo.          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oMark1Domingo := MsSelect():New("TR2","TR2_OK",,aCpoBrw,,cMarca,{ aPosGetD[1], aPosGetD[2], aPosGetD[3], aPosGetD[4] },"( '" + aListDP[oListDP:nAt][1] + aDiaSemana[7] + "')","( '" + aListDP[oListDP:nAt][1] + aDiaSemana[7] + "')",oFolderOutros:aDialogs[7])
	
	oMark1Domingo:oBrowse:Refresh()
	oMark1Domingo:bAval               := { || AC060DPMAR(cMarca,@oMark1Domingo) }
	oMark1Domingo:oBrowse:lhasMark    := .T.
	oMark1Domingo:oBrowse:lCanAllmark := .F.
	
	ACTIVATE MSDIALOG oDlgOutros ON INIT EnchoiceBar(oDlgOutros, { || nOpca := 1, oDlgOutros:End() }, { || oDlgOutros:End() })
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Le os registros marcados do Arquivo de Trabalho TR2.                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	nRegAnt := TRB->(Recno())
	
	TR2->(dbSetOrder(2))
	TR2->(dbSeek(cMarca))
	
	While ! TR2->(Eof()) .And. TR2->TR2_OK == cMarca
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza a grade curricular do aluno com as disciplinas selecionadas.    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpca == 1
			RecLock("TRB", .T.)
			TRB->TRB_OK     := cMarca
			TRB->TRB_CODCUR  := cCurso
			TRB->TRB_PERLET := cPerLet
			TRB->TRB_HABILI := cHabilitacao
			TRB->TRB_TURMA  := cTurma
			TRB->TRB_DISCIP := TR2->TR2_DISCIP
			TRB->TRB_DDISCI := Posicione("JAE",1,xFilial("JAE") + TR2->TR2_DISCIP,"JAE_DESC")
			TRB->TRB_CODLOC := TR2->TR2_CODLOC
			TRB->TRB_DLOCAL := Posicione("JA3",1,xFilial("JA3")+TR2->TR2_CODLOC,"JA3_DESLOC")
			TRB->TRB_CODPRE := TR2->TR2_CODPRE
			TRB->TRB_ANDAR  := TR2->TR2_ANDAR
			TRB->TRB_DPREDI := Posicione("JA4",1,xFilial("JA4")+TR2->TR2_CODLOC+TR2->TR2_CODPRE+TR2->TR2_ANDAR,"JA4_DESPRE")
			TRB->TRB_CODSAL := TR2->TR2_CODSAL
			TRB->TRB_DSALA  := Posicione("JA5",1,xFilial("JA5")+TR2->TR2_CODLOC+TR2->TR2_CODPRE+TR2->TR2_ANDAR+TR2->TR2_CODSAL,"JA5_DESCSA")
			TRB->TRB_SITDIS := TR2->TR2_SITDIS
			TRB->TRB_DSITDI := Tabela("F3", TR2->TR2_SITDIS, .F.)
			TRB->TRB_TPDISC := "2"  // Tipo da Disciplina : 1=Obrigatoria;2=Optativa
			TRB->TRB_SITUAC := if(cJBETIPO$"25" .and. TR2->TR2_SITDIS==cSitREG,"A","1")  				// 1=Cursando;2=Aprovado;etc.
			TRB->TRB_DESSIT := AcaX3Combo("JC7_SITUAC",TRB->TRB_SITUAC)
			TRB->TRB_DIASEM := TR2->TR2_DIASEM
			TRB->TRB_CODHOR := TR2->TR2_CODHOR
			TRB->TRB_HORA1  := TR2->TR2_HORA1
			TRB->TRB_HORA2  := TR2->TR2_HORA2
			TRB->TRB_CODPRF := TR2->TR2_CODPRF
			TRB->TRB_CODPR2 := TR2->TR2_CODPR2
			TRB->TRB_CODPR3 := TR2->TR2_CODPR3
			TRB->TRB_CODPR4 := TR2->TR2_CODPR4
			TRB->TRB_CODPR5 := TR2->TR2_CODPR5
			TRB->TRB_CODPR6 := TR2->TR2_CODPR6
			TRB->TRB_CODPR7 := TR2->TR2_CODPR7
			TRB->TRB_CODPR8 := TR2->TR2_CODPR8
			TRB->TRB_NOMPRF := AcNomeProf(TR2->TR2_CODPRF)//Posicione("SRA",1,xFilial("SRA") + TR2->TR2_CODPRF,"RA_NOME")
			TRB->TRB_NOMPR2 := AcNomeProf(TR2->TR2_CODPR2)//Posicione("SRA",1,xFilial("SRA") + TR2->TR2_CODPR2,"RA_NOME")
			TRB->TRB_NOMPR3 := AcNomeProf(TR2->TR2_CODPR3)//Posicione("SRA",1,xFilial("SRA") + TR2->TR2_CODPR3,"RA_NOME")
			TRB->TRB_NOMPR4 := AcNomeProf(TR2->TR2_CODPR4)//Posicione("SRA",1,xFilial("SRA") + TR2->TR2_CODPR4,"RA_NOME")
			TRB->TRB_NOMPR5 := AcNomeProf(TR2->TR2_CODPR5)//Posicione("SRA",1,xFilial("SRA") + TR2->TR2_CODPR5,"RA_NOME")
			TRB->TRB_NOMPR6 := AcNomeProf(TR2->TR2_CODPR6)//Posicione("SRA",1,xFilial("SRA") + TR2->TR2_CODPR6,"RA_NOME")
			TRB->TRB_NOMPR7 := AcNomeProf(TR2->TR2_CODPR7)//Posicione("SRA",1,xFilial("SRA") + TR2->TR2_CODPR7,"RA_NOME")
			TRB->TRB_NOMPR8 := AcNomeProf(TR2->TR2_CODPR8)//Posicione("SRA",1,xFilial("SRA") + TR2->TR2_CODPR8,"RA_NOME")
			TRB->TRB_OUTCUR := TR2->TR2_CURSO
			TRB->TRB_DOUTC  := Posicione("JAH",1,xFilial("JAH") + TR2->TR2_CURSO,"JAH_DESC")
			TRB->TRB_OUTPER := TR2->TR2_PERLET
			TRB->TRB_OUTHAB := TR2->TR2_HABILI
			TRB->TRB_OUTTUR := TR2->TR2_TURMA
			TRB->TRB_CURORI := cCurso
			TRB->TRB_DISORI := TR2->TR2_DISORI
			TRB->TRB_SITORI := TR2->TR2_SITORI
			TRB->TRB_PERORI := TR2->TR2_PERORI
			TRB->TRB_HABORI := TR2->TR2_HABORI
			TRB->TRB_TURORI := TR2->TR2_TURORI
			// atualiza a modalidade da disciplina matriculada na dp
			if JBL->(FieldPos("JBL_MODALI") ) > 0 
				TRB->TRB_MODALI := TR2->TR2_MODALI + " - " + Tabela("FH",TR2->TR2_MODALI, .F.)   // modalidade + descricao
			endif 
			
			If lSubTurma
				TRB->TRB_SUBTUR := TR2->TR2_SUBTUR
			EndIf

			// Acrescentei o ITEM - LRC - 02/05/2006
			TRB->TRB_ITEM := TR2->TR2_ITEM
			
			TRB->(MsUnLock())
			
			if aScan( aSitDisc, {|x| x[1] == TRB->TRB_DISCIP } ) == 0
				aAdd( aSitDisc, { TRB->TRB_DISCIP, TRB->TRB_SITUAC } )
			endif
		EndIf
		TR2->(dbSkip())
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Limpa o arquivo de Dependências³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TR2->(__dbZap())
	
	TRB->(dbGoTo(nRegAnt))
	
EndIf

oFolderGrade:SetOption(1)

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060MDDIA  ³ Autor ³ Marcos Cesar       ³ Data ³ 15/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida a troca de folders na Grade Curricular.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC060MDDIA(ExpN1,ExpN2,ExpO1,ExpO2,ExpA1)                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Opcao do aRotina.                                  ³±±
±±³          ³ ExpN2 = Pasta do Folder que esta posicionada.              ³±±
±±³          ³ ExpO1 = Objeto da Dialog da Grade Curricular.              ³±±
±±³          ³ ExpO2 = Objeto do Folder da Grade Curricular.              ³±±
±±³          ³ ExpA1 = Array com os dias da semana de cada Folder.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC060MDDIA(nIndo, nEstou, oDlgGrade, oFolderGrade, aDiaSemana, oMarkSegunda, oMarkTerca, oMarkQuarta, oMarkQuinta, oMarkSexta, oMarkSabado, oMarkDomingo)

Local lRet    := .t.
Local aAreaTRB := TRB->(GetArea())

TRB->(dbSetOrder(4))
If !TRB->(dbSeek(aDiaSemana[nIndo]))
	Help(" ", 1, "ACAA180_03")	//	Nao existe aula prevista para este dia
	lRet := .f.
	TRB->(RestArea(aAreaTRB))
Else
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza os objetos.                                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	TRB->(dbSetOrder(1))
	TRB->(dbGoTop())
	
	If nIndo == 1
		oMarkSegunda:oBrowse:SetFilter("TRB_CODCUR + TRB_PERLET + TRB_HABILI + TRB_TURMA + TRB_DIASEM",cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[1],cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[1])
		oMarkSegunda:oBrowse:Default()
		oMarkSegunda:oBrowse:Refresh()
		
	ElseIf nIndo == 2
		oMarkTerca:oBrowse:SetFilter("TRB_CODCUR + TRB_PERLET + TRB_HABILI + TRB_TURMA + TRB_DIASEM",cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[2],cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[2])
		oMarkTerca:oBrowse:Default()
		oMarkTerca:oBrowse:Refresh()
		
	ElseIf nIndo == 3
		oMarkQuarta:oBrowse:SetFilter("TRB_CODCUR + TRB_PERLET + TRB_HABILI + TRB_TURMA + TRB_DIASEM",cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[3],cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[3])
		oMarkQuarta:oBrowse:Default()
		oMarkQuarta:oBrowse:Refresh()
		
	ElseIf nIndo == 4
		oMarkQuinta:oBrowse:SetFilter("TRB_CODCUR + TRB_PERLET + TRB_HABILI + TRB_TURMA + TRB_DIASEM",cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[4],cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[4])
		oMarkQuinta:oBrowse:Default()
		oMarkQuinta:oBrowse:Refresh()
		
	ElseIf nIndo == 5
		oMarkSexta:oBrowse:SetFilter("TRB_CODCUR + TRB_PERLET + TRB_HABILI + TRB_TURMA + TRB_DIASEM",cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[5],cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[5])
		oMarkSexta:oBrowse:Default()
		oMarkSexta:oBrowse:Refresh()
		
	ElseIf nIndo == 6
		oMarkSabado:oBrowse:SetFilter("TRB_CODCUR + TRB_PERLET + TRB_HABILI + TRB_TURMA + TRB_DIASEM",cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[6],cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[6])
		oMarkSabado:oBrowse:Default()
		oMarkSabado:oBrowse:Refresh()
		
	ElseIf nIndo == 7
		oMarkDomingo:oBrowse:SetFilter("TRB_CODCUR + TRB_PERLET + TRB_HABILI + TRB_TURMA + TRB_DIASEM",cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[7],cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[7])
		oMarkDomingo:oBrowse:Default()
		oMarkDomingo:oBrowse:Refresh()
	EndIf
	
	oFolderGrade:Refresh()
	oDlgGrade:Refresh()
	
EndIf

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060OUTRO    ³ Autor ³ Marcos Cesar     ³ Data ³ 17/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Mostra as outras grades curriculares, permitindo ao aluno  ³±±
±±³          ³ escolher uma disciplina p/ incluir na sua Grade Curricular.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC060OUTRO(ExpA1,ExpC1)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 : Array com os dias da semana.                       ³±±
±±³          ³ ExpC1 : Marca da MsSelect.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function AC060OUTRO(aDiaSemana,cMarca,cCompl,nOpc)

Local aSize         := MsAdvSize( .T. )
Local aObjects      := {}
Local aInfo         := {}
Local aMarcaTR1     := {}
Local cOutroCurso   := ""
Local nA            := 0
Local nOpca         := 0
Local nRegTRB       := TRB->(Recno())
Local nVolt 		:= 0
Local cText			:= ""
Local aListBKP		:= {}
Local oDlgOutros
Local oFolderOutros
Local oMark1Segunda
Local oMark1Terca
Local oMark1Quarta
Local oMark1Quinta
Local oMark1Sexta
Local oMark1Sabado
Local oMark1Domingo
Local oListCursos
Local oSay
Local oValid
Local lIsOutCur
Local nRecTR1  


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Configura variaveis do Objeto Folder.                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aTitles := {  STR0039,;  //"Segunda"
					STR0040,;  //"Terça"
					STR0041,;  //"Quarta"
					STR0042,;  //"Quinta"
					STR0043,;  //"Sexta"
					STR0044,;  //"Sábado"
					STR0045 }  //"Domingo"

Local aPages := {"HEADER","HEADER","HEADER","HEADER","HEADER","HEADER","HEADER"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define os campos que serao mostrados na MsSelect das outras Grades Curri-³
//³ culares.                                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCpoBrw := {	{ "TR1_OK",, " "         , " "    },;
					{ "TR1_HORA1" ,, STR0082, "99:99" },; //"Hora 1"
					{ "TR1_HORA2" ,, STR0083, "99:99" },; //"Hora 2"
					{ "TR1_DISCIP",, STR0084, "@!"    },; //"Disciplina"
					{ "TR1_DDISCI",, STR0046, "@!"    },; //"Descrição"
					{ "TR1_SITDIS",, STR0058, "@!"    },; //"Situação"
					{ "TR1_DSITDI",, STR0046, "@!"    },; //"Descrição"
					{ "TR1_CODPRF",, STR0085, "@!"    },; //"Professor"
					{ "TR1_NOMPRF",, STR0086, "@!"    },; //"Nome"
					{ "TR1_CODPR2",, STR0085, "@!"    },; //"Professor"
					{ "TR1_NOMPR2",, STR0086, "@!"    },; //"Nome"
					{ "TR1_CODPR3",, STR0085, "@!"    },; //"Professor"
					{ "TR1_NOMPR3",, STR0086, "@!"    },; //"Nome"
					{ "TR1_CODPR4",, STR0085, "@!"    },; //"Professor"
					{ "TR1_NOMPR4",, STR0086, "@!"    },; //"Nome"
					{ "TR1_CODPR5",, STR0085, "@!"    },; //"Professor"
					{ "TR1_NOMPR5",, STR0086, "@!"    },; //"Nome"
					{ "TR1_CODPR6",, STR0085, "@!"    },; //"Professor"
					{ "TR1_NOMPR6",, STR0086, "@!"    },; //"Nome"
					{ "TR1_CODPR7",, STR0085, "@!"    },; //"Professor"
					{ "TR1_NOMPR7",, STR0086, "@!"    },; //"Nome"
					{ "TR1_CODPR8",, STR0085, "@!"    },; //"Professor"
					{ "TR1_NOMPR8",, STR0086, "@!"    } } //"Nome"                                             
					
Private cCodDisc	:= Space(TamSx3("JAE_CODIGO")[1])    // Para utilizar numa funcao chamada no SXB
Private aListOutFil	:= aClone( aListOutGrd )
Private aRet		
if JBL->(FieldPos("JBL_MODALI")) > 0
	aAdd( aCpoBrw, { "TR1_MODALI",, "Modalidade", "@!"    } ) //"Modalidade"
endif

If lSubTurma
	Aadd( aCpoBrw, { "TR1_SUBTUR",, "Sub Turma", "@!"    } )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula as dimensoes dos objetos.                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd( aObjects, { 315, 50,.T.,.T. } )
Aadd( aObjects, { 100,100,.T.,.T.,.T. } )

aInfo    := { aSize[1],aSize[2],aSize[3],aSize[4], 3, 3 }
aPosObj  := MsObjSize( aInfo, aObjects,.T. )
aPosGetD := { 5, 5, aPosObj[ 2, 4 ] - 18, aPosObj[ 2, 3 ] - 8 }

// Joga o início da ListBox para 15 pixels abaixo para nao sobrepor o combobox de filtro
aPosObj[1,3] -= 15

TR1->(dbSetOrder(1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dialog principal das outras Grades Curriculares.                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlgOutros TITLE STR0048+cCompl FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL  //"Outras Grades Curriculares"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a ListBox com todos os cursos disponiveis.                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lOutGrd
	aListBKP	:= aListOutGrd
	AC060GROUT(M->JA2_NUMRA,lMatricula,nOpc,nil,'OUTGRD060')
	aListOutFil	:= aClone( aListOutGrd )
	@ 30,05 LISTBOX oListCursos VAR cOutroCurso Fields HEADER " " SIZE aPosObj[1,4]-5,aPosObj[1,3]-15 NOSCROLL OF oDlgOutros PIXEL	//"Curso"###"Descrição"###"Período Letivo"###"Turno"###"Descrição"###"Turma"###"Unidade"###"Descrição"
	aRet	:= ExecBlock("OUTGRD060", .F., .F., { 2, {STR0053, STR0046, STR0059, STR0060, STR0046, STR0055, STR0061, STR0046, STR0105, STR0106} } )  // Cria as colunas e apresente como quiser!
	oListCursos:aHeaders := aRet
	oListCursos:blDblClick := {|| AC060OUTGR(oListCursos:nAt, @oFolderOutros, aDiaSemana, aListOutFil, aRet  ) }
	oListCursos:bChange := { || oFolderOutros:SetOption(1) }
	oListCursos:SetArray(aListOutFil)
	IF LEN(aListOutFil) > 0
		cText	:= " { || { "
		for nVolt := 1 to len(aListOutFil[1])
			cText	+= " aListOutFil[oListCursos:nAt,"+alltrim(str(nVolt))+"], "
		next
		cText	:= substr(cText,1,len(cText)-2)+" }}  "
		oListCursos:bLine := &(cText)
	ENDIF
else
	@ 30,05 LISTBOX oListCursos VAR cOutroCurso Fields HEADER STR0053, STR0046, STR0059, STR0060, STR0046, STR0055, STR0061, STR0046, STR0105, STR0106 SIZE aPosObj[1,4]-5,aPosObj[1,3]-15 NOSCROLL OF oDlgOutros PIXEL
	aRet := oListCursos:aHeaders
	oListCursos:blDblClick := {|| AC060OUTGR(oListCursos:nAt, @oFolderOutros, aDiaSemana, aListOutFil,  aRet  ) }
	oListCursos:bChange := { || oFolderOutros:SetOption(1) }

	oListCursos:SetArray(aListOutFil)
	oListCursos:bLine := { || { aListOutFil[oListCursos:nAt,1]	,;	// Codigo do Curso
								aListOutFil[oListCursos:nAt,2]	,;								// Descricao do Curso
								aListOutFil[oListCursos:nAt,3]	,;								// Codigo do Periodo Letivo
								aListOutFil[oListCursos:nAt,9]	,;								// Codigo da Habilitacao
								aListOutFil[oListCursos:nAt,10]	,;								// Descricao da Habilitacao
								aListOutFil[oListCursos:nAt,4]	,;								// Codigo do Turno
								aListOutFil[oListCursos:nAt,5]	,;								// Descricao do Turno
								aListOutFil[oListCursos:nAt,6]	,;								// Turma
								aListOutFil[oListCursos:nAt,7]	,;								// Codigo da Unidade
								aListOutFil[oListCursos:nAt,8]}}								// Descricao da Unidade
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o combo para selecao do tipo do curso para outras grades curriculares ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSay := TSay():Create(oDlgOutros)
oSay:cName := "oSay"
oSay:cCaption := STR0130		// "Selecione o tipo de curso: "
oSay:nLeft := oDlgOutros:nWidth -  (oDlgOutros:nWidth-4)
oSay:nTop := 30
oSay:nWidth := 160
oSay:nHeight := 17
oSay:lShowHint := .F.
oSay:lReadOnly := .F.
oSay:Align := 0
oSay:lVisibleControl := .T.
oSay:lWordWrap := .F.
oSay:lTransparent := .F.

oValid := TComboBox():Create(oDlgOutros)
oValid:cName := "oValid"
oValid:cCaption := ""
oValid:nLeft := oDlgOutros:nWidth - (oDlgOutros:nWidth-126)  // 162
oValid:nTop := 28
oValid:nWidth := 150
oValid:nHeight := 21
oValid:lShowHint := .F.
oValid:lReadOnly := .F.
oValid:Align := 0							
oValid:nAt := 1
oValid:bSetGet := {|| AC060FilOutGr( @oListCursos, @oValid, oDlgOutros, nOpc, @oFolderOutros, cCodDisc, aRet ) }
oValid:lVisibleControl := .T.
oValid:aItems := { STR0131, STR0132 } // "Todos os cursos" ### "Pool de disciplinas"

@ 15,oDlgOutros:nWidth - (oDlgOutros:nWidth-167) SAY STR0184 SIZE 38,8 OF oDlgOutros   PIXEL // "Cod. Disciplina"
@ 15,oDlgOutros:nWidth - (oDlgOutros:nWidth-204) MSGET cCodDisc SIZE 41,7 OF oDlgOutros PIXEL F3 "J16" VALID ( Vazio() .or. ( ExistCpo("JAE", cCodDisc, 1 ) .and. AC060FilOutGr( @oListCursos, oValid, oDlgOutros, nOpc, @oFolderOutros, cCodDisc, aRet ) ) )
//AC060FilOutGr( @aListOutFil, @oListCursos, oValid, oDlgOutros, nOpc, @oFolderOutros, cCodDisc )
		
@ 15,oDlgOutros:nWidth - (oDlgOutros:nWidth-267) SAY STR0148 SIZE 38,8 OF oDlgOutros  PIXEL  //"Descrição "
@ 15,oDlgOutros:nWidth - (oDlgOutros:nWidth-300) MSGET if(!Empty(cCodDisc),Posicione("JAE",1,xFilial("JAE")+cCodDisc,"JAE_DESC"),Space(TamSX3("JAE_DESC")[1])) SIZE 100,7 OF oDlgOutros PIXEL WHEN .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o Objeto Folder.                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oFolderOutros := TFolder():New( aPosObj[2,1],aPosObj[2,2],aTitles,aPages,oDlgOutros,,,,.T.,.T.,aPosObj[2,3],aPosObj[2,4])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Consistencia a cada mudanca de pasta do Objeto Folder                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oFolderOutros:bSetOption := { |nAtu| AC060MDOUT(nAtu, oFolderOutros:nOption, @oDlgOutros, @oFolderOutros, aDiaSemana, @oMark1Segunda, @oMark1Terca, @oMark1Quarta, @oMark1Quinta, @oMark1Sexta, @oMark1Sabado, @oMark1Domingo, aListOutFil[oListCursos:nAt][ascan(aRet,STR0053)], aListOutFil[oListCursos:nAt][ascan(aRet,STR0059)], aListOutFil[oListCursos:nAt][ascan(aRet,STR0105)], aListOutFil[oListCursos:nAt][ascan(aRet,STR0055)])}

For nA := 1 To Len(oFolderOutros:aDialogs)
	oFolderOutros:aDialogs[nA]:oFont := oDlgOutros:oFont
Next nA  

If Empty(aListOutFil)
	aAdd(aListOutFil, {	Space(TamSX3("JBK_CODCUR")[1]) 	,;  // Codigo do Curso
						Space(TamSX3("JAH_DESC")[1])  	,;  // Descricao do Curso
						Space(TamSX3("JBK_PERLET")[1]) 	,;  // Codigo do Periodo Letivo
						Space(TamSX3("JAH_TURNO")[1])  	,;  // Codigo do Turno
						Space(TamSX3("JAH_DTURNO")[1]) 	,;  // Descricao do Turno
						Space(TamSX3("JBK_TURMA")[1])  	,;  // Turma
						Space(TamSX3("JAH_UNIDAD")[1]) 	,;  // Codigo da Unidade
						Space(TamSX3("JAH_DUNID")[1])	,;  // Descricao da Unidade
						Space(TamSX3("JBK_HABILI")[1]) 	,;  // Codigo da Habilitacao
						Space(TamSX3("JDK_DESC")[1])})  	// Descricao da Habilitacao
		if lOutGrd
			aRet	:= ExecBlock("OUTGRD060", .F., .F., { 1, aListOutFil } )  // Inicializa o array, caso esteja vazio.
			aListOutFil := aRet	
		endif
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MarkBrowse com a grade curricular do curso na Segunda-feira.             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMark1Segunda := MsSelect():New("TR1","TR1_OK",,aCpoBrw,,cMarca,{ aPosGetD[1], aPosGetD[2], aPosGetD[3], aPosGetD[4] },"( '" + aListOutFil[oListCursos:nAt][ascan(aRet,STR0053)] + aListOutFil[oListCursos:nAt][ascan(aRet,STR0059)] + aListOutFil[oListCursos:nAt][ascan(aRet,STR0105)] + aListOutFil[oListCursos:nAt][ascan(aRet,STR0055)] + aDiaSemana[1] + "')","( '" + aListOutFil[oListCursos:nAt][ascan(aRet,STR0053)] + aListOutFil[oListCursos:nAt][ascan(aRet,STR0059)] + aListOutFil[oListCursos:nAt][ascan(aRet,STR0105)]  + aListOutFil[oListCursos:nAt][ascan(aRet,STR0055)] + aDiaSemana[1] + "')",oFolderOutros:aDialogs[1])

oMark1Segunda:oBrowse:Refresh()
oMark1Segunda:bAval               := { || AC060OUTMR(cMarca,@oMark1Segunda) }
oMark1Segunda:oBrowse:lhasMark    := .T.
oMark1Segunda:oBrowse:lCanAllmark := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MarkBrowse com a grade curricular do curso na Terca-feira.               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMark1Terca := MsSelect():New("TR1","TR1_OK",,aCpoBrw,,cMarca,{ aPosGetD[1], aPosGetD[2], aPosGetD[3], aPosGetD[4] },"( '" + aListOutFil[oListCursos:nAt][ascan(aRet,STR0053)] + aListOutFil[oListCursos:nAt][ascan(aRet,STR0059)] + aListOutFil[oListCursos:nAt][ascan(aRet,STR0105)] + aListOutFil[oListCursos:nAt][ascan(aRet,STR0055)] + aDiaSemana[2] + "')","( '" + aListOutFil[oListCursos:nAt][ascan(aRet,STR0053)] + aListOutFil[oListCursos:nAt][ascan(aRet,STR0059)] + aListOutFil[oListCursos:nAt][ascan(aRet,STR0105)]  + aListOutFil[oListCursos:nAt][ascan(aRet,STR0055)] + aDiaSemana[2] + "')",oFolderOutros:aDialogs[2])

oMark1Terca:oBrowse:Refresh()
oMark1Terca:bAval               := { || AC060OUTMR(cMarca,@oMark1Terca) }
oMark1Terca:oBrowse:lhasMark    := .T.
oMark1Terca:oBrowse:lCanAllmark := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MarkBrowse com a grade curricular do curso na Quarta-feira.              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMark1Quarta := MsSelect():New("TR1","TR1_OK",,aCpoBrw,,cMarca,{ aPosGetD[1], aPosGetD[2], aPosGetD[3], aPosGetD[4] },"( '" + aListOutFil[oListCursos:nAt][ascan(aRet,STR0053)] + aListOutFil[oListCursos:nAt][ascan(aRet,STR0059)] + aListOutFil[oListCursos:nAt][ascan(aRet,STR0105)] + aListOutFil[oListCursos:nAt][ascan(aRet,STR0055)] + aDiaSemana[3] + "')","( '" + aListOutFil[oListCursos:nAt][ascan(aRet,STR0053)] + aListOutFil[oListCursos:nAt][ascan(aRet,STR0059)] + aListOutFil[oListCursos:nAt][ascan(aRet,STR0105)]  + aListOutFil[oListCursos:nAt][ascan(aRet,STR0055)] + aDiaSemana[3] + "')",oFolderOutros:aDialogs[3])

oMark1Quarta:oBrowse:Refresh()
oMark1Quarta:bAval               := { || AC060OUTMR(cMarca,@oMark1Quarta) }
oMark1Quarta:oBrowse:lhasMark    := .T.
oMark1Quarta:oBrowse:lCanAllmark := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MarkBrowse com a grade curricular do curso na Quinta-feira.              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMark1Quinta := MsSelect():New("TR1","TR1_OK",,aCpoBrw,,cMarca,{ aPosGetD[1], aPosGetD[2], aPosGetD[3], aPosGetD[4] },"( '" + aListOutFil[oListCursos:nAt][ascan(aRet,STR0053)] + aListOutFil[oListCursos:nAt][ascan(aRet,STR0059)] + aListOutFil[oListCursos:nAt][ascan(aRet,STR0105)] + aListOutFil[oListCursos:nAt][ascan(aRet,STR0055)] + aDiaSemana[4] + "')","( '" + aListOutFil[oListCursos:nAt][ascan(aRet,STR0053)] + aListOutFil[oListCursos:nAt][ascan(aRet,STR0059)] + aListOutFil[oListCursos:nAt][ascan(aRet,STR0105)]  + aListOutFil[oListCursos:nAt][ascan(aRet,STR0055)] + aDiaSemana[4] + "')",oFolderOutros:aDialogs[4])

oMark1Quinta:oBrowse:Refresh()
oMark1Quinta:bAval               := { || AC060OUTMR(cMarca,@oMark1Quinta) }
oMark1Quinta:oBrowse:lhasMark    := .T.
oMark1Quinta:oBrowse:lCanAllmark := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MarkBrowse com a grade curricular do curso na Sexta-feira.               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMark1Sexta := MsSelect():New("TR1","TR1_OK",,aCpoBrw,,cMarca,{ aPosGetD[1], aPosGetD[2], aPosGetD[3], aPosGetD[4] },"( '" + aListOutFil[oListCursos:nAt][ascan(aRet,STR0053)] + aListOutFil[oListCursos:nAt][ascan(aRet,STR0059)] + aListOutFil[oListCursos:nAt][ascan(aRet,STR0105)] + aListOutFil[oListCursos:nAt][ascan(aRet,STR0055)] + aDiaSemana[5] + "')","( '" + aListOutFil[oListCursos:nAt][ascan(aRet,STR0053)] + aListOutFil[oListCursos:nAt][ascan(aRet,STR0059)] + aListOutFil[oListCursos:nAt][ascan(aRet,STR0105)]  + aListOutFil[oListCursos:nAt][ascan(aRet,STR0055)] + aDiaSemana[5] + "')",oFolderOutros:aDialogs[5])

oMark1Sexta:oBrowse:Refresh()
oMark1Sexta:bAval               := { || AC060OUTMR(cMarca,@oMark1Sexta) }
oMark1Sexta:oBrowse:lhasMark    := .T.
oMark1Sexta:oBrowse:lCanAllmark := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MarkBrowse com a grade curricular do curso no Sabado.                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMark1Sabado := MsSelect():New("TR1","TR1_OK",,aCpoBrw,,cMarca,{ aPosGetD[1], aPosGetD[2], aPosGetD[3], aPosGetD[4] },"( '" + aListOutFil[oListCursos:nAt][ascan(aRet,STR0053)] + aListOutFil[oListCursos:nAt][ascan(aRet,STR0059)] + aListOutFil[oListCursos:nAt][ascan(aRet,STR0105)] + aListOutFil[oListCursos:nAt][ascan(aRet,STR0055)] + aDiaSemana[6] + "')","( '" + aListOutFil[oListCursos:nAt][ascan(aRet,STR0053)] + aListOutFil[oListCursos:nAt][ascan(aRet,STR0059)] + aListOutFil[oListCursos:nAt][ascan(aRet,STR0105)]  + aListOutFil[oListCursos:nAt][ascan(aRet,STR0055)] + aDiaSemana[6] + "')",oFolderOutros:aDialogs[6])

oMark1Sabado:oBrowse:Refresh()
oMark1Sabado:bAval               := { || AC060OUTMR(cMarca,@oMark1Sabado) }
oMark1Sabado:oBrowse:lhasMark    := .T.
oMark1Sabado:oBrowse:lCanAllmark := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MarkBrowse com a grade curricular do curso no Domingo.                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMark1Domingo := MsSelect():New("TR1","TR1_OK",,aCpoBrw,,cMarca,{ aPosGetD[1], aPosGetD[2], aPosGetD[3], aPosGetD[4] },"( '" + aListOutFil[oListCursos:nAt][ascan(aRet,STR0053)] + aListOutFil[oListCursos:nAt][ascan(aRet,STR0059)] + aListOutFil[oListCursos:nAt][ascan(aRet,STR0105)] + aListOutFil[oListCursos:nAt][ascan(aRet,STR0055)] + aDiaSemana[7] + "')","( '" + aListOutFil[oListCursos:nAt][ascan(aRet,STR0053)] + aListOutFil[oListCursos:nAt][ascan(aRet,STR0059)] + aListOutFil[oListCursos:nAt][ascan(aRet,STR0105)]  + aListOutFil[oListCursos:nAt][ascan(aRet,STR0055)] + aDiaSemana[7] + "')",oFolderOutros:aDialogs[7])

oMark1Domingo:oBrowse:Refresh()
oMark1Domingo:bAval               := { || AC060OUTMR(cMarca,@oMark1Domingo) }
oMark1Domingo:oBrowse:lhasMark    := .T.
oMark1Domingo:oBrowse:lCanAllmark := .F.

ACTIVATE MSDIALOG oDlgOutros ON INIT EnchoiceBar(oDlgOutros, { || nOpca := 1, If(AC060VLDIS(cMarca,nOpc), oDlgOutros:End(), nOpca := 0) }, { || oDlgOutros:End() })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Le os registros marcados do Arquivo de Trabalho TR1.                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TR1->(dbSetOrder(2))
TR1->(dbSeek(cMarca))

While ! TR1->(Eof()) .And. TR1->TR1_OK == cMarca
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o array com o Recno do registro.                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aMarcaTR1, TR1->(Recno()))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o Arquivo de Trabalho TRB.                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpca == 1
		lIsOutCur := TR1->(TR1_CURSO+TR1_PERLET+TR1_HABILI+TR1_TURMA) <> cCurso+cPerLet+cHabilitacao+cTurma
		
		RecLock("TRB", .T.)
		TRB->TRB_OK     := cMarca
		TRB->TRB_CODCUR  := cCurso
		TRB->TRB_PERLET := cPerLet
		TRB->TRB_HABILI := cHabilitacao
		TRB->TRB_TURMA  := cTurma
		TRB->TRB_DISCIP := TR1->TR1_DISCIP
		TRB->TRB_DDISCI := Posicione("JAE",1,xFilial("JAE") + TR1->TR1_DISCIP,"JAE_DESC")
		TRB->TRB_CODLOC := TR1->TR1_CODLOC
		TRB->TRB_DLOCAL := Posicione("JA3",1,xFilial("JA3")+TR1->TR1_CODLOC,"JA3_DESLOC")
		TRB->TRB_CODPRE := TR1->TR1_CODPRE
		TRB->TRB_ANDAR  := TR1->TR1_ANDAR
		TRB->TRB_DPREDI := Posicione("JA4",1,xFilial("JA4")+TR1->TR1_CODLOC+TR1->TR1_CODPRE+TR1->TR1_ANDAR,"JA4_DESPRE")
		TRB->TRB_CODSAL := TR1->TR1_CODSAL
		TRB->TRB_DSALA  := Posicione("JA5",1,xFilial("JA5")+TR1->TR1_CODLOC+TR1->TR1_CODPRE+TR1->TR1_ANDAR+TR1->TR1_CODSAL,"JA5_DESCSA")
		TRB->TRB_SITDIS := TR1->TR1_SITDIS
		TRB->TRB_DSITDI := Tabela("F3", TR1->TR1_SITDIS, .F.)
		TRB->TRB_TPDISC := "2"  // Tipo da Disciplina : 1=Obrigatoria;2=Optativa
		TRB->TRB_SITUAC := if(cJBETIPO$"25" .and. TR1->TR1_SITDIS==cSitREG,"A", "1")  // Situacao da Discip.: 1=Cursando;2=Aprovado;etc.
		TRB->TRB_DESSIT := AcaX3Combo("JC7_SITUAC",TRB->TRB_SITUAC)
		TRB->TRB_DIASEM := TR1->TR1_DIASEM
		TRB->TRB_CODHOR := TR1->TR1_CODHOR
		TRB->TRB_HORA1  := TR1->TR1_HORA1
		TRB->TRB_HORA2  := TR1->TR1_HORA2
		TRB->TRB_CODPRF := TR1->TR1_CODPRF
		TRB->TRB_CODPR2 := TR1->TR1_CODPR2
		TRB->TRB_CODPR3 := TR1->TR1_CODPR3
		TRB->TRB_CODPR4 := TR1->TR1_CODPR4
		TRB->TRB_CODPR5 := TR1->TR1_CODPR5
		TRB->TRB_CODPR6 := TR1->TR1_CODPR6
		TRB->TRB_CODPR7 := TR1->TR1_CODPR7
		TRB->TRB_CODPR8 := TR1->TR1_CODPR8
		TRB->TRB_NOMPRF := AcNomeProf(TR1->TR1_CODPRF)//Posicione("SRA",1,xFilial("SRA") + TR1->TR1_CODPRF,"RA_NOME")
		TRB->TRB_NOMPR2 := AcNomeProf(TR1->TR1_CODPR2)//Posicione("SRA",1,xFilial("SRA") + TR1->TR1_CODPR2,"RA_NOME")
		TRB->TRB_NOMPR3 := AcNomeProf(TR1->TR1_CODPR3)//Posicione("SRA",1,xFilial("SRA") + TR1->TR1_CODPR3,"RA_NOME")
		TRB->TRB_NOMPR4 := AcNomeProf(TR1->TR1_CODPR4)//Posicione("SRA",1,xFilial("SRA") + TR1->TR1_CODPR4,"RA_NOME")
		TRB->TRB_NOMPR5 := AcNomeProf(TR1->TR1_CODPR5)//Posicione("SRA",1,xFilial("SRA") + TR1->TR1_CODPR5,"RA_NOME")
		TRB->TRB_NOMPR6 := AcNomeProf(TR1->TR1_CODPR6)//Posicione("SRA",1,xFilial("SRA") + TR1->TR1_CODPR6,"RA_NOME")
		TRB->TRB_NOMPR7 := AcNomeProf(TR1->TR1_CODPR7)//Posicione("SRA",1,xFilial("SRA") + TR1->TR1_CODPR7,"RA_NOME")
		TRB->TRB_NOMPR8 := AcNomeProf(TR1->TR1_CODPR8)//Posicione("SRA",1,xFilial("SRA") + TR1->TR1_CODPR8,"RA_NOME")
		TRB->TRB_OUTCUR := If(lIsOutCur, TR1->TR1_CURSO , " ")
		TRB->TRB_DOUTC  := If(lIsOutCur, Posicione("JAH",1,xFilial("JAH") + TR1->TR1_CURSO,"JAH_DESC"), " ")
		TRB->TRB_OUTPER := If(lIsOutCur, TR1->TR1_PERLET, " ")
		TRB->TRB_OUTHAB := If(lIsOutCur, TR1->TR1_HABILI, " ")
		TRB->TRB_OUTTUR := If(lIsOutCur, TR1->TR1_TURMA , " ")
		
		if JBL->(FieldPos("JBL_MODALI") ) > 0 .and. JBL->(FieldPos("JBL_DMODAL") ) > 0
			TRB->TRB_MODALI := TR1->TR1_MODALI + " - " +  Tabela("FH",TR1->TR1_MODALI, .F.)   // modalidade + descricao
		endif 
		
		If lSubTurma
			TRB->TRB_SUBTUR := TR1->TR1_SUBTUR
		EndIf
		
		// Acrescentei o ITEM - LRC - 02/05/2006
		TRB->TRB_ITEM := TR1->TR1_ITEM

		TRB->(MsUnLock())
		
		if aScan( aSitDisc, {|x| x[1] == TRB->TRB_DISCIP } ) == 0
			aAdd( aSitDisc, { TRB->TRB_DISCIP, TRB->TRB_SITUAC } )
		endif
		
	EndIf
	TR1->(dbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desmarca os registros marcados do Arquivo de Trabalho TR1.               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nA := 1 To Len(aMarcaTR1)
	TR1->(dbGoto(aMarcaTR1[nA]))
	RecLock("TR1", .F.)
	TR1->TR1_OK := " "
	TR1->(MsUnLock())
Next nA

TRB->(dbGoTop())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Retorno da matriz correta³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

if lOutGrd
	aListOutGrd	:= aListBKP
endif
Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060OUTGR     ³ Autor ³ Marcos Cesar    ³ Data ³ 18/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria o Arquivo de Trabalho com a grade do curso selecionado³±±
±±³          ³ pelo usuario na ListBox.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC060OUTGR(ExpN1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Posicao atual na listbox, selecionada pelo usuario.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC060OUTGR(nPosListBox, oFolderOutros, aDiaSemana, aListOutFil, aHeaCamp)

oFolderOutros:SetOption(1)

Processa( {|| AC060FLGRD(nPosListBox, aDiaSemana, aListOutFil, aHeaCamp) } )

oFolderOutros:SetOption(1)

Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060FLGRD     ³ Autor ³Rafael Rodrigues ³ Data ³ 26/03/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Alimenta o TR1 com a grade de aulas do curso posicionado na³±±
±±³          ³ ListBox de cursos.                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC060FLGRD(nPosListBox, aDiaSemana, aListOutFil, aHeaCamp)

Local cOutCurso       := aListOutFil[nPosListBox][ascan(aHeaCamp,STR0053)]
Local cOutPerLet      := aListOutFil[nPosListBox][ascan(aHeaCamp,STR0059)]
Local cOutHabili      := aListOutFil[nPosListBox][ascan(aHeaCamp,STR0105)]
Local cOutTurma       := aListOutFil[nPosListBox][ascan(aHeaCamp,STR0055)]
Local cDisciplin     := ""
Local cCoRequisito    := ""
Local lVagas          := .F.
Local lGrava          := .F.
Local nElem1          := 0
Local nElem2          := 0
Local nElem			  := 0
Local aDiscProc := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array que armazena se a disciplina tem vaga disponivel e o codigo do co-  ³
//³ requisito. Estrutura :                                                    ³
//³                                                                           ³
//³ aArray[n][1] : Codigo da Disciplina                                       ³
//³ aArray[n][2] : Situacao da Disciplina                                     ³
//³ aArray[n][3] : Codigo do Co-requisito                                     ³
//³ aArray[n][4] : Situacao do Co-requisito                                   ³
//³ aArray[n][5] : Indica se tem vaga disponivel (.T.) ou nao (.F.)           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aDiscReserva := {}
Local cDiaSem := ''
Local cTipGrd := "1"

ProcRegua(7)	// 7 dias da semana

TR1->(dbSetOrder(1))
If ! TR1->(dbSeek(cOutCurso + cOutPerLet + cOutHabili + cOutTurma))
	
	JBL->(dbSetOrder(3))
	JBL->(dbSeek(xFilial("JBL") + cOutCurso + cOutPerLet + cOutHabili + cOutTurma ))
	
	JD2->( DBSetOrder(1) ) //JD2_FILIAL, JD2_CODCUR, JD2_PERLET, JD2_HABILI, JD2_TURMA, JD2_DIASEM, JD2_ITEM, JD2_DATA, JD2_AULA, R_E_C_N_O_, D_E_L_E_T_ 
	JAH->( DbSetOrder(1) ) //JAH_FILIAL, JAH_CODIGO, R_E_C_N_O_, D_E_L_E_T_
	JAH->( DBSeek( xFilial("JAH") + cOutCurso ) )
	JAF->( DBSetOrder(1) ) //JAF_FILIAL, JAF_COD, JAF_VERSAO, R_E_C_N_O_, D_E_L_E_T_
	JAF->( DBSeek( xFilial("JAF") + JAH->JAH_CURSO +  JAH->JAH_VERSAO ) )
	cTipGrd := if( JAF->( FieldPos( "JAF_TIPGRD" ) ) == 0, "1", JAF->JAF_TIPGRD ) //Retorno da escolha de Grade
	
	aDiscProc := {}
	
	While JBL->JBL_FILIAL == xFilial("JBL") .And. JBL->JBL_CODCUR == cOutCurso .And. JBL->JBL_PERLET == cOutPerLet .And. JBL->JBL_HABILI == cOutHabili .And. JBL->JBL_TURMA == cOutTurma .And. ! JBL->(Eof())
		
		if cDiaSem <> JBL->JBL_DIASEM
			cDiaSem := JBL->JBL_DIASEM
			IncProc(STR0063)	//"Selecionando grade de aulas do curso..."
		endif
		
		If Posicione("JAS",2,xFilial("JAS") + JBL->JBL_CODCUR + JBL->JBL_PERLET + JBL->JBL_HABILI + JBL->JBL_CODDIS,"JAS_ESCDIA") == "1"
			nElem := Ascan(aDiscProc, { |x| x[1] + x[2] + x[3] + x[4] + x[5] + x[6] + x[7] + x[8] == JBL->JBL_CODDIS + JBL->JBL_CODLOC + JBL->JBL_CODPRE + JBL->JBL_ANDAR + JBL->JBL_CODSAL + JBL->JBL_DIASEM + JBL->JBL_HORA1 + JBL->JBL_HORA2 })
		Else
			nElem := Ascan(aDiscProc, { |x| x[1] + x[2] + x[3] + x[4] + x[5] == JBL->JBL_CODDIS + JBL->JBL_CODLOC + JBL->JBL_CODPRE + JBL->JBL_ANDAR + JBL->JBL_CODSAL })
		EndIf
		
		If Empty(nElem)
			
			JAE->(dbSetOrder(1))
			IF JAE->(dbSeek(xFilial("JAE") + JBL->JBL_CODDIS ))
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se existem vagas disponiveis para o aluno na sala de aula para     ³
				//³ disciplina que exija controle de vagas. JAE_CONVAG == "1".	 				³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lVagas := AcaVerJCE(cOutCurso, cOutPerLet, cOutHabili, cOutTurma, JBL->JBL_CODDIS, JBL->JBL_CODLOC, JBL->JBL_CODPRE, JBL->JBL_ANDAR, JBL->JBL_CODSAL, JBL->JBL_DIASEM, JBL->JBL_HORA1, JBL->JBL_HORA2,4)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza o array.                                                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Aadd(aDiscReserva, { JBL->JBL_CODDIS, JBL->JBL_CODLOC, JBL->JBL_CODPRE, JBL->JBL_ANDAR, JBL->JBL_CODSAL, JAE->JAE_COREQ, lVagas })
				Aadd(aDiscProc, { JBL->JBL_CODDIS, JBL->JBL_CODLOC, JBL->JBL_CODPRE, JBL->JBL_ANDAR, JBL->JBL_CODSAL, JBL->JBL_DIASEM, JBL->JBL_HORA1, JBL->JBL_HORA2 })
				
			EndIf
			
		EndIf
		JBL->(dbSkip())
		
	EndDo
	
	JBL->(dbSetOrder(1))
	JBL->(dbSeek(xFilial("JBL") + cOutCurso + cOutPerLet + cOutHabili + cOutTurma))
	
	While JBL->JBL_FILIAL == xFilial("JBL") .And. JBL->JBL_CODCUR == cOutCurso .And. JBL->JBL_PERLET == cOutPerLet .And. JBL->JBL_HABILI == cOutHabili .And. JBL->JBL_TURMA  == cOutTurma  .And. ! JBL->(Eof())
		
		cDisciplin    := JBL->JBL_CODDIS
		lGrava         := .F.
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se existe vaga disponivel para a disciplina e o co-requisito.    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nElem1 := Ascan(aDiscReserva, { |x| x[1] + x[2] + x[3] + x[4] + x[5]  == JBL->JBL_CODDIS + JBL->JBL_CODLOC + JBL->JBL_CODPRE + JBL->JBL_ANDAR + JBL->JBL_CODSAL })
		
		If !Empty(nElem1) .And. aDiscReserva[nElem1][7]
			cCoRequisito := aDiscReserva[nElem1][6]
			
			If !Empty(cCoRequisito)
				nElem2 := Ascan(aDiscReserva, { |x| x[1] == cCoRequisito })
				
				If !Empty(nElem2) .And. aDiscReserva[nElem2][7]
					lGrava := .T.
				EndIf
			Else
				lGrava := .T.
			EndIf
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Quebra por disciplina.                                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While JBL->JBL_FILIAL == xFilial("JBL") .And. JBL->JBL_CODCUR == cOutCurso .And. JBL->JBL_PERLET == cOutPerLet .And. JBL->JBL_HABILI == cOutHabili .And. JBL->JBL_TURMA  == cOutTurma .And. JBL->JBL_CODDIS == cDisciplin  .And.! JBL->(Eof())
			If lGrava

				If cTipGrd == "2"
					//Se for grade diaria, verifica se teve aula realizada durante o dia da semana em questao
           			If JD2->( DBSeek(xFilial("JD2") + JBL->JBL_CODCUR + JBL->JBL_PERLET + JBL->JBL_HABILI + JBL->JBL_TURMA + JBL->JBL_DIASEM + JBL->JBL_ITEM ) )
           				If JD2->JD2_CODDIS == JBL->JBL_CODDIS .and. JD2->JD2_REALIZ == "2"
							JBL->(dbSkip())
							Loop            		
           			    EndIf 
           			Else 
						JBL->(dbSkip())
						Loop            		
					EndIf
		                 
				EndIf		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grava o Arquivo de Trabalho das Outras Grades Curriculares.               ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				RecLock("TR1", .T.)
				TR1->TR1_CURSO  := JBL->JBL_CODCUR
				TR1->TR1_PERLET := JBL->JBL_PERLET
				TR1->TR1_HABILI := JBL->JBL_HABILI
				TR1->TR1_TURMA  := JBL->JBL_TURMA
				TR1->TR1_DISCIP := JBL->JBL_CODDIS
				TR1->TR1_DDISCI := Posicione("JAE",1,xFilial("JAE") + JBL->JBL_CODDIS,"JAE_DESC")
				TR1->TR1_CODLOC := JBL->JBL_CODLOC
				TR1->TR1_DLOCAL := Posicione("JA3",1,xFilial("JA3")+JBL->JBL_CODLOC,"JA3_DESLOC")
				TR1->TR1_CODPRE := JBL->JBL_CODPRE
				TR1->TR1_ANDAR  := JBL->JBL_ANDAR
				TR1->TR1_DPREDI := Posicione("JA4",1,xFilial("JA4")+JBL->JBL_CODLOC+JBL->JBL_CODPRE+JBL->JBL_ANDAR,"JA4_DESPRE")
				TR1->TR1_CODSAL := JBL->JBL_CODSAL
				TR1->TR1_DSALA  := Posicione("JA5",1,xFilial("JA5")+JBL->JBL_CODLOC+JBL->JBL_CODPRE+JBL->JBL_ANDAR+JBL->JBL_CODSAL,"JA5_DESCSA")
				TR1->TR1_SITDIS := cSitREG
				TR1->TR1_DSITDI := Tabela("F3", cSitREG, .F.)
				TR1->TR1_DIASEM := JBL->JBL_DIASEM
				TR1->TR1_CODHOR := JBL->JBL_CODHOR
				TR1->TR1_HORA1  := JBL->JBL_HORA1
				TR1->TR1_HORA2  := JBL->JBL_HORA2
				TR1->TR1_CODPRF := JBL->JBL_MATPRF
				TR1->TR1_CODPR2 := JBL->JBL_MATPR2
				TR1->TR1_CODPR3 := JBL->JBL_MATPR3
				TR1->TR1_CODPR4 := JBL->JBL_MATPR4
				TR1->TR1_CODPR5 := JBL->JBL_MATPR5
				TR1->TR1_CODPR6 := JBL->JBL_MATPR6
				TR1->TR1_CODPR7 := JBL->JBL_MATPR7
				TR1->TR1_CODPR8 := JBL->JBL_MATPR8
				TR1->TR1_NOMPRF := AcNomeProf( JBL->JBL_MATPRF )
				TR1->TR1_NOMPR2 := AcNomeProf( JBL->JBL_MATPR2 )
				TR1->TR1_NOMPR3 := AcNomeProf( JBL->JBL_MATPR3 )
				TR1->TR1_NOMPR4 := AcNomeProf( JBL->JBL_MATPR4 )
				TR1->TR1_NOMPR5 := AcNomeProf( JBL->JBL_MATPR5 )
				TR1->TR1_NOMPR6 := AcNomeProf( JBL->JBL_MATPR6 )
				TR1->TR1_NOMPR7 := AcNomeProf( JBL->JBL_MATPR7 )
				TR1->TR1_NOMPR8 := AcNomeProf( JBL->JBL_MATPR8 )
				
				if JBL->(FieldPos("JBL_MODALI")) > 0
					TR1->TR1_MODALI := JBL->JBL_MODALI + " - " + Tabela("FH",JBL->JBL_MODALI, .F.)
				endif				
				
				If lSubTurma
					TR1->TR1_SUBTUR := JBL->JBL_SUBTUR
				EndIf
				
				// Acrescentei o ITEM - LRC - 02/05/2006
				TR1->TR1_ITEM := JBL->JBL_ITEM

				TR1->(MsUnLock())
			EndIf
			JBL->(dbSkip())
		EndDo
	EndDo
EndIf

TR1->(dbSetOrder(1))
If ! TR1->(dbSeek(cOutCurso + cOutPerLet + cOutHabili + cOutTurma))
	Aviso(STR0064,STR0065, {"Ok"})	//"Problema"###"Não existe vaga disponível para nenhuma disciplina dessa grade de aulas."
endif

TR1->(dbGoTop())

Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060MDOUT     ³ Autor ³ Marcos Cesar    ³ Data ³ 20/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida a troca de folders na Grade Curricular dos outros   ³±±
±±³          ³ cursos.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC060MDOUT(ExpN1,ExpN2,ExpO1,ExpO2,ExpA1)                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Opcao do aRotina.                                  ³±±
±±³          ³ ExpN2 = Pasta do Folder que esta posicionada.              ³±±
±±³          ³ ExpO1 = Objeto da Dialog da Grade Curricular.              ³±±
±±³          ³ ExpO2 = Objeto do Folder da Grade Curricular.              ³±±
±±³          ³ ExpA1 = Array com os dias da semana de cada Folder.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC060MDOUT(nIndo, nEstou, oDlgOutros, oFolderOutros, aDiaSemana, oMark1Segunda, oMark1Terca, oMark1Quarta, oMark1Quinta, oMark1Sexta, oMark1Sabado, oMark1Domingo, cCurso, cPerLet, cHabilitacao, cTurma)

Local lRet := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza os objetos.                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

TR1->(dbSetOrder(1))
TR1->(dbGoTop())

If nIndo == 1
	oMark1Segunda:oBrowse:SetFilter("TR1_CURSO + TR1_PERLET + TR1_HABILI + TR1_TURMA + TR1_DIASEM", cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[1], cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[1])
	oMark1Segunda:oBrowse:Default()
	oMark1Segunda:oBrowse:Refresh()
	
ElseIf nIndo == 2
	oMark1Terca:oBrowse:SetFilter("TR1_CURSO + TR1_PERLET + TR1_HABILI + TR1_TURMA + TR1_DIASEM", cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[2], cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[2])
	oMark1Terca:oBrowse:Default()
	oMark1Terca:oBrowse:Refresh()
	
ElseIf nIndo == 3
	oMark1Quarta:oBrowse:SetFilter("TR1_CURSO + TR1_PERLET + TR1_HABILI + TR1_TURMA + TR1_DIASEM", cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[3], cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[3])
	oMark1Quarta:oBrowse:Default()
	oMark1Quarta:oBrowse:Refresh()
	
ElseIf nIndo == 4
	oMark1Quinta:oBrowse:SetFilter("TR1_CURSO + TR1_PERLET + TR1_HABILI + TR1_TURMA + TR1_DIASEM", cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[4], cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[4])
	oMark1Quinta:oBrowse:Default()
	oMark1Quinta:oBrowse:Refresh()
	
ElseIf nIndo == 5
	oMark1Sexta:oBrowse:SetFilter("TR1_CURSO + TR1_PERLET + TR1_HABILI + TR1_TURMA + TR1_DIASEM", cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[5], cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[5])
	oMark1Sexta:oBrowse:Default()
	oMark1Sexta:oBrowse:Refresh()
	
ElseIf nIndo == 6
	oMark1Sabado:oBrowse:SetFilter("TR1_CURSO + TR1_PERLET + TR1_HABILI + TR1_TURMA + TR1_DIASEM", cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[6], cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[6])
	oMark1Sabado:oBrowse:Default()
	oMark1Sabado:oBrowse:Refresh()
	
ElseIf nIndo == 7
	oMark1Domingo:oBrowse:SetFilter("TR1_CURSO + TR1_PERLET + TR1_HABILI + TR1_TURMA + TR1_DIASEM", cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[7], cCurso + cPerLet + cHabilitacao + cTurma + aDiaSemana[7])
	oMark1Domingo:oBrowse:Default()
	oMark1Domingo:oBrowse:Refresh()
EndIf

oFolderOutros:Refresh()
oDlgOutros:Refresh()

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060MARCA     ³ Autor ³ Marcos Cesar    ³ Data ³ 14/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua a marca no Arquivo de Trabalho do MsSelect.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC060MARCA(ExpC1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Marca da MsSelect                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC060MARCA(cMarca,oMark)

Local cDisciplin	:= TRB->TRB_DISCIP
Local cDiaSemana	:= ""
Local cCursoJAS		:= If(Empty(TRB->TRB_OUTCUR), TRB->TRB_CODCUR , TRB->TRB_OUTCUR)
Local cPerLetJAS	:= If(Empty(TRB->TRB_OUTPER), TRB->TRB_PERLET, TRB->TRB_OUTPER)
Local cHabiliJAS    := If(Empty(TRB->TRB_OUTHAB), TRB->TRB_HABILI, TRB->TRB_OUTHAB)
Local cTurmaJBL		:= If(Empty(TRB->TRB_OUTTUR), TRB->TRB_TURMA , TRB->TRB_OUTTUR)
Local lAtualiza		:= .T.
Local lMarca		:= (TRB->TRB_OK <> cMarca)
Local nRecnoTRB		:= TRB->(Recno())
Local nA			:= 0
Local cSituac		:= TRB->TRB_SITDIS
Local dDataI1, dDataF1, dDataI2, dDataF2
Local cHoraI1, cHoraF1, cHoraI2, cHoraF2
Local cCurso1, cCurso2, cDiscip1, cDiscip2
Local cPerLet1, cHabili1, cTurma1
Local cOutCurso		:= TRB->TRB_OUTCUR
Local cOutPeriodo   := TRB->TRB_OUTPER
Local cOutHabilit   := TRB->TRB_OUTHAB
Local cOutTurma     := TRB->TRB_OUTTUR

Local cSitDisAnt    := TRB->TRB_SITDIS 
Local lAchou		:= .F. //Flag para procurar apenas em um indice da tabela JDY
Local lMat          := .F. //indica se pode realizar a matricula
Local cMens			:= ""
Local cAcclmat      := Iif(lExistJE1, GetMV("MV_ACCLMAT"), "2")
Local cSubMark		:= if( lSubTurma, TRB->TRB_SUBTUR, Space(4) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array com todos os dias da semana no qual a disciplina e ministrada.      ³
//³ Estrutura :                                                               ³
//³                                                                           ³
//³ aArray[n][1] : Dia da semana                                              ³
//³ aArray[n][2] : Hora 1                                                     ³
//³ aArray[n][3] : Hora 2                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aDiscDiaSem := {}
Private lGravJE1     := .F. //indica se deve ser gravado a tabela JE1 de logs
Private cCpoVar

Private aGets       := {}
Private aTela       := {}

JAS->( dbSetOrder(2) )
JAS->( dbSeek( xFilial("JAS") + cCurso + cPerLet + cHabilitacao + cDisciplin ) )


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa somente se nao for opcao de visualizacao. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lVisual
	Return Nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a grade curricular pode ser alterada.                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aCursos[nPosCurso][8] == "2" .and. Empty(TRB->TRB_CURORI) .and. TRB->TRB_TPDISC == "1" .and. JAS->JAS_ESCDIA <> "1" // Altera Grade (1=Sim;2=Nao) e Nao é DP/Tutoria e eh obrigatoria
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ A Alocacao do aluno nao pode ser alterada, pois a grade curricular do cur-³
	//³ so/periodo letivo, nao permite.                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Help(" ",1,"ACAA060_11")
	
	Return Nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a disciplina esta dispensada.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If TRB->TRB_SITUAC == "8" .And. lMarca
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ A Disciplina nao pode ser selecionada, pois foi dispensada.               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Help(" ",1,"ACAA060_04")
	
	Return Nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o usuario pode alterar a marca do registro.                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If TRB->TRB_BITMAP <> 1 .and. TRB->TRB_TPDISC == "1" .And. !lMarca .And. TRB->TRB_SITDIS == "010" .and. JAS->JAS_ESCDIA <> "1" .and. Empty( TRB->TRB_OUTCUR ) .and. (!lSubTurma .or. Empty(TRB->TRB_SUBTUR))
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ A Disciplina nao pode ser desmarcada, pois e Obrigatoria.                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Help(" ",1,"ACAA060_01")
	
	Return Nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe movimentacao para esta disciplina.                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if	!lMarca
	If ACTemMov( M->JA2_NUMRA, cCursoJAS, cPerletJAS, cHabiliJAS, cTurmaJBL, cDisciplin )
		Aviso( STR0064, STR0066, {"Ok"} )	//"Problema"###"A disciplina não poderá ser desmarcada por já existir movimentação cadastrada."
		Return Nil
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nao permite desmarcar uma disciplina cuja situacao for uma DP, Tutoria ou ³
	//³ Adaptacao, e existir titulo ja baixado referente a esta.				  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If TRB->TRB_SITDIS $ cSitADA+"|"+cSitDEP+"|"+cSitTUT // Adaptacao|DP|Tutoria
		
		cPrefix := If(TRB->TRB_SITDIS=="001",aPrefixo[__ADA],If(TRB->TRB_SITDIS=="002",aPrefixo[__DEP],aPrefixo[__TUT])) // Adaptacao|DP|Tutoria
		
		If ExistBlock("AC060VDP")
			If U_AC060VDP(cCurso, cPerLet, cHabilitacao, TRB->TRB_DISCIP, cPrefix, JA2->JA2_CLIENT, JA2->JA2_LOJA)
				If Aviso(STR0206,STR0067,{STR0152,STR0151},1,"") == 1				
					Return Nil
				Endif
			EndIf
		Else
			SE1->(dbSetOrder(9)) 	// NumDoc + Prefixo + Cliente + Loja
			SE1->(dbSeek(xFilial("SE1")+PADR(cCurso+cPerLet+TRB->TRB_DISCIP,TamSX3("E1_NRDOC")[1])+cPrefix+JA2->JA2_CLIENT+JA2->JA2_LOJA))
			
			While xFilial("SE1")+PADR(cCurso+cPerLet+TRB->TRB_DISCIP,TamSX3("E1_NRDOC")[1])+cPrefix+JA2->JA2_CLIENT+JA2->JA2_LOJA == SE1->(E1_FILIAL+E1_NRDOC+E1_PREFIXO+E1_CLIENTE+E1_LOJA)
				If Empty(SE1->E1_SALDO)     
					If Aviso(STR0206,STR0067,{STR0152,STR0151},1,"") == 1				
						Return Nil
					Endif
				EndIf
				SE1->(dbSkip())
			EndDo
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o Periodo Letivo utiliza Calendario de Matricula.               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JAR->(dbSetOrder(1))//Filial+codcur+perlet+habili
JAR->(dbSeek(xFilial("JAR")+cCurso+cPerLet+cHabilitacao))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Rafael:                                                                        ³
//³So faz as verificacoes quando todos os campos e tabelas novas existirem na base³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lMarca
	
	If lExistJDY .and. lExistJDW .and. lAtualiza .and. lMarca .and. !JAR->(Eof()) .And. JAR->( FieldPos("JAR_CALMAT") ) > 0 .And. JAR->JAR_CALMAT == '1' .and. JBV->( FieldPos( "JBV_TIPOAT" ) ) > 0 //Utiliza calendario
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o Curso Padrao ao qual o Curso Vigente esta relacionado.           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JAH->(dbSetOrder(1))
		JAH->(dbSeek(xFilial("JAH")+cCurso))
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa o Calendario Academico.                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JBV->(dbSetOrder(1))//Filial+codcalen+item
		JBV->(dbSeek(xFilial("JBV")+JAR->JAR_CALACA))
		
		While !lMat .And. JBV->(!EOF()) .AND. xFilial("JBV")+JAR->JAR_CALACA == JBV->JBV_FILIAL+JBV->JBV_COD
			If JBV->JBV_TIPOAT == "3" //Inclusao
				JDY->(dbSetOrder(2))//Filial+curpad+turno+perlet
				
				If !lMat .AND. !lAchou .AND. JDY->(DbSeek(xFilial("JDY")+JAH->JAH_CURSO+JAH->JAH_TURNO+JAR->JAR_PERLET))
					lAchou := .T.
					
					If dDataBase < JBV->JBV_DTINI // Dt inicial de Inclusao de disciplina menor que data atual
						cMens := STR0168 //"Inclusão de disciplina não pode ser realizada, pois a data esta  fora do calendário de inclusão de disciplina."
						lMat  := .F.
					ElseIF dDataBase <= JBV->JBV_DTFIM //Data base maior que data final do item
						aArea := JBV->(GetArea()) //Guardar posicao da tabela para poder navegar nela.
						
						JDW->(dbSetOrder(1)) //Filial+Cod+Item
						
						If JDW->(DbSeek(xFilial("JDW")+JAR->JAR_CALACA+JBV->JBV_ITEM)) //Localiza se existe algum requerimento
							JBH->(dbSetOrder(7)) // Filial+CODIDE+TIPSOL+TIPO
							If JBH->(DbSeek(xFilial("JBH") + PadR(JA2->JA2_NUMRA, TamSX3("JBH_CODIDE")[1]) + "2" + JDW->JDW_TIPREQ )) //2 = Aluno - Procura se o aluno solicito o requerimento
								If JDW->JDW_PAGO == "2" .AND. JBH->JBH_STATUS == "1" //Nao e requerimento pago e situcao nao e cancelada ou indeferido
									lMat   := .T.
								ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "1" .AND. JBH->JBH_STDOCU <> "4" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, somente 1 requerimento para todas as solicitacoes, nao utilizado ainda e nao esta cancelado ou indeferido
									lMat     := .T.
									lAltJBH  := .T.
								ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "2" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, pode ser usado varias vezes e situacao nao e cancelada ou indeferido.									lMat    := .T.
									lAltJBH := .T.
								Else
									lMat    := .F.
									cMens   := STR0168 //"Nao existe requerimento disponivel para a inclusão da disciplina."
								Endif
								iF lAltJBH
									Aadd(aDadosJBH, JBH->JBH_NUM)
								Endif
							Else //Aluno nao solicitou o requerimento, inclusao nao e permitida
								lMat := .F.
								cMens := STR0170 //"Aluno não solicitou requerimento para a inclusão da disciplina"
							Endif
						Else //Nao existe requerimento, entao pode incluir
							lMat  := .T.
						Endif
						
						RestArea(aArea)
					Else
						cMens := STR0171 //"Prazo para Inclusão já ultrapassado."
					Endif
				Endif
				
				JDY->(dbSetOrder(3))//Filial+codcalen+item
				
				If !lMat .AND. !lAchou .AND. JDY->(DbSeek(xFilial("JDY")+JAH->JAH_CURSO+JAR->JAR_PERLET))
					lAchou := .T.
					
					If dDataBase < JBV->JBV_DTINI // Dt inicial de matricula menor que data atual
						cMens := STR0168 //"Inclusão de disciplina não pode ser realizada, pois a data está fora do calendário de inclusão de disciplina."
						lMat  := .F.
					ElseIF dDataBase <= JBV->JBV_DTFIM //Data base maior que data final do item
						aArea := JBV->(GetArea()) //Guardar posicao da tabela para poder navegar nela.
						JDW->(dbSetOrder(1)) //Filial+Cod+Item
						
						If JDW->(DbSeek(xFilial("JDW")+JAR->JAR_CALACA+JBV->JBV_ITEM)) //Localiza se existe algum requerimento
							JBH->(dbSetOrder(7)) // Filial+CODIDE+TIPSOL+TIPO
							
							If JBH->(DbSeek(xFilial("JBH") + PadR(JA2->JA2_NUMRA, TamSX3("JBH_CODIDE")[1]) + "2" + JDW->JDW_TIPREQ )) //2 = Aluno - Procura se o aluno solicito o requerimento
								If JDW->JDW_PAGO == "2" .AND. JBH->JBH_STATUS == "1" //Nao e requerimento pago e situcao nao e cancelada ou indeferido
									lMat   := .T.
								ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "1" .AND. JBH->JBH_STDOCU <> "4" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, somente 1 requerimento para todas as solicitacoes, nao utilizado ainda e nao esta cancelado ou indeferido
									lMat     := .T.
									lAltJBH  := .T.
								ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "2" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, pode ser usado varias vezes e situacao nao e cancelada ou indeferido.
									lMat    := .T.
									lAltJBH := .T.
								Else
									lMat    := .F.
									cMens   := STR0169 //"Nao existe requerimento disponivel para a inclusão de disciplinas."
								Endif
								iF lAltJBH
									Aadd(aDadosJBH, JBH->JBH_NUM)
								Endif
							Else //Aluno nao solicitou o requerimento, matricula nao e permitida
								lMat := .F.
								cMens := STR0170 //"Aluno não solicitou requerimento para a inclusão de disciplina"
							Endif
						Else //Nao existe requerimento, entao pode incluir a disciplina
							lMat  := .T.
						Endif
						
						RestArea(aArea)
					Else
						cMens := STR0171 //"Prazo para Inclusão já ultrapassado."
					Endif
				Endif
				
				JDY->(dbSetOrder(2))//Filial+codcalen+item
				
				If  !lMat .AND. !lAchou .AND. JDY->(DbSeek(xFilial("JDY")+JAH->JAH_CURSO+JAH->JAH_TURNO))
					lAchou := .T.
					
					If dDataBase < JBV->JBV_DTINI // Dt inicial de matricula menor que data atual
						cMens := STR0168 //"Inclusão de disciplina não pode ser realizada, pois a data está fora do calendário de inclusão de disciplinas."
						lMat  := .F.
					ElseIF dDataBase <= JBV->JBV_DTFIM //Data base maior que data final do item
						aArea := JBV->(GetArea()) //Guardar posicao da tabela para poder navegar nela.
						JDW->(dbSetOrder(1)) //Filial+Cod+Item
						
						If JDW->(DbSeek(xFilial("JDW")+JAR->JAR_CALACA+JBV->JBV_ITEM)) //Localiza se existe algum requerimento
							JBH->(dbSetOrder(7)) // Filial+CODIDE+TIPSOL+TIPO
							
							If JBH->(DbSeek(xFilial("JBH") + PadR(JA2->JA2_NUMRA, TamSX3("JBH_CODIDE")[1]) + "2" + JDW->JDW_TIPREQ )) //2 = Aluno - Procura se o aluno solicito o requerimento
								If JDW->JDW_PAGO == "2" .AND. JBH->JBH_STATUS == "1" //Nao e requerimento pago e situcao nao e cancelada ou indeferido
									lMat   := .T.
								ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "1" .AND. JBH->JBH_STDOCU <> "4" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, somente 1 requerimento para todas as solicitacoes, nao utilizado ainda e nao esta cancelado ou indeferido
									lMat     := .T.
									lAltJBH  := .T.
								ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "2" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, pode ser usado varias vezes e situacao nao e cancelada ou indeferido.
									lMat    := .T.
									lAltJBH := .T.
								Else
									lMat    := .F.
									cMens   := STR0169 //"Nao existe requerimento disponivel para a inclusão da disciplina"
								Endif
								iF lAltJBH
									Aadd(aDadosJBH, JBH->JBH_NUM)
								Endif
							Else //Aluno nao solicitou o requerimento, matricula nao e permitida
								lMat := .F.
								cMens := STR0170 //"Aluno não solicitou requerimento para a inclusão da disciplina"
							Endif
						Else //Nao existe requerimento, entao pode matricular
							lMat  := .T.
						Endif
						
						RestArea(aArea)
					Else
						cMens := STR0171 //"Prazo para Inclusão já ultrapassado."
					Endif
				Endif
			Endif
			lAchou := .F.
			JBV->(dbSkip())
		ENDDO
		
		If Empty(cMens) .And. !lMat
			cMens := STR0172 //"Inclusão de disciplina não pode ser realizada, pois não foram encontrados itens de inclusão de disciplina no Calendário Acadêmico."
		EndIf
	Else
		lMat := .T.
	Endif
	
Else
	If JAR->( FieldPos("JAR_CALMAT") ) > 0 .and. JBV->( FieldPos( "JBV_TIPOAT" ) ) > 0 .and. lExistJDY .and. lExistJDW
		If !lMarca .and. !JAR->(Eof()) .And. JAR->( FieldPos("JAR_CALMAT") ) > 0 .And. JAR->JAR_CALMAT == '1' //Utiliza calendario
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica o Curso Padrao ao qual o Curso Vigente esta relacionado.           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JAH->(dbSetOrder(1))
			JAH->(dbSeek(xFilial("JAH")+cCurso))
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Pesquisa o Calendario Academico.                                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JBV->(dbSetOrder(1))//Filial+codcalen+item
			JBV->(dbSeek(xFilial("JBV")+JAR->JAR_CALACA))
			
			While !lMat .And. JBV->(!EOF()) .AND. xFilial("JBV")+JAR->JAR_CALACA == JBV->JBV_FILIAL+JBV->JBV_COD
				If JBV->JBV_TIPOAT == "4" //Exclusao
					
					JDY->(dbSetOrder(2))//Filial+curpad+turno+perlet
					
					If !lMat .AND. !lAchou .AND. JDY->(DbSeek(xFilial("JDY")+JAH->JAH_CURSO+JAH->JAH_TURNO+JAR->JAR_PERLET))
						lAchou := .T.
						
						If dDataBase < JBV->JBV_DTINI // Dt inicial de matricula menor que data atual
							cMens := STR0163 //"Exclusão de disciplina não pode ser realizada, pois a data esta  fora do calendário de disciplina."
							lMat  := .F.
						ElseIF dDataBase <= JBV->JBV_DTFIM //Data base maior que data final do item
							aArea := JBV->(GetArea()) //Guardar posicao da tabela para poder navegar nela.
							JDW->(dbSetOrder(1)) //Filial+Cod+Item
							
							If JDW->(DbSeek(xFilial("JDW")+JAR->JAR_CALACA+JBV->JBV_ITEM)) //Localiza se existe algum requerimento
								JBH->(dbSetOrder(7)) // Filial+CODIDE+TIPSOL+TIPO
								If JBH->(DbSeek(xFilial("JBH") + PadR(JA2->JA2_NUMRA, TamSX3("JBH_CODIDE")[1]) + "2" + JDW->JDW_TIPREQ )) //2 = Aluno - Procura se o aluno solicito o requerimento
									If JDW->JDW_PAGO == "2" .AND. JBH->JBH_STATUS == "1" //Nao e requerimento pago e situcao nao e cancelada ou indeferido
										lMat   := .T.
									ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "1" .AND. JBH->JBH_STDOCU <> "4" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, somente 1 requerimento para todas as solicitacoes, nao utilizado ainda e nao esta cancelado ou indeferido
										lMat     := .T.
										lAltJBH  := .T.
									ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "2" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, pode ser usado varias vezes e situacao nao e cancelada ou indeferido.
										lMat    := .T.
										lAltJBH := .T.
									Else
										lMat    := .F.
										cMens   := STR0164 //"Nao existe requerimento disponivel para a Exclusão da disciplina."
									Endif
								iF lAltJBH
									Aadd(aDadosJBH, JBH->JBH_NUM)
								Endif
								Else //Aluno nao solicitou o requerimento, inclusao nao e permitida
									lMat := .F.
									cMens := STR0165 //"Aluno não solicitou requerimento para a Exclusão da disciplina"
								Endif
							Else //Nao existe requerimento, entao pode incluir
								lMat  := .T.
							Endif
							RestArea(aArea)
						Else
							cMens := STR0166 //"Prazo para Exclusão já ultrapassado."
		
						Endif
					Endif
					
					JDY->(dbSetOrder(3))//Filial+codcalen+item
					
					If !lMat .AND.  !lAchou .AND. JDY->(DbSeek(xFilial("JDY")+JAH->JAH_CURSO+JAR->JAR_PERLET))
						lAchou := .T.
						
						If dDataBase < JBV->JBV_DTINI // Dt inicial de matricula menor que data atual
							cMens := STR0163 //"Exclusão de disciplina não pode ser realizada, pois a data está fora do calendário de disciplinas."
							lMat  := .F.
						ElseIF dDataBase <= JBV->JBV_DTFIM //Data base maior que data final do item
							aArea := JBV->(GetArea()) //Guardar posicao da tabela para poder navegar nela.
							JDW->(dbSetOrder(1)) //Filial+Cod+Item
							
							If JDW->(DbSeek(xFilial("JDW")+JAR->JAR_CALACA+JBV->JBV_ITEM)) //Localiza se existe algum requerimento
								JBH->(dbSetOrder(7)) // Filial+CODIDE+TIPSOL+TIPO
								
								If JBH->(DbSeek(xFilial("JBH") + PadR(JA2->JA2_NUMRA, TamSX3("JBH_CODIDE")[1]) + "2" + JDW->JDW_TIPREQ )) //2 = Aluno - Procura se o aluno solicito o requerimento
									If JDW->JDW_PAGO == "2" .AND. JBH->JBH_STATUS == "1" //Nao e requerimento pago e situcao nao e cancelada ou indeferido
										lMat   := .T.
									ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "1" .AND. JBH->JBH_STDOCU <> "4" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, somente 1 requerimento para todas as solicitacoes, nao utilizado ainda e nao esta cancelado ou indeferido
										lMat     := .T.
										lAltJBH  := .T.
									ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "2" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, pode ser usado varias vezes e situacao nao e cancelada ou indeferido.
										lMat    := .T.
										lAltJBH := .T.
									Else
										lMat    := .F.
										cMens   := STR0164 //"Nao existe requerimento disponivel para a exclusão de disciplinas."
									Endif
									iF lAltJBH
										Aadd(aDadosJBH, JBH->JBH_NUM)
									Endif
								Else //Aluno nao solicitou o requerimento, matricula nao e permitida
									lMat := .F.
									cMens := STR0165 //"Aluno não solicitou requerimento para a exclusão de disciplina"
								Endif
							Else //Nao existe requerimento, entao pode incluir a disciplina
								lMat  := .T.
							Endif
							
							RestArea(aArea)
						Else
							cMens := STR0166 //"Prazo para Exclusão já ultrapassado."
						Endif
					Endif
					
					JDY->(dbSetOrder(2))//Filial+codcalen+item
					
					If  !lMat .AND. !lAchou .AND. JDY->(DbSeek(xFilial("JDY")+JAH->JAH_CURSO+JAH->JAH_TURNO))
						lAchou := .T.
						
						If dDataBase < JBV->JBV_DTINI // Dt inicial de matricula menor que data atual
							cMens := STR0163 //"Exclusão de disciplina não pode ser realizada, pois a data está fora do calendário de disciplinas."
							lMat  := .F.
						ElseIF dDataBase <= JBV->JBV_DTFIM //Data base maior que data final do item
							aArea := JBV->(GetArea()) //Guardar posicao da tabela para poder navegar nela.
							JDW->(dbSetOrder(1)) //Filial+Cod+Item
							
							If JDW->(DbSeek(xFilial("JDW")+JAR->JAR_CALACA+JBV->JBV_ITEM)) //Localiza se existe algum requerimento
								JBH->(dbSetOrder(7)) // Filial+CODIDE+TIPSOL+TIPO
								
								If JBH->(DbSeek(xFilial("JBH") + PadR(JA2->JA2_NUMRA, TamSX3("JBH_CODIDE")[1]) + "2" + JDW->JDW_TIPREQ )) //2 = Aluno - Procura se o aluno solicito o requerimento
									If JDW->JDW_PAGO == "2" .AND. JBH->JBH_STATUS == "1" //Nao e requerimento pago e situcao nao e cancelada ou indeferido
										lMat   := .T.
									ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "1" .AND. JBH->JBH_STDOCU <> "4" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, somente 1 requerimento para todas as solicitacoes, nao utilizado ainda e nao esta cancelado ou indeferido
										lMat     := .T.
										lAltJBH  := .T.
									ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "2" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, pode ser usado varias vezes e situacao nao e cancelada ou indeferido.
										lMat    := .T.
										lAltJBH := .T.
									Else
										lMat    := .F.
										cMens   := STR0164 //"Nao existe requerimento disponivel para a exclusão da disciplina"
									Endif
									iF lAltJBH
										Aadd(aDadosJBH, JBH->JBH_NUM)
									Endif
								Else //Aluno nao solicitou o requerimento, matricula nao e permitida
									lMat := .F.
									cMens := STR0165 //"Aluno não solicitou requerimento para a exclusão da disciplina"
								Endif
							Else //Nao existe requerimento, entao pode matricular
								lMat  := .T.
							Endif
							RestArea(aArea)
						Endif
					Endif
				Endif
				
				JBV->(dbSkip())
			ENDDO
			
			If Empty(cMens) .And. !lMat
				cMens := STR0167 //"Exclusão da disciplina não pode ser realizada, pois não foram encontrados itens de exclusão de disciplinas no Calendário Acadêmico."
			EndIf
			
		ElseIf lAtualiza .and. lMarca .and. !JAR->(Eof()) .And. JAR->( FieldPos("JAR_CALMAT") ) > 0 .And. JAR->JAR_CALMAT == '1' //Utiliza calendario
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica o Curso Padrao ao qual o Curso Vigente esta relacionado.           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JAH->(dbSetOrder(1))
			JAH->(dbSeek(xFilial("JAH")+cCurso))
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Pesquisa o Calendario Academico.                                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			JBV->(dbSetOrder(1))//Filial+codcalen+item
			JBV->(dbSeek(xFilial("JBV")+JAR->JAR_CALACA))
			
			While !lMat .And. JBV->(!EOF()) .AND. xFilial("JBV")+JAR->JAR_CALACA == JBV->JBV_FILIAL+JBV->JBV_COD
				If JBV->JBV_TIPOAT == "3" //Inclusao
					JDY->(dbSetOrder(2))//Filial+curpad+turno+perlet
					
					If !lMat .AND. !lAchou .AND. JDY->(DbSeek(xFilial("JDY")+JAH->JAH_CURSO+JAH->JAH_TURNO+JAR->JAR_PERLET))
						lAchou := .T.
						
						If dDataBase < JBV->JBV_DTINI // Dt inicial de Inclusao de disciplina menor que data atual
							cMens := STR0168 //"Inclusão de disciplina não pode ser realizada, pois a data esta  fora do calendário de inclusão de disciplina."
							lMat  := .F.
						ElseIF dDataBase <= JBV->JBV_DTFIM //Data base maior que data final do item
							aArea := JBV->(GetArea()) //Guardar posicao da tabela para poder navegar nela.
							
							JDW->(dbSetOrder(1)) //Filial+Cod+Item
							
							If JDW->(DbSeek(xFilial("JDW")+JAR->JAR_CALACA+JBV->JBV_ITEM)) //Localiza se existe algum requerimento
								JBH->(dbSetOrder(7)) // Filial+CODIDE+TIPSOL+TIPO
								If JBH->(DbSeek(xFilial("JBH") + PadR(JA2->JA2_NUMRA, TamSX3("JBH_CODIDE")[1]) + "2" + JDW->JDW_TIPREQ )) //2 = Aluno - Procura se o aluno solicito o requerimento
									If JDW->JDW_PAGO == "2" .AND. JBH->JBH_STATUS == "1" //Nao e requerimento pago e situcao nao e cancelada ou indeferido
										lMat   := .T.
									ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "1" .AND. JBH->JBH_STDOCU <> "4" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, somente 1 requerimento para todas as solicitacoes, nao utilizado ainda e nao esta cancelado ou indeferido
										lMat     := .T.
										lAltJBH  := .T.
									ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "2" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, pode ser usado varias vezes e situacao nao e cancelada ou indeferido.
										lMat    := .T.
										lAltJBH := .T.
									Else
										lMat    := .F.
										cMens   := STR0169 //"Nao existe requerimento disponivel para a inclusão da disciplina."
									Endif
									iF lAltJBH
										Aadd(aDadosJBH, JBH->JBH_NUM)
									Endif
								Else //Aluno nao solicitou o requerimento, inclusao nao e permitida
									lMat := .F.
									cMens := STR0170 //"Aluno não solicitou requerimento para a inclusão da disciplina"
								Endif
							Else //Nao existe requerimento, entao pode incluir
								lMat  := .T.
							Endif
							
							RestArea(aArea)
						Endif
					Endif
					
					JDY->(dbSetOrder(3))//Filial+codcalen+item
					
					If !lMat .AND.  !lAchou .AND. JDY->(DbSeek(xFilial("JDY")+JAH->JAH_CURSO+JAR->JAR_PERLET))
						lAchou := .T.
						
						If dDataBase < JBV->JBV_DTINI // Dt inicial de matricula menor que data atual
							cMens := STR0168 //"Inclusão de disciplina não pode ser realizada, pois a data está fora do calendário de inclusão de disciplina."
							lMat  := .F.
						ElseIF dDataBase <= JBV->JBV_DTFIM //Data base maior que data final do item
							aArea := JBV->(GetArea()) //Guardar posicao da tabela para poder navegar nela.
							
							JDW->(dbSetOrder(1)) //Filial+Cod+Item
							
							If JDW->(DbSeek(xFilial("JDW")+JAR->JAR_CALACA+JBV->JBV_ITEM)) //Localiza se existe algum requerimento
								JBH->(dbSetOrder(7)) // Filial+CODIDE+TIPSOL+TIPO
								
								If JBH->(DbSeek(xFilial("JBH") + PadR(JA2->JA2_NUMRA, TamSX3("JBH_CODIDE")[1]) + "2" + JDW->JDW_TIPREQ )) //2 = Aluno - Procura se o aluno solicito o requerimento
									If JDW->JDW_PAGO == "2" .AND. JBH->JBH_STATUS == "1" //Nao e requerimento pago e situcao nao e cancelada ou indeferido
										lMat   := .T.
									ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "1" .AND. JBH->JBH_STDOCU <> "4" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, somente 1 requerimento para todas as solicitacoes, nao utilizado ainda e nao esta cancelado ou indeferido
										lMat     := .T.
										lAltJBH  := .T.
									ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "2" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, pode ser usado varias vezes e situacao nao e cancelada ou indeferido.
										lMat    := .T.
										lAltJBH := .T.
									Else
										lMat    := .F.
										cMens   := STR0169 //"Nao existe requerimento disponivel para a inclusão de disciplinas."
									Endif
									iF lAltJBH
										Aadd(aDadosJBH, JBH->JBH_NUM)
									Endif
								Else //Aluno nao solicitou o requerimento, matricula nao e permitida
									lMat := .F.
									cMens := STR0170 //"Aluno não solicitou requerimento para a inclusão de disciplina"
								Endif
							Else //Nao existe requerimento, entao pode incluir a disciplina
								lMat  := .T.
							Endif
							
							RestArea(aArea)
						Endif
					Endif
					
					JDY->(dbSetOrder(2))//Filial+codcalen+item
					
					If  !lMat .AND. !lAchou .AND. JDY->(DbSeek(xFilial("JDY")+JAH->JAH_CURSO+JAH->JAH_TURNO))
						lAchou := .T.
						
						If dDataBase < JBV->JBV_DTINI // Dt inicial de matricula menor que data atual
							cMens := STR0168 //"Inclusão de disciplina não pode ser realizada, pois a data está fora do calendário de inclusão de disciplinas."
							lMat  := .F.
						ElseIF dDataBase <= JBV->JBV_DTFIM //Data base maior que data final do item
							aArea := JBV->(GetArea()) //Guardar posicao da tabela para poder navegar nela.
							
							JDW->(dbSetOrder(1)) //Filial+Cod+Item
							
							If JDW->(DbSeek(xFilial("JDW")+JAR->JAR_CALACA+JBV->JBV_ITEM)) //Localiza se existe algum requerimento
								JBH->(dbSetOrder(7)) // Filial+CODIDE+TIPSOL+TIPO
								
								If JBH->(DbSeek(xFilial("JBH") + PadR(JA2->JA2_NUMRA, TamSX3("JBH_CODIDE")[1]) + "2" + JDW->JDW_TIPREQ )) //2 = Aluno - Procura se o aluno solicito o requerimento
									If JDW->JDW_PAGO == "2" .AND. JBH->JBH_STATUS == "1" //Nao e requerimento pago e situcao nao e cancelada ou indeferido
										lMat   := .T.
									ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "1" .AND. JBH->JBH_STDOCU <> "4" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, somente 1 requerimento para todas as solicitacoes, nao utilizado ainda e nao esta cancelado ou indeferido
										lMat     := .T.
										lAltJBH  := .T.
									ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "2" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, pode ser usado varias vezes e situacao nao e cancelada ou indeferido.
										lMat    := .T.
										lAltJBH := .T.
									Else
										lMat    := .F.
										cMens   := STR0169 //"Nao existe requerimento disponivel para a inclusão da disciplina"
									Endif
									iF lAltJBH
										Aadd(aDadosJBH, JBH->JBH_NUM)
									Endif
								Else //Aluno nao solicitou o requerimento, matricula nao e permitida
									lMat := .F.
									cMens := STR0170 //"Aluno não solicitou requerimento para a inclusão da disciplina"
								Endif
							Else //Nao existe requerimento, entao pode matricular
								lMat  := .T.
							Endif
							
							RestArea(aArea)
						Else
							cMens := STR0171 //"Prazo para Inclusão de disciplinas já ultrapassado."
						Endif
					Endif
				Endif
				lAchou := .F.
				JBV->(dbSkip())
			ENDDO
			
			If Empty(cMens) .And. !lMat
				cMens := STR0172 //"Inclusão de disciplina não pode ser realizada, pois não foram encontrados itens de inclusão de disciplina no Calendário Acadêmico."
			EndIf
		Else
			lMat := .T.
		Endif
	Else
		lMat := .T.
	Endif
Endif
	
if lMarca .And. lExistJE1
	TR4->(dbSetOrder(1)) //"TR4_CURVIG+TR4_PERLET+TR4_HABILI+TR4_TURMA+TR4_NUMRA+TR4_TIPO+TR4_DISCIP"
	cChave := cCurso+cPerlet+cHabilitacao+cTurma+JA2->JA2_NUMRA+"2"+TR1->TR1_DISCIP
	TR4->(dbSeek(cChave))
	While cChave == TR4->(TR4_CURVIG+TR4_PERLET+TR4_HABILI+TR4_TURMA+TR4_NUMRA+TR4_TIPO+TR4_DISCIP)
		TR4->(Reclock("TR4",.F.))
		TR4->D_E_L_E_T_ := "*"
		TR4->(MsUnlock())
		TR4->(dbSkip())
	End
Endif

If lMat .AND. cAcclmat == "1" .AND. lExistJGO//Inclusao/Exclusao de disciplina autorizada segundo o sistema. Verificar parametro de liberacao.
	lMat := .F.
   	JGO->(dbGoTop())	
	JGO->(dbSetOrder(1))
	If JGO->(dbSeek(xFilial("JGO") + RetCodUsr()))
		If lMarca
			If JGO->JGO_INCDIS == "1" //Usuario pode excluir mesmo fora do prazo
				lMat := .T.
				lGravJE1 := .T.
			Else
				cMens := STR0193 //"Usuário não autorizado a realizar inclusão/exclusão de disciplina fora do prazo"
				lMat := .F.
				lGravJE1 := .F.
			Endif
		Else
			If JGO->JGO_EXCDIS == "1" //Usuario pode excluir mesmo fora do prazo
				lMat := .T.
				lGravJE1 := .T.
			Else
				cMens := STR0193 //"Usuário não autorizado a realizar inclusão/exclusão de disciplina fora do prazo
				lMat := .F.
				lGravJE1 := .F.
			Endif
		Endif
	Else
		cMens := STR0193 //"Usuário não autorizado a realizar inclusão/exclusão de disciplina fora do prazo
		lMat := .F.
		lGravJE1 := .F.
	Endif
	
	If !lMat

		If cAcclmat == "2"
			cMens := STR0191 + CHR(10) + STR0192 //"O parametro que libera a matricula fora do prazo MV_ACCLMAT," + CHR(10) + "esta com o valor 2 = Não. Com isso a exclusão não é permitia"
			MsgAlert(cMens)
			lMat := .F.
			lGravJE1 := .F.
			Return
		Else
			cMens := STR0160 //"O usuário não possui autorização para realizar essa matrícula fora do prazo."
			MsgAlert(cMens)
			lMat := .F.
			lGravJE1 := .F.
			Return			
		Endif

	Endif
Else
	lGravJE1 := .F.
	If !lMat
		MsgAlert(cMens)
		Return
	Endif
	
Endif

If lGravJE1 //Grava log de matricula em curso fora do calendario academico
	cCpoVar := "JE1_USER|JE1_DTLIB|JE1_HORLIB|JE1_CURVIG|JE1_PERLET|JE1_HABILI|JE1_TURMA|JE1_NUMRA|JE1_TIPO|JE1_MOTIVO|JE1_DISCIP"
	
	Inclui := .T.
	Altera := .F.
	nOpc   := 3
	aRotina[3, 4] := 3
	
	dbSelectArea("JE1")
	
	RegToMemory( "JE1", .T. )
	
	M->JE1_USER  := RetCodUsr()
	M->JE1_NOMEU := cUserName
	M->JE1_DTLIB := dDataBase
	M->JE1_HORLIB:= Time()
	M->JE1_CURVIG:= cCurso
	M->JE1_PERLET:= cPerlet
	M->JE1_HABILI:= cHabilitacao
	M->JE1_TURMA := cTurma
	M->JE1_NUMRA := JA2->JA2_NUMRA
	M->JE1_NOME  := JA2->JA2_NOME
	If lMarca
		M->JE1_TIPO  := "2"
	Else
		M->JE1_TIPO  := "3"
	Endif
	aAlterar := {"JE1_MOTIVO"}
	dbSelectArea("JE1")
	DEFINE MSDIALOG oDlg1 TITLE "Log" FROM 9,0 TO 28,80 OF oMainWnd
	EnChoice( "JE1", JE1->( Recno() ), nOpc, , , , , , , , , , , , ,.T. )
	ACTIVATE MSDIALOG oDlg1 ON INIT EnchoiceBar(oDlg1, { || If(Obrigatorio(aGets, aTela), (nMat := 1, oDlg1:End()), nMat := 0) }, { || nMat := 0, oDlg1:End()} )
	
	If nMat == 1
		RecLock("TR4", .T.)
		TR4->TR4_USER   := M->JE1_USER
		TR4->TR4_DTLIB  := M->JE1_DTLIB
		TR4->TR4_HORLIB := M->JE1_HORLIB
		TR4->TR4_CURVIG := M->JE1_CURVIG
		TR4->TR4_PERLET := M->JE1_PERLET
		TR4->TR4_HABILI := M->JE1_HABILI
		TR4->TR4_TURMA  := M->JE1_TURMA
		TR4->TR4_NUMRA  := M->JE1_NUMRA
		TR4->TR4_TIPO   := M->JE1_TIPO
		TR4->TR4_MOTIVO := M->JE1_MOTIVO
		TR4->TR4_DISCIP := M->JE1_DISCIP
		TR4->D_E_L_E_T_ := " "
		MsUnlock()
	ElseIf nMat == 0
		lMatricula := .F.
		lGravJE1 := .F.
		Return
	Endif
	aRotina[3, 4] := 2
	lGravJE1 := .F.
	
Endif
/*
if lMarca .and. lSubTurma .and. !Empty(TRB->TRB_SUBTUR) .and. !Empty(cSubTur) .and. Alltrim(TRB->TRB_SUBTUR) <> Alltrim(cSubTur) .and. Empty(TRB->TRB_OUTCUR)
	lAtualiza := .F.
	Aviso("Atenção", "Esta aula não corresponde à subturma do aluno, e por isso não pode ser selecionada.", {"Ok"})
endif
*/
if JAS->JAS_ESCDIA == "1"           
	If lSoDP 
		If !Empty(TRB->TRB_OUTCUR)
			aAdd(aDiscDiaSem, { TRB->(Recno()), TRB->TRB_DIASEM, TRB->TRB_HORA1, TRB->TRB_HORA2, TRB->TRB_DISCIP, TRB->TRB_CODCUR, TRB->TRB_PERLET, TRB->TRB_HABILI, TRB->TRB_TURMA, TRB->TRB_OUTCUR, TRB->TRB_OUTPER, TRB->TRB_OUTHAB, TRB->TRB_OUTTUR,TRB->TRB_SITDIS, .T., if( lSubTurma, TRB->TRB_SUBTUR, Space(4) ) })
		Endif
	Else
		aAdd(aDiscDiaSem, { TRB->(Recno()), TRB->TRB_DIASEM, TRB->TRB_HORA1, TRB->TRB_HORA2, TRB->TRB_DISCIP, TRB->TRB_CODCUR, TRB->TRB_PERLET, TRB->TRB_HABILI, TRB->TRB_TURMA, TRB->TRB_OUTCUR, TRB->TRB_OUTPER, TRB->TRB_OUTHAB, TRB->TRB_OUTTUR, TRB->TRB_SITDIS, .T., if( lSubTurma, TRB->TRB_SUBTUR, Space(4) ) })
	EndIf
else
	TRB->(dbSetOrder(3))
	TRB->(dbSeek(cCurso + cPerLet + cHabilitacao + cTurma + cDisciplin))
	While TRB->TRB_CODCUR  == cCurso .And. TRB->TRB_PERLET == cPerLet .And. TRB->TRB_HABILI == cHabilitacao .And. TRB->TRB_TURMA == cTurma .And. TRB->TRB_DISCIP == cDisciplin .And. ! TRB->(Eof())
		If lSoDP 
			If !Empty(TRB->TRB_OUTCUR) 
				Aadd(aDiscDiaSem, { TRB->(Recno()), TRB->TRB_DIASEM, TRB->TRB_HORA1, TRB->TRB_HORA2, TRB->TRB_DISCIP, TRB->TRB_CODCUR, TRB->TRB_PERLET, TRB->TRB_HABILI, TRB->TRB_TURMA, TRB->TRB_OUTCUR, TRB->TRB_OUTPER, TRB->TRB_OUTHAB, TRB->TRB_OUTTUR, TRB->TRB_SITDIS,  .F., if( lSubTurma, TRB->TRB_SUBTUR, Space(4) ) })
			EndIf
		Else
			If !lSubTurma .or. Empty(TRB->TRB_SUBTUR) .or. Alltrim(TRB->TRB_SUBTUR) == Alltrim(cSubMark) .or. !Empty(TRB->TRB_OUTCUR)
				Aadd(aDiscDiaSem, { TRB->(Recno()), TRB->TRB_DIASEM, TRB->TRB_HORA1, TRB->TRB_HORA2, TRB->TRB_DISCIP, TRB->TRB_CODCUR, TRB->TRB_PERLET, TRB->TRB_HABILI, TRB->TRB_TURMA, TRB->TRB_OUTCUR, TRB->TRB_OUTPER, TRB->TRB_OUTHAB, TRB->TRB_OUTTUR, TRB->TRB_SITDIS , .F., if( lSubTurma, TRB->TRB_SUBTUR, Space(4) ) })
	   		EndIf
		EndIf
		TRB->(dbSkip())
	End
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Consiste a disciplina contra a grade atual do aluno.                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lAtualiza .and. lMarca
	
	JBL->(dbSetOrder(1))
	JBL->(dbSeek(xFilial("JBL") + cCursoJAS + cPerLetJAS + cHabiliJAS + cTurmaJBL + cDisciplin))
	
	JAR->(dbSetOrder(1))
	JAR->(dbSeek(xFilial("JAR") + cCursoJAS + cPerLetJAS + cHabiliJAS))
	
	dDataI1 := If(Empty(JBL->JBL_DATA1),JAR->JAR_DATA1,JBL->JBL_DATA1)
	dDataF1 := If(Empty(JBL->JBL_DATA2),JAR->JAR_DATA2,JBL->JBL_DATA2)
	cCurso1 := cCursoJAS
	cDiscip1 := cDisciplin
	
	For nA := 1 To Len(aDiscDiaSem)
		cDiaSemana := aDiscDiaSem[nA][2]
		cHoraI1    := aDiscDiaSem[nA][3]
		cHoraF1    := aDiscDiaSem[nA][4]
		
		cCurso1		:= if(Empty(aDiscDiaSem[nA,10]),aDiscDiaSem[nA,6],aDiscDiaSem[nA,10])
		cPerLet1	:= if(Empty(aDiscDiaSem[nA,11]),aDiscDiaSem[nA,7],aDiscDiaSem[nA,11])
		cHabili1	:= if(Empty(aDiscDiaSem[nA,12]),aDiscDiaSem[nA,8],aDiscDiaSem[nA,12])
		cTurma1		:= if(Empty(aDiscDiaSem[nA,13]),aDiscDiaSem[nA,9],aDiscDiaSem[nA,13])
		cSubTur1	:= aDiscDiaSem[nA,16]
 		
		cDiscip1 := cDisciplin
		TRB->(dbSetOrder(1))
		TRB->(dbSeek(cCurso + cPerLet + cHabilitacao + cTurma))
		
		While TRB->TRB_CODCUR  == cCurso .And. TRB->TRB_PERLET == cPerLet .And. TRB->TRB_HABILI == cHabilitacao .And. TRB->TRB_TURMA  == cTurma .And. ! TRB->(Eof()) .and. lAtualiza
			
			If TRB->TRB_OK == cMarca
				
				If TRB->TRB_DISCIP == cDisciplin .and. cSituac == TRB->TRB_SITDIS .and. ( (!lSubTurma ) .or. ( lSubTurma .and.  (TRB->TRB_SUBTUR <> cSubTur1) ) )
					lAtualiza := .F.
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ A Disciplina ja esta cadastrada na grade curricular atual.                ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					Help(" ",1,"ACAA060_02")
					
				ElseIf TRB->TRB_DIASEM == cDiaSemana .and. ! TRB->TRB_SITUAC $ "789A"
					
					cCursoJAS  := If(Empty(TRB->TRB_OUTCUR), TRB->TRB_CODCUR, TRB->TRB_OUTCUR)
					cPerLetJAS := If(Empty(TRB->TRB_OUTPER), TRB->TRB_PERLET, TRB->TRB_OUTPER)
					cHabiliJAS := If(Empty(TRB->TRB_OUTHAB), TRB->TRB_HABILI, TRB->TRB_OUTHAB)
					cTurmaJBL  := If(Empty(TRB->TRB_OUTTUR), TRB->TRB_TURMA , TRB->TRB_OUTTUR)
					
					cCurso2 := cCursoJAS
					cDiscip2 := TRB->TRB_DISCIP
					
					// JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_CODDIS+JBL_CODLOC+JBL_CODPRE+JBL_ANDAR+JBL_CODSAL+JBL_DIASEM+JBL_CODHOR+JBL_HORA1+JBL_HORA2
					JBL->(dbSetOrder(7))
					JBL->(dbSeek(xFilial("JBL")+cCursoJAS+cPerLetJAS+cHabiliJAS+cTurmaJBL+TRB->(TRB_DISCIP+TRB_CODLOC+TRB_CODPRE+TRB_ANDAR+TRB_CODSAL+TRB_DIASEM+TRB_CODHOR+TRB_HORA1+TRB_HORA2)))
					
					JAR->(dbSetOrder(1))
					JAR->(dbSeek(xFilial("JAR")+cCursoJAS+cPerLetJAS+cHabiliJAS))
					
					dDataI2 := If(Empty(JBL->JBL_DATA1),JAR->JAR_DATA1,JBL->JBL_DATA1)
					dDataF2 := If(Empty(JBL->JBL_DATA2),JAR->JAR_DATA2,JBL->JBL_DATA2)
					cHoraI2 := TRB->TRB_HORA1
					cHoraF2 := TRB->TRB_HORA2
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se existe conflito de horário e se um dos cursos ou uma das disciplinas comparadas nao é presencial³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If ACConflit( cHoraI1, cHoraF1, cHoraI2, cHoraF2, cDiaSemana, JBL->JBL_DIASEM, dDataI1, dDataF1, dDataI2, dDataF2 ) .and.;
						!AC060NPres( cCurso1, cCursoJAS, aDiscDiaSem[nA,5], TRB->TRB_DISCIP, , cPerLet1, cPerLetJAS, cHabili1, cHabiliJAS, cTurma1, cTurmaJBL, aDiscDiaSem[nA,2], TRB->TRB_DIASEM, aDiscDiaSem[nA,3], TRB->TRB_HORA1, aDiscDiaSem[nA,4], TRB->TRB_HORA2 ) .and.;
							!AC060DtEsp( cDiscip1, cDiscip2, TRB->TRB_DIASEM, cCurso1, cTurma1, cPerLet1, cHabili1, TRB->TRB_ITEM )
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ A Disciplina nao pode ser selecionada, pois existe um conflito de horario ³
						//³ com a grade curricular atual.                                             ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						Help(" ",1,"ACAA060_03")
						lAtualiza := .F.
					EndIf
					
				EndIF
				
			EndIF
			TRB->(dbSkip())
		EndDo
		
		If !lAtualiza
			Exit
		EndIf
	Next nA
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza a marca no Arquivo de Trabalho.                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lAtualiza
	For nA := 1 To Len(aDiscDiaSem)
		TRB->(dbSetOrder(3))
		TRB->(DbGoto(aDiscDiaSem[nA][1]))
		If TRB->TRB_SITDIS == cSitDisAnt
	   		RecLock("TRB", .F.)
			//TRB->TRB_OK := If( lMarca .and. (!lSubTurma .or. Empty(TRB->TRB_SUBTUR) .or. Alltrim(TRB->TRB_SUBTUR) == Alltrim(cSubMark) .or. Empty(TRB->TRB_OUTCUR)), cMarca, "  ")
			If lMarca .and. TRB->TRB_OUTCUR == cOutCurso .and. TRB->TRB_OUTPER == cOutPeriodo .and. TRB->TRB_OUTHAB == cOutHabilit .and. TRB->TRB_OUTTUR == cOutTurma .and.;
			   (!lSubTurma .or. Empty(TRB->TRB_SUBTUR) .or. Alltrim(TRB->TRB_SUBTUR) == Alltrim(cSubMark))
				TRB->TRB_OK := cMarca
			Else
				TRB->TRB_OK := "  "
			EndIf
			TRB->(MsUnlock())
		endif
	Next nA
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a posicao do Arquivo de trabalho TRB.                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DBselectArea("TRB") 

TRB->(dbSetOrder(1))
TRB->(dbGoto(nRecnoTRB))

If lAtualiza
	oMark:oBrowse:Refresh()
EndIf

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060OUTMR     ³ Autor ³ Marcos Cesar    ³ Data ³ 20/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua a marca no Arquivo de Trabalho do MsSelect dos      ³±±
±±³          ³ outros cursos.                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC060OUTMR(ExpC1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Marca da MsSelect                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC060OUTMR(cMarca,oMark)

Local aArea          	:= GetArea()
Local cOutCurso      	:= TR1->TR1_CURSO
Local cOutPerLet     	:= TR1->TR1_PERLET
Local cOutHabili     	:= TR1->TR1_HABILI
Local cOutTurma      	:= TR1->TR1_TURMA
Local cOutSub	      	:= If( lSubTurma, TR1->TR1_SUBTUR, "" )
Local cDisciplin    	:= ""
Local cDiaSemana     	:= ""
Local cDescCurso     	:= ""
Local lAtualiza      	:= .T.
Local lMarca         	:= If(TR1->TR1_OK <> cMarca, .T., .F.)
Local lCoRequisito   	:= .F.
Local nRecnoTRB 	 	:= TRB->(Recno())
Local nRecnoTR1			:= TR1->(Recno())
Local nA             	:= 0
Local dDataI1, dDataF1, dDataI2, dDataF2
Local cHoraI1, cHoraF1, cHoraI2, cHoraF2
Local cCurso1, cCurso2, cDiscip1, cDiscip2
Local cPerLet1, cPerLet2, cHabili1, cHabili2, cTurma1, cTurma2
Local lEscDia 			:= .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array com todos os dias da semana no qual a disciplina e ministrada.      ³
//³ Estrutura :                                                               ³
//³                                                                           ³
//³ aArray[n][1] : Codigo da Disciplina                                       ³
//³ aArray[n][2] : Dia da semana                                              ³
//³ aArray[n][3] : Hora 1                                                     ³
//³ aArray[n][4] : Hora 2                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aDiscDiaSem := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array com as disciplinas cujo horario deve ser comparado com a grade atual³
//³ do aluno. Estrutura :                                                     ³
//³                                                                           ³
//³ aArray[1] : Codigo da Disciplina                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aDisciplinas := { TR1->TR1_DISCIP }

Local lAchou		:= .F. //Flag para procurar apenas em um indice da tabela JDY
Local lMat          := .F. //indica se pode realizar a matricula
Local cMens			:= ""
Local cAcclmat      := Iif(lExistJE1, GetMV("MV_ACCLMAT"), "2")

Private lGravJE1     := .F. //indica se deve ser gravado a tabela JE1 de logs
Private cCpoVar

If lVisual
	Return NIL
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a grade curricular pode ser alterada.                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aCursos[nPosCurso][8] == "2"  // Altera Grade (1=Sim;2=Nao)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ A Alocacao do aluno nao pode ser alterada, pois a grade curricular do cur-³
	//³ so/periodo letivo, nao permite.                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Help(" ",1,"ACAA060_11")
	
	Return Nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe Pre-requisito para essa disciplina e se ela ja foi cur-³
//³ sada pelo aluno.                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JAE->(dbSetOrder(1))
JAE->(dbSeek( xFilial("JAE") + TR1->TR1_DISCIP ))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe Pre-requisito para essa disciplina.                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lMarca
	If ! Empty(A350PreReq(M->JA2_NUMRA, cCurso, TR1->TR1_CURSO, TR1->TR1_PERLET, TR1->TR1_HABILI, TR1->TR1_DISCIP))
		lAtualiza := .F.
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ O Pre-requisito dessa disciplina nao foi cursado.                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Help(" ",1,"ACAA060_07")
		
	EndIf
EndIf

if lMarca
	JAS->( dbSetOrder(3) )	// JAS_FILIAL+JAS_CODDIS
	if JAS->( dbSeek( xFilial("JAS")+TR1->TR1_DISCIP ) )
		if TR3->( dbSeek( JAS->JAS_PERLET+TR1->TR1_DISCIP ) .and. TR3_OK == cMarca )
			lAtualiza := .F.
			// Atencão # Esta disciplina encontra-se dispensada para o aluno e por isso não poderá ser selecionada. # Verifique os aproveitamentos de estudos do aluno.
			Aviso( STR0118,STR0119+Chr(13)+Chr(10)+Chr(13)+Chr(10)+STR0120, {"Ok"}, 2 )
		endif
	endif
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se existe Co-requisito para essa disciplina.                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(JAE->JAE_COREQ)
	Aadd(aDisciplinas, JAE->JAE_COREQ)
	
	lCoRequisito := .T.
	
EndIf

If lAtualiza
	
	For nA := 1 To Len(aDisciplinas)
		if Posicione("JAS",2,xFilial("JAS")+cOutCurso + cOutPerLet + cOutHabili + aDisciplinas[nA], "JAS_ESCDIA") == "1"
			Aadd(aDiscDiaSem, { TR1->(Recno()), TR1->TR1_DIASEM, TR1->TR1_HORA1, TR1->TR1_HORA2, TR1->TR1_DISCIP, TR1->TR1_CURSO, TR1->TR1_PERLET, TR1->TR1_HABILI, TR1->TR1_TURMA, "", "", "", "", .T., if( lSubTurma, TR1->TR1_SUBTUR, Space(4) ) })
			//Aadd(aDiscDiaSem, { TR1->TR1_DISCIP, TR1->TR1_DIASEM, TR1->TR1_HORA1, TR1->TR1_HORA2, .T., TR1->( RecNo() ) })
		else
			TR1->(dbSetOrder(3))
			TR1->(dbSeek(cOutCurso + cOutPerLet + cOutHabili + cOutTurma + aDisciplinas[nA]))
			While !TR1->(Eof()) .And. TR1->( TR1_CURSO + TR1_PERLET + TR1_HABILI + TR1_TURMA + TR1_DISCIP ) == cOutCurso + cOutPerLet + cOutHabili + cOutTurma +  aDisciplinas[nA]
				if !lSubTurma .or. Empty(TR1->TR1_SUBTUR) .or. TR1->TR1_SUBTUR == cOutSub
					Aadd(aDiscDiaSem, { TR1->(Recno()), TR1->TR1_DIASEM, TR1->TR1_HORA1, TR1->TR1_HORA2, TR1->TR1_DISCIP, TR1->TR1_CURSO, TR1->TR1_PERLET, TR1->TR1_HABILI, TR1->TR1_TURMA, "", "", "", "", .F., if( lSubTurma, TR1->TR1_SUBTUR, Space(4) ) })
					//Aadd(aDiscDiaSem, { TR1->TR1_DISCIP, TR1->TR1_DIASEM, TR1->TR1_HORA1, TR1->TR1_HORA2, .F., TR1->( RecNo() ) })
				endif
				TR1->(dbSkip())
			EndDo
		endif
	Next nA
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Consiste a disciplina contra a grade atual do aluno e contra as outras    ³
	//³ disciplinas selecionadas pelo usuario.                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lMarca
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Salva a posicao do Arquivo de Trabalho da grade curricular atual.         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		For nA := 1 To Len(aDiscDiaSem)
			cDisciplin := aDiscDiaSem[nA][5]
			cDiaSemana := aDiscDiaSem[nA][2]
			lEscDia    := aDiscDiaSem[nA][14]

			cCurso1		:= if(Empty(aDiscDiaSem[nA,10]),aDiscDiaSem[nA,6],aDiscDiaSem[nA,10])
			cPerLet1	:= if(Empty(aDiscDiaSem[nA,10]),aDiscDiaSem[nA,7],aDiscDiaSem[nA,11])
			cHabili1	:= if(Empty(aDiscDiaSem[nA,10]),aDiscDiaSem[nA,8],aDiscDiaSem[nA,12])
			cTurma1		:= if(Empty(aDiscDiaSem[nA,10]),aDiscDiaSem[nA,9],aDiscDiaSem[nA,13])
			cDiscip1    := cDisciplin
			
			cHoraI1 := aDiscDiaSem[nA][3]
			cHoraF1 := aDiscDiaSem[nA][4]
			
			JBL->(dbSetOrder(1))
			JBL->(dbSeek(xFilial("JBL") + cOutCurso + cOutPerLet + cOutHabili + cOutTurma + cDisciplin))
			
			JAR->(dbSetOrder(1)) // JAR_FILIAL+JAR_CODCUR+JAR_PERLET
			JAR->(dbSeek(xFilial("JAR") + cOutCurso + cOutPerLet + cOutHabili))
			
			cCurso1 := cOutCurso
			cDiscip1 := cDisciplin
			
			dDataI1 := If(Empty(JBL->JBL_DATA1),JAR->JAR_DATA1,JBL->JBL_DATA1)
			dDataF1 := If(Empty(JBL->JBL_DATA2),JAR->JAR_DATA2,JBL->JBL_DATA2)
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Consiste a disciplina contra a grade atual do aluno.                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TRB->(dbSetOrder(1))
			TRB->(dbSeek(cCurso + cPerLet + cHabilitacao + cTurma ))
			
			While TRB->TRB_CODCUR  == cCurso .And. TRB->TRB_PERLET == cPerLet .And. TRB->TRB_HABILI == cHabilitacao .And. TRB->TRB_TURMA == cTurma .And. ! TRB->(Eof()) .and. lAtualiza
				If TRB->TRB_OK == cMarca
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica se a disciplina ja esta cadastrada na Grade Curricular.          ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If TRB->TRB_DISCIP == cDisciplin
						lAtualiza := .F.
						
						If lCoRequisito
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ A Disciplina ja esta cadastrada na grade curricular atual.                ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							Help(" ",1,"ACAA060_09")
						Else
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ A Disciplina ja esta cadastrada na grade curricular atual.                ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							Help(" ",1,"ACAA060_02")
						EndIf
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica se existe conflito de horario.                                   ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					ElseIf TRB->TRB_DIASEM == cDiaSemana .and. ! TRB->TRB_SITUAC $ "789A"
						
						cHoraI2 := TRB->TRB_HORA1
						cHoraF2 := TRB->TRB_HORA2
						
						If Empty(TRB->TRB_OUTCUR)
							// JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_CODDIS+JBL_CODLOC+JBL_CODPRE+JBL_ANDAR+JBL_CODSAL+JBL_DIASEM+JBL_CODHOR+JBL_HORA1+JBL_HORA2
							JBL->(dbSetOrder(7))
							JBL->(dbSeek(xFilial("JBL")+TRB->(TRB_CODCUR+TRB_PERLET+TRB_HABILI+TRB_TURMA+TRB_DISCIP+TRB_CODLOC+TRB_CODPRE+TRB_ANDAR+TRB_CODSAL+TRB_DIASEM+TRB_CODHOR+TRB_HORA1+TRB_HORA2)))
							
							//JBL->(dbSetOrder(1)) // JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_TURMA+JBL_CODDIS+JBL_MATPRF
							//JBL->(dbSeek(xFilial("JBL")+TRB->TRB_CODCUR+TRB->TRB_PERLET+TRB->TRB_HABILI+TRB->TRB_TURMA+TRB->TRB_DISCIP))
							
							JAR->(dbSetOrder(1)) // JAR_FILIAL+JAR_CODCUR+JAR_PERLET
							JAR->(dbSeek(xFilial("JAR")+TRB->TRB_CODCUR+TRB->TRB_PERLET+TRB->TRB_HABILI))
							cCurso2		:= TRB->TRB_CODCUR
							cPerLet2	:= TRB->TRB_PERLET
							cHabili2	:= TRB->TRB_HABILI
							cTurma2		:= TRB->TRB_TURMA
						Else
							// JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_CODDIS+JBL_CODLOC+JBL_CODPRE+JBL_ANDAR+JBL_CODSAL+JBL_DIASEM+JBL_CODHOR+JBL_HORA1+JBL_HORA2
							JBL->(dbSetOrder(7))
							JBL->(dbSeek(xFilial("JBL")+TRB->(TRB_OUTCUR+TRB_OUTPER+TRB_OUTHAB+TRB_OUTTUR+TRB_DISCIP+TRB_CODLOC+TRB_CODPRE+TRB_ANDAR+TRB_CODSAL+TRB_DIASEM+TRB_CODHOR+TRB_HORA1+TRB_HORA2)))
							
							//JBL->(dbSetOrder(1)) // JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_TURMA+JBL_CODDIS+JBL_MATPRF
							//JBL->(dbSeek(xFilial("JBL")+TRB->TRB_OUTCUR+TRB->TRB_OUTPER+TRB->TRB_OUTHAB+TRB->TRB_OUTTUR+TRB->TRB_DISCIP))
							
							JAR->(dbSetOrder(1)) // JAR_FILIAL+JAR_CODCUR+JAR_PERLET
							JAR->(dbSeek(xFilial("JAR")+TRB->TRB_OUTCUR+TRB->TRB_OUTPER+TRB->TRB_OUTHAB))
							cCurso2		:= TRB->TRB_OUTCUR
							cPerLet2	:= TRB->TRB_OUTPER
							cHabili2	:= TRB->TRB_OUTHAB
							cTurma2		:= TRB->TRB_OUTTUR
						EndIF
						
						cDiscip2 := TRB->TRB_DISCIP
						
						dDataI2 := If(Empty(JBL->JBL_DATA1),JAR->JAR_DATA1,JBL->JBL_DATA1)
						dDataF2 := If(Empty(JBL->JBL_DATA2),JAR->JAR_DATA2,JBL->JBL_DATA2)
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica se existe conflito de horário e se um dos cursos ou uma das disciplinas comparadas nao é presencial³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If ACConflit( cHoraI1, cHoraF1, cHoraI2, cHoraF2, cDiaSemana, JBL->JBL_DIASEM, dDataI1, dDataF1, dDataI2, dDataF2 ) .and.;
							!AC060NPres( cCurso1, cCurso2, aDiscDiaSem[nA,5], TRB->TRB_DISCIP, , cPerLet1, cPerLet2, cHabili1, cHabili2, cTurma1, cTurma2, aDiscDiaSem[nA,2], TRB->TRB_DIASEM, aDiscDiaSem[nA,3], TRB->TRB_HORA1, aDiscDiaSem[nA,4], TRB->TRB_HORA2 ) .and.;
							!AC060DtEsp( cDiscip1, cDiscip2, TRB->TRB_DIASEM, cCurso1, cTurma1, cPerLet1, cHabili1, TRB->TRB_ITEM )
							
							lAtualiza := .F.
							
							If lCoRequisito
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ A Disciplina e seu co-requisito nao podem ser selecionados, pois existe um³
								//³ conflito de horario com a grade curricular atual.                         ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								Help(" ",1,"ACAA060_08")
							Else
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ A Disciplina nao pode ser selecionada, pois existe um conflito de horario ³
								//³ com a grade curricular atual.                                             ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								Help(" ",1,"ACAA060_03")
							EndIf
						EndIf
						
					EndIf
					
					If GetNewPar("MV_ACVALDI", "1")	$ "23" //1-Libera 2-Pergunta 3-Bloqueia
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica se o aluno já cursou esta disciplina e foi aprovado na mesma em algum período letivo³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If ACVerSitDi( JA2->JA2_NUMRA, cCurso, cHabilitacao, cDisciplin, "2" )
							If GetNewPar("MV_ACVALDI", "1") == "2"					//Pergunta
								If Aviso( STR0118,STR0141,{STR0142,STR0143} ) == 2 	//"Este aluno já foi aprovado nesta disciplina em outro período letivo. Confirma a seleção?" // "&Sim"  //  "&Não"
									lAtualiza := .F.
								EndIf
							Else													//Bloqueia
								Help(" ", 1, "ACAA060_31") 							//A disciplina nao pode ser selecionada, pois o aluno já se encontra aprovado na mesma em outro período letivo.
								lAtualiza := .F.
							EndIf
						EndIf
					EndIf
				EndIf
				
				TRB->(dbSkip())
			EndDo
			
			If !lAtualiza
				Exit
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Consiste a disciplina contra as outras disciplinas selecionadas.          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TR1->(dbSetOrder(2))
			TR1->(dbSeek(cMarca))
			
			While TR1->TR1_OK == cMarca .And. ! TR1->(Eof()) .And. lAtualiza
				// So verifica conflitos em outras disciplinas
				if TR1->( TR1_CURSO+TR1_PERLET+TR1_HABILI+TR1_TURMA+TR1_DISCIP <> cOutCurso+cOutPerLet+cOutHabili+aDisciplinas[1] )
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica se a disciplina ja foi selecionada em outro curso.               ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					JC8->(dbSetOrder(1))
					If TR1->TR1_DISCIP == cDisciplin .and. !lEscDia .Or. (JC8->(dbSeek(xFilial("JC8")+ TR1->TR1_DISCIP+cDisciplin )) .Or. JC8->(dbSeek(xFilial("JC8")+cDisciplin + TR1->TR1_DISCIP)) .and. !lEscDia)
						cDescCurso := Posicione("JAH",1,xFilial("JAH") + TR1->TR1_CURSO,"JAH_DESC")
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ A Disciplina ja foi selecionada em outro curso.                           ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						Help(" ",1,"ACAA060_12",,Chr(13)+Chr(10)+;
												STR0053 + ": " + TR1->TR1_CURSO  + " - " + AllTrim(cDescCurso) + Chr(13)+Chr(10) +; 		//Curso
												STR0059 + ": " + TR1->TR1_PERLET + Chr(13)+Chr(10) +;                             			//Peróodo Letivo
												If(!Empty(TR1->TR1_HABILI), STR0105 + ": " + TR1->TR1_HABILI + Chr(13)+Chr(10) , "" )+;   	//Habilitação
												STR0055 + ": " + TR1->TR1_TURMA  + " ", 4, 2)                         						//Turma
						lAtualiza  := .F.					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica se existe conflito de horario.                                   ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					ElseIf TR1->TR1_DIASEM == cDiaSemana
						
						cHoraI2 := TR1->TR1_HORA1
						cHoraF2 := TR1->TR1_HORA2
						
						// JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_CODDIS+JBL_CODLOC+JBL_CODPRE+JBL_ANDAR+JBL_CODSAL+JBL_DIASEM+JBL_CODHOR+JBL_HORA1+JBL_HORA2
						JBL->(dbSetOrder(7))
						JBL->(dbSeek(xFilial("JBL")+TR1->(TR1_CURSO+TR1_PERLET+TR1_HABILI+TR1_TURMA+TR1_DISCIP+TR1_CODLOC+TR1_CODPRE+TR1_ANDAR+TR1_CODSAL+TR1_DIASEM+TR1_CODHOR+TR1_HORA1+TR1_HORA2)))
						
						JAR->(dbSetOrder(1)) // JAR_FILIAL+JAR_CODCUR+JAR_PERLET
						JAR->(dbSeek(xFilial("JAR")+TR1->TR1_CURSO+TR1->TR1_PERLET+TR1->TR1_HABILI))
						
						cCurso2 := TR1->TR1_CURSO
						cDiscip2 := TR1->TR1_DISCIP
						
						dDataI2 := If(Empty(JBL->JBL_DATA1),JAR->JAR_DATA1,JBL->JBL_DATA1)
						dDataF2 := If(Empty(JBL->JBL_DATA2),JAR->JAR_DATA2,JBL->JBL_DATA2)
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica se existe conflito de horário e se um dos cursos ou uma das disciplinas comparadas nao é presencial³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If ACConflit( cHoraI1, cHoraF1, cHoraI2, cHoraF2, cDiaSemana, JBL->JBL_DIASEM, dDataI1, dDataF1, dDataI2, dDataF2 ) .and.;
							!AC060NPres( cCurso1, TR1->TR1_CURSO, aDiscDiaSem[nA,5], TR1->TR1_DISCIP, , cPerLet1, TR1->TR1_PERLET, cHabili1, TR1->TR1_HABILI, cTurma1, TR1->TR1_TURMA, aDiscDiaSem[nA,2], TR1->TR1_DIASEM, aDiscDiaSem[nA,3], TR1->TR1_HORA1, aDiscDiaSem[nA,4], TR1->TR1_HORA2 ) .and.;
							!AC060DtEsp( cDiscip1, cDiscip2, TR1->TR1_DIASEM, cCurso1, cTurma1, cPerLet1, cHabili1, TR1->TR1_ITEM )
							
							cDescCurso := Posicione("JAH",1,xFilial("JAH") + TR1->TR1_CURSO,"JAH_DESC")
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Existe conflito de horario com uma disciplina selecionada em outro curso  ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							Help(" ",1,"ACAA060_13",,Chr(13)+Chr(10)+;
													STR0053 + ": " + TR1->TR1_CURSO  + " - " + AllTrim(cDescCurso) + Chr(13)+Chr(10) 	+;	//Curso
													STR0059 + ": " + TR1->TR1_PERLET + Chr(13)+Chr(10)+;                             		//Peróodo Letivo
													If(!Empty(TR1->TR1_HABILI), STR0105 + ": " + TR1->TR1_HABILI + Chr(13)+Chr(10),"")	+;	//Habilitação
													STR0055 + ": " + TR1->TR1_TURMA  + " ", 4, 2)                         					//Turma
							lAtualiza  := .F.
						EndIf
	
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica se existe conflito de horario dentro do dia da semana antes da gravação  ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If lAtualiza
							If ACConflit( cHoraI1, cHoraF1, cHoraI2, cHoraF2, cDiaSemana, TR1->TR1_DIASEM, dDataI1, dDataF1, dDataI2, dDataF2 ) .And.;
								!AC060NPres( cCurso1, cCurso2, cDiscip1, cDiscip2 ) .And.;
								!AC060DtEsp( cDiscip1, cDiscip2, TR1->TR1_DIASEM, cCurso1, cTurma1, cPerLet1, cHabili1, TR1->TR1_ITEM )
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ A Disciplina nao pode ser selecionada, pois existe um conflito de horario ³
								//³ com a grade curricular atual                                              ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								Help(" ",1,"ACAA060_03")
								lAtualiza  := .F.
							EndIf
						EndIf	
					EndIf
				endif
				TR1->(dbSkip())
			EndDo
			
			If !lAtualiza
				Exit
			EndIf
		Next nA
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Restaura a posicao do Arquivo de trabalho TRB.                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TRB->(dbGoto(nRecnoTRB))
		
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o Periodo Letivo utiliza Calendario de Matricula.               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JAR->(dbSetOrder(1))//Filial+codcur+perlet+habili
JAR->(dbSeek(xFilial("JAR")+cCurso+cPerLet+cHabilitacao))

If lExistJDY .and. lExistJDW .and. lAtualiza .and. lMarca .and. !JAR->(Eof()) .And. JAR->( FieldPos("JAR_CALMAT") ) > 0 .And. JAR->JAR_CALMAT == '1' .and. JBV->( FieldPos( "JBV_TIPOAT" ) ) > 0 //Utiliza calendario
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o Curso Padrao ao qual o Curso Vigente esta relacionado.           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JAH->(dbSetOrder(1))
	JAH->(dbSeek(xFilial("JAH")+cCurso))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa o Calendario Academico.                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JBV->(dbSetOrder(1))//Filial+codcalen+item
	JBV->(dbSeek(xFilial("JBV")+JAR->JAR_CALACA))
	
	While !lMat .And. JBV->(!EOF()) .AND. xFilial("JBV")+JAR->JAR_CALACA == JBV->JBV_FILIAL+JBV->JBV_COD
		If JBV->JBV_TIPOAT == "3" //Inclusao
			JDY->(dbSetOrder(2))//Filial+curpad+turno+perlet
			
			If !lMat .AND. !lAchou .AND. JDY->(DbSeek(xFilial("JDY")+JAH->JAH_CURSO+JAH->JAH_TURNO+JAR->JAR_PERLET))
				lAchou := .T.
				
				If dDataBase < JBV->JBV_DTINI // Dt inicial de Inclusao de disciplina menor que data atual
					cMens := STR0168 //"Inclusão de disciplina não pode ser realizada, pois a data esta  fora do calendário de inclusão de disciplina."
					lMat  := .F.
				ElseIF dDataBase <= JBV->JBV_DTFIM //Data base maior que data final do item
					aArea := JBV->(GetArea()) //Guardar posicao da tabela para poder navegar nela.
					
					JDW->(dbSetOrder(1)) //Filial+Cod+Item
					
					If JDW->(DbSeek(xFilial("JDW")+JAR->JAR_CALACA+JBV->JBV_ITEM)) //Localiza se existe algum requerimento
						JBH->(dbSetOrder(7)) // Filial+CODIDE+TIPSOL+TIPO
						If JBH->(DbSeek(xFilial("JBH") + PadR(JA2->JA2_NUMRA, TamSX3("JBH_CODIDE")[1]) + "2" + JDW->JDW_TIPREQ )) //2 = Aluno - Procura se o aluno solicito o requerimento
							If JDW->JDW_PAGO == "2" .AND. JBH->JBH_STATUS == "1" //Nao e requerimento pago e situcao nao e cancelada ou indeferido
								lMat   := .T.
							ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "1" .AND. JBH->JBH_STDOCU <> "4" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, somente 1 requerimento para todas as solicitacoes, nao utilizado ainda e nao esta cancelado ou indeferido
								lMat     := .T.
								lAltJBH  := .T.
							ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "2" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, pode ser usado varias vezes e situacao nao e cancelada ou indeferido.
								lMat    := .T.
								lAltJBH := .T.
							Else
								lMat    := .F.
								cMens   := STR0168 //"Nao existe requerimento disponivel para a inclusão da disciplina."
							Endif
							iF lAltJBH
								Aadd(aDadosJBH, JBH->JBH_NUM)
							Endif
						Else //Aluno nao solicitou o requerimento, inclusao nao e permitida
							lMat := .F.
							cMens := STR0170 //"Aluno não solicitou requerimento para a inclusão da disciplina"
						Endif
					Else //Nao existe requerimento, entao pode incluir
						lMat  := .T.
					Endif
					
					RestArea(aArea)
				Else
					cMens := STR0171 //"Prazo para Inclusão já ultrapassado."
				Endif
			Endif
			
			JDY->(dbSetOrder(3))//Filial+codcalen+item
			
			If !lMat .AND.  !lAchou .AND. JDY->(DbSeek(xFilial("JDY")+JAH->JAH_CURSO+JAR->JAR_PERLET))
				lAchou := .T.
				
				If dDataBase < JBV->JBV_DTINI // Dt inicial de matricula menor que data atual
					cMens := STR0168 //"Inclusão de disciplina não pode ser realizada, pois a data está fora do calendário de inclusão de disciplina."
					lMat  := .F.
				ElseIF dDataBase <= JBV->JBV_DTFIM //Data base maior que data final do item
					aArea := JBV->(GetArea()) //Guardar posicao da tabela para poder navegar nela.
					JDW->(dbSetOrder(1)) //Filial+Cod+Item
					
					If JDW->(DbSeek(xFilial("JDW")+JAR->JAR_CALACA+JBV->JBV_ITEM)) //Localiza se existe algum requerimento
						JBH->(dbSetOrder(7)) // Filial+CODIDE+TIPSOL+TIPO
						
						If JBH->(DbSeek(xFilial("JBH") + PadR(JA2->JA2_NUMRA, TamSX3("JBH_CODIDE")[1]) + "2" + JDW->JDW_TIPREQ )) //2 = Aluno - Procura se o aluno solicito o requerimento
							If JDW->JDW_PAGO == "2" .AND. JBH->JBH_STATUS == "1" //Nao e requerimento pago e situcao nao e cancelada ou indeferido
								lMat   := .T.
							ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "1" .AND. JBH->JBH_STDOCU <> "4" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, somente 1 requerimento para todas as solicitacoes, nao utilizado ainda e nao esta cancelado ou indeferido
								lMat     := .T.
								lAltJBH  := .T.
							ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "2" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, pode ser usado varias vezes e situacao nao e cancelada ou indeferido.
								lMat    := .T.
								lAltJBH := .T.
							Else
								lMat    := .F.
								cMens   := STR0169 //"Nao existe requerimento disponivel para a inclusão de disciplinas."
							Endif
							iF lAltJBH
								Aadd(aDadosJBH, JBH->JBH_NUM)
							Endif
						Else //Aluno nao solicitou o requerimento, matricula nao e permitida
							lMat := .F.
							cMens := STR0170 //"Aluno não solicitou requerimento para a inclusão de disciplina"
						Endif
					Else //Nao existe requerimento, entao pode incluir a disciplina
						lMat  := .T.
					Endif
					
					RestArea(aArea)
				Else
					cMens := STR0171 //"Prazo para Inclusão já ultrapassado."
				Endif
			Endif
			
			JDY->(dbSetOrder(2))//Filial+codcalen+item
			
			If  !lMat .AND. !lAchou .AND. JDY->(DbSeek(xFilial("JDY")+JAH->JAH_CURSO+JAH->JAH_TURNO))
				lAchou := .T.
				
				If dDataBase < JBV->JBV_DTINI // Dt inicial de matricula menor que data atual
					cMens := STR0168 //"Inclusão de disciplina não pode ser realizada, pois a data está fora do calendário de inclusão de disciplinas."
					lMat  := .F.
				ElseIF dDataBase <= JBV->JBV_DTFIM //Data base maior que data final do item
					aArea := JBV->(GetArea()) //Guardar posicao da tabela para poder navegar nela.
					JDW->(dbSetOrder(1)) //Filial+Cod+Item
					
					If JDW->(DbSeek(xFilial("JDW")+JAR->JAR_CALACA+JBV->JBV_ITEM)) //Localiza se existe algum requerimento
						JBH->(dbSetOrder(7)) // Filial+CODIDE+TIPSOL+TIPO
						
						If JBH->(DbSeek(xFilial("JBH") + PadR(JA2->JA2_NUMRA, TamSX3("JBH_CODIDE")[1]) + "2" + JDW->JDW_TIPREQ )) //2 = Aluno - Procura se o aluno solicito o requerimento
							If JDW->JDW_PAGO == "2" .AND. JBH->JBH_STATUS == "1" //Nao e requerimento pago e situcao nao e cancelada ou indeferido
								lMat   := .T.
							ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "1" .AND. JBH->JBH_STDOCU <> "4" .AND. JBH->JBH_STATUS $ "1" //Requerimento precisa ser pago, somente 1 requerimento para todas as solicitacoes, nao utilizado ainda e nao esta cancelado ou indeferido
								lMat     := .T.
								lAltJBH  := .T.
							ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "2" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, pode ser usado varias vezes e situacao nao e cancelada ou indeferido.
								lMat    := .T.
								lAltJBH := .T.
							Else
								lMat    := .F.
								cMens   := STR0169 //"Nao existe requerimento disponivel para a inclusão da disciplina"
							Endif
							iF lAltJBH
								Aadd(aDadosJBH, JBH->JBH_NUM)
							Endif
						Else //Aluno nao solicitou o requerimento, matricula nao e permitida
							lMat := .F.
							cMens := STR0170 //"Aluno não solicitou requerimento para a inclusão da disciplina"
						Endif
					Else //Nao existe requerimento, entao pode matricular
						lMat  := .T.
					Endif
					
					RestArea(aArea)
				Else
					cMens := STR0171 //"Prazo para Inclusão já ultrapassado."
				Endif
			Endif
		Endif
		lAchou := .F.
		JBV->(dbSkip())
	ENDDO
	
	If Empty(cMens) .And. !lMat
		cMens := STR0172 //"Inclusão de disciplina não pode ser realizada, pois não foram encontrados itens de inclusão de disciplina no Calendário Acadêmico."
	EndIf
Else
	lMat := .T.
Endif

if !lMarca .And. lExistJE1
	TR4->(dbSetOrder(1)) //"TR4_CURVIG+TR4_PERLET+TR4_HABILI+TR4_TURMA+TR4_NUMRA+TR4_TIPO+TR4_DISCIP"
	cChave := cCurso+cPerlet+cHabilitacao+cTurma+JA2->JA2_NUMRA+"2"+TR1->TR1_DISCIP
	TR4->(dbSeek(cChave))
	While cChave == TR4->(TR4_CURVIG+TR4_PERLET+TR4_HABILI+TR4_TURMA+TR4_NUMRA+TR4_TIPO+TR4_DISCIP)
		TR4->(Reclock("TR4",.F.))
		TR4->D_E_L_E_T_ := "*"
		TR4->(MsUnlock())
		TR4->(dbSkip())
	End
Endif

If !lMat .AND. cAcclmat == "1" .AND. lExistJGO//Matricula nao autorizada segundo o sistema. Verificar parametro de liberacao.
   	JGO->(dbGoTop())	
	JGO->(dbSetOrder(1))
	If JGO->(dbSeek(xFilial("JGO") + RetCodUsr()))
		If JGO->JGO_EXCDIS == "1" //Usuario pode excluir mesmo fora do prazo
			lMat := .T.
			lGravJE1 := .T.
		Endif
	Endif
	
	If !lMat
		If cAcclmat == "2"
			cMens := STR0191 + CHR(10) + STR0192//"O parametro que libera a exclusão de dsiciplinas MV_ACCLMAT," + CHR(10) + "esta com o valor 2 = Não. Com isso a exclusão não é permitia"
			MsgAlert(cMens)
			lMat := .F.
			lGravJE1 := .F.
			Return
		Else
			MsgAlert(cMens)
			lMat := .F.
			lGravJE1 := .F.
			Return
		Endif
	Endif
Else
	lGravJE1 := .F.
Endif

If lGravJE1 //Grava log de matricula em curso fora do calendario academico
	
	cCpoVar := "JE1_USER|JE1_DTLIB|JE1_HORLIB|JE1_CURVIG|JE1_PERLET|JE1_HABILI|JE1_TURMA|JE1_NUMRA|JE1_TIPO|JE1_MOTIVO|JE1_DISCIP"
	
	Inclui := .T.
	Altera := .F.
	nOpc   := 3
	aRotina[3, 4] := 3
	RegToMemory( "JE1", .T. )
	
	M->JE1_USER  := RetCodUsr()
	M->JE1_NOMEU := cUserName
	M->JE1_DTLIB := dDataBase
	M->JE1_HORLIB:= Time()
	M->JE1_CURVIG:= cCurso
	M->JE1_PERLET:= cPerlet
	M->JE1_HABILI:= cHabilitacao
	M->JE1_TURMA := cTurma
	M->JE1_NUMRA := JA2->JA2_NUMRA
	M->JE1_NOME  := JA2->JA2_NOME
	If lMarca
		M->JE1_TIPO  := "2"
	Else
		M->JE1_TIPO  := "3"
	Endif
	aAlterar := {"JE1_MOTIVO"}
	dbSelectArea("JE1")
	DEFINE MSDIALOG oDlg TITLE "Log" FROM 9,0 TO 28,80 OF oMainWnd
	EnChoice( "JE1", JE1->( Recno() ), nOpc, , , , , , , , , , , , ,.T. )
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nMat := 1,oDlg:End()},{||nMat := 0,oDlg:End()})
	
	If nMat == 1
		RecLock("TR4", .T.)
		TR4->TR4_USER   := M->JE1_USER
		TR4->TR4_DTLIB  := M->JE1_DTLIB
		TR4->TR4_HORLIB := M->JE1_HORLIB
		TR4->TR4_CURVIG := M->JE1_CURVIG
		TR4->TR4_PERLET := M->JE1_PERLET
		TR4->TR4_HABILI := M->JE1_HABILI
		TR4->TR4_TURMA  := M->JE1_TURMA
		TR4->TR4_NUMRA  := M->JE1_NUMRA
		TR4->TR4_TIPO   := M->JE1_TIPO
		TR4->TR4_MOTIVO := M->JE1_MOTIVO
		TR4->TR4_DISCIP := M->JE1_DISCIP
		TR4->D_E_L_E_T_ := " "
		MsUnlock()
	ElseIf nMat == 0
		lMatricula := .F.
		lGravJE1 := .F.		
		Return
	Endif
	aRotina[3, 4] := 2
	lGravJE1 := .F.
	
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza a marca no Arquivo de Trabalho dos outros cursos.                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lAtualiza .AND. lMAT
	For nA := 1 To Len(aDiscDiaSem)
		TR1->( dbGoTo( aDiscDiaSem[nA,1] ) )
		RecLock("TR1", .F.)
		TR1->TR1_OK := If(lMarca, cMarca, "  ")
		TR1->(MsUnlock())
	Next nA
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a posicao do Arquivo de trabalho TR1.                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TR1->(dbSetOrder(1))
TR1->(dbGoto(nRecnoTR1))

If lAtualiza
	oMark:oBrowse:Refresh()
EndIf

If lAtualiza .And. lSubTurma
	
	TR1->( dbSetOrder(3) )
	TR1->(dbGoto(nRecnoTR1))
	
	If lMarca
		
		If !Empty( TR1->TR1_SUBTUR )
			cSubTur := TR1->TR1_SUBTUR
			cDiscip := TR1->TR1_DISCIP
			
			If !Empty( cSubTur )
				TR1->( dbSeek( cOutCurso + cOutPerLet + cOutHabili + cOutTurma ) )
				
				While !TR1->(Eof()) .And. TR1->( TR1_CURSO + TR1_PERLET + TR1_HABILI + TR1_TURMA ) == cOutCurso + cOutPerLet + cOutHabili + cOutTurma
					
					If TR1->TR1_OK == cMarca .And. !Empty( TR1->TR1_SUBTUR ) .And. TR1->TR1_DISCIP == cDiscip .and. TR1->( Recno() ) <> nRecnoTR1 .and. cSubTur <>TR1->TR1_SUBTUR 
						RecLock("TR1", .F.)
						TR1->TR1_OK := "  "
						TR1->( MsUnlock() )
					EndIF
					
					TR1->(dbSkip())
				EndDo
				
				TR1->(dbSetOrder(1))
				TR1->(dbGoto(nRecnoTR1))
				
				oMark:oBrowse:Refresh()
			EndIf
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a area de trabalho.                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aArea)

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060DPMAR     ³ Autor ³ Marcos Cesar    ³ Data ³ 06/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua a marca no Arquivo de Trabalho do MsSelect das      ³±±
±±³          ³ Dependencias.                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC060DPMAR(ExpC1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Marca da MsSelect                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function AC060DPMAR(cMarca,oMark1)

Local aArea          := GetArea()
Local cDPCurso       := TR2->TR2_CURSO
Local cDPPerLet      := TR2->TR2_PERLET
Local cDPHabili      := TR2->TR2_HABILI
Local cDPTurma       := TR2->TR2_TURMA
Local cDPDiscip      := TR2->TR2_DISORI
Local cDisciplin     := TR2->TR2_DISCIP
Local cPerLetOri     := TR2->TR2_PERORI
Local cHabiliOri     := TR2->TR2_HABORI
Local cTurmaOri      := TR2->TR2_TURORI
Local cDiaSemana     := ""
Local lAtualiza      := .T.
Local lMarca         := (TR2->TR2_OK <> cMarca)
Local nRecnoTRB      := TRB->(Recno())
Local nRecnoTR2      := TR2->(Recno())
Local nA             := 0
Local dDataI1, dDataF1, dDataI2, dDataF2
Local cHoraI1, cHoraF1, cHoraI2, cHoraF2
Local cCurso1, cCurso2, cDiscip1, cDiscip2
Local cPerLet1, cPerLet2, cHabili1, cHabili2, cTurma1, cTurma2
Local lIsDP			:= .T.
Local lIsADA		:= 	TR2->TR2_SITDIS == "001"
Local lEscDia := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array com todos os dias da semana no qual a disciplina e ministrada.      ³
//³ Estrutura :                                                               ³
//³                                                                           ³
//³ aArray[n][1] : Dia da semana                                              ³
//³ aArray[n][2] : Hora 1                                                     ³
//³ aArray[n][3] : Hora 2                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aDiscDiaSem := {}

If lVisual
	Return NIL
EndIF

if Posicione("JAS",2,xFilial("JAS")+cDPCurso+cDPPerLet+cDPHabili+cDPDiscip, "JAS_ESCDIA") == "1"
	Aadd(aDiscDiaSem, { TR2->(Recno()), TR2->TR2_DIASEM, TR2->TR2_HORA1, TR2->TR2_HORA2, TR2->TR2_DISCIP, TR2->TR2_CURSO, TR2->TR2_PERLET, TR2->TR2_HABILI, TR2->TR2_TURMA, "", "", "", "", .T., if( lSubTurma, TR1->TR1_SUBTUR, Space(4) ) })
	//Aadd(aDiscDiaSem, { TR2->TR2_DIASEM, TR2->TR2_HORA1, TR2->TR2_HORA2, .T. })
else
	TR2->(dbSetOrder(3))
	TR2->(dbSeek(cDPCurso + cDPPerLet + cDPHabili + cDPTurma + cDPDiscip + cDisciplin))
	
	While TR2->TR2_CURSO  == cDPCurso .And. TR2->TR2_PERLET == cDPPerLet .And. TR2->TR2_HABILI == cDPHabili .And. TR2->TR2_TURMA  == cDPTurma .And. TR2->TR2_DISORI == cDPDiscip .And. TR2->TR2_DISCIP == cDisciplin .And. ! TR2->(Eof())
		Aadd(aDiscDiaSem, { TR2->(Recno()), TR2->TR2_DIASEM, TR2->TR2_HORA1, TR2->TR2_HORA2, TR2->TR2_DISCIP, TR2->TR2_CURSO, TR2->TR2_PERLET, TR2->TR2_HABILI, TR2->TR2_TURMA, "", "", "", "", .F., if( lSubTurma, TR2->TR2_SUBTUR, Space(4) ) })
		//Aadd(aDiscDiaSem, { TR2->TR2_DIASEM, TR2->TR2_HORA1, TR2->TR2_HORA2, .F. })
		TR2->(dbSkip())
	EndDo
	TR2->( dbGoTo( nRecnoTR2 ) )
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Consiste a disciplina contra a grade atual do aluno e contra outras disci-³
//³ plinas selecionadas como Dependencia.                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lMarca
	
	lIsDP := !lIsADA .and. Posicione("JAH",1,xFilial("JAH")+TR2->TR2_CURSO, "JAH_TIPO") <> "003" .and. Aviso( STR0108, STR0109, { STR0110, STR0111} ) == 1	//"Situação da Disciplina"###"Selecione a situação na qual a disciplina será cursada."###"DEP"###"TUT"
	
	JBL->(dbSetOrder(1))
	JBL->(dbSeek(xFilial("JBL") + cDPCurso + cDPPerLet + cDPHabili + cDPTurma + cDisciplin))
	
	JAR->(dbSetOrder(1))
	JAR->(dbSeek(xFilial("JAR") + cDPCurso + cDPPerLet + cDPHabili))
	
	dDataI1 := If(Empty(JBL->JBL_DATA1),JAR->JAR_DATA1,JBL->JBL_DATA1)
	dDataF1 := If(Empty(JBL->JBL_DATA2),JAR->JAR_DATA2,JBL->JBL_DATA2)
	cCurso1 := cDPCurso
	cDiscip1 := cDisciplin
	
	For nA := 1 To Len(aDiscDiaSem)
		cDiaSemana := aDiscDiaSem[nA][2]
		cHoraI1    := aDiscDiaSem[nA][3]
		cHoraF1    := aDiscDiaSem[nA][4]
		lEscDia    := aDiscDiaSem[nA][14]
		
		cCurso1		:= if(Empty(aDiscDiaSem[nA,10]),aDiscDiaSem[nA,6],aDiscDiaSem[nA,10])
		cPerLet1	:= if(Empty(aDiscDiaSem[nA,11]),aDiscDiaSem[nA,7],aDiscDiaSem[nA,11])
		cHabili1	:= if(Empty(aDiscDiaSem[nA,12]),aDiscDiaSem[nA,8],aDiscDiaSem[nA,12])
		cTurma1		:= if(Empty(aDiscDiaSem[nA,13]),aDiscDiaSem[nA,9],aDiscDiaSem[nA,13])
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Consiste a disciplina contra a grade atual do aluno.                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TRB->(dbSetOrder(1))
		TRB->(dbSeek(cCurso + cPerLet + cHabilitacao + cTurma ))
		
		While TRB->TRB_CODCUR  == cCurso .And. TRB->TRB_PERLET == cPerLet .And. TRB->TRB_HABILI == cHabilitacao .And. TRB->TRB_TURMA  == cTurma .And. ! TRB->(Eof()) .and. lAtualiza
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se a disciplina ja esta cadastrada na Grade Curricular.          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If TRB->TRB_OK == cMarca
				
				If TRB->TRB_DISCIP == cDisciplin .and. ! TRB->TRB_SITUAC $ "345A"
					lAtualiza := .F.
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ A Disciplina ja esta cadastrada na grade curricular atual.                ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					Help(" ",1,"ACAA060_02")
					
				ElseIf TRB->TRB_DIASEM == cDiaSemana .and. ! TRB->TRB_SITUAC $ "789A" .and. ( lIsADA .or. lIsDP )
					
					cHoraI2 := TRB->TRB_HORA1
					cHoraF2 := TRB->TRB_HORA2
					
					If Empty(TRB->TRB_OUTCUR)
						JBL->(dbSetOrder(1)) // JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_TURMA+JBL_CODDIS+JBL_MATPRF
						JBL->(dbSeek(xFilial("JBL")+TRB->TRB_CODCUR+TRB->TRB_PERLET+TRB->TRB_HABILI+TRB->TRB_TURMA+TRB->TRB_DISCIP))
						
						JAR->(dbSetOrder(1)) // JAR_FILIAL+JAR_CODCUR+JAR_PERLET
						JAR->(dbSeek(xFilial("JAR")+TRB->TRB_CODCUR+TRB->TRB_PERLET+TRB->TRB_HABILI))
						cCurso2		:= TRB->TRB_CODCUR
						cPerLet2	:= TRB->TRB_PERLET
						cHabili2	:= TRB->TRB_HABILI
						cTurma2		:= TRB->TRB_TURMA
					Else
						JBL->(dbSetOrder(1)) // JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_TURMA+JBL_CODDIS+JBL_MATPRF
						JBL->(dbSeek(xFilial("JBL")+TRB->TRB_OUTCUR+TRB->TRB_OUTPER+TRB->TRB_OUTHAB+TRB->TRB_OUTTUR+TRB->TRB_DISCIP))
						
						JAR->(dbSetOrder(1)) // JAR_FILIAL+JAR_CODCUR+JAR_PERLET
						JAR->(dbSeek(xFilial("JAR")+TRB->TRB_OUTCUR+TRB->TRB_OUTPER+TRB->TRB_OUTHAB))
						cCurso2 	:= TRB->TRB_OUTCUR
						cPerLet2	:= TRB->TRB_OUTPER
						cHabili2	:= TRB->TRB_OUTHAB
						cTurma2		:= TRB->TRB_OUTTUR
					EndIF
					cDiscip2 := TRB->TRB_DISCIP
					
					dDataI2 := If(Empty(JBL->JBL_DATA1),JAR->JAR_DATA1,JBL->JBL_DATA1)
					dDataF2 := If(Empty(JBL->JBL_DATA2),JAR->JAR_DATA2,JBL->JBL_DATA2)
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se existe conflito de horário e se um dos cursos ou uma das disciplinas comparadas nao é presencial³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If ACConflit( cHoraI1, cHoraF1, cHoraI2, cHoraF2, cDiaSemana, JBL->JBL_DIASEM, dDataI1, dDataF1, dDataI2, dDataF2 ) .and.;
						!AC060NPres( cCurso1, cCurso2, aDiscDiaSem[nA,5], TRB->TRB_DISCIP, , cPerLet1, cPerLet2, cHabili1, cHabili2, cTurma1, cTurma2, aDiscDiaSem[nA,2], TRB->TRB_DIASEM, aDiscDiaSem[nA,3], TRB->TRB_HORA1, aDiscDiaSem[nA,4], TRB->TRB_HORA2 ) .and.;
						!AC060DtEsp( cDiscip1, cDiscip2, TRB->TRB_DIASEM, cCurso1, cTurma1, cPerLet1, cHabili1, TRB->TRB_ITEM )
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ A Disciplina nao pode ser selecionada, pois existe um conflito de horario ³
						//³ com a grade curricular atual.                                             ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						Help(" ",1,"ACAA060_03")
						lAtualiza := .F.
					EndIf
				EndIf
			EndIf
			TRB->(dbSkip())
		EndDo
		
		If !lAtualiza
			Exit
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Consiste a disciplina contra as outras disciplinas selecionadas.          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TR2->(dbSetOrder(2))
		TR2->(dbSeek(cMarca))
		
		While TR2->TR2_OK == cMarca .and. ! TR2->(Eof()) .and. lAtualiza
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se a disciplina ja foi selecionada em outro curso.               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			JC8->(dbSetOrder(1))
				
			If TR2->TR2_DISCIP == cDisciplin .and. !lEscDia .Or. (JC8->(dbSeek(xFilial("JC8")+ TR2->TR2_DISCIP+cDisciplin )) .Or. JC8->(dbSeek(xFilial("JC8")+cDisciplin + TR2->TR2_DISCIP )) .and. !lEscDia)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ A Disciplina ja foi selecionada em outro curso.                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				Help(" ",1,"ACAA060_12",,Chr(13)+Chr(10)+;
										STR0053 + ": " + TR2->TR2_CURSO  + " - " + AllTrim(TR2->TR2_DCURSO) + Chr(13)+Chr(10) +; 	//Curso
										STR0059 + ": " + TR2->TR2_PERLET + Chr(13)+Chr(10) +;                             			//Peróodo Letivo
										If(!Empty(TR2->TR2_HABILI), STR0105 + ": " + TR2->TR2_HABILI + Chr(13)+Chr(10) , "" ) +;   	//Habilitação
										STR0055 + ": " + TR2->TR2_TURMA  + " ", 4, 2)                         						//Turma
				lAtualiza := .F.
			ElseIf TR2->TR2_DIASEM == cDiaSemana .And. ( lIsADA .or. lIsDP )
				
				cHoraI2 := TR2->TR2_HORA1
				cHoraF2 := TR2->TR2_HORA2
				  
				JBL->(dbSetOrder(7))	// JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_CODDIS+JBL_CODLOC+JBL_CODPRE+JBL_ANDAR+JBL_CODSAL+JBL_DIASEM+JBL_CODHOR+JBL_HORA1+JBL_HORA2
				JBL->(dbSeek(xFilial("JBL")+TR2->(TR2_CURSO+TR2_PERLET+TR2_HABILI+TR2_TURMA+TR2_DISCIP+TR2_CODLOC+TR2_CODPRE+TR2_ANDAR+TR2_CODSAL+TR2_DIASEM+TR2_CODHOR+TR2_HORA1+TR2_HORA2)))
				
				JAR->(dbSetOrder(1)) // JAR_FILIAL+JAR_CODCUR+JAR_PERLET
				JAR->(dbSeek(xFilial("JAR")+TR2->TR2_CURSO+TR2->TR2_PERLET+TR2->TR2_HABILI))
				
				cCurso2 := TR2->TR2_CURSO
				cDiscip2 := TR2->TR2_DISCIP
				
				dDataI2 := If(Empty(JBL->JBL_DATA1),JAR->JAR_DATA1,JBL->JBL_DATA1)
				dDataF2 := If(Empty(JBL->JBL_DATA2),JAR->JAR_DATA2,JBL->JBL_DATA2)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se existe conflito de horário e se um dos cursos ou uma das disciplinas comparadas nao é presencial³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ACConflit( cHoraI1, cHoraF1, cHoraI2, cHoraF2, cDiaSemana, JBL->JBL_DIASEM, dDataI1, dDataF1, dDataI2, dDataF2 ) .and.;
					!AC060NPres( cCurso1, TR2->TR2_CURSO, aDiscDiaSem[nA,5], TR2->TR2_DISCIP, , cPerLet1, TR2->TR2_PERLET, cHabili1, TR2->TR2_HABILI, cTurma1, TR2->TR2_TURMA, aDiscDiaSem[nA,2], TR2->TR2_DIASEM, aDiscDiaSem[nA,3], TR2->TR2_HORA1, aDiscDiaSem[nA,4], TR2->TR2_HORA2 ) .and.;
					!AC060DtEsp( cDiscip1, cDiscip2, TR2->TR2_DIASEM, cCurso2, TR2->TR2_TURMA, TR2->TR2_PERLET, TR2->TR2_HABILI, TR2->TR2_ITEM )

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Existe conflito de horario com uma disciplina selecionada em outro curso. ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					Help(" ",1,"ACAA060_13",,Chr(13)+Chr(10) +;
											STR0053 + ": " + TR2->TR2_CURSO  + " - " + AllTrim(TR2->TR2_DCURSO) + Chr(13)+Chr(10) +; 	//Curso
											STR0059 + ": " + TR2->TR2_PERLET + Chr(13)+Chr(10) +;                             			//Peróodo Letivo
											If(!Empty(TR2->TR2_HABILI), STR0105 + ": " + TR2->TR2_HABILI + Chr(13)+Chr(10) , "" ) +;   	//Habilitação
											STR0055 + ": " + TR2->TR2_TURMA  + " ", 4, 2)                         						//Turma

					lAtualiza := .F.
				EndIf
				
			EndIf
			
			TR2->(dbSkip())
		EndDo
		
		If !lAtualiza
			Exit
		EndIf
	Next nA
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura a posicao do Arquivo de trabalho TRB.                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TRB->(dbGoto(nRecnoTRB))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existe um ponto de entrada para validacao.                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lAtualiza .And. ExistBlock("ACAA060A") .And. !U_ACAA060A(M->JA2_NUMRA,cCurso,cPerLetOri,cHabiliOri,cTurmaOri,cDPDiscip,cDisciplin,,,.T.,cMarca,cDPCurso)
		lAtualiza := .F.
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza a marca no Arquivo de Trabalho das Dependencias.                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lAtualiza
	For nA := 1 To Len(aDiscDiaSem)
		TR2->(dbSetOrder(3))
		IF TR2->(DbSeek(cDPCurso + cDPPerLet + cDPHabili + cDPTurma + cDPDiscip + cDisciplin + aDiscDiaSem[nA][2] + aDiscDiaSem[nA][3]))
			RecLock("TR2", .F.)
			TR2->TR2_OK := If(lMarca, cMarca, "  ")
			TR2->TR2_SITDIS := If(lIsADA, "001", if(lIsDP, "002", "006"))
			TR2->TR2_DSITDI := Tabela("F3", TR2->TR2_SITDIS, .F.)
			TR2->(MsUnlock())
		EndIf
	Next nA
EndIf

If lAtualiza .And. lSubTurma
	
	TR2->( dbSetOrder(3) )
	TR2->(dbGoto(nRecnoTR2))
	
	If lMarca
		
		If !Empty( TR2->TR2_SUBTUR )
			cSubTur := TR2->TR2_SUBTUR
			cDiscip := TR2->TR2_DISCIP
			
			If !Empty( cSubTur )
				TR2->(dbSetOrder(3))
				TR2->(dbSeek(cDPCurso + cDPPerLet + cDPHabili + cDPTurma + cDPDiscip + cDisciplin))
				
				While TR2->TR2_CURSO  == cDPCurso .And. TR2->TR2_PERLET == cDPPerLet .And. TR2->TR2_HABILI == cDPHabili .And. TR2->TR2_TURMA  == cDPTurma .And. TR2->TR2_DISORI == cDPDiscip .And. TR2->TR2_DISCIP == cDisciplin .And. ! TR2->(Eof())
					
					If TR2->TR2_OK == cMarca .And. !Empty( TR2->TR2_SUBTUR ) .And. TR2->TR2_DISCIP == cDiscip .And. TR2->( Recno() ) <> nRecnoTR2
						RecLock("TR2", .F.)
						TR2->TR2_OK := "  "
						TR2->( MsUnlock() )
					EndIF
					
					TR2->(dbSkip())
				EndDo
			EndIf
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a posicao do Arquivo de trabalho TR2.                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TR2->(dbSetOrder(1))
TR2->(dbGoto(nRecnoTR2))

If lAtualiza
	oMark1:oBrowse:Refresh()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a area de trabalho.                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RestArea(aArea)

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060MNTDP     ³ Autor ³ Marcos Cesar    ³ Data ³ 06/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta o array com as Dependencias do Aluno.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC060MNTDP(ExpA1,ExpL1)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Array que armazenara os dados das Dependencias.    ³±±
±±³          ³ ExpL1 = Determina se eh para pesquisar todas a DPs do aluno³±±
±±³          ³         ou somente de um curso especifico                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Icaro Queiroz ³09/10/06³104120³Feito tratamento para quando um curso ti-±±
±±³              ³        ³      ³ver mais de uma habilitacao nos ultimos ³±±
±±³              ³        ³      ³periodos, para que as disciplinas nao   ³±±
±±³              ³        ³      ³venham como adaptacao.   .              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function AC060MNTDP()

Local cSituacao := ""
Local dFimCurso := cToD(" /  /  ")
Local lEntra	:= .T.
Local lAprovComp := .F.
Local aDiscRp := {}
Local ncont   
Local lEqui := .F. 
Local cQry	:= ""
Local lNaoJBE := .F.

if lNaoCic .and. Posicione("JAH", 1, xFilial("JAH")+cCurso, "JAH_MANCIC") == "1" // quando o curso for nao ciclico obtem a data final do curso atraves da query abaixo
	cQuery := "Select Max(JAR_DATA2) data2 "
	cQuery += " from "+RetSqlName("JAR") + " JAR "
	cQuery += " where jar_filial = '"+xFilial("JAR")+"' "
	cQuery += "   and d_e_l_e_t_ = ' ' "
	cQuery += "   and jar_codcur = '"+cCurso+"' "

	cQuery := ChangeQuery( cQuery ) 
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TRF", .F., .F. )

	dFimCurso := stod(TRF->DATA2)

	TRF->( dbCloseArea() )
else
	JAR->(dbSetOrder(1))
	JAR->(dbSeek(xFilial("JAR")+cCurso))
	
	While JAR->JAR_FILIAL+JAR->JAR_CODCUR == xFilial("JAR")+cCurso .and. ! JAR->(Eof())
		dFimCurso := JAR->JAR_DATA2
		JAR->(dbSkip())
	End
endif

aListDP := {}

JBE->(dbSetOrder(1))
JBE->(dbSeek(xFilial("JBE") + M->JA2_NUMRA + cCurso))

While JBE->JBE_FILIAL+JBE->JBE_NUMRA+JBE->JBE_CODCUR == xFilial("JBE") + M->JA2_NUMRA + cCurso .and. ! JBE->(Eof())
	
	If JBE->JBE_ATIVO $ "125A" // 1=Ativo, 2=Inativo, 5=Formado; A=Jubilado
		
		JBL->(dbSetOrder(1))
		
		JC7->(dbSetOrder(1))
		JC7->(dbSeek(xFilial("JC7") + JBE->JBE_NUMRA + JBE->JBE_CODCUR + JBE->JBE_PERLET + JBE->JBE_HABILI + JBE->JBE_TURMA))
		
		While JC7->JC7_FILIAL == xFilial("JC7") .And. JC7->JC7_NUMRA  == JBE->JBE_NUMRA .And. JC7->JC7_CODCUR == JBE->JBE_CODCUR .And. JC7->JC7_PERLET == JBE->JBE_PERLET .And. JC7->JC7_HABILI == JBE->JBE_HABILI .And. JC7->JC7_TURMA  == JBE->JBE_TURMA  .And. ! JC7->(Eof())
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se o aluno foi reprovado por Nota e/ou Falta, e se a dependencia ³
			//³ ja foi baixada.                                                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			If ! Empty(JC7->JC7_OUTCUR)
				JBL->(dbSeek(xFilial("JBL") + JC7->JC7_OUTCUR + JC7->JC7_OUTPER + JC7->JC7_OUTHAB + JC7->JC7_OUTTUR + JC7->JC7_DISCIP))
			Else
				JBL->(dbSeek(xFilial("JBL") + JC7->JC7_CODCUR + JC7->JC7_PERLET + JC7->JC7_HABILI + JC7->JC7_TURMA  + JC7->JC7_DISCIP))
			EndIf
			
			If !lSoDP .and. JC7->JC7_PERLET == cPerlet .and. dDataBase <= dFimCurso .and. (empty(JBL->JBL_DATA2) .or. dDataBase <= JBL->JBL_DATA2) .and. GetNewPar("MV_ACLIBDP", "1") <> "1"
				JC7->(dbSkip())
				Loop
			EndIf
			
			//verifica se disciplina pertence a componente e se esta aprovado
			lAprovComp := ACVerDPComp(JC7->JC7_NUMRA, JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_HABILI,  JC7->JC7_DISCIP )                                                                 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Disponibiliza somente disciplinas com reprovacao ou Adaptacoes a Cursar.                        ³
			//³Disciplinas A Cursar provenientes de bloqueio por DP nao sao disponibilizadas, pois o aluno tera³
			//³de ser transferido para outro curso vigente apos o termino do bloqueio, visto que ele ficou     ³
			//³atrasado 1 periodo letivo com relacao ao restante do seu curso vigente.                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ( JC7->JC7_SITUAC $ "3/4/5" .or. ( JC7->JC7_SITUAC == "A" .and. JC7->JC7_SITDIS == cSitADA ) .or. ( JC7->JC7_SITUAC == "A" .and. JC7->JC7_SITDIS == cSitDEP ) ) .and. JC7->JC7_DPBAIX # "1" .and. !lAprovComp
				
				cSituacao := If(JC7->JC7_SITUAC == "A" .and. JC7->JC7_SITDIS == cSitADA,cSitADA,cSitDEP)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se a disciplina ja foi incluida no Array.                        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nElem := Ascan(aListDP, { |x| x[1] + x[3] == JC7->JC7_DISCIP + cSituacao  })
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza o array com os dados da Dependencia.                             ³ 
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				
				
				
				If Empty(nElem)
					

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³VErifica se a disciplina reprovada não é uma equivalencia e sendo retorna a disciplina da grade curricular³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					
					JAH->(dbSetOrder(1))
					JAH->(dbSeek(xFilial("JAH")+JC7->JC7_CODCUR))    
					lEqui := .F.
					JAY->(dbSetOrder(3))  
					If !JAY->(dbSeek(xFilial("JAY")+ JC7->JC7_DISCIP + JAH->JAH_CURSO + JAH->JAH_VERSAO ))
						JC8->(dbSetOrder(2))
				   		If JC8->(dbSeek(xFilial("JC8") + JC7->JC7_DISCIP))
				   			If JC8->JC8_TIPO $ "12" .AND. ( JAH->JAH_CURSO == JC8->JC8_CURSO .Or.  Empty(JC8->JC8_CURSO) )
				   				lEqui := .T.
				   				
				   				cQry := "Select JC7_PERLET PERLET, JC7_TURMA TURMA, JC7_HABILI HABILI"
								cQry += " from "+RetSqlName("JC7") + " "
								cQry += " where JC7_FILIAL = '"+xFilial("JC7")+"' "
								cQry += "   and d_e_l_e_t_ = ' ' "
								cQry += "   and JC7_NUMRA = '"+JC7->JC7_NUMRA+"' " 
								cQry += "   and JC7_CODCUR = '"+JC7->JC7_CODCUR+"' " 
								cQry += "   and JC7_DISCIP = '"+JC8->JC8_DISC1+"' "
																
								cQuery := ChangeQuery( cQry ) 
								If Select("QryJC7")> 0
									QryJC7->( dbCloseArea() )
								Endif
								dbUseArea( .T., "TopConn", TCGenQry(,,cQry), "QryJC7", .F., .F. )
								
								nElem := Ascan(aListDP, { |x| x[1] + x[3] == JC8->JC8_DISC1 + cSituacao  })
				   				If !Empty(nElem) 
				   					JC7->(dbSkip())
				   					Loop
				   				Endif
				   				   
						 	Endif
				   		Endif
					Endif  

					Aadd(aListDP, {If(lEQUI,JC8->JC8_DISC1, JC7->JC7_DISCIP)													,;	// Codigo da Disciplina
									Posicione("JAE",1,xFilial("JAE") + If(lEQUI,JC8->JC8_DISC1, JC7->JC7_DISCIP),"JAE_DESC")	,;	// Descricao da Disciplina
									cSituacao														,;	// Situacao
									Tabela("F3", cSituacao, .F.)	         						,;	// Descricao da Situacao da Disciplina
									If(lEQUI,QryJC7->PERLET,JC7->JC7_PERLET )													,;	// Codigo do Periodo Letivo
									If(lEQUI,QryJC7->TURMA,JC7->JC7_TURMA )													,;	// Turma
									JAH->JAH_UNIDAD													,;	// Codigo da Unidade
									Posicione("JA3",1,xFilial("JA3")+JAH->JAH_UNIDAD,"JA3_DESLOC")	,;	// Descricao da Unidade
									JC7->JC7_DISCIP												 	,;	// Disciplina equivalente
									JC7->JC7_CODCUR												 	,;	// Codigo do Curso Origem da DP
									JAH->JAH_DESC												    ,;  // Decricao do Curso Origem da DP
									If(lEQUI,QryJC7->HABILI,JC7->JC7_HABILI )													,;	// Codigo da Habilitacao
									Posicione("JDK",1,xFilial("JDK")+If(lEQUI,QryJC7->HABILI,JC7->JC7_HABILI ),"JDK_DESC") 	})	// Descricao da Habilitacao
									
					If Select("QryJC7")> 0
						QryJC7->( dbCloseArea() )
					Endif
									
				EndIf
				//inclui as disciplinas que o aluno foi aprovado porem reprovado pelo componente
				aDiscRp := ACVerRPComp( JC7->JC7_NUMRA, JC7->JC7_CODCUR, JC7->JC7_PERLET, JC7->JC7_HABILI,  JC7->JC7_DISCIP  )
				nCont := 1
				While nCont <= Len(aDiscRp)
					nElem := Ascan(aListDP, { |x| x[1] == aDiscRp[nCont][1]})
					If Empty( nElem )
						Aadd(aListDP, { aDiscRp[nCont][1]													,;	// Codigo da Disciplina
									Posicione("JAE",1,xFilial("JAE") + aDiscRp[nCont][1],"JAE_DESC")	,;	// Descricao da Disciplina
									cSituacao														,;	// Situacao
									Tabela("F3", cSituacao, .F.)	         						,;	// Descricao da Situacao da Disciplina
									aDiscRp[nCont][2]													,;	// Codigo do Periodo Letivo
									aDiscRp[nCont][3]													,;	// Turma
									JAH->JAH_UNIDAD													,;	// Codigo da Unidade
									Posicione("JA3",1,xFilial("JA3")+JAH->JAH_UNIDAD,"JA3_DESLOC")	,;	// Descricao da Unidade
									aDiscRp[nCont][1]												 	,;	// Disciplina equivalente
									aDiscRp[nCont][4]												 	,;	// Codigo do Curso Origem da DP
									JAH->JAH_DESC												    ,;  // Decricao do Curso Origem da DP
									aDiscRp[nCont][5]													,;	// Codigo da Habilitacao
									Posicione("JDK",1,xFilial("JDK")+aDiscRp[nCont][5],"JDK_DESC") 	})	// Descricao da Habilitacao
					EndIf       
					nCont++
				EndDo
				
				
				
			EndIf
			JC7->(dbSkip())
		EndDo
	EndIf
	JBE->(dbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inclui no aListDP todas as disciplinas obrigatorias para o curso³
//³as quais o aluno nao tenha cursado e nao esteja matriculado     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JAH->( dbSetOrder(1) )
JAH->( dbSeek( xFilial("JAH")+cCurso ) )

JAY->( dbSetOrder(1) )
JAY->( dbSeek( xFilial("JAY")+JAH->( JAH_CURSO+JAH_VERSAO ) ) )

while JAY->( JAY_FILIAL+JAY_CURSO+JAY_VERSAO ) == xFilial("JAY")+JAH->( JAH_CURSO+JAH_VERSAO ) .and. (JAY->JAY_PERLET < cPerLet .or. lSoDP) .and. JAY->( !eof() )
	lEntra := .T.
	if JAY->JAY_TIPO == "1" .or. (lSoDP .and. JAY->JAY_STATUS == "1" )  	 
		//somente pega as diciplinas se existir jbe anterior
		JBE->( dbSetOrder(1) )
		if !JBE->( dbSeek(xFilial("JBE")+M->JA2_NUMRA+JAH->JAH_CODIGO+JAY->JAY_PERLET) )
           	lEntra := .F.
           	lNaoJBE := .T.
		endif
        
		if lEntra
			JC7->( dbSetOrder(1) )
			JC7->( MsSeek( xFilial("JC7") + M->JA2_NUMRA + JAH->JAH_CODIGO + JAY->JAY_PERLET + ;
			Posicione( "JC7", 1, xFilial("JC7") + M->JA2_NUMRA + JAH->JAH_CODIGO + JAY->JAY_PERLET, "JC7_HABILI" ) + ;
			Posicione( "JC7", 1, xFilial("JC7") + M->JA2_NUMRA + JAH->JAH_CODIGO + JAY->JAY_PERLET, "JC7_TURMA" ) + JAY->JAY_CODDIS ) )

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se o aluno cursou, esta matriculado ou foi dispensado desta disciplina.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lCumpriu := .F.
			cQuery := "select count(*) QUANT "
			cQuery += "  from "+RetSQLName("JC7")+" JC7 "
			cQuery += " where JC7_FILIAL = '"+xFilial("JC7")+"' "
			cQuery += "   and JC7_NUMRA  = '"+M->JA2_NUMRA+"' "
			cQuery += "   and JC7_DISCIP = '"+JAY->JAY_CODDIS+"' "
			cQuery += "   and JC7_HABILI = '"+Posicione( "JC7", 1, xFilial("JC7") + M->JA2_NUMRA + JAH->JAH_CODIGO + JAY->JAY_PERLET, "JC7_HABILI" )+"' "
			cQuery += "   and JC7_SITUAC in ('1','2','6','8') "
			cQuery += "   and D_E_L_E_T_ <> '*' "
	
			cQuery := ChangeQuery( cQuery )
			dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRY", .F., .F. )
			TCSetField( "QRY", "QUANT", "N", 10, 0 )
	
			lCumpriu := QRY->QUANT > 0
	
			QRY-> ( dbCloseArea() )
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Caso nao encontre aprovacao, matricula nem dispensa na JC7, ³
			//³procura aproveitamento de estudos na JCO.                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lCumpriu
				cQuery := "select count(*) QUANT "
				cQuery += "  from "+RetSQLName("JCO")+" JCO "
				cQuery += " where JCO_FILIAL = '"+xFilial("JCO")+"' "
				cQuery += "   and JCO_NUMRA  = '"+M->JA2_NUMRA+"' "
				cQuery += "   and JCO_DISCIP = '"+JAY->JAY_CODDIS+"' "
				cQuery += "   and D_E_L_E_T_ <> '*' "
				cQuery := ChangeQuery( cQuery )
				dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRY", .F., .F. )
				TCSetField( "QRY", "QUANT", "N", 10, 0 )
	
				lCumpriu := QRY->QUANT > 0
				QRY-> ( dbCloseArea() )
			EndIf
			dbSelectArea( "JA2" )
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Em ultimo caso, procura aprovacao ou dispensa em uma disciplina equivalente.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !lCumpriu
				lCumpriu := ACEquiv( M->JA2_NUMRA, JAY->JAY_CODDIS, .T., .T., .T. )
			EndIf
	
			//verifica se disciplina pertence a componente e se esta aprovado
			lAprovComp := ACVerDPComp(M->JA2_NUMRA, JAH->JAH_CODIGO, JAY->JAY_PERLET, JAY->JAY_HABILI,  JAY->JAY_CODDIS )                                                                 
	
			If !lCumpriu .and. !lAprovComp
				If Ascan( aListDP, {|x| x[1] == JAY->JAY_CODDIS } ) == 0
					Aadd( aListDP, {JAY->JAY_CODDIS													,;	// Codigo da Disciplina
									Posicione("JAE",1,xFilial("JAE") + JAY->JAY_CODDIS,"JAE_DESC")	,;	// Descricao da Disciplina
									Iif(JAY->JAY_STATUS == "1",'002', '001')						,;	// Situacao DEP se disciplina eh obrigatoria para conclusao do curso 
									Iif(JAY->JAY_STATUS == "1",Tabela("F3", '002', .F.),Tabela("F3", '001', .F.))  ,;	// Descricao da Situacao da Disciplina
									JAY->JAY_PERLET													,;	// Codigo do Periodo Letivo
									Space(3)														,;	// Turma
									JAH->JAH_UNIDAD													,;	// Codigo da Unidade
									Posicione("JA3",1,xFilial("JA3")+JAH->JAH_UNIDAD,"JA3_DESLOC")	,;	// Descricao da Unidade
									JAY->JAY_CODDIS												 	,;	// Disciplina equivalente
									JAH->JAH_CODIGO												 	,;	// Codigo do Curso Origem da DP
									JAH->JAH_DESC													,;	// Decricao do Curso Origem da DP
									JAY->JAY_HABILI													,;	// Codigo da Habilitacao
									Posicione("JDK",1,xFilial("JDK")+JAY->JAY_HABILI,"JDK_DESC") 	})	// Descricao da Habilitacao
		   		EndIf
		   EndIf
	  	EndIf
	EndIf
	JAY->(dbSkip())
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria elemento em branco.                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(aListDP)
	Aadd(aListDP, { " ", " ", " ", " ", " ", " "," ", " ", " ", " ", " ", " ", " " })
EndIf

If lNaoJBE .and. !lMatricula
	if (lNaoCic .and. JAH->JAH_MANCIC <> "1") .or. !lNaoCic
 		MsgAlert(STR0246) //"Aluno não foi matriculado no(s) período(s) anterior(es)."
	EndIf	
EndIf
Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060GRDDP     ³ Autor ³ Marcos Cesar    ³ Data ³ 06/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria o Arquivo de Trabalho com as disciplinas que podem    ³±±
±±³          ³ substituir a Dependencia.                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC060GRDDP(ExpN1,ExpC1)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Posicao atual na listbox, selecionada pelo usuario.³±±
±±³          ³ ExpC1 = Array usado na Listbox.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function AC060GRDDP(nPosListBox, oFolderOutros, aDiaSemana)

oFolderOutros:SetOption(1)

Processa( {|| AC060DPGRD(nPosListBox, aDiaSemana) } )

oFolderOutros:SetOption(1)

Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060DPGRD     ³ Autor ³ Marcos Cesar    ³ Data ³ 06/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria o Arquivo de Trabalho com as disciplinas que podem    ³±±
±±³          ³ substituir a Dependencia.                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC060DPGRD(ExpN1,ExpC1)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Posicao atual na listbox, selecionada pelo usuario.³±±
±±³          ³ ExpC1 = Array usado na Listbox.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function AC060DPGRD(nPosListBox, aDiaSemana)

Local aDisciplinas	:= {}
Local aDiscReserva  := {}
Local cDisciplin    := aListDP[nPosListBox][1]
Local cSitDiscip 	:= aListDP[nPosListBox][3]
Local cQuery        := ""
Local lVagas        := .F.
Local nA            := 0
Local nElem         := 0
Local cParVisib		:= GetNewPar( "MV_ACVISIB", "222222" )  	//Parametro que controla a regra da visibilidade
Local cFilVisib		:= ""										//Conteudo a ser filtrado na query

JAF->( dbSetOrder(1) )
dbSelectArea("JAS")
dbSetOrder(1)

dbSelectArea("TR2")
TR2->(dbSetOrder(1))
If ! TR2->(dbSeek(cDisciplin))
	
	cCurOriDP := aListDP[nPosListBox][10]
	
	Aadd(aDisciplinas, { cDisciplin, "", "" } )
	
	JAH->( dbSetOrder( 1 ) )
	JAH->( dbSeek( xFilial( "JAH" ) + cCurOriDP ) )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processa todos os tipos de disciplinas equivalentes: 1=Discip1 igual a Discip2, 2=Discip1 Equivalente ³
	//³ a Discip2, 3=Soma de Discip1 Equivalente a Discip2	                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AC060VEREQ( cDisciplin, { || JC8->JC8_DISC1 == cDisciplin }, 1, .T., { || If( ! Empty( JC8->JC8_CURSO ), ( JC8->( JC8_CURSO + JC8_VERSAO ) == JAH->( JAH_CURSO + JAH_VERSAO ) ), .T. ) },aDisciplinas )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processa apenas as equivalencias do tipo 1=Discip1 igual a Discip2, pois eh o unico tipo que a       ³
	//³ disciplina 2 pode sugerir a disciplina 1 como equivalente.                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AC060VEREQ( cDisciplin, { || JC8->JC8_DISC2 == cDisciplin }, 2, .T., { || JC8->JC8_TIPO == "1" .And. If( ! Empty( JC8->JC8_CURSO ), ( JC8->( JC8_CURSO + JC8_VERSAO ) == JAH->( JAH_CURSO + JAH_VERSAO ) ), .T. ) },	@aDisciplinas )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca as equivalencias da DP pelo tipo:  3 = SOMA DA ³
	//³DISCIPLINA 1 EQUIVALE A DISCIPLINA 2 (que eh a DP)   ³
	//³                                                     ³
	//³Data: 15/11/2007                                     ³
	//³Autor: Bruno D. Borges                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AC060VEREQ( cDisciplin, { || JC8->JC8_DISC2 == cDisciplin }, 2, .T., { || If( ! Empty( JC8->JC8_CURSO ), ( JC8->( JC8_CURSO + JC8_VERSAO ) == JAH->( JAH_CURSO + JAH_VERSAO ) ), .T. ) },aDisciplinas )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processa apenas as equivalencias do tipo 1=Discip1 igual a Discip2, pois eh o unico tipo que a       ³
	//³ disciplina 2 pode sugerir a disciplina 1 como equivalente.                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AC060VEREQ( cDisciplin, { || JC8->JC8_DISC2 == cDisciplin }, 2, .T., { || JC8->JC8_TIPO == "1" .And. If( ! Empty( JC8->JC8_CURSO ), ( JC8->( JC8_CURSO + JC8_VERSAO ) == JAH->( JAH_CURSO + JAH_VERSAO ) ), .T. ) },	@aDisciplinas )
	ProcRegua( len(aDisciplinas) )
	
	For nA := 1 To Len(aDisciplinas)
		
		IncProc( STR0080 )	//"Selecionando grades de aulas disponíveis..."
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria indice temporario p/ o Arquivo JBL (Itens da Grade de Aulas).        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery := "SELECT JBL_FILIAL, JBL_CODCUR, JBL_PERLET, JBL_HABILI, JBL_TURMA, "
		cQuery += " JBL_CODLOC, JBL_CODPRE, JBL_ANDAR, JBL_CODSAL, "
		cQuery += " JBL_CODDIS, JBL_DIASEM, JBL_CODHOR, JBL_HORA1, "
		cQuery += " JBL_HORA2 , JBL_MATPRF, JBL_MATPR2, JBL_MATPR3, "
		cQuery += " JBL_MATPR4, JBL_MATPR5, JBL_MATPR6, JBL_MATPR7, "
		cQuery += " JBL_MATPR8, JAH_TIPO TIPO, JBL_ITEM, "	// ACRESCENTEI O ITEM - LRC - 02/05/2006
		cQuery += " JAH_CURSO, JAH_VERSAO "

		If lSubTurma
			cQuery += ", JBL_SUBTUR "
		EndIf
		
		if JBL->(FieldPos("JBL_MODALI")) > 0
			cQuery += ", JBL_MODALI "
		endif

		cQuery += " FROM " + RetSqlName("JBK") + " JBK, "
		cQuery +=          + RetSqlName("JBL") + " JBL, "
		cQuery +=          + RetSqlName("JAR") + " JAR, "
		cQuery +=          + RetSqlName("JAH") + " JAH"
		cQuery += " WHERE"
		cQuery += " JBK_FILIAL = '" + xFilial("JBK") + "' AND "
		cQuery += " JBL_FILIAL = '" + xFilial("JBL") + "' AND "
		cQuery += " JAR_FILIAL = '" + xFilial("JAR") + "' AND "
		cQuery += " JAH_FILIAL = '" + xFilial("JAH") + "' AND "
		cQuery += " JBK_ATIVO  = '1' AND "
		cQuery += " JBK_CODCUR <> '" + cCurOriDP      + "' AND "
		cQuery += " JBL_CODCUR <> '" + cCurOriDP      + "' AND "
		cQuery += " JAR_DATA2  > '" + dtos( dDatabase ) + "' AND "
		cQuery += " ( JBL_DATA2  > '" + dtos( dDatabase ) + "' OR JBL_DATA2 = '        ' ) AND "
		cQuery += " JBK_CODCUR = JBL_CODCUR AND "
		cQuery += " JBK_PERLET = JBL_PERLET AND "
		cQuery += " JBK_HABILI = JBL_HABILI AND "
		cQuery += " JBK_TURMA  = JBL_TURMA  AND "
		cQuery += " JBK_CODCUR = JAR_CODCUR AND "
		cQuery += " JBK_PERLET = JAR_PERLET AND "
		cQuery += " JBK_HABILI = JAR_HABILI AND "
		cQuery += " JAH_CODIGO = JBK_CODCUR AND "
		cQuery += " JAH_CODIGO = JBL_CODCUR AND "
		cQuery += " JBL_CODCUR = JAR_CODCUR AND "
		cQuery += " JBL_PERLET = JAR_PERLET AND "
		cQuery += " JBL_HABILI = JAR_HABILI AND "
		
		If cSitDiscip == cSitADA
			cQuery += " JAH_TIPO <> '003'  AND "
		EndIf
		
		cQuery += " JBL_CODDIS = '" + aDisciplinas[nA,1] + "' AND "
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Filtra apenas os cursos de equivalencia, ou seja, em que existe a equivalencia da disciplina 2 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if ! empty( aDisciplinas[nA,2] )
			cQuery += " JAH.JAH_CURSO  = '" + aDisciplinas[nA,2] + "' AND "
		endif
		
		cQuery += " JBL.D_E_L_E_T_ <> '*' AND "
		cQuery += " JBK.D_E_L_E_T_ <> '*' AND "
		cQuery += " JAR.D_E_L_E_T_ <> '*' AND "
		cQuery += " JAH.D_E_L_E_T_ <> '*'"
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se o cliente utilizar controle de visibilidade filtrar todos os cursos onde o usuario logado possui acesso ³
		//³de manutenção e movimentação no caso de dps                                                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SubStr(cParVisib,1,1) == "1" 
			cFilVisib := AcFilSeg("JAH_CODIGO","3")
			If !Empty(cFilVisib)
				cQuery	+= " AND JAH.JAH_CODIGO IN ("+cFilVisib+")"
			EndIf				
		EndIf
		
		cQuery += " ORDER BY JBL_FILIAL, JBL_CODDIS, JBL_CODCUR, JBL_PERLET, JBL_HABILI, JBL_TURMA"
		
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'TRB_JBL', .F., .T.)
		
		TRB_JBL->(dbGoTop())
		
		While ! TRB_JBL->(Eof())
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se o aluno podera cursar esta disciplina, de acordo com o periodo de reprovação e o periodo atual ³
			//³Se o aluno foi reprovado no mesmo semestre que esta ativo, somente podera se matricular em cursos de ferias³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if !ACRepAgora( M->JA2_NUMRA, cCurso, cDisciplin ) .or. AcFerias( cCurso, Soma1( cPerLet, 2 ), TRB_JBL->JBL_CODCUR, TRB_JBL->JBL_PERLET )
				
				JAF->( DBSeek( xFilial("JAF") +  TRB_JBL->JAH_CURSO + TRB_JBL->JAH_VERSAO ) )
				If JAF->( FieldPos( "JAF_TIPGRD" ) ) > 0 
					If JAF->JAF_TIPGRD == "2"
						//Se for grade diaria, verifica se teve aula realizada durante o dia da semana em questao
   						If JD2->( DBSeek(xFilial("JD2") + TRB_JBL->JBL_CODCUR + TRB_JBL->JBL_PERLET + TRB_JBL->JBL_HABILI + TRB_JBL->JBL_TURMA + TRB_JBL->JBL_DIASEM + TRB_JBL->JBL_ITEM ) )
   							If JD2->JD2_CODDIS == TRB_JBL->JBL_CODDIS .and. JD2->JD2_REALIZ == "2"
								TRB_JBL->(dbSkip())
								Loop            		
    			    		EndIf 
    					Else 
							TRB_JBL->(dbSkip())
							Loop            		
						EndIf
		                 
					EndIf		
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se a disponibilidade de vagas p/ a disciplina foi checada.       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Posicione("JAS",2,xFilial("JAS") + TRB_JBL->JBL_CODCUR + TRB_JBL->JBL_PERLET + TRB_JBL->JBL_HABILI + TRB_JBL->JBL_CODDIS,"JAS->JAS_ESCDIA") == "1"
					nElem := Ascan(aDiscReserva, { |x| x[1] + x[2] + x[13] + x[3] + x[4] + x[5] + x[6] + x[7] + x[8] + x[10] + x[11] + x[12] == TRB_JBL->JBL_CODCUR + TRB_JBL->JBL_PERLET + TRB_JBL->JBL_HABILI + TRB_JBL->JBL_TURMA + TRB_JBL->JBL_CODDIS + TRB_JBL->JBL_CODLOC + TRB_JBL->JBL_CODPRE + TRB_JBL->JBL_ANDAR + TRB_JBL->JBL_CODSAL + TRB_JBL->JBL_DIASEM + TRB_JBL->JBL_HORA1 + TRB_JBL->JBL_HORA2 })
				Else
					nElem := Ascan(aDiscReserva, { |x| x[1] + x[2] + x[13] + x[3] + x[4] + x[5] + x[6] + x[7] + x[8] == TRB_JBL->JBL_CODCUR + TRB_JBL->JBL_PERLET + TRB_JBL->JBL_HABILI + TRB_JBL->JBL_TURMA + TRB_JBL->JBL_CODDIS + TRB_JBL->JBL_CODLOC + TRB_JBL->JBL_CODPRE + TRB_JBL->JBL_ANDAR + TRB_JBL->JBL_CODSAL })
				EndIf
				
				If Empty(nElem)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Verifica se existem vagas disponiveis para o aluno na sala de aula para     ³
					//³ disciplina que exija controle de vagas. JAE_CONVAG == "1".	 				³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					lVagas := AcaVerJCE(TRB_JBL->JBL_CODCUR, TRB_JBL->JBL_PERLET, TRB_JBL->JBL_HABILI, TRB_JBL->JBL_TURMA, TRB_JBL->JBL_CODDIS, TRB_JBL->JBL_CODLOC, TRB_JBL->JBL_CODPRE, TRB_JBL->JBL_ANDAR, TRB_JBL->JBL_CODSAL, TRB->TRB_DIASEM, TRB->TRB_HORA1, TRB->TRB_HORA2,4)
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Atualiza o array.                                                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					Aadd(aDiscReserva, { TRB_JBL->JBL_CODCUR, TRB_JBL->JBL_PERLET, TRB_JBL->JBL_TURMA, TRB_JBL->JBL_CODDIS, TRB_JBL->JBL_CODLOC, TRB_JBL->JBL_CODPRE, TRB_JBL->JBL_ANDAR, TRB_JBL->JBL_CODSAL,lVagas, TRB_JBL->JBL_DIASEM, TRB_JBL->JBL_HORA1, TRB_JBL->JBL_HORA2, TRB_JBL->JBL_HABILI })
				Else
					lVagas := aDiscReserva[nElem][9]
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grava o Arquivo de Trabalho das Dependencias.                             ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lVagas
					RecLock("TR2", .T.)
					TR2->TR2_SITDIS := If(TRB_JBL->TIPO=="003",cSitTUT,cSitDiscip)
					TR2->TR2_DSITDI := Tabela("F3", TR2->TR2_SITDIS, .F.)
					TR2->TR2_SITORI := cSitDiscip
					TR2->TR2_DISORI := cDisciplin
					TR2->TR2_PERORI := aListDP[nPosListBox][5]
					TR2->TR2_HABORI := aListDP[nPosListBox][12]
					TR2->TR2_TURORI := aListDP[nPosListBox][6]
					TR2->TR2_CURSO  := TRB_JBL->JBL_CODCUR
					TR2->TR2_DCURSO := Posicione("JAH",1,xFilial("JAH") + TRB_JBL->JBL_CODCUR,"JAH_DESC")
					TR2->TR2_PERLET := TRB_JBL->JBL_PERLET
					TR2->TR2_HABILI := TRB_JBL->JBL_HABILI
					TR2->TR2_TURMA  := TRB_JBL->JBL_TURMA
					TR2->TR2_DISCIP := TRB_JBL->JBL_CODDIS
					TR2->TR2_DDISCI := Posicione("JAE",1,xFilial("JAE") + TRB_JBL->JBL_CODDIS,"JAE_DESC")
					//TR2->TR2_CODLOC := Posicione("JAH",1,xFilial("JAH") + TRB_JBL->JBL_CODCUR,"JAH_UNIDAD")
					TR2->TR2_CODLOC := Posicione("JBO",1,xFilial("JBO") + TRB_JBL->JBL_CODCUR  + TRB_JBL->JBL_PERLET +  TRB_JBL->JBL_HABILI + TRB_JBL->JBL_TURMA,"JBO_CODLOC") 
					TR2->TR2_DLOCAL := Posicione("JA3",1,xFilial("JA3") + TR2->TR2_CODLOC,"JA3_DESLOC")
					TR2->TR2_CODPRE := TRB_JBL->JBL_CODPRE
					TR2->TR2_ANDAR  := TRB_JBL->JBL_ANDAR
					TR2->TR2_DPREDI := Posicione("JA4",1,xFilial("JA4")+TRB_JBL->JBL_CODLOC+TRB_JBL->JBL_CODPRE+TRB_JBL->JBL_ANDAR,"JA4_DESPRE")
					TR2->TR2_CODSAL := TRB_JBL->JBL_CODSAL
					TR2->TR2_DSALA  := Posicione("JA5",1,xFilial("JA5")+TRB_JBL->JBL_CODLOC+TRB_JBL->JBL_CODPRE+TRB_JBL->JBL_ANDAR+TRB_JBL->JBL_CODSAL,"JA5_DESCSA")
					TR2->TR2_DIASEM := TRB_JBL->JBL_DIASEM
					TR2->TR2_CODHOR := TRB_JBL->JBL_CODHOR
					TR2->TR2_HORA1  := TRB_JBL->JBL_HORA1
					TR2->TR2_HORA2  := TRB_JBL->JBL_HORA2
					TR2->TR2_CODPRF := TRB_JBL->JBL_MATPRF
					TR2->TR2_NOMPRF := (TRB_JBL->JBL_MATPRF)//Posicione("SRA",1,xFilial("SRA") + TRB_JBL->JBL_MATPRF,"RA_NOME")
					TR2->TR2_CODPR2 := TRB_JBL->JBL_MATPR2
					TR2->TR2_NOMPR2 := (TRB_JBL->JBL_MATPR2)//Posicione("SRA",1,xFilial("SRA") + TRB_JBL->JBL_MATPR2,"RA_NOME")
					TR2->TR2_CODPR3 := TRB_JBL->JBL_MATPR3
					TR2->TR2_NOMPR3 := (TRB_JBL->JBL_MATPR3)//Posicione("SRA",1,xFilial("SRA") + TRB_JBL->JBL_MATPR3,"RA_NOME")
					TR2->TR2_CODPR4 := TRB_JBL->JBL_MATPR4
					TR2->TR2_NOMPR4 := (TRB_JBL->JBL_MATPR4)//Posicione("SRA",1,xFilial("SRA") + TRB_JBL->JBL_MATPR4,"RA_NOME")
					TR2->TR2_CODPR5 := TRB_JBL->JBL_MATPR5
					TR2->TR2_NOMPR5 := (TRB_JBL->JBL_MATPR5)//Posicione("SRA",1,xFilial("SRA") + TRB_JBL->JBL_MATPR5,"RA_NOME")
					TR2->TR2_CODPR6 := TRB_JBL->JBL_MATPR6
					TR2->TR2_NOMPR6 := (TRB_JBL->JBL_MATPR6)//Posicione("SRA",1,xFilial("SRA") + TRB_JBL->JBL_MATPR6,"RA_NOME")
					TR2->TR2_CODPR7 := TRB_JBL->JBL_MATPR7
					TR2->TR2_NOMPR7 := (TRB_JBL->JBL_MATPR7)//Posicione("SRA",1,xFilial("SRA") + TRB_JBL->JBL_MATPR7,"RA_NOME")
					TR2->TR2_CODPR8 := TRB_JBL->JBL_MATPR8
					TR2->TR2_NOMPR8 := (TRB_JBL->JBL_MATPR8)//Posicione("SRA",1,xFilial("SRA") + TRB_JBL->JBL_MATPR8,"RA_NOME")
					
					If lSubTurma
						TR2->TR2_SUBTUR := TRB_JBL->JBL_SUBTUR
					EndIf
					
					// Acrescentei o ITEM - LRC - 02/05/2006
					TR2->TR2_ITEM := TRB_JBL->JBL_ITEM

					TR2->(MsUnLock())
				EndIf
			endif
			TRB_JBL->(dbSkip())
		EndDo
		
		TRB_JBL->(dbCloseArea())
		dbSelectArea("TR2")
	Next nA
	
	TR2->(dbSetOrder(1))
	If ! TR2->(dbSeek(cDisciplin))
		Aviso(STR0064,STR0081, {"Ok"}) //"Problema"###"Não existe vaga disponível para essa disciplina em nenhuma grade de aulas."
	endif
	
EndIF

Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060ATJBK     ³ Autor ³ Marcos Cesar    ³ Data ³ 06/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Filtra o indice temporario do Arquivo JBL (Itens da Grade  ³±±
±±³          ³ de Aulas), considerando apenas as grades ativas.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC060ATJBK()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function AC060ATJBK()

Local aAreaAnt := GetArea()
Local aAreaJBK := JBK->(GetArea())
Local lRet     := .T.

JBK->(dbSetOrder(1))
lRet := JBK->(dbSeek(xFilial("JBK") + JBL->JBL_CODCUR + JBL->JBL_PERLET + JBL->JBL_HABILI + JBL->JBL_TURMA)) .And. JBK->JBK_ATIVO == "1"
JBK->(RestArea(aAreaJBK))
RestArea(aAreaAnt)

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ aC060MUDDP     ³ Autor ³ Marcos Cesar    ³ Data ³ 06/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida a troca de folders na tela de Dependencias.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ aC060MUDDP(ExpN1,ExpN2,ExpO1,ExpO2,ExpA1)                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Opcao do aRotina.                                  ³±±
±±³          ³ ExpN2 = Pasta do Folder que esta posicionada.              ³±±
±±³          ³ ExpO1 = Objeto da Dialog das Dependencias.                 ³±±
±±³          ³ ExpO2 = Objeto do Folder das Dependencias.                 ³±±
±±³          ³ ExpA1 = Array com os dias da semana de cada Folder.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function aC060MUDDP(nIndo, nEstou, oDlgOutros, oFolderOutros, aDiaSemana, oMark1Segunda, oMark1Terca, oMark1Quarta, oMark1Quinta, oMark1Sexta, oMark1Sabado, oMark1Domingo, cDisciplin)
Local lRet := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza os objetos.                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

TR2->(dbSetOrder(1))
TR2->(dbGoTop())

If nIndo == 1
	oMark1Segunda:oBrowse:SetFilter("TR2_DISORI + TR2_DIASEM", cDisciplin + aDiaSemana[1], cDisciplin + aDiaSemana[1])
	oMark1Segunda:oBrowse:Default()
	oMark1Segunda:oBrowse:Refresh()
	
ElseIf nIndo == 2
	oMark1Terca:oBrowse:SetFilter("TR2_DISORI + TR2_DIASEM", cDisciplin + aDiaSemana[2], cDisciplin + aDiaSemana[2])
	oMark1Terca:oBrowse:Default()
	oMark1Terca:oBrowse:Refresh()
	
ElseIf nIndo == 3
	oMark1Quarta:oBrowse:SetFilter("TR2_DISORI + TR2_DIASEM", cDisciplin + aDiaSemana[3], cDisciplin + aDiaSemana[3])
	oMark1Quarta:oBrowse:Default()
	oMark1Quarta:oBrowse:Refresh()
	
ElseIf nIndo == 4
	oMark1Quinta:oBrowse:SetFilter("TR2_DISORI + TR2_DIASEM", cDisciplin + aDiaSemana[4], cDisciplin + aDiaSemana[4])
	oMark1Quinta:oBrowse:Default()
	oMark1Quinta:oBrowse:Refresh()
	
ElseIf nIndo == 5
	oMark1Sexta:oBrowse:SetFilter("TR2_DISORI + TR2_DIASEM", cDisciplin + aDiaSemana[5], cDisciplin + aDiaSemana[5])
	oMark1Sexta:oBrowse:Default()
	oMark1Sexta:oBrowse:Refresh()
	
ElseIf nIndo == 6
	oMark1Sabado:oBrowse:SetFilter("TR2_DISORI + TR2_DIASEM", cDisciplin + aDiaSemana[6], cDisciplin + aDiaSemana[6])
	oMark1Sabado:oBrowse:Default()
	oMark1Sabado:oBrowse:Refresh()
	
ElseIf nIndo == 7
	oMark1Domingo:oBrowse:SetFilter("TR2_DISORI + TR2_DIASEM", cDisciplin + aDiaSemana[7], cDisciplin + aDiaSemana[7])
	oMark1Domingo:oBrowse:Default()
	oMark1Domingo:oBrowse:Refresh()
EndIf

oFolderOutros:Refresh()
oDlgOutros:Refresh()

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060VLDIS     ³ Autor ³ Marcos Cesar    ³ Data ³ 07/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se existe vagas para as disciplinas de outros cur-³±±
±±³          ³ sos e/ou Dependencias selecionadas.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC060VLDIS(ExpC1,ExpN1)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Marca da MsSelect                                  ³±±
±±³          ³ ExpN1 : Opcao selecionada pelo usuario na ACmBrowse        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T. ou .F.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC060VLDIS(cMarca,nOpc)

Local aAreaAnt      := GetArea()
Local aListSemVagas := {}
Local aComVagas     := {}
Local cTRBCurso     := ""
Local cTRBPerLet    := ""
Local cTRBHabili    := ""
Local cTRBTurma     := ""
Local lRet          := .T.
Local lReserva      := .T.
Local nA            := 0
Local nOpca         := 0
Local nElemSemVg    := 0
Local nElemComVg    := 0
Local oDlgVld
Local oListSemVaga
Local nRecTRB		:= 0	// Para guardar a posicao do TRB

if !Len(aCursos) > 0
	aCursos := aClone(aListCur)
endif

If !Empty(aCursos) .and. !Empty(nPosCurso)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Efetua uma reserva no Arquivo JBO (Itens de Curso x Salas), caso³
	//³ o aluno nao tenha uma reserva no curso.                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aCursos[nPosCurso][9] <> "R" .And. nOpc == 3
		lRet := AcaVerJBO(cCurAloc, cPerAloc, cHabAloc, cTurAloc, 1)
	EndIf
	
	If !lRet
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Nao existem vagas disponiveis para esse Curso + Periodo Letivo + Turma.   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Help(" ", 1, "ACAA060_10")
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Le todos os registros marcados do Arquivo de Trabalho.          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TRB->(dbSetOrder(2))
		TRB->(dbGoTop())
		
		While ! TRB->(Eof())
			cTRBCurso  := If(Empty(TRB->TRB_OUTCUR), cCurAloc, TRB->TRB_OUTCUR)
			cTRBPerLet := If(Empty(TRB->TRB_OUTPER), cPerAloc, TRB->TRB_OUTPER)
			cTRBHabili := If(Empty(TRB->TRB_OUTCUR), cHabAloc, TRB->TRB_OUTHAB)
			cTRBTurma  := If(Empty(TRB->TRB_OUTTUR), cTurAloc, TRB->TRB_OUTTUR)
			
			If Empty(TRB->TRB_OUTCUR) .And. aCursos[nPosCurso][9] == "R"
				TRB->(dbSkip())
				Loop
			EndIf
			
			
			if !Empty( TRB->TRB_OUTCUR )
				JC7->( dbSetOrder(8) )	//JC7_FILIAL+JC7_NUMRA+JC7_OUTCUR+JC7_OUTPER+JC7_OUTTUR+JC7_DISCIP
				If JC7->( dbSeek( xFilial("JC7")+M->JA2_NUMRA+TRB->TRB_OUTCUR+TRB->TRB_OUTPER+TRB->TRB_OUTHAB+TRB->TRB_OUTTUR+TRB->TRB_DISCIP ) ) .and. ( JC7->JC7_SITDIS == TRB->TRB_SITDIS )
					TRB->(dbSkip() )
					Loop
				EndIf
				JC7->( dbSeek( xFilial("JC7")+xFilial("JC7")+M->JA2_NUMRA+TRB->TRB_OUTCUR+TRB->TRB_OUTPER+TRB->TRB_OUTHAB+TRB->TRB_OUTTUR+TRB->TRB_DISCIP ) )
				while JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_OUTCUR+JC7_OUTPER+JC7_OUTHAB+JC7_OUTTUR+JC7_DISCIP == xFilial("JC7")+M->JA2_NUMRA+TRB->TRB_OUTCUR+TRB->TRB_OUTPER+TRB->TRB_OUTHAB+TRB->TRB_OUTTUR+TRB->TRB_DISCIP )
					if JC7->JC7_SITDIS == TRB->TRB_SITDIS
						exit
					endif
					JC7->( dbSkip() )
				end
				
				if JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_OUTCUR+JC7_OUTPER+JC7_OUTHAB+JC7_OUTTUR+JC7_DISCIP == xFilial("JC7")+M->JA2_NUMRA+TRB->TRB_OUTCUR+TRB->TRB_OUTPER+TRB->TRB_OUTHAB+TRB->TRB_OUTTUR+TRB->TRB_DISCIP .and. JC7->JC7_SITDIS == TRB->TRB_SITDIS )
					TRB->( dbSkip() )
					Loop
				EndIf
			else
				JC7->( dbSetOrder(1) )
				JC7->( dbSeek( xFilial("JC7")+M->JA2_NUMRA+cCurso+cPerLet+cHabilitacao+cTurma+TRB->TRB_DISCIP ) )
				while JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP == xFilial("JC7")+M->JA2_NUMRA+cCurso+cPerLet+cHabilitacao+cTurma+TRB->TRB_DISCIP )
					if JC7->JC7_SITDIS == TRB->TRB_SITDIS
						exit
					endif
					JC7->( dbSkip() )
				end
				
				if JC7->( !eof() .and. JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP == xFilial("JC7")+M->JA2_NUMRA+cCurso+cPerLet+cHabilitacao+cTurma+TRB->TRB_DISCIP .and. JC7->JC7_SITDIS == TRB->TRB_SITDIS )
					TRB->( dbSkip() )
					Loop
				EndIf
				
			endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se a disciplina ja foi processada.                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Posicione("JAS",2,xFilial("JAS") + cTRBCurso + cTRBPerLet + cTRBHabili + TRB->TRB_DISCIP,"JAS_ESCDIA") == "1"
				nElemSemVg := Ascan(aListSemVagas, { |x| x[1] + x[3] + x[5] + x[7] + x[16] + x[8] + x[9] + x[10] + x[11] + x[12] + x[13] + x[14] + x[15] == TRB->TRB_DISCIP + TRB->TRB_SITDIS + cTRBCurso + cTRBPerLet + cTRBHabili + cTRBTurma + TRB->TRB_CODLOC + TRB->TRB_CODPRE + TRB->TRB_ANDAR + TRB->TRB_CODSAL + TRB->TRB_DIASEM + TRB->TRB_HORA1 + TRB->TRB_HORA2 })
				nElemComVg := Ascan(aComVagas    , { |x| x[1] + x[2] + x[3] + x[4] + x[13] + x[5] + x[6] + x[7]  + x[8]  + x[9]  + x[10] + x[11] + x[12] == TRB->TRB_DISCIP + TRB->TRB_SITDIS + cTRBCurso + cTRBPerLet + cTRBHabili + cTRBTurma + TRB->TRB_CODLOC + TRB->TRB_CODPRE + TRB->TRB_ANDAR + TRB->TRB_CODSAL + TRB->TRB_DIASEM + TRB->TRB_HORA1 + TRB->TRB_HORA2 })
			Else
				nElemSemVg := Ascan(aListSemVagas, { |x| x[1] + x[3] + x[5] + x[7] + x[16] + x[8] + x[9] + x[10] + x[11] + x[12] == TRB->TRB_DISCIP + TRB->TRB_SITDIS + cTRBCurso + cTRBPerLet + cTRBHabili + cTRBTurma + TRB->TRB_CODLOC + TRB->TRB_CODPRE + TRB->TRB_ANDAR + TRB->TRB_CODSAL })
				nElemComVg := Ascan(aComVagas    , { |x| x[1] + x[2] + x[3] + x[4] + x[13] + x[5] + x[6] + x[ 7] + x[ 8] + x[ 9] == TRB->TRB_DISCIP + TRB->TRB_SITDIS + cTRBCurso + cTRBPerLet + cTRBHabili + cTRBTurma + TRB->TRB_CODLOC + TRB->TRB_CODPRE + TRB->TRB_ANDAR + TRB->TRB_CODSAL })
			EndIf
			
			If Empty(nElemSemVg) .And. Empty(nElemComVg)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Efetua reserva a reserva da disciplina na sala de aula para disciplina que  ³
				//³ exija controle de vagas. JAE_CONVAG == "1".									³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				lReserva := AcaVerJCE(cTRBCurso, cTRBPerLet, cTRBHabili, cTRBTurma, TRB->TRB_DISCIP, TRB->TRB_CODLOC, TRB->TRB_CODPRE, TRB->TRB_ANDAR, TRB->TRB_CODSAL,TRB->TRB_DIASEM, TRB->TRB_HORA1, TRB->TRB_HORA2, 1)
				
				If !lReserva
					lRet := .F.
					
					Aadd(aListSemVagas, {   TRB->TRB_DISCIP,;
											TRB->TRB_DDISCI,;
											TRB->TRB_SITDIS,;
											TRB->TRB_DSITDI,;
											cTRBCurso,;
											Posicione("JAH",1,xFilial("JAH") + cTRBCurso,"JAH_DESC"),;
											cTRBPerLet,;
											cTRBTurma,;
											TRB->TRB_CODLOC,;
											TRB->TRB_CODPRE,;
											TRB->TRB_ANDAR,;
											TRB->TRB_CODSAL,;
											TRB->TRB_DIASEM,;
											TRB->TRB_HORA1,;
											TRB->TRB_HORA2,;
											cTRBHabili })
				Else
					Aadd(aComVagas, {	TRB->TRB_DISCIP,;
										TRB->TRB_SITDIS,;
										cTRBCurso,;
										cTRBPerLet,;
										cTRBTurma,;
										TRB->TRB_CODLOC,;
										TRB->TRB_CODPRE,;
										TRB->TRB_ANDAR,;
										TRB->TRB_CODSAL,;
										TRB->TRB_DIASEM,;
										TRB->TRB_HORA1,;
										TRB->TRB_HORA2,;
										cTRBHabili })
					
				EndIf
			EndIf
			TRB->(dbSkip())
		EndDo
		
		If !Empty(aListSemVagas)
			DEFINE MSDIALOG oDlgVld TITLE STR0069 FROM 00,00 TO 250,700 PIXEL  //"Disciplinas sem vagas"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ ListBox com as disciplinas sem vagas.                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			@ 15,05 LISTBOX oListSemVaga VAR cVarSemVag ;
			Fields HEADER STR0015,STR0046,STR0058,STR0046,STR0053,STR0046,STR0059,STR0105,STR0055 SIZE 340,100 NOSCROLL OF oDlgVld PIXEL //"Prefixo"###"Descrição"###"Situação"###"Descrição"###"Curso"###"Descrição"###"Período Letivo"###"Habilitação"###"Turma"
			
			oListSemVaga:SetArray(aListSemVagas)
			oListSemVaga:bLine := { || { aListSemVagas[oListSemVaga:nAt,1], aListSemVagas[oListSemVaga:nAt,2], aListSemVagas[oListSemVaga:nAt,3], aListSemVagas[oListSemVaga:nAt,4], aListSemVagas[oListSemVaga:nAt,5], aListSemVagas[oListSemVaga:nAt,6], aListSemVagas[oListSemVaga:nAt,7], aListSemVagas[oListSemVaga:nAt,16], aListSemVagas[oListSemVaga:nAt,8] }}
			
			ACTIVATE MSDIALOG oDlgVld ON INIT EnchoiceBar(oDlgVld, { || nOpca := 1, oDlgVld:End() }, { || oDlgVld:End() }) CENTER
			
			AcaVerJBO(cCurso, cPerLet, cHabilitacao, cTurma, 2)
			
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se as reservas devem ser canceladas ou efetivadas.     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nA := 1 To Len(aComVagas)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Efetiva ou cancela a reserva da disciplina na sala de aula para disciplina que ³
			//³ exija controle de vagas. JAE_CONVAG == "1".									   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lRet .And. aCursos[nPosCurso][13] <> "PRE"
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Efetiva a reserva da disciplina. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				AcaVerJCE(aComVagas[nA][3], aComVagas[nA][4], aComVagas[nA][13], aComVagas[nA][5], aComVagas[nA][1],aComVagas[nA][6],aComVagas[nA][7],aComVagas[nA][8],aComVagas[nA][9],aComVagas[nA][10],aComVagas[nA][11],aComVagas[nA][12], 3)
			ElseIf !lRet
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Cancela a reserva da disciplina. ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				AcaVerJCE(aComVagas[nA][3], aComVagas[nA][4], aComVagas[nA][13], aComVagas[nA][5], aComVagas[nA][1],aComVagas[nA][6],aComVagas[nA][7],aComVagas[nA][8],aComVagas[nA][9],aComVagas[nA][10],aComVagas[nA][11],aComVagas[nA][12], 2)
			EndIf
		Next nA
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna a area anterior.                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aAreaAnt)

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060DISPE    ³ Autor ³ Marco Aurelio    ³ Data ³ 17/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Permite dispensar o aluno de cursar a disciplina posiciona-³±±
±±³          ³ da na MsSelect.                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC060DISPE(ExpC1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Marca da MsSelect.								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function AC060DISPE(cMarca, lAproveitamento, cPeriodo, oMarkDis, cHabiliApr,lGeraConfl)
Local aArea         := GetArea()
Local nNota         := 0
Local cCodIns       := Space(6)
Local cConceito     := Space(TamSX3("JCO_MEDCON")[1])
Local cAno          := Space(TamSX3("JC7_ANOINS")[1])
Local cNomIns       := ""
Local nRecnoTRB     := 0
Local lRet          := .T.	// Conteudo de retorno
Local lDispensa		:= .T.	// Dispensa a disciplina
Local lNota			:= .T.	// Nota
Local lConceito		:= .F.	// Conceito
Local cTipCur       := Space(3)
Local cDTipCu       := Space(30)
Local cJustif	   	:= Space(80)
Local nOper         := 0
Local lTemJus      	:= JCO->( FieldPos( "JCO_MEMO1" ) ) > 0		// Campo de justificativa existe na tabela de dispensas
Local nPosDisp     	:= 0		// Posicao da justificativa de dispensa da disciplina  
Local nAbat         := 0 
Local aAbat         := {}

Default lGeraConfl 	:= .F.
Default cHabiliApr 	:= Space(TamSX3("JC7_HABILI")[1])

If lMatricula
	Aviso(STR0236,STR0190,{"OK"})
	Return .F.
EndIf


If !Empty(TRB->TRB_OUTCUR) .and. ExistBlock("A060FilDis")    

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ponto de entrada para validações específicas de usuário          ³
	//³onde, se a Disciplina estiver sendo cursada em Outra Grade       ³
	//³Curricular,sempre será aceita a inclusão da Dispensa para a mesma³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lRet := ExecBlock( "A060FilDis", .f., .f., {ja2->ja2_numra,trb->trb_codcur,trb->trb_perlet,trb->trb_habili,trb->trb_discip,cMarca,lAproveitamento,cPeriodo,oMarkDis,cHabiliApr,lGeraConfl} )	
	
	if !lRet		                                                                                                                    						
		Help(" ", 1, "ACAA060_24")
	endif
Else
	
	JAS->( dbSetOrder( 2 ) )		// Curso + Periodo Letivo + Disciplina
	JCO->( dbSetOrder( 1 ) )		// RA + Curso + Perido Letivo + Disciplina
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Abre a tela de dispensa de disciplinas como aproveitamento de estudos se a disciplina jah   ³
	//³ existir na tabela JCO (Disciplinas Dispensadas) e nao estiver no arquivo temporario TR3     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JAS->( dbSeek( xFilial("JAS") + TRB->( TRB_CODCUR + TRB_PERLET + TRB_HABILI + TRB_DISCIP ) ) )
	
	if ! lAproveitamento .and. ! TR3->( dbSeek( TRB->( TRB_PERLET + TRB_HABILI + TRB_DISCIP ) ) ) .and. JCO->( dbSeek( xFilial("JCO") + TRB->( M->JA2_NUMRA + TRB_CODCUR + TRB_PERLET + TRB_HABILI + TRB_DISCIP ) ) )
		
		RecLock("TR3",.T.)
		
		TR3->TR3_OK      := cMarca
		TR3->TR3_PERLET  := JAS->JAS_PERLET
		TR3->TR3_DISCIP  := JAS->JAS_CODDIS
		TR3->TR3_HABILI  := JAS->JAS_HABILI
		TR3->TR3_DDISCI  := Posicione("JAE",1,xFilial("JAE")+JAS->JAS_CODDIS,"JAE_DESC")
		TR3->TR3_MEDFIM  := JCO->JCO_MEDFIM
		TR3->TR3_MEDCON  := JCO->JCO_MEDCON
		TR3->TR3_DESMCO  := JCO->JCO_DESMCO
		TR3->TR3_CODINS  := JCO->JCO_CODINS
		TR3->TR3_ANOINS  := JCO->JCO_ANOINS
		if JCO->( FieldPos( "JCO_TIPCUR" ) ) > 0
			TR3->TR3_TIPCUR  := JCO->JCO_TIPCUR
			TR3->TR3_DTIPCU  := Tabela("FC", JCO->JCO_TIPCUR, .F.)
		endif
		if lTemJus
			TR3->TR3_MEMO1   := JCO->JCO_MEMO1
		endif
		TR3->TR3_NOMINS  := Posicione("JCL",1,xFilial("JCL")+TR3->TR3_CODINS,"JCL_NOME")
		
		TR3->(MsUnLock())
		
		lAproveitamento := .T.
		
	endif
	
	If lAproveitamento .or. TR3->( dbSeek( TRB->( TRB_PERLET + TRB_HABILI + TRB_DISCIP ) ) )
		
		lConceito  := ! Empty(TR3->TR3_MEDCON)
		lNota      := Empty(TR3->TR3_MEDCON)
		cCodDis    := TR3->TR3_DISCIP
		nNota      := TR3->TR3_MEDFIM
		cCodIns    := TR3->TR3_CODINS
		cConceito  := TR3->TR3_MEDCON
		cDesMCo    := TR3->TR3_DESMCO
		cTipCur    := TR3->TR3_TIPCUR
		cDTipCu    := TR3->TR3_DTIPCU
		cAno       := TR3->TR3_ANOINS
		
		if lTemJus
			
			nPosDisp := aScan( aMemoDisp, { |x| x[1] == M->JA2_NUMRA + cCurso + TR3->TR3_PERLET + TR3->TR3_HABILI + TR3->TR3_DISCIP } )
			
			if nPosDisp == 0
				if ! empty( TR3->TR3_MEMO1 )
					cJustif := MSMM( TR3->TR3_MEMO1 )
				endif
				AAdd( aMemoDisp, { M->JA2_NUMRA + cCurso + TR3->TR3_PERLET + TR3->TR3_HABILI + TR3->TR3_DISCIP, cJustif } )
			else
				cJustif := aMemoDisp[nPosDisp,2]
			endif
			
		endif
		
		cNomIns    := Posicione("JCL",1,xFilial("JCL")+cCodIns,"JCL_NOME")
		cNomDis    := Posicione("JAE",1,xFilial("JAE")+cCodDis,"JAE_DESC")
		
	Else
		
		lConceito  := ! Empty(TRB->TRB_MEDCON)
		lNota      := Empty(TRB->TRB_MEDCON)
		cCodDis    := TRB->TRB_DISCIP
		nNota      := If(TRB->TRB_SITUAC == "8", TRB->TRB_MEDFIM, 0)
		cCodIns    := If(TRB->TRB_SITUAC == "8", TRB->TRB_CODINS,Space(6))
		cConceito  := If(TRB->TRB_SITUAC == "8", TRB->TRB_MEDCON,Space(TamSX3("JCO_MEDCON")[1]))
		cDesMCo    := If(TRB->TRB_SITUAC == "8", TRB->TRB_DESMCO,Space(TamSX3("JCO_DESMCO")[1]))
		cAno       := If(TRB->TRB_SITUAC == "8", TRB->TRB_ANOINS,Space(TamSX3("JC7_ANOINS")[1]))
		cTipCur    := If(TRB->TRB_SITUAC == "8", TRB->TRB_TIPCUR,Space(3))
		cDTipCu    := If(TRB->TRB_SITUAC == "8", TRB->TRB_DTIPCU,Space(30))
		cNomIns    := Posicione("JCL",1,xFilial("JCL")+cCodIns,"JCL_NOME")
		cNomDis    := Posicione("JAE",1,xFilial("JAE")+cCodDis,"JAE_DESC")
	EndIf
	nOper := If( !Empty(cCodIns), 2, 1)
	
	lAproveitamento := (nOper == 2)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Disponibiliza dialogo de dispensa de disciplina                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ACDlgDisp( @cCodIns, cNomIns, @cConceito, @cAno, cNomDis, @nNota, lNota, lConceito, @lRet, @lDispensa, @cDesMCo, @cTipCur, @cDTipCu, lGeraConfl, @nOper, @cJustif, @lAproveitamento, .T., cCodDis, M->JA2_NUMRA, TRB->TRB_CODCUR, TRB->TRB_PERLET, TRB->TRB_HABILI )
	
	If lRet  
		if lTPParc .and. JAH->JAH_TPPARC == "2"
			nAbat := AC060VlrMe(cCurso, cPeriodo, cHabiliApr, cCodDis)
	    endif
		if lTPParc .and. JAH->JAH_TPPARC == "2" .and.  nAbat != 0//Implementacao - Formas de Pagamento
			//lRet := MsgNoYes( STR0207 + AllTrim(Transform(nAbat,"@E 999,999,999.99"))+ STR0208) //"O valor para abatimento da disciplina é de R$ "###". Confirma o abatimento nos títulos de matrícula e mensalidade do aluno?"
			aAbat := A060MsgAbt(nAbat)
			lRet := aAbat[1,1]
		elseif lTPParc .and. JAH->JAH_TPPARC == "2"
			lRet := .F.
		endif
		If (lTPParc .and. lRet) .or. lRet
			If lAproveitamento
				TR3->(dbSetOrder(1))
				If !TR3->(DbSeek(cPeriodo+cHabiliApr+cCodDis))
					RecLock("TR3", .T. )
					TR3->TR3_PERLET := cPeriodo
					TR3->TR3_HABILI := cHabiliApr
					TR3->TR3_DISCIP := cCodDis
				else
					RecLock("TR3", .F. )
				endif
				
				TR3->TR3_OK := If(lDispensa,cMarca," ")
				TR3->TR3_MEDFIM := nNota
				TR3->TR3_MEDCON := cConceito
				TR3->TR3_DESMCO := cDesMCo
				TR3->TR3_CODINS := cCodIns
				TR3->TR3_ANOINS := cAno
				TR3->TR3_NOMINS := cNomIns
				TR3->TR3_TIPCUR := cTipCur
				TR3->TR3_DTIPCU := cDTipCu
				if lTemJus
					nPosDisp := aScan( aMemoDisp, { |x| x[1] == M->JA2_NUMRA + cCurso + TR3->TR3_PERLET + TR3->TR3_HABILI + TR3->TR3_DISCIP } )
					if nPosDisp == 0
						AAdd( aMemoDisp, { M->JA2_NUMRA + cCurso + TR3->TR3_PERLET + TR3->TR3_HABILI + TR3->TR3_DISCIP, cJustif } )
					else
						aMemoDisp[nPosDisp,2] := cJustif
					endif
				endif
				TR3->(MsUnlock())
				
			Else
				TR3->(dbSetOrder(1))
				If TR3->(DbSeek(cPeriodo+cHabilitacao+cCodDis))
					RecLock("TR3", .F.)
					TR3->TR3_OK := If(lDispensa,cMarca," ")
					TR3->TR3_MEDFIM := 0
					TR3->TR3_MEDCON := Space( TamSX3("JCO_MEDCON")[1] )
					TR3->TR3_DESMCO := Space( TamSX3("JCO_DESMCO")[1] )
					TR3->TR3_CODINS := " "
					TR3->TR3_ANOINS := " "
					TR3->TR3_NOMINS := " "
					TR3->TR3_TIPCUR := " "
					TR3->TR3_DTIPCU := " "
					TR3->TR3_MEMO1  := " "
					if lTemJus
						nPosDisp := aScan( aMemoDisp, { |x| x[1] == M->JA2_NUMRA + cCurso + TR3->TR3_PERLET + TR3->TR3_HABILI + TR3->TR3_DISCIP } )
						if nPosDisp # 0
							aMemoDisp[nPosDisp,2] := " "
						endif
					endif
					TR3->(MsUnLock())
				EndIf
			Endif
			
				
			nRecnoTRB := TRB->(Recno())
			TRB->(dbSetOrder(3))
			TRB->(DbSeek(cCurso + cPerLet + cHabilitacao + cTurma + cCodDis))
			

			While TRB->TRB_CODCUR  == cCurso  .And. TRB->TRB_PERLET == cPerLet .And. TRB->TRB_HABILI == cHabilitacao .And. TRB->TRB_TURMA  == cTurma  .And. TRB->TRB_DISCIP == cCodDis .And. ! TRB->(Eof())
				RecLock("TRB", .F.)
				TRB->TRB_OK     := If( lDispensa .or. (lSubTurma .and. !Empty(TRB->TRB_SUBTUR)), " ", cMarca)
				TRB->TRB_SITDIS := If( lDispensa, cSitDIS, If(TRB->TRB_SITDIS=="003",cSitREG,TRB->TRB_SITDIS))
				TRB->TRB_DSITDI := Tabela( "F3", TRB->TRB_SITDIS )
				if lDispensa
					TRB->TRB_SITUAC := "8"
				elseif ( cJBETIPO$"25" .and. TRB->TRB_SITDIS == cSitREG ) .or. ( TRB->TRB_SITDIS == cSitREG .and. cPerLet <> ACPerAtual( M->JA2_NUMRA, cCurso ) )
					TRB->TRB_SITUAC := "A"
				elseif aSitDisc[aScan(aSitDisc,{|x| x[1]==TRB->TRB_DISCIP}),2] == "8" .and. TRB->TRB_SITDIS == cSitREG
					TRB->TRB_SITUAC := "1"
				else
					TRB->TRB_SITUAC := aSitDisc[aScan(aSitDisc,{|x| x[1]==TRB->TRB_DISCIP}),2]
				EndIf
				TRB->TRB_DESSIT := AcaX3Combo("JC7_SITUAC",TRB->TRB_SITUAC)
				TRB->TRB_MEDFIM := nNota
				TRB->TRB_MEDCON := cConceito
				TRB->TRB_DESMCO := cDesMCo
				TRB->TRB_CODINS := cCodIns
				TRB->TRB_ANOINS := cAno
				TRB->TRB_TIPCUR := cTipCur
				TRB->TRB_DTIPCU := cDTipCu
				TRB->TRB_APRCUR := if( nOper == 2, "1", "2" )
				TRB->(MsUnLock())
				
				cNovaSit := TRB->TRB_SITDIS
				cDescSituacao := TRB->TRB_DSITDI
				
				TRB->(dbSkip())
			EndDo
			TRB->(dbSetOrder(1))
			TRB->(dbGoto(nRecnoTRB))
			
			/* recalcula o valor mensalidade, fazendo o abatimento do valor da disciplina dispensada */
			if lTPParc .and. JAH->JAH_TPPARC == "2" .and. aAbat[1,2] = 1 //Implementacao - Formas de Pagamento
				cForma := ACSetPlPag( M->JA2_NUMRA, cCurso, cPerLet, cHabilitacao, GetServ(), 2 )
			endif
		EndIf		
	EndIf
	
	If Type("oMarkDis") == "O"
		oMarkDis:oBrowse:Refresh()
	EndIF
	                                                                          
	lVerAtuJI6 := .T.//(.T.) Indica que sera Verificada e Atualizada a situacao do Componente na tabela JI6
   		
	RestArea(aArea)
EndIf

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060TRCST    ³ Autor ³ Marcos Cesar     ³ Data ³ 21/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Permite alterar a situacao da disciplina.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC060TRCST(ExpA1,ExpC1)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Array com os dias da semana de cada Folder.        ³±±
±±³          ³ ExpC1 = Marca da MsSelect.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC060TRCST(aDiaSemana,cMarca)

Local aSx3Box     := RetSx3Box( Posicione("SX3", 2, "JC7_SITUAC", "X3CBox()" ),,, 1 )
Local aArea       := GetArea()
Local cDisciplin  := TRB->TRB_DISCIP
Local cDescSit    := Upper(AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = TRB->TRB_SITUAC } )][3] ))	// descricao da situacao.
Local nRecnoTRB   := 0
Local nOpca       := 0
Local lRet        := .t.
Local cSituacao   :=  TRB->TRB_SITDIS
Local cSitIni
Local oDlgSitDis
Local oNovaSit
Local cOutCur     := TRB->TRB_OUTCUR
Local cOutPer     := TRB->TRB_OUTPER
Local cOutHab     := TRB->TRB_OUTHAB
Local cOutTur     := TRB->TRB_OUTTUR

Private cNovaSit := CriaVar("JC7_SITDIS")
Private cDescSituacao := Space(TamSX3("JC7_DSITUA")[1])
Private oDescSit

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o registro esta marcado. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If TRB->TRB_OK <> cMarca .and. ! TRB->TRB_SITDIS $ (cSitDIS+"/004/008/009/"+cSitCPT)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ A disciplina nao esta marcada. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Help(" ", 1, "ACAA060_16")
	
	Return Nil
EndIf
   
If lMatricula
	Aviso(STR0236,STR0190,{"OK"})
	Return .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dialog da Alteracao da Situacao da Disciplina. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlgSitDis TITLE STR0051 FROM 00,00 TO 100,500 PIXEL  //"Alteração da Situação da Disciplina"
@ 15,05 TO 40,250 LABEL "" OF oDlgSitDis PIXEL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Codigo e Descricao da Situacao. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 025,008 SAY STR0058           SIZE  50,07 OF oDlgSitDis PIXEL  //"Situação"
@ 023,040 MSGET oNovaSit VAR cNovaSit SIZE  40,10 OF oDlgSitDis PIXEL Picture "@!" F3 "F3" VALID ExistCpo("SX5", "F3" + cNovaSit) .And. AC060VLDST( cMarca, cSituacao )
@ 023,080 MSGET oDescSit VAR cDescSituacao SIZE 160,10 OF oDlgSitDis PIXEL READONLY

ACTIVATE MSDIALOG oDlgSitDis ON INIT EnchoiceBar(oDlgSitDis, { || nOpca := 1, oDlgSitDis:End() }, { || nOpca := 0, oDlgSitDis:End() }) CENTER

If nOpca == 1
	If ExistBlock('Ac060Ald')
		if !ExecBlock("Ac060Ald", .F., .F., {M->JA2_NUMRA, cCurso, cPerLet, cTurma, cDisciplin, TRB->TRB_SITDIS, cNovaSit})
			MSGINFO( STR0244 + cNovaSit + STR0245 )  //  " Não é possivel alterar a situação da disciplina para: "  ". Utilize o requerimento"
			Return Nil			
		endif
	Elseif cNovaSit $ "/004/006/008/009"  .OR. TRB->TRB_SITDIS  $ "/004/008/009"
		MSGINFO( STR0244 + cNovaSit + STR0245 )  //  " Não é possivel alterar a situação da disciplina para: "  ". Utilize o requerimento"
		Return Nil
	Endif
	
	if cNovaSit == cSitDIS .or. cNovaSit == cSitCPT
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a situacao do aluno eh cursando. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If TRB->TRB_SITUAC # "1"		// Cursando
			lRet := MsgNoYes( STR0070 + RTrim( cDescSit ) + STR0071 ) //"A situação do aluno é "###". Deseja dispensar a disciplina mesmo assim?"
		EndIf
		If lRet .and. cNovaSit == cSitDIS
			lRet := AC060DISPE( cMarca, .F., TRB->TRB_PERLET,, TRB->TRB_HABILI )
		EndIf
		
	elseif TR3->( dbSeek( TRB->TRB_PERLET + TR3->TR3_HABILI + TRB->TRB_DISCIP ) )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso a nova situacao nao corresponde a dispensa, desmarca a disciplina de dispensa por aproveitamento ³
		//³ de estudos para que durante a rotina de gravacao seja excluida a disciplina da tabela JCO             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock( "TR3", .F. )
		TR3->TR3_OK 	:= Space( len( TR3->TR3_OK ) )
		TR3->TR3_MEDFIM := 0
		TR3->TR3_MEDCON := Space( TamSX3("JCO_MEDCON")[1] )
		TR3->TR3_DESMCO := Space( TamSX3("JCO_DESMCO")[1] )
		TR3->TR3_CODINS := " "
		TR3->TR3_ANOINS := " "
		TR3->TR3_NOMINS := " "
		TR3->TR3_TIPCUR := " "
		TR3->TR3_DTIPCU := " "
		TR3->TR3_MEMO1  := " "
		if JCO->( FieldPos( "JCO_MEMO1" ) ) > 0
			nPosDisp := aScan( aMemoDisp, { |x| x[1] == M->JA2_NUMRA + cCurso + TR3->TR3_PERLET + TR3->TR3_HABILI + TR3->TR3_DISCIP } )
			if nPosDisp # 0
				aMemoDisp[nPosDisp,2] := " "
			endif
		endif
		TR3->( MsUnlock() )
	endif
	
	If lRet .and. ( !ExistBlock("AC060Sit") .or. ExecBlock("AC060Sit", .F., .F., { M->JA2_NUMRA, cCurso, cPerLet, cTurma, cDisciplin, TRB->TRB_SITDIS, cNovaSit }) )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ponto de entrada usado para tratar situacao Tutoria. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cNovaSit == cSitADA .and. Empty(TRB->TRB_OUTCUR)
			
			Aviso( STR0103, STR0185, {"OK"} ) //"Problema"###"A situação só pode ser alterada para Adaptação desde que a disciplina seja de outra grade."
			
		ElseIf cNovaSit == cSitDEP .and. Empty(TRB->TRB_OUTCUR)
			
			Aviso( STR0103, STR0117, {"OK"} ) //"Problema"###"A situação só pode ser alterada para Dependência desde que a disciplina seja de outra grade."
			
		ElseIf cNovaSit == cSitTUT .and. TRB->TRB_SITDIS # cSitDEP
			
			Aviso( STR0103, STR0104, {"Ok"} )	//"Problema"###"A situação só pode ser alterada para Tutoria a partir da situação Dependência."
			
		ElseIf cNovaSit == cSitTUT .and. ExistBlock("ACAA060A")
			
			U_ACAA060A( M->JA2_NUMRA,TRB->TRB_CURORI,TRB->TRB_PERORI,TRB->TRB_HABORI,TRB->TRB_TURORI,TRB->TRB_DISORI,cDisciplin)

		//ElseIf cNovaSit == cSitTRA 		//³ Nao permitir o Trancamento de Disciplinas Individuais³
		//	Aviso( STR0103, STR0202, {"Ok"} )	//"Problema"###"Não é permitido o Trancamento de Disciplinas Individuais."
		//	lRet := .F.								
		Else
			
			cSitIni := aSitDisc[aScan(aSitDisc,{|x| x[1] == cDisciplin}),2]
			
			nRecnoTRB := TRB->(Recno())
			TRB->(dbSetOrder(3))
			TRB->(DbSeek(cCurso + cPerLet + cHabilitacao + cTurma + cDisciplin))
			While TRB->TRB_CODCUR  == cCurso .And. TRB->TRB_PERLET == cPerLet .And. TRB->TRB_HABILI == cHabilitacao .And. TRB->TRB_TURMA  == cTurma .And. TRB->TRB_DISCIP == cDisciplin .And. ! TRB->(Eof())
				
				If TRB->(TRB_OUTCUR+TRB_OUTPER+TRB_OUTHAB+TRB_OUTTUR) <> (cOutCur+cOutPer+cOutHab+cOutTur) .or.  Iif(lSubTurma .and. !Empty(TRB->TRB_SUBTUR), TRB->TRB_SUBTUR <> cSubtur, .F.)
					TRB->(dbSkip())
					Loop
				Endif
				
				RecLock("TRB", .F.)
				If ! cNovaSit $ cSitDIS+"/004/008/009/"+cSitCPT
					TRB->TRB_OK := cMarca
					//TRB->TRB_SITUAC := if( cJBETIPO$"25" .and. cNovaSit == cSitREG, "A", if( cSitIni $ "1789" .and. cNovaSit == cSitREG, if(cPerLet == ACPerAtual(M->JA2_NUMRA, cCurso) ,"1", "A"), cSitIni ) )
					TRB->TRB_SITUAC := if( cJBETIPO$"25" .and. cNovaSit == cSitREG, "A", if( cSitIni $ "1789" .and. cNovaSit == cSitREG,"1",if(cPerLet != ACPerAtual(M->JA2_NUMRA, cCurso),"A",cSitIni) ))
				Else
					TRB->TRB_OK := Space( len( TRB->TRB_OK ) )
					If aScan(aSituac,{|x| x[1]=cNovaSit}) > 0
						TRB->TRB_SITUAC := aSituac[aScan(aSituac,{|x| x[1]=cNovaSit})][2]
					Else
						TRB->TRB_SITUAC := cSitIni
					Endif
				EndIf
				
				lVerAtuJI6 := .T. //(.T.) Indica que sera Verificada e Atualizada a situacao do Componente na tabela JI6
				
				TRB->TRB_DESSIT := AcaX3Combo("JC7_SITUAC",TRB->TRB_SITUAC)
				TRB->TRB_SITDIS := cNovaSit
				TRB->TRB_DSITDI := Tabela("F3", cNovaSit, .F.)
				TRB->TRB_BITMAP	:= If( TRB->TRB_SITUAC$"7/9", 2, if( TRB->TRB_BITMAP == 2, 0, TRB->TRB_BITMAP ) )
				TRB->(MsUnLock())
				TRB->(dbSkip())
				
			EndDo
			
			TRB->(dbSetOrder(1))
			TRB->(dbGoto(nRecnoTRB))
			
		EndIf
		
		If Type("oMarkDis") == "O"
			oMarkDis:oBrowse:Refresh()
		EndIF
		
	EndIf
	
EndIf

RestArea(aArea)

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060VLDST    ³ Autor ³ Marcos Cesar     ³ Data ³ 21/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida a nova situacao da disciplina informada pelo usuario³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC060VLDST(ExpC1,ExpC2)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo da Situacao                                 ³±±
±±³          ³ ExpC2 = Descricao da Situacao                              ³±±
±±³          ³ ExpC3 = Codigo da situacao anterior                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function AC060VLDST( cMarca, cSitAnt )

Local nA       := 0								// Auxiliar para laco For/Next
Local nRegTRB  := TRB->(Recno())				// Guarda registro atual do TRB para posterior reposicionamento
Local aDiscDiaSem  := {}						// Array com todos os dias da semana no qual a disciplina e ministrada
Local cDiscip  := TRB->TRB_DISCIP				// Disciplina para geracao do array aDiscDiaSem
Local dDataI1, dDataF1, dDataI2, dDataF2
Local cHoraI1, cHoraF1, cHoraI2, cHoraF2
Local cCurso1, cCurso2, cDiscip1, cDiscip2
Local cPerLet1, cPerLet2, cHabili1, cHabili2, cTurma1, cTurma2
Local cDiaSem  := "" 							// Dia da semana com aula da disciplina
Local lDisOK   := .T.							// Determina se houve ou nao conflito de horario
Local lRet     := .T.							// Conteudo de retorno
Local cCurJAS  := If(Empty(TRB->TRB_OUTCUR), TRB->TRB_CODCUR , TRB->TRB_OUTCUR)

If 	cSitAnt == cSitDIS .and. cNovaSit $ cSitADA+"/"+cSitDEP+"/"+cSitTUT+"/"+cSitREG
	
	cCurso1 := cCurJAS
	cDiscip1 := cDiscip
	
	JBL->(dbSetOrder(7))	//JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_TURMA+JBL_CODDIS+JBL_CODLOC+JBL_CODPRE+JBL_ANDAR+JBL_CODSAL+JBL_DIASEM+JBL_CODHOR+JBL_HORA1+JBL_HORA2
	JAR->(dbSetOrder(1))
	TRB->(dbSetOrder(3))
	TRB->(dbSeek(cCurso + cPerLet + cHabilitacao + cTurma + cDiscip))
	
	While TRB->( !eof() .and. TRB_CODCUR+TRB_PERLET+TRB_HABILI+TRB_TURMA+TRB_DISCIP == cCurso+cPerLet+cHabilitacao+cTurma+cDiscip )
		JBL->( dbSeek( xFilial("JBL")+TRB->( TRB_CODCUR+TRB_PERLET+TRB_HABILI+TRB_TURMA+TRB_DISCIP+TRB_CODLOC+TRB_CODPRE+TRB_ANDAR+TRB_CODSAL+TRB_DIASEM+TRB_CODHOR+TRB_HORA1+TRB_HORA2 ) ) )
		JAR->( dbSeek( xFilial("JAR")+TRB->( TRB_CODCUR+TRB_PERLET+TRB_HABILI ) ) )
		
		dDataI1 := If( Empty( JBL->JBL_DATA1 ), JAR->JAR_DATA1, JBL->JBL_DATA1 )
		dDataF1 := If( Empty( JBL->JBL_DATA2 ), JAR->JAR_DATA2, JBL->JBL_DATA2 )
		

		aAdd( aDiscDiaSem, { TRB->(Recno()), TRB->TRB_DIASEM, TRB->TRB_HORA1, TRB->TRB_HORA2, TRB->TRB_DISCIP, TRB->TRB_CODCUR, TRB->TRB_PERLET, TRB->TRB_HABILI, TRB->TRB_TURMA, TRB->TRB_OUTCUR, TRB->TRB_OUTPER, TRB->TRB_OUTHAB, TRB->TRB_OUTTUR, .F. })
		// aAdd( aDisSem, { TRB->TRB_DIASEM, TRB->TRB_HORA1, TRB->TRB_HORA2, dDataI1, dDataF1 })
		
		TRB->(dbSkip())
	EndDo
	
	For nA := 1 To Len(aDiscDiaSem)
		
		cDiaSem	:= aDiscDiaSem[nA][2]
		cHoraI1	:= aDiscDiaSem[nA][3]
		cHoraF1	:= aDiscDiaSem[nA][4]

		cCurso1		:= if(Empty(aDiscDiaSem[nA,10]),aDiscDiaSem[nA,6],aDiscDiaSem[nA,10])
		cPerLet1	:= if(Empty(aDiscDiaSem[nA,11]),aDiscDiaSem[nA,7],aDiscDiaSem[nA,11])
		cHabili1	:= if(Empty(aDiscDiaSem[nA,12]),aDiscDiaSem[nA,8],aDiscDiaSem[nA,12])
		cTurma1		:= if(Empty(aDiscDiaSem[nA,13]),aDiscDiaSem[nA,9],aDiscDiaSem[nA,13])
		
		TRB->(dbSetOrder(1))
		TRB->(dbSeek(cCurso+cPerLet+cHabilitacao+cTurma+cDiaSem))
		
		While TRB->TRB_CODCUR == cCurso .And. TRB->TRB_PERLET == cPerLet .And. TRB->TRB_HABILI == cHabilitacao .And. TRB->TRB_TURMA == cTurma .And. TRB->TRB_DIASEM == cDiaSem .And. ! TRB->(Eof()) .and. lDisOk
			
			If TRB->TRB_OK == cMarca .and. ! TRB->TRB_SITUAC $ "789A"
				
				cHoraI2 := TRB->TRB_HORA1
				cHoraF2 := TRB->TRB_HORA2
				cDiscip2 := TRB->TRB_DISCIP
				
				If Empty(TRB->TRB_OUTCUR)
					JBL->( dbSeek( xFilial("JBL")+TRB->( TRB_CODCUR+TRB_PERLET+TRB_HABILI+TRB_TURMA+TRB_DISCIP ) ) )
					JAR->( dbSeek( xFilial("JAR")+TRB->( TRB_CODCUR+TRB_PERLET+TRB_HABILI ) ) )
					cCurso2		:= TRB->TRB_CODCUR
					cPerLet2	:= TRB->TRB_PERLET
					cHabili2	:= TRB->TRB_HABILI
					cTurma2		:= TRB->TRB_TURMA
				Else
					JBL->( dbSeek( xFilial("JBL")+TRB->( TRB_OUTCUR+TRB_OUTPER+TRB_OUTHAB+TRB_OUTTUR+TRB_DISCIP ) ) )
					JAR->( dbSeek( xFilial("JAR")+TRB->( TRB_OUTCUR+TRB_OUTPER+TRB_OUTHAB ) ) )
					cCurso2		:= TRB->TRB_OUTCUR
					cPerLet2	:= TRB->TRB_OUTPER
					cHabili2	:= TRB->TRB_OUTHAB
					cTurma2		:= TRB->TRB_OUTTUR
				EndIf
				
				dDataI2 := If( Empty( JBL->JBL_DATA1 ), JAR->JAR_DATA1, JBL->JBL_DATA1 )
				dDataF2 := If( Empty( JBL->JBL_DATA2 ), JAR->JAR_DATA2, JBL->JBL_DATA2 )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se existe conflito de horário e se um dos cursos ou uma das disciplinas comparadas nao é presencial³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ACConflit( cHoraI1, cHoraF1, cHoraI2, cHoraF2, cDiaSem, JBL->JBL_DIASEM, dDataI1, dDataF1, dDataI2, dDataF2 ) .and.;
					!AC060NPres( cCurso1, cCurso2, aDiscDiaSem[nA,5], TRB->TRB_DISCIP, , cPerLet1, cPerLet2, cHabili1, cHabili2, cTurma1, cTurma2, aDiscDiaSem[nA,2], TRB->TRB_DIASEM, aDiscDiaSem[nA,3], TRB->TRB_HORA1, aDiscDiaSem[nA,4], TRB->TRB_HORA2 ) .and.;
					!AC060DtEsp( cDiscip1, cDiscip2, TRB->TRB_DIASEM, , , , , TRB->TRB_ITEM )
					lDisOK := .F.
				EndIf
				
			EndIf
			
			TRB->(dbSkip())
		EndDo
		
		If !lDisOk
			Exit
		EndIf
	Next nA
	
	TRB->(dbGoto(nRegTRB))
EndIf

If !lDisOK
	Aviso(STR0064,STR0087, {"Ok"})	//"Problema"###"Existe conflito de horario na grade, alteração da situação não poderá ser efetuada"
	lRet := .f.
Else
	cDescSituacao := Posicione("SX5",1,xFilial("SX5") + "F3" + cNovaSit,"X5_DESCRI")
	oDescSit:Refresh()
EndIf

Return(lRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ WebiAlu       ³ Autor ³Marcos Pichiliani ³ Data ³ 20/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Esta funcao monta um array com informacao sobre os cursos  ³±±
±±³          ³ que o aluno esta cursando                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ aData:= WebiAlu(cExp1,oExp2,lExp3,lExp4)                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aData = Array de Retorno dos dados. Diferente para WEB e   ³±±
±±³          ³ ERP                                                        ³±±
±±³          ³ cExp1 = Numero RA do aluno                                 ³±±
±±³          ³ oExp2 = Cor a ser colocada no array. Somente para o ERP    ³±±
±±³          ³ lExp3 = .F. indica chamada pelo ERP e .T. indica chamada   ³±±
±±³          ³ pela web                                                   ³±±
±±³          ³ lExp4 = Indica se deve retornar informacoes somente dos    ³±±
±±³          ³ cursos em que o aluno estiver ativo.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function WebiAlu(cNumRA,lWeb,cCurso,lAtivo)

Local aDatRet:= {}
Local cNomTurno:= ''
Local cSituac  := ''
Local cPeriodo := ''
Local cQuery   := ""
Local dData    := DATE()
Local cRA      := ""
Local cCur     := ""
Local oVerde   := LoadBitmap( GetResources(), "ENABLE" )
Local oAmarelo := LoadBitmap( GetResources(), "BR_AMARELO" )
Local  lUltimo := .F.
local dDataIni
local dDataFim
Local cRet 	   := ""

default lAtivo := .F.

cRa            := Padr(cNumRa ,TamSx3("JA2_NUMRA")[1])
cCur           := Padr(cCurso ,TamSx3("JBE_CODCUR")[1])

If lWeb
	
	lUltimo := .F.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Para a Web , pega o Nome do Aluno na  tabela JA2. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JA2->(dbSetOrder(1))   // JA2_FILIAL+JA2_NUMRA
	JA2->(dbSeek(xFilial("JA2")+cRa))
	
	If JA2->(Eof()) // Se não achou o aluno , retorna o array em Branco
		Return {}
	EndIf
	
	AADD(aDatRet,{JA2->JA2_NOME,cNumRA})
	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ponto de entrada para permitir o acesso no portal do aluno, alunos ³
	//³com o campo JBE_ATIVO diferente de  "1, 5, e A". Bops 00000138537. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If ExistBlock("AC060WAce")
		cRet := ExecBlock("AC060WAce",.F.,.F.,{ cRa } )
	Endif
	
	if empty(cRet)
		cRet := "' '"
	endif
	
	cQuery:= "SELECT "
	cQuery+= "  JBE.JBE_CODCUR, "
	cQuery+= "  JBE.JBE_ANOLET, "
	cQuery+= "  JBE.JBE_TIPO,   "
	cQuery+= "  JBE.JBE_ATIVO,  "
	cQuery+= "  JBE.JBE_SITUAC, "
	cQuery+= "  JBE.JBE_NUMRA,  "
	cQuery+= "  JBE.JBE_PERLET, "
	cQuery+= "  JBE.JBE_HABILI, "
	cQuery+= "  JBE.JBE_TURMA,  "
	cQuery+= "  JBE.JBE_PERIOD, "
	cQuery+= "  JAH.JAH_TURNO,  "
	cQuery+= "  JAH.JAH_UNIDAD, "
	cQuery+= "  JAH.JAH_DESC,   "
	cQuery+= "  JAH_CURSO,	    "
	cQuery+= "  JAH_VERSAO		"
	cQuery+= "FROM "
	cQuery+= " "+RETSQLNAME("JAH")+' JAH, '
	cQuery+= " "+RETSQLNAME("JBE")+' JBE '
	cQuery+= "WHERE "
	If !Empty(cCurso)
		cQuery+= "  JBE.JBE_CODCUR = '"+cCur+"' AND "
	EndIf
	cQuery+= "      JBE.JBE_ATIVO IN('1','5','A',"+cRet+") "   
	cQuery+= "  AND JBE.JBE_NUMRA = '"+cRa+"'  "
	cQuery+= "  AND JBE.JBE_CODCUR = JAH.JAH_CODIGO "
	cQuery+= "  AND JAH.JAH_FILIAL = '"+xFilial("JAH")+"'  "
	cQuery+= "  AND JBE.JBE_FILIAL = '"+xFilial("JBE")+"'  "
	cQuery+= "  AND JAH.D_E_L_E_T_ <> '*' "
	cQuery+= "  AND JBE.D_E_L_E_T_ <> '*' "
	
	CLOSE QUERY "WebiAlu"
	OPEN QUERY cQuery ALIAS "WebiAlu"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se é o ultimo periodo do curso³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	WebiAlu->(dbGotop())
	While ! WebiAlu->(Eof())
		dDataIni := cToD(" /  /  ")
		dDataFim := cToD(" /  /  ")
		JAR->(dbSetOrder(1))
		If JAR->(dbSeek(xFilial("JAR")+ WebiAlu->JBE_CODCUR))
			dDataIni:=JAR->JAR_DATA1
			While ! JAE->(Eof()) .and.  JAR->JAR_CODCUR+JAR->JAR_PERLET+JAR->JAR_HABILI == WebiAlu->JBE_CODCUR + WebiAlu->JBE_PERLET + WebiAlu->JBE_HABILI
				JAR->(dbSkip())
			EndDo
			JAR->(dbSkip(-1))
			dDataFim := JAR->JAR_DATA2
			lUltimo:= (dData >= JAR->JAR_DATA1 .and. dData <= JAR->JAR_DATA2)
		EndIf
		WebiAlu->(dbSkip())
	Enddo
	WebiAlu->(dbGotop())
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pega as informacoes do Turno Primeiro.                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(cCurso)
		While ! WebiAlu->(Eof())
			if lAtivo
	   			if ( WebiAlu->JBE_SITUAC != "2" .and. WebiAlu->JBE_PERLET == "01" ) .or. ! WebiAlu->JBE_ATIVO$"1/4/5/6/7/8/9/A/B"
					WebiAlu->(dbSkip())
					loop
				endif
			endif
			cNomTurno := Tabela("F5", WebiAlu->JAH_TURNO, .F.)
			If WebiAlu->JBE_SITUAC == "2" 				// Matriculado Curso
				If WebiAlu->JBE_ATIVO == "1" 			// Ativo no Curso ou Trancado
					If WebiAlu->JBE_TIPO == "1" 		// Série Normal
						cSituac:= STR0072  				//"Matriculado - Regular"
					ElseIf WebiAlu->JBE_TIPO == "2"		// Somente Dependência
						cSituac:= STR0073 				//"Maticulado - Dependência "
					ElseIf WebiAlu->JBE_TIPO == "3"		// Regular-Acao Judicial
						cSituac:= STR0093				//"Matriculado - Regular por Ação Judicial"
					ElseIf WebiAlu->JBE_TIPO == "4"		// Regular-Acao Jud. Fin.
						cSituac:= STR0095				//"Matriculado - Regular por Ação Judicial Fin."
					ElseIf WebiAlu->JBE_TIPO == "5"		// Somente DP Acao Jud.
						cSituac:= STR0096				//"Matriculado - Dependência por Ação Judicial Fin."
					ElseIf WebiAlu->JBE_TIPO == "6"		// Regular-Acao Jud. DP Fin.
						cSituac:= STR0097				//"Matriculado - Regular por Ação Judicial Dep. e Fin."
					ElseIf WebiAlu->JBE_TIPO == "7"		// Liminar Cassada
						cSituac:= STR0099				// Liminar Cassada
					EndIf
				ElseIf WebiAlu->JBE_ATIVO   == "2" 	// Nao Ativo no Curso
					cSituac:= STR0074 				//"Inativo "
				ElseIf WebiAlu->JBE_ATIVO   == "3" 	// Transferido do Curso
					cSituac:= STR0075 				//"Transferido "
				ElseIf WebiAlu->JBE_ATIVO   == "4" 	// Trancado no Curso
					cSituac:= STR0076 				//"Trancado "
				ElseIf WebiAlu->JBE_ATIVO   == "5" 	// Formado no Curso
					cSituac:= STR0077 				//"Formado "
				ElseIf WebiAlu->JBE_ATIVO   == "6" 	// Cancelado
					cSituac:= STR0090 				//"Cancelado"
				ElseIf WebiAlu->JBE_ATIVO   == "7" 	// Desistencia
					cSituac:= STR0091 				//"Desistência"
				ElseIf WebiAlu->JBE_ATIVO   == "8" 	// Obito
					cSituac:= STR0092 				//"Óbito   "
				ElseIf WebiAlu->JBE_ATIVO	== "9"	// Debitos Financeiros
					cSituac:= STR0098				// Debitos Financeiros
				ElseIf WebiAlu->JBE_ATIVO	== "A"	// Integralizado
					cSituac:= STR0100				// Integralizado
				ElseIf WebiAlu->JBE_ATIVO   == "B" 	// Transferido da Instituicao
					cSituac:= STR0075 				//"Transferido "
				EndIf
			Else                           			//    Pre-Matricula Curso
				cSituac:= STR0078 					//"Pré-Matricula "
			EndIf
			cPeriodo:=STR(Val(WebiAlu->JBE_PERIOD),1,0)
			If !Empty(cCurso)
				cSerie:=Posicione("JAR",1,xFilial("JAR")+WebiAlu->JBE_CODCUR+WebiAlu->JBE_PERLET+WebiAlu->JBE_HABILI,"JAR_DPERLE")
				cSerie:=Alltrim(cSerie)
			Else
				cSerie:=""
			EndIf
			Aadd(aDatRet, {	WebiAlu->JBE_CODCUR													,;	// Codigo do Curso
							WebiAlu->JAH_DESC													,; 	// Descricao do Curso
							WebiAlu->JBE_TURMA													,;	// Turma
							cNomTurno															,;	// Descricao do Turno
							WebiAlu->JBE_PERLET													,; 	// Codigo do Periodo Letivo ( Serie )
							WebiAlu->JAH_UNIDADE												,;  // Unidade
							cSituac																,; 	// SITUACAO
							Posicione("JA3",1,xFilial("JA3")+WebiAlu->JAH_UNIDAD,"JA3_DESLOC")	,; 	// Descricao da Unidade
							WebiAlu->JBE_ANOLET+cPeriodo										,;	// Ano + Periodo do Ano
							cSerie																,;	// Periodo Letivo
							lUltimo																,;	// Ultimo Periodo
							""																	,;
							""																	,;
							""																	,;
							WebiAlu->JAH_CURSO													,; 	// Curso Padrao
							WebiAlu->JAH_VERSAO													,; 	// Versao Curso Padrao
							WebiAlu->JBE_ATIVO													,;	// Status do Curso
							WebiAlu->JBE_HABILI													,; 	// Código da Habilitação
							Posicione("JDK",1,xFilial("JDK")+WebiAlu->JBE_HABILI,"JDK_DESC") 	})	// Descricao da Habilitacao
			WebiAlu->(dbSkip())
		Enddo
	Else
		while !WebiAlu->(eof())
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Ignora os cursos nao ativos de acordo com o parametro lAtivo              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if lAtivo
				if ( WebiAlu->JBE_SITUAC != "2" .and. WebiAlu->JBE_PERLET == "01" ) .or. ! WebiAlu->JBE_ATIVO$"1/4/5/A"
					WebiAlu->(dbSkip())
					loop
				endif
			endif
			
			Aadd(aDatRet, {	WebiAlu->JBE_CODCUR,;	// Codigo do Curso
							Posicione("JAH",1,xFilial("JAH") + WebiAlu->JBE_CODCUR,"JAH_DESC")	,; 	// Descricao do Curso
							""																	,;	// Turma
							""																	,;	// Descricao do Turno
							""																	,; 	// Codigo do Periodo Letivo ( Serie )
							""																	,; 	// Unidade
							""																	,; 	// SITUACAO
							""																	,; 	// Descricao da Unidade
							""																	,;	// Ano + Periodo do Ano
							""																	,;	// Periodo Letivo
							""																	,;	// Ultimo Periodo
							""																	,;
							""																	,;
							""																	,;
							""																	})    // Código da habilitação
			WebiAlu->(dbSkip())
		EndDo
	EndiF
Else //NOT LWEB
	
	JBE->(dbSetOrder(1)) // Ordem: RA + Curso + Periodo Letivo + Turma
	JBE->(dbSeek(xFilial("JBE") + padr(cNumRA,15)))
	
	While JBE->JBE_FILIAL == xFilial("JBE") .And. JBE->JBE_NUMRA  == padr(cNumRA,15) .And. ! JBE->(Eof())
		
		JBK->(dbSetOrder(1)) // Ordem: Curso + Periodo Letivo + Turma
		JBK->(dbSeek(xFilial("JBK") + JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+JBE->JBE_TURMA))
		
		If 	( JBE->JBE_ATIVO=="1" .and. JBE->JBE_SITUAC=="2" .and. JBK->JBK_ATIVO=="1" ) .or.;
			( JBE->JBE_ATIVO=="2" .and. JBE->JBE_SITUAC=="1" .and. JBK->JBK_ATIVO=="1" ) .or. ;
			( JBE->JBE_ATIVO == "A" )
			
			JAR->(dbSetOrder(1))
			JAR->(dbSeek(xFilial("JAR") + JBE->JBE_CODCUR + JBE->JBE_PERLET+JBE->JBE_HABILI))
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza o array com os dados do curso.                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Aadd(aDatRet, {	If(JBE->JBE_SITUAC=="2",oVerde,oAmarelo)						,;	// Status do curso para o aluno							        JBE->JBE_CODCUR													,;	// Codigo do Curso
							JBE->JBE_CODCUR													,;	// Codigo do Curso
							Posicione("JAH",1,xFilial("JAH") + JBE->JBE_CODCUR,"JAH_DESC")	,;	// Descricao do Curso
							JBE->JBE_PERLET													,;	// Codigo do Periodo Letivo
							Posicione("JAH",1,xFilial("JAH") + JBE->JBE_CODCUR,"JAH_TURNO")	,;  // Codigo do Turno
							Tabela("F5", JAH->JAH_TURNO, .F.)								,;	// Descricao do Turno
							JBE->JBE_TURMA													,;	// Turma
							JAR->JAR_ALTGRA													,;	// Altera Grade (Sim ou Nao)
							Posicione("JBM",2,xFilial("JBM")+PadR(JBE->JBE_NUMRA, TamSX3("JBM_CODIDE")[1])+"2"+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI, "JBM_CODIDE"),;	// Indica se o curso tem reserva
							JAH->JAH_UNIDAD													,;	// Codigo da Unidade
							Posicione("JA3",1,xFilial("JA3")+JAH->JAH_UNIDAD,"JA3_DESLOC"),;	// Descricao da Unidade
							JAH->JAH_VALOR													,;  // Indica se o curso e pago ou nao
							Iif(Posicione("JB5",1,xFilial("JB5")+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+"01", "JB5_MATPAG") == "1" .And. JAH->JAH_VALOR == "1", "PRE", "MAT"),;  // Indica se a Matricula esta vinculada ao pagamento ou nao. Se sim, gera Pre-Matricula
							JBE->JBE_ANOLET                                                  ,;  // Ano Letivo
							JBE->JBE_TIPO,;														// 1=Série Normal;2=Somente Dependencia;3=Regular-Acao Judicial;4=Regular-Acao Jud. Fin.;5=Somente DP Acao Jud Fin;6=Regular-Acao Jud. DP e Fin.
							JBE->JBE_HABILI,;
							Posicione("JDK",1,xFilial("JDK") + JBE->JBE_HABILI,"JDK_DESC") })
		EndIf
		JBE->(dbSkip())
		
	EndDo
EndIf

Return aDatRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060VRINS()  ³ Autor ³ Marco Aurelio    ³ Data ³ 04/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida entrada do codigo da instituicao                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC060VRINS(cCodIns)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCodIns = Codigo da Instituicao                            ³±±
±±³          ³ cNomIns = Nome da Instituicao                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function AC060VRINS(cCodIns,cNomIns)

Local lRet := .T.
Local aAreaAnt := GetArea()
Local aAreaJCL := JCL->(GetArea())

If !Empty(cCodIns)
	JCL->(dbSetOrder(1))
	If JCL->(DbSeek(xFilial("JCL")+cCodIns))
		cNomIns := JCL->JCL_NOME
	Else
		Help(" ", 1, "REGNOIS")
		lRet := .F.
	EndIf
EndIf

JCL->(RestArea(aAreaJCL))
RestArea(aAreaAnt)

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060APCURS   ³ Autor ³ Marco Aurelio    ³ Data ³ 07/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Mostra todas as Disciplinas referentes a cada Periodo      ³±±
±±³          ³ Letivo do Curso permitindo dispensa futura destas como     ³±±
±±³          ³ Aproveitamento de Curso.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC060APCURS(ExpC1,ExpC2)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Marca da MsSelect.                                 ³±±
±±³          ³ ExpC2 : Complemento de Titulo.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function AC060APCURS(cMarca,cCompl)

Local aSize       := MsAdvSize( .T. )
Local aObjects    := {}
Local aInfo       := {}
Local aListPerLet := {}
Local nOpca       := 0
Local aAreaAnt    := GetArea()
Local oDlgApCur
Local oListApCur
Local oMarkDis

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define os campos que serao mostrados na MsSelect ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCpoBrw := {	{ "TR3_OK"    ,, " "               , " "    },;
{ "TR3_DISCIP",, STR0079          , "@!"   },; //"Código"
{ "TR3_DDISCI",, STR0046       , "@!"   }} //"Descrição"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera array com periodos letivos referentes ao curso - aListPer  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

TR3->(dbSetOrder(1))
JAS->(dbSetOrder(1))		// Curso + Periodo Letivo
JAR->(dbSetOrder(1))
JAR->(dbSeek(xFilial("JAR") + cCurso )) 

If lMatricula
	Aviso(STR0236,STR0190,{"OK"})
	Return .F.
EndIf
While JAR->JAR_FILIAL+JAR->JAR_CODCUR == xFilial("JAR") + cCurso .and. ! JAR->(Eof())
	
	Aadd(aListPerLet,{JAR->JAR_PERLET,JAR->JAR_DPERLET,JAR->JAR_HABILI,Posicione("JDK",1,xFilial("JDK") + JAR->JAR_HABILI,"JDK_DESC") })
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera TRB com as disciplinas do periodo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JAS->(dbSeek(xFilial("JAS")+cCurso+JAR->JAR_PERLET+JAR->JAR_HABILI))
	
	While JAS->JAS_FILIAL+JAS->JAS_CODCUR+JAS->JAS_PERLET+JAS->JAS_HABILI == xFilial("JAR")+cCurso+JAR->JAR_PERLET+JAR->JAR_HABILI .and. ! JAS->(Eof())
		
		if ! TR3->( dbSeek( JAS->( JAS_PERLET + JAS_HABILI + JAS_CODDIS ) ) )
			
			RecLock("TR3",.T.)
			JCO->(dbSetOrder(1))		// RA + Curso + Perido Letivo + Disciplina
			TR3->TR3_OK      := If( JCO->(dbSeek(xFilial("JCO")+M->JA2_NUMRA+cCurso+JAR->JAR_PERLET+JAR->JAR_HABILI+JAS->JAS_CODDIS)),cMarca," ")
			TR3->TR3_PERLET  := JAS->JAS_PERLET
			TR3->TR3_HABILI  := JAS->JAS_HABILI
			TR3->TR3_DISCIP  := JAS->JAS_CODDIS
			TR3->TR3_DDISCI  := Posicione("JAE",1,xFilial("JAE")+JAS->JAS_CODDIS,"JAE_DESC")
			TR3->TR3_MEDFIM  := JCO->JCO_MEDFIM
			TR3->TR3_MEDCON  := JCO->JCO_MEDCON
			TR3->TR3_DESMCO  := JCO->JCO_DESMCO
			TR3->TR3_CODINS  := JCO->JCO_CODINS
			TR3->TR3_ANOINS  := JCO->JCO_ANOINS
			if JCO->( FieldPos( "JCO_TIPCUR" ) ) > 0
				TR3->TR3_TIPCUR  := JCO->JCO_TIPCUR
				TR3->TR3_DTIPCU  := Tabela("FC", JCO->JCO_TIPCUR, .F.)
			endif
			if JCO->( FieldPos( "JCO_MEMO1" ) ) > 0
				TR3->TR3_MEMO1   := JCO->JCO_MEMO1								
			endif
			TR3->TR3_NOMINS  := Posicione("JCL",1,xFilial("JCL")+TR3->TR3_CODINS,"JCL_NOME")
			TR3->(MsUnLock())
			
		endif
		
		JAS->(dbSkip())
		
	Enddo
	
	JAR->(dbSkip())
	
Enddo

Aadd(aObjects, { 100, 60,.T.,.T.,.T. } )
Aadd(aObjects, { 100,100,.T.,.T.,.F. } )

aInfo    := { aSize[1],aSize[2],aSize[3],aSize[4], 3, 3 }
aPosObj  := MsObjSize( aInfo, aObjects,.T. )
aPosGetD := { 5, 5, aPosObj[ 2, 4 ] - 18, aPosObj[ 2, 3 ] - 8 }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dialog principal de Aproveitamento de Curso ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlgApCur TITLE STR0047+cCompl FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL  //"Aproveitamento de Estudo"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Codigo e Descricao do Curso.                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 017,003 SAY STR0053 SIZE  50,07 OF oDlgApCur PIXEL  		//"Curso"
@ 015,022 MSGET cCurso           SIZE  40,10 OF oDlgApCur PIXEL WHEN .F.
@ 015,073 MSGET aDadosCurso[1]   SIZE 320,10 OF oDlgApCur PIXEL WHEN .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a ListBox com todos os periodos do curso ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 30,aPosObj[1,2] LISTBOX oListApCur VAR cApCurso Fields HEADER STR0059,STR0046,STR0105,STR0106 SIZE aPosObj[1,3],58 ON CHANGE 	AC060DISPR(aListPerLet[oListApCur:nAt,1],@oMarkDis,aListPerLet[oListApCur:nAt,3]) NOSCROLL OF oDlgApCur PIXEL //"Período Letivo"###"Descrição"###"Habilitação"###"Descrição"

oListApCur:SetArray(aListPerLet)
oListApCur:bLine := { || { 	aListPerLet[oListApCur:nAt,1],;	// Periodo Letivo
aListPerLet[oListApCur:nAt,2],;	// Descricao
aListPerLet[oListApCur:nAt,3],;  // Habilitacao
aListPerLet[oListApCur:nAt,4]}}	// Descricao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MarkBrowse com a grade curricular do curso na Segunda-feira.             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oMarkDis := MsSelect():New("TR3","TR3_OK",,aCpoBrw,,cMarca,{ aPosObj[2,1], aPosObj[2,2], aPosObj[2,3], aPosObj[2,4] })

oMarkDis:oBrowse:Refresh()
oMarkDis:bAval               := { || AC060MRDIS(cMarca,@oMarkDis,aListPerLet[oListApCur:nAt,1],aListPerLet[oListApCur:nAt,3]) }
oMarkDis:oBrowse:lhasMark    := .T.
oMarkDis:oBrowse:lCanAllmark := .F.

ACTIVATE MSDIALOG oDlgApCur ON INIT AC060AEBar( oDlgApCur )

RestArea(aAreaAnt)

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060MRDIS     ³ Autor ³ Marco Aurelio   ³ Data ³ 07/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua a marca no Arquivo de Trabalho do MsSelect do       ³±±
±±³          ³ Aproveitamento de Estudo                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC060MRDIS(ExpC1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Marca da MsSelect                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC060MRDIS(cMarca,oMarkDis,cPeriodo,cHabiliApr)

Local aAreaAnt := GetArea()
Local aAreaTRB := TRB->(GetArea())
Local aAreaJBL := JBL->(GetArea())
Local aAreaJAR := JAR->(GetArea())
Local lAtuDispensa := .T.
Local aDiscDiaSem  := {}
Local nA           := 0
Local cDiaSemana   := ""
Local dDataI1, dDataF1, dDataI2, dDataF2
Local cHoraI1, cHoraF1, cHoraI2, cHoraF2
Local cCurso1, cCurso2, cDiscip1, cDiscip2
Local cPerLet1, cPerLet2, cHabili1, cHabili2, cTurma1, cTurma2

If lVisual
	Return NIL
EndIF

If !Empty(TR3->TR3_OK)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existe conflito de horario ao cancelar a dispensa.        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	TRB->(dbSetOrder(3))
	TRB->(dbSeek(cCurso + cPerLet + cHabilitacao + cTurma + TR3->TR3_DISCIP))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ`¿
	//³Caso possua subturma, nao faz a verificacao e nao marca nenhuma aula automaticamente³
	//³pois o usuario podera selecionar de qual subturma o aluno assistira aulas           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ`Ù
	if !lSubTurma .or. Empty(TRB->TRB_SUBTUR)
		
		JBL->(dbSetOrder(1))
		JBL->(dbSeek(xFilial("JBL") + cCurso + cPerLet + cHabilitacao + cTurma + TR3->TR3_DISCIP))
		
		JAR->(dbSetOrder(1))
		JAR->(dbSeek(xFilial("JAR") + cCurso + cPerLet + cHabilitacao))
		
		cCurso1  := cCurso
		cDiscip1 := TR3->TR3_DISCIP
		dDataI1  := If(Empty(JBL->JBL_DATA1),JAR->JAR_DATA1,JBL->JBL_DATA1)
		dDataF1  := If(Empty(JBL->JBL_DATA2),JAR->JAR_DATA2,JBL->JBL_DATA2)
		
		While TRB->TRB_CODCUR  == cCurso .And. TRB->TRB_PERLET == cPerLet .And. TRB->TRB_HABILI == cHabilitacao .And. TRB->TRB_TURMA  == cTurma .And. TRB->TRB_DISCIP == TR3->TR3_DISCIP .And. ! TRB->(Eof())
			Aadd(aDiscDiaSem, { TRB->(Recno()), TRB->TRB_DIASEM, TRB->TRB_HORA1, TRB->TRB_HORA2, TRB->TRB_DISCIP, TRB->TRB_CODCUR, TRB->TRB_PERLET, TRB->TRB_HABILI, TRB->TRB_TURMA, TRB->TRB_OUTCUR, TRB->TRB_OUTPER, TRB->TRB_OUTHAB, TRB->TRB_OUTTUR, .F., if( lSubTurma, TRB->TRB_SUBTUR, Space(4) ) })
			//Aadd(aDiscDiaSem, { TRB->TRB_DISCIP, TRB->TRB_DIASEM, TRB->TRB_HORA1, TRB->TRB_HORA2 })
			TRB->(dbSkip())
		EndDo
		
		For nA := 1 To Len(aDiscDiaSem)
			cDiaSemana  := aDiscDiaSem[nA][2]
			cHoraI1     := aDiscDiaSem[nA][3]
			cHoraF1     := aDiscDiaSem[nA][4]
	
			cCurso1		:= if(Empty(aDiscDiaSem[nA,10]),aDiscDiaSem[nA,6],aDiscDiaSem[nA,10])
			cPerLet1	:= if(Empty(aDiscDiaSem[nA,11]),aDiscDiaSem[nA,7],aDiscDiaSem[nA,11])
			cHabili1	:= if(Empty(aDiscDiaSem[nA,12]),aDiscDiaSem[nA,8],aDiscDiaSem[nA,12])
			cTurma1		:= if(Empty(aDiscDiaSem[nA,13]),aDiscDiaSem[nA,9],aDiscDiaSem[nA,13])
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Consiste a disciplina contra a grade atual do aluno.                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TRB->(dbSetOrder(1))
			TRB->(dbSeek(cCurso + cPerLet + cHabilitacao + cTurma + cDiaSemana))
			
			While TRB->TRB_CODCUR  == cCurso .And. TRB->TRB_PERLET == cPerLet .And. TRB->TRB_HABILI == cHabilitacao .And. TRB->TRB_TURMA  == cTurma .And. TRB->TRB_DIASEM == cDiaSemana .And. ! TRB->(Eof()) .and. lAtuDispensa
				
				If TRB->TRB_OK == cMarca .and. ! TRB->TRB_SITUAC $ "789A"
					
					cHoraI2 := TRB->TRB_HORA1
					cHoraF2 := TRB->TRB_HORA2
					
					If Empty(TRB->TRB_OUTCUR)
						JBL->(dbSetOrder(1)) // JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_TURMA+JBL_CODDIS+JBL_MATPRF
						JBL->(dbSeek(xFilial("JBL")+TRB->TRB_CODCUR+TRB->TRB_PERLET+TRB->TRB_HABILI+TRB->TRB_TURMA+TRB->TRB_DISCIP))
						
						JAR->(dbSetOrder(1)) // JAR_FILIAL+JAR_CODCUR+JAR_PERLET
						JAR->(dbSeek(xFilial("JAR")+TRB->TRB_CODCUR+TRB->TRB_PERLET+TRB->TRB_HABILI))
						cCurso2		:= TRB->TRB_CODCUR
						cPerLet2	:= TRB->TRB_PERLET
						cHabili2	:= TRB->TRB_HABILI
						cTurma2		:= TRB->TRB_TURMA
					Else
						JBL->(dbSetOrder(1)) // JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_TURMA+JBL_CODDIS+JBL_MATPRF
						JBL->(dbSeek(xFilial("JBL")+TRB->TRB_OUTCUR+TRB->TRB_OUTPER+TRB->TRB_OUTHAB+TRB->TRB_OUTTUR+TRB->TRB_DISCIP))
						
						JAR->(dbSetOrder(1)) // JAR_FILIAL+JAR_CODCUR+JAR_PERLET
						JAR->(dbSeek(xFilial("JAR")+TRB->TRB_OUTCUR+TRB->TRB_OUTPER+TRB->TRB_OUTHAB))
						cCurso2		:= TRB->TRB_OUTCUR
						cPerLet2	:= TRB->TRB_OUTPER
						cHabili2	:= TRB->TRB_OUTHAB
						cTurma2		:= TRB->TRB_OUTTUR
					EndIF
					cDiscip2 := TRB->TRB_DISCIP
					
					dDataI2 := If(Empty(JBL->JBL_DATA1),JAR->JAR_DATA1,JBL->JBL_DATA1)
					dDataF2 := If(Empty(JBL->JBL_DATA2),JAR->JAR_DATA2,JBL->JBL_DATA2)
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Verifica se existe conflito de horário e se um dos cursos ou uma das disciplinas comparadas nao é presencial³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If ACConflit( cHoraI1, cHoraF1, cHoraI2, cHoraF2, cDiaSemana, JBL->JBL_DIASEM, dDataI1, dDataF1, dDataI2, dDataF2 ) .and.;
						!AC060NPres( cCurso1, cCurso2, aDiscDiaSem[nA,5], TRB->TRB_DISCIP, , cPerLet1, cPerLet2, cHabili1, cHabili2, cTurma1, cTurma2, aDiscDiaSem[nA,2], TRB->TRB_DIASEM, aDiscDiaSem[nA,3], TRB->TRB_HORA1, aDiscDiaSem[nA,4], TRB->TRB_HORA2 ) .and.;
						!AC060DtEsp( cDiscip1, cDiscip2, TRB->TRB_DIASEM, , , , , TRB->TRB_ITEM )
						lAtuDispensa := .F.
						//					MsgAlert(STR0089)  // "A dispensa não pode ser desfeita, pois existe um conflito de horário com a grade curricular atual."
					EndIf
				EndIf
				TRB->(dbSkip())
			EndDo
			
			If ! lAtuDispensa
				Exit
			EndIf
		Next nA
	endif
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza os arquivos TR3 e TRB com dados das disciplinas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRB->(RestArea(aAreaTRB))

AC060DISPE( cMarca, .T., cPeriodo, @oMarkDis, cHabiliApr ,!lAtuDispensa )

JAR->(RestArea(aAreaJAR))
JBL->(RestArea(aAreaJBL))

RestArea(aAreaAnt)

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060DISPR     ³ Autor ³ Marco Aurelio   ³ Data ³ 07/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Posiciona arquivo de trabalho conforme periodo selecionado ³±±
±±³          ³ pelo usuario na ListBox.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC060DISPR(ExpN1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Posicao atual na listbox, selecionada pelo usuario.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function AC060DISPR(cPeriodo,oMarkDis,cHabiliApr)

TR3->(dbSetOrder(1))
TR3->(dbGoTop())

oMarkDis:oBrowse:SetFilter("TR3_PERLET + TR3_HABILI", cPeriodo + cHabiliApr, cPeriodo + cHabiliApr)
oMarkDis:oBrowse:Default()
oMarkDis:oBrowse:Refresh()

Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060VLJB5     ³ Autor ³ Marcos Cesar    ³ Data ³ 03/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o curso pode ser selecionado.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC060VLJB5()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function AC060VLJB5(nOpc)

Local aAreaAnt   := GetArea()
Local aAreaJAH   := JAH->(GetArea())
Local aAreaJB5   := JB5->(GetArea())
Local aAreaJBE   := JBE->(GetArea())
Local cCursoMat  := ""
Local cPerLetMat := ""
Local cHabiliMat := ""
Local cTurmaMat  := ""
Local lRet       := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Clona o array aListCur (filtro por curso padrão) adicionando as mesmas informações no array aCursos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !Len(aCursos) > 0
	aCursos := aClone(aListCur)
endif

cCursoMat  := Padr(aCursos[nPosCurso][2],TamSx3("JB5_CODCUR")[1])
cPerLetMat := Padr(aCursos[nPosCurso][4],TamSx3("JB5_PERLET")[1])
cHabiliMat := Padr(aCursos[nPosCurso][17],TamSx3("JB5_HABILI")[1])
cTurmaMat  := aCursos[nPosCurso][7]


JAH->(dbSetOrder(1))
JAH->(DbSeek(xFilial("JAH") + cCursoMat))

If JAH->JAH_VALOR == "1" .and. (!lTPParc .or. JAH->JAH_TPPARC == "1" )
	
	if ExistBlock("AC480Fin")
		lRet := ExecBlock("AC480Fin",.F.,.F.,{ M->JA2_NUMRA, cCursoMat, cPerLetMat, cHabiliMat, cTurmaMat, nil })
	else
		JB5->(dbSetOrder(1))
		JB5->(DbSeek(xFilial("JB5") + cCursoMat + cPerLetMat + cHabiliMat + "01"))
		
		If ( nOpc != 2 ) .AND. ( Empty(JB5->JB5_VALOR) .Or. Empty(JB5->JB5_CODFIN) .Or. Empty(JB5->JB5_MATPAG ))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifique se o Valor e o Calendario Financeiro estao informados no Curso  ³
			//³ Vigente x Financeiro. Caso a opção seja VISUALIZAR, não executa a verifi- ³
			//³ cação                                                                     |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Help(" ", 1, "ACAA060_28")
			
			lRet := .F.
		EndIf
	EndIf
EndIf

IF lRet .and. lMatricula
	// verifica se aluno ja possui registro na JBE deste curso, periodo e habilitacao
	JBE->( DBSetORder(1) ) //JBE_FILIAL, JBE_NUMRA, JBE_CODCUR, JBE_PERLET, JBE_HABILI, JBE_TURMA, JBE_SEQ, R_E_C_N_O_, D_E_L_E_T_
    If JBE->( DbSeek(xFilial("JBE") +  M->JA2_NUMRA + cCursoMat + cPerLetMat + cHabiliMat ) )
    	if JBE->JBE_ATIVO $ "6|B" //6=Cancelado; B=Evadido
	    	//"Atencäo"###"Aluno já possui uma matricula no curso "###" com status "###"."
	    	//"Esta ação fará com que o aluno fique 'ATIVO' no curso e as disciplinas sejam atualizadas para 'CURSANDO'."
			//"Deseja continuar?"
			if MsgYesNo(STR0232 + cCursoMat + STR0233 + AcaX3Combo("JBE_ATIVO",JBE->JBE_ATIVO)+"."+Chr(13)+Chr(10)+STR0234+Chr(13)+Chr(10)+STR0235)
				lMatrRetorno := .T. //Indica que o aluno sera matriculado novamente no curso como um retorno para o mesmo curso
			else
				lRet := .F.
				lMatrRetorno := .F.
			endif
    	else
	    	//"Atencäo"###"Aluno já possui uma matricula no curso "###" com status "###"."
			Aviso(STR0118, STR0232 + cCursoMat + STR0233 + AcaX3Combo("JBE_ATIVO",JBE->JBE_ATIVO),{"Ok"} )
			lRet := .F.
		endif
	EndIf
EndIf         

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ponto de Entrada para bloquear a possibilidade de matricular um aluno	  | 
		//³ em mais de um curso no mesmo ano e período do ano (semestre) que o aluno  |
		//³ estiver ativo/matriculado, mesmo quando os cursos vigentes forem 		  |
		//³ diferentes. 			  												  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

IF ExistBlock("AC060Ver")
	lRet := ExecBlock( "AC060Ver", .F., .F., { aCursos } )
EndIf

JBE->(RestArea(aAreaJBE))
JAH->(RestArea(aAreaJAH))
JB5->(RestArea(aAreaJB5))
RestArea(aAreaAnt)

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060GRCUR     ³ Autor ³ Marco Aurelio        ³ Data ³ 17/02/02³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera arrays referentes aos cursos disponiveis                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC060GRCUR()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC060GRCUR(cNumRa,lTmpMatric,nOpc,cTipCur,lFiltro, cPerlet, cTurma, cGrupo, cUnidade, cTurno, cCurPad, cAnoLet, cPerAno, lVincTur, cNaoCic )
Local oVermelho		:= LoadBitmap( GetResources(), "DISABLE" )
Local oAmarelo		:= LoadBitmap( GetResources(), "BR_AMARELO" )
Local oVerde		:= LoadBitmap( GetResources(), "ENABLE" )
Local nCont			:= 0
Local cChave		:= ""
Local cCodCur		:= ""
Local lMSSQL		:= "MSSQL"$Upper(TCGetDB())							//Variaveis para tratamento de Banco de dados
Local lMySQL		:= "MYSQL"$Upper(TCGetDB())							//Variaveis para tratamento de Banco de dados
Local cParVisib		:= GetNewPar( "MV_ACVISIB", "222222" )  			//Parametro que controla a regra da visibilidade
Local cFilVisib		:= ""
Local lAddCurso		:= .F.
Local cCurAnt  		:= ""
Local cPerAnt	 	:= ""
Local cHabAnt  		:= ""
Local lFimCurso     := .F.
Local lTPParc		:= JAH->( FieldPos("JAH_TPPARC") ) > 0
Local lSequence	    := JBE->( FieldPos("JBE_SEQ") ) > 0 .and. JC7->( FieldPos("JC7_SEQ") ) > 0
Local lNaoCic		:= JAH->( FieldPos("JAH_MANCIC")) > 0       

Default cTipCur		:= ""
Default lFiltro		:= .F.                                           
Default cGrupo		:= ""   
Default cTurma      := ""
Default cUnidade	:= ""
Default cTurno		:= ""
Default cCurPad		:= ""
Default cAnoLet		:= ""
Default cPerAno		:= ""
Default lVincTur    := .F.     
Default cNaoCic		:= ""
                    
CursorWait()
aCursos := {}         

// Tratamento do parametro cTipCur = ZZZ para não zerar a matriz aCursos, que causaria erro.
If Empty( cTipCur )
	aCursos := {}
ElseIf cTipCur == "ZZZ"
	cTipCur := ""
EndIf

cQuery := "SELECT DISTINCT "
cQuery += "JAH.JAH_CODIGO CODCUR   , "
cQuery += "JAH.JAH_DESC   DESCCUR  , "
cQuery += "JAH.JAH_GRUPO  GRUPO    , "                         
cQuery += "JAH.JAH_CURSO  CURPAD   , "

if lTPParc
	cQuery += " JAH.JAH_TPPARC TPPARC, "
endif

if lACMSTUR
	cQuery += "JAR.JAR_PERLET PERLET   , "
	cQuery += "JAR.JAR_HABILI HABILI   , "
else
	cQuery += "JBK.JBK_PERLET PERLET   , "
	cQuery += "JBK.JBK_HABILI HABILI   , "
endif

cQuery += "JAH.JAH_TURNO  TURNO    , "
cQuery += "JBK.JBK_TURMA  TURMA    , "
cQuery += "JBK.JBK_ATIVO  ATIVO    , "
cQuery += "JAR.JAR_ALTGRA ALTGRA   , "
cQuery += "JAH.JAH_UNIDAD UNIDAD   , "
cQuery += "JA3.JA3_DESLOC DESLOC   , "
cQuery += "JAH.JAH_VALOR  VALOR    , "
cQuery += "JB5.JB5_MATPAG MATPAG   , "
cQuery += "JBE.JBE_ANOLET JBE_ANOLET   , "
cQuery += "JBE.JBE_PERIOD JBE_PERIOD   , "
cQuery += "JAR.JAR_ANOLET ANOLET   , "
cQuery += "JAR.JAR_PERIOD PERIOD   , "
cQuery += "JAR.JAR_DATA2  DATA2    , "

if !Empty(cNumra)
	cQuery += "JBM.JBM_CODIDE RESERVA  , "
	cQuery += "JBE.JBE_SITUAC SITUAC   , "
	cQuery += "JBE.JBE_TIPO   JBETIPO  , "
	cQuery += "JBE.JBE_ATIVO  JBEATIVO , "
	cQuery += "JBE.JBE_DTMATR JBEDTMATR, "
	cQuery += "JBE.R_E_C_N_O_ JBEREC   , "
	
	if lSequence
		cQuery += "JBE_SEQ SEQ , "	
	else
		cQuery += "'001' SEQ   , "	
	endif
else
	cQuery += "' ' RESERVA  , "
	cQuery += "'2' SITUAC   , "
	cQuery += "' ' JBETIPO  , "
	cQuery += "'1' JBEATIVO , "
	cQuery += "' ' JBEDTMATR, "
	cQuery += " 0  JBEREC   , "	
	cQuery += "'001' SEQ   , "	
endif

cQuery += "JBO.JBO_LIVRE  VAGAS    , "
cQuery += "JAH.JAH_TIPO   TIPOCUR  , "

#IFDEF SPANISH
	cQuery += "SX5.X5_DESCSPA DESCTUR "
#ELSE
	#IFDEF ENGLISH
		cQuery += "SX5.X5_DESCENG DESCTUR "
	#ELSE
		cQuery += "SX5.X5_DESCRI DESCTUR "
	#ENDIF
#ENDIF

cQuery += " FROM "

if lACMSTUR .and. lTmpMatric
	cQuery += RetSqlName("JAR") + " JAR LEFT JOIN "+ RetSqlName("JBO") + " JBO ON "
	cQuery += "     JBO_FILIAL = '"+xFilial("JBO")+"' "
	cQuery += " AND JBO_CODCUR = JAR_CODCUR "
	cQuery += " AND JBO_PERLET = JAR_PERLET "
	cQuery += " AND JBO_HABILI = JAR_HABILI "
	if !Empty(cTurma)
		cQuery += " AND JBO_TURMA = '" + cTurma + "' "
	endif                                              

	cQuery += " AND JBO.D_E_L_E_T_ = ' ' "
	if !lACMSVAG
		cQuery += " AND JBO.JBO_LIVRE > 0 "
	endif
	cQuery += " LEFT JOIN "+ RetSqlName("JBE")+" JBE ON "
	cQuery += "     JBE_FILIAL = '"+xFilial("JBE")+"'
	cQuery += " AND JBE_CODCUR = JBO_CODCUR "
	cQuery += " AND JBE_PERLET = JBO_PERLET "
	cQuery += " AND JBE_HABILI = JBO_HABILI "
	cQuery += " AND JBE_TURMA  = JBO_TURMA  "
	if !Empty(cNumra)
		cQuery += " AND JBE.JBE_NUMRA = '"+cNumRA+"'"	
	endif
	cQuery += " AND JBE.D_E_L_E_T_ = ' '
	cQuery += " LEFT JOIN "+ RetSqlName("JBK")+" JBK ON "
	cQuery += "     JBK_CODCUR = JBO_CODCUR "
	cQuery += " AND JBK_PERLET = JBO_PERLET "
	cQuery += " AND JBK_HABILI = JBO_HABILI "
	cQuery += " AND JBK_TURMA  = JBO_TURMA  "
	cQuery += " AND JBK_ATIVO = '1'"        "
	cQuery += " AND JBK.D_E_L_E_T_ = ' '	"
                                       
elseif lTmpMatric
	cQuery += " " + RetSqlName("JBK") + " JBK"
	cQuery += " LEFT JOIN " + RetSQLName("JBE") + " JBE ON"
	cQuery += " JBE.JBE_CODCUR = JBK.JBK_CODCUR AND "
	cQuery += " JBE.JBE_PERLET = JBK.JBK_PERLET AND "
	cQuery += " JBE.JBE_HABILI = JBK.JBK_HABILI AND "
	cQuery += " JBE.JBE_TURMA = JBK.JBK_TURMA AND "
	cQuery += " JBE.JBE_FILIAL = '" + xFilial("JBE") + "' AND JBE.D_E_L_E_T_ = ' ' AND "
	if !Empty(cNumra)
		cQuery += " JBE.JBE_NUMRA = '"+cNumRA+"'"  
	endif

elseif lACMSTUR .and. !lTmpMatric
	cQuery += " " + RetSqlName("JBE") + " JBE "
	cQuery += " LEFT JOIN " + RetSQLName("JBK") + " JBK ON "
	cQuery += " JBE.JBE_CODCUR = JBK.JBK_CODCUR AND "
	cQuery += " JBE.JBE_PERLET = JBK.JBK_PERLET AND "
	cQuery += " JBE.JBE_HABILI = JBK.JBK_HABILI AND "
	cQuery += " JBE.JBE_TURMA  = JBK.JBK_TURMA AND " 
	cQuery += " JBK.JBK_FILIAL = '" + xFilial("JBK") + "' AND JBK.D_E_L_E_T_ = ' '  "

	if !Empty(cNumra)
		JBE->( dbSetOrder(1) )
		JBE->( dbSeek(xFilial("JBE")+cNumRa) )
		while cNumRA == JBE->JBE_NUMRA .and. JBE->( !eof() ) //filtra curso em que o aluno é matriculado
			if cCurAnt+cPerAnt+cHabAnt <> JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI
				cChave  += "'"+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+"',"
				cCurAnt  := JBE->JBE_CODCUR
				cPerAnt	 := JBE->JBE_PERLET
				cHabAnt  := JBE->JBE_HABILI
			endif
			
			JBE->( dbSkip() )
		end
	
		cChave := Left(cChave, Len(cChave)-1)
	Endif
		
	//	verifica qual tipo do banco para concatenação
	if !Empty(cChave)
		if lMSSQL
			cQuery += " and JBK.JBK_CODCUR+JBK.JBK_PERLET+JBK.JBK_HABILI in ("+cChave+")"
		elseif lMYSQL
			cQuery += " and Concat(JBK.JBK_CODCUR, JBK.JBK_PERLET, JBK.JBK_HABILI) in ("+cChave+")"
		else
			cQuery += " and JBK.JBK_CODCUR || JBK.JBK_PERLET || JBK.JBK_HABILI in ("+cChave+")"
		endif
	endif
else
	cQuery += " " + RetSqlName("JBE") + " JBE"
	cQuery += " JOIN " + RetSQLName("JBK") + " JBK ON"
	cQuery += " JBE.JBE_CODCUR = JBK.JBK_CODCUR AND"
	cQuery += " JBE.JBE_PERLET = JBK.JBK_PERLET AND"
	cQuery += " JBE.JBE_HABILI = JBK.JBK_HABILI AND"
	cQuery += " JBE.JBE_TURMA  = JBK.JBK_TURMA AND"
	cQuery += " JBK.JBK_FILIAL = '" + xFilial("JBK") + "' AND JBK.D_E_L_E_T_ = ' ' "

	if !Empty(cNumra)
		JBE->( dbSetOrder(1) )
		JBE->( dbSeek(xFilial("JBE")+cNumRa) )
		while cNumRA == JBE->JBE_NUMRA .and. JBE->( !eof() ) //filtra curso em que o aluno é matriculado
			if cCurAnt+cPerAnt+cHabAnt <> JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI
				cChave  += "'"+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+"',"
				cCurAnt  := JBE->JBE_CODCUR
				cPerAnt	 := JBE->JBE_PERLET
				cHabAnt  := JBE->JBE_HABILI
			endif
			
			JBE->( dbSkip() )
		end
	
		cChave := Left(cChave, Len(cChave)-1)
	Endif
		
	//	verifica qual tipo do banco para concatenação
	if !Empty(cChave)
		if lMSSQL
			cQuery += " and JBK.JBK_CODCUR+JBK.JBK_PERLET+JBK.JBK_HABILI in ("+cChave+")"
		elseif lMYSQL
			cQuery += " and Concat(JBK.JBK_CODCUR, JBK.JBK_PERLET, JBK.JBK_HABILI) in ("+cChave+")"
		else
			cQuery += " and JBK.JBK_CODCUR || JBK.JBK_PERLET || JBK.JBK_HABILI in ("+cChave+")"
		endif
	endif
endif

cQuery += " LEFT JOIN " + RetSQLName("JBM") + " JBM ON"
cQuery += " JBM.JBM_CURSO  = JBK.JBK_CODCUR AND"
cQuery += " JBM.JBM_PERLET = JBK.JBK_PERLET AND"
cQuery += " JBM.JBM_HABILI = JBK.JBK_HABILI AND"
cQuery += " JBM.JBM_TURMA  = JBK.JBK_TURMA AND"
cQuery += " JBM.JBM_FILIAL = '" + xFilial("JBM") + "' AND JBM.D_E_L_E_T_ = ' ' AND"
if !Empty(cNumra)
	cQuery += " JBM.JBM_CODIDE = '"+cNumRA+"' AND"
endif
cQuery += " JBM.JBM_TIPO = '2'"

if lACMSTUR
	if !lTmpMatric
		cQuery += " LEFT JOIN "+ RetSqlName("JBO") + " JBO ON "
		cQuery += "     JBO_FILIAL = '"+xFilial("JBO")+"' "
		cQuery += " AND JBO_CODCUR = JBK_CODCUR
		cQuery += " AND JBO_PERLET = JBK_PERLET
		cQuery += " AND JBO_HABILI = JBK_HABILI
		cQuery += " AND JBO_TURMA  = JBK_TURMA
		cQuery += " AND JBO.D_E_L_E_T_ = ' '
		if !lACMSVAG 
			cQuery += " AND JBO.JBO_LIVRE > 0
		endif
	endif
	cQuery += " LEFT JOIN " + RetSQLName("JB5") + " JB5 ON"
	cQuery += " JB5.JB5_CODCUR = JBK_CODCUR AND"
	cQuery += " JB5.JB5_PERLET = JBK_PERLET AND"
	cQuery += " JB5.JB5_HABILI = JBK_HABILI AND"
else
	cQuery += " LEFT JOIN " + RetSQLName("JB5") + " JB5 ON"
	cQuery += " JB5.JB5_CODCUR = JBK.JBK_CODCUR AND"
	cQuery += " JB5.JB5_PERLET = JBK.JBK_PERLET AND"
	cQuery += " JB5.JB5_HABILI = JBK.JBK_HABILI AND"
endif

cQuery += " JB5.JB5_FILIAL = '" + xFilial("JB5") + "' AND JB5.D_E_L_E_T_ = ' ' AND"
cQuery += " JB5.JB5_PARCEL = '01', "

if (lACMSTUR .and. !lTmpMatric) .or. !lACMSTUR
	cQuery += RetSqlName("JAR") + " JAR, "
endif

if !lACMSTUR
	cQuery += RetSqlName("JBO") + " JBO, "
endif

cQuery += RetSqlName("JAH") + " JAH, "
cQuery += RetSqlName("SX5") + " SX5, "
cQuery += RetSqlName("JA3") + " JA3 "

cQuery += "WHERE  "

if !lACMSTUR
	if lTmpMatric
		cQuery += "JBK.JBK_FILIAL = '" + xFilial("JBK") + "' AND JBK.D_E_L_E_T_ = ' ' AND "
	endIf
	cQuery += "JBO.JBO_FILIAL = '" + xFilial("JBO") + "' AND JBO.D_E_L_E_T_ = ' ' AND "
endif

if !lTmpMatric
	cQuery += "JBE.JBE_FILIAL = '" + xFilial("JBE") + "' AND JBE.D_E_L_E_T_ = ' ' AND "
endif
cQuery += "JAR.JAR_FILIAL = '" + xFilial("JAR") + "' AND JAR.D_E_L_E_T_ = ' ' AND "
cQuery += "JAH.JAH_FILIAL = '" + xFilial("JAH") + "' AND JAH.D_E_L_E_T_ = ' ' AND "
cQuery += "SX5.X5_FILIAL  = '" + xFilial("SX5") + "' AND SX5.D_E_L_E_T_ = ' ' AND "
cQuery += "JA3.JA3_FILIAL = '" + xFilial("JA3") + "' AND JA3.D_E_L_E_T_ = ' ' AND "

If lTmpMatric
	cQuery += "JAH.JAH_STATUS = '1' AND "
	cQuery += "JAH.JAH_PRCSEL <> '1' AND "
Else                                     
    if !Empty(cNumra)
		cQuery += " JBE.JBE_NUMRA = '"+cNumRA+"' AND "
	endif
EndIf

if !Empty(cCurPad) // este filtro é passado pelo ACAA060, a instrucao anterior foi deixada por compatibilizacao
	cQuery += "JAH.JAH_CURSO = '"+cCurPad+"' AND "
endif

if !Empty(cGrupo)
	cQuery += "JAH.JAH_GRUPO = '"+cGrupo+"' AND "
endif

if !Empty(cUnidade)
	cQuery += "JAH.JAH_UNIDAD = '"+cUnidade+"' AND "
endif                                               

if !Empty(cTurno)
	cQuery += "JAH.JAH_TURNO = '"+cTurno+"' AND "
endif

If !Empty(cTipCur)
	cQuery += "JAH.JAH_TIPO = '" + cTipCur + "' AND "
EndIf           

If lNaoCic .and. !Empty(cNaoCic)
	cQuery += "JAH.JAH_MANCIC = '" + cNaoCic + "' AND "
endif
                                        
if !lACMSTUR
	cQuery += "JBK.JBK_CODCUR = JAH.JAH_CODIGO AND "
	cQuery += "JAR.JAR_CODCUR = JBK.JBK_CODCUR AND "
	cQuery += "JAR.JAR_PERLET = JBK.JBK_PERLET AND "
	cQuery += "JAR.JAR_HABILI = JBK.JBK_HABILI AND "
	cQuery += "JBO.JBO_CODCUR = JBK.JBK_CODCUR AND "
	cQuery += "JBO.JBO_PERLET = JBK.JBK_PERLET AND "
	cQuery += "JBO.JBO_HABILI = JBK.JBK_HABILI AND "
	cQuery += "JBO.JBO_TURMA = JBK.JBK_TURMA AND "
	if lTmpMatric
		cQuery += "JBK.JBK_ATIVO  = '1' AND "
	endif
else
	cQuery += "JAH.JAH_CODIGO = JAR.JAR_CODCUR AND "
	if !lTmpMatric
		cQuery += "JBE.JBE_CODCUR = JAR.JAR_CODCUR AND "
		cQuery += "JBE.JBE_PERLET = JAR.JAR_PERLET AND "
		cQuery += "JBE.JBE_HABILI = JAR.JAR_HABILI AND "
	endif
endif

cQuery += "JAH.JAH_TURNO = SX5.X5_CHAVE AND "
cQuery += "SX5.X5_TABELA = 'F5' AND "

if !Empty(cPerlet)
	cQuery += "JAR.JAR_PERLET = '"+ cPerlet + "' AND "
endif

         
if !Empty(cAnoLet)
	cQuery += "JAR.JAR_ANOLET = '"+ cAnoLet + "' AND "
endif
                                                             
if !Empty(cPerAno)
	cQuery += "JAR.JAR_PERIOD = '"+ cPerAno + "' AND "
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³colocar condicao de data de matricula de até³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lTmpMatric .and. !GetNewPar("MV_ACLIBMT",.T.) .and. Upper(AllTrim(FunName())) <> "AC351WIZ"// matricular
	cQuery += "JAR.JAR_DTMAT1 <= '"+dtos(dDatabase)+"' AND "
	cQuery += "JAR.JAR_DTMAT2 >= '"+dtos(dDatabase)+"' AND "
endif

if !lACMSTUR
	if lTmpMatric .and. !lACMSVAG
		cQuery += "JBO.JBO_LIVRE > 0 AND "
    endif
endif

cQuery += "JA3.JA3_CODLOC = JAH.JAH_UNIDAD "
if lTmpMatric
	cQuery += " AND JAH.JAH_STATUS IN ('1')"
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o cliente utilizar controle de visibilidade filtrar todos os cursos onde o usuario logado possui acesso ³
//³de manutenção mesmo aqueles que não foram selecionados no login do sistema                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SubStr(cParVisib,1,1) == "1"
	cFilVisib := AcFilSeg("JAH_CODIGO","2")
	If !Empty(cFilVisib)
		cQuery	+= " AND JAH.JAH_CODIGO IN ("+cFilVisib+")"
	EndIf
EndIf

if lTmpMatric .and. !lACMSTUR .and. !Empty(cNumra)
	JBE->( dbSetOrder(1) )
	JBE->( dbSeek(xFilial("JBE")+cNumRa) )
	while cNumRA == JBE->JBE_NUMRA .and. JBE->( !eof() ) //filtra curso em que o aluno é matriculado
		if cCurAnt+cPerAnt+cHabAnt <> JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI
			cChave  += "'"+JBE->JBE_CODCUR+JBE->JBE_PERLET+JBE->JBE_HABILI+"',"
			cCurAnt  := JBE->JBE_CODCUR
			cPerAnt	:= JBE->JBE_PERLET
			cHabAnt := JBE->JBE_HABILI
		endif
		
		JBE->( dbSkip() )
	end
	
	cChave := Left(cChave, Len(cChave)-1)
	
	//	verifica qual tipo do banco para concatenação
	if !Empty(cChave)
		if lMSSQL
			cQuery += " and JBK.JBK_CODCUR+JBK.JBK_PERLET+JBK.JBK_HABILI not in ("+cChave+")"
		elseif lMYSQL
			cQuery += " and Concat(JBK.JBK_CODCUR, JBK.JBK_PERLET, JBK.JBK_HABILI) not in ("+cChave+")"
		else
			cQuery += " and JBK.JBK_CODCUR || JBK.JBK_PERLET || JBK.JBK_HABILI not in ("+cChave+")"
		endif
	endif
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se a chamada for feita pelo wizard de promoção, alterar a ordem³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if Upper(AllTrim(FunName())) == "AC351WIZ"
	cQuery += " ORDER BY DESCCUR, DESCTUR "
else
	cQuery += " ORDER BY CODCUR, PERLET, HABILI, TURMA "
endif

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRBCUR", .F., .T.)
TCSetField("TRBCUR", "DATA2", "D")

TRBCUR->( dbEval( { || nCont++ } ) )

ProcRegua( nCont )

TRBCUR->( dbGoTop() )

While ! TRBCUR->(Eof())
	
	IncProc()
	lFimCurso:=	ac060fcurso( TRBCUR->CODCUR,;
							 Iif(Empty(TRBCUR->JBE_ANOLET),TRBCUR->ANOLET,TRBCUR->JBE_ANOLET),;
							 Iif(Empty(TRBCUR->JBE_PERIOD),TRBCUR->PERIOD,TRBCUR->JBE_PERIOD),;
							 TRBCUR->PERLET ,;
							 TRBCUR->HABILI  )
							 
	IF TRBCUR->ATIVO == "1" .and. TRBCUR->DATA2 >= dDatabase .and. (!Empty(TRBCUR->MATPAG) .or. TRBCUR->VALOR == "2" .or. Iif(lTPParc,TRBCUR->TPPARC == "2",.F.)) .and. Empty(TRBCUR->SITUAC) .and. TRBCUR->VAGAS > 0 .and. TRBCUR->TIPOCUR <> '003'	// 003 = Tutoria
		If GetNewPar("MV_ACOUTDP",.T.) .or. TRBCUR->TIPOCUR == "001"
			Aadd(aListOutGrd, {	TRBCUR->CODCUR	,;						// Codigo do Curso
								TRBCUR->DESCCUR						,;	// Descricao do Curso
								TRBCUR->PERLET						,;	// Codigo do Periodo Letivo
								TRBCUR->TURNO						,;	// Codigo do Turno
								TRBCUR->DESCTUR						,;	// Descricao do Turno
								TRBCUR->TURMA						,;	// Turma
								TRBCUR->UNIDAD						,;	// Codigo da Unidade
								TRBCUR->DESLOC						,; 	// Descricao da Unidade
								TRBCUR->HABILI						,;
								Posicione("JDK",1,xFilial("JDK") + TRBCUR->HABILI,"JDK_DESC") })
		Endif
	EndIf
	           
	If Empty(cTipCur)
		
		If lTmpMatric
			
			If TRBCUR->ATIVO == "1" .and. TRBCUR->DATA2 >= dDatabase .and. !(TRBCUR->JBEATIVO$"125A") .and. TRBCUR->TIPOCUR $ '001/004/005' .and. (VALOR <> "1" .or. MATPAG <> " " .or. Iif(lTPParc,TRBCUR->TPPARC == "2",.F.)) // 001 = Curso Regular; 005=Grade Livre
				
				if !lFiltro              // Verifica se foi efetuado o filtro por Curso Padrão
					Aadd(aCursos, {	if( Upper(AllTrim(FunName())) == "AC351WIZ", .F., if(Empty(TRBCUR->RESERVA),oVermelho,oAmarelo) )	,;	// Status do curso para o aluno
									TRBCUR->CODCUR														,;	// Codigo do Curso
									TRBCUR->DESCCUR														,;	// Descricao do Curso
									TRBCUR->PERLET														,;	// Codigo do Periodo Letivo
									TRBCUR->TURNO														,;	// Codigo do Turno
									TRBCUR->DESCTUR														,;	// Descricao do Turno
									TRBCUR->TURMA														,;	// Turma
									TRBCUR->ALTGRA														,;	// Altera Grade (Sim ou Nao)
									Iif(Empty(TRBCUR->RESERVA),"","R")									,;	// Indica se o curso esta reservado
									TRBCUR->UNIDAD														,;	// Codigo da Unidade
									TRBCUR->DESLOC														,;	// Descricao da Unidade
									TRBCUR->VALOR												  		,;  // Indica se o curso e pago ou nao
									if( ( (lTPParc .and. TRBCUR->TPPARC == "2") .or. TRBCUR->MATPAG == "1" ) .and. TRBCUR->VALOR == "1", "PRE", "MAT")	,;  // Indica se a Matricula esta vinculada ao pagamento ou nao. Se sim, gera Pre-Matricula
									Iif(Empty(TRBCUR->JBE_ANOLET),TRBCUR->ANOLET,TRBCUR->JBE_ANOLET)	,;  // Ano Letivo
									Iif(lFimCurso .and. TRBCUR->JBETIPO == '2' .and. TRBCUR->SITUAC == '2','1',TRBCUR->JBETIPO)	,;  // Regime do Aluno: 1=Regular;2=Somente Dependencia;3=Regular-Acao Judicial
									TRBCUR->JBEATIVO 													,;  // Situacao do JBE_ATIVO
									TRBCUR->HABILI														,;  // Habilitação
									Posicione("JDK",1,xFilial("JDK") + TRBCUR->HABILI,"JDK_DESC") 		,;	// Descricao da Habilitacao
									TRBCUR->JBEREC														,;	// Registro da tabela
									Iif(Empty(TRBCUR->JBE_PERIOD),TRBCUR->PERIOD,TRBCUR->JBE_PERIOD)	,;	// Periodo do ano
									TRBCUR->SEQ															})	// Sequencial de matricula
				else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Alimenta array com valores encontrados após filtro por Curso Padrão preenchendo os valores com os mesmos.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					Aadd(aListCur, {	if( Upper(AllTrim(FunName())) == "AC351WIZ", .F., if(Empty(TRBCUR->RESERVA),oVermelho,oAmarelo) ),;	// Status do curso para o aluno
										TRBCUR->CODCUR														,;	// Codigo do Curso
										TRBCUR->DESCCUR														,;	// Descricao do Curso
										TRBCUR->PERLET														,;	// Codigo do Periodo Letivo
										TRBCUR->TURNO														,;	// Codigo do Turno
										TRBCUR->DESCTUR														,;	// Descricao do Turno
										TRBCUR->TURMA														,;	// Turma
										TRBCUR->ALTGRA														,;	// Altera Grade (Sim ou Nao)
										Iif(Empty(TRBCUR->RESERVA),"","R")									,;	// Indica se o curso esta reservado
										TRBCUR->UNIDAD														,;	// Codigo da Unidade
										TRBCUR->DESLOC														,;	// Descricao da Unidade
										TRBCUR->VALOR											  			,;  // Indica se o curso e pago ou nao
										Iif(((lTPParc .and. TRBCUR->TPPARC == "2") .or. TRBCUR->MATPAG == "1" ) .And. TRBCUR->VALOR == "1", "PRE", "MAT")	,;  // Indica se a Matricula esta vinculada ao pagamento ou nao. Se sim, gera Pre-Matricula
										Iif(Empty(TRBCUR->JBE_ANOLET),TRBCUR->ANOLET,TRBCUR->JBE_ANOLET)    ,;  // Ano Letivo
										Iif(lFimCurso .and. TRBCUR->JBETIPO == '2' .and. TRBCUR->SITUAC == '2','1',TRBCUR->JBETIPO)	,;  // Regime do Aluno: 1=Regular;2=Somente Dependencia;3=Regular-Acao Judicial
										TRBCUR->JBEATIVO 													,;  // Situacao do JBE_ATIVO
										TRBCUR->HABILI														,;  // Habilitação
										Posicione("JDK",1,xFilial("JDK") + TRBCUR->HABILI,"JDK_DESC") 		,;	// Descricao da Habilitacao
										TRBCUR->JBEREC														,;	// Registro da tabela
										Iif(Empty(TRBCUR->JBE_PERIOD),TRBCUR->PERIOD,TRBCUR->JBE_PERIOD)	,;	// Periodo do ano
										TRBCUR->SEQ															})	// Sequencial de matricula
				endif
			EndIf
		Else
			If ! Empty(TRBCUR->SITUAC) .and. TRBCUR->JBEATIVO $ "125A"
				if !lFiltro				// Verifica se foi efetuado o filtro por Curso Padrão
					Aadd(aCursos,{if(AllTrim(FunName()) == "AC351WIZ", .F., If(SITUAC=="2",oVerde,oAmarelo) ),;	// Status do curso para o aluno
									TRBCUR->CODCUR													,;	// Codigo do Curso
									TRBCUR->DESCCUR													,;	// Descricao do Curso
									TRBCUR->PERLET													,;	// Codigo do Periodo Letivo
									TRBCUR->TURNO													,;	// Codigo do Turno
									TRBCUR->DESCTUR													,;	// Descricao do Turno
									TRBCUR->TURMA													,;	// Turma
									TRBCUR->ALTGRA													,;	// Altera Grade (Sim ou Nao)
									Iif(Empty(TRBCUR->RESERVA),"","R")								,;	// Indica se o curso esta reservado
									TRBCUR->UNIDAD													,;	// Codigo da Unidade
									TRBCUR->DESLOC													,;	// Descricao da Unidade
									TRBCUR->VALOR													,;  // Indica se o curso e pago ou nao
									Iif( ( (lTPParc .and. TRBCUR->TPPARC == "2") .or. TRBCUR->MATPAG == "1" ) .And. TRBCUR->VALOR == "1", "PRE", "MAT")				,;  // Indica se a Matricula esta vinculada ao pagamento ou nao. Se sim, gera Pre-Matricula
									Iif(Empty(TRBCUR->JBE_ANOLET),TRBCUR->ANOLET,TRBCUR->JBE_ANOLET),;  // Ano Letivo
									Iif(lFimCurso .and. TRBCUR->JBETIPO == '2' .and. TRBCUR->SITUAC == '2','1',TRBCUR->JBETIPO),;  // Regime do Aluno: 1=Regular;2=Somente Dependencia
									TRBCUR->JBEATIVO												,;  // Status de Ativo do aluno
									TRBCUR->HABILI													,;  // Codigo da Habilitacao
									Posicione("JDK",1,xFilial("JDK") + TRBCUR->HABILI,"JDK_DESC") 	,;  // Descricao da Habilitacao
									TRBCUR->JBEREC													,;	// Registro da tabela
									Iif(Empty(TRBCUR->JBE_PERIOD),TRBCUR->PERIOD,TRBCUR->JBE_PERIOD),;	// Periodo do ano
									TRBCUR->SEQ														})	// Sequencial de matricula
				else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Alimenta array com valores encontrados após filtro por Curso Padrão preenchendo os valores com os mesmos.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					Aadd(aListCur, {	if( Upper(AllTrim(FunName())) == "AC351WIZ", .F., If(SITUAC=="2",oVerde,oAmarelo)),;	// Status do curso para o aluno
										TRBCUR->CODCUR													,;	// Codigo do Curso
										TRBCUR->DESCCUR													,;	// Descricao do Curso
										TRBCUR->PERLET													,;	// Codigo do Periodo Letivo
										TRBCUR->TURNO													,;	// Codigo do Turno
										TRBCUR->DESCTUR													,;	// Descricao do Turno
										TRBCUR->TURMA													,;	// Turma
										TRBCUR->ALTGRA													,;	// Altera Grade (Sim ou Nao)
										Iif(Empty(TRBCUR->RESERVA),"","R")								,;	// Indica se o curso esta reservado
										TRBCUR->UNIDAD													,;	// Codigo da Unidade
										TRBCUR->DESLOC													,;	// Descricao da Unidade
										TRBCUR->VALOR													,;  // Indica se o curso e pago ou nao
										Iif( ( (lTPParc .and. TRBCUR->TPPARC == "2") .or. TRBCUR->MATPAG == "1" ) .And. TRBCUR->VALOR == "1", "PRE", "MAT")				,;  // Indica se a Matricula esta vinculada ao pagamento ou nao. Se sim, gera Pre-Matricula
										Iif(Empty(TRBCUR->JBE_ANOLET),TRBCUR->ANOLET,TRBCUR->JBE_ANOLET),;  // Ano Letivo
										Iif(lFimCurso .and. TRBCUR->JBETIPO == '2','1',TRBCUR->JBETIPO),;  // Regime do Aluno: 1=Regular;2=Somente Dependencia;3=Regular-Acao Judicial
										TRBCUR->JBEATIVO 												,;  // Situacao do JBE_ATIVO
										TRBCUR->HABILI													,;  // Habilitação
										Posicione("JDK",1,xFilial("JDK") + TRBCUR->HABILI,"JDK_DESC") 	,;	// Descricao da Habilitacao
										TRBCUR->JBEREC													,;	// Registro da tabela
										Iif(Empty(TRBCUR->JBE_PERIOD),TRBCUR->PERIOD,TRBCUR->JBE_PERIOD),;	// Periodo do ano
										TRBCUR->SEQ														})	// Sequencial de matricula
				endif
			EndIf
			
		EndIf
		
	EndIf
	
	TRBCUR->(dbSkip())
	
EndDo
TRBCUR->(dbCloseArea())

dbSelectArea("JA2")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ponto de Entrada utilizado para filtrar os cursos já  ³
//³selecionados pela funcao AC060GRCUR (Cur. Disponiveis)³
//³Eh enviado como parametro o array aCursos             ³
//³Eh esperado como retorno um array com a mesma         ³
//³estrutura.                                            ³
//³Estrutura do array aCursos                            ³
//³aCursos[n][1]  = Objeto com o Status do Curso         ³
//³aCursos[n][2]  = Codigo do Curso                      ³
//³aCursos[n][3]  = Descricao do Curso                   ³
//³aCursos[n][4]  = Codigo do Periodo Letivo             ³
//³aCursos[n][5]  = Codigo do Turno                      ³
//³aCursos[n][6]  = Descricao do Turno                   ³
//³aCursos[n][7]  = Turma                                ³
//³aCursos[n][8]  = Altera Grade (Sim ou Nao)            ³
//³aCursos[n][9]  = Curso Reservado ("" = Nao, "R" = Sim)³
//³aCursos[n][10] = Codigo da Unidade                    ³
//³aCursos[n][11] = Descricao da Unidade                 ³
//³aCursos[n][12] = Indica se o Curso eh Pago ou Nao     ³
//³aCursos[n][13] = Indica se a Matricula Esta Vinculada ³
//³                 ao Pagamento ou Nao. Se Sim Gera Pre ³
//³                 Matricula ("PRE" = Sim | "MAT" = Nao)³
//³aCursos[n][14] = Ano Letivo                           ³
//³aCursos[n][15] = Regime do Aluno: 1=Regular;          ³
//³                 2=Somente DP; 3=Regular-Acao Judicial³
//³aCursos[n][16] = Opcoes do campo JBE_ATIVO            ³
//³aCursos[n][17] = Codigo da Habilitacao                ³
//³aCursos[n][18] = Descricao da Habilitacao             ³
//³aCursos[n][19] = Data da Matricula                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("AC060FIL")
	aCursos := ExecBlock( "AC060FIL", .F., .F., aCursos )
Endif

Return(aCursos)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060GROUT     ³ Autor ³ Marco Aurelio        ³ Data ³ 17/02/02³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera arrays referentes aos cursos disponiveis                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC060GRCUR()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function AC060GROUT(cNumRa,lTmpMatric,nOpc,cTipCur,cOpc)

Local oVermelho  := LoadBitmap( GetResources(), "DISABLE" )
Local oAmarelo   := LoadBitmap( GetResources(), "BR_AMARELO" )
Local oVerde     := LoadBitmap( GetResources(), "ENABLE" )
Local nCont		 := 0
Local cParVisib	 := GetNewPar( "MV_ACVISIB", "222222" )  			//Parametro que controla a regra da visibilidade
Local cFilVisib	 := ""

Default cTipCur  := ""
Default cOpc 	 := ""	

aListOutGrd := {}

If cTipCur == "ZZZ"
	cTipCur := ""
EndIf

cQuery := "SELECT DISTINCT "
cQuery += "JBK.JBK_CODCUR CODCUR, "
cQuery += "JAH.JAH_DESC DESCCUR, "
cQuery += "JBK.JBK_PERLET PERLET, "
cQuery += "JBK.JBK_HABILI HABILI, "
cQuery += "JAH.JAH_TURNO TURNO, "

#IFDEF SPANISH
	cQuery += "SX5.X5_DESCSPA DESCTUR, "
#ELSE
	#IFDEF ENGLISH
		cQuery += "SX5.X5_DESCENG DESCTUR, "
	#ELSE
		cQuery += "SX5.X5_DESCRI DESCTUR, "
	#ENDIF
#ENDIF

cQuery += "JBK.JBK_TURMA TURMA, "
cQuery += "JBK.JBK_ATIVO ATIVO, "
cQuery += "JAR.JAR_ALTGRA ALTGRA, "
cQuery += "JAH.JAH_UNIDAD UNIDAD, "
cQuery += "JA3.JA3_DESLOC DESLOC, "
cQuery += "JAH.JAH_VALOR VALOR, "
cQuery += "JB5.JB5_MATPAG MATPAG, "
cQuery += "JAR.JAR_ANOLET ANOLET, "
cQuery += "JAR.JAR_DATA2 DATA2, "
cQuery += "JAH.JAH_TIPO TIPOCUR" 
If lTPParc
	cQuery += ", JAH.JAH_TPPARC TPPARC " 
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ponto de entrada para alterar a query de apresentação dos cursos para apresentar as outras grades curricular³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lOutGrd .and. cOpc == 'OUTGRD060'
	cQuery := ExecBlock("OUTGRD060", .F., .F., { 3 , cQuery } )  // adiciona alguma campos na query
endif

cQuery += "  FROM "

cQuery += RetSqlName("JBK") + " JBK"
cQuery += " LEFT JOIN " + RetSQLName("JB5") + " JB5 ON"
cQuery += " JB5.JB5_CODCUR = JBK.JBK_CODCUR AND"
cQuery += " JB5.JB5_PERLET = JBK.JBK_PERLET AND"
cQuery += " JB5.JB5_HABILI = JBK.JBK_HABILI AND"
cQuery += " JB5.JB5_FILIAL = '" + xFilial("JB5") + "' AND JB5.D_E_L_E_T_ <> '*' AND"
cQuery += " JB5.JB5_PARCEL = '01', "

cQuery += RetSqlName("JAH") + " JAH, "
cQuery += RetSqlName("SX5") + " SX5, "
cQuery += RetSqlName("JAR") + " JAR, "
cQuery += RetSqlName("JA3") + " JA3 "

cQuery += " WHERE  "
cQuery += "JBK.JBK_FILIAL = '" + xFilial("JBK") + "' AND JBK.D_E_L_E_T_ <> '*' AND "
cQuery += "JAH.JAH_FILIAL = '" + xFilial("JAH") + "' AND JAH.D_E_L_E_T_ <> '*' AND "
cQuery += "SX5.X5_FILIAL = '" + xFilial("SX5") + "' AND SX5.D_E_L_E_T_ <> '*' AND "
cQuery += "JAR.JAR_FILIAL = '" + xFilial("JAR") + "' AND JAR.D_E_L_E_T_ <> '*' AND "
cQuery += "JA3.JA3_FILIAL = '" + xFilial("JA3") + "' AND JA3.D_E_L_E_T_ <> '*' AND "

cQuery += "JAH.JAH_STATUS = '1' AND "
cQuery += "JBK.JBK_ATIVO  = '1' AND "

cQuery += "JBK.JBK_CODCUR = JAH.JAH_CODIGO AND "
cQuery += "JAH.JAH_TURNO = SX5.X5_CHAVE AND "
cQuery += "SX5.X5_TABELA = 'F5' AND "
cQuery += "JAR.JAR_CODCUR = JBK.JBK_CODCUR AND "
cQuery += "JAR.JAR_PERLET = JBK.JBK_PERLET AND "
cQuery += "JAR.JAR_HABILI = JBK.JBK_HABILI AND "

If ! Empty( cTipCur )
	cQuery += "JAH.JAH_TIPO = '" + cTipCur + "' AND "
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³colocar condicao de data de matricula de até³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !GetNewPar("MV_ACLIBMT",.T.) // matricular
	cQuery += "JAR.JAR_DTMAT1 <= '"+dtos(dDatabase)+"' AND "
	cQuery += "JAR.JAR_DTMAT2 >= '"+dtos(dDatabase)+"' AND "
endif

cQuery += "JA3.JA3_CODLOC = JAH.JAH_UNIDAD "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o cliente utilizar controle de visibilidade filtrar todos os cursos onde o usuario logado possui acesso ³
//³de manutenção e movimentação no caso de outras grades                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SubStr(cParVisib,1,1) == "1"
	If SubStr(cParVisib,1,1) == "1" 
		cFilVisib := AcFilSeg("JAH_CODIGO","3")
		If !Empty(cFilVisib)
			cQuery	+= " AND JAH.JAH_CODIGO IN ("+cFilVisib+")"
		EndIf
	EndIf				
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ponto de entrada para alterar a query de apresentação dos cursos para apresentar as outras grades curricular³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lOutGrd .and. cOpc == 'OUTGRD060'
	cQuery := ExecBlock("OUTGRD060", .F., .F., { 4 , cQuery } )  // adiciona alguma restrição na query
endif

cQuery += "ORDER BY CODCUR, PERLET, HABILI, TURMA "

cQuery := ChangeQuery( cQuery )

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRBCUR", .F., .T.)
TCSetField("TRBCUR", "DATA2", "D")

TRBCUR->( dbEval( { || nCont++ } ) )

ProcRegua( nCont )

TRBCUR->( dbGoTop() )

While ! TRBCUR->(Eof())
	
	IncProc()
	
	// tratamento para pool de disciplina
	if TRBCUR->TIPOCUR == '006' .and. TRBCUR->ATIVO == "1" .and. TRBCUR->DATA2 >= dDatabase
		Aadd(aListOutGrd, {	TRBCUR->CODCUR	,;	// Codigo do Curso
		TRBCUR->DESCCUR						,;	// Descricao do Curso
		TRBCUR->PERLET						,;	// Codigo do Periodo Letivo
		TRBCUR->TURNO						,;	// Codigo do Turno
		TRBCUR->DESCTUR						,;	// Descricao do Turno
		TRBCUR->TURMA						,;	// Turma
		TRBCUR->UNIDAD						,;	// Codigo da Unidade
		TRBCUR->DESLOC						,; 	// Descricao da Unidade
		TRBCUR->HABILI						,;
		Posicione("JDK",1,xFilial("JDK") + TRBCUR->HABILI,"JDK_DESC") })
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ponto de entrada para adicionar os valores na matriz especifica  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if lOutGrd .and. cOpc == 'OUTGRD060'
			 aRet	:= ExecBlock("OUTGRD060", .F., .F., { 5 , aListOutGrd } )  // adiciona valores na tabela
			 aListOutGrd := aRet
		endif
	elseif TRBCUR->DATA2 >= dDatabase .and. If(lTPParc .and. TRBCUR->TPPARC == "2", .T. , (!Empty(TRBCUR->MATPAG) .or. TRBCUR->VALOR == "2") )  .and. TRBCUR->TIPOCUR <> '003'	// 003 = Tutoria
		If GetNewPar("MV_ACOUTDP",.T.) .or. TRBCUR->TIPOCUR == "001"
			Aadd(aListOutGrd, {	TRBCUR->CODCUR	,;	// Codigo do Curso
			TRBCUR->DESCCUR						,;	// Descricao do Curso
			TRBCUR->PERLET						,;	// Codigo do Periodo Letivo
			TRBCUR->TURNO						,;	// Codigo do Turno
			TRBCUR->DESCTUR						,;	// Descricao do Turno
			TRBCUR->TURMA						,;	// Turma
			TRBCUR->UNIDAD						,;	// Codigo da Unidade
			TRBCUR->DESLOC						,; 	// Descricao da Unidade
			TRBCUR->HABILI						,;
			Posicione("JDK",1,xFilial("JDK") + TRBCUR->HABILI,"JDK_DESC") })
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ponto de entrada para adicionar os valores na matriz especifica  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			if lOutGrd .and. cOpc == 'OUTGRD060'
				 aRet	:= ExecBlock("OUTGRD060", .F., .F., { 5 , aListOutGrd } )  // adiciona valores na tabela
				 aListOutGrd := aRet
			endif
		Endif
	EndIf
	
	TRBCUR->(dbSkip())
EndDo
TRBCUR->(dbCloseArea())
dbSelectArea("JA2")

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AC060VEREQ  ºAutor  ³Gustavo Henrique º Data ³  13/02/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Monta um vetor com as disciplinas equivalentes a partir    º±±
±±º          ³ de uma disciplina origem.                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPC1 - Disciplina origem                                  º±±
±±º          ³ EXPB2 - Condicao do loop na tabela de equivalencias (JC8)  º±±
±±º          ³ EXPN3 - Ordem de pesquisa na tabela JC8                    º±±
±±º          ³ EXPL4 - Ordem de pesquisa na tabela JC8                    º±±
±±º          ³ EXPB5 - Condicao do filtro na tabela (JAE)                 º±±
±±º          ³ EXPA6 - Vetor com as disciplinas equivalentes              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function AC060VEREQ( cDiscip, bCond, nOrdem, lGradeDP, bFiltro, aDiscip )

Local aArea		:= GetArea()
Local nElem		:= 0
Local cSituacao	:= ""
Local cQuery	:= ""
Local lCurEqv	:= lExistJGX .and. JGX->( FieldPos("JGX_CUREQV") ) > 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza array de equivalencias com equivalencias especificas do aluno (tabela JGX) ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lCurEqv
	
	cQuery := " SELECT JGX_DISEQV, JGX_CUREQV "
	cQuery += " FROM " + RetSQLName( "JGX" )
	cQuery += " WHERE "
	cQuery += "     JGX_FILIAL = '" + xFilial("JGX")  + "'"
	cQuery += " AND JGX_CURSO  = '" + JAH->JAH_CURSO  + "'"
	cQuery += " AND JGX_VERSAO = '" + JAH->JAH_VERSAO + "'"
	cQuery += " AND JGX_NUMRA  = '" + M->JA2_NUMRA    + "'"
	cQuery += " AND JGX_CODDIS = '" + cDiscip         + "'"
	cQuery += " AND D_E_L_E_T_ = ' '"
	
	cQuery := ChangeQuery(cQuery)
	
	aArea  := GetArea()
	
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery),"TRBJGX", .F., .T.)
	
	do while TRBJGX->( ! eof() )
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o array das Disciplinas que podem ser cursadas como DP. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if lGradeDP
			
			nElem := Ascan( aDiscip, { |x| x[1] == TRBJGX->JGX_DISEQV } )
			if empty( nElem )
				Aadd( aDiscip, { TRBJGX->JGX_DISEQV, if( lCurEqv, TRBJGX->JGX_CUREQV, "" ) } )
			endif
			
		else
			
			if AScan(aListDP, {|x| x[9] == TRBJGX->JGX_DISEQV })==0
				
				cSituacao := If(JC7->JC7_SITUAC == "A" .and. JC7->JC7_SITDIS == cSitADA,cSitADA,cSitDEP)
				
				Aadd(aListDP, {	JC7->JC7_DISCIP													,;	// Codigo da Disciplina
								Posicione("JAE",1,xFilial("JAE") + JC7->JC7_DISCIP,"JAE_DESC")	,;	// Descricao da Disciplina
								cSituacao  					 	   								,;	// Situacao DP
								Tabela("F3", cSituacao, .F.)	      							,;	// Descricao da Situacao da Disciplina
								JC7->JC7_PERLET													,;	// Codigo do Periodo Letivo
								JC7->JC7_TURMA													,;	// Turma
								JAH->JAH_UNIDAD													,;	// Codigo da Unidade
								Posicione("JA3",1,xFilial("JA3")+JAH->JAH_UNIDAD,"JA3_DESLOC")	,;	// Descricao da Unidade
								TRBJGX->JGX_DISEQV                                      		 	,;	// Disciplina equivalente
								JC7->JC7_CODCUR												 	,;	// Codigo do Curso Origem da DP
								JAH->JAH_DESC												    ,;	// Decricao do Curso Origem da DP
								JC7->JC7_HABILI													,;	// Codigo da Habilitacao
								Posicione("JDK",1,xFilial("JDK") + JC7->JC7_HABILI,"JDK_DESC") 	})	// Descricao da Habilitacao
			endif
			
		endif
		
		TRBJGX->( dbSkip() )
		
	enddo
	
	TRBJGX->( dbCloseArea() )
	
endif

dbSelectArea( "JC8" )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza array de equivalencias com equivalencias do curso do cadastro de equivalencias (tabela JC8) ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JC8->( dbSetOrder( nOrdem ) )	// JC8_FILIAL + JC8_DISC1 + JC8_DISC2 + JC8_CURSO
JC8->( dbSeek( xFilial( "JC8" ) + cDiscip ) )

Do While JC8->( ! EoF() .And. Eval( bCond ) )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se a disciplina equivalente tiver curso padrao informado e ³
	//³ ele for diferente do curso vigente, nao processa a discip. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Eval( bFiltro )
		
		If (! Empty(JC8->JC8_DATA1) .and. JC8->JC8_DATA1 > dDatabase) .or.;
			(! Empty(JC8->JC8_DATA2) .and. JC8->JC8_DATA2 < dDatabase)
			JC8->( dbSkip() )
			Loop
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o array das Disciplinas que podem ser cursadas como DP. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lGradeDP
			
			nElem := Ascan( aDiscip, { |x| x[1] == If( nOrdem == 1, JC8->JC8_DISC2, JC8->JC8_DISC1 ) } )
			
			If Empty( nElem )
				Aadd( aDiscip, { If( nOrdem == 1, JC8->JC8_DISC2, JC8->JC8_DISC1 ), if( lCurEqv, JC8->JC8_CUREQV, "" ) } )
			EndIf
			
		Else
			
			If Ascan(aListDP, {|x| x[9] == If( nOrdem == 1, JC8->JC8_DISC2, JC8->JC8_DISC1 ) })==0
				
				cSituacao := If(JC7->JC7_SITUAC == "A" .and. JC7->JC7_SITDIS == cSitADA,cSitADA,cSitDEP)
				
				Aadd(aListDP, {	JC7->JC7_DISCIP													,;	// Codigo da Disciplina
								Posicione("JAE",1,xFilial("JAE") + JC7->JC7_DISCIP,"JAE_DESC")	,;	// Descricao da Disciplina
								cSituacao  					 	   								,;	// Situacao DP
								Tabela("F3", cSituacao, .F.)	      							,;	// Descricao da Situacao da Disciplina
								JC7->JC7_PERLET													,;	// Codigo do Periodo Letivo
								JC7->JC7_TURMA													,;	// Turma
								JAH->JAH_UNIDAD													,;	// Codigo da Unidade
								Posicione("JA3",1,xFilial("JA3")+JAH->JAH_UNIDAD,"JA3_DESLOC")	,;	// Descricao da Unidade
								Iif( nOrdem == 1, JC8->JC8_DISC2, JC8->JC8_DISC1 )			 	,;	// Disciplina equivalente
								JC7->JC7_CODCUR												 	,;	// Codigo do Curso Origem da DP
								JAH->JAH_DESC												    ,;	// Decricao do Curso Origem da DP
								JC7->JC7_HABILI													,;	// Codigo da Habilitacao
								Posicione("JDK",1,xFilial("JDK") + JC7->JC7_HABILI,"JDK_DESC") 	})	// Descricao da Habilitacao
			EndIf
			
		EndIf
		
	EndIf
	
	JC8->( dbSkip() )
	
EndDo

RestArea( aArea )

Return( .T. )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC060PreseºAutor  ³Rafael Rodrigues    º Data ³  10/03/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se uma das disciplinas ou um dos cursos passados   º±±
±±º          ³nos parametros nao eh presencial. Utilizado para permitir   º±±
±±º          ³que disciplinas presenciais conflitem horarios com outras   º±±
±±º          ³nao presenciais.                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ACAA060                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC060NPres( cCurso1, cCurso2, cDiscip1, cDiscip2, lEscDia, cPerLet1, cPerLet2, cHabili1, cHabili2, cTurma1, cTurma2, cDiaSem1, cDiaSem2, cHoraI1, cHoraI2, cHoraF1, cHoraF2 )
Local aArea   := GetArea()
Local lRet
Local cArqTrb := CriaTrab(,.F.)
Local cQuery
Local lMySQL := "MYSQL"$Upper(TCGetDB())
Local lMSSQL := "MSSQL"$Upper(TCGetDB())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se lEscDia = .T. e alguma das duas disciplinas tiver escolha de dia  ³
//³a funcao tambem libera para prosseguir.                              ³
//³                                                                     ³
//³Esta funcionalidade eh utilizada na grade de aulas.                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Default lEscDia := .F.
Default cPerLet1 := ""

cQuery := "select count(*) QUANT "
cQuery += "  from "
cQuery += RetSQLName("JAH") + " JAH "
cQuery += " where JAH_FILIAL = '"+xFilial("JAH")+"' "
cQuery += "   and JAH_CODIGO in ('"+cCurso1+"','"+cCurso2+"') "
cQuery += "   and JAH_TIPO IN( '003', '004' ) "  // tutoria e cursos a distancia
cQuery += "   and JAH.D_E_L_E_T_ <> '*' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
TCSetField( cArqTrb, "QUANT", "N", 10, 0 )

lRet := (cArqTrb)->QUANT > 0
(cArqTrb)->( dbCloseArea() )

if !lRet
	cQuery := "select count(*) QUANT "
	cQuery += "  from "
	cQuery += RetSQLName("JAE") + " JAE "
	cQuery += " where JAE_FILIAL = '"+xFilial("JAE")+"' "
	cQuery += "   and JAE_CODIGO in ('"+cDiscip1+"','"+cDiscip2+"') "
	cQuery += "   and JAE_MODALI <> '01' "
	cQuery += "   and JAE.D_E_L_E_T_ <> '*' "
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
	TCSetField( cArqTrb, "QUANT", "N", 10, 0 )
	
	lRet := (cArqTrb)->QUANT > 0
	(cArqTrb)->( dbCloseArea() )
	
	if !lRet .and. JBL->(FieldPos("JBL_MODALI")) > 0 .and. !Empty(cPerLet1)
		cQuery := "select Count(*) QUANT "
		cQuery += "  from "+RetSQLName("JBL")
		cQuery += " where JBL_FILIAL = '"+xFilial("JBL")+"' "
		cQuery += "   and JBL_CODCUR = '"+cCurso1 +"' "
		cQuery += "   and JBL_PERLET = '"+cPerLet1+"' "
		cQuery += "   and JBL_HABILI = '"+cHabili1+"' "
		cQuery += "   and JBL_TURMA  = '"+cTurma1 +"' "
		cQuery += "   and JBL_DIASEM = '"+cDiaSem1+"' "
		cQuery += "   and JBL_CODDIS = '"+cDiscip1+"' "
		cQuery += "   and JBL_HORA1  = '"+cHoraI1 +"' "
		cQuery += "   and JBL_HORA2  = '"+cHoraF1 +"' "
		cQuery += "   and JBL_MODALI not in (' ','01') "
		cQuery += "   and D_E_L_E_T_ = ' ' "
		cQuery += " union "
		cQuery += "select Count(*) QUANT "
		cQuery += "  from "+RetSQLName("JBL")
		cQuery += " where JBL_FILIAL = '"+xFilial("JBL")+"' "
		cQuery += "   and JBL_CODCUR = '"+cCurso2 +"' "
		cQuery += "   and JBL_PERLET = '"+cPerLet2+"' "
		cQuery += "   and JBL_HABILI = '"+cHabili2+"' "
		cQuery += "   and JBL_TURMA  = '"+cTurma2 +"' "
		cQuery += "   and JBL_DIASEM = '"+cDiaSem2+"' "
		cQuery += "   and JBL_CODDIS = '"+cDiscip2+"' "
		cQuery += "   and JBL_HORA1  = '"+cHoraI2 +"' "
		cQuery += "   and JBL_HORA2  = '"+cHoraF2 +"' "
		cQuery += "   and JBL_MODALI not in (' ','01') "
		cQuery += "   and D_E_L_E_T_ = ' ' "
		
		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TRBJBL", .F., .F. )
		TCSetField( "TRBJBL", "QUANT", "N", 10, 0 )
		
		TRBJBL->( dbEval( {|| lRet := lRet .or. TRBJBL->QUANT > 0 } ) )
		TRBJBL->( dbCloseArea() )
		dbSelectArea("JA2")
		
		if !lRet .and. lEscDia
			cQuery := "select count(*) QUANT "
			cQuery += "  from "
			cQuery += RetSQLName("JAS") + " JAS "
			cQuery += " where JAS_FILIAL = '"+xFilial("JAH")+"' "
			cQuery += "   and JAS_ESCDIA = '1' "
			cQuery += "   and JAS.D_E_L_E_T_ <> '*' "
			if lMySQL
				cQuery += "   and Concat( JAS_CODCUR, JAS_CODDIS ) in ('"+cCurso1+cDiscip1+"','"+cCurso2+cDiscip2+"') "
			elseif lMSSQL
				cQuery += "   and JAS_CODCUR + JAS_CODDIS in ('"+cCurso1+cDiscip1+"','"+cCurso2+cDiscip2+"') "
			else
				cQuery += "   and JAS_CODCUR || JAS_CODDIS in ('"+cCurso1+cDiscip1+"','"+cCurso2+cDiscip2+"') "
			endif
			
			cQuery := ChangeQuery( cQuery )
			dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
			TCSetField( cArqTrb, "QUANT", "N", 10, 0 )
			
			lRet := (cArqTrb)->QUANT > 0
			(cArqTrb)->( dbCloseArea() )
		endif
	endif
endif

RestArea( aArea )
                  
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060EXBOL     ³ Autor ³ Marcos Cesar    ³ Data ³ 03/04/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exclui os boletos em aberto se a grade foi alterada.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := AC060EXBOL(ExpC1,ExpC2,ExpC3,ExpC4,ExpC5)         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : RA do aluno                                        ³±±
±±³          ³ ExpC2 : Codigo do curso vigente                            ³±±
±±³          ³ ExpC3 : Periodo Letivo                                     ³±±
±±³          ³ ExpC4 : Habilitacao                                        ³±±
±±³          ³ ExpC5 : Turma                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 := Indica se gera todas as parcelas (.T.) ou somente ³±±
±±³          ³          a primeira.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function AC060EXBOL(cNumRA, cCursoExc, cPerLetExc, cHabiliExc, cTurmaExc)
Local aAreaJBE   := JBE->(GetArea())
Local aAreaSE1   := SE1->(GetArea())
Local cNrDoc     := cCursoExc + cPerLetExc
Local cQuery     := ""
Local lGeraTodas := .F.
Local cArqTrb    := CriaTrab(,.F.)
Local cMVACTVENC := GetMV( "MV_ACTVENC" )

if aPrefixo == nil
	aPrefixo := ACPrefixo()
endif

JBE->(dbSetOrder(3))
if JBE->( !dbSeek( xFilial("JBE")+"1"+cNumRA+cCursoExc+cPerLetExc+cHabiliExc+cTurmaExc) ) .and.; 
   JBE->( !dbSeek( xFilial("JBE")+"2"+cNumRA+cCursoExc+cPerLetExc+cHabiliExc+cTurmaExc) ) .and.;
   JBE->( !dbSeek( xFilial("JBE")+"5"+cNumRA+cCursoExc+cPerLetExc+cHabiliExc+cTurmaExc) ) .and.;
   JBE->( !dbSeek( xFilial("JBE")+"6"+cNumRA+cCursoExc+cPerLetExc+cHabiliExc+cTurmaExc) ) .and.;
   JBE->( !dbSeek( xFilial("JBE")+"7"+cNumRA+cCursoExc+cPerLetExc+cHabiliExc+cTurmaExc) ) .and.;
   JBE->( !dbSeek( xFilial("JBE")+"4"+cNumRA+cCursoExc+cPerLetExc+cHabiliExc+cTurmaExc) ) .and.;
   JBE->( !dbSeek( xFilial("JBE")+"8"+cNumRA+cCursoExc+cPerLetExc+cHabiliExc+cTurmaExc) ) 
	
	Return .F.
	
endif

cQuery := "select R_E_C_N_O_ REC "
cQuery += "  from " + RetSqlName("SE1") + " SE1 "
cQuery += " where E1_FILIAL  = '" + xFilial("SE1") + "' "
cQuery += "   and E1_NUMRA   = '" + cNumRA + "' "
cQuery += "   and E1_NRDOC   like '" + cNrDoc + "%' "
cQuery += "   and E1_VALOR   = E1_SALDO "
cQuery += "   and E1_PORTADO = ' ' "
cQuery += "   and D_E_L_E_T_ <> '*' "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cArqTrb, .F., .F. )
TCSetField( cArqTrb, "REC", "N", 10, 0 )

( cArqTrb )->( dbGoTop() )

While ( cArqTrb )->( !eof() )
	SE1->( dbGoTo( ( cArqTrb )->REC ) )
	If SE1->E1_VENCTO < dDataBase .And. cMVACTVENC <> "1"
		( cArqTrb )->( dbSkip() )
		Loop
	EndIf
	If ACCanExBol() .or. JBE->JBE_ATIVO == "4" .or. JBE->JBE_ATIVO == "6" .or. JBE->JBE_ATIVO == "7" .or. JBE->JBE_ATIVO == "8"
		lGeraTodas := AC060ATBOL( cNumRA, cCursoExc, cPerLetExc, cHabiliExc ,cTurmaExc )
		AC060LimpB()
		RecLock("SE1", .F.)
		SE1->( dbDelete() )
		SE1->( msUnLock() )
	EndIF
	( cArqTrb )->( dbSkip() )
EndDo

( cArqTrb )->( dbCloseArea() )
dbSelectArea("JA2")

JBE->( RestArea(aAreaJBE) )
SE1->( RestArea(aAreaSE1) )

Return lGeraTodas


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060ATBOL     ³ Autor ³ Marcos Cesar    ³ Data ³ 04/04/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exclui os boletos em aberto se a grade foi alterada.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := AC060ATBOL(ExpC1,ExpC2,ExpC3,ExpC4,ExpC5)         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : RA do aluno                                        ³±±
±±³          ³ ExpC2 : Codigo do curso vigente                            ³±±
±±³          ³ ExpC3 : Periodo Letivo                                     ³±±
±±³          ³ ExpC4 : Habilitacao                                        ³±±
±±³          ³ ExpC5 : Turma                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 := Indica se gera todas as parcelas (.T.) ou somente ³±±
±±³          ³          a primeira.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function AC060ATBOL(cNumRA, cCursoExc, cPerLetExc, cHabiliExc, cTurmaExc)
Local aAreaJC7   := JC7->( GetArea() )
Local aDiscip    := {}
Local cDiscExc   := ""
Local lGeraTodas := .F.
Local nParcela   := 0
Local nTamanho   := TamSX3("JBE_CODCUR")[1] + TamSX3("JBE_PERLET")[1]
Local nDisc      := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o numero da parcela.                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Val(SE1->E1_PARCELA) == 0
	if GetMV("MV_1DUP") == "1"
		nParcela := ASC(SE1->E1_PARCELA)-55
	Else
		nParcela := ASC(SE1->E1_PARCELA)-64
	EndIf
Else
	nParcela := Val(SE1->E1_PARCELA)
EndIf

lGeraTodas := If(nParcela > 1, .T., lGeraTodas)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna a parcela no JBE ou JC7.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cDiscExc := Substr(SE1->E1_NRDOC, nTamanho + 1, TamSX3("JC7_DISCIP")[1])

If Empty(cDiscExc)
	RecLock("JBE", .F.)
	JBE->JBE_BOLETO := Substr(JBE->JBE_BOLETO,1,nParcela - 1) + " " + Substr(JBE->JBE_BOLETO, nParcela + 1)
	JBE->(MsUnLock())
Else
	If ExistBlock("ACEXCDP") .And. SE1->E1_PREFIXO $ aPrefixo[__ADA] + "/" + aPrefixo[__TUT] + "/" + aPrefixo[__DEP]
		aDiscip := U_ACEXCDP(SE1->E1_NRDOC)
	Else
		Aadd(aDiscip, cDiscExc)
	EndIf
	
	For nDisc := 1 To Len(aDiscip)
		JC7->(dbSetOrder(1))
		JC7->(dbSeek(xFilial("JC7") + cNumRA + cCursoExc + cPerLetExc + cHabiliExc + cTurmaExc + aDiscip[nDisc]))
		
		While JC7->JC7_FILIAL == xFilial("JC7") .And. JC7->JC7_NUMRA  == cNumRA .And. JC7->JC7_CODCUR == cCursoExc .And. JC7->JC7_PERLET == cPerLetExc .And. JC7->JC7_HABILI == cHabiliExc .And. JC7->JC7_TURMA  == cTurmaExc .And. JC7->JC7_DISCIP == aDiscip[nDisc] .And. ! JC7->(Eof())
			RecLock("JC7", .F.)
			JC7->JC7_BOLETO := Substr(JC7->JC7_BOLETO,1,nParcela - 1) + " " + Substr(JC7->JC7_BOLETO, nParcela + 1)
			JC7->(MsUnLock())
			JC7->(dbSkip())
		EndDo
	Next nDisc
EndIf

JC7->( RestArea( aAreaJC7 ) )

Return lGeraTodas

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060DtEsp  ³ Autor ³ Rafael Rodrigues   ³ Data ³ 01/08/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se existe conflito de datas especificas entre as  ³±±
±±³          ³ duas disciplinas passadas como parametro.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC060DtEsp( cDiscip1, cDiscip2, cDiaSem, cCurso1, cTurma1, cPerLet1, cHabili1, cItem )

Local aData     := {}
Local aData2    := {}
Local nVolt     := 0
Local nVolt2    := 0
Local aDiscip   := {}
Local lRet      := .T.
Local cQuery	:= ""                                      
Local cArqTrb   := CriaTrab(,.F.)
Local lDtEspec1  := .F.
Local lDtEspec2  := .F.

Default cCurso1  := ""
Default cTurma1  := ""
Default cPerLet1 := ""
Default cHabili1 := ""
Default cItem	:= ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica o Curso selecionado em Outras Grades, adicionando as datas específicas do mesmo no Array para posterior validação.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !Empty(cCurso1)      
	//seleciona as aulas especificas da disciplina 1
	cQuery := " SELECT JD2_CODCUR,JD2_PERLET, JD2_HABILI,JD2_DIASEM, JD2_DATA, JD2_HORA1, JD2_HORA2, JD2_CODDIS, JD2_ITEM "
	cQuery += " FROM " + RetSqlName("JD2") 
	cQuery += " WHERE JD2_FILIAL = '" + xFilial("JD2") + "' "  
	cQuery += " AND JD2_CODCUR = '" + cCurso1 + "' "
	cQuery += " AND JD2_PERLET = '" + if(Empty(cPerLet1),cPerLet,cPerLet1) + "' " 
	cQuery += " AND JD2_HABILi = '" + if(Empty(cHabili1),cHabilitacao,cHabili1) + "' " 	
	cQuery += " AND JD2_TURMA = '" + if(Empty(cTurma1),cTurma,cTurma1) + "' " 	
	cQuery += " AND JD2_DIASEM = '" + cDiaSem + "' " 
	cQuery += " AND JD2_CODDIS = '" + cDiscip1 + "' "	
	cQuery += " AND D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	if Select(cArqTrb) > 0
		(cArqTrb)->( dbCloseArea() )
	endif
	
	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cArqTrb, .F., .F. )	
	
	While (cArqTrb)->( !Eof() )
		lDtEspec1 := .T.
		aAdd(aData, { (cArqTrb)->JD2_CODCUR, (cArqTrb)->JD2_DIASEM, (cArqTrb)->JD2_DATA, (cArqTrb)->JD2_HORA1, (cArqTrb)->JD2_HORA2, (cArqTrb)->JD2_CODDIS })
		(cArqTrb)->( dbSkip() )
	end
    
	(cArqTrb)->(DBCloseArea())

	//seleciona as aulas especificas da disciplina 2
	cQuery := " SELECT JD2_CODCUR,JD2_PERLET, JD2_HABILI,JD2_DIASEM, JD2_DATA, JD2_HORA1, JD2_HORA2, JD2_CODDIS, JD2_ITEM "
	cQuery += " FROM " + RetSqlName("JD2") 
	cQuery += " WHERE JD2_FILIAL = '" + xFilial("JD2") + "' "  
	cQuery += " AND JD2_CODCUR = '" + cCurso1 + "' "
	cQuery += " AND JD2_PERLET = '" + if(Empty(cPerLet1),cPerLet,cPerLet1) + "' " 
	cQuery += " AND JD2_HABILi = '" + if(Empty(cHabili1),cHabilitacao,cHabili1) + "' " 	
	cQuery += " AND JD2_TURMA = '" + if(Empty(cTurma1),cTurma,cTurma1) + "' " 	
	cQuery += " AND JD2_DIASEM = '" + cDiaSem + "' " 
	cQuery += " AND JD2_CODDIS = '" + cDiscip2 + "' "	
	cQuery += " AND D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	if Select(cArqTrb) > 0
		(cArqTrb)->( dbCloseArea() )
	endif
	
   	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), (cArqTrb), .F., .F. )	
	While (cArqTrb)->(!Eof())  
		lDtEspec2 := .T.
		aAdd(aData2, { (cArqTrb)->JD2_CODCUR, (cArqTrb)->JD2_DIASEM, (cArqTrb)->JD2_DATA, (cArqTrb)->JD2_HORA1, (cArqTrb)->JD2_HORA2, (cArqTrb)->JD2_CODDIS })
		(cArqTrb)->( dbSkip() )
	end
	(cArqTrb)->(DBCloseArea())
	     
	// Curso atual do aluno
	JD2->( dbSetOrder(1) ) 		
	If JD2->( dbSeek( xFilial("JD2")+cCurso+cPerLet+cHabilitacao+cTurma+cDiaSem+cItem ) )
		while ( !lDtEspec1 .or. !lDtEspec2 ) .and. JD2->( JD2_FILIAL+JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_DIASEM+JD2_ITEM ) == xFilial("JD2")+cCurso+cPerLet+cHabilitacao+cTurma+cDiaSem+cItem
			If lDtEspec1
				lDtEspec2 := .T. 		
				aAdd(aData2, { JD2->JD2_CODCUR, JD2->JD2_DIASEM, dtos(JD2->JD2_DATA), JD2->JD2_HORA1, JD2->JD2_HORA2, JD2->JD2_CODDIS })
			Else
				lDtEspec1 := .T.
				aAdd(aData, { JD2->JD2_CODCUR, JD2->JD2_DIASEM, dtos(JD2->JD2_DATA), JD2->JD2_HORA1, JD2->JD2_HORA2, JD2->JD2_CODDIS })			
			EndIf	
			JD2->( dbSkip() )
		End	
	EndIf
	
	for nVolt := 1 to Len(aData)
		for nVolt2 := 1 to Len(aData2)
			if aData[nVolt,2] == aData2[nVolt2,2] 
				if 	aData[nVolt,3] = aData2[nVolt2,3] .and. aData[nVolt,4] = aData2[nVolt2,4] .and. aData[nVolt,5] = aData2[nVolt2,5]
					aAdd( aDiscip, { aData2[nVolt2,1],aData2[nVolt2,2],aData2[nVolt2,3],aData2[nVolt2,4],aData2[nVolt2,5],aData2[nVolt2,6] } )
				endif
			endif
		next nVolt2
	next nVolt
	
	if Len(aDiscip) > 0 .or. ( Len(aData2) == 0 .and. Len(aData) == 0 )
		lRet := .F.
	ElseIf !lDtEspec1 .or. !lDtEspec2
		lRet := .F.
	Else	
		lRet := .T.
	endif 	
	
else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³No caso de não haver Outras Grades efetua a validação padrão  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//Curso onde não existe a outra Grade Curricular
	//SubTurmas
	JD2->( dbSetOrder(1) )
	JD2->( dbSeek( xFilial("JD2")+cCurso+cPerLet+cHabilitacao+cTurma+cDiaSem+cItem ) )
	while JD2->( JD2_FILIAL+JD2_CODCUR+JD2_PERLET+JD2_HABILI+JD2_TURMA+JD2_DIASEM+JD2_ITEM ) == xFilial("JD2")+cCurso+cPerLet+cHabilitacao+cTurma+cDiaSem+cItem
		if Alltrim(JD2->JD2_CODDIS) == Alltrim(cDiscip1)
			aAdd(aData, { JD2->JD2_CODCUR, JD2->JD2_DIASEM, JD2->JD2_DATA, JD2->JD2_HORA1, JD2->JD2_HORA2, JD2->JD2_CODDIS,;
			JD2->JD2_CODLOC, JD2->JD2_CODPRE, JD2->JD2_ANDAR, JD2->JD2_CODSAL })
		endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³cDiscip2 -> Marca na MSelect, pega os dados das Disciplinas que possuem a Marca³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if Alltrim(JD2->JD2_CODDIS) == Alltrim(cDiscip2)
			aAdd(aData2, { JD2->JD2_CODCUR, JD2->JD2_DIASEM, JD2->JD2_DATA, JD2->JD2_HORA1, JD2->JD2_HORA2, JD2->JD2_CODDIS,;
			JD2->JD2_CODLOC, JD2->JD2_CODPRE, JD2->JD2_ANDAR, JD2->JD2_CODSAL })
		endif
		JD2->( dbSkip() )
	end
	//Compatibiliza valores dos Arrays verificando se existem ocorrências de Horários Datas Locais idênticos
	for nVolt := 1 to Len(aData)
		for nVolt2 := 1 to Len(aData2)
			if aData[nVolt,2] == aData2[nVolt2,2]
				if 	aData[nVolt,3] = aData2[nVolt2,3] .and. aData[nVolt,4] = aData2[nVolt2,4] .and. aData[nVolt,5] = aData2[nVolt2,5]
					aAdd( aDiscip, { aData2[nVolt2,1],aData2[nVolt2,2],aData2[nVolt2,3],aData2[nVolt2,4],aData2[nVolt2,5],aData2[nVolt2,6] } )
				endif
			endif
		next nVolt2
	next nVolt
	
	if Len(aDiscip) > 0 .or. ( Len(aData2) == 0 .and. Len(aData) == 0 )
		lRet := .T.
	Else
		lRet := .F.
	endif
	
endif        

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC060LimpBºAutor  ³Rafael Rodrigues    º Data ³  20/Out/03  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Limpa os campos JBE_BOLETO e JC7_BOLETO referentes aos      º±±
±±º          ³titulos excluidos.                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC060LimpB()
Local nParc

if Val(SE1->E1_PARCELA) == 0
	if GetMV("MV_1DUP") == "1"
		nParc := ASC(SE1->E1_PARCELA)-55
	else
		nParc := ASC(SE1->E1_PARCELA)-64
	endif
else
	nParc := Val(SE1->E1_PARCELA)
endif

if SE1->E1_PREFIXO $ aPrefixo[__ADA]+"/"+aPrefixo[__DEP]+"/"+aPrefixo[__TUT]+"/"+aPrefixo[__DIS]
	if ExistBlock("AC680DP")
		JC7->( dbSetOrder(1) )
		JBA->( dbSetOrder(1) )
		JBA->( dbSeek( xFilial("JBA") + Subs( SE1->E1_NRDOC, TamSX3("JBE_CODCUR")[1]+TamSX3("JBE_PERLET")[1]+1, TamSX3("JBA_COD")[1] ) ) )
		while JBA->( !eof() ) .and. JBA->( JBA_FILIAL + JBA_COD ) == xFilial("JBA") + Subs( SE1->E1_NRDOC, TamSX3("JBE_CODCUR")[1]+TamSX3("JBE_PERLET")[1]+1, TamSX3("JBA_COD")[1] )
			JC7->( dbSeek( xFilial("JC7") + JBE->( JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA ) + JBA->JBA_CODDIS ) )
			while JC7->( !eof() ) .and. JC7->( JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_PERLET+JC7_HABILI+JC7_TURMA+JC7_DISCIP ) == xFilial("JC7") + JBE->( JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA ) + JBA->JBA_CODDIS
				RecLock( "JC7", .F. )
				JC7->JC7_BOLETO := Subs( JC7->JC7_BOLETO, 1, nParc - 1 ) + " " + Subs( JC7->JC7_BOLETO , nParc + 1 )
				JC7->( msUnlock() )
				
				JC7->( dbSkip() )
			end
			JBA->( dbSkip() )
		end
	else
		JC7->( dbSetOrder(1) )
		JC7->( dbSeek( xFilial("JC7") + JBE->( JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA ) + Subs( SE1->E1_NRDOC, TamSX3("JBE_CODCUR")[1]+TamSX3("JBE_PERLET")[1]+1, TamSX3("E1_NRDOC")[1] ) ) )
		while JC7->( !eof() ) .and. JC7->JC7_FILIAL + JC7->JC7_NUMRA + JC7->JC7_CODCUR + JC7->JC7_PERLET + JC7->JC7_HABILI + JC7->JC7_TURMA + alltrim(JC7->JC7_DISCIP) == xFilial("JC7") + JBE->JBE_NUMRA + JBE->JBE_CODCUR + JBE->JBE_PERLET + JBE->JBE_HABILI + JBE->JBE_TURMA + alltrim(Subs(SE1->E1_NRDOC, TamSX3("JBE_CODCUR")[1] + TamSX3("JBE_PERLET")[1]+1, TamSX3("E1_NRDOC")[1]))
			RecLock( "JC7", .F. )
			JC7->JC7_BOLETO := Subs( JC7->JC7_BOLETO, 1, nParc - 1 ) + " " + Subs( JC7->JC7_BOLETO , nParc + 1 )
			JC7->( msUnlock() )
			
			JC7->( dbSkip() )
		end
	endif
else
	RecLock( "JBE", .F. )
	JBE->JBE_BOLETO := Subs( JBE->JBE_BOLETO, 1, nParc - 1 ) + " " + Subs( JBE->JBE_BOLETO , nParc + 1 )
	JBE->( msUnlock() )
endif

Return


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³AC060AEBar  ³ Autor ³ Rafael Rodrigues     ³ Data ³ 27/05/04  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Definicao da Enchoice Bar do dialogo de Aprov. de Estudos    	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ACAA060	        										    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AC060AEBar( oDlg )

Local oBar
Local oBtnOk
Local oBtnCancel

DEFINE BUTTONBAR oBar SIZE 25,25 3D TOP OF oDlg

DEFINE BUTTON 				RESOURCE "S4WB008N" 		OF oBar GROUP ACTION Calculadora() 	TOOLTIP STR0124		// Calc
DEFINE BUTTON 				RESOURCE "S4WB009N" 		OF oBar 	  ACTION Agenda() 		TOOLTIP STR0125		// Agenda
DEFINE BUTTON 				RESOURCE "S4WB010N" 		OF oBar 	  ACTION OurSpool() 	TOOLTIP STR0126		// Spool
DEFINE BUTTON 				RESOURCE "S4WB016N" 		OF oBar GROUP ACTION HelProg()		TOOLTIP STR0127		// Help
DEFINE BUTTON oBtnOk 		RESOURCE "OK" 				OF oBar GROUP ACTION oDlg:End()  	TOOLTIP STR0128		// Ok
DEFINE BUTTON oBtnCancel 	RESOURCE "CANCEL" 			OF oBar GROUP ACTION oDlg:End()  	TOOLTIP "Cancelar"		// Cancelar

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX  ºAutor  ³Flavia Monzano      º Data ³ 30/06/2004  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que adiciona a nova situacao da disciplina		  º±±
±±º			 | "Dispensado por Competencia Adquirida" no 				  º±±
±±º			 | dicionario de dados.                                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAA060                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX()
Local aArea :=  GetArea()

dbSelectArea( "SX5" )
dbSetOrder( 1 )

//Ajusta SX5
if !dbseek( xFilial("SX5") + "F3" +  "011" )
	
	RecLock( "SX5", .T. )
	
	SX5->X5_FILIAL := xFilial("SX5")
	SX5->X5_TABELA := "F3"
	SX5->X5_CHAVE := "011"
	SX5->X5_DESCRI := "DISPENSADO POR COMPETENCIA ADQUIRIDA"
	SX5->X5_DESCSPA := "EXIMIDO POR CONOCIMIENTO ADQUIRIDO"
	SX5->X5_DESCENG := "STUDENT HOLDING EXTRA CREDITS"
	
	MsUnlock()
	
endif

//Ajusta SXB
dbSelectArea( "SXB" )
SXB->( dbSetOrder( 1 ) )

//Acrescenta retorno de Descricao da Disciplina
if SXB->( !dbSeek("J16   502") )
	RecLock("SXB",.T.)
	SXB->XB_ALIAS 	:= "J16"
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "02"
	SXB->XB_COLUNA	:= "02" 
	SXB->XB_DESCRI	:= "Descricao"
	SXB->XB_CONTEM	:= "JAE->JAE_DESC" 
	SXB->( msUnlock() )
endif

RestArea( aArea )

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AC060FilOurGr º Autor ³ Gustavo Henrique º Data ³  04/01/05 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Refaz o array de cursos de outras grades conforme a selecao º±±
±±º          ³ do tipo do curso: 1=Todos os cursos; 2=Pool de disciplinas  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPA1 - Array com os cursos de outras grades curriculares   º±±
±±º          ³ EXPO2 - Objeto do listbox dos cursos de outras grades       º±±
±±º          ³ EXPO3 - Objeto do combo box de selecao do filtro            º±±
±±º          ³ EXPO4 - Objeto do dialogo de outras grades                  º±±
±±º          ³ EXPN5 - Opcao da ACmBrowse                                  º±±
±±º          ³ EXPO6 - Objeto do objeto folder com as disciplinas dos      º±±
±±º          ³         cursos de outras grades.                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC060FilOutGr( oListCursos, oValid, oDlgOutros, nOpc, oFolderOutros, cDiscip, aHeaCamp )

Static cDisAnt
Static nItemAnt

Local nItemCbox := oValid:nAt
Local i
Local nVolt		:= 0
Local cText     := ""
Local aRet		:= {}

Default cDiscip := ""

if cDisAnt # cDiscip .or. nItemAnt # nItemCbox

	cDisAnt := cDiscip
	nItemAnt := nItemCbox
	
	aListOutFil := {}
	CursorWait()
	
	// Filtra o array
	for i := 1 to len( aListOutGrd )
		// Filtra pelo tipo de curso
		if ( nItemCbox == 2 .and. Posicione("JAH",1,xFilial("JAH")+aListOutGrd[i,1], "JAH_TIPO") <> "006" )
			loop
		endif
		
		// Filtra pela disciplina
		if !Empty( cDiscip ) .and. !DisTemVaga( aListOutGrd[i,ascan(aHeaCamp,STR0053)], aListOutGrd[i,ascan(aHeaCamp,STR0059)], aListOutGrd[i,ascan(aHeaCamp,STR0105)], aListOutGrd[i,ascan(aHeaCamp,STR0055)], cDiscip )
			loop
		endif
		
		aAdd( aListOutFil, aClone( aListOutGrd[i] ) )
	next i
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa o array, caso esteja vazio.                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Len( aListOutFil ) > 0
	    aListOutFil := {}
		aAdd( aListOutFil, {	Space(TamSX3("JBK_CODCUR")[1]) ,;  // Codigo do Curso
		Space(TamSX3("JAH_DESC")[1])   ,;  // Descricao do Curso
		Space(TamSX3("JBK_PERLET")[1]) ,;  // Codigo do Periodo Letivo
		Space(TamSX3("JAH_TURNO")[1])  ,;  // Codigo do Turno
		Space(TamSX3("JAH_DTURNO")[1]) ,;  // Descricao do Turno
		Space(TamSX3("JBK_TURMA")[1])  ,;  // Turma
		Space(TamSX3("JAH_UNIDAD")[1]) ,;  // Codigo da Unidade
		Space(TamSX3("JAH_DUNID")[1]) ,;  // Descricao da Unidade
		Space(TamSX3("JBK_HABILI")[1]) ,;  // Codigo da Habilitacao
		Space(TamSX3("JDK_DESC")[1])})    // Descricao da Habilitacao
		if lOutGrd
			aRet	:= ExecBlock("OUTGRD060", .F., .F., { 1, aListOutFil } )  // Inicializa o array, caso esteja vazio.
			aListOutFil := aRet	
		endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ponto de entrada para adicionar os valores na matriz especifica  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if lOutGrd 
			oListCursos:SetArray( aListOutFil )
			cText	:= " { || { "
			for nVolt := 1 to len(aListOutFil[1])
				cText	+= " aListOutFil[oListCursos:nAt,"+alltrim(str(nVolt))+"], "
			next
			cText	:= substr(cText,1,len(cText)-2)+" }}  "
			oListCursos:bLine := &(cText)
		else
			oListCursos:SetArray( aListOutFil )
			oListCursos:bLine := { || {	aListOutFil[oListCursos:nAt,1]	,;	// Codigo do Curso
			aListOutFil[oListCursos:nAt,2]	,;	// Descricao do Curso
			aListOutFil[oListCursos:nAt,3]	,;	// Codigo do Periodo Letivo
			aListOutFil[oListCursos:nAt,4]	,;	// Codigo do Turno
			aListOutFil[oListCursos:nAt,5]	,;	// Descricao do Turno
			aListOutFil[oListCursos:nAt,6]	,;	// Turma
			aListOutFil[oListCursos:nAt,7]	,;	// Codigo da Unidade
			aListOutFil[oListCursos:nAt,8] ,;	// Descricao da Unidade		
			aListOutFil[oListCursos:nAt,9]	,;	// Codigo da Habilitacao
			aListOutFil[oListCursos:nAt,10]	}}	// Descricao da Habilitacao
			
		endif
		oListCursos:Refresh()
	Else	    
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ponto de entrada para adicionar os valores na matriz especifica  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if lOutGrd 
			oListCursos:SetArray( aListOutFil )
			cText	:= " { || { "
			for nVolt := 1 to len(aListOutFil[1])
				cText	+= " aListOutFil[oListCursos:nAt,"+alltrim(str(nVolt))+"], "
			next
			cText	:= substr(cText,1,len(cText)-2)+" }}  "
			oListCursos:bLine := &(cText)
		else
			oListCursos:SetArray( aListOutFil )
			oListCursos:bLine := { || {	aListOutFil[oListCursos:nAt,1]	,;	// Codigo do Curso
			aListOutFil[oListCursos:nAt,2]	,;	// Descricao do Curso
			aListOutFil[oListCursos:nAt,3]	,;	// Codigo do Periodo Letivo	
			aListOutFil[oListCursos:nAt,4]	,;	// Codigo do Turno
			aListOutFil[oListCursos:nAt,5]	,;	// Descricao do Turno
			aListOutFil[oListCursos:nAt,6]	,;	// Turma
			aListOutFil[oListCursos:nAt,7]	,;	// Codigo da Unidade
			aListOutFil[oListCursos:nAt,8] ,;   // Descricao da Unidade
			aListOutFil[oListCursos:nAt,9]	,;	// Codigo da Habilitacao
			aListOutFil[oListCursos:nAt,10]	} }	// Descricao da Habilitacao
		endif
			oListCursos:Refresh()
	EndIf
	
	If oFolderOutros # NIL
		oFolderOutros:SetOption(1)
	EndIf
	oListCursos:SetFocus()
	CursorArrow()
endif

Return .T.


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC060SelSu³ Autor ³ Robson Alves          ³ Data ³ 02/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Permite a selecao de sub-turmas, caso esse conceito esteja ³±±
±±³          ³em uso.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo Academico - Sigagac                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AC060SelSub()
Local cRet       := ""
Local cQuery     := ""
Local cAlias     := GetNextAlias()
Local aSubTurmas := {}
Local aHList     := {}
Local oNoMarked  := LoadBitmap( GetResources(),'LBNO'			)
Local oMarked	 := LoadBitmap( GetResources(),'LBOK'			)
Local nOpca      := 0
Local nA         := 0
Local oLbxSub, oDlg
Local lClose     := .F.             
Local lConfirm   := .T.

//-- Header do ListBox de Sub-Turmas.
Aadd( aHList, "" )
Aadd( aHList, Posicione('SX3', 2, 'JBL_SUBTUR', 'X3Titulo()') )

cQuery := "SELECT DISTINCT JBL_SUBTUR FROM " + RetSqlName("JBL")
cQuery += " WHERE JBL_FILIAL = '" + xFilial("JBL") + "' AND"
cQuery += " JBL_CODCUR = '" + cCurso + "' AND"
cQuery += " JBL_PERLET = '" + cPerLet + "' AND"
cQuery += " JBL_HABILI = '" + cHabilitacao + "' AND"
cQuery += " JBL_TURMA = '" + cTurma + "' AND"
cQuery += " JBL_SUBTUR <> ' ' AND"
cQuery += " D_E_L_E_T_ = ' '"
cQuery := ChangeQuery( cQuery )

dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )

If (cAlias)->( !Eof() )
	While (cAlias)->( !Eof() )
		//Aadd( aSubTurmas, { .F., (cAlias)->JBL_SUBTUR, (cAlias)->JBL_CODDIS, JAE->( Posicione("JAE", 1, xFilial("JAE") + (cAlias)->JBL_CODDIS, "JAE_DESC" ) ) } )
		Aadd( aSubTurmas, { .F., (cAlias)->JBL_SUBTUR } )
		(cAlias)->( dbSkip() )
	EndDo

	if ExistBlock("AC060FSb")
		aSubTurmas := ExecBlock("AC060FSb", .F., .F., {cCurso,cPerLet,cHabilitacao,cTurma,M->JA2_NUMRA,aSubTurmas})		
	EndIf
	 
	DEFINE MSDIALOG oDlg TITLE STR0154 FROM 132,69 TO 456,710 OF oMainWnd PIXEL //"Sub-Turmas Disponiveis"
	@ 20,010 TO 155,310  LABEL STR0153 OF oDlg PIXEL //"Selecione a Sub-Turma"
	@ 27,015 LISTBOX oLbxSub VAR cLbx1 FIELDS HEADER aHList[1],aHList[2] SIZE 289, 123 OF oDlg PIXEL ON DBLCLICK ( AC060Mark( @aSubTurmas, oLbxSub, @lClose ) )
	oLbxSub:SetArray( aSubTurmas )
	oLbxSub:bLine := { || {	Iif(aSubTurmas[oLbxSub:nAT,1 ], oMarked, oNoMarked ),;
	aSubTurmas[oLbxSub:nAT,2 ] } }
	//aSubTurmas[oLbxSub:nAT,3 ],;
	//aSubTurmas[oLbxSub:nAT,4 ] } }
	ACTIVATE MSDIALOG oDlg  ON INIT EnchoiceBar(oDlg,{|| If( AC060Ok( aSubTurmas ), ( nOpca:=1, oDlg:End() ), nOpca:=0 ) }, {|| nOpca:=0,lCOnfirm:=.F., oDlg:End() } ) CENTERED VALID lClose
	
	For nA := 1 To Len( aSubTurmas )
		If aSubTurmas[nA, 1]
			cRet := aSubTurmas[nA, 2]
			Exit
		EndIf
	Next nA
EndIf

Return( Iif(lConfirm,cRet,lConfirm) )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC060Mark ³ Autor ³ Robson Alves          ³ Data ³ 02/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Marca\Desmarca as sub-turmas.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo Academico - Sigagac                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AC060Mark( aArrayLbx, oLbx, lClose )
Local nA    := 0
Local lMark := !aArrayLbx[oLbx:nAT, 1]

For nA := 1 To Len( aArrayLbx )
	If aArrayLbx[nA, 1]
		aArrayLbx[nA, 1] := .F.
	EndIf
Next nA

If lMark
	aArrayLbx[oLbx:nAT, 1] := .T.
EndIf

lClose := lMark

oLbx:Refresh()

Return Nil
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AC060Ok     Autor ³ Robson Alves          ³ Data ³ 02/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validacao na confirmacao da tela de sub-turmas.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Modulo Academico - Sigagac                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AC060Ok( aSubTurmas )
Local lRet    := .T.
Local nA      := 0
Local nNoMark := 0
Local lNewRet := .T.

For nA := 1 To Len( aSubTurmas )
	If !aSubTurmas[nA, 1]
		nNoMark++
	EndIf
Next nA

If nNoMark == Len( aSubTurmas )
	MsgStop( STR0153 )//'Selecione uma Sub-Turma.'
	lRet := .F.
EndIf

//  Ponto de entrada para validacao do campo Sub-Turma, pode ser utilizado para validar a quantidade de vagas disponiveis.
If lRet .And. ExistBlock("AC060SUB")
	lNewRet := ExecBlock("AC060SUB", .F., .F., { aSubTurmas } )
	If ValType(lNewRet) == "L"
		lRet := lNewRet
	EndIf		
EndIf

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AC060UltSit   º Autor ³ WILKER VALLADARESº Data ³  15/08/05 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Traz a ultima situacao cursada na disciplina                º±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPc1 - Numero do RA                                        º±±
±±º          ³ EXPc2 - Codigo da Disciplina                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC060UltSit( cNumra, cDiscip, cCurso )
Local aRet    := {}
Local aArea   := If ( !Empty(Alias()) , GetArea() , JA2->( GetArea() )  )
Local cQuery  := ""
Local i       := 0
           
cQuery := " SELECT JC7_SITUAC, JC7_SITDIS FROM "+RetSqlName("JC7")
cQuery += " WHERE JC7_FILIAL = '"+ xFilial("JC7")+"'"
cQuery += "  AND JC7_NUMRA   = '"+ cNumra  +"'"
cQuery += "  AND JC7_DISCIP  = '"+ cDiscip +"'"
cQuery += "  AND JC7_CODCUR  = '"+ cCurso  +"'" 
cQuery += "  AND D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY R_E_C_N_O_ DESC "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "ULTSIT", .F., .F. )

While !ULTSIT->( Eof() )
	
	i++
	
	If i == 1
		AADD(aRet, { ULTSIT->JC7_SITUAC, ULTSIT->JC7_SITDIS } )
		Exit
	Else
		ULTSIT->( Dbskip )
	Endif
	
End

ULTSIT->( DbCloseArea() )
RestArea( aArea )

Return(aRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC060FilCrºAutor  ³Denis Dias          º Data ³  21/09/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Efetua filtros relacionados ao Curso Padrão na rotina de   º±±
±±º          ³ Alocação Alunos                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestão Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC060FilCr(aListCur,cCursoPdr,cNumRa,lTmpMatric,nOpc,cTipCur)
Local   cQuery     := ""
Local   cArqTrb    := CriaTrab(,.F.) // Cria Arquivo de trabalho Temporario
Local   nCont
Local   lFiltro    := .T. 			 // Após da seleção do Curso Padrão a função realiza um start na variável

Default cTipCur  := ""

// Tratamento do parametro cTipCur = ZZZ para não zerar a matriz aCursos, que causaria erro.
If Empty( cTipCur )
	aListCur := {}
ElseIf cTipCur == "ZZZ"
	cTipCur := ""
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄL¿
//³Função que retorna os Cursos Vigentes ativos verificando datas  ³
//³de matrícula etc.                                               ³
//³lFiltro - Variável lógica para validação de filtro durante busca³
//³por Curso Padrão.                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄLÙ
AC060GRCUR(cNumRa,lTmpMatric,nOpc,,lFiltro,,,,,,cCursoPdr)

if lTmpMatric
	cMatr := " matrícula "
else
	cMatr := " alteração "
endif

if !Len(aCursos) > 0                                             // Array sem filtros
	if Len(aListCur) > 0                                         // Array alimentado especificamente durante os filtros
		aListCur := ASort( aListCur,,, {|x,y| x[19] > y[19] } )    // durante a busca da rotina
		oListOpcao:SetArray(aListCur)
		oListOpcao:bLine := { || {	aListCur[oListOpcao:nAt,01],;	// Status
									aListCur[oListOpcao:nAt,14],;								// Ano Letivo
									aListCur[oListOpcao:nAt,20],;								// Periodo do ano
									aListCur[oListOpcao:nAt,02],;   							// Codigo do Curso
									aListCur[oListOpcao:nAt,03],; 								// Descricao
									aListCur[oListOpcao:nAt,04],; 								// Periodo Letivo
									aListCur[oListOpcao:nAt,17],; 								// Habilitacao
									aListCur[oListOpcao:nAt,18],; 								// Descricao
									aListCur[oListOpcao:nAt,05],; 								// Turno
									aListCur[oListOpcao:nAt,06],; 								// Descricao
									aListCur[oListOpcao:nAt,07],; 								// Turma
									aListCur[oListOpcao:nAt,10],;								// Codigo da Unidade
									aListCur[oListOpcao:nAt,11] }}   							// Descricao da Unidade
		oListOpcao:Refresh()
	else
		Aviso(STR0118,STR0145 + cMatr + STR0146,{"OK"})				// Curso Selecionado não possui Cursos Vigentes disponíveis para matrícula/alteração
		AC060GRCUR(cNumRa,lTmpMatric,nOpc) 						    // na consulta realizada ! Os Cursos Vigentes que permanecerão abaixo podem ou não fazer relação com o Curso Padrão em foco !
		aCursos := ASort( aCursos,,, {|x,y| x[19] > y[19] } )
		oListOpcao:SetArray(aCursos)
		oListOpcao:bLine := { || {	aCursos[oListOpcao:nAt,01],;	// Status
									aCursos[oListOpcao:nAt,14],;								// Ano Letivo
									aCursos[oListOpcao:nAt,20],;								// Periodo do ano
									aCursos[oListOpcao:nAt,02],;   								// Codigo do Curso
									aCursos[oListOpcao:nAt,03],; 								// Descricao
									aCursos[oListOpcao:nAt,04],; 								// Periodo Letivo
									aCursos[oListOpcao:nAt,17],; 								// Habilitacao
									aCursos[oListOpcao:nAt,18],; 								// Descricao
									aCursos[oListOpcao:nAt,05],; 								// Turno
									aCursos[oListOpcao:nAt,06],; 								// Descricao
									aCursos[oListOpcao:nAt,07],; 								// Turma
									aCursos[oListOpcao:nAt,10],;								// Codigo da Unidade
									aCursos[oListOpcao:nAt,11] }}   							// Descricao da Unidade
		oListOpcao:Refresh()
	endif
endif

dbSelectArea("JAF")
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A060GRVMQ ³ Autor ³ Wanderley Pereira      ³ Data ³22/08/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Grava na tab.SCP, a partir da tab de materias X disciplina, ³±±
±±³		     ³os materias e suas qtdes                                    ³±±
±±³		     ³Esta funcao apenas sera usada no projeto de Supletivo.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gestao Educacional                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/      

Function A060GRVMQ()
Local aCab	 := {}
Local aItem	 := {} 
Local nCount := 0
Local nSolic := GetSxeNum("SCP","CP_NUM")
Local cSeekJC7  := ''
Local cSeekJFK  := ''
Local cCurPad   := Posicione("JAH",1,xFilial("JAH")+cCurso,"JAH_CURSO")
Local aAux      := {}
Local nA        := 0
Local cVerCur   := ''
lMsErroAuto  := .F.


aCab:= {		{"CP_NUM"		,nSolic						,NIL},;
				{"CP_SOLICIT"	,M->JA2_NUMRA				,NIL},;    
				{"CP_EMISSAO"	,dDataBase      			,NIL}}
				


JC7->( dbSetOrder( 1 ) )
JFK->( dbSetOrder( 1 ) )

JC7->( dbSeek( cSeekJC7 := xFilial("JC7") + M->JA2_NUMRA + cCurso + cPerLet + cHabilitacao + cTurma ) )
While JC7->( !Eof() .And. JC7_FILIAL + JC7_NUMRA + JC7_CODCUR + JC7_PERLET + JC7_HABILI + JC7_TURMA == cSeekJC7 )
	cVerCur := Posicione("JAH",1,xFilial("JAH")+cCurso,"JAH_VERSAO")
	JFK->( dbSeek( cSeekJFK := xFilial("JFK") + cCurPad + cVerCur + cPerLet + JC7->JC7_DISCIP) )
	
	While JFK->( !Eof() .And. JFK_FILIAL + JFK_CURSO + JFK_VERSAO + JFK_PERLET + JFK_CODDIS == cSeekJFK )
		
		nCount ++

		SB1->( MsSeek( xFilial("SB1") + JFK->JFK_CODMAT ) )

		If ( nAscan := Ascan( aAux, {|x| x[2] == JFK->JFK_CODMAT } ) ) == 0
			Aadd( aAux, { STRZERO(nCount,2), SB1->B1_COD, SB1->B1_UM, JFK->JFK_QTDE, SB1->B1_LOCPAD } )
		Else
			aAux[nAscan, 4 ] += JFK->JFK_QTDE
		EndIf

		JFK->( dbSkip() )
	End

	JC7->( dbSkip() )
End

For nA := 1 To Len( aAux )
	Aadd(aItem, {	{"CP_ITEM"	    ,aAux[nA, 1]		,NIL},; 
					{"CP_PRODUTO"	,aAux[nA, 2]		,NIL},; 
					{"CP_UM"		,aAux[nA, 3]		,NIL},; 
					{"CP_QUANT"		,aAux[nA, 4]		,NIL},; 
					{"CP_LOCAL"		,aAux[nA, 5]		,NIL}})
Next nA

If !Empty( aItem )
	MSExecAuto({|x,y,z| mata105(x,y,z)},aCab,aItem,3) //Inclusao
EndIf

If lMsErroAuto
	MostraErro()
Else
	JBE->(dbSetOrder(1))
	If JBE->(dbSeek(xFilial("JBE") + M->JA2_NUMRA + cCurso + cPerLet + cHabilitacao + cTurma))
		RecLock("JBE", .F. )
			JBE->JBE_SLCMAT := nSolic
		JBE->( MsUnLock() )
	EndIF
Endif

Return            

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060DiExt    ³ Autor ³ Denis Dias       ³ Data ³ 04/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Permite ao usuario informar as disciplinas de outras uni-  ³±±
±±³          ³ versidades que sao equivalentes as disciplinas dispensadas.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAA060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/ 
Function AC060DiExt(cCodIns, cNomIns, cConceito, cAno, cNomDis, nNota, lNota, lConceito, lRet, lDispensa, cDesMCo, cTipCur, cDTipCu, lGeraConfl, nOper, cJustif, lAproveitamento, lMoviment, cCodDiscip, cNumra, cCurso, cPerlet, cHabili, cOper)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Declaracao de variaveis Locais³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aArea           := GetArea()
Local cSituacao       := ""
Local cDisciplina     := ""
Local cCargaH         := ""
Local cNomeDisciplina := ""
Local cAlias          := "JD1"
Local nOpcA           := 0
Local nOpc            := 3
Local lExclui         := Iif(nOpc == 3, .T., .F.)
Local nA              := 0
Local nX              := 0
Local nY              := 0
Local oDlgExt
Local cDiscip         := ""
Local cAluno          := ""
Local cLinhaOk        := ""
Local cTudoOk         := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados relacionados para posterior tratamento de Dispensa de Disciplinas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aHeaderAnt      := {}
Local aColsAnt        := {}
Local oGetExt

Local aInfo     	  := {}
Local aPosObj         := {}
Local aObjects        := {}
Local aSizeAut        := MsAdvSize()
Local aRotAnt         := {}

Local aGetsAnt   	  := {}
Local aTelaAnt   	  := {}

lDispensa := If( cOper == STR0176 .or. cOper == STR0177, .T., .F. ) //Dispensa Simples ou Dispensa por Aproveitamento de Estudos
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega definicoes de objetos para calculo automatico         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aObjects, { 200, 200, .T., .T. })
Aadd(aObjects, { 130, 130, .T., .T. })

aInfo   := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects, .T. )

if (JD1->(FieldPos("JD1_ITEM") ) > 0 .or. JD1->(FieldPos("JD1_NUMRA") ) > 0 )
	
	if lDispensa     // So gera em casos de Dispensa de Disciplinas
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Zera valores relacionados ao aRotina salvando-os em um array Temporário³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aRotAnt := aClone(aRotina)
		aRotina := {}
		aRotina := {{ STR0002, "", 0, 3 },;  // O Array aRotina foi redeclarado pois, a GetDados pega o Array aRotina
		{ STR0003, "", 0, 3 },;              // para montagem de permissão de digitação, caso contrário, a GetDados
		{ STR0003, "", 0, 3 },;              // só permitiria a visualização.
		{ STR0003, "", 0, 3 },;
		{ STR0003, "", 0, 3 },;
		{ STR0003, "", 0, 3 } }
		
		cLinhaOk := "Ac060LinEx()"   // Validacao da Linha da GetDados
		cTudoOk  := "Ac060LinEx()"
		
		cDisciplina     := cCodDiscip
		cNomeDisciplina := cNomDis
		cCargaH         := Posicione("JAE",1,xFilial("JAE")+cDisciplina,"JAE_CARGA")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Salva o aHeader e o aCols.                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aHeaderAnt := Aclone(aHeader)
		aColsAnt   := Aclone(aCols)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializa o aHeader e o aCols.                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aHeader := {}
		aCols   := {}
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta o aHeader do Arquivo JD1.                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SX3")
		DbSetOrder(1)
		dBSeek("JD1")
		
		While !Eof() .And. SX3->X3_ARQUIVO == "JD1"
			If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL .and. Alltrim(SX3->X3_CAMPO) != "JD1_FALTAS"
				Aadd(aHeader,{ alltrim( X3Titulo() ),;
				AllTrim(SX3->X3_CAMPO),;
				SX3->X3_PICTURE,;
				SX3->X3_TAMANHO,;
				SX3->X3_DECIMAL,;
				SX3->X3_VALID,;
				SX3->X3_USADO,;
				SX3->X3_TIPO,;
				SX3->X3_ARQUIVO,;
				SX3->X3_CONTEXT } )
			EndIf
			
			dbSelectArea("SX3")
			dbSkip()
		EndDo
		cAluno := Left(cNumra,TamSX3("JBE_NUMRA")[1])
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta o aCols do Arquivo JD1.                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa o Arquivo de Trabalho.                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("TR5")  // Arquivo de Trabalho JD1 - Disciplinas Externas
		dbSeek(cAluno + cCurso + cPerlet + Padr(cHabili,TamSX3("JBE_HABILI")[1]) + cDisciplina)
		
		If Found()
			While TR5->JD1_NUMRA == cAluno .And.;
				TR5->JD1_CODCUR == cCurso  .And.;
				TR5->JD1_PERLET == cPerlet .And.;
				TR5->JD1_HABILI == Padr(cHabili,TamSX3("JBE_HABILI")[1]) .And.;
				TR5->JD1_DISCIP == cDisciplina   .And. !Eof()
				Aadd(aCols, Array(Len(aHeader) + 1))
				For nX := 1 To Len(aHeader)
					if Alltrim(aHeader[nX][2]) == "TR5_ITEM" // Tratamento do novo campo Item na tabela JD1
						aCols[Len(aCols)][nX] := "01"
					ElseIf !Empty(FieldPos(aHeader[nX][2]))
						aCols[Len(aCols)][nX] := FieldGet(FieldPos(aHeader[nX][2]))
					EndIf
				Next nX
				aCols[Len(aCols)][Len(aHeader) + 1] := .F.
				dbSelectArea("TR5")
				dbSkip()
			EndDo
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Pesquisa o Arquivo JD1.                                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea(cAlias)
			dbSetOrder(2)
			dbSeek(xFilial(cAlias) + cAluno + cCurso + cPerlet + Padr(cHabili,TamSX3("JBE_HABILI")[1]) + cDisciplina)
			
			If Found()
				While JD1->JD1_FILIAL == xFilial()     .And.;
					JD1->JD1_NUMRA  == cAluno .And.;
					JD1->JD1_CODCUR == cCurso  .And.;
					JD1->JD1_PERLET == cPerlet .And.;
					JD1->JD1_HABILI == Padr(cHabili,TamSX3("JBE_HABILI")[1]) .And.;
					JD1->JD1_DISCIP == cDisciplina   .And. !Eof()
					Aadd(aCols, Array(Len(aHeader) + 1))
					For nX := 1 To Len(aHeader)
						If aHeader[nX][10] <> "V"
							aCols[Len(aCols)][nX] := FieldGet(FieldPos(aHeader[nX][2]))
						Elseif Alltrim(aHeader[nX][2]) == "JD1_ITEM" // Tratamento do novo campo Item na tabela JD1
							aCols[Len(aCols)][nX] := "01"
						Else
							aCols[Len(aCols)][nX] := CriaVar(AllTrim(aHeader[nX][2]))
						EndIf
					Next nX
					aCols[Len(aCols)][Len(aHeader) + 1] := .F.
					dbSelectArea(cAlias)
					dbSkip()
				EndDo
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicia o aCols, caso esteja em branco.                                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(aCols)
			Aadd(aCols, Array(Len(aHeader) + 1))
			
			For nY := 1 To Len(aHeader)
				if Alltrim(aHeader[nY][2]) == "JD1_ITEM" // Tratamento do novo campo Item na tabela JD1
					aCols[Len(aCols)][nY] := "01"
				Else
					aCols[1][nY] := CriaVar(aHeader[nY][2])
				Endif
			Next nY
			
			aCols[1][Len(aHeader) + 1] := .F.
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Dialog principal da Grade Curricular.                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DEFINE MSDIALOG oDlgExt TITLE STR0183 FROM aSizeAut[7],0 TO (aSizeAut[6]-120),(aSizeAut[5]-215) OF oMainWnd PIXEL // "Disciplinas equivalentes de outras instituicoes"
		@ 15,05 TO 85,392 LABEL "" OF oDlgExt PIXEL
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Codigo e Descricao do Curso.    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 025,008 SAY STR0181 SIZE  50,07 OF oDlgExt PIXEL  			// "Curso"
		@ 023,050 MSGET cCurso     SIZE  50,10 OF oDlgExt PIXEL WHEN .F.
		@ 023,100 MSGET Posicione("JAH",1,xFilial("JAH")+cCurso,"JAH_DESC") SIZE 287,10 OF oDlgExt PIXEL WHEN .F.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Codigo e Descricao da Disciplina. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 040,008 SAY STR0182 SIZE  50,07 OF oDlgExt PIXEL  			// "Disciplina"
		@ 038,050 MSGET cDisciplina      SIZE  50,10 OF oDlgExt PIXEL WHEN .F.
		@ 038,100 MSGET cNomeDisciplina  SIZE 287,10 OF oDlgExt PIXEL WHEN .F.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Carga horaria da Disciplina. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ 055,008 SAY STR0180    SIZE  50,07 OF oDlgExt PIXEL  			// "Carga Horaria"
		@ 053,050 MSGET cCargaH          SIZE  50,10 OF oDlgExt PIXEL WHEN .F.
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ GetDados para o usuario informar as disciplinas de outras instituicoes.  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oGetExt := MsGetDados():New(90,5,205,390,Iif(nOpc == 4,3,nOpc),"Ac060LinEx","Ac060LinEx","+JD1_ITEM",lExclui)
		
		ACTIVATE MSDIALOG oDlgExt ON INIT EnchoiceBar(oDlgExt, { || If(Obrigatorio(aGets,aTela) .And. oGetExt:TudoOk(), (nOpcA := 1, oDlgExt:End()), nOpcA := 0) }, { || oDlgExt:End() }) CENTERED
		
		If nOpcA == 1
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Pesquisa o Arquivo de Trabalho.                                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TR5->( dbSetOrder(1) )
			TR5->( dbSeek(cAluno + cCurso + cPerlet + Padr(cHabili,TamSX3("JBE_HABILI")[1]) + cDisciplina) )
			
			While TR5->JD1_NUMRA == cAluno .And.;
				TR5->JD1_CODCUR == cCurso  .And.;
				TR5->JD1_PERLET == cPerlet .And.;
				TR5->JD1_HABILI == Padr(cHabili,TamSX3("JBE_HABILI")[1]) .And.;
				TR5->JD1_DISCIP == cDisciplina   .And. !Eof()
				RecLock("TR5", .F.)
				dbDelete()
				MsUnLock()
				
				dbSelectArea("TR5")
				dbSkip()
			EndDo
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava o Arquivo de Trabalho.                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nA := 1 To Len(aCols)
				
				If aCols[nA][Len(aHeader) + 1]
					RecLock("TR5", .T.)
					TR5->JD1_NUMRA  := cAluno
					TR5->JD1_CODCUR := cCurso
					TR5->JD1_PERLET := cPerlet
					TR5->JD1_HABILI := Padr(cHabili,TamSX3("JBE_HABILI")[1])
					TR5->JD1_DISCIP := cDisciplina
					
					For nX := 1 To Len(aHeader)
						if Alltrim(aHeader[nX,2]) == "JD1_ITEM"
							TR5->JD1_ITEM := aCols[nA][nX] // Adiciona campo Item para composicao da chave unica
						elseif aHeader[nX,10] <> "V"
							TR5->( FieldPut(FieldPos(aHeader[nX][2]), aCols[nA][nX]) )
						endif
					Next nX
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Item deletado no aCols				  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					TR5->JD1_DELET := "D"
					
					TR5->( MsUnLock() )
					Loop
				EndIf
				
				RecLock("TR5", .T.)
				TR5->JD1_NUMRA  := cAluno
				TR5->JD1_CODCUR := cCurso
				TR5->JD1_PERLET := cPerlet
				TR5->JD1_HABILI := Padr(cHabili,TamSX3("JBE_HABILI")[1])
				TR5->JD1_DISCIP := cDisciplina
				
				For nX := 1 To Len(aHeader)
					if Alltrim(aHeader[nX,2]) == "JD1_ITEM"
						TR5->JD1_ITEM := aCols[nA][nX] // Adiciona campo Item para composicao da chave unica
					elseif aHeader[nX,10] <> "V"
						TR5->( FieldPut(FieldPos(aHeader[nX][2]), aCols[nA][nX]) )
					endif
				Next nX
				
				TR5->( MsUnLock() )
				
			Next nA
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Retorna o aHeader e o aCols anterior.                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aHeader := Aclone(aHeaderAnt)
			aCols   := Aclone(aColsAnt)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Retorna valor relativo ao aRotina³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aRotina := aClone(aRotAnt)
			lRet := .T.
		EndIf
	else
		Aviso(STR0118, STR0179, {"OK"}) // Atencao # A disciplina nao foi dispensada !
		lRet := .F.
	endif
endif

JD1->( dbCloseArea() )
dbSelectArea("JBE")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a area de trabalho anterior.                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aArea)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ Ac060LinEx   ³ Autor ³ Denis Dias        ³ Data ³ 05/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Consistencia na GetDados das Disciplinas externas quando   ³±±
±±³          ³ houver mudanca de linha.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ 				                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gestao Educacional                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Ac060LinEx()

Local lRet       := .T.
Local nPosNota   := Ascan(aHeader, { |x| AllTrim(x[2]) == "JD1_NOTA" })
Local nPosConcei := Ascan(aHeader, { |x| AllTrim(x[2]) == "JD1_CONCEI" })

If !GdDeleted(n) .And. Empty(aCols[n][nPosNota]) .And. Empty(aCols[n][nPosConcei])
	MsgAlert(STR0178)  // "É obrigatório informar a Nota ou Conceito da disciplina."	
	lRet := .F.
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³DisTemVagaºAutor  ³Alberto Deviciente  º Data ³  09/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se determinada disciplina possui vaga na turma     º±±
±±º          ³selecionada.                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function DisTemVaga( cCodCur, cPerLet, cHabili, cTurma, cDiscip )
Local aArea	:= GetArea()
Local lRet

cQuery := "select "
cQuery += "sum( JCE_LIVRE ) VAGAS "
cQuery += "from "
cQuery += RetSQLName("JCE")+" JCE, "
cQuery += RetSQLName("JBL")+" JBL "
cQuery += " where JCE_FILIAL = '"+xFilial("JCE")+"' and JCE.D_E_L_E_T_ = ' ' "
cQuery += "   and JBL_FILIAL = '"+xFilial("JBL")+"' and JBL.D_E_L_E_T_ = ' ' "
cQuery += "   and JCE_CODCUR = '" +cCodcur+ "' "
cQuery += "   and JCE_PERLET = '" +cPerLet+ "' "
cQuery += "   and JCE_HABILI = '" +cHabili+ "' "
cQuery += "   and JCE_TURMA  = '" +cTurma+ "' "
cQuery += "   and JCE_DISCIP = '" +cDiscip+ "' "
cQuery += "   and JBL_CODCUR = '" +cCodcur+ "' "
cQuery += "   and JBL_PERLET = '" +cPerLet+ "' "
cQuery += "   and JBL_HABILI = '" +cHabili+ "' "
cQuery += "   and JBL_TURMA  = '" +cTurma+ "' "
cQuery += "   and JBL_CODDIS = '" +cDiscip+ "' "
cQuery += "   and JCE_CODCUR = JBL_CODCUR "
cQuery += "   and JCE_PERLET = JBL_PERLET "
cQuery += "   and JCE_HABILI = JBL_HABILI "
cQuery += "   and JCE_TURMA  = JBL_TURMA "
cQuery += "   and JCE_DISCIP = JBL_CODDIS "
cQuery += "   and JCE_CODLOC = JBL_CODLOC "
cQuery += "   and JCE_CODPRE = JBL_CODPRE "
cQuery += "   and JCE_ANDAR  = JBL_ANDAR  "
cQuery += "   and JCE_CODSAL = JBL_CODSAL "

if Posicione("JAS",2,xFilial("JAS")+cCodCur+cPerLet+cHabili+cDiscip,"JAS_ESCDIA") == "1"
	cQuery += "   and JCE_DIASEM = JBL_DIASEM "
	cQuery += "   and JCE_HORA1  = JBL_HORA1 "
	cQuery += "   and JCE_HORA2  = JBL_HORA2 "
endif
	
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "JCE060", .F., .F. )

lRet := JCE060->VAGAS > 0

JCE060->( dbCloseArea() )

RestArea( aArea )

Return lRet

//
//
//
Static Function GetServ()
Local aRet		:= {}
Local cQuery	:= ""
Local aArea		:= GetArea()
Local cAlias	:= GetNextAlias()
Local cAlias2	:= GetNextAlias()

cQuery := "select JAR_CODCUR, JAR_PERLET, JAR_HABILI "
cQuery += "  from "+RetSQLName("JAR")+" JAR"
cQuery += " where JAR_FILIAL = '"+xFilial("JAR")+"' and D_E_L_E_T_ = ' '"
cQuery += "   and JAR_CODCUR = '"+cCurso+"'"
cQuery += "   and JAR_PERLET >= '"+cPerLet+"'"
if !Empty( cHabilitacao )
	cQuery += "   and JAR_HABILI = '"+cHabilitacao+"'"
endif
cQuery += " order by JAR_CODCUR, JAR_PERLET, JAR_HABILI"

cQuery := ChangeQuery( cQuery )
dbUseArea(.T., "TopConn", TCGenQry(,,cQuery),cAlias,.F.,.F.)

while (cAlias)->( !eof() )

	cQuery := " SELECT JI7_CODSER, JI7_DESSER, JI7_TIPO "
	cQuery += "   FROM "+RetSQLName("JI7")+" JI7 "
	cQuery += "  WHERE JI7_FILIAL = '"+xFilial("JI7")+"' "
	cQuery += "   AND D_E_L_E_T_ = ' ' "
	cQuery += " ORDER BY JI7_CODSER "

	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias2, .F., .F. )

    While (cAlias2)->( !eof() )
		/* Inclui servico de CURSO/MENSALIDADE */
		(cAlias)->( aAdd( aRet, Array(6) ) )
		aRet[len(aRet),1] := (cAlias)->JAR_PERLET == cPerLet .and. Posicione("JAH",1,xFilial("JAH")+cCurso,"JAH_VALOR") == "1"	// Marcado?
		aRet[len(aRet),2] := (cAlias2)->JI7_CODSER	// Codigo do servico
		aRet[len(aRet),3] := (cAlias2)->JI7_DESSER+" "+Alltrim( cCurso )+", "+cPerLet+if( !Empty(cHabilitacao), ", HABILITAÇÃO EM "+Upper(Alltrim(Posicione("JDK",1,xFilial("JDK")+cHabilitacao,"JDK_DESC"))), "")	// Descricao
		aRet[len(aRet),4] := !aRet[len(aRet),1]	// Pode desmarcar?
		aRet[len(aRet),5] := cCurso+cPerLet+cHabilitacao	// Chave
		aRet[len(aRet),6] := ACServPag( M->JA2_NUMRA, cCurso, cPerLet, cHabilitacao, (cAlias2)->JI7_CODSER, cCurso+cPerLet+cHabilitacao )
		
		(cAlias2)->(DBskip() )
    EndDo
	(cAlias2)->( DBCloseArea() )    
	
	(cAlias)->( dbSkip() )
end
(cAlias)->( dbCloseArea() )

RestArea( aArea )

Return aRet 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AC060EqTp4    º Autor ³ WILKER VALLADARESº Data ³  17/01/05 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verifica quais as disciplinas que serao dada a baixa caso   º±±
±±º          ³ o aluno esteja se matriculando em uma disciplina            º±±
±±º          ³ de equivalencia do tipo 4, ou seja, 1 disciplina matricula- º±±
±±º          ³ da dispensa n disciplinas em dp do aluno                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPc1 - Numero do RA                                        º±±
±±º          ³ EXPc2 - Codigo da Disciplina                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function AC060EqTp4( cNumra, aDiscip  )
Local cAlias   := Alias()  
Local nOrdAnt  := IndexOrd()
Local cQuery   := ""
Local aArea    := GetArea()
Local cCurso   := ""
Local cVersao  := ""
Local cBranco1 := Replicate(" ",TamSX3("JAH_CURSO")[1])
Local cBranco2 := Replicate(" ",TamSX3("JAH_VERSAO")[1])
Local dDataSis := iif( IsBlind(), date(), dDataBase )  // verificar se eh uma chamada da web
Local nInd     := 0                                                 
Local cCodcur  := ""
Local cPerlet  := ""
Local cHabili  := ""
Local cTurma   := ""              
Local cDiscip  := ""

cNumra := PadR( cNumra , TamSX3("JC7_NUMRA")[1] )

for nInd := 1 to len( aDiscip )

   cCodCur  :=  PadR( aDiscip[nInd][1], TamSX3("JC7_CODCUR")[1] ) 
   cPerlet  :=  PadR( aDiscip[nInd][2], TamSX3("JC7_PERLET")[1] ) 
   cHabili  :=  PadR( aDiscip[nInd][3], TamSX3("JC7_HABILI")[1] ) 
   cTurma   :=  PadR( aDiscip[nInd][4], TamSX3("JC7_TURMA")[1] ) 
   cDiscip  :=  PadR( aDiscip[nInd][5], TamSX3("JC7_DISCIP")[1] ) 

   cCurso   := Posicione("JAH",1,xFilial("JAH")+cCodCur,"JAH_CURSO")
   cVersao  := JAH->JAH_VERSAO                                        
                        
   cQuery := ""
   
	cQuery += " SELECT JC8_DISC2 "
	cQuery += " FROM " + RetSqlName("JC8")+ " JC8 "
	cQuery += " WHERE JC8_FILIAL = '" + xFilial("JC8") + "'"
	cQuery += " AND JC8_CURSO  in ( '"+ cCurso  + "', '" + cBranco1 + "') " // curso ou em branco
	cQuery += " AND JC8_VERSAO in ( '"+ cVersao + "', '" + cBranco2 + "') " // versao ou em branco
	cQuery += " AND JC8_DISC1  = '" + cDiscip + "'"
	cQuery += " AND JC8_TIPO = '4' "
	cQuery += " AND JC8_DATA1 <= '" + dtos( dDataSis ) + "'"
	cQuery += " AND JC8_DATA2 >= '" + dtos( dDataSis ) + "'"
	cQuery += " AND JC8.D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRYEQV", .F., .F. )
	
	While ! QRYEQV->( Eof() )
	
		JC7->( dbsetorder(1) )

	  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
 	  //³Caso exista a disciplina como tipo 4, baixar a mesma da JC7 do aluno³
	  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   if JC7->( dbseek( xFilial("JC7")+cNumra+cCodCur+cPerlet+cTurma+QRYEQV->JC8_DISC2 ) )
	   
	   	While ! JC7->( Eof() ) .AND. JC7->( JC7_FILIAL + JC7_NUMRA + JC7_CODCUR + JC7_PERLET + JC7_HABILI + JC7_TURMA + JC7_DISCIP ) == ( xFilial("JC7")+ cNumra +  cCodCur + cPerlet + cHabili + cTurma + cDiscip )
	   	   if Empty(JC7->JC7_DPBAIX)
	   	      if Reclock("JC7",.F.)
	   	         JC7->JC7_DPBAIX := "1" // DP baixada
	   	         JC7->( MsUnlock() )
	   	      endif
	   	   endif
	   	
	   	   JC7->( dbskip() )
	   	End
	   
	   endif
	   
		QRYEQV->( dbskip() )
	End
	
	QRYEQV->( dbclosearea() )
	
next nInd

Restarea(aArea)

dbselectarea(cAlias)
dbsetorder(nOrdAnt)

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VerifDP   ºAutor  ³Alberto Deviciente  º Data ³  07/02/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Query verifica se nos periodos anteriores para o Curso que º±±   
±±º          ³ o aluno esta cursando o campo (JAR_DEPREP) esta configuradoº±±
±±º          ³ como "DP" (1=Dependencia)                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VerifDP( cCodCur, cPerLet, cHabili )
Local aArea		:= GetArea()
Local cQuery 	:= ""
Local lRet

cQuery := "select count(*) DP "
cQuery += "from "
cQuery += RetSQLName("JAR")+" JAR, " 
cQuery += "where JAR_FILIAL  = '"+xFilial("JAR")+"' and JAR.D_E_L_E_T_ = ' ' "
cQuery += "  and JAR_CODCUR  = '" +cCodcur+ "' " 
cQuery += "  and JAR_PERLET <= '" +cPerLet+ "' "
cQuery += "  and (JAR_HABILI = '" +cHabili+ "' or JAR_HABILI = '" +Space(TamSX3("JAR_HABILI")[1])+ "') "  
cQuery += "  and JAR_DEPREP  = '1' " //Dependencia

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "JAR060", .F., .F. )

lRet := JAR060->DP > 0

JAR060->( dbCloseArea() )
           
RestArea( aArea )

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060MANCP    ³ Autor ³Alberto Deviciente| Data ³ 11/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Permite a Manutencao nas situacoes do Componente Curricular³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC060MANCP(ExpN2)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN2 = Opcao escolhida pelo usuario.                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ IBTA - Componentes Curriculares                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC060MANCP(nOpc, cCodDiscip)

Local cCompl    := " - "+If(lVisual,STR0003,If(lMatricula,STR0004,STR0005)) //"Visualizar"###"Matricular"###"Alterar"
Local nOpca     := 0
Local nInd		:= 0
Local cAlias 	:= "JI6"
Local aAreaAnt  := GetArea()
Local cCampos 	:= "JI6_COMP|JI6_DCOMPf|JI6_SITUAC|JI6_MEDFIM|JI6_MEDCON|JI6_CHREAL|JI6_CRREAL|JI6_ANOLET|JI6_PERIOD"	// Campos a serem exibidos na GetDados				
Local oDlgComp
Local aRotAnt	:= aClone( aRotina )
Local oSay
Local cItemCbox := "" 

Private oCombo
Private oGetdComp

aRotina := {{ STR0002, "AxPesqui"   , 0, 1 },;  	//"Pesquisar"
			{ STR0003, "AC060Manut" , 0, 2 },;  	//"Visualizar"
			{ STR0004, "AC060Manut" , 0, 3, 81 },; //"Matricular"
			{ STR0005, "AC060Manut" , 0, 4, 82 },; //"Alterar"
			{ STR0006, "AC060Manut" , 0, 5, 3 },;  //"Estorno"
			{ STR0007, "AC060LEGEN" , 0, 6 } }  	//"Legenda"

aHeader	:= {}
aCols	:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dialog de Manutencao da Situacao do Componente Curricular                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
DEFINE MSDIALOG oDlgComp TITLE STR0197+cCompl FROM 00,00 TO 392,788 PIXEL  //"Manutenção de Componente Curricular"
@ 12,05 TO 78,392 LABEL "" OF oDlgComp PIXEL

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ RA e Nome do Aluno ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 020,008 SAY STR0023 SIZE  50,07 OF oDlgComp PIXEL  			//"Aluno"
@ 018,053 MSGET M->JA2_NUMRA     SIZE  55,10 OF oDlgComp PIXEL WHEN .F.
@ 018,108 MSGET M->JA2_NOME      SIZE 282,10 OF oDlgComp PIXEL WHEN .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Codigo e Descricao do Curso. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 035,008 SAY STR0053 SIZE  50,07 OF oDlgComp PIXEL  			//"Curso"
@ 033,053 MSGET cCurso           SIZE  55,10 OF oDlgComp PIXEL WHEN .F.
@ 033,108 MSGET aDadosCurso[1]   SIZE 282,10 OF oDlgComp PIXEL WHEN .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Codigo e Descricao da Habilitacao. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 050,008 SAY STR0105          SIZE   50,07 OF oDlgComp PIXEL  //"Habilitação"
@ 048,053 MSGET cHabilitacao   SIZE   30,10 OF oDlgComp PIXEL WHEN .F.
@ 048,083 MSGET aDadosCurso[7] SIZE  307,10 OF oDlgComp PIXEL WHEN .F.   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o combo para alteracao na Situacao do aluno "JBE_ATIVO"               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSay := TSay():Create(oDlgComp)
oSay:cName := "oSay"
oSay:cCaption := STR0198+":" //"Ativo":
oSay:nLeft := 15
oSay:nTop := 128
oSay:nWidth := 160
oSay:nHeight := 17
oSay:lShowHint := .F.
oSay:lReadOnly := .F.
oSay:Align := 0
oSay:lVisibleControl := .T.
oSay:lWordWrap := .F.
oSay:lTransparent := .F.

oCombo := TComboBox():Create(oDlgComp)
oCombo:cName := "oCombo"
oCombo:cCaption := ""
oCombo:nLeft := 105
oCombo:nTop := 125
oCombo:nWidth := 150
oCombo:nHeight := 21
oCombo:lShowHint := .F.
oCombo:lReadOnly := Iif(lVisual,.T.,.F.)
oCombo:Align := 0   
oCombo:cVariable := "cItemCbox"
oCombo:bValid := {|| Aca060VSta() }
oCombo:bSetGet := {|u| If(PCount()>0,cItemCbox:=u,cItemCBox) }
oCombo:lVisibleControl := .T.
oCombo:aItems := { STR0199, STR0200 } //"1=Sim" ### "5=Formado"
cItemCBox := Posicione("JBE",1,xFilial("JBE")+M->JA2_NUMRA+cCurso+cPerlet+chabilitacao+cTurma,"JBE_ATIVO")
oCombo:nAt := aScan( oCombo:aItems, {|x| Left(x,1) == cItemCBox } )

dbSelectArea("SX3")
SX3->( DbGoTop() )
SX3->( DbSetOrder(1) )
SX3->( MsSeek(cAlias) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera o aHeader para os campos da GetDados   |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !Eof() .And. (X3_ARQUIVO == cAlias)                   

	If X3USO(X3_USADO) .And. cNivel >= X3_NIVEL .And. Trim(X3_CAMPO)$cCampos
		
		Aadd(aHeader,{ alltrim( X3Titulo() )	,;
		X3_CAMPO	,;
		X3_PICTURE	,;
		X3_TAMANHO	,;
		X3_DECIMAL	,;
		X3_VALID	,;
		X3_USADO	,;
		X3_TIPO		,;
		X3_ARQUIVO	,;
		X3_CONTEXT } )
		
	EndIf
	
	SX3->( dbSkip() )
	
Enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o aCols dos Componentes do curso  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
SX3->( DbGoTop() )
SX3->( DbSetOrder(1) )
SX3->( MsSeek(cAlias) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Varre tabela para alimentar o aCols ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JI6")			// Aluno x Comp. x Curso Vigente
JI6->( dbSetOrder( 1 ) )	// Ordem: JI6_FILIAL+JI6_NUMRA+JI6_CODCUR+JI6_COMP

if JI6->( dbSeek(xFilial("JI6")+M->JA2_NUMRA+cCurso) )
	While JI6->( !eof() .and. JI6->JI6_FILIAL+JI6->JI6_NUMRA+JI6->JI6_CODCUR == xFilial("JI6")+M->JA2_NUMRA+cCurso )
	   
		aAdd( aCols, Array( Len(aHeader)+1 ) )
	
		For nInd := 1 To Len(aHeader)
		
			if aHeader[nInd,10] == "V"
   				aCols[Len(aCols),nInd] := CriaVar( Alltrim(aHeader[nInd,2]) )			
  			else
				aCols[Len(aCols),nInd] := JI6->( FieldGet(FieldPos(Alltrim(aHeader[nInd,2]))) )
   			endif
		
		Next nInd
	    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atribui .F. para a coluna que determina se alinha do aCols esta deletada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aCols[Len(aCols),Len(aHeader)+1] := .F.
		
		JI6->( DbSkip() )
	End

Else
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria um linha do aCols em branco³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd( aCols, Array( Len(aHeader)+1 ) )  

	For nInd := 1 To Len(aHeader)
       	
        	aCols[Len(aCols),nInd] := CriaVar( Alltrim(aHeader[nInd,2]) )
		
	Next nInd
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atribui .F. para a coluna que determina se alinha do aCols esta deletada ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 	aCols[Len(aCols)][Len(aHeader)+1] := .F. 
 	
Endif 
    	
oGetdComp := MsGetDados():New(80,5,193,392,nOpc,,,,.F.,,,,Len(aCols)) 

Aca060When( oGetdComp )

ACTIVATE MSDIALOG oDlgComp CENTERED ON INIT EnchoiceBar(oDlgComp, {|| If(Obrigatorio(aGets,aTela) .And. oGetdComp:TudoOk(), (nOpca:=1,oDlgComp:End()),nOpca := 0)},{|| oDlgComp:End() })
	
If nOpcA == 1 			// Operacao de alteracao confirmada
   	lAtuJC7	:= .T. 		//(.T.) Indica que a tabela JC7 sera atualizada
	Begin Transaction
		AC060GRVCP(cItemCbox)
	End Transaction
Endif

JI6->( msUnlock() )

aRotina := aClone( aRotAnt )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna a area anterior.                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aAreaAnt)

Return Nil

/*/
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ AC060GRVCP³ Autor ³ Alberto Deviciente    ³ Data ³ 13/01/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava os dados da tela de Manutencao nas situacoes do        ³±±
±±³          ³ Componente Curricular.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ AC060GRVCP()			        		    				    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ IBTA - Componentes Curriculares 							    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/     
Function AC060GRVCP(cItemCbox)
Local lRet     	 	:= .T.	    	// Conteudo de retorno 
Local nInd     	 	:= 0			// Indexador de laco For/Next
Local nPosComp   := aScan( aHeader, { |x| Alltrim(x[2])=="JI6_COMP" } )
Local nPosSituac := aScan( aHeader, { |x| Alltrim(x[2])=="JI6_SITUAC" } )
Local nPosMedFim := aScan( aHeader, { |x| Alltrim(x[2])=="JI6_MEDFIM" } )
Local nPosMedCon := aScan( aHeader, { |x| Alltrim(x[2])=="JI6_MEDCON" } )
Local nPosChReal := aScan( aHeader, { |x| Alltrim(x[2])=="JI6_CHREAL" } )
Local nPosCrReal := aScan( aHeader, { |x| Alltrim(x[2])=="JI6_CRREAL" } )  
Local nPosAnoLet := aScan( aHeader, { |x| Alltrim(x[2])=="JI6_ANOLET" } )  
Local nPosPeriod := aScan( aHeader, { |x| Alltrim(x[2])=="JI6_PERIOD" } )  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Varre aCols considerando somente linhas validas  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nInd:=1 To Len(aCols)
	
	If JI6->( dbSeek( xFilial("JI6")+M->JA2_NUMRA+cCurso+aCols[nInd][nPosComp] ) )
		
		RecLock("JI6",.F.)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                
		//³Atualiza tabela JI6³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JI6->JI6_SITUAC   := aCols[nInd][nPosSituac] 
		JI6->JI6_MEDFIM   := aCols[nInd][nPosMedFim]
		JI6->JI6_MEDCON   := aCols[nInd][nPosMedCon]
		JI6->JI6_CHREAL   := aCols[nInd][nPosChReal]
		JI6->JI6_CRREAL	  := aCols[nInd][nPosCrReal]
		JI6->JI6_ANOLET	  := aCols[nInd][nPosAnoLet]
		JI6->JI6_PERIOD	  := aCols[nInd][nPosPeriod]
		
		JI6->( MsUnLock() )

    EndIf

Next nInd  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza na tabela JBE o campo JBE_ATIVO ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("JBE")
JBE->( dbSetOrder(1) ) //ORDEM: JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA  
JBE->( dbSeek( xFilial("JBE") + M->JA2_NUMRA + cCurso + cPerlet + chabilitacao + cTurma ) )

RecLock("JBE",.F.)
JBE->JBE_ATIVO   := Left( cItemCbox, 1 )   //Altualiza o JBE_ATIVO do aluno de acordo com a opcao escolhida no combo
JBE->( MsUnLock() )  
	
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACA060AtSitºAutor  ³Alberto Deviciente  ³ Data |16/01/06     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Se situacao alterada do componente for (7=Trancado ou       º±±
±±º          ³ 8=Dispensado ou 9=Cancelado ou A=A cursar), atualiza a      º±±
±±º          ³ tabela JC7 (JC7_SITUAC)                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ IBTA - Componentes Curriculares                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                
Function ACA060AtSit(cComp,cSitComp,cRa, cCodCur, cPeriod, cHabili, cTur) 
Local cDiscipCod := ""
Local aAreaAnt  := GetArea()   
                                                                         
Default cRa     := M->JA2_NUMRA
Default cCodCur := cCurso
Default cPeriod := cPerLet
Default cHabili := cHabilitacao
Default cTur    := cTurma
dbSelectArea("JAS")
JAS->( dbSetOrder(7) ) //ORDEM: JAS_FILIAL+JAS_CODCUR+JAS_PERLET+JAS_COMP+JAS_CODDIS
JAS->( dbSeek( xFilial("JAS") + cCodCur + cPeriod + cComp ) )
While JAS->( ! EoF() .and. xFilial("JAS") + cCodCur + cPeriod + cComp == JAS->JAS_FILIAL + JAS->JAS_CODCUR + JAS->JAS_PERLET + JAS->JAS_COMP )
	
	cDiscipCod := JAS->JAS_CODDIS                                       

	dbSelectArea("JC7")
	JC7->( dbSetOrder(1) )
	
	JC7->( dbSeek( xFilial("JC7") + cRa + cCodCur + cPeriod + cHabili + cTur + cDiscipCod ) )
	while JC7->( ! EoF() .and. xFilial("JC7") + cRa + cCodCur + cPeriod + cHabili + cTur + cDiscipCod == ; 
	JC7->JC7_FILIAL + JC7->JC7_NUMRA + JC7->JC7_CODCUR + JC7->JC7_PERLET + JC7->JC7_HABILI + JC7->JC7_TURMA + JC7->JC7_DISCIP)
		
		RecLock("JC7",.F.)
		if cSitComp == "7"
			JC7->JC7_SITDIS := "004" //TRANCADO
		elseif cSitComp == "8"
			JC7->JC7_SITDIS := "003" //DISPENSADO
		elseif cSitComp == "9"
			JC7->JC7_SITDIS := "009" //CANCELADO
		elseif cSitComp == "A"
			JC7->JC7_SITDIS := "010" //MATRICULADO
		endif
			
		JC7->JC7_SITUAC := cSitComp
		JC7->( MsUnLock() )
		
		JC7->( dbSkip() )
		
	enddo
    
    JC7->( dbCloseArea() )
    
	JAS->( dbSkip() )

enddo	

JAS->( dbCloseArea() )

RestArea(aAreaAnt)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACA060AtJI6ºAutor  ³Alberto Deviciente  ³ Data |20/01/06     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Faz a Verificacao e Atualizacao na Situacao do aluno no     º±±
±±º          ³ Componente na tabela JI6 (JI6_SITUAC)                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ IBTA - Componentes Curriculares                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACA060AtJI6(cCurso,cPerLet,cHabili,cNumra) 
Local aAreaAnt   	:= GetArea()
Local cCodComp	 	:= ""
Local cDiscip 	 	:= ""
Local nDisCursando 	:= 0 
Local nDisTrancada 	:= 0        
Local cSituacComp 	:= ""                 
Local nDisAprovado  := 0
Local nDisReprov    := 0
Local nDisReprovF   := 0
Local nDisReprovE   := 0

Default cNumra := M->JA2_NUMRA

cQuery := "SELECT "
cQuery += "DISTINCT JC7_NUMRA TRBCP_RA, "
cQuery += "JC7_CODCUR TRBCP_CODCUR, "
cQuery += "JC7_PERLET TRBCP_PERLET, "
cQuery += "JC7_HABILI TRBCP_HABILI, "
cQuery += "JAS_COMP TRBCP_COMP, "
cQuery += "JAS_CODDIS TRBCP_DISC, "
cQuery += "JC7_SITUAC TRBCP_SITUAC "
cQuery += "FROM "
cQuery += RetSQLName("JC7")+" JC7, "
cQuery += RetSQLName("JAS")+" JAS, "
cQuery += RetSQLName("JI6")+" JI6 "   
cQuery += "WHERE JC7_FILIAL = '"+xFilial("JC7")+"' AND JC7.D_E_L_E_T_ = ' ' "
cQuery += "  AND JAS_FILIAL = '"+xFilial("JAS")+"' AND JAS.D_E_L_E_T_ = ' ' " 	
cQuery += "  AND JI6_FILIAL = '"+xFilial("JI6")+"' AND JI6.D_E_L_E_T_ = ' ' " 	
cQuery += "  AND JC7_NUMRA  = '" +cNumra+ "' "
cQuery += "  AND JC7_CODCUR = '" +cCurso+ "' "
cQuery += "  AND JAS_CODCUR = JC7_CODCUR "
cQuery += "  AND JAS_PERLET = '" +cPerlet+ "' "
cQuery += "  AND JAS_PERLET = JC7_PERLET "
cQuery += "  AND JAS_HABILI = '" +cHabili+ "' "
cQuery += "  AND JAS_HABILI = JC7_HABILI "
cQuery += "  AND JAS_COMP   = JI6_COMP "
cQuery += "  AND JC7_DISCIP = JAS_CODDIS "
cQuery += "ORDER BY TRBCP_COMP"  

cQuery := ChangeQuery( cQuery )
dbUseArea(.T., "TopConn", TCGenQry(,,cQuery), "TRBCP", .F., .F. ) 

DbSelectArea("TRBCP")
TRBCP->(dbGoTop())       

While TRBCP->(!Eof()) .and. (cNumra+cCurso+cPerLet+cHabili == TRBCP->TRBCP_RA+TRBCP->TRBCP_CODCUR+TRBCP->TRBCP_PERLET+TRBCP->TRBCP_HABILI)
       
	cCodComp := TRBCP->TRBCP_COMP //Cod. Componente
	cDiscip  := TRBCP->TRBCP_DISC //Cod. Disciplina 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existe mais que uma disciplina relacionada ao mesmo Componente antes de alterar o Status do Componente³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JAS")
	JAS->( dbSetOrder(7) ) //ORDEM: JAS_FILIAL+JAS_CODCUR+JAS_PERLET+JAS_COMP+JAS_CODDIS
	dbSeek( xFilial("JAS") + cCurso + cPerLet + cCodComp )
	
	//Enquanto for o mesmo componente verifica a situacao das disciplinas
	While xFilial("JAS") + cCurso + cPerLet + cCodComp == JAS->JAS_FILIAL + JAS->JAS_CODCUR + JAS->JAS_PERLET + JAS->JAS_COMP
	
		cSituacDis := Posicione("JC7",4,xFilial("JC7")+cNumra+cCurso+JAS->JAS_CODDIS,"JC7_SITUAC")
			Do Case
				Case cSituacDis == "1" //Cursando
	 				nDisCursando++
					cSituacComp := "1" 
				Case cSituacDis == "2" //Aprovado
				    cSituacComp := "2"
				    nDisAprovado++
				Case cSituacDis == "3" //Reprov.Nota
				    cSituacComp := "3"
				    nDisReprov++
				Case cSituacDis == "4" //Reprov.Falta
				    cSituacComp := "4"
				    nDisReprovF++
				Case cSituacDis == "5" //Reprov.Exame
				    cSituacComp := "5"
				    nDisReprovE++
				Case cSituacDis == "7" .and. nDisCursando == 0 //Trancado
					nDisTrancada++
					cSituacComp := "7"
				Case cSituacDis == "8" .and. nDisCursando == 0 .and. nDisTrancada == 0 //Dispensado
					cSituacComp := "8"
				Case cSituacDis == "9" .and. nDisCursando == 0 .and. nDisTrancada == 0 //Cancelado
					cSituacComp := "9"
				Case cSituacDis == "A" //A Cursar
					cSituacComp := "A"
			EndCase
			
	  	JAS->(dbSkip())
	 	  	
	EndDo
	   		   	
	JAS->( dbCloseArea() )
	   
	nDisCursando 	:= 0  
	nDisTrancada 	:= 0   
	
	//Atualiza a situacao do Componente  	   	  	   	
	dbSelectArea("JI6")
	JI6->( dbSetOrder( 1 ) )	
	if JI6->( dbSeek( xFilial("JI6") +cNumra + cCurso + cCodComp ) )
		RecLock("JI6",.F.)
		JI6->JI6_SITUAC := cSituacComp

		if cSituacComp $ "1|A" //1=Cursando;A=A Cursar
			JI6->JI6_MEDFIM := 0
			JI6->JI6_ANOLET := ""
		 	JI6->JI6_PERIOD := ""
			JI6->JI6_CHREAL := 0
			JI6->JI6_CHREAL := 0
		endif
		
		JI6->( MsUnlock() )
	endif
	
	JI6->( dbCloseArea() )
		
	TRBCP->(dbSkip()) 
	  	
EndDo
  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivo tempor rio    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("TRBCP") > 0
	TRBCP->(DbCloseArea())
EndIf

RestArea(aAreaAnt)

Return Nil   
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Aca060When ³Autora ³ Solange Zanardi      ³ Data ³ 22/02/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se a linha do componente poderá ser editável      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Aca060When()
Local nFor		:= 0												//Contador de laço para validação

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³O sistema precisa desabilitar o item que possuir vinculo com matriculas                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nFor := 1 To Len( oGetdComp:aInfo )
	If Empty( oGetdComp:aInfo[nFor,4] )
		oGetdComp:aInfo[nFor,4] := 'Aca060VMat()'
	Else
		oGetdComp:aInfo[nFor,4] := '( '+oGetdComp:aInfo[nFor,4]+' ) .And. '+ 'Aca060VMat()'
	Endif
Next nFor

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Aca060VMat ³Autora ³ Solange Zanardi      ³ Data ³ 22/02/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se existe vinculo de matricula para o componente  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Aca060VMat()  
Local aArea		:= GetArea()
Local lRet 		:= .F.
Local cQuery 	:= ""
Local nPosComp   := aScan( aHeader, { |x| Alltrim(x[2])=="JI6_COMP" } ) //Pega a posicao do campo JI6_COMP

cQuery := "select count(*) COMP"
cQuery += "from "
cQuery += RetSQLName("JI6")+" JI6, " 
cQuery += RetSQLName("JAS")+" JAS, " 
cQuery += RetSQLName("JC7")+" JC7  " 
cQuery += "where JI6_FILIAL = '"+xFilial("JI6")+"' and JI6.D_E_L_E_T_ = ' ' "
cQuery += "	 and JAS_FILIAL = '"+xFilial("JAS")+"' and JAS.D_E_L_E_T_ = ' ' "
cQuery += "	 and JC7_FILIAL = '"+xFilial("JC7")+"' and JC7.D_E_L_E_T_ = ' ' "
cQuery += "	 and JI6_NUMRA  = '" +M->JA2_NUMRA+ "' "
cQuery += "	 and JI6_NUMRA  = JC7_NUMRA "  
cQuery += "	 and JI6_CODCUR = '" +cCurso+ "' "
cQuery += "	 and JI6_CODCUR = JC7_CODCUR "
cQuery += "	 and JI6_CODCUR = JAS_CODCUR
cQuery += "	 and JAS_CODDIS = JC7_DISCIP
cQuery += "	 and JI6_COMP   = '" +aCols[n,nPosComp]+ "' "
cQuery += "	 and JI6_COMP   = JAS_COMP "

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "JI6060", .F., .F. )

lRet := JI6060->COMP == 0

JI6060->( dbCloseArea() )
           
RestArea( aArea )

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A060AtuCurso³ Autor ³ Marcelo Iuspa        ³ Data ³12/12/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualiza curso selecionado para a bolsa de estudos          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gestao Educacional                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/      
Function A060AtuCurso(lEstorno,cCurso,cPerlet)
Local cSeek 	:= Nil
Local aSavAre   := {JAH->(GetArea()), JBE->(GetArea()), JC5->(GetArea()),iif(TCCanOpen(RetSqlName("JIE")),JIE->(GetArea()),GetArea()),iif(TCCanOpen(RetSqlName("JIE")),JIG->(GetArea()),GetArea()), GetArea()}
Local lAssocia  := .F.  //variavel que servirá como flag para as sistuacoes em que deverá ser associada uma bolsa
Local lVerBol	:= JC5->( FieldPos("JC5_VERBOL") ) > 0
Local cQuery 	:= " "
Local lPlPag    := .F.
Local lSeekJIG  := .T.

Default lEstorno := .F.

JAH->(dbSeek(xFilial("JAH") + cCurso))
If JAH->( FieldPos("JAH_TPPARC") ) > 0 .and. JAH->JAH_TPPARC == '2'               
 	lPlPag:= .T.
	JIE->(DbSetOrder(2))
	JIE->(DbSeek(xFilial("JIE")+JA2->JA2_NUMRA))
	JIG->(DbSetOrder(2))
	If !JIG->(DbSeek(xFilial("JIG")+JIE->JIE_CODPLA+cCurso+cPerlet))
		lSeekJIG:= .F.
	EndIf
EndIf	
	
dbSelectArea("JC5")  
//dbSetOrder(1) //  JC5_FILIAL+JC5_NUMRA+JC5_TIPBOL+JC5_VERBOL
JC5->(dbSetOrder(3)) //  JC5_FILIAL+JC5_NUMRA+JC5_ITEM
JC5->(dbSeek(cSeek := xFilial("JC5") + JA2->JA2_NUMRA))
JAR->(DbSetOrder (1))
JAR->(DbSeek(xfilial("JAR") + cCurso + cPerlet))

Do While ! Eof() .And. JC5->(JC5_FILIAL + JC5_NUMRA) == cSeek
	If Empty(JC5->JC5_CURSO) .and. lMatricula 
		If !lPlPag .Or. (lPlPag .and.!lSeekJIG)
		    If ((Empty(JC5->JC5_DtVAL1) .and. Empty(JC5->JC5_DTVAL2)) .or.;
		        (dDatabase >= JC5->JC5_DTVAL1 .and. dDatabase <= JC5->JC5_DTVAL2).or. ;
		        (JAR->JAR_DATA1 <= JC5->JC5_DTVAL1 .AND. JAR->JAR_DATA2 >= JC5->JC5_DTVAL1) .OR.;
		        (JAR->JAR_DATA1 <= JC5->JC5_DTVAL2 .AND. JAR->JAR_DATA2 >= JC5->JC5_DTVAL2) .OR.;
		        (JAR->JAR_DATA1 >= JC5->JC5_DTVAL1 .AND. JAR->JAR_DATA2 <= JC5->JC5_DTVAL2) )
		   	    if lVerBol
					lAssocia := ( Aviso(STR0118, STR0173 + AllTrim(JAH->JAH_DESC) + STR0174 + JC5->JC5_TIPBOL + " - " + AllTrim(Posicione("JC4", 1, xFILIAL("JC4")+JC5->JC5_TIPBOL+JC5->JC5_VERBOL, "JC4_DESC")) + STR0175 + JC5->JC5_VERBOL + "?", {STR0151,STR0152}) == 1 )   // "Deseja associar o curso " / " a Bolsa de Estudos " / " Versao "
				else	
					lAssocia := ( Aviso(STR0118, STR0173 + AllTrim(JAH->JAH_DESC) + STR0174 + JC5->JC5_TIPBOL + " - " + AllTrim(Posicione("JC4", 1, xFILIAL("JC4")+JC5->JC5_TIPBOL, "JC4_DESC")) + "?", {STR0151,STR0152}) == 1 ) // "Deseja associar o curso " / " a Bolsa de Estudos "
		        endif
		   EndIf
        EndIf
        
        if lAssocia
			RecLock("JC5", .F.)			
			JC5->JC5_CURSO := JAH->JAH_CODIGO
			MsUnlock()
		Endif	
	ElseIf !Empty(JC5->JC5_CURSO) .and.	lEstorno .and. JC5->JC5_CURSO == JAH->JAH_CODIGO
		cQuery := "select count(*) QUANT "
		cQuery += "  from "+RetSQLName("JBE")+" JBE "
		cQuery += " where JBE_FILIAL = '"+xFilial("JBE")+"' "
		cQuery += "   and JBE_NUMRA  = '"+ JC5->JC5_NUMRA +"' "
		cQuery += "   and JBE_CODCUR = '"+ JC5->JC5_CURSO +"' "
		cQuery += "   and D_E_L_E_T_ <> '*' "

		cQuery := ChangeQuery( cQuery )
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRY", .F., .F. )
		TCSetField( "QRY", "QUANT", "N", 10, 0 )
		
		If QRY->QUANT <= 1
			RecLock("JC5", .F.)			
			JC5->JC5_CURSO := " "
			MsUnlock()
		Endif
		QRY->(DbClosearea())
	Endif 
	lAssocia:= .F.      
	JC5->(dbSkip())
Enddo		

aEval(aSavAre, {|z| RestArea(z)})
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Aca060VSta ³Autora ³ Solange Zanardi      ³ Data ³ 22/02/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida se o operador podera colocar o status como formado  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGE                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±³          ³        ³      ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Aca060VSta()
Local lRet		:= .T.
Local nFor		:= 0
Local nPos		:= aScan( aHeader , { |x| x[2] == "JI6_SITUAC" } )
Local lAchou	:= .F.

If oCombo:nAt > 0
	For nFor := 1 To Len( aCols )
		If aCols[nFor,nPos] $ "13479A"
			lAchou := .T.
			Exit
		EndIf	
	Next nFor
	
	If lAchou .And. Left(oCombo:aItems[oCombo:nAt],1) == "5" //Formado
		MsgStop(STR0201,STR0118) //"O aluno só poderá ser formado após cumprir todos os componentes!"###"Atenção"
		lRet := .F.
	EndIf
	
EndIf
	
Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³AjustaSX1 ³ Autor ³Fabiana Leal Pereira   ³ Data ³19/06/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta perguntas no SX1.                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSx1(cPerg)

//-- Criação do Parâmetro Associar Disciplina - IBTA 
//-- Fabiana Leal Pereira - 12/06/2006                                                                                                                                             
PutSx1(cPerg,"01",STR0205," "," ","mv_ch1" ,"N",001,0,0,"C",""        ,"",,,"mv_par01","Sim","Sim","Sim","","Nao","Nao","Nao")

Return                                                                                                             

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³StartParm ºAutor  ³Denis D. Almeida    º Data ³  02/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica por Curso padrão parametros                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Gestao Educacional                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function StartParm(cCursoPdr, lACMSTUR, lACMSCF, lACMSVAG)
Default lACMSTUR := .F.
Default lACMSCF  := .F.
Default lACMSVAG := .F.

if JAF->( fieldpos("JAF_MSTUR") ) > 0 .and. JAF->( fieldpos("JAF_MSCF") ) > 0 .and. JAF->( fieldpos("JAF_MSVAG") ) > 0

	if !empty(cCursoPdr)
    	lACMSTUR    := iif(posicione("JAF",1,xfilial("JAF")+cCursoPdr,"JAF_MSTUR") =="1",.t.,.f.)
        lACMSCF     := iif(posicione("JAF",1,xfilial("JAF")+cCursoPdr,"JAF_MSCF")  =="1",.t.,.f.)
        lACMSVAG    := iif(posicione("JAF",1,xfilial("JAF")+cCursoPdr,"JAF_MSVAG") =="1",.t.,.f.)
    endif

endif

Return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC060VlrMeºAutor  ³Tiago Bandeira      º Data ³ 08/08/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Obtem o valor integral da mensalidade do curso, ou caso     º±±
±±º          ³uma disciplina seja passada como parametro obtem o valor    º±±
±±º          ³dessa disciplina apenas (atraves da carga horaria da        º±±
±±º          ³disciplina em relacao a carga horaria do curso).			  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ cCodcur = Codigo do curso que se deseja consultar.         º±±
±±º          ³ cPerLet = Periodo Letivo que se deseja consultar.          º±± 
±±º          ³ cHabili = Habilitacao que se deseja consultar.             º±±
±±º          ³ cCodDis = Codigo da disciplina (opcional). Se este valor   º±±
±±º          ³           nao for passado, a funcao ira retornar o valor   º±±
±±º          ³           integral da mensalidade, senao sera passado o    º±±
±±º          ³           valor da disciplina.                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ACAA060                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC060VlrMe(cCodCur, cPerLet, cHabili, cCodDis)

Local aAux 			:= {}
Local aArea			:= GetArea()
Local cAlias		:= GetNextAlias()
Local cQuery		:= ""
Local nRet			:= 0
Local nCargaCurso	:= 0
Local nCargaDisci	:= 0
Local nTaxaDesc		:= 0
Local i
Default cCodDis		:= ""


	If lMatricula
		cQuery := "select distinct JF6_CODFOR, JF6_DESFOR"
		cQuery += ", JIX_FORPAD, JIX_VALOR JF6_VALTOT"
		cQuery += "  from "+RetSQLName("JF6")+" JF6"
		cQuery += ", "+RetSQLName("JIX")+" JIX"
		cQuery += " where JF6_FILIAL = '"+xFilial("JF6")+"' and JF6.D_E_L_E_T_ = ' '"
		cQuery += "   and JIX_FILIAL = '"+xFilial("JIX")+"' and JIX.D_E_L_E_T_ = ' '"
		cQuery += "   and JIX_CODCUR = '"+cCodCur+"'"
		cQuery += "   and JIX_PERLET = '"+cPerLet+"'"
		cQuery += "   and JIX_HABILI = '"+cHabili+"'"
		cQuery += "   and JF6_CODFOR = JIX_CODFOR"
		cQuery += "   and JF6_STATUS = '1'"
		cQuery += " order by JIX_FORPAD, JF6_CODFOR"
		
		cQuery := ChangeQuery( cQuery )
		
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
		
		If Empty(JF6_VALTOT)
			Aviso(STR0236, STR0237, {"OK"})
		Endif
		
	else
	
		cQuery:= "SELECT JF6.JF6_VALTOT VALOR"
		cQuery+= " FROM "+RetSQLName("JIG")+" JIG" 
	    cQuery+= ", "+RetSQLName("JF6")+" JF6"
	    cQuery+= ", "+RetSQLName("JIE")+" JIE"
	    cQuery+= " WHERE JIG.JIG_FILIAL ='"+xFilial("JIG")+"'"
	    cQuery+= " AND JF6.JF6_FILIAL ='"+xFilial("JF6")+"'"
	    cQuery+= " AND JIE.JIE_FILIAL ='"+xFilial("JIE")+"'" 
	    cQuery+= " AND JIE.JIE_NUMRA = '"+M->JA2_NUMRA+"'"  
	 	cQuery+= " AND JF6.JF6_CODFOR = JIG.JIG_CODFOR"
	 	cQuery+= " AND JIE.JIE_CODPLA = JIG.JIG_CODPLA"
	    cQuery+= " AND JIG.JIG_CODCUR = '"+cCodCur+"'"
	    cQuery+= " AND JIG.JIG_PERLET = '"+cPerlet+"'"
	    cQuery+= " AND JIG.JIG_HABILI = '"+cHabili+"'"
	    cQuery+= " AND JF6.D_E_L_E_T_ = ' '"
	    cQuery+= " AND JIG.D_E_L_E_T_ = ' '"
	    cQuery+= " AND JIE.D_E_L_E_T_ = ' '"  
	    cQuery := ChangeQuery( cQuery ) 
	   	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
	   	     
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Caso o valor total JF6_VALTOT seja 0, entao pega o valor presente em JIX_VALOR (por curso)³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	   	if (cAlias)->VALOR <= 0
	   	     iif(Select(cAlias)>0,(cAlias)->(dbCloseArea()),Nil)
	   	     cQuery:= "SELECT JIX.JIX_VALOR VALOR"
			 cQuery+= " FROM "+RetSQLName("JIG")+" JIG" 
			 cQuery+= ", "+RetSQLName("JF6")+" JF6"
			 cQuery+= ", "+RetSQLName("JIE")+" JIE"
			 cQuery+= ", "+RetSQLName("JIX")+" JIX"
			 cQuery+= " WHERE JIG.JIG_FILIAL ='"+xFilial("JIG")+"'"
			 cQuery+= " AND JF6.JF6_FILIAL ='"+xFilial("JF6")+"'"
			 cQuery+= " AND JIE.JIE_FILIAL ='"+xFilial("JIE")+"'" 
			 cQuery+= " AND JIX.JIX_FILIAL ='"+xFilial("JIX")+"'" 
			 cQuery+= " AND JIE.JIE_NUMRA = '"+M->JA2_NUMRA+"'"  
			 cQuery+= " AND JF6.JF6_CODFOR = JIG.JIG_CODFOR"
			 cQuery+= " AND JIE.JIE_CODPLA = JIG.JIG_CODPLA"
			 cQuery+= " AND JIG.JIG_CODCUR = '"+cCodCur+"'"
			 cQuery+= " AND JIG.JIG_PERLET = '"+cPerlet+"'"
			 cQuery+= " AND JIG.JIG_HABILI = '"+cHabili+"'" 
			 cQuery+= " AND JIX.JIX_CODFOR = JF6.JF6_CODFOR " 
			 cQuery+= " AND JIX.JIX_CODCUR = '"+cCodCur+"'"
			 cQuery+= " AND JIX.JIX_PERLET = '"+cPerlet+"'"
			 cQuery+= " AND JIX.JIX_HABILI = '"+cHabili+"'" 
			 cQuery+= " AND JF6.D_E_L_E_T_ = ' '"
			 cQuery+= " AND JIG.D_E_L_E_T_ = ' '"
		     cQuery+= " AND JIE.D_E_L_E_T_ = ' '" 
		     cQuery+= " AND JIX.D_E_L_E_T_ = ' '"   
			 cQuery := ChangeQuery( cQuery ) 
		     dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
	   	endif
	   	
	Endif 
	
While (cAlias)->( !Eof() ) 
	(cAlias)->( aAdd( aAux, { (cAlias)->VALOR } ) )
	(cAlias)->( dbSkip() )
EndDo
(cAlias)->( dbCloseArea() )

RestArea( aArea )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtem o valor total do curso somando o valor de todas as disciplinas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For i := 1 To Len( aAux)
	nRet += aAux[i,1]
Next i

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se alguma disciplina foi passada como parametro, retorna o valor ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cCodDis)	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem a carga horária do curso³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JAR")
	JAR->( dbSetOrder(1) )
	JAR->( dbSeek(xFilial("JAR")+cCodCur) )
	nCargaCurso := JAR->JAR_CARGA
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem a carga horária da disciplina³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("JAS")
	JAS->( dbSetOrder(5) )
	JAS->( dbSeek(xFilial("JAS")+cCodDis+cCodCur+cPerLet+cHabili) )
	nCargaDisci := JAS->JAS_CARGA
	 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem a taxa de desconto³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if !Empty( nCargaCurso ) .Or. !Empty( nCargaDisci ) 
		nTaxaDesc := nCargaDisci / nCargaCurso
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Desconta o valor da disciplina do valor total do curso³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nRet *= nTaxaDesc
EndIf
	
Return nRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC060VldBoºAutor  ³Tiago Bandeira      º Data ³ 23/08/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³Faz a validacao do valor da bolsa, e tambem o recalculo     º±± 
±±º          ³do valor da parcela do plano de pagamento selecionado.      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³ Uso      ³ SIGAGE                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data/Bops/Ver ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³VOLPIX    ³117186  ³8.11  ³ FOI RETIRADA A ALTERACAO DO VALOR DO TITULO³±±
±±³          ³12/01/07³      ³ NO CAMPO JIF_VALOR.                        ³±±
±±³          ³        ³      ³ CRIADA VALIDACAO PARA O CAMPO BOLSA        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AC060VldBo()

Local lRet		:= .T.
Local nPosValor	:= aScan(aHeader, {|x| AllTrim(x[2]) == "JIF_VALOR" })
Local nPosBolsa	:= aScan(aHeader, {|x| AllTrim(x[2]) == "JIF_VBOLSA"})
Local nValor	:= aCols[N,nPosValor]			// Valor da parcela (Ja com o desconto da bolsa)
Local nBolsa	:= M->JIF_VBOLSA				// Valor da bosa de estudo (calculado sobre a parcela)			// Valor da bosa de estudo (calculado sobre a parcela)

If nBolsa > nValor

	lRet	:= .F.  
	MsgAlert(STR0212)//"Valor da bolsa não pode ser maior que o valor do titulo."

Endif


Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060MALL     ³ Autor ³ Marcos Cesar    ³ Data ³ 31/01/07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua a marca em todos os registros no Arquivo de Trabalho³±±
±±³do MsSelect.                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC060MALL(ExpC1)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Marca da MsSelect                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC060MALL(cMarca,nEstou,oMarkSegunda,oMarkTerca,oMarkQuarta,oMarkQuinta,oMarkSexta,oMarkSabado,oMarkDomingo)

Local cDisciplin	:= ""
Local nRecnoTRB		:= TRB->(Recno())
Local cCursoJAS		:= ""
Local cPerLetJAS	:= ""
Local cHabiliJAS    := ""
Local cTurmaJBL		:= ""
Local lMarca        := .T.
Local lAtualiza		:= .T.
Local nTempTRB      := 0
Local cAcclmat      := Iif(lExistJE1, GetMV("MV_ACCLMAT"), "2")
Local cSubMark		:= ""
Local lAchou		:= .F. //Flag para procurar apenas em um indice da tabela JDY
Local lMat          := .F. //indica se pode realizar a matricula
Local cMens			:= ""
Local cDiaSemana	:= ""
Local nA			:= 0
Local cSituac		:= TRB->TRB_SITDIS
Local dDataI1, dDataF1, dDataI2, dDataF2
Local cHoraI1, cHoraF1, cHoraI2, cHoraF2
Local cCurso1, cCurso2, cDiscip1, cDiscip2
Local cPerLet1, cHabili1, cTurma1

Local nTmanho1 := 300
Local nTmanho2 := 30
Local oDlgOpcao
Local oListOpcao
Local aNaoMarc := {}
Local nOpca    := 0
Local cDiscipHlp := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array com todos os dias da semana no qual a disciplina e ministrada.      ³
//³ Estrutura :                                                               ³
//³                                                                           ³
//³ aArray[n][1] : Dia da semana                                              ³
//³ aArray[n][2] : Hora 1                                                     ³
//³ aArray[n][3] : Hora 2                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aDiscDiaSem := {}

Private lGravJE1     := .F. //indica se deve ser gravado a tabela JE1 de logs
Private cCpoVar

Private aGets       := {}
Private aTela       := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa somente se nao for opcao de visualizacao. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lVisual
	Return Nil
EndIf

TRB->(dbGoTop())

While TRB->(!Eof())
	lMarca := (TRB->TRB_OK <> cMarca)

	If !lMarca .Or. (!Empty(TRB->TRB_SUBTUR) .And. TRB->TRB_SUBTUR <> cSubTur)
		TRB->(dbSkip())
		Loop
	EndIf

	aDiscDiaSem := {}
	cDisciplin  := TRB->TRB_DISCIP
	lAtualiza   := .T.
	cSubMark    := if( lSubTurma, TRB->TRB_SUBTUR, Space(4) )
	cDiaSemana	:= ""
	nA			:= 0
	cSituac		:= TRB->TRB_SITDIS

	JAS->( dbSetOrder(2) )
	JAS->( dbSeek( xFilial("JAS") + cCurso + cPerLet + cHabilitacao + cDisciplin ) )

	cCursoJAS  := If(Empty(TRB->TRB_OUTCUR), TRB->TRB_CODCUR, TRB->TRB_OUTCUR)
	cPerLetJAS := If(Empty(TRB->TRB_OUTPER), TRB->TRB_PERLET, TRB->TRB_OUTPER)
	cHabiliJAS := If(Empty(TRB->TRB_OUTHAB), TRB->TRB_HABILI, TRB->TRB_OUTHAB)
	cTurmaJBL  := If(Empty(TRB->TRB_OUTTUR), TRB->TRB_TURMA , TRB->TRB_OUTTUR)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a grade curricular pode ser alterada.                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aCursos[nPosCurso][8] == "2" .and. Empty(TRB->TRB_CURORI) .and. TRB->TRB_TPDISC == "1" .and. JAS->JAS_ESCDIA <> "1" // Altera Grade (1=Sim;2=Nao) e Nao é DP/Tutoria e eh obrigatoria
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ A Alocacao do aluno nao pode ser alterada, pois a grade curricular do cur-³
		//³ so/periodo letivo, nao permite.                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//Help(" ",1,"ACAA060_11")
		Aadd(aNaoMarc, { AC060DiaSem(TRB->TRB_DIASEM), TRB->TRB_HORA1, TRB->TRB_HORA2, TRB->TRB_DISCIP, TRB->TRB_DDISCI, STR0224 })

		TRB->(dbSkip())
		Loop
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a disciplina esta dispensada.                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If TRB->TRB_SITUAC == "8"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ A Disciplina nao pode ser selecionada, pois foi dispensada.               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//Help(" ",1,"ACAA060_04")
		Aadd(aNaoMarc, { AC060DiaSem(TRB->TRB_DIASEM), TRB->TRB_HORA1, TRB->TRB_HORA2, TRB->TRB_DISCIP, TRB->TRB_DDISCI, STR0227 })

		TRB->(dbSkip())
		Loop
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o Periodo Letivo utiliza Calendario de Matricula.               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JAR->(dbSetOrder(1))//Filial+codcur+perlet+habili
	JAR->(dbSeek(xFilial("JAR")+cCurso+cPerLet+cHabilitacao))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Rafael:                                                                                    ³
	//³So faz as verificacoes quando todos os campos e tabelas novas do calendario de matriculas  ³
	//³existirem na base                                                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lExistJDY .and. lExistJDW .and. lAtualiza .and. !JAR->(Eof()) .And. JAR->( FieldPos("JAR_CALMAT") ) > 0 .And. JAR->JAR_CALMAT == '1' .and. JBV->( FieldPos( "JBV_TIPOAT" ) ) > 0 //Utiliza calendario
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o Curso Padrao ao qual o Curso Vigente esta relacionado.           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JAH->(dbSetOrder(1))
		JAH->(dbSeek(xFilial("JAH")+cCurso))
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pesquisa o Calendario Academico.                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		JBV->(dbSetOrder(1))//Filial+codcalen+item
		JBV->(dbSeek(xFilial("JBV")+JAR->JAR_CALACA))
		
		While !lMat .And. JBV->(!EOF()) .AND. xFilial("JBV")+JAR->JAR_CALACA == JBV->JBV_FILIAL+JBV->JBV_COD
			If JBV->JBV_TIPOAT == "3" //Inclusao
				JDY->(dbSetOrder(2))//Filial+curpad+turno+perlet
				
				If !lMat .AND. !lAchou .AND. JDY->(DbSeek(xFilial("JDY")+JAH->JAH_CURSO+JAH->JAH_TURNO+JAR->JAR_PERLET))
					lAchou := .T.
					
					If dDataBase < JBV->JBV_DTINI // Dt inicial de Inclusao de disciplina menor que data atual
						cMens := STR0168 //"Inclusão de disciplina não pode ser realizada, pois a data esta  fora do calendário de inclusão de disciplina."
						lMat  := .F.
					ElseIF dDataBase <= JBV->JBV_DTFIM //Data base maior que data final do item
						aArea := JBV->(GetArea()) //Guardar posicao da tabela para poder navegar nela.
						
						JDW->(dbSetOrder(1)) //Filial+Cod+Item
						
						If JDW->(DbSeek(xFilial("JDW")+JAR->JAR_CALACA+JBV->JBV_ITEM)) //Localiza se existe algum requerimento
							JBH->(dbSetOrder(7)) // Filial+CODIDE+TIPSOL+TIPO
							If JBH->(DbSeek(xFilial("JBH") + PadR(JA2->JA2_NUMRA, TamSX3("JBH_CODIDE")[1]) + "2" + JDW->JDW_TIPREQ )) //2 = Aluno - Procura se o aluno solicito o requerimento
								If JDW->JDW_PAGO == "2" .AND. JBH->JBH_STATUS == "1" //Nao e requerimento pago e situcao nao e cancelada ou indeferido
									lMat   := .T.
								ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "1" .AND. JBH->JBH_STDOCU <> "4" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, somente 1 requerimento para todas as solicitacoes, nao utilizado ainda e nao esta cancelado ou indeferido
									lMat     := .T.
									lAltJBH  := .T.
								ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "2" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, pode ser usado varias vezes e situacao nao e cancelada ou indeferido.									lMat    := .T.
									lAltJBH := .T.
								Else
									lMat    := .F.
									cMens   := STR0168 //"Nao existe requerimento disponivel para a inclusão da disciplina."
								Endif
								iF lAltJBH
									Aadd(aDadosJBH, JBH->JBH_NUM)
								Endif
							Else //Aluno nao solicitou o requerimento, inclusao nao e permitida
								lMat := .F.
								cMens := STR0170 //"Aluno não solicitou requerimento para a inclusão da disciplina"
							Endif
						Else //Nao existe requerimento, entao pode incluir
							lMat  := .T.
						Endif
						
						RestArea(aArea)
					Else
						cMens := STR0171 //"Prazo para Inclusão já ultrapassado."
					Endif
				Endif
				
				JDY->(dbSetOrder(3))//Filial+codcalen+item
				
				If !lMat .AND. !lAchou .AND. JDY->(DbSeek(xFilial("JDY")+JAH->JAH_CURSO+JAR->JAR_PERLET))
					lAchou := .T.
					
					If dDataBase < JBV->JBV_DTINI // Dt inicial de matricula menor que data atual
						cMens := STR0168 //"Inclusão de disciplina não pode ser realizada, pois a data está fora do calendário de inclusão de disciplina."
						lMat  := .F.
					ElseIF dDataBase <= JBV->JBV_DTFIM //Data base maior que data final do item
						aArea := JBV->(GetArea()) //Guardar posicao da tabela para poder navegar nela.
						JDW->(dbSetOrder(1)) //Filial+Cod+Item
						
						If JDW->(DbSeek(xFilial("JDW")+JAR->JAR_CALACA+JBV->JBV_ITEM)) //Localiza se existe algum requerimento
							JBH->(dbSetOrder(7)) // Filial+CODIDE+TIPSOL+TIPO
							
							If JBH->(DbSeek(xFilial("JBH") + PadR(JA2->JA2_NUMRA, TamSX3("JBH_CODIDE")[1]) + "2" + JDW->JDW_TIPREQ )) //2 = Aluno - Procura se o aluno solicito o requerimento
								If JDW->JDW_PAGO == "2" .AND. JBH->JBH_STATUS == "1" //Nao e requerimento pago e situcao nao e cancelada ou indeferido
									lMat   := .T.
								ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "1" .AND. JBH->JBH_STDOCU <> "4" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, somente 1 requerimento para todas as solicitacoes, nao utilizado ainda e nao esta cancelado ou indeferido
									lMat     := .T.
									lAltJBH  := .T.
								ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "2" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, pode ser usado varias vezes e situacao nao e cancelada ou indeferido.
									lMat    := .T.
									lAltJBH := .T.
								Else
									lMat    := .F.
									cMens   := STR0169 //"Nao existe requerimento disponivel para a inclusão de disciplinas."
								Endif
								iF lAltJBH
									Aadd(aDadosJBH, JBH->JBH_NUM)
								Endif
							Else //Aluno nao solicitou o requerimento, matricula nao e permitida
								lMat := .F.
								cMens := STR0170 //"Aluno não solicitou requerimento para a inclusão de disciplina"
							Endif
						Else //Nao existe requerimento, entao pode incluir a disciplina
							lMat  := .T.
						Endif
						
						RestArea(aArea)
					Else
						cMens := STR0171 //"Prazo para Inclusão já ultrapassado."
					Endif
				Endif
				
				JDY->(dbSetOrder(2))//Filial+codcalen+item
				
				If  !lMat .AND. !lAchou .AND. JDY->(DbSeek(xFilial("JDY")+JAH->JAH_CURSO+JAH->JAH_TURNO))
					lAchou := .T.
					
					If dDataBase < JBV->JBV_DTINI // Dt inicial de matricula menor que data atual
						cMens := STR0168 //"Inclusão de disciplina não pode ser realizada, pois a data está fora do calendário de inclusão de disciplinas."
						lMat  := .F.
					ElseIF dDataBase <= JBV->JBV_DTFIM //Data base maior que data final do item
						aArea := JBV->(GetArea()) //Guardar posicao da tabela para poder navegar nela.
						JDW->(dbSetOrder(1)) //Filial+Cod+Item
						
						If JDW->(DbSeek(xFilial("JDW")+JAR->JAR_CALACA+JBV->JBV_ITEM)) //Localiza se existe algum requerimento
							JBH->(dbSetOrder(7)) // Filial+CODIDE+TIPSOL+TIPO
							
							If JBH->(DbSeek(xFilial("JBH") + PadR(JA2->JA2_NUMRA, TamSX3("JBH_CODIDE")[1]) + "2" + JDW->JDW_TIPREQ )) //2 = Aluno - Procura se o aluno solicito o requerimento
								If JDW->JDW_PAGO == "2" .AND. JBH->JBH_STATUS == "1" //Nao e requerimento pago e situcao nao e cancelada ou indeferido
									lMat   := .T.
								ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "1" .AND. JBH->JBH_STDOCU <> "4" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, somente 1 requerimento para todas as solicitacoes, nao utilizado ainda e nao esta cancelado ou indeferido
									lMat     := .T.
									lAltJBH  := .T.
								ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "2" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, pode ser usado varias vezes e situacao nao e cancelada ou indeferido.
									lMat    := .T.
									lAltJBH := .T.
								Else
									lMat    := .F.
									cMens   := STR0169 //"Nao existe requerimento disponivel para a inclusão da disciplina"
								Endif
								iF lAltJBH
									Aadd(aDadosJBH, JBH->JBH_NUM)
								Endif
							Else //Aluno nao solicitou o requerimento, matricula nao e permitida
								lMat := .F.
								cMens := STR0170 //"Aluno não solicitou requerimento para a inclusão da disciplina"
							Endif
						Else //Nao existe requerimento, entao pode matricular
							lMat  := .T.
						Endif
						
						RestArea(aArea)
					Else
						cMens := STR0171 //"Prazo para Inclusão já ultrapassado."
					Endif
				Endif
			Endif
			lAchou := .F.
			JBV->(dbSkip())
		ENDDO
		
		If Empty(cMens) .And. !lMat
			cMens := STR0172 //"Inclusão de disciplina não pode ser realizada, pois não foram encontrados itens de inclusão de disciplina no Calendário Acadêmico."
		EndIf
	Else
		lMat := .T.
	Endif
	
	if lExistJE1
		TR4->(dbSetOrder(1)) //"TR4_CURVIG+TR4_PERLET+TR4_HABILI+TR4_TURMA+TR4_NUMRA+TR4_TIPO+TR4_DISCIP"
		cChave := cCurso+cPerlet+cHabilitacao+cTurma+JA2->JA2_NUMRA+"2"+TR1->TR1_DISCIP
		TR4->(dbSeek(cChave))
		While cChave == TR4->(TR4_CURVIG+TR4_PERLET+TR4_HABILI+TR4_TURMA+TR4_NUMRA+TR4_TIPO+TR4_DISCIP)
			TR4->(Reclock("TR4",.F.))
			TR4->D_E_L_E_T_ := "*"
			TR4->(MsUnlock())
			TR4->(dbSkip())
		End
	Endif

	If lMat .AND. cAcclmat == "1" .AND. lExistJGO//Inclusao/Exclusao de disciplina autorizada segundo o sistema. Verificar parametro de liberacao.
		lMat := .F.
	   	JGO->(dbGoTop())	
		JGO->(dbSetOrder(1))
		If JGO->(dbSeek(xFilial("JGO") + RetCodUsr()))
			If lMarca
				If JGO->JGO_INCDIS == "1" //Usuario pode excluir mesmo fora do prazo
					lMat := .T.
					lGravJE1 := .T.
				Else
					cMens := STR0193 //"Usuário não autorizado a realizar inclusão/exclusão de disciplina fora do prazo"
					lMat := .F.
					lGravJE1 := .F.
				Endif
			Else
				If JGO->JGO_EXCDIS == "1" //Usuario pode excluir mesmo fora do prazo
					lMat := .T.
					lGravJE1 := .T.
				Else
					cMens := STR0193 //"Usuário não autorizado a realizar inclusão/exclusão de disciplina fora do prazo
					lMat := .F.
					lGravJE1 := .F.
				Endif
			Endif
		Else
			cMens := STR0193 //"Usuário não autorizado a realizar inclusão/exclusão de disciplina fora do prazo
			lMat := .F.
			lGravJE1 := .F.
		Endif
	
		If !lMat
			If cAcclmat == "2"
				cMens := STR0191 + CHR(10) + STR0192 //"O parametro que libera a matricula fora do prazo MV_ACCLMAT," + CHR(10) + "esta com o valor 2 = Não. Com isso a exclusão não é permitia"
				MsgAlert(cMens)
				lMat := .F.
				lGravJE1 := .F.
				Return
			Else
				cMens := STR0160 //"O usuário não possui autorização para realizar essa matrícula fora do prazo."
				MsgAlert(cMens)
				lMat := .F.
				lGravJE1 := .F.
				Return			
			Endif
		Endif
	Else
		lGravJE1 := .F.
		If !lMat
			MsgAlert(cMens)
			Return
		Endif
	Endif

	If lGravJE1 //Grava log de matricula em curso fora do calendario academico
		cCpoVar := "JE1_USER|JE1_DTLIB|JE1_HORLIB|JE1_CURVIG|JE1_PERLET|JE1_HABILI|JE1_TURMA|JE1_NUMRA|JE1_TIPO|JE1_MOTIVO|JE1_DISCIP"
	
		Inclui := .T.
		Altera := .F.
		nOpc   := 3
		aRotina[3, 4] := 3
	
		dbSelectArea("JE1")
	
		RegToMemory( "JE1", .T. )
	
		M->JE1_USER  := RetCodUsr()
		M->JE1_NOMEU := cUserName
		M->JE1_DTLIB := dDataBase
		M->JE1_HORLIB:= Time()
		M->JE1_CURVIG:= cCurso
		M->JE1_PERLET:= cPerlet
		M->JE1_HABILI:= cHabilitacao
		M->JE1_TURMA := cTurma
		M->JE1_NUMRA := JA2->JA2_NUMRA
		M->JE1_NOME  := JA2->JA2_NOME
		M->JE1_TIPO  := "2"

		aAlterar := {"JE1_MOTIVO"}
		dbSelectArea("JE1")
		DEFINE MSDIALOG oDlg1 TITLE "Log" FROM 9,0 TO 28,80 OF oMainWnd
		EnChoice( "JE1", JE1->( Recno() ), nOpc, , , , , , , , , , , , ,.T. )
		ACTIVATE MSDIALOG oDlg1 ON INIT EnchoiceBar(oDlg1, { || If(Obrigatorio(aGets, aTela), (nMat := 1, oDlg1:End()), nMat := 0) }, { || nMat := 0, oDlg1:End()} )
	
		If nMat == 1
			RecLock("TR4", .T.)
			TR4->TR4_USER   := M->JE1_USER
			TR4->TR4_DTLIB  := M->JE1_DTLIB
			TR4->TR4_HORLIB := M->JE1_HORLIB
			TR4->TR4_CURVIG := M->JE1_CURVIG
			TR4->TR4_PERLET := M->JE1_PERLET
			TR4->TR4_HABILI := M->JE1_HABILI
			TR4->TR4_TURMA  := M->JE1_TURMA
			TR4->TR4_NUMRA  := M->JE1_NUMRA
			TR4->TR4_TIPO   := M->JE1_TIPO
			TR4->TR4_MOTIVO := M->JE1_MOTIVO
			TR4->TR4_DISCIP := M->JE1_DISCIP
			TR4->D_E_L_E_T_ := " "
			MsUnlock()
		ElseIf nMat == 0
			lMatricula := .F.
			lGravJE1 := .F.
			Return
		Endif

		aRotina[3, 4] := 2
		lGravJE1 := .F.
	Endif

	nTempTRB := TRB->(Recno())

	if JAS->JAS_ESCDIA == "1"
		aAdd(aDiscDiaSem, { TRB->(Recno()), TRB->TRB_DIASEM, TRB->TRB_HORA1, TRB->TRB_HORA2, TRB->TRB_DISCIP, TRB->TRB_CODCUR, TRB->TRB_PERLET, TRB->TRB_HABILI, TRB->TRB_TURMA, TRB->TRB_OUTCUR, TRB->TRB_OUTPER, TRB->TRB_OUTHAB, TRB->TRB_OUTTUR, .T., if( lSubTurma, TRB->TRB_SUBTUR, Space(4) ) })
	else
		TRB->(dbSetOrder(3))
		TRB->(dbSeek(cCurso + cPerLet + cHabilitacao + cTurma + cDisciplin))
		While TRB->TRB_CODCUR  == cCurso .And. TRB->TRB_PERLET == cPerLet .And. TRB->TRB_HABILI == cHabilitacao .And. TRB->TRB_TURMA == cTurma .And. TRB->TRB_DISCIP == cDisciplin .And. ! TRB->(Eof())
			If !lSubTurma .or. Empty(TRB->TRB_SUBTUR) .or. Alltrim(TRB->TRB_SUBTUR) == Alltrim(cSubMark) .or. !Empty(TRB->TRB_OUTCUR)
				Aadd(aDiscDiaSem, { TRB->(Recno()), TRB->TRB_DIASEM, TRB->TRB_HORA1, TRB->TRB_HORA2, TRB->TRB_DISCIP, TRB->TRB_CODCUR, TRB->TRB_PERLET, TRB->TRB_HABILI, TRB->TRB_TURMA, TRB->TRB_OUTCUR, TRB->TRB_OUTPER, TRB->TRB_OUTHAB, TRB->TRB_OUTTUR, .F., if( lSubTurma, TRB->TRB_SUBTUR, Space(4) ) })
			EndIf
			TRB->(dbSkip())
		End

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Restaura a posicao do Arquivo de trabalho TRB.                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TRB->(dbSetOrder(1))
		TRB->(dbGoto(nTempTRB))
	endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Consiste a disciplina contra a grade atual do aluno.                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lAtualiza
	
		JBL->(dbSetOrder(1))
		JBL->(dbSeek(xFilial("JBL") + cCursoJAS + cPerLetJAS + cHabiliJAS + cTurmaJBL + cDisciplin))
	
		JAR->(dbSetOrder(1))
		JAR->(dbSeek(xFilial("JAR") + cCursoJAS + cPerLetJAS + cHabiliJAS))
	
		dDataI1 := If(Empty(JBL->JBL_DATA1),JAR->JAR_DATA1,JBL->JBL_DATA1)
		dDataF1 := If(Empty(JBL->JBL_DATA2),JAR->JAR_DATA2,JBL->JBL_DATA2)
		cCurso1 := cCursoJAS
		cDiscip1 := cDisciplin
	
		For nA := 1 To Len(aDiscDiaSem)
			cDiaSemana := aDiscDiaSem[nA][2]
			cHoraI1    := aDiscDiaSem[nA][3]
			cHoraF1    := aDiscDiaSem[nA][4]
			cDiscipHlp := aDiscDiaSem[nA][5]

			cCurso1		:= if(Empty(aDiscDiaSem[nA,10]),aDiscDiaSem[nA,6],aDiscDiaSem[nA,10])
			cPerLet1	:= if(Empty(aDiscDiaSem[nA,11]),aDiscDiaSem[nA,7],aDiscDiaSem[nA,11])
			cHabili1	:= if(Empty(aDiscDiaSem[nA,12]),aDiscDiaSem[nA,8],aDiscDiaSem[nA,12])
			cTurma1		:= if(Empty(aDiscDiaSem[nA,13]),aDiscDiaSem[nA,9],aDiscDiaSem[nA,13])
			cSubTur1	:= aDiscDiaSem[nA,15]
 		
			cDiscip1 := cDisciplin
			TRB->(dbSetOrder(1))
			TRB->(dbSeek(cCurso + cPerLet + cHabilitacao + cTurma))
		
			While TRB->TRB_CODCUR  == cCurso .And. TRB->TRB_PERLET == cPerLet .And. TRB->TRB_HABILI == cHabilitacao .And. TRB->TRB_TURMA  == cTurma .And. ! TRB->(Eof()) .and. lAtualiza
			
				If TRB->TRB_OK == cMarca
				
					If TRB->TRB_DISCIP == cDisciplin .and. cSituac == TRB->TRB_SITDIS .and. ( ( JAS->JAS_ESCDIA != "1" .and. !lSubTurma ) .or. ( lSubTurma .and. TRB->TRB_SUBTUR <> cSubTur1 ) )
						lAtualiza := .F.
					
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ A Disciplina ja esta cadastrada na grade curricular atual.                ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						//Help(" ",1,"ACAA060_02")
						Aadd(aNaoMarc, { AC060DiaSem(TRB->TRB_DIASEM), TRB->TRB_HORA1, TRB->TRB_HORA2, TRB->TRB_DISCIP, TRB->TRB_DDISCI, STR0228 })

					ElseIf TRB->TRB_DIASEM == cDiaSemana .and. ! TRB->TRB_SITUAC $ "789A"
					
						cCursoJAS  := If(Empty(TRB->TRB_OUTCUR), TRB->TRB_CODCUR, TRB->TRB_OUTCUR)
						cPerLetJAS := If(Empty(TRB->TRB_OUTPER), TRB->TRB_PERLET, TRB->TRB_OUTPER)
						cHabiliJAS := If(Empty(TRB->TRB_OUTHAB), TRB->TRB_HABILI, TRB->TRB_OUTHAB)
						cTurmaJBL  := If(Empty(TRB->TRB_OUTTUR), TRB->TRB_TURMA , TRB->TRB_OUTTUR)
					
						cCurso2 := cCursoJAS
						cDiscip2 := TRB->TRB_DISCIP
					
						// JBL_FILIAL+JBL_CODCUR+JBL_PERLET+JBL_HABILI+JBL_TURMA+JBL_CODDIS+JBL_CODLOC+JBL_CODPRE+JBL_ANDAR+JBL_CODSAL+JBL_DIASEM+JBL_CODHOR+JBL_HORA1+JBL_HORA2
						JBL->(dbSetOrder(7))
						JBL->(dbSeek(xFilial("JBL")+cCursoJAS+cPerLetJAS+cHabiliJAS+cTurmaJBL+TRB->(TRB_DISCIP+TRB_CODLOC+TRB_CODPRE+TRB_ANDAR+TRB_CODSAL+TRB_DIASEM+TRB_CODHOR+TRB_HORA1+TRB_HORA2)))
					
						JAR->(dbSetOrder(1))
						JAR->(dbSeek(xFilial("JAR")+cCursoJAS+cPerLetJAS+cHabiliJAS))
					
						dDataI2 := If(Empty(JBL->JBL_DATA1),JAR->JAR_DATA1,JBL->JBL_DATA1)
						dDataF2 := If(Empty(JBL->JBL_DATA2),JAR->JAR_DATA2,JBL->JBL_DATA2)
						cHoraI2 := TRB->TRB_HORA1
						cHoraF2 := TRB->TRB_HORA2
					
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Verifica se existe conflito de horário e se um dos cursos ou uma das disciplinas comparadas nao é presencial³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If ACConflit( cHoraI1, cHoraF1, cHoraI2, cHoraF2, cDiaSemana, JBL->JBL_DIASEM, dDataI1, dDataF1, dDataI2, dDataF2 ) .and.;
							!AC060NPres( cCurso1, cCursoJAS, aDiscDiaSem[nA,5], TRB->TRB_DISCIP, , cPerLet1, cPerLetJAS, cHabili1, cHabiliJAS, cTurma1, cTurmaJBL, aDiscDiaSem[nA,2], TRB->TRB_DIASEM, aDiscDiaSem[nA,3], TRB->TRB_HORA1, aDiscDiaSem[nA,4], TRB->TRB_HORA2 ) .and.;
							!AC060DtEsp( cDiscip1, cDiscip2, TRB->TRB_DIASEM, cCurso1, cTurma1, cPerLet1, cHabili1, TRB->TRB_ITEM )
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ A Disciplina nao pode ser selecionada, pois existe um conflito de horario ³
							//³ com a grade curricular atual.                                             ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							//Help(" ",1,"ACAA060_03")
							//Aadd(aNaoMarc, { AC060DiaSem(TRB->TRB_DIASEM), TRB->TRB_HORA1, TRB->TRB_HORA2, TRB->TRB_DISCIP, TRB->TRB_DDISCI, STR0229 })
							If Empty( Ascan( aNaoMarc, { |x| x[1]+x[2]+x[3]+x[4] == AC060DiaSem(cDiaSemana) + cHoraI1 + cHoraF1 + cDiscipHlp } ) )
								Aadd(aNaoMarc, { AC060DiaSem(cDiaSemana), cHoraI1, cHoraF1, cDiscipHlp, Posicione("JAE",1,xFilial("JAE") + cDiscipHlp,"JAE_DESC"), STR0229 })
							EndIf

							lAtualiza := .F.
						EndIf
					
					EndIF
				
				EndIF
				TRB->(dbSkip())
			EndDo
		
			If !lAtualiza
				Exit
			EndIf
		Next nA
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza a marca no Arquivo de Trabalho.                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lAtualiza
		For nA := 1 To Len(aDiscDiaSem)
			TRB->(dbSetOrder(3))
			TRB->(DbGoto(aDiscDiaSem[nA][1]))
			RecLock("TRB", .F.)
			TRB->TRB_OK := If(lMarca .and. (!lSubTurma .or. Empty(TRB->TRB_SUBTUR) .or. Alltrim(TRB->TRB_SUBTUR) == Alltrim(cSubMark) .or. Empty(TRB->TRB_OUTCUR)), cMarca, "  ")
			TRB->(MsUnlock())
		Next nA
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura a posicao do Arquivo de trabalho TRB.                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TRB->(dbSetOrder(1))
	TRB->(dbGoto(nTempTRB))

	TRB->(dbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a posicao do Arquivo de trabalho TRB.                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRB->(dbSetOrder(1))
TRB->(dbGoto(nRecnoTRB))

If lAtualiza
	If     nEstou == 1
		oMarkSegunda:oBrowse:Refresh()
	ElseIf nEstou == 2
		oMarkTerca:oBrowse:Refresh()
	ElseIf nEstou == 3
		oMarkQuarta:oBrowse:Refresh()
	ElseIf nEstou == 4
		oMarkQuinta:oBrowse:Refresh()
	ElseIf nEstou == 5
		oMarkSexta:oBrowse:Refresh()
	ElseIf nEstou == 6
		oMarkSabado:oBrowse:Refresh()
	ElseIf nEstou == 7
		oMarkDomingo:oBrowse:Refresh()
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dialog com as disciplinas e aulas que não puderam ser marcadas.           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(aNaoMarc)

	DEFINE MSDIALOG oDlgOpcao TITLE STR0226 FROM 00,00 TO nTmanho1,700 PIXEL  //"Aulas nao marcadas"

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta a ListBox com as opcoes de curso.                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ nTmanho2,05 LISTBOX oListOpcao Fields HEADER STR0218, STR0219, STR0220, STR0221, STR0222, STR0223 SIZE 340,100 OF oDlgOpcao PIXEL	//"Dia da semana"###"Hora 1"###"Hora 2"###"Disciplina"###"Descrição"###"Motivo"

		oListOpcao:SetArray(aNaoMarc)
		oListOpcao:bLine := { || {	aNaoMarc[oListOpcao:nAt,01],;   // Dia da semana
									aNaoMarc[oListOpcao:nAt,02],;   // Hora 1
									aNaoMarc[oListOpcao:nAt,03],;   // Hora 2
									aNaoMarc[oListOpcao:nAt,04],;   // Codigo da disciplina
									aNaoMarc[oListOpcao:nAt,05],;   // Descricao da disciplina
									aNaoMarc[oListOpcao:nAt,06] }}  // Motivo

	ACTIVATE MSDIALOG oDlgOpcao ON INIT EnchoiceBar(oDlgOpcao, { || nOpca := 1, oDlgOpcao:End() }, { || nOpca := 2, oDlgOpcao:End() } ) CENTER
EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060DALL      ³ Autor ³ Marcos Cesar    ³ Data ³ 01/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Desmarca todos os registros no Arquivo de Trabalho do MsSelect.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC060DALL(ExpC1)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Marca da MsSelect                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC060DALL(cMarca,nEstou,oMarkSegunda,oMarkTerca,oMarkQuarta,oMarkQuinta,oMarkSexta,oMarkSabado,oMarkDomingo)

Local cDisciplin	:= ""
Local nRecnoTRB		:= TRB->(Recno())
Local cCursoJAS		:= ""
Local cPerLetJAS	:= ""
Local cHabiliJAS    := ""
Local cTurmaJBL		:= ""
Local lMarca        := .T.
Local lAtualiza		:= .T.
Local nTempTRB      := 0
Local cAcclmat      := Iif(lExistJE1, GetMV("MV_ACCLMAT"), "2")
Local cSubMark		:= ""
Local lAchou		:= .F. //Flag para procurar apenas em um indice da tabela JDY
Local lMat          := .F. //indica se pode realizar a matricula
Local cMens			:= ""
Local cDiaSemana	:= ""
Local nA			:= 0
Local cSituac		:= TRB->TRB_SITDIS
Local lTemSaldo     := .F.
Local dDataI1, dDataF1, dDataI2, dDataF2
Local cHoraI1, cHoraF1, cHoraI2, cHoraF2
Local cCurso1, cCurso2, cDiscip1, cDiscip2
Local cPerLet1, cHabili1, cTurma1

Local nTmanho1 := 300
Local nTmanho2 := 30
Local oDlgOpcao
Local oListOpcao
Local aNaoDesm := {}
Local nOpca    := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array com todos os dias da semana no qual a disciplina e ministrada.      ³
//³ Estrutura :                                                               ³
//³                                                                           ³
//³ aArray[n][1] : Dia da semana                                              ³
//³ aArray[n][2] : Hora 1                                                     ³
//³ aArray[n][3] : Hora 2                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aDiscDiaSem := {}

Private lGravJE1     := .F. //indica se deve ser gravado a tabela JE1 de logs
Private cCpoVar

Private aGets       := {}
Private aTela       := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa somente se nao for opcao de visualizacao. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lVisual
	Return Nil
EndIf

TRB->(dbGoTop())

While TRB->(!Eof())
	lMarca := (TRB->TRB_OK <> cMarca)

	If lMarca
		TRB->(dbSkip())
		Loop
	EndIf

	aDiscDiaSem := {}
	cDisciplin  := TRB->TRB_DISCIP
	lAtualiza   := .T.
	cSubMark    := if( lSubTurma, TRB->TRB_SUBTUR, Space(4) )
	cDiaSemana	:= ""
	nA			:= 0
	cSituac		:= TRB->TRB_SITDIS
	lTemSaldo   := .F.

	JAS->( dbSetOrder(2) )
	JAS->( dbSeek( xFilial("JAS") + cCurso + cPerLet + cHabilitacao + cDisciplin ) )

	cCursoJAS  := If(Empty(TRB->TRB_OUTCUR), TRB->TRB_CODCUR, TRB->TRB_OUTCUR)
	cPerLetJAS := If(Empty(TRB->TRB_OUTPER), TRB->TRB_PERLET, TRB->TRB_OUTPER)
	cHabiliJAS := If(Empty(TRB->TRB_OUTHAB), TRB->TRB_HABILI, TRB->TRB_OUTHAB)
	cTurmaJBL  := If(Empty(TRB->TRB_OUTTUR), TRB->TRB_TURMA , TRB->TRB_OUTTUR)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a grade curricular pode ser alterada.                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aCursos[nPosCurso][8] == "2" .and. Empty(TRB->TRB_CURORI) .and. TRB->TRB_TPDISC == "1" .and. JAS->JAS_ESCDIA <> "1" // Altera Grade (1=Sim;2=Nao) e Nao é DP/Tutoria e eh obrigatoria
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ A Alocacao do aluno nao pode ser alterada, pois a grade curricular do cur-³
		//³ so/periodo letivo, nao permite.                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//Help(" ",1,"ACAA060_11")
		Aadd(aNaoDesm, { AC060DiaSem(TRB->TRB_DIASEM), TRB->TRB_HORA1, TRB->TRB_HORA2, TRB->TRB_DISCIP, TRB->TRB_DDISCI, STR0224 })

		TRB->(dbSkip())
		Loop
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o usuario pode alterar a marca do registro.                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If TRB->TRB_BITMAP <> 1 .and. TRB->TRB_TPDISC == "1" .And. !lMarca .And. TRB->TRB_SITDIS == "010" .and. JAS->JAS_ESCDIA <> "1" .and. Empty( TRB->TRB_OUTCUR ) .and. (!lSubTurma .or. Empty(TRB->TRB_SUBTUR))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ A Disciplina nao pode ser desmarcada, pois e Obrigatoria.                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//Help(" ",1,"ACAA060_01")
		Aadd(aNaoDesm, { AC060DiaSem(TRB->TRB_DIASEM), TRB->TRB_HORA1, TRB->TRB_HORA2, TRB->TRB_DISCIP, TRB->TRB_DDISCI, STR0225 })

		TRB->(dbSkip())
		Loop
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existe movimentacao para esta disciplina.                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if	!lMarca
		If ACTemMov( M->JA2_NUMRA, cCursoJAS, cPerletJAS, cHabiliJAS, cTurmaJBL, cDisciplin )
			//Aviso( STR0064, STR0066, {"Ok"} )	//A disciplina já possui movimentação cadastrada."
			Aadd(aNaoDesm, { AC060DiaSem(TRB->TRB_DIASEM), TRB->TRB_HORA1, TRB->TRB_HORA2, TRB->TRB_DISCIP, TRB->TRB_DDISCI, STR0230 })

			TRB->(dbSkip())
			Loop
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Nao permite desmarcar uma disciplina cuja situacao for uma DP, Tutoria ou ³
		//³ Adaptacao, e existir titulo ja baixado referente a esta.				  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If TRB->TRB_SITDIS $ cSitADA+"|"+cSitDEP+"|"+cSitTUT // Adaptacao|DP|Tutoria
		
			cPrefix := If(TRB->TRB_SITDIS=="001",aPrefixo[__ADA],If(TRB->TRB_SITDIS=="002",aPrefixo[__DEP],aPrefixo[__TUT])) // Adaptacao|DP|Tutoria
		
			If ExistBlock("AC060VDP")
				If U_AC060VDP(cCurso, cPerLet, cHabilitacao, TRB->TRB_DISCIP, cPrefix, JA2->JA2_CLIENT, JA2->JA2_LOJA)
					If Aviso(STR0206,STR0067,{STR0152,STR0151},1,"") == 1				
						TRB->(dbSkip())
						Loop
					Endif
				EndIf
			Else
				SE1->(dbSetOrder(9)) 	// NumDoc + Prefixo + Cliente + Loja
				SE1->(dbSeek(xFilial("SE1")+PADR(cCurso+cPerLet+TRB->TRB_DISCIP,TamSX3("E1_NRDOC")[1])+cPrefix+JA2->JA2_CLIENT+JA2->JA2_LOJA))

				While xFilial("SE1")+PADR(cCurso+cPerLet+TRB->TRB_DISCIP,TamSX3("E1_NRDOC")[1])+cPrefix+JA2->JA2_CLIENT+JA2->JA2_LOJA == SE1->(E1_FILIAL+E1_NRDOC+E1_PREFIXO+E1_CLIENTE+E1_LOJA)
					If Empty(SE1->E1_SALDO)
						lTemSaldo := .T.

						Exit
					EndIf
					SE1->(dbSkip())
				EndDo

				If lTemSaldo
					Aadd(aNaoDesm, { AC060DiaSem(TRB->TRB_DIASEM), TRB->TRB_HORA1, TRB->TRB_HORA2, TRB->TRB_DISCIP, TRB->TRB_DDISCI, STR0231 })

					TRB->(dbSkip())
					Loop
				EndIf
			EndIf
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o Periodo Letivo utiliza Calendario de Matricula.               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	JAR->(dbSetOrder(1))//Filial+codcur+perlet+habili
	JAR->(dbSeek(xFilial("JAR")+cCurso+cPerLet+cHabilitacao))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Rafael:                                                                        ³
	//³So faz as verificacoes quando todos os campos e tabelas novas existirem na base³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lMarca
		If JAR->( FieldPos("JAR_CALMAT") ) > 0 .and. JBV->( FieldPos( "JBV_TIPOAT" ) ) > 0 .and. lExistJDY .and. lExistJDW
			If !lMarca .and. !JAR->(Eof()) .And. JAR->( FieldPos("JAR_CALMAT") ) > 0 .And. JAR->JAR_CALMAT == '1' //Utiliza calendario
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica o Curso Padrao ao qual o Curso Vigente esta relacionado.           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				JAH->(dbSetOrder(1))
				JAH->(dbSeek(xFilial("JAH")+cCurso))
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Pesquisa o Calendario Academico.                                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				JBV->(dbSetOrder(1))//Filial+codcalen+item
				JBV->(dbSeek(xFilial("JBV")+JAR->JAR_CALACA))
			
				While !lMat .And. JBV->(!EOF()) .AND. xFilial("JBV")+JAR->JAR_CALACA == JBV->JBV_FILIAL+JBV->JBV_COD
					If JBV->JBV_TIPOAT == "4" //Exclusao
					
						JDY->(dbSetOrder(2))//Filial+curpad+turno+perlet
					
						If !lMat .AND. !lAchou .AND. JDY->(DbSeek(xFilial("JDY")+JAH->JAH_CURSO+JAH->JAH_TURNO+JAR->JAR_PERLET))
							lAchou := .T.
						
							If dDataBase < JBV->JBV_DTINI // Dt inicial de matricula menor que data atual
								cMens := STR0163 //"Exclusão de disciplina não pode ser realizada, pois a data esta  fora do calendário de disciplina."
								lMat  := .F.
							ElseIF dDataBase <= JBV->JBV_DTFIM //Data base maior que data final do item
								aArea := JBV->(GetArea()) //Guardar posicao da tabela para poder navegar nela.
								JDW->(dbSetOrder(1)) //Filial+Cod+Item
							
								If JDW->(DbSeek(xFilial("JDW")+JAR->JAR_CALACA+JBV->JBV_ITEM)) //Localiza se existe algum requerimento
									JBH->(dbSetOrder(7)) // Filial+CODIDE+TIPSOL+TIPO
									If JBH->(DbSeek(xFilial("JBH") + PadR(JA2->JA2_NUMRA, TamSX3("JBH_CODIDE")[1]) + "2" + JDW->JDW_TIPREQ )) //2 = Aluno - Procura se o aluno solicito o requerimento
										If JDW->JDW_PAGO == "2" .AND. JBH->JBH_STATUS == "1" //Nao e requerimento pago e situcao nao e cancelada ou indeferido
											lMat   := .T.
										ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "1" .AND. JBH->JBH_STDOCU <> "4" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, somente 1 requerimento para todas as solicitacoes, nao utilizado ainda e nao esta cancelado ou indeferido
											lMat     := .T.
											lAltJBH  := .T.
										ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "2" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, pode ser usado varias vezes e situacao nao e cancelada ou indeferido.
											lMat    := .T.
											lAltJBH := .T.
										Else
											lMat    := .F.
											cMens   := STR0164 //"Nao existe requerimento disponivel para a Exclusão da disciplina."
										Endif
										iF lAltJBH
											Aadd(aDadosJBH, JBH->JBH_NUM)
										Endif
									Else //Aluno nao solicitou o requerimento, inclusao nao e permitida
										lMat := .F.
										cMens := STR0165 //"Aluno não solicitou requerimento para a Exclusão da disciplina"
									Endif
								Else //Nao existe requerimento, entao pode incluir
									lMat  := .T.
								Endif
								RestArea(aArea)
							Else
								cMens := STR0166 //"Prazo para Exclusão já ultrapassado."
		
							Endif
						Endif
					
						JDY->(dbSetOrder(3))//Filial+codcalen+item
					
						If !lMat .AND.  !lAchou .AND. JDY->(DbSeek(xFilial("JDY")+JAH->JAH_CURSO+JAR->JAR_PERLET))
							lAchou := .T.
						
							If dDataBase < JBV->JBV_DTINI // Dt inicial de matricula menor que data atual
								cMens := STR0163 //"Exclusão de disciplina não pode ser realizada, pois a data está fora do calendário de disciplinas."
								lMat  := .F.
							ElseIF dDataBase <= JBV->JBV_DTFIM //Data base maior que data final do item
								aArea := JBV->(GetArea()) //Guardar posicao da tabela para poder navegar nela.
								JDW->(dbSetOrder(1)) //Filial+Cod+Item
							
								If JDW->(DbSeek(xFilial("JDW")+JAR->JAR_CALACA+JBV->JBV_ITEM)) //Localiza se existe algum requerimento
									JBH->(dbSetOrder(7)) // Filial+CODIDE+TIPSOL+TIPO
								
									If JBH->(DbSeek(xFilial("JBH") + PadR(JA2->JA2_NUMRA, TamSX3("JBH_CODIDE")[1]) + "2" + JDW->JDW_TIPREQ )) //2 = Aluno - Procura se o aluno solicito o requerimento
										If JDW->JDW_PAGO == "2" .AND. JBH->JBH_STATUS == "1" //Nao e requerimento pago e situcao nao e cancelada ou indeferido
											lMat   := .T.
										ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "1" .AND. JBH->JBH_STDOCU <> "4" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, somente 1 requerimento para todas as solicitacoes, nao utilizado ainda e nao esta cancelado ou indeferido
											lMat     := .T.
											lAltJBH  := .T.
										ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "2" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, pode ser usado varias vezes e situacao nao e cancelada ou indeferido.
											lMat    := .T.
											lAltJBH := .T.
										Else
											lMat    := .F.
											cMens   := STR0164 //"Nao existe requerimento disponivel para a exclusão de disciplinas."
										Endif
										iF lAltJBH
											Aadd(aDadosJBH, JBH->JBH_NUM)
										Endif
									Else //Aluno nao solicitou o requerimento, matricula nao e permitida
										lMat := .F.
										cMens := STR0165 //"Aluno não solicitou requerimento para a exclusão de disciplina"
									Endif
								Else //Nao existe requerimento, entao pode incluir a disciplina
									lMat  := .T.
								Endif
							
								RestArea(aArea)
							Else
								cMens := STR0166 //"Prazo para Exclusão já ultrapassado."
							Endif
						Endif
					
						JDY->(dbSetOrder(2))//Filial+codcalen+item
					
						If  !lMat .AND. !lAchou .AND. JDY->(DbSeek(xFilial("JDY")+JAH->JAH_CURSO+JAH->JAH_TURNO))
							lAchou := .T.
						
							If dDataBase < JBV->JBV_DTINI // Dt inicial de matricula menor que data atual
								cMens := STR0163 //"Exclusão de disciplina não pode ser realizada, pois a data está fora do calendário de disciplinas."
								lMat  := .F.
							ElseIF dDataBase <= JBV->JBV_DTFIM //Data base maior que data final do item
								aArea := JBV->(GetArea()) //Guardar posicao da tabela para poder navegar nela.
								JDW->(dbSetOrder(1)) //Filial+Cod+Item
							
								If JDW->(DbSeek(xFilial("JDW")+JAR->JAR_CALACA+JBV->JBV_ITEM)) //Localiza se existe algum requerimento
									JBH->(dbSetOrder(7)) // Filial+CODIDE+TIPSOL+TIPO
								
									If JBH->(DbSeek(xFilial("JBH") + PadR(JA2->JA2_NUMRA, TamSX3("JBH_CODIDE")[1]) + "2" + JDW->JDW_TIPREQ )) //2 = Aluno - Procura se o aluno solicito o requerimento
										If JDW->JDW_PAGO == "2" .AND. JBH->JBH_STATUS == "1" //Nao e requerimento pago e situcao nao e cancelada ou indeferido
											lMat   := .T.
										ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "1" .AND. JBH->JBH_STDOCU <> "4" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, somente 1 requerimento para todas as solicitacoes, nao utilizado ainda e nao esta cancelado ou indeferido
											lMat     := .T.
											lAltJBH  := .T.
										ElseIf JDW->JDW_PAGO == "1" .AND. JDW->JDW_TIPO == "2" .AND. JBH->JBH_STATUS == "1" //Requerimento precisa ser pago, pode ser usado varias vezes e situacao nao e cancelada ou indeferido.
											lMat    := .T.
											lAltJBH := .T.
										Else
											lMat    := .F.
											cMens   := STR0164 //"Nao existe requerimento disponivel para a exclusão da disciplina"
										Endif
										iF lAltJBH
											Aadd(aDadosJBH, JBH->JBH_NUM)
										Endif
									Else //Aluno nao solicitou o requerimento, matricula nao e permitida
										lMat := .F.
										cMens := STR0165 //"Aluno não solicitou requerimento para a exclusão da disciplina"
									Endif
								Else //Nao existe requerimento, entao pode matricular
									lMat  := .T.
								Endif
								RestArea(aArea)
							Endif
						Endif
					Endif
				
					JBV->(dbSkip())
				ENDDO
			
				If Empty(cMens) .And. !lMat
					cMens := STR0167 //"Exclusão da disciplina não pode ser realizada, pois não foram encontrados itens de exclusão de disciplinas no Calendário Acadêmico."
				EndIf
			Else
				lMat := .T.
			Endif
		Else
			lMat := .T.
		Endif
	Endif
	
	If lMat .AND. cAcclmat == "1" .AND. lExistJGO//Inclusao/Exclusao de disciplina autorizada segundo o sistema. Verificar parametro de liberacao.
		lMat := .F.
	   	JGO->(dbGoTop())	
		JGO->(dbSetOrder(1))
		If JGO->(dbSeek(xFilial("JGO") + RetCodUsr()))
			If !lMarca
				If JGO->JGO_EXCDIS == "1" //Usuario pode excluir mesmo fora do prazo
					lMat := .T.
					lGravJE1 := .T.
				Else
					cMens := STR0193 //"Usuário não autorizado a realizar inclusão/exclusão de disciplina fora do prazo
					lMat := .F.
					lGravJE1 := .F.
				Endif
			Endif
		Else
			cMens := STR0193 //"Usuário não autorizado a realizar inclusão/exclusão de disciplina fora do prazo
			lMat := .F.
			lGravJE1 := .F.
		Endif
	
		If !lMat

			If cAcclmat == "2"
				cMens := STR0191 + CHR(10) + STR0192 //"O parametro que libera a matricula fora do prazo MV_ACCLMAT," + CHR(10) + "esta com o valor 2 = Não. Com isso a exclusão não é permitia"
				MsgAlert(cMens)
				lMat := .F.
				lGravJE1 := .F.
				Return
			Else
				cMens := STR0160 //"O usuário não possui autorização para realizar essa matrícula fora do prazo."
				MsgAlert(cMens)
				lMat := .F.
				lGravJE1 := .F.
				Return			
			Endif

		Endif
	Else
		lGravJE1 := .F.
		If !lMat
			MsgAlert(cMens)
			Return
		Endif
	
	Endif

	If lGravJE1 //Grava log de matricula em curso fora do calendario academico
		cCpoVar := "JE1_USER|JE1_DTLIB|JE1_HORLIB|JE1_CURVIG|JE1_PERLET|JE1_HABILI|JE1_TURMA|JE1_NUMRA|JE1_TIPO|JE1_MOTIVO|JE1_DISCIP"
	
		Inclui := .T.
		Altera := .F.
		nOpc   := 3
		aRotina[3, 4] := 3
	
		dbSelectArea("JE1")
	
		RegToMemory( "JE1", .T. )
	
		M->JE1_USER  := RetCodUsr()
		M->JE1_NOMEU := cUserName
		M->JE1_DTLIB := dDataBase
		M->JE1_HORLIB:= Time()
		M->JE1_CURVIG:= cCurso
		M->JE1_PERLET:= cPerlet
		M->JE1_HABILI:= cHabilitacao
		M->JE1_TURMA := cTurma
		M->JE1_NUMRA := JA2->JA2_NUMRA
		M->JE1_NOME  := JA2->JA2_NOME
		If !lMarca
			M->JE1_TIPO  := "3"
		Endif
		aAlterar := {"JE1_MOTIVO"}
		dbSelectArea("JE1")
		DEFINE MSDIALOG oDlg1 TITLE "Log" FROM 9,0 TO 28,80 OF oMainWnd
		EnChoice( "JE1", JE1->( Recno() ), nOpc, , , , , , , , , , , , ,.T. )
		ACTIVATE MSDIALOG oDlg1 ON INIT EnchoiceBar(oDlg1, { || If(Obrigatorio(aGets, aTela), (nMat := 1, oDlg1:End()), nMat := 0) }, { || nMat := 0, oDlg1:End()} )
	
		If nMat == 1
			RecLock("TR4", .T.)
			TR4->TR4_USER   := M->JE1_USER
			TR4->TR4_DTLIB  := M->JE1_DTLIB
			TR4->TR4_HORLIB := M->JE1_HORLIB
			TR4->TR4_CURVIG := M->JE1_CURVIG
			TR4->TR4_PERLET := M->JE1_PERLET
			TR4->TR4_HABILI := M->JE1_HABILI
			TR4->TR4_TURMA  := M->JE1_TURMA
			TR4->TR4_NUMRA  := M->JE1_NUMRA
			TR4->TR4_TIPO   := M->JE1_TIPO
			TR4->TR4_MOTIVO := M->JE1_MOTIVO
			TR4->TR4_DISCIP := M->JE1_DISCIP
			TR4->D_E_L_E_T_ := " "
			MsUnlock()
		ElseIf nMat == 0
			lMatricula := .F.
			lGravJE1 := .F.
			Return
		Endif

		aRotina[3, 4] := 2
		lGravJE1 := .F.
	Endif

	nTempTRB := TRB->(Recno())

	if JAS->JAS_ESCDIA == "1"
		aAdd(aDiscDiaSem, { TRB->(Recno()), TRB->TRB_DIASEM, TRB->TRB_HORA1, TRB->TRB_HORA2, TRB->TRB_DISCIP, TRB->TRB_CODCUR, TRB->TRB_PERLET, TRB->TRB_HABILI, TRB->TRB_TURMA, TRB->TRB_OUTCUR, TRB->TRB_OUTPER, TRB->TRB_OUTHAB, TRB->TRB_OUTTUR, .T., if( lSubTurma, TRB->TRB_SUBTUR, Space(4) ) })
	else
		TRB->(dbSetOrder(3))
		TRB->(dbSeek(cCurso + cPerLet + cHabilitacao + cTurma + cDisciplin))
		While TRB->TRB_CODCUR  == cCurso .And. TRB->TRB_PERLET == cPerLet .And. TRB->TRB_HABILI == cHabilitacao .And. TRB->TRB_TURMA == cTurma .And. TRB->TRB_DISCIP == cDisciplin .And. ! TRB->(Eof())
			If !lSubTurma .or. Empty(TRB->TRB_SUBTUR) .or. Alltrim(TRB->TRB_SUBTUR) == Alltrim(cSubMark) .or. !Empty(TRB->TRB_OUTCUR)
				Aadd(aDiscDiaSem, { TRB->(Recno()), TRB->TRB_DIASEM, TRB->TRB_HORA1, TRB->TRB_HORA2, TRB->TRB_DISCIP, TRB->TRB_CODCUR, TRB->TRB_PERLET, TRB->TRB_HABILI, TRB->TRB_TURMA, TRB->TRB_OUTCUR, TRB->TRB_OUTPER, TRB->TRB_OUTHAB, TRB->TRB_OUTTUR, .F., if( lSubTurma, TRB->TRB_SUBTUR, Space(4) ) })
			EndIf
			TRB->(dbSkip())
		End

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Restaura a posicao do Arquivo de trabalho TRB.                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TRB->(dbSetOrder(1))
		TRB->(dbGoto(nTempTRB))
	endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza a marca no Arquivo de Trabalho.                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lAtualiza
		For nA := 1 To Len(aDiscDiaSem)
			TRB->(dbSetOrder(3))
			TRB->(DbGoto(aDiscDiaSem[nA][1]))
			RecLock("TRB", .F.)
			TRB->TRB_OK := "  "
			TRB->(MsUnlock())
		Next nA
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura a posicao do Arquivo de trabalho TRB.                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TRB->(dbSetOrder(1))
	TRB->(dbGoto(nTempTRB))

	TRB->(dbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a posicao do Arquivo de trabalho TRB.                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRB->(dbSetOrder(1))
TRB->(dbGoto(nRecnoTRB))

If lAtualiza
	If     nEstou == 1
		oMarkSegunda:oBrowse:Refresh()
	ElseIf nEstou == 2
		oMarkTerca:oBrowse:Refresh()
	ElseIf nEstou == 3
		oMarkQuarta:oBrowse:Refresh()
	ElseIf nEstou == 4
		oMarkQuinta:oBrowse:Refresh()
	ElseIf nEstou == 5
		oMarkSexta:oBrowse:Refresh()
	ElseIf nEstou == 6
		oMarkSabado:oBrowse:Refresh()
	ElseIf nEstou == 7
		oMarkDomingo:oBrowse:Refresh()
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Dialog com as disciplinas e aulas que não puderam ser desmarcadas.        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(aNaoDesm)

	DEFINE MSDIALOG oDlgOpcao TITLE STR0217 FROM 00,00 TO nTmanho1,700 PIXEL  //"Aulas nao desmarcadas"

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta a ListBox com as opcoes de curso.                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ nTmanho2,05 LISTBOX oListOpcao Fields HEADER STR0218, STR0219, STR0220, STR0221, STR0222, STR0223 SIZE 340,100 OF oDlgOpcao PIXEL	//"Dia da semana"###"Hora 1"###"Hora 2"###"Disciplina"###"Descrição"###"Motivo"

		oListOpcao:SetArray(aNaoDesm)
		oListOpcao:bLine := { || {	aNaoDesm[oListOpcao:nAt,01],;   // Dia da semana
									aNaoDesm[oListOpcao:nAt,02],;   // Hora 1
									aNaoDesm[oListOpcao:nAt,03],;   // Hora 2
									aNaoDesm[oListOpcao:nAt,04],;   // Codigo da disciplina
									aNaoDesm[oListOpcao:nAt,05],;   // Descricao da disciplina
									aNaoDesm[oListOpcao:nAt,06] }}  // Motivo

	ACTIVATE MSDIALOG oDlgOpcao ON INIT EnchoiceBar(oDlgOpcao, { || nOpca := 1, oDlgOpcao:End() }, { || nOpca := 2, oDlgOpcao:End() } ) CENTER
EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AC060DIASEM    ³ Autor ³ Marcos Cesar    ³ Data ³ 02/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o nome do dia da semana correspondente.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AC060DIASEM(ExpC1)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Numero do dia da semana                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Acaa060                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AC060DIASEM(cDia)

Local aTitles := {	STR0045,;  //"Domingo"
					STR0039,;  //"Segunda"
					STR0040,;  //"Terça"
					STR0041,;  //"Quarta"
					STR0042,;  //"Quinta"
					STR0043,;  //"Sexta"
					STR0044 }  //"Sábado"

Return aTitles[Val(cDia)]

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac060AtuCompºAutor  ³Alberto Deviciente  º Data ³ 15/Fev/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exclui ou Atualiza os Componentes do curso (JI6) se for      º±±
±±º          ³ estorno                                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional - Componentes Curriculares                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Ac060AtuComp( cRA, cCodCur, cPerLet, cHabili )
Local aArea 	:= GetArea()
Local cQuery 	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso seja estorno da matricula para um determinado periodo, soh atualiza a situacao do aluno para os componentes  ³
//³que pertencem a este periodo.                                                                                     ³
//³Caso seja estorno da matricula do curso, entao exclui todos os componentes do curso.                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//Verifica se o aluno estah matriculado em outros periodos para o mesmo curso
cQuery := " SELECT COUNT(*) AS QTD "
cQuery += "   FROM " +RetSQLName("JBE")+ " JBE "
cQuery += "  WHERE JBE_FILIAL = '"+xFilial("JBE")+"'"
cQuery += "    AND JBE_NUMRA= '"+cRA+"' "
cQuery += "    AND JBE_CODCUR = '"+cCodCur+"' "
cQuery += "    AND JBE_PERLET <> '"+cPerLet+"' "
cQuery += "    AND JBE.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery( cQuery )

dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QTDJBE", .F., .F. )

//Se o aluno estiver matriculado em mais de um periodo para o mesmo curso, entao atualiza a situacao 
//dos Componentes (JI6) que pertencem apenas ao periodo letivo que estah sofrendo o estorno
if QTDJBE->QTD > 0
	
	//Seleciona todos os Componentes do curso e periodo letivo que o aluno estah sofrendo o estorno
	cQuery := " SELECT JI3_COMP "
	cQuery += "   FROM " +RetSQLName("JI3")+ " JI3 "
	cQuery += "  WHERE JI3_FILIAL = '"+xFilial("JI3")+"' "
	cQuery += "    AND JI3_CODCUR = '"+cCodCur+"' "
	cQuery += "    AND JI3_PERLET = '"+cPerLet+"' "
	cQuery += "    AND JI3_HABILI = '"+cHabili+"' "
	cQuery += "    AND JI3.D_E_L_E_T_ = ' ' "
	
	cQuery := ChangeQuery( cQuery )
	
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "JI3COMP", .F., .F. )
	
	dbSelectArea("JI6")
	JI6->( dbSetOrder(1) ) //JI6_FILIAL+JI6_NUMRA+JI6_CODCUR+JI6_COMP
	
	while JI3COMP->( !EoF() )
	
		//Busca o componente do curso a ser atualizado
		if JI6->( dbSeek(xFilial("JI6")+cRA+cCodCur+JI3COMP->JI3_COMP) )	
			RecLock( "JI6", .F. )
			JI6->JI6_SITUAC := "A" //A Cursar
			JI6->JI6_ANOLET := ""
		 	JI6->JI6_PERIOD := ""
			JI6->JI6_CHREAL := 0
			JI6->JI6_CHREAL := 0
			JI6->( MsUnLock() )
		endif
		JI3COMP->( dbSkip() )
	end
	
	JI3COMP->( dbCloseArea() )

else //Senao exclui todos os Componentes do curso
	
	//Varre a tabela JI6 buscando todos os componentes do curso a serem excluidos
	dbSelectArea("JI6")
	JI6->( dbSetOrder(1) ) //JI6_FILIAL+JI6_NUMRA+JI6_CODCUR+JI6_COMP
	JI6->( dbSeek(xFilial("JI6")+cRA+cCodCur) )
	
	while JI6->( !Eof() .and. JI6_FILIAL+JI6_NUMRA+JI6_CODCUR == xFilial("JI6")+cRA+cCodCur )
		RecLock( "JI6", .F. )
		JI6->( dbDelete() )
		JI6->( MsUnLock() )
		JI6->( DbSkip() )
	end
endif

QTDJBE->( dbCloseArea() )
	
RestArea( aArea )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A060DispCompºAutor  ³Alberto Deviciente  º Data ³ 19/Set/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Atualiza o status dos Componentes do curso (JI6) caso existirº±±
±±º          ³ dispensa de disciplinas                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional - Componentes Curriculares                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A060DispComp(cNumRa, cCodCur, cPerlet, cHabili, cTurma, cTpOper, aDisExclJCO)
Local aArea  	:= GetArea()
Local cAlias 	:= GetNextAlias()
Local cQuery 	:= ""
Local nPeso     := 0
Local cCompAnt  := ""
Local nMedia    := 0
Local nQtdDis   := 0
Local aRecPer   := {}
Local nX 		:= 0

if "1" $ cTpOper //1=Indica que foi excluida a dispensa da JCO
	
	for nX:=1 to Len(aDisExclJCO)
		
		JAS->( dbSetOrder(5) )//JAS_FILIAL+JAS_CODDIS+JAS_CODCUR+JAS_PERLET+JAS_HABILI
		if JAS->( dbSeek( xFilial("JAS")+aDisExclJCO[nX] ) )
			//Se nao encontrar disciplina na JC7 atualiza o status do componente como "A CURSAR"
			JC7->( dbSetOrder(4) )//JC7_FILIAL+JC7_NUMRA+JC7_CODCUR+JC7_DISCIP+JC7_PERLET+JC7_HABILI+JC7_TURMA
			if !JC7->( dbSeek( xFilial("JC7")+cNumRa+JAS->JAS_CODCUR+JAS->JAS_CODDIS+JAS->JAS_PERLET+JAS->JAS_HABILI ) )
				JI6->( dbSetOrder(1) )//JI6_FILIAL+JI6_NUMRA+JI6_CODCUR+JI6_COMP
				if JI6->( dbSeek( xFilial("JI6")+cNumRa+JAS->JAS_CODCUR+JAS->JAS_COMP ) )
					RecLock("JI6", .F.)
					JI6->JI6_SITUAC := "A" //A CURSAR
					JI6->JI6_MEDFIM := 0
					JI6->JI6_ANOLET := ""
				 	JI6->JI6_PERIOD := ""
					JI6->( MsUnLock() )
				endif

				
			endif
		endif
		
	next nX
	
endif

if "2" $ cTpOper //2=Indica que foi gravado dispensa na JCO
	cQuery := "SELECT JCO_CODCUR CODCUR, JCO_PERLET PERLET, JCO_HABILI HABILI, JCO_DISCIP DISCIP, JAS_COMP COMP, JCO_MEDFIM MEDFIM, JAS_PESO PESO, "
	cQuery += "       (SELECT COUNT(JAS_COMP) "
	cQuery += "          FROM "+RetSQLName("JAS")+" JAS1 "
	cQuery += "         WHERE JAS1.JAS_FILIAL = '"+xFilial("JAS")+"' "
	cQuery += "           AND JAS1.JAS_CODCUR = JCO_CODCUR "
	cQuery += "           AND JAS1.JAS_PERLET = JCO_PERLET "
	cQuery += "           AND JAS1.JAS_HABILI = JCO_HABILI "
	cQuery += "           AND JAS1.JAS_COMP   = JAS.JAS_COMP "
	cQuery += "           AND JAS1.D_E_L_E_T_ = ' ') AS QTD "
	cQuery += "  FROM "+RetSQLName("JCO")+" JCO, "+RetSQLName("JAS")+" JAS "
	cQuery += " WHERE JCO_FILIAL = '"+xFilial("JCO")+"' "
	cQuery += "   AND JAS.JAS_FILIAL = '"+xFilial("JAS")+"' "
	cQuery += "   AND JCO_NUMRA = '"+cNumRa+"' "
	cQuery += "   AND JCO_CODCUR = '"+cCodCur+"' "
	cQuery += "   AND JCO_CODCUR = JAS.JAS_CODCUR "
	cQuery += "   AND JCO_PERLET = JAS.JAS_PERLET "
	cQuery += "   AND JCO_HABILI = JAS.JAS_HABILI "
	cQuery += "   AND JCO_DISCIP = JAS.JAS_CODDIS "
	cQuery += "   AND JCO.D_E_L_E_T_ = ' ' "
	cQuery += "   AND JAS.D_E_L_E_T_ = ' ' "
	cQuery += " ORDER BY COMP "
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
	
	while (cAlias)->( !EoF() )
	
		if cCompAnt <> (cAlias)->COMP
			nQtdDis 	:= (cAlias)->QTD
			cCompAnt 	:= (cAlias)->COMP
			nPeso  		:= 0
			nMedia 		:= 0
		endif
		
		nQtdDis--
		nMedia += (cAlias)->MEDFIM * (cAlias)->PESO
		nPeso  += (cAlias)->PESO
		
		if nQtdDis == 0 //Pode dispensar o componente
			
			nMedia := nMedia / nPeso
			
			JI6->( dbSetOrder(1) )//JI6_FILIAL+JI6_NUMRA+JI6_CODCUR+JI6_COMP
			if JI6->( dbseek( xFilial("JI6")+cNumRa+cCodCur+(cAlias)->COMP ) )
		
			    //Recuperar Ano Letivo e Periodo do Ano da Disciplina do Componente
			    aRecPer := ACRecPer(cNumra, (cAlias)->COMP, (cAlias)->CODCUR, (cAlias)->PERLET, (cAlias)->HABILI)
			    
				RecLock("JI6", .F.)
				JI6->JI6_SITUAC := "8" //Dispensado
				JI6->JI6_MEDFIM := nMedia
				JI6->JI6_ANOLET := aRecPer[1][1]
			 	JI6->JI6_PERIOD := aRecPer[1][2]
				JI6->( MsUnLock() )
				
			endif
			
		endif
		
		(cAlias)->( dbSkip() )
	end
	
	(cAlias)->( dbcloseArea() )

endif

RestArea( aArea )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ac060Fcurso ºAutor  ³ Otacilio A. Junior º Data ³ 04/Mar/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se o curso a ser cadastrado em outras grades e o    º±±
±±º          ³ ultimo periodo do curso vigente para liberar a inclusao.     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ac060fcurso(cCodCur,cAnolet,cPeriod,cPerlet,cProxHabili)
Local lFimCurso  := .F.
Local cProxPerLet:= ""
Local cUnidade   := "" 
Local lNaoCic		:= JAH->( FieldPos("JAH_MANCIC")) > 0 

	JAH->( dbSetOrder(1) )
	JAH->( dbSeek(xFilial("JAH") + cCODCUR) )
    cUnidade := JAH->JAH_UNIDADE 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Obtem o proximo Periodo Letivo.                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lNaoCic .and. JAH->JAH_MANCIC == "1"  // quando nao ciclico pela
		cProxPerLet := A351GetPer(cCODCUR, cAnolet, cPeriod )
	else
		cProxPerLet := Soma1(cPERLET) // Obtem a proxima serie do aluno.
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Pesquisa a Habilitacao do proximo periodo letivo      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    JAR->( dbSetOrder(1) )
	if JAR->( dbSeek(xFilial("JAR") + cCODCUR + cProxPerLet ) )  
		cProxHabili := JAR->JAR_HABILI    
	EndIf
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pesquisa o proximo Periodo Letivo no Arquivo JAR (Curso Vigente x Periodo ³
	//³ Letivo).                                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	JAR->( dbSetOrder(1) )
	If JAR->( dbSeek(xFilial("JAR") + cCODCUR + cProxPerLet + cProxHabili ) )
		lFimCurso := .F.
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ VerIfica se eh curso de grade aberta e encerra o aluno caso nao seja ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If JAH->JAH_TIPO <> '005'
			lFimCurso := .T.
		else
			lFimCurso 	:= .F.
		EndIf
	EndIf
Return(lFimCurso)               



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAINDCUR   ºAutor  ³Luis Gustavo      º Data ³  05/06/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Ordena os cursos listados de acordo com o indice          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function ACAINDCUR()

if oInd:Nat ==1
	aCursos := ASort( aCursos,,, {|x,y| x[14]+x[20]+Str(x[19]) > y[14]+y[20]+Str(y[19]) } )
	aListCur:= ASort( aListCur,,, {|x,y| x[14]+x[20]+Str(x[19]) > y[14]+y[20]+Str(y[19]) } )
ElseIf oInd:Nat == 2
	aCursos := ASort( aCursos,,, {|x,y| x[2]+x[4] > y[2]+y[4] } )
	aListCur:= ASort( AlistCur,,, {|x,y| x[2]+x[4] > y[2]+y[4] } )
Endif

oListOpcao:Refresh()


Return 
       
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A060MsgAbtºAutor  ³Cesar A. Bianchi    º Data ³  05/08/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Exibe a mensagem para o usuario escolher entre o abatimento º±±
±±º          ³ou nao do valor da disciplina dispensada/Aprov de Estudos doº±±
±±º          ³curso tipo forma de pagamentro. Alternativa ao MsgYesNo poisº±±
±±º          ³necessita tambem que o botao cancelar seja exibido, anulandoº±±
±±º          ³as operacoes.                                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP811 - Gestao Educacional - Movimentacao Alunos           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/                  
Static Function A060MsgAbt(nAbat)
Local aRet := {}
Local nOpc := 0          
Private oDlgPerg 
Private oSayMsg
Private oBtn1
Private oBtn2
Private oBtn3
Default nAbat := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Objeto Dialog ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oDlgPerg:= MSDIALOG():Create()
oDlgPerg:cName     := "oDlgPerg"
oDlgPerg:cCaption  := STR0118
oDlgPerg:nLeft     := 370
oDlgPerg:nTop      := 380
oDlgPerg:nWidth    := 250
oDlgPerg:nHeight   := 150
oDlgPerg:lShowHint := .F.
oDlgPerg:lCentered := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
//³Objeto oSay³
//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
oSayMsg:= TSAY():Create(oDlgPerg)
oSayMsg:cName := "oSayMsg"
oSayMsg:cCaption := STR0207 + AllTrim(Transform(nAbat,"@E 999,999,999.99"))+ STR0208   //"O valor para abatimento da disciplina é de R$ "###". Confirma o abatimento nos títulos de matrícula e mensalidade do aluno?"
oSayMsg:nLeft := 15
oSayMsg:nTop := 15
oSayMsg:nWidth := 210
oSayMsg:nHeight := 60
oSayMsg:lShowHint := .F.
oSayMsg:lReadOnly := .F.
oSayMsg:Align := 0
oSayMsg:lVisibleControl := .T.
oSayMsg:lWordWrap := .F.
oSayMsg:lTransparent := .F.   
   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Botao 1 - SIM³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oBtn1:= TButton():Create(oDlgPerg)
oBtn1:cName     := "oBtn1"
oBtn1:cCaption  := STR0151  //Sim
oBtn1:nLeft     := 15
oBtn1:nTop      := 90
oBtn1:nHeight   := 20
oBtn1:nWidth    := 55
oBtn1:lShowHint := .F.
oBtn1:lReadOnly := .F.
oBtn1:Align     := 0
oBtn1:bAction   := {|| nOpc := 1, oDlgPerg:end() }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Botao 2 - NAO³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oBtn2:= TButton():Create(oDlgPerg)
oBtn2:cName     := "oBtn2"
oBtn2:cCaption  := STR0152 //Nao
oBtn2:nLeft     := 85
oBtn2:nTop      := 90
oBtn2:nHeight   := 20
oBtn2:nWidth    := 55
oBtn2:lShowHint := .F.
oBtn2:lReadOnly := .F.
oBtn2:Align     := 0
oBtn2:bAction   := {|| nOpc := 2, oDlgPerg:end() }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Botao 3 - Cancel³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oBtn3:= TButton():Create(oDlgPerg)
oBtn3:cName     := "oBtn3"
oBtn3:cCaption  := STR0241  //Cancelar
oBtn3:nLeft     := 156
oBtn3:nTop      := 90
oBtn3:nHeight   := 20
oBtn3:nWidth    := 70
oBtn3:lShowHint := .F.
oBtn3:lReadOnly := .F.
oBtn3:Align     := 0
oBtn3:bAction   := {|| nOpc := 3, oDlgPerg:end() }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Exibe a tela apos termino de montagem dos componetes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oDlgPerg:Activate() 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define o retorno conforme o botao clicado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if nOpc == 1
	aADD(aRet,{.T.,1})
elseif nOpc == 2
	aADD(aRet,{.T.,2})
else 
	aADD(aRet,{.F.,3})
endif

Return aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAA060 ºAutor ³Luis Gustavo de Oliveira   ºData ³  09/30/08º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se todas as diciplinas obrigatórias estão na grade º±±
±±º          ³ de aula , caso não esteja não permite a matricula e emite  º±±
±±º          ³ mensagem de aviso.                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

FUNCTION AC060GOk(cCur, cPLet, cHabil,cTur, lMat)  
Local lRet 			:= .T.
Local cQuery		:= ""              
Local cAlias		:= GetNextAlias()
Local aArea 		:= ( GetArea() )
                                        
Default lMat := .T.                                        
            
If lMat // somente verifica a grade se for Matricula                                                
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Query para filtrar somente as disciplinas obrigatorias do periodo letivo ³
	//³que nao estao na grade do periodo do curso                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " SELECT JAS.JAS_CODDIS FROM " + RetSqlName("JAS") + " JAS "
	cQuery += " WHERE JAS.JAS_FILIAL = '" + xFilial("JAS") + "' "
	cQuery += " AND JAS.D_E_L_E_T_ = ' ' "
	cQuery += " AND JAS.JAS_CODCUR = '" + cCur + "' "
	cQuery += " AND JAS.JAS_PERLET = '" + cPLet + "' "
	cQuery += " AND JAS.JAS_HABILI = '" + cHabil + "' "
	cQuery += " AND JAS.JAS_TIPO = '1' "                      
	cQuery += " AND JAS.JAS_CODDIS NOT IN "
	cQuery += " (SELECT DISTINCT JBL.JBL_CODDIS FROM " + RetSqlName("JBL") + " JBL "
	cQuery += " WHERE JBL.JBL_FILIAL = '" + xFilial("JBL") + "' "
	cQuery += " AND JBL.JBL_CODCUR =  '" + cCur + "' "
	cQuery += " AND JBL.JBL_PERLET = '" + cPLet + "' "
	cQuery += " AND JBL.JBL_HABILI = '" + cHabil + "' "
	cQuery += " AND JBL.JBL_TURMA  = '" + cTur + "' "
	cQuery += " AND JBL.D_E_L_E_T_ = ' ' ) "
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )
		
	If (cAlias)->( !Eof() )
		lRet := .F.
	EndIf

	(cAlias)->(dbCloseArea())	   	
EndIf
	                  
If !lRet
	alert(STR0242)
Endif		   		   	

RestArea( aArea )
	   	
RETURN lRet
                                                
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

Local aRotAdic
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
//³    6 - Alteracao sem inclusao de registro                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local   aRotina := {{ STR0002, "AxPesqui"    , 0, 1 },;     //"Pesquisar"
					{ STR0003, "AC060Manut" , 0, 2 },;      //"Visualizar"
					{ STR0004, "AC060Manut" , 0, 2, 81 },;  //"Matricular"
					{ STR0005, "AC060Manut" , 0, 2, 82 },;  //"Alterar"
					{ STR0006, "AC060Manut" , 0, 2, 3 },;   //"Estorno"
					{ STR0007, "AC060LEGEN" , 0, 2 }}	     //"Legenda"
                  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada - Adiciona rotinas ao aRotina       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock("AC060ROT")
	aRotAdic := ExecBlock("AC060ROT", .F., .F.)
	If ValType(aRotAdic) == "A"
		aEval(aRotAdic,{|x| aAdd(aRotina,x)})
	EndIf
EndIf
Return aRotina                                        

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AC060EST  ºAutor  ³Luis Gustavo        º Data ³  06/16/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Função que verifica se o periodo que esta sendo estornado   º±±
±±º          ³eh o ultimo do curso e se eh de dependencia.                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


Function AC060EST ()

Local cQuery := ""
Local lRet	:=	.T.

cQuery := " SELECT MAX(JAR_PERLET) PERLET " 
cQuery += " FROM "+RetSqlName("JAR")+ " JAR "
cQuery += "	WHERE JAR_CODCUR = '" +JBE->JBE_CODCUR+ "' 
cQuery += " AND JAR_FILIAL   = '" +xFilial("JAR")+"' "
cQuery += " AND JAR.D_E_L_E_T_ <> '*' 
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "MAXPER", .F., .F. )
	
If JBE->JBE_PERLET == MAXPER->PERLET  .AND. JBE->JBE_TIPO == '2' 
	lRet := .F.
Endif
MAXPER->(dbCloseArea())

Return lRet


