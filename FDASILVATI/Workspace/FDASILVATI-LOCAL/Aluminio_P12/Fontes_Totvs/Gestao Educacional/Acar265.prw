#INCLUDE "acar265.ch"
#INCLUDE "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACAR265  ³ Autor ³    Carlos Queiroz      ³ Data ³04/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatorio - Relacao de Matriculas por Lote                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ RdMake Padrao - Gestao Educacional                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ACAR265()

Local cDesc1  := STR0001           //"Emite um relatório com a relação de matriculas por lote."
Local cDesc2  := ""
Local cDesc3  := ""
Local cString
Local aOrd	  := {STR0002} //"Lote"

Private cTitulo	  := STR0003                 //"Relacao de Matriculas por Lote"
Private cTamanho  := "P"
Private wnrel	  := "ACAR265"
Private nomeprog  := "ACAR265"
Private cPerg     := "ACR265"
Private aReturn   := { STR0004, 1,STR0005, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private nLastKey  := 0

DBSELECTAREA("JDU")
cString := "JDU"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria as perguntas.											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PutSx1( cPerg, "01", STR0006, "", "", "mv_ch1", "C",  6,0,0,"G", ""                                                   ,"JAF",""   ,"","mv_par01")   //"Curso Padrão de?"
PutSx1( cPerg, "02", STR0007, "", "", "mv_ch2", "C",  6,0,0,"G", "'Z' $ mv_par02 .Or. !Vazio() .Or. ExistCpo('JAF')"  ,"JAF",""   ,"","mv_par02")   //"Curso Padrão ate?"
PutSx1( cPerg, "03", STR0008, "", "", "mv_ch3", "C",  4,0,0,"G", ""                                                   ,"   ",""   ,"","mv_par03")  //"Ano de?"
PutSx1( cPerg, "04", STR0022, "", "", "mv_ch4", "C",  4,0,0,"G", "'Z' $ mv_par04 .Or. !Vazio() "   				   ,"  " ,""   ,"","mv_par04")   //"Ano até?"
PutSx1( cPerg, "05", STR0009, "", "", "mv_ch5", "C",  6,0,0,"G", "	"                							       ,"JA3",""   ,"","mv_par05")  //"Unidade de?"
PutSx1( cPerg, "06", STR0010, "", "", "mv_ch6", "C",  6,0,0,"G", "'Z' $ mv_par06 .Or. !Vazio() .Or. ExistCpo('JA3')"  ,"JA3",""   ,"","mv_par06")  //"Unidade ate?"
PutSx1( cPerg, "07", STR0011, "", "", "mv_ch7", "C", 10,0,0,"G", " "				                    			   ,"JDV",""   ,"","mv_par07")  //"Oficio de?"
PutSx1( cPerg, "08", STR0012, "", "", "mv_ch8", "C", 10,0,0,"G", "'Z' $ mv_par08 .Or. !Vazio() .Or. ExistCpo('JDV')"  ,"JDV",""   ,"","mv_par08")   //"Oficio ate?"
PutSx1( cPerg, "09", STR0013, "", "", "mv_ch9", "C", 10,0,0,"G", ""                                                   ,"JE4",""   ,"","mv_par09")   //"Lote de?"
PutSx1( cPerg, "10", STR0014, "", "", "mv_cha", "C", 10,0,0,"G", "'Z' $ mv_par10 .Or. !Vazio() .Or. ExistCpo('JE4')"  ,"JE4",""   ,"","mv_par10")   //"Lote ate?"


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
	Return
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter To
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da rotina de armazenamento de dados.				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Processa({||ACATRB265() })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da rotina de impressao do relat¢rio.				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|lEnd| PROCREL265(@lEnd,wnrel,cString)},cTitulo)

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB265³ Autor ³    Carlos Queiroz     ³ Data ³ 04/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gestao Educacional                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACATRB265()

Local cOrder 	:= ""
Local cQuery := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ordenacao                        		  					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cOrder := "JAH.JAH_UNIDAD, JDU.JDU_CURSO, JA2.JA2_NOME"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ordenacao por Unidade, Curso e Nome.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cQuery := " SELECT DISTINCT"
cQuery += " JDU.JDU_NUMRA RA, JDU.JDU_CURSO CURSO, JDU.JDU_OFICIO OFICIO, "
cQuery += " JDU.JDU_LOTE LOTE, JA2.JA2_NOME NOME, JDV.JDV_DEMIS DTEMISSAO, "
cQuery += " JAH.JAH_DESC DESCRICAO, JDV.JDV_CODCON CONTRATO, JAH.JAH_UNIDAD UNIDADE "

cQuery += " From  " + RetSQLName("JDU") + " JDU, " + RetSqlName("JA2") + " JA2, "
cQuery += + RetSQLName("JDV") + " JDV, " + RetSQLName("JA3") + " JA3, "
cQuery += + RetSQLName("JAH") + " JAH, " + RetSQLName("JE4") + " JE4 "

cQuery += " Where JDU.JDU_FILIAL = '" + xFilial("JDU") + "' AND"
cQuery += " JA2.JA2_FILIAL = '" + xFilial("JA2") + "' AND"
cQuery += " JA3.JA3_FILIAL = '" + xFilial("JA3") + "' AND"
cQuery += " JDV.JDV_FILIAL = '" + xFilial("JDV") + "' AND"
cQuery += " JDU.JDU_FILIAL = '" + xFilial("JAH") + "' AND"
cQuery += " JE4.JE4_FILIAL = '" + xFilial("JE4") + "' AND"

cQuery += " JDU.JDU_CURSO  Between '" + mv_par01+ "' and '" + mv_par02+ "' AND"
cQuery += " JDU.JDU_ANOLET Between '" + mv_par03+ "' and '" + mv_par04+ "' AND"
cQuery += " JA3.JA3_CODLOC Between '" + mv_par05+ "' and '" + mv_par06+ "' AND"
cQuery += " JDV.JDV_OFICIO Between '" + mv_par07+ "' and '" + mv_par08+ "' AND"
cQuery += " JDU.JDU_LOTE   Between '" + mv_par09+ "' and '" + mv_par10+ "' AND"

cQuery += " JDU.JDU_NUMRA = JA2.JA2_NUMRA AND JDU.JDU_OFICIO = JDV.JDV_OFICIO AND "
cQuery += " JDU.JDU_CURSO = JAH.JAH_CURSO AND JAH.JAH_UNIDAD = JA3.JA3_CODLOC AND "
cQuery += " JE4.JE4_LOTE = JDU.JDU_LOTE AND JE4.JE4_OFICIO = JDU.JDU_OFICIO AND "
cQuery += " JDU.D_E_L_E_T_ <> '*' AND JA2.D_E_L_E_T_ <> '*' AND JDV.D_E_L_E_T_ <> '*' AND"
cQuery += " JA3.D_E_L_E_T_ <> '*' AND JAH.D_E_L_E_T_ <> '*' AND JE4.D_E_L_E_T_ <> '*' "

cQuery += "	Order by " + cOrder

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "TRB", .T., .T. )

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PROCREL265³ Autor ³     Carlos Queiroz    ³ Data ³ 05/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gestao Educacional                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PROCREL265(lEnd,wnrel,cString)

Local nTipo		 := 0
Local cUnidad 	 := ""  //Unidade do qual pertence o diploma
Local cCurso 	 := ""  //Unidade do qual pertence o diploma
Local nCont 	 := 0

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
if select("TRB") <> 0
	dbSelectArea("TRB")
	dbGoTop()
	SetRegua(RecCount())
EndIf


While TRB->(!Eof())
	IncRegua()
	
	cUnidad := TRB->UNIDADE
	cCurso :=  TRB->CURSO
	li := 80
	
	If lEnd
		li++
		@ PROW()+1,001 PSAY STR0015 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	If li > 55
		If  alltrim(cUnidad) <> alltrim(TRB->UNIDADE)
			(li+=5)
			@ li,000 PSAY __PrtThinLine()
			li++
			@ li,000 PSAY STR0016 +alltrim(TRB->LOTE)+ STR0017 +alltrim(TRB->CONTRATO)+ ;  //"Lote: "###" |Contrato: "
			STR0018 +alltrim(TRB->OFICIO)+  STR0019 +alltrim(TRB->DTEMISSAO) //"  |Oficio: "###"  |Emissao: "
			@ li,000 PSAY __PrtThinLine()
			li++
			@ li,000 PSAY __PrtThinLine()
			li:= 80
			nCont := 0
		EndIf
		
		If li > 55
			Cabec(cTitulo,cabec1,cabec2,nomeprog,cTamanho,IIF(aReturn[4]==1,15,18))
			li := 06
		EndIf
		
		@ li,000 PSAY STR0020 + TRB->DESCRICAO  //"CURSO: "
		li++
		@ li,000 PSAY __PrtThinLine()
		li++
		@ li,000 PSAY STR0021 //"Nome dos alunos                                             Matricula "
		li++
		@ li,000 PSAY __PrtThinLine()
		li++
	Endif
	
	(li+=2)
	nCol := 083
	nResp := 1
	(nCont+=1)
	
	dbSelectArea("TRB")
	
	
	While TRB->(!eof()) .and. cUnidad == TRB->UNIDADE .and. cCurso == TRB->CURSO .AND. li < 50
		nCol := 60
		@ li,000 PSAY ALLTRIM(SUBSTR(TRB->NOME,1,58))
		@ li, (nCol) PSAY TRB->RA
		li++
		TRB->( dbSkip() )
	EndDo
	
	If nCont > 0
		(li:=45)
		
		li++
		If  alltrim(cUnidad) <> alltrim(TRB->UNIDADE) .or. alltrim(cCurso) <> alltrim(TRB->CURSO)
			(li:=54)
			@ li,000 PSAY __PrtThinLine()
			li++
			@ li,000 PSAY STR0016 +alltrim(TRB->LOTE)+ STR0017 +alltrim(TRB->CONTRATO)+ ;  //"Lote: "###" |Contrato: "
			STR0018 +alltrim(TRB->OFICIO)+  STR0019 +ALLTRIM(SUBSTR((TRB->DTEMISSAO),7,2))+"/"+SUBSTR((TRB->DTEMISSAO),5,2)+"/"+SUBSTR((TRB->DTEMISSAO),1,4) //alltrim(TRB->DTEMISSAO) //"  |Oficio: "###"  |Emissao: "
			li++
			@ li,000 PSAY __PrtThinLine()
			
			li:= 55
			nCont := 0
		EndIf
		li++
		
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
dbSelectarea("TRB")
dbCloseArea()

Return Nil
