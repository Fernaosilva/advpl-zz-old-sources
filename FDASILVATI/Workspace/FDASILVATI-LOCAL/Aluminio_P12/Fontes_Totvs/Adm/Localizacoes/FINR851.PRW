#include "FINR851.CH"
#include "SIGAWIN.CH"

#DEFINE _FORNECE  1
#DEFINE _LOJA     2
#DEFINE _VALOR    3
#DEFINE _MOEDA    4
#DEFINE _SALDO    5
#DEFINE _SALDO1   6
#DEFINE _EMISSAO  7
#DEFINE _VENCTO   8
#DEFINE _PREFIXO  9
#DEFINE _NUM     10
#DEFINE _PARCELA 11
#DEFINE _TIPO    12
#DEFINE _RECNO   13
#DEFINE _RETIVA  14
#DEFINE _RETIB   15
#DEFINE _NOME    16
#DEFINE _JUROS   17
#DEFINE _DESCONT 18
#DEFINE _NATUREZ 19
#DEFINE _ABATIM  20
#DEFINE _PAGAR   21
#DEFINE _MULTA   22
#DEFINE _RETIRIC 23
#DEFINE _RETSUSS 24
#DEFINE _RETSLI  25 
#DEFINE _RETISI  28


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFINR851   บAutor  ณMicrosiga           บ Data ณ  08/25/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Relatorio de Pre-Ordem de Pago  							  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Finr851()

Local oReport

Private lMsfil := .F.
Private nTotBSUSS	:= 0   
Private nLimiteSUSS := 0

DbSelectArea("SD1")
DbSelectArea("SF1")
DbSelectArea("SE2")

lMsfil := SF1->(FieldPos("F1_MSFIL")) > 0 .And. SD1->(FieldPos("D1_MSFIL")) > 0 .AND. SE2->(FieldPos("E2_MSFIL")) > 0;
						.And. !Empty(xFilial("SF1")) .And. Empty(xFilial("SE2"))

F851RHelp()

dbSelectArea("SX1")
SX1->(dbSetOrder(1))

If !SX1->(dbSeek(Pad("FIP851",Len(SX1->X1_GRUPO))))
	Help(" ",1,"F851DCPRE")
	Return
EndIf

If FindFunction("TRepInUse") .And. TRepInUse()
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณInterface de impressao                                                  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	oReport	:= ReportDef()
	oReport:PrintDialog()
EndIf

If Select("TRB") > 0
	DbSelectArea("TRB")
	DbCloseArea()
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFINR851   บAutor  ณMicrosiga           บ Data ณ  08/25/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Relatorio de Pre-Ordem de Pago - Definicao do Relatorio	  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ReportDef() 

Local oReport,oSection1,oSection2
Local cReport := "FINR851"
Local cTitulo := OemToAnsi(STR0001)
Local cDescri := OemToAnsi(STR0025) 

oReport  := TReport():New( cReport, STR0025, "FIP851" , { |oReport| ReportPrint( oReport, "SE2" ) }, cDescri )

oSection1 := TRSection():New( oReport,STR0002, {"SA2"}, )

TRCell():New( oSection1, "FJK_PREOP"	,"FJK",STR0003,/*Picture*/,TamSx3("FJK_PREOP")[1]+5,/*lPixel*/,)
TRCell():New( oSection1, "A2_COD" 		,"SA2",/*X3Titulo*/	,/*Picture*/,,/*lPixel*/,)
TRCell():New( oSection1, "A2_LOJA"		,"SA2",/*X3Titulo*/	,/*Picture*/,/*Tamanho*/,/*lPixel*/,)	
TRCell():New( oSection1, "A2_NOME"		,"SA2",STR0004/*X3Titulo*/	,/*Picture*/,20/*Tamanho*/,/*lPixel*/,) 
TRCell():New( oSection1, "STATUS" 		,"",STR0005	,"@!",25,/*lPixel*/,)
TRCell():New( oSection1, "VLRPRE"	,"",STR0006,PesqPict("SE2","E2_VALOR")/*Picture*/,18/*Tamanho*/,/*lPixel*/,,"RIGHT")
TRCell():New( oSection1, "QTD" 			,"",STR0007,/*Picture*/,8/*Tamanho*/,/*lPixel*/,)
TRCell():New( oSection1, "NVALGN"	,"",STR0008,PesqPict("SE2","E2_VALOR")/*Picture*/,13/*Tamanho*/,/*lPixel*/,,"RIGHT") 
TRCell():New( oSection1, "NVALIV"	,"",STR0009,PesqPict("SE2","E2_VALOR")/*Picture*/,13/*Tamanho*/,/*lPixel*/,,"RIGHT") 
TRCell():New( oSection1, "NVALIB"	,"",STR0010,PesqPict("SE2","E2_VALOR")/*Picture*/,13/*Tamanho*/,/*lPixel*/,,"RIGHT") 
TRCell():New( oSection1, "NVALSU"	,"",STR0011,PesqPict("SE2","E2_VALOR")/*Picture*/,13/*Tamanho*/,/*lPixel*/,,"RIGHT") 
TRCell():New( oSection1, "NVALSL"	,"",STR0012,PesqPict("SE2","E2_VALOR")/*Picture*/,13/*Tamanho*/,/*lPixel*/,,"RIGHT") 
TRCell():New( oSection1, "NVALIS"	,"",STR0013,PesqPict("SE2","E2_VALOR")/*Picture*/,13/*Tamanho*/,/*lPixel*/,,"RIGHT") 

oSection1:SetNofilter({"SA2"})
oSection1:SetNofilter({"FJK"})

oReport:AddHeaderPage(oSection1) 
oSection1:lHeaderPage := .T.

oSection1:nLinesBefore := 2
                                                                                                            
oSection2 := TRSection():New( oSection1,"Itens Pre-Ordem", {"SE2"} )                                           
TRCell():New( oSection2, "A2_COD" 	,"SA2",/*X3Titulo*/	,/*Picture*/,/*Tamanho*/,/*lPixel*/,)
TRCell():New( oSection2, "A2_LOJA"	,"SA2",/*X3Titulo*/	,/*Picture*/,/*Tamanho*/,/*lPixel*/,)
TRCell():New( oSection2, "E2_PREFIXO" 	,"SE2",/*X3Titulo*/	,/*Picture*/,/*Tamanho*/,/*lPixel*/,)
TRCell():New( oSection2, "E2_NUM" 	,"SE2",/*X3Titulo*/	,/*Picture*/,/*Tamanho*/,/*lPixel*/,)
TRCell():New( oSection2, "E2_PARCELA" 	,"SE2",/*X3Titulo*/	,/*Picture*//*Tamanho*/,/*lPixel*/,)
TRCell():New( oSection2, "E2_TIPO"		,"SE2",/*X3Titulo*/	,/*Picture*/,/*Tamanho*/,/*lPixel*/,)
TRCell():New( oSection2, "E2_EMISSAO"	,"SE2",/*X3Titulo*/	,/*Picture*/,/*Tamanho*/,/*lPixel*/,)
TRCell():New( oSection2, "E2_VENCTO"	,"SE2",/*X3Titulo*/	,/*Picture*/,/*Tamanho*/,/*lPixel*/,)
TRCell():New( oSection2, "VLORIG"	,"SE2",STR0014+" "+STR0015,PesqPict("SE2","E2_VALOR"),13/*Tamanho*/,/*lPixel*/,,"RIGHT")
TRCell():New( oSection2, "E2_MOEDA"	,"SE2",/*X3Titulo*/	,/*Picture*/,/*Tamanho*/,/*lPixel*/,)
TRCell():New( oSection2, "VLMOED"	,"SE2",STR0014,PesqPict("SE2","E2_VALOR"),13,/*lPixel*/,,"RIGHT")  

oSection2:SetNofilter({"SE2"}) 

oSection2:nLinesBefore := 0 
   
oSection1:SetEdit(.F.)
oSection2:SetEdit(.F.)

Return oReport

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFINR851   บAutor  ณMicrosiga           บ Data ณ  08/25/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Relatorio de Pre-Ordem de Pago - Impressao				  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ReportPrint( oReport )
Local nP:=1
Local nIndex
Local lQuery	:=	.F.
Local cAliasFJK := ""
Local cAliasFJL := ""
Local cStatus	:= "" 
Local nRecnoSE2 := 0                   
Local aDados	 := {}
Local aPreOrd	 := {}
Local aTitulos := {}
Local lEfetiv	 := .F.
Local nImposto := 0
Local nOldIva	 := 0
Local nValPag	 := 0

Local oSection1 := oReport:Section(1)
Local oSection2 := oSection1:Section(1) 

//Declaracao de variaveis Multimoeda
Local cMoedaTx,nA,nC	:=	MoedFin()

Private cOrdPago	:= ""
Private lCalcRet	:= .F.      
Private nDecs
Private nCondAgr	:=	1
Private nMoeda		:= 1 
Private aSE2		:=	{}
Private aRecnoSE2	:=	{}
Private aTxMoedas	:=	{}
Private nMoedaCor	:=	1
Private lRetPA	:=	(GetNewPar("MV_RETPA","N") == "S")
Private aRetIvAcm	:= Array(3)

If !Empty(oReport:uParam)
	Pergunte(oReport:uParam,.F.)
EndIf	
oReport:SetTitle(OemToAnsi(STR0001))

//Inicializar Array com as cotacoes e Nomes de Moedas segundo o arquivo SM2
Aadd(aTxMoedas,{"",1,PesqPict("SM2","M2_MOEDA1")})
For nA	:=	2	To nC
	cMoedaTx	:=	Str(nA,IIf(nA <= 9,1,2))
	If !Empty(GetMv("MV_MOEDA"+cMoedaTx))
		Aadd(aTxMoedas,{GetMv("MV_MOEDA"+cMoedaTx),RecMoeda(dDataBase,nA),PesqPict("SM2","M2_MOEDA"+cMoedaTx) })
	Else
		Exit
	Endif
Next

#IFDEF TOP
	If TcSrvType()<>"AS/400"
		lQuery	:=	.T.
	Endif
#ENDIF

lEnd    := .F.
cDesc1  := OemToAnsi(STR0025) // "Imprime inf. de ordenes de pago previas"
cDesc2  := ""
cDesc3  := ""
cString := "SE2"

//+------------------------------------+
//ฆ Verifica as perguntas selecionadas ฆ
//+------------------------------------+

//+-----------------------------------------+
//ฆ Variaveis utilizadas para parametros    ฆ
//ฆ mv_par01       // Fornecedor de         ฆ
//ฆ mv_par02       // Fornecedor ate 		ฆ
//ฆ mv_par03       // Loja de 				ฆ
//ฆ mv_par04       // Loja ate		        ฆ
//ฆ mv_par05       // Status			    ฆ
//ฆ mv_par06       // Calcula Retencao?     ฆ
//ฆ mv_par07       // Moeda		            ฆ
//ฆ mv_par08       // Tipo			        ฆ
//+-----------------------------------------+
//+---------------------------------------+
//ฆ Envia controle para a fun็ไo SETPRINT ฆ
//+---------------------------------------+
Titulo := OemToAnsi(STR0001) // "Informe de PRE-Ordenes de pago"

dBaixa := dDataBase

lSint  		:= If( mv_par08 == 1,.F.,.T.)
lCalcRet 	:= If(cPaisLoc <> "ARG",.F.,If( mv_par06 == 1,.T.,.F.))
nMoedaCor   := mv_par07
nDecs       := MsDecimais(mv_par07)

//+-----------------------------------------------------------+
//ฆ Variแveis utilizadas para Impressไo do Cabe็alho e Rodap้ ฆ
//+-----------------------------------------------------------+
//+--------------------------+
//ฆ Defini็ไo dos cabe็alhos ฆ
//+--------------------------+
//                      1         2         3         4         5         6         7         8         9        10        11        12        13
//             12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901

If lQuery
	
	cQuery	:= "SELECT * FROM "+RetSqlName('FJK')+" FJK "
	
	cQuery	+= " WHERE "
	
	cQuery	+= " FJK_FILIAL ='"+xFilial("FJK")+"' AND "
	cQuery	+= " (FJK_FORNEC >= '"+mv_par01+"' AND FJK_FORNEC <= '"+mv_par02+"') AND "
	cQuery	+= " (FJK_LOJA >= '"+mv_par03+"' AND FJK_LOJA <= '"+mv_par04+"')  AND "
	cQuery	+= " (FJK_DTDIG >= '"+DtoS(mv_par09)+"' AND FJK_DTDIG <= '"+DtoS(mv_par10)+"')  AND "
	
	//Status
	Do Case
		Case mv_par05 == 1 //Aprovada
			cQuery	+= " FJK_DTANLI <> '' AND FJK_DTCANC = '' AND FJK_ORDPAG = '' AND "
		Case mv_par05 == 2 //Efetivada
			cQuery	+= " FJK_ORDPAG <> '' AND "	
		Case mv_par05 == 3 //Original
			cQuery	+= " FJK_DTANLI = '' AND FJK_DTCANC = '' AND FJK_ORDPAG = '' AND "
		Case mv_par05 == 4 //Reprovada/Cancelada
			cQuery	+= " FJK_DTCANC <> '' AND "
	EndCase
	
	cQuery	+= " FJK.D_E_L_E_T_ = '' " 
	
	cQuery := ChangeQuery(cQuery)
	
	cAliasFJK := "FJKQRY"
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasFJK)
	
Else
	cKey := "FJK_FILIAL+FJK_FORNEC+FJK_LOJA+FJK_PREOP"
 	cCondicao	:= " FJK_FILIAL =='"+xFilial("FJK")+"' .AND. "
	cCondicao	+= " (FJK_FORNEC >= '"+mv_par04+"' .AND. FJK_FORNEC <= '"+mv_par05+"') .AND. "
	cCondicao	+= " (FJK_LOJA >= '"+mv_par06+"' .AND. FJK_LOJA <= '"+mv_par07+"') .AND. "
	cCondicao	+= " (FJK_DTDIG >= "+mv_par09+" .AND. FJK_DTDIG <= "+mv_par10+")"

	//Status
	Do Case
		Case mv_par05 == 1 //Aprovada
			cCondicao	+= " .AND. !Empty(FJK_DTANLI) .AND. Empty(FJK_DTCANC) .AND. Empty(FJK_ORDPAG)"
		Case mv_par05 == 2 //Efetivada
			cCondicao	+= " .AND. !Empty(FJK_ORDPAG)"	
		Case mv_par05 == 3 //Original
			cCondicao	+= " .AND. Empty(FJK_DTANLI) .AND. Empty(FJK_DTCANC) .AND. Empty(FJK_ORDPAG)"
		Case mv_par05 == 4 //Reprovada/Cancelada
			cCondicao	+= " .AND. !Empty(FJK_DTCANC)"
	EndCase
	 	 
	cAliasFJK := "FJK"
	
	cArqTrab := CriaTrab(Nil,.F.)
	IndRegua(cAliasFJK,cArqTrab,cKey,,cCondicao,OemToAnsi(STR0016))  //"Filtrando registros..."
	DbSelectArea(cAliasFJK)
	nIndex   := RetIndex(cAliasFJK)
	(cAliasFJK)->(DbSetIndex(cArqTrab+OrdBagExt()))
	(cAliasFJK)->(DbSetOrder(nIndex+1))
Endif 

(cAliasFJK)->(DbGoTop())

While !(cAliasFJK)->(Eof())

    //Busca os registros da pre-ordem
	If lQuery
		
		cQuery	:= "SELECT FJL.*,SE2.E2_MOEDA,SE2.E2_EMISSAO,SE2.E2_VENCTO,SE2.R_E_C_N_O_ RECSE2 "
		cQuery	+= "FROM "
		cQuery	+= RetSqlName('FJL')+" FJL, "
		cQuery	+= RetSqlName('SE2')+" SE2  "
		
		cQuery	+= " WHERE "
		
		cQuery	+= " FJL_FILIAL ='"+xFilial("FJL")+"' AND "
		cQuery	+= " FJL_PREOP = '"+(cAliasFJK)->FJK_PREOP+"' AND "
		cQuery	+= " FJL_FILIAL = E2_FILIAL AND "
		cQuery	+= " FJL_PREFIX = E2_PREFIXO AND "
		cQuery	+= " FJL_NUM = E2_NUM AND "
   		cQuery	+= " FJL_PARCEL = E2_PARCELA AND "
     	cQuery	+= " FJL_TIPO = E2_TIPO AND "
		cQuery	+= " FJL_FORNEC = E2_FORNECE AND "
		cQuery	+= " FJL_LOJA = E2_LOJA AND "
		cQuery	+= " FJL.D_E_L_E_T_ = '' AND "
		cQuery	+= " SE2.D_E_L_E_T_ = '' " 
		
		cQuery := ChangeQuery(cQuery)
		
		cAliasFJL := "FJLQRY"
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasFJL)
		
	Else
		cKey := "FJL_FILIAL+FJL_PREOP+FJL_FORNEC+FJK_LOJA+FJL_PREFIX+FJL_NUM+FJL_PARCEL+FJL_TIPO"
		cQuery	+= " FJL_FILIAL =='"+xFilial("FJL")+"' .AND. "
		cQuery	+= " FJL_PREOP == '"+(cAliasFJK)->FJK_PREOP+"'"
		 
		cAliasFJL := "FJL"
		
		cArqTrab := CriaTrab(Nil,.F.)
		IndRegua(cAliasFJL,cArqTrab,cKey,,cCondicao,OemToAnsi(STR0016))  //"Filtrando registros..."
		DbSelectArea(cAliasFJL)
		nIndex   := RetIndex(cAliasFJL)
		(cAliasFJL)->(DbSetIndex(cArqTrab+OrdBagExt()))
		(cAliasFJL)->(DbSetOrder(nIndex+1))
	Endif 
	
	aRecnoSE2 := {} 
	aPreOrd	  := Array(14)
	/*---------------------------------
		aPreOrd - Pre-Ordem 
	  ---------------------------------
		1 - Fornecedor
		2 - Loja
		3 - Nome Forn.
		4 - Pre-Ordem
		5 - Status
		6 - Valor
		7 - Titulos - Array
		8 - Ganancia
		9 - IVA
		10 - IB
		11 - SUSS
		12 - SLI
		13 - ISI
	  ---------------------------------*/
	
	//Status de cada pre-ordem
	If Empty((cAliasFJK)->FJK_ORDPAG) .And. Empty((cAliasFJK)->FJK_DTCANC) .And. Empty((cAliasFJK)->FJK_DTANLI)
		cStatus := STR0017 //"Original"
		lPagar  := .T.
	ElseIf !Empty((cAliasFJK)->FJK_DTANLI) .And. Empty((cAliasFJK)->FJK_DTCANC) .And. Empty((cAliasFJK)->FJK_ORDPAG)	
		cStatus := STR0018 //"Aprovada"
	ElseIf !Empty((cAliasFJK)->FJK_DTCANC)
		cStatus := STR0019 //"Reprovada/Cancelada"	
	ElseIf !Empty((cAliasFJK)->FJK_ORDPAG)
		cStatus  := STR0020 //"Efetivada"
		lEfetiv  := .T.
		cOrdPago := (cAliasFJK)->FJK_ORDPAG	
	EndIf
	
	aPreOrd[1] := (cAliasFJK)->FJK_FORNEC
	aPreOrd[2] := (cAliasFJK)->FJK_LOJA
	
	dbSelectArea("SA2")
	SA2->(dbSetOrder(1)) 
		
	If SA2->(dbSeek(xFilial("SA2")+(cAliasFJK)->(FJK_FORNEC+FJK_LOJA)))
		aPreOrd[3] := SA2->A2_NREDUZ	
	EndIf
	
	aPreOrd[4] := (cAliasFJK)->FJK_PREOP
	aPreOrd[5] := cStatus 
	aPreOrd[6] := 0
	aPreOrd[7] := {} 
	
	aPreOrd[8] := 0
	aPreOrd[9] := 0
	aPreOrd[10] := 0
	aPreOrd[11] := 0
	aPreOrd[12] := 0
	aPreOrd[13] := 0
		
		
	While !(cAliasFJL)->(Eof())
	    
		If (cAliasFJL)->FJL_TIPO $ MVPAGANT + "/" + MV_CPNEG
			nSigno	:= -1                                                                           
		Else
			nSigno	:=	 1
		Endif
	    
	    //Itens que serใo impressos no relat๓rio - Detalhe
	    aAdd(aTitulos, (cAliasFJL)->FJL_FORNEC)
	    aAdd(aTitulos, (cAliasFJL)->FJL_LOJA)	    
	    aAdd(aTitulos, (cAliasFJL)->FJL_PREFIX)
	    aAdd(aTitulos, (cAliasFJL)->FJL_NUM)
	    aAdd(aTitulos, (cAliasFJL)->FJL_PARCEL)
	    aAdd(aTitulos, (cAliasFJL)->FJL_TIPO)
		
		If lQuery
			cRecnoSE2 := (cAliasFJL)->RECSE2
			aAdd(aTitulos, StoD((cAliasFJL)->E2_EMISSAO))
			aAdd(aTitulos, StoD((cAliasFJL)->E2_VENCTO))
			aAdd(aTitulos, (cAliasFJL)->E2_MOEDA)
			nMoeda := (cAliasFJL)->E2_MOEDA
		Else
			dbSelectArea("SE2")
			SE2->(dbSetOrder(1))
			
			If SE2->(dbSeek(xFilial("SE2")+(cAliasFJL)->(FJL_PREFIX,+FJL_NUM+FJL_PARCELA+FJL_TIPO+FJL_FORNEC+FJL_LOJA)))
				cRecnoSE2 := SE2->(Recno())
				aAdd(aTitulos, SE2->E2_EMISSAO)
				aAdd(aTitulos, SE2->E2_VENCTO)
				aAdd(aTitulos, SE2->E2_MOEDA)
				nMoeda := SE2->E2_MOEDA		
			EndIf
		EndIf
		
		nValor := (cAliasFJL)->FJL_VLRPRE * nSigno
	    aAdd(aTitulos, nValor) //Valor Original
	    
	    nValor := Round(xMoeda(nValor,nMoeda,nMoedaCor),nDecs)
	    aAdd(aTitulos, nValor) //Valor Convertido
		
		aPreOrd[6] += nValor
		
		//Inclui os itens da pre-ordem
		aAdd(aPreOrd[7],aTitulos)
		aTitulos := {}   
	
		//Monta o array aRecnoSE2 caso seja necessแrio recalculo de imposto
		AAdd(aRecNoSE2,{xFilial("SE2"),(cAliasFJL)->FJL_FORNEC,(cAliasFJL)->FJL_LOJA,(cAliasFJL)->FJL_PREFIX,(cAliasFJL)->FJL_NUM,;
		(cAliasFJL)->FJL_PARCELA,(cAliasFJL)->FJL_TIPO,cRecnoSE2,(cAliasFJL)->FJL_VLRPRE,(cAliasFJK)->FJK_FORNEC,(cAliasFJK)->FJK_LOJA})
		
		(cAliasFJL)->(DbSkip())
	Enddo
	
	If Select(cAliasFJL) > 0
		dbSelectArea(cAliasFJL)
		(cAliasFJL)->(dbCloseArea())
	EndIf
	
	If !lEfetiv //Pre-ordens nใo efetivadas - Canceladas/Reprovadas, Aprovadas e Originais
	
		dbSelectArea("SE2")
		
		Processa({|| F850Se2(@aSE2,.T.,.T.)})
	
		For nA:=1	To Len(aSE2)
			oReport:IncMeter()   
			dbSelectArea("SE2")
				
			For nC	:=	1	To Len(aSE2[nA][1])													
				
				If aSE2[nA][1][nC][_TIPO] $ MVPAGANT + "/" + MV_CPNEG
					nValPag -= aSE2[nA][1][nC][_PAGAR]
				Else 
					nValPag += aSE2[nA][1][nC][_PAGAR]
				EndIf
								
				For nP	:=	1	To	Len(aSE2[nA][1][nC][_RETIVA])
					nImposto	+= 	Round(xMoeda(aSE2[nA][1][nC][_RETIVA][nP][6],1,nMoedaCor),nDecs)
				Next
				
				/************************************************************************/
				//Calculo cumulativo de IVA - reten็ใo de documentos que nใo sใo desta OP
				/************************************************************************/
				F850DocIVA(aSE2[nA][1][nC][_FORNECE],aSE2[nA][1][nC][_LOJA])			
		
				If Len(aRetIvAcm[3]) > 0
					For nP := 1 to Len(aRetIvAcm[3])
						nImposto	+=	Round(xMoeda(aRetIvAcm[3][nP][6],1,nMoedaCor),nDecs)
					Next     
				EndIf
		            
				nOldIva += nImposto
			    	
				//Porporcionaliza as baixas menores que o acumulado de IVA
				F850PropIV(nValPag,nOldIVA,@aSE2[nA])
				
				//Atualiza o IVA novamente
				nImposto := 0
				
				For nP	:=	1	To	Len(aSE2[nA][1][nC][_RETIVA])
					nImposto	+=	Round(xMoeda(aSE2[nA][1][nC][_RETIVA][nP][6],1,nMoedaCor),nDecs)
				Next nP                                                                                                                                    
				
				If Len(aRetIvAcm[3]) > 0
					For nP := 1 to Len(aRetIvAcm[3])
						nImposto	+=	Round(xMoeda(aRetIvAcm[3][nP][6],1,nMoedaCor),nDecs)
					Next     
				EndIf
				
				//Atualiza o Imposto
				aPreOrd[9] 	:= nImposto
				aPreOrd[6] 	-= nImposto
				nImposto 		:= 0
				
				nValPag := 0
				nOldIVA := 0 
				
				For nP	:=	1	To	Len(aSE2[nA][1][nC][_RETIB])
					nImposto	+=	Round(xMoeda(aSE2[nA][1][nC][_RETIB ][nP][5],1,nMoedaCor),nDecs)
				Next 
			    
				//Atualiza o Imposto
				aPreOrd[10] := nImposto
				aPreOrd[6] 	-= nImposto
				nImposto 	:= 0 
				
				For nP	:=	1	To	Len(aSE2[nA][1][nC][_RETSUSS])
					nImposto	+=Round(xMoeda(aSE2[nA][1][nC][_RETSUSS][nP][6],1,nMoedaCor),nDecs)
				Next
				
				//Atualiza o Imposto
				aPreOrd[11] := nImposto
				aPreOrd[6] 	-= nImposto
				nImposto 	:= 0 
				
				For nP	:=	1	To	Len(aSE2[nA][1][nC][_RETSLI])
					nImposto	+=	Round(xMoeda(aSE2[nA][1][nC][_RETSLI][nP][6],1,nMoedaCor),nDecs)
				Next
				
				//Atualiza o Imposto
				aPreOrd[12] := nImposto
				aPreOrd[6] 	-= nImposto
				nImposto 	:= 0 
				
				For nP	:=	1	To	Len(aSE2[nA][1][nC][_RETISI])
					nImposto	+=	Round(xMoeda(aSE2[nA][1][nC][_RETISI][nP][6],1,nMoedaCor),nDecs)
				Next
				
				//Atualiza o Imposto
				aPreOrd[13] := nImposto
				aPreOrd[6] 	-= nImposto
				nImposto 	:= 0 
				
				If nC	== Len(aSE2[nA][1])
					For nP:=	1	To Len(aSE2[nA][2])
						nImposto	+=	Round(xMoeda(aSE2[nA][2][nP][5],1,nMoedaCor,,nDecs+1),nDecs) 
					Next nP
				EndIf
			    
				//Atualiza o Imposto
				aPreOrd[8] 	:= nImposto
				aPreOrd[6] 	-= nImposto
				nImposto 	:= 0 
			
			Next       
	
		Next
	Else //Ordem de Pago efetivada
		dbSelectArea("SEK")
		SEK->(dbSetOrder(1))
		
		If SEK->(dbSeek(xFilial("SEK")+cOrdPago+"RG"))
		
			While !SEK->(Eof()) .And. SEK->(EK_FILIAL+EK_ORDPAGO+EK_TIPODOC) == xFilial("SEK")+cOrdPago+"RG"	
				
				Do Case
					Case SEK->EK_TIPO == "GN-"
						nPos := 8
					Case SEK->EK_TIPO == "IV-"
						nPos := 9
					Case SEK->EK_TIPO == "IB-"
						nPos := 10
					Case SEK->EK_TIPO == "SU-"
						nPos := 11
					Case SEK->EK_TIPO == "SL-"
						nPos := 12
					Case SEK->EK_TIPO == "SI-"
						nPos := 13
				EndCase
				
				nMoeda := Val(SEK->EK_MOEDA)
					             
				aPreOrd[nPos] += Round(xMoeda(SEK->EK_VALOR,nMoeda,nMoedaCor),nDecs)	
					
				SEK->(dbSkip())
			EndDo 
		
		EndIf
		
		SEK->(dbCloseArea())	
		
	EndIf
	
	aAdd(aDados,aPreOrd)
	aPreOrd := {}
	
	(cAliasFJK)->(dbSkip())
	
EndDo

//Alias FJK
If Select(cAliasFJK) > 0
	dbSelectArea(cAliasFJK)
	(cAliasFJK)->(dbCloseArea())
EndIf 

//Impressao
If Len(aDados) > 0

	If lSint
		oSection1:Init()
		oSection2:lHeaderPage := .F.
	Else
		oReport:AddHeaderPage(oSection2)
		oSection2:lHeaderPage := .T.   
		
		oReport:bOnPageBreak := {|| oReport:SkipLine(2) }
	EndIf
	
	For nA := 1 to Len(aDados)
		
		If !lSint
			oSection1:Init() 
		EndIf
	
		oSection1:Cell("FJK_PREOP"):SetBlock({|| OemToAnsi(aDados[nA][4])})
		oSection1:Cell("A2_COD"):SetBlock({|| OemToAnsi(aDados[nA][1]+aDados[nA][2])})		   
		oSection1:Cell("A2_NOME"):SetBlock({|| aDados[nA][3] })
		oSection1:Cell("STATUS"):SetBlock({|| OemToAnsi(aDados[nA][5])}) 
		oSection1:Cell("VLRPRE"):SetBlock({|| aDados[nA][6]})
		If lSint
			oSection1:Cell("QTD"):SetBlock({|| Len(aDados[nA][7])})
		Else
			oSection1:Cell("QTD"):Disable()	
		EndIf 
	
		If lCalcRet                     
			oSection1:Cell("NVALGN"):SetBlock({|| aDados[nA][8] })
			oSection1:Cell("NVALIV"):SetBlock({|| aDados[nA][9] })
			oSection1:Cell("NVALIB"):SetBlock({|| aDados[nA][10] })
			oSection1:Cell("NVALSU"):SetBlock({|| aDados[nA][11] })
			oSection1:Cell("NVALSL"):SetBlock({|| aDados[nA][12] })
			oSection1:Cell("NVALIS"):SetBlock({|| aDados[nA][13] })
		Else
			oSection1:Cell("NVALGN"):Disable()
			oSection1:Cell("NVALIV"):Disable()
			oSection1:Cell("NVALIB"):Disable()
			oSection1:Cell("NVALSU"):Disable()
			oSection1:Cell("NVALSL"):Disable()
			oSection1:Cell("NVALIS"):Disable()	
		EndIf
		
		oSection1 :PrintLine()
		
		If !lSint
		
			oReport:ThinLine()
			oSection1:Finish()
			oSection2:Init() 
			
			For nC := 1 to Len(aDados[nA][7])		
				oSection2:Cell("A2_COD"):SetBlock({|| aDados[nA][7][nC][1] })
				oSection2:Cell("A2_LOJA"):SetBlock({|| aDados[nA][7][nC][2] })
				oSection2:Cell("E2_PREFIXO"):SetBlock({|| aDados[nA][7][nC][3] })		   
				oSection2:Cell("E2_NUM"):SetBlock({|| aDados[nA][7][nC][4] })
				oSection2:Cell("E2_PARCELA"):SetBlock({|| aDados[nA][7][nC][5] })
				oSection2:Cell("E2_TIPO"):SetBlock({|| aDados[nA][7][nC][6] })
				oSection2:Cell("E2_EMISSAO"):SetBlock({|| aDados[nA][7][nC][7] })
				oSection2:Cell("E2_VENCTO"):SetBlock({|| aDados[nA][7][nC][8] })
				oSection2:Cell("VLORIG"):SetBlock({|| aDados[nA][7][nC][10] })
				oSection2:Cell("E2_MOEDA"):SetBlock({|| aDados[nA][7][nC][9] })
				oSection2:Cell("VLMOED"):SetBlock({|| aDados[nA][7][nC][11] })			
	
				oSection2:PrintLine()
			Next
		    
			oSection2:Finish()
			
		EndIf
	Next
		                     		           
	If lSint
		oSection1:Finish()
	EndIf 
	oReport:SkipLine(2)
	If lCalcRet
		oReport:PrintText(OemToAnsi(STR0021))
		oReport:PrintText(OemToAnsi(STR0022))
		oReport:PrintText(OemToAnsi(STR0023))
		oReport:PrintText(OemToAnsi(STR0024))
	Endif
		
	dbSelectArea("SE2")
	dbClearFilter()
	RetIndex( "SE2" )
	dbSetOrder(1)

EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFINA855   บAutor  ณMicrosiga           บ Data ณ  08/26/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function F851RHelp()

aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}

aSolPor	:= {}
aSolSpa	:= {}
aSolEng	:= {}

//DICIONARIO DE DADOS - PRE-ORDEM   
aHelpPor	:=	{"Nใo ้ possํvel utilizar a nova ","Pr้-Ordem de Pago."}
aHelpEng	:=	{"Nใo ้ possํvel utilizar a nova ","Pr้-Ordem de Pago."}
aHelpSpa	:=	{"Nใo ้ possํvel utilizar a nova ","Pr้-Ordem de Pago."}

PutHelp("PF851DCPRE",aHelpPor,aHelpEng,aHelpSpa,.F.)

aSolPor	:=	{"Atualize o dicionแrio de dados."}
aSolSpa	:=	{"Atualize o dicionแrio de dados."}
aSolEng	:=	{"Atualize o dicionแrio de dados."}

PutHelp("SF851DCPRE",aSolPor,aSolEng,aSolSpa,.F.)

aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
aSolPor		:=	{}
aSolEng		:=	{}
aSolSpa		:=	{}

Return