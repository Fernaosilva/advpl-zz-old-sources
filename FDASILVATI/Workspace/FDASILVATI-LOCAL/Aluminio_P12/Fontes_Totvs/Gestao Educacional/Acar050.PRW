#INCLUDE "ACAR050.CH" 
#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR050  ³ Autor ³ Priscila Arruda Prado ³ Data ³ 12/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite a lista para assinaturas de candidatos por sala,     ³±±
±±³          ³ conforme parametros informados.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACAR050()              					                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 							          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAR050()

Local cString:= "JA1"
Local aOrd	 := {STR0001,STR0002} // "Codigo de Inscricao" ### "Nome do Candidato"
Local titulo := STR0003 // "LISTA DE ASSINATURAS DE CANDIDATOS"
Local cDesc1 := STR0004 // "Emite a listagem para assinaturas de candidatos por sala,"
Local cDesc2 := STR0005 // "conforme os parametros informados"
Local Tamanho:= "G"

Private cArqTmp := ""
Private aReturn := { STR0006, 1,STR0007, 2, 2, 1, "",1 } // "Zebrado" ### "Administracao"
Private cPerg   := "ACAR05"
Private wnrel   := "ACAR050"
Private nomeprog:= "ACAR050"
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
//³ mv_par01	 // Local De                                      ³
//³ mv_par02	 // Local Ate                                     ³
//³ mv_par03	 // Predio De                                     ³
//³ mv_par04	 // Predio Ate                                    ³
//³ mv_par05	 // Sala De                                       ³
//³ mv_par06	 // Sala Ate                                      ³
//³ mv_par07	 // Processo Seletivo                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

dbSelectArea( "JA1" )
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
Processa({||ACATRB5() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd|PROCREL5(@lEnd,titulo,wnRel,tamanho)})

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACATRB5  ³ Autor ³ Priscila Arruda Prado ³ Data ³ 12/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Academico                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ACATRB5()

Local cQuery := ""
Local cOrder := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho			       					        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[8]== 1
	cOrder := "JA1.JA1_LOCAL,JA4.JA4_CODPRE,JA5.JA5_CODSAL,JA1.JA1_CODINS"
Else
	cOrder := "JA1.JA1_LOCAL,JA4.JA4_CODPRE,JA5.JA5_CODSAL,JA1.JA1_NOME"
Endif

cQuery := "SELECT DISTINCT "
cQuery += "JA1.*, JA4.JA4_CODPRE, JA4.JA4_DESPRE, JA3.JA3_DESLOC, JA5.JA5_CODSAL, JA5.JA5_DESCSA "

cQuery += "From  "+RetSQLName("JA1")+ " JA1, " + RetSQLName("JAV") + " JAV, " + RetSQLName("JA3") + " JA3, " 
cQuery += RetSQLName("JA4")+ " JA4, " + RetSQLName("JA5")+ " JA5 "
cQuery += " Where JA1.JA1_FILIAL = '" + xFilial("JA1") +"'"
cQuery += " and JAV.JAV_FILIAL = '" + xFilial("JAV") +"'"
cQuery += " and JA3.JA3_FILIAL = '" + xFilial("JA3") +"'"      
cQuery += " and JA4.JA4_FILIAL = '" + xFilial("JA4") +"'"
cQuery += " and JA5.JA5_FILIAL = '" + xFilial("JA5") +"'"
cQuery += " and JA3.JA3_CODLOC Between '" + mv_par01+ "' and '" + mv_par02 + "'"
cQuery += " and JA4.JA4_CODPRE Between '" + mv_par03+ "' and '" + mv_par04 + "'"
cQuery += " and JA5.JA5_CODSAL Between '" + mv_par05+ "' and '" + mv_par06 + "'"
cQuery += " and JA1.JA1_PROSEL = '" + mv_par07+ "'"
cQuery += " and JAV.JAV_CODCAN = JA1.JA1_CODINS"
cQuery += " and JAV.JAV_CODPRO = JA1.JA1_PROSEL"
cQuery += " and JA3.JA3_CODLOC = JAV.JAV_CODLOC"
cQuery += " and JA3.JA3_CODLOC = JA4.JA4_CODLOC"
cQuery += " and JA3.JA3_CODLOC = JA5.JA5_CODLOC"
cQuery += " and JAV.JAV_CODPRE = JA4.JA4_CODPRE"
cQuery += " and JAV.JAV_CODPRE = JA5.JA5_CODPRE"
cQuery += " and JAV.JAV_CODSAL = JA5.JA5_CODSAL"
cQuery += " and JA1.JA1_STATUS IN ('03','04')"
cQuery += " and JA1.D_E_L_E_T_ <> '*'"       
cQuery += " and JAV.D_E_L_E_T_ <> '*'"
cQuery += " and JA3.D_E_L_E_T_ <> '*'"
cQuery += " and JA4.D_E_L_E_T_ <> '*'"
cQuery += " and JA5.D_E_L_E_T_ <> '*' Order by "+ cOrder

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PROCREL5 ³ Autor ³ Priscila Arruda Prado ³ Data ³ 08/11/01 ³±±   
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PROCREL5()    										      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	    ³ ACAR050   											  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function PROCREL5(lEnd,titulo,wnRel,tamanho)
Local cLocal := ""
Local cPredio:= ""
Local cSala  := ""
Local nCont  := 0     //Contador de registros
Local li := 80
Local lImpCabec := .F.

DbSelectArea("TRB")
DbGoTop()
SetRegua(RecCount())

cLocal  := TRB->JA1_LOCAL
cPredio := TRB->JA4_CODPRE
cSala   := TRB->JA5_CODSAL

While !Eof()
	IncRegua()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Considera filtro do usuario                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (!Empty(aReturn[7])) .And. (!&(aReturn[7]))
		dbSkip()
		If cLocal <> TRB->JA1_LOCAL .Or. cPredio <> TRB->JA4_CODPRE .Or. cSala <> TRB->JA5_CODSAL
			cLocal  := TRB->JA1_LOCAL
			cPredio := TRB->JA4_CODPRE
			cSala   := TRB->JA5_CODSAL
			lImpCabec := .T.
		EndIf
		Loop
	Endif
	
	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0023 // "CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	If (cLocal <> TRB->JA1_LOCAL .Or. cPredio <> TRB->JA4_CODPRE .Or. cSala <> TRB->JA5_CODSAL .Or. lImpCabec) .Or. li > 60 
		If (cLocal <> TRB->JA1_LOCAL .Or. cPredio <> TRB->JA4_CODPRE .Or. cSala <> TRB->JA5_CODSAL .Or. lImpCabec)
			li++
			@ li,000 PSAY __PrtThinLine()
			li+=2
			@ li,000 PSAY STR0017 + Replicate("_",15) // "AUSENTES "
			@ li,035 PSAY STR0018 + Replicate("_",15) // "PRESENTES "
			@ li,069 PSAY STR0019 + Replicate("_",15) // "TOTAL "
			li+=2
			@ li,000 PSAY STR0020 // "ASSINATURAS"
			@ li,015 PSAY Replicate("_",30)
			@ li,051 PSAY Replicate("_",30)
			@ li,096 PSAY Replicate("_",30)
			li++
			@ li,017 PSAY STR0021 // "           FISCAL                      DIRETOR DRA                                         REITOR"
			li+=2
			@ li,000 PSAY __PrtThinLine()
			nCont := 0
		Endif
		
		If lImpCabec
			lImpCabec := .F.
		EndIf
		
		cLocal  := TRB->JA1_LOCAL
		cPredio := TRB->JA4_CODPRE
		cSala   := TRB->JA5_CODSAL

		Cabec(titulo,"","",nomeprog,Tamanho,IIF(aReturn[4]==1,15,18))
		li := 06
		
		@ li,000 PSAY STR0014 + TRB->JA1_LOCAL + " - " + TRB->JA3_DESLOC // "Local:  "
		li++
		@ li,000 PSAY STR0015 + TRB->JA4_CODPRE + " - " + TRB->JA4_DESPRE // "Predio: "
		li++
		@ li,000 PSAY STR0016 + TRB->JA5_CODSAL   + " - " + TRB->JA5_DESCSA // "Sala:   "
		li+=2
		@ li,000 PSAY STR0013 // "No   NOME                                              INSCRICAO         R.G.                    REDACAO                  ASSINATURA"
		li++
		@ li,000 PSAY __PrtThinLine()
		li++
	Endif
	nCont++
	@ li,000 PSAY Substr(StrZero(nCont,3,0),1,6) Picture "999"
	@ li,005 PSAY Alltrim(TRB->JA1_NOME)
	@ li,055 PSAY TRB->JA1_CODINS
	@ li,073 PSAY TRB->JA1_RG
	@ li,089 PSAY STR0022  //"(    ) Sim       (    ) Nao"
	@ li,115 PSAY Replicate("_",25)
	li+=2
	TRB->(DbSkip())
Enddo

If nCont > 0
	li++
	@ li,000 PSAY __PrtThinLine()
	li+=2
	@ li,000 PSAY STR0017 + Replicate("_",15) // "AUSENTES "
	@ li,035 PSAY STR0018 + Replicate("_",15) // "PRESENTES "
	@ li,069 PSAY STR0019 + Replicate("_",15) // "TOTAL "
	li+=3
	@ li,000 PSAY STR0020 // "ASSINATURAS"
	@ li,015 PSAY Replicate("_",30)
	@ li,051 PSAY Replicate("_",30)
	@ li,096 PSAY Replicate("_",30)
	li+=2
	@ li,017 PSAY STR0021 // "           FISCAL                      DIRETOR DRA                                         REITOR"
	li+=2
	@ li,000 PSAY __PrtThinLine()

	roda(0,"",Tamanho)
EnDif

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
