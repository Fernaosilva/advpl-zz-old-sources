#INCLUDE "ACAR230.CH" 
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR230	³ Autor ³ Priscila Arruda Prado ³ Data ³ 26/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite o relatorio geral de horarios dos cursos             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³ Gustavo Henrique				            ³ Data ³ 26/04/02 ³±±
±±³          ³ Priscila Arruda Prado                    ³ Data ³ 27/06/02 ³±±
±±³          ³ Marcelo Pimentel                         ³ Data ³ 30/09/02 ³±±
±±³          ³ Priscila Arruda Prado                    ³ Data ³ 26/11/02 ³±±
±±³          ³ Airton Nakamura                          ³ Data ³ 06/03/03 ³±±
±±³          ³ Fabiana Leal Pereira (Inclusao Sub-Turma)³ Data ³ 09/01/06 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Acar230()

Local cString		:= "JBL"
Local aOrd			:= {}
Local wnrel			:= "ACAR230"
Local cDesc1		:= STR0001 //"Emite a listagem dos horarios dos cursos de acordo com os "
Local cDesc2		:= STR0002 //"parametros informados"
Local cDesc3		:= ""

Private nLastKey	:= 0
Private titulo		:= STR0003 + " - " + AllTrim(SM0->M0_NOME) + " - " + Alltrim(SM0->M0_FILIAL) //"RELATORIO GERAL DE HORARIO"
Private aReturn	    := {STR0004, 1,STR0005, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private cPerg		:= "ACR230"
Private nomeprog	:= "ACAR230"
Private cTamanho	:= "G"
Private _cArqTmp	:= ""
Private lSubTurma   := JBL->( FieldPos( "JBL_SUBTUR" ) > 0 )


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()


// Variaveis utilizadas para parametros
// Area de            ?	mv_par01
// Area ate           ?	mv_par02
// Curso Padrao de    ?	mv_par03
// Curso Padrao ate   ?	mv_par04
// Periodo Letivo de  ?	mv_par05
// Periodo Letivo ate ?	mv_par06
// Turma de           ?	mv_par07
// Turma ate          ?	mv_par08
// Ano Letivo de      ?	mv_par09
// Ano Letivo ate     ?	mv_par10
// Unidade de         ?	mv_par11
// Unidade ate        ?	mv_par12
// Periodo do Ano de  ?	mv_par13
// Periodo do Ano ate ?	mv_par14
// Turno de           ?	mv_par15
// Turno ate          ?	mv_par16
// Tipo de Curso de   ? mv_par17
// Tipo de Curso ate  ? mv_par18
// Com Quebra         ? mv_par19 sim/nao
// Sub-Turma De       ? mv_par20
// Sub-Turma Ate      ? mv_par21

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
Processa( { || AcaTrb230() } )

// Chamada da rotina de impressao do relat¢rio...
RptStatus( { |lEnd| ProcRel230(@lEnd,wnrel,cString) }, Titulo)

RetIndex("JBL")
RetIndex("JAR")

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB230³ Autor ³ Priscila Arruda Prado ³ Data ³ 26/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 			      	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ Especifico Academico              			              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³ Gustavo Henrique		 ³BOPS	³	        ³ Data ³ 26/04/02 ³±±
±±³          ³ Priscila Arruda Prado ³BOPS  ³           ³ Data ³ 27/06/02 ³±±
±±³          ³ Airton Nakamura       ³BOPS	³			³ Data ³ 06/03/03 ³±±
±±³          ³ Eduardo de Souza	     ³BOPS  ³ 88724     ³ Data ³ 07/Dez/05³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AcaTrb230()

Local cQuery   := ""
//Retorno todos as disciplinas, sem agrupa-las
cQuery := "SELECT DISTINCT "
cQuery += "JBL_CODCUR     CODCUR , "
cQuery += "JBL_PERLET     PERLET , "
cQuery += "JBL_HABILI     HABILI , "
cQuery += "JBL_TURMA      TURMA  , "
cQuery += "X5_DESCRI      PERIODO, "
cQuery += "JBL_DIASEM     DIASEM , "
cQuery += "JBL_CODDIS     DISCIP , "
cQuery += "JBL_MATPRF     MATPRF , "
cQuery += "JBL_CODPRE     PREDIO , "
cQuery += "JBL_ANDAR      ANDAR  , "
cQuery += "JBL_CODSAL     SALA   , "
cQuery += "JA5_DESCSA     DSALA   , "
cQuery += "JAH_UNIDAD     UNIDADE, "
cQuery += "JAR_ANOLET     ANOLET , "
cQuery += "JAR_PERIOD     PERANO , "
cQuery += "JBL_DATA1      DATA1  , "
cQuery += "JBL_DATA2      DATA2  , "
cQuery += "JAF_COD        CURPAD , "
cQuery += "JAF_VERSAO     VERSAO , "
cQuery += "JBL_HORA1      HORA1  , "
cQuery += "JBL_HORA2      HORA2  , "

If lSubTurma
	cQuery += "JBL_SUBTUR      SUBTUR "
Else
	cQuery += "''              SUBTUR "
EndIF

cQuery += "FROM "
cQuery += RetSQLName( "JBL" ) + " JBL, "
cQuery += RetSQLName( "JAR" ) + " JAR, "
cQuery += RetSQLName( "JBC" ) + " JBC, "
cQuery += RetSQLName( "SX5" ) + " SX5, "
cQuery += RetSQLName( "JAF" ) + " JAF, "
cQuery += RetSQLName( "JAH" ) + " JAH, "
cQuery += RetSQLName( "JA5" ) + " JA5 "

cQuery += "WHERE "
cQuery += "    JBL_FILIAL = '" + xFilial("JBL") + "' and JBL.D_E_L_E_T_ <> '*' "
cQuery += "and JAR_FILIAL = '" + xFilial("JAR") + "' and JAR.D_E_L_E_T_ <> '*' "
cQuery += "and JBC_FILIAL = '" + xFilial("JBC") + "' and JBC.D_E_L_E_T_ <> '*' "
cQuery += "and X5_FILIAL  = '" + xFilial("SX5") + "' and SX5.D_E_L_E_T_ <> '*' "
cQuery += "and JAF_FILIAL = '" + xFilial("JAF") + "' and JAF.D_E_L_E_T_ <> '*' "
cQuery += "and JAH_FILIAL = '" + xFilial("JAH") + "' and JAH.D_E_L_E_T_ <> '*' "
cQuery += "and JA5_FILIAL = '" + xFilial("JA5") + "' and JA5.D_E_L_E_T_ <> '*' "

cQuery += "and JAF_COD    between '" + mv_par03 + "' and '" + mv_par04 + "' "
cQuery += "and JBL_PERLET between '" + mv_par05 + "' and '" + mv_par06 + "' "
cQuery += "and JBL_TURMA  between '" + mv_par07 + "' and '" + mv_par08 + "' "
cQuery += "and JBL_CODLOC between '" + mv_par11 + "' and '" + mv_par12 + "' "
cQuery += "and JAR_ANOLET between '" + mv_par09 + "' and '" + mv_par10 + "' "
cQuery += "and JAR_PERIOD between '" + mv_par13 + "' and '" + mv_par14 + "' "
cQuery += "and JAF_AREA   between '" + mv_par01 + "' and '" + mv_par02 + "' "
cQuery += "and JAH_TIPO   between '" + mv_par17 + "' and '" + mv_par18 + "' "
cQuery += "and JAH_TURNO  between '" + mv_par15 + "' and '" + mv_par16 + "' "

If lSubTurma
	cQuery += "and (   (JBL_SUBTUR between '" + mv_par20 + "' and '" + mv_par21 + "') "
	cQuery += "     or JBL_SUBTUR = ' ') "
EndIf

cQuery += "and X5_TABELA  = 'F5' "
cQuery += "and X5_CHAVE   = JBC_TURNO  "
cQuery += "and JBL_CODCUR = JAH_CODIGO "
cQuery += "and JAR_CODCUR = JBL_CODCUR "
cQuery += "and JAR_PERLET = JBL_PERLET "
cQuery += "and JAR_HABILI = JBL_HABILI "
cQuery += "and JAR_CODCUR = JAH_CODIGO "
cQuery += "and JAF_COD    = JAH_CURSO  "
cQuery += "and JAF_VERSAO = JAH_VERSAO "
cQuery += "and JBC_CODIGO = JBL_CODHOR "
cQuery += "and JA5_CODLOC = JBL_CODLOC "
cQuery += "and JA5_CODPRE = JBL_CODPRE "
cQuery += "and JA5_ANDAR  = JBL_ANDAR "
cQuery += "and JA5_CODSAL = JBL_CODSAL "
cQuery += "ORDER BY UNIDADE, CODCUR, PERLET, HABILI, TURMA, DIASEM, DATA1, HORA1, DISCIP"

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)
TCSetField( "TRB", "DATA1", "D" )
TCSetField( "TRB", "DATA2", "D" )

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PROCREL230³ Autor ³ Priscila Arruda Prado ³ Data ³ 26/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PADRAO												      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ Revis„o  ³ Eduardo de Souza	   ³BOPS  ³ 88724     ³ Data ³ 07/Dez/05  ³±± 
±±³          ³ Alberto Deviciente  ³BOPS  ³ 88724     ³ Data ³ 04/Jan/06  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProcRel230(lEnd,wnrel,cString)

Local dData1	:= CtoD("") 				// Data referente ao periodod de aulas
Local dData2	:= CtoD("")				// Data referente ao periodod de aulas
Local cCurso	:= ""
Local cSerie	:= ""
Local cHabilitacao := ""
Local cTurma	:= ""
Local cDia		:= ""
Local nAula		:= 0
Local lCQuebra	:= .F.
Local li		:= 80
Local cDataAnt	:= ""
Local cDiaAnt	:= ""
Local cSerieAnt := ""
Local cCursoAnt := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo := Iif(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
m_pag	:= 1

TRB->( dbGoTop() )
SetRegua( TRB->( LastRec() ) )

While TRB->( !eof() )
	IncRegua()
	
	If ( lEnd )
		@ Prow()+1,001 PSAY STR0009 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	If mv_par19 == 1 //Parametro - com quebra = SIM
		
		If (cCurso <> TRB->CODCUR .Or.  cSerie <> TRB->PERLET .Or. cHabilitacao <> TRB->HABILI .Or. cTurma <> TRB->TURMA)
			li := 80
		Endif
		
		If li > 60
			
			lCQuebra := .T.
			ImpCab(lCQuebra, @li, @nAula)
			
		EndIf
		
	Else //Parametro - com quebra = NAO
		
		If (cCurso <> TRB->CODCUR .Or.  cSerie <> TRB->PERLET .Or. cHabilitacao <> TRB->HABILI .Or. cTurma <> TRB->TURMA)
			
			If li > 55
				
				lCQuebra := .T.
				ImpCab(lCQuebra, @li, @nAula)
				
			Else //
				
				lCQuebra := .F.
				ImpCab(lCQuebra, @li, @nAula)
				
			EndIf
			
		Else
			
			If li > 60
				
				lCQuebra := .T.
				ImpCab(lCQuebra, @li, @nAula)
				
			EndIf
			
		EndIf
		
	EndIf
	
	cCurso  := TRB->CODCUR
	cSerie  := TRB->PERLET
	cHabilitacao := TRB->HABILI
	cTurma  := TRB->TURMA
	
	aSx3Box := RetSx3Box( Posicione("SX3", 2, "JBL_DIASEM", "X3CBox()" ),,, 1 )
	cDiaSem := Upper(AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = TRB->DIASEM} )][3] ))
	
	If cDia <> TRB->DIASEM
		nAula := 1
	Endif
	
	If li < 65
		
		dData1 := TRB->DATA1
		dData2 := TRB->DATA2
		
		If Empty(dData1)
			dData1 := Posicione("JAR",1,xFilial("JBL")+TRB->CODCUR+TRB->PERLET+TRB->HABILI,"JAR_DATA1")
			dData2 := Posicione("JAR",1,xFilial("JBL")+TRB->CODCUR+TRB->PERLET+TRB->HABILI,"JAR_DATA2")
		EndIf
		
		if cDiaSem <> cDiaAnt .or. cSerie <> cSerieAnt .or. cCurso <> cCursoAnt
			@ li,000 PSAY cDiaSem
		endif
		
		if cDataAnt <> dtoc( dData1 )+dtoc( dData2 ) .or. cDiaSem <> cDiaAnt .or. cSerie <> cSerieAnt .or. cCurso <> cCursoAnt 
			@ li,009 PSAY dtoc( dData1 ) + STR0019 + dtoc( dData2 )	//" a "
			cSerieAnt := cSerie
			cCursoAnt := cCurso
		endif
		
		if cDataAnt <> dtoc( dData1 )+dtoc( dData2 )                       
			nAula := 1
		endif
		
		@ li,034 PSAY PadC( Transform( nAula, "99" ), 5 )
		@ li,042 PSAY TRB->HORA1 + STR0018 + TRB->HORA2	//" às "
		If len(AllTrim(TRB->SUBTUR)) > 0
			@ li,062 PSAY AllTrim(TRB->SUBTUR) //Sub-Turma
		EndIf
		@ li,072 PSAY AllTrim(Posicione( "JAE", 1, xFilial( "JAE" ) + TRB->DISCIP, "JAE_DESC" )) 
		@ li,154 PSAY Left(AcNomeProf(TRB->MATPRF), 30)
		@ li,185 PSAY TRB->PREDIO
		@ li,194 PSAY TRB->ANDAR 
		@ li,204 PSAY Alltrim(TRB->SALA) + "-" + TRB->DSALA
		
		cDiaAnt  := cDiaSem
		cDataAnt := dtoc( dData1 )+dtoc( dData2 )
		
		li++
		nAula++
		cDia := TRB->DIASEM
		
	EndIf
	
	TRB->( dbSkip() )
	
EndDo

If li != 80
	roda(0,"",cTamanho)
EndIf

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
DbSelectarea("TRB")
DbCloseArea()

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ImpCab    ºAutor  ³Airton Nakamura     º Data ³  07/03/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime o cabecalho das paginas.                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ACAR230                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ImpCab(lQuebra, li, nAula)

If lQuebra
	
	titulo := STR0003 + " - " + AllTrim(SM0->M0_NOME) + " - " + Posicione("JA3",1,xFilial("JA3") + TRB->UNIDADE,"JA3_DESLOC") //"RELATORIO GERAL DE HORARIO"
	cabec1 := STR0017 + TRB->CURPAD + "/" + TRB->VERSAO + " - " + Posicione("JAF", 1, xFilial("JAF") + TRB->CURPAD + TRB->VERSAO, "JAF_DESC" ) // //"Curso Padrao: "
	cabec2 := STR0010 + TRB->CODCUR + " - " + Posicione("JAH", 1, xFilial("JAH") + TRB->CODCUR, "JAH_DESC" ) + Space(3) + STR0011 + TRB->PERLET + " / " + TRB->TURMA + Space(10) + STR0012 + TRB->ANOLET + "/" + TRB->PERANO + Space(10) + STR0013 + TRB->PERIODO
	
	If !Empty(TRB->HABILI)
		cabec1 += Space(3) + STR0020 + TRB->HABILI + " - " + Posicione("JDK", 1, xFilial("JDK") + TRB->HABILI, "JDK_DESC")
	EndIf
	
	Cabec(Titulo,Cabec1,Cabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18),,,if(ExistBlock("ACALogo"),U_ACALogo(TRB->UNIDADE),NIL))
	
	li := 09
	//"Dia      Aula               Disciplina                                               Professor        Predio     And/Sala"
	@ li,000 PSAY STR0014 //"Dia      Período                  Aulas   Horário             Sub-Turma Disciplina                                                                       Professor                      Predio   Andar     Sala"
	li++
	@li,000 PSAY __PrtThinLine()
	li++
	nAula := 1
	
Else
	
	@li,000 PSAY __PrtThinLine()
	li++
	li++
	@ li,000 PSAY STR0017 + TRB->CURPAD + "/" + TRB->VERSAO + " - " + Posicione("JAF", 1, xFilial("JAF") + TRB->CURPAD + TRB->VERSAO, "JAF_DESC" ) // //"Curso Padrao: "
	li++
	@ li,000 PSAY STR0010 + TRB->CODCUR + " - " + Posicione("JAH", 1, xFilial("JAH") + TRB->CODCUR, "JAH_DESC" ) + Space(3) + STR0011 + TRB->PERLET + " / " + TRB->TURMA + Space(10) + STR0012 + TRB->ANOLET + "/" + TRB->PERANO + Space(10) + STR0013 + TRB->PERIODO
	li++
	If !Empty(TRB->HABILI)
		@li,000 PSAY STR0020 + TRB->HABILI + " - " + Posicione("JDK", 1, xFilial("JDK") + TRB->HABILI, "JDK_DESC")
		li++
	EndIf
	@li,000 PSAY __PrtThinLine()
	li++
	//"Dia      Período                  Aulas   Horário             Sub-Turma Disciplina                                                                       Professor                      Predio   Andar     Sala"
	@ li,000 PSAY STR0014
	li++
	@li,000 PSAY __PrtThinLine()
	li++
	nAula := 1
	
End If

Return
