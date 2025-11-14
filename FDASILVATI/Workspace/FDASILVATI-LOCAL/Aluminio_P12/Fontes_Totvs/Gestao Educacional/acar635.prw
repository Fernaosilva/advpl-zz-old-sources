#INCLUDE "ACAR635.CH"
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR635	³ Autor ³ KAREN HONDA           ³ Data ³ 08/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite a ATA DOS RESULTADOS FINAIS POR TURMA                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAR635()
Local cString		:= "JC7"
Local aOrd			:= {STR0001,STR0002,STR0019} //"Numero do RA"###"Nome do Aluno"#"Numero de chamada"
Local wnrel			:= "ACAR635"
Local cDesc1		:= STR0004 //"Emite os Resultados Finais dos Alunos"
Local cDesc2		:= ""
Local cDesc3		:= ""
Private nLastKey	:= 0
Private Titulo		:= STR0003 //"Ata dos Resultados Finais"
Private aReturn	    := {STR0005, 1,STR0006, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private cPerg		:= "ACR635"
Private nomeprog	:= "ACAR635"
Private _cTamanho	:= "G" // Tamanho P, M, G, em branco ajusta conforme tamanho de colunas
Private _cArqTmp	:= ""      
Private lSubTurma	:= JBE->( FieldPos("JBE_SUBTUR") ) > 0

Private cPRO						:= Space(6)
Private cSEC						:= Space(6)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01 Unidade De ?        ³
//³ mv_par02 Unidade Ate ?       ³
//³ mv_par03 Turno De ?          ³
//³ mv_par04 Turno Ate ?         ³
//³ mv_par05 Ano Letivo De ?     ³
//³ mv_par06 Ano Letivo Ate ?    ³
//³ mv_par07 Periodo Letivo De ? ³
//³ mv_par08 Periodo Letivo Ate ?³
//³ mv_par09 Curso De ?          ³
//³ mv_par10 Curso Ate ?         ³
//³ mv_par11 Turma De ? 		 ³
//³ mv_par12 Turma Ate ?		 ³
//³ mv_par13 Habilitacao De ?    ³
//³ mv_par14 Habilitacao Ate ?   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

AjustaSX(cPerg)

Pergunte(cPerg,.F.)
           
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,_cTamanho)

If nLastKey == 27
	Set Filter To
	Return
EndIf

//Chamada da rotina de escolha de assinaturas....
Processa({||U_ASSREQ() })
If nLastKey == 27
	Set Filter To
	Return
EndIf

SetDefault(aReturn,cString)
                    
If nLastKey == 27
	Set Filter To
	Return
EndIf

if Select( "TRB" ) > 0
	dbSelectArea( "TRB" )
	dbCloseArea()
endif

// Chamada da rotina de armazenamento de dados...
Processa( { || AcaTrb635() } )

// Chamada da rotina de impressao do relat¢rio...
RptStatus( { |lEnd| ProcRel635(@lEnd,wnrel,cString) }, Titulo)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos tempor rios							              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectarea("TRB")
DbCloseArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif
MS_FLUSH()

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB635³ Autor ³ KAREN HONDA           ³ Data ³ 08/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ Especifico Academico              				          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ACATRB635()

Local cQuery := ""
Local cOrder := ""

If aReturn[8] == 1
	cOrder := "JBE.JBE_CODCUR,JBE.JBE_ANOLET,JBE.JBE_PERLET,JBE.JBE_HABILI,JBE.JBE_TURMA,"
	If lSubTurma
		cOrder += "JBE.JBE_SUBTUR,"
	EndIf  
	If "DB2"$Upper(TCGetDB())
		cOrder += "JBE.JBE_NUMRA,JC7.JC7_DISCIP,JBE.JBE_ATIVO,JC7.JC7_SITUAC"
	Else
		cOrder += "JBE.JBE_NUMRA,JBE.JBE_ATIVO,JC7.JC7_SITUAC,JC7.JC7_DISCIP"
	EndIf	
Elseif aReturn[8] == 2
		cOrder := "JBE.JBE_CODCUR,JBE.JBE_ANOLET,JBE.JBE_PERLET,JBE.JBE_HABILI,JBE.JBE_TURMA,"
		If lSubTurma
			cOrder += "JBE.JBE_SUBTUR,"
		EndIf                          
	If "DB2"$Upper(TCGetDB())
		cOrder += "JA2.JA2_NOME,JC7.JC7_DISCIP,JBE.JBE_ATIVO,JC7.JC7_SITUAC"
	Else
		cOrder += "JA2.JA2_NOME,JBE.JBE_ATIVO,JC7.JC7_SITUAC,JC7.JC7_DISCIP"
	EndIf
	
Else
		cOrder := "JBE.JBE_CODCUR,JBE.JBE_ANOLET,JBE.JBE_PERLET,JBE.JBE_HABILI,JBE.JBE_TURMA,"
		If lSubTurma
			cOrder += "JBE.JBE_SUBTUR,"
		EndIf                          
	If "DB2"$Upper(TCGetDB())
		cOrder += "JBE.JBE_CHAMAD,JBE.JBE_NUMRA,JC7.JC7_DISCIP,JBE.JBE_ATIVO,JC7.JC7_SITUAC"
	Else
		cOrder += "JBE.JBE_CHAMAD,JBE.JBE_NUMRA,JBE.JBE_ATIVO,JC7.JC7_SITUAC,JC7.JC7_DISCIP"
	EndIf
	
Endif
                       
cQuery := " SELECT DISTINCT        "
cQuery += " JBE.JBE_NUMRA RA ,     "
cQuery += " JBE.JBE_CHAMAD CHAMAD, "
cQuery += " JBE.JBE_CODCUR CURSO , "  
cQuery += " JBE.JBE_PERLET SERIE , " 
cQuery += " JBE.JBE_HABILI HABILI, " 
cQuery += " JBE.JBE_TURMA TURMA,   "  
cQuery += " JBE.JBE_ANOLET ANO ,   " 
cQuery += " JBE.JBE_PERLET PERLET, "
cQuery += " JA2.JA2_NOME NOME ,    " 
cQuery += " JAH.JAH_DESC DCURSO ,  " 
cQuery += " JAH.JAH_UNIDAD UNIDADE," 
cQuery += " JAH.JAH_CURSO CURPDR,  "
cQuery += " JAH.JAH_VERSAO VERSAO, " 
cQuery += " JBE_ATIVO SITU,        "
cQuery += " JAR.JAR_DEPREP DEPREP, "  
cQuery += " JAR.JAR_FALTAS TPFAL,  "
cQuery += " JAR.JAR_DPMAX DPMAX,   "
cQuery += " JC7.JC7_DISCIP DISCIP, "
cQuery += " JC7_SITUAC SITUAC,     "
cQuery += " JC7_MEDFIM MEDFIM,     " 
cQuery += " JAY.JAY_STATUS STATUS, "
cQuery += " JC7.JC7_CODPRF CODPRF, "  
cQuery += " JC7_SITDIS SITDIS,     "

if JAF->( FieldPos("JAF_TIPGRD") ) > 0   
	cQuery += " JAF.JAF_TIPGRD TIPGRD, "    
Else
	cQuery += "'   ' TIPGRD, "
EndIf  
cQuery += " (SELECT SUM(JCH.JCH_QTD) QTDFAL FROM " + RetSQLName("JCH") + " JCH "
cQuery += "  WHERE JCH.JCH_FILIAL = '" + xFilial("JCH") + "'" 
cQuery += "  AND JCH.JCH_NUMRA = JBE.JBE_NUMRA   "
cQuery += "  AND JCH.JCH_CODCUR = JBE.JBE_CODCUR "
cQuery += "  AND JCH.JCH_PERLET = JBE.JBE_PERLET "
cQuery += "  AND JCH.JCH_TURMA = JBE.JBE_TURMA   "
cQuery += "  AND JCH.JCH_HABILI = JBE.JBE_HABILI "
cQuery += "  AND JCH.JCH_DISCIP = JC7.JC7_DISCIP "
cQuery += " ) QTDFAL                             "
If lSubTurma 
	cQuery += " ,JBE.JBE_SUBTUR SUBTUR "
Else                                    
	cQuery += " ,'   ' SUBTUR "
EndIf	
	
cQuery += " From "+RetSQLName("JBE")+" JBE ,"+RetSQLName("JA2")+" JA2 ,"+RetSQLName("JAH")+" JAH ,"+RetSQLName("JAR")+" JAR, " 
cQuery += + RetSQLName("JC7")+" JC7, " + RetSQLName("JAY")+ " JAY, " + RetSQLName("JAF")+" JAF "
cQuery += " Where JBE.JBE_FILIAL  = '" + xFilial("JBE") +"'"
cQuery += " and JA2.JA2_FILIAL  = '" + xFilial("JA2") +"'"
cQuery += " and JAH.JAH_FILIAL  = '" + xFilial("JAH") +"'"
cQuery += " and JAR.JAR_FILIAL  = '" + xFilial("JAR") +"'"       
cQuery += " and JC7.JC7_FILIAL  = '" + xFilial("JC7") +"'"  
cQuery += " and JAY.JAY_FILIAL  = '" + xFilial("JAY") +"'" 
cQuery += " and JAF.JAF_FILIAL  = '" + xFilial("JAF") +"'" 

cQuery += " and JAH.JAH_CURSO  Between '" + mv_par09+ "' and '" + mv_par10 + "'"
cQuery += " and JAH.JAH_UNIDAD Between '" + mv_par01+ "' and '" + mv_par02 + "'"
cQuery += " and JAR.JAR_ANOLET Between '" + mv_par05+ "' and '" + mv_par06 + "'"
cQuery += " and JAR.JAR_PERLET Between '" + mv_par07+ "' and '" + mv_par08 + "'"
cQuery += " and JAR.JAR_HABILI Between '" + mv_par13+ "' and '" + mv_par14 + "'"
cQuery += " and JBE.JBE_TURMA  Between '" + mv_par11+ "' and '" + mv_par12 + "'"
cQuery += " and JAH.JAH_TURNO  Between '" + mv_par03+ "' and '" + mv_par04 + "'"       
cQuery += " and JBE.JBE_ATIVO  Between '" + mv_par15+ "' and '" + mv_par16 + "'"


cQuery += " and JBE.JBE_CODCUR = JAH.JAH_CODIGO "
cQuery += " and JBE.JBE_NUMRA  = JA2.JA2_NUMRA  "
cQuery += " and JBE.JBE_CODCUR = JAR.JAR_CODCUR "
cQuery += " and JBE.JBE_ANOLET = JAR.JAR_ANOLET "
cQuery += " and JBE.JBE_PERLET = JAR.JAR_PERLET "
cQuery += " and JBE.JBE_HABILI = JAR.JAR_HABILI "

cQuery += " AND JC7.JC7_NUMRA  = JBE.JBE_NUMRA  "  
cQuery += " AND JC7.JC7_CODCUR = JBE.JBE_CODCUR "  
cQuery += " AND JC7.JC7_PERLET = JBE.JBE_PERLET "  
cQuery += " AND JC7.JC7_HABILI = JBE.JBE_HABILI "  
cQuery += " AND JC7.JC7_TURMA  = JBE.JBE_TURMA  "      
cQuery += " AND JC7.JC7_SITUAC not in ('A') "
//cQuery += " AND JAR.JAR_DEPREP = '2'            "
//cQuery += " AND JAR.JAR_FALTAS = '2'            "
cQuery += " AND JAF.JAF_COD = JAH.JAH_CURSO       "
cQuery += " AND JAF.JAF_VERSAO = JAH.JAH_VERSAO     "

cQuery += " AND JAY.JAY_CURSO = JAH.JAH_CURSO       "
cQuery += " AND JAY.JAY_VERSAO = JAH.JAH_VERSAO     "
cQuery += " AND JAY.JAY_PERLET = JAR.JAR_PERLET "
cQuery += " AND JAY.JAY_HABILI = JAR.JAR_HABILI " 
cQuery += " AND JAY.JAY_CODDIS = JC7.JC7_DISCIP "

cQuery += " and JBE.D_E_L_E_T_ <> '*'"
cQuery += " and JA2.D_E_L_E_T_ <> '*'"
cQuery += " and JAH.D_E_L_E_T_ <> '*'"
cQuery += " and JAR.D_E_L_E_T_ <> '*'"
cQuery += " and JC7.D_E_L_E_T_ <> '*'"
cQuery += " and JAY.D_E_L_E_T_ <> '*'"                 
cQuery += " and JAF.D_E_L_E_T_ <> '*'"                 

cQuery += "	Order by "+ cOrder     

cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PROCREL635³ Autor ³ karen honda           ³ Data ³ 08/02/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ Gesta educacional                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PROCREL635(lEnd,wnrel,cString)
Local nTipo		:= 0
Local cCurso	:= ""
Local cHabilitacao := ""
Local Cabec1	:= ""
Local Cabec2	:= ""
Local CbCont
Local nContS	:= 0     //Contador de alunos no curso
Local nX		:= 0     //Variavel auxiliar para exibir o contador de candidatos por sala
Local lACALogo 	:= ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entrada para o Logo.
Local cAluno    := ""                  
Local nColum    := 0
Local cSituac   := "" // Situação final do aluno
Local nRecno    := 0
Local cQuery    := ""      
Local aDisCab   := {} // array para armazenar todas as disciplinas do curso
Local nColDis   := 0 // controla coluna da disciplina
Local nQtdAula  := 0 // quantidade de aulas previstas
Local i,nTotDP    
Local aAssP :={}
Local aAssS :={}
Local aQuebra := {}          // array contendo as disciplinas para cada quebra de coluna
Local ncont   := 0           // contador do array aQuebra
Local lCabec  := .T.         // imprime cabeçalho?                              
Local aAlunos := {}          // array contendo os dados dos alunos de cada turma
Local cNumAlu := ""
Local nContA  := 0 	         // contador do array de alunos
Local cAtivo  := ""
Local cAtv    := ""
Local ctur    := ""
Local cSitu   := "" 
LOCAL NPOS    := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo  := IIF(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina								           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
li := 80
m_pag:= 1
cbTxt		:= Space(10)
cbCont	:= 00
                

aAssP := U_ACRetAss( cPRO )
aAssS := U_ACRetAss( cSec )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para controlar cursor de progressao     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")
TRB->( dbGoTop() )
SetRegua(RecCount())

While TRB->( !Eof() )
	IncRegua()
	
	If lEnd
		@Prow()+1,001 PSAY STR0007 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
  	If cCurso <> TRB->CURSO .Or. cHabilitacao <> TRB->HABILI .Or. cTurma <> TRB->TURMA .or. cPerlet <> TRB->PERLET
		//cabeçalho das disciplinas 
		// verifica todas as disciplinas do curso
		cQuery := " SELECT "
		cQuery += " JAS.JAS_CODDIS CODDIS, "
		cQuery += " JAS.JAS_TIPO TIPO, "		
		cQuery += " JAE.JAE_DESC DESCDIS "  		
		cQuery += "	FROM " + RetSQLName("JAS") + " JAS," + RetSQLName("JAE")+ " JAE "
		cQuery += " WHERE "
		cQuery += " JAS.JAS_FILIAL = '"+ xFilial("JAS") +"' "
		cQuery += " AND JAE.JAE_FILIAL = '" + xFilial("JAE") +"'"
		cQuery += " AND JAS.JAS_CODDIS = JAE.JAE_CODIGO "
		cQuery += " AND JAS.JAS_CODCUR = '" + TRB->CURSO + "' "
		cQuery += " AND JAS.JAS_PERLET = '" + TRB->PERLET + "' "
		cQuery += " AND JAS.JAS_HABILI = '" + TRB->HABILI + "' "
		cQuery += " AND JAS.D_E_L_E_T_ <> '*' "
		cQuery += " AND JAE.D_E_L_E_T_ <> '*' "
		cQuery += " ORDER BY JAS.JAS_CODDIS "
		
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"DIS", .F., .T.)

		nColum := 68
		aDisCab := {}
		aQuebra := {}
		// pega todas as disciplinas do curso 
		While DIS->( !Eof() )
		                   
		    //verifica a quantidade de aulas
			nQtdAula := 0
			aAulas := ACAulas( TRB->CURSO, TRB->PERLET, TRB->TURMA, TRB->HABILI, DIS->CODDIS, , ,TRB->SUBTUR, TRB->CODPRF, TRB->TIPGRD)
			aEval( aAulas, {|x| nQtdAula += x[3] } )
			                                
			//armazena no array dados das disciplinas para impressao 
			//1 - Código disciplina
			//2 - Posição da coluna
			//3 - Tipo 1 Obrigatoria,2 Optativa 
			//4 - Quantidade de aulas
		
		    aAdd (aDisCab, { DIS->CODDIS,nColum,DIS->TIPO,nQtdAula} )
			nColum +=17
		    
			DIS->( DBSkip() )         
			If nColum > 200 .or. DIS->( Eof() )            
			    // se ultrapassar o limite de colunas, adicionar quebra de colunas
				nColum := 68
				aAdd(aQuebra, aDisCab)
				aDisCab := {} 
            EndIf
            
		EndDo                     
		DIS->( DBCloseArea() )		  	

		cCurso  		:= TRB->CURSO
	    cHabilitacao 	:= TRB->HABILI
		cTurma 			:= TRB->TURMA		                                                   
		cPerLet			:= TRB->PERLET		                                                   
		aAlunos			:= {}        
		// alimenta array com todos os alunos de cada turma
		While cCurso == TRB->CURSO .and. cHabilitacao == TRB->HABILI .and. cTurma == TRB->TURMA .and. cPerLet == TRB->PERLET
			
			IF (nPos:= ascan(aAlunos,{|x| x[1]+x[4]+x[19]+x[20]== TRB->(RA+DISCIP+SITU+SITDIS)})) == 0
				aAdd(aAlunos,{TRB->RA,		+;	//aAlunos[i][1]
							  TRB->CHAMAD,	+;	//aAlunos[i][2]
							  TRB->NOME,	+;	//aAlunos[i][3]
							  TRB->DISCIP,	+;	//aAlunos[i][4]
							  TRB->MEDFIM,	+;	//aAlunos[i][5]
							  TRB->QTDFAL,	+;	//aAlunos[i][6]
							  TRB->STATUS,	+;	//aAlunos[i][7]
							  TRB->SITUAC,	+;	//aAlunos[i][8]
							  TRB->TPFAL,	+;	//aAlunos[i][9]
							  TRB->DEPREP,	+;	//aAlunos[i][10]
							  TRB->UNIDADE,	+;	//aAlunos[i][11]
							  TRB->CURSO,	+;	//aAlunos[i][12]
							  TRB->DCURSO,	+;	//aAlunos[i][13]
							  TRB->ANO,		+;	//aAlunos[i][14]
							  TRB->PERLET,	+;	//aAlunos[i][15]
							  TRB->HABILI,	+;	//aAlunos[i][16] 
							  TRB->TURMA,	+;	//aAlunos[i][17] 	
							  TRB->DPMAX,	+;	//aAlunos[i][18]
							  TRB->SITU ,	+;	//aAlunos[i][19]
							  TRB->SITDIS })	//aAlunos[i][20] 	
			EndIf
			TRB->( DBSkip() )         
			
		EndDo

        lCabec			:= .T.
        nContA:=1
        cAluno := aAlunos[nContA][1]
  	EndIf
  	
	nCont := 1
	While nCont <= Len(aQuebra)  	
		
		If nX == 1 .and. nContA > Len(aAlunos)  
		
			nContS  := 0
            nContA:=1
		Endif  	
		If li > 60   	
			//quebra de linha
    	    lCabec			:= .T.

	    EndIf

		if lCabec
       
			lCabec := .f. 
		
			If lACALogo
				Cabec(Titulo,cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo(aAlunos[nContA][11]))
			Else
				Cabec(Titulo,cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18))
			Endif
		
			li := 07
			@ li,000 PSAY STR0009 + Alltrim(aAlunos[nContA][11]) + " - " + Alltrim(Posicione("JA3",1,xFilial("JA3")+aAlunos[nContA][11], "JA3_DESLOC"))  // "Unidade: "
			li++
			@ li,000 PSAY STR0010 + Alltrim(aAlunos[nContA][12]) + " - " + Alltrim(aAlunos[nContA][13])	// "Curso Vigente: "
			li++
			@ li,000 PSAY STR0011 + Alltrim(aAlunos[nContA][14]) + " - " + STR0012 +Alltrim(aAlunos[nContA][15])  // "Ano Letivo: / Periodo Letivo "
			If !Empty(aAlunos[nContA][16])
				li++
				@ li,000 PSAY STR0013 + Alltrim(aAlunos[nContA][16]) + " - " + Posicione("JDK",1,xFilial("JDK") + aAlunos[nContA][16],"JDK_DESC")  // "Habilitação: "
			EndIf
			li++
			@ li,000 PSAY STR0014 + Alltrim(aAlunos[nContA][17]) // "Turma: "
			li+=2                       
                
			@ li,000 PSAY STR0015 // "Areas de Estudo/Comp.Curricular"
		
			//cabeçalho das disciplinas 
			// verifica todas as disciplinas do curso
			i:= 1
			While i<= Len(aQuebra[nCont])
		
				@ li,aQuebra[nCont][i][2] PSAY SubStr( aQuebra[nCont][i][1], 1, 15 ) 
				If i== Len(aQuebra[nCont]) .and. nCont == Len(aQuebra)
					//imprime observações na ultima coluna	
					nColum :=aQuebra[nCont][i][2]+17
					@ li,nColum PSAY STR0016  //"Obs" 
				EndIf	
	        	i++
			EndDo                     
		
			li++
			@ li,000 PSAY __PrtThinLine()
			li++
			@ li,000 PSAY STR0017 // "Aulas Previstas/Aulas Dadas"			
			i:=1
			While i <= Len(aQuebra[nCont])
				@ li,aQuebra[nCont][i][2] PSAY Alltrim( Str( aQuebra[nCont][i][4],4 ) )+"/"+ Alltrim( Str( aQuebra[nCont][i][4],4 ) )
				i++
			EndDo  
		
        	li++
			@ li,000 PSAY __PrtThinLine()		
			li++
			@ li,000 PSAY STR0018 +" " +STR0002  //"No."+ "Nome do Aluno"       
			
			@ li,050 PSAY "Sit."  //"Sit"       
			
			i:=1
			While i <= Len(aQuebra[nCont])
			    //imprime "Nota/Falta"
				@ li,aQuebra[nCont][i][2] PSAY substr(STR0021,1,15)
				i++
			EndDo  

			li++
			@ li,000 PSAY __PrtThinLine()  
			li++		
		EndIf


		nContS++                            
		If aReturn[8] == 3
			// se for por ordem de numero de chamada exibir numero de chamada
			@ li,000 PSAY Alltrim(aAlunos[nContA][2])                                
		Else                          
		    // exibe sequencia
			@ li,000 PSAY StrZero(nContS,3)                                
		EndIf

		@ li,005 PSAY Left( Trim(aAlunos[nContA][3]), 43 ) // Nome do aluno    
		
		cSituac := "AP"
		nTotDP  := 0
		cAtv    := aAlunos [nContA][19]
		ctur    := aAlunos [nContA][17]
		cSitu   := aAlunos [nContA][20]
		
		If aAlunos [nContA][19] $ "12" // TRB_SITU
	        cAtivo := "MAT"
	    Elseif aAlunos [nContA][19] = "3"
	       	cAtivo := "TRF"
	    Elseif aAlunos [nContA][19] = "4"
	       	cAtivo := "TRA"    
	    Elseif aAlunos [nContA][19] = "5"
	       	cAtivo := "FOR"
	    Elseif aAlunos [nContA][19] = "6"
	       	cAtivo := "CAN" 
	    Elseif aAlunos [nContA][19] = "7"
	       	cAtivo := "DES" 
	    Elseif aAlunos [nContA][19] = "8"
	       	cAtivo := "OBT" 
	    Elseif aAlunos [nContA][19] = "9"
	       	cAtivo := "DBF" 
	    Elseif aAlunos [nContA][19] = "A"
	       	cAtivo := "JUB" 
	    Else
	       	cAtivo := "TRE"	    	
	    EndIf
	        
	    @ li,050 PSAY cAtivo
		
		While cAluno == aAlunos[nContA][1] 
		        If !aAlunos [nContA][19] $ "12"
				    If (aAlunos[nContA][19] <> cAtv .or. aAlunos[nContA][17] <> ctur .or. aAlunos[nContA][20] <> cSitu)   
				       Exit
				    EndIf
				Else 
					If aAlunos[nContA][20] <> cSitu
				       Exit
				    EndIf					   
				EndIf
	    	// verifica se aluno faz essa disciplina 
	    	nColDis := aScan( aQuebra[nCont], { |x| x[1] = aAlunos[nContA][4] } )
			If  nColDis > 0
			    //imprime nota e falta desta disciplina
				@ li,aQuebra[nCont][nColDis][2] PSAY Str(aAlunos[nContA][5], 5, 2)+"/"+StrZero(aAlunos[nContA][6],2)
        	EndIf
		                                              
			// colocar validação assim: se existir pelo menos uma disciplina em DP ou exame e JAR_DPREPROVA = 2 (Reprovacao), mostrar RP
			// Se existir pelo menos uma disciplina em DP ou exame e JAR_DPREPROVA = 1 (Dependencia) mostrar DP
			// somente se disciplina for obrigatoria STATUS = 1
		
			//verifica se aluno esta reprovado em disciplina obrigatoria		            
			If aAlunos[nContA][7] = "1" // TRB_STATUS
			   
			       // verifica se aluno está reprovado por faltas e reprovação por curso
				If aAlunos[nContA][8] = "4" //TRB->SITUAC
					nTotDP++
					If aAlunos[nContA][9] = "2" //TRB->TPFAL
		    			cSituac := "RP"
		    		Else
		    			cSituac := "DP"
		    		EndIf	
				Elseif aAlunos[nContA][8] $ "356" // verifica se existe alguma depedencia  TRB->SITUAC
	    			nTotDP++
					If aAlunos[nContA][10] = "2" // verifica tipo de reprovação = reprovação  TRB->DEPREP
		    			cSituac := "RP"
		    		Else	           
		    			cSituac := "DP"  // senão está aluno está em DP
		        	EndIf
		  		Elseif aAlunos [nContA][19] $ "B3467"
		  			cSituac := ""
		  		EndIf             
		  		
		    
		    EndIf                              
			//se total de DP´s ultrapassar o limite de DP, reprovar
			If nTotDP > aAlunos[nContA][18]	 .and.  aAlunos [nContA][19] # "B3467"
				cSituac := "RP"
			EndIf	
		
			nContA++
			If nContA > Len(aAlunos) 
		    	// quebra por aluno,exibe Status do aluno
		    	If nCont == Len(aQuebra)
		    		@ li,nColum PSAY cSituac
		    	EndIf	
		    	Exit
		    Elseif cAluno <> aAlunos[nContA][1]		
		    	If nCont == Len(aQuebra)
		    		@ li,nColum PSAY cSituac
		    	EndIf	
				cAluno 			:= aAlunos[nContA][1]
				Exit
			EndIf	
    	Enddo
        li++
     
        If nContA > Len(aAlunos)
            // se varreu todos os alunos do curso, passa para a proxima quebra de disciplina e recomeça 
        	nCont++                                       

			If nCont > Len(aQuebra)
		        // se for ultima pagina, imprime rodape
				li+=2
				@ li,020 PSAY "___________________________________"
				@ li,100 PSAY "___________________________________"
		   		li++					
				@ li,020 PSAY aAssP[1] + " - " + aAssP[2]
				@ li,100 PSAY aAssS[1] + " - " + aAssS[2]
				li++
				@ li,020 PSAY "RG " + aAssP[3]
				@ li,100 PSAY "RG " + aAssS[3]
				li++
				@ li,000 PSAY __PrtThinLine()
				li++
				@ li,000 PSAY STR0020  //"Legenda"
				li++
				@ li,000 PSAY __PrtThinLine()
				li++
				@ li,000 PSAY STR0008  //"Total de Alunos: "
				@ li,025 PSAY nContS Picture "@E 9,999"
				li++
				@ li,000 PSAY __PrtThinLine()
			EndIf
        	lCabec := .T.
			nContA:=1
			cAluno	:= aAlunos[nContA][1]
        	nContS:=0
        	
        EndIf	
		nX := 1	
    ENDDO
    
Enddo
    
roda(CbCont,cbtxt,_cTamanho)	
Return Nil         

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ AjustaSX º Autor ³ KAREN HONDA       º Data ³ 08/02/2007  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cria algumas perguntas a mais caso elas nao existam        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAR635                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSX( cPerg )


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01 Unidade De ?        ³
//³ mv_par02 Unidade Ate ?       ³
//³ mv_par03 Turno De ?          ³
//³ mv_par04 Turno Ate ?         ³
//³ mv_par05 Ano Letivo De ?     ³
//³ mv_par06 Ano Letivo Ate ?    ³
//³ mv_par07 Periodo Letivo De ? ³
//³ mv_par08 Periodo Letivo Ate ?³
//³ mv_par09 Curso De ?          ³
//³ mv_par10 Curso Ate ?         ³
//³ mv_par11 Turma De ? 		 ³
//³ mv_par12 Turma Ate ?		 ³
//³ mv_par13 Habilitacao De ?    ³
//³ mv_par14 Habilitacao Ate ?   ³
//³ mv_par15 Situacao Aluno De ? ³
//³ mv_par16 Situacao Aluno Ate ?³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

PutSx1(cPerg   ,"01","Unidade De ?"          ," "," ","mv_ch1" ,tamsx3("JA3_CODLOC")[3],tamsx3("JA3_CODLOC")[1],tamsx3("JA3_CODLOC")[2],0,"G","","JA3",,,"mv_par01","","","","","","","","","","","","","","","","")
PutSx1(cPerg   ,"02","Unidade Ate ?"         ," "," ","mv_ch2" ,tamsx3("JA3_CODLOC")[3],tamsx3("JA3_CODLOC")[1],tamsx3("JA3_CODLOC")[2],0,"G","","JA3",,,"mv_par02","","","","","","","","","","","","","","","","")
PutSx1(cPerg   ,"03","Turno De ?"            ," "," ","mv_ch3" ,tamsx3("JAH_TURNO")[3] ,tamsx3("JAH_TURNO")[1] ,tamsx3("JAH_TURNO")[2] ,0,"G","","F5" ,,,"mv_par03","","","","","","","","","","","","","","","","")
PutSx1(cPerg   ,"04","Turno Ate ?"           ," "," ","mv_ch4" ,tamsx3("JAH_TURNO")[3] ,tamsx3("JAH_TURNO")[1] ,tamsx3("JAH_TURNO")[2] ,0,"G","","F5" ,,,"mv_par04","","","","","","","","","","","","","","","","")
PutSx1(cPerg   ,"05","Ano Letivo De ?"       ," "," ","mv_ch5" ,"C"                    ,4                      ,0                      ,0,"G","",""   ,,,"mv_par05","","","","","","","","","","","","","","","","")
PutSx1(cPerg   ,"06","Ano Letivo Ate ?"      ," "," ","mv_ch6" ,"C"                    ,4                      ,0                      ,0,"G","",""   ,,,"mv_par06","","","","","","","","","","","","","","","","")
PutSx1(cPerg   ,"07","Periodo Letivo De ?"   ," "," ","mv_ch7" ,"C"                    ,2                      ,0                      ,0,"G","",""   ,,,"mv_par07","","","","","","","","","","","","","","","","")
PutSx1(cPerg   ,"08","Periodo Letivo Ate ?"  ," "," ","mv_ch8" ,"C"                    ,2                      ,0                      ,0,"G","",""   ,,,"mv_par08","","","","","","","","","","","","","","","","")
PutSx1(cPerg   ,"09","Curso Padrão De   ?"   ," "," ","mv_ch9" ,tamsx3("JAF_COD")[3]   ,tamsx3("JAF_COD")[1]   ,tamsx3("JAF_COD")[2]   ,0,"G","","JAF",,,"mv_par09","","","","","","","","","","","","","","","","")
PutSx1(cPerg   ,"10","Curso Padrão Ate  ?"   ," "," ","mv_cha" ,tamsx3("JAF_COD")[3]   ,tamsx3("JAF_COD")[1]   ,tamsx3("JAF_COD")[2]   ,0,"G","","JAF",,,"mv_par10","","","","","","","","","","","","","","","","")
PutSx1(cPerg   ,"11","Turma De ?"            ," "," ","mv_chb" ,"C"                    ,3                      ,0                      ,0,"G","",""   ,,,"mv_par11","","","","","","","","","","","","","","","","")
PutSx1(cPerg   ,"12","Turma Ate ?"           ," "," ","mv_chc" ,"C"                    ,3                      ,0                      ,0,"G","",""   ,,,"mv_par12","","","","","","","","","","","","","","","","")
PutSx1(cPerg   ,"13","Habilitacao De   ?"    ," "," ","mv_chd" ,tamsx3("JDK_CODIGO")[3],tamsx3("JDK_CODIGO")[1],tamsx3("JDK_CODIGO")[2],0,"G","","JDK",,,"mv_par13","","","","","","","","","","","","","","","","")
PutSx1(cPerg   ,"14","Habilitacao Ate  ?"    ," "," ","mv_che" ,tamsx3("JDK_CODIGO")[3],tamsx3("JDK_CODIGO")[1],tamsx3("JDK_CODIGO")[2],0,"G","","JDK",,,"mv_par14","","","","","","","","","","","","","","","","")                                         
PutSx1(cPerg   ,"15","Situacao Aluno De ?"   ," "," ","mv_chf" ,"C"                     ,1                      ,0                      ,0,"G","","FR",,,"mv_par15","","","","","","","","","","","","","","","","")
PutSx1(cPerg   ,"16","Situacao Aluno Ate ?"  ," "," ","mv_chg" ,"C"                     ,1                      ,0                      ,0,"G","","FR",,,"mv_par16","","","","","","","","","","","","","","","","")   
Return .T. 
