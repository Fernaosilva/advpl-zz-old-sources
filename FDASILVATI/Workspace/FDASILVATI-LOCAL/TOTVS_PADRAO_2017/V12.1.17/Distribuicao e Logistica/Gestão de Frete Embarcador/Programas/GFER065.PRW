#INCLUDE "GFER065.CH"
#INCLUDE "PROTHEUS.CH"

#DEFINE QTVOL 1
#DEFINE PESOR 2
#DEFINE PESOC 3
#DEFINE VOLUM 4
#DEFINE VALDC 5
#DEFINE FRTUN 6
#DEFINE FRTVL 7
#DEFINE TAXAS 8
#DEFINE VLPED 9
#DEFINE VLTOT 10
#DEFINE ALQTA 11
#DEFINE VLIMP 12

/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} GFER065
Relatório de Documentos de Frete

@sample
GFER065()

@author Fabiane Schulze
@since 21/05/2010
@version 1.0
--------------------------------------------------------------------------------------------------/*/
Function GFER065()
Local oReport := Nil // Objeto que contém o relatório

Private cAliasGW3  := ""
Private cAliasGWA  := ""
Private aConferen  := {}
Private nInd       := 1

	If FindFunction("TRepInUse") .And. TRepInUse() // teste padrão
		Pergunte("GFER065", .F.)
		//-- Interface de impressão
		oReport := ReportDef()
		oReport:PrintDialog()
	EndIf

Return

/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} ReportDef
Relatório de Documentos de Frete

@sample
ReportDef()

@author Fabiane Schulze
@since 21/05/2010
@version 1.0
--------------------------------------------------------------------------------------------------/*/
Static Function ReportDef()
	Local oReport, oSection1, oSection2, oSection3, oSection4
	Local aBoxSCtb := RetSx3Box(Posicione('SX3',2,'GWA_SITCTB','X3CBox()'),,,1)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Criacao do componente de impressao                                      ³
	//³                                                                        ³
	//³TReport():New                                                           ³
	//³ExpC1 : Nome do relatorio                                               ³
	//³ExpC2 : Titulo                                                          ³
	//³ExpC3 : Pergunte                                                        ³
	//³ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ³
	//³ExpC5 : Descricao                                                       ³
	//³                                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport:= TReport():New("GFER065",STR0002,"GFER065", {|oReport| ReportPrint(oReport)},STR0003)  //"Documentos de Frete"###"Emite Conhecimentos de Frete conforme os parâmetros informados."
	oReport:SetLandscape()   // define se o relatorio saira deitado
	oReport:HideParamPage()   // Desabilita a impressao da pagina de parametros.
	oReport:SetTotalInLine(.F.)
	oReport:SetColSpace(2,.F.)
	//Pergunte("GFER065",.F.)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Criacao da secao utilizada pelo relatorio                               ³
	//³                                                                        ³
	//³TRSection():New                                                         ³
	//³ExpO1 : Objeto TReport que a secao pertence                             ³
	//³ExpC2 : Descricao da seçao                                              ³
	//³ExpA3 : Array com as tabelas utilizadas pela secao. A primeira tabela   ³
	//³        sera considerada como principal para a seção.                   ³
	//³ExpA4 : Array com as Ordens do relatório                                ³
	//³ExpL5 : Carrega campos do SX3 como celulas                              ³
	//³        Default : False                                                 ³
	//³ExpL6 : Carrega ordens do Sindex                                        ³
	//³        Default : False                                                 ³
	//³                                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Criacao da celulas da secao do relatorio                                ³
	//³                                                                        ³
	//³TRCell():New                                                            ³
	//³ExpO1 : Objeto TSection que a secao pertence                            ³
	//³ExpC2 : Nome da celula do relatório. O SX3 será consultado              ³
	//³ExpC3 : Nome da tabela de referencia da celula                          ³
	//³ExpC4 : Titulo da celula                                                ³
	//³        Default : X3Titulo()                                            ³
	//³ExpC5 : Picture                                                         ³
	//³        Default : X3_PICTURE                                            ³
	//³ExpC6 : Tamanho                                                         ³
	//³        Default : X3_TAMANHO                                            ³
	//³ExpL7 : Informe se o tamanho esta em pixel                              ³
	//³        Default : False                                                 ³
	//³ExpB8 : Bloco de código para impressao.                                 ³
	//³        Default : ExpC2                                                 ³
	//³                                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	oSection1 := TRSection():New(oReport,STR0002,{"GW3"})  //"Documentos de Frete"
	oSection1:SetLineStyle() //Define a impressao da secao em linha
	oSection1:SetTotalInLine(.F.)
	TRCell():New(oSection1,"GW3_FILIAL"   ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_CDESP"    ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_EMISDF"   ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"EMISSOR"      ,"GW3",STR0005   ,"@!"       ,50         ,/*lPixel*/,   {|| (cAliasGW3)->EMISSOR    }   ) // Nome Emis.
	TRCell():New(oSection1,"GW3_SERDF"    ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_NRDF"     ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_DTEMIS"   ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_CDREM"    ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"REMETENTE"    ,"GW3",STR0006   ,"@!"       ,50         ,/*lPixel*/,   {|| (cAliasGW3)->REMETENTE  }   ) // Nome Remet.
	TRCell():New(oSection1,"GW3_CDDEST"   ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"DESTINATARIO" ,"GW3",STR0007   ,"@!"       ,50         ,/*lPixel*/,   {|| (cAliasGW3)->DESTINATARIO}  ) // Nome Dest.
	TRCell():New(oSection1,"GW3_TPDF"     ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_DTENT"    ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_CFOP"     ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_SIT"      ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_QTVOL"    ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_PESOR"    ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_VLCARG"   ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_VOLUM"    ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_PESOC"    ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_QTDCS"    ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_FRPESO"   ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_FRVAL"    ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_TAXAS"    ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_PEDAG"    ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_PDGFRT"   ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_ICMPDG"   ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_PDGPIS"   ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_VLDF"     ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_TRBIMP"   ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_PCIMP"    ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_BASIMP"   ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_VLIMP"    ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_DTBLQ"    ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_MOTBLQ"   ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_USUBLQ"   ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_DTAPR"    ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_MOTAPR"   ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_USUAPR"   ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_EMIFAT"   ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_SERFAT"   ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_NRFAT"    ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_DTEMFA"   ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_FILFAT"   ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_CDCONS"   ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"CONSIGNATARIO","GW3",STR0008   ,"@!"       ,50         ,/*lPixel*/,   {|| (cAliasGW3)->CONSIGNATARIO }) // Nome Cons.
	TRCell():New(oSection1,"GW3_ORINR"    ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_SITFIS"   ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_DTFIS"    ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_SITREC"   ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_DTREC"    ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_USUIMP"   ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	TRCell():New(oSection1,"GW3_OBS"      ,"GW3",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/, /*{|| code-block de impressao }*/ )
	/***************************************************************************/

	oSection2 := TRSection():New(oReport,STR0009,{"GW1"}) //  //"Documentos de Carga"
	oSection2:SetTotalInLine(.F.)
	oSection2:SetHeaderSection(.T.) //Define que imprime cabeçalho das células na quebra de seção
	TRCell():New(oSection2,"GW1_EMISDC","GW1",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"EMISSORDC" ,"GW1",STR0005   ,"@!"       , 50        ,/*lPixel*/,  {|| (cAliasGW3)->EMISSORDC  }  ) // Nome Emis.
	TRCell():New(oSection2,"GW1_CDTPDC","GW1",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"GW1_NRDC"  ,"GW1",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"GW1_SERDC" ,"GW1",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"GW1_DTEMIS","GW1",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"GW1_CDREM" ,"GW1",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection2,"GW1_CDDEST","GW1",/*cTitle*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	/*************************************************************************/

	/*************************************************************************************************************************************/
	oSection3 := TRSection():New(oReport,STR0010) // //"Conferência"
	oSection3:SetTotalInLine(.F.)
	oSection3:SetHeaderSection(.T.) //Define que imprime cabeçalho das células na quebra de seção
	TRCell():New(oSection3,"CAMPO"  ,,STR0011,"@!"                  ,20,/*lPixel*/,{|| aConferen[nInd,1] }) //"Campo"
	TRCell():New(oSection3,"VALOR1" ,,STR0034,"@E 999,999,999.99999",14,/*lPixel*/,{|| aConferen[nInd,2] }) //"Informado"
	TRCell():New(oSection3,"VALOR2" ,,STR0012,"@E 999,999,999.99999",14,/*lPixel*/,{|| aConferen[nInd,3] }) //"Calculado"
	TRCell():New(oSection3,"DIFEREN",,STR0013,"@E 999,999,999.99999",14,/*lPixel*/,{|| aConferen[nInd,2] - aConferen[nInd,3] }) //"Diferença"
	/**************************************************************************/

	oSection4 := TRSection():New(oReport,STR0014,{"GWA"})  //"Grade Contábil"
	oSection4:SetTotalInLine(.F.)
	oSection4:SetHeaderSection(.T.) //Define que imprime cabeçalho das células na quebra de seção

	TRCell():New(oSection4,"GWA_FILIAL","GWA","Filial Doc."  ,/*Picture*/        ,/*Tamanho*/,/*lPixel*/,{|| (cAliasGWA)->GWA_FILIAL })
	TRCell():New(oSection4,"GWA_NRDOC" ,"GWA","Nr Doc. Frete",/*Picture*/        ,/*Tamanho*/,/*lPixel*/,{|| (cAliasGWA)->GWA_NRDOC  })
	TRCell():New(oSection4,"GWA_CDESP" ,"GWA","Especie Doc." ,/*Picture*/        ,/*Tamanho*/,/*lPixel*/,{|| (cAliasGWA)->GWA_CDESP  })
	TRCell():New(oSection4,"GWA_CDEMIT","GWA","Emissor Doc." ,/*Picture*/        ,/*Tamanho*/,/*lPixel*/,{|| (cAliasGWA)->GWA_CDEMIT })
	TRCell():New(oSection4,"GWA_SERIE" ,"GWA","Serie Doc."   ,/*Picture*/        ,/*Tamanho*/,/*lPixel*/,{|| (cAliasGWA)->GWA_SERIE  })
	TRCell():New(oSection4,"GWA_DTMOV" ,"GWA",STR0015        ,/*Picture*/        ,10			  ,/*lPixel*/,{|| (cAliasGWA)->GWA_DTMOV  }) //"Data Mov"
	TRCell():New(oSection4,"GWA_CDTRAN","GWA",STR0016        ,"@!"               ,10         ,/*lPixel*/,{|| (cAliasGWA)->GWA_CDTRAN }) //"Transação"
	TRCell():New(oSection4,"GWA_CTACRE","GWA",STR0017        ,"@!"               ,20         ,/*lPixel*/,{|| (cAliasGWA)->GWA_CTACRE }) //"Conta Crédito"
	TRCell():New(oSection4,"GWA_CTADEB","GWA",STR0018        ,"@!"               ,20         ,/*lPixel*/,{|| (cAliasGWA)->GWA_CTADEB }) //"Conta Dédito"
	TRCell():New(oSection4,"GWA_VLMOV" ,"GWA",STR0019        ,"@E 999,999,999.99",16         ,/*lPixel*/,{|| (cAliasGWA)->GWA_VLMOV  }) //"Valor Movimento"
	TRCell():New(oSection4,"GWA_SITCTB","GWA",STR0021        ,"@!"               ,15         ,/*lPixel*/,{|| aBoxSCtb[Val((cAliasGWA)->GWA_SITCTB),3] }) //"Enviado ERP"
	TRCell():New(oSection4,"GWA_DSHIST","GWA",STR0035        ,"@!"               ,250        ,/*lPixel*/,{|| (cAliasGWA)->GWA_DSHIST }) //"Histórico"

Return oReport
/*************************************************************************************************************************************/

/*/--------------------------------------------------------------------------------------------------
{Protheus.doc} ReportPrint
Relatório de Documentos de Frete
Generico.

@sample
ReportPrint(oReport,cAliasQry)

@author  Guilherme A. Metzger
@since   21/04/2016
@version 1.0
--------------------------------------------------------------------------------------------------/*/
Static Function ReportPrint(oReport)
Local oSection1  := oReport:Section(1)
Local oSection2  := oReport:Section(2)
Local oSection3  := oReport:Section(3)
Local oSection4  := oReport:Section(4)
Local cExpFil    := MntExpFil(oReport:GetGCList())
Local cExpSit    := MntExpSit()
Local cExpTpDf   := MntExpTpDf()
Local cQuery     := ""
Local cAliasCof  := ""
Local cAliasCal  := ""
Local cOrder     := SqlOrder(GW3->(IndexKey(1))) + "," + SqlOrder(GW1->(IndexKey(1)))
Local cFilDF     := ""
Local cEspDF     := ""
Local cEmiDF     := ""
Local cSerDF     := ""
Local cNumDF     := ""
Local cDtEDF     := ""
Local aCalcRel   := {}
Local lUnitiz    := .F.
Local lFirstCalc := .T.
Local lTrpNota   := SuperGetMV('MV_VLCNPJ',,'1') == "1" // 1 - Somente transportador da nota; 2 - Considera mesma raiz
Local nX         := 1
Local nI         := 1
Local nRegs      := 0
Local cComp      := "(cAliasGW3)->GW3_FILIAL+(cAliasGW3)->GW3_CDESP+(cAliasGW3)->GW3_EMISDF+(cAliasGW3)->GW3_SERDF+(cAliasGW3)->GW3_NRDF+DtoS((cAliasGW3)->GW3_DTEMIS)"

	cQuery := "SELECT GW3_FILIAL,"
   cQuery +=       " GW3_CDESP,"
   cQuery +=       " GW3_EMISDF,"
   cQuery +=       " GW3_SERDF,"
   cQuery +=       " GW3_NRDF,"
   cQuery +=       " GW3_DTEMIS,"
	cQuery +=       " CASE "
	cQuery +=         " WHEN GW3_ICMPDG = '' THEN '2' "
	cQuery +=         " ELSE GW3_ICMPDG "
	cQuery +=       " END GW3_ICMPDG,"
   cQuery +=       " GW3.R_E_C_N_O_ RECNOGW3,"
	cQuery +=       " GW1.R_E_C_N_O_ RECNOGW1,"
	cQuery +=       " EMISSDF.GU3_NMEMIT EMISSOR,"
	cQuery +=       " REMET.GU3_NMEMIT REMETENTE,"
	cQuery +=       " DEST.GU3_NMEMIT DESTINATARIO,"
	cQuery +=       " CONS.GU3_NMEMIT CONSIGNATARIO,"
	cQuery +=       " EMISSDC.GU3_NMEMIT EMISSORDC"
	cQuery +=  " FROM "+RetSqlName('GW3')+" GW3"
	cQuery +=    " LEFT JOIN "+RetSqlName('GW4')+" GW4"
	cQuery +=       " ON GW4_FILIAL = GW3_FILIAL"
	cQuery +=      " AND GW4_EMISDF = GW3_EMISDF"
	cQuery +=      " AND GW4_CDESP  = GW3_CDESP"
	cQuery +=      " AND GW4_SERDF  = GW3_SERDF"
	cQuery +=      " AND GW4_NRDF   = GW3_NRDF"
	cQuery +=      " AND GW4_DTEMIS = GW3_DTEMIS"
	cQuery +=      " AND GW4.D_E_L_E_T_ = ' '"
	cQuery +=    " LEFT JOIN "+RetSqlName('GW1')+" GW1"
	cQuery +=       " ON GW1_FILIAL = GW4_FILIAL"
	cQuery +=      " AND GW1_CDTPDC = GW4_TPDC"
	cQuery +=      " AND GW1_EMISDC = GW4_EMISDC"
	cQuery +=      " AND GW1_SERDC  = GW4_SERDC"
	cQuery +=      " AND GW1_NRDC   = GW4_NRDC"
	cQuery +=      " AND GW1.D_E_L_E_T_ = ' '"
	cQuery +=    " INNER JOIN "+RetSqlName('GU3')+" EMISSDF"
	cQuery +=       " ON EMISSDF.GU3_FILIAL = '"+xFilial('GU3')+"'"
	cQuery +=      " AND EMISSDF.GU3_CDEMIT = GW3_EMISDF"
	cQuery +=      " AND EMISSDF.D_E_L_E_T_ = ' '"
	cQuery +=    " LEFT JOIN "+RetSqlName('GU3')+" REMET"
	cQuery +=       " ON REMET.GU3_FILIAL = '"+xFilial('GU3')+"'"
	cQuery +=      " AND REMET.GU3_CDEMIT = GW3_CDREM"
	cQuery +=      " AND REMET.D_E_L_E_T_ = ' '"
	cQuery +=    " LEFT JOIN "+RetSqlName('GU3')+" DEST"
	cQuery +=       " ON DEST.GU3_FILIAL = '"+xFilial('GU3')+"'"
	cQuery +=      " AND DEST.GU3_CDEMIT = GW3_CDDEST"
	cQuery +=      " AND DEST.D_E_L_E_T_ = ' '"
	cQuery +=    " LEFT JOIN "+RetSqlName('GU3')+" CONS"
	cQuery +=       " ON CONS.GU3_FILIAL = '"+xFilial('GU3')+"'"
	cQuery +=      " AND CONS.GU3_CDEMIT = GW3_CDCONS"
	cQuery +=      " AND CONS.D_E_L_E_T_ = ' '"
	cQuery +=    " LEFT JOIN "+RetSqlName('GU3')+" EMISSDC"
	cQuery +=       " ON EMISSDC.GU3_FILIAL = '"+xFilial('GU3')+"'"
	cQuery +=      " AND EMISSDC.GU3_CDEMIT = GW1_EMISDC"
	cQuery +=      " AND EMISSDC.D_E_L_E_T_ = ' '"
	cQuery += " WHERE " + cExpFil
	cQuery +=          " GW3_CDESP  >= '" + MV_PAR01       + "' AND GW3_CDESP  <= '" + MV_PAR02       + "'"
	cQuery +=      " AND GW3_EMISDF >= '" + MV_PAR07       + "' AND GW3_EMISDF <= '" + MV_PAR08       + "'"
	cQuery +=      " AND GW3_SERDF  >= '" + MV_PAR03       + "' AND GW3_SERDF  <= '" + MV_PAR04       + "'"
	cQuery +=      " AND GW3_NRDF   >= '" + MV_PAR05       + "' AND GW3_NRDF   <= '" + MV_PAR06       + "'"
	cQuery +=      " AND GW3_DTEMIS >= '" + DtoS(MV_PAR09) + "' AND GW3_DTEMIS <= '" + DtoS(MV_PAR10) + "'"
	cQuery +=      " AND GW3_DTENT  >= '" + DtoS(MV_PAR11) + "' AND GW3_DTENT  <= '" + DtoS(MV_PAR12) + "'"
	If !Empty(cExpSit)
		cQuery +=   " AND GW3_SIT"  + cExpSit
	EndIf
	If !Empty(cExpTpDf)
		cQuery +=   " AND GW3_TPDF" + cExpTpDf
	EndIf
	cQuery +=      " AND GW3.D_E_L_E_T_ = ' '"
	If len(oSection1:AUSERFILTER) > 0 
		If oSection1:AUSERFILTER[1][3] <> '' 
			cQuery += " AND ( " + oSection1:AUSERFILTER[1][3] + " )" 
		EndIf
	EndIf 
	cQuery += " ORDER BY " + cOrder
	cQuery := ChangeQuery(cQuery)
	cAliasGW3 := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasGW3,.F.,.T.)
	TcSetField(cAliasGW3,'GW3_DTEMIS','D',8,0)
	TcSetField(cAliasGW3,'GW3_DTENT' ,'D',8,0)
	TcSetField(cAliasGW3,'GW3_DTBLQ' ,'D',8,0)
	TcSetField(cAliasGW3,'GW3_DTAPR' ,'D',8,0)
	TcSetField(cAliasGW3,'GW3_DTEMFA','D',8,0)
	TcSetField(cAliasGW3,'GW3_DTFIS' ,'D',8,0)
	TcSetField(cAliasGW3,'GW3_DTREC' ,'D',8,0)
	TcSetField(cAliasGW3,'GW1_DTEMIS','D',8,0)

	// Conta o número de registros contidos no cursor
	(cAliasGW3)->(DBEval( { || nRegs ++ },,{ || !(cAliasGW3)->(Eof()) } ) )

	oReport:SetMeter(nRegs)

	(cAliasGW3)->(DbGoTop())

	oSection1:Init() // Início da seção 1

	While !oReport:Cancel() .And. !(cAliasGW3)->(Eof())

		oReport:IncMeter() // Incrementa régua de progressão

		GW3->(DbGoTo((cAliasGW3)->RECNOGW3))

		oSection1:PrintLine() // Imprime as informações do documento de frete

		cFilDF := GW3->GW3_FILIAL
		cEspDF := GW3->GW3_CDESP
		cEmiDF := GW3->GW3_EMISDF
		cSerDF := GW3->GW3_SERDF
		cNumDF := GW3->GW3_NRDF
		cDtEDF := DtoS((cAliasGW3)->GW3_DTEMIS)

		aConferen := {;
				  {STR0022,GW3->GW3_QTVOL ,0},;
				  {STR0023,GW3->GW3_PESOR ,0},;
				  {STR0024,GW3->GW3_PESOC ,0},;
				  {STR0025,GW3->GW3_VOLUM ,0},;
				  {STR0026,GW3->GW3_VLCARG,0},;
				  {STR0027,GW3->GW3_FRPESO,0},;
				  {STR0028,GW3->GW3_FRVAL ,0},;
				  {STR0029,GW3->GW3_TAXAS ,0},;
				  {STR0030,GW3->GW3_PEDAG ,0},;
				  {STR0031,GW3->GW3_VLDF  ,0},;
				  {STR0032,GW3->GW3_PCIMP ,0},;
				  {STR0033,GW3->GW3_VLIMP ,0}}

		aCalcRel := {}

		oSection2:Init()

		// Como o SQL já traz os documentos de carga relacionados ao documento de frete,
		// neste momento imprime os doctos de carga e calcula os valores para os dados da
		// conferência. Faz isso enquanto existirem registros do mesmo documento de frete.
		While !oReport:Cancel() .And. !(cAliasGW3)->(Eof()) .And. cFilDF+cEspDF+cEmiDF+cSerDF+cNumDF+cDtEDF  == &cComp

			If !Empty((cAliasGW3)->RECNOGW1)

				GW1->(DbGoTo((cAliasGW3)->RECNOGW1))

				oSection2:PrintLine() // Imprime os documentos de carga relacionados ao documento de frete

				cQuery := "SELECT SUM(GWB_QTDE)   GWB_QTDE,"
				cQuery +=       " SUM(GUG_VOLUME) GUG_VOLUME,"
				cQuery +=       " SUM(GW8_PESOR)  GW8_PESOR,"
				cQuery +=       " SUM(GW8_PESOC)  GW8_PESOC,"
				cQuery +=       " SUM(GW8_VALOR)  GW8_VALOR,"
				cQuery +=       " SUM(GW8_QTDE)   GW8_QTDE,"
				cQuery +=       " SUM(GW8_VOLUME) GW8_VOLUME"
				cQuery +=  " FROM "+RetSqlName('GW1')+" GW1"
				cQuery +=   " LEFT JOIN "+RetSqlName('GWB')+" GWB"
				cQuery +=       " ON GWB_FILIAL = GW1_FILIAL"
				cQuery +=      " AND GWB_CDTPDC = GW1_CDTPDC"
				cQuery +=      " AND GWB_EMISDC = GW1_EMISDC"
				cQuery +=      " AND GWB_SERDC  = GW1_SERDC"
				cQuery +=      " AND GWB_NRDC   = GW1_NRDC"
				cQuery +=      " AND GWB.D_E_L_E_T_ = ' '"
				cQuery +=   " LEFT JOIN "+RetSqlName('GUG')+" GUG"
				cQuery +=       " ON GUG_FILIAL = ''"
				cQuery +=      " AND GUG_CDUNIT = ''"
				cQuery +=      " AND GUG.D_E_L_E_T_ = ' '"
				cQuery +=   " INNER JOIN "+RetSqlName('GW8')+" GW8"
				cQuery +=       " ON GW8_FILIAL = GW1_FILIAL"
				cQuery +=      " AND GW8_CDTPDC = GW1_CDTPDC"
				cQuery +=      " AND GW8_EMISDC = GW1_EMISDC"
				cQuery +=      " AND GW8_SERDC  = GW1_SERDC"
				cQuery +=      " AND GW8_NRDC   = GW1_NRDC"
				cQuery +=      " AND GW8.D_E_L_E_T_ = ' '"
				cQuery +=   " WHERE  GW1_FILIAL = '"+GW1->GW1_FILIAL+"'"
				cQuery +=      " AND GW1_CDTPDC = '"+GW1->GW1_CDTPDC+"'"
				cQuery +=      " AND GW1_EMISDC = '"+GW1->GW1_EMISDC+"'"
				cQuery +=      " AND GW1_SERDC  = '"+GW1->GW1_SERDC +"'"
				cQuery +=      " AND GW1_NRDC   = '"+GW1->GW1_NRDC  +"'"
				cQuery +=      " AND GW1.D_E_L_E_T_ = ''"
				If Len(oSection2:AUSERFILTER) > 0 
					If oSection2:AUSERFILTER[1][3] <> '' 
						cQuery += " AND ( " + oSection2:AUSERFILTER[1][3] + " )" 
					EndIf
				EndIf				
				cQuery := ChangeQuery(cQuery)
				cAliasCof := GetNextAlias()
				DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasCof,.F.,.T.)

				If !(cAliasCof)->(Eof())

					aConferen[PESOR,3] += (cAliasCof)->GW8_PESOR
					aConferen[PESOC,3] += (cAliasCof)->GW8_PESOC
					aConferen[VALDC,3] += (cAliasCof)->GW8_VALOR

					If (cAliasCof)->GWB_QTDE > 0
						aConferen[QTVOL,3] += (cAliasCof)->GWB_QTDE
						aConferen[VOLUM,3] += (cAliasCof)->GUG_VOLUME * (cAliasCof)->GWB_QTDE
					Else
						aConferen[QTVOL,3] += (cAliasCof)->GW8_QTDE
						aConferen[VOLUM,3] += (cAliasCof)->GW8_VOLUME
					EndIf

				EndIf

				(cAliasCof)->(DbCloseArea())

				cQuery := "SELECT GWH_NRCALC,"
				cQuery +=       " SUM(GWF_VLISS)  GWF_VLISS,"
				cQuery +=       " SUM(GWF_PCICMS) GWF_PCICMS,"
				cQuery +=       " SUM(GWF_VLICMS) GWF_VLICMS,"
				cQuery +=       " SUM(GWI_VLFRET) GWI_VLFRET,"
				cQuery +=       " GWF_CIDORI,"
				cQuery +=       " GWF_CIDDES,"
				cQuery +=       " GV2_CATVAL"
				cQuery +=  " FROM "+RetSqlName('GWH')+" GWH"
				cQuery +=   " INNER JOIN "+RetSqlName('GWF')+" GWF"
				cQuery +=       " ON GWF_FILIAL = GWH_FILIAL"
				cQuery +=      " AND GWF_NRCALC = GWH_NRCALC"
				cQuery +=      " AND GWF_TPCALC = '"+GW3->GW3_TPDF+"'"
				If lTrpNota
					cQuery +=   " AND GWF_TRANSP = '"+GW3->GW3_EMISDF+"'"
				EndIf
				cQuery +=      " AND GWF.D_E_L_E_T_ = ' '"
				cQuery +=   " LEFT JOIN "+RetSqlName('GWI')+" GWI"
				cQuery +=       " ON GWI_FILIAL = GWH_FILIAL"
				cQuery +=      " AND GWI_NRCALC = GWH_NRCALC"
				cQuery +=      " AND GWI_TOTFRE = '1'"
				cQuery +=      " AND GWI.D_E_L_E_T_ = ' '"
				cQuery +=   " LEFT JOIN "+RetSqlName('GV2')+" GV2"
				cQuery +=       " ON GV2_FILIAL = '"+xFilial('GV2')+"'"
				cQuery +=      " AND GWI_CDCOMP = GV2_CDCOMP"
				cQuery +=      " AND GV2.D_E_L_E_T_ = ' '"
				cQuery += " WHERE    GWH_FILIAL = '"+GW1->GW1_FILIAL+"'"
				cQuery +=      " AND GWH_CDTPDC = '"+GW1->GW1_CDTPDC+"'"
				cQuery +=      " AND GWH_EMISDC = '"+GW1->GW1_EMISDC+"'"
				cQuery +=      " AND GWH_SERDC  = '"+GW1->GW1_SERDC +"'"
				cQuery +=      " AND GWH_NRDC   = '"+GW1->GW1_NRDC  +"'"
				cQuery +=      " AND GWH.D_E_L_E_T_ = ' '"
				cQuery +=  " GROUP BY GWH_NRCALC,GWF_CIDORI,GWF_CIDDES,GV2_CATVAL"
				cQuery := ChangeQuery(cQuery)
				cAliasCal := GetNextAlias()
				DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasCal,.F.,.T.)

				lFirstCalc := .T.

				While !(cAliasCal)->(Eof())

					// Deve realizar a somatória apenas uma vez por cálculo e tipo para não duplicar os valores
					If AScan(aCalcRel, {|x| x == (cAliasCal)->GWH_NRCALC+(cAliasCal)->GV2_CATVAL}) > 0
						(cAliasCal)->(DbSkip())
						Loop
					EndIf

					AAdd(aCalcRel,(cAliasCal)->GWH_NRCALC+(cAliasCal)->GV2_CATVAL)

					If lFirstCalc
						If (cAliasCal)->GWF_CIDORI == (cAliasCal)->GWF_CIDDES
							aConferen[ALQTA,3] := aConferen[ALQTA,2] // Recebe do próprio documento de frete
							aConferen[VLIMP,3] += (cAliasCal)->GWF_VLISS
						Else
							aConferen[ALQTA,3] := (cAliasCal)->GWF_PCICMS
							aConferen[VLIMP,3] += (cAliasCal)->GWF_VLICMS
						EndIf
					EndIf

					aConferen[VLTOT,3] += (cAliasCal)->GWI_VLFRET

					Do Case
						Case (cAliasCal)->GV2_CATVAL == "1"  // Frete Unidade
							aConferen[FRTUN,3] += (cAliasCal)->GWI_VLFRET
						Case (cAliasCal)->GV2_CATVAL == "2"  // Frete Valor
							aConferen[FRTVL,3] += (cAliasCal)->GWI_VLFRET
						Case (cAliasCal)->GV2_CATVAL == "3"  // Taxas
							aConferen[TAXAS,3] += (cAliasCal)->GWI_VLFRET
						Case (cAliasCal)->GV2_CATVAL == "4"  // Valor do Pedagio
							aConferen[VLPED,3] += (cAliasCal)->GWI_VLFRET
					EndCase

					lFirstCalc := .F.

					(cAliasCal)->(DbSkip())

				EndDo

				(cAliasCal)->(DbCloseArea())

			EndIf

			(cAliasGW3)->(DbSkip())

		EndDo

		oSection2:Finish()

		// Imprime dados da conferência
		oSection3:Init()

		For nI := 1 To Len(aConferen)

				nInd := nI

				oSection3:PrintLine()

		Next

		oSection3:Finish()

		cQuery := "SELECT GWA_FILIAL,"
		cQuery +=       " GWA_CDESP,"
		cQuery +=       " GWA_CDEMIT,"
		cQuery +=       " GWA_SERIE,"
		cQuery +=       " GWA_NRDOC,"
		cQuery +=       " GWA_DTMOV,"
		cQuery +=       " GWA_CDTRAN,"
		cQuery +=       " GWA_CTACRE,"
		cQuery +=       " GWA_CTADEB,"
		cQuery +=       " GWA_VLMOV,"
		cQuery +=       " GWA_DSHIST,"
		cQuery +=       " GWA_SITCTB"
		cQuery +=  " FROM " + RetSqlName('GWA')
		cQuery += " WHERE GWA_FILIAL = '"+cFilDF+"'"
		cQuery +=   " AND GWA_TPDOC  = '2'" // CTRC/NFS
		cQuery +=   " AND GWA_CDESP  = '"+cEspDF+"'"
		cQuery +=   " AND GWA_CDEMIT = '"+cEmiDF+"'"
		cQuery +=   " AND GWA_SERIE  = '"+cSerDF+"'"
		cQuery +=   " AND GWA_NRDOC  = '"+cNumDF+"'"
		cQuery +=   " AND GWA_DTEMIS = '"+cDtEDF+"'"
		cQuery +=   " AND D_E_L_E_T_ = ' '"
		If Len(oSection4:AUSERFILTER) > 0
			If oSection4:AUSERFILTER[1][3] <> ''  
				cQuery += " AND ( " + oSection4:AUSERFILTER[1][3] + " )"
			EndIf 
		EndIf		
		cQuery += " ORDER BY " + SqlOrder(GWA->(IndexKey(1))) // GWA_FILIAL+GWA_TPDOC+GWA_CDESP+GWA_CDEMIT+GWA_SERIE+GWA_NRDOC+DTOS(GWA_DTEMIS)
		cQuery := ChangeQuery(cQuery)
		cAliasGWA := GetNextAlias()
		DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasGWA,.F.,.T.)
		TcSetField(cAliasGWA,'GWA_DTMOV','D',8,0)
		oSection4:Init()

		While !(cAliasGWA)->(Eof())

			oSection4:PrintLine() // Imprime a grade contábil

			(cAliasGWA)->(DbSkip())

		EndDo

		oSection4:Finish()

		(cAliasGWA)->(DbCloseArea())

		oReport:Skipline()

	EndDo

	If oReport:Cancel()
		oReport:CancelPrint()
	EndIf

	oSection1:Finish()

	(cAliasGW3)->(DbCloseArea())

Return

// -----------------------------------------------------------
/*/{Protheus.doc} MntExpFil
Monta expressão utilizada para filtrar filial no SQL principal
do relatório

@param   aSelFil  Array retornado pela função GetGCList()

@author  Guilherme A. Metzger
@since   17/03/2016
@version 1.0
@obs     Para os casos em que se utiliza Gestão de Empresas
/*/
// -----------------------------------------------------------
Static Function MntExpFil(aSelFil)
Local cExpFil := ""

	If !Empty(aSelFil)
		If Len(aSelFil) > 1
			AEval(aSelFil, { | x | cExpFil += Iif(cExpFil=="",x,"','"+x) } )
			cExpFil := "GW3_FILIAL IN ('" + cExpFil + "') AND"
		Else
			cExpFil := "GW3_FILIAL = '" + aSelFil[1] + "' AND"
		EndIf
	EndIf

Return cExpFil

// -----------------------------------------------------------
/*/{Protheus.doc} MntExpSit
Monta expressão utilizada para filtrar as situações do documento
de frete parametrizados na impressão do relatório

@author  Guilherme A. Metzger
@since   17/03/2016
@version 1.0
/*/
// -----------------------------------------------------------
Static Function MntExpSit()
Local cExpSit := AllTrim(Str(MV_PAR13))

	If cExpSit == "5" // Todos
		cExpSit := ""
	Else
		cExpSit := " = '"+cExpSit+"'"
	EndIf

Return cExpSit

// -----------------------------------------------------------
/*/{Protheus.doc} MntExpTpDf
Monta expressão utilizada para filtrar os tipos de documento
de frete parametrizados na impressão do relatório

@author  Guilherme A. Metzger
@since   17/03/2016
@version 1.0
/*/
// -----------------------------------------------------------
Static Function MntExpTpDf()
Local cExpTpDf := ""
Local cTipos   := ""
Local nI       := 1

	cTipos += Iif(MV_PAR14==1,"1","")
	cTipos += Iif(MV_PAR15==1,"2","")
	cTipos += Iif(MV_PAR16==1,"3","")
	cTipos += Iif(MV_PAR17==1,"4","")
	cTipos += Iif(MV_PAR18==1,"5","")
	cTipos += Iif(MV_PAR19==1,"6","")
	cTipos += Iif(MV_PAR20==1,"7","")

	If Len(cTipos) > 1
		For nI := 1 To Len(cTipos)
			If cExpTpDf == ""
				cExpTpDf += SubStr(cTipos,nI,1)
			Else
				cExpTpDf += "','" + SubStr(cTipos,nI,1)
			EndIf
		Next
		cExpTpDf := " IN ('" + cExpTpDf + "')"
	Else
		cExpTpDf := " = '" + cTipos + "'"
	EndIf

Return cExpTpDf