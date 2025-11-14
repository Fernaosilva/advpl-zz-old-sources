#INCLUDE "PROTHEUS.CH"
#INCLUDE "LOJA920.CH"

STATIC lFisLivro := (SuperGetMV("MV_LJLVFIS",,1) == 2)		// Utiliza novo conceito para geracao do SF3
STATIC lLegislacao := LjAnalisaLeg(43)[1] .AND. cPaisLoc == "BRA" .AND. AliasInDic("MDL")
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Loja920  ³ Autor ³ Vendas Clientes       ³ Data ³ 15/01/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ SAIDA de Notas Fiscais de Venda Manual                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 
                                    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Substituicao de variaveis³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³De:Variavel³Tipo    ³Programa    ³Para:Variavel³Tipo   ³Programa    ³Data      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ´±±
±±³           |        |            |             |       |            |          ³±± 
±±³aPosicoes  |Private |LOJA920.PRW |aPosicoes    |Deleted|Geronimo em |30/01/2007³±± 
±±³lLoja      |Private |LOJA920.PRW |lLoja        |Local  |LOJA920.PRW |04/07/2006³±± 
±±³aCampos    |Private |LOJA920.PRW |aCampos      |Local  |LOJA920.PRW |04/07/2006³±± 
±±³oGet       |Private |LOJA920.PRW |oGet         |Local  |LOJA920.PRW |04/07/2006³±± 
±±³cx3Valid   |Private |LOJA920.PRW |cx3Valid     |Local  |LOJA920.PRW |04/07/2006³±± 
±±³lGradProd  |Private |LOJA920.PRW |lGradProd    |Local  |LOJA920.PRW |04/07/2006³±± 
±±³nPosTes    |Private |LOJA920.PRW |nPosTes      |Local  |LOJA920.PRW |04/07/2006³±± 
±±³nPosLocal  |Private |LOJA920.PRW |nPosLocal    |Local  |LOJA920.PRW |04/07/2006³±± 
±±³nPosProd   |Private |LOJA920.PRW |nPosProd     |Local  |LOJA920.PRW |04/07/2006³±± 
±±³cCalcImpV  |Private |LOJA920.PRW |cCalcImpV    |Private|LOJA920.PRW |04/07/2006³±± 
±±³lIntegracao|Private |LOJA920.PRW |lIntegracao  |Private|LOJA920.PRW |04/07/2006³±± 
±±³nIcmImp    |Private |LOJA920.PRW |nIcmImp      |Private|LOJA920.PRW |04/07/2006³±± 
±±³cTipoNF    |Private |LOJA920.PRW |cTipoNF      |Private|LOJA920.PRW |04/07/2006³±± 
±±³lConfrete2 |Private |LOJA920.PRW |lConfrete2   |Private|LOJA920.PRW |04/07/2006³±± 
±±³lConImp2   |Private |LOJA920.PRW |lConImp2     |Private|LOJA920.PRW |04/07/2006³±± 
±±³lConImp    |Private |LOJA920.PRW |lConImp      |Private|LOJA920.PRW |04/07/2006³±± 
±±³lDescItem  |Private |LOJA920.PRW |lDescItem    |Private|LOJA920.PRW |04/07/2006³±± 
±±³lIcmsRet   |Private |LOJA920.PRW |lIcmsRet     |Private|LOJA920.PRW |04/07/2006³±± 
±±³nTotPeso   |Private |LOJA920.PRW |nTotPeso     |Private|LOJA920.PRW |04/07/2006³±± 
±±³lCalcFun   |Private |LOJA920.PRW |lCalcFun     |Private|LOJA920.PRW |04/07/2006³±± 
±±³nMoedaCor  |Private |LOJA920.PRW |nMoedaCor    |Deleted|LOJA920.PRW |04/07/2006³±± 
±±³lSD1100E   |Private |LOJA920.PRW |lSD1100E     |Deleted|LOJA920.PRW |04/07/2006³±± 
±±³lSF1100E   |Private |LOJA920.PRW |lSF1100E     |Deleted|LOJA920.PRW |04/07/2006³±± 
±±³cMarca     |Private |LOJA920.PRW |cMarca       |Deleted|LOJA920.PRW |04/07/2006³±± 
±±³aGetCpo    |Local   |LOJA920.PRW |aGetCpo      |Private|LOJA920.PRW |28/11/2007³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LOJA920

/******************************************************************************************
 STR0047 = Devido ao novo layout da NFE, que entrou em vigor em 01/04/2015, 
 alguns campos estão sendo obrigatórios na DANFE, por isso, é recomendável 
 a utilização da rotina de Saída de Materiais MATA920, 
 que possui todos os tratamentos necessários.
*******************************************************************************************/
MsgAlert(STR0047)

MsgStop("Esta rotina não pode ser utilizada." + CHR(13) +;
	"Deve ser utilizada a rotina de Saída de Materiais (MATA920) do módulo Livros Fiscais (SIGAFIS)")

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    |MenuDef	³ Autor ³ Vendas Clientes       ³ Data ³13/12/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao de definição do aRotina                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ aRotina   retorna a array com lista de aRotina             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGALOJA                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef() 

Local aRotina:= { 		{ STR0004 ,"AxPesqui"   , 0 , 1 , , .F.},; 	// Pesquisar   
						{ STR0005 ,"lj920Visual", 0 , 2 , , .T.},;    // Visualizar
						{ STR0006 ,"lj920Inclui", 0 , 3 , , .T.},;    // Incluir
						{ STR0007 ,"lj920Deleta", 0 , 5 , , .T.} }    // Excluir
							
							
Return(ARotina)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LJ920Visua³ Autor ³ Vendas Clientes       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de visualizacao das notas fiscais de SAIDA.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LJ920Visual(ExpC1,ExpN1,ExpN2)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Numero da opcao selecionada                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJ920Visual( cAlias, nReg, nOpcx )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define variaveis ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cSeek 								// Chave para pesquisa nos arquivos SD2 e SF2
Local nCnt									// Conta as ocorrencias 
Local nTamL1_DOC := TamSx3("L1_DOC") [1]	// Tamanho do Campo L1_DOC
Local cSeekKey		:= SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA		// Chave para posicionar no primerio registro que deve aparecer no aCols
Local bSeekWhile	:= {|| SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA }	// Chave para selecionar os registros que devem aparecer no aCols
Local bSeekFor		:= {|| .T. }			// Seleciona dentre os regs. que atendem o bSeekWhile os que podem estar no aCols
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abaixo esta documentado os campos do arquivo que deverao ser mostrados pela GetDados().                   ³
//* Não foi usada a o paramentro aYesFields para haver a possibilidade de mostrar tambem os campos do usuario ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
//	 "D2_COD", 		"D2_UM",   		"D2_QUANT",		"D2_PRCVEN", ;
//	 "D2_TOTAL",	"D2_VALIPI",	"D2_VALICM",	"D2_TES",    ;
//	 "D2_CF",   	"D2_PICM",		"D2_IPI",  		"D2_PESO",   ;
//	 "D2_CONTA",	"D2_DESC", 		"D2_NFORI",		"D2_ITEMORI",;
//	 "D2_SERIORI",	"D2_BASEICM",	"D2_LOCAL",		"D2_DESCON", ;
//	 "D2_ICMSRET",	"D2_BRICMS",	"D2_PRUNIT",	"D2_CLASFIS" 
Local aNoFields		:= {"D2_FILIAL",	"D2_ITEM",		"D2_SEGUM",		"D2_OP",;		// Campos que nao devem aparecer no aCols
						"D2_PEDIDO",	"D2_ITEMPV",	"D2_CLIENTE",	"D2_LOJA",;
						"D2_DOC",		"D2_SERIE",		"D2_GRUPO",		"D2_TP",;
						"D2_EMISSAO",	"D2_CUSTO1",	"D2_CUSTO2",	"D2_CUSTO3",;
						"D2_CUSTO4",	"D2_CUSTO5",	"D2_QTSEGUM",	"D2_NUMSEQ",;
						"D2_EST",		"D2_TIPO",		"D2_QTDEDEV",	"D2_VALDEV",;
						"D2_ORIGLAN",	"D2_BASEORI",	"D2_VALACRS",	"D2_IDENTB6",;
						"D2_CODISS",	"D2_GRADE",		"D2_SEQCALC",	"D2_COMIS1",;
						"D2_COMIS2",	"D2_COMIS3",	"D2_COMIS4",	"D2_COMIS5",;
						"D2_LOTECTL",	"D2_NUMLOTE",	"D2_DTVALID",	"D2_DESCZFR",;
						"D2_PDV",		"D2_NUMSERI",	"D2_DTLCTCT",	"D2_CUSFF1",;
						"D2_CUSFF2",	"D2_CUSFF3",	"D2_CUSFF4",	"D2_CUSFF5",;
						"D2_BASIMP1",	"D2_REMITO",	"D2_SERIREM",	"D2_BASIMP2",;
						"D2_BASIMP3",	"D2_ITEMREM",	"D2_BASIMP4",	"D2_BASIMP5",;
						"D2_BASIMP6",	"D2_VALIMP1",	"D2_VALIMP2",	"D2_VALIMP3",;
						"D2_VALIMP4",	"D2_VALIMP5",	"D2_VALIMP6",	"D2_CODFAB",;
						"D2_LOJAFA",	"D2_ALQIMP1",	"D2_ALQIMP2",	"D2_ALQIMP3",;
						"D2_ALQIMP4",	"D2_ALQIMP5",	"D2_ALQIMP6",	"D2_CCUSTO",;
						"D2_ITEMCC",	"D2_LOCALIZ",	"D2_ENVCNAB",	"D2_ALIQINS",;
						"D2_PREEMB",	"D2_ALIQISS",	"D2_BASEIPI",	"D2_BASEISS",;
						"D2_VALISS",	"D2_SEGURO",	"D2_VALFRE",	"D2_TPDCENV",;
						"D2_DESPESA",	"D2_OK",		"D2_CLVL",		"D2_CODGRP",;
						"D2_CODITE",	"D2_BASEINS",	"D2_ICMFRET",	"D2_SERVIC",;
						"D2_STSERV",	"D2_VALINS",	"D2_PROJPMS",	"D2_EDTPMS",;
						"D2_TASKPMS",	"D2_LICITA",	"D2_VARPRUN",	"D2_FORMUL",;
						"D2_TIPODOC",	"D2_VAC",		"D2_TIPOREM",	"D2_QTDEFAT",;
						"D2_QTDAFAT",	"D2_SEQUEN ",	"D2_POTENCI",	"D2_TPESTR",;
						"D2_VALBRUT",	"D2_REGWMS",	"D2_DTDIGIT",	"D2_NUMCP",;
						"D2_ALIQPS3",	"D2_BASEPS3",	"D2_VALPS3",	"D2_BASECF3",;
						"D2_ALIQCF3",	"D2_CFPS",		"D2_DESCICM",	"D2_VALCF3"  }						
Local cQuery		:= ""									// Query a ser usada na aFillGetdados para selecionar os registros (quando Top)
Local bAfterHeader 	:= {|aHeader| AjustHeade( aHeader )}	// Bloco que chama a função que modifica a validação do elemento do aHeader (quando necessario)
Local cQryDoc		:= SD2->D2_DOC							// Armazena o conteudo do campo D2_DOC (para uso na query quando for TOP)
Local cQrySerie		:= SD2->D2_SERIE						// Armazena o conteudo do campo D2_SERIE. (para uso na query quando for TOP)
Local cQryCliente	:= SD2->D2_CLIENTE						// Armazena o conteudo do campo D2_CLIENTE (para uso na query quando for TOP)
Local cQryLoja		:= SD2->D2_LOJA							// Armazena o conteudo do campo D2_LOJA (para uso na query quando for TOP)
Local cAliasAtu		:= ""									// Armazena o Alias aberto para execucao da xFilial()

#IFDEF TOP   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Query para selecionar registros que devem aparecer no browse            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery		:= "SELECT * FROM " + RetSqlName('SD2') + " SD2 "
	cQuery		+= "WHERE "
	cQuery		+= "SD2.D2_FILIAL 	= '" + xFilial("SD2")	+ "' AND " 
	cQuery		+= "SD2.D2_DOC		= '" + cQryDoc			+ "' AND "
	cQuery		+= "SD2.D2_SERIE	= '" + cQrySerie		+ "' AND "
	cQuery		+= "SD2.D2_CLIENTE	= '" + cQryCliente		+ "' AND "
	cQuery		+= "SD2.D2_LOJA		= '" + cQryLoja			+ "' AND "
	cQuery		+= "SD2.D_E_L_E_T_ <> '*' " 
	cQuery		:= ChangeQuery( cQuery )
#Endif

If SD2->D2_FILIAL <> xFilial("SD2")
	HELP(" ",1,"A000FI")
	Return (.T.)
Endif

Private dDatCont    := dDataBase 
Private nUsado      := 0 
Private nOpcA
Private nValTotItem := 0
Private nBaseIcmRet := 0
Private nVlrIcmRet  := 0
Private aIcmsSolid  := {}
Private nBTotIcmRet := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a existencia do parametro dos impostos variaveis.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cCalcImpV == "S"
	Private aImpVarSF1     := {}
	Private aImpVarSD1     := {0,0,0,0,0,{}}
	Private aImpVarDup     := {}
	Private aDescontos     := {}
	Private cNFOri         := Space(nTamL1_DOC)
	Private cSerieOri      := Space(3)
	Private cItemOri       := Space(2)
	Private cCF            := Space(3) 
	Private nAliqImp       := 0
	Private nValNeg        := 0.00 
	Private nSeguro        := 0.00
	Private aFieldTotais   := {}
	Private aHeadTotais    := {}
	Private aColsTotais    := {}
	Private aColsLbx1      := {}
	Private aFieldImpostos := {}
	Private aHeadImpostos  := {}
	Private aColsImpostos  := {}
	Private aColsLbx2      := {}
	Private aFieldLivros   := {} 
	Private aHeadLivros    := {}
	Private aColsLivros    := {}
	Private aColsLbx3      := {}
	Private oLbx1 
	Private oLbx2 
	Private oLbx3
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona ponteiro do arquivo cabeca e inicializa variaveis  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea("SD2")
DbSetOrder(3)
cSeek := xFilial("SD2")+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA
DbSelectArea("SF2")
DbSetOrder(1)
DbSeek(cSeek)

Private cTipo	  := SF2->F2_TIPO
Private cNFiscal  := SF2->F2_DOC		
Private cSerie    := SF2->F2_SERIE
Private dDEmissao := SF2->F2_EMISSAO 
Private nTotNot	  := SF2->F2_VALBRUT 
Private ca920cli  := SF2->F2_CLIENTE
Private cLoja     := SF2->F2_LOJA		
Private nTotMerc  := SF2->F2_VALMERC 
Private nValFrete := SF2->F2_FRETE
Private nValDesp  := SF2->F2_DESPESA 
Private nTotIcm   := SF2->F2_VALICM 
Private nTotIpi   := SF2->F2_VALIPI
Private nValDesc  := SF2->F2_DESCONT 
Private nBaseIPI  := 0 			
Private nBaseICM  := 0
Private nTotBase2 := SF2->F2_BASEICM 
Private nBaseFrete:= SF2->F2_FRETE+F2_SEGURO
Private nValFun   := SF2->F2_CONTSOC
Private nIcmsRet  := SF2->F2_ICMSRET 
Private cEspecie  := SF2->F2_ESPECIE
Private nBRetIcms := SF2->F2_BRICMS
Private cTransp   := SF2->F2_TRANSP
Private cObsNota	 := IIF(SF2->(FieldPos("F2_MENNOTA")) > 0, SF2->F2_MENNOTA, "") 
Private nVolume1	 := SF2->F2_VOLUME1
Private cEspeci1	 := SF2->F2_ESPECI1
Private cTpFrete 	 := SF2->F2_TPFRETE

DbSelectArea(cAlias)
DbSetOrder(3)
DbSeek(cSeek)

nCnt := 0
While !EOF() .AND. D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA == cSeek
	nCnt++
	dbSkip()
End

If nCnt == 0
	Return .T.
EndIf


DbSeek(cSeek)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta tela de visualizacao da nota fiscal de saida.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJ920Monta (nOpcx,		cSeekKey,	bSeekWhile,		bSeekFor,;
			aNoFields,	cQuery,		bAfterHeader)
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a integridade da janela							³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea(cAlias)
DbSeek(cSeek)
DbSetOrder(1)

Return( Nil )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³a920Inclui³ Autor ³ Vendas Clientes       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de inclusao de notas fiscai de SAIDA.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LJ920Inclui(ExpC1,ExpN1,ExpN2)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Numero da opcao selecionada                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJ920Inclui( cAlias, nReg, nOpcx )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define variaveis													  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// Confirma / Redigita / Abandona
Local aCusto[0]
Local cCfo          := ""
Local cPosFis       := ""
Local cUM           := ""
Local aCpos[0]     
Local aLivro        := {}
Local lDesc         := .F.

Local oCliFor
Local oCliente
Local oLoja
Local oDlg 
Local oTipo
Local cTipAnt
Local lRet
Local nNumItem      := IF (SuperGetMV("MV_NUMITEN")>0, SuperGetMV("MV_NUMITEN"),99)
Local nTamL1_DOC    := TamSx3("L1_DOC")[1] 		// Tamanho do Campo L1_DOC.
Local nTamA4_COD    := TamSX3("A4_COD")[1] 		// Tamanho do Campo A4_COD
Local nTamA1_COD    := TamSX3("A1_COD")[1]		// Tamanho do Campo A1_COD 
Local nTamF2_DOC	:= TamSX3("F2_DOC")[1]		// Tamanho do Campo F2_DOC 
Local nTamF2_SERIE	:= TamSX3("F2_SERIE")[1]	// Tamanho do Campo F2_SERIE 
Local nTamF2_TIPO	:= TamSX3("F2_TIPO")[1]		// Tamanho do Campo F2_TIPO
Local nTamF2_ESP1		:= TamSX3("F2_ESPECI1")[1]		// Tamanho do Campo F2_ESPECI1
Local nTamF2_MENNF	:= If(SF2->(FieldPos("F2_MENNOTA")) > 0, TamSx3("F2_MENNOTA")[1], 1) // 

Local cSeekKey		:= SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA
Local bSeekWhile	:= { || SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA  } 
Local bSeekFor		:= { || .T. }
Local aNoFields		:= {}

// aNoFie_Aux contem campos que inicialmente nao devem ser mostrados no Browse. 
// Apos o P.E. LJ920CND o aNoFields serah alimentado com o conteudo deste array 
// EXCETO com os campos que existem tambem na array aGetCpo.
Local aNoFie_Aux		:= {"D2_FILIAL",	"D2_ITEM",		"D2_SEGUM",		"D2_OP",;
						"D2_PEDIDO",	"D2_ITEMPV",	"D2_CLIENTE",	"D2_LOJA",;
						"D2_DOC",		"D2_SERIE",		"D2_GRUPO",		"D2_TP",;
						"D2_EMISSAO",	"D2_CUSTO1",	"D2_CUSTO2",	"D2_CUSTO3",;
						"D2_CUSTO4",	"D2_CUSTO5",	"D2_QTSEGUM",	"D2_NUMSEQ",;
						"D2_EST",		"D2_TIPO",		"D2_QTDEDEV",	"D2_VALDEV",;
						"D2_ORIGLAN",	"D2_BASEORI",	"D2_VALACRS",	"D2_IDENTB6",;
						"D2_CODISS",	"D2_GRADE",		"D2_SEQCALC",	"D2_COMIS1",;
						"D2_COMIS2",	"D2_COMIS3",	"D2_COMIS4",	"D2_COMIS5",;
						"D2_LOTECTL",	"D2_NUMLOTE",	"D2_DTVALID",	"D2_DESCZFR",;
						"D2_PDV",		"D2_NUMSERI",	"D2_DTLCTCT",	"D2_CUSFF1",;
						"D2_CUSFF2",	"D2_CUSFF3",	"D2_CUSFF4",	"D2_CUSFF5",;
						"D2_BASIMP1",	"D2_REMITO",	"D2_SERIREM",	"D2_BASIMP2",;
						"D2_BASIMP3",	"D2_ITEMREM",	"D2_BASIMP4",	"D2_BASIMP5",;
						"D2_BASIMP6",	"D2_VALIMP1",	"D2_VALIMP2",	"D2_VALIMP3",;
						"D2_VALIMP4",	"D2_VALIMP5",	"D2_VALIMP6",	"D2_CODFAB",;
						"D2_LOJAFA",	"D2_ALQIMP1",	"D2_ALQIMP2",	"D2_ALQIMP3",;
						"D2_ALQIMP4",	"D2_ALQIMP5",	"D2_ALQIMP6",	"D2_CCUSTO",;
						"D2_ITEMCC",	"D2_LOCALIZ",	"D2_ENVCNAB",	"D2_ALIQINS",;
						"D2_PREEMB",	"D2_ALIQISS",	"D2_BASEIPI",	"D2_BASEISS",;
						"D2_VALISS",	"D2_SEGURO",	"D2_VALFRE",	"D2_TPDCENV",;
						"D2_DESPESA",	"D2_OK",		"D2_CLVL",		"D2_CODGRP",;
						"D2_CODITE",	"D2_BASEINS",	"D2_ICMFRET",	"D2_SERVIC",;
						"D2_STSERV",	"D2_VALINS",	"D2_PROJPMS",	"D2_EDTPMS",;
						"D2_TASKPMS",	"D2_LICITA",	"D2_VARPRUN",	"D2_FORMUL",;
						"D2_TIPODOC",	"D2_VAC",		"D2_TIPOREM",	"D2_QTDEFAT",;
						"D2_QTDAFAT",	"D2_SEQUEN ",	"D2_POTENCI",	"D2_TPESTR",;
						"D2_VALBRUT",	"D2_REGWMS",	"D2_DTDIGIT",	"D2_NUMCP",;
						"D2_ALIQPS3",	"D2_BASEPS3",	"D2_VALPS3",	"D2_BASECF3",;
						"D2_ALIQCF3",	"D2_CFPS",		"D2_DESCICM",	"D2_VALCF3"  }						

Local cQuery		:= ""
Local bAfterHeader 	:= {|aHeader| AjustHeade( aHeader )}
Local cQryDoc		:= SD2->D2_DOC
Local cQrySerie		:= SD2->D2_SERIE
Local cQryCliente	:= SD2->D2_CLIENTE
Local cQryLoja		:= SD2->D2_LOJA
Local lEmpty		:= .T.
Local nPosaNoFie	:= 1				// Contador para o laço que le o array aNoFie_Aux
Local nPosaGetCpo	:= 1				// Contador para o laço que le o array aGetCpo

Local oPanelCab											// Objeto do tipo tPanel posicionado no cabecalho da tela         
Local oPanelCen                                         // Objeto do tipo tPanel posicionado no centro da tela   
Local lR5:= GetRpoRelease("R5")    						// Indica se o release e 11.5
Local aSizeAut 	:= MsAdvSize()							// Tamanho da tela. 
Local aObjects 	:={}									// Posicao da Tela
Local aInfo  	:={}									// Posicao da Tela
Local aPosObj 	:={}									// Posicao da Tela



Private lInclui := .T.

Private nValFun     := 0.00
Private nPerFun     := SuperGetMV("MV_CONTSOC") // L=2,2 F= 2,3 J=2,7

Private CA100FOR    := ""
Private cNumNota    := Space(nTamL1_DOC)
Private cTipo       := Space(nTamF2_TIPO)
Private cNFiscal    := Space(nTamF2_DOC)
Private cSerie      := space(nTamF2_SERIE)
Private dDEmissao   := dDataBase
Private nUsado      := 0 
Private nOpcA       := 0
Private nTotNot     := 0
Private dDatCont    := dDataBase
Private nFatConv    := 0
Private cDipi       := ""
Private lDupl       := .F.
Private nTotPeso    := 0
Private lRatValor   := .F.
Private aFixos      := MatxAfixos()
Private nTotBaseISS := 0 
Private nTotValISS  := 0 
Private nBaseItem   := 0.00	
Private nBaseAnt    := 0	 
Private nBaseFrete  := 0.00
Private nBsFrete1   := 0.00
Private nValTotItem := 0
Private nBaseIcmRet := 0
Private nVlrIcmRet  := 0
Private nBIcmsRet   := 0
Private aIcmsSolid  := {}
Private nBTotIcmRet := 0
Private nIcmsRet    := 0
Private nValIcmAnt  := 0	
Private nTotBase    := 0.00 
Private nBaseISS    := 0.00
Private nValISS     := 0
Private lBaseISS    := .T.
Private nBRetIcms   := 0
Private bCHAVE      := {||x:=xFILIAL()+dtos(dDataBase)+cDipi+cCFO+cPOSFIS+cUM}
Private aSalvaBase[nNumItem] 	
Private nTotbase1   := 0 	 
Private nTotBase2   := 0
Private aSalvaIpi[nNumItem]
Private cEspecie    := CriaVar("F2_ESPECIE")
Private cFormul     := Space(1)
Private cCondicao   := Space(3)

Private nRatIpiCon  := 0
Private nRatIpiDes  := 0
Private nRatIpiFre  := 0
Private nPorBase    := 1
Private lComImp     := .F.
Private lConFrete   := .F.

Private cTransp     := Space(nTamA4_COD)
Private cObsNota	  := Space(nTamF2_MENNF)
Private nVolume1	  := 0
Private cEspeci1 	  := Space(nTamF2_ESP1)
Private cTpFrete 	  := "S"

Afill(aSalvaBase,0)
Afill(aSalvaIpi,0)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do arquivo								³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Private Continua
Private nOpc        := 3
Private aDUPL[0]

Private ca920cli    := Space(nTamA1_COD)
Private nTotMerc    := 0
Private nValFrete   := 0
Private nValDesp    := 0
Private nValDesc    := 0
Private cLoja       := Space(02)
Private nBaseDup    := 0
Private nBaseIpi    := 0
Private nBaseIcm    := 0
Private nTotIcm     := 0
Private nTotIpi     := 0
Private cIdentB6    := ""
Private nTotServ    := 0
Private aSavaCols

#IFDEF TOP   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Query para selecionar registros que devem aparecer no browse            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery		:= "SELECT * FROM " + RetSqlName('SD2') + " SD2 "
	cQuery		+= "WHERE "
	cQuery		+= "SD2.D2_FILIAL 	= '" + xFilial("SD2")	+ "' AND " 
	cQuery		+= "SD2.D2_DOC		= '" + cQryDoc			+ "' AND "
	cQuery		+= "SD2.D2_SERIE	= '" + cQrySerie		+ "' AND "
	cQuery		+= "SD2.D2_CLIENTE	= '" + cQryCliente		+ "' AND "
	cQuery		+= "SD2.D2_LOJA		= '" + cQryLoja			+ "' AND "
	cQuery		+= "SD2.D_E_L_E_T_ <> '*' " 
	cQuery		:= ChangeQuery( cQuery )
#Endif

If FindFunction("U_LJ920F11")
	SetKey(122,{ |x| U_LJ920F11( @oGet ) } )// F11
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a existencia do parametro dos impostos variaveis.   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cCalcImpV == "S"
	Private aImpVarSF1    := {}
	Private aImpVarSD1    := {0,0,0,0,0,{}}
	Private aImpVarDup    := {}
	Private aDescontos    := {}
	Private cNFOri        := Space(nTamL1_DOC)
	Private cSerieOri     := Space(3)
	Private cItemOri      := Space(2)
	Private cCF           := Space(3)
	Private nAliqImp      := 0
	Private nValNeg       := 0.00
	Private nSeguro       := 0.00
	Private aFieldTotais  := {}
	Private aHeadTotais   := {}
	Private aColsTotais   := {}
	Private aColsLbx1     := {}
	Private aFieldImpostos:= {}
	Private aHeadImpostos := {}
	Private aColsImpostos := {}
	Private aColsLbx2     := {}
	Private aFieldLivros  := {}
	Private aHeadLivros   := {}
	Private aColsLivros   := {}
	Private aColsLbx3     := {}
	Private oLbx1
	Private oLbx2
	Private oLbx3
EndIf
// Agregar novos campos ao array de colunas da getdados.
If ExistBlock('LJ920CND')
   ExecBlock('LJ920CND', .F., .F.)
EndIf

For nPosaNoFie := 1 to len(aNoFie_Aux)							// Leio aNoFie_Aux, que contem campos que inicialmente nao devem ser mostrado no Browse
	lNaoMostra := .T.                                         
	For nPosaGetCpo := 1 to len(aGetCpo)						// Procuro este campo na AgetCpo que contem os campos que devem ser mostrado no Browse
		If AllTrim(aGetCpo[nPosaGetCpo]) == AllTrim(aNoFie_Aux[nPosaNoFie])
			lNaoMostra := .F.
			Exit
		Endif
	Next
	If lNaoMostra												// Adiciono-o na aNoFields.
		Aadd(aNoFields, aNoFie_Aux[nPosaNoFie] )				// Com isto mostro os campos de usuario e da aGetCpo 
	Endif														// (que pode ter sido alterada pelo P.E. LJ920CND)
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe nota Fiscal                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aICM	:={}
aLivro:={}
nValFun:=0
nValTotItem:=0

cNFiscal    := Space(nTamF2_DOC)
cSerie      := Space(nTamF2_SERIE)
cF3:='SA1'
cCliente:=STR0015 //"Cliente
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada para definicao das variveis do cabecalho  ³
//³ da NF, por exemplo as variaveis :                          ³
//³ Especie, Tipo, Fornecedor, numero da Nf e especie          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nModulo == 72
   If !KEXF450()
      DbSelectArea(cAlias)
      DbSetOrder(1)
      Return
   Endif   
EndIf

If ExistBlock("LJ920PN")
   If !EXECBLOCK("LJ920PN",.F.,.F.,)
      DbSelectArea(cAlias)
      DbSetOrder(1)
      Return
   Endif   
EndIf

cTipAnt:=cTipo

Set Key VK_F4 To LJ920NFOri()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ	
If lR5	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calcula as posicoes da tela		  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                 	 
	aObjects := {}
	AADD(aObjects,{100,100,.T.,.T.})
	AADD(aObjects,{315,300,.T.,.T.})

	aInfo 	:= {aSizeAut[1],aSizeAut[2],aSizeAut[3],aSizeAut[4],3,3}
	aPosObj := MsObjSize(aInfo,aObjects,.T.)        
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Nota de Saida de Mercadorias   				  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                 
	DEFINE MSDIALOG oDlg TITLE STR0023 From aSizeAut[1],aSizeAut[1] To aSizeAut[6],aSizeAut[5] of oMainWnd PIXEL 
	
	@ aPosObj[1,1],aPosObj[1,2] TO aPosObj[1,3],aPosObj[1,4] LABEL "" OF oDlg  PIXEL
	
	// Tipo
	@ 6, 010 SAY STR0024 SIZE 15,08 OF oDlg PIXEL
	@ 6, 040 MSGET oTipo VAR cTipo PICTURE '!' ;
	VALID (lRet:=LJ920cTipo(cTipo,oCliFor,oCliente,cTipAnt),cTipAnt:= IF(lRet,cTipo,cTipAnt),lRet);
	SIZE 9, 10 OF oDlg PIXEL
	
	//Formul rio Pr¢prio
	@ 6, 058 SAY STR0037 SIZE 58,07 OF oDlg PIXEL
	
	If cFormul $ "S" .AND. lConFrete
		@ 6, 118 MSGET cFormul PICTURE "@!" WHEN .F. VALID Lj920VlForm(cFormul) SIZE 9, 10 OF oDlg PIXEL
	Else
		@ 6, 118 MSGET cFormul PICTURE "@!"	WHEN !lConFrete .AND.;
		!(cFormul=='S') VALID A100VerForm(cFormul, oNFiscal, oSerie) .AND. Lj920VlForm(cFormul) SIZE 9, 10 OF oDlg PIXEL
	EndIf
	
	If cFormul == "S"
		cNFiscal    := Space(nTamF2_DOC)
		cSerie      := Space(nTamF2_SERIE)
	EndIf
	
	// Nota Fiscal
	@ 6, 136 SAY STR0025 SIZE 40,07 OF oDlg PIXEL
	@ 6, 171 MSGET oNFiscal VAR cNFiscal PICTURE PesqPict("SF2","F2_DOC") VALID a100cNFIS(cNFISCAL);
	WHEN !lConFrete .AND. !lConImp .AND. !(cFormul=='S');
	SIZE 22, 10 OF oDlg PIXEL
	
	// S‚rie
	@ 6, 212 SAY STR0026 SIZE 15,07 OF oDlg PIXEL
	@ 6, 228 MSGET oSerie VAR cSerie PICTURE PesqPict("SF2","F2_SERIE") VALID(A920cNFis(cNFiscal,cSerie,@oTipo));
	WHEN (!lConFrete .AND. !lConImp) .AND.;
	cFormul $ " N" .AND. cTipo $ "NCPIDB";
	SIZE 16, 10 OF oDlg PIXEL
	
	// Emiss„o
	@ 6, 254 SAY   STR0027      SIZE 25,12 OF oDlg PIXEL
	@ 6, 282 MSGET odEmissao VAR dDEmissao SIZE 48,10 OF oDlg PIXEL VALID L920ULMES( dDEmissao )
	
	// Cliente
	@ 21, 010 SAY   oCliente VAR cCliente SIZE 30,07 OF oDlg PIXEL
	@ 21, 040 MSGET oCliFor VAR ca920CLI 	PICTURE "@K!";
										 	VALID ((cA100For := cA920CLi)=cA920CLi .AND. A100fornec(oLoja,@cLoja) .AND. Lj920valSAx(cTipo,cA920CLi,cA100For));
									     	WHEN (!lConFrete .AND. !lConImp);
										 	F3 cF3 SIZE 92, 10 OF oDlg PIXEL
	            
	// Loja
	@ 21, 135 MSGET oLoja VAR cLoja PICTURE "@!";
		VALID Lj920valSAx(cTipo,cA920CLi,cA100For) .AND. a920Loja("I",@oTipo) .AND. A920cNFis(cNFiscal,cSerie,@oTipo);	
		WHEN (!lConFrete .AND. !lConImp);
		SIZE 14, 10 OF oDlg PIXEL
	                            
	// Tipo de Documento
	@ 21, 222 SAY STR0028 SIZE 60,07 OF oDlg PIXEL
	@ 21, 282 MSGET cEspecie PICTURE "@!" VALID CheckSx3("F2_ESPECIE");
		F3 "42" SIZE 40,10 OF oDlg PIXEL	
	
	FillGetDados	( nOpcx, "SD2"  , 3    , /*cSeekKey*/  , ;
					/*bSeekWhile*/, /*bSeekFor*/ , aNoFields , /*aYesFields*/ ,; 
					/*lOnlyYes*/, /*cQuery*/ ,/*bMontCols*/, lEmpty ,;
					/*aHeaderAux*/, /*aColsAux*/, /*bAfterCols*/, /*bBeforeCols*/ ,;
					 bAfterHeader )
					
	oGet := MSGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpcx,"LJ920LinOk","A100TudOk" ,"+D2_ITEM",.T.,,,,If (SuperGetMV("MV_NUMITEN")>0, SuperGetMV("MV_NUMITEN"),99))
	        
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Criado ponto de entrada que poderá ser executado quando a GetDados receber o foco ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oGet:oBrowse:bGotFocus	:= { || If(FindFunction("U_LJ920ACOLS") , U_LJ920ACOLS( @oGet ), )}
	
	bVoltaIcm := {|| nOpca:=0, If(Len(aSavaCols)>0,aCols:=aClone(aSavaCols),) }
	bOK       := { || a920BOK(	@nOpca, @oGet		, lConFrete	, lConImp		, ;
								@lDesc, @aLivro		, @aCusto	, @cCondicao	, ;
								@lDupl, @bVoltaIcm	, @oDlg		, '2'			, ;
								cAlias ) }
	
Else
      
	// Posicionamento Automatico
	aObjects := {}
	AADD(aObjects,{100,100,.T.,.T.})
	AADD(aObjects,{315,300,.T.,.T.})

	aInfo 	:= {aSizeAut[1],aSizeAut[2],aSizeAut[3],aSizeAut[4],3,3}	
	aPosObj := MsObjSize(aInfo,aObjects,.T.)                                                                     	
	
	// Nota de Sa¡da Mercadorias
	DEFINE MSDIALOG oDlg TITLE STR0023 From aSizeAut[1],aSizeAut[1] To aSizeAut[6],aSizeAut[5] of oMainWnd PIXEL 	
	@ aPosObj[1,1],aPosObj[1,2] TO aPosObj[1,3],aPosObj[1,4] LABEL "" OF oDlg  PIXEL	
	
	// Tipo
	@ 18, 010 SAY STR0024 SIZE 15,08 OF oDlg PIXEL
	@ 18, 040 MSGET oTipo VAR cTipo PICTURE '!' ;
	VALID (lRet:=LJ920cTipo(cTipo,oCliFor,oCliente,cTipAnt),cTipAnt:= IF(lRet,cTipo,cTipAnt),lRet);
	SIZE 9, 10 OF oDlg PIXEL
	
	//Formul rio Pr¢prio
	@ 18, 055 SAY STR0037 SIZE 50,07 OF oDlg PIXEL
	
	If cFormul $ "S" .AND. lConFrete
		@ 18, 105 MSGET cFormul PICTURE "@!" WHEN .F. VALID Lj920VlForm(cFormul) SIZE 9, 10 OF oDlg PIXEL
	Else
		@ 18, 105 MSGET cFormul PICTURE "@!"	WHEN !lConFrete .AND.;
		!(cFormul=='S') VALID A100VerForm(cFormul, oNFiscal, oSerie) .AND. Lj920VlForm(cFormul) SIZE 9, 10 OF oDlg PIXEL
	EndIf
	
	If cFormul == "S"
		cNFiscal    := Space(nTamF2_DOC)
		cSerie      := Space(nTamF2_SERIE)
	EndIf
	
	// Nota Fiscal
	@ 18, 125 SAY STR0025 SIZE 40,07 OF oDlg PIXEL
	@ 18, 160 MSGET oNFiscal VAR cNFiscal PICTURE PesqPict("SF2","F2_DOC") VALID a100cNFIS(cNFISCAL);
	WHEN !lConFrete .AND. !lConImp .AND. !(cFormul=='S');
	SIZE 25, 10 OF oDlg PIXEL
	
	// S‚rie
	@ 18, 205 SAY STR0026 SIZE 15,07 OF oDlg PIXEL
	@ 18, 225 MSGET oSerie VAR cSerie PICTURE PesqPict("SF2","F2_SERIE") VALID(A920cNFis(cNFiscal,cSerie,@oTipo));
	WHEN (!lConFrete .AND. !lConImp) .AND.;
	cFormul $ " N" .AND. cTipo $ "NCPIDB";
	SIZE 16, 10 OF oDlg PIXEL
	
	// Emiss„o
	@ 18, 250 SAY   STR0027      SIZE 20,07 OF oDlg PIXEL
	@ 18, 277 MSGET odEmissao VAR dDEmissao SIZE 35,10 OF oDlg PIXEL VALID L920ULMES( dDEmissao )
	
	// Cliente
	@ 33, 010 SAY   oCliente VAR cCliente SIZE 30,07 OF oDlg PIXEL
	@ 33, 040 MSGET oCliFor VAR ca920CLI 	PICTURE "@K!";
										 	VALID ((cA100For := cA920CLi)=cA920CLi .AND. A100fornec(oLoja,@cLoja) .AND. Lj920valSAx(cTipo,cA920CLi,cA100For));
									     	WHEN (!lConFrete .AND. !lConImp);
										 	F3 cF3 SIZE 92, 10 OF oDlg PIXEL
	            
	// Loja
	@ 33, 135 MSGET oLoja VAR cLoja PICTURE "@!";
		VALID Lj920valSAx(cTipo,cA920CLi,cA100For) .AND. a920Loja("I",@oTipo) .AND. A920cNFis(cNFiscal,cSerie,@oTipo);
		WHEN (!lConFrete .AND. !lConImp);
		SIZE 14, 10 OF oDlg PIXEL
	                            
	// Tipo de Documento
	@ 33, 190 SAY STR0028 SIZE 50,07 OF oDlg PIXEL
	@ 33, 240 MSGET cEspecie PICTURE "@!" VALID CheckSx3("F2_ESPECIE");
		F3 "42" SIZE 40,10 OF oDlg PIXEL
	
	FillGetDados	( nOpcx, "SD2"  , 3    , /*cSeekKey*/  , ;
					/*bSeekWhile*/, /*bSeekFor*/ , aNoFields , /*aYesFields*/ ,; 
					/*lOnlyYes*/, /*cQuery*/ ,/*bMontCols*/, lEmpty ,;
					/*aHeaderAux*/, /*aColsAux*/, /*bAfterCols*/, /*bBeforeCols*/ ,;
					 bAfterHeader )
					
	oGet := MSGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpcx,"LJ920LinOk","A100TudOk" ,"+D2_ITEM",.T.,,,,If (SuperGetMV("MV_NUMITEN")>0, SuperGetMV("MV_NUMITEN"),99))	        
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Criado ponto de entrada que poderá ser executado quando a GetDados receber o foco ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oGet:oBrowse:bGotFocus	:= { || If(FindFunction("U_LJ920ACOLS") , U_LJ920ACOLS( @oGet ), )}
	
	bVoltaIcm := {|| nOpca:=0, If(Len(aSavaCols)>0,aCols:=aClone(aSavaCols),) }
	bOK       := { || a920BOK(	@nOpca, @oGet		, lConFrete	, lConImp		, ;
								@lDesc, @aLivro		, @aCusto	, @cCondicao	, ;
								@lDupl, @bVoltaIcm	, @oDlg		, '2'			, ;
								cAlias ) }  
Endif
	
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,bOK,{||oDlg:End()})

Set Key VK_F4 To
SetKey(122,)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a integridade da janela						     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea(cAlias)
DbSetOrder(1)

Return( Nil )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³a920Deleta³ Autor ³ Vendas Clientes       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de exclusao de notas fiscai de SAIDA.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LJ920Deleta(ExpC1,ExpN1,ExpN2)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Numero da opcao selecionada                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOJA920                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJ920Deleta( cAlias, nReg, nOpcx )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define variaveis                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cSeek										// Variavel utilizada para busca				
Local nCnt										// Controle de For
Local nI		   := 0						  // Controle de loop
Local aCMSaida     := {}						// Quantidade de saida
Local lLj920Exc	   := ExistBlock("LJ920EXC")	// Ponto de Entrada
Local lRet         := .T.						// Retorno da funcao
Local cNFCupom     := ""						// Nota fiscal do Cupom
Local nTamL1_DOC   := TamSx3("L1_DOC")[1]    	// Tamanho do campo L1_DOC
Local nTamF2_SERIE := TamSX3("F2_SERIE")[1]  	// Tamanho do campo F2_SERIE
Local nTamF2_DOC   := TamSX3("F2_DOC")[1]    	// Tamanho do campo F2_DOC     

Local oGet
Local cSeekFT		:= ""													// Variavel de busca no SFT
Local cSeekF3		:= ""													// Variavel de busca no SF3
Local cSeekKey		:= SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA
Local bSeekWhile	:= { || SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA  } 
Local bSeekFor		:= { || .T. }
Local aCopyHeadr	:= {}	//recebe a copia do array Private aHeader, gerado na funcao LJ920Monta
Local aCopyCols		:= {}	//recebe a copia do array Private aCols, gerado na funcao LJ920Monta

// aNoFie_Aux contem campos que inicialmente nao devem ser mostrados no Browse. 
// Apos o P.E. LJ920CND o aNoFields serah alimentado com o conteudo deste array 
// EXCETO com os campos que existem tambem na array aGetCpo.
//Local aNoFie_Aux		:= {"D2_FILIAL",	"D2_ITEM",		"D2_SEGUM",		"D2_OP",;
Local aNoFields		:= {"D2_FILIAL",	"D2_ITEM",		"D2_SEGUM",		"D2_OP",;
						"D2_PEDIDO",	"D2_ITEMPV",	"D2_CLIENTE",	"D2_LOJA",;
						"D2_DOC",		"D2_SERIE",		"D2_GRUPO",		"D2_TP",;
						"D2_EMISSAO",	"D2_CUSTO1",	"D2_CUSTO2",	"D2_CUSTO3",;
						"D2_CUSTO4",	"D2_CUSTO5",	"D2_QTSEGUM",	"D2_NUMSEQ",;
						"D2_EST",		"D2_TIPO",		"D2_QTDEDEV",	"D2_VALDEV",;
						"D2_ORIGLAN",	"D2_BASEORI",	"D2_VALACRS",	"D2_IDENTB6",;
						"D2_CODISS",	"D2_GRADE",		"D2_SEQCALC",	"D2_COMIS1",;
						"D2_COMIS2",	"D2_COMIS3",	"D2_COMIS4",	"D2_COMIS5",;
						"D2_LOTECTL",	"D2_NUMLOTE",	"D2_DTVALID",	"D2_DESCZFR",;
						"D2_PDV",		"D2_NUMSERI",	"D2_DTLCTCT",	"D2_CUSFF1",;
						"D2_CUSFF2",	"D2_CUSFF3",	"D2_CUSFF4",	"D2_CUSFF5",;
						"D2_BASIMP1",	"D2_REMITO",	"D2_SERIREM",	"D2_BASIMP2",;
						"D2_BASIMP3",	"D2_ITEMREM",	"D2_BASIMP4",	"D2_BASIMP5",;
						"D2_BASIMP6",	"D2_VALIMP1",	"D2_VALIMP2",	"D2_VALIMP3",;
						"D2_VALIMP4",	"D2_VALIMP5",	"D2_VALIMP6",	"D2_CODFAB",;
						"D2_LOJAFA",	"D2_ALQIMP1",	"D2_ALQIMP2",	"D2_ALQIMP3",;
						"D2_ALQIMP4",	"D2_ALQIMP5",	"D2_ALQIMP6",	"D2_CCUSTO",;
						"D2_ITEMCC",	"D2_LOCALIZ",	"D2_ENVCNAB",	"D2_ALIQINS",;
						"D2_PREEMB",	"D2_ALIQISS",	"D2_BASEIPI",	"D2_BASEISS",;
						"D2_VALISS",	"D2_SEGURO",	"D2_VALFRE",	"D2_TPDCENV",;
						"D2_DESPESA",	"D2_OK",		"D2_CLVL",		"D2_CODGRP",;
						"D2_CODITE",	"D2_BASEINS",	"D2_ICMFRET",	"D2_SERVIC",;
						"D2_STSERV",	"D2_VALINS",	"D2_PROJPMS",	"D2_EDTPMS",;
						"D2_TASKPMS",	"D2_LICITA",	"D2_VARPRUN",	"D2_FORMUL",;
						"D2_TIPODOC",	"D2_VAC",		"D2_TIPOREM",	"D2_QTDEFAT",;
						"D2_QTDAFAT",	"D2_SEQUEN ",	"D2_POTENCI",	"D2_TPESTR",;
						"D2_VALBRUT",	"D2_REGWMS",	"D2_DTDIGIT",	"D2_NUMCP",;
						"D2_ALIQPS3",	"D2_BASEPS3",	"D2_VALPS3",	"D2_BASECF3",;
						"D2_ALIQCF3",	"D2_CFPS",		"D2_DESCICM",	"D2_VALCF3"  }						

Local cQuery		:= ""
Local bAfterHeader 	:= {|aHeader| AjustHeade( aHeader )}
Local cQryDoc		:= SD2->D2_DOC
Local cQrySerie		:= SD2->D2_SERIE
Local cQryCliente	:= SD2->D2_CLIENTE
Local cQryLoja		:= SD2->D2_LOJA
Local lEmpty		:= .T.
Local nPosaNoFie	:= 1				// Contador para o laço que le o array aNoFie_Aux
Local nPosaGetCpo	:= 1				// Contador para o laço que le o array aGetCpo
Local cAliasAtu		:= ""				// Armazena o Alias aberto para a execucao do xFilial()
Local cNotaEmit		:= ""				// Nota emitida
Local cSerieEmit	:= ""				// Serie emitida
Local nHoras 		:= 0                            // Quantidade de horas da hora atual
Local dDtDigit 		:= dDataBase					// Data da emissao da nota
Local nSpedExc 		:= SuperGetMV("MV_SPEDEXC",,72)	// Indica a quantidade de horas q a NFe pode ser cancelada

Private lDeleta := .T.

#IFDEF TOP   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Query para selecionar registros que devem aparecer no browse            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery		:= "SELECT * FROM " + RetSqlName('SD2') + " SD2 "
	cQuery		+= "WHERE "
	cQuery		+= "SD2.D2_FILIAL 	= '" + xFilial("SD2")	+ "' AND " 
	cQuery		+= "SD2.D2_DOC		= '" + cQryDoc			+ "' AND "
	cQuery		+= "SD2.D2_SERIE	= '" + cQrySerie		+ "' AND "
	cQuery		+= "SD2.D2_CLIENTE	= '" + cQryCliente		+ "' AND "
	cQuery		+= "SD2.D2_LOJA		= '" + cQryLoja			+ "' AND "
	cQuery		+= "SD2.D_E_L_E_T_ <> '*' " 
	cQuery		:= ChangeQuery( cQuery )
#Endif

DbSelectArea(cAlias)

If D2_FILIAL <> xFilial(cAlias)
   HELP(" ",1,"A000FI")
   Return (.T.)
Endif

If !L920UlMes( SD2->D2_EMISSAO )
	Return .T.
EndIf

Private dDatCont    := dDataBase
Private nUsado      := 0 
Private nOpcA       := 0 
Private nValTotItem := 0
Private nBaseIcmRet := 0
Private nVlrIcmRet  := 0
Private nBIcmsRet   := 0
Private nBTotIcmRet := 0
Private nBRetIcms   := 0
Private aIcmsSolid  := {}

If ExistBlock("LJ920VLD")
   lRet := ExecBlock("LJ920VLD",.F.,.F.,{lRet})
EndIf

If lRet
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta a Entrada de dados do arquivo								³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Private Continua := .F. 
	Private nOpc     := 3
	Private aDUPL[0]
	Private cIdentB6 := ""
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica a existencia do parametro dos impostos variaveis.   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cCalcImpV == "S"
		Private aImpVarSF1     := {}
		Private aImpVarSD1     := {0,0,0,0,0,{}}
		Private aImpVarDup     := {}
		Private aDescontos     := {}
		Private cNFOri         := Space(nTamL1_DOC)
		Private cSerieOri      := Space(3)
		Private cItemOri       := Space(2)
		Private cCF            := Space(3)
		Private nAliqImp       := 0
		Private nValNeg        := 0.00
		Private nSeguro        := 0.00
		Private aFieldTotais   := {}
		Private aHeadTotais    := {}
		Private aColsTotais    := {}
		Private aColsLbx1      := {}
		Private aFieldImpostos := {}
		Private aHeadImpostos  := {}
		Private aColsImpostos  := {}
		Private aColsLbx2      := {}
		Private aFieldLivros   := {}
		Private aHeadLivros    := {}
		Private aColsLivros    := {}
		Private aColsLbx3      := {}
		Private oLbx1
		Private oLbx2
		Private oLbx3
	EndIf
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona ponteiro do arquivo cabeca e inicializa variaveis  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	DbSelectArea("SD2")
	DbSetOrder(3)
	cSeek := xFilial("SD2")+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA
		
	DbSelectArea("SF2")
	DbSetOrder(1)
	DbSeek(cSeek)
	
	SoftLock("SF2")
	nSavLock:=Recno()
	
	Private cTipo	   := SF2->F2_TIPO
	Private cNFiscal   := SF2->F2_DOC
	Private cSerie     := SF2->F2_SERIE
	Private dDEmissao  := SF2->F2_EMISSAO
	Private nTotNot	   := SF2->F2_VALBRUT
	Private ca920cli   := SF2->F2_CLIENTE
	Private cLoja      := SF2->F2_LOJA
	Private nTotMerc   := SF2->F2_VALMERC
	Private nValFrete  := SF2->F2_FRETE
	Private nValDesp   := SF2->F2_DESPESA
	Private nTotIcm    := SF2->F2_VALICM
	Private nTotIpi    := SF2->F2_VALIPI
	Private nValDesc   := SF2->F2_DESCONT
	Private nBaseIPI   := 0
	Private nBaseICM   := 0
	Private nTotBase2  := SF2->F2_BASEICM
	Private nBaseFrete := SF2->F2_FRETE+SF2->F2_SEGURO
	Private nValFun    := SF2->F2_CONTSOC
	Private nIcmsRet   := SF2->F2_ICMSRET 
	Private cEspecie   := SF2->F2_ESPECIE 
	Private cTransp    := SF2->F2_TRANSP
	Private cObsNota	 := IIF(SF2->(FieldPos("F2_MENNOTA")) > 0, SF2->F2_MENNOTA, "")
	Private nVolume1	 := SF2->F2_VOLUME1
	Private cEspeci1 	 := SF2->F2_ESPECI1
	Private cTpFrete 	 := SF2->F2_TPFRETE
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a nota foi gerada por alguma rotina de venda (Venda Balcao,  ³
	//³ Venda Rápida ou Venda Assistida). Se afirmativo não permite a exclusão   ³
	//³ por esta rotina, apenas via LOJA440.                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SL1->(DbSetOrder(2))	// L1_FILIAL+L1_SERIE+L1_DOC+L1_PDV
	If SL1->(DbSeek( xFilial("SL1")+SF2->F2_SERIE+SF2->F2_DOC+SF2->F2_PDV ))
		MsgStop(STR0041)	//"Operação inválida. Esta nota foi gerada através de uma venda e a exclusão deverá ser efetuada pela rotina 'Excluir Nf/Orc/Ped'"
		SL1->(DbSetOrder(1))
		Return Nil
	Endif
	
	
	dDtdigit := IIf(SF2->(FieldPos('F2_DTDIGIT'))>0 .And. !Empty(SF2->F2_DTDIGIT),SF2->F2_DTDIGIT,SF2->F2_EMISSAO)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se eh uma notafiscal eletronica , pois neste caso deve respeitar o 	³
	//³ parametro MV_SPEDEXC que indica o numero de horas que a Nfe pode ser excluidas 	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If "SPED"$cEspecie .And. (SF2->F2_FIMP$"TS") //verificacao apenas da especie como SPED e notas que foram transmitidas ou impressoo DANFE
		nHoras := SubtHoras( dDtdigit, SF2->F2_HORA, dDataBase, SubStr(Time(),1,2)+":"+SubStr(Time(),4,2) )
		If nHoras > nSpedExc
			MsgAlert(STR0045+Alltrim(STR(nSpedExc))+STR0046)//"Não foi possivel excluir a nota, pois o prazo para o cancelamento da NF-e é de "#" horas."
			Return Nil
    	EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o tamanho do aCols                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea(cAlias)
	DbSetOrder(3)
	DbSeek(cSeek)
	
	nCnt := 0
	
	While !EOF() .AND. D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA == cSeek
		nCnt++
		dbSkip()
	End
	
	If nCnt == 0
		Return .T.
	EndIf
		
	DbSelectArea(cAlias)
	DbSeek(cSeek)
	
	nCnt := 0
	aSavLock:={}
		

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta tela de visualizacao da nota fiscal de saida.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LJ920Monta (nOpcx		, cSeekKey	, bSeekWhile	, bSeekFor		,;
			aNoFields	, cQuery	, bAfterHeader 	, @aCopyHeadr	,;
			@aCopyCols	)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Efetua exclusao									³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	lNaoLivro := .F.
	
	If nOpcA == 1
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Registro de cancelamento no Livro Fiscal				 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		DbSelectArea(cAlias) // itens das notas de entrada
		DbSeek(cSeek)
		
		If Found() .AND. D2_ORIGLAN <> "LO"
			HELP(" ",1,"NAOLOJA")
			lNaoLivro := .T.
		Endif
		
	Endif
	
	If nOpcA == 1 .AND. !lNaoLivro
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Registro de cancelamento no Livro Fiscal				 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    If ExistBlock("LJ920DLT")
	       ExecBlock("LJ920DLT",.F.,.F.)
		EndIf
		
		DbSelectArea("SF3")
		DbSetOrder(4)
		cSeekF3:=(xFilial("SF3")+SF2->F2_CLIENTE+SF2->F2_LOJA+SF2->F2_DOC+SF2->F2_SERIE)
		DbSeek(cSeekF3)
		
		Begin Transaction
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gera SF3 pelo modo antigo: MV_LJLVFIS = 1³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lFisLivro
		
			While !Eof() .AND. cSeekF3 == (xFilial("SF3") + SF3->F3_CLIEFOR + SF3->F3_LOJA + SF3->F3_NFISCAL + ;
											SF3->F3_SERIE)
				RecLock("SF3",.F.,.T.)
				REPLACE SF3->F3_DTCANC WITH dDataBase
				REPLACE SF3->F3_OBSERV WITH "NF CANCELADA"  
				MsUnlock()
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Apos realizar o cancelamento no SF3,        ³
				//³realiza a busca no SFT para realizar o mesmo³
				//³cancelamento.                               ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If (cPaisLoc == "BRA" .AND. AliasInDic("SFT"))
	
					DbSelectArea("SFT")
					DbSetOrder(3)
					cSeekFT := 	xFilial("SF3") + "S" + SF3->F3_CLIEFOR + SF3->F3_LOJA + SF3->F3_SERIE + ;
								SF3->F3_NFISCAL + SF3->F3_IDENTFT
					
					If DbSeek(cSeekFT) 
						While !Eof() .AND. (cSeekFT	==	SFT->FT_FILIAL 	+ SFT->FT_TIPOMOV + SFT->FT_CLIEFOR + SFT->FT_LOJA + ;
														SFT->FT_SERIE 	+ SFT->FT_NFISCAL + SFT->FT_IDENTF3 )
							RecLock("SFT",.F.)
							SFT->FT_DTCANC := dDataBase
							SFT->FT_OBSERV := "NF CANCELADA"  
							SFT->(MsUnlock())
							SFT->(DbSkip())				
							Loop
						End
					EndIf			
				EndIf
				SF3->(DbSkip())
			End
		Else

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a delecao do SF3 quando houver cancelamento³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MaFisAtuSF3(2,"S",SF2->(Recno()),"SF2")				

		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Registro de Cabecalho da Nota Fiscal 						 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		DbSelectArea("SF2")
		DbSetOrder(1)
		DbSeek(cSeek)
		RecLock("SF2",.F.,.T.)
		cNFCupom 	:= SF2->F2_NFCUPOM
		cNotaEmit	:= SF2->F2_DOC
		cSerieEmit	:= SF2->F2_SERIE
		nTotMerc 	:= F2_VALMERC
		nTotDesp 	:= F2_FRETE + F2_SEGURO
		dbDelete()

		If lLegislacao
		
			DbSelectArea("MDL")
			DbSetOrder(1)
			If DbSeek(xFilial("MDL") + cNotaEmit + cSerieEmit)
				While !EOF() .AND. (MDL->MDL_FILIAL + MDL->MDL_NFCUP + MDL->MDL_SERIE) == (xFilial("MDL") + cNotaEmit + cSerieEmit)
					
					DbSelectArea("SF2")
					DbSetOrder(1)
					If DbSeek(xFilial("SF2") + MDL->MDL_CUPOM + MDL->MDL_SERCUP)
		
						Reclock("SF2",.F.)
						Replace SF2->F2_NFCUPOM With ""
						MsUnLock()
		
					EndIf
					
					DbSelectArea("MDL")
					
					Reclock("MDL",.F.)
					dbDelete()
					MsUnLock()
		
					DbSkip()
					Loop
				End
            EndIf
		Else
			//-- Verifica se o F2_NFCUPOM esta preenchido, se estiver foi uma nota fiscal a partir do cupom fiscal,
			//-- o sistema deve voltar para o F2 original e limpar o campo F2_NFCUPOM para que o cupom fiscal seja
			//-- impresso novamente.
			If DbSeek(xFilial("SF2") + SubStr(cNFCupom, ( nTamF2_SERIE + 1 ), nTamF2_DOC) + SubStr(cNFCupom, 1, nTamF2_SERIE))
				If ! Eof() .AND. ! Empty(F2_NFCUPOM)
					RecLock("SF2")
					REPLACE F2_NFCUPOM WITH ""
					MSUnLock()
				EndIf
			EndIf
		EndIf
		
		DbSelectArea(cAlias) // itens das notas de SAIDA
		DbSeek(cSeek)
		nCnt := 0
		While !EOF() .AND. D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA == cSeek
			nCnt++
			
			DbSelectArea("SF4")
			DbSetOrder(1)
			DbSeek(xFilial("SF4")+SD2->D2_TES)
			If SF4->F4_ESTOQUE == "S"
			
				aCMSaida := PegaCusD2()
				B2AtuComD2(aCMSaida,1,,.F.)
				
			EndIf
			
		  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		  //³Se for devolucao, acerta o campo D1_QTDEDEV            ³
		  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	      If SD2->D2_TIPO == "D"
		      SD1->(DbSetOrder(1))	// FILIAL + DOC + SERIE + FORNECE + LOJA + COD + ITEM
		      If SD1->(DbSeek(	xFilial("SD1") 	+ SD2->D2_NFORI	+ SD2->D2_SERIORI + SA2->A2_COD + ;
		      					SA2->A2_LOJA	+ SD2->D2_COD	+ SD2->D2_ITEMORI ))
		  			RecLock("SD1")
		  			REPLACE SD1->D1_QTDEDEV	WITH SD1->D1_QTDEDEV - SD2->D2_QUANT

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Na exclusao da NF ele deduz o valor da devolucao tambem³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		  			REPLACE SD1->D1_VALDEV	WITH SD1->D1_VALDEV - SD2->D2_TOTAL
		  			MsUnlock()
		      Endif
		  Endif	      
	      
			DbSelectArea(cAlias)
			//  Estornar este lancamento no Resumo da DIPI //
			RecLock(cAlias,.F.,.T.)
			dbDelete()
			dbSkip()
		End
		
		End Transaction
		
	Else
		DbSelectArea("SF2")
		dbGoto(nSavLock)
		MsUnlock()
		
		DbSelectArea(cAlias)
		For nI := 1 to Len(aSavLock)
			dbGoto(aSavLock[nI])
			MSUNLOCK()
		Next nI
		DbSeek(cSeek)
	EndIf
	
	
	//Ponto de Entrada solicitado por Roberto Ayusso - Bops: 18730B
	If lLj920Exc
		ExecBlock( "LJ920EXC", .F., .F., {aCopyHeadr, aCopyCols} )
	EndIf
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Restaura ambiente                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	DbSelectArea(cAlias)
	DbSetOrder(1)
EndIf

Return( Nil )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A920Loja ³ Autor ³ Vendas Clientes       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Critica da Loja do Cliente                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ a920Loja(ExpC1,ExpO1)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = "I" Inclusao / "N" Nota Fiscal em Lote             ³±±
±±³          ³ ExpO1 = Objeto do MsGet Tipo                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MatA920                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß


*/
Static Function A920Loja( cVarTipo, oTipo )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis 													³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local lRet       := .F.						//Retorno da funcao
Local nTamA1_COD := TamSX3("A1_COD")[1]		//Tamanho do campo A1_COD
Local cAliasAtu	 := ""						//Armazena o alias atual para o xFilial

cNFiscal := PadR(cNFiscal,TamSX3("F2_DOC")[1])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a existencia do registro									 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If Empty(cLoja)
	Return .F.
EndIf

If cTipo$"DB"
	DbSelectArea("SA2")
	cAliasAtu	:= "SA2"
Else
	DbSelectArea("SA1")
	cAliasAtu	:= "SA1"
Endif

DbSetOrder(1)
DbSeek(xFilial(cAliasAtu)+Subs(ca920cli,1, nTamA1_COD)+cLoja)

If Found()
	lRet := .T.
Endif

If lRet .AND. !Empty(cNFiscal)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Consiste duplicidade de digitacao de Nota Fiscal                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	DbSelectArea("SF2")
	DbSeek(xFilial("SF2")+cNFiscal+cSerie) 
	
	If Found() .AND. inclui 
		HELP(" ",1,"A100EXIST")
		If cVartipo == "I"
			oTipo :SetFocus()
		Endif
		Return .F.
	Endif
	
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se nao for encontrado em nenhuma circunstancia, edita a Consulta     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If !lRet
	HELP(" ",1,"A100LOJA")
EndIf

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A920cNFis ³ Autor ³ Vendas Clientes       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Critica o numero da nota fiscal                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A920cNFis(ExpC1,ExpC1,ExpO2)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Numero da NF                                       ³±±
±±³          ³ ExpC1 = Serie da NF                                        ³±±
±±³          ³ ExpO2 = Objeto Tipo                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOJA920                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A920cNFis( cNFiscal, cSerie, oTipo )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lRetorna := .T.           // Retorno da funcao, valida se numero de NF valido

cNFiscal := PadR(cNFiscal,TamSX3("F2_DOC")[1])

If !Empty(cNFiscal)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Consiste duplicidade de digitacao de Nota Fiscal		     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("SF2")
	DbSetOrder(1)
	DbSeek(xFilial("SF2")+cNFiscal+cSerie)
	If Found() .AND. INCLUI
		lRetorna := .F.
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Consiste duplicidade do numero com NF de formulario proprio  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If lRetorna .AND. INCLUI
		DbSelectArea("SF1")
		DbSetOrder(1)
		DbSeek(xFilial("SF1")+cNFiscal+cSerie)
		While !EOF() .AND. xFilial("SF1") + cNFiscal+cSerie == SF1->F1_FILIAL + SF1->F1_DOC + SF1->F1_SERIE
			If SF1->F1_FORMUL == "S"
				lRetorna  := .F.
				Exit
			Endif
			dbSkip()
		End
	Endif
	
	If !lRetorna
		HELP(" ",1,"A920EXIST")
		oTipo:SetFocus()
	Endif
Endif

Return (lRetorna)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³A920Imp   ³ Autor ³ Vendas Clientes       ³ Data ³11.09.98  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de impressÆo das notas fiscais de SAIDA.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A920Imp(ExpO1,ExpC1,ExpA1,ExpA2,ExpC2)                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto da tela de Notas Fiscais                    ³±±
±±³          ³ ExpC1 = Nome do Alias utilizado                            ³±±
±±³          ³ ExpA1 = Array com informacoes do Livro Fiscal              ³±±
±±³          ³ ExpA2 = Array de notas                                     ³±±
±±³          ³ ExpC2 = Serie da NF                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Loja920                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJ920Imp(	oDlg,	cAlias,		aLivro,		aNotas,;
					cLojaNF )

Local lGravou   := .F.
Local lLJ920GRV := ExistBlock("LJ920GRV") // Controla se o ponto de entrada "LJ920GRV" existe.
Local nPosLocal

DEFAULT aNotas  := {}
DEFAULT cLojaNF := ""

BEGIN Transaction
	If LJ920Grava( cAlias, aLivro, aNotas, cLojaNF, nPosLocal)
		lGravou:= .T.
		If ( SF2->F2_TIPO == "D" )
			If SF4->F4_DUPLIC == "S"
				ADupCred(SF2->F2_VALFAT,SF4->F4_CODIGO,/*nMoeda*/,/*cNatureza*/,/*nTaxa*/,/*dVencNCC*/,"LOJA920")
			EndIf
		EndIf	
	EndIf
	EvalTrigger()
END Transaction


If lGravou 

	// Ponto de entrada na gravacao da Nota Fical
	If lLJ920GRV
	   ExecBlock("LJ920GRV", .F., .F.)
	EndIf	


	If ! SuperGetMV("MV_PERGNOT") .OR. LojaOK(STR0030)  // "Imprime a N.F. ?"
		While .T.
			If LojaOK(STR0031)  // "Formul rio Inserido ?"
				Exit
			EndIf
		End
	

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Chama o programa para impressão ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        Lojr110()

	EndIf
EndIf

oDlg:End()  // Fecha a tela de notas fiscais
Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³ VALIDCOD ³ Autor ³ Vendas Clientes       ³ Data ³ 18/12/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³ Gatilhos do Codigo do Produto (UB_PRODUTO)                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ValidCod(ExpO1)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parƒmetro ³ ExpO1 - Objeto janela de dialogo						      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ValidCod()
Local nRegis
Local cTpSai
Local nPProd     := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_COD" })
Local nPQtd      := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_QUANT" })
Local nPVrUnit   := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_PRCVEN" })
Local nPVlrItem  := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_TOTAL" })
Local nPLocal    := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_LOCAL" })
Local nPTes      := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_TES" })
Local nPValIpi   := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_VALIPI" })
Local nPUM       := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_UM" })
Local nPCf       := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_CF" })
Local nPNfOri    := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_NFORI" })
Local nPSerieOri := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_SERIORI" })
Local nPItemOri  := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_ITEMORI" })
Local lGradProd

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao utilizada para verificar a ultima versao dos fontes      ³
//³ SIGACUS.PRW, SIGACUSA.PRX e SIGACUSB.PRX, aplicados no rpo do   |
//| cliente, assim verificando a necessidade de uma atualizacao     |
//| nestes fontes. NAO REMOVER !!!							        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !(FindFunction("SIGACUS_V") .AND. SIGACUS_V() >= 20050512)
    Final("Atualizar SIGACUS.PRW !!!")
Endif
If !(FindFunction("SIGACUSA_V") .AND. SIGACUSA_V() >= 20050512)
    Final("Atualizar SIGACUSA.PRX !!!")
Endif
If !(FindFunction("SIGACUSB_V") .AND. SIGACUSB_V() >= 20050512)
    Final("Atualizar SIGACUSB.PRX !!!")
Endif

DbSelectArea("SB1")
DbSetOrder(1)
If !(DbSeek( xFilial("SB1")+M->D2_COD ))
	Help(" ",1,"B1PROD" )
	Return(.F.)
Endif

nRegis:=Recno()

If SuperGetMV("MV_ESTNEG") == "S"
	DbSelectArea("SB2")
	DbSetOrder(1)
	If !(DbSeek( xFilial("SB2")+M->D2_COD ))
		Help(" ",1,"B2PROD" )
		DbSelectArea("SB1")
		Return(.F.)
	Endif
Endif

cTpSai := RetFldProd(SB1->B1_COD,"B1_TS")
If Empty(RetFldProd(SB1->B1_COD,"B1_TS"))
	cTpSai := SuperGetMV("MV_TESSAI")
Endif

DbSelectArea("SF4")
DbSetOrder(1)
If DbSeek(xFilial("SF4")+cTpSai)
	aCols[n][nPCf]:=SF4->F4_CF
Endif

aCols[n][nPTes] := cTpSai

//Para o tipo de Complemento de I-ICMS/P-IPI/C-Transporte, nao se faz atualizacao de Preco. O Valor total deve ser igual
//o valor do ICMS.
If cTipo $ "CPI"
	Return .T.
EndIf

// Na devolução, se a qtde vier informada com um valor maior que
// zero a tecla F4 perde a funcionalidade e não traz a qtde da entrada do produto.
If aCols[n][nPQtd] == 0 .AND. cTipo <> "D"
	aCols[n][nPQtd]:=1
Endif

aCols[n][nPVrUnit]:= Lj920Preco(NIL,lGradProd)

DbSelectArea("SB1")
DbGoto(nRegis)
aCols[n][nPProd]  :=SB1->B1_COD
aCols[n][nPUm]    :=SB1->B1_UM

aCols[n][nPVlrItem] :=(aCols[n][nPQtd]*aCols[n][nPVrUnit])+aCols[n][nPValIpi]
aCols[n][nPLocal]   :=RetFldProd(SB1->B1_COD,"B1_LOCPAD")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chama a funcao para posicionar na NF de Origem se os³
//³campos D2_NFORI, D2_SERIORI, D2_ITEMORI e D2_COD    ³
//³estão como "usados".                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nPNfOri > 0 .AND. nPSerieOri > 0 .AND. nPItemOri > 0 .AND. nPProd > 0
	If !Empty( aCols[n][nPNfOri] )
		nRecOri := Lj920RecOri( aCols[n][nPNfOri],aCols[n][nPSerieOri],aCols[n][nPItemOri], aCols[n][nPProd] )
	Else
		nRecOri := 0	
	Endif	
Endif

DbSelectArea("SB1")
A100_IniCF(SF4->F4_CODIGO)
lj920IPI(,,,,,n)
Lj920Iss(	n, NIL, NIL, NIL, NIL )
Lj920Icms(	n, NIL, NIL, NIL, NIL )

DbSelectArea("SB1")
DbGoto(nRegis)

lInclui := .T.

oGet:Refresh()
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³ValidQuant³ Autor ³ Vendas Clientes       ³ Data ³ 18/12/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³ Gatilhos do Campo Quantidade (D2_QUANT)                    ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ValidQuant(ExpN1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Quantidade                                         ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ValidQuant( nQuant )
Local nValor	:= 0
Local nPTes		:= aScan(aHeader, { |x| AllTrim(x[02]) == "D2_TES" })
Local nPQtd		:= aScan(aHeader, { |x| AllTrim(x[02]) == "D2_QUANT" })
Local nPVrUnit	:= aScan(aHeader, { |x| AllTrim(x[02]) == "D2_PRCVEN" })
Local nPVlrItem	:= aScan(aHeader, { |x| AllTrim(x[02]) == "D2_TOTAL" })
Local nPDesc	:= aScan(aHeader, { |x| AllTrim(x[02]) == "D2_DESC" }) 
Local nPValDesc	:= aScan(aHeader, { |x| AllTrim(x[02]) == "D2_DESCON" })
Local nPNfOri	:= aScan(aHeader, { |x| AllTrim(x[02]) == "D2_NFORI" })			//Posicao do numero da NF de Origem
Local nPSerieOri:= aScan(aHeader, { |x| AllTrim(x[02]) == "D2_SERIORI" })		//Posicao da serie da NF de Origem
Local nPItemOri	:= aScan(aHeader, { |x| AllTrim(x[02]) == "D2_ITEMORI" })		//Posicao do item da NF de Origem
Local nPCodPrd	:= aScan(aHeader, { |x| AllTrim(x[02]) == "D2_COD" })			//Posicao do produto da NF de Origem
Local nDecimais   := MsDecimais(1)              //Quantidade de casas decimais da moeda principal
Local cMV_ARREFAT := SuperGetMV( "MV_ARREFAT" ) //Define se arredonda os valores

DEFAULT nQuant   := 0
//Para complemento de ICMS, nao permitir a alteração do campo
If !ValidBICM()
	Return .F.
EndIf

If nQuant == 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄD¿
	//³Caso a quantidade seja 0, o valor será que esta no aCols³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄDÙ
	nValor := aCols[n][nPQtd]
Else
	nValor := nQuant
EndIf

aCols[n][nPQtd]     := nValor
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Na funcao F4NFORI() atualiza o valor total se a diferenca for ate R$ 0.49³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Abs(aCols[n][nPVlrItem]-nValor*aCols[n][nPVrUnit]) > 0.49
	If cMV_ARREFAT == "S"	
	   aCols[n][nPVlrItem] := Round(nValor*aCols[n][nPVrUnit],nDecimais)
    Else
	   aCols[n][nPVlrItem] := (nValor*aCols[n][nPVrUnit]) 
	EndIf   
EndIf

aCols[n][nPValDesc] := (NoRound(aCols[n][nPVrUnit]*(aCols[n][nPDesc]/100),2))*nValor

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chama a funcao para posicionar na NF de Origem se os³
//³campos D2_NFORI, D2_SERIORI, D2_ITEMORI e D2_COD    ³
//³estão como "usados".                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nPNfOri > 0 .AND. nPSerieOri > 0 .AND. nPItemOri > 0 .AND. nPCodPrd > 0
	If !Empty( aCols[n][nPNfOri] )
		nRecOri := Lj920RecOri( aCols[n][nPNfOri],aCols[n][nPSerieOri],aCols[n][nPItemOri], aCols[n][nPCodPrd] )
	Else
		nRecOri := 0	
	Endif
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chama a funcao para posicionar na NF de Origem³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
A100_IniCF(aCols[n][nPTes])
Lj920Ipi(aCols[n][nPVlrItem],aCols[n][nPValDesc],,.T.,,n)
lj920Iss(n,NIL,NIL,NIL,NIL)
Lj920Icms(n,NIL,NIL,NIL,NIL)
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³ ValidTes ³ Autor ³ Vendas Clientes       ³ Data ³ 18/12/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³ Gatilhos do Campo de TES (D2_TES)                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ValidTes(ExpO1)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Objeto janela de dialogo                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ValidTes()
Local cValor	 := &(ReadVar())
Local nPTes		 := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_TES" })
Local nPCf		 := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_CF" })
Local nVlrItem	 := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_TOTAL" })
Local nPQtd		 := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_QUANT" })
Local nPVrUnit	 := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_PRCVEN" })
Local nPNfOri	 := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_NFORI" })			//Posicao do numero da NF de Origem
Local nPSerieOri := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_SERIORI" })			//Posicao da serie da NF de Origem
Local nPItemOri	 := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_ITEMORI" })			//Posicao do item da NF de Origem
Local nPCodPrd	 := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_COD" })				//Posicao do produto da NF de Origem
Local lRet       := .T.  															//variavel usada para retorno da função
Local nPVlrItem  := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_TOTAL" }) 
Local nPValDesc  := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_DESCON" })

aCols[n][nPTes]:=cValor

//Nao eh necessario o recalculo de valores para o tipo de Complemento de ICMS
If cTipo == "I"
	lRet:= .T.
EndIf

DbSelectArea("SF4")
DbSetOrder(1)
If DbSeek(xFilial("SF4")+cValor)
	aCols[n][nPCf] 	 :=SF4->F4_CF
	aCols[n][nVlrItem] :=(aCols[n][nPQtd]*aCols[n][nPVrUnit])

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Chama a funcao para posicionar na NF de Origem se os³
	//³campos D2_NFORI, D2_SERIORI, D2_ITEMORI e D2_COD    ³
	//³estão como "usados".                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nPNfOri > 0 .AND. nPSerieOri > 0 .AND. nPItemOri > 0 .AND. nPCodPrd > 0
		If !Empty( aCols[n][nPNfOri] )
			nRecOri := Lj920RecOri( aCols[n][nPNfOri],aCols[n][nPSerieOri],aCols[n][nPItemOri], aCols[n][nPCodPrd] )
		Else 
			nRecOri := 0	
		Endif
	Endif
	A100_IniCF()            
	If nPValDesc == 0
		Lj920Ipi(,,,,,n)
	Else	
		Lj920Ipi(aCols[n][nPVlrItem],aCols[n][nPValDesc],,.T.,"DESCONTO",n)
	Endif	
	Lj920Iss(n,NIL,NIL,NIL,NIL)
	Lj920Icms(n,NIL,NIL,NIL,NIL)
Else
	HELP(" ",1,"REGNOIS")
	lRet := .F.	
Endif
oGet:Refresh()
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³ValDescon  ³ Autor ³ Vendas Clientes       ³ Data ³18/12/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³ Gatilhos do Valor do Desconto em Dinheiro (D2_DESCON)      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ VALDESCON()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/    
Function VALDESCON()                                                        
Local nValor	     := &(ReadVar() )
Local lRet		     := .F.           
Local nVlrItem	     := 0
Local nPQtd		     := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_QUANT" })
Local nPVrUnit	     := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_PRCVEN" })
Local nPVlrItem	     := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_TOTAL" })
Local nPTes		     := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_TES" })
Local nPDesc	     := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_DESC" })
Local nPValDesc	     := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_DESCON" })
Local nPNfOri	     := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_NFORI" })		//Posicao do numero da NF de Origem
Local nPSerieOri     := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_SERIORI" })		//Posicao da serie da NF de Origem
Local nPItemOri	     := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_ITEMORI" })		//Posicao do item da NF de Origem
Local nPCodPrd	     := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_COD" })		//Posicao do produto da NF de Origem
Local nTamD2_DESCON  := TamSX3("D2_DESCON")[2] // Tamanho da Variavel D2_DESCON

//Para complemento de ICMS, nao permitir a alteração do campo
If !ValidBICM()
	Return .F.
EndIf

aCols[n][nPVlrItem] := aCols[n][nPQtd] * aCols[n][nPVrUnit]
nVlrItem            := aCols[n][nPVlrItem]

If ReadVar()=='M->D2_DESC'
	aCols[n][nPDesc] := nValor
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³O valor de deconto (%) nÆo pode ser maior ou igual a 100%  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nValor >= 100
		Help( " ", 1, "DESCMAIOR2" )
		nValor := 0
		M->D2_DESC := 0
		Return(.F.)
	Endif
	
	aCols[n][nPDesc] := nValor
	If SuperGetMV( "MV_ARREFAT" ) == "S"
		aCols[n][nPValDesc] := Round( ( ( aCols[n][nPDesc] * aCols[n][nPVrUnit] ) / 100 ), nTamD2_DESCON )
	Else
		aCols[n][nPValDesc] := NoRound( ( ( aCols[n][nPDesc] * aCols[n][nPVrUnit] ) / 100 ), nTamD2_DESCON )
	Endif
	M->D2_DESCON := aCols[n][nPValDesc]
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³O desconto nao pode ser maior que o vlr. do item     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If aCols[n][nPValDesc] >= (aCols[n][nPVrUnit]*aCols[n][nPQtd])
		Help( " ", 1, "DESCMAIOR2" )
		aCols[n][nPDesc]   := 0
		aCols[n][nPValDesc]:= 0
		Return(.F.)
	Endif
	

Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³O Valor do desconto nao pode ser maior que o vlr. do item³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If nValor >= (aCols[n][nPVrUnit]*aCols[n][nPQtd])
		Help( " ", 1, "DESCMAIOR2" )
		M->D2_DESCON:= 0
		aCols[n][nPDesc]    := 0
		aCols[n][nPValDesc] := 0
		Return(.F.)
	Endif
    aCols[n][nPValDesc] := nValor    
	nValor				:= (nValor/nVlrItem)*100		// Calcula a porcentagem do desconto
	aCols[n][nPDesc]	:= nValor
	M->D2_DESC			:= nValor	
EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chama a funcao para posicionar na NF de Origem se os³
//³campos D2_NFORI, D2_SERIORI, D2_ITEMORI e D2_COD    ³
//³estão como "usados".                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nPNfOri > 0 .AND. nPSerieOri > 0 .AND. nPItemOri > 0 .AND. nPCodPrd > 0
	If !Empty( aCols[n][nPNfOri] )
		nRecOri := Lj920RecOri( aCols[n][nPNfOri],aCols[n][nPSerieOri],aCols[n][nPItemOri], aCols[n][nPCodPrd] )
	Else
		nRecOri := 0	
	Endif
Endif
A100_IniCF(aCols[n][nPTes])
Lj920Ipi(aCols[n][nPVlrItem],aCols[n][nPValDesc],,.T.,"DESCONTO",n)
Lj920Iss(n,NIL,NIL,NIL,NIL)
Lj920Icms(n,NIL,NIL,NIL,NIL)
lRet := .T.

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡Æo    ³ValidPreco ³ Autor ³ Vendas Clientes       ³ Data ³ 18/12/98³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³ Gatilhos do Valor Unitario (D2_PRCVEN)                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ValidPreco()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ValidPreco()
Local lRetValue  := .T.
Local nValor     := &(ReadVar() )
Local nPVrUnit   := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_PRCVEN" })
Local nPQtd      := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_QUANT" })
Local nPVlrItem  := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_TOTAL" })
Local nPTes      := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_TES" })
Local nPPrcTab   := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_PRUNIT" })
Local nPNfOri    := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_NFORI" })			//Posicao do numero da NF de Origem
Local nPSerieOri := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_SERIORI" })			//Posicao da serie da NF de Origem
Local nPItemOri  := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_ITEMORI" })			//Posicao do item da NF de Origem
Local nPCodPrd   := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_COD" })				//Posicao do produto da NF de Origem
Local nDecimais   := MsDecimais(1)             //Quantidade de casas decimais da moeda principal
Local cMV_ARREFAT := SuperGetMV( "MV_ARREFAT" )     //Define se arredonda os valores 

//Para complemento de ICMS, nao permitir a alteração do campo
If !ValidBICM()
	Return .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o pre‡o da tabela for 0 o valor unitario pode ser alterado   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (aCols[n][nPPrcTab] == 0) .AND. (Len(aCols) > 0)
	aCols[n][nPVrUnit]  := nValor
	If cMV_ARREFAT == "S"	
	   aCols[n][nPVlrItem] := Round(aCols[n][nPQtd]*aCols[n][nPVrUnit],nDecimais)
    Else 
	   aCols[n][nPVlrItem] := (aCols[n][nPQtd]*aCols[n][nPVrUnit])    
    EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Chama a funcao para posicionar na NF de Origem se os³
	//³campos D2_NFORI, D2_SERIORI, D2_ITEMORI e D2_COD    ³
	//³estão como "usados".                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nPNfOri > 0 .AND. nPSerieOri > 0 .AND. nPItemOri > 0 .AND. nPCodPrd > 0
		If !Empty( aCols[n][nPNfOri] )
			nRecOri := Lj920RecOri( aCols[n][nPNfOri],aCols[n][nPSerieOri],aCols[n][nPItemOri], aCols[n][nPCodPrd] )
		Else
			nRecOri := 0	
		Endif
    Endif
	A100_IniCF(aCols[n][nPTes])
	Lj920Ipi(,,,,,n)
	Lj920Iss(n,NIL,NIL,NIL,NIL)
	Lj920Icms(n,NIL,NIL,NIL,NIL)
    lRetValue := .T.
Else
	Help( " ", 1, "NAO_ALTERA" )
    lRetValue := .F.
Endif
Return( lRetValue )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ValidBICM ºAutor  ³Vendas Clientes     º Data ³  30/07/2003 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validacao da base de ICMS                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA920                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ValidBICM()

Local lRet := .T.
Local cVar := AllTrim(ReadVar())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o TIPO da nota for igual a Complemento de ICMS, nao permitir a alteracao do campo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTipo == "I" //"_BASEICM _VALICM IT_QUANT _PRCVEN"
	Help(" ",1,"COMPICM")
	lRet := .F.
ElseIf cTipo=="P" // _BASEIPI _VALIPI _QUANT __PRCVEN"
	HELP("   ",1,"COMPIPI")
	lRet := .F.
ElseIf cTipo=="C" //_QUANT __PRCVEN
	HELP("   ",1,"COMPPRC")
	lRet := .F.
EndIf

Do Case
	Case cVar == "M->D2_VALIPI"
		Lj920Ipi(	Nil	, Nil	, Nil		, Nil			,;
					Nil	, n		, Nil		, M->D2_VALIPI	)
	Case cVar == "M->D2_IPI"
		Lj920Ipi(	Nil	, Nil	, Nil		, Nil			,;
					Nil	, n		, M->D2_IPI	, Nil			)
EndCase

Return( lRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ValidTotalºAutor  ³Vendas Clientes     º Data ³  30/07/2003 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validacao do valor total da NOTA                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ LOJA920                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ValidTotal()
Local lRet   := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se o TIPO da nota for igual a Complemento de ICMS, nao permitir a alteracao do campo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTipo == "I"
	gdFieldPut( "D2_PRCVEN", &( ReadVar() ), n )
	gdFieldPut( "D2_VALICM", &( ReadVar() ), n )
	gdFieldPut( "D2_PICM", Lj920VerIcm( ,gdFieldGet( "D2_PRCVEN",N )), n )
ElseIf cTipo $ "P"
	gdFieldPut( "D2_PRCVEN", &( ReadVar() ), n )
	gdFieldPut( "D2_VALIPI", &( ReadVar() ), n )
ElseIf cTipo $ "C"
	gdFieldPut( "D2_PRCVEN", &( ReadVar() ), n )
	gdFieldPut( "D2_BASEICM",&( ReadVar() ), n )
	gdFieldPut( "D2_PICM", Lj920VerIcm( ,gdFieldGet( "D2_PRCVEN",N )), n )
	gdFieldPut( "D2_VALICM", ((gdFieldGet( "D2_PRCVEN",N ) * gdFieldGet( "D2_PICM",N ))/100) , n )
Else
	MsgStop("Este campo não deve ser alterado.","Atenção")
	lRet := .F.
EndIf

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Lj920Preco³ Autor ³ Vendas Clientes       ³ Data ³ 18/12/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Carrega preco de venda de acordo com tabela.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ lj920Preco(ExpC1, ExpL1)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Nome da origem                                     ³±±
±±³			 ³ ExpL1 = Flag que indiga se utiliza grade de produtos       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaLoja                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function lj920Preco( cOrigem, lGradProd )

Local cAlias	  := Alias()
Local nPosTabela  := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_PRUNIT" })
Local nPosProd    := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_COD" })
Local nPreco	  := 0
Local lCenVenda   := SuperGetMv("MV_LJCNVDA",,.F.)	//Integra com cenario de vendas

If !lGradProd
	DbSelectArea( "SB1" )
	DbSetOrder( 1 )
	DbSeek( xFilial("SB1") + M->D2_COD )

	If lCenVenda
		LjxeValPre(@nPreco, M->D2_COD, ca920Cli, cLoja)
	Else
		DbSelectArea( "SB0" )
		DbSetOrder( 1 )
		
		If !(DbSeek( xFilial("SB0") + M->D2_COD ) )
			Help( " ", 1, "NOPRECO" )
			DbSelectArea( cAlias )
			Return 0
		End
		
		If Empty(SB0->B0_DATA1) .OR. dDatabase <= SB0->B0_DATA1
			nPreco := (SB0->B0_PRV1)
			aCols[n][nPosTabela] := nPreco
		Else
			nPreco := 0
		EndIf
	EndIf
	
Else
	If cOrigem == Nil
		DbSelectArea( "SB4" )
		DbSetOrder( 1 )
		If !(DbSeek( xFilial("SB4") + M->D2_COD ) )
			Help( " ", 1, "NOPRECO" )
			DbSelectArea( cAlias )
			Return 0
		End
	Else
		DbSelectArea( "SB4" )
		DbSetOrder( 1 )
		If !(DbSeek( xFilial("SB4") + aCols[n][nPosProd] ) )
			Help( " ", 1, "NOPRECO" )
			DbSelectArea( cAlias )
			Return 0
		End
	Endif
	
	nPreco := (SB4->B4_PRV1)
	aCols[n][nPosTabela] := nPreco
Endif
DbSelectArea( cAlias )

Return nPreco
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Lj920IPI  ³ Autor ³ Vendas Clientes       ³ Data ³ 18/12/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Rotina de Verifica‡„o e Calculo de IPI                      ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ lj920IPI(ExpN1,ExpN2,ExpN3,ExpL4,ExpC5,ExpN6)              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - Valor Total do "Item" da Nota                      ³±±
±±³          ³ ExpN2 - Valor do Desconto Caso exista                      ³±±
±±³          ³ ExpN3 - Valor do Acrescimo Caso Exista                     ³±±
±±³          ³ ExpL4 - Recalcula - .T. - ou - .F. -                       ³±±
±±³          ³ ExpC5 - Origem do Recalculo                                ³±±
±±³          ³ ExpN6 - Linha do aCols                                     ³±±
±±³          ³ ExpN7 - Aliquota do IPI                                    ³±±
±±³          ³ ExpN8 - Valor do IPI                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³LOJA920                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function lj920IPI( nVlrTot, 	nIpiDesc, 	nIpiAcr		, lRecalculo,;
				   cOrigem, 	nLinha	, 	nAliqIPI	, nVlrIpi)

Local nRetorno   := 0
Local cAlias     := Alias()
Local cTipoCalc  := SuperGetMV("MV_IPIBRUT")
Local nBaseIpi   := 0
Local nPosTes    := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_TES" })
Local nPosProd   := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_COD" })
Local nPosTotal  := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_TOTAL" })
Local nPosValDes := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_DESCON" })
Local nPosValIpi := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_VALIPI" })
Local nPQtd      := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_QUANT" })
Local nPVrUnit   := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_PRCVEN" })
Local nPosIPI	 := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_IPI" })

If cPaisLoc <> "BRA"
	Return( 0.00 )
EndIf

DEFAULT cOrigem	 	:= ""
DEFAULT nVlrTot 	:= 0
DEFAULT nIpiDesc  	:= 0
DEFAULT nIpiAcr	 	:= 0
DEFAULT lRecalculo	:= .F.
DEFAULT nLinha 		:= n
DEFAULT cTipoCalc 	:= "S"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Le a aliquota de IPI³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nAliqIPI == Nil
	If aCols[nLinha][nPosIPI] > 0
		nAliqIPI := aCols[nLinha][nPosIPI]
	Else
		DbSelectArea("SB1")
		DbSetOrder(1)
		DbSeek(xFilial("SB1")+aCols[nLinha][nPosProd])
		nAliqIPI	:= SB1->B1_IPI
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajusta a aliquota quando o valor do ipi for informado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nVlrIpi <> Nil
	nAliqIPI	:= NoRound((nVlrIPI/(aCols[nLinha][nPVrUnit]*aCols[nLinha][nPQtd]))*100,2)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a chamada da funcao e por gatilho (sem parametros) ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lRecalculo
	DbSelectArea("SF4")
	DbSetOrder(1)
	If (DbSeek(xFilial("SF4")+aCols[nLinha][nPosTes]))
		If SF4->F4_IPI == "S"
			If UPPER(cOrigem) == "ACOLS"
				DbSelectArea("SB1")
				DbSetOrder(1)
				DbSeek(xFilial("SB1")+aCols[nLinha][nPosProd])
			Endif
			
			If cTipoCalc == "S" .OR. SF4->F4_TPIPI == "B"
				If nPosValIpi <> 0
					// Base de Ipi com reducao caso exista.
					nBaseIpi := NoRound(((aCols[nLinha][nPVrUnit]) * If(SF4->F4_BASEIPI>0,SF4->F4_BASEIPI/100,1))*aCols[nLinha][nPQtd],2) 
					nRetorno := NoRound(nBaseIpi * nAliqIPI /100,2)
				EndIf
			Else
				If nPosValIpi <> 0
					// Base de Ipi com reducao caso exista.
					nBaseIpi := NoRound((aCols[nLinha][nPosTotal] - aCols[nLinha][nPosValDes] ) * If(SF4->F4_BASEIPI>0,SF4->F4_BASEIPI/100,1),2)
					nRetorno := NoRound(nBaseIpi * nAliqIPI /100,2)
				EndIf
			EndIf
		EndIf
	EndIf
ElseIf lRecalculo
	If UPPER(cOrigem) == "DESCONTO"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Recalculo de IPI ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nIpiDesc > 0
			DbSelectArea("SF4")
			DbSetOrder(1)
			DbSeek(xFilial("SF4")+aCols[nLinha][nPosTes])
			If SF4->F4_IPI == "S"
				If cTipoCalc == "S" .OR. SF4->F4_TPIPI == "B"
					// Base de Ipi com reducao caso exista.
					nBaseIpi := NoRound((((aCols[nLinha][nPVrUnit]) * If(SF4->F4_BASEIPI>0,SF4->F4_BASEIPI/100,1))*aCols[nLinha][nPQtd],2) - nIpiDesc)
					nRetorno := NoRound(nBaseIpi * nAliqIPI /100,2)
				Else
					// Base de Ipi com reducao caso exista.
					nBaseIpi := NoRound((nVlrTot - nIpiDesc) * If(SF4->F4_BASEIPI>0,SF4->F4_BASEIPI/100,1),2)
					nRetorno := NoRound(nBaseIpi * nAliqIPI /100,2)
				EndIf
			EndIf
		EndIf
	ElseIf cOrigem ==""
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Recalculo de IPI ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nIpiDesc > 0 .OR. aCols[nLinha][nPQtd] > 0
			DbSelectArea("SF4")
			DbSetOrder(1)
			DbSeek(xFilial("SF4")+aCols[nLinha][nPosTes])
			If SF4->F4_IPI == "S"
				If cTipoCalc == "S" .OR. SF4->F4_TPIPI == "B"
					// Base de Ipi com reducao caso exista.
					nBaseIpi := NoRound(((aCols[nLinha][nPVrUnit]) * If(SF4->F4_BASEIPI>0,SF4->F4_BASEIPI/100,1))*aCols[nLinha][nPQtd],2)
					nRetorno := NoRound((nBaseIpi) * nAliqIPI /100,2)
				Else
					// Base de Ipi com reducao caso exista.
					nBaseIpi := NoRound((nVlrTot - nIpiDesc) * If(SF4->F4_BASEIPI>0,SF4->F4_BASEIPI/100,1),2)
					nRetorno := NoRound((nBaseIpi) * nAliqIPI /100,2)
				EndIf
			EndIf
		ElseIf nIpiAcr > 0
			DbSelectArea("SF4")
			DbSetOrder(1)
			DbSeek(xFilial("SF4")+aCols[nLinha][nPosTes])
			If SF4->F4_IPI == "S"
				If cTipoCalc == "S" .OR. SF4->F4_TPIPI == "B"
					// Base de Ipi com reducao caso exista.
					nBaseIpi := NoRound((SD2->D2_TOTAL + SD2->D2_DESCON) * If(SF4->F4_BASEIPI>0,SF4->F4_BASEIPI/100,1),2)
					nRetorno := NoRound((nBaseIpi) * nAliqIPI /100,2)
				Else
					// Base de Ipi com reducao caso exista.
					nBaseIpi := NoRound((SD2->D2_TOTAL) * If(SF4->F4_BASEIPI>0,SF4->F4_BASEIPI/100,1),2)
					nRetorno := NoRound((nBaseIpi) * nAliqIPI /100,2)
				EndIf
			EndIf
		EndIf
	EndIf
EndIf

//Atribui o valor do IPI
If ((nAliqIPI > 0) .AND. (nRetorno > 0)) .OR. (nAliqIPI == 0)
	aCols[n][nPosValIpi]	:= nRetorno
	aCols[n][nPosIPI]		:= nAliqIPI
EndIf     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna para o alias original ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea( cAlias )

Return NoRound(nRetorno,2)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Lj920Icms ³ Autor ³ Vendas Clientes       ³ Data ³ 18/12/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de Verifica‡„o da Porcentagem de ICM                 ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Lj920Icms(ExpN1,ExpN2,ExpN3,ExpC4,ExpN5)                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - Linha corrente do aCols			                  ³±±
±±³          ³ ExpN2 - Valor de diferença                                 ³±±
±±³          ³ ExpN3 - Valor Base                                         ³±±
±±³          ³ ExpC4 - Origem                                             ³±±
±±³          ³ ExpN5 - Valor do IPI                                       ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³LOJA920                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj920Icms( nEl,	nDif,	nBase,	cOrigem,;
					nVlrIpi )

Local aArea       := GetArea()                     
Local nPosTes     := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_TES" })
Local nPosTotal   := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_TOTAL" })
Local nPosBsIcms  := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_BASEICM" })
Local nPosValIpi  := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_VALIPI" })
Local nPosProd    := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_COD" })
Local nPosPicm    := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_PICM" })
Local nPosValIcm  := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_VALICM" })
Local nPosValDes  := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_DESCON" })
Local nValIcms    := 0
Local nx
Local lCalc       := .F.
Local nPerRet
Local nPosQtde    := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_QUANT" })
Local nPosValUnit := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_PRCVEN" })
Local nPosBRICMS  := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_BRICMS" })
Local nPosICMSRet := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_ICMSRET" })
Local nPNfOri     := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_NFORI" })
Local nPSerieOri  := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_SERIORI" })
Local nPItemOri   := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_ITEMORI" })
Local aICMSSol    := {}
Local nRecSD1     := 0


If cPaisLoc <> "BRA"
	Return( 0.00 )
EndIf

DEFAULT nDif :=0
DEFAULT cOrigem := Space(1)

If nEl == Nil
	lCalc := .T.
	nEl := n
EndIf

DbSelectArea( "SB0" )
DbSeek( xFilial("SB0")+aCols[nEl][nPosProd])
If nBase == NIl
	DbSelectArea( "SF4" )
	DbSeek( xFilial("SF4")+aCols[nEl][nPosTes])
	nBase := aCols[nEl][nPosTotal] - aCols[nEl][nPosValDes]
	If SF4->F4_INCIDE == "S"
		nBase += If(nPosValIpi >0,aCOLS[nEl][nPosValIpi],0)
	Endif
	nBase *= If(SF4->F4_BASEICM>0,SF4->F4_BASEICM/100,1)
	aCOLS[nEl][nPosBsIcms] := nBase
	nPerRet := Lj920VerIcm( nEl , NIL)
ElseIf Upper(cOrigem) == "CONDPAG"
	If SF4->F4_INCIDE == "S"
		nBase += nVlrIpi
	Endif
	nBase *= nBase * If(SF4->F4_BASEICM>0,SF4->F4_BASEICM/100,1)
	nPerRet := Lj920VerIcm( nEl,nBase)
	// Atualiza variavel passa como referencia
	nBaseIcms := nBase
Else
	nPerRet := Lj920VerIcm( nEl,nBase)
EndIf

If SF4->F4_ICM == "N"
	nBase := 0
EndIf

If lCalc
	For nx := 1 To Len( aHeader )
		If Trim(aHeader[nx][2]) == "D2_BASEICM"
			aCols[ n ] [nx ] := nBase
			Exit
		EndIf
	Next nx
Endif

//Aliquota Icms
aCols[n][nPosPicm]:= nPerRet

If nPerRet > 0  
	nValIcms := NoRound(nBase * nPerRet / 100,2	,@nDif)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tratamento para o arredondamento do valor do ICMS Bops 120282
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Abs(nDif) >= 0.005
		nValIcms += Round(nDif,2)
	EndIf
Else
	nValIcms := 0
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso exista Icms grava a Base do Mesmo  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lCalc
	For nx := 1 To Len( aHeader )
		If Trim(aHeader[nx][2]) == "D2_BASEICM"
			aCols[ n ] [nx ] := nBase
			Exit
		EndIf
	Next nx
EndIf

// Retorna Recno do Item Origem
nRecSD1 := Lj920RecOri( aCols[nEl][nPNfOri], aCols[nEl][nPSerieOri], aCols[nEl][nPItemOri], aCols[nEl][nPosProd] )

//Atribui o valor do ICMS
aCols[n][nPosValIcm]   := nValIcms
aICMSSol               := LJIcmsSol(( aCols[nEl][nPosTotal] - aCols[nEl][nPosValDes] ), aCols[nEl,nPosQtde], aCols[nEl,nPosValUnit],;
										 cTipo, aCols[n][nPNfOri], aCols[n][nPSerieOri], nRecSD1)

aCols[nEl,nPosBRICMS]  := aICMSSol[01]
aCols[nEl,nPosICMSRet] := aICMSSol[02]

RestArea( aArea )

Return nValIcms
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Lj920VerIc³ Autor ³ Vendas Clientes       ³ Data ³ 09/09/94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Rotina de Verifica‡„o da Porcentagem de ICM                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ lj920VerICM(ExpN1, ExpN2)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Numero da linha do aCols                           ³±±
±±³          ³ ExpN2 = Tipo de TES        			                      ³±±
±±³          ³                            			                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³LOJA010                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj920VerIcm( nEl, nBase )

Local nPerRet	:= 0 	  					// Percentual de retorno
Local nPosProd	:= aScan(aHeader, { |x| AllTrim(x[02]) == "D2_COD" })			// Posicao do produto
Local nPosTes	:= aScan(aHeader, { |x| AllTrim(x[02]) == "D2_TES" })			// Posicao do TES
Local cEstCli	:= ""						// Estado do cliente		
Local cInscrCli := ""						// Inscricao do Cliente
Local cAlias	:= Alias( )					// Alias

If cPaisLoc <> "BRA"
	Return( 0 )
EndIf

cEstCli := SA1->A1_EST
cInscrCli:= SA1->A1_INSCR

DEFAULT nEl := n

If nBase == NIl
	SB1->(DbSeek(xFilial("SB1")+aCols[nEl][nPosProd]))
	DbSelectArea( "SF4" )
	DbSeek( xFilial("SF4")+aCols[nEl][nPosTes])
	DbSelectArea( cAlias )
Else
	SB1->(DbSeek(xFilial("SB1")+SD2->D2_COD ))
	DbSelectArea( "SF4" )
	DbSeek( xFilial("SF4")+SD2->D2_TES )
	DbSelectArea( cAlias )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso Calcule Icms  Chama a Fun‡„o do FISXFUN.PRX para retornar ³
//³ a Aliquota correta para c lculo do Icms                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cPaisLoc=="BRA" .AND. SF4->F4_ICM <> "N"
	If cTipo $ "D"
		nPerRet := aliqicms(cTipo,cTipoNF,,,nRecOri)
	Else
		nPerRet := aliqicms(cTipo,cTipoNF,,,0)	
	EndIf
EndIf

Return(nPerRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³lj920Iss  ³ Autor ³ Vendas Clientes       ³ Data ³ 18/12/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Calcula valor do ISS                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ lj920Iss(ExpN1,ExpL2,ExpN3,ExpN4,ExpL5)                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - Valor total do item                                ³±±
±±³          ³ ExpL2 - Recalcula ou Nao o ISS                             ³±±
±±³          ³ ExpN3 - Taxa de Desconto para o Iss                        ³±±
±±³          ³ ExpN4 - Taxa de Juros para o Iss                           ³±±
±±³          ³ ExpL5 - Diferenca                                          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LojA920                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function lj920Iss(	nVlrTot,	lRecalcula,		nTxDescIss,		nTxJurIss,;
					lDifer )

Local aArea      := GetArea()
Local nValIss    := 0
Local nPosTes    := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_TES" })
Local nPosValIss := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_VALISS" })
Local nPosTotal  := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_TOTAL" })
Local nAliqISS   := SuperGetMV("MV_ALIQISS")

If cPaisLoc <> "BRA"
	Return( 0.00 )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se os parametros existem ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFAULT nVlrTot 	:= 0
DEFAULT lRecalcula 	:= .F.
DEFAULT nTxDescIss 	:= 0
DEFAULT nTxJurIss  	:= 0
DEFAULT lDifer     	:= .F.

If lRecalcula
	DbSelectArea("SF4")
	DbSeek( xFilial("SF4")+SD2->D2_TES)
	nValIss := 0
	If SF4->F4_ISS == "S"
	
		If SB1->B1_ALIQISS > 0
			nAliqISS := SB1->B1_ALIQISS
		EndIf
	
		If nTxJurIss > 0
			If !lDifer
				nVlrTot += (nVlrTot * nTxJurIss) /100
			EndIf
			nValIss := nVlrTot * If(nAliqISS > 0,nAliqISS/100,0)
		ElseIf nTxDescIss > 0
			nVlrTot -= (nVlrTot * nTxDescIss) /100
			nValIss := nVlrTot * If(nAliqISS > 0,nAliqISS/100,0)
		Else
			nValIss := nVlrTot * If(nAliqISS > 0,nAliqISS/100,0)
		EndIf
	EndIf
Else
	DbSelectArea( "SF4" )
	DbSeek( xFilial("SF4")+aCols[n][nPosTes])
	nValIss := 0
	If SF4->F4_ISS == "S"
		nValIss := aCols[n][nPosTotal] * If(nAliqISS>0,nAliqISS/100,0)
	EndIf
	If nPosValIss > 0
		aCols[n][nPosValIss] := nValIss
	EndIf
EndIf

RestArea( aArea )

Return nValIss
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³ A920BOk    ³ Autor ³Vendas Clientes      ³ Data ³ 15.06.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Efetua grava‡Æo das NFs de sa¡da.                          ³±±    
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±    				
±±³Sintaxe   ³ A920BOk(ExpN1,ExpO2,ExpL3,ExpL4,ExpL5,ExpA6,				  ³±±
±±³          ³         ExpA7,ExpC8,ExpL9,ExpB10,ExpO11,ExpC12,ExpC13)     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - Valor da opcao                                     ³±±
±±³          ³ ExpO2 - Objeto                                             ³±±
±±³          ³ ExpL3 - Utiliza frete         		                      ³±±
±±³          ³ ExpL4 - Utiliza Imposto                                    ³±±
±±³          ³ ExpL5 - Foi dado desconto                                  ³±±
±±³          ³ ExpA6 - Array com informacoes de Livro Fiscal	          ³±±
±±³          ³ ExpA7 - Array com informacoes de custo                     ³±±
±±³          ³ ExpC8 - Condicao de pagamento                              ³±±
±±³          ³ ExpL9 - Utilizada duplicatas                               ³±±
±±³          ³ ExpB10 - Bloco de codigo                                   ³±±
±±³          ³ ExpO11 - Objeto de dialogo                                 ³±±
±±³          ³ ExpC12 - Tipo de movimento                                 ³±±
±±³          ³ ExpC13 - Alias                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOJA920                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A920BOk( nOpca	, oGet		, lConFrete	, lConImp,;
				  lDesc	, aLivro	, aCusto	, cCondicao,;
				  lDupl	, bVoltaIcm	, oDlg		, cTipoMov,;
				  cAlias )

Local nX 			:= 0	//usada em lacos For...Next
Local nItensVenda 	:= 0	//Nr. de itens no aCols
Local aNotas 		:= {}	//array de notas
Local nQtdNotas		:= 0	//Qtde de notas a imprimir
Local nMaxItens		:= 0	//Nr. maximo de itens
Local cLojaNF       := Alltrim(SuperGetMV("MV_LOJANF"))	//Serie da NF
Local nSaveSx8 		:= GetSx8Len()
Local nPosQtd     	:= aScan(aHeader,{ |x| Upper(AllTrim(x[2])) == "D2_QUANT"})	//Posicao do campo D2_QUANT
Local nPosVlrUn   	:= aScan(aHeader,{ |x| Upper(AllTrim(x[2])) == "D2_PRCVEN"})	//Posicao do campo D2_PRCVEN
Local nPosVlrIt   	:= aScan(aHeader,{ |x| Upper(AllTrim(x[2])) == "D2_TOTAL"})	//Posicao do campo D2_TOTAL
Local nPosValDes    := aScan(aHeader,{ |x| Upper(AllTrim(x[2])) == "D2_DESCON"})	//Posicao do campo Desconto 
Local nPosBRICMS    := aScan(aHeader,{ |x| Upper(AllTrim(x[2])) == "D2_BRICMS"})	//Posicao do campo BRICMS
Local nPosICMSRet   := aScan(aHeader,{ |x| Upper(AllTrim(x[2])) == "D2_ICMSRET"})	//Posicao do campo ICMSRET
Local nPosCod   	:= aScan(aHeader,{ |x| Upper(AllTrim(x[2])) == "D2_COD"})		//Posicao do campo COD
Local nPosTes   	:= aScan(aHeader,{ |x| Upper(AllTrim(x[2])) == "D2_TES"})		//Posicao do campo TES
Local nTamL1_SERIE  := TamSX3("L1_SERIE")[1] // Tamanho da Variavel L1_SERIE

Private oDlgLoja          

aSavaCols := aClone(aCols)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe um sinal de & (macro substituicao), dessa forma³
//³possibilita ao usuario executar uma customizacao.                 ³
//³Foi necessario fazer dessa forma, pois caso contrario acarretaria ³
//³erro na base de clientes ja implantada.                           ³
//³Solicitado por: Projeto Kodak                                     ³
//³Incluido a funcao PadR, para que, a variavel fique com o mesmo    ³
//³tamanho do campo L1_SERIE evitando problemas com MsSeek.          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cLojaNF :=PADR(If(Substr(cLojaNF,1,1)=="&",&(Substr(cLojaNF,2,Len(cLojaNF))),cLojaNF), nTamL1_SERIE)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica quantos itens existem no acols e quantas notas       ³
//³deverao ser emitidas.                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to Len(aCols)
	If !aCols[nX][Len(aCols[nX])]
		nItensVenda ++
				
		//Posiciona na SB1
		DbSelectArea("SB1")
		DbSetOrder(1)
		DbSeek(xFilial("SB1")+aCols[nX][nPosCod])
		
		//Posiciona na SF4
		DbSelectArea("SF4")
		DbSetOrder(1)
		DbSeek(xFilial("SF4")+aCols[nX][nPosTes])

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Recalcula os valores de BRICMS e ICMSRET para quando     ³
		//³a movimentação seja diferente de Devolução, pois, o valor³
		//³deve ser calculado pelo sistema                          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTipo <> "D"
			aICMSSol := LJIcmsSol(( aCols[nX][nPosVlrIt] - aCols[nX][nPosValDes] ), aCols[nX,nPosQtd], aCols[nX,nPosVlrUn], cTipo)
			aCols[nX][nPosBRICMS] 	:= aIcmsSol[1]
			aCols[nX][nPosICMSRet] 	:= aIcmsSol[2]
		Endif
	Endif	
Next nX  

nMaxItens := GetNewPar("MV_SER"+cSerie,SuperGetMV("MV_NUMITEN"))

If nItensVenda > nMaxItens
	nQtdNotas := Int(nItensVenda/nMaxItens) + If(Mod(nItensVenda,nMaxItens)>0,1,0)
Else
	nQtdNotas := 1
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recalcula o valor total do item caso haja desconto, antes de ³
//³ entrar no MATA100 para que o calculo nao ocorra duas vezes  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !(cTipo$"CPI")
	FOR nX := 1 TO LEN(aCols)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Para evitar erro de arredondamento os valores do acols derao ser cortados³
		//³ em virtude do   modulo fiscal nao arrendar os valor com mais de 3 casa   ³
		//³ decimais                                                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//aCols[nX][nPosVlrIt] := NoRound(aCols[nX][nPosVlrIt],2)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ A instrucao acima foi comentada pois estava causando ³
		//³ diferenca de arredondamento dos valores do aCols com ³
		//³ o valor total do rodape da NF (Bops 86391)			 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se os valores da Nota fiscal froam incluidos atraves da funcao F4NFORI().³
		//³ Na funcao F4NFORI() atualiza o valor total se a diferenca for ate R$ 0.49³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Abs((aCols[nX][nPosVlrIt])-(aCols[nX][nPosQtd] * aCols[nX][nPosVlrUn]))>0.49
			aCols[nX][nPosVlrIt] := aCols[nX][nPosQtd] * aCols[nX][nPosVlrUn]
		EndIf	
	NEXT nX
EndIf

// Fim da alteracao

If oGet:TudoOk() .AND. LJ920VerEst()

	nOpca    := 1
	nTotMerc := 0
	
	aEval(aCols, { |x| nTotMerc += If( ! x[Len(x)], x[nPosVlrIt], 0 ) })
	
	If A100Rodape(	.T.,		lConfrete,	lConImp,	lDesc,;
					@aLivro,	@aCusto, 	cTipoMov,	.T.)
	
		If cFormul == "S" .AND. !lRecebto
			
			If LjxDNota( @cLojaNF, 2, .F., nQtdNotas, @aNotas )
				
				If LJ920Imp( oDlg,		cAlias,		aLivro,		aNotas,;
							 cLojaNF)
					Eval(bVoltaIcm)
				EndIf
				While (GetSX8Len() > nSaveSx8)
					ConfirmSX8()
				End
				
			EndIf
			
		Else
			
			If LJ920Imp(oDlg,cAlias,aLivro)
				Eval(bVoltaIcm)
			EndIf
			
		EndIf
	Else
		Eval(bVoltaIcm)
	EndIf
	
Else
	nOpca := 0
EndIf

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LJ920NFOri³ Autor ³ Vendas Clientes       ³ Data ³19/03/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a consulta das Notas Fiscais que podem ser devolvidas  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LJ920NFOri(a,b,c,ExpC1,ExpC2,ExpC3,ExpC4)	              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ a,b,c = parametros padroes quando utiliza-se o Set Key     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LJ920NFOri( a, b, c )
Local cCampo        := Alltrim(ReadVar())
Local bKeyF4        := SetKey(VK_F4)
Local cProduto      := GDFieldGet("D2_COD",N)
Local nRecSD2       := 0				       							// Registro do SD2
Local nRecSD1       := 0					  							// Registro do SD1
Local nTamD2_DESCON := TamSX3("D2_DESCON")[2] 							// Tamanho da variavel D2_DESCON
Local nProd    		:= 0				       			  				// Posicao do campo Produto no aCols
Local nPTES    		:= 0                      							// Posicao do campo Tipo Saida
Local nD2CF			:= 0					  							// posicao do campo Cod. Fiscal
Local nPNfOri  		:= 0                       							// Posicao do campo N.F. Original
Local nPSerOri 		:= 0                       							// Posicao do campo Serie Original
Local nPIpi			:= 0					   							// Posicao do campo % IPI
Local nPIcms		:= 0												// Posicao do campo % ICMS
Local nItemOri      := 0                        						// Posicao do campo Item  Original 
Local nPQuant   	:= 0 					   							// Posicao do campo Quantidade
Local nPPrcVen  	:= 0												// Posicao do campo Vlr. Unitario
Local nPValor   	:= 0												// Posicao do campo Vlr. Total
Local cTES			:= ""					   							// Codigo do TES - Tipo Saida
Local cCFOP			:= ""												// Codigo do CFOP
Local nPValDesc		:= aScan(aHeader,{|x| AllTrim(x[2])=="D2_DESCON"})	// Posicao do ValDesc no aCols

If (cCampo == "M->D2_NFORI") .AND. (cTipo $ "DPI")
	SetKey( VK_F4,Nil )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³F4 para Complementos e Devolucao                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTipo == "D"
		F4NfOri(,,,Left(cA920Cli,Len(SF2->F2_CLIENTE)),cLoja,cProduto,"LOJA920",,@nRecSD2,@nRecSD1)
		nRecOri := If( nRecSD2 <> 0, nRecSD2, nRecSD1 )
		
		nProd    := aScan(aHeader,{|x| AllTrim(x[2])=="D2_COD"})
		nPTES    := aScan(aHeader,{|x| AllTrim(x[2])=="D2_TES"})
		nD2CF    := aScan(aHeader,{|x| AllTrim(x[2])=="D2_CF"})
		nPNfOri  := aScan(aHeader,{|x| AllTrim(x[2])=="D2_NFORI"})
		nPSerOri := aScan(aHeader,{|x| AllTrim(x[2])=="D2_SERIORI"})
		nItemOri := aScan(aHeader,{|x| AllTrim(x[2])=="D2_ITEMORI"})
		nPIpi	 := aScan(aHeader,{|x| AllTrim(x[2])=="D2_IPI"})
		nPIcms	 := aScan(aHeader,{|x| AllTrim(x[2])=="D2_PICM"})
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Sequencia a ser realizada para atuaizar o conteudo dos campos	³
		//³D2_TES e D2_CF                                               	³
		//³1 - Verifica o codigo do campo F4_TESDV                    		³
		//³2 - Verifica o Tipo saida cadastrado no cadastro de produtos 	³
		//³3 - Verifica o parametro MV_TESSAI                           	³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(aCols[n][nPNfOri])
	        DbSelectArea("SD1")
	        DbSetOrder(1)
	        If DbSeek(xFilial("SD1")+ aCols[n][nPNfOri] + aCols[n][nPSerOri]+;
	        		  SubStr(ca920cli,1,Len(SA1->A1_COD)) + cLoja + aCols[n][nProd] + aCols[n][nItemOri])
   	        	aCols[n][nPIpi] := SD1->D1_IPI
	        	aCols[n][nPIcms]:= SD1->D1_PICM
	        	DbSelectArea("SF4")
	        	DbSetOrder(1)    
	        	If DbSeek(xFilial("SF4") + SD1->D1_TES) .AND. !Empty(SF4->F4_TESDV)
	        	   	cTES := SF4->F4_TESDV
	        	Endif
	        Endif		
		Endif
		If Empty(cTES)
			DbSelectArea("SB1")
			DbSetOrder(1)
	        If DbSeek(xFilial("SB1")+ aCols[n][nProd])
		        If !Empty(B1_TS) 
		        	cTES := B1_TS
	        	Endif
	        Endif
		Endif
		If Empty(cTES)
			cTES := SuperGetMv("MV_TESSAI")
		Endif
		cCFOP := Posicione("SF4",1,xFilial("SF4") + cTES,"F4_CF")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza o TOTAL		 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		

		nPQuant   	:= aScan(aHeader,{|x| AllTrim(x[2])=="D2_QUANT"})
		nPPrcVen  	:= aScan(aHeader,{|x| AllTrim(x[2])=="D2_PRCVEN"})
		nPValor   	:= aScan(aHeader,{|x| AllTrim(x[2])=="D2_TOTAL"}) 
	 	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se ja foi digitada uma quantidade no aCols diferente  ³
		//³da NF Ori. calcula o Valor de Desconto proporcional   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	 	If aCols[n][nPQuant] <> SD1->D1_QUANT
			aCols[n][nPValDesc] := NoRound((aCols[n][nPQuant]*aCols[n][nPValDesc])/SD1->D1_QUANT, nTamD2_DESCON )
		EndIf			
		
		aCols[n][nPValor] := aCols[n][nPQuant] * aCols[n][nPPrcVen]
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza o TES e CFOP ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		aCols[n][nPTES] := cTES
		aCols[n][nD2CF] := cCFOP
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Recalcular o percentual de desconto caso haja (rateio com o desc. total)³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If GDFieldGet( "D2_DESCON " , N ) > 0
			GDFieldPut( "D2_DESC   ", (GDFieldGet( "D2_DESCON " , N )*100)/GDFieldGet( "D2_TOTAL  " , N ) , N )
		EndIf                               
		
		//Recalculo dos impostos
		ValidQuant(GDFieldGet("D2_QUANT",N))
	Else
		F4Compl(,,,Left(cA920Cli,Len(SF2->F2_CLIENTE)),cLoja,cProduto,"LOJA920")
	EndIf
	
EndIf

SetKey( VK_F4,bKeyF4 )

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LJ920LinOk³ Autor ³ Vendas Clientes       ³ Data ³19/03/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Critica se a linha digitada esta' Ok                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Objeto a ser verificado.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MatA100                                                    ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

*/
Function LJ920LinOk( o )
Local nZ
Local nx         := 1 
Local lRet       := .T. 
Local lDeletado  := .F.
Local ni
Local lTemTes
Local cNumPed    := "" 
Local cItemPed   := "" 
Local cCodProd   := "" 
Local lVerSC7    := .T. 
Local nPrecoUnit := 0
Local nValaVista := 0 
Local nValDigita := 0
Local cCampo     := ""  
Local cES        := ""
Local nQuant     := 0
Local nPreco     := 0
Local cMargem    := "" 
Local cTes       := ""
Local cLocEnt    := ""
Local nQtdev     := 0
Local cSaldo     := ""
Local cProduto
Local nQtd       := 0
Local nPosCod    := 0
Local nPosNf     := 0
Local nPosSer    := 0
Local nPosItem   := 0
Local nPosQtd    := 0
Local cNfOri     := ""
Local cSerieOri  := ""
Local cItemOri   := 0
Local nNBMVlr    := 0
Local nNBMIPI    := 0
Local nPosPed	 := 0
Local nPosItPC	 := 0
Local nPosTot    := 0
Local nSavOrdSC7 := SC7->(IndexOrd())
Local nPointer
Local nQtdDisp   := 0
Local aTam       := TamSX3("D1_QUANT")       
Local nSaldoD1   := 0
Local aValor     := {}
Local nSldQtd    := 0
Local nSldQtd2   := 0
Local nSldLiq    := 0
Local nSldBru    := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica preenchimento dos campos da linha do acols      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( nPointer := ASCAN( aHeader,{|x| ALLTRIM( SUBSTR( x[2], AT( "_", x[2] ), LEN( x[2] ) ) ) == "_COD" } ) ) <> 0
	If Empty( aCols[n][ nPointer ] ) .AND. !Atail( aCols[n] )
	   Return .F.	
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Antes de chamar a função MACheckCols, irei validar se o valor total da nota foi ³
//³informado somente para o caso do tipo da nota ser C, P ou I.                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTipo $ "C;P;I"

	nPosTot := aScan(aHeader, { |x| Alltrim(x[2]) == "D2_TOTAL" })
	
	If nPosTot > 0 .AND. Empty(aCols[n,nPosTot])

		SX3->(DbSetOrder(2))
		SX3->(DbSeek(aHeader[nPosTot][2]))
		
		SX2->(DbSetOrder(1))
		SX2->(DbSeek(SX3->X3_ARQUIVO))
		
		HELP("  ",1,"OBRIGAT2",,X2NOME()+CHR(10)+CHR(13)+STR0042+X3DESCRIC()+CHR(10)+CHR(13)+STR0043+Str(n,3,0),3,1) //"Campo: "###"Linha: "
		
		Return .F.

	EndIf

EndIf

If !MACheckCols(aHeader,aCols,n,If(cTipo$"CPI",{"D2_QUANT"},NIL ) )
	Return .F.
Endif

If MV_PAR03 <> 1
	lVerSC7 := .F.
Endif

If ValType(aCols[n][Len(aCols[n])]) == "L"
	If aCols[n][Len(aCols[n])]
		lDeletado := .T.
	Endif
Endif

For nX := 1 To Len(aHeader)
	cCampo:=Substr(Trim(aHeader[nX,2]),3)
	Do Case
		Case cCampo == "_COD"
			cProduto := aCols[n][nX]
			nPosCod := nX
		Case cCampo == "_NFORI"
			cNfOri := aCols[n][nX]
			nPosNf := nX
		Case cCampo == "_SERIORI"
			cSerieOri := aCols[n][nX]
			nPosSer  := nX
		Case cCampo == "_ITEMORI"
			cItemOri := aCols[n][nX]
			nPosItem := nX
		Case cCampo == "_QUANT"
			nPosQtd := nX
		Case cCampo == "_VUNIT"
			nPreco  := aCols[n][nX]
		Case cCampo == "_TOTAL"
			nNBMVlr  := nX
		Case cCampo == "_PEDIDO"
			nPosPed := nX
		Case cCampo == "_ITEMPC"
			nPosItPC := nX
		Case cCampo == "_VALIPI"
			nNBMIPI := nX
		Case cCampo == "_VALICM"
			nNBMICM := nX
		Case cCampo == "_LOCAL"
			cLocEnt:= aCols[n][nX]
	EndCase
Next nX

If !lDeletado
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o produto est  sendo inventariado.      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If BlqInvent(cProduto,cLocEnt)
		Help(" ",1,"BLQINVENT",,cProduto+" Almox: "+cLocEnt,1,11)
		lRet := .F.
	EndIf
	If ( nPosPed*nPosItPC ) > 0
		If lRet .AND. !Empty(aCols[n][nPosPed]) .AND. Empty(aCols[n][nPosItPC])
			HELP("  ",1,"A100PC")
			lRet 	:= .F.
		EndIf
	Endif
	If lRet
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o estoque se o m¢dulo for SigaLoja.        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If (SuperGetMV("MV_ESTNEG") == "N") 
			For nX := 1 To Len(aHeader)
				cCampo :=  Trim(aHeader[nX][2])
				cES	 := If(Subs(cCampo,1,2)="D1","E","S")
				cCampo := Subs(cCampo,3,len(cCampo)-2)
				If cCampo == "_QUANT" .AND. AT(cTipo,"CPI")==0
					nQuant := aCols[n][nX]
				Endif
				If cCampo == "_QUANT"
					nQtdev := aCols[n][nX]
				Endif
				If (cCampo == "_VUNIT" .OR. cCampo == "_PRCVEN") .AND. AT(cTipo,"CPI")==0
					nPreco := aCols[n][nX]
				Endif
				If cCampo == "_IDENTB6"
					cIdentB6 := aCols[n][nX]
				Endif
				If cCampo == "_TES"
					cTes := aCols[n][nX]
				EndIf
				If cCampo == "_LOCAL"
					cLocEnt := aCols[n][nX]
				EndIf
				
				If nQuant > 0 .AND. !Empty(cProduto) .AND. !Empty(cTes) .AND. !Empty(cLocEnt)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Posiciona no Tes do produto³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					DbSelectArea("SF4")
					DbSeek(xFilial("SF4")+cTes)
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Possiona no Saldo do produto no estoque ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					DbSelectArea( "SB1" )
					DbSeek( xFilial("SB1") + cProduto )
					DbSelectArea( "SB2" )
					DbSeek( xFilial("SB2") + cProduto + cLocEnt)
					
					nQtdDisp := SaldoSB2()
					
					If (Eof() .OR. nQtdDisp < nQuant) .AND. SF4->F4_ESTOQUE == "S"
						MsgInfo(AllTrim(cProduto)+" - "+AllTrim(SB1->B1_DESC),STR0038) // "Produto com estoque negativo"
						Help(" ",1,"SALDOINSUL")
						SC7->(DbSetOrder(nSavOrdSC7))
						Return .F.
					EndIf
					Exit
				EndIf
			Next nX
		Else
			For nX := 1 To Len(aHeader)
				cCampo :=  Trim(aHeader[nX][2])
				cES    := If(Subs(cCampo,1,2)="D1","E","S")
				cCampo := Subs(cCampo,3,len(cCampo)-2)
				
				If cCampo == "_QUANT" .AND. AT(cTipo,"CPI") == 0
					nQuant := aCols[n][nX]
				Endif
				If cCampo == "_QUANT"
					nQtdev := aCols[n][nX]
				Endif
				If (cCampo == "_VUNIT" .OR. cCampo == "_PRCVEN") .AND. AT(cTipo,"CPI")==0
					nPreco := aCols[n][nX]
				Endif
				If cCampo == "_IDENTB6"
					cIdentB6 := aCols[n][nX]
				Endif
			Next nX
		EndIf
		If cPaisLoc <> "BRA".AND.cTipo <> "C"
			If Round(nPreco * nQuant,SuperGetMV("MV_RNDLOC")) <> Round(aCols[n][nNBMVlr], SuperGetMV("MV_RNDLOC"))
				HELP(" ",1,"A100Valor")
				Return .F.
			Endif
		Endif
		For nX := 1 To Len(aHeader)
			cCampo :=  Trim(aHeader[nX][2])
			cES    := If(Subs(cCampo,1,2)="D1","E","S")
			cCampo := Subs(cCampo,3,len(cCampo)-2)
			If Empty(aCols[n][nX])
				
				If AT(cTipo,"CPI") == 0
					If cCampo == "_TOTAL" .OR.;
						cCampo == "_QUANT" .OR.;
						cCampo == "_VUNIT" .OR.;
						cCampo == "_PRCVEN"
						HELP(" ",1,"A100VZ")
						lRet := .F.
						Exit
					Endif
				Else
					If cCampo == "_TOTAL"
						HELP(" ",1,"A100VZ")
						lRet := .F.
						Exit
					Endif
				Endif
				If cCampo == "_COD" .AND. n == Len(aCols)
					Exit
				Endif
				If cTipo == "D" .AND. cModulo <> "FIS"
					If !(cPaisLoc $ "ARG|POR|EUA") //Lucas
						If cCampo == "_NFORI"
							HELP(" ",1,"A100NFORI")
							lRet := .F.
						EndIf
					Endif
					If (Rastro(cProduto,"S") .AND. cCampo == "_NUMLOTE") .OR. (Rastro(cProduto,"L") .AND. cCampo == "_LOTECTL")
						HELP(" ",1,"A100S/LOT")
						lRet := .F.
					Endif
				Endif
				If (!lConFrete2 .AND. !lConImp2) .AND. cTipo $ "CPI"
					If !(cPaisLoc $ "ARG|POR|EUA") //Lucas
						If cCampo == "_NFORI"
							HELP(" ",1,"A410COMPIP")
							lRet := .F.
						Endif
					EndIf
				Endif
				If cCampo == "_TES"   .OR.;
					cCampo == "_CF"
					HELP(" ",1,"A100VZ")
					lRet := .F.
					Exit
				Endif
			Endif
			
			// Verifica se OP esta encerrada e caso esteja mostra HELP
			If cCampo == "_OP" .AND.!Empty(aCols[n][nX])
				DbSelectArea("SC2")
				DbSetOrder(1)
				If DbSeek(xFilial("SC2")+aCols[n][nX]) .AND. !Empty(SC2->C2_DATRF)
					HELP(" ",1,"A100OPEND")
				Endif
			Endif
			If Trim(aHeader[nX][2]) == "D1_PEDIDO" .AND. !Empty(aCols[n][nX])
				DbSelectArea("SC7")
				If lConsLoja
					DbSetOrder(6)
					DbSeek(xFilial("SC7")+aCols[n][nPosCod]+Subs(cA100For,1,6)+cLoja+aCols[n][nX])
					If Eof() .OR. !C7_FILENT + C7_FORNECE + C7_LOJA = xFilial("SC7") + Subs(cA100For,1,6) + cLoja
						HELP(" ",1,"A100PC")
						lRet := .F.
						Exit
					Endif
				Else
					DbSetOrder(13)
					DbSeek(xFilial("SC7")+aCols[n][nPosCod]+Subs(cA100For,1,6)+aCols[n][nX])
					If Eof() .OR. !C7_FILENT + C7_FORNECE = xFilial("SC7") + Subs(cA100For,1,6)
						HELP(" ",1,"A100PC")
						lRet := .F.
						Exit
					Endif
				Endif
				
				If SC7->C7_FILENT <> xFilial("SC7")
					HELP(" ",1,"A100PC")
					lRet := .F.
					Exit
				Endif
			Endif
			nI := 9
			lTemTes := .F.
			If cCampo == "_TES"
				If n > 1
					For nI := (n-1) to 1 Step -1
						If !aCols[nI][Len(aCols[nI])]
							lTemTes :=.T.
							Exit
						Endif
					Next nI
					If lTemTes
						lRet := A100ValTES(aCols[n][nX],aCols[nI][nX],n)
					Endif
				Endif
				If n == 1 .OR. !lTemTes
					If cES == "E"
						lRet := If( Val(aCols[n][nX]) < 500 , .T. , .F. )
					Else
						lRet := If( Val(aCols[n][nX]) >= 500 , .T. , .F.)
					Endif
					If !lRet
						HELP(" ",1,"A100INVTES")
					Endif
				Endif
				
				If !lRet
					Exit
				Endif
			Endif
			Do Case
				Case cCampo == "_TES"
					cTes := aCols[n][nX]
				Case cCampo == "_COD"
					cCodProd := aCols[n][nX]
					If Empty(cCodProd)
						lVerSC7 := .F.
					Endif
					DbSelectArea("SB1")
					DbSeek(xFilial("SB1")+cCodProd)
					If cTipoNF == "E"
						cMargem := If(cTipo=="D",SB1->B1_PICMRET,SB1->B1_PICMENT)
						If !Empty(cMargem)
							lIcmsRet := If(cTipo == "D",(SA1->A1_TIPO $ SuperGetMV("MV_TPSOLCF")),.T.)
						EndIf
					Else
						cMargem := If(cTipo == "D",SB1->B1_PICMENT,SB1->B1_PICMRET)
						If !Empty(cMargem)
							lIcmsRet := If(cTipo == "D",.T.,(SA1->A1_TIPO $ SuperGetMV("MV_TPSOLCF")))
						EndIf
					Endif
				Case cCampo == "_VUNIT" .OR. cCampo == "_PRCVEN"
					nPrecoUnit := aCols[n][nX]
					
				Case Trim(aHeader[nx][2]) == "D1_PEDIDO"
					cNumPed := aCols[n][nX]
					If Empty(cNumPed)
						lVerSC7 := .F.
					Endif
				Case Trim(aHeader[nX][2]) == "D1_ITEMPC"
					cItemPed := aCols[n][nX]
					If Empty(cItemPed)
						lVerSC7 := .F.
					Endif
			EndCase
		Next nX
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Checa o saldo em estoque, quando complemento de Preco                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(cCodProd) .AND. !(cModulo == "FIS")
			If !Empty(cTes)
				DbSelectArea("SF4")
				DbSeek(xFilial("SF4")+cTes)
				
				DbSelectArea("SB2")
				DbSeek(xFilial("SB2")+cCodProd+cLocEnt)
				If !lConFrete2 .AND. !lConImp2 .AND.  (cTipo == "C" .AND. SB2->B2_QATU <= 0 .AND. SF4->F4_ESTOQUE == "S")
					HELP(" ",1,"A100NAOEST")
				Endif
			Endif
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se todos os campos foram encontrados ele verifica a cotacao          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lVerSC7 .AND. lRet .AND. !(cModulo=="FIS")
			DbSelectArea("SC7")
			DbSetOrder(1)
			DbSeek(xFilial("SC7")+cNumPed+cItemPed)
			If cCodProd <> C7_PRODUTO
				HELP(" ",1,"100PRDIFPC")
				lRet := .F.
			Elseif nPrecoUnit > 0 .AND. AllTrim(C7_ITEMSC) == "CT"
				DbSelectArea("SC8")
				DbSetOrder(3)
				DbSeek(xFilial("SC8")+SC7->C7_NUMSC+SC7->C7_PRODUTO+SA2->A2_COD+SA2->A2_LOJA)
				DbSetOrder(1)
				If Found() .AND. C8_AVISTA > 0
					DbSelectArea("SM2")
					Set SoftSeek On
					DbSeek(SC8->C8_DTVISTA)
					If !Found()
						dbSkip(-1)
					Endif
					nValaVista := SC8->C8_AVISTA/If( SM2->M2_MOEDA2>0,SM2->M2_MOEDA2,1 )
					DbSeek(dDemissao)
					If !Found()
						dbSkip(-1)
					Endif
					nValDigita := nPrecoUnit/If( SM2->M2_MOEDA2>0,SM2->M2_MOEDA2,1 )
					Set SoftSeek Off
					If nValaVista <> nValDigita
						HELP(" ",1,"MA100PRCOT")
						lRet := .F.
					Endif
				Endif
			Endif
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se Existe Lancamento no SB6 e valida a Quantidade Digitada  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SF4")
		DbSeek(xFilial("SF4")+cTes)
		If SF4->F4_PODER3 == "D" .AND. !(cModulo == "FIS")
			DbSelectArea("SB6")
			DbSetOrder(3)
			If !Empty(cIdentB6)
				DbSeek(xFilial("SB6")+cIdentB6+cCodProd+"R")
				nSaldo :=0
				nQtdLib:=0
				If !Eof()
					nQtd:=SB6->B6_SALDO
				Endif
				
				If nQtd > 0 .AND. Round(nQuant,aTam[2]) <= Round(nQtd ,aTam[2])
					lRet := .T.
				Else
					If lRecebto
						HELP(" ",1,"A100CLASTE")
					Else
						HELP(" ",1,"A100USARF4")
					Endif
					lRet := .F.
				Endif
			Else
				HELP(" ",1,"A100USARF4")
				lRet := .F.
			Endif
		Endif
		
		If cTipo = "D" .AND. lRet .AND. !Empty(cNfOri) .AND. !(cModulo=="FIS")
			DbSelectArea("SD1")
			DbSetOrder(1)
			DbSeek(xFilial("SD1")+cNfOri+cSerieOri+Substr(cA100For,1,6)+cLoja+cProduto)
			If !Eof() .AND. Empty(cItemOri)
				HELP(" ",1,"A410S/ITDE")
				lRet := .F.
			Endif
			If lRet
				While !Eof() .AND. xFilial("SD1")+cNfOri+cSerieOri+Substr(cA100For,1,6)+cLoja+cProduto ==;
					D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD
							
					If cItemOri <> D1_ITEM
						dbSkip()
						Loop
					Endif

              // Calcula o saldo se houve devolucao parcial
					aValor   := A410SNfOri( SD1->D1_FORNECE, SD1->D1_LOJA, SD1->D1_DOC, SD1->D1_SERIE, SD1->D1_ITEM, SD1->D1_COD,,, "SD1" )
					nSldQtd  := aValor[1]
					nSldQtd2 := ConvUm( SD1->D1_COD,nSldQtd,0,2)
					nSldLiq  := aValor[2]			
					nSldBru  := nSldLiq + A410Arred( nSldLiq * SD1->D1_VALDESC / ( SD1->D1_TOTAL - SD1->D1_VALDESC ), "C6_VALOR" )
					nSaldoD1 := nSldBru
					If nSldQtd <> 0
						nSaldoD1 := a410Arred(nSldBru/nSldQtd,"C6_PRCVEN")
					EndIf
								
					If DevZfranca(SD1->D1_COD)
						If nPreco <> (SD1->D1_TOTAL+SD1->D1_DESCZFR)/SD1->D1_QUANT
							HELP(" ",1,"A410UNIDIF")
							lRet := .F.
							Exit
						Endif
					Else
						If nPreco <> nSaldoD1
							HELP(" ",1,"A410UNIDIF")
							lRet := .F.
							Exit
						Endif
					Endif

					nQuantPed := 0
					For nZ := 1 to Len(aCols) 
					 	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Se a linha nao estiver deletada³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If !aCols[nZ][Len(aCols[nZ])]
							If aCols[nZ][nPosCod] == SD1->D1_COD .AND. aCols[nZ][nPosNf] == SD1->D1_DOC .AND. aCols[nZ][nPosSer] == SD1->D1_SERIE .AND. aCols[nZ][nPosItem] == SD1->D1_ITEM
								nQuantPed += aCols[nZ][nPosQtd]
							Endif
						EndIf	
					Next nZ
					If nQuantPed > (SD1->D1_QUANT - SD1->D1_QTDEDEV)
						If (SD1->D1_QUANT - SD1->D1_QTDEDEV - nQuantPed) = 0
							HELP(" ",1,"A100QDEV")
						Else
							cSaldo := SD1->D1_QUANT - SD1->D1_QTDEDEV - nQuantPed
							cSaldo := Str(cSaldo)
							HELP(" ",1,"A100DEVPAR",,cSaldo,4,1)
						Endif
						lRet := .F.
					Endif
					Exit
				End
			Endif
		Endif
		
		If !(cTipo $ "CPI") .AND. lIntegracao .AND. SF1->F1_IMPORT == "S" .AND. lRet
			If aCols[n][nPosQtd] <> 1 .AND. lRet
				HELP(" ",1,"QUANTIMP")
				lRet := .F.
			Endif
		Endif
		
		If lRet
			aColsNBM := {}
		Endif
		
		If nPosCod > 0 .AND. lRet .AND. SF4->F4_ESTOQUE == 'S'
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica a existˆncia do local para o produto ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lRet := A100Alert(Acols[n,nPosCod],cLocEnt)
			If lRet
				CriaSB2(Acols[n,nPosCod],cLocEnt)
			Endif
		Endif       
		If cES == "E"
			DbSelectArea("SD1")
		Else
			DbSelectArea("SD2")
		EndIf
	Endif
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Template acionando ponto de entrada           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (ExistTemplate("MT100LOK"))
	lRet := ExecTemplate("MT100LOK",.F.,.F.,{lRet})
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de Entrada Padrao                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (ExistBlock("MT100LOK"))
	lRet := ExecBlock("MT100LOK",.F.,.F.,{lRet})
EndIf

SC7->(DbSetOrder(nSavOrdSC7))

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³L920ULMES ºAutor  ³Vendas Clientes     º Data ³  26/04/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida a data de emissao da nota com o parametro MV_ULMES   º±±
±±º          ³                                                            º±±    
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ L920ULMES(ExpD1)             							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpD1 - Data de emissao                                    ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³LOJA920                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function L920ULMES( dDEmissao )
Local lRet := .T.

If dDEmissao <= If(FindFunction('MVUlmes'),MVUlmes(),SuperGetMV('MV_ULMES'))
   Help(" ",1,"MV_ULMES")
   lRet := .F.
EndIf

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa ³ LJ920VerEst ³ Autor ³ Vendas Clientes    ³ Data ³ 21/06/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Desc.    ³ Verifica se a somatório dos itens (repetido, PRODUTO+LOCAL)  º±±
±±º          ³ vai deixar o estoque negativo.                               º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LJ920VEREST()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LJ920VerEst()

Local aVerEstNeg := {}
Local nPos       := 0
Local nA   		 := 0
Local nTES 		 := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_TES" })
Local nProd 	 := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_COD" })
Local nQtde 	 := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_QUANT" })
Local nLocal 	 := aScan(aHeader, { |x| AllTrim(x[02]) == "D2_LOCAL" })
Local nQtdDisp 	 := 0
Local aArea 	 := GetArea()

If SuperGetMV("MV_ESTNEG") == "N" 
	For nA := 1 To Len(aCols)
		If aCols[nA,nQtde] > 0 .AND. ! Empty(aCols[nA,nProd]) .AND. ! Empty(aCols[nA,nTES]) .AND. ;
			! Empty(aCols[nA,nLocal]) .AND. ! aCols[nA,Len(aCols[nA])] // Nao estiver deletado !
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Possiciona no TES do produto ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SF4->(DbSetOrder(1))
			SF4->(DbSeek(xFilial("SF4") + aCols[nA,nTES]))
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Só verifico o estoque se o TES controlar estoque. ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SF4->F4_ESTOQUE == "S"
				If ( nPos := aScan(aVerEstNeg, { |x| x[01] + x[02] == aCols[nA,nProd] + aCols[nA,nLocal] }) ) == 0
					aAdd(aVerEstNeg, { aCols[nA,nProd], aCols[nA,nLocal], aCols[nA,nQtde] })
				Else
					aVerEstNeg[nPos,03] += aCols[nA,nQtde]
				EndIf
			EndIf
		EndIf
	Next nA
	For nA := 1 To Len(aVerEstNeg)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Possiciona no Saldo do produto no estoque ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SB1->(DbSetOrder(1))
		SB1->(DbSeek(xFilial("SB1") + aVerEstNeg[nA,01]))
		SB2->(DbSetOrder(1))
		SB2->(DbSeek(xFilial("SB2") + aVerEstNeg[nA,01] + aVerEstNeg[nA,02]))
		nQtdDisp := SaldoSB2()
		If Eof() .OR. nQtdDisp < aVerEstNeg[nA,03]
			Help(" ",1,"SALDOINSUL")
			MsgInfo(AllTrim(aVerEstNeg[nA,01]) + " - " + AllTrim(SB1->B1_DESC), STR0038) // "Produto com estoque negativo"
			Return .F.
		EndIf
	Next nA
EndIf

RestArea(aArea)
Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj920VlFormºAutor ³Vendas Clientes     º Data ³  16/04/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida a digitacao do formulario proprio. Nao permite que   º±±
±±º          ³o campo tenha conteudo em branco. O conteudo deverah ser    º±±
±±º          ³igual a "S" a empresa que esta fazendo a entrada da NF      º±±
±±º          ³emitira o proprio formulario ou "N" a empresa esta fazendo  º±±
±±º          ³a entrada do material com a nota de quem remeteu o material º±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Lj920VlForm(ExpC1)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Campo "Formul.Proprio ?"              			  ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Lj920VlForm( cFormul )
Local lRet := .T. 		// Retorno da funcao. Validacao do campo "Formul.Proprio ?" na saida de materiais

If Empty( cFormul )
	MsgStop( STR0044 ) // "Este campo não pode ficar em branco. Informar se o formulário é próprio 'S' ou não 'N'"
	lRet := .F.
Endif

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Lj920RecOriºAutor ³Vendas Clientes     º Data ³  19/05/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Traz o registro original da nota de devolucao para calculos º±±
±±º          ³de impostos                                                 º±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Lj920RecOri(ExpN1,ExpN2,ExpN3,ExpL4)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Numero da nota fiscal original                     ³±±
±±³          ³ ExpC2 - Numero de serie original                           ³±±
±±³          ³ ExpC3 - Item original                                      ³±±
±±³          ³ ExpC4 - Codigo do produto                                  ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj920RecOri( cNfOri, cSerieOri, cItemOri, cCodPrd )
Local nRecSD1 := 0
Local aArea   := GetArea()                                     

cNfOri := PadR(cNfOri,TamSX3("D1_DOC")[1])

SD1->(DbSetOrder(1))
If SD1->(DbSeek( 	xFilial("SD1") 	+ cNfOri 	+ cSerieOri + ca920cli + ;
					cLoja 			+ cCodPrd 	+ cItemOri ) )
	nRecSD1 := SD1->(Recno())
Endif	                

RestArea(aArea)
Return(nRecSD1)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³AjustHeade³ Autor ³ Vendas Clientes       ³ Data ³ 26/01/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ implementa tratamento no aHeader para modificar validação  ³±±
±±³          ³ de alguns campos                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ AjustHeade(ExpA1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Vetor do tipo aHeader para tratamento              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Loja920	 											      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustHeade(aHeader)

Local nI			:= len(acols)					// Contador para o laco que le o aCols
Local cX3_Campo		:= ""							// Conteudo do elemento "Nome do campo" no aHeader
Local cx3Valid		:= ""							// Modifica a validação do elemento do aHeader (quando necessario)

For nI := 1 to len(aHeader)

	cX3_Campo	:= Alltrim( aHeader[nI][2] )
	cx3Valid	:= aHeader[nI][6]
				
	If PadR(cX3_Campo,10) == "D2_COD    "
		cX3Valid:="VALIDCOD()"
	ElseIf PadR(cX3_Campo,10) == "D2_QUANT  "
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Informar o valor da memoria para campo D2_Quant              ³
		//³que é o valor atual uma vez  que o acols mantem o valor anterior       ³
		//³ja digitado enquanto se esta alterando o valor no acols. Somente quando³
		//³saimos do campo no acols que o mesmo é atualizado                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cX3Valid:="VALIDQUANT(M->D2_QUANT)"
	ElseIf PadR(cX3_Campo,10) == "D2_TES    "
		cX3Valid:="VALIDTES()"
	ElseIf PadR(cX3_Campo,10) == "D2_DESC   "
		cX3Valid:="VALDESCON()"
	ElseIf PadR(cX3_Campo,10) == "D2_DESCON "
		cX3Valid:="VALDESCON()"
	ElseIf PadR(cX3_Campo,10) == "D2_PRCVEN "
		cX3Valid:="VALIDPRECO()"
	ElseIf PadR(cX3_Campo,10) == "D2_BASEICM"
		cX3Valid:="VALIDBICM()"
	ElseIf PadR(cX3_Campo,10) == "D2_TOTAL  "
		cX3Valid:="VALIDTOTAL()"
	ElseIf PadR(cX3_Campo,10) == "D2_VALICM "
		cX3Valid:="VALIDBICM()"
	ElseIf PadR(cX3_Campo,10) == "D2_BASEIPI"
		cX3Valid:="VALIDBICM()"
	ElseIf PadR(cX3_Campo,10) == "D2_VALIPI "
		cX3Valid:="VALIDBICM()"
	ElseIf PadR(cX3_Campo,10) == "D2_IPI    "
		cX3Valid:="VALIDBICM()"
	Endif
	
	aHeader[nI][6] := cx3Valid
	
Next

Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³Lj920valSAx³ Autor ³ Vendas Clientes       ³ Data ³ 08/07/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida se os registros do SA1 e SA2 estão bloquados         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Lj920valSAx												   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Tipo da Operação 					               ³±±
±±³			 ³ ExpA2 = Codigo do cliente 					               ³±±
±±³			 ³ ExpA3 = Codigo do fornecedor					               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Loja920	 											       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Lj920valSAx(cTipo,cA920CLi,cA100For)

Local lRet			:= .T.         	// Retorno da função 
Local aArea       := GetArea()		// Guarda a area em uso 	
Local cAlias		:= ""				// Recebe o Alias dependendo do cTipo 

DEFAULT cTipo		:= ""				// Recebe o Tipo da operação 
DEFAULT cA920CLi	:= ""				// Codigo do Cliente
DEFAULT cA100For	:= ""				// Codigo do fornecedor

cA920CLi := PadR(cA920CLi,TamSX3("A1_COD")[1])
cA100For := PadR(cA100For,TamSX3("A2_COD")[1])

If cTipo $ "DB"
   cAlias := "SA2"
Else
   cAlias := "SA1"
EndIf

If cAlias == "SA1"
	lRet := ExistCpo("SA1",cA920CLi+cLoja)  
Else 
	lRet := ExistCpo("SA2",cA100For+cLoja) 
EndIf	

RestArea( aArea )                      

Return(lRet)  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³Lj920Rod   ³ Autor ³ Vendas Clientes       ³ Data ³ 13/10/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Executa a funcao A100Rodape do programa mata100a passando   ³±±
±±³          ³ todos os parametros, mesmo NIL                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Lj920Rod 												   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Loja920	 											       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Lj920Rod()

Local lRet := .T.

	lRet := A100Rodape(	.F., 	NIL, 	NIL, 	NIL, ;
							NIL, 	NIL,	NIL,	.T.)

Return (lRet)   



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LJ920Monta³ Autor ³ Vendas Clientes       ³ Data ³14/09/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa para montar tela de visualizacao das notas fiscais³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LJ920Monta(ExpN1,ExpC1,ExpB1,ExpB2,ExpA1,ExpC2,ExpB3)      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Tipo da Operação 		                          ³±±
±±³			 ³ ExpC1 = Chave para posicionamento do registro              ³±±
±±³			 ³ ExpB1 = Chave para selecionar os registros do aCols		  ³±±
±±³			 ³ ExpB2 = Seleciona dentre os regs. que atendem o bSeekWhile.³±±
±±³			 ³ ExpA1 = Campos que nao devem aparecer no aCols		      ³±±
±±³			 ³ ExpC2 = Query a ser usada na aFillGetdados    			  ³±±
±±³			 ³ ExpB3 = Bloco que chama a validação do elemento do aHeader ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ LOJA920                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LJ920Monta(nOpcx		, cSeekKey	, bSeekWhile	, bSeekFor		,;
							aNoFields	, cQuery	, bAfterHeader	, aCopyHeadr	,;
							aCopyCols	)

Local oDlg									// Objeto dialog com os dados da Nota de Saida de Mercadorias
Local oPanelCab								// Objeto do tipo tPanel posicionado no cabecalho da tela
Local oPanelCen             				// Objeto do tipo tPanel posicionado no centro da tela
Local lR5		:= GetRpoRelease("R5")		// Indica se o release e 11.5
Local aSizeAut 	:= MsAdvSize()				// Tamanho da tela
Local aObjects 	:={}						// Posicao da Tela
Local aInfo  	:={}						// Posicao da Tela
Local aPosObj 	:={}						// Posicao da Tela
Local lLj920Exc := ExistBlock("LJ920EXC")	// verifica se existe o ponto de entrada LJ920EXC

Default aCopyHeadr	:= {}
Default aCopyCols	:= {}
					
//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Release 11.5³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ	
If lR5	

	// Calcula as posicoes da tela
	aObjects := {}
	AADD(aObjects,{100,100,.T.,.T.})
	AADD(aObjects,{315,300,.T.,.T.})
	AADD(aObjects,{050,050,.T.,.T.})

	aInfo 	:= {aSizeAut[1],aSizeAut[2],aSizeAut[3],aSizeAut[4],3,3}
	aPosObj := MsObjSize(aInfo,aObjects,.T.)        
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exibe Nota Fiscal								  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	// Nota de Saida de Mercadorias
	DEFINE MSDIALOG oDlg TITLE STR0009 From aSizeAut[1],aSizeAut[1] To aSizeAut[6],aSizeAut[5] of oMainWnd PIXEL
	
	@ aPosObj[1,1],aPosObj[1,2] TO aPosObj[1,3],aPosObj[1,4] LABEL "" OF oDlg  PIXEL
	
	@ 6, 010 SAY STR0010 		SIZE 15, 8 OF oDlg PIXEL // Tipo
	@ 6, 040 MSGET cTipo		SIZE 9, 10 OF oDlg PIXEL WHEN (.F.)
	
	@ 6, 070 SAY STR0011 		SIZE 30, 7 OF oDlg PIXEL // Nota Fiscal
	@ 6, 105 MSGET cNFiscal		SIZE 25,10 OF oDlg PIXEL WHEN (.F.) VALID CHECKSX3("F2_DOC")
	
	@ 6, 150 SAY STR0012		SIZE 15, 7 OF oDlg PIXEL // S‚rie
	@ 6, 170 MSGET cSerie		SIZE 15,10 OF oDlg PIXEL WHEN (.F.)
	
	@ 6, 215 SAY STR0013 		SIZE 28,12 OF oDlg PIXEL // Emiss„o
	@ 6, 255 MSGET dDEmissao	SIZE 48,10 OF oDlg PIXEL WHEN (.F.)	
	
	If cTipo $ "DB"
		 @ 21, 010 SAY STR0014 SIZE 30, 7 OF oDlg PIXEL // Fornecedor
	Else
		 @ 21, 010 SAY STR0015 SIZE 30, 7 OF oDlg PIXEL // Cliente
	Endif
	
	@ 21, 040 MSGET ca920cli	SIZE 92,10 OF oDlg PIXEL WHEN (.F.)
	@ 21, 135 MSGET cLoja		SIZE 14,10 OF oDlg PIXEL WHEN (.F.)
	
	@ 21, 215 SAY   STR0016 	SIZE 50,15 OF oDlg PIXEL // Tipo de Documento
	@ 21, 255 MSGET cEspecie	SIZE 40,10 OF oDlg PIXEL WHEN (.F.)
	
	If cTipo$"DB"
		DbSelectArea("SA2")
		cAliasAtu := "SA2"
	Else
		DbSelectArea("SA1")
		cAliasAtu := "SA1"
	Endif
	DbSeek(xFilial(cAliasAtu)+SubStr(ca920cli,1,Len(SA1->A1_COD))+cLoja)
	
	@ aPosObj[3,1],aPosObj[3,2] TO aPosObj[3,3],aPosObj[3,4] LABEL "" OF oDlg  PIXEL
	
	If cTipo$'DB'
		cTit := STR0017 //Fornecedor:
	Else
		cTit := STR0018 //Cliente:
	EndIf	
	@ aPosObj[3,1]+10,010 SAY cTit+If(cTipo$'DB',Rtrim(SA2->A2_NOME),Rtrim(SA1->A1_NOME)) SIZE 150,7 OF oDlg PIXEL
	
	@ aPosObj[3,1]+10,200 SAY STR0019 SIZE 45,7 OF oDlg PIXEL //"Total da Nota"
	@ aPosObj[3,1]+10,245 MSGET nTotNot PICTURE "@E 999,999,999,999.99" SIZE 55,10 OF oDlg PIXEL RIGHT WHEN (.F.)
	
	FillGetDados	( nOpcx, "SD2"  , 3    , cSeekKey  , ;
					bSeekWhile, bSeekFor ,aNoFields, /*aYesFields*/ ,; 
					/*lOnlyYes*/, cQuery ,/*bMontCols*/, /*lEmpty*/,;
					/*aHeaderAux*/, /*aColsAux*/, /*bAfterCols*/, /*bBeforeCols*/ , bAfterHeader )
	
	oGet := MSGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],nOpcx,"LJ920LinOk","A100TudOk" ,"",.F.,,,,IF (SuperGetMV("MV_NUMITEN")>0, SuperGetMV("MV_NUMITEN"),99))
	
Else

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exibe Nota Fiscal								  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	// Nota de Saida de Mercadorias
	DEFINE MSDIALOG oDlg TITLE STR0009 From 9,0 To 28,80 OF oMainWnd
	
	@ 11, 005 TO 48, 470 LABEL "" OF oDlg  PIXEL
	
	@ 18, 010 SAY STR0010 SIZE 15, 8 OF oDlg PIXEL // Tipo
	@ 18, 040 MSGET cTipo				SIZE 9, 10 OF oDlg PIXEL WHEN (.F.)
	@ 18, 070 SAY STR0011 SIZE 30, 7 OF oDlg PIXEL // Nota Fiscal
	@ 18, 105 MSGET cNFiscal			SIZE 25,10 OF oDlg PIXEL WHEN (.F.) VALID CHECKSX3("F2_DOC")
	@ 18, 150 SAY STR0012	SIZE 15, 7 OF oDlg PIXEL // S‚rie
	@ 18, 170 MSGET cSerie					SIZE 15,10 OF oDlg PIXEL WHEN (.F.)
	@ 18, 215 SAY STR0013 	SIZE 20, 7 OF oDlg PIXEL // Emiss„o
	@ 18, 240 MSGET dDEmissao			 	SIZE 40,10 OF oDlg PIXEL WHEN (.F.)
	If cTipo $ "DB"
		 @ 33, 010 SAY STR0014 SIZE 30, 7 OF oDlg PIXEL // Fornecedor
	Else
		 @ 33, 010 SAY STR0015 SIZE 30, 7 OF oDlg PIXEL // Cliente
	Endif
	@ 33, 040 MSGET ca920cli	SIZE 92,10 OF oDlg PIXEL WHEN (.F.)
	@ 33, 135 MSGET cLoja		SIZE 14,10 OF oDlg PIXEL WHEN (.F.)
	@ 33, 190 SAY   STR0016 	SIZE 50, 7 OF oDlg PIXEL // Tipo de Documento
	@ 33, 240 MSGET cEspecie	SIZE 40,10 OF oDlg PIXEL WHEN (.F.)
	
	If cTipo$"DB"
		DbSelectArea("SA2")
		cAliasAtu := "SA2"
	Else
		DbSelectArea("SA1")
		cAliasAtu := "SA1"
	Endif
	DbSeek(xFilial(cAliasAtu)+SubStr(ca920cli,1,Len(SA1->A1_COD))+cLoja)
	@ 217, 005 TO 265, 470 LABEL "" OF oDlg  PIXEL
	
	If cTipo$'DB'
		cTit := STR0017 //Fornecedor:
	Else
		cTit := STR0018 //Cliente:
	EndIf
	@ 230,010 SAY cTit+If(cTipo$'DB',Rtrim(SA2->A2_NOME),Rtrim(SA1->A1_NOME)) SIZE 150,7 OF oDlg PIXEL
	@ 230,200 SAY STR0019 SIZE 45,7 OF oDlg PIXEL //"Total da Nota"
	@ 230,250 MSGET nTotNot PICTURE "@E 999,999,999,999.99" SIZE 50,10 OF oDlg PIXEL RIGHT WHEN (.F.)
	
	FillGetDados(	nOpcx			, "SD2"			, 3				, cSeekKey			,;
					bSeekWhile		, bSeekFor 		,aNoFields		, /*aYesFields*/ 	,; 
					/*lOnlyYes*/	, cQuery 		,/*bMontCols*/	, /*lEmpty*/		,;
					/*aHeaderAux*/	, /*aColsAux*/	, /*bAfterCols*/, /*bBeforeCols*/ 	, bAfterHeader )
	
	oGet := MSGetDados():New(50,5,215,470,nOpcx,"LJ920LinOk","A100TudOk" ,"",.F.,,,,IF (SuperGetMV("MV_NUMITEN")>0, SuperGetMV("MV_NUMITEN"),99))
	
EndIf          

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nopca:=1,If(Lj920Rod(),oDlg:End(),nopca:=0)},{||oDlg:End()})

//clonamos aHeader e aCols, pois eles deverao ser passados como parametro no ponto de entrada
aCopyHeadr:= Aclone(aHeader)
aCopyCols := Aclone(aCols)

Return Nil
