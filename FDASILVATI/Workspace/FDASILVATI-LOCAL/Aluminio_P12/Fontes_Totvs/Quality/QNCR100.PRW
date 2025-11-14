#Include "PROTHEUS.CH"
#INCLUDE "QNCR100.CH"
#INCLUDE "Report.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QNCR100   ºAutor  ³Leandro Sabino      º Data ³  23/06/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Relatorio de Pendencias			                          º±±
±±º          ³ (Versao Relatorio Personalizavel)                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                            
Function QNCR100()
Local oReport
Private cPerg    := "QNR101    "                                                                  
//Private lTMKPMS  := If(GetMv("MV_QTMKPMS",.F.,1) == 1,.F.,.T.)//Integracao do QNC com TMK e PMS: 1-Sem integracao,2-TMKxQNC,3-QNCxPMS,4-TMKxQNCxPMS ³

AjustaSXB()
AjustaSX1()

If FindFunction("TRepInUse") .And. TRepInUse()
	Pergunte(cPerg,.F.) 
    oReport := ReportDef()
    oReport:PrintDialog()
Else
    QNCR100R3()	// Executa versão anterior do fonte
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ReportDef()   ³ Autor ³ Leandro Sabino   ³ Data ³ 23/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Montar a secao				                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ReportDef()				                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QNCR100                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()
Local cTitulo	:= STR0007		//"PENDENCIAS POR USUARIO"
Local cDesc1 	:= STR0001		//"Relatorio de Pendencias por Usuario."
Local cDesc2 	:= STR0002		//"Ser  impresso de acordo com os parametros solicitados pelo usuario."
Local cAliasQAA	 := "QAA"
Local cAliasQI2	 := "QI2"
Local cAliasQI3	 := "QI3"
Local cAliasQI5	 := "QI5"
Local aPerSit   := {"  0 %"," 25 %"," 50 %"," 75 %","100 %","REPROV"}
Local aQI2Tipo  := {}
Local aQI3Tipo  := {}
Local aSit      := {}
Local oSection1 
Local oSection2 
Local oSection3 

Private aOrdem  :={}

#IFDEF TOP
cAliasQAA := "QAATRB"
cAliasQI2 := "QI2"
cAliasQI3 := "QI3TRB"
cAliasQI5 := "QI5TRB"
#ENDIF

QNCCBOX("QI2_TPFIC",@aQI2Tipo)
QNCCBOX("QI3_TIPO",@aQI3Tipo)
QNCCBOX("QI2_STATUS",@aSit)

DEFINE REPORT oReport NAME "QNCR100" TITLE cTitulo PARAMETER "QNR101" ACTION {|oReport| PrintReport(oReport)} DESCRIPTION (cDesc1+cDesc2)

aOrdem := {	STR0003,; 	// "Matricula"
		    STR0004} 	// "Nome"
		    
//Plano/Etapas
DEFINE SECTION oSection1 OF oReport TABLES "QI5" TITLE OemToAnsi(STR0036) ORDERS aOrdem
DEFINE CELL NAME "cCODIGO"   OF oSection1 ALIAS "   " TITLE OemToAnsi(STR0036)  SIZE 19 BLOCK {||TransForm(QI5_CODIGO,X3PICTURE("QI5_CODIGO"))+"-"+QI5_REV}
DEFINE CELL NAME "cTpAcao"   OF oSection1 ALIAS "   " TITLE TitSX3("QI5_TPACAO")[1]  SIZE 27 BLOCK {||QI5_TPACAO+"-"+FQNCDSX5("QD",QI5_TPACAO)}
DEFINE CELL NAME "cAcao"     OF oSection1 ALIAS "   " TITLE TitSX3("QI5_STATUS")[1]  SIZE 05 BLOCK {||aPerSit[Val(QI5_STATUS)+1]}
DEFINE CELL NAME "QI5_PRAZO" OF oSection1 ALIAS "QI5" BLOCK {|| DTOC(StoD(QI5_PRAZO))}

DEFINE SECTION oSection2 OF oSection1 TABLES "QI3" TITLE OemToAnsi(STR0037) ORDERS aOrdem
DEFINE CELL NAME "cCodigo"    OF oSection2 ALIAS "   " TITLE OemToAnsi(STR0037) SIZE 19 BLOCK {|| TransForm(QI3_CODIGO,X3PICTURE("QI3_CODIGO"))+"-"+QI3_REV}
DEFINE CELL NAME "QI3_ABERTU" OF oSection2 ALIAS "QI3" BLOCK {|| DTOC(StoD(QI3_ABERTU))}
DEFINE CELL NAME "QI3_ENCPRE" OF oSection2 ALIAS "QI3" BLOCK {|| DTOC(StoD(QI3_ENCPRE))}
DEFINE CELL NAME "cStatus"    OF oSection2 ALIAS "   " TITLE TitSX3("QI3_STATUS")[1] SIZE 15 BLOCK {|| aSit[Val(QI3_STATUS)]}
DEFINE CELL NAME "cTipo"      OF oSection2 ALIAS "   " TITLE TitSX3("QI3_TIPO")[1]   SIZE 15 BLOCK {|| aQI3Tipo[Val(QI3_TIPO)]}

DEFINE SECTION oSection3 OF oSection2 TABLES "QI2" TITLE OemToAnsi(STR0038) ORDERS aOrdem
DEFINE CELL NAME "cFNC"       OF oSection3 ALIAS "   " TITLE OemToAnsi(STR0038)   SIZE 19 BLOCK {||TransForm(QI2_FNC,X3PICTURE("QI2_FNC"))+"-"+QI2_REV}
DEFINE CELL NAME "QI2_OCORRE" OF oSection3 ALIAS "QI2" BLOCK {|| DTOC(StoD(QI2_OCORRE))}
DEFINE CELL NAME "QI2_CONPRE" OF oSection3 ALIAS "QI2" BLOCK {|| DTOC(StoD(QI2_CONPRE))}
DEFINE CELL NAME "cStatusFNC" OF oSection3 ALIAS "   " TITLE TitSX3("QI2_STATUS")[1] SIZE 15 BLOCK {||aSit[Val(QI2_STATUS)]}
DEFINE CELL NAME "cTPFIC"     OF oSection3 ALIAS "   " TITLE TitSX3("QI2_TPFIC")[1]  SIZE 15 BLOCK {||aQI2Tipo[Val(QI2_TPFIC)]}

Return oReport

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PrintReport   ³ Autor ³ Leandro Sabino   ³ Data ³ 23/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Imprimir os campos do relatorio                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PrintReport(ExpO1)  	     	                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto oPrint                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QNCR100                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                  
Static Function PrintReport(oReport) 
Local oSection1  := oReport:Section(1) 
Local oSection2  := oReport:Section(1):Section(1)
Local oSection3  := oReport:Section(1):Section(1):Section(1)
Local lPrimeira  := .T.
#IFNDEF TOP
	Local cIndCond2,cIndCond3,cIndCond5
	Local cFor2,cFor3,cFor5
#ELSE
	Local cQuery	 := ""
#ENDIF
Local cQncBale	 := GetMv("MV_QNCBALE")
Local cAliasQAA	 := "QAA"
Local cAliasQI2	 := "QI2"
Local cAliasQI3	 := "QI3"
Local cAliasQI5	 := "QI5"
Local nOrdem	 := 0

MakeAdvplExpr(oReport:uParam)

cFilDe   	:= mv_par01
cFilAte  	:= mv_par02
cAnoDe   	:= mv_par03 + Iif(Val(mv_par03) > 0,"0101", "")
cAnoAte  	:= mv_par04 + Iif(Val(mv_par04) > 0,"1231", "")
cAcaoDe  	:= mv_par05
cAcaoAte 	:= mv_par06
cRevADe   	:= mv_par07
cRevAAte  	:= mv_par08
cFncDe  	:= mv_par09
cFncAte 	:= mv_par10
cRevFDe   	:= mv_par11
cRevFAte  	:= mv_par12 
cFilDeUsr	:= mv_par13
CFilAteUsr  := mv_par14
cMatDe   	:= mv_par15
cMatAte  	:= mv_par16
nTipoPen 	:= mv_par17
nSalta		:= mv_par18
Do Case
	Case oSection1:GetOrder() == 1
		nOrdem := 1
   	Case oSection1:GetOrder() == 2
		nOrdem := 3
EndCase

#IFDEF TOP
	If TcSrvType() != "AS/400"
		cAliasQAA := "QAATRB"

		cQuery := ""

		// QI5 - Acao Corretiva x Acoes
		If nTipoPen == 1 .Or. nTipoPen == 4
			cQuery += "SELECT "
			cQuery += "	QAA.QAA_FILIAL,QAA.QAA_MAT,QAA.QAA_NOME "
			cQuery += "FROM "
			cQuery += RetSqlName("QAA")+ " QAA, "+RetSqlName("QI5")+" QI5 "
			cQuery += "WHERE "
			cQuery += "	QAA.QAA_FILIAL 	= QI5.QI5_FILMAT AND "
			cQuery += "	QAA.QAA_MAT 	= QI5.QI5_MAT	 AND "
			cQuery += "	QI5.QI5_FILIAL	>= '"+cFilDe+"'  AND QI5.QI5_FILIAL	<= '"+cFilAte+"' AND "
			cQuery += "	QI5.QI5_CODIGO	>= '"+cAcaoDe+"' AND QI5.QI5_CODIGO	<= '"+cAcaoAte+"' AND "
			cQuery += "	QI5.QI5_REV		>= '"+cRevADe+"' AND QI5.QI5_REV	<= '"+cRevAAte+"' AND "
			cQuery += "	QI5.QI5_FILMAT  BETWEEN '"+cFilDeUsr+"' AND '"+cFilAteUsr+"' AND "
			cQuery += "	QI5.QI5_MAT  BETWEEN '"+cMatDe+"' AND '"+cMatAte+"' AND "
			cQuery += "	QI5.QI5_PRAZO	>= '"+cAnoDe+"' AND QI5.QI5_PRAZO <= '"+cAnoAte+"' AND "
			If cQncBale == "2"
				cQuery += "	QI5.QI5_PEND	= 'S' AND "
			EndIf
			cQuery += "	QI5.QI5_STATUS	<> '4' AND "
			cQuery += "	QAA.D_E_L_E_T_ <> '*' AND "
			cQuery += "	QI5.D_E_L_E_T_ <> '*' "
		EndIf
		
		If nTipoPen == 1
        	cQuery += "UNION "
       	EndIf

		// QI3 - Plano de Acoes
		If nTipoPen == 1 .Or. nTipoPen == 3
			cQuery += "SELECT "
			cQuery += "	QAA.QAA_FILIAL,QAA.QAA_MAT,QAA.QAA_NOME "
			cQuery += "FROM "
			cQuery += RetSqlName("QAA")+ " QAA, "+RetSqlName("QI3")+" QI3 "
			cQuery += "WHERE "       	
			cQuery += "	QAA.QAA_FILIAL 	= QI3.QI3_FILMAT AND "
			cQuery += "	QAA.QAA_MAT 	= QI3.QI3_MAT	 AND "
			cQuery += "	QI3.QI3_FILIAL	>= '"+cFilDe+"' AND QI3.QI3_FILIAL	<= '"+cFilAte+"' AND "
			cQuery += "	QI3.QI3_CODIGO	>= '"+cAcaoDe+"' AND QI3.QI3_CODIGO	<= '"+cAcaoAte+"' AND "
			cQuery += "	QI3.QI3_REV		>= '"+cRevADe+"' AND QI3.QI3_REV	<= '"+cRevAAte+"' AND " 
			cQuery += " QI3.QI3_FILMAT  BETWEEN '"+cFilDeUsr+"' AND '"+cFilAteUsr+"' AND "
			cQuery += "	QI3.QI3_MAT  BETWEEN '"+cMatDe+"' AND '"+cMatAte+"' AND "
			cQuery += "	QI3.QI3_ENCPRE >= '"+cAnoDe+"' AND QI3.QI3_ENCPRE <= '"+cAnoAte+"' AND "
			cQuery += "	QI3.QI3_ENCREA = '        ' AND "
			cQuery += "	QAA.D_E_L_E_T_ <> '*' AND "
			cQuery += "	QI3.D_E_L_E_T_ <> '*' "
		EndIf
		
		If nTipoPen == 1
        	cQuery += "UNION "
       	EndIf

		// QI2 - Nao Conformidades
		If nTipoPen == 1 .Or. nTipoPen == 2
			cQuery += "SELECT "
			cQuery += "	QAA.QAA_FILIAL,QAA.QAA_MAT,QAA.QAA_NOME "
			cQuery += "FROM "
			cQuery += RetSqlName("QAA")+ " QAA, "+RetSqlName("QI2")+" QI2 "
			cQuery += "WHERE "
			cQuery += "	QAA.QAA_FILIAL 	= QI2.QI2_FILRES AND "
			cQuery += "	QAA.QAA_MAT 	= QI2.QI2_MATRES AND "
			cQuery += "	QI2.QI2_FILIAL	>= '"+cFilDe+"'  AND QI2.QI2_FILIAL	<= '"+cFilAte+"' AND "
			cQuery += "	QI2.QI2_FNC		>= '"+cFncDe+"'  AND QI2.QI2_FNC	<= '"+cFncAte+"' AND "
			cQuery += "	QI2.QI2_REV		>= '"+cRevFDe+"' AND QI2.QI2_REV	<= '"+cRevFAte+"' AND "  
			cQuery += " QI2.QI2_FILRES  BETWEEN '"+cFilDeUsr+"' AND '"+cFilAteUsr+"' AND "
			cQuery += "	QI2.QI2_MATRES  BETWEEN '"+cMatDe+"' AND '"+cMatAte+"' AND "
			cQuery += "	( 	(QI2.QI2_CONREA = '        ' AND QI2.QI2_CONPRE = '      ') OR "
			cQuery += "		(QI2.QI2_CONREA = '        ' AND QI2.QI2_CONPRE <> '      ' AND (QI2.QI2_CONPRE >= '"+cAnoDe+"' AND QI2.QI2_CONPRE <= '"+cAnoAte+"'))	) AND "
			cQuery += "	QAA.D_E_L_E_T_ <> '*' AND "
			cQuery += "	QI2.D_E_L_E_T_ <> '*' "
		EndIf
				
		cQuery += "GROUP BY QAA.QAA_FILIAL,QAA.QAA_MAT,QAA.QAA_NOME"
		cQuery := ChangeQuery(cQuery)
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQAA,.T.,.T.)

		(cAliasQAA)->(DbGoTop())
	Else
#ELSE
		// Etapas/Passos do Plano de Acao
		If nTipoPen == 1 .Or. nTipoPen == 4
			dbSelectArea("QI5")
			DbSetOrder(1)
			cIndCond5:= 'QI5->QI5_FILMAT+QI5->QI5_MAT+QI5->QI5_CODIGO+QI5->QI5_REV'
			cFor5:= 'QI5->QI5_FILIAL >="'+cFilDe+  '".And. QI5->QI5_FILIAL <="'+cFilAte+'" .And. '
			cFor5+= 'QI5->QI5_CODIGO>= "'+cAcaoDe+ '".And.QI5->QI5_CODIGO<="' +cAcaoAte+'" .And. '
			cFor5+= 'QI5->QI5_REV >= "' +cRevADe+  '".And. QI5->QI5_REV <= "' +cRevAAte+'" .And. '
			cFor5+= 'QI5->QI5_FILMAT+QI5->QI5_MAT >= "'+cFilDeUsr+cMatDe+'" .And. '
			cFor5+= 'QI5->QI5_FILMAT+QI5->QI5_MAT <= "'+cFilAteUsr+cMatAte+'" .And. '
			cFor5+= 'str(year(QI5->QI5_PRAZO),4)>= "'+cAnoDe+ '" .And. str(YEAR(QI5->QI5_PRAZO),4)<="'+cAnoAte+'".And.'
			If cQncBale == "2"
		   		cFor5+= 'QI5->QI5_PEND="S" .And.'
		   	Endif
			cFor5+= 'QI5->QI5_STATUS <> "4"'
			
			oSection1:SetFilter(cFor5,cIndCond5)
		Endif
		
		// Plano de Acao
		If nTipoPen == 1 .Or. nTipoPen == 3
			dbSelectArea("QI3")
			DbSetOrder(1)
			cIndCond3:= "QI3->QI3_FILMAT+QI3->QI3_MAT+QI3->QI3_CODIGO+QI3->QI3_REV"
			cFor3:= 'QI3->QI3_FILIAL >="'+cFilDe+  '".And. QI3->QI3_FILIAL <="'+cFilAte+'" .And. '
			cFor3+= 'QI3->QI3_CODIGO>= "'+cAcaoDe+ '".And.QI3->QI3_CODIGO<="' +cAcaoAte+'" .And. '
			cFor3+= 'QI3->QI3_REV >= "' +cRevADe+  '".And. QI3->QI3_REV <= "' +cRevAAte+'" .And. '
			cFor3+= 'QI3->QI3_FILMAT+QI3->QI3_MAT >= "'+cFilDeUsr+cMatDe+'" .And. '
			cFor3+= 'QI3->QI3_FILMAT+QI3->QI3_MAT <= "'+cFilAteUsr+cMatAte+'" .And. '
			cFor3+= 'str(year(QI3->QI3_ENCPRE),4)>= "'+cAnoDe+ '" .And. str(YEAR(QI3->QI3_ENCPRE),4)<="'+cAnoAte+'".And.'
			If Upper(TcGetDb()) $ "DB2/400"
				cFor3+= "DTOS(QI3->QI3_ENCREA)=='        '"
			Else
				cFor3+= "EMPTY(DTOS(QI3->QI3_ENCREA))"
			Endif
			
			oSection2:SetFilter(cFor3,cIndCond3)
		Endif

		// Ficha de Ocorrencia/Nao-conformidades
		If nTipoPen == 1 .Or. nTipoPen == 2
			dbSelectArea("QI2")
			cIndCond2:= "QI2->QI2_FILRES+QI2->QI2_MATRES+QI2->QI2_FNC+QI2->QI2_REV"
			cFor2:= 'QI2->QI2_FILIAL >="'+cFilDe+  '".And. QI2->QI2_FILIAL <="'+cFilAte+'" .And. '
			cFor2+= 'QI2->QI2_FNC>= "'+cFncDe+ '".And.QI2->QI2_FNC<="' +cFncAte+'" .And. '
			cFor2+= 'QI2->QI2_REV >= "' +cRevFDe+  '".And. QI2->QI2_REV <= "' +cRevFAte+'" .And. '
			cFor2+= 'QI2->QI2_FILRES+QI2->QI2_MATRES >= "'+cFilDeUsr+cMatDe+'" .And. '
			cFor2+= 'QI2->QI2_FILRES+QI2->QI2_MATRES <= "'+cFilAteUsr+cMatAte+'" .And. '
			If Upper(TcGetDb()) $ "DB2/400"
				cFor2+= 'DTOS(QI2->QI2_CONPRE)=="        " .and. str(year(QI2->QI2_CONPRE),4)>= "'+cAnoDe+ '" .And. str(YEAR(QI2->QI2_CONPRE),4)<="'+cAnoAte+'".and. (DTOS(QI2->QI2_CONREA)=="        ".or. DTOS(QI2->QI2_CONPRE)=="        ").And.'"
				cFor2+= 'DTOS(QI2->QI2_CONREA)=="        "'
			Else
				cFor2+= '(!empty(QI2->QI2_CONPRE) .and. str(year(QI2->QI2_CONPRE),4)>= "'+cAnoDe+ '" .And. str(YEAR(QI2->QI2_CONPRE),4)<="'+cAnoAte+'".and. empty(DTOS(QI2->QI2_CONREA)).or. empty(QI2->QI2_CONPRE).And.'"
				cFor2+= 'EMPTY(DTOS(QI2->QI2_CONREA)))'
			Endif
			
			oSection3:SetFilter(cFor2,cIndCond2)
		Endif

		dbSelectArea("QAA")
		If nOrdem == 1	// Matricula
			dbSetOrder(1)
		ElseIf nOrdem == 3	// Nome
			dbSetOrder(3)
		Endif
		
		dbSeek(cFilDeUsr,.T.)
#ENDIF

#IFDEF TOP
	EndIf
#ENDIF

While (cAliasQAA)->(!Eof()) .And. cFilDeUsr <= (cAliasQAA)->QAA_FILIAL .And. cFilAteUsr >= (cAliasQAA)->QAA_FILIAL
	If (cAliasQAA)->QAA_MAT >= cMatDe .And. (cAliasQAA)->QAA_MAT <= cMatAte
        
        lPrimeira := .T.

		// Etapas/Passos do Plano de Acao
		If nTipoPen == 1 .Or. nTipoPen == 4
			oSection1:Init()
			#IFDEF TOP
				If TcSrvType() != "AS/400"
					cAliasQI5 := "QI5TRB"
					
					cQuery := "SELECT "
					cQuery += "		QI5.QI5_FILMAT,QI5.QI5_MAT,QI5.QI5_CODIGO,QI5.QI5_REV,QI5.QI5_TPACAO,QI5.QI5_STATUS,QI5.QI5_PRAZO "
					cQuery += "FROM "+RetSqlName("QI5")+" QI5 "
					cQuery += "WHERE "
					cQuery += "	QI5.QI5_FILIAL	>= '"+cFilDe+"'  AND QI5.QI5_FILIAL	<= '"+cFilAte+"' AND "
					cQuery += "	QI5.QI5_CODIGO	>= '"+cAcaoDe+"' AND QI5.QI5_CODIGO	<= '"+cAcaoAte+"' AND "
					cQuery += "	QI5.QI5_REV		>= '"+cRevADe+"' AND QI5.QI5_REV	<= '"+cRevAAte+"' AND "
					cQuery += " QI5.QI5_FILMAT  =  '"+(cAliasQAA)->QAA_FILIAL+"' AND "
					cQuery += "	QI5.QI5_MAT     =  '"+(cAliasQAA)->QAA_MAT+"' AND "
					cQuery += "	QI5.QI5_PRAZO	>= '"+cAnoDe+"' AND QI5.QI5_PRAZO <= '"+cAnoAte+"' AND "
					If cQncBale == "2"
						cQuery += "	QI5.QI5_PEND	= 'S' AND "
					EndIf
					cQuery += "	QI5.QI5_STATUS	<> '4' AND "
					cQuery += "	QI5.D_E_L_E_T_ <> '*' "
					cQuery := ChangeQuery(cQuery)
					
					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQI5,.T.,.T.)
					
					(cAliasQI5)->(DbGoTop())
				EndIf
			#ELSE
				dbselectArea("QI5")
				If dbSeek((cAliasQAA)->QAA_FILIAL+(cAliasQAA)->QAA_MAT)
			#ENDIF
				If (cAliasQI5)->(!Eof())
					If lPrimeira
						oReport:SkipLine(1) 
						oReport:ThinLine()
						oReport:PrintText(OemToAnsi(STR0009+" "+(cAliasQAA)->QAA_FILIAL+"-"+(cAliasQAA)->QAA_MAT+" "+(cAliasQAA)->QAA_NOME),oReport:Row(),025) // "Usuario:"
						oReport:SkipLine(1)	
						oReport:ThinLine()
						oReport:SkipLine(1)	
						lPrimeira := .F.
					Endif
		
					While (cAliasQI5)->(!Eof()) .And. (cAliasQAA)->QAA_FILIAL+(cAliasQAA)->QAA_MAT == (cAliasQI5)->QI5_FILMAT+(cAliasQI5)->QI5_MAT
						oSection1:PrintLine()
						(cAliasQI5)->(dbSkip())
					Enddo	
				Endif
			#IFNDEF TOP
				EndIf
			#ENDIF
		
			(cAliasQI5)->(DbCloseArea())
		Endif
			
		// Ficha Ocorrencia/Nao-conformidade
		If nTipoPen == 1 .Or. nTipoPen == 3
			oSection2:Init() 
			#IFDEF TOP
				cAliasQI3 := "QI3TRB"

				cQuery := "SELECT "
				cQuery += "	QI3.QI3_FILMAT,QI3.QI3_MAT,QI3.QI3_CODIGO,QI3.QI3_REV,QI3.QI3_ABERTU,QI3.QI3_ENCPRE,QI3.QI3_STATUS,QI3.QI3_TIPO "
				cQuery += "FROM "
				cQuery += RetSqlName("QI3")+" QI3 "
				cQuery += "WHERE "       	
				cQuery += "	QI3.QI3_FILIAL	>= '"+cFilDe+"' AND QI3.QI3_FILIAL	<= '"+cFilAte+"' AND "
				cQuery += "	QI3.QI3_CODIGO	>= '"+cAcaoDe+"' AND QI3.QI3_CODIGO	<= '"+cAcaoAte+"' AND "
				cQuery += "	QI3.QI3_REV		>= '"+cRevADe+"' AND QI3.QI3_REV	<= '"+cRevAAte+"' AND "
				cQuery += " QI3.QI3_FILMAT  =  '"+(cAliasQAA)->QAA_FILIAL+"' AND "
				cQuery += "	QI3.QI3_MAT     =  '"+(cAliasQAA)->QAA_MAT+"' AND "				
				cQuery += "	QI3.QI3_ENCPRE >= '"+cAnoDe+"' AND QI3.QI3_ENCPRE <= '"+cAnoAte+"' AND "
				cQuery += "	QI3.QI3_ENCREA = '        ' AND "
				cQuery += "	QI3.D_E_L_E_T_ <> '*' "
				cQuery := ChangeQuery(cQuery)
				
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQI3,.T.,.T.)
				
				(cAliasQI3)->(DbGoTop())
			#ELSE
				dbselectArea("QI3")
				If dbSeek((cAliasQAA)->QAA_FILIAL+(cAliasQAA)->QAA_MAT)
			#ENDIF
				If (cAliasQI3)->(!Eof())
					If lPrimeira
						oReport:SkipLine(1) 
						oReport:ThinLine()
						oReport:PrintText(OemToAnsi(STR0009+" "+(cAliasQAA)->QAA_FILIAL+"-"+(cAliasQAA)->QAA_MAT+" "+(cAliasQAA)->QAA_NOME),oReport:Row(),025) // "Usuario:"
						oReport:SkipLine(1)	
						oReport:ThinLine()
						oReport:SkipLine(1)		
						lPrimeira := .F.
					Endif
		
					While (cAliasQI3)->(!Eof()) .And. (cAliasQAA)->QAA_FILIAL+(cAliasQAA)->QAA_MAT == (cAliasQI3)->QI3_FILMAT+(cAliasQI3)->QI3_MAT
						oSection2:PrintLine()
						(cAliasQI3)->(dbSkip())
					Enddo	
				Endif
			#IFNDEF TOP
				EndIf
			#ENDIF
		
			(cAliasQI3)->(DbCloseArea())
		Endif	
		
		// Plano de Acao
		If nTipoPen == 1 .Or. nTipoPen == 2
			oSection3:Init()
			#IFDEF TOP
				cAliasQI2 := "QI2TRB"

				cQuery := "SELECT "
				cQuery += "	QI2.QI2_FILRES,QI2.QI2_MATRES,QI2.QI2_FNC,QI2.QI2_REV,QI2.QI2_OCORRE,QI2.QI2_CONPRE,QI2.QI2_STATUS,QI2.QI2_TPFIC "
				cQuery += "FROM "
				cQuery += RetSqlName("QI2")+" QI2 "
				cQuery += "WHERE "
				cQuery += "	QI2.QI2_FILIAL	>= '"+cFilDe+"'  AND QI2.QI2_FILIAL	<= '"+cFilAte+"' AND "
				cQuery += "	QI2.QI2_FNC		>= '"+cFncDe+"'  AND QI2.QI2_FNC	<= '"+cFncAte+"' AND "
				cQuery += "	QI2.QI2_REV		>= '"+cRevFDe+"' AND QI2.QI2_REV	<= '"+cRevFAte+"' AND " 
				cQuery += " QI2.QI2_FILRES  =  '"+(cAliasQAA)->QAA_FILIAL+"' AND "
				cQuery += "	QI2.QI2_MATRES  =  '"+(cAliasQAA)->QAA_MAT+"' AND "				
				cQuery += "	( 	(QI2.QI2_CONREA = '        ' AND QI2.QI2_CONPRE = '      ') OR "
				cQuery += "		(QI2.QI2_CONREA = '        ' AND QI2.QI2_CONPRE <> '      ' AND (QI2.QI2_CONPRE >= '"+cAnoDe+"' AND QI2.QI2_CONPRE <= '"+cAnoAte+"'))	) AND "
				cQuery += "	QI2.D_E_L_E_T_ <> '*' "
				cQuery := ChangeQuery(cQuery)
				
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQI2,.T.,.T.)
				
				(cAliasQI2)->(DbGoTop())
			#ELSE
				dbSelectArea("QI2")
				If dbSeek((cAliasQAA)->QAA_FILIAL+(cAliasQAA)->QAA_MAT)
			#ENDIF
		        If (cAliasQI2)->(!Eof())
		   			If lPrimeira
						oReport:SkipLine(1) 
						oReport:ThinLine()
						oReport:PrintText(OemToAnsi(STR0009+" "+(cAliasQAA)->QAA_FILIAL+"-"+(cAliasQAA)->QAA_MAT+" "+(cAliasQAA)->QAA_NOME),oReport:Row(),025) // "Usuario:"
						oReport:SkipLine(1)	
						oReport:ThinLine()
						oReport:SkipLine(1)						
						lPrimeira := .F.
						lCabFirst := .T.
					Endif
		
					While (cAliasQI2)->(!Eof())
					  If (cAliasQAA)->QAA_FILIAL+(cAliasQAA)->QAA_MAT == (cAliasQI2)->QI2_FILRES+(cAliasQI2)->QI2_MATRES
						oSection3:PrintLine()				            
					  Endif	
					  (cAliasQI2)->(dbSkip())
					Enddo
				Endif
			#IFNDEF TOP
				EndIf
			#ENDIF
		
			(cAliasQI2)->(DbCloseArea())
		Endif


	If nSalta == 1	// Salta pagina 
		If nTipoPen == 3
			oSection1:SetPageBreak(.T.) 
		ElseIF 	nTipoPen == 2
				oSection2:SetPageBreak(.T.) 		
			Else	
				oSection1:SetPageBreak(.T.) 				
			Endif
		Endif		
    Endif

	(cAliasQAA)->(dbSkip())
    
	oSection1:Finish()
	oSection2:Finish()
	oSection3:Finish()

Enddo

(cAliasQAA)->(DbCloseArea())

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QNCR100R3³ Autor ³ Aldo Marini Junior    ³ Data ³ 07.11.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Pendencias por Usuario                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QNCR100(void)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Aldo        ³12/12/01³ ---- ³ Alteracao na IndRegua para TopConnect    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function QNCR100R3
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis Locais (Basicas)                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cDesc1 	:= STR0001		//"Relatorio de Pendencias por Usuario."
Local cDesc2 	:= STR0002		//"Ser  impresso de acordo com os parametros solicitados pelo usuario."
Local cDesc3 	
Local cString	:= "QAA"   		// alias do arquivo principal (Base)
Local aOrd      := {OemToAnsi(STR0003),;	// "Matricula"
					OemToAnsi(STR0004)}		// "Nome"
Local wnRel     := "QNCR100"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis Private(Basicas)                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aReturn  := { STR0005, 1,STR0006, 2, 2, 1,"",1 }	//"Zebrado"###"Administra‡„o"
Private nomeprog := "QNCR100"
Private aLinha   := {}
Private nLastKey := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis Utilizadas na funcao IMPR                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private Titulo	 := STR0007		//"PENDENCIAS POR USUARIO"
Private cCabec
Private AT_PRG  := "QNCR100"
Private cCabec0 := 0
Private cCabec1	:= ""
Private cCabec2	:= ""
Private cCabec3	:= ""
Private Li      := 60
Private m_pag	:= 1
Private Tamanho:= "P"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis Private(Programa)                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nOrdem
INCLUI := .F.	// Utilizado devido algumas funcoes de retorno de descricao/nome
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

pergunte("QNR101",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01        //  Filial  De                               ³
//³ mv_par02        //  Filial  Ate                              ³
//³ mv_par03        //  Ano De                                   ³
//³ mv_par04        //  Ano Ate                                  ³
//³ mv_par05        //  Plano de Acao De                         ³
//³ mv_par06        //  Plano de Acao Ate                        ³
//³ mv_par07        //  Revisao Acao De                          ³
//³ mv_par08        //  Revisao Acao Ate                         ³
//³ mv_par09        //  Ficha NC De                              ³
//³ mv_par10        //  Ficha NC Ate                             ³
//³ mv_par11        //  Revisao FNC De                           ³
//³ mv_par12        //  Revisao FNC Ate                          ³
//³ mv_par13        //  Usuario De                               ³
//³ mv_par14        //  Usuario Ate                              ³
//³ mv_par15        //  Tipo pendencia 1-Ambas/2-FNC/3-Plano/4-Etapas ³
//³ mv_par16        //  Salta Pag.Usr. 1-Sim/2-Nao               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:="QNCR100"            //Nome Default do relatorio em Disco
wnrel:=SetPrint(cString,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,Tamanho)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carregando variaveis mv_par?? para Variaveis do Sistema.     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nOrdem    := aReturn[8]
cFilDe    := mv_par01
cFilAte   := mv_par02
cAnoDe    := mv_par03 + Iif(Val(mv_par03) > 0,"0101", "")
cAnoAte   := mv_par04 + Iif(Val(mv_par04) > 0,"1231", "")
cAcaoDe   := mv_par05
cAcaoAte  := mv_par06
cRevADe   := mv_par07
cRevAAte  := mv_par08
cFncDe	  := mv_par09
cFncAte   := mv_par10
cRevFDe   := mv_par11
cRevFAte  := mv_par12
cFilDeUsr := mv_par13
CFilAteUsr:= mv_par14
cMatDe    := mv_par15
cMatAte   := mv_par16
nTipoPen  := mv_par17
nSalta	  := mv_par18

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If	nLastKey == 27
	Return
Endif

RptStatus({|lEnd| QNCR100Imp(@lEnd,wnRel,cString)},Titulo)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³QNCR100Imp³ Autor ³ Aldo Marini Junior    ³ Data ³ 07.11.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao das pendencias por Usuarios                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³QNCR100Imp(lEnd,wnRel,cString)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lEnd        - A‡Æo do Codelock                             ³±±
±±³          ³ wnRel       - T¡tulo do relat¢rio                          ³±±
±±³Parametros³ cString     - Mensagem                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QNCR100                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function QNCR100Imp(lEnd,WnRel,cString)
#IFNDEF TOP
	Local cArqNtx2,cArqNtx3,cArqNtx5
	Local cIndCond2,cIndCond3,cIndCond5
	Local cFor2,cFor3,cFor5
#ELSE
	Local cQuery	 := ""
#ENDIF
Local cAliasQAA	 := "QAA"
Local cAliasQI2	 := "QI2"
Local cAliasQI3	 := "QI3"
Local cAliasQI5	 := "QI5"
Local aPerSit     := {"  0 %"," 25 %"," 50 %"," 75 %","100 %","REPROV"}
Local aQI2Tipo    := {}
Local aQI3Tipo    := {}
Local aSit        := {}
Local cQncBale    := GETMV("MV_QNCBALE")

Private lPrimeira := .T.
Private lCabFirst := .T.

QNCCBOX("QI2_TPFIC",@aQI2Tipo)
QNCCBOX("QI3_TIPO",@aQI3Tipo)
QNCCBOX("QI2_STATUS",@aSit)

#IFDEF TOP
	If TcSrvType() != "AS/400"
		cAliasQAA := "QAATRB"

		cQuery := ""

		// QI5 - Acao Corretiva x Acoes
		If nTipoPen == 1 .Or. nTipoPen == 4
			cQuery += "SELECT "
			cQuery += "	QAA.QAA_FILIAL,QAA.QAA_MAT,QAA.QAA_NOME "
			cQuery += "FROM "
			cQuery += RetSqlName("QAA")+ " QAA, "+RetSqlName("QI5")+" QI5 "
			cQuery += "WHERE "
			cQuery += "	QAA.QAA_FILIAL 	= QI5.QI5_FILMAT AND "
			cQuery += "	QAA.QAA_MAT 	= QI5.QI5_MAT	 AND "
			cQuery += "	QI5.QI5_FILIAL	>= '"+cFilDe+"'  AND QI5.QI5_FILIAL	<= '"+cFilAte+"' AND "
			cQuery += "	QI5.QI5_CODIGO	>= '"+cAcaoDe+"' AND QI5.QI5_CODIGO	<= '"+cAcaoAte+"' AND "
			cQuery += "	QI5.QI5_REV		>= '"+cRevADe+"' AND QI5.QI5_REV	<= '"+cRevAAte+"' AND "
			cQuery += "	QI5.QI5_FILMAT  BETWEEN '"+cFilDeUsr+"' AND '"+cFilAteUsr+"' AND "
			cQuery += "	QI5.QI5_MAT  BETWEEN '"+cMatDe+"' AND '"+cMatAte+"' AND "
			cQuery += "	QI5.QI5_PRAZO	>= '"+cAnoDe+"' AND QI5.QI5_PRAZO <= '"+cAnoAte+"' AND "
			If cQncBale == "2"
				cQuery += "	QI5.QI5_PEND	= 'S' AND "
			EndIf
			cQuery += "	QI5.QI5_STATUS	<> '4' AND "
			cQuery += "	QAA.D_E_L_E_T_ <> '*' AND "
			cQuery += "	QI5.D_E_L_E_T_ <> '*' "
		EndIf
		
		If nTipoPen == 1
        	cQuery += "UNION "
       	EndIf

		// QI3 - Plano de Acoes
		If nTipoPen == 1 .Or. nTipoPen == 3
			cQuery += "SELECT "
			cQuery += "	QAA.QAA_FILIAL,QAA.QAA_MAT,QAA.QAA_NOME "
			cQuery += "FROM "
			cQuery += RetSqlName("QAA")+ " QAA, "+RetSqlName("QI3")+" QI3 "
			cQuery += "WHERE "       	
			cQuery += "	QAA.QAA_FILIAL 	= QI3.QI3_FILMAT AND "
			cQuery += "	QAA.QAA_MAT 	= QI3.QI3_MAT	 AND "
			cQuery += "	QI3.QI3_FILIAL	>= '"+cFilDe+"' AND QI3.QI3_FILIAL	<= '"+cFilAte+"' AND "
			cQuery += "	QI3.QI3_CODIGO	>= '"+cAcaoDe+"' AND QI3.QI3_CODIGO	<= '"+cAcaoAte+"' AND "
			cQuery += "	QI3.QI3_REV		>= '"+cRevADe+"' AND QI3.QI3_REV	<= '"+cRevAAte+"' AND "
			cQuery += "	QI3.QI3_FILMAT  BETWEEN '"+cFilDeUsr+"' AND '"+cFilAteUsr+"' AND "
			cQuery += "	QI3.QI3_MAT  BETWEEN '"+cMatDe+"' AND '"+cMatAte+"' AND "
			cQuery += "	QI3.QI3_ENCPRE >= '"+cAnoDe+"' AND QI3.QI3_ENCPRE <= '"+cAnoAte+"' AND "
			cQuery += "	QI3.QI3_ENCREA = '        ' AND "
			cQuery += "	QAA.D_E_L_E_T_ <> '*' AND "
			cQuery += "	QI3.D_E_L_E_T_ <> '*' "
		EndIf
		
		If nTipoPen == 1
        	cQuery += "UNION "
       	EndIf

		// QI2 - Nao Conformidades
		If nTipoPen == 1 .Or. nTipoPen == 2
			cQuery += "SELECT "
			cQuery += "	QAA.QAA_FILIAL,QAA.QAA_MAT,QAA.QAA_NOME "
			cQuery += "FROM "
			cQuery += RetSqlName("QAA")+ " QAA, "+RetSqlName("QI2")+" QI2 "
			cQuery += "WHERE "
			cQuery += "	QAA.QAA_FILIAL 	= QI2.QI2_FILRES AND "
			cQuery += "	QAA.QAA_MAT 	= QI2.QI2_MATRES AND "
			cQuery += "	QI2.QI2_FILIAL	>= '"+cFilDe+"'  AND QI2.QI2_FILIAL	<= '"+cFilAte+"' AND "
			cQuery += "	QI2.QI2_FNC		>= '"+cFncDe+"'  AND QI2.QI2_FNC	<= '"+cFncAte+"' AND "
			cQuery += "	QI2.QI2_REV		>= '"+cRevFDe+"' AND QI2.QI2_REV	<= '"+cRevFAte+"' AND "
			cQuery += "	QI2.QI2_FILRES  BETWEEN '"+cFilDeUsr+"' AND '"+cFilAteUsr+"' AND "
			cQuery += "	QI2.QI2_MATRES  BETWEEN '"+cMatDe+"' AND '"+cMatAte+"' AND "
			cQuery += "	( 	(QI2.QI2_CONREA = '        ' AND QI2.QI2_CONPRE = '      ') OR "
			cQuery += "		(QI2.QI2_CONREA = '        ' AND QI2.QI2_CONPRE <> '      ' AND (QI2.QI2_CONPRE >= '"+cAnoDe+"' AND QI2.QI2_CONPRE <= '"+cAnoAte+"'))	) AND "
			cQuery += "	QAA.D_E_L_E_T_ <> '*' AND "
			cQuery += "	QI2.D_E_L_E_T_ <> '*' "
		EndIf
				
		cQuery += "GROUP BY QAA.QAA_FILIAL,QAA.QAA_MAT,QAA.QAA_NOME"
		cQuery := ChangeQuery(cQuery)
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQAA,.T.,.T.)

		(cAliasQAA)->(DbGoTop())
	Else
#ELSE
		// Plano de Acao
		If nTipoPen == 1 .Or. nTipoPen == 3	
		
			dbSelectArea("QI3")
			cIndCond3:= "QI3->QI3_FILMAT+QI3->QI3_MAT+QI3->QI3_CODIGO+QI3->QI3_REV"
			cFor3:= 'QI3->QI3_FILIAL >="'+cFilDe+  '".And. QI3->QI3_FILIAL <="'+cFilAte+'" .And. '
			cFor3+= 'QI3->QI3_CODIGO>= "'+cAcaoDe+ '".And.QI3->QI3_CODIGO<="' +cAcaoAte+'" .And. '
			cFor3+= 'QI3->QI3_REV >= "' +cRevADe+  '".And. QI3->QI3_REV <= "' +cRevAAte+'" .And. '
			cFor3+= 'QI3->QI3_FILMAT+QI3->QI3_MAT >= "'+cFilDeUsr+cMatDe+'" .And. '
			cFor3+= 'QI3->QI3_FILMAT+QI3->QI3_MAT <= "'+cFilAteUsr+cMatAte+'" .And. '
			cFor3+= 'str(year(QI3->QI3_ENCPRE),4)>= "'+cAnoDe+ '" .And. str(YEAR(QI3->QI3_ENCPRE),4)<="'+cAnoAte+'".And.'
			If Upper(TcGetDb()) $ "DB2/400"
				cFor3+= "DTOS(QI3->QI3_ENCREA)=='        '"
			Else
				cFor3+= "EMPTY(DTOS(QI3->QI3_ENCREA))"
		    Endif
			cArqNtx3  := CriaTrab(NIL,.F.)
			IndRegua("QI3",cArqNtx3,cIndCond3,,cFor3,STR0008)		//"Selecionando Registros..."
			DbGoTop()
		Endif
		
		// Ficha de Ocorrencia/Nao-conformidades
		If nTipoPen == 1 .Or. nTipoPen == 2
			dbSelectArea("QI2")
			cIndCond2:= "QI2->QI2_FILRES+QI2->QI2_MATRES+QI2->QI2_FNC+QI2->QI2_REV"
			cFor2:= 'QI2->QI2_FILIAL >="'+cFilDe+  '".And. QI2->QI2_FILIAL <="'+cFilAte+'" .And. '
			cFor2+= 'QI2->QI2_FNC>= "'+cFncDe+ '".And.QI2->QI2_FNC<="' +cFncAte+'" .And. '
			cFor2+= 'QI2->QI2_REV >= "' +cRevFDe+  '".And. QI2->QI2_REV <= "' +cRevFAte+'" .And. '
			cFor2+= 'QI2->QI2_FILRES+QI2->QI2_MATRES >= "'+cFilDeUsr+cMatDe+'" .And. '
			cFor2+= 'QI2->QI2_FILRES+QI2->QI2_MATRES <= "'+cFilAteUsr+cMatAte+'" .And. ' 
			If Upper(TcGetDb()) $ "DB2/400"
				cFor2+= 'DTOS(QI2->QI2_CONPRE)=="        " .and. str(year(QI2->QI2_CONPRE),4)>= "'+cAnoDe+ '" .And. str(YEAR(QI2->QI2_CONPRE),4)<="'+cAnoAte+'".and. (DTOS(QI2->QI2_CONREA)=="        ".or. DTOS(QI2->QI2_CONPRE)=="        ").And.'"
				cFor2+= 'DTOS(QI2->QI2_CONREA)=="        "'
			Else  
				cFor2+= '(!empty(QI2->QI2_CONPRE) .and. str(year(QI2->QI2_CONPRE),4)>= "'+cAnoDe+ '" .And. str(YEAR(QI2->QI2_CONPRE),4)<="'+cAnoAte+'".and. empty(DTOS(QI2->QI2_CONREA)).or. empty(QI2->QI2_CONPRE).And.'"
				cFor2+= 'EMPTY(DTOS(QI2->QI2_CONREA)))'
		    Endif
		    
			cArqNtx2  := CriaTrab(NIL,.F.)
			IndRegua("QI2",cArqNtx2,cIndCond2,,cFor2,STR0008)		//"Selecionando Registros..."
			DbGoTop()
		Endif
		
		// Etapas/Passos do Plano de Acao
		If nTipoPen == 1 .Or. nTipoPen == 4
			dbSelectArea("QI5")
			cIndCond5:= 'QI5->QI5_FILMAT+QI5->QI5_MAT+QI5->QI5_CODIGO+QI5->QI5_REV'
			cFor5:= 'QI5->QI5_FILIAL >="'+cFilDe+  '".And. QI5->QI5_FILIAL <="'+cFilAte+'" .And. '
			cFor5+= 'QI5->QI5_CODIGO>= "'+cAcaoDe+ '".And.QI5->QI5_CODIGO<="' +cAcaoAte+'" .And. '
			cFor5+= 'QI5->QI5_REV >= "' +cRevADe+  '".And. QI5->QI5_REV <= "' +cRevAAte+'" .And. '
			cFor5+= 'QI5->QI5_FILMAT+QI5->QI5_MAT >= "'+cFilDeUsr+cMatDe+'" .And. '
			cFor5+= 'QI5->QI5_FILMAT+QI5->QI5_MAT <= "'+cFilAteUsr+cMatAte+'" .And. '           
			cFor5+= 'str(year(QI5->QI5_PRAZO),4)>= "'+cAnoDe+ '" .And. str(YEAR(QI5->QI5_PRAZO),4)<="'+cAnoAte+'".And.' 
			If cQncBale == "2"
		   		cFor5+= 'QI5->QI5_PEND="S" .And.'
		   	Endif
			cFor5+= 'QI5->QI5_STATUS <> "4"' 
		
			cArqNtx5  := CriaTrab(NIL,.F.)
			IndRegua("QI5",cArqNtx5,cIndCond5,,cFor5,STR0008)		//"Selecionando Registros..."
			DbGoTop()
		Endif
		
		
		dbSelectArea("QAA")
		If nOrdem == 1	// Matricula
			dbSetOrder(1)
		ElseIf nOrdem == 2	// Nome
			dbSetOrder(3)
		Endif
		
		dbSeek(cFilDeUsr,.T.)
#ENDIF

#IFDEF TOP
	EndIf
#ENDIF

While (cAliasQAA)->(!Eof()) .And. cFilDeUsr <= (cAliasQAA)->QAA_FILIAL .And. cFilAteUsr >= (cAliasQAA)->QAA_FILIAL
	If lEnd
		Li++
		Exit
	EndIf

	If (cAliasQAA)->QAA_MAT >= cMatDe .And. (cAliasQAA)->QAA_MAT <= cMatAte

        lPrimeira := .T.

		// Etapas/Passos do Plano de Acao
		If nTipoPen == 1 .Or. nTipoPen == 4
			#IFDEF TOP
				If TcSrvType() != "AS/400"
					cAliasQI5 := "QI5TRB"
					
					cQuery := "SELECT "
					cQuery += "		QI5.QI5_FILMAT,QI5.QI5_MAT,QI5.QI5_CODIGO,QI5.QI5_REV,QI5.QI5_TPACAO,QI5.QI5_STATUS,QI5.QI5_PRAZO "
					cQuery += "FROM "+RetSqlName("QI5")+" QI5 "
					cQuery += "WHERE "
					cQuery += "	QI5.QI5_FILIAL	>= '"+cFilDe+"'  AND QI5.QI5_FILIAL	<= '"+cFilAte+"' AND "
					cQuery += "	QI5.QI5_CODIGO	>= '"+cAcaoDe+"' AND QI5.QI5_CODIGO	<= '"+cAcaoAte+"' AND "
					cQuery += "	QI5.QI5_REV		>= '"+cRevADe+"' AND QI5.QI5_REV	<= '"+cRevAAte+"' AND "  
					cQuery += "	QI5.QI5_FILMAT  = '"+(cAliasQAA)->QAA_FILIAL+"' AND "
					cQuery += "	QI5.QI5_MAT     = '"+(cAliasQAA)->QAA_MAT+"' AND "
					cQuery += "	QI5.QI5_PRAZO	>= '"+cAnoDe+"' AND QI5.QI5_PRAZO <= '"+cAnoAte+"' AND "
					If cQncBale == "2"
						cQuery += "	QI5.QI5_PEND	= 'S' AND "
					EndIf
					cQuery += "	QI5.QI5_STATUS	<> '4' AND "
					cQuery += "	QI5.D_E_L_E_T_ <> '*' "
					cQuery := ChangeQuery(cQuery)
					
					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQI5,.T.,.T.)
					
					TcSetField(cAliasQI5,"QI5_PRAZO","D")
					
					(cAliasQI5)->(DbGoTop())
				EndIf
			#ELSE
				dbSelectArea("QI5")
				If dbSeek((cAliasQAA)->QAA_FILIAL+(cAliasQAA)->QAA_MAT)
			#ENDIF
				lCabFirst := .T.
				While (cAliasQI5)->(!Eof()) .And. (cAliasQAA)->QAA_FILIAL+(cAliasQAA)->QAA_MAT == (cAliasQI5)->QI5_FILMAT+(cAliasQI5)->QI5_MAT

					If lEnd
						Li++
						@ PROW()+1,001 PSAY STR0034 //"CANCELADO PELO OPERADOR"
						Exit
					EndIf

					If Li > 56
						cabec(Titulo,cCabec1,cCabec2,wnrel,Tamanho)					
						lPrimeira := .T.
						lCabFirst := .T.
					Endif
					
					If lPrimeira
						Li++
						@Li,00 PSAY OemToAnsi(STR0009+" "+(cAliasQAA)->QAA_FILIAL+"-"+(cAliasQAA)->QAA_MAT+" "+(cAliasQAA)->QAA_NOME)	// "Usuario:"
						lPrimeira := .F.
						Li++						
					Endif
					If lCabFirst
						Li+=2
						@ Li,00 PSAY OemToAnsi(STR0035)		// Planos/Etapas  Tipo Acao                      % Acao  Previsao
						Li++
						@ Li,00 PSay __PrtFatLine()  
						Li++
						lCabFirst := .F.
					Endif
					@ Li,00 PSAY TransForm((cAliasQI5)->QI5_CODIGO,PesqPict("QI5","QI5_CODIGO"))+"-"+(cAliasQI5)->QI5_REV+" "+(cAliasQI5)->QI5_TPACAO+"-"+Left(FQNCDSX5("QD",(cAliasQI5)->QI5_TPACAO),25)+"   "+aPerSit[Val((cAliasQI5)->QI5_STATUS)+1]+"   "+Padr(DtoC((cAliasQI5)->QI5_PRAZO),10)
					Li++
					(cAliasQI5)->(dbSkip())
				Enddo
			#IFNDEF TOP
			EndIf
			#ENDIF
		
			(cAliasQI5)->(DbCloseArea())
		Endif
       

		// Plano de Acao
		If nTipoPen == 1 .Or. nTipoPen == 3
			#IFDEF TOP
				cAliasQI3 := "QI3TRB"

				cQuery := "SELECT "
				cQuery += "	QI3.QI3_FILMAT,QI3.QI3_MAT,QI3.QI3_CODIGO,QI3.QI3_REV,QI3.QI3_ABERTU,QI3.QI3_ENCPRE,QI3.QI3_STATUS,QI3.QI3_TIPO "
				cQuery += "FROM "
				cQuery += RetSqlName("QI3")+" QI3 "
				cQuery += "WHERE "       	
				cQuery += "	QI3.QI3_FILIAL	>= '"+cFilDe+"' AND QI3.QI3_FILIAL	<= '"+cFilAte+"' AND "
				cQuery += "	QI3.QI3_CODIGO	>= '"+cAcaoDe+"' AND QI3.QI3_CODIGO	<= '"+cAcaoAte+"' AND "
				cQuery += "	QI3.QI3_REV		>= '"+cRevADe+"' AND QI3.QI3_REV	<= '"+cRevAAte+"' AND "
				cQuery += "	QI3.QI3_FILMAT  = '"+(cAliasQAA)->QAA_FILIAL+"' AND "
				cQuery += "	QI3.QI3_MAT     = '"+(cAliasQAA)->QAA_MAT+"' AND "
				cQuery += "	QI3.QI3_ENCPRE >= '"+cAnoDe+"' AND QI3.QI3_ENCPRE <= '"+cAnoAte+"' AND "
				cQuery += "	QI3.QI3_ENCREA = '        ' AND "
				cQuery += "	QI3.D_E_L_E_T_ <> '*' "
				cQuery := ChangeQuery(cQuery)
								
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQI3,.T.,.T.)

				TcSetField(cAliasQI3,"QI3_ABERTU","D")
				TcSetField(cAliasQI3,"QI3_ENCPRE","D")
				
				(cAliasQI3)->(DbGoTop())
			#ELSE
				dbSelectArea("QI3")
				If dbSeek((cAliasQAA)->QAA_FILIAL+(cAliasQAA)->QAA_MAT)
			#ENDIF
				lCabFirst := .T.
				While (cAliasQI3)->(!Eof()) .And. (cAliasQAA)->QAA_FILIAL+(cAliasQAA)->QAA_MAT == (cAliasQI3)->QI3_FILMAT+(cAliasQI3)->QI3_MAT

					If lEnd
						Li++
						@ PROW()+1,001 PSAY STR0034 //"CANCELADO PELO OPERADOR"
						Exit
					EndIf

					If Li > 56
						cabec(Titulo,cCabec1,cCabec2,wnrel,Tamanho)					
						lPrimeira := .T.
						lCabFirst := .T.
					Endif
					
					If lPrimeira
						Li++
						@Li,00 PSAY OemToAnsi(STR0009+" "+(cAliasQAA)->QAA_FILIAL+"-"+(cAliasQAA)->QAA_MAT+" "+(cAliasQAA)->QAA_NOME)	// "Usuario:"
						lPrimeira := .F.
						Li++						
					Endif
					If lCabFirst
						Li+=2
						@ Li,00 PSAY OemToAnsi(STR0010)		// "Plano de Acao  Dt.Abertura Dt.Enc.Prev. Status          Tipo"
						Li++
						@ Li,00 PSay __PrtFatLine()  
						Li++
						lCabFirst := .F.
					Endif
					@ Li,00 PSAY TransForm((cAliasQI3)->QI3_CODIGO,PesqPict("QI3","QI3_CODIGO"))+"-"+(cAliasQI3)->QI3_REV+" "+PADR(DTOC((cAliasQI3)->QI3_ABERTU),10)+"  "+PADR(DTOC((cAliasQI3)->QI3_ENCPRE),10)+"   "+PADR(aSit[Val((cAliasQI3)->QI3_STATUS)],15)+" "+PADR(aQI3Tipo[Val((cAliasQI3)->QI3_TIPO)],15)
					Li++
					(cAliasQI3)->(dbSkip())
				Enddo
			#IFNDEF TOP
				EndIf
			#ENDIF
		
			(cAliasQI3)->(DbCloseArea())
		Endif

		// Ficha Ocorrencia/Nao-conformidade
		If nTipoPen == 1 .Or. nTipoPen == 2
			#IFDEF TOP
				cAliasQI2 := "QI2TRB"

				cQuery := "SELECT "
				cQuery += "	QI2.QI2_FILRES,QI2.QI2_MATRES,QI2.QI2_FNC,QI2.QI2_REV,QI2.QI2_OCORRE,QI2.QI2_CONPRE,QI2.QI2_STATUS,QI2.QI2_TPFIC "
				cQuery += "FROM "
				cQuery += RetSqlName("QI2")+" QI2 "
				cQuery += "WHERE "
				cQuery += "	QI2.QI2_FILIAL	>= '"+cFilDe+"'  AND QI2.QI2_FILIAL	<= '"+cFilAte+"' AND "
				cQuery += "	QI2.QI2_FNC		>= '"+cFncDe+"'  AND QI2.QI2_FNC	<= '"+cFncAte+"' AND "
				cQuery += "	QI2.QI2_REV		>= '"+cRevFDe+"' AND QI2.QI2_REV	<= '"+cRevFAte+"' AND "
				cQuery += "	QI2.QI2_FILRES  = '"+(cAliasQAA)->QAA_FILIAL+"' AND "
				cQuery += "	QI2.QI2_MATRES  = '"+(cAliasQAA)->QAA_MAT+"' AND "
				cQuery += "	( 	(QI2.QI2_CONREA = '        ' AND QI2.QI2_CONPRE = '      ') OR "
				cQuery += "		(QI2.QI2_CONREA = '        ' AND QI2.QI2_CONPRE <> '      ' AND (QI2.QI2_CONPRE >= '"+cAnoDe+"' AND QI2.QI2_CONPRE <= '"+cAnoAte+"'))	) AND "
				cQuery += "	QI2.D_E_L_E_T_ <> '*' "
				cQuery := ChangeQuery(cQuery)
				
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQI2,.T.,.T.)

				TcSetField(cAliasQI2,"QI2_OCORRE","D")
				TcSetField(cAliasQI2,"QI2_CONPRE","D")
				
				(cAliasQI2)->(DbGoTop())
			#ELSE
				dbSelectArea("QI2")
				If dbSeek((cAliasQAA)->QAA_FILIAL+(cAliasQAA)->QAA_MAT)
			#ENDIF
				lCabFirst := .T.
				While (cAliasQI2)->(!Eof()) .And. (cAliasQAA)->QAA_FILIAL+(cAliasQAA)->QAA_MAT == (cAliasQI2)->QI2_FILRES+(cAliasQI2)->QI2_MATRES

					If lEnd
						Li++
						@ PROW()+1,001 PSAY STR0034 //"CANCELADO PELO OPERADOR"
						Exit
					EndIf

					If Li > 56
						cabec(Titulo,cCabec1,cCabec2,wnrel,Tamanho)					
						lPrimeira := .T.
						lCabFirst := .T.
					Endif
					
					If lPrimeira
						Li++
						@Li,00 PSAY OemToAnsi(STR0009+" "+(cAliasQAA)->QAA_FILIAL+"-"+(cAliasQAA)->QAA_MAT+" "+(cAliasQAA)->QAA_NOME)	// "Usuario:"
						lPrimeira := .F.
						lCabFirst := .T.
					Endif

					If lCabFirst
						Li+=2
						@ Li,00 PSAY OemToAnsi(STR0011)	// "Ficha N.Conf.  Dt.Abertura Dt.Conc.Prev. Status          Tipo"
						Li++
						@ Li,00 PSay __PrtFatLine()  
						lCabFirst := .F.
						Li++
					Endif

					@ Li,00 PSAY TransForm((cAliasQI2)->QI2_FNC,PesqPict("QI2","QI2_FNC"))+"-"+(cAliasQI2)->QI2_REV+" "+PADR(DTOC((cAliasQI2)->QI2_OCORRE),10)+"  "+PADR(DTOC((cAliasQI2)->QI2_CONPRE),10)+"    "+PADR(aSit[Val((cAliasQI2)->QI2_STATUS)],15)+" "+PADR(aQI2Tipo[Val((cAliasQI2)->QI2_TPFIC)],15)
					Li++
					(cAliasQI2)->(dbSkip())
				Enddo
			#IFNDEF TOP
				EndIf
			#ENDIF
		
			(cAliasQI2)->(DbCloseArea())
		Endif
		If !lPrimeira .And. nSalta == 1	// Salta pagina a cada usuario
           Li := 60
		Endif
	Endif

	(cAliasQAA)->(dbSkip())
Enddo

If !lPrimeira
	Roda(0," ",Tamanho)
Endif

(cAliasQAA)->(DbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Termino do relatorio                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFNDEF TOP
dbSelectArea("QI2")
Set Filter to
RetIndex()
dbSetOrder(1)

dbSelectArea("QI3")
Set Filter to
RetIndex()
dbSetOrder(1)

dbSelectArea("QI5")
Set Filter to
RetIndex()
dbSetOrder(1)
#ENDIF

Set Device To Screen
If aReturn[5] == 1
	Set Printer To
	dbCommit()
	OurSpool(wnrel)
Endif
MS_FLUSH()

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ AjustaSX1()   ³ Autor ³Rafael S. Bernardi³ Data ³ 12/10/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Altera grupo QNR100 no SX1			                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QNCR100                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function AjustaSX1()

Local cAlias  := "SX1"
Local cDef01  := "Todas" //Valores a serem alterados:
Local cDefEng := "All"   //de "Ambas" para "Todas"
Local aArea := GetArea()

DBSelectArea(cAlias)
aHelpP:={{"Informe o ano inicial previsto para con-","clusao da pendencia. Pendencias que nao","tem previsao serao sempre consideradas."},{"Informe o ano final previsto para con-","clusao da pendencia. Pendencias que nao","tem previsao serao sempre consideradas."}}
aHelpE:={{"Informe el año inicial previsto para la ","conclusion de la pendencia.Pendencias","que no tienen prevision  se ","consideraran siempre."},{"Informe el año final previsto para la ","conclusion de la pendencia.Pendencias","que no tienen prevision  se ","consideraran siempre."}}
aHelpS:={{"Enter the estimated initial year to ","close the pending item.Pending items","not estimated in the report will","always be considered."},{"Enter the estimated final year to ","close the pending item.Pending items","not estimated in the report will","always be considered."}}
PutSX1Help("P.QNR10103.",aHelpP[1],aHelpE[1],aHelpS[1])
PutSX1Help("P.QNR10104.",aHelpP[2],aHelpE[2],aHelpS[2])
DBSetOrder(1)
If DBSeek(cPerg + "15")
	If !(SX1->X1_DEF01   == cDef01) .OR.;
	   !(SX1->X1_DEFSPA1 == cDef01) .OR.;
	   !(SX1->X1_DEFSPA1 == cDefEng)
	   
	   	RecLock(cAlias)
	   	
	   	SX1->X1_DEF01    := cDef01  //"Todas"
	   	SX1->X1_DEFSPA1  := cDef01  //"Todas"
	   	SX1->X1_DEFENG1  := cDefEng //"All"
		
		MSUnlock()
	EndIF
Endif	

DBSelectArea(cAlias)
DBSetOrder(1)
If dbSeek("QNR101    05")
    If Alltrim(SX1->X1_F3) == "QI3"
		RecLock("SX1",.f.)
   	 	Replace SX1->X1_F3 With "QI32"
		MsUnlock()
    Endif
Endif

DBSelectArea(cAlias)
DBSetOrder(1)
If dbSeek("QNR101    06")
    If Alltrim(SX1->X1_F3) == "QI3"
		RecLock("SX1",.f.)
   	 	Replace SX1->X1_F3 With "QI32"
		MsUnlock()
    Endif
Endif

DBSelectArea(cAlias)
DBSetOrder(1)
If dbSeek("QNR101    09")
	If Alltrim(SX1->X1_F3) == "QI2"
		RecLock("SX1",.f.)
	    Replace SX1->X1_F3 With "QI22"
		MsUnlock()
	Endif
Endif

DBSelectArea(cAlias)
DBSetOrder(1)
If dbSeek("QNR101    10")
	If Alltrim(SX1->X1_F3) == "QI2"
		RecLock("SX1",.f.)
	    Replace SX1->X1_F3 With "QI22"
		MsUnlock()
	Endif
Endif

dbSelectArea("SX1")
dbSetOrder(1)
If dbSeek("QNR101    05")
		If SX1->X1_TAMANHO <> 15 
		RecLock("SX1",.f.)
     	dbDelete()
		MsUnlock()
	Endif
Endif

If dbSeek("QNR101    06")
	If SX1->X1_TAMANHO <> 15 
		RecLock("SX1",.f.)
     	dbDelete()
		MsUnlock()
	Endif
Endif

If dbSeek("QNR101    09")
	If SX1->X1_TAMANHO <> 15 
		RecLock("SX1",.f.)
     	dbDelete()
		MsUnlock()
	Endif
Endif

If dbSeek("QNR101    10")
	If SX1->X1_TAMANHO <> 15 
		RecLock("SX1",.f.)
     	dbDelete()
		MsUnlock()
	Endif
Endif

PutSx1("QNR101","01","Filial De ?"			,"?De Sucursal ?"		,"From Branch ?"	,"mv_ch1","C",2,0,0,"G"," ","SM0_01"	," ","S","mv_par01")
PutSx1("QNR101","02","Filial Ate ?"			,"?A Sucursal ?"		,"To Branch ?"		,"mv_ch2","C",2,0,0,"G"," ","SM0_01"	," ","S","mv_par02")
PutSx1("QNR101","03","Ano De ?"				,"?De Ano ?"			,"From Year ?"		,"mv_ch3","C",4,0,0,"G"," ",""			," ","S","mv_par03")
PutSx1("QNR101","04","Ano Ate ?"			,"?A  Ano ?"			,"To Year ?"		,"mv_ch4","C",4,0,0,"G"," ",""			," ","S","mv_par04")

PutSx1("QNR101","05","Plano de Acao De ?"	,"?De Plan de Accion ?" ,"From Action Plan ?"	,"mv_ch5","C",15,0,0,"G","","QI32","","S","mv_par05")
PutSx1("QNR101","06","Plano de Acao Ate ?"	,"?A Plan de Accion ?"  ,"To Action Plan ?"		,"mv_ch6","C",15,0,0,"G","","QI32","","S","mv_par06")
PutSx1("QNR101","07","Revisao Plano De ?"	,"?De Revision Plan ?"	,"From Revision Plan ?"	,"mv_ch7","C",2,0,0,"G","",""," ","S","mv_par07")
PutSx1("QNR101","08","Revisao Plano Ate ?"	,"?A Revision Plan ?"	,"To Revision Plan ?"	,"mv_ch8","C",2,0,0,"G","",""," ","S","mv_par08")

PutSx1("QNR101","09","Codigo FNC De ?"		,"?De Codigo FNC ?"		,"From FNC Code ?"		,"mv_ch9","C",15,0,0,"G"," ","QI22"," ","S","mv_par09")
PutSx1("QNR101","10","Codigo FNC Ate ?"		,"?A Codigo FNC ?"		,"To FNC Code ?"		,"mv_chA","C",15,0,0,"G"," ","QI22"," ","N","mv_par10")
PutSx1("QNR101","11","Revisao FNC De ?"		,"?De Revision FNC ?"	,"From FNC Revision ?"	,"mv_chB","C",2,0,0,"G","",""," ","S","mv_par11")
PutSx1("QNR101","12","Revisao FNC Ate ?"	,"?A Revision FNC ?"	,"To FNC Revision ?"	,"mv_chC","C",2,0,0,"G","",""," ","S","mv_par12")
PutSx1("QNR101","13","Filial Usr De ?"  	,"?De Sucursal Usr ?"	,"From Branch Usr?"		,"mv_chD","C",2,0,0,"G"," ","SM0"," ","S","mv_par13")
PutSx1("QNR101","14","Filial Usr Ate ?"		,"?A Sucursal Usr ?"	,"To Branch Usr?"		,"mv_chE","C",2,0,0,"G"," ","SM0"," ","S","mv_par14")
PutSx1("QNR101","15","Usuario De ?"			,"?De Usuario ?"		,"From User ?"			,"mv_chF","C",10,0,0,"G"," ","QAA"," ","S","mv_par15")
PutSx1("QNR101","16","Usuario Ate ?"		,"?A Usuario ?"			,"To User ?"			,"mv_chG","C",10,0,0,"G"," ","QAA"," ","S","mv_par16")

PutSx1("QNR101","17","Tipo Pendencia ?"		,"?Tipo Asunto Pendiente ?" ,"Pending Type ?"     ,"mv_chH","N",1,0,0,"C","",""," ","S","mv_par17","Todas","Todas" ,"All"   ,      ,"Ficha NC","Ficha NC","NC Form","Plano de Acao","Plan de Accion","Action Plan","Etapas Plano","Etapas Plan","Plan Stages" )
PutSx1("QNR101","18","Salta Pag.Usuario?"	,"?Salta Pag.Usuario ?"     ,"Skip Page by User ?","mv_chI","N",1,0,0,"C","",""," ","S","mv_par18","Sim","Si","Yes",,"Nao","No","No")

	
RestArea(aArea)

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AJUSTASXB º Autor ³Denis Martins       º Data ³             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria consulta especifica FNC / PLANO	                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ QNCR100                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSXB()
Local aArea := GetArea()
Local aPesq := {}
Local nI    := 0

dbSelectArea("SXB")
dbSetOrder(1)

If !(SXB->(DbSeek("QI22  ")))

	Aadd(aPesq,{"QI22  ", "1", "01", "DB", "Nao Conformidades"  ,"No Conformidades"    ,"Non Conformidades"  ,"QI2"          })
	Aadd(aPesq,{"QI22  ", "2", "01", "02", "Codigo"             ,"Codigo"              ,"Codigo"             ,""})
	Aadd(aPesq,{"QI22  ", "4", "01", "01", "Codigo"             ,"Codigo"              ,"Code"               ,"QI2->QI2_FNC" })
	Aadd(aPesq,{"QI22  ", "4", "01", "02", "Revisao"            ,"Revision"            ,"Revision"           ,"QI2->QI2_REV" })
	Aadd(aPesq,{"QI22  ", "4", "01", "03", "Descricao"          ,"Description"         ,"Description"        ,"QI2->QI2_DESCR"})
	Aadd(aPesq,{"QI22  ", "5", "01", "  ", " "                  ," "                   ," "                  ,"QI2->QI2_FNC" })
	Aadd(aPesq,{"QI22  ", "6", "01", "  ", " "                  ," "                   ," "                  ,'QI2->QI2_OBSOL=="N"' })	
	  
	
	For nI := 1 To Len(aPesq)
		RecLock("SXB",.T.)
		SXB->XB_ALIAS	:= aPesq[nI,1]
		SXB->XB_TIPO 	:= aPesq[nI,2]
		SXB->XB_SEQ    	:= aPesq[nI,3]
		SXB->XB_COLUNA  := aPesq[nI,4]
		SXB->XB_DESCRI	:= aPesq[nI,5]
		SXB->XB_DESCSPA	:= aPesq[nI,6]
		SXB->XB_DESCENG := aPesq[nI,7]
		SXB->XB_CONTEM	:= aPesq[nI,8]
		MsUnlock()
	Next
EndIf
aPesq := {}
If !(SXB->(DbSeek("QI32  ")))

	Aadd(aPesq,{"QI32  ", "1", "01", "DB", "Acao Corretiva"     ,"Accion Correctiva"   ,"Correc.Action"      ,"QI3"          })
	Aadd(aPesq,{"QI32  ", "2", "01", "02", "Codigo"             ,"Codigo"              ,"Code"               ,""})
	Aadd(aPesq,{"QI32  ", "4", "01", "01", "Codigo"             ,"Codigo"              ,"Code"               ,"QI3->QI3_CODIGO" })
	Aadd(aPesq,{"QI32  ", "4", "01", "02", "Revisao"            ,"Revision"            ,"Revision"           ,"QI3->QI3_REV" })
	Aadd(aPesq,{"QI32  ", "4", "01", "03", "Data de Abertura"   ,"Fecha Apertura"      ,"Opening Data"       ,"QI3->QI3_ABERTU"})
	Aadd(aPesq,{"QI32  ", "5", "01", "  ", " "                  ," "                   ," "                  ,"QI3->QI3_CODIGO" })
	Aadd(aPesq,{"QI32  ", "6", "01", "  ", " "                  ," "                   ," "                  ,'QI3->QI3_OBSOL=="N"' })	
	  
	
	For nI := 1 To Len(aPesq)
		RecLock("SXB",.T.)
		SXB->XB_ALIAS	:= aPesq[nI,1]
		SXB->XB_TIPO 	:= aPesq[nI,2]
		SXB->XB_SEQ    	:= aPesq[nI,3]
		SXB->XB_COLUNA  := aPesq[nI,4]
		SXB->XB_DESCRI	:= aPesq[nI,5]
		SXB->XB_DESCSPA	:= aPesq[nI,6]
		SXB->XB_DESCENG := aPesq[nI,7]
		SXB->XB_CONTEM	:= aPesq[nI,8]
		MsUnlock()
	Next
EndIf


RestArea(aArea)

Return NIL
