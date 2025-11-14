#INCLUDE "MATREQ2.CH"
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMATREQ2   บ Autor ณ Eduardo Dias       บ Data ณ  29/07/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina para impressใo de Dev. Guia Recep็ใo sem Nota Cred. บฑฑ
ฑฑบ          ณ Rotina de impressใo utilizado tecnologia TReport.          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function MATREQ2()
Local oReport := ReportDef()
oReport:PrintDialog()
Return      
             
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReportDef บ Autor ณ Eduardo Dias       บ Data ณ  29/07/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina de defini็ใo das c้lulas de impressใo.              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function ReportDef()
Local aOrdem	:= {RetTitle("D2_COD"),RetTitle("D2_EMISSAO")}
Local oReport   := TReport():New("MATREQ2",STR0010,"MTREQ2",{|oReport| ReportPrint(oReport,aOrdem)}, STR0010) //"RCD sem NCP"
Local oDados1 	:= TRSection():New(oReport,STR0011,{"SA2"})	//"Fornecedores"  
Local oDados2 	:= TRSection():New(oDados1,STR0003,{"SD2"},aOrdem) //"Dev. formulแrio rec."
Local oBreak	:= NIL
Local cPictVal	:= PesqPict("SB2","B2_VATU1")
Local cPictQtd	:= PesqPict("SB2","B2_QATU")

Pergunte(oReport:uParam,.F.)  

TRCell():New(oDados1,'A2_COD'    ,"TRBSD2",RetTitle("A2_COD"),/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) 
TRCell():New(oDados1,"A2_LOJA"   ,"TRBSD2",RetTitle("A2_LOJA"),/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDados1,"A2_NOME"   ,"TRBSD2",RetTitle("A2_NOME"),/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)

TRCell():New(oDados2,"D2_EMISSAO","TRBSD2",RetTitle("D2_EMISSAO"),/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) 
TRCell():New(oDados2,"D2_DOC"    ,"TRBSD2",RetTitle("D2_DOC"),/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDados2,SerieNfId("SD2",3,"D2_SERIE"),"TRBSD2",SerieNfId("SD2",7,"D2_SERIE"),/*Picture*/,SerieNfId("SD2",6,"D2_SERIE"),/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDados2,"D2_ITEM"   ,"TRBSD2",RetTitle("D2_ITEM"),/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDados2,"D2_COD"    ,"TRBSD2",RetTitle("D2_COD"),/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDados2,"D2_QUANT"  ,"TRBSD2",RetTitle("D2_QUANT"),/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDados2,"D2_PRCVEN" ,"TRBSD2",RetTitle("D2_PRCVEN"),/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDados2,"D2_TOTAL"  ,"TRBSD2",RetTitle("D2_TOTAL"),/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
TRCell():New(oDados2,"SALDOQTD"  ,"TRBSD2",STR0006,cPictQtd,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // "Saldo em Quantidade"
TRCell():New(oDados2,"SALDOVLR"  ,"TRBSD2",STR0007,cPictVal,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) // "Saldo em Valor"

oBreak := TRBreak():New(oDados1,oDados1:Cell("A2_COD"),"",.T.)
TRFunction():New(oDados2:Cell("SALDOVLR"),NIL,"SUM",oBreak,STR0004,/*cPicture*/,/*uFormula*/,.F.,.F.) //"Saldo Total em Valor"

oDados1:SetLineStyle()    
oDados1:SetHeaderPage()	
oDados2:SetTotalInLine(.F.)
	 
Return( oReport )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณReportPrint บ Autor ณ Eduardo Dias     บ Data ณ  29/07/10   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Rotina de impressใo conforme retorno da query.             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function ReportPrint(oReport,aOrdem)
Local oDados1	:= oReport:Section(1) 
Local oDados2	:= oReport:Section(1):Section(1)   
Local cQuebra := ""      
Local cOrderby:= "" 
Local cSelect := ""    

#IFNDEF TOP 
	Local cChaveInd := ""
	Local cArqTRB 	:= ""
	Local cArqInd   := ""
	Local cCondicao := ""  
	Local aCampos 	:= {	{"A2_COD" 	  ,"C", TamSX3("A2_COD")[1]		, TamSX3("A2_COD")[2]},;
						 	{"A2_LOJA"    ,"C", TamSX3("A2_LOJA")[1]	, TamSX3("A2_LOJA")[2]},;
						 	{"A2_NOME"    ,"C", TamSX3("A2_NOME")[1]	, TamSX3("A2_NOME")[2]},;
						 	{"D2_EMISSAO" ,"D", TamSX3("D2_EMISSAO")[1]	, TamSX3("D2_EMISSAO")[2]},;
						 	{"D2_DOC"     ,"C", TamSX3("D2_DOC")[1]		, TamSX3("D2_DOC")[2]},;
						 	{"D2_SERIE"   ,"C", TamSX3("D2_SERIE")[1]	, TamSX3("D2_SERIE")[2]},;
						 	IF SerieNfId("SD2",3,"D2_SERIE")<>"D2_SERIE"
						 		{"D2_SDOC"   ,"C", TamSX3("D2_SDOC")[1]	, TamSX3("D2_SDOC")[2]},;
						 	Endif
						 	{"D2_ITEM"    ,"C", TamSX3("D2_ITEM")[1]	, TamSX3("D2_ITEM")[2]},;
						 	{"D2_COD"     ,"C", TamSX3("D2_COD")[1]		, TamSX3("D2_COD")[2]},;
						 	{"D2_QUANT"   ,"N", TamSX3("D2_QUANT")[1]	, TamSX3("D2_QUANT")[2]},;
						 	{"D2_PRCVEN"  ,"N", TamSX3("D2_PRCVEN")[1]	, TamSX3("D2_PRCVEN")[2]},;
						 	{"D2_TOTAL"   ,"N", TamSX3("D2_TOTAL")[1]	, TamSX3("D2_TOTAL")[2]},;
						 	{"SALDOQTD"   ,"N", TamSX3("D2_QUANT")[1]	, TamSX3("D2_QUANT")[2]},;
						 	{"SALDOVLR"   ,"N", TamSX3("D2_TOTAL")[1]	, TamSX3("D2_TOTAL")[2]}	}

	//Chave do Indice
	If oDados2:GetOrder() == 1
		cOrderby := 'A2_COD+A2_LOJA+D2_COD+DTOS(D2_EMISSAO)'
	Else
		cOrderby := 'A2_COD+A2_LOJA+DTOS(D2_EMISSAO)+D2_COD'
	EndIf	                                 
	//Cria Aquivo de trabalho
	cArqTRB := CriaTrab(aCampos,.T.)
	//Criacao do Indice
	dbUseArea( .T., "DBFCDX", cArqTRB, "TRBSD2")
	IndRegua("TRBSD2",cArqTRB,cOrderby)
	("TRBSD2")->(dbSetOrder(1))

	dbSelectArea("SD2")
	SD2->(dbSetOrder(1))
	cArqInd   := CriaTrab(, .F.)
	cChaveInd := IndexKey()
	cCondicao := "DToS(D2_EMISSAO) >= '" +DToS(mv_par01) +"' .And. DToS(D2_EMISSAO) <= '" +DToS(mv_par02) +"' .And. "
	cCondicao += "D2_CLIENTE >= '" +mv_par03 +"' .And. D2_CLIENTE <= '" +mv_par04 +"' .And. "
	cCondicao += "D2_COD >= '" +mv_par05 +"' .And. D2_COD <= '" +mv_par06 +"' .And. D2_ESPECIE  == 'RCD'" 
	IndRegua("SD2",cArqInd,SD2->(IndexKey()), ,cCondicao, STR0008) //"Criando indice de trabalho"
	SD2->(RetIndex())

    While SD2->(!EOf())
		Reclock("TRBSD2",.T.)
		("TRBSD2")->(A2_COD)		:= SD2->D2_CLIENTE
		("TRBSD2")->(A2_LOJA)		:= SD2->D2_LOJA
		("TRBSD2")->(A2_NOME)		:= Posicione("SA2",1,xFilial("SA2")+SD2->(D2_CLIENTE+D2_LOJA),"A2_NOME")
		("TRBSD2")->(D2_EMISSAO)	:= SD2->D2_EMISSAO
		("TRBSD2")->(D2_DOC)		:= SD2->D2_DOC
		("TRBSD2")->(D2_SERIE)  	:= SD2->D2_SERIE
		If SerieNfId("SD2",3,"D2_SERIE")<>"D2_SERIE"
			("TRBSD2")->(D2_SDOC):= SD2->D2_SDOC
		Endif
		("TRBSD2")->(D2_ITEM)	:= SD2->D2_ITEM
		("TRBSD2")->(D2_COD)		:= SD2->D2_COD
		("TRBSD2")->(D2_QUANT)  	:= SD2->D2_QUANT
		("TRBSD2")->(D2_PRCVEN) 	:= SD2->D2_PRCVEN
		("TRBSD2")->(D2_TOTAL)  	:= SD2->D2_TOTAL
		("TRBSD2")->SALDOQTD    	:= SD2->D2_QUANT
		("TRBSD2")->SALDOVLR    	:= SD2->D2_TOTAL          
		("TRBSD2")->(MsUnlock())
		SD2->(DbSkip())
    End
	
	//-- Remove filtro
	SD2->(dbClearFil())
	If File(cArqInd+OrdBagExt())
	   Ferase(cArqInd+OrdBagExt())
	EndIf

	//Pesquisa NFs e abate saldo
	dbSelectArea("TRBSD2")	
	dbGoTop()
	SD2->(DbSetOrder(9))
	While !EOF()
		SD2->(dbSeek(xFilial('SD2')+("TRBSD2")->(A2_COD+A2_LOJA+D2_SERIE+D2_DOC+D2_ITEM)))
		While !SD2->(EOF()) .And. SD2->(D2_FILIAL+D2_CLIENTE+D2_LOJA+D2_SERIREM+D2_REMITO+D2_ITEMREM) == xFilial('SD2')+("TRBSD2")->(A2_COD+A2_LOJA+D2_SERIE+D2_DOC+D2_ITEM)
			If Substr(SD2->D2_ESPECIE,1,2) == "NC"
			 	RecLock("TRBSD2",.F.)
			 	SALDOQTD -= SD2->D2_QUANT
			 	SALDOVLR -= SD2->D2_TOTAL
			 	MsUnLock()
			EndIf
			SD2->(DbSkip())
		End
		dbSkip()
	End        
	dbGoTop()
#ELSE
	If oDados2:GetOrder() == 1
		cOrderBY := '%SA2.A2_COD,SA2.A2_LOJA,SD2RCD.D2_COD,SD2RCD.D2_EMISSAO%'
	Else
		cOrderBY := '%SA2.A2_COD,SA2.A2_LOJA,SD2RCD.D2_EMISSAO,SD2RCD.D2_COD%'
	EndIf
	
	cSelect:="%"
	cSelect+="SA2.A2_COD, SA2.A2_LOJA, SA2.A2_NOME, SD2RCD.D2_EMISSAO, SD2RCD.D2_DOC, SD2RCD.D2_SERIE,"
	If SerieNfId("SD2",3,"D2_SERIE")<>"D2_SERIE"
		cSelect+= "SD2RCD."+SerieNfId("SD2",3,"D2_SERIE")+","
	Endif	
	cSelect+="	SD2RCD.D2_ITEM, SD2RCD.D2_COD, SD2RCD.D2_QUANT, SD2RCD.D2_PRCVEN, SD2RCD.D2_TOTAL,"
	cSelect+="	SD2RCD.D2_QUANT - CASE WHEN SUM(SD2NCP.D2_QUANT) IS NULL THEN 0 ELSE SUM(SD2NCP.D2_QUANT) END AS SALDOQTD," 
	cSelect+="	SD2RCD.D2_TOTAL - CASE WHEN SUM(SD2NCP.D2_TOTAL) IS NULL THEN 0 ELSE SUM(SD2NCP.D2_TOTAL) END AS SALDOVLR"
	cSelect+="%"
	oDados1:BeginQuery()
	BeginSQL Alias "TRBSD2"
		SELECT %Exp:cSelect%
		FROM %Table:SD2% SD2RCD
			JOIN %Table:SA2% SA2 ON
				SA2.%NotDel% AND
				SA2.A2_FILIAL = %xFilial:SA2% AND
				SA2.A2_COD = SD2RCD.D2_CLIENTE AND
				SA2.A2_LOJA = SD2RCD.D2_LOJA			
			LEFT JOIN %Table:SD2% SD2NCP ON
				SD2NCP.D2_FILIAL  = %xFilial:SD2% AND 
				SD2NCP.D2_ESPECIE LIKE 'NC%' AND 
				SD2NCP.D2_CLIENTE = SD2RCD.D2_CLIENTE AND
				SD2NCP.D2_LOJA = SD2RCD.D2_LOJA AND
				SD2NCP.D2_REMITO  = SD2RCD.D2_DOC AND
				SD2NCP.D2_SERIREM = SD2RCD.D2_SERIE AND 
				SD2NCP.D2_ITEMREM = SD2RCD.D2_ITEM AND
				SD2NCP.%NotDel%
		WHERE SD2RCD.D2_EMISSAO >= %Exp:Dtos(mv_par01)% AND 
			SD2RCD.D2_EMISSAO <= %Exp:Dtos(mv_par02)% AND               
		    SD2RCD.D2_CLIENTE >= %Exp:mv_par03% AND 
		    SD2RCD.D2_CLIENTE <= %Exp:mv_par04% AND                    
		    SD2RCD.D2_COD >= %Exp:mv_par05% AND 
			SD2RCD.D2_COD <= %Exp:mv_par06% AND 
			SD2RCD.D2_FILIAL   =   %xFilial:SD2% AND
			SD2RCD.D2_ESPECIE  = 'RCD' AND
			SD2RCD.%NotDel%
		GROUP BY SA2.A2_COD, SA2.A2_LOJA, SA2.A2_NOME, SD2RCD.D2_EMISSAO, SD2RCD.D2_DOC, SD2RCD.D2_SERIE,
			SD2RCD.D2_ITEM, SD2RCD.D2_COD, SD2RCD.D2_QUANT, SD2RCD.D2_PRCVEN, SD2RCD.D2_TOTAL
		HAVING CASE WHEN SUM(SD2NCP.D2_QUANT) IS NULL THEN 0 ELSE SUM(SD2NCP.D2_QUANT) END < SD2RCD.D2_QUANT
		ORDER BY %Exp:cOrderby%
	EndSQL
	oDados1:EndQuery()
	oDados2:SetparentQuery() //utiliza a mesma query do oDados1   
	TcSetField("TRBSD2","D2_EMISSAO","D",TamSX3("D2_EMISSAO")[1],TamSX3("D2_EMISSAO")[2])
	TcSetField("TRBSD2","D2_QUANT","N",TamSX3("D2_QUANT")[1],TamSX3("D2_QUANT")[2])
	TcSetField("TRBSD2","D2_PRCVEN","N",TamSX3("D2_PRCVEN")[1],TamSX3("D2_PRCVEN")[2])
	TcSetField("TRBSD2","D2_TOTAL","N",TamSX3("D2_TOTAL")[1],TamSX3("D2_TOTAL")[2])
	TcSetField("TRBSD2","SALDOQTD","N",TamSX3("D2_QUANT")[1],TamSX3("D2_QUANT")[2])
	TcSetField("TRBSD2","SALDOVLR","N",TamSX3("D2_TOTAL")[1],TamSX3("D2_TOTAL")[2])
#ENDIF	    

dbSelectArea("TRBSD2")  
While !EOF()
	If SALDOQTD > 0
		oDados1:Init()
		oDados1:PrintLine()
		cQuebra := ("TRBSD2")->(A2_COD+A2_LOJA)
		oDados2:Init()
		While !EOF() .And. cQuebra == A2_COD+A2_LOJA
			oDados2:PrintLine()	
			dBSkip()
		End   
		oDados2:Finish()
		oDados1:Finish()
	Else
		dBSkip()
	EndIf                   
EndDo  

dbSelectArea("TRBSD2")
dbCloseArea()	        
	
Return