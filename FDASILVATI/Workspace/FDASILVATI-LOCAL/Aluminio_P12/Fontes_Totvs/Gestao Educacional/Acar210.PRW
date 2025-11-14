#INCLUDE "ACAR210.CH" 
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR210	³ Autor ³ Priscila Arruda Prado ³ Data ³ 11/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite a listagem de formandos.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcelo Piment³30/09/02³------³ Revisao 								  ³±±
±±³Priscila Prado³26/10/02³------³Impressao do logo, conforme a unidade.  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAR210()
Local cString		:= "JAR"
Local aOrd			:= {STR0001,STR0002} //"Numero do RA"###"Nome do Aluno"
Local wnrel			:= "ACAR210"
Local cDesc1		:= STR0004 //"Emite a relacao dos alunos formandos"
Local cDesc2		:= ""
Local cDesc3		:= ""
Private nLastKey	:= 0
Private Titulo		:= STR0003 //"Lista de Formandos"
Private aReturn	    := {STR0005, 1,STR0006, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private cPerg		:= "ACR210"
Private nomeprog	:= "ACAR210"
Private _cTamanho	:= "M"
Private _cArqTmp	:= ""


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros :                       ³
//³                                                              ³
//³ mv_par01  // Curso Padrao de                                 ³
//³ mv_par02  // Curso Padrao ate                                ³
//³ mv_par03  // RA de                                           ³
//³ mv_par04  // RA ate                                          ³
//³ mv_par05  // Nome de                                         ³
//³ mv_par06  // Nome ate                                        ³
//³ mv_par07  // Ano Letivo de                                   ³
//³ mv_par08  // Ano Letivo ate                                  ³
//³ mv_par09  // Periodo do Ano de                               ³
//³ mv_par10  // Periodo do Ano ate                              ³
//³ mv_par11  // Area de                                         ³
//³ mv_par12  // Area ate                                        ³
//³ mv_par13  // Unidade de                                      ³
//³ mv_par14  // Unidade ate                                     ³
//³ mv_par15  // Turno de                                        ³
//³ mv_par16  // Turno ate                                       ³
//³ mv_par17  // Periodo Letivo de                               ³
//³ mv_par18  // Periodo Letivo ate                              ³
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
Processa( { || AcaTrb210() } )

// Chamada da rotina de impressao do relat¢rio...
RptStatus( { |lEnd| ProcRel210(@lEnd,wnrel,cString) }, Titulo)

DbSelectArea("JBE")
RetIndex("JBE")
DbSelectArea("JAR")
RetIndex("JAR")
DbSelectArea("JA2")
RetIndex("JA2")
DbSelectArea("JAF")
RetIndex("JAF")

Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB210³ Autor ³ Priscila Arruda Prado ³ Data ³ 11/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ Especifico Academico              				          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ACATRB210()

Local cQuery := ""
Local cOrder := ""

If aReturn[8] == 1
		cOrder := "JBE.JBE_CODCUR,JBE.JBE_PERLET,JBE.JBE_HABILI,JBE.JBE_NUMRA"
Else
		cOrder := "JBE.JBE_CODCUR,JBE.JBE_PERLET,JBE.JBE_HABILI,JA2.JA2_NOME"
Endif
 	cQuery := "SELECT JBE.JBE_NUMRA RA , JBE.JBE_CODCUR CURSO , JBE.JBE_PERLET SERIE , JBE.JBE_HABILI HABILI,"
cQuery += " JA2.JA2_NOME NOME , JBE.JBE_ANOLET ANO , JAH.JAH_DESC DCURSO , JAR.JAR_PERIOD PERIOD, "
cQuery += " JAF.JAF_COD CURPAD, JAF.JAF_VERSAO VERSAO, JAF.JAF_DESC DCURPAD, JAH.JAH_UNIDAD UNIDADE "
cQuery += "From "+RetSQLName("JBE")+" JBE , "  + RetSQLName("JA2")+ " JA2 , " + RetSQLName("JAH")+ " JAH, "+ RetSQLName("JAR")+ " JAR, "
cQuery += +RetSQLName("JAF")+" JAF "

cQuery += " Where JBE.JBE_FILIAL  = '" + xFilial("JBE") +"'and"
cQuery += " JA2.JA2_FILIAL  = '" + xFilial("JA2") +"'and"
cQuery += " JAH.JAH_FILIAL  = '" + xFilial("JAH") +"'and"
cQuery += " JAR.JAR_FILIAL  = '" + xFilial("JAR") +"'and"
cQuery += " JAF.JAF_FILIAL  = '" + xFilial("JAF") +"'and"

cQuery += " JAF.JAF_COD Between '" + mv_par01+ "' and '" + mv_par02 +"'"
cQuery += " and JAR.JAR_CODCUR = JAH.JAH_CODIGO"
cQuery += " and JA2.JA2_NUMRA  Between '" + mv_par03+ "' and '" + mv_par04 + "'"
cQuery += " and JA2.JA2_NOME   Between '" + mv_par05+ "' and '" + mv_par06 + "'"
cQuery += " and JAR.JAR_ANOLET Between '" + mv_par07+ "' and '" + mv_par08 + "'"
cQuery += " and JAR.JAR_PERIOD Between '" + mv_par09+ "' and '" + mv_par10 + "'"
cQuery += " and JAR.JAR_PERLET Between '" + mv_par17+ "' and '" + mv_par18 + "'"
cQuery += " and JBE.JBE_ATIVO = '5' "
cQuery += " and JAF.JAF_AREA   Between '" + mv_par11+ "' and '" + mv_par12 +"' and "

cQuery += " JBE.JBE_CODCUR = JAH.JAH_CODIGO and "
cQuery += " JBE.JBE_NUMRA  = JA2.JA2_NUMRA  and "
cQuery += " JBE.JBE_CODCUR = JAR.JAR_CODCUR and "
cQuery += " JBE.JBE_ANOLET = JAR.JAR_ANOLET and "
cQuery += " JBE.JBE_PERLET = JAR.JAR_PERLET and "
cQuery += " JBE.JBE_HABILI = JAR.JAR_HABILI and "
cQuery += " JAH.JAH_CURSO  = JAF.JAF_COD    and "
cQuery += " JAH.JAH_VERSAO = JAF.JAF_VERSAO and "
cQuery += " JAH.JAH_UNIDAD Between '" + mv_par13+ "' and '" + mv_par14 +"' and "
cQuery += " JAH.JAH_TURNO Between '" + mv_par15+ "' and '" + mv_par16 +"'"

cQuery += " and JBE.D_E_L_E_T_ <> '*'"
cQuery += " and JA2.D_E_L_E_T_ <> '*'"
cQuery += " and JAH.D_E_L_E_T_ <> '*'"
cQuery += " and JAR.D_E_L_E_T_ <> '*'"
cQuery += " and JAF.D_E_L_E_T_ <> '*'"

cQuery += "	Order by "+ cOrder
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PROCREL210³ Autor ³ Priscila Arruda Prado ³ Data ³ 11/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ PADRAO                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PROCREL210(lEnd,wnrel,cString)
Local nTipo		:= 0
Local cCurso	:= ""
Local cHabilitacao := ""
Local nContS	:= 0     //Contador de registros
Local nContT	:= 0     //Contador do Total Geral
Local nX		:= 0     //Variavel auxiliar para exibir o contador de candidatos por sala
Local Cabec1	:= ""
Local Cabec2	:= ""
Local CbCont
Local lACALogo 	:= ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entrada para o Logo.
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

*****      XX XXXXXX X 99/99/99 99/99/99 XXXXXXXXXXXXXXXXXX 99999999999,99 99999999999,99 99999999999,99	    XXXXXXXXXXXXXXXXXXXXXXXXXX
*****	   0	   1		 2		   3		 4		   5		 6		   7		 8		   9		10	  11	12		  13		14	  15	16		  17		18	  19	20		  21		20
*****	   01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para controlar cursor de progressao     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")
dbGoTop()
SetRegua(RecCount())

While !Eof()
	IncRegua()
	
	If lEnd
		@Prow()+1,001 PSAY STR0016 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
  	If li > 60 .Or. (cCurso <> TRB->CURSO) .Or. cHabilitacao <> TRB->HABILI
		If nX == 1 .and. cCurso <> TRB->CURSO
			li++
			@ li,000 PSAY __PrtThinLine()
			li++
			@ li,000 PSAY STR0012  //"Total de Formandos: "
			@ li,025 PSAY nContS Picture "@E 9,999"
			li++
			@ li,000 PSAY __PrtThinLine()

			nContS  := 0
		Endif
		
		If lACALogo
			Cabec(Titulo,cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo(TRB->UNIDADE))
		Else
			Cabec(Titulo,cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18))
		Endif
		
		li := 07
		@ li,000 PSAY STR0019 + Alltrim(TRB->UNIDADE) + " - " + Alltrim(Posicione("JA3",1,xFilial("JA3")+TRB->UNIDADE, "JA3_DESLOC"))  // "Unidade: "
		li++
		@ li,000 PSAY STR0017 + Alltrim(TRB->CURPAD) + "/" + TRB->VERSAO + " - " + Alltrim(TRB->DCURPAD)  // "Curso Padrao/Versao: "
		li++
		@ li,000 PSAY STR0013 + Alltrim(TRB->CURSO) + " - " + Alltrim(TRB->DCURSO)	// "Curso Vigente: "
		If !Empty(TRB->HABILI)
			li++
			@ li,000 PSAY STR0020 + TRB->HABILI + " - " + Posicione("JDK",1,xFilial("JDK") + TRB->HABILI,"JDK_DESC")  // "Habilitação: "
		EndIf
		li+=2
		@ li,000 PSAY STR0011 //" Nº   RA                  NOME DO ALUNO          	                                          CURSO                                        ANO"
		li++
		@ li,000 PSAY __PrtThinLine()
		li++
		
		cCurso  := TRB->CURSO
      cHabilitacao := TRB->HABILI
		
	Endif
	
	nContS++
	nContT++
	
	@ li,000 PSAY StrZero(nContS,4)
	@ li,006 PSAY TRB->RA
	@ li,026 PSAY Left( TRB->NOME, 60 )
	@ li,091 PSAY TRB->ANO
	@ li,101 PSAY TRB->PERIOD
	li++
	nX := 1
	Dbskip()
Enddo

If li != 80
	li++
	@ li,000 PSAY __PrtThinLine()
	li++
	@ li,000 PSAY STR0012  //"Total de Formandos: "
	@ li,025 PSAY nContS Picture "@E 9,999"
	li++
	@ li,000 PSAY __PrtThinLine()
	li++
	@ li,000 PSAY STR0018  //"TOTAL GERAL: "
	@ li,023 PSAY nContT Picture "@E 999,999"
	li++
	@ li,000 PSAY __PrtThinLine()
	
	roda(CbCont,cbtxt,_cTamanho)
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
DbSelectarea("TRB")
DbCloseArea()
Return Nil