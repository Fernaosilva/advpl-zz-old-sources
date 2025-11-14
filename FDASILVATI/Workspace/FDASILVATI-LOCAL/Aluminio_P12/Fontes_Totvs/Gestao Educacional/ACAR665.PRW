#INCLUDE "ACAR665.CH"
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR665	³ Autor ³ Fernando Gomes C. Jr. ³ Data ³ 21/09/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite a listagem de alunos por servicos cadastrados no     ³±±
±±³          ³ plano de pagamento                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Especifico Academico 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAR665()
Local cString	   := "JIG"
Local wnrel		   := "ACAR665"
Local cDesc1	   := STR0002 //"Emite a lista de alunos cadastrados por codigo de servico"
Local cDesc2	   := ""
Local cDesc3       := ""
Private titulo	   := STR0001  //"Servico"
Private nLastKey   := 0
Private aReturn    := { STR0003, 1,STR0004, 2, 2, 1, "",1 } //"Zebrado"###"Administracao"
Private cPerg      := "ACR665"
Private nomeprog   := "ACAR665"			
Private _cTamanho  := "M"
Private _cArqTmp   := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

AjustaSX1( cPerg )
AjustaSxb()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros  					  	 ³
//³                                                              ³
//³ mv_par01  // Curso Vigente de                                ³
//³ mv_par02  // Curso Vigente ate                               ³
//³ mv_par03  // Ano Letivo de                                   ³
//³ mv_par04  // Ano Letivo ate                                  ³
//³ mv_par05  // Periodo do Ano de                               ³
//³ mv_par06  // Periodo do Ano ate                              ³
//³ mv_par07  // Periodo Letivo de                               ³
//³ mv_par08  // Periodo Letivo ate                              ³
//³ mv_par09  // Numero do RA de                                 ³
//³ mv_par10  // Numero do RA ate                                ³
//³ mv_par11  // Servico de                                      ³
//³ mv_par12  // Servico ate                                     ³
//³ mv_par13  // Forma de Pagamento de                           ³
//³ mv_par14  // Forma de Pagamento ate                          ³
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
Processa({||ACATRB665() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd| PROCREL665(@lEnd,wnrel,cString)},Titulo)

DbSelectArea( "JA2" )
RetIndex("JA2")
DbSelectArea("JIG")
RetIndex("JIG")
DbSelectArea("JBE")
RetIndex("JBE")
DbSelectArea( "JF6" )
RetIndex("JF6")
DbSelectArea( "JIE" )
RetIndex("JIE")

Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB665³ Autor ³Fernando Gomes Cruz Jr.³ Data ³ 21/09/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e realiza o Tratamento dos dados.	    	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ Especifico Academico                  				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ACATRB665()

Local cQuery     := ""

cQuery := " SELECT   JIG_CODSER SERVICO ,JIG_CODFOR PLANO_PAG ,JF6_DESFOR DESCRI_PAG ,JIE_NUMRA RA , "
cQuery += "          JA2_NOME NOME ,JA2_CPF CPF ,JIG_CODCUR CURSO,JBE_PERLET PERLET ,JBE_HABILI HABILI, "
cQuery += "          JBE_SITUAC SITUACAO, JBE_TURMA TURMA "
cQuery += " FROM     "+RetSQLName("JIG")+" JIG,"+RetSQLName("JF6")+" JF6,"+RetSQLName("JIE")+" JIE, "
cQuery += "          "+RetSQLName("JA2")+" JA2,"+RetSQLName("JBE")+" JBE "
cQuery += " WHERE    JIG.JIG_FILIAL = '" + xFilial("JIG") +"' AND "
cQuery += " 		 JF6.JF6_FILIAL = '" + xFilial("JF6") +"' AND "
cQuery += " 		 JIE.JIE_FILIAL = '" + xFilial("JIE") +"' AND "	
cQuery += " 	 	 JBE.JBE_FILIAL = '" + xFilial("JBE") +"' AND "
cQuery += " 		 JA2.JA2_FILIAL = '" + xFilial("JA2") +"' AND "
cQuery += " 	     JIG.JIG_CODFOR = JF6.JF6_CODFOR AND     "
cQuery += " 	     JIG.JIG_CODPLA = JIE.JIE_CODPLA AND     "
cQuery += " 	     JIG.JIG_CODCUR = JBE.JBE_CODCUR AND     "
cQuery += " 	     JIG.JIG_PERLET = JBE.JBE_PERLET AND     "
cQuery += " 	     JIE.JIE_NUMRA  = JA2.JA2_NUMRA  AND     "
cQuery += " 	     JBE.JBE_CODCUR	  BETWEEN '" + MV_PAR01+ "' AND '" + MV_PAR02+ "' AND "
cQuery += " 	     JBE.JBE_PERLET   BETWEEN '" + MV_PAR03+ "' AND '" + MV_PAR04+ "' AND "
cQuery += " 	     JBE.JBE_ANOLET   BETWEEN '" + MV_PAR05+ "' AND '" + MV_PAR06+ "' AND "
cQuery += " 	     JBE.JBE_PERIOD   BETWEEN '" + MV_PAR07+ "' AND '" + MV_PAR08+ "' AND "
cQuery += " 	     JA2.JA2_NUMRA    BETWEEN '" + MV_PAR09+ "' AND '" + MV_PAR10+ "' AND "
cQuery += " 	     JIG.JIG_CODSER   BETWEEN '" + MV_PAR11+ "' AND '" + MV_PAR12+ "' AND "
cQuery += " 	     JIG.JIG_CODFOR   BETWEEN '" + MV_PAR13+ "' AND '" + MV_PAR14+ "' AND "
cQuery += " 	     JIG.D_E_L_E_T_ <> '*' AND "
cQuery += " 	     JF6.D_E_L_E_T_ <> '*' AND "
cQuery += " 	     JIE.D_E_L_E_T_ <> '*' AND "
cQuery += " 	     JBE.D_E_L_E_T_ <> '*' AND "
cQuery += " 	     JA2.D_E_L_E_T_ <> '*' AND "
cQuery += " 	     JBE_ATIVO = '1' "
cQuery += " GROUP BY JIG_CODSER, JIG_CODFOR, JF6_DESFOR, JIE_NUMRA, JA2_NOME, JA2_CPF, JIG_CODCUR, JBE_PERLET, "
cQuery += "          JBE_HABILI, JBE_SITUAC, JBE_TURMA "
cQuery += " ORDER BY JIG_CODSER, JIG_CODFOR, JF6_DESFOR, JIE_NUMRA, JA2_NOME, JA2_CPF, JIG_CODCUR, JBE_PERLET, "
cQuery += "          JBE_HABILI, JBE_SITUAC, JBE_TURMA "

cQuery := ChangeQuery(cQuery)


dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)
TcSetField("TRB", "SERVICO", "C", 5, 0)	

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³PROCREL665³ Autor ³ Fernando G. Cruz Jr.  ³ Data ³ 24/09/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada do Relatorio 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso 	 ³ PADRAO											     	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PROCREL665(lEnd,wnrel,cString)
Local nTipo		:= 0
Local cServico	:= ""
Local cPlano	:= ""
Local nCont		:= 0     //Contador de registros
Local nX		:= 0     //Variavel auxiliar para exibir o contador de alunos por curso
Local cabec1	:= " "
Local cabec2	:= " "
Local aSx3Box	:= {}
Local cSituac	:= ""
Local cDescServ := ""
Local CbCont
Local cNumRa, cCurso, cPerlet, cHabil, cTurma, cAtivo, cSituacao := ""
Local lRet      := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo   := IIF(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Contadores de linha e pagina								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
li      := 80
m_pag   := 1
cbTxt	:= Space(10)
cbCont	:= 00

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis para controlar cursor de progressao     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")
dbGoTop()
SetRegua(RecCount())

While !Eof()
	IncRegua()
	
	If lEnd
		@Prow()+1,001 PSAY STR0030 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf
     
    cNumRA    := TRB->RA
    cCurso    := TRB->CURSO
    cPerlet   := TRB->PERLET
    cHabil    := TRB->HABILI
    cTurma    := TRB->TURMA
    cAtivo    := ""
    cSituacao := ""
    
	dbSelectArea("JBE")
	JBE->( dbSetOrder(1) ) //ORDEM: JBE_FILIAL+JBE_NUMRA+JBE_CODCUR+JBE_PERLET+JBE_HABILI+JBE_TURMA  
	If JBE->( dbSeek( xFilial("JBE") + cNumRA + cCurso + cPerlet + chabil + cTurma ) )
		cAtivo    := JBE_ATIVO
		cSituacao := JBE_SITUAC
	Endif
		
	dbSelectArea("TRB")		
    If cAtivo = "1" .And. cSituacao = "2"
    	lRet := .T.
    Elseif cAtivo = "2" .And. cSituacao = "1"
    	lRet := .T.
    Else
    	lRet := .F.
    EndIf
	
	If lRet     
		If cServico  <> TRB->SERVICO .Or. cPlano <> TRB->PLANO_PAG 
			If !Empty(cServico)
				li+=2
				@ li,081 PSAY STR0027 + Alltrim(Str(nX))
			EndIf
			cServico  := TRB->SERVICO
			cPlano    := TRB->PLANO_PAG 
			cDescServ := Alltrim( Posicione("JI7",1,xFilial("JI7")+cServico,"JI7_DESSER") )
			nX        := 0
			li        := 80
		EndIf
	
		If li > 55
			Cabec(titulo,cabec1,cabec2,nomeprog,_cTamanho,IIF(aReturn[4]==1,15,18))
			li := 06
			@ li,035 PSAY STR0001+ STR0027 + AllTrim(mv_par11) + STR0028 + AllTrim(mv_par12)
			li+=3
			@ li,000 PSAY __PrtThinLine()
			li+=1
			@ li,000 PSAY OemToAnsi(STR0029) + TRB->SERVICO + " - " + cDescServ
			li+=1
			@ li,000 PSAY STR0009 + TRB->PLANO_PAG + " - " + TRB->DESCRI_PAG
			li+=1
			@ li,000 PSAY __PrtThinLine()
			li+=2
			@ li,000 PSAY STR0010
			li+=2
		Endif
	
		cSituac     := Posicione("JC7",1,xFilial("JC7") + TRB->RA + TRB->CURSO + TRB->PERLET + TRB->HABILI,"JC7_SITUAC") 	
		aSx3Box     := RetSx3Box( Posicione("SX3", 2, "JC7_SITUAC", "X3CBox()" ),,, 1 )
		cFolderName := Upper(AllTrim( aSx3Box[Ascan( aSx3Box, { |aBox| aBox[2] = cSituac } )][3] ))
		cFolderName := Iif(Empty(cFolderName), " ", Left(cFolderName,23))
	
		@ li,000 PSAY TRB->RA
		@ li,019 PSAY TRB->NOME
		@ li,060 PSAY TRB->CPF
		@ li,080 PSAY TRB->CURSO
		@ li,088 PSAY TRB->PERLET
		@ li,105 PSAY TRB->HABILI
		@ li,123 PSAY cFolderName  // Situacao do aluno
	
		li++
		nCont+=1
		nX+=1
	EndIf

	dbSkip()

EndDo

li+=2
@ li,081 PSAY STR0025 + Alltrim(Str(nX))
li+=2
@ li,000 PSAY __PrtThinLine()
li++
@ li,081 PSAY STR0026 + Alltrim(Str(nCont))

If li != 80
	roda(CbCont,cbtxt,_cTamanho)
EndIf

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

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³AjustaSX1 ³ Autor ³Fernando G. Cruz Jr.   | Data ³24/09/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta perguntas no SX1.                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSx1(cPerg) 

PutSx1(cPerg,"01",STR0011," "," ","mv_ch1" ,"C",06,0,0,"G","Vazio() .OR. ExistCpo('JAH')"         ,"J99" ,,,"MV_PAR01") 
PutSx1(cPerg,"02",STR0012," "," ","mv_ch2" ,"C",06,0,0,"G","'Z' $ MV_PAR02 .OR. ExistCpo('JAH')"  ,"J99" ,,,"MV_PAR02")   
PutSx1(cPerg,"07",STR0013," "," ","mv_ch3" ,"C",04,0,0,"G",""                                     ,""    ,,,"MV_PAR03") 
PutSx1(cPerg,"08",STR0014," "," ","mv_ch4" ,"C",04,0,0,"G","'Z' $ MV_PAR04 .OR. naovazio"         ,""    ,,,"MV_PAR04") 
PutSx1(cPerg,"05",STR0015," "," ","mv_ch5" ,"C",02,0,0,"G",""                                     ,""    ,,,"MV_PAR05") 
PutSx1(cPerg,"06",STR0016," "," ","mv_ch6" ,"C",02,0,0,"G","'Z' $ MV_PAR06 .OR. naovazio"         ,""    ,,,"MV_PAR06") 
PutSx1(cPerg,"03",STR0017," "," ","mv_ch7" ,"C",02,0,0,"G",""                                     ,""    ,,,"MV_PAR07") 
PutSx1(cPerg,"04",STR0018," "," ","mv_ch8" ,"C",02,0,0,"G","'Z' $ MV_PAR08 .OR. naovazio"         ,""    ,,,"MV_PAR08") 
PutSx1(cPerg,"09",STR0019," "," ","mv_ch9" ,"C",15,0,0,"G","Vazio() .OR. Existcpo('JA2')"         ,"JA2" ,,,"MV_PAR09") 
PutSx1(cPerg,"10",STR0020," "," ","mv_cha" ,"C",15,0,0,"G","'Z' $ MV_PAR10 .or. ExistCpo('JA2')"  ,"JA2" ,,,"MV_PAR10")
PutSx1(cPerg,"11",STR0021," "," ","mv_chb" ,"C",03,0,0,"G","Vazio() .OR. ExistCpo('JI7')"         ,"JI7" ,,,"MV_PAR11") 
PutSx1(cPerg,"12",STR0022," "," ","mv_chc" ,"C",03,0,0,"G","'Z' $ MV_PAR12 .OR. ExistCpo('JI7')"  ,"JI7" ,,,"MV_PAR12") 
PutSx1(cPerg,"13",STR0023," "," ","mv_chd" ,"C",06,0,0,"G","Vazio() .OR. ExistCpo('JF6')"         ,"J89" ,,,"MV_PAR13") 
PutSx1(cPerg,"14",STR0024," "," ","mv_che" ,"C",06,0,0,"G","'Z' $ MV_PAR14 .OR. ExistCpo('JF6')"  ,"J89" ,,,"MV_PAR14") 
	
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³AjustaSXB ³ Autor ³Fernando G. Cruz Jr.   | Data ³24/09/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta consultas no SXB.                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSxb() 

SXB->( dbSetOrder(1) )
If SXB->( !dbSeek( "J89" ) )
	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:= "J89"
	SXB->XB_TIPO	:= "1"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA	:= "DB"
	SXB->XB_DESCRI	:= "FORMA DE PAGAMENTO"
	SXB->XB_DESCSPA	:= "FORMA DE PAGAMENTO"
	SXB->XB_DESCENG	:= "FORMA DE PAGAMENTO"
	SXB->XB_CONTEM	:= "JF6"
	SXB->XB_WCONTEM	:= ""
	SXB->( msUnlock() )

	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:= "J89"
	SXB->XB_TIPO	:= "2"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA	:= "01"
	SXB->XB_DESCRI	:= "Codigo da Forma"
	SXB->XB_DESCSPA	:= "Codigo da Forma"
	SXB->XB_DESCENG	:= "Codigo da Forma"
	SXB->XB_CONTEM	:= ""
	SXB->XB_WCONTEM	:= ""
	SXB->( msUnlock() )
	
	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:= "J89"
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA	:= "01"
	SXB->XB_DESCRI	:= "Codigo"
	SXB->XB_DESCSPA	:= "Codigo"
	SXB->XB_DESCENG	:= "Codigo"
	SXB->XB_CONTEM	:= "JF6_CODFOR"
	SXB->XB_WCONTEM	:= ""
	SXB->( msUnlock() )
	
	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:= "J89"
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA	:= "02"
	SXB->XB_DESCRI	:= "Descricao"
	SXB->XB_DESCSPA	:= "Descricao"
	SXB->XB_DESCENG	:= "Descricao"
	SXB->XB_CONTEM	:= "JF6_DESFOR"
	SXB->XB_WCONTEM	:= ""
	SXB->( msUnlock() )
	
	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:= "J89"
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA	:= "03"
	SXB->XB_DESCRI	:= "Servico"
	SXB->XB_DESCSPA	:= "Servico"
	SXB->XB_DESCENG	:= "Servico"
	SXB->XB_CONTEM	:= "JF6_CODSER"
	SXB->XB_WCONTEM	:= ""
	SXB->( msUnlock() )
	
	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:= "J89"
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA	:= ""
	SXB->XB_DESCRI	:= ""
	SXB->XB_DESCSPA	:= ""
	SXB->XB_DESCENG	:= ""
	SXB->XB_CONTEM	:= "JF6->JF6_CODFOR"
	SXB->XB_WCONTEM	:= ""
	SXB->( msUnlock() )
				
Endif
     

If SXB->( !dbSeek( "J99" ) )
	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:= "J99"
	SXB->XB_TIPO	:= "1"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA	:= "DB"
	SXB->XB_DESCRI	:= "CURSO VIGENTE"
	SXB->XB_DESCSPA	:= "CURSO VIGENTE"
	SXB->XB_DESCENG	:= "CURSO VIGENTE"
	SXB->XB_CONTEM	:= "JAH"
	SXB->XB_WCONTEM	:= ""
	SXB->( msUnlock() )

	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:= "J99"
	SXB->XB_TIPO	:= "2"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA	:= "01"
	SXB->XB_DESCRI	:= "Curso Vigente"
	SXB->XB_DESCSPA	:= "Curso Vigente"
	SXB->XB_DESCENG	:= "Curso Vigente"
	SXB->XB_CONTEM	:= ""
	SXB->XB_WCONTEM	:= ""
	SXB->( msUnlock() )
	
	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:= "J99"
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA	:= "01"
	SXB->XB_DESCRI	:= "Curso"
	SXB->XB_DESCSPA	:= "Curso"
	SXB->XB_DESCENG	:= "Curso"
	SXB->XB_CONTEM	:= "JAH_CURSO"
	SXB->XB_WCONTEM	:= ""
	SXB->( msUnlock() )
	
	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:= "J99"
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA	:= "02"
	SXB->XB_DESCRI	:= "Versao Curso"
	SXB->XB_DESCSPA	:= "Versao Curso"
	SXB->XB_DESCENG	:= "Versao Curso"
	SXB->XB_CONTEM	:= "JAH_VERSAO"
	SXB->XB_WCONTEM	:= ""
	SXB->( msUnlock() )
	
	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:= "J99"
	SXB->XB_TIPO	:= "4"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA	:= "03"
	SXB->XB_DESCRI	:= "Curso Vigente"
	SXB->XB_DESCSPA	:= "Curso Vigente"
	SXB->XB_DESCENG	:= "Curso Vigente"
	SXB->XB_CONTEM	:= "JAH_CODIGO"
	SXB->XB_WCONTEM	:= ""
	SXB->( msUnlock() )
	
	RecLock("SXB", .T.)
	SXB->XB_ALIAS	:= "J99"
	SXB->XB_TIPO	:= "5"
	SXB->XB_SEQ		:= "01"
	SXB->XB_COLUNA	:= ""
	SXB->XB_DESCRI	:= ""
	SXB->XB_DESCSPA	:= ""
	SXB->XB_DESCENG	:= ""
	SXB->XB_CONTEM	:= "JAH->JAH_CODIGO"
	SXB->XB_WCONTEM	:= ""
	SXB->( msUnlock() )
				
Endif
Return
