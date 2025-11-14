#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#Include "RwMake.ch"
#Include "Colors.ch"
#Include "vKey.ch"          
#Include "tbiconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ALUEIC07 บAutor  ณ BRUNO SILVA        บ Data ณ  29/08/2016 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ  Relatorio de despesas de importa็ใo                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Suprimentos                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ 
ฑฑ                                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function ALUEIC07()

	Local oReport

	oReport := ReportDef()
	/*/
	ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
	ฑฑณDescricao ณ 					IMPRIME O RELATORIO                            ฑฑ
	ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
	/*/

	oReport:PrintDialog()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณ Cria as Celulas que vao ser Apresentadas no Relatorio       	ฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function ReportDef()


Local oReport
Local oSection
Local oCell  
public oBreak

MontaPerg()
Pergunte("ALUEIC07",.F.)	
 	
   //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
   //ณ Define fontes utilizadas no relat๓rio ณ                                         
   //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    oFont10  := TFont():New("Calibri",,010,,.f.,,,,.F.,.F.)

	oReport := TReport():New("ALUEIC07","Relacao de despesas de importa็ใo","ALUEIC07",{|oReport| PrintReport(oReport)},"Este relatorio ira imprimir a relacao das Notas Fiscais com Base no Livro Fiscal conforme os parametros solicitados.")
	oReport:SetDevice(4) // ABRE COM A SELECAO DE GERAR EM PLANILHA
	oReport:SetLandscape()
	oReport:SetTotalInLine(.F.)

	oSection := TRSection():New(oReport,OemToAnsi("Relacao de despesas de importa็ใo"),{"SW6","SWN","SW7","SB1"},{"Importacao"})    
	
	
	
TRCell():New(oSection,"W6_FILIAL","SW6","Filial")
TRCeLl():New(oSection,"W6_HAWB","SW6","Processo")
TRCell():New(oSection,"W6_DT_HAWB","SW6","Data_Processo")
TRCell():New(oSection,"W6_DT_ETD","SW6","ETD")
TRCell():New(oSection,"W6_DT_ETA","SW6","ETA")
TRCell():New(oSection,"W6_DESP","SW6","Codigo Despachante")
TRCell():New(oSection,"Y5_NOME","SY5","Nome Despachante")
TRCell():New(oSection,"W6_LOCALN","SW6","Local")
TRCell():New(oSection,"W7_PO_NUM","SW7","P.O")
TRCell():New(oSection,"W6_DT_EMB","SW6","Data de embarque")
TRCell():New(oSection,"W6_CHEG","SW6","Chegada")
TRCell():New(oSection,"Y4_NOME","SY4","Nome Agente")
TRCell():New(oSection,"W6_FOB_TOT","SW6","Total Processo")
TRCell():New(oSection,"WN_DOC","SWN","Nota Fical")
TRCell():New(oSection,"W6_DT_NF","SW6","Data NF")
TRCell():New(oSection,"WN_VALOR","SWN","Valor NF")
TRCell():New(oSection,"W6_NF_COMP","SW6","Nota Complementar")
TRCell():New(oSection,"W6_VL_NFC","SW6","Valor_NFC")
TRCell():New(oSection,"W6_DI_NUM","SW6","Numero Di")
TRCell():New(oSection,"W6_DTREG_D","SW6","Data de Registro")  
TRCell():New(oSection,"W6_DT_DESE","SW6","Data Desembarque")
TRCell():New(oSection,"CANAL","SW6","Canal")
TRCell():New(oSection,"A2_NOME","SA2","Nome Fornecedor")
TRCell():New(oSection,"W7_COD_I","SW7","Codigo Produto")    
TRCell():New(oSection,"B1_DESC","SB1","Descricao Produto")
TRCell():New(oSection,"W7_PESO","SW7","Peso")
TRCell():New(oSection,"W7_QTDE","SW7","Quantidade")
TRCell():New(oSection,"W7_PRECO","SW7","Pre็o Produto")  
TRCell():New(oSection,"B1_POSIPI","SB1","NCM") 
	                      
//	TRCell():New(oSection,"FILIAL","SC1","FILIAL",,02,,,,,,,,,,,,.F.)
   


Return oReport


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescricao ณ 		Query que alimenta p Relatorio                          ฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function PrintReport(oReport)


Local oSection := oReport:Section(1)
 
 BeginSql Alias "ALUEIC07"
	Column W6_DT_HAWB    as Date
	Column W6_DT_ETD     as Date
	Column W6_DT_ETA     as Date       
	Column W6_DT_NF      as Date    
	Column W6_CHEG       as Date
	Column W6_DT_EMB     as Date 
	Column W6_DTREG_D    as Date
	Column W6_DT_DESE    as Date  


  SELECT distinct W6_FILIAL ,W6_HAWB ,W6_DT_HAWB ,W6.W6_DT_ETD ,W6.W6_DT_ETA ,W6.W6_DESP ,Y5.Y5_NOME ,W6.W6_LOCALN , W7.W7_PO_NUM 
       ,W6.W6_DT_EMB ,W6.W6_CHEG ,W6_AGENTE ,Y4.Y4_NOME ,W6.W6_PESO_BR ,W6_FOB_TOT ,WN_DOC , W6.W6_DT_NF ,WN.WN_VALOR ,W6.W6_NF_COMP 
       ,W6.W6_VL_NFC ,W6.W6_DI_NUM ,W6.W6_DTREG_D ,W6.W6_DT_DESE 
       ,CASE WHEN W6.W6_CANAL ='1' THEN 'VERMELHO' WHEN W6.W6_CANAL ='2' THEN 'AMARELO' WHEN W6.W6_CANAL ='3' THEN 'VERDE' ELSE 'CINZA' END CANAL
       ,A2_NOME ,W7_COD_I ,B1.B1_DESC ,W7.W7_PESO ,W7.W7_QTDE,W7.W7_PRECO ,B1.B1_POSIPI 
 
   FROM %table:SW6% W6
  INNER JOIN %table:SW7% W7 ON W7.%NotDel% AND W7.W7_FILIAL=W6.W6_FILIAL AND W7.W7_HAWB=W6_HAWB
  INNER JOIN %table:SY5% Y5 ON Y5.%NotDel% AND Y5_COD =W6_DESP
  INNER JOIN %table:SY4% Y4 ON Y4.%NotDel% AND Y4_COD =W6_AGENTE
  INNER JOIN %table:SB1% B1 ON B1.%NotDel% AND B1_COD = W7_COD_I AND B1_FILIAL = W7_FILIAL
  LEFT  JOIN %table:SA2% A2 ON A2.%NotDel% AND A2_COD = W7_FORN
  INNER JOIN %table:SWN% WN ON WN.%NotDel% AND WN.WN_HAWB = W6.W6_HAWB AND WN.WN_FILIAL = W6.W6_FILIAL and WN.WN_QUANT>0 AND WN.WN_PO_NUM = W7.W7_PO_NUM
  
 WHERE  W6.%NotDel%
   AND  W6_HAWB BETWEEN %EXP:MV_PAR05% AND %EXP:MV_PAR06%
   AND  W6_DT_HAWB BETWEEN %EXP:MV_PAR01% AND %EXP:MV_PAR02%
   AND  W6_FILIAL BETWEEN %EXP:MV_PAR03% AND %EXP:MV_PAR04%

EndSql


	oSection:EndQuery()
    MemoWrite('\Querys\ALUEIC07.sql',oSection:GetQuery())
  
	oSection:Print()   
	oReport:SetPortrait()
	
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
Private cPerg := "ALUEIC07"

	PutSx1(cPerg,'01','Data De      ?','','','mv_ch1','D',08,0,0,'G',bValid,cF3,cSXG,cPyme,'MV_PAR01')
	PutSx1(cPerg,'02','Data Ate     ?','','','mv_ch2','D',08,0,0,'G',bValid,cF3,cSXG,cPyme,'MV_PAR02') 
	PutSx1(cPerg,'03','Filial De    ?','','','mv_ch3','C',02,0,0,'G',bValid,cF3,cSXG,cPyme,'MV_PAR03')
	PutSx1(cPerg,'04','Filial Ate   ?','','','mv_ch4','C',02,0,0,'G',bValid,cF3,cSXG,cPyme,'MV_PAR04')
	PutSx1(cPerg,'05','Processo De  ?','','','mv_ch5','C',10,0,1,'C',bValid,cF3,cSXG,cPyme,'MV_PAR05')
	PutSx1(cPerg,'06','Processo Ate ?','','','mv_ch6','C',10,0,1,'C',bValid,cF3,cSXG,cPyme,'MV_PAR06')
	
Return
