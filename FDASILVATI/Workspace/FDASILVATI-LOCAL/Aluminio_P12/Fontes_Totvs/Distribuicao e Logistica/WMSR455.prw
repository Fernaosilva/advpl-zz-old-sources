#INCLUDE "MATR255.CH" //#INCLUDE "WMSR455.CH"  
#INCLUDE "PROTHEUS.CH"

//--------------------------------------------------------
/*/{Protheus.doc} WMSR455
Saldo em Estoque.
@author felipe.m
@since 25/03/2015
@version 1.0
/*/
//--------------------------------------------------------
Function WMSR455()
Local oReport
	oReport:= ReportDef()
	oReport:PrintDialog()
Return Nil
//------------------------------------------------------------
//  Definições do relatório
//------------------------------------------------------------
Static Function ReportDef()
Local oReport
Local oSection1
Local oSection2
Local cTitle    := OemToAnsi(STR0001) // Posicao Detalhada do Estoque por Endereco
Local aOrdem    := {STR0005,STR0006}  //  Armazem + Grupo + Produto   //  Produto + Armazem
Local cAliasD14 := GetNextAlias()
Local nTamSX1   := Len(SX1->X1_GRUPO)
	
	// Criacao do componente de impressao
	// TReport():New
	// ExpC1 : Nome do relatorio
	// ExpC2 : Titulo
	// ExpC3 : Pergunte
	// ExpB4 : Bloco de codigo que sera executado na confirmacao da impressao
	// ExpC5 : Descricao
	oReport:= TReport():New("WMSR455",cTitle,"MTR255", {|oReport| ReportPrint(oReport,cAliasD14)},OemToAnsi(STR0002)+" "+OemToAnsi(STR0003)+" "+OemToAnsi(STR0004)) //##"Neste relat¢rio ‚ possivel obter uma posi‡„o de quantidade por  // produto/lote/endereco/status, o que permite o mapeamento perfeito  // de cada Endereco."

	// Ajusta grupo de perguntas (MTR255)
	dbSelectArea("SX1")
	If dbSeek(PADR("MTR255",nTamSX1)+"06") .And. X1_GSC == "C"
		Reclock("SX1",.f.)
		dbDelete()
		MsUnlock()
	EndIf	
	If dbSeek(PADR("MTR255",nTamSX1)+"07") .And. X1_GSC == "C"
		Reclock("SX1",.f.)
		dbDelete()
		MsUnlock()
	EndIf
	If dbSeek(PADR("MTR255",nTamSX1)+"08") .And. X1_GSC == "C"
		Reclock("SX1",.f.)
		dbDelete()
		MsUnlock()
	EndIf
	If dbSeek(PADR("MTR255",nTamSX1)+"09") .And. X1_GSC == "C"
		Reclock("SX1",.f.)
		dbDelete()
		MsUnlock()
	EndIf
	PutSx1("MTR255","06","Do Armazem         ?","+De Deposito       ?","From Warehouse     ?","mv_ch6","C",02,0,0,"G","","","","","mv_par06","","","","  ","","","","","","","","","","","","",{"Armazem inicial a ser considerado na"    ,"filtragem do cadastro de Produtos." },{"Inicial Warehouse to consider when"   ,"filtering th Product file."},{"Deposito inicial a ser considerada"	    ,"en el filtro del archivo de Producto."})
	PutSx1("MTR255","07","Ate o Armazem      ?","+Ate o Deposito    ?","To Warehouse       ?","mv_ch7","C",02,0,0,"G","","","","","mv_par07","","","","ZZ","","","","","","","","","","","","",{"Armazem final a ser considerado na"      ,"filtragem do cadastro de Produtos." },{"Final Warehouse to consider when"     ,"filtering th Product file."},{"Deposito final a ser considerada"       ,"en el filtro del archivo de Producto."})
	PutSx1("MTR255","08","Do Endereco        ?","+De Localizacion   ?","From Localization  ?","mv_ch8","C",15,0,0,"G","","","","","mv_par08","","","","","","","","","","","","","","","","",  {"Endereco inicial a ser considerado na","filtragem do cadastro de Produtos." },{"Inicial Localization to consider when","filtering th Product file."},{"Localizacion inicial a ser considerada"	,"en el filtro del archivo de Producto."})
	PutSx1("MTR255","09","Ate o Endereco     ?","+Ate Localizacion  ?","To Localization    ?","mv_ch9","C",15,0,0,"G","","","","","mv_par09","","","","","","","","","","","","","","","","",  {"Endereco final a ser considerado na"  ,"filtragem do cadastro de Produtos." },{"Final Localization to consider when"  ,"filtering th Product file."},{"Localizacion final a ser considerada"	,"en el filtro del archivo de Producto."})

	// Verifica as perguntas selecionadas (MTR255)

	// Variaveis utilizadas para parametros
	// mv_par01 Produto de
	// mv_par02 Produto ate
	// mv_par03 Situacao de
	// mv_par04 Situacao ate
	// mv_par05 Imprimir Normal/Ambos
	// mv_par06 Do Armazem
	// mv_par07 Ate o Armazem
	// mv_par08 Da Localizacao
	// mv_par09 Ate a Localizacao
	Pergunte(oReport:GetParam(),.F.)

	// Criacao das secoes utilizadas pelo relatorio
	// TRSection():New
	// ExpO1 : Objeto TReport que a secao pertence
	// ExpC2 : Descricao da seçao
	// ExpA3 : Array com as tabelas utilizadas pela secao. A primeira tabela
	//           sera considerada como principal para a seção.
	// ExpA4 : Array com as Ordens do relatório
	// ExpL5 : Carrega campos do SX3 como celulas
	//           Default : False
	// ExpL6 : Carrega ordens do Sindex
	//           Default : False
	// Section1
	oSection1 := TRSection():New(oReport,STR0025,{"D14","SB1"},aOrdem) // Posicao Detalhada do Estoque por Endereco
	oSection1:SetHeaderPage()

	TRCell():New(oSection1,'D14_LOCAL' ,'D14',/*Titulo*/,/*Picture*/,iif(tamsx3('D14_LOCAL')[1] < 12,12,tamsx3('D14_LOCAL')[1]),/*lPixel*/ ,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,'B1_GRUPO'  ,'SB1',/*Titulo*/,/*Picture*/,iif(tamsx3('B1_GRUPO')[1]  < 12,12,tamsx3('B1_GRUPO')[1]),/*lPixel*/  ,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,'BM_DESC'   ,'SBM',/*Titulo*/,/*Picture*/,iif(tamsx3('BM_DESC')[1]   < 12,12,tamsx3('BM_DESC')[1]),/*lPixel*/   ,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,'D14_PRDORI','D14',/*Titulo*/,/*Picture*/,iif(tamsx3('D14_PRDORI')[1]< 12,12,tamsx3('D14_PRDORI')[1]),/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,'D14_PRODUT','D14',/*Titulo*/,/*Picture*/,iif(tamsx3('D14_PRODUT')[1]< 12,12,tamsx3('D14_PRODUT')[1]),/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection1,'B1_DESC'   ,'SB1',/*Titulo*/,/*Picture*/,iif(tamsx3('B1_DESC')[1]   < 12,12,tamsx3('B1_DESC')[1]),/*lPixel*/   ,/*{|| code-block de impressao }*/)

	// oSection2
	oSection2 := TRSection():New(oSection1,STR0026,{"D14","SB1","SB8"},/*Ordem*/) // Posicao Detalhada do Estoque por Endereco
	oSection2:SetHeaderPage()

	TRCell():New(oSection2,'D14_LOTECT' ,'D14',/*Titulo*/,/*Picture*/,iif(tamsx3('D14_LOTECT')[1] < 10,10,tamsx3('BF_LOTECTL')[1]),/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection2,'D14_NUMLOT' ,'D14',/*Titulo*/,/*Picture*/,iif(tamsx3('D14_NUMLOT')[1] < 6,6,tamsx3('BF_NUMLOTE')[1]),/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection2,'B8_DTVALID' ,'SB8',/*Titulo*/,PesqPict('SB8','B8_DTVALID'),12,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection2,'D14_ENDER'  ,'D14',/*Titulo*/,/*Picture*/,iif(tamsx3('D14_ENDER')[1] < 12,12,tamsx3('D14_ENDER')[1]),/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection2,'D14_NUMSER' ,'D14',/*Titulo*/,/*Picture*/,iif(tamsx3('D14_NUMSER')[1] < 12,12,tamsx3('D14_NUMSER')[1]),/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection2,'B1_UM'      ,'SB1',/*Titulo*/,/*Picture*/,iif(tamsx3('B1_UM')[1] < 12,12,tamsx3('B1_UM')[1]),/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.T.)
	TRCell():New(oSection2,'D14_QTDEST' ,'D14',/*Titulo*/,/*Picture*/,18,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection2,'D14_QTDEPR' ,'D14',/*Titulo*/,/*Picture*/,18,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection2,'D14_QTDSPR' ,'D14',/*Titulo*/,/*Picture*/,18,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection2,'D14_QTDEMP' ,'D14',/*Titulo*/,/*Picture*/,18,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection2,'D14_QTDBLQ' ,'D14',/*Titulo*/,/*Picture*/,18,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.F.)
	TRCell():New(oSection2,'Disponivel' ,'D14', STR0023  ,PesqPict("D14","D14_QTDEST"),18,/*lPixel*/,/*{|| code-block de impressao }*/,,,"RIGHT",,,.F.)
	TRCell():New(oSection2,'D14_LOCAL'  ,'D14',/*Titulo*/,/*Picture*/,18,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.T.)
	TRCell():New(oSection2,'B1_GRUPO'   ,'SB1',/*Titulo*/,/*Picture*/,18,/*lPixel*/,/*{|| code-block de impressao }*/,,,,,,.T.)
Return(oReport)
//-----------------------------------------------------------
// Impressão do relatório
//-----------------------------------------------------------
Static Function ReportPrint(oReport, cAliasD14)
Local oSection1  := oReport:Section(1)
Local oSection2  := oReport:Section(1):Section(1)
Local nOrdem     := oSection1:GetOrder()
Local l300SalNeg := GetMv('MV_MT300NG', .F., .F.) // Indica se permite saldo negativo (DEFAULT = .F.)
Local lImpBlock  := (mv_par05==2)
Local lQuery     := .F.
Local cDescBloq, nBloqueio
Local oBreak
Local oFunction
Local cWhere
Local cOrderBy
Local cFilter, cIndex, cIndexDD
Local cProdAnt
Local cJoin
Local nTotBlock

// Prepara Arquivo de Trabalho p/Impressao
Local cFileTRB   := ""
Local aCampos    := {}

	// Definindo a Quebra
	oBreak := TRBreak():New(oSection1,{|| oSection1:Cell('D14_PRDORI'),oSection1:Cell('D14_PRODUT')},STR0028,.F.) // Total do Produto"

	// Defindo os totalizadores do relatorio
	oFunction := TRFunction():New(oSection2:Cell('D14_QTDEST'),NIL,"SUM",oBreak,NIL,/*Picture*/,/*uFormula*/,.F.,.F.)
	oFunction := TRFunction():New(oSection2:Cell('D14_QTDEPR'),NIL,"SUM",oBreak,NIL,/*Picture*/,/*uFormula*/,.F.,.F.)
	oFunction := TRFunction():New(oSection2:Cell('D14_QTDSPR'),NIL,"SUM",oBreak,NIL,/*Picture*/,/*uFormula*/,.F.,.F.)
	oFunction := TRFunction():New(oSection2:Cell('D14_QTDEMP'),NIL,"SUM",oBreak,NIL,/*Picture*/,/*uFormula*/,.F.,.F.)
	oFunction := TRFunction():New(oSection2:Cell('Disponivel'),NIL,"SUM",oBreak,NIL,/*Picture*/,/*uFormula*/,.F.,.F.)
	oFunction := TRFunction():New(oSection2:Cell('D14_QTDBLQ'),NIL,"SUM",oBreak,NIL,/*Picture*/,/*uFormula*/,.F.,.F.)

	// Determinando o titulo do Relatorio
	If nOrdem == 1
		oReport:SetTitle(oReport:Title()+" ("+STR0005+")") // Posicao Detalhada do Estoque por Endereco  // Armazem + Grupo + Produto
	ElseIf nOrdem == 2
		oReport:SetTitle(oReport:Title()+" ("+STR0006+")") // Posicao Detalhada do Estoque por Endereco  // Produto + Armazem
	Endif

	// Filtro do relatorio
	lQuery := .T.
	
	// Transforma parametros Range em expressao SQL
	MakeSqlExpr(oReport:GetParam())

	// Query do relatorio
	cWhere := "%"
	// Considera somente registros no D14 que possuirem quantidade maior que zero
 	If l300SalNeg 	
 		cWhere += "(D14.D14_QTDEST >= 0 OR D14.D14_QTDEST < 0)"
	Else // Considera somente registros no D14 que possuirem quantidade maior que zero
		cWhere += "D14.D14_QTDEST >= 0"
	EndIf
 	cWhere += "%"
 	
 	cJoin := "% D14_NUMLOT = Case When D14_NUMLOT <> '" + CriaVar("D14_NUMLOT",.F.) +"' Then SB8.B8_NUMLOTE Else '" + CriaVar("D14_NUMLOT",.F.) +"' END %"

	cOrderBy := "%" 	
 	If nOrdem == 1
		cOrderBy += "D14.D14_FILIAL, D14.D14_LOCAL, SB1.B1_GRUPO, D14.D14_PRDORI, D14.D14_PRODUT, D14.D14_ENDER,D14.D14_LOTECT, D14.D14_NUMLOT"
	ElseIf nOrdem == 2
		cOrderBy += "D14.D14_FILIAL, D14.D14_PRDORI, D14.D14_PRODUT, D14.D14_LOCAL, D14.D14_ENDER, D14.D14_LOTECT, D14.D14_NUMLOT"
	Endif	 
	cOrderBy += "%"
	 	
 	BEGIN REPORT QUERY oSection1
 	BeginSql Alias cAliasD14
		SELECT D14.D14_FILIAL, 
		       D14.D14_LOCAL,  
		       D14.D14_PRODUT,
		       D14.D14_PRDORI, 
		       SB1.B1_DESC,    
		       SB1.B1_GRUPO, 
		       D14.D14_ENDER,
		       D14.D14_NUMSER, 
		       D14.D14_LOTECT, 
		       D14.D14_NUMLOT, 
		       SB1.B1_UM,      
		       D14_QTDEST,
		       D14_QTDEPR, 
		       D14_QTDSPR, 
		       D14_QTDEMP, 
		       D14_QTDBLQ
		  FROM %table:D14% D14
		  JOIN %table:SB1% SB1 
		    ON SB1.B1_FILIAL  = %xFilial:SB1% 
		   AND SB1.%NotDel%
		   AND SB1.B1_COD     = D14_PRODUT
		  LEFT JOIN %table:SB8% SB8 
		    ON SB8.B8_FILIAL  = %xFilial:SB8%
		   AND SB8.%NotDel% 
		   AND SB8.B8_PRODUTO = D14_PRODUT 
		   AND	SB8.B8_LOCAL   = D14_LOCAL 
		   AND	SB8.B8_NUMLOTE = D14_NUMLOT 
		   AND	SB8.B8_LOTECTL = D14_LOTECT 
		   AND	SB8.B8_SALDO  <> 0
		 WHERE	D14.D14_FILIAL = %xFilial:D14% 
		   AND	D14.D14_PRODUT BETWEEN %Exp:mv_par01% AND %Exp:mv_par02% 
		   AND	D14.D14_LOCAL  BETWEEN %Exp:mv_par06% AND %Exp:mv_par07% 
		   AND D14.D14_ENDER  BETWEEN %Exp:mv_par08% AND %Exp:mv_par09%		    
		   AND	%Exp:cWhere% 
		   AND D14.%NotDel% 
		   AND	%Exp:cJoin%
		 ORDER BY %Exp:cOrderBy%
	EndSql 
	END REPORT QUERY oSection1
	
	// Posicionamento das tabelas
	TRPosition():New(oSection1,"SBM",1,{|| xFilial("SBM") + (cAliasD14)->B1_GRUPO}) 

	// Definindo as secoes filhas para utilizarem a query da secao pai
	oSection2:SetParentQuery()

	If nOrdem == 1
		oSection2:Cell('D14_LOCAL'):Hide()
		oSection2:Cell('D14_LOCAL'):HideHeader()
		oSection2:Cell('B1_GRUPO'):Hide()
		oSection2:Cell('B1_GRUPO'):HideHeader()
	ElseIf nOrdem ==2
		oSection1:Cell('D14_LOCAL'):Hide()
		oSection1:Cell('D14_LOCAL'):HideHeader()
		oSection1:Cell('B1_GRUPO'):Hide()
		oSection1:Cell('B1_GRUPO'):HideHeader()	
		oSection1:Cell('BM_DESC' ):Hide()
		oSection1:Cell('BM_DESC' ):HideHeader()	
	EndIf

	// Inicio da impressao do fluxo do relatorio
	oReport:SetMeter( D14->(LastRec()) )
	oSection1:Init()
	While !oReport:Cancel() .And. !(cAliasD14)->(Eof())
		oReport:SkipLine()
		oSection1:PrintLine() // Impressao da secao 1
		oReport:SkipLine()    
		cProdAnt := xFilial('D14')+(cAliasD14)->D14_LOCAL +(cAliasD14)->D14_PRODUT 
		While !(cAliasD14)->(Eof()) .And. xFilial('D14')+(cAliasD14)->D14_LOCAL +(cAliasD14)->D14_PRODUT == cProdAnt
			oSection2:Init()
			SB8->(dbSetOrder(3))
			SB8->( dbSeek( xFilial("SB8")+(cAliasD14)->(D14_PRODUT + D14_LOCAL + D14_LOTECTL + If(Rastro((cAliasD14)->D14_PRODUT, 'S'),(cAliasD14)->D14_NUMLOT,''))) )
			oSection2:Cell('B8_DTVALID'):SetValue(SB8->B8_DTVALID)
			oSection2:Cell('D14_QTDEST'):SetValue((cAliasD14)->D14_QTDEST)
			oSection2:Cell('D14_QTDEPR'):SetValue((cAliasD14)->D14_QTDEPR)
			oSection2:Cell('D14_QTDSPR'):SetValue((cAliasD14)->D14_QTDSPR)
			oSection2:Cell('D14_QTDEMP'):SetValue((cAliasD14)->D14_QTDEMP)
			oSection2:Cell('D14_QTDBLQ'):SetValue((cAliasD14)->D14_QTDBLQ)
			oSection2:Cell('Disponivel'):SetValue( oSection2:Cell('D14_QTDEST'):GetValue() - oSection2:Cell('D14_QTDSPR'):GetValue() - oSection2:Cell('D14_QTDEMP'):GetValue() - oSection2:Cell('D14_QTDBLQ'):GetValue()   )
			
			oReport:IncMeter()
			oSection2:PrintLine() // Impressao da secao 2
			
			(cAliasD14)->(dbSkip())
		EndDo
		oSection2:Finish()
	EndDo
	oSection1:Finish()
	(cAliasD14)->(DbCloseArea())
Return Nil