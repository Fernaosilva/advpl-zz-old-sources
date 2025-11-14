#Include "QIER040.CH"
#Include "PROTHEUS.CH" 
#INCLUDE "REPORT.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QIER040   ºAutor  ³Telso Carneiro      º Data ³  27/06/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Relatorio Resultados                     				  º±±
±±º          ³ (Versao Relatorio Personalizavel)                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Qier040()
Local oReport	
Private lNFQEL    := IIF(QEL->(FieldPos('QEL_NISERI')) > 0,.t.,.f.)  
Private INCLUI	  := .F.

DbSelectArea("QED") // Para ser usado no Laudo
DbSelectArea("QEL") // Para pegar o tamanho do campo
DbSelectArea("QEK") // Para pegar futuramente o tamanho do campo
	
If FindFunction("TRepInUse") .And. TRepInUse()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para parametros                         ³
	//³ mv_par01           //  Do  Produto ?             	         ³
	//³ mv_par02           //  At‚ Produto ?                         ³
	//³ mv_par03           //  Da  RevisÆo ?                         ³
	//³ mv_par04           //  At‚ RevisÆo ?                         ³
	//³ mv_par05           //  Do  Fornecedor ?                      ³
	//³ mv_par06           //  At‚ Fornecedor ?                      ³
	//³ mv_par07           //  Da  Data de Entrada ?                 ³
	//³ mv_par08           //  At‚ Data de Entrada ?                 ³
	//³ mv_par09           //  Do  Lote ?                            ³
	//³ mv_par10           //  At‚ Lote ?                            ³
	//³ mv_par11           //  Impr. Observ. Entr.?                  ³
	//³ mv_par12           //  Rastro de 		   ?                 ³
	//³ mv_par13           //  Rastro ate		   ?                 ³
	//³ mv_par14           //  Imprime todas Medicoes ? 1-Sim        ³
	//³ 				   //                           2-Somente uma³
	//³ mv_par15           //  Imprime Rastreabilidade? 1-Sim        ³
	//³ 				   //                           2-Nao        ³
	//³ mv_par16           //  Nota Fiscal ?                         ³
	//³ mv_par17           //  Serie       ?                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
	Pergunte("QER040",.F.)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	oReport := ReportDef()
	oReport:PrintDialog()
Else

	QIER040R3()
EndIf

Return     

Static Function ReportDef()
Local wnrel   := "QIER040"
Local cDesc1  := STR0001	//"Neste relat¢rio ser„o impressos os resultados obtidos na inspe‡„o"
Local cDesc2  := STR0002	//"das Entradas."
Local cTitulo := STR0003	//"Resultados"                    
Local cPerg   := "QER040"
Private cAliasQEK	:= "QEK"
Private cAliasQEL 	:= "QEL"
Private cAliasQEL2	:= "QEL"
Private cAliasQER 	:= "QER"
Private cAliasQF5 	:= "QF5"
Private cAliasQET 	:= "QET"
Private cAliasQEU 	:= "QEU"

DEFINE REPORT oReport NAME wnrel TITLE cTitulo PARAMETER cPerg ACTION {|oReport| PrintReport(oReport)} DESCRIPTION (cDesc1+cDesc2)
oReport:SetLandscape(.T.)

DEFINE SECTION oSection1 OF oReport TITLE STR0038 TABLES "QEK" LINE STYLE
DEFINE CELL NAME "Periodo"     OF oSection1 			     SIZE   20						CELL BREAK
DEFINE CELL NAME "Produto"     OF oSection1 			     SIZE TamSX3("QEK_PRODUT")[1]+TamSX3("QEK_DESPRO")[1]
DEFINE CELL NAME "QEK_REVI"    OF oSection1 ALIAS "QEK" AUTO SIZE 							CELL BREAK
DEFINE CELL NAME "QEK_FORNEC"  OF oSection1 ALIAS "QEK"      SIZE   55						CELL BREAK
DEFINE CELL NAME "QEK_DTENTR"  OF oSection1 ALIAS "QEK" AUTO SIZE 
DEFINE CELL NAME "QEK_LOTE"    OF oSection1 ALIAS "QEK" AUTO SIZE  							  
DEFINE CELL NAME "QEK_TAMLOT"  OF oSection1 ALIAS "QEK" 	 SIZE TamSX3("QEK_TAMLOT")[1]+3+TamSX3("QEK_UNIMED")[1] TITLE STR0054  //
DEFINE CELL NAME "QTDREJ"	   OF oSection1 				 SIZE TamSX3("QEK_TAMLOT")[1]+3+TamSX3("QEK_UNIMED")[1] TITLE STR0055  //""
DEFINE CELL NAME "QEK_DOCENT"  OF oSection1 ALIAS "QEK" AUTO SIZE
DEFINE CELL NAME "ID"     	   OF oSection1            														BLOCK {|| &(cAliasQEK+"->QEK_PRODUT")+&(cAliasQEK+"->QEK_REVI")+&(cAliasQEK+"->QEK_FORNEC")+DtoS(&(cAliasQEK+"->QEK_DTENTR"))+&(cAliasQEK+"->QEK_NTFISC") } 	 
oSection1:Cell("ID"):Hide()

DEFINE SECTION oSection2 OF oReport TITLE STR0037 TABLES "QEL","QED" LINE STYLE 
DEFINE CELL NAME "LAUDO"  OF oSection2 ALIAS "QEL" 			SIZE TamSX3("QEL_LAUDO")[1]+TamSX3("QED_DESCPO")[1] TITLE STR0017 //"Laudo Entrada"
DEFINE CELL NAME "QEL_DTLAUD" OF oSection2 ALIAS "QEL" AUTO SIZE
DEFINE CELL NAME "QEL_HRLAUD" OF oSection2 ALIAS "QEL" AUTO SIZE
DEFINE CELL NAME "QEL_DTVAL"  OF oSection2 ALIAS "QEL" AUTO SIZE  						  
DEFINE CELL NAME "QEK_NNC"    OF oSection2 ALIAS "QEK" AUTO SIZE 						  	CELL BREAK 
DEFINE CELL NAME "QEL_JUSTLA" OF oSection2 ALIAS "QEL"      SIZE   TamSX3("QEL_JUSTLA")[1]     	CELL BREAK
DEFINE CELL NAME "LIBURG"     OF oSection2                  SIZE   30 TITLE OemToAnsi(STR0030)
DEFINE CELL NAME "OBS"     	  OF oSection2                  SIZE   30 TITLE OemToAnsi(STR0027) LINE BREAK 
oSection2:Cell("LIBURG"):Disable()

DEFINE SECTION oSection3 OF oReport TITLE STR0036 TABLES "QEL","QED" LINE STYLE
DEFINE CELL NAME "LABOR"  	  OF oSection3 ALIAS "QEL" 		 SIZE 32											 TITLE STR0008	  CELL BREAK //"Laboratorio"
DEFINE CELL NAME "QEL_LAUDO"  OF oSection3 ALIAS "QEL" 		 SIZE TamSX3("QEL_LAUDO")[1]+TamSX3("QED_DESCPO")[1]
DEFINE CELL NAME "QEL_DTLAUD" OF oSection3 ALIAS "QEL" 	AUTO SIZE
DEFINE CELL NAME "QEL_HRLAUD" OF oSection3 ALIAS "QEL" 	AUTO SIZE

DEFINE SECTION oSection4 OF oReport TITLE STR0035 TABLES "QE7","QE8"  LINE STYLE
DEFINE CELL NAME "QE7_ENSAIO"  OF oSection4 ALIAS "QE7"      SIZE 70 CELL BREAK
DEFINE CELL NAME "QE7_UNIMED"  OF oSection4 ALIAS "QE7"      SIZE 10
DEFINE CELL NAME "QE7_NOMINA"  OF oSection4 ALIAS "QE7" AUTO SIZE
DEFINE CELL NAME "QE7_LIE"     OF oSection4 ALIAS "QE7" AUTO SIZE
DEFINE CELL NAME "QE7_LSE"     OF oSection4 ALIAS "QE7" AUTO SIZE
DEFINE CELL NAME "QE8_ENSAIO"  OF oSection4 ALIAS "QE8"      SIZE 40 CELL BREAK
DEFINE CELL NAME "QE8_TEXTO"   OF oSection4 ALIAS "QE8" 	 SIZE 80 LINE BREAK

DEFINE SECTION oSection5 OF oReport TITLE STR0010 TABLES "QER","QES","QEQ","QEU","QA2","QET"
DEFINE CELL NAME "QET_INSTR"  OF oSection5 ALIAS "QET"      SIZE   20
DEFINE CELL NAME "QER_ENSRNO" OF oSection5 ALIAS "QER"      SIZE   15	//"Ensaiador"
DEFINE CELL NAME "QER_DTMEDI" OF oSection5 ALIAS "QER" AUTO SIZE
DEFINE CELL NAME "QER_HRMEDI" OF oSection5 ALIAS "QER" AUTO SIZE
DEFINE CELL NAME "QER_AMOSTR" OF oSection5 ALIAS "QER" AUTO SIZE
DEFINE CELL NAME "QES_MEDICA" OF oSection5 ALIAS "QES"      SIZE   50
DEFINE CELL NAME "QEQ_MEDICA" OF oSection5 ALIAS "QEQ"  		      TITLE OemToansi(STR0010) 
DEFINE CELL NAME "QER_RESULT" OF oSection5 ALIAS "QER"      SIZE   10 TITLE OemToansi(STR0056) //"A/R"
DEFINE CELL NAME "QEU_NAOCON" OF oSection5 ALIAS "QEU"      SIZE   10 TITLE OemToansi(STR0057) //"Nao Conf"
DEFINE CELL NAME "QEU_NUMNC"  OF oSection5 ALIAS "QEU"      SIZE   10 TITLE OemToansi(STR0058) //"Nr NCs"
DEFINE CELL NAME "QEU_CLASSE" OF oSection5 ALIAS "QEU"      SIZE   10 TITLE OemToansi(STR0059) //"Classe"
DEFINE CELL NAME "QEU_DEMIQI" OF oSection5 ALIAS "QEU"      SIZE   10 TITLE OemToansi(STR0060) //"Dem.IQI"
DEFINE CELL NAME "QER_RASTRE" OF oSection5 ALIAS "QER"      SIZE   20 TITLE OemToansi(STR0061)  LINE BREAK //"Rastreabilidade"

DEFINE SECTION oSection6 OF oReport TITLE STR0039 TABLES "QEU","QA2","QET","QER","QES" 
DEFINE CELL NAME "QET_INSTR"  OF oSection6 ALIAS "QET"      SIZE   20 TITLE ""
DEFINE CELL NAME "QER_ENSRNO" OF oSection6 ALIAS "QER"      SIZE   15 TITLE ""
DEFINE CELL NAME "QER_DTMEDI" OF oSection6 ALIAS "QER" AUTO SIZE      TITLE ""
DEFINE CELL NAME "QER_HRMEDI" OF oSection6 ALIAS "QER" AUTO SIZE      TITLE ""
DEFINE CELL NAME "QER_AMOSTR" OF oSection6 ALIAS "QER" AUTO SIZE      TITLE ""
DEFINE CELL NAME "QES_MEDICA" OF oSection6 ALIAS "QES"      SIZE   50 TITLE ""
DEFINE CELL NAME "QEQ_MEDICA" OF oSection6 ALIAS "QEQ"  	          TITLE ""
DEFINE CELL NAME "QER_RESULT" OF oSection6 ALIAS "QER"      SIZE   10 TITLE "" 
DEFINE CELL NAME "QA2_TEXTO"  OF oSection6 ALIAS "QA2" 			      TITLE OemToansi(STR0062) //"Cronica"
DEFINE CELL NAME "QEU_NAOCON" OF oSection6 ALIAS "QEU"      SIZE   10 TITLE ""
DEFINE CELL NAME "QEU_NUMNC"  OF oSection6 ALIAS "QEU"      SIZE   10 TITLE ""
DEFINE CELL NAME "QEU_CLASSE" OF oSection6 ALIAS "QEU"      SIZE   10 TITLE ""
DEFINE CELL NAME "QEU_DEMIQI" OF oSection6 ALIAS "QEU"      SIZE   10 TITLE "" LINE BREAK

DEFINE SECTION oSection7 OF oReport TITLE STR0040 TABLES "QET" 
DEFINE CELL NAME "QET_INSTR"  OF oSection7 ALIAS "QET" AUTO SIZE

DEFINE SECTION oSection8 OF oReport TITLE STR0041 TABLES "QF5","QF4","QF6" 
DEFINE CELL NAME "QF4_TIPAMO" OF oSection8 ALIAS "QF4" AUTO SIZE TITLE STR0042 
DEFINE CELL NAME "QF4_PLAMO"  OF oSection8 ALIAS "QF4" AUTO SIZE TITLE STR0043
DEFINE CELL NAME "QF5_TAMA1"  OF oSection8 ALIAS "QF5" AUTO SIZE TITLE STR0044
DEFINE CELL NAME "QF5_ACEI1"  OF oSection8 ALIAS "QF5" AUTO SIZE TITLE STR0045
DEFINE CELL NAME "QF5_REJEI1" OF oSection8 ALIAS "QF5" AUTO SIZE TITLE STR0046
DEFINE CELL NAME "QF5_TAMA2"  OF oSection8 ALIAS "QF5" AUTO SIZE TITLE STR0047
DEFINE CELL NAME "QF5_ACEI2"  OF oSection8 ALIAS "QF5" AUTO SIZE TITLE STR0045
DEFINE CELL NAME "QF5_REJEI2" OF oSection8 ALIAS "QF5" AUTO SIZE TITLE STR0046
DEFINE CELL NAME "cQtdMed"    OF oSection8             AUTO SIZE TITLE STR0048        
DEFINE CELL NAME "cMedia"     OF oSection8             AUTO SIZE TITLE STR0049
DEFINE CELL NAME "cDesvPad"   OF oSection8             AUTO SIZE TITLE STR0050
DEFINE CELL NAME "cPI"   	  OF oSection8             AUTO SIZE TITLE STR0051
DEFINE CELL NAME "cPS"   	  OF oSection8             AUTO SIZE TITLE STR0052
DEFINE CELL NAME "cPIPS"   	  OF oSection8             AUTO SIZE TITLE STR0053

DEFINE BREAK oBreak1 OF oSection1 WHEN oSection1:Cell("ID")

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QIER040   ºAutor  ³Telso Carneiro      º Data ³  27/06/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Relatorio Resultados                     				  º±±
±±º          ³ (Versao Relatorio Personalizavel)                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PrintReport(oReport)
Local oQEK  	:= oReport:Section(1)
Local oQEL  	:= oReport:Section(2)
Local oQEL2 	:= oReport:Section(3)
Local oQE7		:= oReport:Section(4)
Local oQER		:= oReport:Section(5)
Local oQEU  	:= oReport:Section(6)
Local oQET  	:= oReport:Section(7)
Local oQF5  	:= oReport:Section(8)

Local cEnsaio	:=""     
Local lQERinit	:=.F.
Local aInterno	:= {}
Local cPlaAmo	:=""
Local cNorma	:=""
Local cCarta	:=""
Local nY		:=0
Local aNBR5429  := Array(5)
Local nCont		:=0
Local cMedTitle	:=""
Local cValMed	:=""
Local cQtdMed	:=""
Local cCodMed	:=""
Local aQtdMed	:={}  
Local cFilQEK   
Local cFilQER   := ""
Local cFilQER2  := ""  
Local cCondQEL1 := ""
Local cCondQEL2 := ""
Local lMedicao  := .T.  
Local lPrim 	:= .T.
Local aQA2Texto := {}
Local nI		:= 0
Local nX		:= 0
Local aNC		:= {}
Local aNCTxt	:= {}

//impressao em planilha tipo tabela não disponível	
If oReport:nDevice == 4 .And. oReport:lXlsTable 
	MsgAlert(STR0064,STR0063)
	oReport:CancelPrint()
EndIf

#IFDEF TOP  
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Transforma parametros Range em expressao SQL                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MakeSqlExpr(oReport:uParam)
	
	dbSelectArea("QEK")
	dbSetOrder(1)
	dbSelectArea("QEL")
	dbSetOrder(1)
	dbSelectArea("QE6")
	dbSetOrder(1)
	dbSelectArea("QE8")
	dbSetOrder(1)
	dbSelectArea("QE7")
	dbSetOrder(1)
	dbSelectArea("QES")
	dbSetOrder(1)
	dbSelectArea("QEQ")
	dbSetOrder(1)
	dbSelectArea("QEU")
	dbSetOrder(1)
	dbSelectArea("QET")
	dbSetOrder(1)
	dbSelectArea("QF5")
	dbSetOrder(1)
	dbSelectArea("QF4")
	dbSetOrder(1)
	dbSelectArea("QF6")
	dbSetOrder(1)
	
	cFilQEK:="% QER.QER_FILIAL = '"+xFilial("QER")+"' AND"
	If lNFQEL                 
	   	If !Empty(mv_par16) .AND. !Empty(mv_par17)
	    	cFilQEK += " QEK.QEK_NTFISC = '"+mv_par16+"' AND"
	    	cFilQEK += " QEK.QEK_SERINF = '"+mv_par17+"' AND"	    	
	   	EndIf	
	Endif
    cFilQEK+=" %"  
	    	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Query do relatório da secao 1                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Begin Report Query oQEK   
	
	cAliasQEK:= GetNextAlias()
	
	BeginSql Alias cAliasQEK
		SELECT DISTINCT QEK.QEK_FILIAL, QEK.QEK_FORNEC, QEK.QEK_LOJFOR, QEK.QEK_PRODUT, QEK.QEK_REVI  , 
						QEK.QEK_LOTE  , QEK.QEK_DTENTR, QEK.QEK_TAMLOT, QEK.QEK_DOCENT, QEK.QEK_NNC   , QEK.QEK_UNIMED ,
						QEK.QEK_CHAVE , QEK.QEK_CHAVE1, QEK.QEK_TIPONF, QEK.QEK_TAMAMO, QEK.QEK_NTFISC,
						QEK.QEK_SERINF, QEK.QEK_ITEMNF, QEK.QEK_NTFISC||QEK.QEK_SERINF||QEK.QEK_ITEMNF AS TITULO
		FROM %table:QEK% QEK,
		     %table:QER% QER 
	
		WHERE QEK.QEK_FILIAL = %xFilial:QEK% AND
			QEK.QEK_PRODUT BETWEEN %Exp:mv_par01% AND %Exp:mv_par02% AND
			QEK.QEK_REVI   BETWEEN %Exp:mv_par03% AND %Exp:mv_par04% AND
			QEK.QEK_FORNEC BETWEEN %Exp:mv_par05% AND %Exp:mv_par06% AND
			QEK.QEK_DTENTR BETWEEN %Exp:DTOS(mv_par07)% AND %Exp:DTOS(mv_par08)% AND
			QEK.QEK_LOTE   BETWEEN %Exp:mv_par09% AND %Exp:mv_par10% AND  
			%Exp:cFilQEK% 
			QER.QER_PRODUT = QEK.QEK_PRODUT AND
			QER.QER_REVI   = QEK.QEK_REVI AND
			QER.QER_FORNEC = QEK.QEK_FORNEC AND
			QER.QER_TIPONF = QEK.QEK_TIPONF AND
			QER.QER_DTENTR = QEK.QEK_DTENTR AND
			QER.QER_LOTE   = QEK.QEK_LOTE AND
			QER.%notDel% AND
			QEK.%notDel%
			
		ORDER BY QEK_FILIAL,QEK_FORNEC,QEK_LOJFOR,QEK_PRODUT,QEK_REVI,QEK_DTENTR,QEK_LOTE,QEK_NNC				
	EndSql 
	cQuery := GetLastQuery()[2]
	End Report Query oQEK

	Begin Report Query oQEL
	cAliasQEL:= GetNextAlias()
	cCamposQEL:='% '
   	If lNFQEL
    	cCamposQEL +=' QEL.QEL_NISERI, QEL.QEL_TIPONF, '
   	EndIf	
    cCamposQEL+=' %'  
	
    cCondQEL1:='% '
   	If lNFQEL
   		cCondQEL1+=" (QEL.QEL_NISERI = %report_param:(cAliasQEK)->TITULO% OR QEL.QEL_NISERI = '"+SPACE(TamSX3("QEL_NISERI")[1])+"') AND "
   		cCondQEL1+=" (QEL.QEL_TIPONF = %report_param:(cAliasQEK)->QEK_TIPONF% OR QEL.QEL_TIPONF = '"+SPACE(TamSX3("QEL_TIPONF")[1])+"') AND "
    EndIF
	cCondQEL1+=' %'

	BeginSql Alias cAliasQEL
	
		SELECT %Exp:cCamposQEL% QEL.QEL_FILIAL, QEL.QEL_FORNEC,
	 		QEL.QEL_LOJFOR, QEL.QEL_PRODUT, QEL.QEL_REVI, QEL.QEL_LOTE, QEL.QEL_LAUDO, QEL.QEL_DTLAUD, QEL.QEL_HRLAUD, 
			QEL.QEL_DTVAL, QEL.QEL_JUSTLA, QEL.QEL_DTENTR, QEL.QEL_QTREJ
		FROM %table:QEL% QEL 
	
		WHERE QEL.QEL_FILIAL = %xFilial:QEL% AND 
			QEL.QEL_LABOR = ' ' AND
			QEL.QEL_PRODUT = %report_param:(cAliasQEK)->QEK_PRODUT%  AND
			QEL.QEL_REVI   = %report_param:(cAliasQEK)->QEK_REVI% AND
			QEL.QEL_FORNEC = %report_param:(cAliasQEK)->QEK_FORNEC% AND
			QEL.QEL_DTENTR = %report_param:(cAliasQEK)->QEK_DTENTR% AND
			QEL.QEL_LOTE   = %report_param:(cAliasQEK)->QEK_LOTE% AND 
			%Exp:cCondQEL1%
			QEL.%notDel%			
	    ORDER BY QEL_FILIAL,QEL_FORNEC,QEL_LOJFOR,QEL_PRODUT,QEL_DTENTR,QEL_LOTE
	    
	EndSql

	End Report Query oQEL
         
	Begin Report Query oQEL2
	cAliasQEL2:= GetNextAlias()  

    cCondQEL2:='% '
   	If lNFQEL
   		cCondQEL2+=' QEL.QEL_NISERI = %report_param:(cAliasQEL)->QEL_NISERI% AND '
   		cCondQEL2+=' QEL.QEL_TIPONF = %report_param:(cAliasQEL)->QEL_TIPONF% AND '
    EndIF
	cCondQEL2+=' %'
	
	BeginSql Alias cAliasQEL2
	
		SELECT %Exp:cCamposQEL% QEL.QEL_FILIAL, QEL.QEL_FORNEC,
	 		QEL.QEL_LOJFOR, QEL.QEL_PRODUT, QEL.QEL_REVI, QEL.QEL_LOTE, QEL.QEL_LAUDO, QEL.QEL_DTLAUD, QEL.QEL_HRLAUD, 
			QEL.QEL_DTVAL, QEL.QEL_LABOR, QEL.QEL_DTENTR, QEL.QEL_JUSTLA
		FROM %table:QEL% QEL 
	
		WHERE QEL.QEL_FILIAL = %xFilial:QEL% AND
			QEL.QEL_LABOR <> ' ' AND
	   		QEL.QEL_FORNEC = %report_param:(cAliasQEL)->QEL_FORNEC% AND
			QEL.QEL_LOJFOR = %report_param:(cAliasQEL)->QEL_LOJFOR% AND 
			QEL.QEL_PRODUT = %report_param:(cAliasQEL)->QEL_PRODUT% AND
			QEL.QEL_DTENTR = %report_param:(cAliasQEL)->QEL_DTENTR% AND
			QEL.QEL_LOTE = %report_param:(cAliasQEL)->QEL_LOTE% AND 
			%Exp:cCondQEL2%
			QEL.%notDel%			
	    ORDER BY QEL_FILIAL,QEL_FORNEC,QEL_LOJFOR,QEL_PRODUT,QEL_DTENTR,QEL_LOTE,QEL_LABOR
	    
	EndSql 
	End Report Query oQEL2
  
	Begin Report Query oQER
	cAliasQER:= GetNextAlias()        
	 
   	cFilQER2:='% '
   	If lNFQEL
    	cFilQER2 +=" ( QER.QER_NISERI = %report_param:(cAliasQEK)->TITULO% OR QER.QER_NISERI = '"+SPACE(TamSX3("QEL_NISERI")[1])+"') AND "
    	cFilQER2 +=" ( QER.QER_TIPONF = %report_param:(cAliasQEK)->QEK_TIPONF% OR QER.QER_TIPONF = '"+SPACE(TamSX3("QEL_NISERI")[1])+"') AND "
   	EndIf	
    cFilQER2+=' %'                            

	BeginSql Alias cAliasQER                
	
		SELECT QER.QER_FILIAL, QER.QER_ENSR  , QER.QER_PRODUT , QER.QER_REVI  , QER.QER_LABOR , QER.QER_DTMEDI, 
			   QER.QER_HRMEDI, QER.QER_AMOSTR, QER.QER_RESULT , QER.QER_RASTRE, QER.QER_ENSAIO, QER.QER_FORNEC,
		       QER.QER_LOJFOR, QER.QER_LOTE  ,   QER.QER_CHAVE, QER.QER_TIPONF, QE7.QE7_PRODUT, QE7.QE7_REVI  , 
		       QE7.QE7_ENSAIO, QE7.QE7_UNIMED,  QE7.QE7_NOMINA, QE7.QE7_MINMAX,    QE7.QE7_LIE, QE7.QE7_LSE   , 
		       QE8.QE8_ENSAIO, QE8.QE8_TEXTO , QAA_APELID
		FROM %table:QAA% QAA, %table:QER% QER
		LEFT JOIN  %table:QE7% QE7 ON %xFilial:QE7%=QE7.QE7_FILIAL AND 
			QER.QER_PRODUT=QE7.QE7_PRODUT AND
			QER.QER_REVI=QE7.QE7_REVI AND
			QER.QER_ENSAIO=QE7.QE7_ENSAIO AND 
			QE7.%notDel% 
		LEFT JOIN  %table:QE8% QE8 ON %xFilial:QE8%=QE8.QE8_FILIAL AND 
			QER.QER_PRODUT=QE8.QE8_PRODUT AND
			QER.QER_REVI=QE8.QE8_REVI AND
			QER.QER_ENSAIO=QE8.QE8_ENSAIO AND 
			QE8.%notDel% 

		WHERE QER.QER_FILIAL = %xFilial:QER% AND 
			QER.QER_PRODUT = %report_param:(cAliasQEK)->QEK_PRODUT%  AND
			QER.QER_REVI   = %report_param:(cAliasQEK)->QEK_REVI% AND
			QER.QER_FORNEC = %report_param:(cAliasQEK)->QEK_FORNEC% AND
			QER.QER_TIPONF = %report_param:(cAliasQEK)->QEK_TIPONF% AND
			QER.QER_LOJFOR = %report_param:(cAliasQEK)->QEK_LOJFOR% AND
			QER.QER_DTENTR = %report_param:(cAliasQEK)->QEK_DTENTR% AND
			QER.QER_LOTE   = %report_param:(cAliasQEK)->QEK_LOTE% AND
			QER.QER_LABOR  = %report_param:(cAliasQEL2)->QEL_LABOR% AND
			QER.QER_RASTRE BETWEEN %Exp:mv_par12% AND %Exp:mv_par13% AND
			QAA.QAA_MAT    = QER.QER_ENSR AND
			%Exp:cFilQER2%
			QER.%notDel% AND QAA.%notDel%
		
			ORDER BY QER_LABOR,QER_ENSAIO,QER_DTMEDI,QER_HRMEDI
	EndSql 
	cQuery := GetLastQuery()[2]
	End Report Query oQER
				
	Begin Report Query oQEU
	cAliasQEU:= GetNextAlias()

	BeginSql Alias cAliasQEU                
	
		SELECT QEU.QEU_CODMED,QEU.QEU_NAOCON,QEU.QEU_NUMNC,QEU.QEU_CLASSE,QEU.QEU_DEMIQI,QEU.QEU_CHAVE
		FROM %table:QEU% QEU
		WHERE QEU.QEU_FILIAL = %xFilial:QEU% AND  
			QEU.QEU_CODMED = %report_param:(cAliasQER)->QER_CHAVE% AND 
			QEU.%notDel% 
		
	    ORDER BY QEU_NAOCON
	EndSql 
	End Report Query oQEU
    	    
	Begin Report Query oQET
	cAliasQET:= GetNextAlias()

	BeginSql Alias cAliasQET                
	
		SELECT QET.QET_CODMED,QET.QET_INSTR
		FROM %table:QET% QET
		WHERE QET.QET_FILIAL = %xFilial:QET% AND  
			QET.QET_CODMED = %report_param:(cAliasQER)->QER_CHAVE% AND 
			QET.%notDel% 			

	    ORDER BY QET_INSTR
	EndSql 
	End Report Query oQET
    
	Begin Report Query oQF5
	cAliasQF5:= GetNextAlias()
	
	BeginSql Alias cAliasQF5

		SELECT QF5.QF5_FILIAL,QF5.QF5_TAMA1,QF5.QF5_ACEI1,QF5.QF5_REJEI1,QF5.QF5_TAMA2,QF5.QF5_ACEI2,
			QF5.QF5_REJEI2, QF4.QF4_TIPAMO, QF4.QF4_PLAMO, QF4.QF4_NIVEL, QF4.QF4_NQA,
			QF6.QF6_TIPAMO, QF6.QF6_PLAMO, 	QF6.QF6_NIVEL, QF6.QF6_NQA					
			FROM %table:QF5% QF5
			LEFT JOIN %table:QF6% QF6
                  ON QF5.QF5_ENSAIO = QF6.QF6_ENSAIO AND
                  QF5.QF5_REVI = QF6.QF6_REVI AND 
                  QF5.QF5_FORNEC = QF6.QF6_CLIENT AND 
                  QF5.QF5_LOJFOR = QF6.QF6_LOJCLI AND
                  QF5.QF5_PRODUT = QF6.QF6_PRODUT
   			LEFT JOIN %table:QF4% QF4
                 ON QF5.QF5_FORNEC = QF4.QF4_FORNEC AND 
                 QF5.QF5_LOJFOR = QF4.QF4_LOJFOR AND 
                 QF5.QF5_PRODUT = QF4.QF4_PRODUT AND 
                 QF5.QF5_REVI = QF4.QF4_REVI AND 
                 QF5.QF5_ENSAIO = QF4.QF4_ENSAIO
		WHERE QF5.QF5_FILIAL = %xFilial:QF5% AND
			QF5.QF5_ENSAIO = %report_param:cEnsaio% AND
			QF5.QF5_CHAVE = %report_param:(cAliasQEK)->QEK_CHAVE% AND
			QF5.%notDel% 
					
	EndSql 
		
	End Report Query oQF5
	
	If mv_par15 == 2
		oQER:Cell("QER_RASTRE"):Disable()
	Endif 
	
	nCont:=0
	(cAliasQEK)->( dbGoTop() )
	(cAliasQEK)->( dbEval( { || nCont++ } ) )
	(cAliasQEK)->( dbGoTop() )
	oReport:SetMeter(nCont)
		    
	While (cAliasQEK)->(!Eof())
		
		oReport:IncMeter()	 	
		If oReport:Cancel()
			Exit		
		EndIf   

		If !Empty(AllTrim(oReport:Section(1):GetSqlExp("QEK")))
			If !(cAliasQEK)->(&(oReport:Section(1):GetSqlExp("QEK")))
				&(cAliasQEK)->(dbSkip())
				Loop
			Endif
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime dados da Entrada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oQEK:Init()
		oQEK:Cell("Periodo"):SetValue(DtoC(mv_par07)+" - "+DtoC(mv_par08)) //"Periodo"
		oQEK:Cell("Produto"):SetValue(&(cAliasQEK+"->QEK_PRODUT")+" - "+A200DePr(&(cAliasQEK+"->QEK_PRODUT"),.F.,&(cAliasQEK+"->QEK_REVI")))
		If (cAliasQEK)->QEK_TIPONF$("DßB")
			oQEK:Cell("QEK_FORNEC"):SetValue((cAliasQEK)->QEK_FORNEC+"/"+(cAliasQEK)->QEK_LOJFOR+" - "+Posicione("SA1",1,xFilial("SA1")+(cAliasQEK)->QEK_FORNEC+(cAliasQEK)->QEK_LOJFOR,"A1_NOME"))
		Else
			oQEK:Cell("QEK_FORNEC"):SetValue((cAliasQEK)->QEK_FORNEC+"/"+(cAliasQEK)->QEK_LOJFOR+" - "+Posicione("SA2",1,xFilial("SA2")+(cAliasQEK)->QEK_FORNEC+(cAliasQEK)->QEK_LOJFOR,"A2_NOME"))
		Endif
		oQEK:Cell("QEK_REVI"):SetValue((cAliasQEK)->QEK_REVI)
		oQEK:Cell("QEK_DTENTR"):SetValue((cAliasQEK)->QEK_DTENTR)
		oQEK:Cell("QEK_LOTE"):SetValue((cAliasQEK)->QEK_LOTE) 
		DbSelectArea("QEL")
		DbSetOrder(1)
		If dbSeek(xFilial("QEL")+(cAliasQEK)->QEK_FORNEC+(cAliasQEK)->QEK_LOJFOR+(cAliasQEK)->QEK_PRODUT+;
			Dtos((cAliasQEK)->QEK_DTENTR)+(cAliasQEK)->QEK_LOTE+Space(TamSX3("QEL_LABOR")[1]))                            
			oQEK:Cell("QTDREJ"):SetValue(AllTrim(QEL->QEL_QTREJ)+" - "+(cAliasQEK)->QEK_UNIMED)
		EndIF
		oQEK:Cell("QEK_TAMLOT"):SetValue(AllTrim((cAliasQEK)->QEK_TAMLOT)+" - "+(cAliasQEK)->QEK_UNIMED)
		oQEK:Cell("QEK_DOCENT"):SetValue((cAliasQEK)->QEK_DOCENT)
		oQEK:PrintLine()
		oQEK:Cell("Periodo"):Disable()
		
		oQEL:ExecSQL()
		
		While (cAliasQEL)->(!Eof())

			If !Empty(AllTrim(oReport:Section(2):GetSqlExp("QEL")))
				If !(cAliasQEL)->(&(oReport:Section(2):GetSqlExp("QEL")))
					&(cAliasQEL)->(dbSkip())
					Loop
				Endif
			EndIf

			oQEL:Init()	        
			oQEL:Cell("LAUDO"):SetValue(&(cAliasQEL+"->QEL_LAUDO")+" - "+POSICIONE("QED",1,xFilial("QED")+&(cAliasQEL+"->QEL_LAUDO"),iif(__Language == "PORTUGUESE", "QED_DESCPO",iif(__Language == "SPANISH", "QED_DESCES", "QED_DESCIN"))))	
			oQEL:Cell("QEL_DTLAUD"):SetValue((cAliasQEL)->QEL_DTLAUD)
			oQEL:Cell("QEL_HRLAUD"):SetValue((cAliasQEL)->QEL_HRLAUD)
			oQEL:Cell("QEL_DTVAL"):SetValue((cAliasQEL)->QEL_DTVAL)

			If !Empty(Alltrim((cAliasQEK)->QEK_NNC))
				oQEL:Cell("QEK_NNC"):SetValue((cAliasQEK)->QEK_NNC)  
				oQEL:Cell("QEK_NNC"):Enable()
			Else 
				oQEL:Cell("QEK_NNC"):Disable()
			EndIf

			oQEL:Cell("QEL_JUSTLA"):SetValue((cAliasQEL)->QEL_JUSTLA)
			oQEL:Cell("LIBURG"):SetValue( R040LibU("R4",cAliasQEK))
			If mv_par11 == 1
				oQEL:Cell("OBS"):Enable()
				oQEL:Cell("OBS"):SetValue(R040ObEn("R4",cAliasQEK))
			Else
				oQEL:Cell("OBS"):Disable()
			Endif
			oQEL:PrintLine()	
			
			oQEL2:ExecSQL()             
			(cAliasQEL2)->(DbGotop())
			While (cAliasQEL2)->(!Eof())	

				If !Empty(AllTrim(oReport:Section(3):GetSqlExp("QEL")))
					If !(cAliasQEL2)->(&(oReport:Section(3):GetSqlExp("QEL")))
						&(cAliasQEL2)->(dbSkip())
						Loop
					Endif
				EndIf

				oQEL2:Init()	                                           
				oQEL2:Cell("LABOR"):SetValue((cAliasQEL2)->QEL_LABOR+" - "+Tabela("Q2",&(cAliasQEL2+"->QEL_LABOR")))	
				oQEL2:Cell("QEL_LAUDO"):SetValue((cAliasQEL2)->QEL_LAUDO+" - "+POSICIONE("QED",1,xFilial("QED")+(cAliasQEL2)->QEL_LAUDO,iif(__Language == "PORTUGUESE", "QED_DESCPO",iif(__Language == "SPANISH", "QED_DESCES", "QED_DESCIN"))))
				oQEL2:Cell("QEL_DTLAUD"):SetValue((cAliasQEL2)->QEL_DTLAUD)
				oQEL2:Cell("QEL_HRLAUD"):SetValue((cAliasQEL2)->QEL_HRLAUD)
				oQEL2:PrintLine()	
			
				oQER:ExecSQL()             
				(cAliasQER)->(DbGotop())			    

				cEnsaio:=""
				cChave:=""
				While (cAliasQER)->(!Eof())							
					IF (cAliasQER)->QER_ENSAIO!=cEnsaio
						cEnsaio:=(cAliasQER)->QER_ENSAIO
						cCarta := Alltrim(QA_CartEns(cEnsaio))

						If !Empty(AllTrim(oReport:Section(5):GetSqlExp("QER")))
							If !(cAliasQER)->(&(oReport:Section(5):GetSqlExp("QER")))
								&(cAliasQER)->(dbSkip())
								Loop
							Endif
						EndIf

						If !Empty(AllTrim(oReport:Section(4):GetSqlExp("QE7")))
							If !(cAliasQER)->(&(oReport:Section(4):GetSqlExp("QE7")))
								&(cAliasQER)->(dbSkip())
								Loop
							Endif
						EndIf

						oQE7:Init()	                  
						QE1->(dbSeek(xFilial("QE1")+(cAliasQER)->QE7_ENSAIO))   
						
						oQE7:Cell("QE7_ENSAIO"):SetValue(&(cAliasQER+"->QE7_ENSAIO")+" - "+POSICIONE("QE1",1,xFilial("QE1")+&(cAliasQER+"->QE7_ENSAIO"),"QE1_DESCPO")) 
						oQE7:Cell("QE8_ENSAIO"):SetValue(&(cAliasQER+"->QE8_ENSAIO")+" - "+POSICIONE("QE1",1,xFilial("QE1")+&(cAliasQER+"->QE8_ENSAIO"),"QE1_DESCPO")) 
						oQE7:Cell("QE8_TEXTO"):SetValue((cAliasQER)->QE8_TEXTO)	
						oQE7:Cell("QE7_UNIMED"):SetValue(Posicione("SAH",1,xFilial("SAH")+(cAliasQER)->QE7_UNIMED,"SAH->AH_UMRES"))
						oQE7:Cell("QE7_NOMINA"):SetValue((cAliasQER)->QE7_NOMINA) 
						oQE7:Cell("QE7_LIE"):SetValue(Iif((cAliasQER)->QE7_MINMAX=="1",(cAliasQER)->QE7_LIE,Iif((cAliasQER)->QE7_MINMAX=="2",(cAliasQER)->QE7_LIE,"   <<"))) 
						oQE7:Cell("QE7_LSE"):SetValue(Iif((cAliasQER)->QE7_MINMAX=="1",(cAliasQER)->QE7_LSE,Iif((cAliasQER)->QE7_MINMAX=="2","  >>",(cAliasQER)->QE7_LSE))) 
						QR40Espec((cAliasQER)->QE8_ENSAIO,oQE7)			
						oQE7:PrintLine()					   							
						
						QR40Medic((cAliasQER)->QE8_ENSAIO,oQER,(cAliasQER)->QER_ENSAIO)                    
						oQER:Init()	                                                        
						aQtdMed:={}
					Endif	     
					cValMed:=""
					cCodMed:=""    
					cChave:=(cAliasQER)->QER_CHAVE   
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Acumula as Medicoes referentes ao Ensaio                    ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					IF cCarta<>"TXT"
						QES->(dbSetOrder(1))
						QES->(dbSeek(xFilial("QES")+cChave))
						While QES->(!Eof()) .And. xFilial("QES") == QES->QES_FILIAL .And. ;
							QES->QES_CODMED == cChave
							cValMed+=QES->QES_MEDICA+" "

							If cCarta=="P"
								IF QES->QES_INDMED == "P"
									Aadd(aQtdMed,QES->QES_MEDICA)
								Endif
							ElseIf cCarta=="U"
								IF cCodMed == QES->QES_CODMED
									Aadd(aQtdMed,QES->QES_MEDICA)
								EndIF
								cCodMed := QES->QES_CODMED
							Else
								Aadd(aQtdMed,QES->QES_MEDICA)
							EndIf							
							QES->(dbSkip())									
						EndDo            
						
					Else
						QEQ->(dbSetOrder(1))
					 	QEQ->(dbSeek(xFilial("QEQ")+cChave))
					 	While QEQ->(!Eof()) .And. xFilial("QEQ") == QEQ->QEQ_FILIAL .And. ;
							QEQ->QEQ_CODMED == cChave
							cValMed+=QEQ->QEQ_MEDICA
							Aadd(aQtdMed,QEQ->QEQ_MEDICA)
							QEQ->(dbSkip())
						EndDo  						
					Endif		

			        If lMedicao
			        	If mv_par14 == 2
			        		lMedicao := .F.
			        	EndIf	
						oQER:Cell("QET_INSTR"):SetValue(Posicione("QET",1,xFilial("QET")+(cAliasQER)->QER_CHAVE,"QET_INSTR"))
						oQER:Cell("QER_ENSRNO"):SetValue((cAliasQER)->QAA_APELID)
						oQER:Cell("QER_DTMEDI"):SetValue((cAliasQER)->QER_DTMEDI)
						oQER:Cell("QER_HRMEDI"):SetValue((cAliasQER)->QER_HRMEDI)
						oQER:Cell("QER_AMOSTR"):SetValue((cAliasQER)->QER_AMOSTR)
						oQER:Cell("QES_MEDICA"):SetValue(cValMed)
						oQER:Cell("QEQ_MEDICA"):SetValue(cValMed)
						oQER:Cell("QER_RESULT"):SetValue((cAliasQER)->QER_RESULT)

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Verifica se a medicao tem NC                                 ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						aNC := {}
						QEU->(dbSelectArea("QEU"))
						QEU->(dbSetOrder(1))
						If QEU->(dbSeek(xFilial("QEU")+cChave))
							While QEU->(!Eof()) .And. QEU->QEU_FILIAL == xFilial("QEU") .And. QEU->QEU_CODMED == cChave
								AADD(aNC,{QEU->QEU_NAOCONF,QEU->QEU_NUMNC,QEU->QEU_CLASSE,QEU->QEU_DEMIQI,QEU->QEU_CHAVE})
								QEU->(dbSkip())
							EndDo
						Endif

						If Len(aNC) > 0						
							oQER:Cell("QEU_NAOCON"):SetValue(aNC[1,1])
							oQER:Cell("QEU_NUMNC"):SetValue(aNC[1,2])
							oQER:Cell("QEU_CLASSE"):SetValue(aNC[1,3])
							oQER:Cell("QEU_DEMIQI"):SetValue(aNC[1,4])
						Else
							oQER:Cell("QEU_NAOCON"):SetValue("")
							oQER:Cell("QEU_NUMNC"):SetValue("")
							oQER:Cell("QEU_CLASSE"):SetValue("")
							oQER:Cell("QEU_DEMIQI"):SetValue("")
						Endif
						
						oQER:Cell("QER_RASTRE"):SetValue((cAliasQER)->QER_RASTRE)
						oQER:PrintLine()
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Faz a ligacao da NC com a Cronica                            ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						aNCTxt := {}
						If Len(aNC) > 0
							For nI := 1 To Len(aNC)
								QA2->(dbSelectArea("QA2"))
								QA2->(dbSetOrder(1))
								If QA2->(dbSeek(xFilial("QA2")+"QIEA210C"+aNC[nI,5]))
									While QA2->(!Eof()) .And. QA2->QA2_FILIAL+QA2->QA2_ESPEC+QA2->QA2_CHAVE == ;
											xFilial("QA2")+"QIEA210C"+aNC[nI,5]
										AADD(aNCTxt,{StrTran(QA2->QA2_TEXTO, "\13\10", ""),nI})
										QA2->(dbSkip())
									EndDo
								Endif
							Next
						EndIf

                        If Len(aNC) > 0 .And. Len(aNCTxt) > 0
							oQEU:Cell("QA2_TEXTO"):SetValue("")  //"Cronica"
							oQEU:Cell("QET_INSTR"):SetValue("")
							oQEU:Cell("QER_ENSRNO"):SetValue("") 
							oQEU:Cell("QER_DTMEDI"):SetValue("")
							oQEU:Cell("QER_HRMEDI"):SetValue("")
							oQEU:Cell("QER_AMOSTR"):SetValue("")
							oQEU:Cell("QES_MEDICA"):SetValue("") 
							oQEU:Cell("QEQ_MEDICA"):SetValue("")
							oQEU:Cell("QER_RESULT"):SetValue("")
							oQEU:Cell("QEU_NAOCON"):SetValue("")
							oQEU:Cell("QEU_NUMNC"):SetValue("") 
							oQEU:Cell("QEU_CLASSE"):SetValue("")
							oQEU:Cell("QEU_DEMIQI"):SetValue("")
											
							oQEU:Cell("QET_INSTR"):Hide()
							oQEU:Cell("QER_ENSRNO"):Hide()
							oQEU:Cell("QER_DTMEDI"):Hide()
							oQEU:Cell("QER_HRMEDI"):Hide()
							oQEU:Cell("QER_AMOSTR"):Hide()
							oQEU:Cell("QES_MEDICA"):Hide()
							oQEU:Cell("QEQ_MEDICA"):Hide()
							oQEU:Cell("QER_RESULT"):Hide()
							oQEU:Cell("QEU_NAOCON"):Hide()
							oQEU:Cell("QEU_NUMNC"):Hide()
							oQEU:Cell("QEU_CLASSE"):Hide()
							oQEU:Cell("QEU_DEMIQI"):Hide()

							lQERinit:=.T.
   							oQEU:Init()
                        	For nI := 1 To Len(aNC)
                        		If nI == 1
	                        		For nX := 1 To Len(aNCTxt)
	                        			If aNCTxt[nX][2] == nI
											oQEU:Cell("QA2_TEXTO"):SetValue(aNCTxt[nX][1])  //"Cronica"
											oQEU:PrintLine()
	                        			Endif
    	                    		Next
    	                    	Else
									oQEU:Cell("QA2_TEXTO"):Disable()
									oQEU:Cell("QEU_NAOCON"):SetValue(aNC[nI][1])
									oQEU:Cell("QEU_NUMNC"):SetValue(aNC[nI][2]) 
									oQEU:Cell("QEU_CLASSE"):SetValue(aNC[nI][3])
									oQEU:Cell("QEU_DEMIQI"):SetValue(aNC[nI][4])
									oQEU:Cell("QEU_NAOCON"):Show()
									oQEU:Cell("QEU_NUMNC"):Show()
									oQEU:Cell("QEU_CLASSE"):Show()
									oQEU:Cell("QEU_DEMIQI"):Show()
									oQEU:PrintLine()

									oQEU:Cell("QEU_NAOCON"):SetValue("")
									oQEU:Cell("QEU_NUMNC"):SetValue("") 
									oQEU:Cell("QEU_CLASSE"):SetValue("")
									oQEU:Cell("QEU_DEMIQI"):SetValue("")
	                        		For nX := 1 To Len(aNCTxt)
	                        			If aNCTxt[nX][2] == nI
											oQEU:Cell("QA2_TEXTO"):Enable()
											oQEU:Cell("QA2_TEXTO"):SetValue(aNCTxt[nX][1])  //"Cronica"
											oQEU:PrintLine()
	                        			Endif
    	                    		Next
    	                    	Endif
                        	Next
							oQEU:finish()
                        Endif
                    Endif
					
					IF lQERinit					 
						oQER:finish()
						oQER:init()
						lQERinit:=.F.
					Endif
								   							        						
					(cAliasQER)->(dbSkip())	
					
					IF (cAliasQER)->QER_ENSAIO!=cEnsaio
						oQER:Finish()	                       
						oQE7:Finish()								
						
						oQF5:ExecSQL()             
						(cAliasQF5)->(DbGotop())			    
						IF (cAliasQF5)->(!Eof())					
							oQF5:Init()
							While (cAliasQF5)->(!Eof())									
								If !Empty(AllTrim(oReport:Section(8):GetSqlExp("QF5")))
									If !(cAliasQET)->(&(oReport:Section(8):GetSqlExp("QF5")))
										&(cAliasQET)->(dbSkip())
										Loop
									Endif
								EndIf
	
								If (cAliasQEK)->QEK_TIPONF $ "N " 
									cNorma  := QA_Plano((cAliasQF5)->QF4_TIPAMO,.T.) 
									cPlaAmo:=(cAliasQF5)->QF4_PLAMO
									If cPlaAmo  == "PI"
										aInterno := QEP_RetAmostra((cAliasQF5)->QF4_TIPAMO,(cAliasQF5)->QF4_PLAMO,(cAliasQF5)->QF4_NIVEL,(cAliasQF5)->QF4_NQA,(cAliasQEK)->QEK_TAMAMO,"QEK_TAMAMO",.f.)
									EndIf
									cTipAmo:=(cAliasQF5)->QF4_TIPAMO			
							    Else     
				   				//Posiciona no Plano de Amostragem por Cliente referente ao Ensaio			
				   					cNorma  := QA_Plano((cAliasQF5)->QF6_TIPAMO,.T.) 
				   					cPlaAmo:=(cAliasQF5)->QF6_PLAMO
									If cPlaAmo == "PI"
										aInterno := QEP_RetAmostra((cAliasQF5)->QF6_TIPAMO,(cAliasQF5)->QF6_PLAMO,(cAliasQF5)->QF6_NIVEL,(cAliasQF5)->QF6_NQA,(cAliasQEK)->QEK_TAMAMO,"QEK_TAMAMO")
									EndIf
									cTipAmo:=(cAliasQF5)->QF6_TIPAMO			
							    EndIf
																					
								If cCarta <> "TXT" .And. cTipAmo == "5"
									aNBR5429 := QA_Def5429(aQtdMed,SuperVal((cAliasQER)->QE7_LIE),SuperVal((cAliasQER)->QE7_LSE),QA_Plano(cTipAmo),(cAliasQF5)->QF5_TAMA1)		
								Else 
									aNBR5429 := Afill(Array(5),0)
								EndIf					
								QR40Plan((cAliasQEK)->QEK_TIPONF,oQF5)
							
								If cPlaAmo <> "PI"
									oQF5:Cell("QF4_TIPAMO"):SetValue(cNorma)
									oQF5:Cell("QF4_PLAMO"):SetValue((cAliasQF5)->QF4_PLAMO)
									oQF5:Cell("QF5_TAMA1"):SetValue((cAliasQF5)->QF5_TAMA1)
									oQF5:Cell("QF5_ACEI1"):SetValue((cAliasQF5)->QF5_ACEI1)
									oQF5:Cell("QF5_REJEI1"):SetValue((cAliasQF5)->QF5_REJEI1)
									oQF5:Cell("QF5_TAMA2"):SetValue((cAliasQF5)->QF5_TAMA2)
									oQF5:Cell("QF5_ACEI2"):SetValue((cAliasQF5)->QF5_ACEI2)
									oQF5:Cell("QF5_REJEI2"):SetValue((cAliasQF5)->QF5_REJEI2)			
									oQF5:Cell("cQtdMed"):SetValue(Transf(Len(aQtdMed),"@E 999999"))        
									oQF5:Cell("cMedia"):SetValue(aNBR5429[1]) 
									oQF5:Cell("cDesvPad"):SetValue(aNBR5429[2])
									oQF5:Cell("cPI"):SetValue(Transf(aNBR5429[3],"@E 999.99"))
									oQF5:Cell("cPS"):SetValue(Transf(aNBR5429[4],"@E 999.99"))
									oQF5:Cell("cPIPS"):SetValue(Transf(aNBR5429[5],"@E 999.99"))									
									oQF5:PrintLine()
								Else
									For nY:=1 to Len(aInterno)							
										oQF5:Cell("QF4_TIPAMO"):SetValue(Substr(cNorma,1,9))
										oQF5:Cell("QF4_PLAMO"):SetValue(aInterno[nY,7])
										oQF5:Cell("QF5_TAMA1"):SetValue(aInterno[nY,3])
										oQF5:Cell("QF5_ACEI1"):SetValue(aInterno[nY,1])
										oQF5:Cell("QF5_REJEI1"):SetValue(aInterno[nY,2])
										oQF5:Cell("QF5_TAMA2"):SetValue(aInterno[nY,6])
								   		oQF5:Cell("QF5_ACEI2"):SetValue(aInterno[nY,4])
										oQF5:Cell("QF5_REJEI2"):SetValue(aInterno[nY,5])											   
										oQF5:Cell("cQtdMed"):SetValue(Transf(Len(aQtdMed),"@E 999999"))        
										oQF5:Cell("cMedia"):SetValue(aNBR5429[1]) 
										oQF5:Cell("cDesvPad"):SetValue(aNBR5429[2])
										oQF5:Cell("cPI"):SetValue(Transf(aNBR5429[3],"@E 999.99"))
										oQF5:Cell("cPS"):SetValue(Transf(aNBR5429[4],"@E 999.99"))
										oQF5:Cell("cPIPS"):SetValue(Transf(aNBR5429[5],"@E 999.99"))			
										oQF5:PrintLine()
									Next nY
								EndIf						
				
							    (cAliasQF5)->(dbSkip())
							EndDo
							oQF5:finish()
						Endif					
					Endif
				Enddo	
				oQEL2:Finish()										    
			    (cAliasQEL2)->(dbSkip())
			EndDo					        
			oQEL:Finish()				
			(cAliasQEL)->(dbSkip())
		EndDo                      
		
		oQEK:Finish()
		oReport:SkipLine()
		oReport:FatLine()
		oReport:FatLine()
   	    (cAliasQEK)->(dbSkip())	
	EndDo
		
#ELSE
	cAliasQEK	:= "QEK"
	cAliasQEL 	:= "QEL"
	cAliasQEL2	:= "QEL"
	cAliasQER 	:= "QER"
	cAliasQF5 	:= "QF5"
	cAliasQET 	:= "QET"
	cAliasQEU 	:= "QEU"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Transforma parametros Range em expressao Advpl                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MakeAdvplExpr(oReport:uParam)
	
	dbSelectArea("QEK")
	dbSetOrder(1)
	dbSelectArea("QEL")
	dbSetOrder(1)
	dbSelectArea("QE6")
	dbSetOrder(1)
	dbSelectArea("QE8")
	dbSetOrder(1)
	dbSelectArea("QE7")
	dbSetOrder(1)
	dbSelectArea("QES")
	dbSetOrder(1)
	dbSelectArea("QEQ")
	dbSetOrder(1)
	dbSelectArea("QEU")
	dbSetOrder(1)
	dbSelectArea("QET")
	dbSetOrder(1)
	dbSelectArea("QF5")
	dbSetOrder(1)
	dbSelectArea("QF4")
	dbSetOrder(1)
	dbSelectArea("QF6")
	dbSetOrder(1)

	cCond := 'QER_FILIAL == "'+xFilial("QER") +'"'
	cCond += '.And. QER_PRODUT>="'+mv_par01+'" .And.QER_PRODUT<="'+mv_par02+'"'
	cCond += '.And. QER_REVI>="'+mv_par03+'" .And.QER_REVI<="'+mv_par04+'"'
	cCond += '.And. QER_FORNEC>="'+mv_par05+'" .And.QER_FORNEC<="'+mv_par06+'"'
	cCond += '.And. DTOS(QER_DTENTR)>="'+DTOS(mv_par07)+'" .And.DTOS(QER_DTENTR)<="'+DTOS(mv_par08)+'"'
	cCond += '.And.QER_LOTE>="'+mv_par09+'" .And.QER_LOTE<="'+mv_par10+'"'
	cCond += '.And.QER_RASTRE>="'+mv_par12+'" .And.QER_RASTRE<="'+mv_par13+'"'


	dbSelectArea("QER")
	dbSetOrder(1)
	cNomArq := CriaTrab(NIL,.F.)
	cKey    := IndexKey()
    oQER:SetFilter(cCond,cKey)									
	dbGoTop()
				
	If mv_par15 == 2
		oQER:Cell("QER_RASTRE"):Disable()
	Endif 
	
	nCont:=0
	(cAliasQER)->( dbGoTop() )
	(cAliasQER)->( dbEval( { || nCont++ } ) )
	(cAliasQER)->( dbGoTop() )
	oReport:SetMeter(nCont)
	
	cEnsaio:=""
	cChave:=""
	cFornec:=""
	cLojfor:=""
	cLote:=""
	cLabor:=""
			    
	While (cAliasQER)->(!Eof())
		
		oReport:IncMeter()	 	
		If oReport:Cancel()
			Exit		
		EndIf   
            
		If lNFQEL
			If !Empty(mv_par16) .And. !Empty(mv_par17) 
				If !(mv_par16+mv_par17) $ (cAliasQER)->QER_NISERI  
					&(cAliasQER)->(dbSkip())
					Loop
	            EndIf
			EndIF
		Endif
		

		If !Empty(AllTrim(oReport:Section(5):GetAdvplExp("QER")))
			If !(cAliasQER)->(&(oReport:Section(5):GetAdvplExp("QER")))
				&(cAliasQER)->(dbSkip())
				Loop
			Endif
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime dados da Entrada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                        
		IF cFornec!=(cAliasQER)->QER_FORNEC .OR. cLojfor!=(cAliasQER)->QER_LOJFOR .OR. ;
			cLote!=(cAliasQER)->QER_LOTE
			IF !Empty(cLote)                            
				oReport:SkipLine()
				oReport:FatLine()
				oReport:FatLine()		
			Endif
				
			cLote:=(cAliasQER)->QER_LOTE			
			cFornec:=(cAliasQER)->QER_FORNEC
			cLojfor:=(cAliasQER)->QER_LOJFOR
			cLabor:=""
			cEnsaio:=""
			(cAliasQEK)->(DbSetOrder(1))
			(cAliasQEK)->(dbSeek(xFilial("QEK")+(cAliasQER)->QER_FORNEC+(cAliasQER)->QER_LOJFOR+(cAliasQER)->QER_PRODUT+;
				Inverte((cAliasQER)->QER_DTENTR)+Inverte((cAliasQER)->QER_LOTE)))

			If !Empty(AllTrim(oReport:Section(1):GetAdvplExp("QEK")))
				If !(cAliasQEK)->(&(oReport:Section(1):GetAdvplExp("QEK")))
					&(cAliasQER)->(dbSkip())
					Loop
				Endif
			EndIf

			oQEK:Init()			
			oQEK:Cell("Produto"):SetValue((cAliasQEK)->QEK_PRODUT)
			If (cAliasQEK)->QEK_TIPONF$("DßB")
				oQEK:Cell("QEK_FORNEC"):SetValue((cAliasQEK)->QEK_FORNEC+"/"+(cAliasQEK)->QEK_LOJFOR+" - "+Posicione("SA1",1,xFilial("SA1")+(cAliasQEK)->QEK_FORNEC+(cAliasQEK)->QEK_LOJFOR,"A1_NOME"))
			Else
				oQEK:Cell("QEK_FORNEC"):SetValue((cAliasQEK)->QEK_FORNEC+"/"+(cAliasQEK)->QEK_LOJFOR+" - "+Posicione("SA2",1,xFilial("SA2")+(cAliasQEK)->QEK_FORNEC+(cAliasQEK)->QEK_LOJFOR,"A2_NOME"))
			Endif
			oQEK:Cell("QEK_REVI"):SetValue((cAliasQEK)->QEK_REVI)
			oQEK:Cell("QEK_DTENTR"):SetValue((cAliasQEK)->QEK_DTENTR)
			oQEK:Cell("QEK_LOTE"):SetValue((cAliasQEK)->QEK_LOTE)
			oQEK:Cell("QEK_TAMLOT"):SetValue((cAliasQEK)->QEK_TAMLOT)
			oQEK:Cell("QEK_DOCENT"):SetValue((cAliasQEK)->QEK_DOCENT)
			If !Empty(Alltrim((cAliasQEK)->QEK_NNC))
				oQEL:Cell("QEK_NNC"):SetValue((cAliasQEK)->QEK_NNC)  
				oQEL:Cell("QEK_NNC"):Enable()
			Else 
				oQEL:Cell("QEK_NNC"):Disable()
			EndIf
			oQEK:PrintLine()
			oQEK:Finish()

			If lNFQEL
				(cAliasQEL)->(dbSetOrder(3))
				(cAliasQEL)->(dbSeek(xFilial("QEL")+(cAliasQER)->QER_FORNEC+(cAliasQER)->QER_LOJFOR+(cAliasQER)->QER_PRODUT+(cAliasQEK)->QEK_NTFISC+(cAliasQEK)->QEK_SERINF+(cAliasQEK)->QEK_ITEMNF+(cAliasQEK)->QEK_TIPONF+;
					Dtos((cAliasQER)->QER_DTENTR)+(cAliasQER)->QER_LOTE+Space(TamSX3("QEL_LABOR")[1])))
			Else 
				(cAliasQEL)->(dbSetOrder(1))
				(cAliasQEL)->(dbSeek(xFilial("QEL")+(cAliasQER)->QER_FORNEC+(cAliasQER)->QER_LOJFOR+(cAliasQER)->QER_PRODUT+;
					Dtos((cAliasQER)->QER_DTENTR)+(cAliasQER)->QER_LOTE+Space(TamSX3("QEL_LABOR")[1])))
			EndIf		

			If !Empty(AllTrim(oReport:Section(2):GetAdvplExp("QEL")))
				If !(cAliasQEL)->(&(oReport:Section(2):GetAdvplExp("QEL")))
					&(cAliasQER)->(dbSkip())
					Loop
				Endif
			EndIf

			oQEL:Init()	        
			oQEL:Cell("LAUDO"):SetValue((cAliasQEL)->QEL_LAUDO)	
			oQEL:Cell("QEL_DTLAUD"):SetValue((cAliasQEL)->QEL_DTLAUD)
			oQEL:Cell("QEL_HRLAUD"):SetValue((cAliasQEL)->QEL_HRLAUD)
			oQEL:Cell("QEL_DTVAL"):SetValue((cAliasQEL)->QEL_DTVAL)
			DbSelectArea("QEL")
			DbSetOrder(1)
			If dbSeek(xFilial("QEL")+(cAliasQEK)->QEK_FORNEC+(cAliasQEK)->QEK_LOJFOR+(cAliasQEK)->QEK_PRODUT+;
				Dtos((cAliasQEK)->QEK_DTENTR)+(cAliasQEK)->QEK_LOTE+Space(TamSX3("QEL_LABOR")[1]))                            
				oQEK:Cell("QTDREJ"):SetValue(AllTrim(QEL->QEL_QTREJ)+" - "+(cAliasQEK)->QEK_UNIMED) 	
			EndIF
			oQEL:Cell("QEL_JUSTLA"):SetValue((cAliasQEL)->QEL_JUSTLA)
			oQEL:Cell("LIBURG"):SetValue( R040LibU("R4",cAliasQEK))
			If mv_par11 == 1
				oQEL:Cell("OBS"):Enable()
				oQEL:Cell("OBS"):SetValue(R040ObEn("R4",cAliasQEK))
			Else
				oQEL:Cell("OBS"):Disable()
			Endif
			oQEL:PrintLine()	
			oQEL:Finish()
							
		Endif

		IF cLabor!=(cAliasQER)->QER_LABOR		
			cLabor:=(cAliasQER)->QER_LABOR		
			If lNFQEL
				(cAliasQEL)->(dbSetOrder(3))
				(cAliasQEL)->(dbSeek(xFilial("QEL")+(cAliasQER)->QER_FORNEC+(cAliasQER)->QER_LOJFOR+(cAliasQER)->QER_PRODUT+(cAliasQEK)->QEK_NTFISC+(cAliasQEK)->QEK_SERINF+(cAliasQEK)->QEK_ITEMNF+(cAliasQEK)->QEK_TIPONF+;
					Dtos((cAliasQER)->QER_DTENTR)+(cAliasQER)->QER_LOTE+(cAliasQER)->QER_LABOR))
	        Else
				(cAliasQEL)->(dbSetOrder(1))
				(cAliasQEL)->(dbSeek(xFilial("QEL")+(cAliasQER)->QER_FORNEC+(cAliasQER)->QER_LOJFOR+(cAliasQER)->QER_PRODUT+;
					Dtos((cAliasQER)->QER_DTENTR)+(cAliasQER)->QER_LOTE+(cAliasQER)->QER_LABOR))
	        EndIf

			If !Empty(AllTrim(oReport:Section(3):GetAdvplExp("QEL")))
				If !(cAliasQEL2)->(&(oReport:Section(3):GetAdvplExp("QEL")))
					&(cAliasQER)->(dbSkip())
					Loop
				Endif
			EndIf

			oQEL2:Init()	        
			oQEL2:Cell("LABOR"):SetValue((cAliasQEL2)->QEL_LABOR)	
			oQEL2:Cell("QEL_LAUDO"):SetValue((cAliasQEL2)->QEL_LAUDO)			
			oQEL2:Cell("QEL_DTLAUD"):SetValue((cAliasQEL2)->QEL_DTLAUD)
			oQEL2:Cell("QEL_HRLAUD"):SetValue((cAliasQEL2)->QEL_HRLAUD)
			oQEL2:PrintLine()	
			oQEL2:Finish()               
		Endif
	
		IF (cAliasQER)->QER_ENSAIO!=cEnsaio
			cEnsaio:=(cAliasQER)->QER_ENSAIO
			cCarta := Alltrim(QA_CartEns(cEnsaio))
			IF cCarta<>"TXT"
				QE7->(DbSetOrder(1))		 
				QE7->(DbSeek(xFilial("QE7")+(cAliasQER)->QER_PRODUT+(cAliasQER)->QER_REVI+(cAliasQER)->QER_ENSAIO))	

				If !Empty(AllTrim(oReport:Section(4):GetAdvplExp("QE7")))
					If !(cAliasQER)->(&(oReport:Section(4):GetAdvplExp("QE7")))
						&(cAliasQER)->(dbSkip())
						Loop
					Endif
				EndIf

			Else
				QE8->(DbSetOrder(1))
				QE8->(DbSeek(xFilial("QE8")+(cAliasQER)->QER_PRODUT+(cAliasQER)->QER_REVI+(cAliasQER)->QER_ENSAIO))				

				If !Empty(AllTrim(oReport:Section(4):GetAdvplExp("QE8")))
					If !(cAliasQER)->(&(oReport:Section(4):GetAdvplExp("QE8")))
						&(cAliasQER)->(dbSkip())
						Loop
					Endif
				EndIf

			Endif

			oQE7:Init()
			oQE7:Cell("QE7_ENSAIO"):SetValue(QE7->QE7_ENSAIO)
			oQE7:Cell("QE7_UNIMED"):SetValue(Posicione("SAH",1,xFilial("SAH")+QE7->QE7_UNIMED,"SAH->AH_UMRES"))
			oQE7:Cell("QE7_NOMINA"):SetValue(QE7->QE7_NOMINA)
			oQE7:Cell("QE7_LIE"):SetValue(QE7->QE7_LIE)
			oQE7:Cell("QE7_LSE"):SetValue(QE7->QE7_LSE)
			oQE7:Cell("QE8_ENSAIO"):SetValue(QE8->QE8_ENSAIO)
			oQE7:Cell("QE8_TEXTO"):SetValue(QE8->QE8_ENSAIO)
			QR40Espec(cCarta,oQE7)
			oQE7:PrintLine()
			
			QR40Medic(cCarta,oQER,(cAliasQER)->QER_ENSAIO)
			oQER:Init()
			aQtdMed:={}
		Endif   
		
		cValMed:=""          
		cCodMed:=""    
		cChave:=(cAliasQER)->QER_CHAVE                       
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Acumula as Medicoes referentes ao Ensaio                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		IF cCarta<>"TXT"
			QES->(dbSetOrder(1))
			QES->(dbSeek(xFilial("QES")+cChave))
			While QES->(!Eof()) .And. xFilial("QES") == QES->QES_FILIAL .And. ;
				QES->QES_CODMED == cChave

				If !Empty(AllTrim(oReport:Section(5):GetAdvplExp("QES")))
					If !(cAliasQER)->(&(oReport:Section(5):GetAdvplExp("QES")))
						&(cAliasQER)->(dbSkip())
						Loop
					Endif
				EndIf

				//Acumula as Medicoes referentes ao Ensaio
				cValMed+=QES->QES_MEDICA+" "
				If cCarta=="P" 
					IF QES->QES_INDMED == "P"
						Aadd(aQtdMed,QES->QES_MEDICA)
					Endif
				ElseIf cCarta=="U"
					IF cCodMed == QES->QES_CODMED
						Aadd(aQtdMed,QES->QES_MEDICA)
					EndIF						
					cCodMed := QES->QES_CODMED
				Else
					Aadd(aQtdMed,QES->QES_MEDICA)
				EndIf	                 				
				QES->(dbSkip())			
			EndDo
		Else
			QEQ->(dbSetOrder(1))
		 	QEQ->(dbSeek(xFilial("QEQ")+cChave))
			While QEQ->(!Eof()) .And. xFilial("QEQ") == QEQ->QEQ_FILIAL .And. ;
				QEQ->QEQ_CODMED == cChave

				If !Empty(AllTrim(oReport:Section(5):GetAdvplExp("QEQ")))
					If !(cAliasQER)->(&(oReport:Section(5):GetAdvplExp("QEQ")))
						&(cAliasQER)->(dbSkip())
						Loop
					Endif
				EndIf

				cValMed+=QEQ->QEQ_MEDICA 
				Aadd(aQtdMed,QEQ->QEQ_MEDICA)
				QEQ->(dbSkip())
			EndDo
		Endif		

        If lMedicao
        	If mv_par14 == 2
        		lMedicao := .F.
        	EndIf	
			oQER:Cell("QER_ENSRNO"):SetValue(QAA->QAA_APELID)
			oQER:Cell("QER_DTMEDI"):SetValue((cAliasQER)->QER_DTMEDI)
			oQER:Cell("QER_HRMEDI"):SetValue((cAliasQER)->QER_HRMEDI)
			oQER:Cell("QER_AMOSTR"):SetValue((cAliasQER)->QER_AMOSTR)
			oQER:Cell("QES_MEDICA"):SetValue(cValMed)
			oQER:Cell("QEQ_MEDICA"):SetValue(cValMed)
			oQER:Cell("QER_RESULT"):SetValue((cAliasQER)->QER_RESULT)
			oQER:Cell("QER_RASTRE"):SetValue((cAliasQER)->QER_RASTRE)
			oQER:PrintLine()				                     
		Endif
			
		(cAliasQEU)->(dbSetOrder(1))
		IF (cAliasQEU)->(dbSeek(xFilial("QEU")+cChave))
			lQERinit:=.T.
			oQEU:Init()
			While (cAliasQEU)->(!Eof()) .AND. xfilial("QEU")+cChave==(cAliasQEU)->QEU_FILIAL+(cAliasQEU)->QEU_CODMED				

				If !Empty(AllTrim(oReport:Section(6):GetAdvplExp("QEU")))
					If !(cAliasQEU)->(&(oReport:Section(6):GetAdvplExp("QEU")))
						&(cAliasQEU)->(dbSkip())
						Loop
					Endif
				EndIf

				oQEU:Cell("QEU_NAOCON"):SetValue((cAliasQEU)->QEU_NAOCON)
				oQEU:Cell("QEU_NUMNC"):SetValue((cAliasQEU)->QEU_NUMNC)
				oQEU:Cell("QEU_CLASSE"):SetValue((cAliasQEU)->QEU_CLASSE)
				oQEU:Cell("QEU_DEMIQI"):SetValue((cAliasQEU)->QEU_DEMIQI)
				oQEU:PrintLine()
			    (cAliasQEU)->(dbSkip())
			EndDo
			oQEU:finish()
		Endif     
		
       	(cAliasQET)->(dbSetOrder(1))
		IF (cAliasQET)->(dbSeek(xFilial("QET")+cChave))
			lQERinit:=.T.
			oQET:Init()
			While (cAliasQET)->(!Eof()) .AND. xfilial("QET")+cChave==(cAliasQET)->QET_FILIAL+(cAliasQET)->QET_CODMED				

				If !Empty(AllTrim(oReport:Section(7):GetAdvplExp("QET")))
					If !(cAliasQET)->(&(oReport:Section(7):GetAdvplExp("QET")))
						&(cAliasQET)->(dbSkip())
						Loop
					Endif
				EndIf

				oQET:Cell("QET_INSTR"):SetValue((cAliasQET)->QET_INSTR)
				oQET:PrintLine()
			    (cAliasQET)->(dbSkip())
			EndDo
			oQET:finish()						
		Endif					 	
	
		IF lQERinit					 
			oQER:finish()
			oQER:init()
			lQERinit:=.F.
		Endif
					   							        						
		(cAliasQER)->(dbSkip())	
		
		IF cLabor!=(cAliasQER)->QER_LABOR .OR. (cAliasQER)->QER_ENSAIO!=cEnsaio .OR. cLote!=(cAliasQER)->QER_LOTE	                                   		
			oQER:Finish()	                       
			oQE7:Finish()				   
			
			(cAliasQF5)->(dbSetOrder(2))
			If (cAliasQF5)->(dbSeek(xFilial("QF5")+cEnsaio+(cAliasQEK)->QEK_CHAVE))

				If !Empty(AllTrim(oReport:Section(8):GetAdvplExp("QF5")))
					If !(cAliasQF5)->(&(oReport:Section(8):GetAdvplExp("QF5")))
						&(cAliasQF5)->(dbSkip())
						Loop
					Endif
				EndIf

				oQF5:Init()
				cNorma  := " "
				cTipAmo := " "
				If (cAliasQEK)->QEK_TIPONF $ "N "
					//Posiciona no Plano de Amostragem por Fornecedor referente ao Ensaio
					QF4->(dbSetOrder(3))
					QF4->(dbSeek(xFilial("QF4")+(cAliasQER)->QER_PRODUT+(cAliasQER)->QER_REVI+cEnsaio+(cAliasQER)->QER_FORNEC+(cAliasQER)->QER_LOJFOR))
					If QF4->(!Eof())

						If !Empty(AllTrim(oReport:Section(8):GetAdvplExp("QF4")))
							If !(cAliasQF5)->(&(oReport:Section(8):GetAdvplExp("QF4")))
								&(cAliasQF5)->(dbSkip())
								Loop
							Endif
						EndIf

						cNorma  := QA_Plano(QF4->QF4_TIPAMO,.T.)
						cTipAmo := QF4->QF4_TIPAMO
						cPlaAmo := QF4->QF4_PLAMO
					EndIf
					If cPlaAmo == "PI"
						aInterno := QEP_RetAmostra(QF4->QF4_TIPAMO,QF4->QF4_PLAMO,QF4->QF4_NIVEL,QF4->QF4_NQA,(cAliasQEK)->QEK_TAMAMO,"QEK_TAMAMO",.f.)
					EndIf
				Else
					//Posiciona no Plano de Amostragem por Cliente referente ao Ensaio
					QF6->(dbSetOrder(3))
					QF6->(dbSeek(xFilial("QF6")+(cAliasQER)->QER_PRODUT+(cAliasQER)->QER_REVI+cEnsaio+(cAliasQER)->QER_FORNEC+(cAliasQER)->QER_LOJFOR))
					If QF6->(!Eof())

						If !Empty(AllTrim(oReport:Section(8):GetAdvplExp("QF6")))
							If !(cAliasQF5)->(&(oReport:Section(8):GetAdvplExp("QF6")))
								&(cAliasQF5)->(dbSkip())
								Loop
							Endif
						EndIf

						cNorma  := QA_Plano(QF6->QF6_TIPAMO,.T.)
						cTipAmo := QF6->QF6_TIPAMO
						cPlaAmo := QF6->QF6_PLAMO
					EndIf
					If cPlaAmo == "PI"
						aInterno := QEP_RetAmostra(QF6->QF6_TIPAMO,QF6->QF6_PLAMO,QF6->QF6_NIVEL,QF6->QF6_NQA,(cAliasQEK)->QEK_TAMAMO,"QEK_TAMAMO")
					EndIf
				EndIf

				
				If cCarta <> "TXT" .And. cTipAmo == "5"
					aNBR5429 := QA_Def5429(aQtdMed,SuperVal(QE7->QE7_LIE),SuperVal(QE7->QE7_LSE),QA_Plano(cTipAmo),(cAliasQF5)->QF5_TAMA1)
				Else
					aNBR5429 := Afill(Array(5),0)
				EndIf
				QR40Plan((cAliasQEK)->QEK_TIPONF,oQF5)
				
				If cPlaAmo <> "PI"
					oQF5:Cell("QF4_TIPAMO"):SetValue(cNorma)
					oQF5:Cell("QF4_PLAMO"):SetValue(QF4->QF4_PLAMO)
					oQF5:Cell("QF5_TAMA1"):SetValue((cAliasQF5)->QF5_TAMA1)
					oQF5:Cell("QF5_ACEI1"):SetValue((cAliasQF5)->QF5_ACEI1)
					oQF5:Cell("QF5_REJEI1"):SetValue((cAliasQF5)->QF5_REJEI1)
					oQF5:Cell("QF5_TAMA2"):SetValue((cAliasQF5)->QF5_TAMA2)
					oQF5:Cell("QF5_ACEI2"):SetValue((cAliasQF5)->QF5_ACEI2)
					oQF5:Cell("QF5_REJEI2"):SetValue((cAliasQF5)->QF5_REJEI2)
					oQF5:Cell("cQtdMed"):SetValue(Transf(Len(aQtdMed),"@E 999999"))
					oQF5:Cell("cMedia"):SetValue(aNBR5429[1])
					oQF5:Cell("cDesvPad"):SetValue(aNBR5429[2])
					oQF5:Cell("cPI"):SetValue(Transf(aNBR5429[3],"@E 999.99"))
					oQF5:Cell("cPS"):SetValue(Transf(aNBR5429[4],"@E 999.99"))
					oQF5:Cell("cPIPS"):SetValue(Transf(aNBR5429[5],"@E 999.99"))
					oQF5:PrintLine()
				Else
					For nY:=1 to Len(aInterno)
						oQF5:Cell("QF4_TIPAMO"):SetValue(Substr(cNorma,1,9))
						oQF5:Cell("QF4_PLAMO"):SetValue(aInterno[nY,7])
						oQF5:Cell("QF5_TAMA1"):SetValue(aInterno[nY,3])
						oQF5:Cell("QF5_ACEI1"):SetValue(aInterno[nY,1])
						oQF5:Cell("QF5_REJEI1"):SetValue(aInterno[nY,2])
						oQF5:Cell("QF5_TAMA2"):SetValue(aInterno[nY,6])
						oQF5:Cell("QF5_ACEI2"):SetValue(aInterno[nY,4])
						oQF5:Cell("QF5_REJEI2"):SetValue(aInterno[nY,5])
						oQF5:Cell("cQtdMed"):SetValue(Transf(Len(aQtdMed),"@E 999999"))
						oQF5:Cell("cMedia"):SetValue(aNBR5429[1])
						oQF5:Cell("cDesvPad"):SetValue(aNBR5429[2])
						oQF5:Cell("cPI"):SetValue(Transf(aNBR5429[3],"@E 999.99"))
						oQF5:Cell("cPS"):SetValue(Transf(aNBR5429[4],"@E 999.99"))
						oQF5:Cell("cPIPS"):SetValue(Transf(aNBR5429[5],"@E 999.99"))
						oQF5:PrintLine()
					Next nY
				EndIf
				oQF5:finish()
			Endif
		Endif	
	Enddo	
		
#ENDIF		

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QIER040  ³ Autor ³ Marcelo Pimentel      ³ Data ³ 31.03.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Resultados                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QIER040()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ BOPS ³  Motivo da Alteracao 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Vera        ³08/07/99³------³ Exibe justificativa do laudo da Entrada  ³±±
±±³Vera        ³08/09/99³------³ Opcao para imprimir observacoes Entrada  ³±±
±±³Paulo Emidio³18/05/00³------³Retirada da Funcao de ajuste do SX1       ³±±
±±³Robson Ramir³26/04/01³   FNC³Alteracao para cabecalho grafico          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Qier040R3()
LOCAL wnrel   := "QIER040"
LOCAL cString := "QER"
LOCAL cDesc1  := STR0001	//"Neste relat¢rio ser„o impressos os resultados obtidos na inspe‡„o"
LOCAL cDesc2  := STR0002	//"das Entradas."
LOCAL cDesc3  := ""

PRIVATE cTitulo    := STR0003	//"Resultados"
PRIVATE Titulo     := STR0003
PRIVATE cRelatorio :="QIER040"
PRIVATE cTamanho   := "M"
PRIVATE nTipo      := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Vari veis utilizadas pela fun‡„o SetDefault () ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aReturn  := {STR0004, 1,STR0005,  1, 2, 1, "",1 }		//"Zebrado"###"Administracao"
PRIVATE nLastKey := 0 
PRIVATE cPerg    := "QER040"  
PRIVATE lNFQEL  := IIF(QEL->(FieldPos('QEL_NISERI')) > 0,.t.,.f.)  
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01           //  Do  Produto ?             	         ³
//³ mv_par02           //  At‚ Produto ?                         ³
//³ mv_par03           //  Da  RevisÆo ?                         ³
//³ mv_par04           //  At‚ RevisÆo ?                         ³
//³ mv_par05           //  Do  Fornecedor ?                      ³
//³ mv_par06           //  At‚ Fornecedor ?                      ³
//³ mv_par07           //  Da  Data de Entrada ?                 ³
//³ mv_par08           //  At‚ Data de Entrada ?                 ³
//³ mv_par09           //  Do  Lote ?                            ³
//³ mv_par10           //  At‚ Lote ?                            ³
//³ mv_par11           //  Impr. Observ. Entr.?                  ³
//³ mv_par12           //  Rastro de 		   ?                 ³
//³ mv_par13           //  Rastro ate		   ?                 ³
//³ mv_par14           //  Imprime todas Medicoes ? 1-Sim        ³
//³ 				   //                           2-Somente uma³
//³ mv_par15           //  Imprime Rastreabilidade? 1-Sim        ³
//³ 				   //                           2-Nao        ³
//³ mv_par16           //  Nota Fiscal ?                         ³
//³ mv_par17           //  Serie       ?                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,wnrel,cPerg,@ctitulo,cDesc1,cDesc2,cDesc3,.F.,"",.T.,cTamanho)

If nLastKey == 27
	Set Filter to
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter to
	Return
Endif

RptStatus({|lEnd| A040Imp(@lEnd,wnRel,cString)},ctitulo)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A040Imp  ³ Autor ³ Marcelo Pimentel      ³ Data ³ 31.03.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rela‡Æo dos Resultados                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A040Imp(lEnd,wnRel,cString)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A040Imp(lEnd,wnRel,cString,cTitulo)
Local cDescLab :=""
Local cLabor   :=""
Local nRecTRB  :=0
Local aInstr   :={}
Local aResult  :={}
Local aNC      :={}
Local cChave   := ""
Local aResTXT  :={}
Local nA       :=0
Local nTotInstr:=0
Local nTotnC   :=0
Local nTot	   :=0
Local cMed     :=""
Local nR       :=0
Local aNCTxt   :={}
Local cChNC    :=""
Local cEnsaio  :=""
LOCAL CbTxt
Local cbCont   :=00
Local cArqTemp :=""
Local cCarta   :=""
Local cDat     := ""
Local lQel     :=.F.
Local lCronica :=.T.
Local cTextoAux :=  ""
Local cCabNor1 := OemToAnsi(STR0028) //"              PRIMEIRA                   SEGUNDA                   NUMERO              DESVIO"
Local cCabInt1 := OemToAnsi(STR0032) //"              NORMAL                     SEVERO                    NUMERO              DESVIO"
Local cCabNor2 := OemToAnsi(STR0029) //"NORMA     TP  AMOSTRA   ACEITE  REJEITE  AMOSTRA  ACEITE  REJEITE  MEDICOES  MEDIA     PADRAO              PI     PS  RESULTADO"
Local cCabInt2 := OemToAnsi(STR0033) //"NORMA     SEQ AMOSTRA   ACEITE  REJEITE  AMOSTRA  ACEITE  REJEITE  MEDICOES  MEDIA     PADRAO              PI     PS  RESULTADO"
Local lMedicao
Local cNorma
Local aNBR5429                 
Local aQtdMed  := {}  
Local cTipAmo  := " "        
Local cPlaAmo  := " " 
Local nNC
Local nC   
Local nY 
Local nT       
Local aInterno := {}
Local cCodMed  := ""  
Local nRecno   := 0 
Local nQtde	   := "0"
//nQtde := X3Picture('QEK_TAMLOT'

If mv_par15 == 1
   cTamanho := "G"
EndIf   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
li       := 80
m_pag    := 1
Cabec1   := ""
Cabec2   := ""   
nomeprog := "QIER040"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variavel local exclusiva deste programa                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aCampos := {}
Private lCabEns := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa os codigos de caracter Comprimido/Normal da impressora ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTipo  := IF(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho - ( TRB )                  		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTam := TamSX3("QER_FILIAL"); AADD(aCampos,{"TRB_FILIAL", "C",aTam[1],aTam[2]})
aTam := TamSX3("QER_PRODUT"); AADD(aCampos,{"TRB_PRODUT", "C",aTam[1],aTam[2]}) 
aTam := TamSX3("QER_REVI")  ; AADD(aCampos,{"TRB_REVI"  , "C",aTam[1],aTam[2]}) 
aTam := TamSX3("QER_FORNEC"); AADD(aCampos,{"TRB_FORNEC", "C",aTam[1],aTam[2]}) 
aTam := TamSX3("QER_LOJFOR"); AADD(aCampos,{"TRB_LOJFOR", "C",aTam[1],aTam[2]}) 
aTam := TamSX3("QER_DTENTR"); AADD(aCampos,{"TRB_DTENTR", "D",aTam[1],aTam[2]}) 
aTam := TamSX3("QER_LOTE")  ; AADD(aCampos,{"TRB_LOTE"  , "C",aTam[1],aTam[2]}) 
aTam := TamSX3("QER_RASTRE"); AADD(aCampos,{"TRB_RASTRE", "C",aTam[1],aTam[2]})
aTam := TamSX3("QER_LABOR") ; AADD(aCampos,{"TRB_LABOR" , "C",aTam[1],aTam[2]}) 
aTam := TamSX3("QER_ENSAIO"); AADD(aCampos,{"TRB_ENSAIO", "C",aTam[1],aTam[2]}) 
aTam := TamSX3("QER_DTMEDI"); AADD(aCampos,{"TRB_DTMEDI", "D",aTam[1],aTam[2]}) 
aTam := TamSX3("QER_HRMEDI"); AADD(aCampos,{"TRB_HRMEDI", "C",aTam[1],aTam[2]}) 
aTam := TamSX3("QER_AMOSTR"); AADD(aCampos,{"TRB_AMOSTR", "N",aTam[1],aTam[2]}) 
aTam := TamSX3("QER_FILMAT"); AADD(aCampos,{"TRB_FILMAT", "C",aTam[1],aTam[2]}) 
aTam := TamSX3("QER_ENSR")  ; AADD(aCampos,{"TRB_ENSR"  , "C",aTam[1],aTam[2]}) 
aTam := TamSX3("QER_RESULT"); AADD(aCampos,{"TRB_RESULT", "C",aTam[1],aTam[2]})
aTam := TamSX3("QER_CHAVE") ; AADD(aCampos,{"TRB_CHAVE" , "C",aTam[1],aTam[2]})
aTam := TamSX3("QER_RESULT"); AADD(aCampos,{"TRB_OK"    , "C",aTam[1],aTam[2]})
aTam := TamSX3("QER_TIPONF"); AADD(aCampos,{"TRB_TIPONF", "C",aTam[1],aTam[2]})   
    
If lNFQEL
	aTam := TamSX3("QEK_NTFISC"); AADD(aCampos,{"TRB_NTFISC", "C",aTam[1],aTam[2]})  // CAMPO NÃO EXISTE NA QER 
	aTam := TamSX3("QEK_SERINF"); AADD(aCampos,{"TRB_SERINF", "C",aTam[1],aTam[2]})  // CAMPO NÃO EXISTE NA QER
Endif
cArqTemp := CriaTrab(aCampos)
dbUseArea( .T.,, cArqTemp, "TRB", if(.F. .Or. .F., !.F., NIL), .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da Funcao para gerar arquivo de Trabalho             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
GeraTrab()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa vari vel para controlar cursor de progress„o      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")
SetRegua(LastRec())

dbSelectArea("TRB")
If BOF() .and. EOF()                                                              

	HELP(" ",1,"RECNO")
EndIf

TRB->(dbGoTop())
While !Eof()

	If lEnd
		@ PROW()+1,001 PSay OemToAnsi(STR0006)	//"CANCELADO PELO OPERADOR"
		Exit
	EndIf

	IncRegua()
	
	If TRB_OK == "S"
		dbSkip()
		Loop
	EndIf	
		
	If li > 55
		Cabec(Titulo,Cabec1,Cabec2,nomeprog,cTamanho,nTipo)
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona Arquivos e seleciona Ordens.                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SA2")
	dbSetOrder(1)
	dbSelectArea("SA1")
	dbSetOrder(1)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime dados da Entrada ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
	nRecno:=0 
	nQtde:= 0
	If !Empty(mv_par16) .and. !Empty(mv_par17) .and. lNFQEL
		dbSelectArea("QEK")
		dbSetOrder(14)
		dbSeek(xFilial("QEK")+TRB->TRB_FORNEC+TRB->TRB_LOJFOR+TRB->TRB_PRODUT+;
				TRB->TRB_NTFISC+TRB->TRB_SERINF+DTOS(TRB->TRB_DTENTR)+TRB->TRB_LOTE)
		nrecno:= Recno()
		while QEK_FILIAL+QEK_FORNEC+QEK_LOJFOR+QEK_PRODUT+QEK_NTFISC+QEK_SERINF+DTOS(QEK_DTENTR)+QEK_LOTE == ;
				xFilial("QEK")+TRB->TRB_FORNEC+TRB->TRB_LOJFOR+TRB->TRB_PRODUT+TRB->TRB_NTFISC+TRB->TRB_SERINF+DTOS(TRB->TRB_DTENTR)+TRB->TRB_LOTE
			  nQtde += val(QEK->QEK_TAMLOT)
			  dbskip()	
		EndDo
	Else	 
		dbSelectArea("QEK")
		dbSetOrder(1)
		dbSeek(xFilial("QEK")+TRB->TRB_FORNEC+TRB->TRB_LOJFOR+TRB->TRB_PRODUT+;
				Inverte(TRB->TRB_DTENTR)+Inverte(TRB->TRB_LOTE))
		nrecno:= Recno()
		while QEK_FILIAL+QEK_FORNEC+QEK_LOJFOR+QEK_PRODUT+Inverte(QEK_DTENTR)+Inverte(QEK_LOTE) == ;
				xFilial("QEK")+TRB->TRB_FORNEC+TRB->TRB_LOJFOR+TRB->TRB_PRODUT+Inverte(TRB->TRB_DTENTR)+Inverte(TRB->TRB_LOTE)
			  nQtde += val(QEK->QEK_TAMLOT)
			  dbskip()	
		EndDo
    EndIf
	dbgoto(nRecno)
	@Li,01 PSAY STR0007+Replicate(".",15-Len("Periodo"))+":"		//"Periodo"
	@Li,19 PSAY Dtoc(mv_par07) + " - " + Dtoc(mv_par08)
	cDat:= Dtos(TRB->TRB_DTENTR)+TRB->TRB_LOTE
	Li++
	@Li,01 PSAY AllTrim(TitSX3("QER_PRODUT")[1])+Replicate(".",15-Len(AllTrim(TitSX3("QER_PRODUT")[1])))+":"
	dbSelectArea("QE6")
	dbSetOrder(1)
	dbSeek(xFilial("QE6")+TRB->TRB_PRODUT+Inverte(TRB->TRB_REVI))
	@Li,19 PSAY AllTrim(TRB->TRB_PRODUT) + " - " + QE6_DESCPO +" - "+ TRB->TRB_REVI
	Li++
	
	@Li,01 PSAY AllTrim(TitSX3("QER_FORNEC")[1])+Replicate(".",15-Len(AllTrim(TitSX3("QER_FORNEC")[1])))+":"
	If TRB->TRB_TIPONF$("DßB")
		SA1->(dbSeek(xFilial("SA1")+TRB->TRB_FORNEC+TRB->TRB_LOJFOR))
		@Li,19 PSAY TRB->TRB_FORNEC+"/"+TRB->TRB_LOJFOR+" - "+SA1->A1_NOME
	Else
		SA2->(dbSeek(xFilial("SA2")+TRB->TRB_FORNEC+TRB->TRB_LOJFOR))
		@Li,19 PSAY TRB->TRB_FORNEC+"/"+TRB->TRB_LOJFOR+" - "+SA2->A2_NOME
	Endif
	Li++ 
		
	@Li,01 PSAY AllTrim(TitSX3("QER_DTENTR")[1])+": "+Dtoc(TRB->TRB_DTENTR)
	@Li,29 PSAY AllTrim(TitSX3("QER_LOTE")[1])+": "+TRB->TRB_LOTE
	@Li,54 PSAY AllTrim(TitSX3("QEK_TAMLOT")[1])+": "+alltrim(cvaltochar(nQtde))+" - "+QEK->QEK_UNIMED
	
	dbSelectArea("QEL")
	dbSetOrder(1)
	If dbSeek(xFilial("QEL")+TRB->TRB_FORNEC+TRB->TRB_LOJFOR+TRB->TRB_PRODUT+;
		Dtos(TRB->TRB_DTENTR)+TRB->TRB_LOTE+Space(TamSX3("QEL_LABOR")[1]))
		@Li,80 PSAY AllTrim(TitSX3("QEL_QTREJ")[1])+": "+AllTrim(QEL->QEL_QTREJ)+" - "+QEK->QEK_UNIMED 
		lQel:= .T.
	EndIF
	@Li,115 PSAY AllTrim(TitSX3("QEK_DOCENT")[1])+": "+QEK->QEK_NTFISC
	Li++
	
	If !Empty(TRB->TRB_RASTRE)
		@Li,01 PSAY AllTrim(TitSX3("QER_RASTRE")[1])+": "+TRB->TRB_RASTRE
	EndIf	
	
	Li+=2
	
	If li > 55
		Cabec(Titulo,Cabec1,Cabec2,nomeprog,cTamanho,nTipo)
	EndIf

	If lQel
		dbSelectArea("QED")
		dbSetOrder(1)
		dbSeek(xFilial("QED")+QEL->QEL_LAUDO)
		@Li,001 PSAY STR0017+" :"+QEL->QEL_LAUDO + " - " + QED->QED_DESCPO		//"Laudo Entrada : "
		@Li,053 PSAY STR0018 +Dtoc(QEL->QEL_DTLAUD)+"-"+QEL->QEL_HRLAUD		//"Data/Hora : "
		@Li,084 PSAY STR0019 +Dtoc(QEL->QEL_DTVAL)			//"Validade : "
		lQel:= .F.
		If !Empty(QEK->QEK_NNC)
			@Li,107 PSAY AllTrim(TitSX3("QEK_NNC")[1])+": "+QEK->QEK_NNC
		EndIf
		Li++
		If !Empty(QEL->QEL_JUSTLA)
			@Li,001 PSAY AllTrim(TitSX3("QEL_JUSTLA")[1])+": "+QEL->QEL_JUSTLA
			Li++
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Chama funcao para imprimir as Observacoes da Entrada ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If mv_par11 == 1 .And. !Empty(QEK->QEK_CHAVE)
		R040ObEn("R3")
	EndIf
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Chama funcao para imprimir as Observacoes da Entrada ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(QEK->QEK_CHAVE1)
		R040LibU("R3")
	EndIf

	dbSelectArea("TRB")
	nRecTRB := Recno()
	While !Eof()
	
		If TRB_OK == "S"
			dbSkip()
			Loop
		EndIf	
		If li > 55
			Cabec(Titulo,Cabec1,Cabec2,nomeprog,cTamanho,nTipo)
		EndIf

		If cDat != Dtos(TRB_DTENTR)+TRB_LOTE
			cDat := Dtos(TRB_DTENTR)+TRB_LOTE
			lCabEns:= .T.
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Imprime dados da Entrada ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Li+=2
			@Li,01 PSAY Replicate("-",131)
			Li++
			@Li,01 PSAY AllTrim(TitSX3("QER_PRODUT")[1])+;
			Replicate(".",15-Len(AllTrim(TitSX3("QER_PRODUT")[1])))+":"
			QE6->(dbSeek(xFilial("QE6")+TRB->TRB_PRODUT+Inverte(TRB->TRB_REVI)))
			@Li,19 PSAY AllTrim(TRB->TRB_PRODUT) + "-" +QE6->QE6_DESCPO+" - "+;
			TRB->TRB_REVI
			Li++
			
			@Li,01 PSAY AllTrim(TitSX3("QER_FORNEC")[1])+;
			Replicate(".",15-Len(AllTrim(TitSX3("QER_FORNEC")[1])))+":"
			If TRB->TRB_TIPONF$("DßB")
				SA1->(dbSeek(xFilial("SA1")+TRB->TRB_FORNEC+TRB->TRB_LOJFOR))
				@Li,19 PSAY TRB->TRB_FORNEC+"/"+TRB->TRB_LOJFOR+" - "+SA1->A1_NOME
			Else
				SA2->(dbSeek(xFilial("SA2")+TRB->TRB_FORNEC+TRB->TRB_LOJFOR))
				@Li,19 PSAY TRB->TRB_FORNEC+"/"+TRB->TRB_LOJFOR+" - "+SA2->A2_NOME
			Endif
			Li++
			
			@Li,01 PSAY AllTrim(TitSX3("QER_DTENTR")[1])+": "+;
							Dtoc(TRB->TRB_DTENTR)
			@Li,29 PSAY AllTrim(TitSX3("QER_LOTE")[1])+": "+TRB->TRB_LOTE
			
			QEK->(dbSetOrder(1))
			QEK->(dbSeek(xFilial("QEK")+TRB->TRB_FORNEC+TRB->TRB_LOJFOR+;
					TRB->TRB_PRODUT+Inverte(TRB->TRB_DTENTR)+Inverte(TRB->TRB_LOTE)))
			
			@Li,54 PSAY AllTrim(TitSX3("QEK_TAMLOT")[1])+": "+QEK->QEK_TAMLOT
			
			QEL->(dbSetOrder(1))
			If	QEL->(dbSeek(xFilial("QEL")+TRB->TRB_FORNEC+TRB->TRB_LOJFOR+;
					TRB->TRB_PRODUT+Dtos(TRB->TRB_DTENTR)+TRB->TRB_LOTE+;
					Space(TamSX3("QEL_LABOR")[1])))
				@Li,80 PSAY AllTrim(TitSX3("QEL_QTREJ")[1])+": "+QEL->QEL_QTREJ+" - "+QEK->QEK_UNIMED 
				lQel:= .T.
			EndIf
			
			@Li,115 PSAY AllTrim(TitSX3("QEK_DOCENT")[1])+": "+QEK->QEK_DOCENT
			Li++
			
			If !Empty(TRB->TRB_RASTRE)
				@Li,01 PSAY AllTrim(TitSX3("QER_RASTRE")[1])+": "+TRB->TRB_RASTRE
			EndIf	
			
			Li+=2
			
			If li > 55
				Cabec(Titulo,Cabec1,Cabec2,nomeprog,cTamanho,nTipo)
			EndIf
			If lQel
				dbSelectArea("QED")
				dbSetOrder(1)
				dbSeek(xFilial("QED")+QEL->QEL_LAUDO)
				@Li,001 PSAY STR0017+" :"+QEL->QEL_LAUDO + " - " + QED->QED_DESCPO	//"Laudo Entrada : "
				@Li,053 PSAY STR0018 +Dtoc(QEL->QEL_DTLAUD)+"-"+QEL->QEL_HRLAUD	//"Data/Hora : "
				@Li,084 PSAY STR0019 +Dtoc(QEL->QEL_DTVAL)			//"Validade : "
				lQel:= .F.
				If !Empty(QEK->QEK_NNC)
					@Li,107 PSAY AllTrim(TitSX3("QEK_NNC")[1])+": "+QEK->QEK_NNC
				EndIf
				Li++
			EndIf	

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Chama funcao para imprimir as Observacoes da Entrada ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If mv_par11 == 1 .And. !Empty(QEK->QEK_CHAVE)
				R040ObEn("R3")
			EndIf
		EndIf
		
		If li > 55
			Cabec(Titulo,Cabec1,Cabec2,nomeprog,cTamanho,nTipo)
		EndIf
		
		dbSelectArea("TRB")
		If cLabor != TRB_LABOR .Or. lCabEns
			cLabor := TRB_LABOR
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Dados referente ao Laborat¢rio              						³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			If li > 55
				Cabec(Titulo,Cabec1,Cabec2,nomeprog,cTamanho,nTipo)
			EndIf

			cDescLab := Tabela("Q2",TRB->TRB_LABOR)
			Li+=2
			@Li, 001 PSAY STR0008 + " :"+ TRB_LABOR + " - " + cDescLab		//"Laboratorio : "
			Li++
			
			If	QEL->(dbSeek(xFilial("QEL")+TRB->TRB_FORNEC+TRB->TRB_LOJFOR+;
				TRB->TRB_PRODUT+Dtos(TRB->TRB_DTENTR)+TRB->TRB_LOTE+TRB->TRB_LABOR))
				
				QED->(dbSetOrder(1))
				QED->(dbSeek(xFilial("QED")+QEL->QEL_LAUDO))
				@Li,01 PSAY STR0020+QEL->QEL_LAUDO + " - " + QED->QED_DESCPO			//"Laudo Laboratorio : "
				@Li,81 PSAY STR0018 +Dtoc(QEL->QEL_DTLAUD)+"-"+QEL->QEL_HRLAUD		//"Data/Hora : "
				Li++
			EndIf
		EndIf
		
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³ Lay-Out do Ensaio se a carta do ensaio for <> TXT            ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
	   	Instrumento      Ensaiador Data Med   Hora Med Am. Medicoes                                     A/R Nao Conf Nr NCs Classe Dem.IQI
    	---------------- --------- ---------- -------- --- -------------------------------------------- --- -------- ------ ------ -------
	   	XXXXXXXXXXXXXXXX XXXXXXXX  XX/XX/XXXX  XX:XX    X  XXXXXXXX XXXXXXXX XXXXXXXX XXXXXXXX XXXXXXXX  X  XXXXXX   XXXXX     X      S
		          1	       2         3         4         5         6         7         8         9         10        11        12        13
		123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
		*/
		
		If li > 55
			Cabec(Titulo,Cabec1,Cabec2,nomeprog,cTamanho,nTipo)
		EndIf
			
		//Zera o contador das medicoes	
		If cEnsaio <> TRB->TRB_ENSAIO
		    lMedicao := .T.
			aQtdMed  := {}
		EndIf
			
		QE1->(dbSetOrder(1))
		QE1->(dbSeek(xFilial("QE1")+TRB->TRB_ENSAIO))
		If cEnsaio != TRB->TRB_ENSAIO .Or. lCabEns
			lCabEns := .F.
			cEnsaio := TRB->TRB_ENSAIO
			If QE1->QE1_CARTA <> "TXT"	
				dbSelectArea("QE7")
				dbSetOrder(1)
				dbSeek(xFilial("QE7")+TRB->TRB_PRODUT+TRB->TRB_REVI+TRB->TRB_ENSAIO)
				Li++
				@Li,01 PSAY AllTrim(TitSX3("QER_ENSAIO")[1])+": "+AllTrim(TRB->TRB_ENSAIO) + " - " + QE1->QE1_DESCPO
				Li++
				SAH->(dbSetOrder(1))
				SAH->(dbSeek(xFilial("SAH")+QE7->QE7_UNIMED))
				@Li,01 PSAY AllTrim(TitSX3("QE7_UNIMED")[1])+": "+SAH->AH_UMRES
				@Li,27 PSAY AllTrim(TitSX3("QE7_NOMINAL")[1])+": "+QE7->QE7_NOMINAL
				
				If QE7->QE7_MINMAX $ "1"
					@Li,50 PSAY AllTrim(TitSX3("QE7_LIE")[1])+": "+QE7->QE7_LIE
					@Li,69 PSAY AllTrim(TitSX3("QE7_LSE")[1])+": "+QE7->QE7_LSE
				ElseIf QE7->QE7_MINMAX == "2"
					@Li,50 PSAY AllTrim(TitSX3("QE7_LIE")[1])+": "+QE7->QE7_LIE
					@Li,69 PSAY AllTrim(TitSX3("QE7_LSE")[1])+":  >>>"
				ElseIf QE7->QE7_MINMAX == "3"
					@Li,50 PSAY AllTrim(TitSX3("QE7_LIE")[1])+":  <<<"
					@Li,69 PSAY AllTrim(TitSX3("QE7_LSE")[1])+": "+QE7->QE7_LSE
				EndIf
				Li++
			Else
				dbSelectArea("QE8")
				dbSetOrder(1)
				dbSeek(xFilial("QE8")+TRB->TRB_PRODUT+TRB->TRB_REVI+TRB->TRB_ENSAIO)
				Li++
				@Li,01 PSAY AllTrim(TitSX3("QE8_ENSAIO")[1])+" : "+AllTrim(TRB->TRB_ENSAIO) + " - " + QE1->QE1_DESCPO
				Li++
				@Li,01 PSAY STR0009+QE8->QE8_TEXTO		//"Texto : "
				Li++
			EndIf	
			If li > 55
				Cabec(Titulo,Cabec1,Cabec2,nomeprog,cTamanho,nTipo)
			EndIf
			R040ResCab(Li)
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Chave de ligacao com o QET - Instr. Utiliz. nas Medicoes     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cChave := TRB->TRB_CHAVE
			
		dbSelectArea("QET")
		dbSetOrder(1)
		dbSeek(xFilial("QET")+cChave)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta array com os instrumentos de acordo com a chave        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While !Eof() .And. xFilial("QET") == QET->QET_FILIAL .And. ;
			QET->QET_CODMED == cChave
			Aadd(aInstr,QET->QET_INSTR)
			dbSkip()
		EndDo
		If QE1->QE1_CARTA <> "TXT"
			dbSelectArea("QES")
			QES->(dbSetOrder(1))
			If dbSeek(xFilial("QES")+cChave)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Monta array c/ os valores de medicoes mensur veis(QES)    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				While !Eof() .And. xFilial("QES") == QES->QES_FILIAL .And. ;
					QES->QES_CODMED == cChave
					cMed+=QES->QES_MEDICA+" "+If(QES->QES_INDMED=="P","%","")
					
					//Acumula as Medicoes referentes ao Ensaio 
					If Alltrim(QE1->QE1_CARTA) == "P"
						If QES->QES_INDMED == "P"
							Aadd(aQtdMed,QES->QES_MEDICA)
						EndIf	
					ElseIf Alltrim(QE1->QE1_CARTA)=="U"
						IF cCodMed == QES->QES_CODMED
							Aadd(aQtdMed,QES->QES_MEDICA)
						EndIF						
						cCodMed := QES->QES_CODMED
					Else
						Aadd(aQtdMed,QES->QES_MEDICA)
					EndIf	                 
					dbSkip()
				
				EndDo
			EndIf
			Aadd(aResult,cMed)
			cMed := ""
		Else
			dbSelectArea("QEQ")
			QEQ->(dbSetOrder(1))
			If dbSeek(xFilial("QEQ")+cChave)
				cTextoAux := ""
				While !Eof() .And. xFilial("QEQ") == QEQ->QEQ_FILIAL .And. ;
					QEQ->QEQ_CODMED == cChave
					cTextoAux += QEQ->QEQ_MEDICA
					dbSkip()
				EndDo  
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Monta array c/ os valores de medicoes (Texto) - QEQ       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aResTXT := QJustTxt(cTextoAux,44)
			EndIf
		EndIf

		dbSelectArea("QEU")
		dbSetOrder(1)
		If dbSeek(xFilial("QEU")+cChave)
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica se a medicao tem NC                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			While !Eof() .And. QEU_FILIAL == xFilial("QEU")	.And. ;
				QEU->QEU_CODMED == cChave
				AADD(aNC,{QEU->QEU_NAOCONF,QEU->QEU_NUMNC,QEU->QEU_CLASSE,QEU->QEU_DEMIQI,QEU->QEU_CHAVE})
				dbSkip()
			EndDo
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Faz a ligacao da NC com a Cronica                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aNC) > 0
			For nNC := 1 To Len(aNC)
				dbSelectArea("QA2")
				dbSetOrder(1)
				cChNC := aNC[nNC,5]
				dbSeek(xFilial("QA2")+"QIEA210C"+cChNC)
				While !Eof() .And. QA2_FILIAL+QA2_ESPEC+QA2_CHAVE == ;
						xFilial("QA2")+"QIEA210C"+cChNC
					Aadd(aNCTxt,{StrTran(QA2_TEXTO, "\13\10", ""),nNC})
					dbSkip()
				EndDo
			Next nNC	
		EndIf
		RecLock("TRB",.F.)
		Replace TRB_OK	With "S"
		MsUnlock()

		If li > 55 
			Cabec(Titulo,Cabec1,Cabec2,nomeprog,cTamanho,nTipo)
			R040ResCab(Li)
		ElseIf Li == 6
			R040ResCab(Li)			
		EndIf

		nTotInstr := Len(aInstr)
		nTotnC    := Len(aNC)
		nTot 	  := IIf(nTotInstr>nTotnC,nTotInstr,nTotnC)
	
		If Len(aResult) > nTot
			nTot	:= IIf(Len(aResult[1]) <= 45,1,2)
		EndIf
        If lMedicao
        	If mv_par14 == 2
        		lMedicao := .F.
        	EndIf	
			If nTot <> 0 
				For nT := 1 to nTot
					If Len(aInstr) >= nT
						@Li,001 PSAY aInstr[nT]
					EndIf
					If nT == 1
						QAA->(dbSetOrder(1))
						QAA->(dbSeek(TRB->TRB_FILMAT+TRB->TRB_ENSR))
						@Li,018 PSAY Substr(QAA->QAA_APELIDO,1,9)
						@Li,028 PSAY TRB->TRB_DTMEDI
						@Li,040 PSAY TRB->TRB_HRMEDI
						@Li,049 PSAY TRB->TRB_AMOSTR
					EndIf
					If QE1->QE1_CARTA <> "TXT"
						If Len(aResult) > 0
							If nT == 1
								@Li,052 PSAY Subs(aResult[1],1,44)
							EndIf
						EndIf
					Else
						If Len(aResTxt) >= nT
							@Li,052 PSAY Subs(aResTxt[nT],1,44)
						EndIf	
					Endif
					
					If nt == 1
						@Li,98 PSAY TRB->TRB_RESULT
					EndIf
					
					If Len(aNC) >= nT
					
						@Li,101 PSAY   aNC[nT,1]
						@Li,110 PSAY   AllTrim(Str(aNC[nT,2]))
						@Li,120 PSAY 	aNC[nT,3]
						@Li,127 PSAY   aNC[nT,4]
						
					EndIf
					
					If mv_par15 == 1
						@Li,132 PSAY TRB_RASTRE
					EndIF
					
					Li++
					
					If li > 55 .And. (nT < nTot )
						Cabec(Titulo,Cabec1,Cabec2,nomeprog,cTamanho,nTipo)
						If nT <> nTot
							R040ResCab(Li)
						EndIf
					EndIf	
					
					For nC:= 1 to Len(aNCTxt)
						If nT == aNCTxt[nC,2]
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Ser  impresso a "Cronica" somente na 1a. vez                  ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If lCronica
								@Li,045 PSAY STR0015+aNCTxt[nC,1]	//"Cronica : "
								lCronica := .F.
							Else
								@Li,055 PSAY aNCTxt[nC,1]
							EndIf
							Li++
							If li > 55 .And. (nT < nTot )
								Cabec(Titulo,Cabec1,Cabec2,nomeprog,cTamanho,nTipo)
								R040ResCab(Li)
							EndIf
						EndIf
					Next nC
					lCronica := .T.
				Next nT
			Else
				QAA->(dbSetOrder(1))
				QAA->(dbSeek(TRB->TRB_FILMAT+TRB->TRB_ENSR))
				@Li,018 PSAY Substr(QAA->QAA_APELIDO,1,9)
				@Li,028 PSAY TRB->TRB_DTMEDI
				@Li,040 PSAY TRB->TRB_HRMEDI
				@Li,049 PSAY TRB->TRB_AMOSTR
				If QE1->QE1_CARTA <> "TXT"
					If Len(aResult) > 0
						For nR := 1 To 2
							If nR == 1
								@Li,052 PSAY Subs(aResult[1],1,44)
								@Li,98 PSAY TRB->TRB_RESULT
							ElseIf nR == 2 .And. !Empty(Subs(aResult[1],46,44))
								@Li,052 PSAY Subs(aResult[1],46,44)
							EndIf
							If mv_par15 == 1
								@Li,132 PSAY TRB_RASTRE
							EndIF
							Li++
						Next nR
					EndIf
				Else
					If Len(aResTxt) > 0 
						For nA := 1 to Len(aResTxt)
							@Li,052 PSAY aResTxt[nA]
							If nA == 1
								@Li,98 PSAY TRB->TRB_RESULT
							EndIf
							If mv_par15 == 1 .AND. nA==1
								@Li,132 PSAY TRB_RASTRE
							EndIF
							Li++
						Next nA
					EndIf      
				EndIf	
			Endif
		EndIf
		
		aInstr  := {}
		aResult := {}
		aResTxt := {}
		aNC     := {}
		aNCTxt  := {}
				
		dbSelectArea("TRB")
		dbSkip()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Exibe o Estudo do Plano de Amostragem						 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cEnsaio <> TRB->TRB_ENSAIO
		    TRB->(dbSkip(-1))
			dbSelectArea("QF5")
			dbSetOrder(2)
			If dbSeek(xFilial("QF5")+cEnsaio+QEK->QEK_CHAVE)
			        
				cNorma  := " " 
				cTipAmo := " "
				If QEK->QEK_TIPONF $ "N "
					//Posiciona no Plano de Amostragem por Fornecedor referente ao Ensaio			
					QF4->(dbSetOrder(3))
					QF4->(dbSeek(xFilial("QF4")+TRB->TRB_PRODUT+TRB->TRB_REVI+cEnsaio+TRB->TRB_FORNEC+TRB->TRB_LOJFOR))
					If QF4->(!Eof())	
						cNorma  := QA_Plano(QF4->QF4_TIPAMO,.T.) 
						cTipAmo := QF4->QF4_TIPAMO
						cPlaAmo := QF4->QF4_PLAMO 
					EndIf
					If cPlaAmo == "PI"
						aInterno := QEP_RetAmostra(QF4->QF4_TIPAMO,QF4->QF4_PLAMO,QF4->QF4_NIVEL,QF4->QF4_NQA,QEK->QEK_TAMAMO,"QEK_TAMAMO",.f.)
					EndIf			
			    Else     
	   				//Posiciona no Plano de Amostragem por Cliente referente ao Ensaio			
					QF6->(dbSetOrder(3))
					QF6->(dbSeek(xFilial("QF6")+TRB->TRB_PRODUT+TRB->TRB_REVI+cEnsaio+TRB->TRB_FORNEC+TRB->TRB_LOJFOR))
					If QF6->(!Eof())	
						cNorma  := QA_Plano(QF6->QF6_TIPAMO,.T.) 
						cTipAmo := QF6->QF6_TIPAMO
						cPlaAmo := QF6->QF6_PLAMO 
					EndIf
					If cPlaAmo == "PI"
						aInterno := QEP_RetAmostra(QF6->QF6_TIPAMO,QF6->QF6_PLAMO,QF6->QF6_NIVEL,QF6->QF6_NQA,QEK->QEK_TAMAMO,"QEK_TAMAMO")
					EndIf			
			    EndIf
		
				cCarta := QA_CartEns(cEnsaio)  
			
				If cCarta <> "TXT" .And. cTipAmo == "5"
					aNBR5429 := QA_Def5429(aQtdMed,SuperVal(QE7->QE7_LIE),SuperVal(QE7->QE7_LSE),QA_Plano(cTipAmo),QF5->QF5_TAMA1)		
				Else 
					aNBR5429 := Afill(Array(5),0)
				EndIf					
				
				Li+=2	
				If cPlaAmo == "PI"
					@ Li,00 PSAY cCabInt1
					Li++
					@ Li,00 PSAY cCabInt2
	            Else
					@ Li,00 PSAY cCabNor1 
					Li++
					@ Li,00 PSAY cCabNor2
				EndIf
				Li++
				@ Li,00 PSAY Repl('=',132)
				Li++      
				
				If cPlaAmo <> "PI"

					@ LI,000 PSAY cNorma
					@ LI,010 PSAY cPlaAmo
					@ LI,015 PSAY QF5_TAMA1  Picture PesqPict("QF5","QF5_TAMA1")
					@ LI,023 PSAY QF5_ACEI1  Picture PesqPict("QF5","QF5_ACEI1")
					@ LI,032 PSAY QF5_REJEI1 Picture PesqPict("QF5","QF5_REJEI1") 
					@ LI,042 PSAY QF5_TAMA2  Picture PesqPict("QF5","QF5_TAMA2")
					@ LI,049 PSAY QF5_ACEI2  Picture PesqPict("QF5","QF5_ACEI2")
					@ LI,058 PSAY QF5_REJEI2 Picture PesqPict("QF5","QF5_REJEI2")
					@ LI,069 PSAY Transf(Len(aQtdMed),"@E 999999")  			
					@ LI,077 PSAY aNBR5429[1] 					  //Media 			
					@ LI,091 PSAY aNBR5429[2]                     //Desvio Padrao    
					@ LI,104 PSAY Transf(aNBR5429[3],"@E 999.99") //PI   			
					@ LI,111 PSAY Transf(aNBR5429[4],"@E 999.99") //PS 	
					@ LI,117 PSAY Transf(aNBR5429[5],"@E 999.99") //PI+PS			
					Li+=2

				Else

					For nY:=1 to Len(aInterno)
				
						@ LI,000 PSAY Substr(cNorma,1,9)
						@ LI,011 PSAY Alltrim(aInterno[nY,7])
						
						@ LI,013 PSAY aInterno[nY,3]  Picture PesqPict("QF5","QF5_TAMA1")
						@ LI,023 PSAY aInterno[nY,1]  Picture PesqPict("QF5","QF5_ACEI1")
						@ LI,032 PSAY aInterno[nY,2] Picture PesqPict("QF5","QF5_REJEI1") 	
						
					   	@ LI,038 PSAY aInterno[nY,6]  Picture PesqPict("QF5","QF5_TAMA2")
					  	@ LI,049 PSAY aInterno[nY,4]  Picture PesqPict("QF5","QF5_ACEI2")
					  	@ LI,059 PSAY aInterno[nY,5] Picture PesqPict("QF5","QF5_REJEI2")
					   
						@ LI,065 PSAY Transf(Len(aQtdMed),"@E 999999")  			
						@ LI,080 PSAY aNBR5429[1] 					  //Media 			
						@ LI,091 PSAY aNBR5429[2]                     //Desvio Padrao    
						@ LI,104 PSAY Transf(aNBR5429[3],"@E 999.99") //PI   			
						@ LI,111 PSAY Transf(aNBR5429[4],"@E 999.99") //PS 		
						@ LI,117 PSAY Transf(aNBR5429[5],"@E 999.99") //PI+PS			
						Li++

					Next nY
					Li+=2

				EndIf
			EndIf
		    TRB->(dbSkip())
		EndIf					
		
		dbSelectArea("TRB")

	EndDo
	dbSelectArea("TRB")
	dbGoTo(nRecTRB)
	dbSkip()
EndDo

If Li != 80
	roda(CbCont,cbtxt)
EnDif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga indice e o arquivo de trabalho                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")
dbCloseArea()
Ferase(cArqTemp+GetDBExtension())

dbSelectArea("QER")
Set Filter To
dbSetOrder(1)

Set device to Screen
If aReturn[5] == 1
	Set Printer To
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GeraTrab  ³ Autor ³ Marcelo Pimentel      ³ Data ³ 02.04.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gera arquivo de Trabalho                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GeraTrab()                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static FuncTion GeraTrab()
Local cKey
Local nIndex
Local cNomArq := ""
Local cCond   
Local lGrava
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o Indice Temporario para as Medicoes				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCond := 'QER_FILIAL == "'+xFilial("QER") +'"'
cCond += '.And. QER_PRODUT>="'+mv_par01+'" .And.QER_PRODUT<="'+mv_par02+'"'
cCond += '.And. QER_REVI>="'+mv_par03+'" .And.QER_REVI<="'+mv_par04+'"'
cCond += '.And. QER_FORNEC>="'+mv_par05+'" .And.QER_FORNEC<="'+mv_par06+'"'
cCond += '.And. DTOS(QER_DTENTR)>="'+DTOS(mv_par07)+'" .And.DTOS(QER_DTENTR)<="'+DTOS(mv_par08)+'"'
cCond += '.And.QER_LOTE>="'+mv_par09+'" .And.QER_LOTE<="'+mv_par10+'"'
cCond += '.And.QER_RASTRE>="'+mv_par12+'" .And.QER_RASTRE<="'+mv_par13+'"'
/*
If lNFQEL
	If !Empty(mv_par16) .And. !Empty(mv_par17)
		cCond += '.And. ("'+mv_par16+mv_par17+'") $ QER_NISERI'
	EndIF
Endif
*/			
dbSelectArea("QER")
dbSetOrder(1)
cNomArq := CriaTrab(NIL,.F.)
cKey    := IndexKey()
IndRegua("QER",cNomArq,cKey,,cCond,STR0016)//"Selecionando Registros..."
nIndex := RetIndex("QER") 
#IFNDEF TOP
 dbSetIndex(cNomArq+OrdBagExt())	
#ENDIF
dbSetOrder(nIndex+1)
dbGoTop()
While !QER->(Eof()) .And. xFilial("QER") == QER->QER_FILIAL
	lGrava := .T.
	
	If lNFQEL .And. !Empty(mv_par16) .And. !Empty(mv_par17)
		lGrava := mv_par16+mv_par17 $ QER->QER_NISERI
	EndIf
	
    If lGrava
    	RecLock("TRB",.T.)
		TRB->TRB_FILIAL := QER->QER_FILIAL
		TRB->TRB_PRODUT := QER->QER_PRODUT
		TRB->TRB_REVI   := QER->QER_REVI
		TRB->TRB_FORNEC := QER->QER_FORNEC
		TRB->TRB_LOJFOR := QER->QER_LOJFOR
		TRB->TRB_DTENTR := QER->QER_DTENTR
		TRB->TRB_LOTE   := QER->QER_LOTE
		TRB->TRB_RASTRE := QER->QER_RASTRE
		TRB->TRB_LABOR  := QER->QER_LABOR
		TRB->TRB_ENSAIO := QER->QER_ENSAIO
		TRB->TRB_DTMEDI := QER->QER_DTMEDI
		TRB->TRB_HRMEDI := QER->QER_HRMEDI
		TRB->TRB_AMOSTR := QER->QER_AMOSTR
		TRB->TRB_FILMAT := QER->QER_FILMAT
		TRB->TRB_ENSR   := QER->QER_ENSR
		TRB->TRB_RESULT := QER->QER_RESULT
		TRB->TRB_CHAVE  := QER->QER_CHAVE
		TRB->TRB_TIPONF := QER->QER_TIPONF
		If lNFQEL
			TRB->TRB_NTFISC := LEFT(QER->QER_NISERI,TamSX3("QEK_NTFISC")[1])
			TRB->TRB_SERINF := SUBSTR(QER->QER_NISERI,TamSX3("QEK_NTFISC")[1]+1,TamSX3("QEK_SERINF")[1])
		Endif
		MsUnLock()
	EndIf
	QER->(dbSkip())
EndDo

dbSelectArea("QER")
RetIndex("QER") 
Set Filter To
fErase(cNomArq+OrdBagExt())

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³R040ResCab()   ³Autor³Marcelo Pimentel    ³ Data ³ 23.04.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cabecalho da Carta do Ensaio.                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R040ResCab(Lin)

Local cCarta :=  "" 
    
If li > 55
	Cabec(Titulo,Cabec1,Cabec2,nomeprog,cTamanho,nTipo)
EndIf

@Li,001 PSAY AllTrim(TitSX3("QET_INSTR")[1])
@Li,018 PSAY AllTrim(TitSX3("QER_ENSR")[1])
@Li,028 PSAY Left(TitSX3("QER_DTMEDI")[1],8)
@Li,039 PSAY Left(TitSX3("QER_HRMEDI")[1],8)
@Li,048 PSAY STR0025	//"Am."
If QE1->QE1_CARTA $"XBR/XBS/XMR/HIS/IND/TXT"
	cCarta := STR0010		//"Medicoes"
ElseIf AllTrim(QE1->QE1_CARTA) == "U"
	cCarta := STR0011		//"Amostra / Nao Conformidades p/ Unid"
ElseIf AllTrim(QE1->QE1_CARTA) == "NP"
	cCarta := STR0012		//"Nao Conformes"
Elseif AllTrim(QE1->QE1_CARTA) == "C"
	cCarta := STR0013		//"Nao Conformidades"
ElseIf AllTrim(QE1->QE1_CARTA) == "P"
	cCarta := STR0014		//"Amostra/Unid.Nao Conforme/Porc. Nao Corforme"
ElseIf AllTrim(QE1->QE1_CARTA) == "TMP"
	cCarta := STR0034       //"Tempo"
EndIf
@Li,052 PSAY cCarta
@Li,097 PSAY STR0021	//"A/R"
@Li,101 PSAY STR0022	//"Nao Conf"
@Li,110 PSAY STR0023	//"Nr NCs"
@Li,117 PSAY STR0024	//"Classe"
@Li,124 PSAY STR0026	//"Dem.IQI"
If mv_par15==1
	@Li,132 PSAY STR0031 //"Rastreabilidade"
EndIf
Li++
@Li,001 PSAY "---------------- --------- ---------- -------- --- -------------------------------------------- --- -------- ------ ------ -------" + IIF(mv_par15==1," ---------------","")
Li++
	
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ R040ObEn()    ³Autor³Vera Lucia S. Simoes³ Data ³08/09/1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Imprime as Observacoes da Entrada                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R040ObEn(cRelease,cAlias)
Local lImpTit := .T.   
Local cTexto  := ""                     

IF cRelease == "R3"
	Li++
	QA2->(dbSetOrder(1))
	QA2->(dbSeek(xFilial("QA2")+"QIEA200 "+QEK->QEK_CHAVE))
	While !QA2->(Eof()) .And. QA2->QA2_FILIAL+QA2->QA2_ESPEC+QA2->QA2_CHAVE ==;
		xFilial("QA2")+"QIEA200 "+QEK->QEK_CHAVE
	
		If li > 55
			Cabec(Titulo,Cabec1,Cabec2,nomeprog,cTamanho,nTipo)
			lImpTit := .T.
		EndIf
		If lImpTit
			@Li,001 PSAY STR0027+" :"		// "Observacoes da Entrada:"
			Li++
			lImpTit := .F.
		EndIf
		@Li,001 PSAY StrTran(QA2->QA2_TEXTO, "\13\10", "")
		Li++
		QA2->(dbSkip())
	EndDo
ElseIF cRelease == "R4"
	QA2->(dbSetOrder(1))
	QA2->(dbSeek(xFilial("QA2")+"QIEA200 "+(cAlias)->QEK_CHAVE))
	While !QA2->(Eof()) .And. QA2->QA2_FILIAL+QA2->QA2_ESPEC+QA2->QA2_CHAVE ==;
		xFilial("QA2")+"QIEA200 "+(cAlias)->QEK_CHAVE	
		cTexto+= StrTran(QA2->QA2_TEXTO, "\13\10", "")
		QA2->(dbSkip())
	EndDo
Endif
Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ R040LibU()    ³Autor³Cleber Souza        ³ Data ³07/01/04  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Imprime a mensagem da Liberacao Urgente                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function R040LibU(cRelease,cAlias)
Local lImpTit := .T.
Local cTexto  := ""

IF cRelease == "R3"
	Li++
	QA2->(dbSetOrder(1))
	QA2->(dbSeek(xFilial("QA2")+"QIEA210U"+QEK->QEK_CHAVE1))
	While !QA2->(Eof()) .And. QA2->QA2_FILIAL+QA2->QA2_ESPEC+QA2->QA2_CHAVE ==;
		xFilial("QA2")+"QIEA210U"+QEK->QEK_CHAVE1
		
		If li > 55
			Cabec(Titulo,Cabec1,Cabec2,nomeprog,cTamanho,nTipo)
			lImpTit := .T.
		EndIf
		If lImpTit
			@Li,001 PSAY STR0030 //"Observacoes da Liberacao Urgente:"
			Li++
			lImpTit := .F.
		EndIf
		@Li,001 PSAY StrTran(QA2->QA2_TEXTO, "\13\10", "")
		Li++
		QA2->(dbSkip())
	EndDo    
ElseIF cRelease == "R4"
	QA2->(dbSetOrder(1))
	QA2->(dbSeek(xFilial("QA2")+"QIEA210U"+(cAlias)->QEK_CHAVE1))
	While !QA2->(Eof()) .And. QA2->QA2_FILIAL+QA2->QA2_ESPEC+QA2->QA2_CHAVE ==;
		xFilial("QA2")+"QIEA210U"+(cAlias)->QEK_CHAVE1
		cTexto+= StrTran(QA2->QA2_TEXTO, "\13\10", "")
		QA2->(dbSkip())
	EndDo    
Endif
Return cTexto
                   
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ QR40Espec     ³Autor³Telso Carneiro      ³ Data ³07/07/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Controla exibicao da Espeficicacao do Ensaio				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                      

Static Function QR40Espec(cTxtEnsaio,oSection)

IF Empty(Alltrim(cTxtEnsaio))
	oSection:Cell("QE8_ENSAIO"):Disable()
	oSection:Cell("QE8_TEXTO"):Disable()
	oSection:Cell("QE7_ENSAIO"):Enable()
	oSection:Cell("QE7_UNIMED"):Enable()
	oSection:Cell("QE7_NOMINA"):Enable()
	oSection:Cell("QE7_LIE"):Enable()
	oSection:Cell("QE7_LSE"):Enable()
Else			
	oSection:Cell("QE8_ENSAIO"):Enable()
	oSection:Cell("QE8_TEXTO"):Enable()
	oSection:Cell("QE7_ENSAIO"):Disable()
	oSection:Cell("QE7_UNIMED"):Disable()
	oSection:Cell("QE7_NOMINA"):Disable()
	oSection:Cell("QE7_LIE"):Disable()
	oSection:Cell("QE7_LSE"):Disable()
Endif	

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ QR40Medic     ³Autor³Telso Carneiro      ³ Data ³07/07/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Controla exibicao da Medicao do Ensaio				      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                      

Static Function QR40Medic(cTxtEnsaio,oSection,cEnsaio)
Local cCarta	:=""
Local cMedTitle :=""

cCarta:=Alltrim(QA_CartEns(cEnsaio))

Do Case
 Case cCarta$"XBR/XBS/XMR/HIS/IND/TXT"
	cMedTitle:=STR0010	 	//"Medicoes"
 Case cCarta == "U"
    cMedTitle:=STR0011	    //"Amostra / Nao Conformidades p/ Unid"
 Case cCarta == "NP"
 	cMedTitle:=STR0012		//"Nao Conformes"
 Case cCarta == "C"
 	cMedTitle:=STR0013		//"Nao Conformidades"
 Case cCarta == "P"
 	cMedTitle:= STR0014 	//"Amostra/Unid.Nao Conforme/Porc. Nao Corforme"
 Case cCarta == "TMP"
 	cMedTitle:= STR0034 	//"Tempo"
 OtherWise
 	cMedTitle:=STR0010   	//"Medicoes"
EndCase

IF Empty(cTxtEnsaio) .OR. cTxtEnsaio<>"TXT"
	oSection:Cell("QEQ_MEDICA"):Disable()
	oSection:Cell("QES_MEDICA"):Enable() 
	oSection:Cell("QES_MEDICA"):SetTitle(cMedTitle)
Else                    
	oSection:Cell("QEQ_MEDICA"):Enable()
	oSection:Cell("QES_MEDICA"):Disable()	
Endif                   

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ QR40Plan      ³Autor³Telso Carneiro      ³ Data ³13/07/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Controla exibicao do Plano de Amostragem				      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                      

Static Function QR40Plan(cTipoNF,oSection)

IF cTipoNF $ "N "
	oSection:Cell("QF4_TIPAMO"):Enable()
	oSection:Cell("QF4_PLAMO"):Enable()
Else
	oSection:Cell("QF4_TIPAMO"):Disable()
	oSection:Cell("QF4_PLAMO"):Disable()
Endif
Return(.T.)