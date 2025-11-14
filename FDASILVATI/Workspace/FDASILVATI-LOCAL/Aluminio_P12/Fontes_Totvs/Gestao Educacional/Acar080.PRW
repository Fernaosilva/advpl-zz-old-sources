#INCLUDE "ACAR080.CH"
#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR080	³ Autor ³ Priscila Arruda Prado ³ Data ³ 15/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite a listagem de inscritos no processo seletivo,        ³±±
±±³          ³ conforme parametros informados.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACAR080()                      							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ SIGAGAC                        							  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function ACAR080()

Local cString	:= "JA1"
Local titulo 	:= STR0001
Local Tamanho	:= "G"

Private cArqTmp 	:= ""
Private nLastKey	:= 0
Private wnrel	 	:= "ACAR080"
Private aReturn 	:= { STR0004, 1,STR0005, 2, 2, 1, "",1 }
Private cPerg   	:= "ACAR08"
Private nomeprog	:= "ACAR080"
Private m_pag		:= 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 // Processo Seletivo De                         ³
//³ mv_par02	 // Processo Seletivo Ate                        ³
//³ mv_par03	 // Curso De                                     ³
//³ mv_par04	 // Curso Ate                                    ³
//³ mv_par05	 // Local De                                     ³
//³ mv_par06	 // Local Ate                                    ³
//³ mv_par07	 // Apenas Deficientes                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@titulo,STR0002,STR0003,,.F.,,.T.,Tamanho)

If nLastKey == 27
	dbClearFilter()
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
	dbClearFilter()
	Return
EndIf

// Chamada da rotina de armazenamento de dados...
Processa({||ACATRB8() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd|PROCREL8(@lEnd,titulo,wnrel,tamanho)})

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB8  ³ Autor ³ Priscila Arruda Prado ³ Data ³ 15/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ACATRB8()                         				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAR080                           				          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ACATRB8()

Local cQuery := ""

cQuery := "SELECT "
cQuery += "JA1.JA1_CODINS CODINS, JA1.JA1_PROSEL PROCESSO, JA1.JA1_END    ENDER  , JA1.JA1_NOME   NOME   , "
cQuery += "JA1.JA1_BAIRRO BAIRRO , JA1.JA1_CIDADE CIDADE , JA1.JA1_NUMERO NUMER , "
cQuery += "JA1.JA1_ESTADO UF     , JA1.JA1_FRESID FONE  , "
cQuery += "JA1.JA1_CEP    CEP    , JAX.JAX_ITEM   OPCAO  , JAX.JAX_CODCUR CURSO , JA1.JA1_TIPDEF TIPDEF  "

cQuery += "From  "+RetSQLName("JA1")+" JA1, " + RetSQLName("JAX") + " JAX "
cQuery += " Where JA1.JA1_FILIAL  = '" + xFilial("JA1") +"'and"
cQuery += " JAX.JAX_FILIAL  = '" + xFilial("JAX") +"'and"
cQuery += " JAX.JAX_CODCUR Between '" + mv_par03+ "' and '" + mv_par04 + "'"
cQuery += " and JA1.JA1_LOCAL  Between '" + mv_par05+ "' and '" + mv_par06 + "'"
cQuery += " and JA1.JA1_PROSEL Between '" + mv_par01+ "' and '" + mv_par02 + "'"
cQuery += " and JA1.JA1_CODINS = JAX.JAX_CODCAN "
cQuery += " and JA1.JA1_STATUS IN ('03','04') "
If mv_par07 = 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso tenha a melhoria de Sub-Divisao (Tp. Candidato / Religiao / Deficiente)³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If JA1->( FieldPos( "JA1_TIPREL" )) > 0
		cQuery+= " and JA1_TIPDEF <> '4' "	
	Else
		cQuery+= " and JA1_TPCAND = '3' "
	Endif
EndIf
cQuery += " and JA1.D_E_L_E_T_ <> '*' "
cQuery += " and JAX.D_E_L_E_T_ <> '*' Order by PROCESSO,NOME,CODINS,OPCAO"

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ PROCREL8	³ Autor ³ Priscila Arruda Prado ³ Data ³ 15/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PROCREL8()     								              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	    ³ ACAR080											      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function PROCREL8(lEnd,titulo,wnrel,tamanho)

Local cOpc1, cOpc2, cOpc3
Local cCodIns	:= ""
Local cEnd		:= ""
Local nCntInsc	:= 0
Local cProcesso	:= ""
Local li 		:= 80
Local aSx3Box   := RetSx3Box( Posicione("SX3", 2, "JA1_TIPDEF", "X3CBox()" ),,, 1 )

DbSelectArea("TRB")
TRb->(DbGoTop())
SetRegua(RecCount())
While TRB->(!Eof())
	IncRegua()
	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0015 // "CANCELADO PELO OPERADOR"
		Exit
	EndIf
	cOpc1	:= Space(16)
	cOpc2	:= Space(16)
	cOpc3	:= Space(16)
	If li > 55 .or. cProcesso <> TRB->PROCESSO
		Cabec(titulo," "," ",nomeprog,Tamanho,If(aReturn[4]==1,15,18))
		li := 6
		@ li,000 PSAY STR0013+TRB->PROCESSO+" - "+Posicione("JA6",1,xFilial("JA6")+TRB->PROCESSO,"JA6_DESC") // "Processo Seletivo: "
		li+=2
//					              0         1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         8         9         0         1         2
//        		                  0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
		@ li,000 PSAY STR0012 // "CANDIDATO                                                          1a.OPC          2a.OPC          3a.OPC          ENDERECO                                   BAIRRO             CIDADE               UF CEP       FONE"
		li++
		@ li,000 PSAY __PrtThinLine()
		li++
		cProcesso := TRB->PROCESSO
	Endif
	cCodIns := PADR(TRB->CODINS + " - " + TRB->NOME,67)
	cEnd := PADR(Alltrim(TRB->ENDER) + ", " + AllTrim(TRB->NUMER),43)+;
	PADR(TRB->BAIRRO,25)+;
	PADR(TRB->CIDADE,22)+;
	PADR(TRB->UF,3)+;
	PADR(Transform(TRB->CEP,"@R 99999-999"),10)+;
	PADR(TRB->FONE,16)
	If mv_par07 = 1 .and. Ascan( aSx3Box, { |aBox| aBox[2] = TRB->TIPDEF } ) > 0
		cEnd += aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = TRB->TIPDEF } )][3]
	EndIf
	While cCodIns == PADR(TRB->CODINS + " - " + TRB->NOME,67)
		Do Case
			Case TRB->OPCAO == "01"
				cOpc1 := TRB->CURSO+Space(1)
			Case TRB->OPCAO == "02"
				cOpc2 := TRB->CURSO+Space(1)
			Case TRB->OPCAO == "03"
				cOpc3 := TRB->CURSO+Space(1)
		EndCase
		TRB->(DbSkip())
	Enddo
	@ li,000 PSAY cCodIns          
	cOpc1 := Iif (Empty(cOpc1), Space( TamSX3("JAH_CODIGO")[1] ),cOpc1 )
	cOpc2 := Iif (Empty(cOpc2), Space( TamSX3("JAH_CODIGO")[1] ),cOpc2 )
	cOpc3 := Iif (Empty(cOpc3), Space( TamSX3("JAH_CODIGO")[1] ),cOpc3 )
	@ li,065 PSAY cOpc1+cOpc2+cOpc3
	@ li,086 PSAY cEnd 
	li++
	nCntInsc++
EndDo

If nCntInsc > 0
	li++
	@ li,000 PSAY __PrtThinLine()
	li++
	@ li,000 PSAY STR0014+" "+AllTrim(Str(nCntInsc,6))
	roda(0,Space(10),Tamanho)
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
If Select("TRB") > 0
	TRB->(DbCloseArea())
EndIf

Return Nil
