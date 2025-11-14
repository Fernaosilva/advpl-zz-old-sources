#INCLUDE "PROTHEUS.CH"
#INCLUDE "COMPGONL12.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ComPgOnl12³ Autor ³     Eduardo Dias      ³ Data ³ 23/08/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Monta painel com RCD's sem NCP					          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ComPgOnl2()				                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Array = { cClick, aCabec, aValores }                       ³±±
±±³          ³ cClick   = Funcao p/ execucao do duplo-click no browse     ³±±
±±³          ³ aCabec   = Array contendo o cabecalho                	  ³±±
±±³          ³ aValores = Array contendo os valores da lista       		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGACOM (Equador)		                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ComPgOnl12()
Local aCabec    := {}
Local aValores  := {}
Local aRet      := {}
Local cOrderBy  := ""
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
						 	{"D2_ITEM"    ,"C", TamSX3("D2_ITEM")[1]	, TamSX3("D2_ITEM")[2]},;
						 	{"D2_COD"     ,"C", TamSX3("D2_COD")[1]		, TamSX3("D2_COD")[2]},;
						 	{"D2_QUANT"   ,"N", TamSX3("D2_QUANT")[1]	, TamSX3("D2_QUANT")[2]},;
						 	{"D2_PRCVEN"  ,"N", TamSX3("D2_PRCVEN")[1]	, TamSX3("D2_PRCVEN")[2]},;
						 	{"D2_TOTAL"   ,"N", TamSX3("D2_TOTAL")[1]	, TamSX3("D2_TOTAL")[2]},;
						 	{"SALDOQTD"   ,"N", TamSX3("D2_QUANT")[1]	, TamSX3("D2_QUANT")[2]},;
						 	{"SALDOVLR"   ,"N", TamSX3("D2_TOTAL")[1]	, TamSX3("D2_TOTAL")[2]}	}
#ENDIF

//-- Utiliza mesmas perguntas do relatorio
Pergunte("MTREQ2",.F.)

aAdd(aCabec,RetTitle("D2_EMISSAO"))
aAdd(aCabec,RetTitle("A2_NOME"))
aAdd(aCabec,RetTitle("D2_DOC"))
aAdd(aCabec,RetTitle("D2_SERIE"))
aAdd(aCabec,RetTitle("D2_ITEM"))
aAdd(aCabec,RetTitle("D2_COD"))
aAdd(aCabec,RetTitle("D2_QUANT"))
aAdd(aCabec,RetTitle("D2_PRCVEN"))
aAdd(aCabec,RetTitle("D2_TOTAL"))
aAdd(aCabec,STR0001) //Saldo em Qtde
aAdd(aCabec,STR0002) //Saldo em Vlr

#IFDEF TOP
	cOrderBY := '%SD2RCD.D2_EMISSAO,SA2.A2_NOME,SD2RCD.D2_DOC,SD2RCD.D2_SERIE,SD2RCD.D2_ITEM%'
	BeginSQL Alias "TRBSD2"
	
	SELECT SA2.A2_COD, SA2.A2_LOJA, SA2.A2_NOME, SD2RCD.D2_EMISSAO, SD2RCD.D2_DOC, SD2RCD.D2_SERIE,
		SD2RCD.D2_ITEM, SD2RCD.D2_COD, SD2RCD.D2_QUANT, SD2RCD.D2_PRCVEN, SD2RCD.D2_TOTAL,  
		SD2RCD.D2_QUANT - CASE WHEN SUM(SD2NCP.D2_QUANT) IS NULL THEN 0 ELSE SUM(SD2NCP.D2_QUANT) END AS SALDOQTD, 
	    SD2RCD.D2_TOTAL - CASE WHEN SUM(SD2NCP.D2_TOTAL) IS NULL THEN 0 ELSE SUM(SD2NCP.D2_TOTAL) END AS SALDOVLR 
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
	TcSetField("TRBSD2","D2_EMISSAO","D",TamSX3("D2_EMISSAO")[1],TamSX3("D2_EMISSAO")[2])
	TcSetField("TRBSD2","D2_QUANT","N",TamSX3("D2_QUANT")[1],TamSX3("D2_QUANT")[2])
	TcSetField("TRBSD2","D2_PRCVEN","N",TamSX3("D2_PRCVEN")[1],TamSX3("D2_PRCVEN")[2])
	TcSetField("TRBSD2","D2_TOTAL","N",TamSX3("D2_TOTAL")[1],TamSX3("D2_TOTAL")[2])
	TcSetField("TRBSD2","SALDOQTD","N",TamSX3("D2_QUANT")[1],TamSX3("D2_QUANT")[2])
	TcSetField("TRBSD2","SALDOVLR","N",TamSX3("D2_TOTAL")[1],TamSX3("D2_TOTAL")[2])
#ELSE        
	//Chave do Indice
	cOrderby := 'DTOS(D2_EMISSAO)+A2_NOME+D2_DOC+D2_SERIE+D2_ITEM'
	
	//Cria Aquivo de trabalho
	cArqTRB := CriaTrab(aCampos,.T.)
	//Criacao do Indice
	dbUseArea( .T., "DBFCDX", cArqTRB, "TRBSD2")
	IndRegua("TRBSD2",cArqTRB,cOrderby)
	("TRBSD2")->(dbSetOrder(1))
    
	//-- Alimenta arquivo temporario com os RCD's
	dbSelectArea("SD2")
	dbSetOrder(1)
	cArqInd   := CriaTrab(, .F.)
	cChaveInd := IndexKey()
	cCondicao := "DToS(D2_EMISSAO) >= '" +DToS(mv_par01) +"' .And. DToS(D2_EMISSAO) <= '" +DToS(mv_par02) +"' .And. "
	cCondicao += "D2_CLIENTE >= '" +mv_par03 +"' .And. D2_CLIENTE <= '" +mv_par04 +"' .And. "
	cCondicao += "D2_COD >= '" +mv_par05 +"' .And. D2_COD <= '" +mv_par06 +"' .And. D2_ESPECIE  == 'RCD'"
	IndRegua("SD2",cArqInd,SD2->(IndexKey()), ,cCondicao, STR0003) //"Criando indice de trabalho"
	SD2->(RetIndex())
	
	While SD2->(!EOf())
		Reclock("TRBSD2",.T.)
		("TRBSD2")->(A2_COD)		:= SD2->D2_CLIENTE
		("TRBSD2")->(A2_LOJA)		:= SD2->D2_LOJA
		("TRBSD2")->(A2_NOME)		:= Posicione("SA2",1,xFilial("SA2")+SD2->(D2_CLIENTE+D2_LOJA),"A2_NOME")
		("TRBSD2")->(D2_EMISSAO)	:= SD2->D2_EMISSAO
		("TRBSD2")->(D2_DOC)		:= SD2->D2_DOC
		("TRBSD2")->(D2_SERIE)  	:= SD2->D2_SERIE
		("TRBSD2")->(D2_ITEM)		:= SD2->D2_ITEM
		("TRBSD2")->(D2_COD)		:= SD2->D2_COD
		("TRBSD2")->(D2_QUANT)  	:= SD2->D2_QUANT
		("TRBSD2")->(D2_PRCVEN)  	:= SD2->D2_PRCVEN
		("TRBSD2")->(D2_TOTAL)  	:= SD2->D2_TOTAL
		("TRBSD2")->SALDOQTD    	:= SD2->D2_QUANT
		("TRBSD2")->SALDOVLR    	:= SD2->D2_TOTAL          
		("TRBSD2")->(MsUnlock())
		SD2->(dbSkip())
    End
	
	//-- Remove filtro
	SD2->(DbClearFil())
	If File(cArqInd+OrdBagExt())
	   Ferase(cArqInd+OrdBagExt())
	EndIf

	//Pesquisa NFs e abate saldo
	dbSelectArea("TRBSD2")	
	dbGotop()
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
#ENDIF                

dbSelectArea("TRBSD2")	
While !EOF()
	If SALDOQTD > 0
		aAdd(aValores,{})
		aAdd(aTail(aValores),D2_EMISSAO)
		aAdd(aTail(aValores),A2_NOME)
		aAdd(aTail(aValores),D2_DOC)
		aAdd(aTail(aValores),D2_SERIE)
		aAdd(aTail(aValores),D2_ITEM)
		aAdd(aTail(aValores),D2_COD)
		aAdd(aTail(aValores),TransForm(D2_QUANT,PesqPictQt("D2_QUANT")))
		aAdd(aTail(aValores),TransForm(D2_PRCVEN,PesqPictQt("D2_PRCVEN")))
		aAdd(aTail(aValores),TransForm(D2_TOTAL,PesqPictQt("D2_TOTAL")))
		aAdd(aTail(aValores),TransForm(SALDOQTD,PesqPictQt("D2_QUANT")))
		aAdd(aTail(aValores),TransForm(SALDOVLR,PesqPictQt("D2_TOTAL")))
	EndIf 
	dbSkip()
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Preenche array do Painel de Gestao                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRet := {/*cClick*/, aCabec, aValores} 

dbSelectArea("TRBSD2")
dbCloseArea()

Return aRet