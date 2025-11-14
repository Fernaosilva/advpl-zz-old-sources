#INCLUDE "ACAR960.CH" 
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR960	³ Autor ³Ivan Morelatto Tore    ³ Data ³ 09/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite a relatorio de bolsas.                               ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 		            		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³                                          ³ Data ³ 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAR960()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis obrigatorias dos programas de relatorio ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cDesc1	:= STR0001 //"Emite a listagem de bolsas"
Local cDesc2	:= ""
Local cDesc3	:= ""
Local cPerg		:= "ACR960"
Local titulo	:= STR0002 //"RELATORIO DE BOLSAS"
Local wnrel		:= "ACAR960"
Local cTamanho	:= "M"
Local cString	:= "JC4"

Private nLastKey  := 0
Private aReturn	:= { STR0003, 1,STR0004, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private nomeprog:= "ACAR960"
Private m_pag   := 01
                       
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

// mv_par01	 // Tipo de Bolsa (1 - Proprio, 2 - Empresa, 3 - Fies, 4 - Profae, 5 - Todos
// mv_par02	 // Bolsa De
// mv_par03	 // Bolsa Ate
// mv_par04	 // Data de 
// mv_par05  // Data Ate
// mv_par06  // Considera Titulos (1 - Aberto, 2 - Baixados)

Pergunte(cPerg,.F.)

wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,,.T.,cTamanho)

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
Processa( { || ACAR960TRB() } )

// Chamada da rotina de impressao do relat¢rio...
RptStatus( { |lEnd| ACAR960Imp(@lEnd,titulo,wnRel,cTamanho) } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

//--> Fecha Arquivo de Trabalho
If Select("TRB") > 0
	TRB->(dbCloseArea())
Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³	Fun‡„o	 ³ACAR960TRB³ Autor ³ Ivan Morelatto Tore   ³ Data ³ 09/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento dos dados              					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ Especifico Academico	           	 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³                   				          Data ³   		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ACAR960TRB()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao de Variaveis                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cQuery := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem da Regua                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcRegua(2)
IncProc(STR0005) //"Selecionando Registros..."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem da Query                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT "
cQuery += "JC4_TPCONV, JC4_COD, JC4_DESC, JA2_NUMRA, JA2_NOME, E1_BAIXA, E1_VENCTO, E1_VLFIES, E1_VLBOLSA, E1_VALOR, JC5_PERBOL, JC5_VLRBOL "
cQuery += "FROM "                     
cQuery += RetSQLName("JC4") + " JC4, "
cQuery += RetSQLName("JA2") + " JA2, "
cQuery += RetSQLName("SE1") + " SE1, "
cQuery += RetSQLName("JC5") + " JC5 "
cQuery += "WHERE "

cQuery += "JC4.D_E_L_E_T_ <> '*' AND "
cQuery += "JA2.D_E_L_E_T_ <> '*' AND "
cQuery += "SE1.D_E_L_E_T_ <> '*' AND "
cQuery += "JC5.D_E_L_E_T_ <> '*' AND "

cQuery += "JC4_FILIAL = '" + xFilial("JC4") + "' AND "
cQuery += "JA2_FILIAL = '" + xFilial("JA2") + "' AND "
cQuery += "E1_FILIAL  = '" + xFilial("SE1") + "' AND "
cQuery += "JC5_FILIAL = '" + xFilial("JC5") + "' AND "


If MV_PAR01 <> 5
	cQuery += "JC4_TPCONV = '" + Str(MV_PAR01,1,0) + "' AND "
Endif

cQuery += "JC4_COD BETWEEN '" + MV_PAR02 + "' AND '" + MV_PAR03 + "' AND "
cQuery += "JC5_TIPBOL BETWEEN '" + MV_PAR02 + "' AND '" + MV_PAR03 + "' AND "

cQuery += "JC4_COD = JC5_TIPBOL AND "
cQuery += "JC5_NUMRA = JA2_NUMRA AND "
cQuery += "JA2_NUMRA = E1_NUMRA AND "
cQuery += "JC5_NUMRA = E1_NUMRA AND "                                                                                       

If MV_PAR06 = 1
	cQuery += "E1_VENCTO BETWEEN '" + Dtos(MV_PAR04) + "' AND '" + Dtos(MV_PAR05) + "' AND "
	cQuery += "E1_BAIXA = '' AND "
Else
	cQuery += "E1_BAIXA BETWEEN '" + Dtos(MV_PAR04) + "' AND '" + Dtos(MV_PAR05) + "' AND "
	cQuery += "E1_BAIXA <> '' AND "
Endif

cQuery += "E1_VLBOLSA + E1_VLFIES > 0 "
 
cQuery += "ORDER BY "

If MV_PAR06 = 1
	cQuery += "JC4_TPCONV, JC4_COD, JA2_NUMRA, E1_VENCTO"
Else
	cQuery += "JC4_TPCONV, JC4_COD, JA2_NUMRA, E1_BAIXA"
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre TRB                                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

TCSetField("TRB","E1_BAIXA"  ,"D")
TCSetField("TRB","E1_VENCTO" ,"D")
TCSetField("TRB","E1_VLBOLSA","N", TamSX3("E1_VLBOLSA")[1], TamSX3("E1_VLBOLSA")[2] )

IncProc(STR0005) //"Selecionando Registros..."

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ACAR960Imp³ Autor ³ Ivan Morelatto Tore   ³ Data ³ 09/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 			  						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ PADRAO       						   					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACAR960Imp(lEnd,titulo,wnRel,cTamanho)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definicao de Variaveis                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cMudTipo := ""
Local aColunas := Array(07)
Local aTipos   := {STR0006, STR0007, STR0008, STR0009} //"PROPRIO" ### "EMPRESA" ### "FIES" ### "PROFAE"
Local nTotTip  := 0
Local nTotal   := 0
Local nLin     := 80
Local cCabec1  := ""
Local cCabec2  := ""
Local nTipo    := Iif(aReturn[4]==1,15,18)
Local lTotal   := .F.
Local nVlBolsa := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Configuracao das colunas do relatorio.                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aColunas[1] := 00
aColunas[2] := 7 + 2
aColunas[3] := aColunas[2] + TamSX3("JC4_COD")[1] + 2
aColunas[4] := aColunas[3] + 30 + 2
aColunas[5] := aColunas[4] + TamSX3("JA2_NUMRA")[1] + 2
aColunas[6] := aColunas[5] + 30 + 2
aColunas[7] := aColunas[6] + 10 + 2

dbSelectArea("TRB")
dbGoTop()
SetRegua(RecCount())
cMudTipo := TRB->JC4_TPCONV
While TRB->( !Eof() )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o cancelamento pelo usuario...                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lEnd
		@ Prow()+1, 00 PSAY STR0010 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao Cabecalho do Relatorio...                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF nlin > 55
		Cabec(Titulo,cCabec1,cCabec2,NomeProg,cTamanho,nTipo)
		nLin := 6
		@nLin,aColunas[1] PSAY STR0011 // "TIPO"
		@nLin,aColunas[2] PSAY STR0012 // "BOLSA"
		@nLin,aColunas[4] PSAY STR0013 // "ALUNO"
		@nLin,aColunas[6] PSAY STR0014 // "DATA"
		@nLin,aColunas[7] PSAY Padl(STR0015,TamSx3("E1_VLBOLSA")[1] + TamSx3("E1_VLBOLSA")[2]) // "VALOR"
		
		lTotal := .T.
		nLin++
		@nLin,00 PSAY __PrtThinLine()
		nLin += 2
	Endif
	
	If cMudTipo != TRB->JC4_TPCONV
		nLin++
		@nLin,aColunas[1] PSAY STR0016 + aTipos[Val(cMudTipo)]  //"TOTAL TIPO "
		@nLin,aColunas[7] PSAY TransForm(nTotTip, PesqPict("SE1","E1_VLBOLSA") )
		nLin += 2
		@nLin,00 PSAY __PrtThinLine()
		nLin += 2
		cMudTipo := TRB->JC4_TPCONV
		nTotTip  := 0
	EndIf
	
	//Verifica e calcula o valor da bolsa por percentual ou por valor informado
	if TRB->JC4_TPCONV <> "3" //Tipo Bolsa nao for 3=Fies
		if TRB->JC5_PERBOL == 0 //Se percentual de desconto nao foi informado, pega o valor informado
			nVlBolsa := TRB->JC5_VLRBOL
		else
			nVlBolsa := TRB->E1_VALOR * (TRB->JC5_PERBOL/100)
		endif
	elseif TRB->JC4_TPCONV == "3" //Tipo Bolsa: 3=Fies
		if TRB->JC5_PERBOL == 0 //Se percentual de desconto nao foi informado, pega o valor informado
			nVlBolsa := TRB->JC5_VLRBOL
		else
			nVlBolsa := TRB->E1_VLFIES
		endif
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Corpo do Relatorio                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@nLin,aColunas[1] PSAY aTipos[Val(TRB->JC4_TPCONV)]
	@nLin,aColunas[2] PSAY TRB->JC4_COD
	@nLin,aColunas[3] PSAY Substr(TRB->JC4_DESC,1,25)
	@nLin,aColunas[4] PSAY TRB->JA2_NUMRA
	@nLin,aColunas[5] PSAY Substr(TRB->JA2_NOME,1,30)
	@nLin,aColunas[6] PSAY Iif(MV_PAR06 = 1, Dtoc(TRB->E1_VENCTO), Dtoc(TRB->E1_BAIXA))
	@nLin,aColunas[7] PSAY TransForm(nVlBolsa, PesqPict("SE1","E1_VLBOLSA") )
	nLin++
	nTotTip += nVlBolsa
	nToTal  += nVlBolsa
	
	dbSkip()
End

If lTotal
	nLin++
	@nLin,aColunas[1] PSAY STR0016 + aTipos[Val(cMudTipo)]  //"TOTAL TIPO "
	@nLin,aColunas[7] PSAY TransForm(nTotTip, PesqPict("SE1","E1_VLBOLSA") )
	nLin += 2
	@nLin,00 PSAY __PrtThinLine()
	nLin += 2

	@nLin,aColunas[1] PSAY STR0017 // "TOTAL GERAL "
	@nLin,aColunas[7] PSAY TransForm(nTotal, PesqPict("SE1","E1_VLBOLSA") )
	nLin += 2
	@nLin,00 PSAY __PrtThinLine()
	
	Roda(0,"","M")
Endif

Return
