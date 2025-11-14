#INCLUDE "FIVEWIN.CH"
#INCLUDE "ACAR990.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR990  ³ Autor ³ Flavia Monzano        ³ Data ³ 05/12/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite a listagem de alunos reprovados nas Disciplinas      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAR990                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Icaro Queiroz ³25/10/06³105227³Tratamento para mostrar no relatorio os ³±±
±±³              ³        ³      ³alunos ativos e jubilados no periodo e  ³±±
±±³              ³        ³      ³ano selecionado, porem com todas as DP's³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Acar990()

Local cString		:= "JBE"
Local aOrd			:= {}
Local wnrel			:= "ACAR990"
Local cDesc1		:= STR0002	// Emite a listagem dos alunos com reprovacao por disciplinas  
Local cDesc2		:= ""
Local cDesc3		:= ""
Private nLastKey	:= 0
Private titulo		:= STR0001	// Listagem de Alunos com Reprovacao
Private aReturn	:= {STR0004, 1,STR0005, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private cPerg		:= "ACR990"
Private cOrder		:= "" 
Private nomeprog	:= "ACAR990"			
Private cTamanho	:= "G"
Private cArqTmp	:= ""


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Variaveis utilizadas para parametros
//³ mv_par01    RA de                   ?
//³ mv_par02    RA ate                  ?
//³ mv_par03    Area de                 ?
//³ mv_par04    Area ate                ?
//³ mv_par05    Curso Padrao de         ?
//³ mv_par06    Curso Padrao ate        ?
//³ mv_par07    Periodo Letivo de       ?
//³ mv_par08    Periodo Letivo ate      ?
//³ mv_par09    Turma de                ?
//³ mv_par10    Turma ate               ?
//³ mv_par11    Ano Letivo de           ?
//³ mv_par12    Ano Letivo ate          ?
//³ mv_par13    Periodo do ano de       ?
//³ mv_par14    Periodo do ano ate      ?
//³ mv_par15    Unidade de              ?
//³ mv_par16    Unidade ate             ?
//³ mv_par17    Turno de                ?
//³ mv_par18    Turno ate               ?
//³ mv_par19    Imprime                 ?
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ

AjustaSX1( cPerg )
                    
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

// Chamada da rotina de armazenamento de dados...
Processa( { || AcaTrb990() } )

// Chamada da rotina de impressao do relat¢rio...
RptStatus( { |lEnd| ProcRel990(@lEnd,wnrel,cString) }, Titulo)

Return(.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB990³ Autor ³ Flavia Monzano        ³ Data ³ 06/12/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ ACAR990                         				              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AcaTrb990()

Local cQuery	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho			       					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT DISTINCT "
cQuery += "JC7.JC7_CODCUR CODCUR, JC7.JC7_NUMRA NUMRA, JA2.JA2_NOME NOME, JC7.JC7_PERLET PERLET, JC7.JC7_HABILI HABILI, JC7.JC7_TURMA TURMA, "
cQuery += "JC7.JC7_DISCIP DISCIP, JAE.JAE_DESC DESDIS, JAH.JAH_UNIDAD UNIDADE, JA3.JA3_DESLOC DESLOC, JAF.JAF_COD CURPAD, "
cQuery += "JAF.JAF_VERSAO VERSAO, JAF.JAF_DESC DCURPAD, JAH_TURNO TURNO, SX5.X5_DESCRI DTURNO, JAH_DESC DESCVIG, JAR_ANOLET ANO, JAR_PERIOD PERIODO "

cQuery += "FROM "  + RetSqlName("JC7") + " JC7, " + RetSqlName("JAH")
cQuery += " JAH, " + RetSqlName("JAF") + " JAF, " + RetSqlName("JAE")
cQuery += " JAE, " + RetSqlName("JBE") + " JBE, " + RetSqlName("JA2")  
cQuery += " JA2, " + RetSqlName("JA3") + " JA3, " + RetSqlName("JAR")
cQuery += " JAR, " + RetSqlName("SX5") + " SX5 "

cQuery += "WHERE JC7.JC7_FILIAL = '" + xFilial( "JC7" ) + "' AND "
cQuery += "JC7.JC7_SITUAC IN ('3', '4', '5') AND "
cQuery += "JC7.JC7_NUMRA BETWEEN '"  + mv_par01 + "' AND '" + mv_par02 + "' AND "
cQuery += "JC7.JC7_PERLET BETWEEN '" + mv_par07 + "' AND '" + mv_par08 + "' AND "
cQuery += "JC7.JC7_TURMA BETWEEN '"  + mv_par09 + "' AND '" + mv_par10 + "' AND "
cQuery += "JC7.JC7_CURDP = '' AND "
cQuery += "JC7.D_E_L_E_T_ <> '*' AND "

cQuery += "JAF.JAF_FILIAL = '" + xFilial( "JAF" ) + "' AND "
cQuery += "JAF.JAF_COD BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' AND "
cQuery += "JAF.JAF_COD = JAH.JAH_CURSO AND "
cQuery += "JAF.JAF_VERSAO = JAH.JAH_VERSAO AND "
cQuery += "JAF.JAF_AREA BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' AND "
cQuery += "JAF.D_E_L_E_T_ <> '*' AND "

cQuery += "JAH.JAH_FILIAL = '" + xFilial("JAH") + "' AND "
cQuery += "JAH.JAH_CODIGO = JC7.JC7_CODCUR AND "
cQuery += "JAH.JAH_UNIDAD BETWEEN '" + mv_par15 + "' AND '" + mv_par16 + "' AND "
cQuery += "JAH.JAH_TURNO BETWEEN '" + mv_par17 + "' AND '" + mv_par18 + "' AND "
cQuery += "JAH.D_E_L_E_T_ <> '*' AND "

cQuery += "JAE.JAE_FILIAL = '" + xFilial("JAE") + "' AND "
cQuery += "JAE.JAE_CODIGO = JC7.JC7_DISCIP AND "
cQuery += "JAE.D_E_L_E_T_ <> '*' AND "

cQuery += "JBE.JBE_FILIAL = '" + xFilial("JBE") + "' AND "
cQuery += "JBE.JBE_NUMRA = JC7.JC7_NUMRA AND " 
cQuery += "JBE.JBE_CODCUR = JC7.JC7_CODCUR AND "

If mv_par19 == 2
	cQuery += "JBE.JBE_PERLET = JC7.JC7_PERLET AND "
EndIf

cQuery += "JBE.JBE_HABILI = JC7.JC7_HABILI AND "
cQuery += "JBE.JBE_TURMA = JC7.JC7_TURMA AND "
cQuery += "JBE.JBE_ANOLET BETWEEN '" + mv_par11 + "' AND '" + mv_par12 + "' AND "
cQuery += "JBE.JBE_PERIOD BETWEEN '" + mv_par13 + "' AND '" + mv_par14 + "' AND "

cQuery += "JA2.JA2_FILIAL = '" + xFilial("JA2") + "' AND "
cQuery += "JA2.JA2_NUMRA = JC7.JC7_NUMRA AND "
cQuery += "JA2.D_E_L_E_T_ <> '*' AND "

cQuery += "JA3.JA3_FILIAL = '" + xFilial("JA3") + "' AND "
cQuery += "JA3.JA3_CODLOC = JAH.JAH_UNIDAD AND "
cQuery += "JA3.D_E_L_E_T_ <> '*' AND "

cQuery += "JAR.JAR_FILIAL = '" + xFilial("JAR") + "' AND "
cQuery += "JAR.JAR_CODCUR = JBE.JBE_CODCUR AND JAR.JAR_PERLET = JBE.JBE_PERLET AND JAR.JAR_HABILI = JBE.JBE_HABILI AND "
cQuery += "JAR.D_E_L_E_T_ <> '*' AND "

cQuery += "SX5.X5_FILIAL = '" + xFilial("SX5") + "' AND "
cQuery += "SX5.X5_TABELA = 'F5' AND SX5.X5_CHAVE = JAH.JAH_TURNO AND "
cQuery += "SX5.D_E_L_E_T_ <> '*' AND "

If mv_par19 == 1
	cQuery += "JBE.JBE_ATIVO = '1' AND "
ElseIf mv_par19 == 3
	cQuery += "JBE.JBE_ATIVO = 'A' AND "
EndIf

cQuery += "JBE.D_E_L_E_T_ <> '*' "

cQuery += "ORDER BY DISCIP, UNIDADE, TURNO, NUMRA"

cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

Return(.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PROCREL990³ Autor ³ Flavia Monzano        ³ Data ³ 06/12/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ ACAR990												  	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ProcRel990(lEnd,wnrel,cString)

Local cQuebra  := ""            
Local cUnidade := ""     
Local cTurno   := ""  
Local nTotDis  := 0		// Total de alunos reprovados na disciplina
Local nTotGer  := 0		// Total Gerral de Alunos Reprovados
Local CbCont   := 0
Local lAcaLogo := ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entrada para o Logo.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄdÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³	
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo  := IIF(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina								           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
li		:= 80
m_pag	:= 1
cbTxt	:= Space(10)
cbCont:= 00

/*        1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
Série Disciplina                                                 Ano/Periodo   C.H.
99  xxxxxxxxxxxxxxx - xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx   9999/99      9.999
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para controlar cursor de progressao     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JBE->(dbSetOrder(1))

dbSelectArea("TRB")
dbGoTop()
SetRegua(LastRec())

cQuebra := ""

While !Eof()

	IncRegua()
	
	If ( lEnd )
		@Prow()+1,001 PSAY STR0006 //"Cancelado pelo Operador"
		Exit
	EndIf

	If li > 55

		If lAcaLogo
			Cabec(titulo,"","",nomeprog,cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo(TRB->UNIDADE))
		Else
			Cabec(titulo,"","",nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
		EndIf

		cQuebra := TRB->( AllTrim(DISCIP) + " - " + AllTrim(DESDIS) )

		li := 5
		@ li,000 PSAY __PrtThinLine()
		li++
		@ li,000 PSay STR0008 + cQuebra
		li++
		@ li,000 PSAY __PrtThinLine()		

		li++
		@ li,000 PSay STR0009
		@ LI,035 PSay STR0010
		@ li,060 PSay STR0011
		@ li,110 PSay STR0012      
		@ li,148 PSay STR0013
		@ li,178 PSay STR0014
		@ li,193 PSay STR0015
		@ li,203 PSay STR0016  

		li++
		@ li,000 PSAY __PrtThinLine()				

	EndIf

	If cQuebra <> TRB->( AllTrim(DISCIP) + " - " + AllTrim(DESDIS) )

		If nTotDis > 0
			li += 2
			@ li,000 PSay STR0003 + AllTrim(Str(nTotDis))     //Total de Alunos Reprovados na Disciplina:
			nTotDis := 0
		EndIf

		cQuebra := TRB->( AllTrim(DISCIP) + " - " + AllTrim(DESDIS) )
        cUnidade := "" 
        cTurno := ""

		li += 2
		@ li,000 PSAY __PrtThinLine()
		li++
		@ li,000 PSay "Disciplina: " + cQuebra
		li++
		@ li,000 PSAY __PrtThinLine()

		li++
		@ li,000 PSay "UNIDADE"
		@ LI,035 PSay "TURNO"
		@ li,060 PSay "ALUNO"
		@ li,110 PSay "CURSO VIGENTE"
		@ li,148 PSay "HABILITACAO"
		@ li,178 PSay "PER. LET."
		@ li,193 PSay "TURMA"
		@ li,203 PSay "ANO/PERIODO"  

		li++
		@ li,000 PSAY __PrtThinLine()

	Endif

	li++  
	if cUnidade <> TRB->UNIDADE
		@ li,000 PSay Padr(AllTrim(TRB->UNIDADE) + " - " + AllTrim(TRB->DESLOC), 33)   
		cUnidade := TRB->UNIDADE		
	else
		@ li,000 PSay Padr("", 33)
	endif
	if cTurno <> TRB->DTURNO
		@ li,035 PSay Padr(AllTrim(TRB->DTURNO), 23)
		cTurno := TRB->DTURNO
	else
		@ li,035 PSay Padr("", 23)
	endif
	@ li,060 PSay Padr(AllTrim(TRB->NUMRA) + " - " + AllTrim(TRB->NOME), 48)
	@ li,110 PSay Padr(AllTrim(TRB->CODCUR) + " - " + AllTrim(TRB->DESCVIG), 58)        
	@ li,150 PSay Padr(TRB->HABILI, 18)
	@ li,180 PSay TRB->PERLET
	@ li,195 PSay TRB->TURMA
	@ li,205 PSay TRB->ANO + " / " + TRB->PERIODO
	
	nTotDis ++
	nTotGer ++
	    

	dbSelectArea("TRB")
	DBSkip()

EndDo

li += 2
@ li,000 PSay STR0003 + AllTrim(Str(nTotDis))     //Total de Alunos Reprovados na Disciplina:
li++
@ li,000 PSAY __PrtThinLine()
li++
@ li,000 PSay STR0007 + AllTrim(Str(nTotGer))      //Total Geral de Alunos Reprovados:
li++
@ li,000 PSAY __PrtThinLine()


If Li != 80
	roda(CbCont,cbtxt,cTamanho)
EnDif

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
//³ Apaga arquivos tempor rios							              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRB->( dbCloseArea() )

Return(Nil)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³ AjustaSX1 º Autor ³Flavia Monzano   	 º Data ³ 06/12/2004  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Cria perguntas do Relatorio                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAR580                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX1( cPerg )

Local aPerg  := {}
Local nInd   := 0
Local nLen   := 0 
Local nTam   := 0


Aadd(aPerg,{"01","RA De              ?","C",15,0,"G","","","","","","","JAR"})
Aadd(aPerg,{"02","RA Ate             ?","C",15,0,"G","","","","","","","JAR"})
Aadd(aPerg,{"03","Area De            ?","C",06,0,"G","","","","","","","JAG"})
Aadd(aPerg,{"04","Area Ate           ?","C",06,0,"G","","","","","","","JAG"})
Aadd(aPerg,{"05","Curso Padrao De    ?","C",06,0,"G","","","","","","","J03"})
Aadd(aPerg,{"06","Curso Padrao Ate   ?","C",06,0,"G","","","","","","","J03"})
Aadd(aPerg,{"07","Periodo Letivo De  ?","C",02,0,"G","","","","","","",""})
Aadd(aPerg,{"08","Periodo Letivo Ate ?","C",02,0,"G","","","","","","",""})
Aadd(aPerg,{"09","Turma De           ?","C",03,0,"G","","","","","","",""})
Aadd(aPerg,{"10","Turma Ate          ?","C",03,0,"G","","","","","","",""})
Aadd(aPerg,{"11","Ano Letivo De      ?","C",04,0,"G","","","","","","",""})
Aadd(aPerg,{"12","Ano Letivo Ate     ?","C",04,0,"G","","","","","","",""})
Aadd(aPerg,{"13","Periodo do Ano De  ?","C",02,0,"G","","","","","","",""})
Aadd(aPerg,{"14","Periodo do Ano Ate ?","C",02,0,"G","","","","","","",""})
Aadd(aPerg,{"15","Unidade De         ?","C",06,0,"G","","","","","","","JA3"})
Aadd(aPerg,{"16","Unidade Ate        ?","C",06,0,"G","","","","","","","JA3"})
Aadd(aPerg,{"17","Turno De           ?","C",03,0,"G","","","","","","","F5"})
Aadd(aPerg,{"18","Turno Ate          ?","C",03,0,"G","","","","","","","F5"})
Aadd(aPerg,{"19","Imprime            ?","N",01,0,"C","Ativo","","Todos","Jubilados","","",""})

nLen := Len( aPerg )

SX1->( dbSetOrder(1) )
nTam:=Len(SX1->X1_GRUPO)
For nInd := 1 To nLen
	If SX1->( ! MsSeek( Padr(cPerg,nTam) + aPerg[nInd,1], .F. ) ) .or. ( SX1->( MsSeek( Padr(cPerg,nTam) + "19" ) ) .And. Empty( SX1->X1_DEF03 ) .And. aPerg[nInd,1] == "19" )
		If aPerg[nInd,1] == "19"
			RecLock( "SX1", .F. )
			SX1->X1_GRUPO	:= cPerg
			SX1->X1_ORDEM	:= aPerg[nInd,1]
			SX1->X1_PERGUNT	:= aPerg[nInd,2]
			SX1->X1_VARIAVL	:= "mv_ch" + Iif( Val(aPerg[nInd,1]) < 10, Str(Val(aPerg[nInd,1]),1), Lower(chr(55+Val(aPerg[nInd,1]))) )
			SX1->X1_TIPO	:= aPerg[nInd,3]
			SX1->X1_TAMANHO	:= aPerg[nInd,4]
			SX1->X1_DECIMAL	:= aPerg[nInd,5]
			SX1->X1_GSC		:= aPerg[nInd,6]
			SX1->X1_VAR01	:= "mv_par" + aPerg[nInd,1]
			SX1->X1_DEF01	:= aPerg[nInd,7]
			SX1->X1_CNT01	:= aPerg[nInd,8]
			SX1->X1_DEF02	:= aPerg[nInd,9]
			SX1->X1_DEF03	:= aPerg[nInd,10]
			SX1->X1_DEF04	:= aPerg[nInd,11]
			SX1->X1_DEF05	:= aPerg[nInd,12]
			SX1->X1_F3		:= aPerg[nInd,13]
			SX1->( msUnlock() )
		ElseIf SX1->( ! MsSeek( Padr(cPerg,nTam) + aPerg[nInd,1], .F. ) ) 
			RecLock( "SX1", .T. )
			SX1->X1_GRUPO	:= cPerg
			SX1->X1_ORDEM	:= aPerg[nInd,1]
			SX1->X1_PERGUNT	:= aPerg[nInd,2]
			SX1->X1_VARIAVL	:= "mv_ch" + Iif( Val(aPerg[nInd,1]) < 10, Str(Val(aPerg[nInd,1]),1), Lower(chr(55+Val(aPerg[nInd,1]))) )
			SX1->X1_TIPO	:= aPerg[nInd,3]
			SX1->X1_TAMANHO	:= aPerg[nInd,4]
			SX1->X1_DECIMAL	:= aPerg[nInd,5]
			SX1->X1_GSC		:= aPerg[nInd,6]
			SX1->X1_VAR01	:= "mv_par" + aPerg[nInd,1]
			SX1->X1_DEF01	:= aPerg[nInd,7]
			SX1->X1_CNT01	:= aPerg[nInd,8]
			SX1->X1_DEF02	:= aPerg[nInd,9]
			SX1->X1_DEF03	:= aPerg[nInd,10]
			SX1->X1_DEF04	:= aPerg[nInd,11]
			SX1->X1_DEF05	:= aPerg[nInd,12]
			SX1->X1_F3		:= aPerg[nInd,13]
			SX1->( msUnlock() )
		EndIf
	EndIf
Next nInd

Return( .T. )
