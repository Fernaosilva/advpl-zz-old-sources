#include "PROTHEUS.CH"
#include "FISR017.CH"
#INCLUDE "REPORT.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³FUNCAO    ³ FISR017  ³ Autor ³ Natalia Antonucci     ³ Data ³ 31/10/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRICAO ³ Controle para restituição do ICMS ST (Art 23,                ³±± 
±±³			 |	Livro III do RICMS/RS de 1997)                              ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAFIS 		                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Fisr017()

Local cMVEstado := GetMV('MV_ESTADO')
Local oReport    

If TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport	:= ReportDef(cMVEstado)
	oReport:PrintDialog()
   	
Endif 
 
Return   

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³FUNCAO    ³ReportDef ³ Autor ³ Natalia Antonucci     ³ Data ³ 31/10/2011 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRICAO ³ Definicao do componente                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportDef(cMVEstado)

Local oReport
Local oRelat
Local oProd
Local oSai
Local oNomes
Local oBreak
Local lAgrupaHip	:= .F. 
Local lIcmsProp		:= .F.
 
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
	
oReport := TReport():New("FISR017",STR0001,"FISR017", {|oReport| ReportPrint(oReport,cMVEstado)},STR0001+" "+STR0002)
oReport:SetTotalInLine(.F.)
oReport:SetLandscape() 

Ajustasx1()  
Pergunte("FISR017",.T.) 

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
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//Secao Quadro Hipotese

lAgrupaHip	:= Iif(MV_PAR03 == 1 .AND. cMVEstado=='SC',.T.,.F.) 
lIcmsProp	:= Iif(MV_PAR04 == 1 .AND. cMVEstado=='SC' ,.T.,.F.)


IF cMVEstado $ 'RS/SC/PR/GO/BA/ES/RJ'

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria modelo para Estados Homologados, com suas respectivas particularidades.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	oQuadro:=TRSection():New(oReport,STR0003,{},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/,,,,.T.)
	oQuadro:SetHeaderSection(.T.)
	oQuadro:SetLeftMargin(20)	
	
	//Secao Relatorio
	oRelat:=TRSection():New(oReport,STR0003,{"REL"},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/)
	
	TRCell():New(oRelat,"DOCSAI"	,"REL",STR0007,/*cPicture*/,TamSX3("F2_DOC")[1],/*lPixel*/,/*{|| code-block de impressao }*/) //"Nota Fiscal"
	TRCell():New(oRelat,"SERIES"  	,"REL",STR0014,/*cPicture*/,03,/*lPixel*/,/*{|| code-block de impressao }*/) //"Serie"
	TRCell():New(oRelat,"DTSAI"		,"REL",STR0006,/*cPicture*/,08,/*lPixel*/,/*{|| code-block de impressao }*/) //"Dt. Emissao"
	TRCell():New(oRelat,"ITSAI"		,"REL",STR0015,/*cPicture*/,02,/*lPixel*/,/*{|| code-block de impressao }*/) //"Nota Fiscal"
	TRCell():New(oRelat,"PRODUT"	,"REL",STR0016,/*cPicture*/,TamSX3("B1_COD")[1],/*lPixel*/,/*{|| code-block de impressao }*/) //"Codigo"
	TRCell():New(oRelat,"QTDVDS" 	,"REL",STR0010,"@E 99,999,999,999.99",11,/*lPixel*/,/*{|| code-block de impressao }*/) //"Quantidade"
	
	If cMVEstado=='PR'
	 	TRCell():New(oRelat,"ICMSS","REL",STR0027,"@E 99,999,999,999.99",14,/*lPixel*/,/*{|| code-block de impressao }*/) //"Valor ICMS SAIDA
	Endif
	
	TRCell():New(oRelat,"HIPOTESE"	,"REL",STR0018,/*cPicture*/,01,/*lPixel*/,/*{|| code-block de impressao }*/) //"Hipotese"

	TRCell():New(oRelat,"DTENT"		,"REL",STR0017,/*cPicture*/,08,/*lPixel*/,/*{|| code-block de impressao }*/) //"Dt. Entrada"
	TRCell():New(oRelat,"DOCENT"	,"REL",STR0023,/*cPicture*/,TamSX3("F2_DOC")[1],/*lPixel*/,/*{|| code-block de impressao }*/) //"Nota Fiscal"
	TRCell():New(oRelat,"FORNEC"	,"REL",STR0008,/*cPicture*/,06,/*lPixel*/,/*{|| code-block de impressao }*/) //"Fornecedor	
	
	IF lIcmsProp // Irá incluir as colunas com valor do ICMS Próprio do documento de entrada
		TRCell():New(oRelat,"BCICMSE"   	,"REL","BC.Icms","@E 999,999,999.99",14,/*lPixel*/,/*{|| code-block de impressao }*/) //"Valor d base de cálculo de icms da entrada"
		TRCell():New(oRelat,"ICMSE"			,"REL","VL.Icms","@E 99,999,999,999.99",14,/*lPixel*/,/*{|| code-block de impressao }*/)//"Valor ICMS ENTRADA"
	EndIF
	
	If cMVEstado$'RS/SC/GO/BA/ES/RJ'
		TRCell():New(oRelat,"BSERET","REL",  Iif(lIcmsProp,"BC.IcmsSt Ent.",STR0009)  ,"@E 99,999,999,999.99",14,/*lPixel*/,/*{|| code-block de impressao }*/) //"Base de Calculo ICMS ST"
	Endif
	
	TRCell():New(oRelat,"QTDENT" 	,"REL",STR0010,"@E 99,999,999,999.99",14,/*lPixel*/,/*{|| code-block de impressao }*/) //"Quantidade"
	
	If cMVEstado$'PR/RJ'
		TRCell():New(oRelat,"ICMSST","REL",STR0026,"@E 99,999,999,999.99",14,/*lPixel*/,/*{|| code-block de impressao }*/) //"Valor ICMSST"
		IF cMVEstado == "PR"
			TRCell():New(oRelat,"ICMSE"	,"REL",STR0030,"@E 99,999,999,999.99",14,/*lPixel*/,/*{|| code-block de impressao }*/)//"Valor ICMS ENTRADA"
			TRCell():New(oRelat,"DIFERENCA"	,"REL",STR0028,"@E 99,999,999.99",11,/*lPixel*/,/*{|| code-block de impressao }*/) //"Diferença"
		EndIF
	Endif 
	
	If cMVEstado$'RS/SC/GO/BA/ES/RJ'
		TRCell():New(oRelat,"BASRES","REL",Iif(lIcmsProp,"BC.Ressar.",STR0011),"@E 99,999,999,999.99",14,/*lPixel*/,/*{|| code-block de impressao }*/) //"Base de Calculo do Ressarcimento"
	Endif 
	
	TRCell():New(oRelat,"VALRES"   	,"REL",STR0012,"@E 999,999,999.99",14,/*lPixel*/,/*{|| code-block de impressao }*/) //"Valor do Ressarcimento"
	
	IF lIcmsProp//Irá incluir a coluna de totalizador do ICMS Próprio da nota de entrada 
		TRCell():New(oRelat,"RECICMS"   	,"REL","Rec.ICMS","@E 999,999,999.99",14,/*lPixel*/,/*{|| code-block de impressao }*/) //"Recuperação ICMS"	
	EndIF
	
	TRCell():New(oRelat,"VALCUL"   	,"REL", Iif(lIcmsProp,"Ressarc.ST","Val.Acum.Ressar."),"@E 999,999,999.99",14,/*lPixel*/,/*{|| code-block de impressao }*/) //"Valor Acumulado do Ressarcimento"
	
	IF lAgrupaHip // Irá fazer agrupamento e quebra de página por código de hipótese.
		oBreak := TRBreak():New(oRelat,oRelat:Cell("HIPOTESE"),"",.T.,,.T.)
		TRFunction():New(oRelat:Cell("HIPOTESE"),NIL,"MAX",oBreak,,,,.F.,.F.) //"Hipotese"
	
		IF lIcmsProp // Se controlar ICMS Próprio irá incluir coluna
			TRFunction():New(oRelat:Cell("RECICMS"),NIL,"MAX",oBreak,,,,.F.,.F.) //"Totalizador do valor de ICMS Próprio"
		EndIF
	
		TRFunction():New(oRelat:Cell("VALCUL"),NIL,"MAX",oBreak,,,,.F.,.F.) //"Totalizador do valor de ST"
		oRelat:SetHeaderBreak(.T.)
	EndIF
ElseIf cMVEstado == 'MG'

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria modelo Padrão Genérico para os Estados não homologados.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oQuadro:=TRSection():New(oReport,STR0003,{},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/,,,,.T.)
	oQuadro:SetHeaderSection(.T.)
	oQuadro:SetLeftMargin(20)	
	
	//Secao Relatorio
	oRelat:=TRSection():New(oReport,STR0003,{"REL"},,)	
	
	//Informações do produto
	TRCell():New(oRelat,"NCM"		,"REL",'NCM',,TamSX3("B1_POSIPI")[1],,)  	
	TRCell():New(oRelat,"PRODUTO"	,"REL",'Produto',,TamSX3("B1_COD")[1],,)
	TRCell():New(oRelat,"DESCRPROD"	,"REL",'Desc.Prod.',,TamSX3("B1_DESC")[1],,)
	
	//Informações do documento de entrada
	TRCell():New(oRelat,"DOCENT"	,"REL",'NF Ent.',,12,,)
	TRCell():New(oRelat,"EMISSAOE"	,"REL",'Emissao',,12,,)
	TRCell():New(oRelat,"CFOP"		,"REL",'CFOP',,05,,)
	TRCell():New(oRelat,"QTDEE" 	,"REL",'Qtd.Ent.',"@E 99999999.99",11,,)
	TRCell():New(oRelat,"VLPROD"	,"REL",'Vl.Prod.',"@E 99,999,999,999.99",17,,) 
	TRCell():New(oRelat,"BASEENT"	,"REL",'B.C.Ent.',"@E 99,999,999,999.99",17,,)
	TRCell():New(oRelat,"ALIQ"		,"REL",'Alq.',"@E 999.99",6,,)	
	TRCell():New(oRelat,"ICMSP"		,"REL",'Vl.ICMS',"@E 99,999,999,999.99",17,,)
	TRCell():New(oRelat,"DESP"		,"REL",'Desp.Aces.',"@E 99,999,999,999.99",17,,)	
	TRCell():New(oRelat,"MVA"		,"REL",'MVA',"@E 999.99",6,,)
	TRCell():New(oRelat,"BASEENTST"	,"REL",'B.C.Ent.ST',"@E 99,999,999,999.99",17,,)
	TRCell():New(oRelat,"ALIQI"		,"REL",'Alq.Int',"@E 999.99",6,,)
	TRCell():New(oRelat,"ICMSRET"	,"REL",'ICMS ST',"@E 99,999,999,999.99",20,,)
	
	//Informações do documento de saída
	TRCell():New(oRelat,"DOCSAI"	,"REL",'NF Sai.',,12,,)
	TRCell():New(oRelat,"EMISSAOS"	,"REL",'Emissao',,12,,)
	TRCell():New(oRelat,"QTDES" 	,"REL",'Qtd.Sai.',"@E 99999999.99",11,,)
	
	//~Informações dos valores a restituir
	TRCell():New(oRelat,"CALCICMS1" ,"REL",'ICMS ST',"@E 99,999,999,999.99",17,,)
	TRCell():New(oRelat,"CALCICMS2" ,"REL",'ICMS ST Rest.',"@E 99,999,999,999.99",17,,)	
	TRCell():New(oRelat,"CALCICMS3" ,"REL",'ICMS',"@E 99,999,999,999.99",17,,)
	TRCell():New(oRelat,"CALCICMS4" ,"REL",'ICMS Cred.',"@E 99,999,999,999.99",17,,)
	oRelat:SetHeaderBreak(.T.)	
	oRelat:SetPageBreak(.T.)
	oRelat:SetHeaderSection(.T.)
	oRelat:SetTitle('RESTIRUIÇÃO')
	oRelat:lHeaderVisible := .T.
	
	
	oBreak := TRBreak():New(oRelat,'1',"",.T.,,.T.)	
	TRFunction():New(oRelat:Cell("CALCICMS2"),NIL,"SUM",oBreak,,,,.F.,.F.) //"Totalizador do valor de ST"	
	TRFunction():New(oRelat:Cell("CALCICMS4"),NIL,"SUM",oBreak,,,,.F.,.F.) //"Totalizador do valor de ST"
	oRelat:SetHeaderBreak(.T.)
	

	//Secao Relatorio
	oProd:=TRSection():New(oReport,'RESUMO POR PRODUTO',{"PROD"},,)
	
	TRCell():New(oProd,"NCM"			,"PROD",'NCM',,TamSX3("B1_POSIPI")[1],,)
	TRCell():New(oProd,"PRODUTO"	,"PROD",'Produto',,TamSX3("B1_COD")[1],,)
	TRCell():New(oProd,"DESCRPROD"	,"PROD",'Descrição',,TamSX3("B1_DESC")[1],,)	
	TRCell():New(oProd,"UNID"		,"PROD",'Un. Medida',,15,,)	
	TRCell():New(oProd,"QTDES" 		,"PROD",'Quantidade',"@E 99999999.99",20,,)	
	TRCell():New(oProd,"CALCICMS1" ,"PROD",'ICMS ST Restituir',"@E 99,999,999,999.99",25,,)
	TRCell():New(oProd,"CALCICMS2" ,"PROD",'ICMS a Creditar',"@E 99,999,999,999.99",25,,)
	oProd:SetHeaderBreak(.T.)	
	oProd:SetPageBreak(.T.)
	oProd:SetHeaderSection(.T.)
	oProd:SetTitle('RESUMO POR PRODUTO')	
	oProd:SkipLine(10)
	oProd:lHeaderVisible := .T.
	
	oBreak2 := TRBreak():New(oProd,'1',"",.T.,,.T.)
	TRFunction():New(oProd:Cell("CALCICMS1"),NIL,"SUM",oBreak2,,,,.F.,.F.) //"Totalizador do valor de ST"
	TRFunction():New(oProd:Cell("CALCICMS2"),NIL,"SUM",oBreak2,,,,.F.,.F.) //"Totalizador do valor de ST"	
	
	
	//Secao Relatorio
	oSai:=TRSection():New(oReport,'RESUMO POR DOCUMENTO DE SAÍDA',{"SAI"},,)

	TRCell():New(oSai,"DOCSAI"			,"SAI",'Nota Fiscal',,20,,)
	TRCell():New(oSai,"EMISSAOS"		,"SAI",'Emissão',,12,,)	
	TRCell():New(oSai,"CFOP"				,"SAI",'CFOP',,8,,)	
	TRCell():New(oSai,"RAZSOC"			,"SAI",'Razão Social',,TamSX3("A2_NOME")[1],,)
	TRCell():New(oSai,"ESTADO"			,"SAI",'UF Destino',,15,,)	
	TRCell():New(oSai,"IE"				,"SAI",'Inscrição Estadual',,30,,)	
	TRCell():New(oSai,"CNPJ"				,"SAI",'CNPJ','@R 99.999.999/9999-99',18,,)
	oSai:SetHeaderBreak(.T.)	
	oSai:SetPageBreak(.T.)
	oSai:SetHeaderSection(.T.)
	oSai:SetTitle('RESUMO POR DOCUMENTO DE SAÍDA')
	oSai:lHeaderVisible := .T.
	oSai:SetBorder('',,,.T.)
Else

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria modelo Padrão Genérico para os Estados não homologados.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oQuadro:=TRSection():New(oReport,STR0003,{},/*{Array com as ordens do relatório}*/,/*Campos do SX3*/,/*Campos do SIX*/,,,,.T.)
	oQuadro:SetHeaderSection(.T.)
	oQuadro:SetLeftMargin(20)	
	
	//Secao Relatorio
	oRelat:=TRSection():New(oReport,STR0003,{"REL"},,)
	
	TRCell():New(oRelat,"DOCSAI"	,"REL",STR0007,,TamSX3("F2_DOC")[1],,) //"Nota Fiscal"
	TRCell():New(oRelat,"SERIES"  	,"REL",STR0014,,03,,) //"Serie"
	TRCell():New(oRelat,"DTSAI"		,"REL",STR0006,,08,,) //"Dt. Emissao"
	TRCell():New(oRelat,"ITSAI"		,"REL",STR0015,,02,,) //"Nota Fiscal"
	TRCell():New(oRelat,"PRODUT"	,"REL",STR0016,,TamSX3("B1_COD")[1],,) //"Codigo"
	TRCell():New(oRelat,"QTDVDS" 	,"REL",STR0010,"@E 99,999,999,999.99",11,,) //"Quantidade"	
	TRCell():New(oRelat,"HIPOTESE"	,"REL",STR0018,,01,,) //"Hipotese"	
	TRCell():New(oRelat,"DTENT"		,"REL",STR0017,,08,,) //"Dt. Entrada"
	TRCell():New(oRelat,"DOCENT"	,"REL",STR0023,,TamSX3("F2_DOC")[1],,) //"Nota Fiscal"
	TRCell():New(oRelat,"FORNEC"	,"REL",STR0008,,06,,) //"Fornecedor"
	TRCell():New(oRelat,"BSERET"	,"REL",  Iif(lIcmsProp,"BC.IcmsSt Ent.",STR0009)  ,"@E 99,999,999,999.99",14,/*lPixel*/,/*{|| code-block de impressao }*/) //"Base de Calculo ICMS ST"
	TRCell():New(oRelat,"QTDENT" 	,"REL",STR0010,"@E 99,999,999,999.99",14,,) //"Quantidade"
	TRCell():New(oRelat,"ICMSST"	,"REL",STR0026,"@E 99,999,999,999.99",14,/*lPixel*/,/*{|| code-block de impressao }*/) //"Valor ICMSST"
	TRCell():New(oRelat,"BASRES"	,"REL",Iif(lIcmsProp,"BC.Ressar.",STR0011),"@E 99,999,999,999.99",14,,) //"Base de Calculo do Ressarcimento"
	TRCell():New(oRelat,"VALRES"   	,"REL",STR0012,"@E 999,999,999.99",14,,) //"Valor do Ressarcimento"
	TRCell():New(oRelat,"VALCUL"   	,"REL", Iif(lIcmsProp,"Ressarc.ST","Val.Acum.Ressar."),"@E 999,999,999.99",14,/*lPixel*/,/*{|| code-block de impressao }*/) //"Valor Acumulado do Ressarcimento"
	
	IF lAgrupaHip // Irá fazer agrupamento e quebra de página por código de hipótese.
		oBreak := TRBreak():New(oRelat,oRelat:Cell("HIPOTESE"),"",.T.,,.T.)
		TRFunction():New(oRelat:Cell("HIPOTESE"),NIL,"MAX",oBreak,,,,.F.,.F.) //"Hipotese"
	
		TRFunction():New(oRelat:Cell("VALCUL"),NIL,"MAX",oBreak,,,,.F.,.F.) //"Totalizador do valor de ST"
		oRelat:SetHeaderBreak(.T.)
	EndIF

EndIF

Return(oReport)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrint³ Autor ³Natalia Antonucci      ³ Data ³31/10/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os  ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ReportPrint(oReport,cMVEstado)

Local oQuadro		:= oReport:Section(1)
Local oRelat		:= oReport:Section(2)
Local oProd		
Local oSai
Local oTFont 		:= TFont():New('Arial',,09,.T.)
Local lAgrupaHip	:= Iif(MV_PAR03 == 1  .AND. cMVEstado=='SC',.T.,.F.)
Local cArqRel2	:= ''
Local cArqRel3	:= ''

If cMVEstado == 'MG'
	cArqRel2	:= TabTempProd()  
	cArqRel3	:= TabTempSai()
	oProd		:= oReport:Section(3)
	oSai		:= oReport:Section(4)
EndIF

SelRelR017(cMVEstado,mv_par01,mv_par02)

oQuadro:Init()
IF !cMVEstado == 'MG'
	If cMVEstado $ 'RS/ES'
		oReport:Say(300,20,STR0019,oTFont)
		oReport:Say(350,20,STR0020,oTFont)
		oReport:Say(400,20,STR0021,oTFont)
		oReport:Say(450,20,STR0022,oTFont)
	Elseif cMVEstado == 'SC'
	 	IF lAgrupaHip 	
		 	oReport:Say(300,20,STR0031,oTFont)
			oReport:Say(350,20,STR0032,oTFont)
			oReport:Say(400,20,STR0033,oTFont)	
			oReport:Say(300,1200,STR0034,oTFont)
			oReport:Say(350,1200,STR0035,oTFont)
			oReport:Say(400,1200,STR0036,oTFont)
		Else
		 	oReport:Say(300,20,STR0024,oTFont)
			oReport:Say(350,20,STR0025,oTFont) 
		EndIF
	
	Elseif cMVEstado == 'PR'
		oReport:Say(300,20,STR0029,oTFont)
	ElseIf cMVEstado == 'GO'
		oReport:Say(300,20,STR0024,oTFont)
	Elseif cMVEstado == 'RJ'
		 oReport:Say(300,20,STR0024,oTFont)
		oReport:Say(350,20,STR0025,oTFont)
	ElseIf cMVEstado == 'BA'
		oReport:Say(300,20,STR0024,oTFont)
	Else
	 	oReport:Say(300,20,STR0024,oTFont)
		oReport:Say(350,20,STR0025,oTFont)
	Endif	
EndIF
oQuadro:Finish()
oReport:SkipLine(10)    
oRelat:Print()
IF cMVEstado == 'MG'
	//As secoes 3 e 4 serão impressas somente para o Estado de Minas Gerais
	oReport:Section(3):Init()
	oProd:Print()
	oReport:Section(4):Init()
	oSai:Print()
EndIF

REL->(DbCloseArea())
FErase(cArqRel+GetDBExtension())
FErase(cArqRel+IndexExt())

If cMVEstado == 'MG'
	//Somente para Minas Gerais serão deletadas estas tabelas.
	PROD->(DbCloseArea())
	FErase(cArqRel2+GetDBExtension())
	FErase(cArqRel2+IndexExt())	
	
	SAI->(DbCloseArea())
	FErase(cArqRel3+GetDBExtension())
	FErase(cArqRel3+IndexExt())
EndIF

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSx1 ºAutor  ³Natalia Antonucci   º Data ³  31/10/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ajusta arquivo de perguntas do FISR017                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Ajustasx1() 

Local aHelpPor 	:= {}
Local aHelpEng	:= {}
Local aHelpSpa 	:= {}
Local cAlias	:= Alias()

Aadd(aHelpPor,"Informe a data de inicial para geração  ")
Aadd(aHelpPor,"do Relatorio.                           ")
Aadd(aHelpPor,"                                        ") 
//
Aadd(aHelpEng,"Informe a data de inicial para geração  ")
Aadd(aHelpEng,"do Relatorio.                           ")
Aadd(aHelpEng,"                                        ") 
//
Aadd(aHelpSpa,"Informe a data de inicial para geração  ")
Aadd(aHelpSpa,"do Relatorio.                           ")
Aadd(aHelpSpa,"                                        ") 
PutSx1("FISR017","01","Data Inicial ?","Data Inicial ?","Data Inicial ?","mv_ch1","D",08,0,0,"G","","","","","mv_par01","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}
//
Aadd(aHelpPor,"Informe a data de final para geração    ")
Aadd(aHelpPor,"do Relatorio.                           ")
Aadd(aHelpPor,"                                        ") 
//
Aadd(aHelpEng,"Informe a data de final para geração    ")
Aadd(aHelpEng,"do Relatorio.                           ")
Aadd(aHelpEng,"                                        ") 
//
Aadd(aHelpSpa,"Informe a data de final para geração    ")
Aadd(aHelpSpa,"do Relatorio.                           ")
Aadd(aHelpSpa,"                                        ") 
PutSx1("FISR017","02","Data Final ?","Data Final ?","Data Final ?","mv_ch2","D",08,0,0,"G","","","","","mv_par02","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}
Aadd(aHelpPor,"Informe se o relatório será grupado")
Aadd(aHelpPor,"considerando código da hipótese"     )
Aadd(aHelpPor,"                               "     )

aHelpEng	:=	aHelpSpa	:=	aHelpPor
PutSx1("FISR017", "03", "Agrupa por Hipótese?", "Agrupa por Hipótese?", "Agrupa por Hipótese?","mv_ch3", "C", 1, 0, 2,"C", "","","","","mv_par03", "1-Sim", "1-Sim",  "1-Sim", "","2-Não", "2-Não", "2-Não","", "", "", "", "", "","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}
Aadd(aHelpPor,"Informe se o relatório irá"        )
Aadd(aHelpPor,"considerar valor do ICMS Próprio.")
Aadd(aHelpPor,"                               "  )

aHelpEng	:=	aHelpSpa	:=	aHelpPor
PutSx1("FISR017", "04", "Considera ICMS Próprio?", "Considera ICMS Próprio?", "Considera ICMS Próprio?","mv_ch4", "C", 1, 0, 2,"C", "","","","","mv_par04", "1-Sim", "1-Sim",  "1-Sim", "","2-Não", "2-Não", "2-Não","", "", "", "", "", "","","","",aHelpPor,aHelpEng,aHelpSpa)


dbSelectArea(cAlias)

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ SelRelR017   ³Autor ³ Natalia Antonucci    ³Data³31/10/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Seleciona dados para emissao do relatorio 		          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 

Function SelRelR017(cMVEstado,dInicial,dFinal,lApur)
Local aCampos, lRet
Local nTotal 	:= 0
Local nValor 	:= 0
Local nTotICMS 	:= 0
Local cHipotese	:= ""
Local nAlq 		:= SuperGetMv("MV_ICMPAD") 
Local lAgrupaHip:=.F. 
Local lIcmsProp	:= .F.
Local aTotal	:= {}
Local nPos		:= {}
Local nAlqInt	:=SuperGetMv('MV_ICMPAD')
Local linclui	:= .F.

Default lApur := .F.     

If !lApur
	lAgrupaHip	:= Iif(MV_PAR03 == 1 .AND. cMVEstado == "SC",.T.,.F.) 
 	lIcmsProp	:= Iif(MV_PAR04 == 1 .AND. cMVEstado == "SC",.T.,.F.)
EndIf

lRet := .F.

DbSelectArea("SB1")	
SB1->(DbSetOrder(1))	
SB1->(dbSeek(xFilial("SB1")+SB1->B1_COD))  
if SB1->B1_PICM<>0 	
	nAlq := SB1->B1_PICM    
endif      

If cMVEstado == 'MG'
	aCampos:={ {"NCM" ,"C", TamSX3("B1_POSIPI")[1],0},;
	{"PRODUTO"     	,"C", TamSX3("B1_COD")[1],0},;
	{"DESCRPROD"     	,"C", TamSX3("B1_DESC")[1],0},;
	{"DOCENT"     	,"C", TamSX3("F1_DOC")[1],0},;
	{"EMISSAOE"      	,"D", 08,0},;
	{"CFOP"	      	,"C", 04,0},;
	{"QTDEE"	       ,"N", 14,2},;
	{"VLPROD"      	,"N", 14,2},;
	{"BASEENT"      	,"N", 14,2},;
	{"ALIQ"      		,"N", 05,2},;
	{"ICMSP"      	,"N", 14,2},;
	{"DESP"	      	,"N", 14,2},;
	{"MVA"	      		,"N", 6,2},;
	{"BASEENTST"     	,"N", 14,2},;
	{"ALIQI"	   		,"N", 5,2},;
	{"ICMSRET"      	,"N", 14,2},;
	{"DOCSAI"    		,"C", TamSX3("F2_DOC")[1],0},;
	{"EMISSAOS"      	,"D", 08,0},;
	{"QTDES"	       ,"N", 14,2},;
	{"CALCICMS1"     	,"N", 14,2},;
	{"CALCICMS2"     	,"N", 14,2},;
	{"CALCICMS3"     	,"N", 14,2},;
	{"CALCICMS4"     	,"N", 14,2}}
		
	cArqRel := CriaTrab(aCampos)
	dbUseArea(.T.,, cArqRel, "REL" )	
	IndRegua("REL",cArqRel,"NCM+DTOS(EMISSAOE)+DOCENT")
	
Else

	aCampos:={ {"DOCSAI" ,"C", TamSX3("F2_DOC")[1],0},;
	{"SERIES"     	,"C", 03,0},;
	{"DTSAI"      	,"D", 08,0},;
	{"ITSAI"     	,"C", 02,0},;
	{"PRODUT"      	,"C", TamSX3("B1_COD")[1],0},;
	{"QTDVDS"      	,"N", 11,2},;
	{"HIPOTESE"     ,"C", 01,0},;
	{"DTENT"      	,"D", 08,0},;
	{"DOCENT"      	,"C", TamSX3("F2_DOC")[1],0},;
	{"FORNEC"      	,"C", 06,0},;
	{"BSERET"      	,"N", 14,2},;
	{"QTDENT"      	,"N", 11,2},;
	{"BASRES"      	,"N", 14,2},;
	{"VALRES"      	,"N", 14,2},;
	{"VALCUL"      	,"N", 14,2},;
	{"ICMSST"      	,"N", 14,2},;
	{"ICMSS"      		,"N", 14,2},;
	{"DIFERENCA"  	    ,"N", 11,2},;
	{"ICMSE"      		,"N", 14,2},;
	{"BCICMSE"      	,"N", 14,2},;
	{"RECICMS"      	,"N", 14,2}}
	
	cArqRel := CriaTrab(aCampos)
	dbUseArea(.F.,, cArqRel, "REL", .F., .F. )
	IF lAgrupaHip
		IndRegua("REL",cArqRel,"HIPOTESE+DTOS(DTSAI)+DOCSAI")
	Else
		IndRegua("REL",cArqRel,"DTOS(DTSAI)+DOCSAI")
	EndIF
	
EndIF


dbSelectArea("CDM")
CDM->(dbSetOrder(4))
CDM->(dbSeek(xFilial("CDM")+Dtos(dInicial), .T. )) 
While !CDM->(Eof()) .And. xFilial("CDM") == CDM->CDM_FILIAL .And. CDM->CDM_DTSAI <= dFinal
 	If CDM->CDM_TIPO $ "ML" 
		dbSelectArea("SA1")
		SA1->(dbSetOrder(1))
		SA1->(MsSeek(xFilial("SA1")+CDM->CDM_CLIENT+CDM->CDM_LJCLI))
		dbSelectArea("SD2")
		SD2->(DbSetOrder (3))
		SD2->(MsSeek(xFilial("SD2")+CDM->CDM_DOCSAI+CDM->CDM_SERIES+CDM->CDM_CLIENT+CDM->CDM_LJCLI))
		dbSelectArea("SD1")
		SD1->(DbSetOrder (1))                                                                                                  
		SD1->(dbSeek(xFilial("SD1")+CDM->CDM_DOCENT+CDM->CDM_SERIEE+CDM->CDM_FORNEC+CDM->CDM_LJFOR+CDM->CDM_PRODUT))
		SB1->(dbSeek(xFilial("SB1")+CDM->CDM_PRODUT))

 		If cMVEstado $ 'RS/ES'
	 		Reclock("REL",.T.)                  
			REL->DOCSAI		:= CDM->CDM_DOCSAI 
			REL->SERIES		:= CDM->CDM_SERIES 
			REL->DTSAI		:= CDM->CDM_DTSAI 
			REL->ITSAI		:= CDM->CDM_ITSAI 
			REL->PRODUT		:= CDM->CDM_PRODUT 
			REL->QTDVDS		:= CDM->CDM_QTDVDS 	
			REL->HIPOTESE	:= Iif(substr(CDM->CDM_CFSAI,1,1) == "6","1",IIf(CDM->CDM_BSSRET > 0 .OR. CDM->CDM_BASMAN > 0,"2","3"))
			REL->DTENT		:= CDM->CDM_DTENT  
			REL->DOCENT		:= CDM->CDM_DOCENT  
			REL->FORNEC		:= CDM->CDM_FORNEC  
			REL->BSERET		:= IIf(CDM->CDM_BSERET > 0,CDM->CDM_BSERET,CDM->CDM_BASMAN) 
			REL->QTDENT		:= CDM->CDM_QTDENT 
			REL->BASRES		:= (REL->BSERET/CDM->CDM_QTDENT)*CDM->CDM_QTDVDS  
			REL->VALRES		:= (REL->BASRES *nAlq) /100   
			REL->VALCUL		:= REL->VALRES + nTotal      
			nTotal += REL->VALRES
			MsUnLock()	
   		ElseIf cMVEstado == 'SC'			
			
			If lAgrupaHip
				cHipotese:= Hipotese("SD1", "SD2", "SA1")				
				nPos := aScan (aTotal, {|aX|aX[1]==cHipotese })
				If nPos == 0
					aAdd(aTotal, {})
					nPos := Len(aTotal)
					aAdd (aTotal[nPos], cHipotese)
					aAdd (aTotal[nPos], 0)
					aAdd (aTotal[nPos], 0)				
				EndIF				
							
			Else
				cHipotese:= Iif(substr(CDM->CDM_CFSAI,1,1) == "6","1","2")			
			EndIF
			
			nValor := SD2->D2_PRCVEN + SD2->D2_IPI + SD2->D2_VALFRE + SD2->D2_DESPESA
	 		Reclock("REL",.T.)                 
			REL->DOCSAI		:= CDM->CDM_DOCSAI 
			REL->SERIES		:= CDM->CDM_SERIES 
			REL->DTSAI		:= CDM->CDM_DTSAI 
			REL->ITSAI		:= CDM->CDM_ITSAI 
			REL->PRODUT		:= CDM->CDM_PRODUT 
			REL->QTDVDS		:= CDM->CDM_QTDVDS 	
			REL->HIPOTESE	:= cHipotese//Iif(substr(CDM->CDM_CFSAI,1,1) == "6","1","2")
			REL->DTENT		:= CDM->CDM_DTENT  
			REL->DOCENT		:= CDM->CDM_DOCENT  
			REL->FORNEC		:= CDM->CDM_FORNEC  
			REL->BSERET		:= Iif(CDM->CDM_BSERET > 0,CDM->CDM_BSERET,CDM->CDM_BASMAN) 
			REL->QTDENT		:= CDM->CDM_QTDENT 
			REL->BASRES		:= Iif(SA1->A1_SIMPNAC=="1",(((nValor/CDM->CDM_QTDENT)*CDM->CDM_QTDVDS)*(70/100)*(SD1->D1_MARGEM/100)),(REL->BSERET /CDM->CDM_QTDENT)*CDM->CDM_QTDVDS)  
			REL->VALRES		:= Iif(SA1->A1_SIMPNAC=="1",(REL->BASRES*nAlq)/100,Iif(CDM->CDM_BASMAN > 0, ((SD1->D1_ICMNDES/CDM->CDM_QTDENT)*CDM->CDM_QTDVDS),((SD1->D1_ICMSRET/CDM->CDM_QTDENT)*CDM->CDM_QTDVDS)))  
			REL->VALCUL		:= REL->VALRES + Iif(lAgrupaHip,aTotal[nPos][2],nTotal)
			If lIcmsProp
				REL->ICMSE			:= (SD1->D1_VALICM/CDM->CDM_QTDENT)*CDM->CDM_QTDVDS
				REL->BCICMSE		:= (SD1->D1_BASEICM/CDM->CDM_QTDENT)*CDM->CDM_QTDVDS  
				REL->RECICMS		:= REL->ICMSE + Iif(lAgrupaHip,aTotal[nPos][3],nTotICMS)
			EndIF
				
			IF lAgrupaHip			
				aTotal[nPos][2]	+= REL->VALRES
		    	IF lIcmsProp
		    		aTotal[nPos][3]	+= REL->ICMSE
		    	EndIF
		    Else
		    	nTotal	+= REL->VALRES
		    	IF lIcmsProp
		    		nTotICMS	+= REL->ICMSE
		    	EndIF
		    EndIF
			
			MsUnLock()
		 ElseIf cMVEstado == 'PR'
	 		Reclock("REL",.T.)                 
			REL->DOCSAI		:= CDM->CDM_DOCSAI 
			REL->SERIES		:= CDM->CDM_SERIES 
			REL->DTSAI		:= CDM->CDM_DTSAI 
			REL->ITSAI		:= CDM->CDM_ITSAI 
			REL->PRODUT		:= CDM->CDM_PRODUT 
			REL->QTDVDS		:= CDM->CDM_QTDVDS 
			REL->ICMSS		:= CDM->CDM_ICMSAI 	
			REL->HIPOTESE	:= "1"
			REL->DTENT		:= CDM->CDM_DTENT  
			REL->DOCENT		:= CDM->CDM_DOCENT  
			REL->FORNEC		:= CDM->CDM_FORNEC  
			REL->ICMSST		:= Iif(SD1->D1_ICMSRET > 0,SD1->D1_ICMSRET,SD1->D1_ICMNDES)
			REL->QTDENT		:= CDM->CDM_QTDENT 
			REL->ICMSE		:= SD1->D1_VALICM 
			REL->DIFERENCA	:= Iif(SD1->D1_ICMSRET > 0,((CDM->CDM_ICMSAI/CDM->CDM_QTDVDS)-((SD1->D1_VALICM + SD1->D1_ICMSRET)/CDM->CDM_QTDENT)),((CDM->CDM_ICMSAI/CDM->CDM_QTDVDS)- CDM->CDM_ICMMAN))  
			REL->VALRES		:= If(REL->DIFERENCA<0,(REL->DIFERENCA)*(-1)*REL->QTDVDS,0)   
			REL->VALCUL		:= REL->VALRES + nTotal      
			nTotal += REL->VALRES
			MsUnLock()	
		ElseIf cMVEstado == 'GO'
			nValor := SD2->D2_PRCVEN + SD2->D2_IPI + SD2->D2_VALFRE + SD2->D2_DESPESA
	 		Reclock("REL",.T.)                 
			REL->DOCSAI		:= CDM->CDM_DOCSAI 
			REL->SERIES		:= CDM->CDM_SERIES 
			REL->DTSAI		:= CDM->CDM_DTSAI 
			REL->ITSAI		:= CDM->CDM_ITSAI 
			REL->PRODUT		:= CDM->CDM_PRODUT 
			REL->QTDVDS		:= CDM->CDM_QTDVDS 	
			REL->HIPOTESE	:= "1"
			REL->DTENT		:= CDM->CDM_DTENT  
			REL->DOCENT		:= CDM->CDM_DOCENT  
			REL->FORNEC		:= CDM->CDM_FORNEC  
			REL->BSERET		:= Iif(CDM->CDM_BSERET > 0,CDM->CDM_BSERET,CDM->CDM_BASMAN) 
			REL->QTDENT		:= CDM->CDM_QTDENT
			REL->BASRES		:= (REL->BSERET /CDM->CDM_QTDENT)*CDM->CDM_QTDVDS  
			REL->VALRES		:= Iif(CDM->CDM_BASMAN > 0, ((SD1->D1_ICMNDES/CDM->CDM_QTDENT)*CDM->CDM_QTDVDS),((SD1->D1_ICMSRET/CDM->CDM_QTDENT)*CDM->CDM_QTDVDS))  
			REL->VALCUL		:= REL->VALRES + nTotal      
			nTotal += REL->VALRES
			MsUnLock() 
		ElseIf cMVEstado == 'BA'
			nValor := SD2->D2_PRCVEN + SD2->D2_IPI + SD2->D2_VALFRE + SD2->D2_DESPESA
	 		Reclock("REL",.T.)                 
			REL->DOCSAI		:= CDM->CDM_DOCSAI 
			REL->SERIES		:= CDM->CDM_SERIES 
			REL->DTSAI		:= CDM->CDM_DTSAI 
			REL->ITSAI		:= CDM->CDM_ITSAI 
			REL->PRODUT		:= CDM->CDM_PRODUT 
			REL->QTDVDS		:= CDM->CDM_QTDVDS 	
			REL->HIPOTESE	:= "1"
			REL->DTENT		:= CDM->CDM_DTENT  
			REL->DOCENT		:= CDM->CDM_DOCENT  
			REL->FORNEC		:= CDM->CDM_FORNEC  
			REL->BSERET		:= Iif(CDM->CDM_BSERET > 0,CDM->CDM_BSERET,CDM->CDM_BASMAN) 
			REL->QTDENT		:= CDM->CDM_QTDENT
			REL->BASRES		:= (REL->BSERET /CDM->CDM_QTDENT)*CDM->CDM_QTDVDS  
			REL->VALRES		:= Iif(CDM->CDM_BASMAN > 0, ((SD1->D1_ICMNDES/CDM->CDM_QTDENT)*CDM->CDM_QTDVDS),((SD1->D1_ICMSRET/CDM->CDM_QTDENT)*CDM->CDM_QTDVDS))  
			REL->VALCUL		:= REL->VALRES + nTotal      
			nTotal += REL->VALRES
			MsUnLock() 
		ElseIf cMVEstado == 'RJ'

			cHipotese:= Iif(SA1->A1_SIMPNAC=="1","2","1")
			
			nValor := SD2->D2_PRCVEN + SD2->D2_IPI + SD2->D2_VALFRE + SD2->D2_DESPESA
	 		Reclock("REL",.T.)                 
			REL->DOCSAI		:= CDM->CDM_DOCSAI 
			REL->SERIES		:= CDM->CDM_SERIES 
			REL->DTSAI			:= CDM->CDM_DTSAI 
			REL->ITSAI			:= CDM->CDM_ITSAI 
			REL->PRODUT		:= CDM->CDM_PRODUT 
			REL->QTDVDS		:= CDM->CDM_QTDVDS 	
			REL->HIPOTESE		:= cHipotese
			REL->DTENT			:= CDM->CDM_DTENT  
			REL->DOCENT		:= CDM->CDM_DOCENT  
			REL->FORNEC		:= CDM->CDM_FORNEC  
			REL->ICMSST		:= Iif(SD1->D1_ICMSRET > 0,SD1->D1_ICMSRET,SD1->D1_ICMNDES)
			REL->BSERET		:= Iif(CDM->CDM_BSERET > 0,CDM->CDM_BSERET,CDM->CDM_BASMAN) 
			REL->QTDENT		:= CDM->CDM_QTDENT 
			REL->BASRES		:= (REL->BSERET /CDM->CDM_QTDENT)*CDM->CDM_QTDVDS
			REL->VALRES		:= Iif(CDM->CDM_BASMAN > 0,((SD1->D1_ICMNDES/CDM->CDM_QTDENT)*CDM->CDM_QTDVDS),((SD1->D1_ICMSRET/CDM->CDM_QTDENT)*CDM->CDM_QTDVDS))  
			REL->VALCUL		:= REL->VALRES + Iif(lAgrupaHip,aTotal[nPos][2],nTotal)
			If lIcmsProp
				REL->ICMSE		:= (SD1->D1_VALICM/CDM->CDM_QTDENT)*CDM->CDM_QTDVDS
				REL->BCICMSE	:= (SD1->D1_BASEICM/CDM->CDM_QTDENT)*CDM->CDM_QTDVDS  
				REL->RECICMS	:= REL->ICMSE + Iif(lAgrupaHip,aTotal[nPos][3],nTotICMS)
			EndIF
				
			IF lAgrupaHip			
				aTotal[nPos][2]	+= REL->VALRES
		    	IF lIcmsProp
		    		aTotal[nPos][3]	+= REL->ICMSE
		    	EndIF
		    Else
		    	nTotal	+= REL->VALRES
		    	IF lIcmsProp
		    		nTotICMS	+= REL->ICMSE
		    	EndIF
		    EndIF			
			MsUnLock()		
		ElseIf cMVEstado == 'MG'
				
				Reclock("REL",.T.)
				//----------------------
				//INFORMAÇÕES DO PRODUTO
				//----------------------                 
				REL->NCM			:= SB1->B1_POSIPI
				REL->PRODUTO		:= CDM->CDM_PRODUT
				REL->DESCRPROD	:= SB1->B1_DESC

				//------------------------------
				//INFORMAÇÕES DA NOTA DE ENTRADA
				//------------------------------				
				REL->DOCENT		:= CDM->CDM_DOCENT
				REL->EMISSAOE		:= CDM->CDM_DTENT
				REL->CFOP			:= SD1->D1_CF
				REL->QTDEE			:= CDM->CDM_QTDENT //COLUNA G
				REL->VLPROD		:= SD1->D1_VUNIT
				REL->BASEENT		:= SD1->D1_BASEICM
				REL->ALIQ			:= SD1->D1_PICM
				REL->ICMSP			:= SD1->D1_VALICM //COLUNA - K
				REL->DESP			:= SD1->(D1_VALFRE+D1_SEGURO+D1_DESPESA)
				REL->MVA			:= SD1->D1_MARGEM
				REL->BASEENTST	:= CDM->CDM_BSERET
				REL->ALIQI			:= nAlqInt
				REL->ICMSRET		:= SD1->D1_ICMSRET //COLUNA - P

				//----------------------------
				//INFORMAÇÕES DA NOTA DE SAÍDA
				//----------------------------				
				REL->DOCSAI		:= CDM->CDM_DOCSAI
				REL->EMISSAOS		:= CDM->CDM_DTSAI
				REL->QTDES			:= CDM->CDM_QTDVDS //COLUNA - S

				//---------------------------------------------------------
				//VALORES COM RESSARCIMENTO DE ST E CRÉDITO DO ICMS PRÓPRIO
				//---------------------------------------------------------				
				REL->CALCICMS1	:= Round(REL->ICMSRET / CDM->CDM_QTDENT,2) //COLUNA T
				REL->CALCICMS2	:= Round(REL->CALCICMS1 * CDM->CDM_QTDVDS,2) //COLUNA U
				REL->CALCICMS3	:= Round(REL->ICMSP/CDM->CDM_QTDENT,2) //COLUNA - V
				REL->CALCICMS4	:= Round(REL->CALCICMS3 * REL->QTDES,2) //COLUNA W
				
				//---------------------------------------------------------
				//Atualiza as tabelas para os demais relatórios de MG
				//---------------------------------------------------------
				
				//TABELA DE PRODUTOS
				linclui:= !PROD->(MsSeek(CDM->CDM_PRODUT+SB1->B1_POSIPI))
				Reclock("PROD",linclui)				
				If linclui
					PROD->NCM			:=	SB1->B1_POSIPI
					PROD->PRODUTO		:=	CDM->CDM_PRODUT
					PROD->DESCRPROD	:=	SB1->B1_DESC
					PROD->UNID			:=	SB1->B1_UM
					PROD->QTDES		:=  CDM->CDM_QTDVDS
					PROD->CALCICMS1	:=	REL->CALCICMS2
					PROD->CALCICMS2	:=	REL->CALCICMS4				
				Else
					PROD->QTDES		+=  CDM->CDM_QTDVDS
					PROD->CALCICMS1	+=	REL->CALCICMS2
					PROD->CALCICMS2	+=	REL->CALCICMS4				
				EndIF
				PROD->(MsUnLock())				

				//TABELA DE DAS NOTAS DE SAÍDAS
				Reclock("SAI",.T.)
				SAI->DOCSAI		:=	CDM->CDM_DOCSAI
				SAI->EMISSAOS		:=	CDM->CDM_DTSAI
				SAI->CFOP			:=	CDM->CDM_CFSAI
				SAI->RAZSOC		:=	SA1->A1_NOME				
				SAI->ESTADO		:=  SA1->A1_EST				
				SAI->IE			:=	SA1->A1_INSCR
				SAI->CNPJ			:=	SA1->A1_CGC
				SAI->(MsUnLock())
		
		Else
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Grava os valores no formato do modelo padrão genérico para Estado não homologados.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			
			cHipotese:= Iif(SA1->A1_SIMPNAC=="1","2","1")
			
			nValor := SD2->D2_PRCVEN + SD2->D2_IPI + SD2->D2_VALFRE + SD2->D2_DESPESA
	 		Reclock("REL",.T.)                 
			REL->DOCSAI		:= CDM->CDM_DOCSAI 
			REL->SERIES		:= CDM->CDM_SERIES 
			REL->DTSAI			:= CDM->CDM_DTSAI 
			REL->ITSAI			:= CDM->CDM_ITSAI 
			REL->PRODUT		:= CDM->CDM_PRODUT 
			REL->QTDVDS		:= CDM->CDM_QTDVDS 	
			REL->HIPOTESE		:= cHipotese
			REL->DTENT			:= CDM->CDM_DTENT  
			REL->DOCENT		:= CDM->CDM_DOCENT  
			REL->FORNEC		:= CDM->CDM_FORNEC  
			REL->ICMSST		:= Iif(SD1->D1_ICMSRET > 0,SD1->D1_ICMSRET,SD1->D1_ICMNDES)
			REL->BSERET		:= Iif(CDM->CDM_BSERET > 0,CDM->CDM_BSERET,CDM->CDM_BASMAN) 
			REL->QTDENT		:= CDM->CDM_QTDENT 
			REL->BASRES		:= (REL->BSERET /CDM->CDM_QTDENT)*CDM->CDM_QTDVDS
			REL->VALRES		:= Iif(CDM->CDM_BASMAN > 0,((SD1->D1_ICMNDES/CDM->CDM_QTDENT)*CDM->CDM_QTDVDS),((SD1->D1_ICMSRET/CDM->CDM_QTDENT)*CDM->CDM_QTDVDS))  
			REL->VALCUL		:= REL->VALRES + Iif(lAgrupaHip,aTotal[nPos][2],nTotal)
			If lIcmsProp
				REL->ICMSE		:= (SD1->D1_VALICM/CDM->CDM_QTDENT)*CDM->CDM_QTDVDS
				REL->BCICMSE	:= (SD1->D1_BASEICM/CDM->CDM_QTDENT)*CDM->CDM_QTDVDS  
				REL->RECICMS	:= REL->ICMSE + Iif(lAgrupaHip,aTotal[nPos][3],nTotICMS)
			EndIF
				
			IF lAgrupaHip			
				aTotal[nPos][2]	+= REL->VALRES
		    	IF lIcmsProp
		    		aTotal[nPos][3]	+= REL->ICMSE
		    	EndIF
		    Else
		    	nTotal	+= REL->VALRES
		    	IF lIcmsProp
		    		nTotICMS	+= REL->ICMSE
		    	EndIF
		    EndIF
			
			MsUnLock()
		Endif
	Endif			
CDM->(DbSkip())
Enddo

IF lApur
	DbSelectArea("REL")
	REL->( DbCloseArea() )
EndIF

Return(nTotal)

//-------------------------------------------------------------------
/*/{Protheus.doc} Hipotese     
~Função que irá retornar o número da hipótese para a geração do relatório

@param		cAliasSD1	-> Alias da tabela SD1
			cAliasSD2  -> Alias da tabela SD2
			cAliasSA1	-> Alias da tabela SA2	

@return Código da hipótese da operação
		
@author Erick G. Dias
@since 18/10/2013
@version 11.80

/*/
//-------------------------------------------------------------------
Static Function Hipotese(cAliasSD1, cAliasSD2, cAliasSA1)

Local lAntecip	:= .F.
Local lProtoc		:= .F.
Local lSimples	:= .F.
Local cHipotese	:= ""

/*
Classificação da Hipótese:
-Antecipação quando houver valor no campo D1_VALANTI
-Substituído quando houver valor de ICMS ST na entrada nos campos D1_ICMNDES ou D1_ICMSRET;

-Se houver valor no campo D2_ICMSRET então existe protocolo 
-Se não houver valor no campo D2_ICMSRET então não existe protocolo.

Deverá verificar o cliente, se o campo A1_SIMPNAC estiver com opção 1, é venda para Simples Nacional
Se o campo A1_SIMPNAC estiver diferente de 1, então não é venda pra simples nacional.

Os códigos da hipóteses são:
1 - ICMSST Recolhido pelo Fornecedor (Entrada sem antecipação e saída com Protocolo/Convênio)
2 - ICMSST Recohlido pela Adquirente (Entrada com antecipação e saída com Protocolo/Convênio)
3 - ICMSST Recolhido pelo Fornecedor (Entrada sem antecipação e saída sem Protocolo/Convênio)
4 - ICMSST Recolhido pelo Adquirente (Entrada com antecipaçãp e saída sem Protocolo/Convênio)
5 - ICMSST Recolhido pelo Fornecedor (Entrada sem antecipação e saída para optante do Simples)
6 - ICMSST Recolhido pelo Adquitente (Entrada com antecipação e saída para optante do Simples)		
*/

lAntecip	:= iif ((cAliasSD1)->D1_VALANTI > 0,.T.,.F.)
lProtoc	:= iif ((cAliasSD2)->D2_ICMSRET > 0,.T.,.F.)
lSimples	:= iif ((cAliasSA1)->A1_SIMPNAC == "1",.T.,.F.)

Do Case
	Case lSimples
		cHipotese := IIF(lAntecip,"6","5")
	Case lProtoc
		cHipotese := IIF(lAntecip,"2","1")
	OtherWise
		cHipotese := IIF(lAntecip,"4","3")
EndCase

Return cHipotese
 

//-------------------------------------------------------------------
/*/{Protheus.doc} TabTempProd
 
Função que irá criar a tabela temporária para a geração do relatório 
para o Estado de Minas Gerais. Cria uma tabela temporária para gravação 
resumo por produto
 
@author Erick G. Dias
@since 18/09/2014
@version 11.80

/*/
//------------------------------------------------------------------- 
Static Function TabTempProd()
 
Local aCampos	:= {}
Local cArqRel2	:= '' 
 
 aCampos:={ {"NCM" ,"C", TamSX3("B1_POSIPI")[1],0},;
{"PRODUTO"     	,"C", TamSX3("B1_COD")[1],0},;
{"DESCRPROD"     	,"C", TamSX3("B1_DESC")[1],0},;
{"UNID"	     	,"C", TamSX3("B1_UM")[1],0},;
{"QTDES"	       ,"N", 11,2},;
{"CALCICMS1"     	,"N", 14,2},;
{"CALCICMS2"     	,"N", 14,2}}

cArqRel2 := CriaTrab(aCampos)
dbUseArea(.T.,, cArqRel2, "PROD")
IndRegua("PROD",cArqRel2,"PRODUTO+NCM")
 
Return cArqRel2

//-------------------------------------------------------------------
/*/{Protheus.doc} TabTempSai
 
Função que irá criar a tabela temporária para a geração do relatório 
para o Estado de Minas Gerais. Cria uma tabela temporária para gravação 
resumo das notas de saídas consideradas no cálculo para Restiruição do 
ICMS e ICMS ST
 
@author Erick G. Dias
@since 18/09/2014
@version 11.80

/*/
//-------------------------------------------------------------------
Static Function TabTempSai()
 
Local aCampos		:= {}
Local cArqRel3	:= '' 
 
aCampos:={{"DOCSAI","C", TamSX3("F2_DOC")[1],0},;
{"EMISSAOS"      	,"D", 08,0},;
{"CFOP"	      	,"C", 04,0},;
{"RAZSOC"     	,"C", 10,0},;
{"ESTADO"	      	,"C", TamSX3("A2_INSCR")[1],0},;
{"IE"		       ,"C", TamSX3("A2_INSCR")[1],0},;
{"CNPJ"     		,"C", 14,0}}
	
cArqRel3 := CriaTrab(aCampos)
dbUseArea(.T.,, cArqRel3, "SAI")
IndRegua("SAI",cArqRel3,"DOCSAI") 
 
Return cArqRel3