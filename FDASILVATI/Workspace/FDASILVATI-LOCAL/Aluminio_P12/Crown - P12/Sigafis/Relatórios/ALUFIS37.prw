#include "protheus.ch"
#INCLUDE "rwmake.ch"  
#INCLUDE "TOTVS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ALUFIS37 บAutor  ณ RICARDO LIMA       บ Data ณ  19/05/2016 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ  RELATORIO DE NOTAS FISCAIS DO LIVRO FISCAL                บฑฑ
ฑฑบ          ณ  Chamado: 353572                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FISCAL                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ 
ฑฑ                                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


User Function ALUFIS37()
Local oReport

 MontaPerg()
 Pergunte("ALUFIS37",.F.)	

 oReport := ReportDef()	
 oReport:PrintDialog()	

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ                    บ Data ณ  19/05/16   บฑฑ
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

oReport := TReport():New("ALUFIS36","Relacao de Notas Fiscais - Livro Fiscal","ALUFIS36",{|oReport| PrintReport(oReport)},"Este relatorio ira imprimir a relacao das Notas Fiscais com Base no Livro Fiscal conforme os parametros solicitados.")
oReport:SetDevice(4) // ABRE COM A SELECAO DE GERAR EM PLANILHA
oReport:SetLandscape()
oReport:SetTotalInLine(.F.)

oSection := TRSection():New(oReport,OemToAnsi("Notas Fiscais - Livros Fiscais"),{"SF3","SFT","SA1"},{"Data Entrada"})

TRCell():New(oSection,"F3_FILIAL","F3")
TRCell():New(oSection,"F3_ENTRADA","F3",/*nome campo*/,/*Picture*/,/*tamanho*/,/*lPixel*/,/*CodeBlock*/,"LEFT",.T.,"LEFT",,,.T.)
TRCell():New(oSection,"F3_EMISSAO","F3")
//TRCell():New(oSection,"F3_ESPECIE","F3")
TRCell():New(oSection,"F3_NFISCAL","F3")
TRCell():New(oSection,"F3_SERIE","F3")
//TRCell():New(oSection,"F3_CLIEFOR","F3")
//TRCell():New(oSection,"F3_LOJA","F3")
TRCell():New(oSection,"NOME",/*tabela*/,"Razใo Social")
TRCell():New(oSection,"CNPJ",/*tabela*/,"CNPJ","@R 99.999.999/9999-99")
TRCell():New(oSection,"IE",/*tabela*/,"Ins.Estadual","@!")
TRCell():New(oSection,"F3_CFO","F3")
TRCell():New(oSection,"F3_ESTADO","F3")
TRCell():New(oSection,"F3_VALCONT","F3") 
TRCell():New(oSection,"F3_BASEICM","F3") 
TRCell():New(oSection,"F3_VALICM","F3")
TRCell():New(oSection,"F3_ALIQICM","F3") 
TRCell():New(oSection,"F3_ISENICM","F3") 
TRCell():New(oSection,"F3_OUTRICM","F3") 
TRCell():New(oSection,"F3_BASEIPI","F3") 
TRCell():New(oSection,"F3_VALIPI","F3")
TRCell():New(oSection,"F3_ISENIPI","F3") 
TRCell():New(oSection,"F3_OUTRIPI","F3") 
TRCell():New(oSection,"F3_IPIOBS","F3")
TRCell():New(oSection,"F3_OBSICM","F3") 
TRCell():New(oSection,"F3_ICMSCOM","F3") 
TRCell():New(oSection,"F3_ICMSRET","F3") 
//TRCell():New(oSection,"F3_OBSERV","F3")
//TRCell():New(oSection,"F3_DTCANC","F3")
//TRCell():New(oSection,"MONITOR","F3") 
//TRCell():New(oSection,"FT_CHVNFE","F3",/*nome campo*/,"@!") 
//TRCell():New(oSection,"F3_IDENTFT","F3")   
TRCell():New(oSection,"FT_ESTOQUE","F3")
TRCell():New(oSection,"E2_VENCREA","F3")

	// QUEBRA DE PAGINA E TOTALIZADORES
	oBreak := TRBreak():New(oSection,oSection:Cell("F3_FILIAL"),"S",.F.)
	TRFunction():New(oSection:Cell("F3_VALCONT"),NIL,"SUM",oBreak,"",/*cPicture*/,/*uFormula*/,.F.,.F.)
	TRFunction():New(oSection:Cell("F3_VALICM") ,NIL,"SUM",oBreak,"",/*cPicture*/,/*uFormula*/,.F.,.F.)
	TRFunction():New(oSection:Cell("F3_VALIPI") ,NIL,"SUM",oBreak,"",/*cPicture*/,/*uFormula*/,.F.,.F.)

Return oReport


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ                    บ Data ณ  19/05/16   บฑฑ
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
Local cAliasTop := "F3"
Local cTpMov   := 'S'
Local cOrdSql  := '' 
Local _cretxml := {}

oSection:Init() 

 ndvc := oReport:NDevice
  
 IF MV_PAR05 = 1
  cTpMov := 'S'
  cOrdSql := 'F3_EMISSAO, F3_NFISCAL, F3_IDENTFT'
 ELSE
  cTpMov := 'E'
  cOrdSql := 'F3_ENTRADA, F3_NFISCAL, F3_IDENTFT'
 ENDIF

  BeginSql Alias cAliasTop

  Column F3_EMISSAO as Date
  Column F3_ENTRADA as Date
  Column F3_DTCANC  as Date
  Column E2_VENCREA as Date     
  
  	SELECT F3_FILIAL, F3_ENTRADA, F3_ESPECIE, F3_EMISSAO, F3_NFISCAL, F3_SERIE, FT_TIPO, F3_CLIEFOR, F3_LOJA, F3_CFO, F3_ESTADO, F3_VALCONT, F3_BASEICM, F3_VALICM, F3_ALIQICM, F3_ISENICM, F3_OUTRICM, F3_BASEIPI, F3_VALIPI, F3_ISENIPI, F3_OUTRIPI, F3_IPIOBS, F3_OBSICM, F3_ICMSCOM, F3_ICMSRET, F3_OBSERV, F3_DTCANC, F3_CHVNFE, FT_CHVNFE, F3_IDENTFT,FT.FT_ESTOQUE,NVL(E2_VENCREA,' ') E2_VENCREA
  	FROM %table:SF3% F3
	INNER JOIN %table:SFT% FT ON F3_FILIAL=FT_FILIAL AND F3_NFISCAL=FT_NFISCAL AND F3_SERIE=FT_SERIE AND F3_CLIEFOR=FT_CLIEFOR AND F3_LOJA=FT_LOJA AND F3_IDENTFT=FT_IDENTF3 AND F3_TIPO=FT_TIPO
    LEFT  JOIN %table:SE2% E2 ON E2.D_E_L_E_T_=' '   AND E2_FILIAL = F3_FILIAL AND E2_NUM = F3_NFISCAL AND E2_PREFIXO = F3_SERIE AND E2.E2_FORNECE = F3_CLIEFOR 
	WHERE F3_ENTRADA BETWEEN %EXP:DTOS(MV_PAR01)% AND %EXP:DTOS(MV_PAR02)%
	AND FT_TIPOMOV = %EXP:cTpMov%
	AND F3_FILIAL BETWEEN %EXP:MV_PAR03% AND %EXP:MV_PAR04%
	AND F3.%NotDel%
	AND FT.%NotDel%
	GROUP BY F3_FILIAL, F3_ENTRADA, F3_ESPECIE, F3_EMISSAO, F3_NFISCAL, F3_SERIE, FT_TIPO, F3_CLIEFOR, F3_LOJA, F3_CFO, F3_ESTADO, F3_VALCONT, F3_BASEICM, F3_VALICM, F3_ALIQICM, F3_ISENICM, F3_OUTRICM, F3_BASEIPI, F3_VALIPI, F3_ISENIPI, F3_OUTRIPI, F3_IPIOBS, F3_OBSICM, F3_ICMSCOM, F3_ICMSRET, F3_OBSERV,  F3_DTCANC, F3_CHVNFE, FT_CHVNFE, F3_IDENTFT,E2_VENCREA,FT.FT_ESTOQUE
	ORDER BY %EXP:cOrdSql%
  
  EndSql

oReport:SetMeter(RecCount())
 //FT_NFORI, FT_SERORI   - retirado devido ao chamado - 352937 
While !(cAliasTop)->(Eof())		

  If oReport:Cancel()		
    Exit	
  EndIf		
 	
 	IF (cAliasTop)->FT_TIPO $ 'D|B'
 	 IF MV_PAR05 = 1
 	  	   
 	   oSection:Cell("NOME"):SetValue(Posicione("SA2",1,xFilial("SA2")+(cAliasTop)->F3_CLIEFOR+(cAliasTop)->F3_LOJA,"A2_NOME"))
 	   oSection:Cell("CNPJ"):SetValue(Posicione("SA2",1,xFilial("SA2")+(cAliasTop)->F3_CLIEFOR+(cAliasTop)->F3_LOJA,"A2_CGC")) 	   
 	   oSection:Cell("IE")  :SetValue(Posicione("SA2",1,xFilial("SA2")+(cAliasTop)->F3_CLIEFOR+(cAliasTop)->F3_LOJA,"A2_INSCR"))
 	   
 	 ELSEIF MV_PAR05 = 2
 	   
 	   oSection:Cell("NOME"):SetValue(Posicione("SA1",1,xFilial("SA1")+(cAliasTop)->F3_CLIEFOR+(cAliasTop)->F3_LOJA,"A1_NOME"))
 	   oSection:Cell("CNPJ"):SetValue(Posicione("SA1",1,xFilial("SA1")+(cAliasTop)->F3_CLIEFOR+(cAliasTop)->F3_LOJA,"A1_CGC"))
 	   oSection:Cell("IE")  :SetValue(Posicione("SA1",1,xFilial("SA1")+(cAliasTop)->F3_CLIEFOR+(cAliasTop)->F3_LOJA,"A1_INSCR"))
 	   
 	 ENDIF
 	ELSE
 	    IF MV_PAR05 = 1
 	      	     
 	     oSection:Cell("NOME"):SetValue(Posicione("SA1",1,xFilial("SA1")+(cAliasTop)->F3_CLIEFOR+(cAliasTop)->F3_LOJA,"A1_NOME"))
 	     oSection:Cell("CNPJ"):SetValue(Posicione("SA1",1,xFilial("SA1")+(cAliasTop)->F3_CLIEFOR+(cAliasTop)->F3_LOJA,"A1_CGC"))
 	     oSection:Cell("IE")  :SetValue(Posicione("SA1",1,xFilial("SA1")+(cAliasTop)->F3_CLIEFOR+(cAliasTop)->F3_LOJA,"A1_INSCR"))
 	    ELSEIF MV_PAR05 = 2 	     
 	     
 	     oSection:Cell("NOME"):SetValue(Posicione("SA2",1,xFilial("SA2")+(cAliasTop)->F3_CLIEFOR+(cAliasTop)->F3_LOJA,"A2_NOME"))
 	     oSection:Cell("CNPJ"):SetValue(Posicione("SA2",1,xFilial("SA2")+(cAliasTop)->F3_CLIEFOR+(cAliasTop)->F3_LOJA,"A2_CGC"))
 	     oSection:Cell("IE")  :SetValue(Posicione("SA2",1,xFilial("SA2")+(cAliasTop)->F3_CLIEFOR+(cAliasTop)->F3_LOJA,"A2_INSCR"))
 	    ENDIF
 	ENDIF
 	 	
  //	_cretxml := RetStSf( (cAliasTop)->F3_SERIE + (cAliasTop)->F3_NFISCAL , (cAliasTop)->F3_CLIEFOR + (cAliasTop)->F3_LOJA , cTpMov , (cAliasTop)->F3_EMISSAO , (cAliasTop)->F3_FILIAL )
  //	oSection:Cell("MONITOR"):SetValue( _cretxml[1,1] ) 
 	
 		  
 		oSection:Cell("F3_VALCONT"):SetValue( iif( empty((cAliasTop)->F3_DTCANC),(cAliasTop)->F3_VALCONT,0) )
 		oSection:Cell("F3_BASEICM"):SetValue( iif( empty((cAliasTop)->F3_DTCANC),(cAliasTop)->F3_BASEICM,0) )
 		oSection:Cell("F3_VALICM") :SetValue( iif( empty((cAliasTop)->F3_DTCANC),(cAliasTop)->F3_VALICM ,0) )
 		oSection:Cell("F3_ALIQICM"):SetValue( iif( empty((cAliasTop)->F3_DTCANC),(cAliasTop)->F3_ALIQICM,0) )
 		oSection:Cell("F3_ISENICM"):SetValue( iif( empty((cAliasTop)->F3_DTCANC),(cAliasTop)->F3_ISENICM,0) )
 		oSection:Cell("F3_OUTRICM"):SetValue( iif( empty((cAliasTop)->F3_DTCANC),(cAliasTop)->F3_OUTRICM,0) )
 		oSection:Cell("F3_BASEIPI"):SetValue( iif( empty((cAliasTop)->F3_DTCANC),(cAliasTop)->F3_BASEIPI,0) )
 		oSection:Cell("F3_VALIPI") :SetValue( iif( empty((cAliasTop)->F3_DTCANC),(cAliasTop)->F3_VALIPI ,0) )
 		oSection:Cell("F3_ISENIPI"):SetValue( iif( empty((cAliasTop)->F3_DTCANC),(cAliasTop)->F3_ISENIPI,0) )
 		oSection:Cell("F3_OUTRIPI"):SetValue( iif( empty((cAliasTop)->F3_DTCANC),(cAliasTop)->F3_OUTRIPI,0) )
 		oSection:Cell("F3_IPIOBS") :SetValue( iif( empty((cAliasTop)->F3_DTCANC),(cAliasTop)->F3_IPIOBS ,0) )
 		oSection:Cell("F3_OBSICM") :SetValue( iif( empty((cAliasTop)->F3_DTCANC),(cAliasTop)->F3_OBSICM ,0) )
 		oSection:Cell("F3_ICMSCOM"):SetValue( iif( empty((cAliasTop)->F3_DTCANC),(cAliasTop)->F3_ICMSCOM,0) )
 		oSection:Cell("F3_ICMSRET"):SetValue( iif( empty((cAliasTop)->F3_DTCANC),(cAliasTop)->F3_ICMSRET,0) )
 	
 	  	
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
ฑฑบFuno    ณMontaPerg บ Autor ณ RICARDO LIMA       บ Data ณ  19/05/16   บฑฑ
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
                                 
Private bValid:=Nil 
Private cF3	:=Nil
Private cSXG	:=Nil
Private cPyme	:=Nil
Private cPerg := "ALUFIS37"

	PutSx1(cPerg,'01','Entrada De ?','Entrada De ?','Entrada De ?','mv_ch1','D',8,0,0,'G',bValid,cF3,cSXG,cPyme,'MV_PAR01')
	PutSx1(cPerg,'02','Entrada Ate?','Entrada Ate?','Entrada Ate?','mv_ch2','D',8,0,0,'G',bValid,cF3,cSXG,cPyme,'MV_PAR02') 
	PutSx1(cPerg,'03','Filial De  ?','Filial De  ?','Filial De  ?','mv_ch3','C',2,0,0,'G',bValid,cF3,cSXG,cPyme,'MV_PAR03')
	PutSx1(cPerg,'04','Filial Ate ?','Filial Ate ?','Filial Ate ?','mv_ch4','C',2,0,0,'G',bValid,cF3,cSXG,cPyme,'MV_PAR04')
	PutSx1(cPerg,'05','Tipo NF ?'   ,'Tipo NF ?'   ,'Tipo NF ?'   ,'mv_ch5','C',1,0,1,'C',bValid,cF3,cSXG,cPyme,'MV_PAR05',"Saida",,,,"Entrada",,)
	
Return

