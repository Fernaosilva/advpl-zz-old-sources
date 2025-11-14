#INCLUDE "acar275.ch"
#INCLUDE "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAR275  ³ Autor ³    Carlos Queiroz      ³ Data ³04/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatorio Estatistico de Confeccao / Entregas              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gestao Educacional                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAR275()

Local cDesc1  := STR0001 //"Emite um relatório estatístico de confecção / entrega de Diploma."
Local cDesc2  := ""
Local cDesc3  := ""
Local cString
Local aOrd	  := {STR0002} //"Lote"

Private cTitulo	  := STR0003 //"Relatório Estatístico de Confecção / Entrega de Diplomas"
Private cTamanho  := "G"
Private wnrel	  := "ACAR275"
Private nomeprog  := "ACAR275"
Private cPerg     := "ACR275"
Private aReturn   := { STR0004, 1,STR0005, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private nLastKey  := 0

DBSELECTAREA("JE4")
cString := "JE4"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria as perguntas.											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PutSx1( cPerg, "01", STR0006, "", "", "mv_ch1", "C", 6,0,0,"G","",														"JAF","","","mv_par01")  //"Curso Padrão de?"
PutSx1( cPerg, "02", STR0007, "", "", "mv_ch2", "C", 6,0,0,"G","'Z' $ mv_par02 .Or. !Vazio() .Or. ExistCpo('JAF')",	"JAF","","","mv_par02")  //"Curso Padrão até?"
PutSx1( cPerg, "03", STR0008, "", "", "mv_ch3", "C", 6,0,0,"G","",														"JA3","","","mv_par03")  //"Unidade de?"
PutSx1( cPerg, "04", STR0009, "", "", "mv_ch4", "C", 6,0,0,"G","'Z' $ mv_par04 .Or. !Vazio() .Or. ExistCpo('JA3')",	"JA3","","","mv_par04")  //"Unidade até?"
PutSx1( cPerg, "05", STR0010, "", "", "mv_ch5", "C",10,0,0,"G","	",													"JDV","","","mv_par05")  //"Ofício de?"
PutSx1( cPerg, "06", STR0011, "", "", "mv_ch6", "C",10,0,0,"G","'Z' $ mv_par06 .Or. !Vazio() .Or. ExistCpo('JDV')",	"JDV","","","mv_par06")  //"Oficio até?"
PutSx1( cPerg, "07", STR0012, "", "", "mv_ch7", "C",10,0,0,"G"," ",													"JE4","","","mv_par07")  //"Lote de?"
PutSx1( cPerg, "08", STR0013, "", "", "mv_ch8", "C",10,0,0,"G", "'Z' $ mv_par08 .Or. !Vazio() .Or. ExistCpo('JE4')",	"JE4","","","mv_par08")  //"Lote até?"
PutSx1( cPerg, "09", STR0014, "", "", "mv_ch9", "D", 8,0,0,"G","",														"  " ,"","","mv_par09")  //"Período Fech. Lote de?"
PutSx1( cPerg, "10", STR0015, "", "", "mv_cha", "D", 8,0,0,"G","!Vazio()",												"  " ,"","","mv_par10")  //"Período Fech. Lote até?"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega as perguntas.										 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte( cPerg, .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a função SETPRINT.                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,wnrel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,cTamanho)

If nLastKey == 27
	Set Filter To
	Return Nil
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter To
	Return Nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da rotina de armazenamento de dados.				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Processa({||ACATRB275() })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da rotina de impressao do relat¢rio.				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|lEnd| PROCREL275(@lEnd,wnrel,cString)},cTitulo)

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB275³ Autor ³    Carlos Queiroz     ³ Data ³ 04/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAR275 - Gestao Educacional                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACATRB275()

Local cQueryRec := ""
Local cQueryDis := ""
Local cQueryEnt := ""
DBSELECTAREA("JDV")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Agrupamento por Diplomas recebidos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQueryRec := "SELECT "
cQueryRec += " JE4.JE4_LOTE LOTE, JAF.JAF_DESC DESCRCURSO, COUNT(JDU_ITEM) PEDIDO, COUNT(JDU.JDU_DRECEB) DIPRECEB, COUNT(JDU.JDU_DDISP) DIPDISP, "
cQueryRec += " COUNT(JDU.JDU_DENTR) DIPENTREG, JA3.JA3_CODLOC CODLOC, JA3.JA3_DESLOC DESLOC "

cQueryRec += " From  " + RetSQLName("JDU") + " JDU, " + RetSqlName("JE4") + " JE4, " + RetSqlName("JAH") + " JAH, "
cQueryRec += + RetSQLName("JA3") + " JA3, " + RetSQLName("JAF") + " JAF, " + RetSQLName("JDV") + " JDV "

cQueryRec += " Where JDU.JDU_FILIAL = '" + xFilial("JDU") + "' AND"
cQueryRec += " JE4.JE4_FILIAL = '" + xFilial("JE4") + "' AND"
cQueryRec += " JAH.JAH_FILIAL = '" + xFilial("JAH") + "' AND"
cQueryRec += " JA3.JA3_FILIAL = '" + xFilial("JA3") + "' AND"
cQueryRec += " JAF.JAF_FILIAL = '" + xFilial("JAF") + "' AND"
cQueryRec += " JDV.JDV_FILIAL = '" + xFilial("JDV") + "' AND"

cQueryRec += " JAF.JAF_COD    Between '" + mv_par01+ "' and '" + mv_par02+ "' AND"
cQueryRec += " JA3.JA3_CODLOC Between '" + mv_par03+ "' and '" + mv_par04+ "' AND"
cQueryRec += " JDV.JDV_OFICIO Between '" + mv_par05+ "' and '" + mv_par06+ "' AND"
cQueryRec += " JE4.JE4_LOTE   Between '" + mv_par07+ "' and '" + mv_par08+ "' AND"
cQueryRec += " JE4.JE4_DFECHA Between '" +dtos(mv_par09)+ "' and '" +dtos(mv_par10)+ "' AND"

cQueryRec += " JA3.JA3_CODLOC = JAH.JAH_UNIDAD  AND"
cQueryRec += " JDU.JDU_CURSO  = JAH.JAH_CURSO   AND"
cQueryRec += " JDU.JDU_LOTE   = JE4.JE4_LOTE    AND"
cQueryRec += " JAF.JAF_COD    = JAH.JAH_CURSO   AND"
cQueryRec += " JAF.JAF_COD    = JDU.JDU_CURSO   AND"
cQueryRec += " JDU.JDU_OFICIO = JDV.JDV_OFICIO  AND"
cQueryRec += " JDU.JDU_DRECEB <> ' '            AND"

cQueryRec += " JDU.D_E_L_E_T_ = ' ' AND"
cQueryRec += " JE4.D_E_L_E_T_ = ' ' AND"
cQueryRec += " JAH.D_E_L_E_T_ = ' ' AND"
cQueryRec += " JA3.D_E_L_E_T_ = ' ' AND"
cQueryRec += " JAF.D_E_L_E_T_ = ' ' AND"
cQueryRec += " JDV.D_E_L_E_T_ = ' '"

cQueryRec += "	Group by " + "JA3.JA3_DESLOC,JE4.JE4_LOTE,JA3.JA3_CODLOC,JAF.JAF_DESC"

cQueryRec := ChangeQuery(cQueryRec)
dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQueryRec), "TRBREC", .T., .T. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Agrupamento por Diplomas disponiveis³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cQueryDis := "SELECT "
cQueryDis += " JE4.JE4_LOTE LOTE, JAF.JAF_DESC DESCRCURSO, COUNT(JDU_ITEM) PEDIDO, COUNT(JDU.JDU_DRECEB) DIPRECEB, COUNT(JDU.JDU_DDISP) DIPDISP, "
cQueryDis += " COUNT(JDU.JDU_DENTR) DIPENTREG, JA3.JA3_CODLOC CODLOC, JA3.JA3_DESLOC DESLOC"

cQueryDis += " From  " + RetSQLName("JDU") + " JDU, " + RetSqlName("JE4") + " JE4, " + RetSqlName("JAH") + " JAH, "
cQueryDis += + RetSQLName("JA3") + " JA3, " + RetSQLName("JAF") + " JAF, " + RetSQLName("JDV") + " JDV "

cQueryDis += " Where JDU.JDU_FILIAL = '" + xFilial("JDU") + "' AND"
cQueryDis += " JE4.JE4_FILIAL = '" + xFilial("JE4") + "' AND"
cQueryDis += " JAH.JAH_FILIAL = '" + xFilial("JAH") + "' AND"
cQueryDis += " JA3.JA3_FILIAL = '" + xFilial("JA3") + "' AND"
cQueryDis += " JAF.JAF_FILIAL = '" + xFilial("JAF") + "' AND"
cQueryDis += " JDV.JDV_FILIAL = '" + xFilial("JDV") + "' AND"

cQueryDis += " JAF.JAF_COD    Between '" + mv_par01+ "' and '" + mv_par02+ "' AND"
cQueryDis += " JA3.JA3_CODLOC Between '" + mv_par03+ "' and '" + mv_par04+ "' AND"
cQueryDis += " JDV.JDV_OFICIO Between '" + mv_par05+ "' and '" + mv_par06+ "' AND"
cQueryDis += " JE4.JE4_LOTE   Between '" + mv_par07+ "' and '" + mv_par08+ "' AND"
cQueryDis += " JE4.JE4_DFECHA Between '" +dtos(mv_par09)+ "' and '" +dtos(mv_par10)+ "' AND"

cQueryDis += " JA3.JA3_CODLOC = JAH.JAH_UNIDAD  AND"
cQueryDis += " JDU.JDU_CURSO  = JAH.JAH_CURSO   AND"
cQueryDis += " JDU.JDU_LOTE   = JE4.JE4_LOTE    AND"
cQueryDis += " JAF.JAF_COD    = JAH.JAH_CURSO   AND"
cQueryDis += " JAF.JAF_COD    = JDU.JDU_CURSO   AND"
cQueryDis += " JDU.JDU_OFICIO = JDV.JDV_OFICIO  AND"
cQueryDis += " JDU.JDU_DDISP  <> ' '            AND"

cQueryDis += " JDU.D_E_L_E_T_ = ' ' AND"
cQueryDis += " JE4.D_E_L_E_T_ = ' ' AND"
cQueryDis += " JAH.D_E_L_E_T_ = ' ' AND"
cQueryDis += " JA3.D_E_L_E_T_ = ' ' AND"
cQueryDis += " JAF.D_E_L_E_T_ = ' ' AND"
cQueryDis += " JDV.D_E_L_E_T_ = ' '"

cQueryDis += "	Group by " + "JA3.JA3_DESLOC,JE4.JE4_LOTE,JA3.JA3_CODLOC,JAF.JAF_DESC"

cQueryDis := ChangeQuery(cQueryDis)

dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQueryDis), "TRBDIS", .T., .T. )


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Agrupamento por Diplomas entregues³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQueryEnt := "SELECT "
cQueryEnt += " JE4.JE4_LOTE LOTE, JAF.JAF_DESC DESCRCURSO, COUNT(JDU_ITEM) PEDIDO, COUNT(JDU.JDU_DRECEB) DIPRECEB, COUNT(JDU.JDU_DDISP) DIPDISP, "
cQueryEnt += " COUNT(JDU.JDU_DENTR) DIPENTREG, JA3.JA3_CODLOC CODLOC, JA3.JA3_DESLOC DESLOC"

cQueryEnt += " From  " + RetSQLName("JDU") + " JDU, " + RetSqlName("JE4") + " JE4, " + RetSqlName("JAH") + " JAH, "
cQueryEnt += + RetSQLName("JA3") + " JA3, " + RetSQLName("JAF") + " JAF, " + RetSQLName("JDV") + " JDV "

cQueryEnt += " Where JDU.JDU_FILIAL = '" + xFilial("JDU") + "' AND"
cQueryEnt += " JE4.JE4_FILIAL = '" + xFilial("JE4") + "' AND"
cQueryEnt += " JAH.JAH_FILIAL = '" + xFilial("JAH") + "' AND"
cQueryEnt += " JA3.JA3_FILIAL = '" + xFilial("JA3") + "' AND"
cQueryEnt += " JAF.JAF_FILIAL = '" + xFilial("JAF") + "' AND"
cQueryEnt += " JDV.JDV_FILIAL = '" + xFilial("JDV") + "' AND"

cQueryEnt += " JAF.JAF_COD    Between '" + mv_par01+ "' and '" + mv_par02+ "' AND"
cQueryEnt += " JA3.JA3_CODLOC Between '" + mv_par03+ "' and '" + mv_par04+ "' AND"
cQueryEnt += " JDV.JDV_OFICIO Between '" + mv_par05+ "' and '" + mv_par06+ "' AND"
cQueryEnt += " JE4.JE4_LOTE   Between '" + mv_par07+ "' and '" + mv_par08+ "' AND"
cQueryEnt += " JE4.JE4_DFECHA Between '" +dtos(mv_par09)+ "' and '" +dtos(mv_par10)+ "' AND"

cQueryEnt += " JA3.JA3_CODLOC = JAH.JAH_UNIDAD  AND"
cQueryEnt += " JDU.JDU_CURSO  = JAH.JAH_CURSO   AND"
cQueryEnt += " JDU.JDU_LOTE   = JE4.JE4_LOTE    AND"
cQueryEnt += " JAF.JAF_COD    = JAH.JAH_CURSO   AND"
cQueryEnt += " JAF.JAF_COD    = JDU.JDU_CURSO   AND"
cQueryEnt += " JDU.JDU_OFICIO = JDV.JDV_OFICIO  AND"
cQueryEnt += " JDU.JDU_DENTR  <> ' '            AND"

cQueryEnt += " JDU.D_E_L_E_T_ = ' ' AND"
cQueryEnt += " JE4.D_E_L_E_T_ = ' ' AND"
cQueryEnt += " JAH.D_E_L_E_T_ = ' ' AND"
cQueryEnt += " JA3.D_E_L_E_T_ = ' ' AND"
cQueryEnt += " JAF.D_E_L_E_T_ = ' ' AND"
cQueryEnt += " JDV.D_E_L_E_T_ = ' '"

cQueryEnt += "	Group by " + "JA3.JA3_DESLOC,JE4.JE4_LOTE,JA3.JA3_CODLOC,JAF.JAF_DESC"

cQueryEnt := ChangeQuery(cQueryEnt)

dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQueryEnt), "TRBENT", .T., .T. )

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PROCREL275³ Autor ³     Carlos Queiroz    ³ Data ³ 05/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ACAR275 - Gestao Educacional                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PROCREL275(lEnd,wnrel,cString)

Local nTipo		 := 0
Local cUnidad 	 := ""  //Unidade do qual pertence o diploma
Local nCont 	 := 0
Local nContPed	 := 0	//Variavel auxiliar para exibir o contador de pedidos
Local nContRec	 := 0	//Variavel auxiliar para exibir o contador de pedidos recebidos
Local nContDis	 := 0	//Variavel auxiliar para exibir o contador de pedidos disponiveis
Local nContEnt	 := 0	//Variavel auxiliar para exibir o contador de pedidos entregues
Local cabec1	 := ""
Local cabec2	 := ""
Local nResp		 := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo := IIF(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha/coluna e pagina					         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
li	   := 80
nCol   := 00
m_pag  := 1
cbTxt  := Space(10)
cbCont := 00

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para controlar cursor de progressao     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if select("TRBREC") <> 0
	dbSelectArea("TRBREC")
	dbGoTop()
	SetRegua(RecCount())
EndIf


While TRBREC->(!Eof())
	IncRegua()
	
	nContPed	 := 0
	nContRec	 := 0
	nContDis	 := 0
	nContEnt	 := 0
	cUnidad := TRBREC->DESLOC
	li := 80
	
	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0016 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	If li > 55
		If  alltrim(cUnidad) <> alltrim(TRBREC->DESLOC)
			(li+=5)
			@ li,000 PSAY __PrtThinLine()
			li++
			@ li,000 PSAY STR0017 + Alltrim(Str(nCont)) //"Totais: "
			li++
			@ li,000 PSAY __PrtThinLine()
			li:= 80
			nCont := 0
		EndIf
		
		If li > 55
			Cabec(cTitulo,cabec1,cabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
			li := 06
		EndIf
		
		@ li,000 PSAY STR0018  + TRBREC->CODLOC + " - " + TRBREC->DESLOC  //"Unidade:    "
		@ li,085 PSAY STR0019  + dtoc(mv_par09) + STR0020 + dtoc(mv_par10) //"Período de Fechamento de Lote:"###" até "
		li++
		
		@ li,000 PSAY __PrtThinLine()
		li++
		@ li,000 PSAY "                                                                                                                                     Diplomas"
		li++
		@ li,000 PSAY __PrtThinLine()
		li++
		@ li,000 PSAY STR0021 //"Lote                              Curso                                                          Pedidos                 Recebidos                Disponiveis                 Entregues"
		li++
		@ li,000 PSAY __PrtThinLine()
		li++
		@ li,000 PSAY "                                                                                                   QNT                 QNT   |   %             QNT   |   %               QNT   |   %   "
		li++
		@ li,000 PSAY __PrtThinLine()
		li++
		
	Endif
	
	(li+=2)
	nCol := 083
	nResp := 1
	(nCont+=1)
	
	dbSelectArea("TRBREC")
	
	
	While TRBREC->(!eof()) .and. cUnidad == TRBREC->DESLOC
		nCol := 32
		@ li,000 PSAY TRBREC->LOTE
		@ li,(nCol) PSAY ALLTRIM(SUBSTR(TRBREC->DESCRCURSO,1,60))
		//Quantidade de pedidos e de Diplomas disponiveis
		@ li, (nCol+=68) PSAY TRBREC->PEDIDO
		nContPed += TRBREC->PEDIDO
		@ li, (nCol+=22) PSAY TRBREC->DIPRECEB
		nContRec += TRBREC->DIPRECEB
		@ li, (nCol+=6) PSAY ROUND(((TRBREC->DIPRECEB * 100) / TRBREC->PEDIDO),2)
		//Quantidade de Diplomas disponiveis
		dbSelectArea("TRBDIS")
		@ li, (nCol+=18) PSAY TRBDIS->DIPDISP
		nContDis += TRBDIS->DIPDISP
		@ li, (nCol+=7) PSAY ROUND(((TRBDIS->DIPDISP * 100) / TRBREC->DIPRECEB),2)
		//Quantidade de Diplomas entregues
		dbSelectArea("TRBENT")
		@ li, (nCol+=17) PSAY TRBENT->DIPENTREG
		nContEnt += TRBENT->DIPENTREG
		@ li, (nCol+=7) PSAY ROUND(((TRBENT->DIPENTREG * 100) / TRBDIS->DIPDISP),2)
		li++
		
		TRBREC->( dbSkip() )
		TRBDIS->( dbSkip() )
		TRBENT->( dbSkip() )
		
	EndDo
	
	If nCont > 0
		(li+=5)
		@ li,000 PSAY __PrtThinLine()
		li++
		@ li,000 PSAY STR0017  //"Totais: "
		nCol = 0
		@ li, (nCol+=100) PSAY nContPed
		@ li, (nCol+=22) PSAY nContRec
		@ li, (nCol+=06) PSAY ROUND(((nContRec * 100) / nContPed),2)
		
		@ li, (nCol+=18) PSAY nContDis
		@ li, (nCol+=07) PSAY ROUND(((nContDis * 100) / nContRec),2)
		
		@ li, (nCol+=17) PSAY nContEnt
		@ li, (nCol+=07) PSAY ROUND(((nContEnt * 100) / nContDis),2)
		
		li++
		@ li,000 PSAY __PrtThinLine()
		
		roda(CbCont,cbtxt,cTamanho)
	EndIf
EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5] == 1
	dbCommitAll()
	Set Printer To
	OurSpool(wnrel)
EndIf

MS_FLUSH()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos tempor rios							         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectarea("TRBREC")
dbCloseArea()
dbSelectarea("TRBDIS")
dbCloseArea()
dbSelectarea("TRBENT")
dbCloseArea()

Return Nil