#include "protheus.ch"
#include "CAT83R.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³  CAT83R  ³ Autor ³Vitor Felipe           ³ Data ³05.10.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Relatorio Analitico para detalhamento da Tabela CDW.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Tabelas   ³As tabelas abaixo devem estar alimentadas corretamente e re-³±±
±±³          ³ lacionadas entre si atraves dos campos chaves para manter a³±±
±±³          ³ integridade das informacoes extraidas para o meio-magnetico³±±
±±³          ³ em questao.                                                ³±±
±±³          ³SD1 -> Itens Documento de Entrada.                          ³±±
±±³          ³SD2 -> Itens Documento de Saida.                            ³±±
±±³          ³CDW -> Apuracao CAT83/09                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function CAT83R()

Local oReport
Local cPerg := PadR("CAT83R",Len(SX1->X1_GRUPO))

Pergunte(cPerg,.T.)
If TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport := ReportDef(cPerg)
	oReport:PrintDialog()
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³  CAT83R  ³ Autor ³Vitor Felipe           ³ Data ³05.10.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Preparacao do Relatorio.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ReportDef(cPerg)
Local oReport
Local oSection1
Local oSection2
Local oSection3
Local oBreak

oReport := TReport():New("CAT83R",STR0001,"CAT83R",{|oReport| PrintRep(oReport)},STR0001)

oReport:SetLandscape()

oSection1 := TRSection():New(oReport,"CDW",{"CDW"})

TRCell():New(oSection1,"CDW_FILIAL","CDW")
TRCell():New(oSection1,"CDW_PERIOD","CDW")
TRCell():New(oSection1,"CDW_FICHA","CDW")
TRCell():New(oSection1,"CDW_PRODUT","CDW")
TRCell():New(oSection1,"CDW_CODLAN","CDW")
TRCell():New(oSection1,"CDW_QUANT","CDW")
TRCell():New(oSection1,"CDW_VALICM","CDW")

oSection2 := TRSection():New(oSection1,STR0003,{"SD2"})

TRCell():New(oSection2,"D2_EMISSAO","SD2",STR0004,PesqPict("SD2","D2_EMISSAO"))
TRCell():New(oSection2,"D2_CLIENTE","SD2")
TRCell():New(oSection2,"D2_LOJA","SD2")
TRCell():New(oSection2,"D2_DOC","SD2",STR0005)
TRCell():New(oSection2,"D2_SERIE","SD2")
TRCell():New(oSection2,"D2_ITEM","SD2")
TRCell():New(oSection2,"D2_COD","SD2")
TRCell():New(oSection2,"D2_CF","SD2")
TRCell():New(oSection2,"D2_QUANT","SD2")
TRCell():New(oSection2,"D2_PRCVEN","SD2")
TRCell():New(oSection2,"D2_TOTAL","SD2")
TRCell():New(oSection2,"D2_PICM","SD2")
TRCell():New(oSection2,"D2_VALICM","SD2")


//oBreak := TRBreak():New(oSection2,oSection2:Cell("D2_VALICM"),"Total ICMS")

oSection3 := TRSection():New(oSection1,STR0006,{"SD1"})

TRCell():New(oSection3,"D1_EMISSAO","SD1",STR0007,PesqPict("SD1","D1_EMISSAO"))
TRCell():New(oSection3,"D1_FORNECE","SD1",STR0008)
TRCell():New(oSection3,"D1_LOJA","SD1")
TRCell():New(oSection3,"D1_DOC","SD1",STR0004)
TRCell():New(oSection3,"D1_SERIE","SD1")
TRCell():New(oSection3,"D1_ITEM","SD1")
TRCell():New(oSection3,"D1_COD","SD1")
TRCell():New(oSection3,"D1_CF","SD1")
TRCell():New(oSection3,"D1_QUANT","SD1")
TRCell():New(oSection3,"D1_VUNIT","SD1")
TRCell():New(oSection3,"D1_TOTAL","SD1")
TRCell():New(oSection3,"D1_PICM","SD1")
TRCell():New(oSection3,"D1_VALICM","SD1")


Return oReport

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PrintRep  ³ Autor ³Vitor Felipe           ³ Data ³05.10.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Impressao do Relatorio.                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/


Static Function PrintRep(oReport)
Local oSection1 	:= oReport:Section(1)
Local oSection2 	:= oReport:Section(1):Section(1)
Local oSection3 	:= oReport:Section(1):Section(2)
Local nTSaida		:= 0
Local nTEntra		:= 0
Local cFilOri		:= cFilAnt
Local cFilIni		:= ""
Local cFilFin		:= ""
Local lMov		:= .F. 
#IFDEF TOP
	Local aLisFil	:= {}
	Local nPosFil	:= 0
#ENDIF

If mv_par05 == 1
	cFilIni := mv_par06
	cFilFin := mv_par07
Else
	cFilIni := cFilAnt
	cFilFin := cFilAnt
Endif

#IFDEF TOP
	aLisFil	:= MatFilCalc(MV_PAR08==1, , , ( MV_PAR08==1 .and. MV_PAR09==1 ), , 2 )
	If Len(aLisFil) == 0
		cFilIni	:= cFilFin := cFilAnt
	Else
		cFilIni	:= aLisFil[1][2]
		cFilFin	:= aLisFil[Len(aLisFil)][2]
	EndIf
#ENDIF

oReport:SetMeter(RecCount())

CDW->(dbSetOrder(1))
SD1->(dbSetOrder(2))
SD2->(dbSetOrder(1))

dbSelectArea("SM0")
SM0->(dbSeek(cEmpAnt+cFilIni,.T.))
While SM0->M0_CODIGO == cEmpAnt .And. SM0->M0_CODFIL <= cFilFin .And. !SM0->(Eof())
	
	#IFDEF TOP
		If ( nPosFil := aScan( aLisFil, {|x| x[2] == FWCodFil()} ) ) == 0 .or. !aLisFil[nPosFil,1]
			SM0->( dbSkip() ) 
			Loop
		EndIf
	#ENDIF
	    
    cFilAnt	:= FWCodFil()
    
	CDW->(dbSeek(xFilial('CDW')+MV_PAR04+STRZERO(VAL(MV_PAR03),2),.T.))

	oReport:SkipLine()
	oReport:PrintText(STR0009+" "+SM0->M0_CODIGO+" "+STR0010+" "+SM0->M0_CODFIL,,15)
	oReport:FatLine()
	oReport:SkipLine()
	While ( !CDW->(Eof()) .And. AllTrim(SM0->M0_CODFIL) == CDW->CDW_FILIAL .And. ;
		CDW->CDW_PRODUT >= MV_PAR01 .And. ;
		CDW->CDW_PRODUT <= MV_PAR02 .And. ;
		CDW->CDW_PERIOD <= MV_PAR04+STRZERO(VAL(MV_PAR03),2) )
		
		If oReport:Cancel()
			Exit
		EndIf		
		oSection1:Init()
		oSection1:PrintLine()
		//processa NF de Saida		
		SD2->(dbSeek(xFilial("SD2")+CDW->CDW_PRODUT,.T.))
					
		oSection2:Init()
		oReport:SkipLine(2)
		oReport:PrintText(STR0011,,10)
		oReport:ThinLine()
		While ( !SD2->(Eof()) .And. AllTrim(SM0->M0_CODFIL) == SD2->D2_FILIAL .And.;
			CDW->CDW_PRODUT == SD2->D2_COD .And. SD2->D2_EMISSAO >= stod(MV_PAR04+StrZero(Val(MV_PAR03),2)+"01") ;
						              .And. SD2->D2_EMISSAO <= lastday(stod(MV_PAR04+StrZero(Val(MV_PAR03),2)+"28")) )
			oSection2:PrintLine()
			nTSaida += SD2->D2_VALICM 
			SD2->(dbSkip())
		End
		oReport:SkipLine(2)
		If nTSaida > 0
			oReport:PrintText(STR0012,,10)
			oReport:PrintText(Transform(nTSaida,PesqPict("SD2","D2_TOTAL")))
			oReport:ThinLine() 
			lMov := .T.
		EndIf
		oSection2:Finish()
		//processa NF de entrada
		SD1->(dbSeek(xFilial("SD1")+CDW->CDW_PRODUT,.T.))
					
		oSection3:Init()
		oReport:SkipLine(2)
		oReport:PrintText(STR0013,,10)
		oReport:ThinLine()		
		While ( !SD1->(Eof()) .And. SM0->M0_CODFIL == SD1->D1_FILIAL .And.;
			CDW->CDW_PRODUT == SD1->D1_COD .And. SD1->D1_EMISSAO >= stod(MV_PAR04+MV_PAR03+"01") ;
						              .And. SD1->D1_EMISSAO <= lastday(stod(MV_PAR04+MV_PAR03+"30")) )
			oSection3:PrintLine()
			nTEntra += SD1->D1_VALICM
			SD1->(dbSkip())
		End
		oReport:SkipLine(2)
		If nTEntra > 0 
			oReport:PrintText(STR0014,,10)
			oReport:PrintText(Transform(nTEntra,PesqPict("SD1","D1_TOTAL")))
			oReport:ThinLine() 
			lMov := .T.
		EndIf
		oSection3:Finish()		
		DbSelectArea("CDW")
		CDW->(DbSkip())
		oSection1:Finish()
		oReport:IncMeter()
		nTSaida := 0
		nTEntra := 0		
	Enddo
	
	DbSelectArea("SM0")
	If !lMov
		oReport:PrintText(STR0015,,10)
	EndIf
	SM0->(DbSkip())
	lMov := .F.
Enddo

cFilAnt	:= cFilOri
Return

