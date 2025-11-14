#INCLUDE "PROTHEUS.CH"
#INCLUDE "COMPGONL11.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ComPgOnl1³ Autor ³     Eduardo Dias      ³ Data ³ 23/08/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Monta array para Painel de Gestao On-line Tipo 5:          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Array = { cClick, aCabec, aValores }                       ³±±
±±³          ³ cClick   = Funcao p/ execucao do duplo-click no browse     ³±±
±±³          ³ aCabec   = Array contendo o cabecalho                	  ³±±
±±³          ³ aValores = Array contendo os valores da lista       		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGACOM (Equador)										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ComPgOnl11()
Local aCabec   := {}
Local aValores := {}
Local aRet     := {}
Local cOrderBy := ""
#IFNDEF TOP
	Local cArqInd   := ""
	Local cChaveInd := ""
	Local cArqTRB 	:= ""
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
#ENDIF

Pergunte("MTREQ1",.F.)

//-- Monta cabecalho do painel
aAdd(aCabec,RetTitle("D1_DTDIGIT"))
aAdd(aCabec,RetTitle("A2_NOME"))
aAdd(aCabec,RetTitle("D1_DOC"))
aAdd(aCabec,RetTitle("D1_SERIE"))
aAdd(aCabec,RetTitle("D1_ITEM"))
aAdd(aCabec,RetTitle("D1_COD"))
aAdd(aCabec,RetTitle("D1_QUANT"))
aAdd(aCabec,RetTitle("D1_VUNIT"))
aAdd(aCabec,RetTitle("D1_TOTAL"))
aAdd(aCabec,STR0001) //Saldo em Qtde
aAdd(aCabec,STR0002) //Saldo em Vlr

#IFDEF TOP
	cOrderBY := '%SD1RCN.D1_DTDIGIT,SA2.A2_NOME,SD1RCN.D1_DOC,SD1RCN.D1_SERIE,SD1RCN.D1_ITEM%'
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
	GROUP BY SA2.A2_COD, SA2.A2_LOJA, SA2.A2_NOME, SD1RCN.D1_DTDIGIT, SD1RCN.D1_DOC, SD1RCN.D1_SERIE, 
			SD1RCN.D1_ITEM, SD1RCN.D1_COD, SD1RCN.D1_QUANT, SD1RCN.D1_VUNIT, SD1RCN.D1_TOTAL
	HAVING CASE WHEN SUM(SD1NF.D1_QUANT) IS NULL THEN 0 ELSE SUM(SD1NF.D1_QUANT) END < SD1RCN.D1_QUANT
	ORDER BY %Exp:cOrderby%       

	EndSQL

	TcSetField("TRBSD1","D1_DTDIGIT","D",TamSX3("D1_DTDIGIT")[1],TamSX3("D1_DTDIGIT")[2])
	TcSetField("TRBSD1","D1_QUANT","N",TamSX3("D1_QUANT")[1],TamSX3("D1_QUANT")[2])
	TcSetField("TRBSD1","D1_VUNIT","N",TamSX3("D1_VUNIT")[1],TamSX3("D1_VUNIT")[2])
	TcSetField("TRBSD1","D1_TOTAL","N",TamSX3("D1_TOTAL")[1],TamSX3("D1_TOTAL")[2])	
	TcSetField("TRBSD1","SALDOQTD","N",TamSX3("D1_QUANT")[1],TamSX3("D1_QUANT")[2])
	TcSetField("TRBSD1","SALDOVLR","N",TamSX3("D1_TOTAL")[1],TamSX3("D1_TOTAL")[2])	
#ELSE
	cOrderBY := 'DTOS(D1_DTDIGIT)+A2_NOME+D1_DOC+D1_SERIE+D1_ITEM'
	//Cria Aquivo de trabalho
	cArqTRB := CriaTrab(aCampos,.T.)
	//Criacao do Indice
	dbUseArea( .T., "DBFCDX", cArqTRB, "TRBSD1")
	IndRegua("TRBSD1",cArqTRB,cOrderBY)
	("TRBSD1")->(dbSetOrder(1))
	
	//-- Filtra RCN no SD1 e copia para o arquivo de trabalho
	dbSelectArea("SD1")
	SD1->(dbSetOrder(1))
	cArqInd   := CriaTrab(, .F.)
	cChaveInd := IndexKey()			 
	cCondicao := "DToS(D1_DTDIGIT) >= '" +Dtos(mv_par01) +"' .And. DToS(D1_DTDIGIT) <= '" +Dtos(mv_par02) +"' .And. "
	cCondicao += "D1_FORNECE >= '" +mv_par03 +"' .And. D1_FORNECE <= '" +mv_par04 +"' .And. "
	cCondicao += "D1_COD >= '" +mv_par05 +"' .And. D1_COD <= '" +mv_par06 +"' .And. "
	cCondicao += "D1_FILIAL >= '" +xFilial("SD2") +"' .And. D1_ESPECIE = 'RCN' .And. D1_QTDACLA > 0"
	IndRegua("SD1", cArqInd, SD1->(IndexKey()), , cCondicao, STR0003 ) //"Criando indice de trabalho"   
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
	SD1->(DbClearFil())
	If File(cArqInd+OrdBagExt())
	   FErase(cArqInd+OrdBagExt())
	EndIf
	
	//-- Subtrai do arquivo de trabalho as NFs encontradas
	dbSelectArea("TRBSD1")
	dbGoTop()
	SD1->(DbSetOrder(10))
	While !EOF()
		SD1->(dbSeek(xFilial('SD1')+("TRBSD1")->(A2_COD+A2_LOJA+D1_SERIE+D1_DOC+D1_ITEM)))	
		While !SD1->(EOF()) .And. SD1->(D1_FILIAL+D1_FORNECE+D1_LOJA+D1_SERIREM+D1_REMITO+D1_ITEMREM) == xFilial("SD1")+("TRBSD1")->(A2_COD+A2_LOJA+D1_SERIE+D1_DOC+D1_ITEM)
			If AllTrim(SD2->D2_ESPECIE) == "NF"
				Reclock("TRBSD1",.F.)
				SALDOQTD -= SD1->D1_QUANT
				SALDOVLR -= SD1->D1_TOTAL
				MsUnlock()
			EndIf
			SD1->(dbSkip())
		End
		dbSkip()
	End    
	dbGoTop()
#ENDIF                                

dbSelectArea("TRBSD1")
While !EOF()
	If SALDOQTD > 0
		aAdd(aValores,{})
		aAdd(aTail(aValores),D1_DTDIGIT)
		aAdd(aTail(aValores),A2_NOME)
		aAdd(aTail(aValores),D1_DOC)
		aAdd(aTail(aValores),D1_SERIE)
		aAdd(aTail(aValores),D1_ITEM)
		aAdd(aTail(aValores),D1_COD)
		aAdd(aTail(aValores),TransForm(D1_QUANT,PesqPictQt("D1_QUANT")))
		aAdd(aTail(aValores),TransForm(D1_VUNIT,PesqPictQt("D1_VUNIT")))
		aAdd(aTail(aValores),TransForm(D1_TOTAL,PesqPictQt("D1_TOTAL")))
		aAdd(aTail(aValores),TransForm(SALDOQTD,PesqPictQt("D1_QUANT")))
		aAdd(aTail(aValores),TransForm(SALDOVLR,PesqPictQt("D1_TOTAL")))
	EndIf
	dbSkip()
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Preenche array do Painel de Gestao                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRet := {/*cClick*/, aCabec, aValores} 

dbSelectArea("TRBSD1")
dbCloseArea()

Return aRet