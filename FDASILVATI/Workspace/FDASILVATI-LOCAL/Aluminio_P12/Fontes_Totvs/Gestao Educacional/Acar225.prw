#INCLUDE "ACAR225.ch"
#INCLUDE "Protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ACAR225   ³ Autor ³ Fabiana Leal          ³ Data ³ 30/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Emite Relacao de Diplomas/Certificados disponiveis         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gestao Educacional                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAR225

Private cCadastro := STR0001 //"Alunos com Diplomas/Certificados Disponíveis"
Private aRotina := { {STR0002,"AxPesqui",0,1} ,; //"Pesquisar"
				     {STR0003,"ACR225REL",0,2} } //"Consultar"

Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock

Private cString := "JDU"

dbSelectArea("JDU")
dbSetOrder(1)

dbSelectArea(cString)

cFiltro := "!Empty( JDU_DDISP )"

dbSetFilter( { || &cFiltro}, cFiltro )

MsFilter( cFiltro )

dbGotop()

mBrowse( 6, 1,22,75,"JDU")

dbClearFilter()
RetIndex("JDU")

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACR225REL º Autor ³ Fabiana Leal       º Data ³  30/06/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Emite Relatorio                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAR225 - Gestao Educacional                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACR225REL

Local cDesc1        := STR0004 //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2        := STR0005 //"de acordo com os parametros informados pelo usuario."
Local cDesc3        := STR0006 //"Diplomas / Certificados Disponíveis"
Local cPict         := ""
Local Titulo       	:= STR0007 //"Consulta de Diplomas / Certificados Disponíveis"
Local nLin         	:= 80
Local Cabec1       	:= STR0008 //"ITEM  NUMERO RA        NOME                                                           CURSO  VERSAO  DESC. CURSO                                                    PER. LETIVO  PERIODO   HABILITACAO  HABILITACAO 2"
Local Cabec2       	:= ""
Local Imprime      	:= .T.
Local aOrd 			:= {}

Private lEnd        := .F.
Private lAbortPrint := .F.
Private cbtxt		:= Space(10)
Private limite     	:= 220
Private tamanho    	:= "G"
Private nomeprog   	:= "ACAR225" 
Private nTipo      	:= 18
Private aReturn    	:= { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey   	:= 0
Private cbcont     	:= 00
Private CONTFL     	:= 01
Private m_pag      	:= 01
Private wnrel      	:= "ACAR225" 
Private cString 	:= "JDU" 
Private cPerg  := "ACR225"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01 - RA De                                  			³
//³ mv_par02 - RA Até                                 			³
//³ mv_par03 - Nome De                                          ³
//³ mv_par04 - Nome Até                                         ³
//³ mv_par05 - Curso Padrão De                                  ³
//³ mv_par06 - Curso Padrão Até                                 ³	
//³ mv_par07 - Período Letivo De                                ³
//³ mv_par08 - Periodo Letivo Até                               ³
//³ mv_par09 - Período De                                		³
//³ mv_par10 - Periodo Até                                		³
//³ mv_par11 - Habilitação De                                   ³
//³ mv_par12 - Habilitação Até                                  ³
//³ mv_par13 - Habilitação 2 De                                 ³
//³ mv_par14 - Habilitação 2 Até                                ³
//³ mv_par15 - Ano De                                           ³
//³ mv_par16 - Ano Até                                          ³
//³ mv_par17 - Unidade De                                       ³
//³ mv_par18 - Unidade Até                                      ³
//³ mv_par19 - Turno De                                         ³
//³ mv_par20 - Turno Até                                        ³
//³ mv_par21 - Oficio De                                        ³
//³ mv_par22 - Oficio Ate                                       ³
//³ mv_par23 - Lote De                                          ³
//³ mv_par24 - Lote Ate                                         ³
//³ mv_par25 - Registro De                                      ³
//³ mv_par26 - Registro Ate                                     ³
//³ mv_par27 - Dt. Diponível De                                 ³
//³ mv_par28 - Dt. Diponível Ate                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

AjustaSx1(cPerg)

If !Pergunte(cPerg, .T.)
	Return Nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel := SetPrint(cString,NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return Nil
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return Nil
Endif

nTipo := If(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  30/06/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ ACAR225 - Gestao Educacional                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
			
	cQuery := " SELECT JDU.JDU_ITEM, JDU.JDU_NUMRA, JA2.JA2_NOME, JDU.JDU_CURSO, JDU.JDU_VERSAO, JAH.JAH_DESC, JDU.JDU_PERLET, JDU.JDU_PERIOD, JDU.JDU_HABILI, JDU.JDU_HABIL2 "
	cQuery += "	FROM " + RetSqlName("JDU") + " JDU "
	cQuery += "	    INNER JOIN " + RetSqlName("JAH") + " JAH "
	cQuery += "	        ON JAH.JAH_CURSO = JDU.JDU_CURSO AND JAH.JAH_VERSAO = JDU.JDU_VERSAO "
	cQuery += "	    INNER JOIN " + RetSqlName("JA3") + " JA3 "
	cQuery += "	        ON JA3.JA3_CODLOC = JAH.JAH_UNIDAD "
	cQuery += "	    INNER JOIN " + RetSqlName("SX5") + " X5 "
	cQuery += "	        ON X5.X5_CHAVE = JAH_TURNO AND X5.X5_TABELA = 'F5' "	
	cQuery += "	    INNER JOIN " + RetSqlName("JBE") + " JBE "
	cQuery += "	        ON JBE.JBE_NUMRA = JDU.JDU_NUMRA AND JBE.JBE_CODCUR = JAH.JAH_CODIGO AND JBE.JBE_PERLET = JDU.JDU_PERLET "
	cQuery += "	    INNER JOIN " + RetSqlName("JA2") + " JA2 "
	cQuery += "	        ON JA2.JA2_NUMRA = JDU.JDU_NUMRA "
	cQuery += "	    LEFT OUTER JOIN " + RetSqlName("JDK") + " JDK "
	cQuery += "	        ON JDK.JDK_CODIGO = JDU.JDU_HABILI AND JDK.JDK_FILIAL = '" + xFilial("JDK") + "' AND JDK.D_E_L_E_T_ = ' '  "
	cQuery += "	    LEFT OUTER JOIN " + RetSqlName("JDK") + " JDK2 "
	cQuery += "	        ON JDK2.JDK_CODIGO = JDU.JDU_HABIL2 AND JDK2.JDK_FILIAL = '" + xFilial("JDK") + "' AND JDK2.D_E_L_E_T_ = ' ' "
	cQuery += "	WHERE "
	cQuery += "	    JDU.JDU_NUMRA BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' "
	cQuery += "	    AND JA2.JA2_NOME BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' "
	cQuery += "	    AND JDU.JDU_CURSO BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' "
	cQuery += "	    AND JDU.JDU_PERLET BETWEEN '" + mv_par07 + "' AND '" + mv_par08 + "' "
	cQuery += "	    AND JDU.JDU_PERIOD BETWEEN '" + mv_par09 + "' AND '" + mv_par10 + "' "
	cQuery += "	    AND JDU.JDU_HABILI BETWEEN '" + mv_par11 + "' AND '" + mv_par12 + "' "
	cQuery += "	    AND JDU.JDU_HABIL2 BETWEEN '" + mv_par13 + "' AND '" + mv_par14 + "' "
	cQuery += "	    AND JDU.JDU_ANOLET BETWEEN '" + mv_par15 + "' AND '" + mv_par16 + "' "
	cQuery += "	    AND JA3.JA3_CODLOC BETWEEN '" + mv_par17 + "' AND '" + mv_par18 + "' "
	cQuery += "	    AND X5.X5_CHAVE BETWEEN '" + mv_par19 + "' AND '" + mv_par20 + "' " 	
	cQuery += "	    AND JDU.JDU_OFICIO BETWEEN '" + mv_par21 + "' AND '" + mv_par22 + "' " 	
	cQuery += "	    AND JDU.JDU_LOTE BETWEEN '" + mv_par23 + "' AND '" + mv_par24 + "' " 	
	cQuery += "	    AND JDU.JDU_REGIST BETWEEN '" + mv_par25 + "' AND '" + mv_par26 + "' " 	
	cQuery += "	    AND JDU.JDU_DDISP >= " + ValToSql(mv_par27) + " " 
	cQuery += "	    AND JDU.JDU_DDISP <= " +  ValToSql(mv_par28) + " "
	cQuery += "   	AND JDU.JDU_DDISP <> '' "
	cQuery += "   	AND JBE.JBE_ATIVO = '5' "
	cQuery += "   	AND JDU.JDU_FILIAL = '" + xFilial("JDU") + "' "
	cQuery += "   	AND JAH.JAH_FILIAL = '" + xFilial("JAH") + "' "
	cQuery += "   	AND JA3.JA3_FILIAL = '" + xFilial("JA3") + "' "
	cQuery += "   	AND X5.X5_FILIAL = '"   + xFilial("X5")  + "' "
	cQuery += "   	AND JBE.JBE_FILIAL = '" + xFilial("JBE") + "' "   
	cQuery += "   	AND JA2.JA2_FILIAL = '" + xFilial("JA2") + "' "   
	cQuery += "	    AND JDU.D_E_L_E_T_ = ' ' AND JAH.D_E_L_E_T_ = ' ' AND JA3.D_E_L_E_T_ = ' ' AND X5.D_E_L_E_T_ = ' ' AND JBE.D_E_L_E_T_ = ' ' AND JA2.D_E_L_E_T_ = ' ' "
	cQuery += " ORDER BY JDU.JDU_NUMRA, JDU.JDU_CURSO "

	cQuery := ChangeQuery(cQuery)	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TMP", .F., .T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posicionamento do primeiro registro e loop principal. Pode-se criar ³
//³ a logica da seguinte maneira: Posiciona-se na filial corrente e pro ³
//³ cessa enquanto a filial do registro for a filial corrente. Por exem ³
//³ plo, substitua o dbGoTop() e o While !EOF() abaixo pela sintaxe:    ³
//³                                                                     ³
//³ dbSeek(xFilial())                                                   ³
//³ While !EOF() .And. xFilial() == A1_FILIAL                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

TMP->(dbGoTop())
While TMP->(!EOF())

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica o cancelamento pelo usuario...                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   If lAbortPrint
      @nLin,00 PSAY STR0009 //"*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Impressao do cabecalho do relatorio. . .                            ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := 8
   Endif
//				 0         1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16        17        18        19        20        21        22
//        		 01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
//				"ITEM  NUMERO RA        NOME                                                           CURSO  VERSAO  DESC. CURSO                                                    PER. LETIVO  PERIODO   HABILITACAO  HABILITACAO 2"
	
   // Logica da impressao do programa...
   @nLin,00 PSAY TMP->JDU_ITEM
   @nLin,06 PSAY TMP->JDU_NUMRA
   @nLin,23 PSAY TMP->JA2_NOME
   @nLin,86 PSAY TMP->JDU_CURSO
   @nLin,94 PSAY TMP->JDU_VERSAO
   @nLin,101 PSAY TMP->JAH_DESC
   @nLin,164 PSAY TMP->JDU_PERLET
   @nLin,177 PSAY TMP->JDU_PERIOD
   @nLin,187 PSAY TMP->JDU_HABILI
   @nLin,200 PSAY TMP->JDU_HABIL2

   nLin := nLin + 1 // Avanca a linha de impressao

   TMP->(dbSkip()) // Avanca o ponteiro do registro no arquivo
EndDo

TMP->(dbCloseArea()) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³AjustaSX1 ³ Autor ³Fabiana Leal           ³ Data ³30/06/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta perguntas no SX1.                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function AjustaSx1(cPerg)

PutSx1(cPerg,"01",STR0010 	," "," ","mv_ch1" ,"C",15,0,0,"G","Vazio() .OR. ExistCpo('JA2')"         ,"JA2" ,,,"mv_par01")  //"Ra De"
PutSx1(cPerg,"02",STR0011 	," "," ","mv_ch2" ,"C",15,0,0,"G","'Z' $ MV_PAR02 .OR. ExistCpo('JA2')"  ,"JA2" ,,,"mv_par02")    //"Ra Até"
PutSx1(cPerg,"03",STR0012 	," "," ","mv_ch3" ,"C",60,0,0,"G",""         							  ,""    ,,,"mv_par03")  //"Nome De"
PutSx1(cPerg,"04",STR0013 	," "," ","mv_ch4" ,"C",60,0,0,"G","'Z' $ MV_PAR04 .OR. naovazio"         ,""    ,,,"mv_par04")    //"Nome Até"
PutSx1(cPerg,"05",STR0014 	," "," ","mv_ch5" ,"C",06,0,0,"G","Vazio() .OR. ExistCpo('JAF')"         ,"JAF" ,,,"mv_par05")  //"Curso Padrão De"
PutSx1(cPerg,"06",STR0015 	," "," ","mv_ch6" ,"C",06,0,0,"G","'Z' $ MV_PAR06 .OR. ExistCpo('JAF')"  ,"JAF" ,,,"mv_par06")    //"Curso Padrão Até"
PutSx1(cPerg,"07",STR0016 	," "," ","mv_ch7" ,"C",02,0,0,"G",""                                     ,""    ,,,"mv_par07")  //"Período Letivo De"
PutSx1(cPerg,"08",STR0017 	," "," ","mv_ch8" ,"C",02,0,0,"G","'Z' $ MV_PAR08 .OR. naovazio"         ,""    ,,,"mv_par08")  //"Periodo Letivo Até"
PutSx1(cPerg,"09",STR0018   ," "," ","mv_ch9" ,"C",02,0,0,"G",""                                     ,""    ,,,"mv_par09")  //"Período De"
PutSx1(cPerg,"10",STR0019   ," "," ","mv_cha" ,"C",02,0,0,"G","'Z' $ MV_PAR10 .OR. naovazio"         ,""    ,,,"mv_par10")  //"Periodo Até"
PutSx1(cPerg,"11",STR0020 	," "," ","mv_chb" ,"C",06,0,0,"G","Vazio() .OR. ExistCpo('JDK')"         ,"J50" ,,,"mv_par11")  //"Habilitação De"
PutSx1(cPerg,"12",STR0021 	," "," ","mv_chc" ,"C",06,0,0,"G","'Z' $ MV_PAR12 .OR. ExistCpo('JDK')"  ,"J50" ,,,"mv_par12")  //"Habilitação Até"
PutSx1(cPerg,"13",STR0022 	," "," ","mv_chd" ,"C",06,0,0,"G","Vazio() .OR. ExistCpo('JDK')"         ,"J50" ,,,"mv_par13")  //"Habilitação 2 De"
PutSx1(cPerg,"14",STR0023 	," "," ","mv_che" ,"C",06,0,0,"G","'Z' $ MV_PAR14 .OR. ExistCpo('JDK')"  ,"J50" ,,,"mv_par14")  //"Habilitação 2 Até"
PutSx1(cPerg,"15",STR0024 	," "," ","mv_chf" ,"C",04,0,0,"G",""                                     ,""    ,,,"mv_par15")  //"Ano De"
PutSx1(cPerg,"16",STR0025 	," "," ","mv_chg" ,"C",04,0,0,"G","'Z' $ MV_PAR16 .OR. naovazio"         ,""    ,,,"mv_par16")  //"Ano Até"
PutSx1(cPerg,"17",STR0026 	," "," ","mv_chh" ,"C",06,0,0,"G","Vazio() .OR. ExistCpo('JA3')"         ,"JA3" ,,,"mv_par17")  //"Unidade De"
PutSx1(cPerg,"18",STR0027 	," "," ","mv_chi" ,"C",06,0,0,"G","'Z' $ MV_PAR18 .OR. ExistCpo('JA3')"  ,"JA3" ,,,"mv_par18") //"Unidade Até"
PutSx1(cPerg,"19",STR0028 	," "," ","mv_chj" ,"C",03,0,0,"G",""                                     ,""    ,,,"mv_par19")  //"Turno De"
PutSx1(cPerg,"20",STR0029 	," "," ","mv_chk" ,"C",03,0,0,"G","'Z' $ MV_PAR20 .OR. naovazio"         ,""    ,,,"mv_par20")  //"Turno Até"
PutSx1(cPerg,"21",STR0030 	," "," ","mv_chl" ,"C",10,0,0,"G","Vazio() .OR. ExistCpo('JDV')"         ,"JDV" ,,,"mv_par21")  //"Ofício De"
PutSx1(cPerg,"22",STR0031 	," "," ","mv_chm" ,"C",10,0,0,"G","'Z' $ MV_PAR22 .OR. naovazio"         ,"JDV" ,,,"mv_par22")  //"Ofício Até"
PutSx1(cPerg,"23",STR0032 	," "," ","mv_chn" ,"C",10,0,0,"G","Vazio() .OR. ExistCpo('JDV')"         ,"JDV" ,,,"mv_par23")  //"Lote De"
PutSx1(cPerg,"24",STR0033 	," "," ","mv_cho" ,"C",10,0,0,"G","'Z' $ MV_PAR24 .OR. naovazio"         ,"JDV" ,,,"mv_par24")  //"Lote Até"
PutSx1(cPerg,"25",STR0034 	," "," ","mv_chp" ,"C",16,0,0,"G",""                                     ,""    ,,,"mv_par25")  //"Registro De"
PutSx1(cPerg,"26",STR0035 	," "," ","mv_chq" ,"C",16,0,0,"G","'Z' $ MV_PAR26 .OR. naovazio"         ,""    ,,,"mv_par26") //"Registro Até"
PutSx1(cPerg,"27",STR0036 	," "," ","mv_chr" ,"D",08,0,0,"G","naovazio"                             ,""    ,,,"mv_par27") //"Dt. Disponível De"
PutSx1(cPerg,"28",STR0037 	," "," ","mv_chs" ,"D",08,0,0,"G","naovazio"                             ,""    ,,,"mv_par28") //"Dt. Disponível Até"
	
Return Nil
