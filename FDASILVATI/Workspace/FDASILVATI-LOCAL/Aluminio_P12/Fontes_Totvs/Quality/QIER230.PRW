#INCLUDE "QIER230.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "REPORT.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³QIER230   ³ Autor ³ Cleber Souza          ³ Data ³ 11/08/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Relatorio de produtos - conferencia                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaQie                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ BOPS ³  Motivo da Alteracao 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			   ³        ³	   ³								          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QIER230() 

Private cTexto   := MemoRead("QER230.TXT")
Private cPerg 	 := "QER230"

If QER230Text(@cTexto)
	If FindFunction("TRepInUse") .And. TRepInUse()
		oReport := ReportDef()
	 	oReport:PrintDialog()
	Else
		QIER230R3()
	EndIf   
EndIF

Return      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ReportDef  ºAutor  ³Cleber Souza        º Data ³  11/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Definicoes do relatorio de Formulas R4.		              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ QIER230                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef(cTexto)

Local cPrograma  := "QIER230"
Local cDesc1  	 := OemToAnsi(STR0001)	//"Neste relatorio serao relacionados os ensaios, as características do produto"
Local cDesc2     := OemToAnsi(STR0002)	//"Alem do texto livre digitado na tela anterior."
Local cTitulo	 := GetMv("MV_QEFICHP")+STR0003	// " - Conferencia"

DEFINE REPORT oReport NAME cPrograma TITLE cTitulo PARAMETER cPerg ACTION {|oReport| PrintReport(oReport)} DESCRIPTION (cDesc1+cDesc2)LANDSCAPE

DEFINE SECTION oSection1 OF oReport TITLE TitSx3("QE6_PRODUT")[1] LINE STYLE TABLES "QE6" PAGE BREAK  
DEFINE CELL NAME "QE6_PRODUT"  OF oSection1 TITLE  AllTrim(TitSx3("QE6_PRODUT")[1])+AllTrim(TitSx3("QE6_REVI")[1]) SIZE TamSx3("QE6_PRODUT")[1]+TamSx3("QE6_REVI")[1]+4 CELL BREAK
DEFINE CELL NAME "QE6_DESCPO"  OF oSection1 CELL BREAK
DEFINE CELL NAME "QE6_APLIC"   OF oSection1 CELL BREAK
DEFINE CELL NAME "QE6_CROQUI"  OF oSection1 CELL BREAK
DEFINE CELL NAME "cDatas"      OF oSection1 SIZE TamSx3("QE6_DTCAD")[1]+TamSx3("QE6_DTDES")[1]+TamSx3("QE6_RVDES")[1]+5   TITLE  AllTrim(TitSx3("QE6_DTCAD")[1])+"/"+AllTrim(TitSx3("QE6_DTDES")[1])+"/"+AllTrim(TitSx3("QE6_RVDES")[1]) CELL BREAK 
DEFINE CELL NAME "QE6_DTINI"   OF oSection1 CELL BREAK
DEFINE CELL NAME "QE6_DOCOBR"  OF oSection1 CELL BREAK

DEFINE SECTION oSection2 OF oReport TITLE STR0026 LINE STYLE //"LABORATORIO"  
DEFINE CELL NAME "LABORATORIO"  OF oSection2 SIZE 200  TITLE  STR0026	LINE BREAK	 //"LABORATORIO"

DEFINE SECTION oSection3 OF oReport TITLE TitSx3("QE7_ENSAIO")[1] TABLES "QE7","QE8"
DEFINE CELL NAME "QE7_ENSAIO"   OF oSection3 SIZE TamSx3("QE1_ENSAIO")[1]+TamSx3("QE1_DESCPO")[1]	 
DEFINE CELL NAME "QE7_METODO"   OF oSection3 	 
DEFINE CELL NAME "QE7_TIPO"     OF oSection3 	 
DEFINE CELL NAME "QE7_UNIMED"   OF oSection3 	 
DEFINE CELL NAME "QE8_DESENS"   OF oSection3 	 
DEFINE CELL NAME "QE7_NOMINA"   OF oSection3 	 
DEFINE CELL NAME "QE7_LIE"      OF oSection3 	 
DEFINE CELL NAME "QE7_LSE"      OF oSection3 	 
DEFINE CELL NAME "QE7_NIVEL"    OF oSection3 	 
DEFINE CELL NAME "AI"		    OF oSection3 TITLE STR0015 	SIZE 4 

DEFINE SECTION oSection4 OF oReport LINE STYLE TITLE STR0027
DEFINE CELL NAME "METODO"	    OF oSection4 TITLE STR0027 SIZE 187 LINE BREAK  //"Metodo"

DEFINE SECTION oSection5 OF oReport TITLE STR0028
DEFINE CELL NAME "TXTESP"	    OF oSection5 TITLE STR0028 SIZE 187 LINE BREAK  //"Texto da Especificação"

DEFINE SECTION oSection6 OF oReport TITLE STR0029  
DEFINE CELL NAME "TXTUSU"	    OF oSection6 TITLE STR0029 SIZE 187// LINE BREAK  //"Texto do Usuario"
oSection6:Cell("TXTUSU"):SeTLineBREAK(.T.)

Return(oReport) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PrintReportºAutor  ³Cleber Souza		 º Data ³  11/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Impressao relatorio R4.                                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ QIER230                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PrintReport(oReport)

Local cUltRevi 		:= ""
Local aTam			:= {}
Local aCampos		:= {}
Local cArqTrb		:=	""
Local lImprimiu		:= .F.
Local cLaborat		:= " "
Local cDescLab		:= " "
Local cDescEns		:= Space(30)
Local cTipoEns		:= " "
Local cAmIns		:= " " 
Local cTexto        := " "
Local lRet          := .T.
Local oSection1     := oReport:Section(1)
Local oSection2     := oReport:Section(2)
Local oSection3     := oReport:Section(3)
Local oSection4     := oReport:Section(4)
Local oSection5     := oReport:Section(5)
Local oSection6     := oReport:Section(6)
Local cCpo			:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho para ordenar os ensaios ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTam:=TamSX3("QEK_PRODUTO")
AADD(aCampos,{"PRODUTO",	"C",aTam[1],aTam[2]	})

aTam:=TamSX3("QEK_REVI")
AADD(aCampos,{"REVI",	"C",aTam[1],aTam[2]	})

aTam:=TamSX3("QE7_ENSAIO")
AADD(aCampos,{"ENSAIO",	"C",aTam[1],aTam[2]	})

aTam:=TamSX3("QE7_METODO")
AADD(aCampos,{"METODO",	"C",aTam[1],aTam[2]	})

aTam:=TamSX3("QE7_TIPO")
AADD(aCampos,{"TIPO",	"C",aTam[1],aTam[2]	})

aTam:=TamSX3("QE7_UNIMED")
AADD(aCampos,{"UNIMED",	"C",aTam[1],aTam[2]	})

aTam:=TamSX3("QE7_NOMINA")
AADD(aCampos,{"NOMINA",	"C",aTam[1],aTam[2]	})

aTam:=TamSX3("QE7_LIE")
AADD(aCampos,{"LIE",	"C",aTam[1],aTam[2]	})

aTam:=TamSX3("QE7_LSE")
AADD(aCampos,{"LSE","C",aTam[1],aTam[2]	})

aTam:=TamSX3("QE7_NIVEL")
AADD(aCampos,{"NIVEL",	"C",aTam[1],aTam[2]	})

aTam:=TamSX3("QE7_AM_INS")
AADD(aCampos,{"AM_INS",	"C",aTam[1],aTam[2]	})

aTam:=TamSX3("QE7_LABOR")
AADD(aCampos,{"LABOR",	"C",aTam[1],aTam[2]	})

aTam:=TamSX3("QE7_SEQLAB")
AADD(aCampos,{"SEQLAB",	"C",aTam[1],aTam[2]	})

aTam:=TamSX3("QE7_MINMAX")
AADD(aCampos,{"MINMAX",	"C",aTam[1],aTam[2]	})

aTam:=TamSX3("QE8_TEXTO")
AADD(aCampos,{"TEXTO",	"C",aTam[1],aTam[2]	})

aTam:=TamSX3("QEK_VERIFI")
AADD(aCampos,{"Ok","C",aTam[1],aTam[2]})

Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo de trabalho ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqTrb := CriaTrab(aCampos)
dbUseArea( .T.,, cArqTrb, "TRB", .F. , .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona os Produtos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QE6")
dbSetOrder(1)
If !Empty(mv_par01)	
	dbSeek(xFilial("QE6")+mv_par01)
Else
	dbGotop()	// Todos ate o mv_par02
Endif

While !Eof() .And. QE6->QE6_PRODUT >= mv_par01 .And. QE6->QE6_PRODUT <=	mv_par02
	If !Empty(AllTrim(oReport:Section(1):GetAdvplExp("QE6")))
		If !QE6->(&(oReport:Section(1):GetAdvplExp("QE6")))
			QE6->(dbSkip())
			Loop
		Endif
	EndIf
	
	If oReport:Cancel()
		Exit
	EndIf
	oReport:IncMeter()	
	
	cUltRevi := QA_UltRevEsp(QE6->QE6_PRODUT,dDataBase,.F.,,"QIE")
	
	// Cria temporario com os ensaios do Produto
	GeraTrab(QE6->QE6_PRODUT,cUltRevi,cArqTrb)
	
	dbSelectArea("TRB")
	TRB->(dbGoTop())
	oReport:SetMeter(RecCount())
	
	If !Eof()
		If !Empty(AllTrim(oReport:Section(1):GetAdvplExp("TRB")))
			If !TRB->(&(oReport:Section(1):GetAdvplExp("TRB")))
				TRB->(dbSkip())
				Loop
			Endif
		EndIf
		lImprimiu := .T.       
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ DADOS DO PRODUTO ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oSection1:Init()    
		oSection1:Cell("QE6_PRODUT"):SetValue(Alltrim(QE6->QE6_PRODUT) + " - " + QE6->QE6_REVI)

		If __LANGUAGE == "PORTUGUESE"
			cCpo := "QE6_DESCPO"
		ElseIf __LANGUAGE == "ENGLISH"
			cCpo := "QE6_DESCIN"
		ElseIf __LANGUAGE == "SPANISH"
			cCpo := "QE6_DESCES"
		Endif
		oSection1:Cell("QE6_DESCPO"):SetValue(QE6->&(cCpo))
		oSection1:Cell("QE6_DESCPO"):cTitle := TitSX3(cCpo)[1]

		oSection1:Cell("QE6_APLIC"):SetValue(QE6->QE6_APLIC)
		oSection1:Cell("QE6_CROQUI"):SetValue(QE6->QE6_CROQUI)
		oSection1:Cell("cDatas"):SetValue(DTOC(QE6->QE6_DTCAD)+"  "+DTOC(QE6->QE6_DTDES)+"  "+QE6->QE6_RVDES)
		oSection1:Cell("QE6_DTINI"):SetValue(DTOC(QE6->QE6_DTINI))
		If !Empty(QE6->QE6_DOCOBR)
			oSection1:Cell("QE6_DOCOBR"):SetValue(Iif(QE6->QE6_DOCOBR=="S",OemToAnsi(STR0008),;	// "Sim"
			OemToAnsi(STR0009)))	// "Nao"
    	Else
    		oSection1:HIDE()	
    	EndIf
		oSection1:PrintLine()
        oSection1:Finish()
		lRet := .T.
	Else
		lRet := .F.
	EndIf
	
	While TRB->(!EOF())
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Dados Do Ensaio Pertencentes Ao Laboratorio	³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cLaborat <> TRB->LABOR
			cLaborat := TRB->LABOR
			cDescLab := Tabela("Q2",TRB->LABOR)

			oReport:SkipLine()
			oSection2:Init()    
			oSection2:Cell("LABORATORIO"):SetValue(TRB->LABOR + " - " + cDescLab)
			oSection2:PrintLine()
        	oSection2:Finish()
		
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Dados dos ensaios ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("QE1")
		dbSetOrder(1)
		If	dbSeek(xFilial("QE1")+TRB->ENSAIO)
			cDescEns := Substr(QE1_DESCPO,1,30)
			cTipoEns := QE1_CARTA
		Endif
		
		dbSelectArea("TRB")
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Ensaios 			 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oSection3:Init()    
		oSection3:Cell("QE7_ENSAIO"):SetValue(Alltrim(TRB->ENSAIO) + " " + cDescEns)
		oSection3:Cell("QE7_METODO"):SetValue(TRB->METODO)
		oSection3:Cell("QE7_TIPO"):SetValue(TRB->TIPO)
		
		If cTipoEns <> "TXT"
			
			oSection3:Cell("QE8_DESENS"):DISABLE()
			oSection3:Cell("QE7_UNIMED"):ENABLE()
			oSection3:Cell("QE7_NOMINA"):ENABLE()
			oSection3:Cell("QE7_LIE"):ENABLE()
			oSection3:Cell("QE7_LSE"):ENABLE()
		
			SAH->(dbSetOrder(1))
			SAH->(dbSeek(xFilial("SAH")+TRB->UNIMED))
			oSection3:Cell("QE7_UNIMED"):SetValue(SAH->AH_UMRES)
			oSection3:Cell("QE7_NOMINA"):SetValue(TRB->NOMINA)

			If TRB->MINMAX == "1"
				oSection3:Cell("QE7_LIE"):SetValue(TRB->LIE)
				oSection3:Cell("QE7_LSE"):SetValue(TRB->LSE)
			ElseIf TRB->MINMAX == "2"
				oSection3:Cell("QE7_LIE"):SetValue(TRB->LIE)
				oSection3:Cell("QE7_LSE"):SetValue(">>>")
			ElseIf TRB->MINMAX == "3"
				oSection3:Cell("QE7_LIE"):SetValue("<<<")
				oSection3:Cell("QE7_LSE"):SetValue(TRB->LSE)
			EndIf
			
		Else
			oSection3:Cell("QE7_UNIMED"):DISABLE()
			oSection3:Cell("QE7_NOMINA"):DISABLE()
			oSection3:Cell("QE7_LIE"):DISABLE()
			oSection3:Cell("QE7_LSE"):DISABLE()
			oSection3:Cell("QE8_DESENS"):ENABLE()
			oSection3:Cell("QE8_DESENS"):SetValue(TRB->TEXTO)
		Endif
		
		If !Empty(NIVEL)
			oSection3:Cell("QE7_NIVEL"):SetValue(Substr(TABELA("Q6",NIVEL),1,10))
		Endif
		Do Case
			Case ( AM_INS == "1" )
				cAmIns := "AMO"
			Case ( AM_INS == "2" )
				cAmIns := "INS"
			Case ( AM_INS == "3" )
				cAmIns := "A/I"
		Endcase
		oSection3:Cell("AI"):SetValue(cAmIns) 
		oSection3:PrintLine()
        oSection3:Finish()
        
		cTexto := QA_RecTxt( QE1->QE1_CHAVE, "QIEA020 ")
	    If !Empty(cTexto)
		    oSection4:Init()
			oSection4:Cell("METODO"):SetValue(cTexto) 
			oSection4:PrintLine()
   	   		oSection4:Finish()
        EndIf
        
		dbSelectArea("TRB")
		dbSkip()
	EndDo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime o texto da Especificação 	  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet .And. !Empty(QE6->QE6_CHAVE)
		cTexto := QA_RecTxt( QE6->QE6_CHAVE, "QIEA010 ")
	    If !Empty(cTexto)
		    oSection5:Init()
			oSection5:Cell("TXTESP"):SetValue(cTexto) 
			oSection5:PrintLine()
   			oSection5:Finish()
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime o texto do usuario ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRet .And. File("QER230.TXT")	
	    oSection6:Init()
		cTexto:=MemoRead("QER230.TXT") 
		oSection6:Cell("TXTUSU"):SetValue(cTexto) 
		oSection6:PrintLine()
   		oSection6:Finish()
	EndIf

	cProdAtu := QE6->QE6_PRODUTO
	dbSelectArea("QE6")
	While cProdAtu == QE6->QE6_PRODUTO .And. !Eof()
		dbSkip()
	Enddo
	
EndDo

If !lImprimiu
	MsgStop(STR0020,STR0021) //"Nao foi encontrado nenhum produto para o intervalo digitado. Confira os codigos de produtos"###"Atencao"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga o arquivo de trabalho ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")
dbCloseArea()
Ferase(cArqTrb+GetDBExtension())
Ferase(cArqTrb+OrdBagExt())
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    QIER230R3  ³ Autor ³ Cleber Souza          ³ Data ³ 11/08/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Relatorio de produtos - conferencia                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaQie                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ BOPS ³  Motivo da Alteracao 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			   ³        ³	   ³								          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QIER230R3(cTexto)

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Par„metros para a fun‡„o SetPrint () ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local wnrel 	:= "QIER230"
Local cDesc1   := OemToAnsi(STR0001)	//"Neste relatorio serao relacionados os ensaios, as características do produto"
Local cDesc2   := OemToAnsi(STR0002)	//"Alem do texto livre digitado na tela anterior."
Local cDesc3   := ""
Local cString  := "QE6"
Local aArea		:= GetArea()

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Par„metros para a fun‡„o Cabec()  ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cTitulo	:= GetMv("MV_QEFICHP")+STR0003	// " - Conferencia"
Private cRelatorio:=	"QIER230"
Private cTamanho	:= "M"
Private nPagina   := 1
Private nLastKey 	:= 0	// Utilizada na Setprint para ver se precionou Cancela
li    := 80
m_pag := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Vari veis utilizadas pela fun‡„o SetDefault () ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aReturn 	:= {STR0004, 1,STR0005,  1, 2, 1, "",1 }  //"Zebrado"###"Administracao"
Private cPerg 		:= "QER230"
Private lEnd		:= .F.  // Cancela da RptStatus

Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01           // Produto de                             ³
//³ mv_par02           // Produto Ate                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While .T.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Envia controle para a funcao SETPRINT                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	wnrel := SetPrint(cString,wnrel,cPerg,@ctitulo,cDesc1,cDesc2,cDesc3,.F.,"",.T.,cTamanho)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se cancelou ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nLastKey <> 27
		If mv_par01 > mv_par02
			MsgAlert(STR0024,STR0021) //"Escolha o botao Parametros e Informe o primeiro codigo de produto menor que o segundo."###"Atencao"
			Loop
		EndIf
		
		SetDefault(aReturn,cString)
		
		If nLastKey <> 27
			RptStatus({|| A230Imp(wnRel,cTexto)},cTitulo)
		EndIf
		
	EndIf
	Exit
EndDo

RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A230Imp   ³ Autor ³ Fernando Godoy        ³ Data ³ 3/30/1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Prepara a impressao                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpL1 - Pressionada a tecla cancela ?                       ³±±
±±³          ³ExpU1 - Arquivo gerado pela funcao Set Print                ³±±
±±³          ³ExpC1 - Texto digitado pelo usuario                         ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL2 - Imprimiu ou nao?                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³RptStatus                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A230Imp(wnRel,cTexto)
Local lRet := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao que imprime a Ficha com os dados da Entrada posicionada. ³
//³ Esta rotina tambem é chamada do QIER210, que imprime as fichas  ³
//³ dos Produtos importados, que estejam marcados para inspecao.    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRet := A230IFic(cTexto)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Encerra a impressao desta ficha ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	If aReturn[5] == 1
		Set Printer To
		Commit
		Ourspool(wnrel)
		MS_FLUSH()
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A230IFic  ³ Autor ³ Fernando Godoy        ³ Data ³ 3/29/1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Imprime os dados                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nil                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nil                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³QIER230                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A230IFic(cTexto)

Local cUltRevi 	:= ""
Local aTam			:= {}
Local aCampos		:= {}
Local cArqTrb		:=	""
Local lImprimiu	:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE Cabec1   := "", Cabec2 := ""
PRIVATE nTipo    := Nil
PRIVATE Nomeprog := "QIER230"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo de Trabalho para ordenar os ensaios ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTam:=TamSX3("QEK_PRODUTO")
AADD(aCampos,{"PRODUTO",	"C",aTam[1],aTam[2]	})

aTam:=TamSX3("QEK_REVI")
AADD(aCampos,{"REVI",	"C",aTam[1],aTam[2]	})

aTam:=TamSX3("QE7_ENSAIO")
AADD(aCampos,{"ENSAIO",	"C",aTam[1],aTam[2]	})

aTam:=TamSX3("QE7_METODO")
AADD(aCampos,{"METODO",	"C",aTam[1],aTam[2]	})

aTam:=TamSX3("QE7_TIPO")
AADD(aCampos,{"TIPO",	"C",aTam[1],aTam[2]	})

aTam:=TamSX3("QE7_UNIMED")
AADD(aCampos,{"UNIMED",	"C",aTam[1],aTam[2]	})

aTam:=TamSX3("QE7_NOMINA")
AADD(aCampos,{"NOMINA",	"C",aTam[1],aTam[2]	})

aTam:=TamSX3("QE7_LIE")
AADD(aCampos,{"LIE",	"C",aTam[1],aTam[2]	})

aTam:=TamSX3("QE7_LSE")
AADD(aCampos,{"LSE","C",aTam[1],aTam[2]	})

aTam:=TamSX3("QE7_NIVEL")
AADD(aCampos,{"NIVEL",	"C",aTam[1],aTam[2]	})

aTam:=TamSX3("QE7_AM_INS")
AADD(aCampos,{"AM_INS",	"C",aTam[1],aTam[2]	})

aTam:=TamSX3("QE7_LABOR")
AADD(aCampos,{"LABOR",	"C",aTam[1],aTam[2]	})

aTam:=TamSX3("QE7_SEQLAB")
AADD(aCampos,{"SEQLAB",	"C",aTam[1],aTam[2]	})

aTam:=TamSX3("QE7_MINMAX")
AADD(aCampos,{"MINMAX",	"C",aTam[1],aTam[2]	})

aTam:=TamSX3("QE8_TEXTO")
AADD(aCampos,{"TEXTO",	"C",aTam[1],aTam[2]	})

aTam:=TamSX3("QEK_VERIFI")
AADD(aCampos,{"Ok","C",aTam[1],aTam[2]})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria arquivo de trabalho ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqTrb := CriaTrab(aCampos)
dbUseArea( .T.,, cArqTrb, "TRB", .F. , .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona os Produtos ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QE6")
dbSetOrder(1)
If !Empty(mv_par01)	
	dbSeek(xFilial("QE6")+mv_par01)
Else
	dbGotop()	// Todos ate o mv_par02
Endif

While !Eof() .And. QE6->QE6_PRODUT >= mv_par01 .And. QE6->QE6_PRODUT <=	mv_par02
	
	cUltRevi := QA_UltRevEsp(QE6->QE6_PRODUT,dDataBase,.F.,,"QIE")

	// Cria temporario com os ensaios do Produto
	GeraTrab(QE6->QE6_PRODUT,cUltRevi,cArqTrb)

	// Imprime este Produto
	A230ImpPro(@lImprimiu)

	cProdAtu := QE6->QE6_PRODUTO
	dbSelectArea("QE6")
	While cProdAtu == QE6->QE6_PRODUTO .And. !Eof()
		dbSkip()
	Enddo
EndDo

If !lImprimiu
	MsgStop(STR0020,STR0021) //"Nao foi encontrado nenhum produto para o intervalo digitado. Confira os codigos de produtos"###"Atencao"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga o arquivo de trabalho ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")
dbCloseArea()
Ferase(cArqTrb+GetDBExtension())
Ferase(cArqTrb+OrdBagExt())
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A230ImpPro³ Autor ³ Fernando Godoy        ³ Data ³ 3/29/1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Imprime os dados do Produto atual                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nil                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nil                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³A230IFic                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A230ImpPro(lImprimiu)
Local lRet 		:= .T.
Local cLaborat	:= " "
Local cDescLab	:= " "
Local cDescEns	:= Space(30)
Local cTipoEns	:= " "
Local aTexto 	:= {}
Local cEspeci	:= " "
Local cChave	:= " "
Local cAmIns	:= " "
Local cbCont    := 0
Local cbTxt      
Local cCpo		:= ""

dbSelectArea("TRB")
TRB->(dbGoTop())

SetRegua(RecCount())
		
If !Eof()
	lImprimiu := .T.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ DADOS DO PRODUTO ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	Cabec(cTitulo,Cabec1,Cabec2,Nomeprog,cTamanho,nTipo,,.F.)

	Li++
	@ Li, 001 PSAY AllTrim(TitSX3("QE6_PRODUT")[1])+" - "+AllTrim(TitSX3("QE6_REVI")[1])+Replicate(".",38-(len(Alltrim(TitSx3("QE6_PRODUT")[1]))+len(Alltrim(TitSx3("QE6_REVI")[1]))))+":"
	@ Li, 044 PSAY QE6->QE6_PRODUT + " - " + QE6->QE6_REVI
	Li++

	If __LANGUAGE == "PORTUGUESE"
		cCpo := "QE6_DESCPO"
	ElseIf __LANGUAGE == "ENGLISH"
		cCpo := "QE6_DESCIN"
	ElseIf __LANGUAGE == "SPANISH"
		cCpo := "QE6_DESCES"
	Endif
	@ Li, 001 PSAY AllTrim(TitSX3(cCpo)[1])+REPLICATE(".",41-Len(AllTrim(TitSX3(cCpo)[1])))+":"
	@ Li, 044 PSAY QE6->&(cCpo)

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
		@ Li, 044 PSAY Iif(QE6->QE6_DOCOBR=="S",OemToAnsi(STR0008),;	// "Sim"
								OemToAnsi(STR0009))	// "Nao"
	EndIf
	Li+= 2
Else	
	lRet := .F.
EndIf

While TRB->(!EOF())
	IncRegua()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se ‚ nova pagina ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Li > 58
		Cabec(cTitulo,Cabec1,Cabec2,Nomeprog,cTamanho,nTipo,,.F.)
	Endif
	
	If ( lEnd )
		@Prow()+1,001 PSAY OemToAnsi(STR0007)  //"Cancelado Pelo Operador"
		lRet := .F.
		Exit
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Dados Do Ensaio Pertencentes Ao Laboratorio	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cLaborat <> TRB->LABOR
		cLaborat := TRB->LABOR

		cDescLab := Tabela("Q2",TRB->LABOR)
		Li+= 2
		@ Li, 001 PSAY STR0017 + TRB->LABOR + " - " + cDescLab		//"LABORATORIO ==> "
		Li+= 2
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cabecalho De Ensaios ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		//=====================================================================================================================================
		//Ensaio                                  Metodo       Familia Instrum. Un.Med    Nominal    L.I.E.   L.S.E.    Caracterist.   A/I
		//=====================================================================================================================================
		//XXXXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX XXXXXXXXXXXX XXXXXXXXXXXXXXXX XXXXXXXXX XXXXXXXX XXXXXXXX XXXXXXXX    XXXXXXXXXXXXXX XXX
		//          1         2         3         4         5         6         7         8         9         10        11        12
		//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567
		//
		//Descricao do Metodo:      XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
		//

		@ Li, 000 PSAY __PrtFatLine()
		Li++
		@ Li, 000 PSAY TitSX3("QE7_ENSAIO")[1]
		@ Li, 040 PSAY TitSX3("QE7_METODO")[1]
		@ Li, 057 PSAY TitSX3("QE7_TIPO")[1]
		@ Li, 074 PSAY STR0010		//"Un. Med."
		@ Li, 084 PSAY STR0011		//"Nominal"
		@ Li, 095 PSAY STR0012		//"L.I.E."
		@ Li, 104 PSAY STR0013		//"L.S.E."
		@ Li, 114 PSAY TitSX3("QE7_NIVEL")[1]
		@ Li, 128 PSAY STR0015		//"A/I"
		Li++
		@ Li, 000 PSAY __PrtFatLine()
	EndIf	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Dados dos ensaios ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("QE1")
	dbSetOrder(1)
	If	dbSeek(xFilial("QE1")+TRB->ENSAIO)
		cDescEns := Substr(QE1_DESCPO,1,30)
		cTipoEns := QE1_CARTA
	Endif
			
	dbSelectArea("TRB")
	Li++
	@ Li, 000 PSAY ENSAIO + " " + cDescEns
	@ Li, 040 PSAY METODO
	@ Li, 057 PSAY TIPO
	If cTipoEns <> "TXT"
		SAH->(dbSetOrder(1))
		SAH->(dbSeek(xFilial("SAH")+TRB->UNIMED))
        @ Li, 074 PSAY SAH->AH_UMRES
	    @ Li, 084 PSAY NOMINA
	
		If MINMAX == "1"
			@ Li, 093 PSAY LIE
			@ Li, 102 PSAY LSE
		ElseIf MINMAX == "2"
			@ Li, 093 PSAY LIE
			@ Li, 107 PSAY ">>>"
		ElseIf MINMAX == "3"
			@ Li, 098 PSAY "<<<"
			@ Li, 102 PSAY LSE
		EndIf
				
	Else
		aTexto := {}
		Aadd(aTexto,Left(TEXTO,34))
		Aadd(aTexto,Subs(TEXTO,35,34))
		Aadd(aTexto,Subs(TEXTO,69))
				
		@ Li, 74 PSAY aTexto[1]
	Endif
	
	If !Empty(NIVEL)
		@ Li, 114 PSAY Substr(TABELA("Q6",NIVEL),1,10)
	Endif
	Do Case
		Case ( AM_INS == "1" )
			cAmIns := "AMO"
	
		Case ( AM_INS == "2" )
			cAmIns := "INS"
				
		Case ( AM_INS == "3" )
			cAmIns := "A/I"
	Endcase
	@ Li, 128 PSAY cAmIns	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime restante do aTexto ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTipoEns == "TXT"
		If !Empty (aTexto[2])
			Li++
			@ Li, 74 PSAY aTexto[2]
		Endif
		If !Empty (aTexto[3])
			Li++
			@ Li, 74 PSAY aTexto[3]
		Endif
	Endif
	Li++
    
	// Imprime o Texto do Metodo
    R230IMPTMT(QE1->QE1_CHAVE, @Li)

	@ Li, 000 PSAY __PrtThinLine()
    
	dbSelectArea("TRB")
	dbSkip()
EndDo	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime o texto do usuario ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .And. !Empty(QE6->QE6_CHAVE)
	If Li > 58
		Cabec(cTitulo,Cabec1,Cabec2,Nomeprog,cTamanho,nTipo,,.F.)
	Endif
	Li++

	cChave := QE6->QE6_CHAVE
	cEspeci:="QIEA010 "
	dbSelectArea("QA2")
	QA2->(dbSetOrder(1))
	dbSeek(xFilial("QA2")+cEspeci+cChave)
	Do While !EOF() .and. QA2->QA2_FILIAL+QA2->QA2_ESPEC+QA2->QA2_CHAVE ==;
			xFilial("QA2")+cEspeci+cChave
		Li++
		If Li > 58
			Cabec(cTitulo,Cabec1,Cabec2,Nomeprog,cTamanho,nTipo,,.F.)
		Endif
		@ Li, 01 PSAY StrTran(QA2->QA2_TEXTO, "\13\10", "")
		dbSkip()
	Enddo
	Li+=2
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime o texto do usuario ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet .And. File("QER230.TXT")
	If Li > 58
		Cabec(cTitulo,Cabec1,Cabec2,Nomeprog,cTamanho,nTipo,,.F.)
	Endif
		
	R230IMPTXT("QER230.TXT",@Li)
EndIf
If Li # 80
	roda(cbCont,cbtxt)
EndIf	
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GeraTrab  ³ Autor ³ Fernando Godoy        ³ Data ³ 3/29/1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Gera o arquivo de trabalho                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 - Produto                                             ³±±
±±³          ³ExpC2 - Revisao                                             ³±±
±±³          ³ExpC3 - Arquivo de Trabalho                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nil                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³QIER230                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static FuncTion GeraTrab(cProd,cRevi,cArqTrb)

// Limpa arquivo trabalho
dbSelectArea("TRB")
Zap

// Monta ensaios do Produto atual	
dbSelectArea("QE7")
dbSetOrder(1)
If dbSeek(xFilial("QE7")+cProd+cRevi)
	While !Eof() .And. xFilial("QE7") == QE7->QE7_FILIAL .And.;
		QE7->QE7_PRODUTO+QE7->QE7_REVI == cProd+cRevi
		RecLock("TRB",.T.)
		Replace PRODUTO	With QE7->QE7_PRODUTO
		Replace REVI   	With QE7->QE7_REVI
		Replace ENSAIO 	With QE7->QE7_ENSAIO
		Replace METODO 	With QE7->QE7_METODO
		Replace TIPO		With QE7->QE7_TIPO
		Replace UNIMED		With QE7->QE7_UNIMED
		Replace NOMINA		With QE7->QE7_NOMINA
		Replace LIE			With QE7->QE7_LIE
		Replace LSE		 	With QE7->QE7_LSE
		Replace NIVEL	 	With QE7->QE7_NIVEL
		Replace AM_INS 	With QE7->QE7_AM_INS
		Replace LABOR	 	With QE7->QE7_LABOR
		Replace SEQLAB	 	With QE7->QE7_SEQLAB
		Replace MINMAX    With QE7->QE7_MINMAX
		MsUnlock()

		dbSelectArea("QE7")
		dbSkip()
	EndDo
Endif

dbSelectArea("QE8")
dbSetOrder(1)
If dbSeek(xFilial("QE8")+cProd+cRevi)
	While !Eof() .And. xFilial("QE8") == QE8->QE8_FILIAL .And.;
		QE8->QE8_PRODUTO+QE8->QE8_REVI == cProd+cRevi			
		RecLock("TRB",.T.)
		Replace PRODUTO	With QE8->QE8_PRODUTO
		Replace REVI   	With QE8->QE8_REVI
		Replace ENSAIO 	With QE8->QE8_ENSAIO
		Replace METODO 	With QE8->QE8_METODO
		Replace TIPO		With QE8->QE8_TIPO
		Replace TEXTO 		With QE8->QE8_TEXTO
		Replace NIVEL	 	With QE8->QE8_NIVEL
		Replace AM_INS 	With QE8->QE8_AM_INS
		Replace LABOR	 	With QE8->QE8_LABOR
		Replace SEQLAB	 	With QE8->QE8_SEQLAB
		MsUnlock()
			
		dbSelectArea("QE8")
		dbSkip()
	Enddo
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Organiza o arquivo de trabalho ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IndRegua("TRB",cArqTrb,"PRODUTO+REVI+LABOR+SEQLAB",,,STR0006) //"Selecionando Registros..."

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³R230GetTxt³ Autor ³ Fernando Godoy        ³ Data ³ 3/30/1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Obtem o texto para impressao                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nil                                                         ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpC1 - String com o Texto                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Dialog de parametrizacao                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function R230GetTxt()
Local oDlgGet2
Local lEdit 	:= .T.
Local oTexto
Local cTexto 	:= ""
Local cGet		:= STR0022 //"Digite o texto abaixo"
Local oMonoAs	:= TFont():New("Courier New",6,0)
Local cNomeArq := "X"
Local lRet		:= .T.
Local lOk		:= .F.           
Local oGet

nHdl:=MSFCREATE(cNomeArq,0)

If nHdl <= -1
	HELP(" ",1,"NODIRCQ")
	lRet := .F.
Else
	If File(cNomeArq)
		FCLOSE(nHdl)
		FERASE(cNomeArq)
	Endif
Endif

If lRet
	cNomeArq := "QER230.TXT"
	
	cTexto := MemoRead(cNomeArq)
	
	DEFINE MSDIALOG oDlgGet2 FROM	62,100 TO 345,610 TITLE STR0023 PIXEL OF GetWndDefault() //"Texto da ficha de produtos"
		@ 003, 004 TO 027, 250 LABEL "" 	OF oDlgGet2 PIXEL
		@ 040, 004 TO 110, 250				OF oDlgGet2 PIXEL
		
		@ 013, 010 MSGET oGet VAR cGet SIZE 235, 010 OF oDlgGet2 PIXEL
		oGet:lReadOnly := .t.
		@ 050, 010 GET oTexto VAR cTexto MEMO NO VSCROLL WHEN lEdit SIZE 235, 051 OF oDlgGet2 PIXEL
		
		oTexto:oFont := oMonoAs
		
		DEFINE SBUTTON FROM 120,190 TYPE 1 ACTION (lOk := .T.,oDlgGet2:End()) ENABLE OF oDlgGet2
		DEFINE SBUTTON FROM 120,220 TYPE 2 ACTION (lOk := .F.,oDlgGet2:End()) ENABLE OF oDlgGet2
	
	ACTIVATE MSDIALOG oDlgGet2 CENTERED
	
	If lOk
		MemoWrit( cNomeArq,cTexto )
	EndIf
Endif

Release Font oMonoAs

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³R230IMPTXT³ Autor ³ Wanderley Goncalves Jr³ Data ³ 14.05.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime Texto do arquivo TXT passado como parametro        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ R230IMPTXT(cArq)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ cArq := Arquivo a ser impresso                             ³±±
±±³          ³ Li   := Linha atual da impressao                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QMTR030                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function R230IMPTXT(cArq,Li)

Local nCntFor
Local nCount
Local cAcentos  := "€ú‡úŽúú…ú†úƒú úúˆú‚ú¡ú“ú”ú¢ú™ú£ú"
Local cAcSubst  := "C,c,A~A'a`a~a^a'E'e^e'i'o^o~o'O~U'"

If File(cArq)	
	cTexto:=MemoRead(cArq)
	Li++
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se ‚ nova pagina ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Li > 58
		Cabec(cTitulo,Cabec1,Cabec2,Nomeprog,cTamanho,nTipo,,.F.)
	Endif
	
   For nCntFor := 1 To MLCOUNT(cTexto,130)
		aLinha := MEMOLINE(cTexto,130,nCntFor)
		cImpTxt   := ""
		cImpLinha := ""
		For nCount := 1 To Len(aLinha)
			cImpTxt := Substr(aLinha,nCount,1)
			If AT(cImpTxt,cAcentos)>0
				cImpTxt:=Substr(cAcSubst,AT(cImpTxt,cAcentos),1)
			EndIf
			cImpLinha := cImpLinha+cImpTxt
		Next nCount
		Li++
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se ‚ nova pagina ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Li > 58
			Cabec(cTitulo,Cabec1,Cabec2,Nomeprog,cTamanho,nTipo,,.F.)
		Endif
		@Li,04 PSAY cImpLinha
	Next nCntFor
EndIf

Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³R230IMPTMT³ Autor ³ Cicero Odilio Cruz    ³ Data ³ 18.04.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime Texto do Metodo de Ensaio                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ R230IMPTXT(cArq)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ cArq := Arquivo a ser impresso                             ³±±
±±³          ³ Li   := Linha atual da impressao                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ QMTR030                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function R230IMPTMT(cChave, Li)
Local aArea   	:= GetArea()
Local aTexto 	:= {}
Local cTexto 	:= ""
Local nTxt		:= 0

If !Empty(cChave)
	cTexto := QA_RecTxt( QE1->QE1_CHAVE, "QIEA020 ")
	If !Empty(Alltrim(cTexto)) 
		Li++
		@ Li, 000 PSAY STR0025
		aTexto := Q_MemoArray(cTexto,aTexto,105)
		For nTxt := 1 To Len(aTexto)
			If nTxt == 1                   
				@ Li, 025 PSAY aTexto[nTxt]
			Else
				If !Empty (aTexto[nTxt])
					Li++
					@ Li, 025 PSAY aTexto[nTxt]
				Endif
			EndIf
		Next nTxt
		Li++   
	EndIf
EndIf

RestArea(aArea)
Return Nil     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³QER230TextºAutor  ³Cleber Souza        º Data ³  08/11/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Tela de pesquisa do texto da conferencia.                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ QIER230                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function QER230Text(cTexto)

Local oDlg
Local lRet

DEFINE MSDIALOG oDlg TITLE GetMv("MV_QEFICHP")+STR0003 FROM  165,115 TO 300,525 PIXEL OF oMainWnd //"Ficha de produtos - conferencia"

	@ 03, 10 TO 43, 195 LABEL "" OF oDlg  PIXEL
	@ 10, 15 SAY STR0019 SIZE 180, 8 OF oDlg PIXEL //"Clique em parametros para digitar o texto da ficha de produtos"
	DEFINE SBUTTON FROM 50, 112 TYPE 5 ACTION cTexto := R230GetTxt() ENABLE OF oDlg
	DEFINE SBUTTON FROM 50, 141 TYPE 1 ACTION (lRet:=.T.,oDlg:End()) ENABLE OF oDlg
	DEFINE SBUTTON FROM 50, 170 TYPE 2 ACTION (lRet:=.F.,oDlg:End()) ENABLE OF oDlg

ACTIVATE MSDIALOG oDlg
                    
Return lRet
