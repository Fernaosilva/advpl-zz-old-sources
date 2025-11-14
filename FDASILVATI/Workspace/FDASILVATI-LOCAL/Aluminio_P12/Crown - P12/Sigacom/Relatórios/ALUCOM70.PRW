#include "protheus.ch"
#INCLUDE "rwmake.ch"  
#INCLUDE "TOTVS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ALUCOM70 บAutor  ณ RICARDO LIMA       บ Data ณ  22/08/2016 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ  RELATORIO DE NOTAS FISCAIS POR ITEM                       บฑฑ
ฑฑบ          ณ  Chamado: 352624                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FISCAL                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


User Function ALUCOM70()

Local oReport

 MontaPerg()
 Pergunte("ALUCOM70",.F.)	

 oReport := ReportDef()	
 oReport:PrintDialog()	

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ                    บ Data ณ  22/08/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function ReportDef()

Local oReport
Local oSection
Local oCell  
public oBreak

oReport := TReport():New("ALUCOM70","Relacao de Notas Fiscais por item.","ALUCOM70",{|oReport| PrintReport(oReport)},"Este relatorio ira imprimir a relacao das Notas Fiscais por Item conforme os parametros solicitados.")
oReport:SetLandscape()
oReport:SetTotalInLine(.F.)

oSection := TRSection():New(oReport,OemToAnsi("Notas Fiscais por Item"),{"SD1","SA2"},{"Data Entrada","Data Digita็ใo"})

TRCell():New(oSection,"D1_FILIAL"  ,"D1" , "Fil")
TRCell():New(oSection,"D1_DOC"     ,"D1")// , "N.Fiscal" ) // ,/*Picture*/,/*tamanho*/,/*lPixel*/,/*CodeBlock*/,"LEFT",.T.,"LEFT",,,.T.)
TRCell():New(oSection,"D1_SERIE"   ,"D1")
TRCell():New(oSection,"D1_FORNECE" ,"D1" , "Fornec.") 
TRCell():New(oSection,"D1_LOJA"    ,"D1")
TRCell():New(oSection,"A2_NREDUZ"  ,"D1")
TRCell():New(oSection,"D1_A_TBISS" ,"D1")
TRCell():New(oSection,"D1_CF"      ,"D1" , "CFOP")
TRCell():New(oSection,"D1_TES"     ,"D1" , "TES")
TRCell():New(oSection,"D1_EMISSAO" ,"D1")
TRCell():New(oSection,"D1_DTDIGIT" ,"D1")
TRCell():New(oSection,"D1_TOTAL"   ,"D1")
TRCell():New(oSection,"D1_VALPIS"  ,"D1")
TRCell():New(oSection,"D1_VALCOF"  ,"D1")
TRCell():New(oSection,"D1_VALCSL"  ,"D1")
TRCell():New(oSection,"D1_VALIRR"  ,"D1")
TRCell():New(oSection,"D1_VALINS"  ,"D1")
TRCell():New(oSection,"D1_VALISS"  ,"D1")
TRCell():New(oSection,"E2_VENCTO"  ,"D1" , "Vencimento")
//TRCell():New(oSection,"E2_VENCREA" ,"D1")
TRCell():New(oSection,"E2_VALOR"   ,"D1" , "Valor")


	// QUEBRA DE PAGINA E TOTALIZADORES
	oBreak := TRBreak():New(oSection,oSection:Cell("D1_FILIAL"),"S",.F.)
	TRFunction():New(oSection:Cell("D1_TOTAL")  ,NIL,"SUM",oBreak,"",/*cPicture*/,/*uFormula*/,.F.,.F.)
	TRFunction():New(oSection:Cell("D1_VALPIS") ,NIL,"SUM",oBreak,"",/*cPicture*/,/*uFormula*/,.F.,.F.)
	TRFunction():New(oSection:Cell("D1_VALCOF") ,NIL,"SUM",oBreak,"",/*cPicture*/,/*uFormula*/,.F.,.F.)
	TRFunction():New(oSection:Cell("D1_VALCSL") ,NIL,"SUM",oBreak,"",/*cPicture*/,/*uFormula*/,.F.,.F.)
	TRFunction():New(oSection:Cell("D1_VALIRR") ,NIL,"SUM",oBreak,"",/*cPicture*/,/*uFormula*/,.F.,.F.)
	TRFunction():New(oSection:Cell("D1_VALINS") ,NIL,"SUM",oBreak,"",/*cPicture*/,/*uFormula*/,.F.,.F.)
	TRFunction():New(oSection:Cell("D1_VALISS") ,NIL,"SUM",oBreak,"",/*cPicture*/,/*uFormula*/,.F.,.F.)
	TRFunction():New(oSection:Cell("E2_VALOR")  ,NIL,"SUM",oBreak,"",/*cPicture*/,/*uFormula*/,.F.,.F.)

Return oReport


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ                    บ Data ณ  22/08/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function PrintReport(oReport)


Local oSection := oReport:Section(1)
Local nOrdem   := oReport:Section(1):GetOrder() 
Local cAliasTop := "D1"
Local cOrdSql  := '' 
Local aRetFin := {}

oSection:Init() 

oSection:Cell("D1_FILIAL") :SetSize(TamSX3("D1_FILIAL")[1])
oSection:Cell("D1_DOC")    :SetSize(TamSX3("D1_DOC")[1])
oSection:Cell("D1_SERIE")  :SetSize(TamSX3("D1_SERIE")[1])
oSection:Cell("D1_FORNECE"):SetSize(TamSX3("D1_FORNECE")[1])
oSection:Cell("D1_LOJA")   :SetSize(TamSX3("D1_LOJA")[1])
oSection:Cell("A2_NREDUZ") :SetSize( 20 )
oSection:Cell("D1_A_TBISS"):SetSize(TamSX3("D1_A_TBISS")[1])
oSection:Cell("D1_CF")     :SetSize(TamSX3("D1_CF")[1])
oSection:Cell("D1_TES")    :SetSize(TamSX3("D1_TES")[1])
oSection:Cell("D1_EMISSAO"):SetSize(TamSX3("D1_EMISSAO")[1])
oSection:Cell("D1_DTDIGIT"):SetSize(TamSX3("D1_DTDIGIT")[1])
oSection:Cell("D1_TOTAL")  :SetSize(TamSX3("D1_TOTAL")[1])
oSection:Cell("D1_VALPIS") :SetSize(TamSX3("D1_VALPIS")[1])
oSection:Cell("D1_VALCOF") :SetSize(TamSX3("D1_VALCOF")[1])
oSection:Cell("D1_VALCSL") :SetSize(TamSX3("D1_VALCSL")[1])
oSection:Cell("D1_VALIRR") :SetSize(TamSX3("D1_VALIRR")[1])
oSection:Cell("D1_VALINS") :SetSize(TamSX3("D1_VALINS")[1])
oSection:Cell("D1_VALISS") :SetSize(TamSX3("D1_VALISS")[1])
oSection:Cell("E2_VENCTO") :SetSize(TamSX3("E2_VENCTO")[1] )
oSection:Cell("E2_VALOR")  :SetSize( 16 )
  
 IF nOrdem = 1

  BeginSql Alias cAliasTop

  Column D1_EMISSAO as Date
  Column D1_DTDIGIT as Date
	
	SELECT D1_FILIAL, D1_DOC, D1_SERIE, D1_FORNECE, D1_LOJA, A2_NREDUZ, D1_A_TBISS, D1_CF, D1_TES, D1_EMISSAO, D1_DTDIGIT, SUM(D1_TOTAL) D1_TOTAL, SUM(D1_VALPIS) D1_VALPIS, SUM(D1_VALCOF) D1_VALCOF, SUM(D1_VALCSL) D1_VALCSL, SUM(D1_VALIRR) D1_VALIRR, SUM(D1_VALINS) D1_VALINS, SUM(D1_VALISS) D1_VALISS
	FROM %table:SD1% D1
	INNER JOIN %table:SA2% A2 ON A2_COD=D1_FORNECE AND A2_LOJA=D1_LOJA AND A2.D_E_L_E_T_ = ' '	
	WHERE D1_CF IN ('1100','2100') 
	AND D1_EMISSAO BETWEEN %EXP:DTOS(MV_PAR01)% AND %EXP:DTOS(MV_PAR02)%
	AND D1_DTDIGIT BETWEEN %EXP:DTOS(MV_PAR03)% AND %EXP:DTOS(MV_PAR04)%
	AND D1_DOC BETWEEN  %EXP:MV_PAR05% AND %EXP:MV_PAR06%
	AND D1_SERIE BETWEEN  %EXP:MV_PAR07% AND %EXP:MV_PAR08%
	AND D1_FORNECE BETWEEN  %EXP:MV_PAR09% AND %EXP:MV_PAR11%
	AND D1_LOJA BETWEEN  %EXP:MV_PAR10% AND %EXP:MV_PAR12%
	AND D1_FILIAL BETWEEN  %EXP:MV_PAR13% AND %EXP:MV_PAR14%
	AND D1.%NotDel%
	GROUP BY D1_FILIAL, D1_DOC, D1_SERIE, D1_FORNECE, A2_NREDUZ, D1_LOJA, D1_A_TBISS, D1_CF, D1_TES, D1_EMISSAO, D1_DTDIGIT
	ORDER BY D1_FILIAL, D1_EMISSAO, D1_DOC, D1_SERIE
  
  EndSql
 
 ELSE
 
  BeginSql Alias cAliasTop

  Column D1_EMISSAO as Date
  Column D1_DTDIGIT as Date
	
	SELECT D1_FILIAL, D1_DOC, D1_SERIE, D1_FORNECE, D1_LOJA, A2_NREDUZ, D1_A_TBISS, D1_CF, D1_TES, D1_EMISSAO, D1_DTDIGIT, SUM(D1_TOTAL) D1_TOTAL, SUM(D1_VALPIS) D1_VALPIS, SUM(D1_VALCOF) D1_VALCOF, SUM(D1_VALCSL) D1_VALCSL, SUM(D1_VALIRR) D1_VALIRR, SUM(D1_VALINS) D1_VALINS, SUM(D1_VALISS) D1_VALISS
	FROM %table:SD1% D1
	INNER JOIN %table:SA2% A2 ON A2_COD=D1_FORNECE AND A2_LOJA=D1_LOJA AND A2.D_E_L_E_T_ = ' '
	WHERE D1_CF IN ('1100','2100') 
	AND D1_EMISSAO BETWEEN %EXP:DTOS(MV_PAR01)% AND %EXP:DTOS(MV_PAR02)%
	AND D1_DTDIGIT BETWEEN %EXP:DTOS(MV_PAR03)% AND %EXP:DTOS(MV_PAR04)%
	AND D1_DOC BETWEEN  %EXP:MV_PAR05% AND %EXP:MV_PAR06%
	AND D1_SERIE BETWEEN  %EXP:MV_PAR07% AND %EXP:MV_PAR08%
	AND D1_FORNECE BETWEEN  %EXP:MV_PAR09% AND %EXP:MV_PAR11%
	AND D1_LOJA BETWEEN  %EXP:MV_PAR10% AND %EXP:MV_PAR12%
	AND D1_FILIAL BETWEEN  %EXP:MV_PAR13% AND %EXP:MV_PAR14%
	AND D1.%NotDel%
	GROUP BY D1_FILIAL, D1_DOC, D1_SERIE, D1_FORNECE, A2_NREDUZ, D1_LOJA, D1_A_TBISS, D1_CF, D1_TES, D1_EMISSAO, D1_DTDIGIT
	ORDER BY D1_FILIAL, D1_DTDIGIT, D1_DOC, D1_SERIE
  
  EndSql
  
 ENDIF

oReport:SetMeter(RecCount())

While !(cAliasTop)->(Eof())		

  If oReport:Cancel()		
    Exit	
  EndIf	
  
  // Retorno dados do Financeiro
  
  aRetFin := u_ACOM07FN( (cAliasTop)->D1_FILIAL , (cAliasTop)->D1_FORNECE , (cAliasTop)->D1_LOJA , (cAliasTop)->D1_SERIE , (cAliasTop)->D1_DOC )
    
  oSection:Cell("E2_VALOR"):SetValue( aRetFin[1,1] ) 
  oSection:Cell("E2_VENCTO"):SetValue( STOD(aRetFin[2,1]) ) 
    		 	 		   	 	 	  
  oSection:PrintLine()
  
  oBreak:SetTitle('Total')	

  DbSelectArea(cAliasTop)	
  DbSkip()		
			
oReport:IncMeter()


End

oSection:Finish()

DbSelectArea(cAliasTop)	
DbCloseArea()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณACOM07FN  บ Autor ณ RICARDO LIMA       บ Data ณ  22/08/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ RETORNA DADOS DO FINANCEIRO                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa Auxiliar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function ACOM07FN( cFil , cForne , cLoj , cPref , cNum )

Local aRetDad := {}
Local cAliasTop := "E2"

 BeginSql Alias cAliasTop  

  SELECT E2_FILIAL, E2_FORNECE, E2_LOJA, E2_PREFIXO, E2_NUM, E2_VENCTO, SUM(E2_VALOR) E2_VALOR
  FROM %table:SE2% E2
  WHERE E2_FILIAL = %EXP:cFil% 
  AND E2_FORNECE = %EXP:cForne% 
  AND E2_LOJA = %EXP:cLoj% 
  AND E2_PREFIXO = %EXP:cPref% 
  AND E2_NUM = %EXP:cNum%
  AND E2.%NotDel%
  GROUP BY E2_FILIAL, E2_FORNECE, E2_LOJA, E2_PREFIXO, E2_NUM, E2_VENCTO
  
 EndSql
 
 if !(cAliasTop)->(Eof())
  AADD( aRetDad, { (cAliasTop)->E2_VALOR })
  AADD( aRetDad, { (cAliasTop)->E2_VENCTO })
 Else
  AADD( aRetDad, { " " })
  AADD( aRetDad, { " " })
 endif
 
DbSelectArea(cAliasTop)	
DbCloseArea()


Return(aRetDad)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณMontaPerg บ Autor ณ RICARDO LIMA       บ Data ณ  22/08/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ CRIA CONJUNTO DE PARAMETROS                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Programa Auxiliar                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function MontaPerg() 
                                 
Private bValid := Nil 
Private cF3	    := Nil
Private cA2    := "SA2"
Private cSXG	:= Nil
Private cPyme	:= Nil
Private cPerg  := "ALUCOM70"

	PutSx1(cPerg,'01','Emissใo De ?'    ,'Emissใo De ?'    ,'Emissใo De ?'    ,'mv_ch1','D',8,0,0,'G',bValid,cF3,cSXG,cPyme,'MV_PAR01')
	PutSx1(cPerg,'02','Emissใo Ate ?'   ,'Emissใo Ate?'    ,'Emissใo Ate?'    ,'mv_ch2','D',8,0,0,'G',bValid,cF3,cSXG,cPyme,'MV_PAR02') 	
	PutSx1(cPerg,'03','Digita็ใo De ?'  ,'Digita็ใo De ?'  ,'Digita็ใo De ?'  ,'mv_ch3','D',8,0,0,'G',bValid,cF3,cSXG,cPyme,'MV_PAR03')
	PutSx1(cPerg,'04','Digita็ใo Ate ?' ,'Digita็ใo Ate?'  ,'Digita็ใo Ate ?' ,'mv_ch4','D',8,0,0,'G',bValid,cF3,cSXG,cPyme,'MV_PAR04')	
	PutSx1(cPerg,'05','Nota De ?'       ,'Nota De  ?'      ,'Nota De ?'       ,'mv_ch5','C',9,0,0,'G',bValid,cF3,cSXG,cPyme,'MV_PAR05')
	PutSx1(cPerg,'06','Nota Ate ?'      ,'Nota Ate ?'      ,'Nota Ate ?'      ,'mv_ch6','C',9,0,0,'G',bValid,cF3,cSXG,cPyme,'MV_PAR06') 
	PutSx1(cPerg,'07','Serie De ?'      ,'Serie De  ?'     ,'Serie De ?'      ,'mv_ch7','C',3,0,0,'G',bValid,cF3,cSXG,cPyme,'MV_PAR07')
	PutSx1(cPerg,'08','Serie Ate ?'     ,'Serie Ate ?'     ,'Serie Ate ?'     ,'mv_ch8','C',3,0,0,'G',bValid,cF3,cSXG,cPyme,'MV_PAR08')	
	PutSx1(cPerg,'09','Fornecedor De ?' ,'Fornecedor De ?' ,'Fornecedor De ?' ,'mv_ch9','C',6,0,0,'G',bValid,cA2,cSXG,cPyme,'MV_PAR09')
	PutSx1(cPerg,'10','Lojal De ?'      ,'Lojal De  ?'     ,'Lojal De ?'      ,'mv_cha','C',2,0,0,'G',bValid,cF3,cSXG,cPyme,'MV_PAR10')	
	PutSx1(cPerg,'11','Fornecedor Ate ?','Fornecedor Ate ?','Fornecedor Ate ?','mv_chb','C',6,0,0,'G',bValid,cA2,cSXG,cPyme,'MV_PAR11')
	PutSx1(cPerg,'12','Loja Ate ?'      ,'Loja Ate ?'      ,'Loja Ate ?'      ,'mv_chc','C',2,0,0,'G',bValid,cF3,cSXG,cPyme,'MV_PAR12') 	
	PutSx1(cPerg,'13','Filial De ?'     ,'Filial De ?'     ,'Filial De ?'     ,'mv_chd','C',2,0,0,'G',bValid,cF3,cSXG,cPyme,'MV_PAR13')
	PutSx1(cPerg,'14','Filial Ate ?'    ,'Filial Ate ?'    ,'Filial Ate ?'    ,'mv_che','C',2,0,0,'G',bValid,cF3,cSXG,cPyme,'MV_PAR14')
	
Return