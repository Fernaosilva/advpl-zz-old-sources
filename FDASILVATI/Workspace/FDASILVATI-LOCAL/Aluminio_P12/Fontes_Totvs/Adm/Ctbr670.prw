#Include "CTBR670.Ch"
#Include "PROTHEUS.Ch"

#define TAM_CEL	18


// 17/08/2009 -- Filial com mais de 2 caracteres

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ CTBR670	³ Autor ³ Marcos S. Lobo	    ³ Data ³ 12.02.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relacao de Lotes/Documentos nao Batidos					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ CTBR670()												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGACTB - CONR420 convertido para o SIGACTB.				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBR670()

If FindFunction("TRepInUse") .And. TRepInUse()
	CTBR670R4()
Else
	Return CTBR670R3()
EndIf

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ CTBR670R4 ³ Autor³ Gustavo Henrique		³ Data ³ 05/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relacao de Lotes/Documentos nao Batidos	- Release 4       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ CTBR670R4()												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGACTB - CONR420 convertido para o SIGACTB.				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBR670R4()

local aArea	:= GetArea()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Interface de impressao                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oReport := ReportDef()

CtAjustSx1( "CTR670" )

If !Empty( oReport:uParam )
	Pergunte( oReport:uParam, .F. )
EndIf	

oReport:PrintDialog()

RestArea(aArea)

Return                                



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportDef ³ Autor ³ Gustavo Henrique      ³ Data ³05/07/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Esta funcao tem como objetivo definir as secoes, celulas,   ³±±
±±³          ³totalizadores do relatorio que poderao ser configurados     ³±±
±±³          ³pelo relatorio.                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³EXPO1: Objeto do relatório                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Alias da tabela de Planilha Orcamentaria (AK1)       ³±±
±±³          ³ExpC2: Alias da tabela de Contas da Planilha (Ak3)          ³±±
±±³          ³ExpC3: Alias da tabela de Revisoes da Planilha (AKE)        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()

Local lUseDocHis	:= X3USADO("CTC_DOCHIS")

Local oReport
Local oLote    
Local oDifLanc   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Criacao do componente de impressao                                      ³
//³                                                                        ³
//³TReport():New                                                           ³
//³ExpC1 : Nome do relatorio                                               ³
//³ExpC2 : Titulo                                                          ³
//³ExpC3 : Pergunte                                                        ³
//³ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  ³
//³ExpC5 : Descricao                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//"Este programa tem o objetivo de emitir a rela‡„o de "
//"documentos onde d‚bito nao bate com o credito."
//"Relacao de Lancamentos com Diferenca"
oReport := TReport():New( "CTBR670", OemToAnsi(STR0005), "CTR670", { |oReport| ReportPrint(oReport) }, OemToAnsi(STR0001)+OemToAnsi(STR0002) )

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
oDoc  := TRSection():New( oReport, STR0020,{"CTC"},, .F., .F. )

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
TRCell():New( oDoc, "CTC_DATA"  , "CTC",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oDoc, "CTC_LOTE"  , "CTC",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oDoc, "CTC_SBLOTE", "CTC",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
If cPaisLoc == "ARG" .And. lUseDocHis
	TRCell():New( oDoc, "CTC_DOCHIS", "CTC",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
EndIf

oDoc:SetHeaderPage()

oLote := TRSection():New( oReport, STR0021,{"CT6","CTC"},, .F., .F. )

TRCell():New( oLote, "CT6_DATA"  , "CT6",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oLote, "CT6_LOTE"  , "CT6",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oLote, "CT6_SBLOTE", "CT6",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
If cPaisLoc == "ARG" .And. lUseDocHis
	TRCell():New( oLote, "CTC_DOCHIS", "CTC",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,{|| CTBR670HCL(.T.) })
EndIf

oLote:SetHeaderPage()

oDifLanc := TRSection():New( oReport, STR0022, {"CT2"},, .F., .F. ) //"Lancamentos"

TRCell():New( oDifLanc, "CT2_DOC"   , "CT2",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oDifLanc, "CT2_LINHA" , "CT2",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oDifLanc, "CT2_DC"    , "CT2",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oDifLanc, "CT2_DEBITO", "CT2",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oDifLanc, "CT2_CREDIT", "CT2",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oDifLanc, "CT2_VALOR" , "CT2",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oDifLanc, "CT2_HIST"  , "CT2",/*Titulo*/,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
oDifLanc:NoUserFilter({'CT2'})
oDifLanc:SetHeaderPage()

oTotais := TRSection():New( oReport, STR0023,,, .F., .F. ) //"Total"

TRCell():New( oTotais, "TOT_DEBITO" ,,OemToAnsi(STR0011),Tm(0,17),TAM_CEL/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)	//Total Debito
TRCell():New( oTotais, "TOT_CREDITO",,OemToAnsi(STR0010),Tm(0,17),TAM_CEL/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)	//Total Credito
TRCell():New( oTotais, "TOT_DIFER"  ,,OemToAnsi(STR0012),Tm(0,17),TAM_CEL/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)	//"Diferenca:"
TRCell():New( oTotais, "TOT_INF"    ,,OemToAnsi(STR0016),Tm(0,17),TAM_CEL/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)	//"Total Informado"
TRCell():New( oTotais, "TOT_DIG"    ,,OemToAnsi(STR0017),Tm(0,17),TAM_CEL/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)	//"Total "
TRCell():New( oTotais, "TOT_DIFINF" ,,OemToAnsi(STR0018),Tm(0,17),TAM_CEL/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)	//"Diferenca:"
       
oTotais:Cell( "TOT_INF" ):Disable()
oTotais:Cell( "TOT_DIG" ):Disable()
oTotais:Cell( "TOT_DIFINF" ):Disable()

oTotGer := TRSection():New( oReport, STR0014,,, .F., .F. ) //"Total Geral"

// Total Debito ### Total Credito ### "Diferenca:"
TRCell():New( oTotGer, "TOTG_DEBITO",,OemToAnsi(STR0014) + CRLF + OemToAnsi(STR0011),Tm(0,17),TAM_CEL/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oTotGer, "TOTG_CREDIT",,Space(01) + CRLF + OemToAnsi(STR0010),Tm(0,17),TAM_CEL/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)
TRCell():New( oTotGer, "TOTG_DIFER" ,,Space(01) + CRLF + OemToAnsi(STR0012),Tm(0,17),TAM_CEL/*Tamanho*/,/*lPixel*/,/*CodeBlock*/)

oReport:SetPortrait()

Return(oReport)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrint³ Autor ³Gustavo Henrique      ³ Data ³06/07/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Imprime o relatorio definido pelo usuario de acordo com as  ³±±
±±³          ³secoes/celulas criadas na funcao ReportDef definida acima.  ³±±
±±³          ³Nesta funcao deve ser criada a query das secoes se SQL ou   ³±±
±±³          ³definido o relacionamento e filtros das tabelas em CodeBase.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³EXPO1: Objeto do relatório                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint( oReport )

Local aArea 	:= GetArea()

Local oCabSec
Local oDoc		:= oReport:Section(1)
Local oLote		:= oReport:Section(2)
Local oDifLanc	:= oReport:Section(3)
Local oTotais   := oReport:Section(4)
Local oTotGer   := oReport:Section(5)
                      
Local dDataDif	:= CtoD( "  /  /  " )
Local cLoteDif	:= ""
Local cSubDif	:= ""
Local cKeyAtu	:= ""
Local dDataAnt	:= CtoD( "  /  /  " )
Local cLoteAnt	:= ""
Local cDataLote := ""

Local nInf		:= 0	// Valor informado no lote/documento
Local nDig		:= 0	// Valor (Soma) dos valores do lancamento.
Local nDeb 		:= 0
Local nCrd 		:= 0
Local nDif 		:= 0
Local nDifInf	:= 0
Local nTotCrdG	:= 0
Local nTotDebG	:= 0

Local bKeyCT2	:= { || }
Local bKeyAtu	:= { || }
Local bDataLote	:= { || }	// Controla a quebra de pagina quando bate documento (mv_par09 == 2)
Local lAllSL		:= If(Empty(mv_par08) .or. mv_par08=="*",.T.,.F.)

MakeAdvplExpr( oReport:uParam )

If mv_par09 == 2	// Verifica documento             

	oLote:Hide()
	oCabSec := oDoc

	cAliasMain := "CTC"

	bKeyCT2	:= { || CT2->( DtoS(CT2_DATA) + CT2_LOTE + CT2_SBLOTE + CT2_DOC ) }
	bKeyAtu 	:= { || CTC->( DtoS(CTC_DATA) + CTC_LOTE + CTC_SBLOTE + CTC_DOC ) }
	bDataLote:= { || CTC->( DtoS(CTC_DATA) + CTC_LOTE ) }
Else

	oDoc:Hide()
	oCabSec := oLote
		
	cAliasMain := "CT6"

	bKeyCT2 	:= { || CT2->( DtoS(CT2_DATA) + CT2_LOTE + CT2_SBLOTE ) }
	bKeyAtu 	:= { || CT6->( DtoS(CT6_DATA) + CT6_LOTE + CT6_SBLOTE ) }
	bDataLote:= { || CT6->( DtoS(CT6_DATA) + CT6_LOTE ) }
EndIf

cFiltroMain	:=	oCabSec:GetAdvplExp()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Filtra tabela principal de documento ou lote                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFilMain 	:= xFilial(cAliasMain)

cFilter := cAliasMain+"->"+cAliasMain+"_FILIAL == '"+cFilMain+"' .and. "
cFilter += "DTOS("+cAliasMain+"->"+cAliasMain+"_DATA) >= '"+DTOS(mv_par01)+"' .and. "
cFilter += "DTOS("+cAliasMain+"->"+cAliasMain+"_DATA) <= '"+DTOS(mv_par02)+"' .and. "
cFilter += cAliasMain+"->"+cAliasMain+"_LOTE >= '"+mv_par03+"' .and. "
cFilter += cAliasMain+"->"+cAliasMain+"_LOTE <= '"+mv_par04+"' .and. "
cFilter += cAliasMain+"->"+cAliasMain+"_MOEDA == '"+mv_par07+"' "

If mv_par09 == 2	// Difereca por documento
	cFilter += " .and. "
	cFilter += cAliasMain+"->"+cAliasMain+"_DOC >= '"+mv_par05+"' .and. "
	cFilter += cAliasMain+"->"+cAliasMain+"_DOC <= '"+mv_par06+"' "
Endif

If !Empty(cFiltroMain)
	cFilter	+=	" .and. "
	cFilter	+=	"("+cFiltroMain+") "
Endif

If !lAllSL
	cFilter += " .and. "+cAliasMain+"->"+cAliasMain+"_TPSALD == '"+mv_par08+"' "
EndIf

(cAliasMain)->( dbSetOrder( 1 ) )

oCabSec:SetFilter( cFilter, (cAliasMain)->( IndexKey() ) )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Filtra tabela de detalhe do lancamento                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lAllSL
	oDifLanc:SetFilter( "CT2->( CT2_MOEDLC == '" +mv_par07+ "' .And. CT2_TPSALD == '" + mv_par08 + "' )" )
Else
	oDifLanc:SetFilter( "CT2->( CT2_MOEDLC == '" +mv_par07+ "' )" )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define bloco de codigo com as variaveis para impressao das celulas de totais  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oTotais:Cell( "TOT_DEBITO" ):SetBlock( { || nDeb } )
oTotais:Cell( "TOT_CREDITO"):SetBlock( { || nCrd } )
oTotais:Cell( "TOT_DIFER"  ):SetBlock( { || nDif } )

oTotais:Cell( "TOT_INF"    ):SetBlock( { || nInf    } )
oTotais:Cell( "TOT_DIG"    ):SetBlock( { || nDig    } )
oTotais:Cell( "TOT_DIFINF" ):SetBlock( { || nDifInf } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia a impressao do relatorio                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CT2->( dbSetOrder(1) )

(cAliasMain)->( MsSeek( cFilMain ) )

oReport:SetMeter( RecCount() )

oCabSec:Init()
oReport:SkipLine()

Do While !oReport:Cancel() .And. (cAliasMain)->( ! EoF() )

    oReport:IncMeter()

	If oReport:Cancel()
   	Exit
   EndIf                
                         
	nInf := Round( &(cAliasMain+"->"+cAliasMain+"_INF"), 2 )
	nDig := Round( &(cAliasMain+"->"+cAliasMain+"_DIG"), 2 )

	// Se nao considera o valor informado, ou se considera o valor informado, mas nao tem 
	// valor ou nao existe diferenca, desconsidera registro.
	If	Round(&(cAliasMain+"->"+cAliasMain+"_DEBITO") - &(cAliasMain+"->"+cAliasMain+"_CREDIT"),2) == 0 .And.;
		( (mv_par11 == 2) .Or. (nInf == 0) .Or. (nInf == nDig) )

		(cAliasMain)->(dbSkip())
		Loop

	Else

		nDeb := 0
		nCrd := 0
		nDif := 0

		// So imprime se encontrar no CT2	
		If CT2->( MsSeek( xFilial("CT2") + Eval( bKeyAtu ), .F. ) )

			If mv_par10 == 1 												// Quebra pagina por lote
				If mv_par09 == 1                       						// Se Bate Lote
					If !Empty(cLoteAnt)										
						oReport:EndPage()									// Quebra direto
						oReport:SkipLine()
					Else
						cLoteAnt := cLoteDif
					EndIf	
				Else														// Se Bate Documento
					If cDataLote <> Eval( bDataLote )						// Se o Lote ou Data atual forem diferentes do anterior			
						If !Empty(cDataLote)
							oReport:EndPage()								// Quebra direto
							oReport:SkipLine()
							cDataLote := Eval( bDataLote )
						Else
							cDataLote := Eval( bDataLote )
						EndIf	
					EndIf
				EndIf		
			EndIf

			oReport:ThinLine()
			oCabSec:PrintLine()
			oDifLanc:Init()
			
			Do While !oReport:Cancel() .And. CT2->( ! EoF() ) .And. Eval( bKeyCT2 ) == Eval( bKeyAtu )
			
				If oReport:Cancel()
					Exit
				EndIf
				
				oDifLanc:PrintLine()		

				If CT2->CT2_DC $ "23CX"
					nCrd += CT2->CT2_VALOR
				EndIf
				
				If CT2->CT2_DC $ "13DX"
					nDeb += CT2->CT2_VALOR
				EndIf
		
				CT2->( dbSkip() )
			
			EndDo	       
			     
			oDifLanc:Finish() 
			oReport:ThinLine()
			
			nDif := Abs( nDeb - nCrd )
			
			If mv_par11 == 1 .And. nInf <> 0
	
				oTotais:Cell( "TOT_INF" ):Enable()
				oTotais:Cell( "TOT_DIG" ):Enable()
				oTotais:Cell( "TOT_DIFINF" ):Enable()

				nDifInf := Abs( nDig - nInf )

			Endif
			              
			oTotais:Init()
			oTotais:PrintLine()
			oTotais:Finish()                                               

			oTotais:Cell( "TOT_INF" ):Disable()
			oTotais:Cell( "TOT_DIG" ):Disable()
			oTotais:Cell( "TOT_DIFINF" ):Disable()
			
			oReport:SkipLine()
			oReport:SkipLine()

			nTotCrdG += nCrd
			nTotDebG += nDeb
           
	    EndIf
	
	EndIf
	
	(cAliasMain)->( dbSkip() )

EndDo

nDifTot := Abs(nTotDebG-nTotCrdG)

oReport:ThinLine()
oTotGer:Init()

oTotGer:Cell( "TOTG_DEBITO" ):SetBlock( { || nTotDebG } )
oTotGer:Cell( "TOTG_CREDIT" ):SetBlock( { || nTotCrdG } )
oTotGer:Cell( "TOTG_DIFER"  ):SetBlock( { || nDifTot  } )

oTotGer:PrintLine()
oTotGer:Finish()
oReport:ThinLine()

oCabSec:Finish()

RestArea( aArea )

Return


/*
-------------------------------------------------------- RELEASE 3 -------------------------------------------------------------
*/




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ CTBR670R3³ Autor ³ Marcos S. Lobo	    ³ Data ³ 12.02.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relacao de Lotes/Documentos nao Batidos - Release 3        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ CTBR670R3()												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGACTB - CONR420 convertido para o SIGACTB.				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBR670R3()

LOCAL cDesc1	:= OemToAnsi(STR0001) //"Este programa tem o objetivo de emitir a rela‡„o de "
LOCAL cDesc2	:= OemToAnsi(STR0002) //"documentos onde d‚bito nao bate com o credito."
LOCAL cDesc3	:= ""
LOCAL wnrel		:= "CTBR670"		  //Nome Default do relatorio em Disco
LOCAL cString	:= "CT2"
Local Tamanho	:= "M"
PRIVATE aReturn := { OemToAnsi(STR0003), 1,OemToAnsi(STR0004), 2, 2, 1, "",1 }  //"Zebrado"###"Administracao"
PRIVATE nomeprog:= "CTBR670"
PRIVATE aLinha	:= {}
PRIVATE nLastKey
PRIVATE cPerg	:= "CTR670"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
li 	 := 80
m_pag  := 1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas 							 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CtAjustSx1( "CTR670" )

If ! Pergunte( cPerg , .T. )
	Return
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros						 ³
//³ mv_par01	  // Da data									 ³
//³ mv_par02	  // Até a data								 	 ³
//³ mv_par03	  // Do lote							 		 ³
//³ mv_par04	  // Ate o lote								 	 ³
//³ mv_par05	  // Do doc                						 ³
//³ mv_par06	  // Ate o documento					 		 ³
//³ mv_par07	  // Moeda ?									 ³
//³ mv_par08	  // Tipo de Saldo ?							 ³
//³ mv_par09	  // Bate? Lote / Documento						 ³
//³ mv_par10	  // Salta pagina por lote ?					 ³
//³ mv_par11	  // Considera Total Informado  ?				 ³
//³ mv_par12	  // Tipo Relatório: Detalhado / Resumido ?		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Doc    Linha Tp Ct Debito            Ct Credito           Valor             HP. Historico
// 000000 xxx   1  11111111111111111111 11111111111111111111 11111111111111111 111 1111111111111111111111111111111111111111
// 012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
// 0        10        20        30        40        50        60        70        80        90        100       110       120       130
Private Titulo	:= STR0005	// "Relacao de Lancamentos com diferenca"
Private Cabec1	:= STR0007	// "Data       Lote Doc    Li Tp Ct Debito            Ct Credito           Valor             Historico"
Private Cabec2	:= STR0013
Private cCancel	:= STR0008	// "***** CANCELADO PELO OPERADOR *****"

WnRel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,"",,Tamanho)

If nLastKey == 27
	Set Filter To
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Set Filter To
	Return
Endif

RptStatus({|lEnd| CTR670Imp(@lEnd,wnRel,cString)})

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o	  ³ CTR670Imp ³ Autor ³ Marcos S. Lobo	     ³ Data ³ 12/02/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Relacao de Documentos nao Batidos						   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³ CTR670Imp(lEnd,wnRel,cString) 							   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		  ³ SIGACTB 												   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ lEnd - A‡Æo do Codeblock								   ³±±
±±³			  ³ wnRel	- T¡tulo do relat¢rio							   ³±±
±±³			  ³ cString - Mensagem										   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CTR670Imp(lEnd,WnRel,cString)

LOCAL limite 		:= 132
Local cSubLote		:= GetMv("MV_SUBLOTE")
Local nDeb 			:= 0
Local nCrd 			:= 0
Local nDif    		:= 0
Local nTotCrdG		:= 0
Local nTotDebG	:= 0
Local nDifTot   	:= 0
Local cAliasMain	:= "CT6"
Local cFilMain		:= xFilial("CT6")
Local nChr			:= IIF(aReturn[4]==1,15,18)
Local cKeyCT2  		:= "CT2->(CT2_FILIAL+DTOS(CT2_DATA)+CT2_LOTE+CT2_SBLOTE"
Local dDataAnt		:= CTOD("  /  /  ")
Local cLoteAnt		:= ""
Local l1stCT2 		:= .T.
Local l1StLote 		:= .T.
Local nInf			:= 0			/// VALOR INFORMADO NO LOTE/DOCUMENTO
Local nDIG			:= 0			/// VALOR (SOMA) DOS VALORES DO LANCAMENTO.
Local nQtdDif		:= 0
Local lAllSL		:= If(Empty(mv_par08) .or. mv_par08=="*",.T.,.F.)
Local lResumo		:= If(mv_par12==2,.T.,.F.)
Local lByDoc		:= mv_par09 == 2
Local lUseDocHis	:= X3USADO("CTC_DOCHIS")
Local nVarAux1		:= 0

If lByDoc .and. lResumo
	Cabec1 += " Doc"
EndIf
If cPaisLoc == "ARG" .And. lUseDocHis
	Cabec1 += Space(7) + STR0024
EndIf

                       
PRIVATE tamanho		:="M"
PRIVATE cArqInd
Private cMesAtu17

cbtxt  				:= SPACE(10)
cbcont	 			:= 0

If lByDoc				/// Diferença por Documento
	cAliasMain := "CTC"
	cFilMain   := xFilial("CTC")
	cKeyCT2  += "+CT2_DOC"
Endif
cKeyCT2 += ")"

dbSelectArea(cAliasMain)
dbSetOrder(1)
cFilter := cAliasMain+"->"+cAliasMain+"_FILIAL == '"+cFilMain+"' .and. "
cFilter += "DTOS("+cAliasMain+"->"+cAliasMain+"_DATA) >= '"+DTOS(mv_par01)+"' .and. "
cFilter += "DTOS("+cAliasMain+"->"+cAliasMain+"_DATA) <= '"+DTOS(mv_par02)+"' .and. "
cFilter += cAliasMain+"->"+cAliasMain+"_LOTE >= '"+mv_par03+"' .and. "
cFilter += cAliasMain+"->"+cAliasMain+"_LOTE <= '"+mv_par04+"' .and. "
If lByDoc				/// Difereça por documento
	cFilter += cAliasMain+"->"+cAliasMain+"_DOC >= '"+mv_par05+"' .and. "
	cFilter += cAliasMain+"->"+cAliasMain+"_DOC <= '"+mv_par06+"' .and. "
Endif
cFilter += cAliasMain+"->"+cAliasMain+"_MOEDA == '"+mv_par07+"' "
If !lAllSL
	cFilter += " .and. "+cAliasMain+"->"+cAliasMain+"_TPSALD == '"+mv_par08+"' "
EndIf

SetRegua(RecCount())
SET FILTER TO &(cFilter)
MsSeek(cFilMain,.T.)   //+DTOS(mv_par01)+mv_par03+cSubLote+mv_par05+mv_par07+mv_par 08


While (cAliasMain)->(!Eof())
    
	IncRegua()

	IF lEnd
		@Prow()+1,0 PSAY cCancel
		Exit
	EndIF   
	
	nInf 			:= 0
	nDig			:= 0
	nTotDeb			:= 0
	nTotCrd			:= 0
    
	dDataDif 		:= &(cAliasMain+"->"+cAliasMain+"_DATA")
	cLoteDif 		:= &(cAliasMain+"->"+cAliasMain+"_LOTE")
	cSubDif 		:= &(cAliasMain+"->"+cAliasMain+"_SBLOTE")

	cKeyAtu			:= xFilial("CT2")+DTOS(dDataDif)+cLoteDif+cSubDif
   	If lByDoc
		cKeyAtu	+= CTC->CTC_DOC
	Endif
    
	If l1StLote
		dDataAnt		:= &(cAliasMain+"->"+cAliasMain+"_DATA")
		cLoteAnt		:= &(cAliasMain+"->"+cAliasMain+"_LOTE")
		l1StLote := .F.
	Endif

	If !lAllSL
		If cAliasMain == "CT6"
			nTotDeb := CT6->CT6_DEBITO
			nTotCrd	:= CT6->CT6_CREDIT
			nInf	:= CT6->CT6_INF
			nDig	:= CT6->CT6_DIG
		ElseIf cAliasMain == "CTC"
			nTotDeb := CTC->CTC_DEBITO
			nTotCrd	:= CTC->CTC_CREDIT
			nInf 	:= CTC->CTC_INF	
			nDig	:= CTC->CTC_DIG	
		Else
			nTotDeb := &(cAliasMain+"->"+cAliasMain+"_DEBITO")
			nTotCrd	:= &(cAliasMain+"->"+cAliasMain+"_CREDIT")
			nInf	:= &(cAliasMain+"->"+cAliasMain+"_INF")
			nDig	:= &(cAliasMain+"->"+cAliasMain+"_DIG")
		EndIf
	Else		///Se considerar varios/todos os tipo de saldo

	    If cAliasMain == "CT6"

			nInf	:= CT6->CT6_INF	
			nDig	:= CT6->CT6_DIG	
	
			dDataAtu := CT6->CT6_DATA
			cLoteAtu := CT6->CT6_LOTE
			cSubAtu	 := CT6->CT6_SBLOTE
			
			While CT6->(!Eof()) .and. CT6->CT6_DATA == dDataAtu .and. CT6->CT6_LOTE == cLoteAtu .and.;
			CT6->CT6_SBLOTE == cSubAtu
				nTotDeb += CT6->CT6_DEBITO				
				nTotCrd	+= CT6->CT6_CREDIT				
				CT6->(dbSkip())
			EndDo	    
	    ElseIf cAliasMain == "CTC"

			dDataAtu := CTC->CTC_DATA
			cLoteAtu := CTC->CTC_LOTE
			cSubAtu	 := CTC->CTC_SBLOTE
			cDocAtu	 := CTC->CTC_DOC

			nInf 	:= CTC->CTC_INF
			nDig	:= CTC->CTC_DIG
			
			While CTC->(!Eof()) .and. CTC->CTC_DATA == dDataAtu .and. CTC->CTC_LOTE == cLoteAtu .and.;
			CTC->CTC_SBLOTE == cSubAtu .and. cDocAtu == CTC->CTC_DOC
				nTotDeb += CTC->CTC_DEBITO				
				nTotCrd	+= CTC->CTC_CREDIT				
				CTC->(dbSkip())
			EndDo	    	    

	    EndIf      
	EndIf

	nTotDeb	:= Round(nTotDeb,2)
	nTotCrd	:= Round(nTotCrd,2)
	nInf	:= Round(nInf,2)
	nDig	:= Round(nDig,2)
    
	If nTotDeb - nTotCrd == 0
		If !lAllSL
			If mv_par11 == 2					/// Se nao considera o valor informado
				(cAliasMain)->(dbSkip())		/// passa para o proximo.
				Loop
			Else								/// Se considera o valor informado 
				If nInf == 0 						/// Se não tem o valor informado.
					(cAliasMain)->(dbSkip())			/// passa para o proximo.
					Loop
				ElseIf nInf == nDig // Se tem valor informado mas não tem diferença.
					(cAliasMain)->(dbSkip())		/// passa para o proximo.
					Loop
				Endif
			Endif
		Else
			If mv_par11 == 2					/// Se nao considera o valor informado
				Loop
			Else								/// Se considera o valor informado 
				If nInf == 0 						/// Se não tem o valor informado.
					Loop
				ElseIf nInf == nDig // Se tem valor informado mas não tem diferença.
					Loop
				Endif
			Endif		
		EndIf
	Endif
	
	dbSelectArea("CT2")
	dbSetOrder(1)
	If !MsSeek(cKeyAtu,.F.)			//// SE NÃO ENCONTROU O LANCAMENTO NO CT2
		(cAliasMain)->(dbSkip())	//// PASSA PARA O PROXIMO
		Loop
	Endif	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime cabecalho e indicador de Lote + Data                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF li > 50
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nChr)
	ElseIf mv_par10 == 1 											// Quebra pagina por lote
		If !lByDoc													// Se Bate Lote
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nChr)		// Quebra direto
		Else														// Se Bate Documento
			If dDataAnt <> dDataDif .or. cLoteAnt <> cLoteDif		// Se o Lote ou Data atual forem diferentes do anterior			
				cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nChr)	// Quebra
				dDataAnt := dDataDif
				cLoteAnt := cLoteDif
			Endif
		Endif		
	EndIF

	nDeb		:= 0
	nCrd		:= 0
	nDif		:= 0
	nQtdDif++

	l1stCT2 := .T.
		
	While CT2->(!Eof()) .and. &(cKeyCT2) == cKeyAtu
        
		IF lEnd
			@Prow()+1,0 PSAY cCancel
			Exit
		EndIF

        If CT2->CT2_MOEDLC <> mv_par07
        	CT2->(dbSkip())
        	Loop
        Endif
        
        If !lAllSL
			If CT2->CT2_TPSALD <> mv_par08        
		       	CT2->(dbSkip())
    	    	Loop
	        Endif
        EndIf
        
        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Considera filtro do usuario                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(aReturn[7]).and.!&(aReturn[7])
			dbSkip()
			Loop
		Endif

		IF li > 50
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nChr)
			li+=2
		EndIF
		
		If l1stCT2
			///////////////////////////////////////////////////////////////////
			/// CABECALHO DO LOTE/DOCUMENTO
			///////////////////////////////////////////////////////////////////
			@ li,00 PSAY __PrtThinLine()	
			li++
			CTR670Impr(CT2->CT2_DATA	,li,00)
			CTR670Impr(CT2->CT2_LOTE	,li,11)
			CTR670Impr(CT2->CT2_SBLOTE	,li,18)	
			If lByDoc .and. lResumo
				CTR670Impr(CT2->CT2_DOC		,li,27)
				nVarAux2 := 4
			EndIf

			If cPaisLoc == "ARG" .And. lUseDocHis
				CTR670Impr(CTBR670HCL()	,li,nVarAux1 + 33)
			EndIf

			li++
			l1stCT2 := .F.
		Endif		

		IF li > 50
			cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nChr)
			li+=2
		EndIF
		// Doc    Linha Tp Ct Debito            Ct Credito           Valor             HP. Historico
		// 000000 xxx   1  11111111111111111111 11111111111111111111 11111111111111111 111 1111111111111111111111111111111111111111
		// 012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
		// 0        10        20        30        40        50        60        70        80        90        100       110       120       130
        
		If !lResumo
			CTR670Impr(CT2->CT2_DOC		,li,00)
			CTR670Impr(CT2->CT2_LINHA	,li,08)
			CTR670Impr(CT2->CT2_DC		,li,17)
			CTR670Impr(CT2->CT2_DEBITO	,li,20)
			CTR670Impr(CT2->CT2_CREDIT 	,li,42)
			CTR670Impr(CT2->CT2_VALOR	,li,64,TM(CT2->CT2_VALOR,17))
			CTR670Impr(CT2->CT2_HIST    ,li,82)
			li++
		EndIf

		If CT2->CT2_DC $ "23CX"
			nCrd += CT2->CT2_VALOR
		EndIf
		If CT2->CT2_DC $ "13DX"
			nDeb += CT2->CT2_VALOR
		EndIf
                                  
		CT2->(dbSkip())
	EndDo
    
	If !lResumo
		@ li,00 PSAY __PrtThinLine()
	EndIf
	nDif := Abs(nDeb - nCrd)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Totalizar				     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	li++
	@li,000 PSAY STR0011  //"Total Debito"
	@li,021 PSAY nDeb	Picture tm(nDeb,17)
	@li,040 PSAY STR0010  //Total Credito
	@li,054 PSAY nCrd	Picture tm(nCrd,17)
	@li,080 PSAY STR0012  //"Diferenca:"	
	@li,104 PSAY nDif	Picture tm(nDif,17)
	li++
    
	If mv_par11 == 1
		If nInf <> 0                                
			nDifInf := Abs(nDig-nInf)
			@li,000 PSAY STR0016  //"Total Informado"
			@li,021 PSAY nInf 		Picture tm(nInf,17)
			@li,040 PSAY STR0017  //"Total "
			@li,054 PSAY nDig	Picture tm(nDig,17)
			@li,080 PSAY STR0018  //"Dif.Informado"	
			@li,104 PSAY nDifInf	Picture tm(nDifInf,17)
			li++
		Endif
	Endif
	
	nTotCrdG += nCrd
	nTotDebG += nDeb
	(cAliasMain)->(dbSkip())
EndDo

nTotDebG := Round(nTotDebG,2)
nTotCrdG := Round(nTotCrdG,2)
nDifTot := Abs(nTotDebG-nTotCrdG)
nCrd := 0
nDeb := 0
nDif := 0

li+=2
If !lResumo
	@li,00 PSAY __PrtFatLine()
	li++
EndIf
@li,000 PSAY STR0014
li++
@li,000 PSAY OemtoAnsi(STR0011)  //"Total Debito"
@li,021 PSAY nTotDebG  	Picture tm(nTotDebG,17)
@li,040 PSAY OemToAnsi(STR0010)  //Total Credito
@li,054 PSAY nTotCrdG	Picture tm(nTotCrdG,17)
@li,080 PSAY OemToAnsi(STR0012)  //"Diferenca:"	
@li,104 PSAY nDifTot	Picture tm(nDifTot,17)
li++
@li,00 PSAY __PrtFatLine()
li++
@li,00 PSAY STR0015

if li != 80
	roda(cbcont,cbtxt,Tamanho)
endif	

dbSelectArea(cAliasMain)
Set Filter To
dbSetOrder(1)
If nQtdDif > 0
	If aReturn[5] = 1
		Set Printer To
		Commit
		ourspool(wnrel)
	Endif

	MS_FLUSH()
Else
	MsgInfo(STR0019)
Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ CTR670Impr	³ Autor ³ Marcos S. Lobo	³ Data ³ 05.04.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime linha do relatorio    							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ CTR670Imp(void)											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CTR670Impr(cTexto,nLin,nCol,cPicture)

IF !Empty(cPicture)
	@ nLin,nCol PSAY cTexto Picture cPicture
Else
	@ nLin,nCol PSAY cTexto Picture "@!"
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBR080HCLºAutor  ³Marcos R. Pires     º Data ³  26/08/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna o Historica da Capa de Lote                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGACTB                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CTBR670HCL(lLote)
Local aSaveArea := GetArea()
Local aSaveCTC	:= CTC->(GetArea())
Local cRet		:= CriaVar("CTC_DOCHIS")

DEFAULT lLote := .F.

If lLote
	cRet := Posicione("CTC",1,xFilial("CTC")+DTOS(CT6->CT6_DATA)+CT6->CT6_LOTE+CT6->CT6_SBLOTE,"CTC_DOCHIS")
Else
	cRet := Posicione("CTC",1,xFilial("CTC")+DTOS(CT2->CT2_DATA)+CT2->CT2_LOTE+CT2->CT2_SBLOTE+CT2->CT2_DOC,"CTC_DOCHIS")
EndIf

RestArea(aSaveCTC)
RestArea(aSaveArea)

Return(cRet)
