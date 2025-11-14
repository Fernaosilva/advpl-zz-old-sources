#INCLUDE "ACAR030.CH"
#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR030	³ Autor ³ Priscila Arruda Prado ³ Data ³ 06/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite a listagem de candidatos inscritos por local, predio ³±±
±±³          ³ e sala, conforme parametros informados.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 						   			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAR030()

Local cString := "JA1"
Local titulo  := STR0001
Local cDesc1  := STR0002
Local cDesc2  := STR0003
Local Tamanho := "G"

Private cArqTmp := ""
Private nLastKey:= 0
Private wnrel	 := "ACAR030"
Private nomeprog:= "ACAR030"
Private aReturn := { STR0004, 1,STR0005, 2, 2, 1, "",1 }
Private cPerg   := "ACAR03"
m_pag:= 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 // Local de                                      ³
//³ mv_par02	 // Local ate                                     ³
//³ mv_par03	 // Predio de                                     ³
//³ mv_par04	 // Predio ate                                    ³
//³ mv_par05	 // Sala de                                       ³
//³ mv_par06	 // Sala ate                                      ³
//³ mv_par07	 // Processo Seletivo                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2," ",.F.,,,Tamanho)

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
Processa({||ACATRB3() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd|PROCREL3(@lEnd,titulo,wnRel,tamanho) })

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB2  ³ Autor ³ Priscila Arruda Prado ³ Data ³ 06/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACATRB2()                         				              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	    ³ Especifico Academico              				              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
STATIC FUNCTION ACATRB3()

Local cQuery :=""

cQuery := "SELECT DISTINCT "
cQuery += "JA1.JA1_CODINS  CODIGO , JA1.JA1_NOME    NOME, "
cQuery += "JA1.JA1_RG      RG     , JA4.JA4_CODPRE PREDIO, "
cQuery += "JA4.JA4_DESPRE DESPRE, JA5.JA5_CODSAL  SALA, "
cQuery += "JA5.JA5_DESCSA  DESCSA, JA3.JA3_CODLOC LOC, JA3.JA3_DESLOC DESLOC "

cQuery += "From  "+RetSQLName("JA1")+" JA1, " + RetSQLName("JAV") + " JAV, " + RetSQLName("JA3") + " JA3, "  
cQuery += RetSQLName("JA4")+ " JA4, " + RetSQLName("JA6")+ " JA6, "+ RetSQLName("JA5")+ " JA5 "

cQuery += " Where JA1.JA1_FILIAL  = '" + xFilial("JA1") +"'and"                                
cQuery += " JAV.JAV_FILIAL  = '" + xFilial("JAV") +"'and"
cQuery += " JA3.JA3_FILIAL  = '" + xFilial("JA3") +"'and"
cQuery += " JA4.JA4_FILIAL  = '" + xFilial("JA4") +"'and"
cQuery += " JA5.JA5_FILIAL  = '" + xFilial("JA5") +"'and"
cQuery += " JA6.JA6_FILIAL  = '" + xFilial("JA6") +"'and"

cQuery += " JA3.JA3_CODLOC Between '" + mv_par01+ "' and '" + mv_par02 +"'"
cQuery += " and JA4.JA4_CODPRE Between '" + mv_par03+ "' and '" + mv_par04 + "'"
cQuery += " and JA5.JA5_CODSAL Between '" + mv_par05+ "' and '" + mv_par06 + "'"
cQuery += " and JA6.JA6_CODIGO = '" + mv_par07+ "' "
cQuery += " and JA1.JA1_PROSEL = '" + mv_par07+ "' "

cQuery += " and JA6.JA6_CODIGO = JA1.JA1_PROSEL "
cQuery += " and JAV.JAV_CODPRO = JA1.JA1_PROSEL "
cQuery += " and JAV.JAV_CODCAN = JA1.JA1_CODINS "

cQuery += " and JA3.JA3_CODLOC = JAV.JAV_CODLOC "
cQuery += " and JA3.JA3_CODLOC = JA4.JA4_CODLOC "
cQuery += " and JA4.JA4_CODLOC = JA5.JA5_CODLOC "
cQuery += " and JAV.JAV_CODPRE = JA4.JA4_CODPRE "
cQuery += " and JAV.JAV_CODPRE = JA5.JA5_CODPRE "
cQuery += " and JAV.JAV_CODSAL = JA5.JA5_CODSAL "
cQuery += " and JAV.JAV_ANDAR  = JA5.JA5_ANDAR  "

cQuery += " and JA1.D_E_L_E_T_ <> '*'"
cQuery += " and JAV.D_E_L_E_T_ <> '*'"
cQuery += " and JA3.D_E_L_E_T_ <> '*'"
cQuery += " and JA4.D_E_L_E_T_ <> '*'"
cQuery += " and JA6.D_E_L_E_T_ <> '*'"
cQuery += " and JA5.D_E_L_E_T_ <> '*' Order by JA3.JA3_CODLOC,JA4.JA4_CODPRE,JA5.JA5_CODSAL,JA1.JA1_NOME"

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ PROCREL3	³ Autor ³ Priscila Arruda Prado ³ Data ³ 06/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PROCREL3()              						                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	    ³ PADRAO												                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
STATIC FUNCTION PROCREL3(lEnd,titulo,wnRel,tamanho)
Local cLocal := ""
Local cPredio:= ""
Local cSala  := ""
Local nCont  := 0     //Contador de registros
Local nContS := 0     //Contador de candidatos por sala
Local li	:= 80

DbSelectArea("TRB")
DbGoTop()
SetRegua(RecCount())

cLocal  := TRB->LOC
cPredio := TRB->PREDIO
cSala   := TRB->SALA

While !Eof()
	IncRegua()
	
	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0018 // "CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	If cLocal <> TRB->LOC .Or. cPredio <> TRB->PREDIO .Or. cSala <> TRB->SALA .or. li > 60
		If cLocal <> TRB->LOC .Or. cPredio <> TRB->PREDIO .Or. cSala <> TRB->SALA
			@ li,000 PSAY __PrtThinLine()
			li++
			@ li,000 PSAY STR0016 + cSala + ": " //"Total de Candidatos na Sala "
			@ li,038 PSAY nContS Picture "9999"
			li++
			@ li,000 PSAY __PrtThinLine()
			li:= 80
			nContS  := 0
		Endif
		
		If li > 55
			Cabec(titulo,"","",nomeprog,Tamanho,IIF(aReturn[4]==1,15,18))
			li := 05
		Endif
		li++
		@ li,000 PSAY STR0008 + TRB->LOC + " - " + TRB->DESLOC
		li++
		@ li,000 PSAY STR0009 + TRB->PREDIO + " - " + TRB->DESPRE
		li++
		@ li,000 PSAY STR0010 + TRB->SALA   + " - " + TRB->DESCSA
		li+=2
		@ li,000 PSAY STR0007 //"INSCRICAO            CANDIDATO          R.G."
		li++
		@ li,000 PSAY __PrtThinLine()
		li++
		
		cLocal  := TRB->LOC
		cPredio := TRB->PREDIO
		cSala   := TRB->SALA
	Endif
	
	nCont++
	nContS++
	@ li,000 PSAY TRB->CODIGO
	@ li,015 PSAY TRB->NOME
	@ li,080 PSAY TRB->RG
	li++
	
	dbSkip()
Enddo

If nCont > 0
	@ li,000 PSAY __PrtThinLine()
	li++
	@ li,000 PSAY STR0016 + cSala + ": " //"Total de Candidatos na Sala "
	@ li,038 PSAY nContS Picture "9999"
	li++
	@ li,000 PSAY __PrtThinLine()
	li++
	@ li,000 PSAY STR0017 //"Total Geral de Candidatos: "
	@ li,038 PSAY nCont Picture "9999"
	li++
	@ li,000 PSAY __PrtThinLine()

	roda(0,"",Tamanho)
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