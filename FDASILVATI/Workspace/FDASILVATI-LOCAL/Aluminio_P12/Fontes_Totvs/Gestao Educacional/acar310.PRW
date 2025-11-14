#include "ACAR310.CH"
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ACAR310	³ Autor ³ Priscila Arruda Prado ³ Data ³ 29/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Emite as etiquetas para os envelopes do kit de matricula,  ³±±
±±³          ³ conforme parametros informados.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Priscila Prado³12/08/02³------³Alteracao dos Parametros.               ³±±
±±³Marcelo Piment³30/09/02³------³Revisao 								  ³±±
±±³Priscila Prado³20/11/02³------³ Revisao 	 		    			      ³±±
±±³Priscila Prado³16/01/03³------³ Contemplar rematricula.                ³±±
±±³Airton N.N.   ³28/02/03³------³ matricula ou rematricula               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function ACAR310()
Local cString   := "JA2"
Local titulo	 := STR0003 //"Etiquetas - Kit Matricula"
Local cDesc1	 := STR0004 //"Emite as etiquetas para envelopes do Kit Matricula,"
Local cDesc2	 := STR0005 //"conforme os parametros informados"
Local cDesc3    := ""
Local _cTamanho := "M"
Local aOrd      := {}

Private _cArqTmp  := ""
Private nLastKey  := 0
Private wnrel	    := "ACAR310"
Private aReturn   := { STR0006, 1,STR0007, 1, 1, 2, "",1 } //"Zebrado"###"Administracao"
Private cPerg     := "ACR310"
Private nomeprog  := "ACAR310"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a Validacao da chave de acesso ao modulo do GE na versao 11³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACAA999()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros				         ³
//³ mv_par01			  // RA De			            ?        ³
//³ mv_par02			  // RA Ate'            	    ?  	     ³
//³ mv_par03			  // Nome De					?	     ³
//³ mv_par04			  // Nome Ate'					?        ³
//³ mv_par05			  // Curso Padrao De			?        ³
//³ mv_par06			  // Curso Padrao Ate           ?        ³
//³ mv_par07			  // Matricula/Rematricula      ?        ³
//³ mv_par08	          // Para o ano		                     ³
//³ mv_par09	          // Para o período	                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg, .F.)

wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,_cTamanho)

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
Processa({||ACATRB310() })

// Chamada da rotina de impressao do relat¢rio...
RptStatus({|lEnd|PROCREL310(@lEnd,wnrel,cString)},Titulo)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ACATRB310³ Autor ³ Priscila Arruda Prado ³ Data ³ 29/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados 			          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico Academico              				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³									        ³ Data ³  		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ACATRB310()

Local cQuery   := ""

cQuery := "SELECT DISTINCT "
cQuery += "JA2.JA2_NUMRA  RA		, JA2.JA2_CODINS INSCRICAO	, JA2.JA2_NOME NOME		, "
cQuery += "JA2.JA2_PROSEL PROCSEL   , JAH.JAH_DESC DCURSO		, JAH.JAH_CODIGO CURSO	, "
cQuery += "JA3.JA3_DESLOC DLOCAL    , JA6.JA6_DESC DPROSEL		, JA2.JA2_END ENDER		, "
cQuery += "JA2.JA2_NUMEND NUMEND    , JA2.JA2_COMPLE COMPL		, JA2.JA2_BAIRRO BAIRRO	, "
cQuery += "JA2.JA2_CIDADE CIDADE    , JA2.JA2_CEP CEP			, JA2.JA2_EST EST		, "
cQuery += "JA2.JA2_PASTA  PASTA		, JAH.JAH_TURNO TURNO		, JAH.JAH_UNIDAD LOC    , "
cQuery += "JBE.JBE_PERLET PERLET    , JBE.JBE_HABILI HABILI "

cQuery += "From  "
cQuery += RetSQLName("JBE")+" JBE, "
cQuery += RetSQLName("JAH")+" JAH, "
cQuery += RetSQLName("JA3")+" JA3, "
cquery += RetSQLName("JAR")+" JAR, "
cQuery += RetSQLName("JA6")+" JA6 RIGHT JOIN "
cQuery += RetSQLName("JA2")+" JA2 ON "
cQuery += " JA6.JA6_FILIAL = '" + xFilial("JA6") +"' "
cQuery += " and JA6.D_E_L_E_T_ <> '*' "
cQuery += " and JA6.JA6_CODIGO = JA2.JA2_PROSEL "
	
cQuery += "Where JBE.JBE_FILIAL = '" + xFilial("JBE") +"' "
cQuery += " and JAH.JAH_FILIAL  = '" + xFilial("JAH") +"' "
cQuery += " and JA3.JA3_FILIAL  = '" + xFilial("JA3") +"' "
cQuery += " and JA2.JA2_FILIAL  = '" + xFilial("JA2") +"' "
cQuery += " and JAR.JAR_FILIAL  = '" + xFilial("JAR") +"' "

cQuery += " and JBE.JBE_NUMRA  Between '" + mv_par01+ "' and '" + mv_par02 + "' "
cQuery += " and JA2.JA2_NUMRA  Between '" + mv_par01+ "' and '" + mv_par02 + "' "
cQuery += " and JA2.JA2_NOME   Between '" + mv_par03+ "' and '" + mv_par04 + "' "
cQuery += " and JAH.JAH_CURSO  Between '" + mv_par05+ "' and '" + mv_par06 + "' "

if mv_par07 == 1 // Matricula
	cQuery += " and JBE.JBE_SITUAC = '1' "
	cQuery += " and JA2.JA2_STATUS = '2' "
Else
	cQuery += " AND JBE.JBE_ATIVO IN ('1','2') "
endif

cQuery += " and JBE.JBE_NUMRA  = JA2.JA2_NUMRA "
cQuery += " and JBE.JBE_CODCUR = JAH.JAH_CODIGO "
cQuery += " and JAH.JAH_UNIDAD = JA3.JA3_CODLOC "
cQuery += " AND JBE.JBE_CODCUR = JAR.JAR_CODCUR "
cQuery += " and JAH.JAH_CODIGO = JAR.JAR_CODCUR "
cQuery += " AND JAR.JAR_ANOLET = '" + mv_par08 + "' "
cQuery += " AND JAR.JAR_PERIOD = '" + mv_par09 + "' "

cQuery += " and JBE.D_E_L_E_T_ <> '*' "
cQuery += " and JAH.D_E_L_E_T_ <> '*' "
cQuery += " and JA3.D_E_L_E_T_ <> '*' "
cQuery += " and JA2.D_E_L_E_T_ <> '*' "
cQuery += " and JAR.D_E_L_E_T_ <> '*' "

if mv_par07 == 1 // Matricula	
	cQuery += " ORDER BY  JA2.JA2_CODINS"
else
	cQuery += " ORDER BY  JA2.JA2_NOME"
endif
	
cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TRB", .F., .T.)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PROCREL310 º Autor ³Priscila A. Prado   º Data ³ 30/01/02  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Impressao das Etiquetas do Kit Matricula.                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºSintaxe   ³  														                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Academico                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PROCREL310(lEnd,wnrel,cString)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aDriver    := ReadDriver()
Local nEtiquetas := 0
Local nLiB       := 2.6
Local aTrab      := {}
Local aColuna    := { 000, 073 }
Local Opr
Local nLen       := 63
Local li		 := 0
Local cHabAnt    := ""

If mv_par07 == 1 //matricula
	li := 6
Else
	li := 6
EndIf

SetPrc(0,0)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Le o Arquivo de Trabalho p/ imprimir as Etiquetas.          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")
SetRegua(LastRec())
dbGoTop()

While !Eof()
	While !Eof() .And. Len(aTrab) < 2
		IncRegua()
		If TRB->PERLET > "01"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Retorna a Habilitacao do Periodo Letivo Anterior. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cHabAnt := AcTrazHab(TRB->CURSO, StrZero(Val(TRB->PERLET)-1,2), TRB->HABILI)

			If ! JBE->(dbSeek(xFilial("JBE") + "1" + TRB->RA + TRB->CURSO + StrZero(Val(TRB->PERLET)-1,2) + cHabAnt)) .and.;
			   ! JBE->(dbSeek(xFilial("JBE") + "2" + TRB->RA + TRB->CURSO + StrZero(Val(TRB->PERLET)-1,2) + cHabAnt))
				TRB->(dbSkip())
				Loop			
			EndIF
		EndIf
		If mv_par07 == 1 //matricula
			AADD(aTrab,{TRB->INSCRICAO,TRB->NOME,TRB->CURSO,TRB->DCURSO,TRB->DLOCAL,TRB->TURNO,TRB->DPROSEL})
		Else //rematricula
			AADD(aTrab,{TRB->RA,TRB->PASTA,TRB->NOME,TRB->ENDER,TRB->NUMEND,TRB->COMPL,TRB->BAIRRO,TRB->CEP,TRB->CIDADE,TRB->EST})
		EndIf
		dbSelectArea("TRB")
		Dbskip()
	Enddo
	       
	//Verifica se o array está em branco, devido ao arquivo TRB ser EOF.
	If Len( aTrab ) == 0 .And. TRB->( EoF() )
		Exit
	Endif
	
	IF ( lEnd )
		@Prow()+1,001 PSAY STR0021 //"CANCELADO PELO OPERADOR"
		Exit
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Salta a pagina.                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If mv_par07 == 1 //matricula
		If nEtiquetas == 10
			nEtiquetas := 0
			li := li + 2
			@ li, 0 PSAY " "
			li := 6
			nLiB := 2.6
		EndIf
	Else
		If nEtiquetas == 10
			nEtiquetas := 0
			li := li + 2
			@ li, 0 PSAY " "
			li := 3.6
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao dos dados do candidato na Etiqueta.               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If mv_par07 == 1 //matricula
		
		@ li,aColuna[1] PSAY PADR(Alltrim(aTrab[1][1]) + " - " +  aTrab[1][2] ,nLen)
		@ li,aColuna[2] PSAY PADR(Iif(Len(aTrab) > 1, Alltrim(aTrab[2][1]) + " - " + aTrab[2][2], ""),nLen)
		li++
		@ li,aColuna[1] PSAY PADR(Alltrim(aTrab[1][3]) + " - " + Alltrim(aTrab[1][4]) + " (" + Tabela("F5",aTrab[1][6]) + ")",nLen)
		@ li,aColuna[2] PSAY PADR(Iif(Len(aTrab) > 1, Alltrim(aTrab[2][3])+ " - " +  Alltrim(aTrab[2][4]) + " (" + Tabela("F5",aTrab[2][6]) + ")", ""),nLen)
		li+=2
		@ li,aColuna[1]+19  PSAY PADR(Alltrim(aTrab[1][5]) + " - " +  Alltrim(aTrab[1][7]),nLen-19)
		@ li,aColuna[2]+19  PSAY PADR(Iif(Len(aTrab) > 1, Alltrim(aTrab[2][5]) + " - " + Alltrim(aTrab[2][7]), ""),nLen-19)
		
	    oPr := ReturnPrtObj()
	
		If Len(aTrab) > 1
		 	oPr := ReturnPrtObj()
		Endif
		
		nLib+=2.19
		
		nEtiquetas++
		li+=4.5
		aTrab := {}
		
	Else
		// 1,1            1,2        1,3       1,4        1,5         1,6        1,7         1,8      1,9         1,10
		//{TRB->INSCRICAO,TRB->PASTA,TRB->NOME,TRB->ENDER,TRB->NUMEND,TRB->COMPL,TRB->BAIRRO,TRB->CEP,TRB->CIDADE,TRB->EST}
		@ li,aColuna[1] PSAY "RA " + PADR(Alltrim(aTrab[1][1]) + Space(4) +  Alltrim(aTrab[1][2]),nLen)
		@ li,aColuna[2] PSAY PADR(Iif(Len(aTrab) > 1, "RA " + Alltrim(aTrab[2][1]) + Space(4) + Alltrim(aTrab[2][2]), ""),nLen)
		li++
		@ li,aColuna[1] PSAY PADR(aTrab[1][3],nLen)
		@ li,aColuna[2] PSAY PADR(Iif(Len(aTrab) > 1, aTrab[2][3], ""),nLen)
		li++
		@ li,aColuna[1]  PSAY PADR(Alltrim(aTrab[1][4]) + if(!Empty(aTrab[1][5]), ", ","") +  Alltrim(aTrab[1][5]) + if(!Empty(aTrab[1][6]), " - ","") + Alltrim(aTrab[1][6]),nLen)
		@ li,aColuna[2]  PSAY PADR(Iif(Len(aTrab) > 1, Alltrim(aTrab[2][4]) + if(!Empty(aTrab[2][5]), ", ","") +  Alltrim(aTrab[2][5]) + if(!Empty(aTrab[2][6]), " - ","") + Alltrim(aTrab[2][6]), ""),nLen)
		li++
		@ li,aColuna[1]  PSAY PADR(Alltrim(aTrab[1][7]),nLen)
		@ li,aColuna[2]  PSAY PADR(Iif(Len(aTrab) > 1, aTrab[2][7], ""),nLen)
		li++
		@ li,aColuna[1]  PSAY PADR(Alltrim( Transform( aTrab[1][8], "@R 99999-999" ) ) + " - " +  Alltrim( aTrab[1][9] ) + " - " + Alltrim( aTrab[1][10] ) ,nLen)
		@ li,aColuna[2]  PSAY PADR(Iif(Len(aTrab) > 1, Alltrim( Transform( aTrab[2][8], "@R 99999-999" ) ) + " - " + Alltrim( aTrab[2][9] ) + " - " + Alltrim( aTrab[2][10] ), ""),nLen)
		
		nEtiquetas++
		li+=3.5
		aTrab := {}
		
	EndIf
	
Enddo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna a impressao usando caracter normal.                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ li,000 PSAY + &(aDriver[4])

dbSelectArea("TRB")

If aReturn[5] == 1
	Set Printer To
	dbCommitAll()
	OurSpool(wnrel)
EndIf

MS_FLUSH()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga arquivos tempor rios									        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectarea("TRB")
DbCloseArea()

Return Nil