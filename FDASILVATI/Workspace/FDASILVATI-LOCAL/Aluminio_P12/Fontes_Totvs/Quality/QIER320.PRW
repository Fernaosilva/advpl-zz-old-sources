#INCLUDE "QIER320.CH"
#INCLUDE "Report.CH"
#INCLUDE "PROTHEUS.CH"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QIER320   ºAutor  ³Leandro Sabino      º Data ³  04/09/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ficha de Produto sem Entradas                              º±±
±±º          ³ (Versao Relatorio Personalizavel)                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                            
Function QIER320()
Local oReport

If FindFunction("TRepInUse") .And. TRepInUse() 		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para parametros						 ³
	//³ mv_par01 = Fornecedor			?				 			 ³
	//³ mv_par02 = Loja Fornecedor		?    		 				 ³
	//³ mv_par03 = Produto				?			 				 ³
	//³ mv_par04 = Do Laborat¢rio 	    ?				     		 ³
	//³ mv_par05 = At‚ Laborat¢rio      ?					 		 ³
	//³ mv_par06 = Considera Entrada    ? 1)-Normal		 	 		 ³
	//³  							  	  2)-Beneficiamento 	 	 ³
	//³  							  	  3)-Devolucoes     	 	 ³
	//³ mv_par07 = Linhas para Medicoes ? 							 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Pergunte("QER320",.F.)
	oReport := ReportDef()
    oReport:PrintDialog()
Else
	QIER320R3()	
EndIF                    

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ReportDef()   ³ Autor ³ Leandro Sabino   ³ Data ³ 04/09/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Montar a secao				                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ReportDef()				                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QIER320                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef(cProg,lImpres,nConta)
Local oReport                                             
Local oSection0,oSection1,oSection2,oSection3,oSection4
Local cTitulo   := OemToAnsi(STR0001) // "Plano de Inspecao"
Local cDesc1    := OemToAnsi(STR0002) // "Neste relat¢rio ser„o relacionados os ensaios a serem realizados em ca-"
Local cDesc2 	:= OemToAnsi(STR0003) // "da laborat¢rio, para a valida‡„o da Entrada."

DEFINE REPORT oReport NAME "QIER320" TITLE cTitulo PARAMETER "QER320" ACTION {|oReport| PrintReport(oReport,cProg,lImpres,nConta)} DESCRIPTION (cDesc1+cDesc2)
oReport:SetPortrait()

DEFINE SECTION oSection0 OF oReport TABLES "QE7","QE8"  TITLE STR0037//Cabecalho
oSection0:SetEdit(.F.)

DEFINE SECTION oSection1 OF oReport TABLES "QE7","QE8" TITLE TitSX3("QE7_ENSAIO")[1]//Ensaio
DEFINE CELL NAME "cENSAIO"  OF oSection1 ALIAS "" SIZE TAMSX3("QE7_DESENS")[1] TITLE TitSX3("QE7_ENSAIO")[1]
DEFINE CELL NAME "cMETODO"  OF oSection1 ALIAS "" SIZE TAMSX3("QE7_METODO")[1] TITLE TitSX3("QE7_METODO")[1]
DEFINE CELL NAME "cTIPO"    OF oSection1 ALIAS "" SIZE TAMSX3("QE7_TIPO")[1]   TITLE TitSX3("QE7_TIPO")[1]
DEFINE CELL NAME "cUM"      OF oSection1 ALIAS "" SIZE 40 TITLE STR0009 LINE BREAK //"Un. Med."
DEFINE CELL NAME "cNominal" OF oSection1 ALIAS "" SIZE 06 TITLE STR0010//"Nominal"
DEFINE CELL NAME "cLIE"     OF oSection1 ALIAS "" SIZE 08 TITLE STR0011//"L.I.E." 
DEFINE CELL NAME "cLSE"     OF oSection1 ALIAS "" SIZE 08 TITLE STR0012//"L.S.E."
DEFINE CELL NAME "cPl"      OF oSection1 ALIAS "" SIZE 03 TITLE STR0013//"Pl "
DEFINE CELL NAME "cNIVEL"   OF oSection1 ALIAS "" SIZE TAMSX3("QE7_NIVEL")[1] TITLE TitSX3("QE7_NIVEL")[1]
DEFINE CELL NAME "cAI"      OF oSection1 ALIAS "" SIZE 03 TITLE STR0014//"A/I" 
DEFINE CELL NAME "cST"      OF oSection1 ALIAS "" SIZE 03 TITLE STR0015//"ST"

DEFINE SECTION oSection2 OF oSection1 TABLES "QEK" TITLE STR0038 //Ultimas Entradas 
DEFINE CELL NAME "cUltEnt"   OF oSection2 ALIAS "" SIZE 20						TITLE STR0017		//"Ultimas Entradas"
DEFINE CELL NAME "cDTENTR"   OF oSection2 ALIAS "" SIZE TAMSX3("QEK_DTENTR")[1]	TITLE STR0018		//"Data Entrada"
DEFINE CELL NAME "cLOTE"     OF oSection2 ALIAS "" SIZE TAMSX3("QEK_LOTE")[1]	TITLE STR0019		//"Lote"
DEFINE CELL NAME "cSkipLote" OF oSection2 ALIAS "" SIZE TAMSX3("QEK_VERIFI")[1]	TITLE STR0020		//"Skip-Lote"
DEFINE CELL NAME "cLaudo"    OF oSection2 ALIAS "" SIZE TAMSX3("QED_DESCPO")[1]	TITLE STR0021		//"Laudo"
DEFINE CELL NAME "cDOCENT"   OF oSection2 ALIAS "" SIZE TAMSX3("QEK_DOCENT")[1]	TITLE STR0022		//"Doc.Entrada"

Return oReport


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PrintReport   ³ Autor ³ Leandro Sabino   ³ Data ³ 04/09/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ficha de Produto sem Entradas                			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PrintReport(ExpO1)  	     	                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto oPrint                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QIER320                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±                    
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                  
Static Function PrintReport(oReport) 
Local oSection0 := oReport:Section(1)
Local oSection1 := oReport:Section(2)
Local oSection2 := oReport:Section(2):Section(1)
Local cProd    := mv_par03
Local cRevi    := " "
Local cFor     := mv_par01
Local cLojFor  := mv_par02
Local cArqTrb  := " "
Local cLaborat := " "
Local cDescLab := " "
Local nCont    := 0
Local cSkipLote:= " "
Local cLaudo   := " "
Local aEntrada := {}
Local aEnsaios := {}
Local aLabEns  := {}
Local cChave   := " "
Local cEspeci  := " "
Local aCampos  := {}
Local cUM      := " " 
Local nX
Local nC
Local nColEns
Local cCabec  := ""
Local nPag    := 0
Local cDescPrd := ""
Local cQEGNivel:= ""

If __LANGUAGE == "PORTUGUESE"
	cQEGNivel := Space(TamSx3("QEG_NIVEL")[1])
ElseIf __LANGUAGE == "SPANISH"
	cQEGNivel := Space(TamSx3("QEG_NIVESP")[1])
ElseIf __LANGUAGE == "ENGLISH"
	cQEGNivel := Space(TamSx3("QEG_NIVING")[1])
Endif

//Numero de linhas padrao para Impressao das colunas de medicoes
mv_par07 := If(mv_par07==0,1,mv_par07)

DbSelectArea("QE6")
DbSetOrder(1)
DbSeek(xFilial("QE6")+cProd)
IF !Found()
	Set Device to Screen
	Help(" ",1,"QE_NAOPRRV",,cProd+" / "+cRevi,2,1) // "Produto/Revisao nao cadastrados:
	Return .F.
EndIf
cRevi:= QE6->QE6_REVI
dbSelectArea("QE7")
dbSetOrder(1)
dbSeek(xFilial("QE7")+cProd+cRevi)
dbSelectArea("QE8")
dbSetOrder(1)
dbSeek(xFilial("QE8")+cProd+cRevi)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho. 									 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTam:=TamSX3("QEK_PRODUTO")
AADD(aCampos,{"PRODUTO","C",aTam[1],aTam[2]})
aTam:=TamSX3("QEK_REVI")
AADD(aCampos,{"REVI",   "C",aTam[1],aTam[2]})
aTam:=TamSX3("QE7_ENSAIO")
AADD(aCampos,{"ENSAIO", "C",aTam[1],aTam[2]})
aTam:=TamSX3("QE7_METODO")
AADD(aCampos,{"METODO", "C",aTam[1],aTam[2]})
aTam:=TamSX3("QE7_TIPO")
AADD(aCampos,{"TIPO",   "C",aTam[1],aTam[2]})
aTam:=TamSX3("QE7_UNIMED")
AADD(aCampos,{"UNIMED", "C",aTam[1],aTam[2]})
aTam:=TamSX3("QE7_NOMINA")
AADD(aCampos,{"NOMINA", "C",aTam[1],aTam[2]})
aTam:=TamSX3("QE7_LIE")
AADD(aCampos,{"LIE", "C",aTam[1],aTam[2]})
aTam:=TamSX3("QE7_LSE")
AADD(aCampos,{"LSE","C",aTam[1],aTam[2]})
aTam:=TamSX3("QF4_PLAMO")
AADD(aCampos,{"PLAMO",  "C",aTam[1],aTam[2]})
aTam:=TamSX3("QE7_NIVEL")
AADD(aCampos,{"NIVEL", "C",aTam[1],aTam[2]})
aTam:=TamSX3("QE7_AM_INS")
AADD(aCampos,{"AM_INS", "C",aTam[1],aTam[2]})
aTam:=TamSX3("QE7_LABOR")
AADD(aCampos,{"LABOR",  "C",aTam[1],aTam[2]})
aTam:=TamSX3("QE7_SEQLAB")
AADD(aCampos,{"SEQLAB", "C",aTam[1],aTam[2]})
aTam:=TamSX3("QE7_MINMAX")
AADD(aCampos,{"MINMAX", "C",aTam[1],aTam[2]})
aTam:=TamSX3("QE8_TEXTO")
AADD(aCampos,{"TEXTO",  "C",aTam[1],aTam[2]})
aTam:=TamSX3("QEK_VERIFI")
AADD(aCampos,{"Ok","C",aTam[1],aTam[2]})

cArqTrb := CriaTrab(aCampos)
dbUseArea( .T.,, cArqTrb, "TRB", .F., .F. )
dbSelectArea("QE7")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da Funcao para gerar arquivo de Trabalho			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
GeraTrab(cProd,cRevi,.T.,oReport)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Identifica o Grupo do Produto								   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
QEA->(dbSetOrder(2))
QEA->(dbSeek(xFilial("QEA")+cProd))
cGrupo := QEA->QEA_GRUPO
QEA->(dbSetOrder(1))

dbSelectArea("TRB")
If BOF() .and. EOF()
	HELP(" ",1,"RECNO")
	dbCloseArea()

	Ferase(cArqTrb+GetDBExtension())
	Ferase(cArqTrb+OrdBagExt())
	dbSetOrder( 1 )
	Return(.F.)
Else
	IndRegua("TRB",cArqTrb,"LABOR+SEQLAB",,,STR0016) //"Selecionando Registros..."
	dbSetIndex(cArqTrb+OrdBagExt())	
Endif
TRB->(dbGoTop())

While TRB->(!EOF())
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Flag Verifica se j  foi impresso o laboratorio 				 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If TRB->OK == "S"
		dbSelectArea("TRB")
		dbSkip()
		Loop
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Consiste Laboratorio    									  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If	!Empty(mv_par04) .And. TRB->LABOR < mv_par04 .or.;
		!Empty(mv_par05) .And. TRB->LABOR > mv_par05
		dbSelectArea("TRB")
		dbSkip()
		Loop                   
	EndIf	

	If TRB->LABOR != cLaborat
		cLaborat := TRB->LABOR
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Descricao do Laboratorio									  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(TRB->LABOR)
		cDescLab := Tabela("Q2",TRB->LABOR)
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ ARMAZENA NO ARRAY AS ULTIMAS ENTRADAS 				 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("QEK")
	dbSetOrder(2) 
	If QEK->(DbSeek(xFilial("QEK")+cFor+cLojFor+cProd))
		nCont   := 0
		While QEK->QEK_FILIAL+QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUTO == ;
			  xFilial("QEK")+cFor+cLojFor+cProd .and. nCont < 4
			
			cSkipLote := If (QEK->QEK_VERIFI <> 2 , OemToAnsi(STR0007),OemToAnsi(STR0006)) //"NAO"###"SIM"
	
			dbSelectArea("QEL")
			QEL->(dbSetOrder(1))
			If QEL->(dbSeek(xFilial("QEL")+QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUTO+DTOS(QEK->QEK_DTENTR)+QEK->QEK_LOTE+Space(TamSX3("QEL_LABOR")[1])))
				QED->(dbSetOrder(1))
				QED->(dbSeek(xFilial("QED")+QEL->QEL_LAUDO))
				cLaudo := QED->QED_DESCPO
			Else
				cLaudo := Space(TamSX3("QED_DESCPO")[1])
			EndIf
			
			dbSelectArea("QEK")
			AADD(aEntrada,{QEK->QEK_DTENTR,QEK->QEK_LOTE,Upper(cSkipLote),cLaudo,QEK->QEK_DOCENT})
			nCont++
	
			QEK->(dbSkip())
		Enddo
	EndIf    

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Dados dos ensaios 						   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aEnsaios := {}
	aLabEns  := {}
	dbSelectArea("TRB")
	nRecTRB := Recno()
	While !EOF() .and. cLaborat == TRB->LABOR

		cSkTes := "N/A"   // indica que nao foi definido	

		RecLock("TRB",.F.)
		TRB->OK	 := "S"
		MsUnLock()
		dbSelectArea("QE1")
		dbSetOrder(1)
		IF dbSeek(xFilial("QE1")+TRB->ENSAIO)
			cDescEns := Substr(QE1_DESCPO,1,30)
			cTipoEns := QE1_CARTA
		Endif
		
		dbSelectArea("TRB")
		AADD(aEnsaios,{ENSAIO,cTipoEns})

		If cTipoEns <> "TXT"
			SAH->(dbSetOrder(1))
			If SAH->(dbSeek(xFilial("SAH")+TRB->UNIMED))
				cUM := SAH->AH_UMRES
			Else
				cUM := " "
			EndIf
		EndIf       

		If (AM_INS == "1")
			cAmIns := "AMO"
		ElseIf (AM_INS == "2")
			cAmIns := "INS"
		ElseIf (AM_INS == "3")
			cAmIns := "A/I"
		Else 
			cAmIns := " "
		EndIf	
		
		Aadd(aLabEns,{ENSAIO+" "+cDescEns,SubStr(METODO,1,13),TIPO,cTipoEns,cUM,NOMINA,;
			MINMAX,LIE,LSE,	Left(TEXTO,34),Subs(TEXTO,35,34),Subs(TEXTO,69),;
			PLAMO,NIVEL,cAmIns,	cSkTes})
		
		dbSelectArea("TRB")
		dbSkip()
		
	Enddo
	dbGoTo(nRecTRB)                             

	If Len(aLabEns) == 0
		TRB->(dbSkip())
		Loop
	EndIf

	If nPag > 0
		oSection0:SetPageBreak(.T.) 
		oSection0:Finish()
	Endif
	oSection0:Init()
	oSection0:PrintLine()
		
	oReport:PrintText(AllTrim(TitSX3("QE6_PRODUT")[1])+" - "+AllTrim(TitSX3("QE6_REVI")[1])+Replicate(".",38-(len(Alltrim(TitSx3("QE6_PRODUT")[1]))+len(Alltrim(TitSx3("QE6_REVI")[1]))))+":"+QE6->QE6_PRODUT + " - " + QE6->QE6_REVI,oReport:Row(),025) 
	oReport:SkipLine(1)	
	
	If __LANGUAGE == "PORTUGUESE"
		cDescPrd := "QE6_DESCPO"
	ElseIf __LANGUAGE == "SPANISH"
		cDescPrd := "QE6_DESCES"	
	ElseIf __LANGUAGE == "ENGLISH"
		cDescPrd := "QE6_DESCIN"
	Endif

	oReport:PrintText(AllTrim(TitSX3(cDescPrd)[1])+REPLICATE(".",41-Len(AllTrim(TitSX3(cDescPrd)[1])))+":"+QE6->&(cDescPrd),oReport:Row(),025) 
	oReport:SkipLine(1)	

	oReport:PrintText(AllTrim(TitSX3("QE6_APLIC")[1])+REPLICATE(".",41-Len(AllTrim(TitSX3("QE6_APLIC")[1])))+":"+QE6->QE6_APLIC,oReport:Row(),025) 
	oReport:SkipLine(1)	

	oReport:PrintText(AllTrim(TitSX3("QE6_CROQUI")[1])+REPLICATE(".",41-Len(AllTrim(TitSX3("QE6_CROQUI")[1])))+":"+QE6->QE6_CROQUI,oReport:Row(),025) 
	oReport:SkipLine(1)	

	oReport:PrintText(AllTrim(TitSX3("QE6_DTCAD")[1])+"/"+AllTrim(TitSX3("QE6_DTDES")[1])+"/"+AllTrim(TitSX3("QE6_RVDES")[1])+"...:"+Dtoc(QE6->QE6_DTCAD) +"  "+Dtoc(QE6->QE6_DTDES)+"  "+QE6->QE6_RVDES,oReport:Row(),025) 
	oReport:SkipLine(1)	

	oReport:PrintText(AllTrim(TitSX3("QE6_DTINI")[1])+REPLICATE(".",41-Len(AllTrim(TitSX3("QE6_DTINI")[1])))+":"+Dtoc(QE6->QE6_DTINI),oReport:Row(),025) 
	oReport:SkipLine(1)	

	If !Empty(QE6->QE6_DOCOBR)
		cCabec := AllTrim(TitSX3("QE6_DOCOBR")[1])+REPLICATE(".",41-Len(AllTrim(TitSX3("QE6_DOCOBR")[1])))+":"

		If(QE6->QE6_DOCOBR=="S")
			cCabec:= cCabec + OemToAnsi(STR0006) //"Sim"
		Else
			cCabec:= cCabec + OemToAnsi(STR0007)//"Nao"
		Endif
		
		oReport:PrintText(cCabec,oReport:Row(),025) 
		oReport:SkipLine(1)	
	EndIf

	//Descricao do Laboratorio 
	oReport:SkipLine(1)
	oReport:PrintText(OemToAnsi(STR0008) + TRB->LABOR + " - " + cDescLab,oReport:Row(),025) //"LABORATORIO ==> "
	oReport:SkipLine(2)	

	oSection1:Init()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime os Ensaios associados ao Laboratorio				 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 to Len(aLabEns)
	
		oSection1:CELL("cENSAIO"):SetValue(aLabEns[nX,1])//00
		oSection1:CELL("cMETODO"):SetValue(aLabEns[nX,2])//40
		oSection1:CELL("cTIPO"):SetValue(aLabEns[nX,3])  //53

		If aLabEns[nX,4] <> "TXT"
	
			oSection1:CELL("cUM"):SetValue(aLabEns[nX,5]) //70
            oSection1:CELL("cNominal"):SetValue(aLabEns[nX,6])//80
			oSection1:CELL("cNominal"):Show()
						
			If aLabEns[nX,7] == "1"
				oSection1:CELL("cLIE"):SetValue(AllTrim(aLabEns[nX,8]))
				oSection1:CELL("cLSE"):SetValue(AllTrim(aLabEns[nX,9]))
			ElseIf aLabEns[nX,7] == "2"	
				oSection1:CELL("cLIE"):SetValue(AllTrim(aLabEns[nX,8]))
				oSection1:CELL("cLSE"):SetValue(">>>")
			ElseIf aLabEns[nX,7] == "3"
				oSection1:CELL("cLIE"):SetValue("<<<")
				oSection1:CELL("cLSE"):SetValue(AllTrim(aLabEns[nX,9]))
			EndIf    			
		Else 
			oSection1:CELL("cUM"):SetValue(AllTrim(aLabEns[nX,10]+aLabEns[nX,11]+aLabEns[nX,12]))
			oSection1:CELL("cNominal"):Hide()
			oSection1:CELL("cLIE"):SetValue(AllTrim(aLabEns[nX,8]))
			oSection1:CELL("cLSE"):SetValue(AllTrim(aLabEns[nX,9]))
		
		EndIf			
	
		If !Empty(aLabEns[nX,14])
			oSection1:CELL("cNIVEL"):SetValue(Substr(TABELA("Q6",aLabEns[nX,14]),1,10))		
		Endif
	
		oSection1:CELL("cAI"):SetValue(aLabEns[nX,15])		
		oSection1:CELL("cST"):SetValue(aLabEns[nX,16])		
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime restante do aTexto 									 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  /*		If aLabEns[nX,4] == "TXT"                ALTERADO PORQUE TODO O TEXTO ESTA SENDO IMPRESSO COM A VARIAVEL TEXTO (LINHA 438)
			If !Empty (aLabEns[nX,11])
				oSection1:CELL("cAI"):SetValue(aLabEns[nX,11])		
			Endif
			If !Empty (aLabEns[nX,12])
				 oSection1:CELL("cAI"):SetValue(aLabEns[nX,12])
			Endif
		Endif	    */

		oSection1:PrintLine()	

	Next nX
	oSection1:Finish()

	//Ultimas Entradas   
	If Len(aEntrada) > 0 
	 
		oReport:SkipLine(1)
		oSection2:Init()        
		
		For nC:= 1 to Len(aEntrada)
			oSection2:CELL("cUltEnt"):SetValue("")
			oSection2:CELL("cDTENTR"):SetValue(aEntrada[nC,1])
			oSection2:CELL("cLOTE"):SetValue(aEntrada[nC,2])
			oSection2:CELL("cSkipLote"):SetValue(aEntrada[nC,3])
			oSection2:CELL("cLaudo"):SetValue(aEntrada[nC,4])
			oSection2:CELL("cDOCENT"):SetValue(aEntrada[nC,5]) 
			oSection2:PrintLine()
		Next nC 

		aEntrada:={}

	Endif
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona em registros de outros Arquivos p/dados Fornecedor  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SA5")
	dbSetOrder(2)
	dbSeek(xFilial("SA5")+cProd+cFor+cLojFor)
	dbSelectArea("QEG")
	dbSetOrder(1)
	If dbSeek(xFilial("QEG")+SA5->A5_SITU)
		cQEGNivel := QaxIdioma("QEG_NIVEL","QEG_NIVING","QEG_NIVESP")
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Dados do Fornecedor/Cliente           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !(mv_par06 == 2 .Or. mv_par06 == 3)	
		dbSelectArea("SA2")
		dbSetOrder(1)
		dbSeek(xFilial("SA2")+cFor+cLojFor)
	    oReport:SkipLine(1)
	    cForn := AllTrim(TitSX3("QEK_FORNEC")[1])+Replicate(".",23-Len(AllTrim(TitSX3("QEK_FORNEC")[1])))+":"+cFor+"/"+cLojFor+" - "+SA2->A2_NREDUZ+"   ("+cQEGNivel+")" 
		oReport:PrintText(cForn,oReport:Row(),025) 
		oReport:SkipLine(1)	
	Else
		dbSelectArea("SA1")
		dbSetOrder(1)
		dbSeek(xFilial("SA1")+cFor+cLojFor)
		oReport:SkipLine(1)
		cForn :=AllTrim(TitSX3("A7_CLIENTE")[1])+Replicate(".",23-Len(AllTrim(TitSX3("A7_CLIENTE")[1])))+":"+cFor+"/"+cLojFor+" - "+SA1->A1_NREDUZ+"   ("+cQEGNivel+")"		
		oReport:PrintText(cForn,oReport:Row(),025) 
		oReport:SkipLine(1)	
	EndIf
    
	oReport:PrintText(AllTrim(TitSX3("A5_CODPRF")[1])+Replicate(".",23-Len(AllTrim(TitSX3("A5_CODPRF")[1])))+":"+SA5->A5_CODPRF,oReport:Row(),025) 
	oReport:SkipLine(1)	

	oReport:PrintText(AllTrim(TitSX3("QEK_LOTE")[1])+Replicate(".",23-Len(AllTrim(TitSX3("QEK_LOTE")[1])))+":",oReport:Row(),025) 

	oReport:PrintText(AllTrim(TitSX3("QEK_NTFISC")[1])+Replicate(".",23-Len(AllTrim(TitSX3("QEK_NTFISC")[1])))+":",oReport:Row(),1000) 
	oReport:SkipLine(1)	

	oReport:PrintText(AllTrim(TitSX3("QEK_TAMLOT")[1])+Replicate(".",23-Len(AllTrim(TitSX3("QEK_TAMLOT")[1])))+":",oReport:Row(),025) 

	oReport:PrintText(AllTrim(TitSX3("QEK_DTNFIS")[1])+Replicate(".",23-Len(AllTrim(TitSX3("QEK_DTNFIS")[1])))+":",oReport:Row(),1000) 
	oReport:SkipLine(1)	

	oReport:PrintText(AllTrim(TitSX3("QEK_DTENTR")[1])+Replicate(".",23-Len(AllTrim(TitSX3("QEK_DTENTR")[1])))+":",oReport:Row(),025) 

	oReport:PrintText(AllTrim(TitSX3("QEK_PEDIDO")[1])+Replicate(".",23-Len(AllTrim(TitSX3("QEK_PEDIDO")[1])))+":",oReport:Row(),1000) 
	oReport:SkipLine(1)	

	oReport:PrintText(AllTrim(TitSX3("QEK_DOCENT")[1])+Replicate(".",23-Len(AllTrim(TitSX3("QEK_DOCENT")[1])))+":",oReport:Row(),025) 

	oReport:PrintText(AllTrim(TitSX3("QEK_CERFOR")[1])+Replicate(".",23-Len(AllTrim(TitSX3("QEK_CERFOR")[1])))+":",oReport:Row(),1000) 
	oReport:SkipLine(1)	

	oReport:PrintText(OemToAnsi(STR0023),oReport:Row(),025) 
	oReport:SkipLine(1)	
		
	oReport:PrintText(AllTrim(TitSX3("QER_RASTRE")[1])+Replicate(".",23-Len(AllTrim(TitSX3("QER_RASTRE")[1])))+":  __________________",oReport:Row(),025) 
 
	oReport:PrintText(AllTrim(TitSX3("QEL_DTENLA")[1])+Replicate(".",23-Len(AllTrim(TitSX3("QEL_DTENLA")[1])))+":  __________________",oReport:Row(),1000) 
	oReport:SkipLine(2)	

	oReport:PrintText("|---------------------------------------------------------------------------------------------------------------------------------|",oReport:Row(),025) 
	oReport:SkipLine(1) 
	oReport:PrintText("|                | "+Left(TitSX3("QET_INSTR")[1],9)+"  |"+OemToAnsi(STR0024)+"|"+OemToAnsi(STR0025)+"|",oReport:Row(),025)//"     Ensaiador     "###"                                     M E D I C O E S                           "
	oReport:SkipLine(1) 
	oReport:PrintText("|----------------+------------+-------------------+---------------+---------------+---------------+---------------+---------------|",oReport:Row(),025)
	oReport:SkipLine(1)	

	For nCont := 1 to Len(aEnsaios)

		//Imprime n linhas p/ as medicoes       
		For nColEns := 1 to mv_par07		
	
			If aEnsaios[nCont,2] <> "TXT"
				oReport:PrintText( "| " + aEnsaios[nCont,1] + "       |            |                   |               |               |               |               |               |",oReport:Row(),025) 
				oReport:SkipLine(1)	
				oReport:PrintText("|----------------+------------+-------------------+---------------+---------------+---------------+---------------+---------------|",oReport:Row(),025) 
				oReport:SkipLine(1)	
			Else
				oReport:PrintText("| " + aEnsaios[nCont,1] + "       |            |                   |                                                                               |",oReport:Row(),025) 
				oReport:SkipLine(1)	
				oReport:PrintText("|---------------------------------------------------------------------------------------------------------------------------------|",oReport:Row(),025) 
				oReport:SkipLine(1)	
			EndIf
	
		Next nColEns
		
	Next nCont

	oReport:SkipLine(1)	
	oReport:PrintText( OemToAnsi(STR0026)+"________________________",oReport:Row(),025)       //"Laudo : "
	oReport:SkipLine(1)	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Converte a chave passada como param. p/ chave do texto		 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cChave := QE6->QE6_CHAVE
	cEspeci:= "QIEA010 "
	dbSelectArea("QA2")
	QA2->(dbSetOrder(1))
	dbSeek(xFilial("QA2")+cEspeci+cChave)
	Do While !EOF() .and. QA2->QA2_FILIAL+QA2->QA2_ESPEC+QA2->QA2_CHAVE ==;
		xFilial("QA2")+cEspeci+cChave
		oReport:SkipLine(1)	
		oReport:PrintText(StrTran(QA2_TEXTO, "\13\10", ""),oReport:Row(),025) 
		dbSkip()
	Enddo
	
	dbSelectArea("TRB")
	dbSkip()

	oSection2:Finish()	
	nPag += 1
EndDo

dbSelectArea("TRB")
dbCloseArea()

Ferase(cArqTrb+GetDBExtension())
Ferase(cArqTrb+OrdBagExt())

Return (.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ QIER320  ³ Autor ³ Eduardo de Souza      ³ Data ³ 11/03/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ficha de Produto sem Entradas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QIER320                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function QIER320R3()

Local cTitulo   := OemToAnsi(STR0001) // "Plano de Inspecao"
Local cDesc1    := OemToAnsi(STR0002) // "Neste relat¢rio ser„o relacionados os ensaios a serem realizados em ca-"
Local cDesc2 	:= OemToAnsi(STR0003) // "da laborat¢rio, para a valida‡„o da Entrada."
Local cDesc3    := " "
Local cString   := "QEK" 
Local wnrel     := "QIER320"
Local Tamanho	:= "M"

Private cPerg   := "QER320"
Private nomeprog:= "QIER320"
Private aReturn := {STR0004,1,STR0005, 1, 2, 1, "",1 } //"Zebrado" ### "Administra‡„o"
Private nLastKey:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros						 ³
//³ mv_par01 = Fornecedor			?				 			 ³
//³ mv_par02 = Loja Fornecedor		?    		 				 ³
//³ mv_par03 = Produto				?			 				 ³
//³ mv_par04 = Do Laborat¢rio 	    ?				     		 ³
//³ mv_par05 = At‚ Laborat¢rio      ?					 		 ³
//³ mv_par06 = Considera Entrada    ? 1)-Normal		 	 		 ³
//³  							  	  2)-Beneficiamento 	 	 ³
//³  							  	  3)-Devolucoes     	 	 ³
//³ mv_par07 = Linhas para Medicoes ? 							 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

wnrel :=AllTrim(SetPrint(cString,wnrel,cPerg,ctitulo,cDesc1,cDesc2,cDesc3,.F.,,,Tamanho,,.F.))

If nLastKey <> 27
	SetDefault(aReturn,cString)
	If nLastKey <> 27
		RptStatus({|lEnd| QIER320Imp(@lEnd,cTitulo,wnRel,tamanho)},cTitulo)
	EndIf
EndIf

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³QIER320Imp³ Autor ³ Eduardo de Souza      ³ Data ³ 11/03/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Envia para funcao que faz a impressao do relatorio.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ QIER320Imp(ExpL1,ExpC1,ExpW1,ExpC2)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QIER320                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function QIER320Imp(lEnd,ctitulo,wnRel,tamanho)

Local cCabec1  := " "
Local cCabec2  := " "
Local cbtxt    := Space(10)
Local cBcont   := 0
Local cProd    := mv_par03
Local cRevi    := " "
Local cFor     := mv_par01
Local cLojFor  := mv_par02
Local cArqTrb  := " "
Local cLaborat := " "
Local cDescLab := " "
Local nCont    := 0
Local cSkipLote:= " "
Local cLaudo   := " "
Local aEntrada := {}
Local aEnsaios := {}
Local aLabEns  := {}
Local cChave   := " "
Local cEspeci  := " "
Local aCampos  := {}
Local cUM      := " " 
Local nX
Local nC
Local nColEns
Local cDescPrd := ""
Local cQEGNivel:= ""

If __LANGUAGE == "PORTUGUESE"
	cQEGNivel := Space(TamSx3("QEG_NIVEL")[1])
ElseIf __LANGUAGE == "SPANISH"
	cQEGNivel := Space(TamSx3("QEG_NIVESP")[1])
ElseIf __LANGUAGE == "ENGLISH"
	cQEGNivel := Space(TamSx3("QEG_NIVING")[1])
Endif

//Numero de linhas padrao para Impressao das colunas de medicoes
mv_par07 := If(mv_par07==0,1,mv_par07)

Li       := 80
m_pag    := 1

DbSelectArea("QE6")
DbSetOrder(1)
DbSeek(xFilial("QE6")+cProd)
IF !Found()
	Set Device to Screen
	Help(" ",1,"QE_NAOPRRV",,cProd+" / "+cRevi,2,1) // "Produto/Revisao nao cadastrados:
	Return .F.
EndIf
cRevi:= QE6->QE6_REVI
dbSelectArea("QE7")
dbSetOrder(1)
dbSeek(xFilial("QE7")+cProd+cRevi)
dbSelectArea("QE8")
dbSetOrder(1)
dbSeek(xFilial("QE8")+cProd+cRevi)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho. 									 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTam:=TamSX3("QEK_PRODUTO")
AADD(aCampos,{"PRODUTO","C",aTam[1],aTam[2]})
aTam:=TamSX3("QEK_REVI")
AADD(aCampos,{"REVI",   "C",aTam[1],aTam[2]})
aTam:=TamSX3("QE7_ENSAIO")
AADD(aCampos,{"ENSAIO", "C",aTam[1],aTam[2]})
aTam:=TamSX3("QE7_METODO")
AADD(aCampos,{"METODO", "C",aTam[1],aTam[2]})
aTam:=TamSX3("QE7_TIPO")
AADD(aCampos,{"TIPO",   "C",aTam[1],aTam[2]})
aTam:=TamSX3("QE7_UNIMED")
AADD(aCampos,{"UNIMED", "C",aTam[1],aTam[2]})
aTam:=TamSX3("QE7_NOMINA")
AADD(aCampos,{"NOMINA", "C",aTam[1],aTam[2]})
aTam:=TamSX3("QE7_LIE")
AADD(aCampos,{"LIE", "C",aTam[1],aTam[2]})
aTam:=TamSX3("QE7_LSE")
AADD(aCampos,{"LSE","C",aTam[1],aTam[2]})
aTam:=TamSX3("QF4_PLAMO")
AADD(aCampos,{"PLAMO",  "C",aTam[1],aTam[2]})
aTam:=TamSX3("QE7_NIVEL")
AADD(aCampos,{"NIVEL", "C",aTam[1],aTam[2]})
aTam:=TamSX3("QE7_AM_INS")
AADD(aCampos,{"AM_INS", "C",aTam[1],aTam[2]})
aTam:=TamSX3("QE7_LABOR")
AADD(aCampos,{"LABOR",  "C",aTam[1],aTam[2]})
aTam:=TamSX3("QE7_SEQLAB")
AADD(aCampos,{"SEQLAB", "C",aTam[1],aTam[2]})
aTam:=TamSX3("QE7_MINMAX")
AADD(aCampos,{"MINMAX", "C",aTam[1],aTam[2]})
aTam:=TamSX3("QE8_TEXTO")
AADD(aCampos,{"TEXTO",  "C",aTam[1],aTam[2]})
aTam:=TamSX3("QEK_VERIFI")
AADD(aCampos,{"Ok","C",aTam[1],aTam[2]})

cArqTrb := CriaTrab(aCampos)
dbUseArea( .T.,, cArqTrb, "TRB", .F., .F. )
dbSelectArea("QE7")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da Funcao para gerar arquivo de Trabalho			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
GeraTrab(cProd,cRevi)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Identifica o Grupo do Produto								   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
QEA->(dbSetOrder(2))
QEA->(dbSeek(xFilial("QEA")+cProd))
cGrupo := QEA->QEA_GRUPO
QEA->(dbSetOrder(1))

dbSelectArea("TRB")
If BOF() .and. EOF()
	HELP(" ",1,"RECNO")
	dbCloseArea()

	Ferase(cArqTrb+GetDBExtension())
	Ferase(cArqTrb+OrdBagExt())
	dbSelectArea("QEA")
	dbSetOrder( 1 )
	Return(.F.)
Else
	IndRegua("TRB",cArqTrb,"LABOR+SEQLAB",,,STR0016) //"Selecionando Registros..."
	dbSetIndex(cArqTrb+OrdBagExt())	
Endif
TRB->(dbGoTop())

SetRegua(RecCount())

While TRB->(!EOF())
	IncRegua()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Flag Verifica se j  foi impresso o laboratorio 				 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If TRB->OK == "S"
		dbSelectArea("TRB")
		dbSkip()
		Loop
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Consiste Laboratorio    									  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If	!Empty(mv_par04) .And. TRB->LABOR < mv_par04 .or.;
		!Empty(mv_par05) .And. TRB->LABOR > mv_par05
		dbSelectArea("TRB")
		dbSkip()
		Loop                   
	EndIf	

	If TRB->LABOR != cLaborat
		cLaborat := TRB->LABOR
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Descricao do Laboratorio									  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(TRB->LABOR)
		cDescLab := Tabela("Q2",TRB->LABOR)
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ ARMAZENA NO ARRAY AS ULTIMAS ENTRADAS 				 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("QEK")
	dbSetOrder(2) 
	If QEK->(DbSeek(xFilial("QEK")+cFor+cLojFor+cProd))
		nCont   := 0
		While QEK->QEK_FILIAL+QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUTO == ;
			  xFilial("QEK")+cFor+cLojFor+cProd .and. nCont < 4
			
			cSkipLote := If (QEK->QEK_VERIFI <> 2 , OemToAnsi(STR0007),OemToAnsi(STR0006)) //"NAO"###"SIM"
	
			dbSelectArea("QEL")
			QEL->(dbSetOrder(1))
			If QEL->(dbSeek(xFilial("QEL")+QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUTO+DTOS(QEK->QEK_DTENTR)+QEK->QEK_LOTE+Space(TamSX3("QEL_LABOR")[1])))
				QED->(dbSetOrder(1))
				QED->(dbSeek(xFilial("QED")+QEL->QEL_LAUDO))
				cLaudo := QED->QED_DESCPO
			Else
				cLaudo := Space(TamSX3("QED_DESCPO")[1])
			EndIf
			
			dbSelectArea("QEK")
			AADD(aEntrada,{QEK->QEK_DTENTR,QEK->QEK_LOTE,Upper(cSkipLote),cLaudo,QEK->QEK_DOCENT})
			nCont++
	
			QEK->(dbSkip())
		Enddo
	EndIf    

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Dados dos ensaios 						   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aEnsaios := {}
	aLabEns  := {}
	dbSelectArea("TRB")
	nRecTRB := Recno()
	While !EOF() .and. cLaborat == TRB->LABOR

		cSkTes := "N/A"   // indica que nao foi definido	

		RecLock("TRB",.F.)
		TRB->OK	 := "S"
		MsUnLock()
		dbSelectArea("QE1")
		dbSetOrder(1)
		IF dbSeek(xFilial("QE1")+TRB->ENSAIO)
			cDescEns := Substr(QE1_DESCPO,1,30)
			cTipoEns := QE1_CARTA
		Endif
		
		dbSelectArea("TRB")
		AADD(aEnsaios,{ENSAIO,cTipoEns})

		If cTipoEns <> "TXT"
			SAH->(dbSetOrder(1))
			If SAH->(dbSeek(xFilial("SAH")+TRB->UNIMED))
				cUM := SAH->AH_UMRES
			Else
				cUM := " "
			EndIf
		EndIf       

		If (AM_INS == "1")
			cAmIns := "AMO"
		ElseIf (AM_INS == "2")
			cAmIns := "INS"
		ElseIf (AM_INS == "3")
			cAmIns := "A/I"
		Else 
			cAmIns := " "
		EndIf	
		
		Aadd(aLabEns,{ENSAIO+" "+cDescEns,SubStr(METODO,1,13),TIPO,cTipoEns,cUM,NOMINA,;
			MINMAX,LIE,LSE,	Left(TEXTO,34),Subs(TEXTO,35,34),Subs(TEXTO,69),;
			PLAMO,NIVEL,cAmIns,	cSkTes})
		
		dbSelectArea("TRB")
		dbSkip()
		
	Enddo
	dbGoTo(nRecTRB)                             

	If Len(aLabEns) == 0
		TRB->(dbSkip())
		Loop
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se ‚ nova pagina 									 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Li > 55
		Cabec(cTitulo,cCabec1,cCabec2,nomeprog,Tamanho) 
	Endif

	IF ( lEnd )
		@Prow()+1,001 PSAY OemToAnsi(STR0007)	//"CANCELADO PELO OPERADOR"
		Return(.T.)
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ DADOS DO PRODUTO 										     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ Li, 001 PSAY AllTrim(TitSX3("QE6_PRODUT")[1])+" - "+AllTrim(TitSX3("QE6_REVI")[1])+Replicate(".",38-(len(Alltrim(TitSx3("QE6_PRODUT")[1]))+len(Alltrim(TitSx3("QE6_REVI")[1]))))+":"
	@ Li, 044 PSAY QE6->QE6_PRODUT + " - " + QE6->QE6_REVI
	Li++
	
	If __LANGUAGE == "PORTUGUESE"
		cDescPrd := "QE6_DESCPO"
	ElseIf __LANGUAGE == "SPANISH"
		cDescPrd := "QE6_DESCES"	
	ElseIf __LANGUAGE == "ENGLISH"
		cDescPrd := "QE6_DESCIN"
	Endif

	@ Li, 001 PSAY AllTrim(TitSX3(cDescPrd)[1])+REPLICATE(".",41-Len(AllTrim(TitSX3(cDescPrd)[1])))+":"
	@ Li, 044 PSAY QE6->&(cDescPrd)
	Li++
	
	@ Li, 001 PSAY AllTrim(TitSX3("QE6_APLIC")[1])+REPLICATE(".",41-Len(AllTrim(TitSX3("QE6_APLIC")[1])))+":"
	@ Li, 044 PSAY QE6->QE6_APLIC
	Li++
	
	@ Li, 001 PSAY AllTrim(TitSX3("QE6_CROQUI")[1])+REPLICATE(".",41-Len(AllTrim(TitSX3("QE6_CROQUI")[1])))+":"
	@ Li, 044 PSAY QE6->QE6_CROQUI
	Li++
	
	@ Li, 001 PSAY AllTrim(TitSX3("QE6_DTCAD")[1])+"/"+AllTrim(TitSX3("QE6_DTDES")[1])+"/"+AllTrim(TitSX3("QE6_RVDES")[1])+"...:"
	@ Li, 044 PSAY QE6->QE6_DTCAD
	@ Li, 057 PSAY QE6->QE6_DTDES
	@ Li, 070 PSAY QE6->QE6_RVDES
	Li++
		
	@ Li, 001 PSAY AllTrim(TitSX3("QE6_DTINI")[1])+REPLICATE(".",41-Len(AllTrim(TitSX3("QE6_DTINI")[1])))+":"
	@ Li, 044 PSAY QE6->QE6_DTINI
	
	If !Empty(QE6->QE6_DOCOBR)
		Li++
		@ Li, 001 PSAY AllTrim(TitSX3("QE6_DOCOBR")[1])+REPLICATE(".",41-Len(AllTrim(TitSX3("QE6_DOCOBR")[1])))+":"
		@ Li, 044 PSAY Iif(QE6->QE6_DOCOBR=="S",OemToAnsi(STR0006),OemToAnsi(STR0007)) // "Sim" ### "Nao"
		If QE6->QE6_DOCOBR == "S"
			@ Li, 074 PSAY "D"
		Endif
	EndIf
	Li+= 2
	
	//Descricao do Laboratorio 
	@ Li, 001 PSAY OemToAnsi(STR0008) + TRB->LABOR + " - " + cDescLab      //"LABORATORIO ==> "
	Li+= 2
	
	//=====================================================================================================================================
	//Ensaio 											Metodo		 Familia Instrum. Un.Med	 Nominal 	L.I.E.	L.S.E. Pl Caracterist.	 A/I ST
	//=====================================================================================================================================
	//XXXXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXXXXXX XXXXXXXXX XXXXXXXX XXXXXXXX XXXXXXXX X  XXXXXXXXXXXXXX XXX XXX
	// 			1			 2 		  3			4			 5 		  6			7			 8 		  9			10 		 11		  12			13
	//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
		
	@ Li, 000 PSAY __PrtFatLine()
	Li++
	@ Li, 000 PSAY TitSX3("QE7_ENSAIO")[1]
	@ Li, 040 PSAY TitSX3("QE7_METODO")[1]
	@ Li, 053 PSAY TitSX3("QE7_TIPO")[1]
	@ Li, 070 PSAY OemToAnsi(STR0009) //"Un. Med."
	@ Li, 080 PSAY OemToAnsi(STR0010) //"Nominal"
	@ Li, 091 PSAY OemToAnsi(STR0011) //"L.I.E."
	@ Li, 100 PSAY OemToAnsi(STR0012) //"L.S.E."
	@ Li, 107 PSAY OemToAnsi(STR0013) //"Pl "
	@ Li, 110 PSAY TitSX3("QE7_NIVEL")[1]
	@ Li, 125 PSAY OemToAnsi(STR0014) //"A/I"
	@ Li, 129 PSAY OemToAnsi(STR0015) //"ST"
	Li++
	@ Li, 000 PSAY __PrtFatLine()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime os Ensaios associados ao Laboratorio				 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 to Len(aLabEns)
	
		If Li > 55
			Cabec(cTitulo,cCabec1,cCabec2,nomeprog,Tamanho) 
		Endif

		Li++                               
		@ Li, 000 PSAY aLabEns[nX,1]
		@ Li, 040 PSAY aLabEns[nX,2]
		@ Li, 053 PSAY aLabEns[nX,3]
		If aLabEns[nX,4] <> "TXT"
			@ Li, 070 PSAY aLabEns[nX,5]
			@ Li, 080 PSAY aLabEns[nX,6]
			
			If aLabEns[nX,7] == "1"
				@ Li, 089 PSAY aLabEns[nX,8]
				@ Li, 098 PSAY aLabEns[nX,9]
			ElseIf aLabEns[nX,7] == "2"
				@ Li, 089 PSAY aLabEns[nX,8]
				@ Li, 103 PSAY ">>>"
			ElseIf aLabEns[nX,7] == "3"
				@ Li, 094 PSAY "<<<"
				@ Li, 098 PSAY aLabEns[nX,9]
			EndIf                           
		Else 
			@ Li, 70 PSAY aLabEns[nX,10]
		EndIf			

		@ Li, 107 PSAY aLabEns[nX,13]

		If !Empty(aLabEns[nX,14])
			@ Li, 110 PSAY Substr(TABELA("Q6",aLabEns[nX,14]),1,10)
		Endif
		@ Li, 125 PSAY aLabEns[nX,15]
		@ Li, 129 PSAY aLabEns[nX,16]

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime restante do aTexto 									 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If aLabEns[nX,4] == "TXT"
			If !Empty (aLabEns[nX,11])
				Li++
				@ Li, 70 PSAY aLabEns[nX,11]
			Endif
			If !Empty (aLabEns[nX,12])
				Li++
				@ Li, 70 PSAY aLabEns[nX,12]
			Endif
		Endif
		Li++
		@ Li, 000 PSAY __PrtThinLine()
	Next nX

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ CABE€ALHO DAS ULTIMAS ENTRADAS						 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	// Ultimas Entradas:  Data Entrada	Lote				  Skip-Lote   Laudo									 Doc-Entrada
	// 			1			 2 		  3			4			 5 			6			7			 8 		  9			100
	//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
	li+=2

	If Len(aEntrada) > 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime o Cabe‡alho das ultimas Entradas				 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		@ Li, 01 PSAY OemToAnsi(STR0017) //"Ultimas Entradas:"
		@ Li, 20 PSAY OemToAnsi(STR0018) //"Data Entrada"
		@ Li, 34 PSAY OemToAnsi(STR0019) //"Lote"
		@ Li, 51 PSAY OemToAnsi(STR0020) //"Skip-Lote"
		@ Li, 63 PSAY OemToAnsi(STR0021) //"Laudo"
		@ Li, 95 PSAY OemToAnsi(STR0022) //"Doc.Entrada"
		Li++
		
		For nC:= 1 to Len(aEntrada)
		
			If Li > 55
				Cabec(cTitulo,cCabec1,cCabec2,nomeprog,Tamanho) 
			Endif
	
			@ Li,20 PSAY aEntrada[nC,1]
			@ Li,34 PSAY aEntrada[nC,2]
			@ Li,51 PSAY aEntrada[nC,3]
			@ Li,63 PSAY aEntrada[nC,4]
			@ Li,95 PSAY aEntrada[nC,5]
			Li++
		Next nC
		aEntrada:={}
		Li++
    EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona em registros de outros Arquivos p/dados Fornecedor  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SA5")
	dbSetOrder(2)
	dbSeek(xFilial("SA5")+cProd+cFor+cLojFor)
	dbSelectArea("QEG")
	dbSetOrder(1)
	If dbSeek(xFilial("QEG")+SA5->A5_SITU)
		cQEGNivel := QaxIdioma("QEG_NIVEL","QEG_NIVING","QEG_NIVESP")
	Endif
	
	If Li > 55  
		Cabec(cTitulo,cCabec1,cCabec2,nomeprog,Tamanho) 
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Dados do Fornecedor/Cliente           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !(mv_par06 == 2 .Or. mv_par06 == 3)	
		dbSelectArea("SA2")
		dbSetOrder(1)
		dbSeek(xFilial("SA2")+cFor+cLojFor)
		@ Li, 001 PSAY AllTrim(TitSX3("QEK_FORNEC")[1])+Replicate(".",23-Len(AllTrim(TitSX3("QEK_FORNEC")[1])))+":"
		@ Li, 027 PSAY cFor+"/"+cLojFor+" - "+SA2->A2_NREDUZ+"   ("+cQEGNivel+")" 
	Else
		dbSelectArea("SA1")
		dbSetOrder(1)
		dbSeek(xFilial("SA1")+cFor+cLojFor)
		@ Li, 001 PSAY AllTrim(TitSX3("A7_CLIENTE")[1])+Replicate(".",23-Len(AllTrim(TitSX3("A7_CLIENTE")[1])))+":"
		@ Li, 027 PSAY cFor+"/"+cLojFor+" - "+SA1->A1_NREDUZ+"   ("+cQEGNivel+")"
	EndIf
	
	Li++
	@ Li, 001 PSAY AllTrim(TitSX3("A5_CODPRF")[1])+Replicate(".",23-Len(AllTrim(TitSX3("A5_CODPRF")[1])))+":"
	@ Li, 027 PSAY SA5->A5_CODPRF
	Li++
	@ Li, 001 PSAY AllTrim(TitSX3("QEK_LOTE")[1])+Replicate(".",23-Len(AllTrim(TitSX3("QEK_LOTE")[1])))+":"
	@ Li, 062 PSAY AllTrim(TitSX3("QEK_NTFISC")[1])+Replicate(".",19-Len(AllTrim(TitSX3("QEK_NTFISC")[1])))+":"
	Li++
	@ Li, 001 PSAY AllTrim(TitSX3("QEK_TAMLOT")[1])+Replicate(".",23-Len(AllTrim(TitSX3("QEK_TAMLOT")[1])))+":"
	@ Li, 062 PSAY AllTrim(TitSX3("QEK_DTNFIS")[1])+Replicate(".",19-Len(AllTrim(TitSX3("QEK_DTNFIS")[1])))+":"
	Li++
	@ Li, 001 PSAY AllTrim(TitSX3("QEK_DTENTR")[1])+Replicate(".",23-Len(AllTrim(TitSX3("QEK_DTENTR")[1])))+":"
	@ Li, 062 PSAY AllTrim(TitSX3("QEK_PEDIDO")[1])+Replicate(".",19-Len(AllTrim(TitSX3("QEK_PEDIDO")[1])))+":"
	Li++
	@ Li, 001 PSAY AllTrim(TitSX3("QEK_DOCENT")[1])+Replicate(".",23-Len(AllTrim(TitSX3("QEK_DOCENT")[1])))+":"
	@ Li, 062 PSAY AllTrim(TitSX3("QEK_CERFOR")[1])+Replicate(".",19-Len(AllTrim(TitSX3("QEK_CERFOR")[1])))+":"
	Li++
	@ Li, 001 PSAY OemToAnsi(STR0023) //"Lote Amostragem........: "

	Li++
	@ Li, 01 PSAY AllTrim(TitSX3("QER_RASTRE")[1])+Replicate(".",23-Len(AllTrim(TitSX3("QER_RASTRE")[1])))+":"
	@ Li, 27 PSAY "__________________"
	@ Li, 62 PSAY AllTrim(TitSX3("QEL_DTENLA")[1])+Replicate(".",19-Len(AllTrim(TitSX3("QEL_DTENLA")[1])))+":"
	@ Li, 85 PSAY "__________________"

	If Li > 55    
		Cabec(cTitulo,cCabec1,cCabec2,nomeprog,Tamanho) 
	Endif
	
	Li+= 2
	@ Li, 01 PSAY "|---------------------------------------------------------------------------------------------------------------------------------|"
	Li++
	@ Li, 01 PSAY "|                | "+Left(TitSX3("QET_INSTR")[1],9)+"  |"+OemToAnsi(STR0024)+"|"+OemToAnsi(STR0025)+"|"                                                         //"     Ensaiador     "###"                                     M E D I C O E S                           "
	Li++
	@ Li, 01 PSAY "|----------------+------------+-------------------+---------------+---------------+---------------+---------------+---------------|"
	Li++
	
	For nCont := 1 to Len(aEnsaios)

		//Imprime n linhas p/ as medicoes       
		For nColEns := 1 to mv_par07
		
			If Li > 55 .And. Len(aEnsaios) >= nCont
				Cabec(cTitulo,cCabec1,cCabec2,nomeprog,Tamanho) 
		
				@ Li, 01 PSAY "|---------------------------------------------------------------------------------------------------------------------------------|"
				Li++
				@ Li, 01 PSAY "|                | "+Left(TitSX3("QET_INSTR")[1],9)+"  |"+OemToAnsi(STR0024)+"|"+OemToAnsi(STR0025)+"|"                                                         //"     Ensaiador     "###"                                     M E D I C O E S                           "
				Li++
				@ Li, 01 PSAY "|----------------+------------+-------------------+---------------+---------------+---------------+---------------+---------------|"
				Li++
		
			Endif
		
			If aEnsaios[nCont,2] <> "TXT"
				@ Li, 01 PSAY "| " + aEnsaios[nCont,1] + "       |            |                   |               |               |               |               |               |"
				Li++
				@ Li, 01 PSAY "|----------------+------------+-------------------+---------------+---------------+---------------+---------------+---------------|"
				Li++
			Else
				@ Li, 01 PSAY "| " + aEnsaios[nCont,1] + "       |            |                   |                                                                               |"
				Li++
				@ Li, 01 PSAY "|---------------------------------------------------------------------------------------------------------------------------------|"
				Li++
			EndIf
	
		Next nColEns
		
	Next nCont
	
	Li++
	@ Li, 01 PSAY OemToAnsi(STR0026)+"________________________"      //"Laudo : "
	Li++    

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Converte a chave passada como param. p/ chave do texto		 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cChave := QE6->QE6_CHAVE
	cEspeci:= "QIEA010 "
	dbSelectArea("QA2")
	QA2->(dbSetOrder(1))
	dbSeek(xFilial("QA2")+cEspeci+cChave)
	Do While !EOF() .and. QA2->QA2_FILIAL+QA2->QA2_ESPEC+QA2->QA2_CHAVE ==;
		xFilial("QA2")+cEspeci+cChave
		Li++
		If Li > 55
			Cabec(cTitulo,cCabec1,cCabec2,nomeprog,Tamanho) 
		Endif
		@ Li, 01 PSAY StrTran(QA2_TEXTO, "\13\10", "")
		dbSkip()
	Enddo
	
	dbSelectArea("TRB")
	dbSkip()
	Li:=80
EndDo

dbSelectArea("TRB")
dbCloseArea()

Ferase(cArqTrb+GetDBExtension())
Ferase(cArqTrb+OrdBagExt())

If Li <> 80
	roda(cbcont,cbtxt,Tamanho)
EndIf

Set Device To Screen

If aReturn[5] = 1
	Set Printer TO 
	dbCommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return (.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³GeraTrab	³ Autor ³ Eduardo de Souza      ³ Data ³ 12/03/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gera arquivo de Trabalho 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ GeraTrab()												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static FuncTion GeraTrab(cProd,cRevi,lR4,oReport)

Local cCondR4 			:= ""
Local aAreaQE7			:= QE7->(GetArea())
Local aAreaQE8			:= QE8->(GetArea())
Default lR4  			:= .F.
Default oReport			:= Nil

If lR4
	If !Empty(AllTrim(oReport:Section(1):GetAdvplExp("QE7")))
		cCondR4 += oReport:Section(1):GetAdvplExp("QE7") 
	EndIf
EndIf

dbSelectArea("QE7")
QE7->(dbSetOrder(1))
QE7->(dbGoTop())

If lR4
	If !Empty(cCondR4)
		While QE7->(!Eof()) 
			If xFilial("QE7") == QE7->QE7_FILIAL .And. Alltrim(QE7->QE7_PRODUTO)+Alltrim(QE7->QE7_REVI) == Alltrim(cProd)+Alltrim(cRevi) .AND. QE7->(&(cCondR4))
				RecLock("TRB",.T.)
				TRB->PRODUTO	:= cProd
				TRB->REVI		:= cRevi
				TRB->ENSAIO 	:= QE7->QE7_ENSAIO
				TRB->METODO 	:= QE7->QE7_METODO
				TRB->TIPO		:= QE7->QE7_TIPO
				TRB->UNIMED 	:= QE7->QE7_UNIMED
				TRB->NOMINA 	:= QE7->QE7_NOMINA
				TRB->LIE 		:= QE7->QE7_LIE
				TRB->LSE 		:= QE7->QE7_LSE
				TRB->PLAMO		:= QE7->QE7_PLAMO
				TRB->NIVEL  	:= QE7->QE7_NIVEL
				TRB->AM_INS 	:= QE7->QE7_AM_INS
				TRB->LABOR		:= QE7->QE7_LABOR
				TRB->SEQLAB 	:= QE7->QE7_SEQLAB
				TRB->MINMAX 	:= QE7->QE7_MINMAX
				MsUnlock()
			Endif
			QE7->(DbSkip())
		Enddo
	Else
		While QE7->(!Eof()) 
			If xFilial("QE7") == QE7->QE7_FILIAL .And. Alltrim(QE7->QE7_PRODUTO)+Alltrim(QE7->QE7_REVI) == Alltrim(cProd)+Alltrim(cRevi) 
				RecLock("TRB",.T.)
				TRB->PRODUTO	:= cProd
				TRB->REVI		:= cRevi
				TRB->ENSAIO 	:= QE7->QE7_ENSAIO
				TRB->METODO 	:= QE7->QE7_METODO
				TRB->TIPO		:= QE7->QE7_TIPO
				TRB->UNIMED 	:= QE7->QE7_UNIMED
				TRB->NOMINA 	:= QE7->QE7_NOMINA
				TRB->LIE 		:= QE7->QE7_LIE
				TRB->LSE 		:= QE7->QE7_LSE
				TRB->PLAMO		:= QE7->QE7_PLAMO
				TRB->NIVEL  	:= QE7->QE7_NIVEL
				TRB->AM_INS 	:= QE7->QE7_AM_INS
				TRB->LABOR		:= QE7->QE7_LABOR
				TRB->SEQLAB 	:= QE7->QE7_SEQLAB
				TRB->MINMAX 	:= QE7->QE7_MINMAX
				MsUnlock()
			Endif
			QE7->(DbSkip())
		Enddo
	Endif
Else
	While QE7->(!Eof()) 
		If xFilial("QE7") == QE7->QE7_FILIAL .And. Alltrim(QE7->QE7_PRODUTO)+Alltrim(QE7->QE7_REVI) == Alltrim(cProd)+Alltrim(cRevi) 
			RecLock("TRB",.T.)
			TRB->PRODUTO	:= cProd
			TRB->REVI		:= cRevi
			TRB->ENSAIO 	:= QE7->QE7_ENSAIO
			TRB->METODO 	:= QE7->QE7_METODO
			TRB->TIPO		:= QE7->QE7_TIPO
			TRB->UNIMED 	:= QE7->QE7_UNIMED
			TRB->NOMINA 	:= QE7->QE7_NOMINA
			TRB->LIE 		:= QE7->QE7_LIE
			TRB->LSE 		:= QE7->QE7_LSE
			TRB->PLAMO		:= QE7->QE7_PLAMO
			TRB->NIVEL  	:= QE7->QE7_NIVEL
			TRB->AM_INS 	:= QE7->QE7_AM_INS
			TRB->LABOR		:= QE7->QE7_LABOR
			TRB->SEQLAB 	:= QE7->QE7_SEQLAB
			TRB->MINMAX 	:= QE7->QE7_MINMAX
			MsUnlock()
		Endif		
		QE7->(DbSkip())
	Enddo
Endif
		
If lR4
	cCondR4 := ""
	If !Empty(AllTrim(oReport:Section(1):GetAdvplExp("QE8")))
		cCondR4 += oReport:Section(1):GetAdvplExp("QE8") 
	EndIf
EndIf

dbSelectArea("QE8")
QE8->(dbSetOrder(1))
QE8->(dbGoTop())

If lR4
	If !Empty(cCondR4)
		While QE8->(!Eof()) 
			If xFilial("QE8") == QE8->QE8_FILIAL .And. Alltrim(QE8->QE8_PRODUTO)+Alltrim(QE8->QE8_REVI) == Alltrim(cProd)+Alltrim(cRevi) .AND. QE8->(&(cCondR4))
				RecLock("TRB",.T.)
				TRB->PRODUTO := cProd
				TRB->REVI    := cRevi
				TRB->ENSAIO  := QE8->QE8_ENSAIO
				TRB->METODO  := QE8->QE8_METODO
				TRB->TIPO    := QE8->QE8_TIPO
				TRB->TEXTO   := QE8->QE8_TEXTO
				TRB->PLAMO   := QE8->QE8_PLAMO
				TRB->NIVEL   := QE8->QE8_NIVEL
				TRB->AM_INS  := QE8->QE8_AM_INS
				TRB->LABOR   := QE8->QE8_LABOR
				TRB->SEQLAB  := QE8->QE8_SEQLAB
				MsUnlock()
			Endif
			QE8->(DbSkip())
		Enddo
	Else
		While QE8->(!Eof()) 
			If xFilial("QE8") == QE8->QE8_FILIAL .And. Alltrim(QE8->QE8_PRODUTO)+Alltrim(QE8->QE8_REVI) == Alltrim(cProd)+Alltrim(cRevi) 
				RecLock("TRB",.T.)
				TRB->PRODUTO := cProd
				TRB->REVI    := cRevi
				TRB->ENSAIO  := QE8->QE8_ENSAIO
				TRB->METODO  := QE8->QE8_METODO
				TRB->TIPO    := QE8->QE8_TIPO
				TRB->TEXTO   := QE8->QE8_TEXTO
				TRB->PLAMO   := QE8->QE8_PLAMO
				TRB->NIVEL   := QE8->QE8_NIVEL
				TRB->AM_INS  := QE8->QE8_AM_INS
				TRB->LABOR   := QE8->QE8_LABOR
				TRB->SEQLAB  := QE8->QE8_SEQLAB
				MsUnlock()
			Endif
			QE8->(DbSkip())
		Enddo
	Endif
Else
	While QE8->(!Eof()) 
		If xFilial("QE8") == QE8->QE8_FILIAL .And. Alltrim(QE8->QE8_PRODUTO)+Alltrim(QE8->QE8_REVI) == Alltrim(cProd)+Alltrim(cRevi)
			RecLock("TRB",.T.)
			TRB->PRODUTO := cProd
			TRB->REVI    := cRevi
			TRB->ENSAIO  := QE8->QE8_ENSAIO
			TRB->METODO  := QE8->QE8_METODO
			TRB->TIPO    := QE8->QE8_TIPO
			TRB->TEXTO   := QE8->QE8_TEXTO
			TRB->PLAMO   := QE8->QE8_PLAMO
			TRB->NIVEL   := QE8->QE8_NIVEL
			TRB->AM_INS  := QE8->QE8_AM_INS
			TRB->LABOR   := QE8->QE8_LABOR
			TRB->SEQLAB  := QE8->QE8_SEQLAB
			MsUnlock()
		Endif
		QE8->(DbSkip())
	Enddo
Endif
		
RestArea(aAreaQE7)
RestArea(aAreaQE8)
		
Return .T.
