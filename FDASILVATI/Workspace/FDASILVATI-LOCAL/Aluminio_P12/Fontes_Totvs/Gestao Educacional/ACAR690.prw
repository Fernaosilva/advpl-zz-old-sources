#Include "Acar690.ch" 
#include "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR690	³ Autor ³ Marco Aurelio         ³ Data ³ 24/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Relacao de disciplinas pre-requisitos e equivalencia        ³±±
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
/*/
Function ACAR690()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqTmp   := ""
cString   := "JAR"
aOrd	  := {}
nLastKey  := 0
m_pag     := 1
wnrel	  := "ACAR690"
titulo	  := STR0001 //	"Relatorio de disciplinas Pre-Requisitos e Equivalencia "
cDesc1	  := STR0002 //	"Emite listagem de alunos sem notas no 1º GQ e 2º GQ"
cDesc2	  := STR0003 //	"conforme parametros informados"
cDesc3    := ""
aReturn   := {STR0004, 1,STR0005, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
cPerg     := "ACR690"
nomeprog  := "ACAR690"			
cTamanho  := "M"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao dos parametros utilizados para filtro     	     ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ mv_par01	 // Unidade de                                   ³
//³ mv_par02	 // Unidade ate                                  ³
//³ mv_par03	 // Curso de                                     ³
//³ mv_par04	 // Curso ate                                    ³
//³ mv_par05	 // Ano De                                       ³
//³ mv_par06	 // Ano Ate                                      ³
//³ mv_par07	 // Periodo De                                   ³
//³ mv_par08	 // Periodo Ate                                  ³
//³ mv_par09	 // Disciplina De                                ³
//³ mv_par10	 // Disciplina Ate                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,cTamanho)

If nLastKey == 27
	Set Filter To
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter To
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama rotina para filtrar os dados conforme parametros ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Processa({||A690GeraTrb()})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da rotina de impressao do relat¢rio ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//RptStatus({||ProcRel690()})
RptStatus({|lEnd|PROCREL690(@lEnd,titulo,wnRel,cTamanho)})
RetIndex("JAE")

Return
       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A690GeraTrb³ Autor ³ Marco Aurelio        ³ Data ³ 24/12/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera arquivo TRB conforme parametros informados            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A690GeraTrb()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Sigaesp                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A690GeraTrb()
Local aCampos  := {}
Local cArqTmp  := ""
Local cQuery   := ""
Local nInd     := 0
Local nCont    := 0
Local nCont2   := 0
Local bCond    := { || }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho			       					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aCampos, { "CURPAD" , "C", TamSX3("JAH_CURSO")[1] , 0 })
Aadd(aCampos, { "VERSAO" , "C", TamSX3("JAH_VERSAO")[1], 0 })
Aadd(aCampos, { "PERLET" , "C", TamSX3("JAY_PERLET")[1], 0 })
Aadd(aCampos, { "HABILI" , "C", TamSX3("JAY_HABILI")[1], 0 })
Aadd(aCampos, { "UNIDAD" , "C", TamSX3("JAH_UNIDAD")[1], 0 })
Aadd(aCampos, { "DISC1"  , "C", TamSX3("JAE_CODIGO")[1], 0 })
Aadd(aCampos, { "DDISCIP", "C", 60, 0 })
Aadd(aCampos, { "DISC2"  , "C", TamSX3("JAE_CODIGO")[1], 0 })
Aadd(aCampos, { "DCURPAD", "C", TamSX3("JAF_DESC")[1]  , 0 })
Aadd(aCampos, { "CH"     , "N", TamSX3("JAE_CARGA")[1] , 0 })
Aadd(aCampos, { "CUREQUI", "C", TamSX3("JAH_CURSO")[1] , 0 })
Aadd(aCampos, { "VEREQUI", "C", TamSX3("JAH_VERSAO")[1], 0 })
Aadd(aCampos, { "TIPO"   , "C", 01, 0 })
Aadd(aCampos, { "DATA1"  , "D", TamSX3("JC8_DATA1")[1], 0 })
Aadd(aCampos, { "DATA2"  , "D", TamSX3("JC8_DATA2")[1], 0 })

cArqTmp := CriaTrab(aCampos,.T.)

dbUseArea( .T.,,cArqTmp, "TRB", .F., .F. )                               

IndRegua ("TRB",cArqTmp,"CURPAD+DISC1+TIPO")

cQuery := "SELECT "
cQuery += "JAY.JAY_CURSO CURSO, JAY.JAY_VERSAO VERSAO, JAY.JAY_PERLET PERLET, JAY.JAY_HABILI HABILI, JAF.JAF_DESC DCURPAD, JAY.JAY_CODDIS CODDIS, "
cQuery += "JAE.JAE_CARGA CH, JAE.JAE_DESC DDISCIP "
cQuery += "FROM " + RetSQLName("JAF") + " JAF, " + RetSQLName("JAY") + " JAY, " + RetSQLName("JAE") + " JAE "
cQuery += "WHERE JAF.JAF_FILIAL = '" + xFilial("JAF") + "' AND "
cQuery += "JAY.JAY_FILIAL = '" + xFilial("JAY") + "' AND "
cQuery += "JAE.JAE_FILIAL = '" + xFilial("JAE") + "' AND "
cQuery += "JAY.JAY_CURSO BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' AND "
cQuery += "JAY.JAY_CODDIS BETWEEN '" + mv_par09 + "' AND '" + mv_par10 + "' AND "
cQuery += "JAF.JAF_COD = JAY.JAY_CURSO AND "
cQuery += "JAF.JAF_VERSAO = JAY.JAY_VERSAO AND "
cQuery += "JAF.JAF_ATIVO = '1' AND "
cQuery += "JAY.JAY_CODDIS = JAE.JAE_CODIGO AND "
cQuery += "JAF.D_E_L_E_T_ <> '*' AND "
cQuery += "JAY.D_E_L_E_T_ <> '*' AND "
cQuery += "JAE.D_E_L_E_T_ <> '*' "
cQuery += "ORDER BY CURSO, VERSAO "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)
TcSetField( "SQL", "CH", "N", 4, 0 )

cQuery := "SELECT "
cQuery += "JBZ.JBZ_CURSO CURSO, JBZ.JBZ_VERSAO VERSAO, JBZ.JBZ_PERLET PERLET, JBZ.JBZ_HABILI HABILI, JBZ.JBZ_CODDIS CODDIS, "
cQuery += "JBZ.JBZ_PREREQ PREREQ, JAE.JAE_CARGA CH, JAE.JAE_DESC DDISCIP, JAF.JAF_DESC DCURSO "
cQuery += "FROM " + RetSQLName( "JBZ" ) + " JBZ, " + RetSQLName( "JAY" ) + " JAY, " + RetSQLName( "JAE" ) + " JAE, "
cQuery += RetSQLName( "JAF" ) + " JAF "
cQuery += "WHERE "
cQuery += "JBZ.JBZ_FILIAL = '  ' AND "
cQuery += "JAY.JAY_FILIAL = '  ' AND "
cQuery += "JAE.JAE_FILIAL = '  ' AND "
cQuery += "JAF.JAF_FILIAL = '  ' AND "	
cQuery += "JBZ.JBZ_CURSO BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' AND "
cQuery += "JBZ.JBZ_CODDIS BETWEEN '" + mv_par09 + "' AND '" + mv_par10 + "' AND "
cQuery += "JBZ.JBZ_CURSO = JAF.JAF_COD AND "
cQuery += "JBZ.JBZ_VERSAO = JAF.JAF_VERSAO AND "
cQuery += "JBZ.JBZ_CURSO = JAY.JAY_CURSO AND "
cQuery += "JBZ.JBZ_VERSAO = JAY.JAY_VERSAO AND "
cQuery += "JBZ.JBZ_PERLET = JAY.JAY_PERLET AND "
cQuery += "JBZ.JBZ_HABILI = JAY.JAY_HABILI AND "
cQuery += "JBZ.JBZ_CODDIS = JAY.JAY_CODDIS AND "
cQuery += "JAE.JAE_CODIGO = JAY.JAY_CODDIS AND "
cQuery += "JBZ.D_E_L_E_T_ <> '*' AND "
cQuery += "JAY.D_E_L_E_T_ <> '*' AND "
cQuery += "JAE.D_E_L_E_T_ <> '*' AND "
cQuery += "JAF.D_E_L_E_T_ <> '*' "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL2", .F., .T.)
TcSetField( "SQL2", "CH", "N", 4, 0 )      

dbSelectArea ("SQL2")
dbGoTop()

count to nCont2
dbGoTop()

dbSelectArea ("SQL")  
dbGoTop()

count to nCont
dbGoTop()

ProcRegua( nCont + nCont2 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona disciplinas de pre-requisito ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While SQL2->( ! EoF() )

	IncProc()

	RecLock( "TRB", .T. )
				          
	TRB->PERLET  := SQL2->PERLET
	TRB->HABILI  := SQL2->HABILI
	TRB->DISC1   := SQL2->CODDIS             
	TRB->DDISCIP := SQL2->DDISCIP
	TRB->TIPO    := "P"		// Pre-Requisito
	TRB->CURPAD  := SQL2->CURSO    
	TRB->VERSAO  := SQL2->VERSAO    
	TRB->DCURPAD := SQL2->DCURSO
	TRB->CH      := SQL2->CH
	TRB->DISC2   := SQL2->PREREQ

	TRB->( MsUnlock() )
     
	SQL2->( dbSkip() )

EndDo
                          
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca equivalencias das disciplinas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While SQL->(!Eof())
                  
	IncProc()
                              
	For nInd := 1 To 2

		JC8->( dbSetOrder( nInd ) )	// JC8_FILIAL + JC8_DISC1 + JC8_DISC2 + JC8_CURSO
		JC8->( dbSeek( xFilial( "JC8" ) + SQL->CODDIS ) )
		
		If nInd == 1
			bCond	:= { || JC8->JC8_DISC1 == SQL->CODDIS }
		Else
			bCond 	:= { || JC8->JC8_DISC2 == SQL->CODDIS }
		EndIf				                                 
    
		Do While JC8->( ! EoF() .And. Eval( bCond ) )
		                                                                             
			If Iif( nInd == 2, ( JC8->JC8_TIPO # "1" ), .T. )

				RecLock( "TRB", .T. )
							          
				TRB->PERLET  := SQL->PERLET
				TRB->HABILI  := SQL->HABILI
				TRB->DISC1   := SQL->CODDIS
				TRB->DDISCIP := SQL->DDISCIP
				TRB->TIPO    := "E"		// Equivalente
				TRB->CURPAD  := SQL->CURSO
				TRB->VERSAO  := SQL->VERSAO
				TRB->DCURPAD := SQL->DCURPAD
				TRB->CH      := SQL->CH
				TRB->DISC2   := Iif( nInd == 1, JC8->JC8_DISC2, JC8->JC8_DISC1 )
				TRB->CUREQUI := JC8->JC8_CURSO
				TRB->VEREQUI := JC8->JC8_VERSAO					
				TRB->DATA1   := JC8->JC8_DATA1
				TRB->DATA2   := JC8->JC8_DATA2
	
				TRB->( MsUnlock() )
				     
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se o curso estiver em branco, a equivalencia vale para qualquer curso, entao³
				//³ no relatorio deve sair todos os cursos em que a disciplina esta na grade    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If Empty( JC8->JC8_CURSO )
					Exit
				EndIf	

			EndIf
					
		   	JC8->( dbSkip() )
		
		EndDo

	Next nInd
	
	SQL->(dbSkip())
	
Enddo

Return        

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ProcRel690³ Autor ³ Marco Aurelio         ³ Data ³ 22/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Rotina para impressao da listagem                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ProcRel690()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Sigaesp                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION PROCREL690(lEnd,titulo,wnRel,cTamanho)

Local cQuebra  := ""	
Local cTipo    := ""
Local cDisc1   := ""
Local cDisPrEq := ""
Local aCurPad  := {}
Local lAcaLogo := ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entrada para o Logo.
Local li       := 80					// Contadores de linha e pagina

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo := IIF(aReturn[4]==1,15,18)
			
/*
0  	      1		    2 		  3		    4	      5		    6		  7		    8		  9		    0         1         2         3         4         5         6         7         8         9         0         2         3
01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
Codigo            Nome                                                          AASS      C.H.  Data Inicial  Data Final
                  Pre-Requisitos
                  CodDis           Descricao
                  Disciplinas Equivalentes
                  CodDis           Descricao
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para controlar cursor de progressao     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JAY->( dbSetOrder( 3 ) )

dbSelectArea("TRB")
dbGoTop()

SetRegua(LastRec())

While !Eof()
   
  	If lEnd
		li++                 
		// CANCELADO PELO OPERADOR
		@ PROW()+1,001 PSAY STR0021
		Exit
	EndIf                        

  	If li > 55 .Or. cQuebra # TRB->CURPAD
                                                      
		cQuebra:= TRB->CURPAD
                         
		// Curso :
		cabec1 := STR0022 + TRB->CURPAD + " - " + TRB->DCURPAD
		
  		If lAcaLogo
	  		Cabec(titulo,cabec1,"",nomeprog,cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo())
		Else
	  		Cabec(titulo,cabec1,"",nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
		EndIf
                  
		li := 7            
		@ li, 000 PSAY __PrtThinLine()
		li++
		// Codigo            Nome                                                                    C.H.
		@ li, 000 PSAY STR0018
		li ++
		@ li, 000 PSAY __PrtThinLine()				
		li++

  	EndIf
  	
  	Do While TRB->( ! EoF() .And. TRB->CURPAD == cQuebra )

	  	If li > 55
			AC690ImpCab( lAcaLogo, @li )
	  	EndIf

		cDisc1	:= TRB->DISC1
		cTipo	:= ""
		aCurPad	:= {}

  	    @ li, 000 PSAY TRB->DISC1
  	    @ li, 018 PSAY TRB->DDISCIP
  	    @ li, 090 PSAY TRB->CH Picture "9999"

  	    Do While TRB->( ! EoF() .And. TRB->CURPAD == cQuebra .And. TRB->DISC1 == cDisc1 )
        
       	  	If li > 55
				AC690ImpCab( lAcaLogo, @li )
		  	EndIf

			IncRegua()

			aCurPad := {}

			If TRB->TIPO == "P"
				If cTipo # TRB->TIPO
			  	    li += Iif( cTipo == "E", 1, 2 )
					cTipo := TRB->TIPO
			  	    // PRE-REQUISITOS: 
			  	    @ li, 018 PSAY STR0023
			 	EndIf
			Else                            
				If cTipo # TRB->TIPO
					cTipo := TRB->TIPO
  				    li +=2
  				    // DISCIPLINAS EQUIVALENTES:        
			  	    @ li, 018 PSAY STR0024
				EndIf
		 	EndIf

			li ++
  	             
	  	    @ li, 018 PSAY TRB->DISC2
	  	    @ li, 035 PSAY Left( Posicione( "JAE", 1, xFilial("JAE") + TRB->DISC2, "JAE_DESC" ), 50 )
	  	    @ li, 090 PSAY TRB->CH Picture "9999"

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime os cursos das disciplinas equivalentes³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cTipo == "E"

				li++
    
				If ! Empty( TRB->CUREQUI )
					                      
				    cDisPrEq := TRB->DISC2
				
					Do While TRB->( ! EoF() .And. TRB->DISC2 == cDisPrEq )
	                                   
						IncRegua()
	
						@ li, 035 PSAY TRB->CUREQUI
						@ li, 045 PSAY Left( Posicione( "JAF", 1, xFilial("JAF") + TRB->( CUREQUI + VEREQUI ), "JAF_DESC" ), 50 )
						@ li, 096 PSAY iif( ! Empty( TRB->DATA1 ), TRB->DATA1, "" )
						@ li, 110 PSAY iif( ! Empty( TRB->DATA2 ), TRB->DATA2, "" )
										
						li ++
					     
						TRB->( dbSkip() )
					
					EndDo
				
				Else
	
					JAY->( dbSeek( xFilial("JAY") + TRB->DISC2 ) )
			
					Do While JAY->( ! EoF() .And. JAY_FILIAL + JAY_CODDIS == xFilial("JAY") + TRB->DISC2 )
			                         
						If aScan( aCurPad, JAY->JAY_CURSO ) == 0
			
							AAdd( aCurPad, JAY->JAY_CURSO )
			
							@ li, 035 PSAY JAY->JAY_CURSO
							@ li, 045 PSAY Posicione( "JAF", 1, xFilial("JAF") + JAY->( JAY_CURSO + JAY_VERSAO ), "JAF_DESC" )
									
							li ++
			
						EndIf
								  	         
				  	    JAY->( dbSkip() )
				  	    
			  	    EndDo
	
		  			TRB->( dbSkip() )
			
				EndIf          
				
			Else
			    
				TRB->( dbSkip() )
            
            EndIf
            
  		EndDo   
  		    
		If JAY->( dbSeek( xFilial("JAY") + cDisc1 ) )

			lCabOutCur := .F.			// Indica se deve imprimir cabecalho de outros cursos
			aCurPad    := { cQuebra }   // Deve emitir todos os cursos diferentes do curso atual em que a disciplina esta na grade
			
			Do While JAY->( ! EoF() .And. JAY_FILIAL + JAY_CODDIS == xFilial("JAY") + cDisc1 )
		
				If aScan( aCurPad, JAY->JAY_CURSO ) == 0
				
					AAdd( aCurPad, JAY->JAY_CURSO )
	            
					If ! lCabOutCur
						li += Iif( cTipo == "P", 2, 1 )
						// OUTROS CURSOS COM A MESMA DISCIPLINA:
						@ li, 018 PSAY STR0025
						li ++
						lCabOutCur := .T.
					EndIf

					@ li, 018 PSAY JAY->JAY_CURSO
					@ li, 035 PSAY Posicione( "JAF", 1, xFilial("JAF") + JAY->( JAY_CURSO + JAY_VERSAO ), "JAF_DESC" )
					li++

				EndIf
		
				JAY->( dbSkip() )
				
			EndDo	
		
		EndIf      
  		
		li += Iif( lCabOutCur .Or. cTipo == "E", 1, 2 )
		@ li, 000 PSAY __PrtThinLine()
		li ++
	
	EndDo
	
Enddo 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5]==1
	dbCommitAll()
	
	SET PRINTER TO
	
	OurSpool(wnrel)
Endif

MS_FLUSH()

dbSelectArea("SQL")
dbCloseArea()
dbSelectArea("SQL2")
dbCloseArea()
dbSelectarea("TRB")
dbCloseArea()

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  ³ ACAR690  º Autor ³ Gustavo Henrique   º Data ³  03/09/03  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao ³ Imprime o cabecalho quando exede o numero de linhas total º±±
±±º           ³ da pagina.                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Parametros³ EXPL1 - Imprime logo.                                     º±±
±±º           ³ EXPN1 - Linha atual do relatorio.                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso       ³ Gestao Educacional                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AC690ImpCab( lAcaLogo, li )

// Curso :
cabec1 := STR0022 + TRB->CURPAD + " - " + TRB->DCURPAD

If lAcaLogo
	Cabec(titulo,cabec1,"",nomeprog,cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo())
Else
	Cabec(titulo,cabec1,"",nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
EndIf
                  
li := 7            
@ li, 000 PSAY __PrtThinLine()
li++
// Codigo            Nome                                                                    C.H.
@ li, 000 PSAY STR0018
li ++
@ li, 000 PSAY __PrtThinLine()
li++

Return( .T. )