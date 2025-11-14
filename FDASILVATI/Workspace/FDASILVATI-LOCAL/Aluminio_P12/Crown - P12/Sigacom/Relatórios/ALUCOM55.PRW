#include "protheus.ch"
#INCLUDE "rwmake.ch"  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ALUCOM55  ³AUTOR: ³Ricardo Lima           ³DATA: ³ 16/06/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Relatorio Compras por Fornecedor de Importacao.            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Suprimentos - Aluminio                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³11/09/14³mudanca na consulta no banco para considerar  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³11/09/14³compartilhamento de tabelas.Chamado 304692    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³29/01/16³ CH 303631 - PROJETO A002/14 - UC DE CADASTRO ³±±
±±³               ³        ³ Utiliza SA2 compartilhado                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³15/01/18³Chamado 362811. Revisão Protheus 12           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


User Function ALUCOM55()

Local oReport

 MontaPerg("ALUCOM55")
 Pergunte("ALUCOM55",.F.)	

 oReport := ReportDef()	
 oReport:PrintDialog()	

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³ ricardo lima       º Data ³  16/06/2014 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  mostra tela para emissao do relatorio                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ReportDef()

Local oReport
Local oSection
public oBreak

oReport := TReport():New("Top Suppliers","Imprime relatorio de Top Suppliers","ALUCOM55",{|oReport| PrintReport(oReport)},"Este relatorio ira imprimir Top Suppliers, conforme os parametros solicitados.")
oReport:SetDevice(4) // ABRE COM A SELECAO DE GERAR EM PLANILHA
oReport:SetLandscape()

oSection := TRSection():New(oReport,OemToAnsi("Top Suppliers"),{"SF1","SD1","SA2","SF4"})	


Return oReport


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PrintReport ºAutor ³ RICARDO LIMA       º Data ³ 16/06/2014  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ GERA MASSA DA DADOS PARA EMISSAO DO RELATORIO               º±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PrintReport(oReport)


Local oSection := oReport:Section(1)
Local cAliasTop := "F1"
Local ndvc := 0
Local _cFrtIn := FormatIn(MV_PAR03,';')
Local _cTesNok := ""

IF MV_PAR04 = 1

	TRCell():New(oSection,"F1_FILIAL","F1")
	TRCell():New(oSection,"F1_FORNECE","F1")
	
	if ndvc = 4
	 TRCell():New(oSection,"A2_NOME","F1")
	 TRCell():New(oSection,"F1_LOJA","F1")
	 TRCell():New(oSection,"D1_COD","F1")
	 TRCell():New(oSection,"D1_CDESCRI","F1")
	else
	 TRCell():New(oSection,"A2_NOME","F1",,,30,)
	 TRCell():New(oSection,"F1_LOJA","F1")
	 TRCell():New(oSection,"D1_COD","F1")
	 TRCell():New(oSection,"D1_CDESCRI","F1",,,30,)
	endif
	TRCell():New(oSection,"F4_CODIGO","F1")
	TRCell():New(oSection,"TOTAL","F1",/*nome campo*/,"@E 999,999,999.99999",17)
	TRCell():New(oSection,"QUANT","F1",/*nome campo*/,"@E 9,999,999,999.9999",18)
	TRCell():New(oSection,"CUSTO","F1",/*nome campo*/,"@E 9,999,999,999.9999",18)
	TRCell():New(oSection,"CUSTOD","F1",/*nome campo*/,"@E 9,999,999,999.9999",18)
	TRCell():New(oSection,"VALICM","F1",/*nome campo*/,"@E 999,999,999.99999",17)
	TRCell():New(oSection,"VALIPI","F1",/*nome campo*/,"@E 999,999,999.99999",17)
	TRCell():New(oSection,"TOTLIQ","F1",/*nome campo*/,"@E 999,999,999.99999",17)

ELSEIF MV_PAR04 = 2

	TRCell():New(oSection,"F1_FILIAL","F1")
	TRCell():New(oSection,"F1_FORNECE","F1")
	TRCell():New(oSection,"A2_NOME","F1")
	TRCell():New(oSection,"F1_LOJA","F1")	
	TRCell():New(oSection,"TOTAL","F1",/*nome campo*/,"@E 999,999,999.99999",17)
	TRCell():New(oSection,"QUANT","F1",/*nome campo*/,"@E 9,999,999,999.9999",18)
	TRCell():New(oSection,"CUSTO","F1",/*nome campo*/,"@E 9,999,999,999.9999",18)
	TRCell():New(oSection,"CUSTOD","F1",/*nome campo*/,"@E 9,999,999,999.9999",18)
	TRCell():New(oSection,"VALICM","F1",/*nome campo*/,"@E 999,999,999.99999",17)
	TRCell():New(oSection,"VALIPI","F1",/*nome campo*/,"@E 999,999,999.99999",17)
	TRCell():New(oSection,"TOTLIQ","F1",/*nome campo*/,"@E 999,999,999.99999",17)

ENDIF

   oBreak := TRBreak():New(oSection,oSection:Cell("F1_FILIAL"),"Total ")
	TRFunction():New(oSection:Cell("TOTAL")  ,NIL,"SUM",oBreak,NIL,NIL,NIL,.F.,.T.)
	TRFunction():New(oSection:Cell("QUANT")  ,NIL,"SUM",oBreak,NIL,NIL,NIL,.F.,.T.)
	TRFunction():New(oSection:Cell("CUSTO")  ,NIL,"SUM",oBreak,NIL,NIL,NIL,.F.,.T.)
	TRFunction():New(oSection:Cell("CUSTOD") ,NIL,"SUM",oBreak,NIL,NIL,NIL,.F.,.T.)
	TRFunction():New(oSection:Cell("VALICM") ,NIL,"SUM",oBreak,NIL,NIL,NIL,.F.,.T.)
	TRFunction():New(oSection:Cell("VALIPI") ,NIL,"SUM",oBreak,NIL,NIL,NIL,.F.,.T.)
	TRFunction():New(oSection:Cell("TOTLIQ") ,NIL,"SUM",oBreak,NIL,NIL,NIL,.F.,.T.)


oSection:Init() 

 ndvc := oReport:NDevice
 
 if ndvc != 4
   Aviso("Aviso!","Somente na Geração em Planilha o Relatorio será Completo.",{"OK"},2)
 endif 
 
 if xFilial("SF1") = '04' .AND. CEMPANT = '01'
  _cTesNok := "%('410','403','0D2')%"
 else
  _cTesNok := "%('410','403','0D2')%"
 endif
 
// ricardo lima - 11/09/14, mudanca na consulta no banco para considerar compartilhamento de tabelas. 
IF CEMPANT = '01' 
  
 IF MV_PAR04 = 1

  BeginSql Alias cAliasTop 	
	
	SELECT F1_FILIAL, F1_FORNECE ,A2_NOME ,F1_LOJA,D1_COD , D1_CDESCRI, F4_CODIGO , SUM(D1_TOTAL) TOTAL,Sum(D1_QUANT) QUANT, SUM(D1_CUSTO) CUSTO, SUM(D1_CUSTO2) CUSTOD,SUM(D1_VALICM) VALICM,SUM(D1_VALIPI) VALIPI, (SUM(D1_TOTAL)-SUM(D1_VALICM)-SUM(D1_VALIPI)) TOTLIQ 
	FROM ( SELECT * FROM( SELECT * FROM( SELECT D1_FILIAL,F1_FILIAL, F1_FORNECE ,F1_LOJA ,D1_COD,D1_TES,D1_CF,D1_LOCAL, D1_TOTAL,D1_QUANT,D1_CUSTO, D1_CUSTO2,D1_VALICM,D1_VALIPI FROM %table:SF1% SF1 
	INNER JOIN %table:SD1% SD1 ON( F1_FILIAL = D1_FILIAL AND F1_SERIE = D1_SERIE AND F1_EMISSAO = D1_EMISSAO AND F1_DOC = D1_DOC AND F1_FORNECE = D1_FORNECE AND F1_LOJA = D1_LOJA AND SD1.%NotDel% )
	WHERE F1_DTDIGIT BETWEEN %EXP:DTOS(MV_PAR01)% AND %EXP:DTOS(MV_PAR02)% AND SF1.%NotDel%  AND F1_FILIAL BETWEEN %EXP:MV_PAR13% AND %EXP:MV_PAR14% AND NOT D1_TIPO IN('D','B')) 
	//INNER JOIN %table:SA2% SA2 ON (F1_FORNECE = A2_COD AND F1_LOJA = A2_LOJA AND F1_FILIAL = A2_FILIAL AND SA2.%NotDel% )
	INNER JOIN %table:SA2% SA2 ON (F1_FORNECE = A2_COD AND F1_LOJA = A2_LOJA AND SA2.%NotDel% )
	WHERE A2_COD BETWEEN %EXP:mv_par09% AND %EXP:mv_par10% AND A2_LOJA BETWEEN %EXP:mv_par11% AND %EXP:mv_par12% ) 
	INNER JOIN %table:SF4% SF4 ON( D1_FILIAL = F4_FILIAL AND D1_TES = F4_CODIGO AND SF4.%NotDel% ) 
	WHERE F4_DUPLIC = 'S' OR  SUBSTR(D1_CF,1,1)='3')
	WHERE RTRIM(LTRIM(D1_COD)) BETWEEN %EXP:alltrim(MV_PAR05)% AND %EXP:alltrim(MV_PAR06)% AND D1_LOCAL BETWEEN %EXP:MV_PAR07% AND %EXP:MV_PAR08%
	AND F4_CODIGO NOT IN %EXP:_cTesNok% 
	GROUP BY F1_FILIAL,F1_FORNECE,A2_NOME,F1_LOJA,D1_COD,D1_CDESCRI, F4_CODIGO 
	ORDER BY F1_FILIAL,TOTLIQ DESC, F1_FORNECE,A2_NOME,F1_LOJA,D1_COD,D1_CDESCRI 
  
  EndSql
    
 ELSEIF MV_PAR04 = 2
 
  BeginSql Alias cAliasTop

	SELECT F1_FILIAL, F1_FORNECE ,A2_NOME ,F1_LOJA , SUM(D1_TOTAL) TOTAL,Sum(D1_QUANT) QUANT, SUM(D1_CUSTO) CUSTO, SUM(D1_CUSTO2) CUSTOD,SUM(D1_VALICM) VALICM,SUM(D1_VALIPI) VALIPI, (SUM(D1_TOTAL)-SUM(D1_VALICM)-SUM(D1_VALIPI)) TOTLIQ 
	FROM ( SELECT * FROM( SELECT * FROM( SELECT D1_FILIAL,F1_FILIAL, F1_FORNECE ,F1_LOJA ,D1_COD,D1_TES,D1_CF,D1_LOCAL, D1_TOTAL,D1_QUANT,D1_CUSTO, D1_CUSTO2,D1_VALICM,D1_VALIPI FROM %table:SF1% SF1 
	INNER JOIN %table:SD1% SD1 ON( F1_FILIAL = D1_FILIAL AND F1_SERIE = D1_SERIE AND F1_EMISSAO = D1_EMISSAO AND F1_DOC = D1_DOC AND F1_FORNECE = D1_FORNECE AND F1_LOJA = D1_LOJA AND SD1.%NotDel% )
	WHERE F1_DTDIGIT BETWEEN %EXP:DTOS(MV_PAR01)% AND %EXP:DTOS(MV_PAR02)% AND SF1.%NotDel%  AND F1_FILIAL BETWEEN %EXP:MV_PAR13% AND %EXP:MV_PAR14% AND NOT D1_TIPO IN('D','B'))
	INNER JOIN %table:SA2% SA2 ON (F1_FORNECE = A2_COD AND F1_LOJA = A2_LOJA AND SA2.%NotDel% )
	WHERE A2_COD BETWEEN %EXP:mv_par09% AND %EXP:mv_par10% AND A2_LOJA BETWEEN %EXP:mv_par11% AND %EXP:mv_par12% ) 
	INNER JOIN %table:SF4% SF4 ON( D1_FILIAL = F4_FILIAL AND D1_TES = F4_CODIGO AND SF4.%NotDel% ) 
	WHERE F4_DUPLIC = 'S' OR  SUBSTR(D1_CF,1,1)='3') 
	WHERE RTRIM(LTRIM(D1_COD)) BETWEEN %EXP:alltrim(MV_PAR05)% AND %EXP:alltrim(MV_PAR06)% AND D1_LOCAL BETWEEN %EXP:MV_PAR07% AND %EXP:MV_PAR08%
	AND F4_CODIGO NOT IN %EXP:_cTesNok% 
	GROUP BY F1_FILIAL,F1_FORNECE,A2_NOME,F1_LOJA 
	ORDER BY F1_FILIAL,TOTLIQ DESC, F1_FORNECE,A2_NOME,F1_LOJA
  
  EndSql  
 
 ENDIF

ELSE

 IF MV_PAR04 = 1

  BeginSql Alias cAliasTop 	
	
	SELECT F1_FILIAL, F1_FORNECE ,A2_NOME ,F1_LOJA,D1_COD , D1_CDESCRI, F4_CODIGO , SUM(D1_TOTAL) TOTAL,Sum(D1_QUANT) QUANT, SUM(D1_CUSTO) CUSTO, SUM(D1_CUSTO2) CUSTOD,SUM(D1_VALICM) VALICM,SUM(D1_VALIPI) VALIPI, (SUM(D1_TOTAL)-SUM(D1_VALICM)-SUM(D1_VALIPI)) TOTLIQ 
	FROM ( SELECT * FROM( SELECT * FROM( SELECT D1_FILIAL,F1_FILIAL, F1_FORNECE ,F1_LOJA ,D1_COD,D1_TES,D1_CF,D1_LOCAL, D1_TOTAL,D1_QUANT,D1_CUSTO, D1_CUSTO2,D1_VALICM,D1_VALIPI FROM %table:SF1% SF1 
	INNER JOIN %table:SD1% SD1 ON( F1_FILIAL = D1_FILIAL AND F1_SERIE = D1_SERIE AND F1_EMISSAO = D1_EMISSAO AND F1_DOC = D1_DOC AND F1_FORNECE = D1_FORNECE AND F1_LOJA = D1_LOJA AND SD1.%NotDel% )
	WHERE F1_DTDIGIT BETWEEN %EXP:DTOS(MV_PAR01)% AND %EXP:DTOS(MV_PAR02)% AND SF1.%NotDel%  AND F1_FILIAL BETWEEN %EXP:MV_PAR13% AND %EXP:MV_PAR14% AND NOT D1_TIPO IN('D','B')) 
	INNER JOIN %table:SA2% SA2 ON (F1_FORNECE = A2_COD AND F1_LOJA = A2_LOJA AND SA2.%NotDel% )
	WHERE A2_COD BETWEEN %EXP:mv_par09% AND %EXP:mv_par10% AND A2_LOJA BETWEEN %EXP:mv_par11% AND %EXP:mv_par12% ) 
	INNER JOIN %table:SF4% SF4 ON( D1_FILIAL = F4_FILIAL AND D1_TES = F4_CODIGO AND SF4.%NotDel% ) 
	WHERE F4_DUPLIC = 'S' OR  SUBSTR(D1_CF,1,1)='3')
	WHERE RTRIM(LTRIM(D1_COD)) BETWEEN %EXP:alltrim(MV_PAR05)% AND %EXP:alltrim(MV_PAR06)% AND D1_LOCAL BETWEEN %EXP:MV_PAR07% AND %EXP:MV_PAR08%
	AND F4_CODIGO NOT IN %EXP:_cTesNok% 
	GROUP BY F1_FILIAL,F1_FORNECE,A2_NOME,F1_LOJA,D1_COD,D1_CDESCRI, F4_CODIGO 
	ORDER BY F1_FILIAL,TOTLIQ DESC, F1_FORNECE,A2_NOME,F1_LOJA,D1_COD,D1_CDESCRI 
  
  EndSql
    
 ELSEIF MV_PAR04 = 2
 
  BeginSql Alias cAliasTop

	SELECT F1_FILIAL, F1_FORNECE ,A2_NOME ,F1_LOJA , SUM(D1_TOTAL) TOTAL,Sum(D1_QUANT) QUANT, SUM(D1_CUSTO) CUSTO, SUM(D1_CUSTO2) CUSTOD,SUM(D1_VALICM) VALICM,SUM(D1_VALIPI) VALIPI, (SUM(D1_TOTAL)-SUM(D1_VALICM)-SUM(D1_VALIPI)) TOTLIQ 
	FROM ( SELECT * FROM( SELECT * FROM( SELECT D1_FILIAL,F1_FILIAL, F1_FORNECE ,F1_LOJA ,D1_COD,D1_TES,D1_CF,D1_LOCAL, D1_TOTAL,D1_QUANT,D1_CUSTO, D1_CUSTO2,D1_VALICM,D1_VALIPI FROM %table:SF1% SF1 
	INNER JOIN %table:SD1% SD1 ON( F1_FILIAL = D1_FILIAL AND F1_SERIE = D1_SERIE AND F1_EMISSAO = D1_EMISSAO AND F1_DOC = D1_DOC AND F1_FORNECE = D1_FORNECE AND F1_LOJA = D1_LOJA AND SD1.%NotDel% )
	WHERE F1_DTDIGIT BETWEEN %EXP:DTOS(MV_PAR01)% AND %EXP:DTOS(MV_PAR02)% AND SF1.%NotDel%  AND F1_FILIAL BETWEEN %EXP:MV_PAR13% AND %EXP:MV_PAR14% AND NOT D1_TIPO IN('D','B'))
	INNER JOIN %table:SA2% SA2 ON (F1_FORNECE = A2_COD AND F1_LOJA = A2_LOJA AND SA2.%NotDel% )
	WHERE A2_COD BETWEEN %EXP:mv_par09% AND %EXP:mv_par10% AND A2_LOJA BETWEEN %EXP:mv_par11% AND %EXP:mv_par12% ) 
	INNER JOIN %table:SF4% SF4 ON( D1_FILIAL = F4_FILIAL AND D1_TES = F4_CODIGO AND SF4.%NotDel% ) 
	WHERE F4_DUPLIC = 'S' OR  SUBSTR(D1_CF,1,1)='3') 
	WHERE RTRIM(LTRIM(D1_COD)) BETWEEN %EXP:alltrim(MV_PAR05)% AND %EXP:alltrim(MV_PAR06)% AND D1_LOCAL BETWEEN %EXP:MV_PAR07% AND %EXP:MV_PAR08%
	AND F4_CODIGO NOT IN %EXP:_cTesNok% 
	GROUP BY F1_FILIAL,F1_FORNECE,A2_NOME,F1_LOJA 
	ORDER BY F1_FILIAL,TOTLIQ DESC, F1_FORNECE,A2_NOME,F1_LOJA
  
  EndSql  
 
 ENDIF

ENDIF 

oReport:SetMeter(RecCount())

While !(cAliasTop)->(Eof())		


  If oReport:Cancel()		
    Exit	
  EndIf		
		   
  oSection:PrintLine()
  
  oBreak:SetTitle('Total')	

  DbSelectArea(cAliasTop)	
  DbSkip()		

		
//oReport:SkipLine()	
oReport:IncMeter()


End

oSection:Finish()

DbSelectArea(cAliasTop)	
DbCloseArea()

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³MontaPerg º Autor ³ RICARDO LIMA       º Data ³  16/06/2014 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ CRIA CONJUNTO DE PARAMETROS                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa Auxiliar                                          º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function MontaPerg() 
                                 
Local	lRet		:=	.T.
Local	aHelpPor	:=	{}
Local	aHelpEng	:=	{}
Local	aHelpSpa	:=	{}
//
Aadd (aHelpPor, "Informar o periodo inicial para este ")
Aadd (aHelpPor, "relatorio")
Aadd (aHelpEng, "Informar o periodo inicial para este ")
Aadd (aHelpEng, "relatorio")
Aadd (aHelpSpa, "Informar o periodo inicial para este ")
Aadd (aHelpSpa, "relatorio")
PutSx1("ALUCOM55","01","Periodo de ?"     ,"","","MV_CH1","D",8,0,0,"G","","","","","MV_PAR01","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
Aadd (aHelpPor, "Informar o periodo inicial para este ")
Aadd (aHelpPor, "relatorio")
Aadd (aHelpEng, "Informar o periodo inicial para este ")
Aadd (aHelpEng, "relatorio")
Aadd (aHelpSpa, "Informar o periodo inicial para este ")
Aadd (aHelpSpa, "relatorio")                               "
PutSx1 ("ALUCOM55","02","Periodo ate ?","","","MV_CH2","D",8,0,0,"G","","","","","MV_PAR02","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
//
aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
Aadd (aHelpPor, "Informe os tipos de entrada que devem ser considerados ")
Aadd (aHelpPor, "tambem para o relatorio, com excessao dos TES que geram")
Aadd (aHelpPor, "financeiro ")
Aadd (aHelpEng, "Informe os tipos de entrada que devem ser considerados ")
Aadd (aHelpEng, "tambem para o relatorio, com excessao dos TES que geram")
Aadd (aHelpEng, "financeiro ")
Aadd (aHelpSpa, "Informe os tipos de entrada que devem ser considerados ")
Aadd (aHelpSpa, "tambem para o relatorio, com excessao dos TES que geram")
Aadd (aHelpSpa, "financeiro ")
PutSx1 ("ALUCOM55","03","Considerar Tes ?","","","MV_CH3","C",40,0,0,"G","","","","","MV_PAR03","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}

PutSx1 ("ALUCOM55","04","Tipo do Relatorio ?","","","MV_CH4","C",1,0,0,"C","","","","","MV_PAR04","Analitico","","","","Sintetico","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
PutSx1 ("ALUCOM55","05","Produto de ?","","","MV_CH5","C",15,0,0,"G","","","","","MV_PAR05","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
PutSx1 ("ALUCOM55","06","Produto ate ?","","","MV_CH6","C",15,0,0,"G","","","","","MV_PAR06","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
PutSx1 ("ALUCOM55","07","Local de ?","","","MV_CH7","C",2,0,0,"G","","","","","MV_PAR07","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
PutSx1 ("ALUCOM55","08","Local ate ?","","","MV_CH8","C",2,0,0,"G","","","","","MV_PAR08","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
PutSx1 ("ALUCOM55","09","Fornecedor de ?","","","MV_CH9","C",06,0,0,"G","","","","","MV_PAR09","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
PutSx1 ("ALUCOM55","10","Fornecedor ate ?","","","MV_CHa","C",06,0,0,"G","","","","","MV_PAR10","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
PutSx1 ("ALUCOM55","11","Loja de ?","","","MV_CHb","C",02,0,0,"G","","","","","MV_PAR11","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
PutSx1 ("ALUCOM55","12","Loja ate ?","","","MV_CHc","C",02,0,0,"G","","","","","MV_PAR12","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
PutSx1 ("ALUCOM55","13","Filial de ?","","","MV_CHd","C",02,0,0,"G","","","","","MV_PAR13","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
PutSx1 ("ALUCOM55","14","Filial ate ?","","","MV_CHe","C",02,0,0,"G","","","","","MV_PAR14","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)

	
Return (lRet)
