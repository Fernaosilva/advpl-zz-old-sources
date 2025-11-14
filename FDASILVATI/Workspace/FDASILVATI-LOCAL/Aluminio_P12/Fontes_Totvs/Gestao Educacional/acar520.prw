#INCLUDE "ACAR520.ch"
#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR520  ³ Autor ³ Gustavo Henrique      ³ Data ³ 09/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite a listagem de alunos com reprovacao.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ ACAR520                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcelo Piment³30/09/02³------³ Revisao 								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Fabiana Leal  ³10/01/06³------³ Inclusao sub-turma   				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Icaro Queiroz ³25/10/06³105227³Tratamento para mostrar no relatorio os ³±±
±±³              ³        ³      ³alunos ativos e jubilados no periodo e  ³±±
±±³              ³        ³      ³ano selecionado, porem com todas as DP's³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Acar520()

Local cString		:= "JBE"
Local aOrd			:= {}
Local wnrel			:= "ACAR520"
Local cDesc1		:= STR0002	// Emite a listagem dos alunos com reprovacao em disciplinas por
Local cDesc2		:= STR0003	// curso de acordo com os parametros informados
Local cDesc3		:= ""
Private nLastKey	:= 0
Private titulo		:= STR0001	// Listagem de Alunos com Reprovacao
Private aReturn		:= {STR0004, 1,STR0005, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private cPerg		:= "ACR520"
Private cOrder		:= ""
Private cOrder2		:= ""
Private nomeprog	:= "ACAR520"
Private cTamanho	:= "M"
Private cArqTmp		:= ""
Private lSubTurma 	:= JC7->( FieldPos( "JC7_SUBTUR" ) > 0 )    
Private lExistJI6   := TCCanOpen(RetSqlName("JI6"))


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01 RA de ?             ³
//³ mv_par02 RA ate ?    	 	 ³
//³ mv_par03 Area de ?           ³
//³ mv_par04 Area ate ?      	 ³
//³ mv_par05 Curso Padrao de ?   ³
//³ mv_par06 Curso Padrao ate ?  ³
//³ mv_par07 Periodo Letivo de ? ³
//³ mv_par08 Periodo Letivo ate ?³
//³ mv_par09 Turma de ?          ³
//³ mv_par10 Turma ate ?         ³
//³ mv_par11 Ano Letivo de ?     ³
//³ mv_par12 Ano Letivo ate ?    ³
//³ mv_par13 Periodo do Ano de ? ³
//³ mv_par14 Periodo do Ano ate ?³
//³ mv_par15 Unidade de ?        ³
//³ mv_par16 Unidade ate ?       ³
//³ mv_par17 Turno de ?          ³
//³ mv_par18 Turno ate ?         ³
//³ mv_par19 Imprime   ?         ³
//³ 1=Ativos, 2=Todos e 3=Jubil. ³
//³ mv_par20 Sub-Turma De   ?    ³
//³ mv_par21 Sub-Turma Ate  ?    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inserir no cadastro de perguntas a opcao de jubilamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX1()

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
Processa( { || AcaTrb520() } )

// Chamada da rotina de impressao do relat¢rio...
RptStatus( { |lEnd| ProcRel520(@lEnd,wnrel,cString) }, Titulo)

dbSelectArea("JAH")
RetIndex("JAH")
dbSelectArea("JAF")
RetIndex("JAF")
dbSelectArea("JC7")
RetIndex("JC7")         
dbSelectArea("JBE")
RetIndex("JBE")

Return(.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB520³ Autor ³ Gustavo Henrique      ³ Data ³ 10/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ ACAR520                         				              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AcaTrb520()

Local cQuery	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho			       					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT DISTINCT "
cQuery += "JC7.JC7_CODCUR CODCUR, JAF.JAF_AREA AREA, JC7.JC7_NUMRA NUMRA, JC7.JC7_PERLET PERLET, JC7.JC7_HABILI HABILI, JC7.JC7_TURMA TURMA, "
cQuery += "JC7.JC7_DISCIP DISCIP, JAE.JAE_CARGA CARGA, JAE.JAE_CARGEX CARGEX, JAH.JAH_UNIDAD UNIDADE, JAF.JAF_COD CURPAD, "
cQuery += "JAF.JAF_VERSAO VERSAO, JAF.JAF_DESC DCURPAD, "

If lSubTurma
	cQuery += "JC7.JC7_SUBTUR  SUBTUR "
Else
	cQuery += "''              SUBTUR "
EndIF

cQuery += "FROM "  + RetSqlName("JC7") + " JC7, " + RetSqlName("JAH")
cQuery += " JAH, " + RetSqlName("JAF") + " JAF, " + RetSqlName("JAE")
cQuery += " JAE, " + RetSqlName("JBE") + " JBE1 "
                        
If lExistJI6
	cQuery += ", " + RetSqlName("JI6") + " JI6, " + RetSqlName("JI3") + " JI3, " + RetSqlName("JAS") + " JAS "
EndIf

cQuery += "WHERE JC7.JC7_FILIAL = '" + xFilial( "JC7" ) + "' AND "
cQuery += "JC7.JC7_NUMRA BETWEEN '"  + mv_par01 + "' AND '" + mv_par02 + "' AND "
cQuery += "JC7.JC7_PERLET BETWEEN '" + mv_par07 + "' AND '" + mv_par08 + "' AND "
cQuery += "JC7.JC7_TURMA BETWEEN '"  + mv_par09 + "' AND '" + mv_par10 + "' AND "
cQuery += "JC7.JC7_CURDP = '' AND "
cQuery += "JC7.D_E_L_E_T_ <> '*' AND "  

if lSubTurma
	cQuery += "(   (JC7.JC7_SUBTUR  Between '" + mv_par20 + "' and '" + mv_par21 + "') OR JC7.JC7_SUBTUR = ' ') AND "
EndIf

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

cQuery += "JBE1.JBE_FILIAL = '" + xFilial("JBE") + "' AND "
cQuery += "JBE1.JBE_NUMRA = JC7.JC7_NUMRA AND "
cQuery += "JBE1.JBE_CODCUR = JC7.JC7_CODCUR AND "
If mv_par19 == 2
	cQuery += "JBE1.JBE_PERLET = JC7.JC7_PERLET AND "
EndIf
cQuery += "JBE1.JBE_HABILI = JC7.JC7_HABILI AND "
cQuery += "JBE1.JBE_TURMA = JC7.JC7_TURMA AND "
cQuery += "JBE1.JBE_ANOLET BETWEEN '" + mv_par11 + "' AND '" + mv_par12 + "' AND "
cQuery += "JBE1.JBE_PERIOD BETWEEN '" + mv_par13 + "' AND '" + mv_par14 + "' AND "
If mv_par19 == 1 // ativos
	cQuery += "JBE1.JBE_ATIVO = '1' AND "
elseif mv_par19 == 3 // jubilados
	cQuery += "JBE1.JBE_ATIVO = 'A' AND "
	cQuery += " ( SELECT COUNT(*) FROM " +RetSqlName("JBE")+" JBE2 WHERE JBE_FILIAL = '"+ xFilial("JBE")+"' AND JBE_NUMRA = JBE1.JBE_NUMRA AND JBE_ATIVO = 'A' AND JBE2.D_E_L_E_T_ = '  ' ) > 0 AND "
endif

cQuery += "JBE1.D_E_L_E_T_ <> '*' "
  
If lExistJI6
     
	cQuery += " AND JAS.JAS_CODDIS = JC7.JC7_DISCIP  "
	cQuery += " AND JAS.JAS_CODCUR = JC7.JC7_CODCUR  "
	cQuery += " AND JAS.JAS_PERLET = JC7.JC7_PERLET  "
	cQuery += " AND JAS.JAS_HABILI = JC7.JC7_HABILI  "
	cQuery += " AND JI6.JI6_NUMRA = JC7.JC7_NUMRA    "
	cQuery += " AND JI6.JI6_CODCUR = JC7.JC7_CODCUR  "
	cQuery += " AND JAS.JAS_COMP = JI6.JI6_COMP      "
	cQuery += " AND JI6.JI6_COMP = JI3.JI3_COMP      "
	cQuery += " AND JI3.JI3_CODCUR = JC7.JC7_CODCUR  "
	cQuery += " AND JI3.JI3_PERLET = JC7.JC7_PERLET  "
	cQuery += " AND JI3.JI3_HABILI = JC7.JC7_HABILI  "
	cQuery += " AND (( JI3.JI3_TIPREP = '1' AND JI6.JI6_SITUAC in ('3', '4', '5') ) "
	cQuery += " OR ((JI3.JI3_TIPREP = '2' OR JI3.JI3_TIPAPR = '2') AND JC7.JC7_SITUAC IN ('3', '4', '5')  ))  "
	cQuery += " AND JI6.D_E_L_E_T_ <> '*' " 
	cQuery += " AND JI3.D_E_L_E_T_ <> '*' "	
	cQuery += " AND JAS.D_E_L_E_T_ <> '*' "	
Else
	cQuery += " AND JC7.JC7_SITUAC IN ('3', '4', '5')  "
endIf
cQuery += "ORDER BY UNIDADE, AREA, CODCUR, NUMRA"

cQuery := ChangeQuery( cQuery )

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

Return(.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PROCREL520³ Autor ³ Gustavo Henrique      ³ Data ³ 11/04/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ ACAR520												  	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ProcRel520(lEnd,wnrel,cString)

Local cQuebra  := ""
Local cQuebra2 := ""
Local cQuebraCV:= ""
Local cPerLet  := ""
Local cHabili  := ""
Local cTurma   := ""
Local nTotDis  := 0		// Total de disciplinas por aluno
Local nTotDis2 := 0		// Total de disciplinas por area
Local nTotDis3 := 0		// Total geral de disciplinas
Local nTotDisCV:= 0		// Total de disciplinas por curso vigente
Local nCarga   := 0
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
Série Disciplina                                                 Ano/Periodo   C.H.       Sub-Turma
99  xxxxxxxxxxxxxxx - xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx   9999/99      9.999       xxxx
*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para controlar cursor de progressao     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
JBE->(dbSetOrder(1))

dbSelectArea("TRB")
dbGoTop()
SetRegua(LastRec())

cQuebraCV := TRB->( UNIDADE + AREA + CODCUR )			
cQuebra   := TRB->( UNIDADE + AREA )
cQuebra2  := TRB->NUMRA

While !Eof()
	IncRegua()
	
	If ( lEnd )
		@Prow()+1,001 PSAY STR0019 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao do cabecalho.                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cabec1 := PadR( STR0018 + Posicione("JA3",1,xFilial("JA3")+TRB->UNIDADE,"JA3_DESLOC"), 40 ) + Space(5) + STR0020 + TRB->CURPAD + "/" + TRB->VERSAO + " - " + TRB->DCURPAD
	cabec2 := PadR( STR0016 + TRB->AREA + " - " + AllTrim(Posicione( "JAG", 1, xFilial("JAG") + TRB->AREA  , "JAG_DESC" )), 40 ) +Space(5)+STR0017 + TRB->CODCUR + " - " + Posicione( "JAH", 1, xFilial("JAH") + TRB->CODCUR, "JAH_DESC" )

	If lAcaLogo
		Cabec(titulo,cabec1,cabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo(TRB->UNIDADE))
	Else
		Cabec(titulo,cabec1,cabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
	EndIf

	li := 9

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Quebra por Unidade e Area.                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While TRB->(UNIDADE + AREA ) == cQuebra .And. !Eof()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Quebra por Unidade, Area e Curso Vigente.                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While TRB->(UNIDADE + AREA + CODCUR) == cQuebraCV .And. !Eof()
			li++
			@ li,000 PSAY TRB->NUMRA
			@ li,017 PSAY SubStr(Posicione( "JA2", 1, xFilial("JA2")+TRB->NUMRA, "JA2_NOME"),1,43)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Impressao da Serie e Turma do Aluno.                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If mv_par19 # 1
				If JBE->(MsSeek(xFilial("JBE")+ TRB->NUMRA + TRB->CODCUR ))
					While JBE->( ! EoF() .And. xFilial("JBE")+ TRB->NUMRA + TRB->CODCUR == JBE_FILIAL + JBE_NUMRA + JBE_CODCUR )
						cPerLet := JBE->JBE_PERLET
						cHabili := JBE->JBE_HABILI
						cTurma	:= JBE->JBE_TURMA

						JBE->( dbSkip() )
					EndDo
				EndIf
			Else
				cPerLet	:= TRB->PERLET
				cHabili	:= TRB->HABILI
				cTurma	:= TRB->TURMA
			EndIf
		    
		    @ li,065 PSAY STR0012 + cPerLet + "/"  + cTurma + "   " + cHabili 
			li++
		
			@ li,000 PSAY __PrtThinLine()
			li++

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Impressao da Serie e da Disciplina.                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			//"Série Disciplina                                                 Ano/Periodo   C.H.       Sub-Turma"
			@ li,000 PSAY STR0011
			li++

			@ li,000 PSAY __PrtThinLine()
			li++

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Quebra por Unidade, Area, Curso Vigente e RA.                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			While TRB->(UNIDADE + AREA + CODCUR) == cQuebraCV .And. TRB->NUMRA == cQuebra2 .And. !Eof()
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Impressao do cabecalho.                                      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If li > 55
					cabec1 := PadR( STR0018 + Posicione("JA3",1,xFilial("JA3")+TRB->UNIDADE,"JA3_DESLOC"), 40 ) + Space(5) + STR0020 + TRB->CURPAD + "/" + TRB->VERSAO + " - " + TRB->DCURPAD
					cabec2 := PadR( STR0016 + TRB->AREA + " - " + AllTrim(Posicione( "JAG", 1, xFilial("JAG") + TRB->AREA  , "JAG_DESC" )), 40 ) +Space(5)+STR0017 + TRB->CODCUR + " - " + Posicione( "JAH", 1, xFilial("JAH") + TRB->CODCUR, "JAH_DESC" )

					If lAcaLogo
						Cabec(titulo,cabec1,cabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo(TRB->UNIDADE))
					Else
						Cabec(titulo,cabec1,cabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
					EndIf

					li := 10
				EndIf

				@ li,000 PSAY TRB->PERLET
				@ li,006 PSAY RTrim(TRB->DISCIP) + " - " + Substr(Posicione( "JAE", 1, xFilial( "JAE" ) + TRB->DISCIP, "JAE_DESC" ),1,40)

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Pega o Ano e Periodo da disciplina reprovada.                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If JBE->(MsSeek(xFilial("JBE")+ TRB->NUMRA + TRB->CODCUR + TRB->PERLET + TRB->HABILI + TRB->TURMA))
					@ li,066 PSAY JBE->JBE_ANOLET + "/" + JBE->JBE_PERIOD
				EndIf
		
				nCarga := Iif(TRB->CARGEX > TRB->CARGA,TRB->CARGEX,TRB->CARGA)

				@ li,077 PSAY nCarga Picture "@E 9,999"
				
				If len(AllTrim(TRB->SUBTUR)) > 0
					@ li,090 PSAY AllTrim(TRB->SUBTUR) //Sub-Turma
				EndIf
				
				li++

				nTotDis++		// Atualiza total de disciplinas por aluno
				nTotDis2++		// Atualiza total de disciplinas por area
				nTotDis3++		// Atualiza total geral de disciplinas
				nTotDisCV++		// Atualiza total de disciplinas por curso vigente

				dbSelectArea("TRB")
				dbSkip()
			EndDo  // Quebra por Unidade, Area, Curso Vigente e RA

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Total de disciplinas por aluno.                              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nTotDis > 0
				@ li,000 PSAY __PrtThinLine()
				li++

				@ li,000 PSAY STR0013 + Transform( nTotDis, "999999" )
				li++

				nTotDis := 0
			EndIf

			cQuebra2 := TRB->NUMRA
			
			dbSelectArea("TRB")
		EndDo  // Quebra por Unidade, Area e Curso Vigente

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Total de disciplinas por Curso Vigente.                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ li,000 PSAY __PrtThinLine()
		li++

		@ li,000 PSAY STR0021 + Transform( nTotDisCV, "999999" )
		li++

		nTotDisCV := 0
		cQuebraCV := TRB->( UNIDADE + AREA + CODCUR )			

		dbSelectArea("TRB")
	EndDo  // Quebra por Unidade e Area

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Total de disciplinas por Area.                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ li,000 PSAY __PrtThinLine()
	li++

	@ li,000 PSAY STR0014 + Transform( nTotDis2, "999999" )
	li++

	@ li,000 PSAY __PrtThinLine()
	li++

	nTotDis2 := 0
	cQuebra  := TRB->( UNIDADE + AREA )

	dbSelectArea("TRB")
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Total geral de disciplinas.                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ li,000 PSAY STR0015 + Transform( nTotDis3, "999999" )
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
//³ Apaga arquivos tempor rios							         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRB->( dbCloseArea() )

Return(Nil)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AjustaSX1 º Autor ³ WILKER VALLADARES º Data ³  24/11/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Ajusta a pergunta chamada "Periodo Letivo" para "Periodo"  º±±
±±º          ³ do ano".                                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Gestao Educacional                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX1()
Local nTam := 0    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inserir mais um tipo de filtro no relatorio de reprovados³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX1->( dbSetOrder( 1 ) )
nTam:=Len(SX1->X1_GRUPO)
if SX1->( MsSeek( Padr("ACR520",nTam)+"19" ) ) .and. SX1->X1_DEF03 <> STR0022
	RecLock( "SX1", .F. )
	SX1->X1_DEF03 := STR0022
	SX1->( msUnlock() )
endif

Return
