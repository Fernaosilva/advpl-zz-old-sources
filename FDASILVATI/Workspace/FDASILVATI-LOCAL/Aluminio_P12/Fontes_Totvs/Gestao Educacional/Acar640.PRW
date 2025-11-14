#INCLUDE "Acar640.ch" 
#INCLUDE "FIVEWIN.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR640	³ Autor ³ Priscila Arruda Prado ³ Data ³ 02/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite a relacao de candidatos que estao sem gabarito.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 						              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function ACAR640()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqTmp   := ""
cString   := "JA1"
aOrd	    := {}
nLastKey  := 0
m_pag     := 1
wnrel	    := "ACAR640"
titulo	 := STR0001 //"Candidatos Sem Gabarito"
cDesc1	 := STR0002 //"Emite a listagem dos candidatos que estao sem gabarito, "
cDesc2	 := STR0003 //"conforme os parametros informados"
cDesc3    := ""
aReturn   := {STR0004, 1,STR0005, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
cPerg     := "ACR640"
cOrder    := ""
nomeprog  := "ACAR640"
cTamanho  := "M"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 // Processo Seletivo                            ³
//³ mv_par02	 // Fase		                                 ³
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

// Chamada da rotina de armazenamento de dados...
Processa({||ACATRB640() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd|PROCREL640(@lEnd,titulo,wnRel,cTamanho)})

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB640³ Autor ³ Priscila Arruda Prado ³ Data ³ 02/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	    ³ Especifico Academico              				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³								            ³ Data ³          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION ACATRB640()

Local cQuery     := ""

cOrder := "JA9.JA9_CODLOC,JA1.JA1_CODINS,JAV.JAV_CODPRE,JAV.JAV_CODSAL"

cQuery := "SELECT "
cQuery += " JA1.JA1_CODINS INSCRICAO , JA1.JA1_NOME   NOME   , "
cQuery += " JA9.JA9_CODLOC UNIDADE   , JAV.JAV_CODPRE PREDIO , "
cQuery += " JAV.JAV_CODSAL SALA      , JA1.JA1_PROSEL PROCES , JA9.JA9_FASE  FASE , "
cQuery += " JA6.JA6_DESC   DESPRO    , JA3.JA3_DESLOC DESUNI  "

cQuery += " From  "+RetSQLName("JA1")+" JA1, " + RetSQLName("JAV") + " JAV, " + RetSQLName("JA9")+ " JA9, " 
cQuery +=  RetSQLName("JA6")+ " JA6,  " + RetSQLName("JA3")+ " JA3 "

cQuery += " Where JA1.JA1_FILIAL  = '" + xFilial("JA1") +"' and "
cQuery += " JAV.JAV_FILIAL  = '" + xFilial("JAV") +"' and "
cQuery += " JA9.JA9_FILIAL  = '" + xFilial("JA9") +"' and "
cQuery += " JA6.JA6_FILIAL  = '" + xFilial("JA6") +"' and "
cQuery += " JA3.JA3_FILIAL  = '" + xFilial("JA3") +"' and "

cQuery += "     JA1.JA1_PROSEL   = '" + mv_par01+ "' "
cQuery += " and JA9.JA9_CODIGO   = '" + mv_par01+ "' "
cQuery += " and JA9.JA9_FASE     = '" + mv_par02+ "' "     	
cQuery += " and JA6.JA6_CODIGO   = '" + mv_par01+ "' "

cQuery += " and JA1.JA1_PROSEL = JA9.JA9_CODIGO "
cQuery += " and JA1.JA1_PROSEL = JA6.JA6_CODIGO "
cQuery += " and JA9.JA9_CODLOC = JA3.JA3_CODLOC "
cQuery += " and JA1.JA1_STATUS NOT IN ('05','06') "
cQuery += " and JA1.JA1_CODINS  NOT IN (SELECT DISTINCT JAP.JAP_CODCAN FROM " + RetSQLName("JAP")+ " JAP "
cQuery += " Where JAP.JAP_FILIAL  = '" + xFilial("JAP") +"' and JA1.JA1_CODINS = JAP.JAP_CODCAN and JAP.D_E_L_E_T_ <> '*'	) "
cQuery += " and JAV.JAV_CODCAN = JA1.JA1_CODINS "
cQuery += " and JAV.JAV_CODPRO = JA1.JA1_PROSEL "
                                                 
cQuery += " and JAV.D_E_L_E_T_ <> '*'"
cQuery += " and JA1.D_E_L_E_T_ <> '*'"
cQuery += " and JA9.D_E_L_E_T_ <> '*'"
cQuery += " and JA6.D_E_L_E_T_ <> '*'"
cQuery += " and JA3.D_E_L_E_T_ <> '*'"

cQuery += " GROUP BY "
cQuery += " JA1.JA1_CODINS , JA1.JA1_NOME   , "
cQuery += " JA9.JA9_CODLOC , JAV.JAV_CODPRE , "
cQuery += " JAV.JAV_CODSAL , JA1.JA1_PROSEL , JA9.JA9_FASE , "
cQuery += " JA6.JA6_DESC   , JA3.JA3_DESLOC   "

cQuery += "	Order by "+ cOrder

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PROCREL640³ Autor ³ Priscila Arruda Prado ³ Data ³ 03/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ PADRAO												      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION PROCREL640(lEnd,titulo,wnRel,cTamanho)
Local cUnidade   := ""
Local nCont      := 0 // Contador de aluno por Processo Seletivo
Local CbCont
Local lAcaLogo   := ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entrada para o Logo.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo  := IIF(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina								           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
li := 80
cabec1 := " "
cabec2 := " "
cabec3 := " "
cbTxt		:= Space(10)
cbCont	:= 00

*****      XX XXXXXX X 99/99/99 99/99/99 XXXXXXXXXXXXXXXXXX 99999999999,99 99999999999,99 99999999999,99	    XXXXXXXXXXXXXXXXXXXXXXXXXX
*****	   0	   1		 2		   3		 4		   5		 6		   7		 8		   9		10	  11	12		  13		14	  15	16		  17		18	  19	20		  21		20
*****	   01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para controlar cursor de progressao     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("TRB")
DbGoTop()
SetRegua(RecCount())

While !Eof()
	
	IncRegua()
	
	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0017 // "CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	If (cUnidade <> TRB->UNIDADE)
		li    := 80
		nCont := 0
	Endif
	
	If li > 60
		If lAcaLogo
			Cabec(titulo,cabec1,cabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo(TRB->UNIDADE))
		Else
			Cabec(titulo,cabec1,cabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
		EndIf
		
		li := 08
		@ li,050 PSAY STR0011 + Alltrim(SM0->M0_NOME) + TRB->DESUNI  //"CANDIDATOS SEM GABARITO "###" - "
		li+=3
		@ li,000 PSAY STR0013 + TRB->PROCES //"Processo Seletivo: "
		@ li,030 PSAY TRB->DESPRO
		@ li,080 PSAY STR0014 + TRB->FASE + "    " + Tabela("F6",TRB->FASE,.F.)  //"Fase: "
		li+=3
		@ li,000 PSAY __PrtThinLine()
		li++
		@ li,000 PSAY STR0015 //"Inscricao      Nome                                                           Predio         Sala"
		li++
		@ li,000 PSAY __PrtThinLine()
		li++
	Endif
	
	cUnidade := TRB->UNIDADE
	
	@ li,000 PSAY TRB->INSCRICAO
	@ li,015 PSAY AllTrim(TRB->NOME)
	@ li,078 PSAY TRB->PREDIO
	@ li,093 PSAY TRB->SALA
	
	li++
	nCont++
	DbSkip()
	
Enddo

li++
@ li,000 PSAY __PrtThinLine()
li++
@ li,078 PSAY STR0016 + Substr(StrZero(nCont,3,0),1,3) //"Total de Candidatos Sem Gabarito: "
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
If Select("TRB") > 0
	TRB->(DbCloseArea())
EndIf

Return Nil