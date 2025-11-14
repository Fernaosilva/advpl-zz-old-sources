#INCLUDE "PLSR441.CH" 
#INCLUDE "PROTHEUS.CH"

/*эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддддд©╠╠                                                   
╠╠ЁFUNCAO    Ё PLSR441  Ё Autor Ё Sueli C. Santos       Ё Data Ё 19/09/2008 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Registro de Contratos e Contraprestacoes Emitidas/Recebidas  Ё╠╠
╠╠Ё          Ё	/Canceladas                                                 Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё SIGAPLS                                                      Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/
FUNCTION PLSR441()

	Local oReport

	If FindFunction("TRepInUse") .And. TRepInUse()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁInterface de impressao                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		oReport := ReportDef()
		oReport:PrintDialog()
	Else
		MsgAlert(STR0041)
	EndIf

Return

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддд-ддбдддддддбдддддддддддддддддддддбддддддбддддд--ддддд©╠╠╠
╠╠ЁFuncao    ЁReportDef Ё Autor ЁSueli C. Santos      Ё Data Ё 19/09/2008 Ё╠╠╠
╠╠цддддддддддеддддддддд-адддддддадддддддддддддддддддддаддддддаддддддд--ддд╢╠╠╠
╠╠ЁDescricao Ё Livro I ANS - Registros de contraprestacoes Emitidas       Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁSintaxe   Ё PLSR441()                                                  Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Uso      Ё SIGAPLS                                                    Ё╠╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ */

Static Function ReportDef()

	Local oReport
	Local oLIVRO1, oNatureza, oEncerramento,oOcorrencias
	Local oTotal1,oTotal2,oTotal3,oTotal4,oTotal5,oTotal6,oTotal7,oTotCanc,oTotEnc
	Local oBreak, oBreak2, oBreak3
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁCriacao do componente de impressao                                      Ё
//Ё                                                                        Ё
//ЁTReport():New                                                           Ё
//ЁExpC1 : Nome do relatorio                                               Ё
//ЁExpC2 : Titulo                                                          Ё
//ЁExpC3 : Pergunte                                                        Ё
//ЁExpB4 : Bloco de codigo que sera executado na confirmacao da impressao  Ё
//ЁExpC5 : Descricao                                                       Ё
//Ё                                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

	oReport := TReport():New("PLSR441",STR0001,"PLR441",{|oReport| ReportPrint(oReport,oLivro1,oTotal1,oTotal2,oTotal3,oTotal4,oTotal5,oTotal6,oTotal7,oTotCanc,oTotEnc)},STR0002)
	oReport:SetTotalInLine(.F.)
	oReport:SetLandscape()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria novo SX1...						                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	AjustaSX1()
	Pergunte(oReport:uParam,.F.)

	oLivro1 := TRSection():New(oReport,STR0002,{"TRB"},{STR0005},/*Campos do SX3*/,/*Campos do SIX*/)
	oLivro1:SetTotalInLine(.F.)
	oLivro1:SetHeaderBreak(.T.)
	oLivro1:SetLineBreak(.T.)

	TRCell():New(oLivro1,"SEQ"      ,     ,STR0004,"@E 9999"			        ,04,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oLivro1,"TITULO"   ,"SE1",STR0005,"@R XXX-XXXXXXXXX"     	    ,14,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oLivro1,"DOC"      ,"BBT",STR0006, /*Picture*/                 ,18,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oLivro1,"EMISSAO"  ,"SE1",STR0007,PesqPict("SE1","E1_EMISSAO") ,10,/*lPixel*/,/*{|| code-block de impressao }*/) //"Produto"
	TRCell():New(oLivro1,"VENCTO"   ,"SE1",STR0008,PesqPict("SE1","E1_VENCTO")  ,10,/*lPixel*/,/*{|| code-block de impressao }*/) //"NCM"
	TRCell():New(oLivro1,"CONTRATO" ,"BA1",STR0009, /*Picture*/			        ,20,/*lPixel*/,/*{|| code-block de impressao }*/) //"Zona Franca"
	TRCell():New(oLivro1,"INICIO"   ,"BA1",STR0010,/*Picture*/				    ,10,/*lPixel*/,/*{|| code-block de impressao }*/) //"Aliquota"
	TRCell():New(oLivro1,"TERMINO"  ,"BA1",STR0011,/*Picture*/				    ,10,/*lPixel*/,/*{|| code-block de impressao }*/)
	//TRCell():New(oLivro1,"DTCANC"   ,     ,STR0012,/*Picture*/				    ,08,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oLivro1,"NATUREZA" ,"BI3",STR0013,/*Picture*/				    ,01,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oLivro1,"COB" 		 ,"BI3",STR0014,/*Picture*/	                ,03,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oLivro1,"CNPJPR"   ,"BA0",STR0015,/*Picture*/				    ,20,/*lPixel*/,/*{|| code-block de impressao }*/) //"Documento"
	TRCell():New(oLivro1,"NOMEPR"   ,"BA1",STR0016,/*Picture*/				    ,34,/*lPixel*/,/*{|| code-block de impressao }*/) //"Documento"
	TRCell():New(oLivro1,"CNPJDEP"  ,"BA1",STR0017,/*Picture*/				    ,20,/*lPixel*/,/*{|| code-block de impressao }*/) //"Documento"
	TRCell():New(oLivro1,"NOMEDEP"  ,"BA1",STR0018,/*Picture*/				    ,35,/*lPixel*/,/*{|| code-block de impressao }*/) //"Documento"
	TRCell():New(oLivro1,"VALOR"    ,"SE1",STR0019,"@E 9,999,999,999.99"		,14,/*lPixel*/,/*{|| code-block de impressao }*/) //"Serie"
	TRCell():New(oLivro1,"JUROS"    ,"SE1",STR0020,"@E 9,999,999,999.99"        ,14,/*lPixel*/,/*{|| code-block de impressao }*/) //"Emissao"
	TRCell():New(oLivro1,"CUSTO"    ,"SE1",STR0021,"@E 9,999,999,999.99"        ,16,/*lPixel*/,/*{|| code-block de impressao }*/) //"Cliente/Fornecedor"
	TRCell():New(oLivro1,"RECEB"    ,"SE1",STR0047,"@E 9,999,999,999.99"        ,16,/*lPixel*/,/*{|| code-block de impressao }*/) //"TМtulos Recebidos"
	TRCell():New(oLivro1,"CANCEL"   ,"SE1",STR0048,"@E 9,999,999,999.99"        ,16,/*lPixel*/,/*{|| code-block de impressao }*/) //"TМtulos Cancelados"	
	TRCell():New(oLivro1,"VLRTOT"   ,"SE1",STR0022,"@E 9,999,999,999.99"        ,16,/*lPixel*/,/*{|| code-block de impressao }*/) //"Cliente/Fornecedor"

	////////TRCell():New(oLivro1,"NCANC"    ,     ,STR0028,"@E 9999"			        ,04,/*lPixel*/,/*{|| code-block de impressao }*/) //"Total Cancelado "

	oReport:Section(1):Cell("VALOR"):SetHeaderAlign("RIGHT")
	oReport:Section(1):Cell("JUROS"):SetHeaderAlign("RIGHT")
	oReport:Section(1):Cell("CUSTO"):SetHeaderAlign("RIGHT")
	oReport:Section(1):Cell("RECEB"):SetHeaderAlign("RIGHT")
	oReport:Section(1):Cell("CANCEL"):SetHeaderAlign("RIGHT")
	oReport:Section(1):Cell("VLRTOT"):SetHeaderAlign("RIGHT")

//Totalizadores 
	oLivro1:SetTotalText(" ")
	//oTotal1:= TRFunction():New(oLivro1:Cell("SEQ")  ,Nil,"SUM"  ,/*oBreak1*/,,"@E 9999",/*uFormula*/,.F.,.F.)
	oTotal2:= TRFunction():New(oLivro1:Cell("VALOR")  ,Nil,"SUM"  ,/*oBreak1*/,,"@E 999,999,999.99",/*uFormula*/,.F.,.F.)
	oTotal3:= TRFunction():New(oLivro1:Cell("JUROS")  ,Nil,"SUM"  ,/*oBreak1*/,,"@E 999,999,999.99",/*uFormula*/,.F.,.F.)
	oTotal4:= TRFunction():New(oLivro1:Cell("CUSTO")  ,Nil,"SUM"  ,/*oBreak1*/,,"@E 999,999,999.99",/*uFormula*/,.F.,.F.)
	oTotal6:= TRFunction():New(oLivro1:Cell("RECEB")  ,Nil,"SUM"  ,/*oBreak1*/,,"@E 999,999,999.99",/*uFormula*/,.F.,.F.)	
	oTotal7:= TRFunction():New(oLivro1:Cell("CANCEL") ,Nil,"SUM"  ,/*oBreak1*/,,"@E 999,999,999.99",/*uFormula*/,.F.,.F.)	
	oTotal5:= TRFunction():New(oLivro1:Cell("VLRTOT") ,Nil,"SUM"  ,/*oBreak1*/,,"@E 999,999,999.99",/*uFormula*/,.F.,.F.)
	////oTotCanc:= TRFunction():New(oLivro1:Cell("NCANC"),Nil,"SUM",/*oBreak1*/,,"@E 999,999,999.99",/*uFormula*/,.F.,.F.)
// oTotCanc:= TRFunction():New(oLivro1:Cell("DTCANC"),Nil,"SUM",/*oBreak1*/,,"@E 999,999,999.99",/*uFormula*/,.F.,.F.)
      
	oEncerramento := TRSection():New(oReport,,{"TRB"},,/*Campos do SX3*/,/*Campos do SIX*/)
	TRCell():New(oEncerramento,"CONREG" ,"TRB"," ", ,500 ,/*lPixel*/,/*{|| code-block de impressao }*/)

	oOcorrencias:= TRSection():New(oReport,,{"TRB"},/*{Array com as ordens do relatСrio}*/,/*Campos do SX3*/,/*Campos do SIX*/)
	TRCell():New(oOcorrencias,"DESC" ,"TRB"	,STR0040,/*Picture*/,500,/*lPixel*/,/*{||  }*/)
	
	oTotCan:= TRSection():New(oReport,,{"TRB"},,/*Campos do SX3*/,/*Campos do SIX*/)
	oTotCan:SetTotalInLine(.F.)
	oTotCan:SetHeaderBreak(.T.)
	oTotCan:SetLineBreak(.T.)

	TRCell():New(oTotCan,"TPCANC" ,,STR0048,"@E 9999",04,/*lPixel*/, /*Campos do SIX*/ ) // "Total Cancelados"	

Return(oReport)

/*эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддбдддддддбдддддддддддддддддддддбддддддбддд--дддддд©╠╠
╠╠ЁPrograma  ЁReportPrintЁ Autor ЁSueli C. Santos      Ё Data Ё19/09/2008 Ё╠╠
╠╠цддддддддддедддддддддддадддддддадддддддддддддддддддддаддддддаддддд--дддд╢╠╠
╠╠ЁDescri┤┘o ЁA funcao estatica ReportDef devera ser criada para todos os Ё╠╠
╠╠Ё          Ёrelatorios que poderao ser agendados pelo usuario.          Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁExpO1: Objeto Report do RelatСrio                           Ё╠╠
╠╠цддддддддддедддддддддддддддбдддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё   DATA   Ё Programador   ЁManutencao efetuada                         Ё╠╠
╠╠цддддддддддедддддддддддддддедддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё          Ё               Ё                                            Ё╠╠
╠╠юддддддддддадддддддддддддддадддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ*/
Static Function ReportPrint(oReport,oLivro1,oTotal1,oTotal2,oTotal3,oTotal4,oTotal5,oTotal6,oTotal7,oTotCan,oTotEnc)

	Local oBreak, oBreak2
	Local oEncerramento	:= oReport:Section(2)
	Local oOcorrencias	:= oReport:Section(3)
	Local oTotCan	    := oReport:Section(4)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	Local nSeq     := 1
	Local cNumCon
	Local cNumSeq
	Local cNumTit
	Local dEmissao
	Local cUsrPri
	Local cUsrDep
	Local cCPFP
	Local cCPFD
	Local dIniCon
	Local dTerCon
	Local cNaturez
	Local cCobert
	Local dCanc
	Local dVencto
	Local cCodUsu
	Local cNomeDep
	Local cNomeUsu
	
	Local nValor   := 0
	Local nJuros   := 0
	Local nReceb   := 0
	Local nCancel  := 0	
	Local nVlrTot  := 0
	Local nCusto   := 0
	Local nCanc    := 0
	Local nLinha   := 0
	Local aLog 		:= {}
	Local aStru
	Local aFicha
	Local nTmp
	Local cTmp 		:=""
	Local cOrder
	Local lPrima  	:= .T.
	Local lPriFat 	:= .F.
	Local i := 0
	Local nLog
	Local cLog
	Local cTexto
	Local dDatDe	:= fCalcDat(MV_PAR01,MV_PAR02,1)
	Local dDatAte	:= fCalcDat(MV_PAR01,MV_PAR02,2)
	Local nFlag     := 0

	Private cNroLvr     	:= "0001"
	Private cDesc1          := STR0001
	Private cSigaadv 		:= Upper(AllTrim(GetPvProfString( GetEnvServer(), "StartPath", "", GetADV97() )))

	If Empty(MV_PAR01) .OR. Empty(MV_PAR02)
		MsgAlert(STR0042,STR0046) //"O perМodo deve ser determinado."//"AtenГЦo"
		Return()
	EndIf
	If Empty(MV_PAR03)
		MsgAlert(STR0043,STR0046) //"Operadora deve ser informada."//"AtenГЦo"
		Return()
	EndIf
	If Empty(MV_PAR04+MV_PAR05)
		MsgAlert(STR0044,STR0046) //"Parametros de Empresa devem ser informados."//"AtenГЦo"
		Return()
	EndIf
	If Empty(MV_PAR10)
		MsgAlert(STR0045,STR0046) //"Parametro de Motivo de Baixa deve ser informado."//"AtenГЦo"
		Return()
	EndIf

	Do Case
	Case mv_par08 == 1 // Imprime somente Livro
		lLivro := .T.
		lLog   := .F.
	Case mv_par08 == 2 // Imprime somente log de ocorrencias
		lLivro := .F.
		lLog   := .T.
	Otherwise // Imprime ambos
		lLivro := .T.
		lLog   := .T.
	EndCase

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Seleciona indices                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	BI3->(DbSetOrder(1)) // Produto Saude
	BA3->(DBSetOrder(1)) // Familia
	BQU->(DbSetOrder(1)) // Bloqueio Sub-Contrato
	BG1->(DbSetOrder(1)) // Bloqueio Familia
	BG3->(DbSetOrder(1)) // Bloqueio Usuario
	BG9->(DbSetOrder(1)) // Grupo Empresa
	BM1->(DbSetOrder(4)) // Composicao da Cobranca
	BA1->(DBSetOrder(2)) // Usuario
	BT5->(DbSetOrder(1)) // Contrato
	BQC->(DbSetOrder(1)) // Sub-Contrato
	SA1->(DbSetOrder(1)) // Cliente
	BII->(DbSetOrder(1)) // Natureza
	SI6->(DbSetOrder(1)) // Cobertura
	BA0->(DbSetOrder(1)) // Operadora
	BBT->(DbSetOrder(7)) // Informacoes do PLS no Titulo
	BQB->(DbSetOrder(1)) // Versoes dos Contratos
	BA0->(DbSetOrder(1)) // Operadora
	SE5->(DbSetOrder(7)) // Movimento bancario

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona Operadora...					                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	BA0->(DbSeek(xFilial("BA0")+mv_par03))
                              
//зддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁTransforma parametros Range em expressao SQL   Ё
//юддддддддддддддддддддддддддддддддддддддддддддддды
	MakeSqlExpr(oReport:uParam)
//здддддддддддддддддддддддддддддддддддддддддддддд©
//ЁQuery do relatСrio da secao 1                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддды
	oReport:Section(1):BeginQuery()

	cAliasSE1	:= GetNextAlias()
	cOrder		:= "%E1_FILIAL , E1_PREFIXO , E1_NUM , E1_PARCELA , E1_TIPO%"

	If MV_PAR09 == 1
// Registros Emitidos
		BeginSql Alias cAliasSE1
		
			SELECT E1_FILIAL, E1_PREFIXO, E1_NUM   , E1_PARCELA, E1_CODINT, E1_CODEMP, E1_MATRIC,
			E1_EMISSAO, E1_VENCTO, E1_VALOR  , E1_BAIXA , E1_TIPO  , E1_CLIENTE, E1_LOJA,
			E1_JUROS , E1_TIPREG , E1_CONEMP, E1_VERCON, E1_SUBCON, E1_VERSUB
			FROM %table:SE1% SE1

			WHERE E1_FILIAL = %xFilial:SE1%
			AND E1_CODINT  =  %Exp:mv_par03%
			AND E1_CODEMP  >= %Exp:mv_par04%
			AND E1_CODEMP  <= %Exp:mv_par05%
			AND E1_EMISSAO >= %Exp:Dtos(dDatDe)%
			AND E1_EMISSAO <= %Exp:Dtos(dDatAte)%
			AND SE1.%NotDel%
			  
			ORDER BY %Exp:cOrder%
	  
		EndSql

	ElseIf MV_PAR09 == 2
// Registros Recebidos
		BeginSql Alias cAliasSE1
		
			SELECT E1_FILIAL, E1_PREFIXO, E1_NUM   , E1_PARCELA, E1_CODINT, E1_CODEMP, E1_MATRIC,
			E1_EMISSAO, E1_VENCTO, E1_VALOR  , E1_BAIXA , E1_TIPO  , E1_CLIENTE, E1_LOJA,
			E1_JUROS , E1_TIPREG , E1_CONEMP, E1_VERCON, E1_SUBCON, E1_VERSUB
			FROM %table:SE1% SE1

			WHERE E1_FILIAL = %xFilial:SE1%
			AND E1_CODINT  =  %Exp:mv_par03%
			AND E1_CODEMP  >= %Exp:mv_par04%
			AND E1_CODEMP  <= %Exp:mv_par05%
			AND E1_BAIXA >= %Exp:Dtos(dDatDe)% AND E1_BAIXA <= %Exp:Dtos(dDatAte)%
			AND SE1.%NotDel%
			  
			ORDER BY %Exp:cOrder%
	  
		EndSql

	Else
// Registros Cancelados	
		BeginSql Alias cAliasSE1
		
			SELECT E1_FILIAL, E1_PREFIXO, E1_NUM   , E1_PARCELA, E1_CODINT, E1_CODEMP, E1_MATRIC,
			E1_EMISSAO, E1_VENCTO, E1_VALOR  , E1_BAIXA , E1_TIPO  , E1_CLIENTE, E1_LOJA,
			E1_JUROS , E1_TIPREG , E1_CONEMP, E1_VERCON, E1_SUBCON, E1_VERSUB
			FROM %table:SE1% SE1

			WHERE E1_FILIAL = %xFilial:SE1%
			AND E1_CODINT  =  %Exp:mv_par03%
			AND E1_CODEMP  >= %Exp:mv_par04%
			AND E1_CODEMP  <= %Exp:mv_par05%
			AND ( ( E1_EMISSAO >= %Exp:Dtos(dDatDe)% AND E1_EMISSAO <= %Exp:Dtos(dDatAte)% AND E1_BAIXA = '        ') OR
			( E1_BAIXA >= %Exp:Dtos(dDatDe)% AND E1_BAIXA <= %Exp:Dtos(dDatAte)% ) )
			AND SE1.%NotDel%
			  
			ORDER BY %Exp:cOrder%
	  
		EndSql
  
	EndIf

	cDebug := GetLastQuery()[2]		//Para debugar a query

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁMetodo EndQuery ( Classe TRSection )                                    Ё
//Ё                                                                        Ё
//ЁPrepara o relatСrio para executar o Embedded SQL.                       Ё
//Ё                                                                        Ё
//ЁExpA1 : Array com os parametros do tipo Range                           Ё
//Ё                                                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	oReport:Section(1):EndQuery(/*Array com os parametros do tipo Range*/)

	TRCell():New(oLivro1,"MES"		," "	,"Mes" ,/*Picture*/,0,/*lPixel*/,/*{||  }*/)
	oBreak := TRBreak():New(oLivro1,oLivro1:Cell("MES"),STR0023,.F.)

	/////TRCell():New(oLivro1,"NCANC"		," "	,"CAN" ,/*Picture*/,0,/*lPixel*/,/*{||  }*/)
	/////oBreak2 := TRBreak():New(oLivro1,oLivro1:Cell("NCANC"),STR0028,.F.)

	If lLivro
		If oReport:Page() =1
			oReport:SetTitle(STR0024 + cNroLvr)
		EndIf
	EndIf

	oReport:OnPageBreak({|| oReport:SetTitle(STR0001),.T.} )

//зддддддддддддддддддддддддддддддддддддддддддддд©
//ЁCampos a serem impressos - cliente/fornecedorЁ
//юддддддддддддддддддддддддддддддддддддддддддддды 
	oLivro1:Cell("SEQ")     :SetBlock({|| nSeq })
	oLivro1:Cell("TITULO")  :SetBlock({|| cNumTit })
	oLivro1:Cell("DOC")     :SetBlock({|| cNumSeq })
	oLivro1:Cell("EMISSAO") :SetBlock({|| dEmissao })
	oLivro1:Cell("VENCTO")  :SetBlock({|| dVencto })
	oLivro1:Cell("CONTRATO"):SetBlock({|| cNumCon })
	oLivro1:Cell("INICIO")  :SetBlock({|| dIniCon })
	oLivro1:Cell("TERMINO") :SetBlock({|| dTerCon })
	//oLivro1:Cell("DTCANC")  :SetBlock({|| dDatCan })
	oLivro1:Cell("NATUREZA"):SetBlock({|| cNaturez })
	oLivro1:Cell("COB")     :SetBlock({|| cCobert })
	oLivro1:Cell("CNPJPR")  :SetBlock({|| cCPFP })
	oLivro1:Cell("NOMEPR")  :SetBlock({|| cUsrPri })
	oLivro1:Cell("CNPJDEP") :SetBlock({|| cCPFD })
	oLivro1:Cell("NOMEDEP") :SetBlock({|| cNomeUsu })
	oLivro1:Cell("VALOR")   :SetBlock({|| nValor })
	oLivro1:Cell("JUROS")   :SetBlock({|| nJuros })
	oLivro1:Cell("CUSTO")   :SetBlock({|| nCusto })
	oLivro1:Cell("RECEB")   :SetBlock({|| nReceb })
	oLivro1:Cell("CANCEL")  :SetBlock({|| nCancel })		
	oLivro1:Cell("VLRTOT")  :SetBlock({|| nVlrTot })
	
	//////oLivro1:Cell("NCANC")  :SetBlock({|| nCanc })
	
	oEncerramento:Cell("CONREG")  :SetBlock({||cTexto })
	oOcorrencias:Cell("DESC")   :SetBlock({||cLog })
	oTotCan	    :Cell("TPCANC"):SetBlock({||nCanc })
	
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//ЁInicio da impressao do fluxo do relatСrio                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
 
//oTotal1:SetBreak(oBreak)
	oTotal2:SetBreak(oBreak)
	oTotal3:SetBreak(oBreak)
	oTotal4:SetBreak(oBreak)
	oTotal6:SetBreak(oBreak)
	oTotal7:SetBreak(oBreak)	
	oTotal5:SetBreak(oBreak)
	//oTotCanc:SetBreak(oBreak2)


	oReport:SetMeter((cAliasSE1)->(LastRec()))
	dbSelectArea(cAliasSE1)
	oReport:Section(1):Init()
	oReport:PrintText("")
	oReport:SkipLine()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Imprime termo de abertura...		                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If ! (cAliasSE1)->(Eof())
		If lLivro
			If !File("AbrLvr.ini")
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Mensagem quando nao encontra o arquivo                                   Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				cMsg := "Arquivo AbrLvr.ini nao foi encontrado favor cria-lo " + chr(13)
				cMsg += "no diretorio  " + cSigaadv + chr(13)
				cMsg += "Obs.: Nao sera impresso o termo de abertura e encerramento do Livro " + chr(13)
				msgalert(cMsg,"AbrLvr.ini nao encontrado")
				lLivro := .F.
			Else
				Abertura(oReport)
			Endif
		Endif

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Processa SE1-Contas a Receber                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		While !oReport:Cancel() .And. !(cAliasSE1)->(Eof())

			If oReport:Cancel()
				Exit
			EndIf
   
		   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Posiciona BBT...      					                             Ё
		   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If ! BBT->(DBSeek(xFilial("BBT")+(cAliasSE1)->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)))
				(cAliasSE1)->(DBSkip())
				Loop
			Endif

		   	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   	//Ё Posiciona BG9...      					                             Ё
		   	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If ! BG9->(DBSeek(xFilial("BG9")+BBT->(BBT_CODOPE+BBT_CODEMP)))
				(cAliasSE1)->(DBSkip())
				Loop
			Endif

		   	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   	//Ё Posiciona BT5...      					                             Ё
		   	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If !Empty(BBT->BBT_CONEMP) .and. !BT5->(DBSeek(xFilial("BT5")+BBT->(BBT_CODOPE+BBT_CODEMP+BBT_CONEMP+BBT_VERCON)))
				(cAliasSE1)->(DBSkip())
				Loop
			Endif

		   	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   	//Ё Verifica se emite os cancelados                                    Ё
		   	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			dDatCan:= stod("")
			nReceb := 0
			nCancel:= 0 
			nFlag  := 0
			
			If SE5->(DbSeek(xFilial("SE5")+(cAliasSE1)->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CLIENTE+E1_LOJA)))
				If MV_PAR09 <> 1
					While SE5->(!Eof()) .And. ( (cAliasSE1)->( E1_PREFIXO + E1_NUM + E1_PARCELA + E1_TIPO + E1_CLIENTE + E1_LOJA ) ==  SE5->( E5_PREFIXO + E5_NUMERO + E5_PARCELA + E5_TIPO + E5_CLIFOR + E5_LOJA ) )
						If MV_PAR09 = 2 .Or. ( MV_PAR09 = 4 .And. mv_par10 <> SE5->E5_MOTBX )
							If SE5->E5_MOTBX <> mv_par10
								If SE5->E5_TIPODOC <> 'ES'   
							 		nReceb+= SE5->E5_VALOR
								ElseIf SE5->E5_TIPODOC = 'ES'
									nReceb-= SE5->E5_VALOR
								EndIf
								nFlag:= 1
							Else
								nFlag:= IIf( nFlag = 1, 1, 2 )
							EndIf	
						Else	
							If SE5->E5_MOTBX = mv_par10 
								nCancel+= SE5->E5_VALOR
								nFlag:= 1
								++nCanc
							Else
								nFlag:= IIf( nFlag = 1, 1, 2 )	
							EndIf
						EndIf	
				
						SE5->( DbSkip() ) 
					EndDo
				 
					If nFlag = 2
						(cAliasSE1)->(DBSkip())
						Loop				 
					EndIf
				Else
					(cAliasSE1)->(DBSkip())
					Loop				 
				EndIf
			Else
				If MV_PAR09 <> 1 .And. MV_PAR09 <> 4 
					(cAliasSE1)->(DBSkip())
					Loop					 			 
				EndIf
			EndIf

		   	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   	//Ё Inicializa variaveis                                                  Ё
		   	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			dEmissao  := (cAliasSE1)->E1_EMISSAO
			dVencto   := (cAliasSE1)->E1_VENCTO
			cNumTit   := (cAliasSE1)->(E1_PREFIXO + E1_NUM)
			nValor    := (cAliasSE1)->E1_VALOR
			nJuros    := (cAliasSE1)->E1_JUROS 
			cNumSeq   := BBT->BBT_CODIGO
			dCanc     := stod("")

			If BG9->BG9_TIPO == "1" // PF
				cTipFat := "F"
			Else
				If val(BT5->BT5_TIPOIN) <> val(GetNewPar("MV_PLSCDIE","1"))
					cTipFat := "R" // Repasse
				Else
					If val(BT5->BT5_TIPOIN) <> 0
						cTipFat := "E" // Eventual
					Else
						cTipFat := "J" // PJ
					Endif
				Endif
			Endif
   
		   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Pocisiona BM1...      					                             Ё
		   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If ! BM1->(DBSeek(xFilial("BM1")+(cAliasSE1)->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)))
				(cAliasSE1)->(DBSkip())
				Loop
			Endif

		   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Pocisiona SA1...      					                             Ё
		   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If ! SA1->(DbSeek(xFilial("SA1")+(cAliasSE1)->(E1_CLIENTE+E1_LOJA)))
				(cAliasSE1)->(DBSkip())
				Loop
			Endif


		   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Alimenta custo para emissao da cobranca...						     Ё
		   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If BG9->BG9_TIPO == "1"
				nCusto := mv_par06
			Else
				nCusto := mv_par07
			Endif

		   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Alimenta valores da fatura...									     Ё
		   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			nValor  := IIf( ( (cAliasSE1)->E1_VALOR - nCusto ) >= 0, ( (cAliasSE1)->E1_VALOR - nCusto ), 0 )
			nVlrTot := (cAliasSE1)->E1_VALOR
   
			cChave := BM1->(BM1_PREFIX + BM1_NUMTIT + BM1_PARCEL + BM1_TIPTIT)
   
   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Percorre todos Usuarios do Titulo...		                             Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			While BM1->(BM1_PREFIX + BM1_NUMTIT + BM1_PARCEL + BM1_TIPTIT) == cChave .and. ! BM1->(eof())
	   
				If BM1->BM1_VALOR <= 0
					BM1->(DbSkip())
					Loop
				Endif
       
				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Posiciona Versao do Contrato...						                 Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If cTipFat <> "F"
					If ! BQB->(DBSeek(xFilial("BQB")+BM1->(BM1_CODINT+BM1_CODEMP+BM1_CONEMP+BM1_VERCON)))
						cMsg := "Versao do Contrato (BQB) nao cadastrado    " + space(3)
						cMsg += "Titulo Pxf/Num/P: " + (cAliasSE1)->(E1_PREFIXO+E1_NUM+E1_PARCELA) + space(3)
						cMsg += "Usuario: " + BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_TIPREG)
						aadd(aLog,cMsg)
						BM1->(DbSkip())
						Loop
					Endif
				Endif

			   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Posiciona a Familia									                 Ё
			   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If ! BA3->(DBSeek(xFilial("BA3")+BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC)))
					cMsg := "Familia (BA3) nao cadastrado    " + space(3)
					cMsg += "Titulo Pxf/Num/P: " + (cAliasSE1)->(E1_PREFIXO+E1_NUM+E1_PARCELA) + space(3)
					cMsg += "Familia: " + BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC)
					aadd(aLog,cMsg)
					BM1->(DbSkip())
					Loop
				Endif      

				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Posiciona o Usuario 									                 Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If ! BA1->(DBSeek(xFilial("BA1")+BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_TIPREG)))
					cMsg := "Usuario (BA1) nao cadastrado    " + space(3)
					cMsg += "Titulo Pxf/Num/P: " + (cAliasSE1)->(E1_PREFIXO+E1_NUM+E1_PARCELA) + space(3)
					cMsg += "Usuario: " + BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_TIPREG)
					aadd(aLog,cMsg)
					BM1->(DbSkip())
					Loop
				Endif

				//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Pocisiona BA0...      					                             Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If cTipFat $ "E#R"
					If ! BA0->(DBSeek(xFilial("BA0")+BA1->BA1_OPEORI))
						(cAliasSE1)->(DBSkip())
						Loop
					Endif
				Endif
   
			   	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Alimenta o numero do contrato...									     Ё
				//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				Do Case
				Case cTipFat == "F"
					cNumCon := BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_MATRIC
					cUsrPri := substr(BA1->BA1_NOMUSR,1,40)
					cCPFP    := BA1->BA1_CPFUSR
				Case cTipFat == "J"
					cNumCon := BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_CONEMP + "." + BA1->BA1_SUBCON
					cUsrPri := substr(BG9->BG9_DESCRI,1,40)
					cCPFP    := SA1->A1_CGC
				Otherwise
					cNumCon := BA1->BA1_CODINT + "." + BA1->BA1_CODEMP + "." + BA1->BA1_CONEMP + Space(10)
					cUsrPri := substr(BA0->BA0_NOMINT,1,40)
					cCPFP    := BA0->BA0_CGC
				EndCase

			   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Posiciona no Usuario Titular							                 Ё
			   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If cTipFat == "F" .and. BA1->BA1_TIPREG <> GETMV("MV_PLCDTGP")
					If ! BA1->(DBSeek(xFilial("BA1")+BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC+GETMV("MV_PLCDTGP"))))
						cMsg := "Usuario (BA1) nao cadastrado    " + space(3)
						cMsg += "Titulo Pxf/Num/P: " + (cAliasSE1)->(E1_PREFIXO+E1_NUM+E1_PARCELA) + space(3)
						cMsg += "Usuario: " + BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC+GETMV("MV_PLCDTGP"))
						aadd(aLog,cMsg)
						BM1->(DbSkip())
						Loop
					Endif
		   
					cUsrPri := substr(BA1->BA1_NOMUSR,1,40)
					cCPFP    := BA1->BA1_CPFUSR
	       
		   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		   //Ё Reposiciona o Usuario...	 							                 Ё
		   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					BA1->(DBSeek(xFilial("BA1")+BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_TIPREG)))
		   
				Endif
	       
	   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Alimenta data de inicio e termino do contrato...						Ё
	   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If cTipFat $ "F#J"
					dIniCon := BA1->BA1_DATINC
					dTerCon := VerifBloq(BA1->(BA1_CODINT + BA1_CODEMP + BA1_MATRIC),BA1->BA1_TIPREG, dDatAte)
				Else
					dIniCon := BQB->BQB_DATINI
					dTerCon := BQB->BQB_DATFIN
				Endif
      

       //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	   //Ё Acessa BI3-Produto Saude                                              Ё
	   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If !Empty(BA1->BA1_CODPLA) .and. BI3->(DbSeek(xFilial("BI3")+BA1->(BA1_CODINT+BA1_CODPLA)))
					cNaturez := strzero(val(BI3->BI3_TIPCON),1)
					cCobert  := BI3->BI3_CODSEG
				ElseIf BI3->(DbSeek(xFilial("BI3")+BA3->(BA3_CODINT+BA3_CODPLA)))
					cNaturez := strzero(val(BI3->BI3_TIPCON),1)
					cCobert  := BI3->BI3_CODSEG
				Else
					cMsg := "Produto (BI3) nao cadastrado" + space(3)
					cMsg += "Titulo Pxf/Num/P: " + (cAliasSE1)->(E1_PREFIXO+E1_NUM+E1_PARCELA) + space(3)
					cMsg += "Familia: " + BA3->(BA3_CODINT+BA3_CODEMP+BA3_MATRIC)
					aadd(aLog,cMsg)
					BM1->(DBSkip())
					Loop
				Endif

				aTmp    := {}
				cChv    := BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC)
	
				While BM1->(BM1_PREFIX+BM1_NUMTIT+BM1_PARCEL+BM1_TIPTIT+BM1_CODINT+BM1_CODEMP+BM1_MATRIC) == (cChave+cChv) .and. ! BM1->(Eof())
					cCodUsu := BM1->(BM1_CODINT+BM1_CODEMP+BM1_MATRIC+BM1_TIPREG)
					BA1->(DBSeek(xFilial("BA1")+cCodUsu))
					cCPFD		:= BA1->BA1_CPFUSR
					cNomeUsu	:= BM1->BM1_NOMUSR
					nPos		:= Ascan(aTmp,cCodUsu)	   
					If nPos = 0
						Aadd(aTmp,cCodUsu)
					Else
						BM1->(DbSkip())
						Loop
					Endif
	        
					cCnpfUsu	:= IIf(lPrima .and. cTipFat=='F', cCPFP, cCPFD)
					lPrima := .F.
                 		  
					BM1->(DbSkip())
				EndDo
			EndDo

			oLivro1:Init()
			oReport:IncMeter()
			oLivro1:PrintLine()

			(cAliasSE1)->(DbSkip())
			nSeq ++
		Enddo
		
		oReport:Section(1):Finish()
		oReport:SkipLine()
		oReport:ThinLine()
		oReport:IncMeter()
		
		If nCanc > 0
			oTotCan:Init()
			oTotCan:PrintLine()		
			oReport:ThinLine()
			oTotCan:Finish()
		EndIf	
		

		oReport:PageBreak (.T.)

		(cAliasSE1)->(DbCloseArea())
 
		If nSeq >1
		
			oReport:PrintText(" ")
			oReport:PrintText(STR0029)
			oReport:PrintText(STR0030)
			oReport:PrintText(STR0031)
			oReport:PrintText(STR0032)
			oReport:PrintText(STR0033)
			oReport:PrintText(STR0034)
			oReport:PrintText(STR0035)
			oReport:PrintText(STR0036)
			oReport:PrintText(STR0037)
			oReport:PrintText(STR0038)
			oReport:PrintText(STR0039)
			//oReport:PrintText("                                                  ")
			//oReport:PrintText("                                                  ")
		EndIf

		oReport:EndPage()

		If lLivro
   	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Imprime termo de encerramento...	                                     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If !File("EncLvr.ini")
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Mensagem quando nao encontra o arquivo                                   Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				cMsg := "Arquivo EncLvr.ini nao foi encontrado favor cria-lo " + chr(13)
				cMsg += "no diretorio  " + cSigaadv + chr(13)
				cMsg += "Obs.: Nao sera impresso o termo de encerramento do Livro " + chr(13)
				msgalert(cMsg,"EncLvr.ini nao encontrado")
				lLivro := .F.
			Else
				nPagina := oReport:Page()
 		
				oReport:SetTitle(STR0024 +cNroLvr)
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Criar arquivo trabalho...                                           Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				aStru := {}
				aAdd(aStru,{"TipReg" ,"C",003,0})
				aAdd(aStru,{"ConReg" ,"C",500,0})
				cTrb := CriaTrab(aStru,.T.)
				dbUseArea(.T.,,cTrb,"cTrb",.T.,.F.)
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Atualizar arquivo trabalho                                          Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				dbSelectArea("cTrb")
				Append From EncLvr.ini SDF
		
				cTrb->(dbGoTop())
		
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Monta vetor                                                         Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				aFicha  := {}
				oEncerramento:PageBreak (.T.)
	 	
				While ! cTrb->(eof())
					If cTrb->TipReg <> "999"
						aadd(aFicha ,cTrb->ConReg)
					Endif
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Acessa proximo registro                                             Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					cTrb->(dbSkip())
				End
				cTrb->(dbCloseArea())
		
				oEncerramento:Init()
				For nTmp:=6 to len(aFicha)
					cTipo =	'01'
					cTmp := aFicha[nTmp]
					cTexto := &cTmp
					oEncerramento:PrintLine()
				Next
			Endif

		Else
			oEncerramento:Hide()
		Endif

		oEncerramento:Init()
		oEncerramento:Finish()

		oReport:EndPage()

		If  lLog .and. len(aLog) > 0
			aStru := {}
			aAdd(aStru,{"TipReg" ,"C",003,0})
			aAdd(aStru,{"DESC" ,"C",500,0})
			cTrb := CriaTrab(aStru,.T.)
			dbUseArea(.T.,__LocalDriver,cTrb,"TRB")
	
			For nTmp:=1 to len(aLog)
				RECLOCK("TRB",.T.)
				TRB->DESC	:=	aLog[nTmp]
				TRB->(MsUnlock())
			Next
	
			oOcorrencias:SetMeter(("TRB")->(LastRec()))
			dbSelectArea("TRB")
		
			TRB->(dbGoTop())
		
			oOcorrencias:PageBreak (.T.)
		 	
			While ! TRB->(eof())
				cLog :=  TRB->DESC
				oOcorrencias:Init()
				oOcorrencias:PrintLine()
			
				TRB->(dbSkip())
			End
		
			TRB->(dbCloseArea())
			oOcorrencias:Finish()
		Else
			oOcorrencias:Hide()
		EndIf
	
	Endif
Return

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁAbertura  ╨Autor  ЁSueli C. Santos     ╨ Data Ё 19/09/2008  ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       |PLSR441                                                     ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/

Static Function Abertura(oReport)
	Local nTmp

	aStru := {}
	aAdd(aStru,{"TipReg" ,"C",003,0})
	aAdd(aStru,{"ConReg" ,"C",500,0})
	cTrb := CriaTrab(aStru,.T.)
	dbUseArea(.T.,,cTrb,"cTrb",.T.,.F.)
	nPagina := oReport:Page()

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualizar arquivo trabalho                                          Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	dbSelectArea("cTrb")
	Append From AbrLvr.ini SDF

	cTrb->(dbGoTop())

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta vetor                                                         Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	aFicha  := {}

	While ! cTrb->(eof())
		If cTrb->TipReg <> "999"
			aadd(aFicha ,cTrb->ConReg)
		Endif
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Acessa proximo registro                                             Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cTrb->(dbSkip())
	End

	cTrb->(dbCloseArea())

	For nTmp:=4 to len(aFicha)
		cTmp := aFicha[nTmp]
		oReport:PrintText("" + &cTmp + "")
	Next
	oReport:PrintText(" ")
	oReport:PrintText(" ")
	oReport:PrintText(" ")
	
	oReport:PrintText(" ")
	oReport:PrintText(" ")
	oReport:PrintText(" ")

Return()

Static Function VerifBloq(cMatricula,cTipoReg,dFim)
	Local cBCAName, cQuery, lBlqAns, dDatBlo

	dDatBlo  := stod("        ")
	cBCAName := RetSQLName("BCA")

   //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
   //Ё Verifica se o usuario esta bloqueado. 							     Ё
   //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	cQuery  := " SELECT BCA_TIPO, BCA_DATA, BCA_MOTBLO, BCA_NIVBLQ FROM " + cBCAName
	cQuery  += " WHERE BCA_MATRIC = '" + cMatricula + "' AND"
	cQuery  += " BCA_TIPREG = '" + cTipoReg + "' AND"
	cQuery  += " BCA_DATA <= '" + dtos(dFim) + "' AND "
	cQuery  += cBCAName + ".D_E_L_E_T_ <> '*' "
	cQuery  += " ORDER BY BCA_DATA, R_E_C_N_O_"
   
	cQuery 	:= 	ChangeQuery (cQuery)
   
	DbUseArea (.T., "TOPCONN", TcGenQry (,,cQuery), "BCAQRY", .T., .T.)

	lBlqAns := .F.

	While ! BCAQRY->(eof())

		lBlqAns := .F.
   	   			
		do case
		case BCAQRY->BCA_NIVBLQ == 'U' // Nivel de Usuario
			If BG3->(dbSeek(xFilial("BG3")+BCAQRY->BCA_MOTBLO))
				If ! empty(BG3->BG3_BLQANS)
					lBlqAns := .T.
				Endif
			Endif
		case BCAQRY->BCA_NIVBLQ == 'F' // Nivel de Familia
			If BG1->(dbSeek(xFilial("BG1")+BCAQRY->BCA_MOTBLO))
				If ! empty(BG1->BG1_BLQANS)
					lBlqAns := .T.
				Endif
			Endif
		case BCAQRY->BCA_NIVBLQ == 'S' // Nivel de Sub-Contrato
			If BQU->(dbSeek(xFilial("BQU")+BCAQRY->BCA_MOTBLO))
				If ! empty(BQU->BQU_BLQANS)
					lBlqAns := .T.
				Endif
			Endif
		endcase

		If lBlqAns .and. BCAQRY->BCA_TIPO == "0" // Bloqueio
			dDatBlo := Stod(BCAQRY->BCA_DATA)
		Else
			dDatBlo := stod("        ")
		Endif

		BCAQRY->(dbSkip())
	Enddo

	BCAQRY->(DbCloseArea())

Return dDatBlo


/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁAjustaSX1 ╨Autor  ЁSueli C. Santos     ╨ Data Ё 19/09/2008  ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     ЁAjusta grupo de perguntas                                   ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       |PLSR441                                                     ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/

Static Function AjustaSX1()

	Local aHelpP  := {}
	Local aHelpE  := {}
	Local aHelpS  := {}
	Local cPerg	  := "PLR441"

	SX1->(dbSetOrder(1))
	If SX1->(dbSeek('PLR441    '+'01',.F.)) .and. AllTrim(SX1->X1_PERGUNT) # 'Ano?'
		RecLock('SX1',.F.)
		SX1->(dbDelete())
		SX1->(msUnlock())
	EndIf

	If SX1->(dbSeek('PLR441    '+'02',.F.)) .and. AllTrim(SX1->X1_PERGUNT) # 'Trimestre?'
		RecLock('SX1',.F.)
		SX1->(dbDelete())
		SX1->(msUnlock())
	EndIf

// mv_par01
	Aadd( aHelpP, "Informe o ano referЙncia para o       " )
	Aadd( aHelpP, "processamento.                        " )
	Aadd( aHelpP, "                                      " )
	PutSX1(cPerg,"01","Ano?","Ano?","Ano?","mv_ch1","C",4,0,0,"G"," "," "," "," ","mv_par01"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpP,aHelpP)

	aHelpP  := {}
	aHelpE  := {}
	aHelpS  := {}
// mv_par02
	Aadd( aHelpP, "Informe o trimestre referЙncia para o " )
	Aadd( aHelpP, "processamento.                        " )
	Aadd( aHelpP, "                                      " )
	PutSX1(cPerg,"02","Trimestre?","Trimestre?","Trimestre?","mv_ch2","N",1,0,0,"C"," "," "," "," ","mv_par02","1.o Trimestre"," "," "," ","2.o Trimestre"," "," ","3.o Trimestre"," "," ","4.o Trimestre"," "," "," "," "," ",aHelpP,aHelpP,aHelpP)

	aHelpP  := {}
	aHelpE  := {}
	aHelpS  := {}

// mv_par03
	Aadd( aHelpP, "Informe a Operadora para o         " )
	Aadd( aHelpP, "processamento.                   " )
	Aadd( aHelpP, "                                   " )
	Aadd( aHelpE, "Informe a Operadora para o         " )
	Aadd( aHelpE, "processamento.                   " )
	Aadd( aHelpE, "                                   " )
	Aadd( aHelpS, "Informe a Operadora para o         " )
	Aadd( aHelpS, "processamento.                   " )
	Aadd( aHelpS, "                                   " )
	PutSX1(cPerg,"03","Operadora ?","Operadora ?","Operadora ?","mv_ch3","C",4,0,0,"G"," "," "," "," ","mv_par03"," " ," "," "," "       ," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS,"","","","","B89PLS","","","")


	aHelpP  := {}
	aHelpE  := {}
	aHelpS  := {}

// mv_par04
	Aadd( aHelpP, "Informe o Grupo Empr. inicial para o   " )
	Aadd( aHelpP, "processamento.                       " )
	Aadd( aHelpP, "                                       " )
	Aadd( aHelpE, "Informe o Grupo Empr. inicial para o   " )
	Aadd( aHelpE, "processamento.                       " )
	Aadd( aHelpE, "                                       " )
	Aadd( aHelpS, "Informe o Grupo Empr. inicial para o   " )
	Aadd( aHelpS, "processamento.                       " )
	Aadd( aHelpS, "                                       " )
	PutSX1(cPerg,"04","Grupo Empr. De ?","Grupo Empr. De ?","Grupo Empr. De ?","mv_ch4","C",4,0,0,"G"," "," "," "," ","mv_par04"," "," "," "," "     ," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS,"","","B7APLS","","","")

	aHelpP  := {}
	aHelpE  := {}
	aHelpS  := {}

// mv_par05
	Aadd( aHelpP, "Informe o Grupo Empr. final para o   " )
	Aadd( aHelpP, "processamento.                       " )
	Aadd( aHelpP, "                                       " )
	Aadd( aHelpE, "Informe o Grupo Empr. final para o   " )
	Aadd( aHelpE, "processamento.                       " )
	Aadd( aHelpE, "                                       " )
	Aadd( aHelpS, "Informe o Grupo Empr. final para o     " )
	Aadd( aHelpS, "processamento.                       " )
	Aadd( aHelpS, "                                       " )
	PutSX1(cPerg,"05","Grupo Empr. Ate ?","Grupo Empr. Ate ?","Grupo Empr. Ate ?","mv_ch5","C",4,0,0,"G"," "," "," "," ","mv_par05"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS,"","","B7APLS","","","")

	aHelpP  := {}
	aHelpE  := {}
	aHelpS  := {}

// mv_par06
	Aadd( aHelpP, "Informe o Custo Pessoa Fisica    " )
	Aadd( aHelpP, "para o processamento.          " )
	Aadd( aHelpP, "                                 " )
	Aadd( aHelpE, "Informe o Custo Pessoa Fisica    " )
	Aadd( aHelpE, "para o processamento.          " )
	Aadd( aHelpE, "                                 " )
	Aadd( aHelpS, "Informe o Custo Pessoa Fisica    " )
	Aadd( aHelpS, "para o processamento.          " )
	Aadd( aHelpS, "                                 " )
	PutSX1(cPerg,"06","Custo Pessoa Fisica ?","Custo Pessoa Fisica ?","Custo Pessoa Fisica ?","mv_ch6","N",17,2,0,"G"," "," "," "," ","mv_par06"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS)

	aHelpP  := {}
	aHelpE  := {}
	aHelpS  := {}

// mv_par07
	Aadd( aHelpP, "Informe o Custo Pessoa Jurid.    " )
	Aadd( aHelpP, "para o processamento.          " )
	Aadd( aHelpP, "                                 " )
	Aadd( aHelpE, "Informe o Custo Pessoa Jurid.    " )
	Aadd( aHelpE, "para o processamento.          " )
	Aadd( aHelpE, "                                 " )
	Aadd( aHelpS, "Informe o Custo Pessoa Jurid.    " )
	Aadd( aHelpS, "para o processamento.          " )
	Aadd( aHelpS, "                                 " )
	PutSX1(cPerg,"07","Custo Pessoa Jurid. ?","Custo Pessoa Jurid. ?","Custo Pessoa Jurid. ?","mv_ch7","N",17,2,0,"G"," "," "," "," ","mv_par07"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS)

	aHelpP  := {}
	aHelpE  := {}
	aHelpS  := {}
// mv_par08
	Aadd( aHelpP, "Informe o tipo de Informacao que " )
	Aadd( aHelpP, "sera emitida.                 " )
	Aadd( aHelpP, "                                 " )
	Aadd( aHelpE, "Informe o tipo de Informacao que " )
	Aadd( aHelpE, "sera emitida.                 " )
	Aadd( aHelpE, "                                 " )
	Aadd( aHelpS, "Informe o tipo de Informacao que " )
	Aadd( aHelpS, "sera emitida.                 " )
	Aadd( aHelpS, "                                 " )
	PutSX1(cPerg,"08","Imprime ?","Imprime ?" ,"Imprime ?" ,"mv_ch8","N",1,0,3,"C"," "," "," "," ","mv_par08","Livro","Livro","Livro","Ocorrencias","Ocorrencias","Ocorrencias","Ambos","Ambos","Ambos"," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS)

	aHelpP  := {}
	aHelpE  := {}
	aHelpS  := {}

	If SX1->(MsSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"09")) .and. SX1->X1_GSC <> 'C'
		SX1->(RecLock("SX1",.F.))
		SX1->(dbDelete())
		SX1->(MsUnLock())
	Endif

// mv_par09
	Aadd( aHelpP, "Considerar tipo de registro para" )
	Aadd( aHelpP, "o processamento.          " )
	Aadd( aHelpP, "                                 " )
	Aadd( aHelpE, "Considerar tipo de registro para" )
	Aadd( aHelpE, "o processamento.          " )
	Aadd( aHelpE, "                                 " )
	Aadd( aHelpS, "Considerar tipo de registro para" )
	Aadd( aHelpS, "o processamento.          " )
	Aadd( aHelpS, "                                 " )
	PutSX1(cPerg,"09","Tipo de Registro?","Tipo de Registro?","Tipo de Registro?","mv_ch9","N",1,0,1,"C"," "," "," "," ","mv_par09","Emitidos","Emitidos","Emitidos","Recebidos","Recebidos","Recebidos","Cancelados","Cancelados","Cancelados"," ","Todos","Todos","Todos"," "," "," ",aHelpP,aHelpE,aHelpS)

	aHelpP  := {}
	aHelpE  := {}
	aHelpS  := {}

// mv_par10
	Aadd( aHelpP, "Informe o Mot Baixa Cancelam.    " )
	Aadd( aHelpP, "para o processamento.          " )
	Aadd( aHelpP, "                                 " )
	Aadd( aHelpE, "Informe o Mot Baixa Cancelam.    " )
	Aadd( aHelpE, "para o processamento.          " )
	Aadd( aHelpE, "                                 " )
	Aadd( aHelpS, "Informe o Mot Baixa Cancelam.    " )
	Aadd( aHelpS, "para o processamento.          " )
	Aadd( aHelpS, "                                 " )
	PutSX1(cPerg,"10","Mot Baixa Cancelam. ?","Mot Baixa Cancelam. ?","Mot Baixa Cancelam. ?","mv_cha","C",3,0,0,"G"," "," "," "," ","mv_par10"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",aHelpP,aHelpE,aHelpS)


//Ajuste da consulta F3
	If SX1->(MsSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"03")) .and. AllTrim(SX1->X1_F3) <> "B89PLS"
		SX1->(RecLock("SX1",.F.))
		SX1->X1_F3   := "B89PLS"
		SX1->(MsUnLock())
	Endif

	If SX1->(MsSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"04")) .and. AllTrim(SX1->X1_F3) <> "B7APLS"
		SX1->(RecLock("SX1",.F.))
		SX1->X1_F3   := "B7APLS"
		SX1->(MsUnLock())
	Endif

	If SX1->(MsSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"05")) .and. AllTrim(SX1->X1_F3) <> "B7APLS"
		SX1->(RecLock("SX1",.F.))
		SX1->X1_F3   := "B7APLS"
		SX1->(MsUnLock())
	Endif
	
	If SX1->(MsSeek(Padr(cPerg,Len(SX1->X1_GRUPO))+"09")) .and. AllTrim(SX1->X1_DEF04) <> "Todos"
		SX1->(RecLock("SX1",.F.))
		SX1->X1_DEF04   := "Todos"
		SX1->(MsUnLock())
	Endif

Return()
//-------------------------------------------------------------------
/*/{Protheus.doc} fCalcDat
Calcula data

@author  PLS TEAM
@version P12
@since   27.01.2016
/*/
//-------------------------------------------------------------------
Function fCalcDat(MV_PAR01, MV_PAR02, nOpc)
	Local dData
	Local cStr := ''

// Coloca o Ano
	cStr += StrZero(Val(MV_PAR01),4)

// Coloca o Mes	
	Do Case
	Case MV_PAR02 == 1		// 1.o Trimestre
		cStr += IIf(nOpc==1,'01','03')
	Case MV_PAR02 == 2		// 2.o Trimestre
		cStr += IIf(nOpc==1,'04','06')
	Case MV_PAR02 == 3		// 3.o Trimestre
		cStr += IIf(nOpc==1,'07','09')
	Case MV_PAR02 == 4		// 4.o Trimestre
		cStr += IIf(nOpc==1,'10','12')
	EndCase

// Coloca o Dia
	cStr += IIf(nOpc==1,'01',IIf(MV_PAR02>=2 .and. MV_PAR02<=3,'30','31'))


	dData := StoD(cStr)
Return(dData)


