#INCLUDE "Acar460.ch" 
#INCLUDE "TOPCONN.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR460	³ Autor ³ Priscila/Marco Aurelio³ Data ³ 05/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite o relatorio estatistico de alunos matriculados por   ³±±
±±³          ³ disciplina, conforme os parametros informados.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 	         					      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAR460()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio			     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqTmp  := ""
cString   := "JCE"
aOrd	  := {}
nLastKey  := 0
m_pag     := 1
wnrel	  := "ACAR460"
titulo	  := STR0001 //"Estatistica de Alunos Matriculados por Disciplina"
cDesc1	  := STR0002 //"Emite a listagem estatistica dos alunos matriculados por disciplina "
cDesc2	  := STR0003 //"de acordo com os parametros informados"
cDesc3    := ""
aReturn   := {STR0004, 1,STR0005, 2, 2, 1, "",1 }  //"Zebrado"###"Administracao"
cPerg     := "ACR460"
cOrder    := "" 
nomeprog  := "ACAR460"			
_cTamanho := "G"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01    // Curso De 									 ³
//³ mv_par02    // Curso Ate 									 ³
//³ mv_par03    // Ano 				                             ³
//³ mv_par04    // Semestre                                      ³
//³ mv_par05    // Unidade De                                    ³
//³ mv_par06    // Unidade Ate                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,_cTamanho)

If nLastKey == 27
	Set Filter To
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter To
	Return
EndIf

// Chamada da rotina de armazenamento de dados...
Processa({||A460GeraTRB() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd|A460Imp(@lEnd,titulo,wnRel,_cTamanho)})

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ A460GeraTRB³ Autor ³Marco Aurelio        ³ Data ³ 05/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera arquivo TRB com dados filtrados conforme parametros   ³±±
±±³          ³ selecionados para impressao.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Academico                  				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³						                    ³ Data ³          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A460GeraTRB()

Local cQuery     := ""

cOrder := "JCE.JCE_CODLOC,JCE.JCE_CODCUR,JCE.JCE_DISCIP,JCE.JCE_PERLET,JCE.JCE_HABILI,JCE.JCE_TURMA"
cQuery := "SELECT " 
cQuery += " JCE.JCE_DISCIP DISCIP      , JCE.JCE_CODCUR CURSO       , SUM(JCE.JCE_OCUPAD) QTDMAT  ,"
cQuery += " SUM(JCE.JCE_LIVRE) QTDLIV  , JCE.JCE_CODPRE CODPRED     , JCE.JCE_PERLET SERIE        ,"   
cQuery += " JCE.JCE_CODLOC LOC         , JCE.JCE_TURMA  TURMA       , JCE.JCE_ANDAR  ANDAR        ,"
cQuery += " JCE.JCE_CODSAL CODSAL      , SUM(JCE.JCE_QTDRES) QTDRES , SUM(JCE.JCE_TRANSF) QTDTRANS,"
cQuery += " JAE.JAE_DESC DDISCIP  , JAH.JAH_DESC   DCURSO , JAR.JAR_QTDVAG QTDVAG  ,"
cQuery += " JAH.JAH_UNIDAD UNIDADE, JAR.JAR_ANOLET ANO     , JAR.JAR_PERIOD PERIODO, JCE.JCE_HABILI HABILI FROM "
				
cQuery +=  RetSQLName("JCE")+ " JCE, "
cQuery +=  RetSQLName("JAE")+ " JAE, "
cQuery +=  RetSQLName("JAR")+ " JAR, "    
cQuery +=  RetSQLName("JAH")+ " JAH, "   	
cQuery +=  RetSQLName("JAF")+ " JAF "

cQuery += " Where JCE.JCE_FILIAL  = '" + xFilial("JCE") +"'and"
cQuery += " JAE.JAE_FILIAL  = '" + xFilial("JAE") +"'and"
cQuery += " JAH.JAH_FILIAL  = '" + xFilial("JAH") +"'and"
cQuery += " JAR.JAR_FILIAL  = '" + xFilial("JAR") +"'and"                
cQuery += " JAF.JAF_FILIAL  = '" + xFilial("JAF") +"'"    
cQuery += " and JAF.JAF_COD  Between '" + mv_par01+ "' and '" + mv_par02 + "'"		// Curso De/Ate
cQuery += " and JAH.JAH_CURSO  = JAF.JAF_COD " 
cQuery += " and JAH.JAH_VERSAO = JAF.JAF_VERSAO " 
cQuery += " and JAH.JAH_UNIDAD  Between '" + mv_par05+ "' and '" + mv_par06 +"'"	// Unidade De/Ate
cQuery += " and JAR.JAR_CODCUR = JAH.JAH_CODIGO " 
cQuery += " and JAR.JAR_PERIOD  = '" + mv_par04+ "' "                               // Semestre
cQuery += " and JAR.JAR_ANOLET  = '" + mv_par03+ "' "                               // Ano
cQuery += " and JCE.JCE_CODCUR = JAR.JAR_CODCUR " 
cQuery += " and JCE.JCE_PERLET = JAR.JAR_PERLET " 
cQuery += " and JCE.JCE_HABILI = JAR.JAR_HABILI "
cQuery += " and JCE.JCE_DISCIP = JAE.JAE_CODIGO " 
cQuery += " and JCE.JCE_CODLOC = JAH.JAH_UNIDAD " 
      
cQuery += " and JCE.D_E_L_E_T_ <> '*'"	
cQuery += " and JAE.D_E_L_E_T_ <> '*'"
cQuery += " and JAH.D_E_L_E_T_ <> '*'"	
cQuery += " and JAF.D_E_L_E_T_ <> '*'"	
cQuery += " and JAR.D_E_L_E_T_ <> '*'"		                     
	
cQuery += " GROUP BY " 
cQuery += " JCE.JCE_DISCIP , JCE.JCE_CODCUR , "
cQuery += " JCE.JCE_CODPRE , JCE.JCE_PERLET , JCE.JCE_CODLOC , JCE.JCE_TURMA  , "   
cQuery += " JCE.JCE_ANDAR  , JCE.JCE_CODSAL , "
cQuery += " JAE.JAE_DESC   , JAH.JAH_DESC   , JAR.JAR_QTDVAG , "
cQuery += " JAH.JAH_UNIDAD , JAR.JAR_ANOLET , JAR.JAR_PERIOD , JCE.JCE_HABILI"

cQuery += "	Order by "+ cOrder

cQuery := ChangeQuery(cQuery)    
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

TcSetField("TRB","QTDVAG","N",4,0)
TcSetField("TRB","QTDMAT","N",4,0)
TcSetField("TRB","QTDLIV","N",4,0)
TcSetField("TRB","QTDRES","N",4,0)
TcSetField("TRB","QTDTRANS","N",4,0)
	
Return        


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³A460Imp   ³ Autor ³ Marco Aurelio         ³ Data ³ 05/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ PADRAO						     						  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A460Imp(lEnd,titulo,wnRel,_cTamanho)
Local cCurso     := ""	// Auxiliar para quebra de impressao
Local cLoc       := ""	// Auxiliar para quebra de impressao
Local nTotDis    := 0   // Total por Disciplina/linha
Local nTotGer    := 0   // Total por Geral
Local CbCont
Local lAcaLogo   := ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entrada para o Logo.
Local j
Local k

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo := Iif(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
li     := 80
cbTxt  := Space(10)
cbCont := 00
j      := 1 // Contador dos Cursos      - para alinhamento do relatorio
k      := 1 // Contador das Disciplinas - para alinhamento do relatorio
/*
          1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
Unidade: 999999-xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
Curso: 999999-xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx                                                                                                                                               Semestre                Disc.   Disp.  Matrc.                     Geral
                                                                                                                                                        Ano     Serie  Turma  Vagas/  Vagas   Qtd.   Reserva  Transf.   Total
Disciplina                                                                                                                                           Semestre                 Disc.   Disp.  Matrc.                     Geral
xxxxxxxxxxxxxxx-xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx                                  999999     99    xxx    9.999   9.999   9.999    9.999    9.999  99.999

*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para controlar cursor de progressao     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea("TRB")
DbGoTop()
SetRegua(RecCount())

cCurso := TRB->CURSO   
cLoc   := TRB->UNIDADE

While !Eof()
   
	IncRegua()

  	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0016 // "CANCELADO PELO OPERADOR"
		Exit
	EndIf                        

	cabec1 := STR0017+TRB->UNIDADE+"-"+ Posicione("JA3",1,xFilial("JA3")+TRB->UNIDADE,"JA3_DESLOC")
	cabec2 := STR0018+TRB->CURSO + "-" + TRB->DCURSO

	If lAcaLogo
		Cabec(titulo,cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo(TRB->UNIDADE))
	Else
		Cabec(titulo,cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18))
	EndIf
	
	li := 09                        
	@ li,000 PSAY STR0014 
	li++
	@ li,000 PSAY STR0015 
	li++
	@ li,000 PSAY __PrtThinLine()
	li++                                 
    
 if TRB->HABILI # " "
	@ li,000 PSAY TRB->HABILI + "-" + Left(Posicione("JDK",1,xFilial("JDK") + TRB->HABILI,"JDK_DESC"), 60)
	li++ 
	@ li,000 PSAY __PrtThinLine()
	li++
 endif	


	While (cLoc+cCurso == TRB->UNIDADE+TRB->CURSO) .and. (li<60) .and. (!Eof())
       if ( !Empty( j ) .and. Mod( j , 2 ) == 1  .and. Mod( k , 2 ) == 1 )       
        @ li,000 PSAY Alltrim(TRB->DISCIP) + "-" + Left(Alltrim(TRB->DDISCIP),60)
		@ li,150 PSAY Alltrim(TRB->ANO + TRB->PERIODO)
		@ li,161 PSAY Alltrim(TRB->SERIE)
		@ li,168 PSAY Alltrim(TRB->TURMA)       
		@ li,172 PSAY Posicione("JBO",1,xFilial("JBO")+TRB->CURSO+TRB->SERIE+TRB->HABILI+TRB->TURMA,"JBO_LUGAR")   Picture "@E 9,999"
		@ li,180 PSAY TRB->QTDLIV   Picture "@E 9,999"
		@ li,186 PSAY TRB->QTDMAT   Picture "@E 9,999"
		@ li,196 PSAY TRB->QTDRES   Picture "@E 9,999"
		@ li,204 PSAY TRB->QTDTRANS Picture "@E 9,999"   
		
		nTotDis := (TRB->QTDMAT+TRB->QTDRES+TRB->QTDTRANS)	// Soma de matriculados+reservados+transferencias
	    nTotGer += nTotDis                     				// Totalizador geral
	    
		@ li,212 PSAY nTotDis Picture "@E 99,999"
       else        
		@ li,000 PSAY Alltrim(TRB->DISCIP) + "-" + Left(Alltrim(TRB->DDISCIP),60)
		@ li,150 PSAY Alltrim(TRB->ANO + TRB->PERIODO)
		@ li,161 PSAY Alltrim(TRB->SERIE)
		@ li,168 PSAY Alltrim(TRB->TURMA)       
		@ li,172 PSAY Posicione("JBO",1,xFilial("JBO")+TRB->CURSO+TRB->SERIE+TRB->HABILI+TRB->TURMA,"JBO_LUGAR")   Picture "@E 9,999"
		@ li,180 PSAY TRB->QTDLIV   Picture "@E 9,999"
		@ li,186 PSAY TRB->QTDMAT   Picture "@E 9,999"
		@ li,196 PSAY TRB->QTDRES   Picture "@E 9,999"
		@ li,204 PSAY TRB->QTDTRANS Picture "@E 9,999"    
		
		nTotDis := (TRB->QTDMAT+TRB->QTDRES+TRB->QTDTRANS)	// Soma de matriculados+reservados+transferencias
	    nTotGer += nTotDis                     				// Totalizador geral
	    
		@ li,212 PSAY nTotDis Picture "@E 99,999"
	   endif	    
		
	   	li++ 
	   	k++                  
		TRB->( dbSkip() )

	Enddo		
	
    If (cLoc+cCurso # TRB->UNIDADE+TRB->CURSO)
		cCurso := TRB->CURSO   
		cLoc   := TRB->UNIDADE
	Endif

	If Eof()

		li++
		@ li,000 PSAY __PrtThinLine()
		li++
		@ li,198 PSAY STR0013 //"Total Geral:    "
		@ li,214 PSAY nTotGer Picture "@E 99,999"
		li++
		@ li,000 PSAY __PrtThinLine()
		
	EndIf
		
	roda(CbCont,cbtxt,_cTamanho)
    j++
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos tempor rios							         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("TRB") > 0
	TRB->(DbCloseArea())
EndIf

Return Nil