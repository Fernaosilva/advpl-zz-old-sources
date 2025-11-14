#INCLUDE "MATREQ1.CH"
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MATRNPC   º Autor ³ Eduardo Dias       º Data ³  29/07/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Rotina para impressão de Guia de Recepção sem NF           º±±
±±º          ³ Rotina de impressão utilizado tecnologia TReport.          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TOTVS                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MATREQ1()
Local oReport

oReport := ReportDef()
oReport:PrintDialog()
Return
             
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef º Autor ³ Eduardo Dias       º Data ³  29/07/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Rotina de definição das células de impressão.              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TOTVS                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static function ReportDef()
Local oDados1  
Local oDados2
Local oBreak
Local aOrdem    := {}
Local cPicture  := PesqPict("SB2","B2_VATU1")
Local cPicture2 := PesqPict("SB2","B2_QATU")

aAdd(aOrdem,STR0001)  // "Produto" 
aAdd(aOrdem,STR0002) // "Data Emissão"

oReport := TReport():New("MATREQ1",STR0003,"MTREQ1",{|oReport| ReportPrint(oReport,aOrdem)},STR0004) //"RCN sem NF" 

Pergunte("MTREQ1",.F.)

oDados1 := TRSection():New(oReport,STR0005,{"SA2"}) //"Fornecedor"  
oDados1 :SetLineStyle()    

oDados2 := TRSection():New(oDados1,STR0006,{"SD1"},aOrdem) //"formularios de recepção"  
oDados2 :SetTotalInLine(.F.)

TRCell():New(oDados1,'A2_COD'   ,'TRBSD1',RetTitle("A2_COD"),/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) 
TRCell():New(oDados1,"A2_LOJA"  ,'TRBSD1',RetTitle("A2_LOJA"),/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDados1,"A2_NOME"  ,'TRBSD1',RetTitle("A2_NOME"),/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

TRCell():New(oDados2,"D1_DTDIGIT",'TRBSD1',RetTitle("D1_DTDIGIT"),/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) 
TRCell():New(oDados2,"D1_DOC"    ,'TRBSD1',RetTitle("D1_DOC"),/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDados2,"D1_SERIE"  ,'TRBSD1',RetTitle("D1_SERIE"),/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDados2,"D1_ITEM"   ,'TRBSD1',RetTitle("D1_ITEM"),/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDados2,"D1_COD"    ,'TRBSD1',RetTitle("D1_COD"),/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDados2,"D1_QUANT"  ,'TRBSD1',RetTitle("D1_QUANT"),/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDados2,"D1_VUNIT"  ,'TRBSD1',RetTitle("D1_VUNIT"),/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDados2,"D1_TOTAL"  ,'TRBSD1',RetTitle("D1_TOTAL"),/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDados2,"SALDOQTD"  ,'TRBSD1',STR0007,cPicture2,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // "Saldo em Quantidade"
TRCell():New(oDados2,"SALDOVLR"  ,'TRBSD1',STR0008,cPicture,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // "Saldo em Valor"

oBreak := TRBreak():New(oDados1,oDados1:Cell("A2_COD"),"",.T.)
TRFunction():New(oDados2:Cell("SALDOVLR"),NIL,"SUM",oBreak,STR0009,/*cPicture*/,/*uFormula*/,.F.,.F.) //oBreak01 / "Saldo Total em Valor' 	
	 
oDados1:SetHeaderPage()	
Ferase ("TRBSD1"+OrdBagExt())
Return( oReport )
   
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrint º Autor ³ Eduardo Dias     º Data ³  29/07/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Rotina de impressão conforme retorno da query.             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TOTVS                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportPrint( oReport, aOrdem)
Local oDados1  := oReport:Section(1) 
Local oDados2  := oReport:Section(1):Section(1)   
Local cQuebra  := ""       
Local cOrderBy := ""

#IFNDEF TOP
	Local cChaveInd := ""
	Local cArqTRB 	:= ""
	Local cArqInd   := ""
	Local cCondicao := ""  
	Local aCampos 	:= {	{"A2_COD" 	  ,"C", TamSX3("A2_COD")[1]		, TamSX3("A2_COD")[2]},;
						 	{"A2_LOJA"    ,"C", TamSX3("A2_LOJA")[1]	, TamSX3("A2_LOJA")[2]},;
						 	{"A2_NOME"    ,"C", TamSX3("A2_NOME")[1]	, TamSX3("A2_NOME")[2]},;
						 	{"D1_DTDIGIT" ,"D", TamSX3("D1_DTDIGIT")[1]	, TamSX3("D1_DTDIGIT")[2]},;
						 	{"D1_DOC"     ,"C", TamSX3("D1_DOC")[1]		, TamSX3("D1_DOC")[2]},;
						 	{"D1_SERIE"   ,"C", TamSX3("D1_SERIE")[1]	, TamSX3("D1_SERIE")[2]},;
						 	{"D1_ITEM"    ,"C", TamSX3("D1_ITEM")[1]	, TamSX3("D1_ITEM")[2]},;
						 	{"D1_COD"     ,"C", TamSX3("D1_COD")[1]		, TamSX3("D1_COD")[2]},;
						 	{"D1_QUANT"   ,"N", TamSX3("D1_QUANT")[1]	, TamSX3("D1_QUANT")[2]},;
						 	{"D1_VUNIT"   ,"N", TamSX3("D1_VUNIT")[1]	, TamSX3("D1_VUNIT")[2]},;
						 	{"D1_TOTAL"   ,"N", TamSX3("D1_TOTAL")[1]	, TamSX3("D1_TOTAL")[2]},;
						 	{"SALDOQTD"   ,"N", TamSX3("D1_QUANT")[1]	, TamSX3("D1_QUANT")[2]},;
						 	{"SALDOVLR"   ,"N", TamSX3("D1_TOTAL")[1]	, TamSX3("D1_TOTAL")[2]}	}

	//Chave do Indice
	If oDados2:GetOrder() == 1
		cOrderBy := 'A2_COD+A2_LOJA+D1_COD+DTOS(D1_DTDIGIT)'
	Else
		cOrderBy := 'A2_COD+A2_LOJA+DTOS(D1_DTDIGIT)+D1_COD'
	EndIf	                                 	                                 
	//Cria Aquivo de trabalho
	cArqTRB := CriaTrab(aCampos,.T.)
	//Criacao do Indice
	dbUseArea( .T., "DBFCDX", cArqTRB, "TRBSD1")
	IndRegua("TRBSD1",cArqTRB,cOrderBy)
	("TRBSD1")->(dbSetOrder(1))
	dbSelectArea("SD1")
	SD1->(dbSetOrder(1))
	cArqInd   := CriaTrab(, .F.)
	cChaveInd := IndexKey()			 
	cCondicao := "DToS(D1_DTDIGIT) >= '" +DToS(mv_par01) +"' .And. DToS(D1_DTDIGIT) <= '" +DToS(mv_par02) +"' .And. "
	cCondicao += "D1_FORNECE  >= '" +mv_par03 +"' .And. D1_FORNECE <= '" +mv_par04 +"' .And. "
	cCondicao += "D1_COD      >= '" +mv_par05 +"' .And. D1_COD <= '" +mv_par06 +"' .And. "
	cCondicao += "D1_FILIAL   >= '" +xFilial("SD2") +"' .And. D1_ESPECIE  = 'RCN' .And. D1_QTDACLA > 0"
	IndRegua("SD1", cArqInd, SD1->(IndexKey()), , cCondicao, STR0011 ) //"Criando indice de trabalho"   
	SD1->(RetIndex())

    While SD1->(!EOf())
		Reclock("TRBSD1",.T.)
		("TRBSD1")->(A2_COD)		:= SD1->D1_FORNECE
		("TRBSD1")->(A2_LOJA)   	:= SD1->D1_LOJA
		("TRBSD1")->(A2_NOME)   	:= Posicione("SA2",1,xFilial("SA2")+SD1->(D1_FORNECE+D1_LOJA),"A2_NOME")
		("TRBSD1")->(D1_DTDIGIT)	:= SD1->D1_DTDIGIT
		("TRBSD1")->(D1_DOC)		:= SD1->D1_DOC
		("TRBSD1")->(D1_SERIE)		:= SD1->D1_SERIE
		("TRBSD1")->(D1_ITEM)		:= SD1->D1_ITEM
		("TRBSD1")->(D1_COD)		:= SD1->D1_COD
		("TRBSD1")->(D1_QUANT)		:= SD1->D1_QUANT
		("TRBSD1")->(D1_VUNIT)		:= SD1->D1_VUNIT
		("TRBSD1")->(D1_TOTAL)		:= SD1->D1_TOTAL  
		("TRBSD1")->SALDOQTD 		:= SD1->D1_QUANT
		("TRBSD1")->SALDOVLR 		:= SD1->D1_TOTAL
		("TRBSD1")->(MsUnlock()) 
		SD1->(DbSkip())
    End  
    
    //-- Remove filtro
	SD1->(dbClearFil())
	If File(cArqInd+OrdBagExt())
	   FErase(cArqInd+OrdBagExt())
	EndIf
	
	//Pesquisa NFs e abate saldo
	dbSelectArea("TRBSD1")	
	dbGoTop()
	SD1->(DbSetOrder(10))
	While !EOF()
		SD1->(dbSeek(xFilial('SD1')+("TRBSD1")->(A2_COD+A2_LOJA+D1_SERIE+D1_DOC+D1_ITEM)))	
		While !SD1->(EOF()) .And. SD1->(D1_FILIAL+D1_FORNECE+D1_LOJA+D1_SERIREM+D1_REMITO+D1_ITEMREM) == xFilial("SD1")+("TRBSD1")->(A2_COD+A2_LOJA+D1_SERIE+D1_DOC+D1_ITEM)
			If AllTrim(SD2->D2_ESPECIE) == "NF"
				Reclock("TRBSD1",.f.)
				SALDOQTD -= SD1->D1_QUANT
				SALDOVLR -= SD1->D1_TOTAL
				MsUnlock()
			EndIf
			SD1->(DbSkip())
		End
		dbSkip()
	End    
	dbGoTop()
#ELSE
	If oDados2:GetOrder() == 1
		cOrderBy := "%SA2.A2_COD,SA2.A2_LOJA,SD1RCN.D1_COD,SD1RCN.D1_DTDIGIT%"
	Else
		cOrderBy := "%SA2.A2_COD,SA2.A2_LOJA,SD1RCN.D1_DTDIGIT,SD1RCN.D1_COD%"
	EndIf

	oDados1:BeginQuery()
	BeginSQL Alias "TRBSD1"
	
	SELECT 	SA2.A2_COD, SA2.A2_LOJA, SA2.A2_NOME, SD1RCN.D1_DOC, SD1RCN.D1_DTDIGIT, SD1RCN.D1_DOC, 
		SD1RCN.D1_SERIE, SD1RCN.D1_ITEM, SD1RCN.D1_COD, SD1RCN.D1_QUANT, SD1RCN.D1_VUNIT, SD1RCN.D1_TOTAL,
		SD1RCN.D1_QUANT - CASE WHEN SUM(SD1NF.D1_QUANT) IS NULL THEN 0 ELSE SUM(SD1NF.D1_QUANT) END AS SALDOQTD,  
		SD1RCN.D1_TOTAL - CASE WHEN SUM(SD1NF.D1_TOTAL) IS NULL THEN 0 ELSE SUM(SD1NF.D1_TOTAL) END AS SALDOVLR                                           
	FROM %Table:SD1% SD1RCN          
		JOIN %Table:SA2% SA2 ON
			SA2.%NotDel% AND
			SA2.A2_FILIAL = %xFilial:SA2% AND
			SA2.A2_COD = SD1RCN.D1_FORNECE AND
			SA2.A2_LOJA = SD1RCN.D1_LOJA
		LEFT JOIN %Table:SD1% SD1NF ON
			SD1NF.D1_FILIAL = %xFilial:SD1% AND 
            SD1NF.D1_ESPECIE = 'NF' AND
            SD1NF.D1_REMITO = SD1RCN.D1_DOC AND
            SD1NF.D1_SERIREM = SD1RCN.D1_SERIE AND 
            SD1NF.D1_ITEMREM = SD1RCN.D1_ITEM AND
			SD1NF.%NotDel%
	WHERE SD1RCN.D1_DTDIGIT >= %Exp:Dtos(mv_par01)% AND 
        SD1RCN.D1_DTDIGIT <= %Exp:Dtos(mv_par02)% AND               
        SD1RCN.D1_FORNECE >= %Exp:mv_par03% AND 
        SD1RCN.D1_FORNECE <= %Exp:mv_par04% AND                    
        SD1RCN.D1_COD >= %Exp:mv_par05% AND 
	    SD1RCN.D1_COD <= %Exp:mv_par06% AND 
		SD1RCN.D1_FILIAL   =   %xFilial:SD2% AND
		SD1RCN.D1_ESPECIE  = 'RCN' AND
		SD1RCN.D1_QTDACLA > 0 AND
		SD1RCN.%NotDel%
	GROUP BY SA2.A2_COD, SA2.A2_LOJA, SA2.A2_NOME, SD1RCN.D1_DTDIGIT, SD1RCN.D1_DTDIGIT, SD1RCN.D1_DOC, 
		SD1RCN.D1_SERIE, SD1RCN.D1_ITEM, SD1RCN.D1_COD, SD1RCN.D1_QUANT, SD1RCN.D1_VUNIT, SD1RCN.D1_TOTAL
	HAVING CASE WHEN SUM(SD1NF.D1_QUANT) IS NULL THEN 0 ELSE SUM(SD1NF.D1_QUANT) END < SD1RCN.D1_QUANT				
	ORDER BY %Exp:cOrderby%       
	
	EndSQL 
	oDados1:EndQuery()
	oDados2:SetparentQuery() //utiliza a mesma query do oDados1
	
	TcSetField("TRBSD1","D1_DTDIGIT","D",TamSX3("D1_DTDIGIT")[1],TamSX3("D1_DTDIGIT")[2])
	TcSetField("TRBSD1","D1_QUANT","N",TamSX3("D1_QUANT")[1],TamSX3("D1_QUANT")[2])
	TcSetField("TRBSD1","D1_VUNIT","N",TamSX3("D1_VUNIT")[1],TamSX3("D1_VUNIT")[2])
	TcSetField("TRBSD1","D1_TOTAL","N",TamSX3("D1_TOTAL")[1],TamSX3("D1_TOTAL")[2])	
	TcSetField("TRBSD1","SALDOQTD","N",TamSX3("D1_QUANT")[1],TamSX3("D1_QUANT")[2])
	TcSetField("TRBSD1","SALDOVLR","N",TamSX3("D1_TOTAL")[1],TamSX3("D1_TOTAL")[2])	
#ENDIF
	
dbSelectArea("TRBSD1")
While !EOF()     
	If SALDOQTD > 0
		oDados1:Init()
		oDados1:PrintLine()
		cQuebra := A2_COD+A2_LOJA
		oDados2:Init()
		While !EOF() .And. cQuebra = A2_COD+A2_LOJA
			oDados2:PrintLine()	
			dbSkip()
		End                      
		oDados2:Finish()
		oDados1:Finish()
	Else
		dbSkip()
	EndIf
EndDo     

dbSelectArea("TRBSD1")
dbCloseArea()

Return