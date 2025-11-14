#INCLUDE "SM4C100.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³SM4C100   ³ Autor ³Daniel A. M. Moreira   ³ Data ³06/06/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri??o ³Impressao do Relatorio de Correlacao Release 3.             ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SM4C100()
Local cPerg      := "M4C100"
Local cTitulo	  := STR0001										//"Relatorio de Correlacao"
Local aPerg      := {;
						{cPerg,"01","NSU Inicial","¿NSU Inicial","Initial NSU","mv_ch1","C",10,0,0,"G","","mv_par01","","","","      ","","","","","","","","","","","","","","","","","","","","",""},;
						{cPerg,"02","NSU Final","¿NSU Final","Final NSU","mv_ch2","C",10,0,0,"G","","mv_par02","","","",Replicate("Z",10),"","","","","","","","","","","","","","","","","","","","",""},;
						{cPerg,"03","De Emissao","¿De emision ?","From Issue Date ?","mv_ch3","D",8,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","",""},;
						{cPerg,"04","Ate Emissao","¿A emision ?","To Issue Date ?","mv_ch4","D",8,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","",""}}

If GetMv("Mv_Estado") == "SC"

	CreateSX1(aPerg)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para parametros                         ³
	//³ mv_par01               Da NSU                                ³
	//³ mv_par02               Ate a NSU                             ³
	//³ mv_par03               Da Emissao                            ³
	//³ mv_par04               Ate Emissao                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	
	Pergunte(cPerg,.F.)
	
	If FindFunction("TRepInUse") .And. TRepInUse()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Interface de impressao                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oReport:= ReportDef(cPerg)
		oReport:PrintDialog()
	Else	
		SM4C100R3(cTitulo, cPerg)
	EndIf
	
Else

	Aviso(STR0012,STR0013,{STR0014})
	
EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³Wilson Jorge Tedokon ³ Data ³31.01.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri??o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpO1: Objeto do relatorio                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef(cPerg)
Local oReport 
Local oSec1
Local oSec11
Local oSec12

DbSelectArea("SD9")		// Numeracao de Documentos
DbSetOrder(3)			// NSU,Serie,Doc

oReport:= TReport():New("SM4C100",STR0001, cPerg, {|oReport| ReportPrint(oReport)},STR0001)

oReport:SetLandScape()
oReport:SetTotalInLine(.F.)

// Sintetico
oSec1 := TRSection():New(oReport,STR0001,{"SD9"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,.F.,,,.T.)
oSec1:SetTotalInLine(.F.)

TRCell():New(oSec1,"cNsu"			,"SD9",RetTitle("D9_NSU")		,PesqPict("SD9","D9_NSU")		,TamSX3("D9_NSU")[1]		,/*lPixel*/, {|| D9_NSU})
TRCell():New(oSec1,"cSerie"			,"SD9",RetTitle("D9_SERIE")		,PesqPict("SD9","D9_SERIE")		,TamSX3("D9_SERIE")[1]	,/*lPixel*/, {|| D9_SERIE})
TRCell():New(oSec1,"cDoc"			,"SD9",RetTitle("D9_DOC")		,PesqPict("SD9","D9_DOC")		,TamSX3("D9_DOC")[1]		,/*lPixel*/, {|| D9_DOC})
TRCell():New(oSec1,"cDtUso"			,"SD9",RetTitle("D9_DTUSO")		,PesqPict("SD9","D9_DTUSO")		,TamSX3("D9_DTUSO")[1]	,/*lPixel*/, {|| D9_DTUSO})
TRCell():New(oSec1,"cHora"			,"SD9",RetTitle("D9_HORA")		,"@R 99:99"						,TamSX3("D9_HORA")[1]	,/*lPixel*/, {|| D9_HORA})
TRCell():New(oSec1,"cMotivo"		,"SD9",RetTitle("D9_MOTIVO")	,PesqPict("SD9","MOTIVO")		,TamSX3("D9_MOTIVO")[1]	,/*lPixel*/, {|| D9_MOTIVO})
TRCell():New(oSec1,"nValBrutS"		,"SD9",STR0004					,PesqPict("SF2","F2_VALBRUT")	,TamSX3("F2_VALBRUT")[1]	,/*lPixel*/, {|| SF2->F2_VALBRUT})
TRCell():New(oSec1,"nValBrutE"		,"SD9",STR0005					,PesqPict("SF1","F1_VALBRUT")	,TamSX3("F1_VALBRUT")[1]	,/*lPixel*/, {|| SF1->F1_VALBRUT})

TRPosition():New(oSec1,"SF2",1,{|| xFilial( "SF2" )+SD9->D9_DOC+SD9->D9_SERIE })
TRPosition():New(oSec1,"SF1",1,{|| xFilial( "SF1" )+SD9->D9_DOC+SD9->D9_SERIE })

oSec11 := TRSection():New(oSec1,STR0015,{"SD2", "SB1"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,.F.)
oSec11:SetTotalInLine(.F.)
	
TRCell():New(oSec11,"cCod"			,"SD2",RetTitle("B1_CODPROD")		,PesqPict("SD2","D2_CODPROD")		,TamSX3("D2_CODPROD")[1]	,/*lPixel*/, {|| D2_CODPROD})
TRCell():New(oSec11,"cDesc"			,"SD2",RetTitle("B1_DESCRI")		,PesqPict("SB1","B1_DESCRI")		,26							,/*lPixel*/, {|| SubStr(Posicione("SB1",1,D2_CODPROD,"B1_DESCRI"),1,26)})
TRCell():New(oSec11,"nSaldo"		,"SB2",STR0006						,PesqPict("SB2","B2_VATU1")			,TamSX3("B2_VATU1")[1]	,/*lPixel*/, {|| SMCalEst(SD2->D2_CODPROD,SD2->D2_LOCAL,SD2->D2_EMISSAO+1,SD2->D2_LOTE)[1]},"RIGHT",,"RIGHT")

oSec12 := TRSection():New(oSec1,STR0016,{"SD1", "SB1"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,.F.)
oSec12:SetTotalInLine(.F.)

TRCell():New(oSec12,"cCod"			,"SD1",RetTitle("B1_CODPROD")		,PesqPict("SD1","D1_CODPROD")		,TamSX3("D1_CODPROD")[1]	,/*lPixel*/, {|| D1_CODPROD})
TRCell():New(oSec12,"cDesc"			,"SD1",RetTitle("B1_DESCRI")		,PesqPict("SB1","B1_DESCRI")		,26							,/*lPixel*/, {|| SubStr(Posicione("SB1",1,D1_CODPROD,"B1_DESCRI"),1,26)})
TRCell():New(oSec12,"nSaldo"		,"SB2",STR0006						,PesqPict("SB2","B2_VATU1")			,TamSX3("B2_VATU1")[1]	,/*lPixel*/, {|| SMCalEst(SD1->D1_CODPROD,SD1->D1_LOCAL,SD1->D1_EMISSAO+1,SD1->D1_LOTE)[1]})

Return oReport

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrin³ Autor ³Wilson Jorge Tedokon   ³ Data ³31.01.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri??o ³A funcao estatica ReportDef devera ser criada para todos os ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportPrint(oReport)
Local oSec1      := oReport:Section(1)
Local oSec11     := oReport:Section(1):Section(1)
Local oSec12     := oReport:Section(1):Section(2)
Local cFiltro    := 	"SD9->D9_FILIAL=='" + xFilial("SD9") + "'" +;
						".And.SD9->D9_NSU >='" + mv_par01 + "'" +;
						".And.SD9->D9_NSU <='" + mv_par02 + "'" +;
						".And.DtoS(SD9->D9_DTUSO)>='" + DtoS(mv_par03) + "'" +;
						".And.DtoS(SD9->D9_DTUSO)<='" + DtoS(mv_par04) + "'"
						
Local aBuffSaida := {} //Buffer de notas de saida apresentadas
																		
oSec1:SetFilter(cFiltro)

//Sempre retorna true, mas arruma a visibilidade das colunas de valor bruto.
oSec1:SetLineCondition({|| VeriDoc(@aBuffSaida,oSec1) })

oSec11:SetRelation({|| xFilial("SD9")+SD9->(D9_DOC+D9_SERIE) },"SD2", 1 , .T. )
oSec11:SetParentFilter( { |cParam| SD2->(D2_DOC+D2_SERIE) == cParam },{ ||SD9->(D9_DOC+D9_SERIE)})
oSec11:SetLineCondition({||  SMCalEst(SD2->D2_CODPROD,SD2->D2_LOCAL,SD2->D2_EMISSAO+1,SD2->D2_LOTE)[1] < 0})

oSec12:SetRelation({|| xFilial("SD9")+SD9->(D9_DOC+D9_SERIE) },"SD1", 1 , .T. )
oSec12:SetParentFilter( { |cParam| SD1->(D1_DOC+D1_SERIE) == cParam },{ ||SD1->(D1_DOC+D1_SERIE)})
oSec12:SetLineCondition({||  SMCalEst(SD1->D1_CODPROD,SD1->D1_LOCAL,SD1->D1_EMISSAO+1,SD1->D1_LOTE)[1] < 0})
TRPosition():New(oSec12,"SD1",1,{|| xFilial( "SD1" )+SD1->(D1_DOC+D1_SERIE) })

oSec1:Print()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³SM4C100R3 ³ Wilson Jorge Tedokon          ³ Data ³03/02/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri??o ³Impressao do Relatorio de Correlacao Release 3.             ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SM4C100R3(cTitulo, cPerg)
Local cNomeProg  := "SM4C100"

Private nLastKey   := 0

SetPrint(cNomeProg,@cTitulo,cPerg,220,.F.,.T.)

If nLastKey == 27
	dbClearFilter()
	Return
Endif

SetDefault()

If nLastKey == 27
	dbClearFilter()
	Return
Endif

RptStatus({|lEnd| M4C100Imp(@lEnd,cNomeProg, cTitulo)},cTitulo)

EndPrint()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun??o    ³ M4C100Imp³ Autor ³ Daniel A. M. Moreira  ³ Data ³ 06/06/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri??o ³ Impressao do relatorio                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR012			                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function M4C100Imp(lEnd, cNomeProg, cTitulo)
//                                     1         2         3         4         5         6         7         8         9        10        11        12        13
//                            012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901
Local Cabec1   := STR0009 // "NSU         Serie Documento   Data Uso Hr Uso Motivo    							               V.Bruto (Saida) V. Bruto (Entrada)"
						  //  XXXXXXXXXX XXX   XXXXXX    99/99/99  99:99 XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX 999.999.999,99     999.999.999,99
Local Cabec2   := STR0010 // "Codigo          Descricao                            Saldo R$"
                          //  XXXXXXXXXXXXXXX XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX 999.999.999,99
Local cIndex   :=""	
Local cCondicao:= ""
Local cAliasSD9:= "SD9"
Local cQuery   := ""
Local nSD9     := 0
Local aStruSD9 := {}
Local cAlias   := ""
Local nSaldo   := 0
Local aSalAlmox:= {}
Local li       := 99
Local bEval 
Local oSetPrint:= GetObjPrinter()
Local cArq        := CriaTrab("",.F.)

//Variável que guarda as notas de saída que já foram apresentadas, para não apresentar duplicidade quando houver notas de entrada
//e saida com o mesmo número e série
Local aBuffSaida := {}


PRIVATE Tamanho	:= "M"
PRIVATE aReturn := {STR0007, 1,STR0008, 2, 2, 1, "",0 }		//"Zebrado"###"Administracao"
PRIVATE M_PAG	:= 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seta as configuracoes da impressora                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oSetPrint:SendPrtInfo()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Filtragem do relatório                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SD9")

DbSelectArea("SD9")		// Numeracao de Documentos
DbSetOrder(3)			// NSU,Serie,Doc
cFilialSD9 := xFilial("SD9")
cNomArq    := CriaTrab("",.F.)
cIndex:="D9_FILIAL+D9_NSU+D9_SERIE+D9_DOC"	

cCondicao := "SD9->D9_FILIAL=='" + cFilialSD9 + "'"
cCondicao += ".And.SD9->D9_NSU >='" + mv_par01 + "'"
cCondicao += ".And.SD9->D9_NSU <='" + mv_par02 + "'"
cCondicao += ".And.DtoS(SD9->D9_DTUSO)>='" + DtoS(mv_par03) + "'"
cCondicao += ".And.DtoS(SD9->D9_DTUSO)<='" + DtoS(mv_par04) + "'"

IndRegua("SD9",cNomArq,cIndex,,cCondicao,STR0011) //"Selecionando Registros..."	

While !Eof() 

	If li > 55
		//li := (Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,IIF(aReturn[4]==1,15,18))+1)
		li := (Cabec(cTitulo,Cabec1,"",cNomeProg,Tamanho,IIF(aReturn[4]==1,15,18))+1)		
	EndIf

	@ li,000 PSAY (cAliasSD9)->D9_NSU
	@ li,013 PSAY (cAliasSD9)->D9_SERIE
	@ li,018 PSAY (cAliasSD9)->D9_DOC
	@ li,030 PSAY (cAliasSD9)->D9_DTUSO
	@ li,039 PSAY (cAliasSD9)->D9_HORA   Picture "@R 99:99"
	@ li,046 PSAY (cAliasSD9)->D9_MOTIVO

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se a nota e saida ou entrada                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cAlias := ""
	dbSelectArea("SF2")
	dbSetOrder(1)
	If EvalSaida(@aBuffSaida,cAliasSD9)
		@ li,100 PSAY SF2->F2_VALBRUT Picture PesqPict("SF2","F2_VALBRUT",14)
		cAlias := "SF2"
		SD2->(dbSetOrder(1))
		SD2->(dbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA+SF2->F2_TIPO))
		bEval := {|| xFilial("SF2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA+SF2->F2_TIPO ==  xFilial("SD2")+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA+SD2->D2_TIPO}
	Else
		dbSelectArea("SF1")
		dbSetOrder(1)
		If dbSeek(xFilial("SF1")+(cAliasSD9)->D9_DOC+(cAliasSD9)->D9_SERIE)
			@ li,119 PSAY SF1->F1_VALBRUT Picture PesqPict("SF2","F2_VALBRUT",14)
			cAlias := "SF1"
			SD1->(dbSetOrder(1))
			bEval := {|| SD1->(dbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA+SF1->F1_TIPO)) }
			bEval := {||  xFilial("SF1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA+SF1->F1_TIPO ==  xFilial("SD1")+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA+SD1->D1_TIPO  }		
		EndIf
	EndIf
    li++
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se a nota deixou o saldo do produto negativo, em caso positivo,³
	//³imprime o item da nota.                                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
	
	If !Empty(cAlias)
		While Eval(bEval)
			aSalAlmox:= {}
			If cAlias == "SF2" 		
				// Busca saldo do produto a partir da data do ultimo fechamento, ate a emissao
				// da nota + 1 dia (se nao somarmos 1 dia, a funcao na considera as notas do dia da emissao da nota)
				aSalAlmox:= SMCalEst(SD2->D2_CODPROD,SD2->D2_LOCAL,SD2->D2_EMISSAO+1,SD2->D2_LOTE)
				SB1->(dbSetOrder(1))
				SB1->(dbSeek(xFilial("SB1")+SD2->D2_CODPROD))
			Else
				aSalAlmox:= SMCalEst(SD1->D1_CODPROD,SD1->D1_LOCAL,SD1->D1_EMISSAO+1,SD1->D1_LOTE)
				SB1->(dbSetOrder(1))
				SB1->(dbSeek(xFilial("SB1")+SD1->D1_CODPROD))
			EndIf
	
			If (Len(aSalAlmox) > 0) .And. (aSalAlmox[1] < 0)
				nSaldo := aSalAlmox[1]
				li++
				@ li,000 PSAY Cabec2
				li++
				@ li,000 PSAY Replicate("-",65)
				li++				
				@ li,000 PSAY SB1->B1_CODPROD
				@ li,016 PSAY SubStr(SB1->B1_DESCRI,1,26)
				@ li,047 PSAY nSaldo Picture PesqPict("SB2","B2_VATU1",14)
			    li+=2
			EndIf
			
			IIf(cAlias == "SF2",SD2->(dbSkip()),SD1->(dbSkip()))
			
		EndDo
	EndIf
		
	dbSelectArea(cAliasSD9)
	dbSkip()
	
EndDo
(cAliasSD9)->(dbCloseArea())

If File(cArq)
	FErase(cArq)
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} EvalSaida
 Verifica se o documento de saída já foi utilizado no relatório
@param aBuffSaida Tipo: ARRAY variável buffer com as notas que já 
		foram impressas
		
@obs criado para suprimir a falta de um campo "Origem" na tabela SD9.
@author Felipe Leno
@since 11/09/2012
/*/
//-------------------------------------------------------------------
Static Function EvalSaida(aBuffSaida,cAliasSD9)
Local lRet := .F.

//Verifica primeiramente se acha uma nota com mesmo doc/serie
If (dbSeek(xFilial("SF2")+(cAliasSD9)->D9_DOC+(cAliasSD9)->D9_SERIE))
	
	//Se encontrar documento, verifica se está no buffer, se não estiver, adiciona e permite a utilização
	If (AScan(aBuffSaida,xFilial("SF2")+SF2->F2_DOC+SF2->F2_SERIE)==0)
		Aadd(aBuffSaida,xFilial("SF2")+SF2->F2_DOC+SF2->F2_SERIE)
		lRet:= .T.		
	EndIf 
EndIf


Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} VeriDoc
 Verifica a visibilidade dos campos de valor bruto no TReport
@param aBuffSaida Tipo: ARRAY variável buffer com as notas que já 
		foram impressas
		
@obs criado para suprimir a falta de um campo "Origem" na tabela SD9.
@author Felipe Leno
@since 11/09/2012
/*/
//-------------------------------------------------------------------
Static Function VeriDoc(aBuffSaida,oSec)

If (AScan(aBuffSaida,xFilial("SF2")+SF2->F2_DOC+SF2->F2_SERIE)==0)
	oSec:Cell("nValBrutS"):Show()
	oSec:Cell("nValBrutE"):Hide()
	Aadd(aBuffSaida,xFilial("SF2")+SF2->F2_DOC+SF2->F2_SERIE)
Else
	oSec:Cell("nValBrutE"):Show()
	oSec:Cell("nValBrutS"):Hide()
EndIf


Return .T.