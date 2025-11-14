#INCLUDE "acar890.ch" 
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR890	³ Autor ³ Airton Nakamura       ³ Data ³ 25/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de numero de alunos concluintes 					  ³±±
±±³          ³ Censo - Q32,Q33,Q34                     					     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 									           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³              							     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function ACAR890()
cArqTmp		:= ""
cString		:= "JC7"
wnrel			:= "ACAR890"
cDesc1		:= STR0001 //"Emite a listagem dos alunos de acordo com os "
cDesc2		:= STR0002 //"parametros informados"
cDesc3		:= ""
nLastKey		:= 0
cTitulo		:= STR0003 //"CENSO - NUMERO DE ALUNOS CONCLUINTES"
aReturn		:= {STR0004, 1,STR0005, 2, 2, 1, "",1 }  //"Zebrado"###"Administracao"
cPerg			:= "ACR890"
nomeprog		:= "ACAR890"
cTamanho		:= "M"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Variaveis utilizadas para parametros
//³ mv_par01    Curso Padrao De         ?
//³ mv_par02    Curso Padrao Ate        ?
//³ mv_par03    Ano Letivo De           ?
//³ mv_par04    Ano Letivo Ate          ?
//³ mv_par05    Periodo do Ano De       ?
//³ mv_par06    Periodo do Ano Ate      ?
//³ mv_par07    Unidade De              ?
//³ mv_par08    Unidade Ate             ?
//³ mv_par09    Turno De                ?
//³ mv_par10    Turno Ate               ?
//³ mv_par11    Area De                 ?
//³ mv_par12    Area Ate                ?
//³ mv_par13    Grau Academico          ?   SIM/NAO
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.F.,,.T., cTamanho)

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
Processa( {|| ACATRB890() } )

// Chamada da rotina de impressao do relat¢rio...
RptStatus( { |lEnd| PROCREL890( @lEnd, wnrel, cString ) } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos tempor rios							              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectarea("TRB")
DbCloseArea()

DbSelectArea("JA2")
RetIndex("JA2")
DbSelectArea("JA3")
RetIndex("JA3")
DbSelectArea("JAF")
RetIndex("JAF")
DbSelectArea("JAG")
RetIndex("JAG")
DbSelectArea("JAH")
RetIndex("JAH")
DbSelectArea("JBE")
RetIndex("JBE")
DbSelectArea("JC7")
RetIndex("JC7")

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
±±³Fun‡„o	 ³ ACATRB890³ Autor ³ Airton Nakamura       ³ Data ³ 25/02/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 			       		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Academico              				              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ACATRB890()

Local cQuery     := ""

JAR->(DbSetOrder(1))
JAH->(DbSetOrder(1))
JAF->(DbSetOrder(1))
JA2->(DbSetOrder(1))
JA3->(DbSetOrder(1))
JAG->(DbSetOrder(1))
JBE->(DbSetOrder(2))
JC7->(DbSetOrder(1))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho			       				           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT DISTINCT(JBE.JBE_NUMRA) NUMRA, "
cQuery += "JBE.JBE_PERIOD PERIOD , JBE.JBE_ANOLET ANO    , JBE.JBE_HABILI HABILI , JBE.JBE_PERLET SERIE , JBE.JBE_CODCUR CURVIG , "
cQuery += "JAH.JAH_CURSO  CURSO  , JAH.JAH_TURNO  TURNO  , JA2.JA2_SEXO   SEXO  , JAF.JAF_DESC   DCURSO "
                                                      		
cQuery += "From  "+ RetSQLName("JAH") + " JAH, "  + RetSQLName("JBE") + " JBE, " 
cQuery += +RetSQLName("JAF")+" JAF, " + RetSQLName("JA2") + " JA2, " + RetSQLName("JC7") + " JC7 "

cQuery += " Where JAH.JAH_FILIAL  = '" + xFilial("JAH") +"' and "
cQuery += " JAF.JAF_FILIAL  = '" + xFilial("JAF") +"' and "				
cQuery += " JA2.JA2_FILIAL  = '" + xFilial("JA2") +"' and "
cQuery += " JBE.JBE_FILIAL  = '" + xFilial("JBE") +"' and "
cQuery += " JC7.JC7_FILIAL  = '" + xFilial("JC7") +"' "		
                                  
cQuery += " and JAH.JAH_CURSO  Between '" + mv_par01 	+ "' and '" + mv_par02 + "' "	
cQuery += " and JAH.JAH_UNIDAD Between '" + mv_par07	+ "' and '" + mv_par08 + "' "		
cQuery += " and JAH.JAH_TURNO  Between '" + mv_par09	+ "' and '" + mv_par10 + "' "		
cQuery += " and JAF.JAF_COD    Between '" + mv_par01	+ "' and '" + mv_par02 + "' "		   	
cQuery += " and JAF.JAF_AREA   Between '" + mv_par11	+ "' and '" + mv_par12 + "' "
cQuery += " and JBE.JBE_ANOLET Between '" + mv_par03	+ "' and '" + mv_par04 + "' "
cQuery += " and JBE.JBE_PERIOD Between '" + mv_par05	+ "' and '" + mv_par06 + "' "		   

cQuery += " and JBE.JBE_CODCUR = JAH.JAH_CODIGO "
cQuery += " and JAH.JAH_CURSO  = JAF.JAF_COD    "
cQuery += " and JAH.JAH_VERSAO = JAF.JAF_VERSAO "
cQuery += " and JBE.JBE_NUMRA  = JA2.JA2_NUMRA  "  
cQuery += " and JC7.JC7_NUMRA  = JBE.JBE_NUMRA 	"
cQuery += " and JC7.JC7_CODCUR = JBE.JBE_CODCUR	"
cQuery += " and JC7.JC7_PERLET = JBE.JBE_PERLET	"
cQuery += " and JC7.JC7_HABILI = JBE.JBE_HABILI "
cQuery += " and JC7.JC7_TURMA  = JBE.JBE_TURMA	"

cQuery += " and JBE.JBE_ATIVO IN ('1','5') " 
cQuery += " and JC7.JC7_DPBAIX <> '2'      "
cQuery += " and JC7.JC7_SITUAC <> '1'      "
	
cQuery += " and JAH.D_E_L_E_T_ <> '*' "
cQuery += " and JA2.D_E_L_E_T_ <> '*' "
cQuery += " and JAF.D_E_L_E_T_ <> '*' "
cQuery += " and JBE.D_E_L_E_T_ <> '*' "
cQuery += " and JC7.D_E_L_E_T_ <> '*' "		
		
cQuery += " Order by JAH.JAH_CURSO,JBE.JBE_ANOLET,JBE.JBE_PERIOD"
              
cQuery := ChangeQuery(cQuery)                                          

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PROCREL890³ Autor ³ Airton Nakamura       ³ Data ³ 26/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso   	 ³ PADRAO									                	        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PROCREL890(lEnd,wnrel,cString)

local cCurso     := ""
local cAno		 := ""
local cPeriod	 := ""
local nCont      := 0     //	Contador de registros
local li         := 80
local cabec1     := ""
local cabec2     := ""
local cDiurno    := GetMv("MV_ACDIURN")
local cNoturno   := GetMv("MV_ACNOTUR")
local nFemD		 := 0 //numero sexo feminino diurno
local nFemN		 := 0 //numero sexo feminino noturno
local nMasD		 := 0 //numero sexo masculino diurno
local nMasN		 := 0 //numero sexo masculino noturno
local nTotSexF	 := 0 //numero total do sexo feminino
local nTotSexM	 := 0 //numero total do sexo masculino
local nTotGeral  := 0 //total geral
local nCurFemD   := 0
local nCurFemN   := 0
local nCurMasD   := 0
local nCurMasN   := 0
local nCurSexF   := 0
local nCurSexM   := 0
local nCurGeral  := 0
local nTotGFemD  := 0
local nTotGFemN  := 0
local nTotGMasD  := 0
local nTotGMasN  := 0
local nTotGSexF  := 0
local nTotGSexM  := 0
local nTotGeral2 := 0
Local lACALogo   := ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entrada para o Logo.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo  := IIF(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina								           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
li			:= 80
m_pag		:= 1
cbTxt		:= Space(10)
cbCont	:= 00

*****	   0	       1		     2		   3		    4		     5		   6		    7		     8		   9		   10	       11	     12		   13		    14	     15	      16		  17		18	  19	20		  21		20
*****	   01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
*****   	                                                                   Fem.    Masc.    Fem.    Masc.     Fem.    Masc.      Geral
*****  	9999/99   XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX 99.999  99.999   99.999  99.999    99.999  99.999     999.999
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para controlar cursor de progressao     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("TRB")
dbGoTop()
dbSelectArea("JAR")
dbGoTop()

TRB->( dbEval( { || nCont ++ } ) )
TRB->( dbGoTop() )

SetRegua( nCont )                   

while TRB->(!Eof())
	
	if lEnd
		li++
		@ PROW()+1,001 PSAY STR0012 //"CANCELADO PELO OPERADOR"
		exit
	endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faco a pesquisa do curso na tabela JAR para verificar se o aluno esta cursando o ultimo periodo do curso  ³
	//³ Caso encontre um registro na tabela JAR com o mesmo curso vigente e com periodo letivo mais 1, nao sera   ³
	//³ impresso. Caso nao encontre, quer dizer que o mesmo esta no ultimo periodo letivo do curso                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Empty(TRB->HABILI)
			JAR->(dbSeek(xFilial("JAR")+TRB->CURVIG+StrZero(VAL(TRB->SERIE)+1,TamSX3("JAR_PERLET")[1])))
		Else
			JAR->(dbSeek(xFilial("JAR")+TRB->CURVIG+StrZero(VAL(TRB->SERIE)+1,TamSX3("JAR_PERLET")[1]) + TRB->HABILI))
		EndIf

	if li > 55 .or. cCurso # TRB->CURSO
		if li > 55
			Cabec(cTitulo,cabec1,cabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18),,,iif(lAcaLogo,U_ACALogo(""),NIL))
			li := 06
		endif	                       
	   	li+=2
		@ li,000 PSAY STR0013 + TRB->CURSO + STR0014 + TRB->DCURSO //"Curso: "###" - "
		li++
		@ li,000 PSAY __PrtThinLine()
		li++
		@ li,000 PSAY STR0015+TRB->ANO //"Ano "
		@ li,030 PSAY STR0016 //"                                         Diurno          Noturno        Total por Sexo      Total"
		li++
		@ li,030 PSAY STR0017 //"                                      Fem.    Masc.    Fem.    Masc.     Fem.    Masc.      Geral"
		li++
		@ li,000 PSAY __PrtThinLine()                                                      
		li++ 
		cCurso := TRB->CURSO      
	endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Contadores de registros por UNIDADE,AREA,CURSO,ANO,PERIODO   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCurso	 := TRB->CURSO      
    cAno	 := TRB->ANO
   	cPeriod  := TRB->PERIOD
	
 	while TRB->( ! EoF() .And. cCurso == CURSO .And. cAno == ANO .And. cPeriod == PERIOD )
				
		IncRegua()
    	
		if TRB->SEXO == '2'
	 		if TRB->TURNO $ cDiurno
	           	nFemD++
	 		elseif TRB->TURNO $ cNoturno		
    	       	nFemN++
		   	endif
        else
	 		if TRB->TURNO $ cDiurno
              	nMasD++
	 		elseiF TRB->TURNO $ cNoturno		
	       		nMasN++
		   	endif
		endif            
	         
    	TRB->(dbSkip())
		
	enddo
		
	nTotSexF := (nFemD + nFemN)
	nTotSexM := (nMasD + nMasN)
	nTotGeral:= (nTotSexF+nTotSexM)

	@ li,000 PSAY cAno + STR0018 + cPeriod        //"/"
	@ li,066 PSAY Transform(nFemD, "@E 99,999")
	@ li,075 PSAY Transform(nMasD, "@E 99,999")
	@ li,083 PSAY Transform(nFemN, "@E 99,999")
	@ li,092 PSAY Transform(nMasN, "@E 99,999")
    @ li,101 PSAY Transform(nTotSexF, "@E 99,999")
    @ li,110 PSAY Transform(nTotSexM, "@E 99,999")
	@ li,120 PSAY Transform(nTotGeral,"@E 999,999")	
    li++
                  
    nCurFemD   += nFemD
    nCurFemN   += nFemN
    nCurMasD   += nMasD
    nCurMasN   += nMasN
    nCurSexF   += nTotSexF
    nCurSexM   += nTotSexM
    nCurGeral  += nTotGeral

	nTotGFemD  += nCurFemD
	nTotGFemN  += nCurFemN
	nTotGMasD  += nCurMasD
	nTotGMasN  += nCurMasN
	nTotGSexF  += nCurSexF
	nTotGSexM  += nCurSexM
	nTotGeral2 += nCurGeral

	nFemD      := 0
	nFemN      := 0
	nMasD      := 0
	nMasN      := 0
	nTotSexF   := 0
	nTotSexM   := 0
	nTotGeral  := 0
		                         
	if cCurso # TRB->CURSO
	
		@ li,000 PSAY __PrtThinLine()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Impressao dos totais gerais ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		li++
		@ li,000 PSAY STR0019 // "Total"
		@ li,065 PSAY nCurFemD  Picture "@E 999,999"
		@ li,074 PSAY nCurMasD  Picture "@E 999,999"
		@ li,082 PSAY nCurFemN  Picture "@E 999,999"
		@ li,091 PSAY nCurMasN  Picture "@E 999,999"
		@ li,100 PSAY nCurSexF  Picture "@E 999,999"
		@ li,109 PSAY nCurSexM  Picture "@E 999,999"
		@ li,120 PSAY nCurGeral Picture "@E 999,999"
		li++
		@ li,000 PSAY __PrtThinLine()
				               
		nCurFemD   := 0
		nCurFemN   := 0
		nCurMasD   := 0
		nCurMasN   := 0
		nCurSexF   := 0
		nCurSexM   := 0
		nCurGeral  := 0

	endif	

enddo

if li <> 80
        
	li++
	@ li,000 PSAY STR0020 // "Total Geral"
	@ li,065 PSAY nTotGFemD  Picture "@E 999,999"
	@ li,074 PSAY nTotGMasD  Picture "@E 999,999"
	@ li,082 PSAY nTotGFemN  Picture "@E 999,999"
	@ li,091 PSAY nTotGMasN  Picture "@E 999,999"
	@ li,100 PSAY nTotGSexF  Picture "@E 999,999"
	@ li,109 PSAY nTotGSexM  Picture "@E 999,999"
	@ li,120 PSAY nTotGeral2 Picture "@E 999,999"
	li++
	@ li,000 PSAY __PrtThinLine()

	roda( CbCont, cbtxt, cTamanho )

endif

return( nil )