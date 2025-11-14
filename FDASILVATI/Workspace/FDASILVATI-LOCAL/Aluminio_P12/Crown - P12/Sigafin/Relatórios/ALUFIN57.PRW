#include "protheus.ch"
#INCLUDE "rwmake.ch"  
#INCLUDE "TOTVS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o	 ณ ALUFIN57 ณ Autor ณ Ricardo Lima                  ณ Data ณ 14/12/16 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ RELATORIO DE APROVADORES DE TITULOS N1 E N2, Chamado: 356666       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso		 ณ Utilizado pelo Financeiro - Complice        				          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณProgramador ณ Data   ณChamadoณ Motivo da Alteracao                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ            ณ        ณ       ณ                                                 ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


User Function ALUFIN57()

Local oReport

 MontaPerg()
 Pergunte("ALUFIN57",.F.)

 oReport := ReportDef()	
 oReport:PrintDialog()	

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ                    บ Data ณ  14/12/16   บฑฑ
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

oReport := TReport():New("ALUFIN57","Relacao de Aprovadores N1 e N2","ALUFIN57",{|oReport| PrintReport(oReport)},"Este relatorio ira imprimir a relacao Aprovadores N1 e N2 conforme os parametros solicitados.")
oReport:SetDevice(4) // ABRE COM A SELECAO DE GERAR EM PLANILHA
oReport:SetLandscape()
oReport:SetTotalInLine(.F.)

oSection := TRSection():New(oReport,OemToAnsi("Aprovadores Titulos"),{"SE2","SEA"},{""})

TRCell():New(oSection,"EA_FILIAL" ,"E2")
TRCell():New(oSection,"E2_PREFIXO","E2",/*nome campo*/,/*Picture*/,/*tamanho*/,/*lPixel*/,/*CodeBlock*/,"LEFT",.T.,"LEFT",,,.T.)
TRCell():New(oSection,"E2_NUM"    ,"E2")
TRCell():New(oSection,"E2_PARCELA","E2")
TRCell():New(oSection,"E2_FORNECE","E2")
TRCell():New(oSection,"E2_LOJA"   ,"E2")
TRCell():New(oSection,"E2_NOMFOR" ,"E2")
TRCell():New(oSection,"E2_VALOR"  ,"E2")
TRCell():New(oSection,"E2_EMISSAO","E2")
TRCell():New(oSection,"E2_VENCTO" ,"E2")
TRCell():New(oSection,"E2_VENCREA","E2")
TRCell():New(oSection,"EA_NUMBOR" ,"E2")
TRCell():New(oSection,"EA_DATABOR","E2")
TRCell():New(oSection,"E2_A_APRN1","E2")
TRCell():New(oSection,"E2_A_DTAN1","E2")
TRCell():New(oSection,"E2_A_APRN2","E2")
TRCell():New(oSection,"E2_A_DTAN2","E2")



	// QUEBRA DE PAGINA E TOTALIZADORES
	oBreak := TRBreak():New(oSection,oSection:Cell("EA_FILIAL"),"S",.F.)
	TRFunction():New(oSection:Cell("E2_VALOR"),NIL,"SUM",oBreak,"",/*cPicture*/,/*uFormula*/,.F.,.F.)	

Return oReport


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ          บAutor  ณ                    บ Data ณ  14/12/16   บฑฑ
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
Local cAliasTop := "E2"

oSection:Init() 

  BeginSql Alias cAliasTop     
  
  Column E2_EMISSAO  as Date
  Column E2_VENCTO   as Date
  Column E2_VENCREA  as Date
  Column EA_DATABOR  as Date
  Column E2_A_DTAN1  as Date
  Column E2_A_DTAN2  as Date
  
	SELECT EA_FILIAL, E2_PREFIXO, E2_NUM, E2_PARCELA, E2_FORNECE, E2_LOJA, E2_NOMFOR, E2_VALOR, E2_EMISSAO, E2_VENCTO, E2_VENCREA, EA_NUMBOR, EA_DATABOR, E2_A_APRN1, E2_A_DTAN1, E2_A_APRN2, E2_A_DTAN2 
	FROM %table:SEA% EA
	INNER JOIN %table:SE2% E2 ON E2_FILIAL=EA_FILIAL AND E2_PREFIXO=EA_PREFIXO AND E2_NUM=EA_NUM AND E2_FORNECE=EA_FORNECE AND E2_LOJA=EA_LOJA AND E2.%NotDel%
	WHERE  E2.E2_EMISSAO BETWEEN %EXP:DTOS(MV_PAR01)% AND %EXP:DTOS(MV_PAR02)% 
	AND EA_DATABOR BETWEEN %EXP:DTOS(MV_PAR03)% AND %EXP:DTOS(MV_PAR04)%
	AND E2_A_DTAN1 BETWEEN %EXP:DTOS(MV_PAR05)% AND %EXP:DTOS(MV_PAR06)%
	AND E2_A_DTAN2 BETWEEN %EXP:DTOS(MV_PAR07)% AND %EXP:DTOS(MV_PAR08)%
	AND EA_FILIAL BETWEEN %EXP:MV_PAR09% AND %EXP:MV_PAR10%
	AND EA_A_APRN1 <> %EXP:' '% AND EA_CART = %EXP:'P'% AND EA.%NotDel%
	ORDER BY EA_FILIAL, EA_PREFIXO, EA_NUM, EA_PARCELA	
  
  EndSql

oReport:SetMeter(RecCount())
 
While !(cAliasTop)->(Eof())		

  If oReport:Cancel()		
    Exit	
  EndIf		
 	 	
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
                                 
Private bValid := Nil 
Private cF3	    := Nil
Private cSXG   := Nil
Private cPyme  := Nil
Private cPerg  := "ALUFIN57"

	PutSx1(cPerg,'01','Emissใo De ?','Emissใo De ?','Emissใo De ?','mv_ch1','D',8,0,0,'G',bValid,cF3,cSXG,cPyme,'MV_PAR01')
	PutSx1(cPerg,'02','Emissใo Ate?','Emissใo Ate?','Emissใo Ate?','mv_ch2','D',8,0,0,'G',bValid,cF3,cSXG,cPyme,'MV_PAR02')	
	PutSx1(cPerg,'03','Data Bordero De ?','Data Bordero De ?','Data Bordero De ?','mv_ch3','D',8,0,0,'G',bValid,cF3,cSXG,cPyme,'MV_PAR03')
	PutSx1(cPerg,'04','Data Bordero Ate?','Data Bordero Ate?','Data Bordero Ate?','mv_ch4','D',8,0,0,'G',bValid,cF3,cSXG,cPyme,'MV_PAR04')	
	PutSx1(cPerg,'05','Dt Aprovador N1 De ?','Dt Aprovador N1 De ?','Dt Aprovador N1 De ?','mv_ch5','D',8,0,0,'G',bValid,cF3,cSXG,cPyme,'MV_PAR05')
	PutSx1(cPerg,'06','Dt Aprovador N1 Ate?','Dt Aprovador N1 Ate?','Dt Aprovador N1 Ate?','mv_ch6','D',8,0,0,'G',bValid,cF3,cSXG,cPyme,'MV_PAR06')	
	PutSx1(cPerg,'07','Dt Aprovador N2 De ?','Dt Aprovador N2 De ?','Dt Aprovador N2 De ?','mv_ch7','D',8,0,0,'G',bValid,cF3,cSXG,cPyme,'MV_PAR07')
	PutSx1(cPerg,'08','Dt Aprovador N2 Ate?','Dt Aprovador N2 Ate?','Dt Aprovador N2 Ate?','mv_ch8','D',8,0,0,'G',bValid,cF3,cSXG,cPyme,'MV_PAR08')	 
	PutSx1(cPerg,'09','Filial De  ?','Filial De  ?','Filial De  ?','mv_ch9','C',2,0,0,'G',bValid,cF3,cSXG,cPyme,'MV_PAR09')
	PutSx1(cPerg,'10','Filial Ate ?','Filial Ate ?','Filial Ate ?','mv_cha','C',2,0,0,'G',bValid,cF3,cSXG,cPyme,'MV_PAR10')
		
Return