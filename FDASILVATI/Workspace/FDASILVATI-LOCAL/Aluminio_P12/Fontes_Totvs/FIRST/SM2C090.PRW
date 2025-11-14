#INCLUDE "smimprnf.ch"
#Include "Protheus.ch"
#include "sm_relat.ch"   //nao retirar

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM2C090  ³ Autor ³ Daniel A. Matos       ³ Data ³32/07/08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Pedido de Compra (Configurador)               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function SM2C090(cAlias, nReg ,cLayOut)

Local lContinua := .T.                                  
Local aArea		:= GetArea()
Local aAreaSA1	:= SA1->(GetArea())
Local aAreaSB1	:= SB1->(GetArea())
Local aAreaSF1	:= SF1->(GetArea())
Local aAreaSF2	:= SF2->(GetArea())
Local aAreaSD1	:= SD1->(GetArea())
Local aAreaSD2	:= SD2->(GetArea())
Local aAreaSEA	:= SEA->(GetArea())
Local aAreaSE1	:= SE1->(GetArea())
Local aAreaSE2	:= SE2->(GetArea())
Local aAreaSE6	:= SE6->(GetArea())
Local aAreaSC5	:= SC5->(GetArea())
Local aAreaSC6	:= SC6->(GetArea())
Local aAreaSA2	:= SA2->(GetArea())
Local aPerg := {}
Private oSetPrint

DEFAULT cLayOut := ""

Aadd(aPerg,{"M4C110","01","Do Pedido          ?","¨De Pedido         ?","From Order         ?","mv_ch1","C",6,0,0,"G"," ","mv_par01"," "," "," ","000001"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M4C110","02","At‚ o Pedido       ?","¨A  Pedido         ?","To Order           ?","mv_ch2","C",6,0,0,"G"," ","mv_par02"," "," "," ","999999"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M4C110","03","A partir da Data   ?","¨De Fecha          ?","From Date          ?","mv_ch3","D",8,0,0,"G"," ","mv_par03"," "," "," ","'01/01/02'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M4C110","04","At‚ a Data         ?","¨A  Fecha          ?","To Date            ?","mv_ch4","D",0,0,0,"G"," ","mv_par04"," "," "," ","'31/12/05'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M4C110","05","Imprime Pedidos    ?","¨Imprime Pedidos   ?","Print Orders       ?","mv_ch5","N",1,0,4,"C"," ","mv_par05","Pendentes","Pendiente","Pending"," "," ","Atend. Parcial","Atend. Parcial","Attend. Partial"," "," ","Atendido","Atendido","Attended"," "," ","Todos","Todos","All"," "," "," "," "," "," "," "})
Aadd(aPerg,{"M4C110","06","Modelo Pedido      ?","Modelo Pedido		 ?","Modelo Pedido   	?","mv_ch6","C",3,0,0,"G"," ","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SAD"})
If cPaisLoc != "BRA"
   Aadd(aPerg,{"M4C110","07","Qual moeda         ?","¨Cual moneda       ?","Which currency     ?","mv_ch7","N",1,0,1,"C"," ","mv_par07","","","",'&GetMv("MV_MOEDA1")',"","","","",'&GetMv("MV_MOEDA2")',"","","","",'&GetMv("MV_MOEDA3")',"","","","",'&GetMv("MV_MOEDA4")',"","","","",'&GetMv("MV_MOEDA5")',""})
   Aadd(aPerg,{"M4C110","08","Outras moedas      ?","Otras monedas      ?","Other currencies   ?","mv_ch8","N",1,0,1,"C"," ","mv_par08","Converter","Convertir","Convert"," "," ","Nao Imprimir","No Imprimir","Do Not Print"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
EndIf
		
CreateSX1(aPerg)

Pergunte("M4C110",.F.)

oSetPrint:=SetPrint("SM4C110",STR0001,"M4C110",132,.F.,.T.,,.T.) //"Impressao da Nota Fiscal"
	
SetDefault()

RptStatus({|lEnd| NFIMPRESS(@lEnd)},STR0001) //"Impressao da Nota Fiscal"
	
EndPrint()
	
RestArea(aAreaSA2)
RestArea(aAreaSF1)
RestArea(aAreaSF2)
RestArea(aAreaSD1)
RestArea(aAreaSD2)
RestArea(aAreaSA1)
RestArea(aAreaSB1)
RestArea(aAreaSEA)
RestArea(aAreaSE1)
RestArea(aAreaSE2)
RestArea(aAreaSE6)
RestArea(aAreaSC5)
RestArea(aAreaSC6)
RestArea(aArea)

Return( NIL )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ NFIMPRESS ³ Autor ³ Daniel Matos         ³ Data ³23/07/08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao das Notas Fiscais                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function  NFIMPRESS(lEnd)

Local oSetPrint	:= GetObjPrinter()
Local lContinua := .T.
Local aFilEnt := {}
Local aFilCob := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seta as configuracoes da impressora                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSetPrint:SendPrtInfo()

DbSelectArea("SC7")
DbSetOrder(1)
DbSeek(xFilial("SC7")+mv_par01,.t.)

SetRegua(RecCount())

oSetPrint:SendPrtInfo()

While		SC7->(!Eof()) .And. ;
				lContinua .And. ;
				SC7->C7_FILIAL == xFilial("SC7") .And. ;
				SC7->C7_NUMPED >= mv_par01 .And. SC7->C7_NUMPED <= mv_par02				

	IncRegua()	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Filtra Data de Emissao             			        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (SC7->C7_EMISSAO < mv_par03) .Or. (SC7->C7_EMISSAO > mv_par04)
		SC7->(DbSkip())
		Loop
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Filtra Status do Pedido de Compra					      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SC7->C7_STATUS <> AllTrim(Str(mv_par05)) .And. mv_par05 <> 4
		SC7->(DbSkip())
		Loop
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Filtra pela moeda                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPaisLoc != "BRA"
       nMoeda := Max(Val(SC7->C7_MOEDA),1)
       If mv_par08 == 2
          If nMoeda != mv_par07
             SC7->(dbSkip())
             Loop
          EndIf
       EndIf       
	Endif
	
	If lEnd
		@ 00,01 PSAY STR0002 //"** CANCELADO PELO OPERADOR **"
		lContinua := .F.
		Exit
	EndIf
	
	aFilEnt:=FWFilManut(SC7->C7_FILENT)
	aFilCob:=FWFilManut(SC7->C7_FILCOB)	

	lContinua:=Impr_NotaFiscal("SC7", SC7->C7_NUMPED, Mv_Par06, aFilEnt, aFilCob)
	
	SC7->(dbSkip())

EndDo

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Impr_NotaFiscalºAutor ³Daniel Matos     º Data ³ 23/07/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Impressao de Nota Fiscal Entrada ou Saida                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Impr_NotaFiscal(cAlias, cChave, cCodLayout, aFilEnt, aFilCob)
            
Local aPrint := {{},{},{}}
Local nLinPag, nLinDet, nMaxPag
Local aDupl     
Local aCFOP

Local cAliasDet := "SC8"

Local bChave := {||SC7->C7_NUMPED}
									 
Local bCondic := {||SC7->(!Eof() .And. SC7->C7_FILIAL+SC7->C7_NUMPED == xFilial("SC8")+SC8->C8_NUMPED)}	

Local bAvancReg := {||SC8->(dbSkip())}

/*
Local bPos_SF4 :=  {||	dbSelectArea(cAliasDet),;
								dbSeek(xFilial(cAliasDet)+Eval(bChave)),;
								SF4->(dbSeek(xFilial(cAliasDet)+SC6->C6_TES)),;
								dbSelectArea(cAlias) }
*/

Local bProcCab		:= {||.T./*aDupl := LerDupl(), If(Empty(aDupl),.T.,CargaDup(aPrint, aDupl, aLayout))*/}
Local bProcDet		:= {||.T./*LerNCM(SC6->C6_CODPROD, aNCM)*/}
Local bProcRoda	:= {||/*If(!Empty(aNcm),CargaNCM(aPrint, aNCM, aLayout),.T.)*/.T.}

Local lContinua:=.T.

Private aNCM := {}
Private aCadFil := FWFilManut( cFilAnt )
Private cCFOPNF := ""  // Codigo da CFOP
Private cCFOPNFd := "" // Descricao da CFOP
Private bCFOPItm := {||"9999"}
Private aValTotProd := {} //Valor Total de produtos
Private aValTotServ := {} //Valor Total de serviços
Private cCLFISCAL := ""  // Codigo da Classificação Fiscal do Produto
Private cCodNCM := ""
Private cObsIte := ""
PRIVATE nFormato   :=oSetPrint:NFORMATO
PRIVATE cEnderEnt  := ""
PRIVATE cBairroEnt := ""
PRIVATE	cCidEnt    := ""
PRIVATE	cEstadoEnt := ""
PRIVATE	cCEPEnt    := ""
PRIVATE	cEnderCob  := ""
PRIVATE	cBairroCob := ""
PRIVATE	cCidCob    := ""
PRIVATE	cEstadoCob := ""
PRIVATE cCEPCob    := ""

If SAD->(dbSeek(xFilial("SAD")+cCodLayout))

	If !Empty(SC7->C7_FILENT)
		cEnderEnt  := aFilEnt[3,1,3]
		cBairroEnt := aFilEnt[3,1,9]
		cCidEnt    := aFilEnt[3,1,7]
		cEstadoEnt := aFilEnt[3,1,8]
		cCEPEnt    := aFilEnt[3,1,10]
	EndIf
	If !Empty(SC7->C7_FILCOB)
		cEnderCob  := aFilCob[3,1,3]
		cBairroCob := aFilEnt[3,1,9]
		cCidCob    := aFilCob[3,1,7]
		cEstadoCob := aFilCob[3,1,8]
		cCEPCob    := aFilCob[3,1,10]
	EndIf

	nLinPag := SAD->AD_NROLIN
	nLinDet := SAD->AD_LINDET
	nMaxPag := SAD->AD_LINPAG

	aLayout	:=	Car_Layout(cCodLayout)

	ImprCabItem(aPrint, cChave, cAlias, cAliasDet, bChave, bCondic, bAvancReg, aLayout, /*bPos_SF4*/, bProcCab, bProcDet, bProcRoda, nLinDet, nMaxPag)
    
    //Imprime_Rel(aPrint, nLinPag)
	Imp_Rel_Pag(aPrint, nLinPag)
Else
	lContinua:=.F.
	MsgStop(STR0003)	 //"Layout de impressao nao localizado."
EndIf	

Return(lContinua)