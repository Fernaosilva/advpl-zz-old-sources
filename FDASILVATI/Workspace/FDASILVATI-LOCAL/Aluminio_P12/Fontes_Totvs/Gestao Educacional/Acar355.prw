#INCLUDE "ACAR355.ch"
#INCLUDE "Protheus.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ACAR355   º Autor ³ Fabiana Leal       º Data ³  01/07/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Emissão da Ata para Assinatura.                            º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function ACAR355


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDesc1         := ""
Local cDesc2         := ""
Local cDesc3         := ""
Local cPict          := ""
Local titulo       := ""
Local nLin         := 80

Local Cabec1       := ""
Local Cabec2       := ""
Local imprime      := .T.
Local aOrd := {}
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private cbtxt      := Space(10)
Private limite           := 80
Private tamanho          := "P"
Private nomeprog         := "ACAR355" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo            := 18
Private aReturn          := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey        := 0
Private cbcont     := 00
Private CONTFL     := 01
Private m_pag      := 01
Private wnrel      := "ACAR355" // Coloque aqui o nome do arquivo usado para impressao em disco

Private cString := "JDU"

//dbSelectArea("JDU")
//dbSetOrder(1)

Private cPerg  := "ACR355"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ mv_par01 - Curso Padrão De                                  ³
//³ mv_par02 - Curso Padrão Até                                 ³	
//³ mv_par03 - Período Letivo De                                ³
//³ mv_par04 - Periodo Letivo Até                               ³
//³ mv_par05 - Período De                                		³
//³ mv_par06 - Periodo Até                                		³
//³ mv_par07 - Habilitação De                                   ³
//³ mv_par08 - Habilitação Até                                  ³
//³ mv_par09 - Habilitação 2 De                                 ³
//³ mv_par10 - Habilitação 2 Até                                ³
//³ mv_par11 - Ano De                                           ³
//³ mv_par12 - Ano Até                                          ³
//³ mv_par13 - Unidade De                                       ³
//³ mv_par14 - Unidade Até                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

AjustaSx1(cPerg)

If !Pergunte(cPerg, .T.)
	Return NIL
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel := SetPrint(cString,NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrd,.T.,Tamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  01/07/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local cUnidade := ""
Local cCurso := ""
Local cCoor := ""
Local lPrim := .T.

	cQuery := " SELECT JA3_CODLOC, JA3_DESLOC, JAH_CURSO, JAH_DESC, JAJ_CODCOO, RA_NOME, JA2_NOME, SYP.YP_TEXTO "
	cQuery += "	FROM " + RetSqlName("JDU") + " JDU "
	cQuery += "	    INNER JOIN " + RetSqlName("JAH") + " JAH "
	cQuery += "	        ON JAH.JAH_CURSO = JDU.JDU_CURSO AND JAH.JAH_VERSAO = JDU.JDU_VERSAO "
	cQuery += "	    INNER JOIN " + RetSqlName("JA3") + " JA3 "
	cQuery += "	        ON JA3.JA3_CODLOC = JAH.JAH_UNIDAD "
	cQuery += "	    INNER JOIN " + RetSqlName("SX5") + " X5 "
	cQuery += "	        ON X5.X5_CHAVE = JAH_GRUPO AND X5.X5_TABELA = 'FC' "	
	cQuery += "	    INNER JOIN " + RetSqlName("JBE") + " JBE "
	cQuery += "	        ON JBE.JBE_NUMRA = JDU.JDU_NUMRA AND JBE.JBE_CODCUR = JAH.JAH_CODIGO AND JBE.JBE_PERLET = JDU.JDU_PERLET "
	cQuery += "	    INNER JOIN " + RetSqlName("JA2") + " JA2 "
	cQuery += "	        ON JA2.JA2_NUMRA = JDU.JDU_NUMRA "
	cQuery += "	    INNER JOIN " + RetSqlName("JAF") + " JAF "
	cQuery += "	        ON JAF.JAF_COD = JAH.JAH_CURSO "
	cQuery += "	    LEFT OUTER JOIN " + RetSqlName("JAJ") + " JAJ "
	cQuery += "	    	ON JAJ.JAJ_CODCUR = JAH.JAH_CODIGO AND JAJ.JAJ_FILIAL = '" + xFilial("JAJ") + "' AND JAJ.D_E_L_E_T_ = ' ' "
	cQuery += "	    LEFT OUTER JOIN " + RetSqlName("SRA") + " SRA "
	cQuery += "	    	ON SRA.RA_MAT = JAJ.JAJ_CODCOO 	AND SRA.RA_FILIAL = '" + xFilial("SRA") + "' AND SRA.D_E_L_E_T_ = ' ' "	
	cQuery += "	    LEFT OUTER JOIN " + RetSqlName("JDK") + " JDK "
	cQuery += "	        ON JDK.JDK_CODIGO = JDU.JDU_HABILI AND JDK.JDK_FILIAL = '" + xFilial("JDK") + "' AND JDK.D_E_L_E_T_ = ' '  "
	cQuery += "	    LEFT OUTER JOIN " + RetSqlName("JDK") + " JDK2 "
	cQuery += "	        ON JDK2.JDK_CODIGO = JDU.JDU_HABIL2 AND JDK2.JDK_FILIAL = '" + xFilial("JDK") + "' AND JDK2.D_E_L_E_T_ = ' ' "
	cQuery += "	    LEFT OUTER JOIN " + RetSqlName("SYP") + " SYP "
	cQuery += "	        ON SYP.YP_CHAVE = JAF.JAF_MEMO1 AND SYP.YP_FILIAL = '" + xFilial("SYP") + "' AND SYP.D_E_L_E_T_ = ' ' "
	cQuery += "	WHERE "
	cQuery += "	    JDU.JDU_CURSO BETWEEN '" + mv_par01 + "' AND '" + mv_par02 + "' "
	cQuery += "	    AND JDU.JDU_PERLET BETWEEN '" + mv_par03 + "' AND '" + mv_par04 + "' "
	cQuery += "	    AND JDU.JDU_PERIOD BETWEEN '" + mv_par05 + "' AND '" + mv_par06 + "' "
	cQuery += "	    AND JDU.JDU_HABILI BETWEEN '" + mv_par07 + "' AND '" + mv_par08 + "' "
	cQuery += "	    AND JDU.JDU_HABIL2 BETWEEN '" + mv_par09 + "' AND '" + mv_par10 + "' "
	cQuery += "	    AND JDU.JDU_ANOLET BETWEEN '" + mv_par11 + "' AND '" + mv_par12 + "' "
	cQuery += "	    AND JA3.JA3_CODLOC BETWEEN '" + mv_par13 + "' AND '" + mv_par14 + "'     "
	cQuery += "   	AND JDU.JDU_TIPRET = '1' "
	cQuery += "   	AND JDU.JDU_DENTR = '' "
	cQuery += "   	AND JBE.JBE_ATIVO = '5' "
	cQuery += "   	AND JDU.JDU_FILIAL = '" + xFilial("JDU") + "' "
	cQuery += "   	AND JAH.JAH_FILIAL = '" + xFilial("JAH") + "' "
	cQuery += "   	AND JA3.JA3_FILIAL = '" + xFilial("JA3") + "' "
	cQuery += "   	AND X5.X5_FILIAL = '"   + xFilial("X5")  + "' "
	cQuery += "   	AND JBE.JBE_FILIAL = '" + xFilial("JBE") + "' "   
	cQuery += "   	AND JA2.JA2_FILIAL = '" + xFilial("JA2") + "' "   
	cQuery += "   	AND JA2.JA2_FILIAL = '" + xFilial("JAF") + "' " 
	cQuery += "	    AND JDU.D_E_L_E_T_ = ' ' AND JAH.D_E_L_E_T_ = ' ' AND JA3.D_E_L_E_T_ = ' ' AND JBE.D_E_L_E_T_ = ' ' AND JA2.D_E_L_E_T_ = ' '  AND X5.D_E_L_E_T_ = ' ' AND JAF.D_E_L_E_T_ = ' ' "
	cQuery += " ORDER BY JA3_CODLOC, JAH_CURSO, JAJ_CODCOO, JA2_NOME "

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

dbGoTop()
While !EOF()

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica o cancelamento pelo usuario...                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   If lAbortPrint
      @nLin,00 PSAY STR0001 //"*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif

//				 0         1         2         3         4         5         6         7         8         9         10        11        12        13        14        15        16        17        18        19        20        21        22
//        		 01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Impressao do cabecalho do relatorio. . .                            ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
      Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      nLin := 8
      lPrim := .T.
   Endif

   //Verifica se esta na mesma Unidade, Curso, Base Legal e Coordenador
   If cUnidade <> TMP->JA3_CODLOC .Or. cCurso <> TMP->JAH_CURSO .Or. cCoor <> TMP->JAJ_CODCOO .Or. cBase <> TMP->YP_TEXTO
       //Nova Página
       If lPrim == .F.
	       Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
    	   nLin := 8
       EndIF
   
	   cUnidade := TMP->JA3_CODLOC
	   cCurso := TMP->JAH_CURSO 
	   cCoor := TMP->JAJ_CODCOO
	   cBase := TMP->YP_TEXTO

	   @nLin,00 PSAY STR0021 //"                     ATA DE ENTREGA DOS CERTIFICADOS"
	   nLin := nLin + 1
	   @nLin,00 PSAY STR0022 //"                      DOS CURSOS DE PÓS - GRADUAÇÃO"
	   nLin := nLin + 3
	      
	   @nLin,00 PSAY STR0002 + TMP->JA3_CODLOC + " - " + TMP->JA3_DESLOC //"Unidade: "
	   nLin := nLin + 1
	   @nLin,00 PSAY STR0003 + TMP->JAH_CURSO + " - " + TMP->JAH_DESC //"Curso: "
	   nLin := nLin + 1
	   @nLin,00 PSAY STR0004 + TMP->YP_TEXTO  //"Base Legal: "
	   nLin := nLin + 5
	
	   @nLin,00 PSAY "               _________________________________________" 
	   nLin := nLin + 1
	   @nLin,00 PSAY STR0005  //"               Coordenador"
	   nLin := nLin + 1	
	   @nLin,00 PSAY "               " + TMP->RA_NOME 	
	   nLin := nLin + 4

       @nLin,00 PSAY STR0023 //"                           RELAÇÃO DE CONCLUINTES"	
	   nLin := nLin + 2
	   @nLin,00 PSAY Space(35) +  STR0006   	                                                                                           //"Dt. Entrega    Assinatura/N. de Aviso Recebido"
	   nLin := nLin + 1
	   
	   lPrim := .F.
   EndIf
    
   If lPrim == .T.
	   @nLin,00 PSAY STR0023 //"                           RELAÇÃO DE CONCLUINTES"	
	   nLin := nLin + 2
	   @nLin,00 PSAY Space(35) +  STR0006   	                                                                                           //"Dt. Entrega    Assinatura/N. de Aviso Recebido"
	   nLin := nLin + 1
	   lPrim := .F.
   EndIf
   
   @nLin,00 PSAY Left(TMP->JA2_NOME + Space(35), 35) + "___/___/_____  ________________________________"
   @nLin :=  @nLin + 1                                                   
	
   dbSkip() // Avanca o ponteiro do registro no arquivo
EndDo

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

TMP->(dbCloseArea())

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³AjustaSX1 ³ Autor ³Fabiana Leal           ³ Data ³07/07/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta perguntas no SX1.                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function AjustaSx1(cPerg)

PutSx1(cPerg,"01",STR0007 	," "," ","mv_ch1" ,"C",06,0,0,"G","Vazio() .OR. ExistCpo('JAF')"         ,"JAF" ,,,"mv_par01")  //"Curso Padrão De"
PutSx1(cPerg,"02",STR0008 	," "," ","mv_ch2" ,"C",06,0,0,"G","'Z' $ MV_PAR02 .OR. ExistCpo('JAF')"  ,"JAF" ,,,"mv_par02")    //"Curso Padrão Até"
PutSx1(cPerg,"03",STR0009 	," "," ","mv_ch3" ,"C",02,0,0,"G",""                                     ,""    ,,,"mv_par03")  //"Período Letivo De"
PutSx1(cPerg,"04",STR0010 	," "," ","mv_ch4" ,"C",02,0,0,"G","'Z' $ MV_PAR04 .OR. naovazio"         ,""    ,,,"mv_par04")  //"Periodo Letivo Até"
PutSx1(cPerg,"05",STR0011   ," "," ","mv_ch5" ,"C",02,0,0,"G",""                                     ,""    ,,,"mv_par05")  //"Período De"
PutSx1(cPerg,"06",STR0012   ," "," ","mv_ch6" ,"C",02,0,0,"G","'Z' $ MV_PAR06 .OR. naovazio"         ,""    ,,,"mv_par06")  //"Periodo Até"
PutSx1(cPerg,"07",STR0013 	," "," ","mv_ch7" ,"C",06,0,0,"G","Vazio() .OR. ExistCpo('JDK')"         ,"J50" ,,,"mv_par07")  //"Habilitação De"
PutSx1(cPerg,"08",STR0014 	," "," ","mv_ch8" ,"C",06,0,0,"G","'Z' $ MV_PAR08 .OR. ExistCpo('JDK')"  ,"J50" ,,,"mv_par08")  //"Habilitação Até"
PutSx1(cPerg,"09",STR0015 	," "," ","mv_ch9" ,"C",06,0,0,"G","Vazio() .OR. ExistCpo('JDK')"         ,"J50" ,,,"mv_par09")  //"Habilitação 2 De"
PutSx1(cPerg,"10",STR0016 	," "," ","mv_cha" ,"C",06,0,0,"G","'Z' $ MV_PAR10 .OR. ExistCpo('JDK')"  ,"J50" ,,,"mv_par10")  //"Habilitação 2 Até"
PutSx1(cPerg,"11",STR0017 	," "," ","mv_chb" ,"C",04,0,0,"G",""                                     ,""    ,,,"mv_par11")  //"Ano De"
PutSx1(cPerg,"12",STR0018 	," "," ","mv_chc" ,"C",04,0,0,"G","'Z' $ MV_PAR12 .OR. naovazio"         ,""    ,,,"mv_par12")  //"Ano Até"
PutSx1(cPerg,"13",STR0019 	," "," ","mv_chd" ,"C",06,0,0,"G","Vazio() .OR. ExistCpo('JA3')"         ,"JA3" ,,,"mv_par13")  //"Unidade De"
PutSx1(cPerg,"14",STR0020 	," "," ","mv_che" ,"C",06,0,0,"G","'Z' $ MV_PAR14 .OR. ExistCpo('JA3')"  ,"JA3" ,,,"mv_par14") //"Unidade Até"
	
Return

