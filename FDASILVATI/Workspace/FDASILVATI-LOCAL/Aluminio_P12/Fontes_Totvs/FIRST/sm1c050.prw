#INCLUDE "sm1c050.ch"
#Include "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM1C050  ³ Autor ³ Wanderley Goncalves   ³ Data ³21.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Titulos a Pagar                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM1C050()

Local cPerg   := "M1C050"
Local aPerg   := SmPergunte(cPerg)

Local aArea      := GetArea()

Private cFilSE2  := MV_PAR17
Private cPCodFil := cPCodEmp := ""
Private nPValor  := nPSaldo  := 0
Private nTFValor := nTFSaldo := 0
Private nTEValor := nTESaldo := 0
Private cPCodCat := ""

NewMv("MV_MASCNAT","0","C","Mascara do codigo da natureza do titulo financeiro. Devera ser informado o numero de digitos para cada nível. Ex.: '242' = '99.9999.99'",;			//PORTUGUES
								"Mascara del  codigo de la modalidad del titulo financiero, debe ser informado el numero de dígito para cada nivel. Ex.: '242' = '99.9999.99'",;	//ESPANHOL
								"Mask of the class code of the financial bill, the number of digits for each level must be informed. Ex.: '242' = '99.9999.99'")					//INGLES


If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressão                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= ReportDef("M1C050")
	oReport:PrintDialog()
Else
	SetPrint("SM1C050",STR0019,"M1C050",220,.F.,.T.) //'Titulos a Pagar'
	
	SetDefault()
	
	RptStatus({|lEnd| C050IMP(@lEnd)},STR0019) //'Titulos a Pagar'
	
	EndPrint()
EndIf
                 
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Guilherme Spadaccia º Data ³  24/02/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Definição do objeto do relatório personalizável e das      º±±
±±º          ³ seções que serão utilizadas                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef(cPerg)
Local oReport
Local oSection1
Local oSection2
Local oSection3
Local oSection4
Local oSection5
Local oSection6

oReport:= TReport():New("SM1C050",STR0019,cPerg, {|oReport| ReportPrint(oReport)},STR0019,,,,,.F.)//"Titulos a Pagar"

oReport:SetLandscape()      //Define a orientação de página do relatório como paisagem.
oReport:SetTotalInLine(.F.)//Define que o acumulador será impresso em linhas.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Empresa                      |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(1)
oSection1 := TRSection():New(oReport,STR0029,{"SE2"},,,,,,.F.)//"Empresa"
oSection1:SetTotalInLine(.F.)
oSection1:SetLineStyle(.T.)

TRCell():New(oSection1,"cEmpresa"      ,"SE2","Empresa"                   ,PesqPict("SE2","E2_FILIAL")   ,TamSX3("E2_FILIAL")[1]+30    ,/*lPixel*/,{|| getName(1)})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Filial                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(2)
oSection2 := TRSection():New(oReport,STR0030,{"SE2"},,,,,,.F.)//"Filial"
oSection2:SetTotalInLine(.F.)
oSection2:SetLineStyle(.T.)

TRCell():New(oSection2,"cFilial"       ,"SE2",RetTitle("E2_FILIAL")        ,PesqPict("SE2","E2_FILIAL")   ,TamSX3("E2_FILIAL")[1]+30    ,/*lPixel*/,{|| getName(2)})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Titulos                      |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(3)
oSection3 := TRSection():New(oReport,STR0028,{"SE2"},,,,,,.T.)//"Dados da Pessoa/Documento"
oSection3:SetTotalInLine(.F.)

TRCell():New(oSection3,"cNumTit"      ,"SE2",RetTitle("E2_NUM")          ,PesqPict("SE2","E2_NUM")      ,12         ,/*lPixel*/,{|| SE2->E2_NUM})
TRCell():New(oSection3,"cParcela"     ,"SE2",RetTitle("E2_PARCELA")      ,PesqPict("SE2","E2_PARCELA")  ,4     		,/*lPixel*/,{|| SE2->E2_PARCELA})
TRCell():New(oSection3,"cTipo"        ,"SE2",RetTitle("E2_TIPO")         ,PesqPict("SE2","E2_TIPO")     ,2        	,/*lPixel*/,{|| SE2->E2_TIPO})
TRCell():New(oSection3,"cNome"        ,"SE2",RetTitle("E2_NOME")         ,PesqPict("SE2","E2_NOME")     ,45       	,/*lPixel*/,{|| Substr(SE2->E2_NOME,1,45)})
TRCell():New(oSection3,"cCategoria"   ,"SE2",RetTitle("E2_CODCAT")       ,PesqPict("SE2","E2_CODCAT")   ,10      	,/*lPixel*/,{|| SE2->E2_CODCAT})
TRCell():New(oSection3,"dEmissao"     ,"SE2",RetTitle("E2_EMISSAO")      ,PesqPict("SE2","E2_EMISSAO")  ,10     	,/*lPixel*/,{|| SE2->E2_EMISSAO})
TRCell():New(oSection3,"dVencimento"  ,"SE2",RetTitle("E2_VENCTO")       ,PesqPict("SE2","E2_VENCTO")   ,10      	,/*lPixel*/,{|| SE2->E2_VENCTO})
TRCell():New(oSection3,"dVencReal"    ,"SE2",RetTitle("E2_VENCREA")      ,PesqPict("SE2","E2_VENCREA")  ,10    		,/*lPixel*/,{|| SE2->E2_VENCREA})
TRCell():New(oSection3,"nValor"       ,"SE2",RetTitle("E2_VALOR")        ,PesqPict("SE2","E2_VALOR")    ,18       	,/*lPixel*/,{|| nPValor},"RIGHT",,"RIGHT")
TRCell():New(oSection3,"nSaldo"       ,"SE2",RetTitle("E2_SALDO")        ,PesqPict("SE2","E2_SALDO")    ,18       	,/*lPixel*/,{|| nPSaldo},"RIGHT",,"RIGHT")
TRCell():New(oSection3,"cFilial"      ,"SE2",RetTitle("E2_FILORIG")      ,PesqPict("SE2","E2_FILORIG")  ,4      	,/*lPixel*/,{|| SE2->E2_FILORIG})
oSection3:Cell("cFilial"):SetCellBreak(.T.)
TRCell():New(oSection3,"cObservacao"  ,"SE2",RetTitle("E2_OBSERV")       ,PesqPict("SE2","E2_OBSERV")   ,30        	,/*lPixel*/,{|| SE2->E2_OBSERV},,.T.)

TRFunction():New(oSection3:Cell("nValor")	    ,/* cID */,"SUM",,"",PesqPict("SE2","E2_VALOR"),/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)
TRFunction():New(oSection3:Cell("nSaldo")	    ,/* cID */,"SUM",,"",PesqPict("SE2","E2_SALDO"),/*uFormula*/,.F./*lEndSection*/,.T./*lEndReport*/,.F./*lEndPage*/)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Total Filial                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(4)
oSection4 := TRSection():New(oReport,STR0024,{"SE2"},,,,,,.F.)//"Total Filial"
oSection4:SetTotalInLine(.F.)

TRCell():New(oSection4,"cTitulo"       ,"SE2",""        ,"@!"                          	,19     	    ,/*lPixel*/,{|| STR0024 + " - " + cPCodFil})
TRCell():New(oSection4,"cEspaco1"      ,"SE2",""    	,PesqPict("SE2","E2_PARCELA")  	,2		    	,/*lPixel*/,{|| })
TRCell():New(oSection4,"cEspaco2"      ,"SE2",""        ,PesqPict("SE2","E2_TIPO")     	,2              ,/*lPixel*/,{|| })
TRCell():New(oSection4,"cEspaco3"      ,"SE2",""        ,PesqPict("SE2","E2_NOME")     	,25             ,/*lPixel*/,{|| })
TRCell():New(oSection4,"cEspaco4"      ,"SE2",""       	,PesqPict("SE2","E2_CODCAT")   	,10      		,/*lPixel*/,{|| })
TRCell():New(oSection4,"cEspaco5"      ,"SE2",""      	,PesqPict("SE2","E2_EMISSAO")  	,10     		,/*lPixel*/,{|| })
TRCell():New(oSection4,"cEspaco6"      ,"SE2",""       	,PesqPict("SE2","E2_VENCTO")   	,10      		,/*lPixel*/,{|| })
TRCell():New(oSection4,"cEspaco7"      ,"SE2",""      	,PesqPict("SE2","E2_VENCREA")  	,16     		,/*lPixel*/,{|| })
TRCell():New(oSection4,"cTotVFil"      ,"SE2",""        ,PesqPict("SE2","E2_VALOR")   	,18         	,/*lPixel*/,{|| nTFValor},"RIGHT",,"RIGHT")
TRCell():New(oSection4,"cTotEFil"      ,"SE2",""        ,PesqPict("SE2","E2_SALDO")   	,18         	,/*lPixel*/,{|| nTFSaldo},"RIGHT",,"RIGHT")
TRCell():New(oSection4,"cEspaco8"      ,"SE2",""        ,PesqPict("SE2","E2_OBSERV")    ,30          	,/*lPixel*/,{|| })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Total Empresa                |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(5)
oSection5 := TRSection():New(oReport,STR0025,{"SE2"},,,,,,.F.)//"Total Empresa"
oSection5:SetTotalInLine(.F.)

TRCell():New(oSection5,"cTitulo"       ,"SE2",""        ,"@!"                          	,19     	    ,/*lPixel*/,{|| STR0025 + " - " + cPCodEmp})
TRCell():New(oSection5,"cEspaco1"      ,"SE2",""    	,PesqPict("SE2","E2_PARCELA")  	,2		    	,/*lPixel*/,{|| })
TRCell():New(oSection5,"cEspaco2"      ,"SE2",""        ,PesqPict("SE2","E2_TIPO")     	,2              ,/*lPixel*/,{|| })
TRCell():New(oSection5,"cEspaco3"      ,"SE2",""        ,PesqPict("SE2","E2_NOME")     	,25             ,/*lPixel*/,{|| })
TRCell():New(oSection5,"cEspaco4"      ,"SE2",""       	,PesqPict("SE2","E2_CODCAT")   	,10      		,/*lPixel*/,{|| })
TRCell():New(oSection5,"cEspaco5"      ,"SE2",""      	,PesqPict("SE2","E2_EMISSAO")  	,10     		,/*lPixel*/,{|| })
TRCell():New(oSection5,"cEspaco6"      ,"SE2",""       	,PesqPict("SE2","E2_VENCTO")   	,10      		,/*lPixel*/,{|| })
TRCell():New(oSection5,"cEspaco7"      ,"SE2",""      	,PesqPict("SE2","E2_VENCREA")  	,16     		,/*lPixel*/,{|| })
TRCell():New(oSection5,"cTotVFil"      ,"SE2",""        ,PesqPict("SE2","E2_VALOR")   	,18         	,/*lPixel*/,{|| nTEValor},"RIGHT",,"RIGHT")
TRCell():New(oSection5,"cTotEFil"      ,"SE2",""        ,PesqPict("SE2","E2_SALDO")   	,18         	,/*lPixel*/,{|| nTESaldo},"RIGHT",,"RIGHT")
TRCell():New(oSection5,"cEspaco8"      ,"SE2",""        ,PesqPict("SE2","E2_OBSERV")    ,30          	,/*lPixel*/,{|| })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Total Categoria              |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//section(6)
oSection6 := TRSection():New(oReport,STR0031,{"SE2"},,,,,,.F.)//"Total Categoria"
oSection6:SetTotalInLine(.F.)

TRCell():New(oSection6,"cTitulo"        ,"SE2",""       ,"@!"                           ,19         	,/*lPixel*/,{|| })
TRCell():New(oSection6,"cEspaco1"       ,"SE2",""    	,PesqPict("SE2","E2_PARCELA")  	,2     			,/*lPixel*/,{|| })
TRCell():New(oSection6,"cEspaco2"       ,"SE2",""       ,PesqPict("SE2","E2_TIPO")     	,2        		,/*lPixel*/,{|| })
TRCell():New(oSection6,"cEspaco3"       ,"SE2",""       ,PesqPict("SE2","E2_NOME")     	,25       		,/*lPixel*/,{|| })
TRCell():New(oSection6,"cEspaco4"       ,"SE2",""       ,PesqPict("SE2","E2_CODCAT")   	,10      		,/*lPixel*/,{|| })
TRCell():New(oSection6,"cEspaco5"       ,"SE2",""      	,PesqPict("SE2","E2_EMISSAO")  	,10     		,/*lPixel*/,{|| })
TRCell():New(oSection6,"cEspaco6"       ,"SE2",""       ,PesqPict("SE2","E2_VENCTO")   	,10      		,/*lPixel*/,{|| })
TRCell():New(oSection6,"cEspaco7"       ,"SE2",""      	,PesqPict("SE2","E2_VENCREA")  	,16     		,/*lPixel*/,{|| })
TRCell():New(oSection6,"cTotVal"        ,"SE2",""       ,"@E 99,999,999,999.99"         ,18		        ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection6,"cTotSal"        ,"SE2",""       ,"@E 99,999,999,999.99"         ,18		        ,/*lPixel*/,{|| },"RIGHT",,"RIGHT")
TRCell():New(oSection6,"cEspaco8"       ,"SE2",""       ,PesqPict("SE2","E2_OBSERV")    ,30          	,/*lPixel*/,{|| })

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor ³Guilherme Spadaccia º Data ³  13/02/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descrição ³Imprime o relatório definido pelo usuario de acordo com as  ³±±
±±³          ³seções/células criadas na função ReportDef definida acima.  ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint(oReport)
Local oSec1   := oReport:Section(1)
Local oSec2   := oReport:Section(2)
Local oSec3   := oReport:Section(3)
Local oSec4   := oReport:Section(4)
Local oSec5   := oReport:Section(5)
Local oSec6   := oReport:Section(6)

Local nValor, nSaldo, nMoeda, nTotVal, nTotSal
Local lPriVez 		:= .T. 		// Primeira passagem pelo while
Local cMascNat 		:= GetMv("MV_MASCNAT")
Local cFilFilial 	:= "" // Filtro da filial 
Local cAgrEmp    	:= "" // Agrupamento da empresa
Local cAgrFil    	:= "" // Agrupamento da filial
Local cEmpBak    	:= cEmpAnt
Local cFilBak    	:= cFilAnt
Local nEmpVal    	:= 0  // Valor total da empresa
Local nEmpSal    	:= 0  // Saldo total da empresa
Local nFilVal    	:= 0  // Valor total da empresa
Local nFilSal    	:= 0  // Saldo total da empresa
Local nTotMasc		:= 0      	// Tamanho total da mascara
Local nI := 0, nPos := 0	// Auxiliar
Local aNiveis		:= {}		// Array dos niveis
Local oSetPrint 	:= GetObjPrinter()
Local aAreaXX1   	:= XX1->( GetArea() )  	
Local aAreaXX2   	:= XX2->( GetArea() )
Local lCont         := .T.
Local nQuebra		:= 0
Local oTH           := TableHash():New("SE2")

dbSelectArea("SE2")
dbSetOrder(mv_par01)
dbClearFilter()

If MV_PAR07 == 2
	ApplyFilter("E2_MOEDA == '" + STR(MV_PAR06,1) + "'")
EndIF

dbGoTop()
                                    
nTotVal := 0                      
nTotSal := 0

cFilSE2 := xFilial("SE2")

If MV_PAR13 == 2 //Nao
	oSec3:Cell("cObservacao"):Disable()
EndIf

oSec3:Init()
While ( !Eof() )

	If MV_PAR16 == 1 // NAO
		cFilFilial := "SE2->E2_FILIAL == cFilSE2 "
	Else //SIM
		cFilFilial := SmFiltrFil(MV_PAR17, MV_PAR18, "SE2",,.F.)
	EndIf

	If  &cFilFilial .And.;
		SE2->E2_VENCREA >= mv_par04 .And. SE2->E2_VENCREA <= mv_par05 .And.;
		SE2->E2_EMISSAO >= mv_par02 .And. SE2->E2_EMISSAO <= mv_par03 .And.;
		SE2->E2_CODCAT >= mv_par09 .And. SE2->E2_CODCAT <= mv_par10 .And.;
		SE2->E2_FILORIG >= MV_PAR11 .And. SE2->E2_FILORIG <= MV_PAR12 .And.;
		SE2->E2_TIPO >= mv_par14 .And. SE2->E2_TIPO <= mv_par15 .And.;
	    SE2->E2_SALDO > 0 .And. ;	    
	    IIf(mv_par19 == 1, SE2->E2_TIPO < "B", SE2->E2_TIPO >= "B") //PA não deve ser impresso, pois já gerou mov. bancário

	    nMoeda := Max(Val(SE2->E2_MOEDA),1)
	    
	    
		If lCont
			If MV_PAR16 == 2 // SIM
		
				If cAgrEmp <> Left(SE2->E2_FILIAL,2)
					cAgrEmp 	:= Left(SE2->E2_FILIAL,2)
					cEmpAnt 	:= cAgrEmp //Altera empresa corrente 
					cAliasEsp	:= GetAliasEsp() //Variável Pública que conterá todas as tabelas específicas do First
					cAgrFil	  	:= ""
		
					If nQuebra > 0
						If !SE2->(EOF())
							oReport:EndPage()//Fim da Página
							oReport:SetStartPage(.T.)//Nova Página	
						EndIf
					EndIf
					
					nQuebra++
		
					oSec1:Init()
					oSec1:PrintLine()
					oSec1:Finish()
				EndIf
				
				If !Empty(Right(SE2->E2_FILIAL,2))
					If cAgrEmp+cAgrFil <> SE2->E2_FILIAL
						cAgrFil := Right(SE2->E2_FILIAL,2)
						cFilAnt := cEmpAnt+cAgrFil //Altera filial corrente 
						nPValor := 0
						nPSaldo := 0
						
						DbSelectArea("XX2")
						DbSetOrder(1)
						
						If DbSeek(SE2->E2_FILIAL)
							oSec2:Init()
							oSec2:PrintLine()
							oSec2:Finish()
						EndIf
					EndIf
					DbSelectArea("SE2")
				EndIf	
			EndIf
				    
			If mv_par08 == 1
				nPValor  :=  xMoeda(SmTitValor(oTH),nMoeda,MV_PAR06,dDataBase())
				nPSaldo  :=  xMoeda(SmTitSaldo(oTH),nMoeda,MV_PAR06,dDataBase())
			Else
				nPValor  :=  xMoeda(SmTitValor(oTH),nMoeda,MV_PAR06,oTH:Get("VENCREA"))
				nPSaldo  :=  xMoeda(SmTitSaldo(oTH),nMoeda,MV_PAR06,oTH:Get("VENCREA"))
			EndIf
		   
			/*If mv_par01 = 3 .and. cMascNat <> "0"
				If lPriVez
					cCodAnt := 	SE2->E2_CODCAT
					nTotMasc := 0
					For nI := 1 to len(cMascNat)
						nTotMasc += Val(Subs(cMascNat,nI,1))
						aadd(aNiveis,{Subs(SE2->E2_CODCAT,1,nTotMasc),0,0})
					Next nI
					lPriVez := .F.
				EndIf
				                          
				If cPCodCat <> SE2->E2_CODCAT
					// Imprimo ultimo nivel
					oSec6:Init()
					If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
						oSec6:lEnabled:=.F.
					EndIf
					oSec6:Cell("cTitulo"):SetValue("Total - " + Mascara(aNiveis[nPos,1],cMascNat))
					oSec6:Cell("cTotVal"):SetValue(aNiveis[nPos,2])
					oSec6:Cell("cTotSal"):SetValue(aNiveis[nPos,3])
					oSec6:PrintLine()
					oSec6:Finish()
					
					aNiveis[len(cMascNat),1] := SE2->E2_CODCAT // ultimo nivel eh completo
					aNiveis[len(cMascNat),2] := 0  
					aNiveis[len(cMascNat),3] := 0  
					nI := nTotMasc - Val(Right(cMascNat,1))
					Do While nI > 0
			   			nPos := ascan(aNiveis, {|x| x[1] = Subs(cPCodCat,1,nI)})
						If Subs(SE2->E2_CODCAT,1,nI) <> Subs(cPCodCat,1,nI)
							oSec6:Init()
							If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
								oSec6:lEnabled:=.F.
							EndIf
							oSec6:Cell("cTitulo"):SetValue("Total - " + Mascara(aNiveis[nPos,1],cMascNat))
							oSec6:Cell("cTotVal"):SetValue(aNiveis[nPos,2])
							oSec6:Cell("cTotSal"):SetValue(aNiveis[nPos,3])
							oSec6:PrintLine()
							oSec6:Finish()
							aNiveis[nPos,1] := Subs(SE2->E2_CODCAT,1,nI)
							aNiveis[nPos,2] := 0
							aNiveis[nPos,3] := 0
							nLin+=2
						EndIf
						nI := If(nPos>1,Len(aNiveis[nPos-1,1]),0)
					EndDo
					cPCodCat := 	SE2->E2_CODCAT
				EndIf
				For nI := 1 to len(cMascNat)
					aNiveis[nI,2] += nValor
					aNiveis[nI,3] += nSaldo
				Next nI
			EndIf*/
			oSec3:PrintLine()//imprime os titulos
			
			nTFValor += nPValor
			nTFSaldo += nPSaldo
			
			nTEValor += nPValor
			nTESaldo += nPSaldo
			
			If !Empty(cAgrFil)
				nFilVal += nPValor
				nFilSal += nPSaldo
			EndIf
		EndIf
	EndIf		
	dbSkip()
	
	If MV_PAR16 == 2 // SIM

		If !Empty(cAgrFil)
			If !Empty(nTFValor) .Or. !Empty(nTFSaldo)
				If SE2->(Eof()) .Or. (cAgrEmp+cAgrFil) <> SE2->E2_FILIAL 
					oSec4:Init()
					If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
						oSec4:lEnabled:=.F.
					EndIf
					oSec4:PrintLine()
					oSec4:Finish()
					
					nTFValor := 0
					nTFSaldo := 0 
				EndIf
			EndIf
		EndIf
		
		If (!Empty(nTEValor) .Or. !Empty(nTESaldo))
			If SE2->(Eof()) .Or. (cAgrEmp <> Left(SE2->E2_FILIAL,2))
				
				oSec5:Init()
				If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
					oSec5:lEnabled:=.F.
				EndIf
				oSec5:PrintLine()
				oSec5:Finish()
				
				nTFValor := 0
				nTFSaldo := 0 
				nTEValor := 0
				nTESaldo := 0 
			EndIf
		EndIf
	EndIf
EndDo
oSec3:Finish()
// Imprime ultimos totais dos niveis quando impressao for por natureza

/*If mv_par01 = 3 .and. cMascNat <> "0"
	
	nI := nTotMasc
	Do While nI > 0
		nPos := ascan(aNiveis, {|x| x[1] = Subs(cCodAnt,1,nI)})
		If Subs(SE2->E2_CODCAT,1,nI) <> Subs(cCodAnt,1,nI)
			oSec6:Init()
			If oReport:nDevice == 4 .And. !oReport:lEmptyLineExcel
				oSec6:lEnabled:=.F.
			EndIf
			oSec6:Cell("cTitulo"):SetValue("Total - " + Mascara(aNiveis[nPos,1],cMascNat))
			oSec6:Cell("cTotVal"):SetValue(aNiveis[nPos,2])
			oSec6:Cell("cTotSal"):SetValue(aNiveis[nPos,3])
			oSec6:PrintLine()
			oSec6:Finish()
			
			aNiveis[nPos,1] := Subs(SE2->E2_CODCAT,1,nI)
			aNiveis[nPos,2] := 0
			aNiveis[nPos,3] := 0
		EndIf
		nI := If(nPos>1,Len(aNiveis[nPos-1,1]),0)
	EndDo
EndIf*/

Roda()

// Restaura o cEmpAnt e cFilAnt
cEmpAnt 	:= cEmpBak
cFilAnt 	:= cFilBak
cAliasEsp 	:= GetAliasEsp() //Variável Pública que conterá todas as tabelas específicas do First	

RestArea( aAreaXX1 )
RestArea( aAreaXX2 )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ C050IMP  ³ Autor ³ Wanderley Goncalves   ³ Data ³21.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio Titulos a Pagar                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function  C050IMP()

Local nLin 			:= 80             
Local nValor, nSaldo, nMoeda, nTotVal, nTotSal
Local lPriVez 		:= .T. 		// Primeira passagem pelo while
Local cMascNat 		:= GetMv("MV_MASCNAT")
Local cFilFilial 	:= "" // Filtro da filial 
Local cAgrEmp    	:= "" // Agrupamento da empresa
Local cAgrFil    	:= "" // Agrupamento da filial
Local cEmpBak    	:= cEmpAnt
Local cFilBak    	:= cFilAnt
Local nEmpVal    	:= 0  // Valor total da empresa
Local nEmpSal    	:= 0  // Saldo total da empresa
Local nFilVal    	:= 0  // Valor total da empresa
Local nFilSal    	:= 0  // Saldo total da empresa
Local nTotMasc		:= 0      	// Tamanho total da mascara
Local nI := 0, nPos := 0	// Auxiliar
Local aNiveis		:= {}		// Array dos niveis
Local oSetPrint 	:= GetObjPrinter()
Local aAreaXX1   	:= XX1->( GetArea() )  	
Local aAreaXX2   	:= XX2->( GetArea() )
Local lCont         := .T.
Local oTH           := TableHash():New("SE2")

//Numero Nome                                      Categoria    Emissao    Vencto.   Vencto.Real             Valor             Saldo  
//XXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX  XXXXXXXXXX  99/99/9999 99/99/9999 99/99/9999  99,999,999,999.99 99,999,999,999.99

dbSelectArea("SE2")
dbSetOrder(mv_par01)
dbClearFilter()
If MV_PAR07 == 2
	ApplyFilter("E2_MOEDA == '" + STR(MV_PAR06,1) + "'")
EndIF
dbGoTop()

oSetPrint:SendPrtInfo()
                                    
nTotVal := 0                      
nTotSal := 0

cFilSE2 := xFilial("SE2")
While ( !Eof() )

	If MV_PAR16 == 1 // NAO
		cFilFilial := "SE2->E2_FILIAL == cFilSE2 "
	Else //SIM
		cFilFilial := "SE2->E2_FILIAL >= MV_PAR17 .And. SE2->E2_FILIAL <= MV_PAR18"
	EndIf

	If  &cFilFilial .And.;
		SE2->E2_VENCREA >= mv_par04 .And. SE2->E2_VENCREA <= mv_par05 .And.;
		SE2->E2_EMISSAO >= mv_par02 .And. SE2->E2_EMISSAO <= mv_par03 .And.;
		SE2->E2_CODCAT >= mv_par09 .And. SE2->E2_CODCAT <= mv_par10 .And.;
		SE2->E2_FILORIG >= MV_PAR11 .And. SE2->E2_FILORIG <= MV_PAR12 .And.;
		SE2->E2_TIPO >= mv_par14 .And. SE2->E2_TIPO <= mv_par15 .And.;
	    SE2->E2_SALDO > 0 .And. ;
	    IIf(mv_par19 == 1, SE2->E2_TIPO < "B", SE2->E2_TIPO >= "B") //PA não deve ser impresso, pois já gerou mov. bancário

	    nMoeda := Max(Val(SE2->E2_MOEDA),1)
	    
		
		If lCont
			If nLin > 56
				If nLin < 80
					Roda()
				EndIf
				If MV_PAR13 == 1 //Sim
					nLin := Cabec(,STR0020,STR0023,"SM1C050")+1 //"Numero Nome                                      Categoria    Emissao    Vencto.   Vencto.Real             Valor             Saldo" //" Observação"
				Else // No
					nLin := Cabec(,STR0020,"","SM1C050")+1 //"Numero Nome                                      Categoria    Emissao    Vencto.   Vencto.Real             Valor             Saldo"
				EndIf
		    EndIf
	
			If MV_PAR16 == 2 // SIM
	
				If !Empty(cAgrEmp)    	
					If SE2->(!Eof()) .And. (cAgrEmp <> Left(SE2->E2_FILIAL,2))
						If MV_PAR13 == 1 //Sim
							nLin := Cabec(,STR0020,STR0023,"SM1C050")+1 //"Numero Nome                                      Categoria    Emissao    Vencto.   Vencto.Real             Valor             Saldo" //" Observação"
						Else // Não
							nLin := Cabec(,STR0020,"","SM1C050")+1 //"Numero Nome                                      Categoria    Emissao    Vencto.   Vencto.Real             Valor             Saldo"
						EndIf						
					EndIf
				EndIf
		
				If cAgrEmp <> Left(SE2->E2_FILIAL,2)
					cAgrEmp 	:= Left(SE2->E2_FILIAL,2)
					cEmpAnt 	:= cAgrEmp //Altera empresa corrente 
					cAliasEsp	:= GetAliasEsp() //Variável Pública que conterá todas as tabelas específicas do First
					nEmpVal 	:= 0
					nEmpSal 	:= 0
					cAgrFil	  	:= ""
		
					@ nLin,001 PSay STR0026 + cAgrEmp + "-" + Posicione("XX1", 1, Left(SE2->E2_FILIAL,2), "XX1_DESC")
					nLin++
				EndIf
				
				If !Empty(Right(SE2->E2_FILIAL,2))
					If cAgrEmp+cAgrFil <> SE2->E2_FILIAL
						cAgrFil := Right(SE2->E2_FILIAL,2)
						cFilAnt := cEmpAnt+cAgrFil //Altera filial corrente 
						nFilVal := 0
						nFilSal := 0
						DbSelectArea("XX2")
						DbSetOrder(1)
						
						If DbSeek(SE2->E2_FILIAL)
							@ nLin,004 PSay STR0027 + cAgrFil + "-" + XX2_DSCFIL
						EndIf
						nLin++
					EndIf
					DbSelectArea("SE2")
				EndIf	
			EndIf
				    
			If mv_par08 == 1
				nValor  :=  xMoeda(SmTitValor(oTH),nMoeda,MV_PAR06,dDataBase())
				nSaldo  :=  xMoeda(SmTitSaldo(oTH),nMoeda,MV_PAR06,dDataBase())
			Else
				nValor  :=  xMoeda(SmTitValor(oTH),nMoeda,MV_PAR06,oTH:Get("VENCREA"))
				nSaldo  :=  xMoeda(SmTitSaldo(oTH),nMoeda,MV_PAR06,oTH:Get("VENCREA"))
			EndIf
		   
			/*If mv_par01 = 3 .and. cMascNat <> "0"
				If lPriVez
					cCodAnt := 	SE2->E2_CODCAT
					nTotMasc := 0
					For nI := 1 to len(cMascNat)
						nTotMasc += Val(Subs(cMascNat,nI,1))
						aadd(aNiveis,{Subs(SE2->E2_CODCAT,1,nTotMasc),0,0})
					Next nI
					lPriVez := .F.
				EndIf
				                          
				If cCodAnt <> SE2->E2_CODCAT
					// Imprimo ultimo nivel
					@ nlin, 001 PSay "Total - " + Mascara(aNiveis[len(cMascNat),1],cMascNat)
					@ nlin, 135 PSay Transform(aNiveis[len(cMascNat),2],"@E 99,999,999,999.99")
					@ nlin, 158 PSay Transform(aNiveis[len(cMascNat),3],"@E 99,999,999,999.99")
					nLin+=2
					aNiveis[len(cMascNat),1] := SE2->E2_CODCAT // ultimo nivel eh completo
					aNiveis[len(cMascNat),2] := 0  
					aNiveis[len(cMascNat),3] := 0  
					nI := nTotMasc - Val(Right(cMascNat,1))
					Do While nI > 0
			   			nPos := ascan(aNiveis, {|x| x[1] = Subs(cCodAnt,1,nI)})
						If Subs(SE2->E2_CODCAT,1,nI) <> Subs(cCodAnt,1,nI)
							If nLin > 60
								nLin := Cabec(,STR0020,"","SM1C050")+1 //"Numero Nome                                      Categoria    Emissao    Vencto.   Vencto.Real             Valor             Saldo"
		    				EndIf
							@ nLin, 001 PSay "Total - " + Mascara(aNiveis[nPos,1],cMascNat)
							@ nLin, 135 PSay Transform(aNiveis[nPos,2],"@E 99,999,999,999.99")
							@ nLin, 158 PSay Transform(aNiveis[nPos,3],"@E 99,999,999,999.99")
							aNiveis[nPos,1] := Subs(SE2->E2_CODCAT,1,nI)
							aNiveis[nPos,2] := 0
							aNiveis[nPos,3] := 0
							nLin+=2
						EndIf
						nI := If(nPos>1,Len(aNiveis[nPos-1,1]),0)
					EndDo
					cCodAnt := 	SE2->E2_CODCAT
				EndIf
				For nI := 1 to len(cMascNat)
					aNiveis[nI,2] += nValor
					aNiveis[nI,3] += nSaldo
				Next nI
			EndIf*/
		
			@ nLin,001 PSay SE2->E2_NUM
			@ nLin,014 PSay SE2->E2_PARCELA
			@ nLin,019 PSay SE2->E2_TIPO
			@ nLin,026 PSay SE2->E2_NOME
			@ nLin,071 PSay Mascara(SE2->E2_CODCAT,cMascNat)
			@ nLin,096 PSay SE2->E2_EMISSAO
			@ nLin,109 PSay SE2->E2_VENCTO
			@ nLin,122 PSay SE2->E2_VENCREA
			@ nLin,135 PSay Transform(nValor,"@E 99,999,999,999.99")
			@ nLin,158 PSay Transform(nSaldo,"@E 99,999,999,999.99")
			@ nLin,181 PSay SE2->E2_FILORIG
			nTotVal += nValor
			nTotSal += nSaldo                                       
		    
			nEmpVal += nValor
			nEmpSal += nSaldo
			
			If !Empty(cAgrFil)
				nFilVal += nValor
				nFilSal += nSaldo
			EndIf
			
			nLin++
	
			If MV_PAR13 == 1 .and. SE2->( FieldPos('E2_OBSERV')) > 0	//Sim
				PrintObs(@nLin)			
			EndIf		
		EndIf
	EndIf		
	dbSkip()
	
	If MV_PAR16 == 2 // SIM

		If !Empty(cAgrFil)
			If !Empty(nFilVal) .Or. !Empty(nFilSal)
				If SE2->(Eof()) .Or. (cAgrEmp+cAgrFil) <> SE2->E2_FILIAL 
					@ nLin,004 PSay STR0024 + cAgrFil 
					@ nLin,135 PSay Transform(nFilVal,"@E 99,999,999,999.99")
					@ nLin,158 PSay Transform(nFilSal,"@E 99,999,999,999.99")
					nLin++
					nLin++
					nFilVal := 0
					nFilSal := 0
				EndIf
			EndIf
		EndIf
	
		If !Empty(nEmpVal) .Or. !Empty(nEmpSal)
			If SE2->(Eof())  .Or. (cAgrEmp <> Left(SE2->E2_FILIAL,2))
				@ nLin,001 PSay STR0025 + cAgrEmp
				@ nLin,135 PSay Transform(nEmpVal,"@E 99,999,999,999.99")
				@ nLin,158 PSay Transform(nEmpSal,"@E 99,999,999,999.99")
				nLin++
				nEmpVal := 0
				nEmpSal := 0 
			EndIf
		EndIf
	EndIf
EndDo
                         
// Imprime ultimos totais dos niveis quando impressao for por natureza

/*If mv_par01 = 3 .and. cMascNat <> "0"
	
	nI := nTotMasc
	Do While nI > 0
		nPos := ascan(aNiveis, {|x| x[1] = Subs(cCodAnt,1,nI)})
		If Subs(SE2->E2_CODCAT,1,nI) <> Subs(cCodAnt,1,nI)
			If nLin > 60
				nLin := Cabec(,STR0020,"","SM1C050")+1 //"Numero Nome                                      Categoria    Emissao    Vencto.   Vencto.Real             Valor             Saldo"
    		EndIf
			@ nLin, 001 PSay "Total - " + Mascara(aNiveis[nPos,1],cMascNat)
			@ nLin, 135 PSay Transform(aNiveis[nPos,2],"@E 99,999,999,999.99")
			@ nLin, 158 PSay Transform(aNiveis[nPos,3],"@E 99,999,999,999.99")
			aNiveis[nPos,1] := Subs(SE2->E2_CODCAT,1,nI)
			aNiveis[nPos,2] := 0
			aNiveis[nPos,3] := 0
			nLin+=2
		EndIf
		nI := If(nPos>1,Len(aNiveis[nPos-1,1]),0)
	EndDo
EndIf*/

nLin++
@ nLin,001 PSay STR0022 // "Total Geral....."
@ nLin,135 PSay Transform(nTotVal,"@E 99,999,999,999.99")
@ nLin,158 PSay Transform(nTotSal,"@E 99,999,999,999.99")

Roda()
// Restaura o cEmpAnt e cFilAnt
cEmpAnt 	:= cEmpBak
cFilAnt 	:= cFilBak
cAliasEsp 	:= GetAliasEsp() //Variável Pública que conterá todas as tabelas específicas do First	

RestArea( aAreaXX1 )
RestArea( aAreaXX2 )

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PrintObs ³ Autor ³ Wilson Jorge Tedokon  ³ Data ³10.11.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime a observacao                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PrintObs(nLin)			
Local aObs       := {}
Local aObsPrint  := {}
Local nI         := 0
Local nIni       := 0
Local nFim       := 0
Local nTam       := 0
      
If !Empty(SE2->E2_OBSERV)

	If CRLF $ SE2->E2_OBSERV
		aObs := StrtoKArr(SE2->E2_OBSERV, CRLF)
	Else
		aAdd(aObs, SE2->E2_OBSERV)
	EndIf
	
	For nI := 1 to Len(aObs)
		If Len(aObs[nI]) <= 210
			aAdd(aObsPrint, aObs[nI])
		Else
			nIni := 1
			nFim := 210
			nTam := 210

			While nIni <> nFim   
			    If ' ' $ SubStr(aObs[nI],nIni, nFim)
					If SubStr(aObs[nI],nFim, 1) == ' '
						nTam := nFim - nIni
						aAdd(aObsPrint, SubStr(aObs[nI], nIni, nTam))
						
						If Len(aObs[nI]) > nFim
							nIni := nFim
							nFim += 210
							
							If Len(aObs[nI]) < nFim
							
								nTam := Len(aObs[nI]) - nIni
								aAdd(aObsPrint, SubStr(aObs[nI], nIni, nTam))
								
								nIni := nFim	
							EndIf
						Else
							nIni := nFim	
						EndIf
						
					EndIf
	
					If Len(aObs[nI]) > nFim
						nFim--
					EndIf
				Else 
					nTam := nFim + 1 - nIni
					aAdd(aObsPrint, SubStr(aObs[nI], nIni, nTam))

					If Len(aObs[nI]) > nFim
						nIni := nFim
						nFim += 210
						
						If Len(aObs[nI]) < nFim
						
							nTam := Len(aObs[nI]) + 1 - nIni
							aAdd(aObsPrint, SubStr(aObs[nI], nIni, nTam))
							nIni := nFim	
							
						EndIf
					Else
						nIni := nFim	
					EndIf
				EndIf	

			EndDo
			
		EndIf
	Next nI
	
	For nI := 1 to Len(aObsPrint)
		If nLin > 60
			If MV_PAR13 == 1 //Sim
				nLin := Cabec(,STR0020,STR0023,"SM1C050")+1 //"Numero Nome                                      Categoria    Emissao    Vencto.   Vencto.Real             Valor             Saldo" //" Observação"
			Else // No
				nLin := Cabec(,STR0020,"","SM1C050")+1 //"Numero Nome                                      Categoria    Emissao    Vencto.   Vencto.Real             Valor             Saldo"
			EndIf
	    EndIf
	    
   		@ nLin,001 PSay aObsPrint[nI]
        nLin++
	Next nI
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³getName   ºAutor  ³Guilherme Spadaccia º Data ³  16/02/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescrição ³Atualiza o nome da filial conforme o registro posicionado   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GetName(nEmpFil)
Local cRet       := ""
Local cAgrEmp    := ""
Local cAgrFil    := ""
Local aAreaXX1   := XX1->( GetArea() )
Local aAreaXX2   := XX2->( GetArea() )

If nEmpFil == 1
	DbSelectArea("XX1")
	DbSetOrder(1)
	If DbSeek(Left(SE2->E2_FILIAL,2))
		cAgrEmp := Left(SE2->E2_FILIAL,2)
		cRet    := cAgrEmp + "-" + XX1_DESC
	EndIf
Else
	DbSelectArea("XX2")
	DbSetOrder(1)
	If DbSeek(SE2->E2_FILIAL)
		cAgrFil :=  Right(SE2->E2_FILIAL,2)
		cRet    :=  cAgrFil +"-"+XX2_DSCFIL
	EndIf
EndIf

cPCodFil := Right(SE2->E2_FILIAL,2)
cPCodEmp := Left(SE2->E2_FILIAL,2)
	
RestArea( aAreaXX2 )
RestArea( aAreaXX1 )

Return cRet