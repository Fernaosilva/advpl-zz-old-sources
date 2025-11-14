#INCLUDE "ACAR570.CH" 
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR570	³ Autor ³ Priscila Arruda Prado ³ Data ³ 22/05/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite relatorio de faltas do professor.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcelo Piment³01/10/02³------³ Revisao 								  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAR570()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio		        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cString		:= "JBW"
Local titulo		:= STR0001 //"Relatorio de Faltas do Professor"
Local wnrel			:= "ACAR570"
Local cDesc1		:= STR0002 //"Emite a listagem das faltas do professor por dia"
Local cDesc2		:= ""
Local cDesc3		:= ""
Private nLastKey		:= 0
Private aReturn	:= {STR0003, 1,STR0004, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private cPerg		:= "ACR570"
Private nomeprog	:= "ACAR570"			
Private _cTamanho	:= "M"
Private _cArqTmp	:= ""


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01	 // Area De                                       ³
//³ mv_par02	 // Area Ate                                      ³
//³ mv_par03	 // Professor De                                  ³
//³ mv_par04	 // Professor Ate                                 ³
//³ mv_par05	 // Data De                                       ³
//³ mv_par06	 // Data Ate                                      ³
//³ mv_par07	 // Unidade De                                    ³          
//³ mv_par08	 // Unidade Ate                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,,.T.,_cTamanho)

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
Processa({||ACATRB570() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd| PROCREL570(@lEnd,wnrel,cString,titulo)},Titulo)



Return(.T.)
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB570³ Autor ³ Priscila Arruda Prado ³ Data ³ 22/06/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	    ³ Especifico Academico              				      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ACATRB570()
Local _aCampos   := {}
Local cQuery     := " "
Local cProf      := " "
Local cData      := " "
Local nFalta     := 0
Local nFalta2    := 0
Local cUnidade   := " "
Local cDescUni   := " "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho			       				           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(_aCampos,{"DATAS"        ,"D",008,0})
Aadd(_aCampos,{"CUSTO"        ,"C",009,0})
Aadd(_aCampos,{"DESCUSTO"     ,"C",025,0})
Aadd(_aCampos,{"MATRIC"       ,"C",006,0})                 
If TCCanOpen(RetSqlName( "JH3" ))	// Valida Existencia da Tabela JH3 - Cad. de Professores
	Aadd(_aCampos,{"NOME"         ,"C",TamSX3("JH3_NOME")[1],0})
Else
	Aadd(_aCampos,{"NOME"         ,"C",TamSX3("RA_NOME")[1],0})
EndIf
Aadd(_aCampos,{"AREA"         ,"C",006,0})
Aadd(_aCampos,{"DESCAREA"     ,"C",TamSX3("JAG_DESC")[1],0})
Aadd(_aCampos,{"CURSO"        ,"C",TamSX3("JBE_CODCUR")[1],0})
Aadd(_aCampos,{"DCURSO"       ,"C",TamSX3("JAH_DESC")[1],0})
Aadd(_aCampos,{"UNIDADE"      ,"C",006,0})
Aadd(_aCampos,{"DESCUNI"      ,"C",TamSX3("JA3_DESLOC")[1],0})
Aadd(_aCampos,{"FALTAS"       ,"N",004,2})
Aadd(_aCampos,{"FALABON"      ,"N",004,2})
Aadd(_aCampos,{"TIPO"         ,"C",001,0})
Aadd(_aCampos,{"HORA1"        ,"C",005,0})
Aadd(_aCampos,{"HORA2"        ,"C",005,0})

_cArqTmp := CriaTrab(_aCampos,.T.)
dbUseArea( .T.,, _cArqTmp, "TRB", .F., .F. )                               

IndRegua ( "TRB",_cArqTmp,"UNIDADE+CUSTO+MATRIC+AREA+CURSO+DTOS(DATAS)",,,STR0005) //"Selecionando Registros TRB... "

cQuery := "SELECT DISTINCT "
cQuery += " JAH.JAH_UNIDAD UNIDADE, JA3.JA3_DESLOC DESCUNI, SI3.I3_CUSTO CUSTO, "
cQuery += " SI3.I3_DESC  DESCUSTO , JAH.JAH_CODIGO CURSO , JAG.JAG_DESC DESCAREA, "
cQuery += " JBY.JBY_MATPRF MATRIC, JAH.JAH_DESC DCURSO, JBY.JBY_DATA DATAS , "
cQuery += " JBY.JBY_TIPO TIPO , JAF.JAF_AREA AREA, JBY_HORA1 HORA1, JBY_HORA2 HORA2 "
cQuery += " ,JAR_PERLET PERLET,JAR_HABILI HABILI"
cQuery += "From  "
cQuery += RetSQLName("JAF") + " JAF LEFT JOIN "
cQuery += RetSQLName("SI3") + " SI3 ON "
cQuery += "SI3.I3_FILIAL  = '" + xFilial("SI3") +"' "
cQuery += "and SI3.D_E_L_E_T_ <> '*' "
cQuery += "and JAF.JAF_CCUSTO = SI3.I3_CUSTO "
cQuery += "and SI3.I3_CONTA = '"+space(TamSX3("I3_CONTA")[1])+"', "

cQuery += RetSQLName("JBY") + " JBY, "
cQuery += RetSQLName("JBL") + " JBL, "
cQuery += RetSQLName("JAH") + " JAH, "
cQuery += RetSQLName("JAG") + " JAG, "
cQuery += RetSQLName("JA3") + " JA3, "
cQuery += RetSQLName("JAR") + " JAR "

cQuery += " Where JA3.JA3_FILIAL  = '" + xFilial("JA3") +"' "

cQuery += "and JBY.JBY_FILIAL  = '" + xFilial("JBY") +"' "
cQuery += "and JAF.JAF_FILIAL  = '" + xFilial("JAF") +"' "
cQuery += "and JBL.JBL_FILIAL  = '" + xFilial("JBL") +"' "
cQuery += "and JAH.JAH_FILIAL  = '" + xFilial("JAH") +"' "
cQuery += "and JAG.JAG_FILIAL  = '" + xFilial("JAG") +"' "
cQuery += "and JAR.JAR_FILIAL  = '" + xFilial("JAR") +"' "

cQuery += "and JAF.JAF_AREA    Between '" + mv_par01+ "' and '" + mv_par02 +"' "
cQuery += "and JAG.JAG_CODIGO  Between '" + mv_par01+ "' and '" + mv_par02 +"' "
cQuery += "and JBY.JBY_MATPRF  Between '" + mv_par03+ "' and '" + mv_par04 + "' "
cQuery += "and JBY.JBY_MATPRF  Between '" + mv_par03+ "' and '" + mv_par04 + "' " 
cQuery += "and JBL.JBL_CODLOC  Between '" + mv_par07+ "' and '" + mv_par08 + "' "
cQuery += "and JBY.JBY_DATA    Between '" + DTOS(mv_par05)+ "' and '" + DTOS(mv_par06) + "' "  
cQuery += "and JAR.JAR_ANOLET  Between '" + Str(Year(mv_par05),4)+ "' and '" + Str(Year(mv_par06),4) + "' "  
cQuery += "and JBY.JBY_DATA    Between JAR.JAR_DATA1 and JAR.JAR_DATA2 " 

cQuery += "and JBL.JBL_CODCUR = JAR.JAR_CODCUR "
cQuery += "and JBL.JBL_PERLET = JAR.JAR_PERLET "
cQuery += "and JBL.JBL_HABILI = JAR.JAR_HABILI "
cQuery += "and JBL.JBL_MATPRF = JBY.JBY_MATPRF "
cQuery += "and JAF.JAF_COD    = JAH.JAH_CURSO  "
cQuery += "and JAF.JAF_VERSAO = JAH.JAH_VERSAO "
cQuery += "and JAF.JAF_AREA   = JAG.JAG_CODIGO "
cQuery += "and JA3.JA3_CODLOC = JAH.JAH_UNIDAD "
cQuery += "and JBL.JBL_CODCUR = JAH.JAH_CODIGO "
cQuery += "and JBL.JBL_CODHOR = JBY.JBY_CODHOR "
cQuery += "and JBL.JBL_HORA1  = JBY.JBY_HORA1  "
cQuery += "and JBL.JBL_HORA2  = JBY.JBY_HORA2  "
cQuery += "and JBL.JBL_DIASEM = JBY.JBY_DIASEM "

cQuery += "and JBY.D_E_L_E_T_ <> '*' "
cQuery += "and JAF.D_E_L_E_T_ <> '*' "
cQuery += "and JBL.D_E_L_E_T_ <> '*' "
cQuery += "and JAH.D_E_L_E_T_ <> '*' "
cQuery += "and JAG.D_E_L_E_T_ <> '*' "
cQuery += "and JA3.D_E_L_E_T_ <> '*' "

cQuery += "Order by UNIDADE, MATRIC, DATAS, CURSO "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQJ", .F., .T.)

DbSelectArea ("SQJ")
While !Eof()
	cProf   := SQJ->MATRIC
	cData   := SQJ->DATAS
	cCurso  := SQJ->CURSO
	cUnidade:= SQJ->UNIDADE
	While (cUnidade == SQJ->UNIDADE .And. cProf == SQJ->MATRIC .And. cData == SQJ->DATAS .And. cCurso == SQJ->CURSO )
		cUnidade  := SQJ->UNIDADE
		cDescUni  := SQJ->DESCUNI
		cProf     := SQJ->MATRIC
		cData     := SQJ->DATAS
		cCurso    := SQJ->CURSO
		cDcurso   := SQJ->DCURSO
		cNome     := AcNomeProf(SQJ->MATRIC)
		cCusto    := SQJ->CUSTO
		cDescusto := SQJ->DESCUSTO
		cArea     := SQJ->AREA
		cDescarea := SQJ->DESCAREA
		
		If SQJ->TIPO == '1'
			nfalta += ACHoras(cCurso, SQJ->HORA1, SQJ->HORA2,,SQJ->PERLET,SQJ->HABILI)
		Else
			nFalta2 += ACHoras(cCurso, SQJ->HORA1, SQJ->HORA2,,SQJ->PERLET,SQJ->HABILI)
		Endif
		DbSkip()
	Enddo
	
	DbSelectArea( "TRB" )
	RecLock( "TRB",.T. )
	TRB->UNIDADE    := cUnidade
	TRB->DESCUNI    := cDescUni
	TRB->CURSO      := cCurso
	TRB->DCURSO     := cDcurso
	TRB->TIPO       := SQJ->TIPO
	TRB->MATRIC     := cProf
	TRB->NOME       := cNome
	TRB->CUSTO      := cCusto
	TRB->DESCUSTO   := cDescusto
	TRB->AREA       := cArea
	TRB->DESCAREA   := cDescarea
	TRB->DATAS      := STOD(cData)
	TRB->FALTAS     := nFalta
	TRB->FALABON    := nFalta2
	MsUnlock()
	
	DbSelectArea("SQJ")
	nFalta  := 0
	nFalta2 := 0
Enddo

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PROCREL570³ Autor ³ Priscila Arruda Prado ³ Data ³ 15/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	    ³ PADRAO												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PROCREL570(lEnd,wnrel,cString,titulo)
Local cArea	     := ""
Local cCusto     := ""
Local cMatr      := ""
Local nX         := 0     //Variavel auxiliar para exibir o total de faltas por professores
Local nAux       := 0     //Variavel auxiliar para quebra por professores
Local nTotal     := 0    // Totalizador de faltas nao abonadas dos professores
Local nTotal2    := 0    // Totalizador de faltas abonadas dos professores
Local cUnidade   := " "
Local CbCont
Local lAcaLogo   := ExistBlock("ACALogo") // Verifica a existencia do Ponto de Entrada para o Logo.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo  := IIF(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina							     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
li			:= 80
m_pag		:= 1
cbTxt		:= Space(10)
cbCont	:= 00

cabec1 := " "
cabec2 := " "
cabec3 := " "
*****      XX XXXXXX X 99/99/99 99/99/99 XXXXXXXXXXXXXXXXXX 99999999999,99 99999999999,99 99999999999,99	    XXXXXXXXXXXXXXXXXXXXXXXXXX
*****	   0	   1		 2		   3		 4		   5		 6		   7		 8		   9		10	  11	12		  13		14	  15	16		  17		18	  19	20		  21		20
*****	   01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890

//           1         2         3         4         5         6         7         8
// 012345678901234567890123456789012345678901234567890123456789012345678901234567890
//   Ano /  Periodo Disciplina                                                 C.H.
// Semestre Letivo
// 9999/99    99    xxxxxxxxxxxxxxx-xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx  9.999
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para controlar cursor de progressao     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea("TRB")
DbGoTop()
SetRegua(RecCount())
While !Eof()
	IncRegua()
	IF ( lEnd )
		@Prow()+1,001 PSAY STR0019	//"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	If li > 55 .Or. cUnidade <> TRB->UNIDADE .Or. cMatr <> TRB->MATRIC
		If nAux > 0
			
			li+=2
			@ li,000 PSAY __PrtThinLine()
			li++
			@ li,000 PSAY STR0017 //"Total   : "
			@ li,015 PSAY Substr(StrZero(nTotal,3,0),1,3) Picture "999"
			@ li,025 PSAY Substr(StrZero(nTotal2,3,0),1,3) Picture "999"
			li++
			@ li,000 PSAY __PrtThinLine()
			li+=2
			nTotal  := 0
			nTotal2 := 0
			nAux    := 0
			li := 80
		Endif
		
		cabec1:= STR0018 + " " +TRB->UNIDADE+" - "+TRB->DESCUNI

		If lAcaLogo
			Cabec(titulo,cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18),,,U_ACALogo(TRB->UNIDADE))
		Else
			Cabec(titulo,cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18))
		EndIf
		
		@ li,000 PSAY STR0012 + TRB->AREA  //"Area           : "
		@ li,035 PSAY TRB->DESCAREA
		li++
		@ li,000 PSAY STR0014 + TRB->CUSTO  //"Centro de Custo: "
		@ li,035 PSAY TRB->DESCUSTO
		li++
		@ li,000 PSAY STR0015 + TRB->MATRIC  //"Matricula      : "
		@ li,035 PSAY STR0016 + AcNomeProf(TRB->MATRIC)    //"Nome     : "
		li+=2
		
		@li,000 PSAY __PrtThinLine()
		li++
		@ li,000 PSAY STR0010 //"Data        Faltas     Faltas        Curso Vigente     Descricao"
		li++
		@ li,000 PSAY STR0011 //"                       Abonadas"
		li++
		@li,000 PSAY __PrtThinLine()
		li++
		cArea   := TRB->AREA
		cCusto  := TRB->CUSTO
		cMatr   := TRB->MATRIC
		cUnidade:= TRB->UNIDADE
		nTotal  := 0
		nTotal2 := 0
	Endif
	
	li++
	@ li,000 PSAY TRB->DATAS
	@ li,015 PSAY TRB->FALTAS
	@ li,026 PSAY TRB->FALABON
	@ li,037 PSAY TRB->CURSO
	@ li,055 PSAY TRB->DCURSO
	
	nX      := 1
	nTotal  += TRB->FALTAS
	nTotal2 += TRB->FALABON
	DbSkip()
	nAux := 1
Enddo

If Li != 80
	li+=2
	@ li,000 PSAY __PrtThinLine()
	li++
	@ li,000 PSAY STR0017 //"Total   : "
	@ li,015 PSAY Substr(StrZero(nTotal,3,0),1,3) Picture "999"
	@ li,025 PSAY Substr(StrZero(nTotal2,3,0),1,3) Picture "999"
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
DbSelectArea("SQJ")
DbCloseArea()

DbSelectarea("TRB")
DbCloseArea()

Return Nil
