#INCLUDE "ACAR700.CH" 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ ACAR700  ³ Autor ³ Eduardo de Souza      ³ Data ³ 25/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Relatorio de Alunos com Acao Judicial                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAR700                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAR700()

Local cTitulo:= STR0001 // "ALUNO COM ACAO JUDICIAL"
Local cDesc1 := STR0002 // "Este programa ira imprimir uma lista contendo"
Local cDesc2 := STR0003 // "os usuarios com acao judicial"
Local cString:= "JA2"
Local wnrel  := "ACAR700"
Local Tamanho:= "P"
Local aOrd   := {STR0009,; // "Unidade + Area + Curso Vigente + Periodo Letivo + Turma + Ra do Aluno"
 					  STR0010}  // "Unidade + Area + Curso Vigente + Periodo Letivo + Turma + Nome do Aluno"

Private cPerg   := "ACR700"
Private aReturn := {STR0004,1,STR0005,1,2,1,"",1} // "Zebrado" ### "Administra‡ao"
Private nLastKey:= 0
Private cArqTmp := ""
Private INCLUI  := .F.	// Colocada para utilizar as funcoes


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³fazer ajustes no dicionario³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustaSX()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                               ³
//³ mv_par01	// RA De                                                ³
//³ mv_par02	// RA Ate                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

wnrel := AllTrim(SetPrint(cString,wnrel,cPerg,ctitulo,cDesc1,cDesc2," ",.F.,aOrd,,Tamanho))

If nLastKey = 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey = 27
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chamada da rotina de armazenamento de dados... ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Processa({ ||ACATRB700() })

RptStatus({|lEnd| ACAR700Imp(@lEnd,ctitulo,wnRel,tamanho)},ctitulo)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga/Encerra indices de trabalho ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("TRB") > 0
	TRB->(DbCloseArea())
EndIf
FErase(cArqTmp+GetDBExtension())
FErase(cArqTmp+OrdBagExt())

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ACAR700Imp³ Autor ³ Eduardo de Souza      ³ Data ³ 25/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Envia para funcao que faz a impressao do relatorio.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACAR700Imp(ExpL1,ExpC1,ExpC2,ExpC3)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAR700                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ACAR700Imp(lEnd,ctitulo,wnRel,tamanho)

Local cCabec1 := " "
Local cCabec2 := " "
Local cbtxt   := SPACE(10)
Local nTipo	  := GetMV("MV_COMP")
Local cbcont  := 0
Local cUnidade:= " "
Local cArea   := " "
Local cCurso  := " "
Local cSerie  := " "
Local cHabilitacao := " "
Local cTurma  := " "
Local cTurno  := " "
Local lAcaLogo := ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entrada para o Logo.

li   := 80
m_Pag:= 1

//         1         2         3         4         5         6         7         8
//12345678901234567890123456789012345678901234567890123456789012345678901234567890
//RA              ALUNO

dbSelectArea("TRB")
DBGoTop()
SetRegua(RecCount())

While TRB->(!Eof())
	IncRegua()      
	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0008 // "CANCELADO PELO OPERADOR"
		Exit
	EndIf
	If li > 55
		If lAcaLogo
			Cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo,,.T.,U_ACALogo(TRB->UNIDADE))
		Else
			Cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo,,.T.)
		EndIf
	EndIf
	
	If TRB->UNIDADE <> cUnidade .Or. TRB->AREA <> cArea .Or. TRB->CURSO <> cCurso .Or. ;
		TRB->SERIE <> cSerie .Or. TRB->HABILI <> cHabilitacao .Or. TRB->TURMA <> cTurma .Or. TRB->TURNO <> cTurno
		If li > 49
			If lAcaLogo
				Cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo,,.T.,U_ACALogo(TRB->UNIDADE))
			Else
				Cabec(cTitulo,cCabec1,cCabec2,wnrel,Tamanho,nTipo,,.T.)
			EndIf
		EndIf
		@ li,000 PSAY STR0011 + TRB->UNIDADE + " - " + TRB->DESCUNI // "Unidade       : "
		li++
		@ li,000 PSAY STR0012 + TRB->AREA + " - " + TRB->DESCAREA // "Area          : "
		li++
		@ li,000 PSAY OemToAnsi(STR0017) + TRB->CURPAD + "/" + TRB->VERSAO + " - " + TRB->DCURPAD // "Curso Padrao/Versao : "
		li++
		@ li,000 PSAY STR0013 + TRB->CURSO + " - " + TRB->DESCURSO // "Curso Vigente : "
		li++			
		@ li,000 PSAY STR0014 + TRB->SERIE // "Periodo Letivo: "
		@ li,026 PSAY STR0015 + TRB->TURMA // "Turma: "
		@ li,037 PSAY STR0016 + TRB->TURNO + " - " + Alltrim(Tabela("F5",TRB->TURNO,.F.)) // "Turno: "

		If !Empty(TRB->HABILI)
			li++
			@ li,000 PSAY STR0018 + TRB->HABILI + " - " + Posicione("JDK",1,xFilial("JDK") + TRB->HABILI,"JDK_DESC")  // "Habilitação: "
		EndIf

		li++
		@ li,000 PSAY __PrtThinLine()
		li++
		@ li,000 PSAY STR0007 // "RA              ALUNO"
		li++
		@ li,000 PSAY __PrtThinLine()
		li++
	EndIf

	cUnidade:= TRB->UNIDADE
	cArea   := TRB->AREA
	cCurso  := TRB->CURSO
	cSerie  := TRB->SERIE
	cHabilitacao := TRB->HABILI
	cTurma  := TRB->TURMA
	cTurno  := TRB->TURNO

   @ li,000 PSay TRB->MATRIC
   @ li,016 PSay TRB->NOME
   li++
	TRB->(DbSkip())
	If TRB->UNIDADE <> cUnidade .Or. TRB->AREA <> cArea .Or. TRB->CURSO <> cCurso .Or. ;
		TRB->SERIE <> cSerie .Or. TRB->HABILI <> cHabilitacao .Or. TRB->TURMA <> cTurma .Or. TRB->TURNO <> cTurno
		@ li,000 PSAY __PrtFatLine()
		li+=2
	EndIf
EndDo

If li != 80
	Roda(cbcont,cbtxt,tamanho)
EndIf

Set Device To Screen

If aReturn[5] = 1
	Set Printer TO 
	DbCommitAll()
	Ourspool(wnrel)
Endif
MS_FLUSH()

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACATRB700 ³ Autor ³ Eduardo de Souza      ³ Data ³ 25/07/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³ ACATRB700()                       				              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³	ACAR700                                            		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ACATRB700()

Local cQuery := ""
Local cKey   := ""

cQuery := "SELECT " 
cQuery += " JAH.JAH_UNIDAD UNIDADE , JA3.JA3_DESLOC DESCUNI, JAF.JAF_AREA  AREA    , "
cQuery += " JAG.JAG_DESC   DESCAREA, JAH.JAH_CODIGO CURSO  , JAH.JAH_DESC  DESCURSO, "
cQuery += " JBE.JBE_PERLET SERIE   , JBE.JBE_TURMA  TURMA  , JAH.JAH_TURNO TURNO   , "
cQuery += " JBE.JBE_NUMRA  MATRIC  , JA2.JA2_NOME   NOME   , JAF.JAF_COD   CURPAD  , "
cQuery += " JAF.JAF_VERSAO VERSAO  , JAF.JAF_DESC   DCURPAD, JBE.JBE_HABILI HABILI "

cQuery += "From  "+ RetSQLName("JAH")+ " JAH, " +  RetSQLName("JA3")+ " JA3, " 
cQuery += RetSQLName("JBE")+ " JBE, " + RetSQLName("JA2")+ " JA2, "
cQuery += RetSQLName("JAF")+ " JAF left join " + RetSQLName("JAG")+ " JAG "
cQuery += " on JAF.JAF_AREA  = JAG.JAG_CODIGO and JAG.JAG_FILIAL  = '" + xFilial("JAG") +"' and JAG.D_E_L_E_T_ <> '*'" 

cQuery += " Where JAH.JAH_FILIAL  = '" + xFilial("JAH") +"' and " 
cQuery += " JA3.JA3_FILIAL  = '" + xFilial("JA3") +"' and " 
cQuery += " JAF.JAF_FILIAL  = '" + xFilial("JAF") +"' and "	 
cQuery += " JBE.JBE_FILIAL  = '" + xFilial("JBE") +"' and "		
cQuery += " JA2.JA2_FILIAL  = '" + xFilial("JA2") +"' and "						

cQuery += "JAH.JAH_UNIDAD Between '" + mv_par01 + "' and '" + mv_par02 + " ' and "
cQuery += "JAF.JAF_COD    Between '" + mv_par05 + "' and '" + mv_par06 + " ' and "
cQuery += "JAH.JAH_CURSO = JAF.JAF_COD and "
cQuery += "JAH.JAH_VERSAO = JAF.JAF_VERSAO and "
cQuery += "JAH.JAH_TURNO  Between '" + mv_par09 + "' and '" + mv_par10 + " ' and "
cQuery += "JAF.JAF_AREA   Between '" + mv_par03 + "' and '" + mv_par04 + " ' and "
cQuery += "JBE.JBE_PERLET Between '" + mv_par07 + "' and '" + mv_par08 + " ' and "
cQuery += "JBE.JBE_ANOLET Between '" + mv_par15 + "' and '" + mv_par16 + " ' and "
cQuery += "JBE.JBE_PERIOD Between '" + mv_par17 + "' and '" + mv_par18 + " ' and "
cQuery += "JBE.JBE_TURMA  Between '" + mv_par11 + "' and '" + mv_par12 + " ' and "
cQuery += "JBE.JBE_NUMRA  Between '" + mv_par13 + "' and '" + mv_par14 + " ' and "
cQuery += "JA2.JA2_ACAOJU = '1' and "    
cQuery += "JBE.JBE_ATIVO = '1'"

cQuery += " and JAH.JAH_UNIDAD = JA3.JA3_CODLOC " 
cQuery += " and JAH.JAH_CODIGO = JBE.JBE_CODCUR "	
cQuery += " and JBE.JBE_NUMRA  = JA2.JA2_NUMRA  "	

cQuery += " and JAH.D_E_L_E_T_ <> '*'"
cQuery += " and JA3.D_E_L_E_T_ <> '*'"
cQuery += " and JAF.D_E_L_E_T_ <> '*'"
cQuery += " and JBE.D_E_L_E_T_ <> '*'"
cQuery += " and JA2.D_E_L_E_T_ <> '*'"

If aReturn[8] == 1
	cKey:= "JAH.JAH_UNIDAD,JAF.JAF_AREA,JAH.JAH_CODIGO,JBE.JBE_PERLET,JBE.JBE_HABILI,JBE.JBE_TURMA,JBE.JBE_NUMRA"
Else
	cKey:= "JAH.JAH_UNIDAD,JAF.JAF_AREA,JAH.JAH_CODIGO,JBE.JBE_PERLET,JBE.JBE_HABILI,JBE.JBE_TURMA,JA2.JA2_NOME"
EndIf

cQuery += " Group by "
cQuery += " JAH.JAH_UNIDAD , JA3.JA3_DESLOC, JAF.JAF_AREA , "
cQuery += " JAG.JAG_DESC   , JAH.JAH_CODIGO, JAH.JAH_DESC , "
cQuery += " JBE.JBE_PERLET , JBE.JBE_TURMA , JAH.JAH_TURNO, "
cQuery += " JBE.JBE_NUMRA  , JA2.JA2_NOME  , JAF.JAF_COD  , "
cQuery += " JAF.JAF_VERSAO , JAF.JAF_DESC  , JBE.JBE_HABILI"

cQuery += "	Order by "+ cKey
cQuery := ChangeQuery(cQuery)             
        
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX  ºAutor  ³Wilker Valladares   º Data ³ 11/Nov/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta SX3                                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³RELATORIO DE ALUNOS COM ACAO JUDIC                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function AjustaSX() 
Local nTam:= 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza a pesquisa F3 com o curso padrao                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX1->( dbSetOrder(1) )
nTam:=Len(SX1->X1_GRUPO)
if SX1->( dbSeek( Padr("ACR700",nTam)+"05" ) ) .and. SX1->X1_F3 <> 'J03'
	RecLock("SX1", .F.)
	SX1->X1_F3 := 'J03'
	SX1->( msUnlock() )
endif

if SX1->( dbSeek( Padr("ACR700",nTam)+"06" ) ) .and. SX1->X1_F3 <> 'J03'
	RecLock("SX1", .F.)
	SX1->X1_F3 := 'J03'
	SX1->( msUnlock() )
endif

Return
