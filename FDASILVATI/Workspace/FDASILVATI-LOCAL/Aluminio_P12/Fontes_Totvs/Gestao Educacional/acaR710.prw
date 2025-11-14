#INCLUDE "acaR710.ch" 
#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR710  ³ Autor ³ Priscila Arruda Prado ³ Data ³ 19/08/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite a etiqueta de endereçamento de alunos,               ³±±
±±³          ³ conforme parametros informados.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico Academico              					           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Priscila Prado³20/11/02³------³ Revisao 										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function ACAR710()

Local cString:= "JA2"
Local aOrd	 := {}
Local titulo := STR0001 //"ETIQUETAS DE ENDEREÇAMENTO DE ALUNOS"
Local cDesc1 := STR0002 //"Emite as etiquetas de endereço dos alunos, "
Local cDesc2 := STR0003 //"conforme os parâmetros informados"
Local Tamanho:= "P"

Private cArqTmp := ""
Private aReturn := { STR0004, 1,STR0005, 2, 2, 1, "",1 }  //"Zebrado"###"Administracao"
Private cPerg   := "ACR710"
Private wnrel   := "ACAR710"
Private nomeprog:= "ACAR710"
Private nLastKey:= 0
m_pag:= 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 // RA De                                         ³
//³ mv_par02	 // RA Ate                                        ³
//³ mv_par03	 // Curso Padrao De                               ³
//³ mv_par04	 // Curso Padrao Ate                              ³
//³ mv_par05	 // Periodo Letivo De                             ³
//³ mv_par06	 // Perioo Letivo Ate                             ³
//³ mv_par07	 // Turma De                                      ³
//³ mv_par08	 // Turma Ate                                     ³
//³ mv_par09	 // Ano                                           ³
//³ mv_par10	 // Periodo do Ano                                ³
//³ mv_par11	 // Mes de Nascimento                             ³
//³ mv_par12	 // Unidade De                                    ³
//³ mv_par13	 // Unidade Ate                                   ³
//³ mv_par14	 // Area De                                       ³
//³ mv_par15	 // Area Ate                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2," ",.F.,aOrd,,Tamanho)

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
Processa({||ACATRB710() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd|PROCREL710(@lEnd,titulo,wnRel,tamanho)})

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACATRB710³ Autor ³ Priscila Arruda Prado ³ Data ³ 19/08/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Academico                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ACATRB710()

Local cQuery := ""
Local cOrder := ""

cOrder := "JA2.JA2_NOME"
	
if "ORACLE" $ TCGetDB()
	
	cQuery := "SELECT "
	cQuery += "JA2.JA2_NOME   NOME   , JA2.JA2_END      ENDERECO, "
	cQuery += "JA2.JA2_NUMEND NUMERO , JA2.JA2_COMPLE   COMPLEM , "
	cQuery += "JA2.JA2_BAIRRO BAIRRO , JA2.JA2_CIDADE   CIDADE  , "
	cQuery += "JA2.JA2_EST    ESTADO , JA2.JA2_CEP      CEP       "
	
	cQuery += "From  "+RetSQLName("JA2")+" JA2, " + RetSQLName("JAF") + " JAF, "
	cQuery += +RetSQLName("JAH")+" JAH, " + RetSQLName("JBE") + " JBE "
	
	cQuery += " Where JA2.JA2_FILIAL  = '" + xFilial("JA2") +"'and "
	cQuery += "       JAF.JAF_FILIAL  = '" + xFilial("JAF") +"'and "
	cQuery += "       JAH.JAH_FILIAL  = '" + xFilial("JAH") +"'and "
	cQuery += "       JBE.JBE_FILIAL  = '" + xFilial("JBE") +"'and "
	
	cQuery += " JA2.JA2_NUMRA  Between '" + mv_par01+ "' and '" + mv_par02 + "' and "
	if mv_par11 > 0
		cQuery += " SUBSTR(JA2.JA2_DTNASC,5,2)"+ "   = '" + STRZERO(mv_par11,2)+ "' and "
	EndIf
	cQuery += " JBE.JBE_NUMRA  Between '" + mv_par01+ "' and '" + mv_par02 + "' and "
	cQuery += " JBE.JBE_PERLET Between '" + mv_par05+ "' and '" + mv_par06 + "' and "
	cQuery += " JBE.JBE_TURMA  Between '" + mv_par07+ "' and '" + mv_par08 + "' and "
	cQuery += " JBE.JBE_ANOLET  = '" + mv_par09+ "' and "
	cQuery += " JBE.JBE_PERIOD  = '" + mv_par10+ "' and "
	cQuery += " JAH.JAH_CODIGO Between '" + mv_par03+ "' and '" + mv_par04 + "' and "
	cQuery += " JBE.JBE_CODCUR Between '" + mv_par03+ "' and '" + mv_par04 + "' and "
	cQuery += " JAH.JAH_UNIDAD Between '" + mv_par12+ "' and '" + mv_par13 + "' and "
	cQuery += " JAF.JAF_AREA   Between '" + mv_par14+ "' and '" + mv_par15 + "' "
	
	cQuery += " and JA2.JA2_NUMRA  = JBE.JBE_NUMRA "
	cQuery += " and JBE.JBE_CODCUR = JAH.JAH_CODIGO "
	cQuery += " and JAH.JAH_CURSO  = JAF.JAF_COD "
	cQuery += " and JAH.JAH_VERSAO = JAF.JAF_VERSAO"
	
	cQuery += " and JA2.D_E_L_E_T_ <> '*' "
	cQuery += " and JAF.D_E_L_E_T_ <> '*' "
	cQuery += " and JAH.D_E_L_E_T_ <> '*' "
	cQuery += " and JBE.D_E_L_E_T_ <> '*' Order by "+ cOrder
	cQuery := ChangeQuery(cQuery)
	
Else
	
	cQuery := "SELECT "
	cQuery += "JA2.JA2_NOME   NOME   , JA2.JA2_END      ENDERECO, "
	cQuery += "JA2.JA2_NUMEND NUMERO , JA2.JA2_COMPLE   COMPLEM , "
	cQuery += "JA2.JA2_BAIRRO BAIRRO , JA2.JA2_CIDADE   CIDADE  , "
	cQuery += "JA2.JA2_EST    ESTADO , JA2.JA2_CEP      CEP       "
	
	cQuery += "From  "+RetSQLName("JA2")+" JA2, " + RetSQLName("JAF") + " JAF, "
	cQuery += +RetSQLName("JAH")+" JAH, " + RetSQLName("JBE") + " JBE "
	
	cQuery += " Where JA2.JA2_FILIAL  = '" + xFilial("JA2") +"'and "
	cQuery += "       JAF.JAF_FILIAL  = '" + xFilial("JAF") +"'and "
	cQuery += "       JAH.JAH_FILIAL  = '" + xFilial("JAH") +"'and "
	cQuery += "       JBE.JBE_FILIAL  = '" + xFilial("JBE") +"'and "
	
	cQuery += " JA2.JA2_NUMRA  Between '" + mv_par01+ "' and '" + mv_par02 + "' and "
	if mv_par11 > 0
		cQuery += " SUBSTRING(JA2.JA2_DTNASC,5,2)"+ "   = '" + STRZERO(mv_par11,2)+ "' and "
	EndIf
	cQuery += " JBE.JBE_NUMRA  Between '" + mv_par01+ "' and '" + mv_par02 + "' and "
	cQuery += " JBE.JBE_PERLET Between '" + mv_par05+ "' and '" + mv_par06 + "' and "
	cQuery += " JBE.JBE_TURMA  Between '" + mv_par07+ "' and '" + mv_par08 + "' and "
	cQuery += " JBE.JBE_ANOLET  = '" + mv_par09+ "' and "
	cQuery += " JBE.JBE_PERIOD  = '" + mv_par10+ "' and "
	cQuery += " JAH.JAH_CODIGO Between '" + mv_par03+ "' and '" + mv_par04 + "' and "
	cQuery += " JBE.JBE_CODCUR Between '" + mv_par03+ "' and '" + mv_par04 + "' and "
	cQuery += " JAH.JAH_UNIDAD Between '" + mv_par12+ "' and '" + mv_par13 + "' and "
	cQuery += " JAF.JAF_AREA   Between '" + mv_par14+ "' and '" + mv_par15 + "' "
	
	cQuery += " and JA2.JA2_NUMRA  = JBE.JBE_NUMRA "
	cQuery += " and JBE.JBE_CODCUR = JAH.JAH_CODIGO "
	cQuery += " and JAH.JAH_CURSO  = JAF.JAF_COD "
	cQuery += " and JAH.JAH_VERSAO = JAF.JAF_VERSAO"
	
	cQuery += " and JA2.D_E_L_E_T_ <> '*' "
	cQuery += " and JAF.D_E_L_E_T_ <> '*' "
	cQuery += " and JAH.D_E_L_E_T_ <> '*' "
	cQuery += " and JBE.D_E_L_E_T_ <> '*' Order by "+ cOrder
	cQuery := ChangeQuery(cQuery)
	
Endif

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PROCREL710³ Autor ³ Priscila Arruda Prado ³ Data ³ 19/08/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PROCREL710() 										                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	    ³ ACAR710   											                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function PROCREL710(lEnd,titulo,wnRel,tamanho)

Local nEtiquetas := 0   //Contador de etiquetas
Local aTrab      := {}  // Array para armazenar as etiquetas
Local aColuna    := { 000, 044 }
Local nLen       := 42
Local li 		 := 2.6

SetPrc(0,0)

DbSelectArea("TRB")
DbGoTop()
SetRegua(RecCount())
While !Eof()
	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0011 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	While TRB->(!Eof()) .And. Len(aTrab) < 2
		IncRegua()
		AADD(aTrab,{TRB->NOME,TRB->ENDERECO,TRB->NUMERO,TRB->COMPLEM,TRB->BAIRRO,TRB->CIDADE,TRB->ESTADO,TRB->CEP})
		TRB->(Dbskip())
	EndDo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Salta a pagina.              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nEtiquetas == 10
		nEtiquetas:= 0
		li += (2+(1/4))
		@ li, 000 PSAY " "
		li := 2.6
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao dos dados do aluno na Etiqueta.                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	@ li,aColuna[1] PSAY PADR(aTrab[1][1],nLen)
	@ li,aColuna[2] PSAY PADR(Iif(Len(aTrab) > 1, Alltrim(aTrab[2][1]), ""),nLen)
	li++
	@ li,aColuna[1] PSAY PADR(AllTrim(aTrab[1][2]) + ", " + aTrab[1][3],nLen)
	@ li,aColuna[2] PSAY PADR(Iif(Len(aTrab) > 1, Alltrim(aTrab[2][2])+ ", " +  aTrab[2][3] , ""),nLen)
	li++
	@ li,aColuna[1] PSAY PADR(aTrab[1][4],nLen)
	@ li,aColuna[2] PSAY PADR(Iif(Len(aTrab) > 1, Alltrim(aTrab[2][4]) , ""),nLen)
	li++
	@ li,aColuna[1] PSAY PADR(Alltrim(aTrab[1][5]) + " - " + Alltrim(aTrab[1][6])+ " - " + aTrab[1][7],nLen)
	@ li,aColuna[2] PSAY PADR(Iif(Len(aTrab) > 1, Alltrim(aTrab[2][5])+ " - " +  Alltrim(aTrab[2][6])+ " - " + aTrab[2][7]   , ""),nLen)
	li++
	@ li,aColuna[1] PSAY PADR(aTrab[1][8],nLen)
	@ li,aColuna[2] PSAY PADR(Iif(Len(aTrab) > 1, aTrab[2][8], ""),nLen)
	
	nEtiquetas++
	li += (2+(1/4))
	aTrab := {}
Enddo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5] == 1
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