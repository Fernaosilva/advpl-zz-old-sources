#INCLUDE "rwmake.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ACAR605   ³ Autor ³Bruno Paulinelli       ³ Data ³03/07/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Locacao   ³ Fabr.Tradicional ³Contato ³bruno.paulinelli@microsiga.com.br±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Relatório de cursos sem calendário financeiro               ³±±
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
Function ACAR605()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cPerg			:= "ACR605"
Local cDesc1        := "Este programa tem como objetivo imprimir o relatorio "
Local cDesc2        := "de acordo com os parametros informados pelo usuario."
Local cDesc3        := "Relatório de cursos sem calendário financeiro"
Local cPict         := ""
Local titulo       	:= "Relatório de cursos sem calendário financeiro"
Local Cabec1		:= " "
Local Cabec2		:= " "
Local imprime      	:= .T.

Private nLin       	:= 80
Private lEnd        := .F.
Private lAbortPrint := .F.
Private CbTxt       := ""
Private limite      := 132
Private tamanho     := "M"
Private nomeprog    := "ACAR605" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo       := 18
Private aReturn		:= { "Zebrado", 1, "Administracao", 1, 2, 1, "", 1}

Private nLastKey    := 0
Private cbcont     	:= 00
Private CONTFL     	:= 01
Private m_pag      	:= 01
Private wnrel      	:= "ACAR605" // Coloque aqui o nome do arquivo usado para impressao em disco
Private _aAreaTMP
Private _cNumPre
Private _nDif
Private cString 	:= "JAR"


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
Local cUnidade
Local nTotUni  := 0 
Local nTotGeral:= 0 
Local cQry			:= " "
                                  
cQry :=" SELECT  JAH_UNIDAD, "
cQry +="   	JAR_CODCUR, "
cQry +=" 	JAR_ANOLET, "
cQry +=" 	JAR_PERIOD, "
cQry +="   	JAR_PERLET, "
cQry +="   	JAR_HABILI, "
cQry +="   	JA3_DESLOC, "
cQry +="    JAH_DESC, "
cQry +="   	X5_DESCRI, "
cQry +="   	JDK_DESC "
cQry +=" FROM "+RetSqlName("JAR")+" JAR "      
cQry +=" INNER JOIN "+RetSqlName("JAH")+" JAH "
cQry +=" 	ON JAH_FILIAL = '"+xFilial("JAH")+"' "
cQry +=" 	AND JAR_CODCUR = JAH_CODIGO "
cQry +=" INNER JOIN "+RetSqlName("JAF")+" JAF "
cQry +=" 	ON JAF_FILIAL = '"+xFilial("JAF")+"' "
cQry +=" 	AND JAH_CURSO = JAF_COD "
cQry +=" 	AND JAH_VERSAO = JAF_VERSAO "  
cQry +=" INNER JOIN "+RetSqlName("JA3")+" JA3 "
cQry +=" 	ON JA3_FILIAL = '"+xFilial("JA3")+"' "
cQry +=" 	AND JAH_UNIDAD = JA3_CODLOC "
cQry +=" INNER JOIN "+RetSqlName("SX5")+" SX5 "
cQry +=" 	ON X5_FILIAL = '"+xFilial("SX5")+"' "
cQry +=" 	AND JAH_TURNO = X5_CHAVE "
cQry +=" 	AND X5_TABELA = 'F5' "
cQry +=" LEFT JOIN "+RetSqlName("JDK")+" JDK "
cQry +=" 	ON JDK_FILIAL = '"+xFilial("JDK")+"' "
cQry +=" 	AND JAR.JAR_HABILI = JDK.JDK_CODIGO "
cQry +=" 	AND JDK.D_E_L_E_T_ = ' ' "
cQry +=" WHERE  JAR_FILIAL = '"+xFilial("JAR")+"' "
cQry +=" 	AND JAR.D_E_L_E_T_ = ' ' "
cQry +=" 	AND JAF.D_E_L_E_T_ = ' ' "
cQry +="    	AND JAH.D_E_L_E_T_ = ' ' "
cQry +="    	AND JA3.D_E_L_E_T_ = ' ' "
cQry +="    	AND SX5.D_E_L_E_T_ = ' ' "
cQry +="    	AND JAH_VALOR = '1' "
cQry +="    	AND JAR_CODCUR NOT IN (SELECT JB5_CODCUR "
cQry +=" 			       FROM "+RetSqlName("JB5")+" JB5 "
cQry +="                                WHERE JB5_FILIAL = '"+xFilial("JB5")+"' "
cQry +=" 			         AND JB5.D_E_L_E_T_ = ' ' "
cQry +=" 			         AND JB5.JB5_CODCUR = JAR.JAR_CODCUR "
cQry +=" 			         AND JB5.JB5_PERLET = JAR.JAR_PERLET "
cQry +=" 			         AND JB5.JB5_HABILI = JAR.JAR_HABILI) "
cQry +="    	AND (SELECT COUNT(*) "
cQry +="              FROM "+RetSqlName("JBE")+" JBE "
cQry +="              WHERE JBE_FILIAL = '"+xFilial("JBE")+"' "
cQry +="            	AND JBE.D_E_L_E_T_ = ' ' "
cQry +="            	AND JBE.JBE_CODCUR = JAR.JAR_CODCUR "           
cQry +="            	AND JBE.JBE_PERLET = JAR.JAR_PERLET "
cQry +="            	AND JBE.JBE_HABILI = JAR.JAR_HABILI "
cQry +=" 		AND JBE.JBE_ATIVO IN ('1','2') ) > 0 "
cQry +=" 	AND (JAR_ANOLET BETWEEN " + "'" + mv_par01 + "'" + " AND " + "'" + mv_par02 + "'" + " ) "
cQry +=" 	AND (JAR_PERIOD BETWEEN " + "'" + mv_par03 + "'" + " AND " + "'" + mv_par04 + "'" + " ) "
cQry +=" 	AND (JAF_AREA   BETWEEN " + "'" + mv_par05 + "'" + " AND " + "'" + mv_par06 + "'" + " ) "
cQry +=" 	AND (JAH_CURSO  BETWEEN " + "'" + mv_par07 + "'" + " AND " + "'" + mv_par08 + "'" + " ) "
cQry +=" 	AND (JAH_UNIDAD BETWEEN " + "'" + mv_par09 + "'" + " AND " + "'" + mv_par10 + "'" + " ) "
cQry +=" 	AND (JAH_TURNO  BETWEEN " + "'" + mv_par11 + "'" + " AND " + "'" + mv_par12 + "'" + " ) "
cQry +=" 	AND (JAR_PERLET BETWEEN " + "'" + mv_par13 + "'" + " AND " + "'" + mv_par14 + "'" + " ) "
cQry +=" 	AND (JAR_HABILI BETWEEN " + "'" + mv_par15 + "'" + " AND " + "'" + mv_par16 + "'" + " ) " 
cQry +=" ORDER BY JAH_UNIDAD, JAH_CURSO, JAR_ANOLET, JAR_PERIOD, JAR_PERLET, JAR_HABILI " 

//Criacao do arquivo temporario para exebicao de resultados da Query
SQL->(DbCloseArea())
dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQry), "SQL", .F., .T.)

//Forma regua de load de acordo com a quantidade de registros no Arquivo temporario
SetRegua(RecCount())
SQL->(dbGoTop())

/*
|------------------------------------------|
|Logica que dara estrutura para o relatorio|
|------------------------------------------|
*/

While SQL->(!EOF())
	
	nlin:=nlin+2
	
	// Imprime Cabecalho
	If nLin > 65
		nLin:= Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
	    nLin++
	EndIf

	@nLin,000 PSAY "Unidade: " + SQL->JAH_UNIDAD + '-' + SQL->JA3_DESLOC
 	nlin++
	
	@nLin,000 PSAY Replicate("-",limite)
	nLin++
                
	@nLin,000 PSAY "C. Vig. Descrição                                 Ano  P.Ano Turno           P.Letivo Habilitação"
	nLin++
		
	//Variaveis "ponteiros", apontando para o primeiro registro do arquivo temporario
	cUnidade := SQL->JAH_UNIDAD

	While SQL->(!EOF()) .and. 	cUnidade == SQL->JAH_UNIDAD
		
		// Imprime Cabecalho
		If nLin > 65
			nLin:= Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin:= nLin + 2
		EndIf

		@nLin,000 PSAY SQL->JAR_CODCUR
		@nLin,008 PSAY SubStr(SQL->JAH_DESC,1,40)
		@nLin,050 PSAY SQL->JAR_ANOLET		
		@nLin,055 PSAY SQL->JAR_PERIOD		
		@nLin,061 PSAY SubStr(SQL->X5_DESCRI,1,15)
		@nLin,077 PSAY SQL->JAR_PERLET
		@nLin,086 PSAY SQL->JAR_HABILI + '-' + SubStr(SQL->JDK_DESC,1,39) 
		
		nLin++             
	
		nTotUni   ++
		nTotGeral ++
				
		SQL->(DbSkip()) //registro mudou, mas nossos ponteiros mantem o registro anterior		
	
		
	EndDo 
		
 	@nLin,000 PSAY Replicate("_",limite)
	nLin++            
	
	@nLin,001 PSAY "Total da Unidade "+cUnidade+": " + LTrim(Transform(nTotUni,"@E 999,999,999"))+" pendências"
    nLin++
    
    nTotUni := 0
		
	IncRegua()
	
EndDo

@nLin,001 PSAY "Total Geral            : " + LTrim(Transform(nTotGeral,"@E 999,999,999"))+" pendências"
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

aAdd( aPerg, {'01','Ano de ?' 		    , 'Ano de ?' 			, 'Ano de ?' 	          , 'mv_ch1', 'C', 4, 0, 0,'G', '','mv_par01','','','','','','','','','','','','','','','S',''})
aAdd( aPerg, {'02','Ano ate ?'		    , 'Ano ate ?'			, 'Ano ate ?'	          , 'mv_ch2', 'C', 4, 0, 0,'G', '','mv_par02','','','','','','','','','','','','','','','S',''})
aAdd( aPerg, {'03','Periodo do Ano de ?', 'Periodo do Ano de ?'	, 'Periodo do Ano de ?'   , 'mv_ch3', 'C', 2, 0, 0,'G', '','mv_par03','','','','','','','','','','','','','','','S',''})
aAdd( aPerg, {'04','Periodo do Ano ate ?', 'Periodo do Ano ate ?', 'Periodo do Ano ate ?', 'mv_ch4', 'C', 2, 0, 0,'G', '','mv_par04','','','','','','','','','','','','','','','S',''})
aAdd( aPerg, {'05','Area de ?'		    , 'Area de ?'			, 'Area de ?'  	          , 'mv_ch5', 'C', 6, 0, 0,'G', '','mv_par05','','','','','','','','','','','','','','JAG','S',''})
aAdd( aPerg, {'06','Area ate ?'         , 'Area ate ?'     	    , 'Area ate ?'	          , 'mv_ch6', 'C', 6, 0, 0,'G', '','mv_par06','','','','','','','','','','','','','','JAG','S',''})
aAdd( aPerg, {'07','Curso de ?'	         , 'Curso de ?'	    	, 'Curso de ?'	          , 'mv_ch7', 'C', 6, 0, 0,'G', '','mv_par07','','','','','','','','','','','','','','JAH','S',''})
aAdd( aPerg, {'08','Curso ate ?'        , 'Curso ate ?'    	    , 'Curso ate ?'	          , 'mv_ch8', 'C', 6, 0, 0,'G', '','mv_par08','','','','','','','','','','','','','','JAH','S',''})
aAdd( aPerg, {'09','Unidade de ?'	     , 'Unidade de ?'		, 'Unidade de ?'	      , 'mv_ch9', 'C', 6, 0, 0,'G', '','mv_par09','','','','','','','','','','','','','','JA3','S',''})
aAdd( aPerg, {'10','Unidade ate ?'	     , 'Unidade ate ?'		, 'Unidade ate ?'	      , 'mv_chA', 'C', 6, 0, 0,'G', '','mv_par10','','','','','','','','','','','','','','JA3','S',''})
aAdd( aPerg, {'11','Turno de ?'	         , 'Turno de ?'    	     , 'Turno de ?'	          , 'mv_chB', 'C', 3, 0, 0,'G', '','mv_par11','','','','','','','','','','','','','','F5','S',''})
aAdd( aPerg, {'12','Turno ate ?'	     , 'Turno ate ?'	     , 'Turno ate ?'	      , 'mv_chC', 'C', 3, 0, 0,'G', '','mv_par12','','','','','','','','','','','','','','F5','S',''})
aAdd( aPerg, {'13','Periodo Letivo de ?' , 'Periodo Letivo de ?' , 'Periodo Letivo de ?' , 'mv_chD', 'C', 2, 0, 0,'G', '','mv_par13','','','','','','','','','','','','','','','S',''})
aAdd( aPerg, {'14','Periodo Letivo ate ?', 'Periodo Letivo ate ?', 'Periodo Letivo ate ?', 'mv_chE', 'C', 2, 0, 0,'G', '','mv_par14','','','','','','','','','','','','','','','S',''})
aAdd( aPerg, {'15','Habilitacao de ?'    , 'Habilitacao de ?'	 , 'Habilitacao de ?'    , 'mv_chF', 'C', 6, 0, 0,'G', '' ,'mv_par15','','','','','','','','','','','','','','JDK','S',''})
aAdd( aPerg, {'16','Habilitacao ate ?'   , 'Habilitacao ate ?'	 , 'Habilitacao ate ?'   , 'mv_chG', 'C', 6, 0, 0,'G', '' ,'mv_par16','','','','','','','','','','','','','','JDK','S',''})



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
