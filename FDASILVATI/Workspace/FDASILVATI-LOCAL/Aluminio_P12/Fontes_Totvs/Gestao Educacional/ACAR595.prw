#INCLUDE "protheus.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ACAR595   ³ Autor ³Bruno Paulinelli       ³ Data ³03/07/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Fabr.Tradicional ³Contato ³bruno.paulinelli@microsiga.com.br±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Alunos sem vinculo com turma                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aplicacao ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³MP8                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³ Bops ³ Manutencao Efetuada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³      ³                                        ³±±
±±³              ³  /  /  ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAR595()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cPerg			:= "ACR595"
Local cDesc1        := "Este programa tem como objetivo imprimir o relatorio "
Local cDesc2        := "de acordo com os parametros informados pelo usuario."
Local cDesc3        := "Alunos sem vínculo com turma"
Local cPict         := ""
Local titulo       	:= "Matrículas não efetivadas"
Local Cabec1		:= " "
Local Cabec2		:= " "
Local imprime      	:= .T.

Private nLin       	:= 80
Private lEnd        := .F.
Private lAbortPrint := .F.
Private CbTxt       := ""
Private tamanho     := "G"
Private nomeprog    := "ACAR595" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo       := 18
Private aReturn		:= { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}

Private nLastKey    := 0
Private cbcont     	:= 00
Private CONTFL     	:= 01
Private m_pag      	:= 01
Private wnrel      	:= "ACAR595" // Coloque aqui o nome do arquivo usado para impressao em disco
Private _aAreaTMP
Private _cNumPre
Private _nDif
Private cString 	:= "JBE"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// Validando Grupo de Perguntas
ValidPerg( cPerg )

PERGUNTE(cPerg,.F.)

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,,.T.,Tamanho,,.F.)


If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ Bruno Paulinelli   º Data ³  03/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
Local cUnidade		:= ""
Local cCurso		:= ""
Local cAno			:= ""
Local cSem			:= ""
Local nCont   		:= 0 
Local nTotCur		:= 0 
Local nTotUni		:= 0 
Local nTotAnoSem    := 0
Local nTotGeral		:= 0 
Local cQry			:= " "

// Criando a String da Query
cQry :=" SELECT JBE_NUMRA	, JBE_CODCUR, JBE_PERLET,	" 
cQry +=" 	    JBE_HABILI	, JAH_UNIDAD, JAH_CURSO ,	"
cQry +="		JBE_ANOLET	, JBE_PERIOD, JA3_DESLOC,	"
cQry +=" 	    JAF_DESC	, JA2_NOME	, JDK_DESC 	,	"
cQry +="		JBE_MENSAG								"
cQry +=" FROM "+RetSqlName("JBE")+" JBE "
cQry +=" INNER JOIN "+RetSqlName("JAH")+" JAH "
cQry +=" 	ON JAH_FILIAL = '"+xFilial("JAH")+"' "
cQry +=" 	AND JBE_CODCUR = JAH_CODIGO "
cQry +=" INNER JOIN "+RetSqlName("JA3")+" JA3 "
cQry +=" 	ON JA3_FILIAL = '"+xFilial("JA3")+"' "
cQry +=" 	AND JAH_UNIDAD = JA3_CODLOC "
cQry +=" INNER JOIN "+RetSqlName("JAF")+" JAF "
cQry +=" 	ON JAF_FILIAL = '"+xFilial("JAF")+"' "
cQry +=" 	AND JAH_CURSO = JAF_COD "
cQry +=" 	AND JAH_VERSAO = JAF_VERSAO "
cQry +=" INNER JOIN "+RetSqlName("JA2")+" JA2 "
cQry +=" 	ON JA2_FILIAL = '"+xFilial("JA2")+"' "
cQry +=" 	AND JBE_NUMRA = JA2_NUMRA "
cQry +=" LEFT JOIN "+RetSqlName("JDK")+" JDK "
cQry +=" 	ON JDK_FILIAL = '"+xFilial("JDK")+"' "
cQry +="   AND JBE_HABILI = JDK_CODIGO "
cQry +="   AND JDK.D_E_L_E_T_ = ' '"
cQry +=" WHERE  JBE_TURMA = ' ' "                                
cQry +=" 	AND JBE.D_E_L_E_T_ = ' ' "
cQry +=" 	AND JAH.D_E_L_E_T_ = ' ' "
cQry +=" 	AND JA3.D_E_L_E_T_ = ' ' "
cQry +=" 	AND JAF.D_E_L_E_T_ = ' ' "
cQry +=" 	AND JA2.D_E_L_E_T_ = ' ' "
cQry +=" 	AND (JBE_NUMRA  BETWEEN " + "'" + mv_par01 + "'" + " AND " + "'" + mv_par02 + "'" + " ) "
cQry +=" 	AND (JBE_ANOLET BETWEEN " + "'" + mv_par03 + "'" + " AND " + "'" + mv_par04 + "'" + " ) "
cQry +=" 	AND (JBE_PERIOD BETWEEN " + "'" + mv_par05 + "'" + " AND " + "'" + mv_par06 + "'" + " ) "
cQry +=" 	AND (JAF_AREA   BETWEEN " + "'" + mv_par07 + "'" + " AND " + "'" + mv_par08 + "'" + " ) "
cQry +=" 	AND (JAH_CODIGO BETWEEN " + "'" + mv_par09 + "'" + " AND " + "'" + mv_par10 + "'" + " ) "
cQry +=" 	AND (JAH_UNIDAD BETWEEN " + "'" + mv_par11 + "'" + " AND " + "'" + mv_par12 + "'" + " ) "
cQry +=" 	AND (JAH_TURNO  BETWEEN " + "'" + mv_par13 + "'" + " AND " + "'" + mv_par14 + "'" + " ) "
cQry +=" 	AND (JBE_PERLET BETWEEN " + "'" + mv_par15 + "'" + " AND " + "'" + mv_par16 + "'" + " ) "
cQry +=" 	AND (JBE_HABILI BETWEEN " + "'" + mv_par17 + "'" + " AND " + "'" + mv_par18 + "'" + " ) " 
cQry +=" ORDER BY JAH_UNIDAD, JAH_CURSO, JBE_ANOLET, JBE_PERIOD, JBE_NUMRA "

//Criacao do arquivo temporario para exebicao de resultados da Query
SQL->(DbCloseArea())
dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQry), "SQL", .F., .T.)

//Forma regua de load de acordo com a quantidade de registros no Arquivo temporario
dbEval( {|| nCont++ } )
SetRegua(nCont)

/*
RA                Nome                                     C. Vig.  PL  Habilitação                                     Motivo
XXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXX   XX  XXXXXX-XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
0	   1		 2		   3		 4		   5		 6		   7		 8		   9		10	  11     	12		  13		14	  15	16		  17		18	  19	20		  21		20
01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
*/

/*
|------------------------------------------|
|Logica que dara estrutura para o relatorio|
|------------------------------------------|
*/
SQL->(dbGoTop())                   

If SQL->(EoF())
	Aviso("Atenção", "Nao existem dados para os parâmetros informados.", {"Ok"} )
Else
	
	While SQL->(!EOF())
		
		nlin:=nlin+2
		
		// Imprime Cabecalho
		If nLin > 65
			nLin:= Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		    nLin++
		EndIf
	
		@nLin,000 PSAY "Unidade : " + SQL->JAH_UNIDAD + '-' + SQL->JA3_DESLOC
		nlin++
		
		@nLin,000 PSAY "Curso   : " + SQL->JAH_CURSO + '-' + SQL->JAF_DESC
		nlin++
	
		@nLin,000 PSAY "Ano/Sem.: " + SQL->JBE_ANOLET + '/' + SQL->JBE_PERIOD
		nlin++
	
	 	@nLin,000 PSAY __PrtThinLine()
		nLin++
	
		@nLin,000 PSAY "RA                Nome                                     C. Vig.  PL  Habilitação                                       Motivo"
		nLin++
			
		//Variaveis "ponteiros", apontando para o primeiro registro do arquivo temporario
		cUnidade := SQL->JAH_UNIDAD
		cCurso   := SQL->JAH_CURSO
		cAno     := SQL->JBE_ANOLET 
		cSem     := SQL->JBE_PERIOD
	
		While SQL->(!EOF()) .and. cUnidade == SQL->JAH_UNIDAD .and. cCurso == SQL->JAH_CURSO .and. cAno == SQL->JBE_ANOLET .and. cSem == SQL->JBE_PERIOD
	
			IncRegua()
			
			// Imprime Cabecalho
			If nLin > 65
				nLin:= Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
				nLin:= nLin + 2
			EndIf
			
			@nLin,000 PSAY SQL->JBE_NUMRA
			@nLin,018 PSAY Left(SQL->JA2_NOME,40)
			@nLin,059 PSAY SQL->JBE_CODCUR
			@nLin,068 PSAY SQL->JBE_PERLET
			@nLin,072 PSAY SQL->JBE_HABILI + '-' + Left(SQL->JDK_DESC,40)
			@nLin,122 PSAY Left(SQL->JBE_MENSAG,80)
	
			nLin++             
		
			nTotCur   ++ 
			nTotUni   ++
			nTotAnoSem++
			nTotGeral ++
					
			SQL->(DbSkip()) //registro mudou, mas nossos ponteiros mantem o registro anterior		
				
		EndDo 
			
	 	@nLin,000 PSAY __PrtThinLine()
		nLin++            	
			
		If cUnidade != SQL->JAH_UNIDAD
	                
			@nLin,000 PSAY "Total da Unidade  "+cUnidade+"  : " + LTrim(Transform(nTotUni,"@E 999,999,999"))+" alunos"
			nLin++
			@nLin,000 PSAY "Total do Curso    "+cCurso+"  : " + LTrim(Transform(nTotCur,"@E 999,999,999"))+" alunos"
	        nLin++                                       
			@nLin,000 PSAY "Total do Ano/Sem. "+cAno+"/"+cSem+" : " + LTrim(Transform(nTotAnoSem,"@E 999,999,999"))+ " alunos"
	        nLin++
	
			nTotUni		:= 0
			nTotCur		:= 0
			nTotAnoSem	:= 0
	
		ElseIf cCurso != SQL->JAH_CURSO
	
			@nLin,000 PSAY "Total do Curso    "+cCurso+"  : " + LTrim(Transform(nTotCur,"@E 999,999,999"))+" alunos"
		    nLin++                                       
			@nLin,000 PSAY "Total do Ano/Sem. "+cAno+"/"+cSem+" : " + LTrim(Transform(nTotAnoSem,"@E 999,999,999")) + " alunos"
	        nLin++
			
			nTotCur		:= 0
			nTotAnoSem	:= 0
	    
		Else 
	
			@nLin,000 PSAY "Total do Ano/Sem. "+cAno+"/"+cSem+" : " + LTrim(Transform(nTotAnoSem,"@E 999,999,999"))+" alunos"
	        nLin++
	        
			nTotAnoSem	:= 0
	
		EndIf
			
	EndDo

	nLin++
	@nLin,000 PSAY "Total Geral               : " + LTrim(Transform(nTotGeral,"@E 999,999,999"))+" alunos"
	nLin++ 
	
	SQL->(DbCloseArea())
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Finaliza a execucao do relatorio...                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	SET DEVICE TO SCREEN
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se impressao em disco, chama o gerenciador de impressao...          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If aReturn[5]==1
		dbCommitAll()
		SET PRINTER TO
		OurSpool(wnrel)
	Endif
	
	MS_FLUSH()
	
EndIf

Return()



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³ValidPerg º Autor ³Bruno Paulinelli    º Data ³  03/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao que monta automaticamente as perguntas do SX1		  º±±
±±º          ³     										                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8 - Mixer                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ValidPerg( cPerg )
Local aAreaAnt := GetArea()
Local aAreaSX1 := SX1->(GetArea())
Local aPerg    := {}

aAdd( aPerg, {'01','RA de ?' 	        , 'RA de ?' 			, 'RA de ?' 	     		, 'mv_ch1', 'C', 15, 0, 0,'G', '','mv_par01','','','','','','','','','','','','','','JA2','S',''})
aAdd( aPerg, {'02','RA ate ?'	        , 'RA ate ?'			, 'RA ate ?'	     		, 'mv_ch2', 'C', 15, 0, 0,'G', '','mv_par02','','','','','','','','','','','','','','JA2','S',''})
aAdd( aPerg, {'03','Ano de ?' 		    , 'Ano de ?' 			, 'Ano de ?' 	     		, 'mv_ch3', 'C', 4, 0, 0,'G', '','mv_par03','','','','','','','','','','','','','','','S',''})
aAdd( aPerg, {'04','Ano ate ?'		    , 'Ano ate ?'			, 'Ano ate ?'	     		, 'mv_ch4', 'C', 4, 0, 0,'G', '','mv_par04','','','','','','','','','','','','','','','S',''})
aAdd( aPerg, {'05','Periodo do Ano de ?', 'Periodo do Ano de ?', 'Periodo do Ano de ?'    	, 'mv_ch5', 'C', 2, 0, 0,'G', '','mv_par05','','','','','','','','','','','','','','','S',''})
aAdd( aPerg, {'06','Periodo do Ano ate ?','Periodo do Ano ate ?', 'Periodo do Ano ate ?'   	, 'mv_ch6', 'C', 2, 0, 0,'G', '','mv_par06','','','','','','','','','','','','','','','S',''})
aAdd( aPerg, {'07','Area de ?'		    , 'Area de ?'			, 'Area de ?'  	     		, 'mv_ch7', 'C', 6, 0, 0,'G', '','mv_par07','','','','','','','','','','','','','','JAG','S',''})
aAdd( aPerg, {'08','Area ate ?'         , 'Area ate ?'        	, 'Area ate ?'	     		, 'mv_ch8', 'C', 6, 0, 0,'G', '','mv_par08','','','','','','','','','','','','','','JAG','S',''})
aAdd( aPerg, {'09','Curso de ?'	         , 'Curso de ?'	    	 , 'Curso de ?'	     		, 'mv_ch9', 'C', 6, 0, 0,'G', '','mv_par09','','','','','','','','','','','','','','JAH','S',''})
aAdd( aPerg, {'10','Curso ate ?'        , 'Curso ate ?'    	     , 'Curso ate ?'	 		, 'mv_chA', 'C', 6, 0, 0,'G', '','mv_par10','','','','','','','','','','','','','','JAH','S',''})
aAdd( aPerg, {'11','Unidade de ?'	     , 'Unidade de ?'		 , 'Unidade de ?'	 	    , 'mv_chB', 'C', 6, 0, 0,'G', '','mv_par11','','','','','','','','','','','','','','JA3','S',''})
aAdd( aPerg, {'12','Unidade ate ?'	     , 'Unidade ate ?'		 , 'Unidade ate ?'	 	    , 'mv_chC', 'C', 6, 0, 0,'G', '','mv_par12','','','','','','','','','','','','','','JA3','S',''})
aAdd( aPerg, {'13','Turno de ?'	         , 'Turno de ?'      	 , 'Turno de ?'	     	    , 'mv_chD', 'C', 3, 0, 0,'G', '','mv_par13','','','','','','','','','','','','','','F5','S',''})
aAdd( aPerg, {'14','Turno ate ?'	     , 'Turno ate ?'	     , 'Turno ate ?'	        , 'mv_chE', 'C', 3, 0, 0,'G', '','mv_par14','','','','','','','','','','','','','','F5','S',''})
aAdd( aPerg, {'15','Periodo Letivo de ?' , 'Periodo Letivo de ?' , 'Periodo Letivo de ?'   , 'mv_chF', 'C', 2, 0, 0,'G', '','mv_par15','','','','','','','','','','','','','','','S',''})
aAdd( aPerg, {'16','Periodo Letivo ate ?', 'Periodo Letivo ate ?', 'Periodo Letivo ate ?'  , 'mv_chG', 'C', 2, 0, 0,'G', '','mv_par16','','','','','','','','','','','','','','','S',''})
aAdd( aPerg, {'17','Habilitacao de ?'    , 'Habilitacao de ?'	 , 'Habilitacao de ?' 		, 'mv_chH', 'C', 6, 0, 0,'G', '','mv_par17','','','','','','','','','','','','','','JDK','S',''})
aAdd( aPerg, {'18','Habilitacao ate ?'   , 'Habilitacao ate ?'	 , 'Habilitacao ate ?'		, 'mv_chI', 'C', 6, 0, 0,'G', '','mv_par18','','','','','','','','','','','','','','JDK','S',''})



AjustaSX1( cPerg, aPerg )

RestArea(aAreaSX1)
RestArea(aAreaAnt)

Return NIL



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³AjustaSX1 º Autor ³Bruno Paulinelli    º Data ³  03/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao que ajusta o alias do Sx1                     	  º±±
±±º          ³     										                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8 - Mixer                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function AjustaSX1( cPerg, aPerg )

Local aArea     := GetArea()
Local aAreaSx1  := SX1->( GetArea() )
Local nX        := 0
Local nY        := 0
Local aCpoPerg  := {}

aAdd( aCpoPerg, 'X1_ORDEM'   ) // 01
aAdd( aCpoPerg, 'X1_PERGUNT' ) // 02
aAdd( aCpoPerg, 'X1_PERSPA'  ) // 03
aAdd( aCpoPerg, 'X1_PERENG'  ) // 04
aAdd( aCpoPerg, 'X1_VARIAVL' ) // 05
aAdd( aCpoPerg, 'X1_TIPO'    ) // 06
aAdd( aCpoPerg, 'X1_TAMANHO' ) // 07
aAdd( aCpoPerg, 'X1_DECIMAL' ) // 08
aAdd( aCpoPerg, 'X1_PRESEL'  ) // 09
aAdd( aCpoPerg, 'X1_GSC'     ) // 10
aAdd( aCpoPerg, 'X1_VALID'   ) // 11
aAdd( aCpoPerg, 'X1_VAR01'   ) // 12
aAdd( aCpoPerg, 'X1_DEF01'   ) // 13
aAdd( aCpoPerg, 'X1_DEFSPA1' ) // 14
aAdd( aCpoPerg, 'X1_DEFENG1' ) // 15
aAdd( aCpoPerg, 'X1_CNT01'   ) // 16
aAdd( aCpoPerg, 'X1_DEF02'   ) // 17
aAdd( aCpoPerg, 'X1_DEFSPA2' ) // 18
aAdd( aCpoPerg, 'X1_DEFENG2' ) // 19
aAdd( aCpoPerg, 'X1_DEF03'   ) // 20
aAdd( aCpoPerg, 'X1_DEFSPA3' ) // 21
aAdd( aCpoPerg, 'X1_DEFENG3' ) // 22
aAdd( aCpoPerg, 'X1_DEF04'   ) // 23
aAdd( aCpoPerg, 'X1_DEFSPA4' ) // 24
aAdd( aCpoPerg, 'X1_DEFENG4' ) // 25
aAdd( aCpoPerg, 'X1_F3'      ) // 26
aAdd( aCpoPerg, 'X1_PYME'    ) // 27
aAdd( aCpoPerg, 'X1_GRPSXG'  ) // 28
aAdd( aCpoPerg, 'X1_HELP'    ) // 29
aAdd( aCpoPerg, 'X1_PICTURE' ) // 30

dbSelectArea( "SX1" )
dbSetOrder( 1 )
For nX := 1 To Len( aPerg )
	If !dbSeek( cPerg + aPerg[nX][1] )
		RecLock( "SX1", .T. )
	Else	
		RecLock( "SX1", .F. )
	Endif	
	For nY := 1 To Len( aPerg[nX] )
		If aPerg[nX][nY] <> NIL .and. !Empty( aPerg[nX][nY] )
			SX1->( &( aCpoPerg[nY] ) ) := aPerg[nX][nY]
		EndIf
	Next
	SX1->X1_GRUPO := cPerg
	MsUnlock()
Next

RestArea( aAreaSX1 )
RestArea( aArea )
Return NIL
