//Bibliotecas
#Include "Protheus.ch"
#Include "TopConn.ch"
	
//Constantes
#Define STR_PULA		Chr(13)+Chr(10)
	
/*/{Protheus.doc} FORECAST
Relatório - FORECAST                      
@author zReport
@since 02/07/2019
@version 1.0
	@example
	u_FORECAST()
	@obs Função gerada pelo zReport()
/*/
	
User Function FORECAST()

	Local aArea   := GetArea()
	Local oReport
	Local lEmail  := .F.
	Local cPara   := ""
	Private cPerg := ""
	//Private aRotina:= MenuDef()

	//Definições da pergunta
	cPerg := "FRCAST    "
	
	//Se a pergunta não existir, zera a variável
	DbSelectArea("SX1")
	SX1->(DbSetOrder(1)) //X1_GRUPO + X1_ORDEM
	If ! SX1->(DbSeek(cPerg))
		cPerg := Nil
	EndIf
	
	//Cria as definições do relatório
	oReport := fReportDef()
	
	//Será enviado por e-Mail?
	If lEmail
		oReport:nRemoteType := NO_REMOTE
		oReport:cEmail := cPara
		oReport:nDevice := 3 //1-Arquivo,2-Impressora,3-email,4-Planilha e 5-Html
		oReport:SetPreview(.F.)
		oReport:Print(.F., "", .T.)
	//Senão, mostra a tela
	Else
		oReport:PrintDialog()
	EndIf
	
	RestArea(aArea)
Return
	
/*-------------------------------------------------------------------------------*
 | Func:  fReportDef                                                             |
 | Desc:  Função que monta a definição do relatório                              |
 *-------------------------------------------------------------------------------*/
	
Static Function fReportDef()
	Local oReport
	Local oSectDad := Nil
	Local oBreak := Nil

	
	//Criação do componente de impressão
	oReport := TReport():New(	"FORECAST",;		//Nome do Relatório
								"FORECAST",;		//Título
								cPerg,;		//Pergunte ... Se eu defino a pergunta aqui, será impresso uma página com os parâmetros, conforme privilégio 101
								{|oReport| fRepPrint(oReport)},;		//Bloco de código que será executado na confirmação da impressão
								)		//Descrição
	oReport:SetTotalInLine(.F.)
	oReport:lParamPage := .F.
	oReport:oPage:SetPaperSize(9) //Folha A4
	oReport:SetLandscape()
	
	//Criando a seção de dados
	oSectDad := TRSection():New(	oReport,;		//Objeto TReport que a seção pertence
									"Dados",;		//Descrição da seção
									{"QRY_AUX"})		//Tabelas utilizadas, a primeira será considerada como principal da seção
	oSectDad:SetTotalInLine(.F.)  //Define se os totalizadores serão impressos em linha ou coluna. .F.=Coluna; .T.=Linha
	
	//Colunas do relatório
	TRCell():New(oSectDad, "MES", "QRY_AUX", "Mes", /*Picture*/, 9, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
	TRCell():New(oSectDad, "PRODUTO", "QRY_AUX", "Produto", /*Picture*/, 15, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
	TRCell():New(oSectDad, "DECRICAO", "QRY_AUX", "Decricao", /*Picture*/, 30, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
	TRCell():New(oSectDad, "ESTOQUE", "QRY_AUX", "Estoque", "@E 999,999,999.99", 15, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
	TRCell():New(oSectDad, "FORECAST", "QRY_AUX", "Forecast","@E 999,999,999.99", 15, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
	TRCell():New(oSectDad, "PRODUCAO", "QRY_AUX", "Producao","@E 999,999,999.99", 15, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
	TRCell():New(oSectDad, "VENDAS", "QRY_AUX", "Vendas","@E 999,999,999.99", 15, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
	TRCell():New(oSectDad, "ENTREGUE", "QRY_AUX", "Entregue","@E 999,999,999.99", 15, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
	TRCell():New(oSectDad, "FORECAST_DESCONTADO", "QRY_AUX", "Forecast_descontado", /*Picture*/, 15, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
	TRCell():New(oSectDad, "DISP_DO_FRC", "QRY_AUX", "Disp_do_frc","@E 999,999,999.99", 15, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
	TRCell():New(oSectDad, "DISPO_CLIENTES", "QRY_AUX", "Dispo_clientes","@E 999,999,999.99", 15, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
	TRCell():New(oSectDad, "MEDIA_VENDAS", "QRY_AUX", "Media_vendas","@E 999,999,999.99", 15, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
	TRCell():New(oSectDad, "PRC_MEDIO", "QRY_AUX", "Prc_medio","@E 999,999,999.99", 15, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
	TRCell():New(oSectDad, "VALOR_FORECAST", "QRY_AUX", "Valor_forecast","@E 999,999,999.99", 15, /*lPixel*/,/*{|| code-block de impressao }*/,/*cAlign*/,/*lLineBreak*/,/*cHeaderAlign */,/*lCellBreak*/,/*nColSpace*/,/*lAutoSize*/,/*nClrBack*/,/*nClrFore*/,/*lBold*/)
	
	//Definindo a quebra
	//oBreak := TRBreak():New(oSectDad,{|| QRY_AUX->SHC.HC_PRODUTO },{|| "SEPARACAO DO RELATORIO" },.F.,"Produto",.F.)
	//oSectDad:SetHeaderBreak(.T.)
Return oReport

/*-------------------------------------------------------------------------------*
 | Func:  fDatas                                                                 |
 | Desc:  Função que seta as datas conforme regras do forecast                   |
 *-------------------------------------------------------------------------------*/
User Function fdatas()
Local aArea 	:= ''
Local dDatashc 	:=''
Local dOpIni 	:=''
Local dOpFim 	:=''
Local dPvIni 	:=''
Local dPvFim	:=''
Local dMVenIni	:=''
Local dMVenFim 	:=''
Local dVendIni 	:=''
Local dVendFim 	:=''

DbSelectArea("SHC")
DbSetOrder(4)



Return
/*-------------------------------------------------------------------------------*
 | Func:  fRepPrint                                                              |
 | Desc:  Função que imprime o relatório                                         |
 *-------------------------------------------------------------------------------*/
	
Static Function fRepPrint(oReport)
	Local aArea    := GetArea()
	Local cQryAux  := ""
	Local oSectDad := Nil
	Local nAtual   := 0
	Local nTotal   := 0
	Local cData	:= '20190201'//DTOS(ddatabase)
	Local cDoc := SUBSTR(cData,1,4)+SUBSTR(cData,5,2)
	Local cProd := ''
	
	//Carregando paramentros SX1
	
	//Pergunte(cPerg,.T.)
	
	
	//Pegando as seções do relatório
	DbSelectArea("SHC")
	DbSetOrder(5)                              
	DbSeek(xFilial("SHC")+cDoc)
	//msgalert("ponto de parada.")
	
	WHILE ! SHC->(Eof())
	
	cDoc := SHC->HC_DOC
	cProd := SHC->HC_PRODUTO
	oSectDad := oReport:Section(1)
	
	//Montando consulta de dados
	cQryAux := ""
	cQryAux += "SELECT "		+ STR_PULA
	cQryAux += "SHC.HC_DOC AS MES,"		+ STR_PULA
	cQryAux += "SHC.HC_PRODUTO AS PRODUTO,"		+ STR_PULA
	cQryAux += "SB1.B1_DESC AS DECRICAO,"		+ STR_PULA
	cQryAux += "ISNULL(SB2STQ.ESTQS,0) AS ESTOQUE,"		+ STR_PULA
	cQryAux += "SHC.HC_QUANT AS FORECAST,"		+ STR_PULA
	cQryAux += "ISNULL(SUM(SC2PRO.PRODS),0) AS PRODUCAO,"		+ STR_PULA
	cQryAux += "ISNULL(SUM(SC6VEN.VENDAS),0) AS VENDAS,"		+ STR_PULA
	cQryAux += "ISNULL(SUM(SD2VED.VENDAS),0) AS ENTREGUE,"		+ STR_PULA
	cQryAux += "((SHC.HC_QUANT)-(ISNULL(SUM(SD2VED.VENDAS),0))) AS FORECAST_DESCONTADO,"		+ STR_PULA
	cQryAux += "(ISNULL(SB2STQ.ESTQS,0)+ISNULL(SUM(SC2PRO.PRODS),0)-((SHC.HC_QUANT)-(ISNULL(SUM(SD2VED.VENDAS),0)))) AS DISP_DO_FRC,"		+ STR_PULA
	cQryAux += "(ISNULL(SB2STQ.ESTQS,0)+ISNULL(SUM(SC2PRO.PRODS),0)-(ISNULL(SUM(SD2VED.VENDAS),0))-ISNULL(SUM(SC6VEN.VENDAS),0)) AS DISPO_CLIENTES,"		+ STR_PULA
	cQryAux += "ISNULL(CEILING(SUM(SD2VEN.VENDAS)/12),0) AS MEDIA_VENDAS,"		+ STR_PULA
	cQryAux += "ISNULL(SD2VEN.PRC_MED,0) AS PRC_MEDIO,"		+ STR_PULA
	cQryAux += "ISNULL((SHC.HC_QUANT*SD2VEN.PRC_MED),0) AS VALOR_FORECAST"		+ STR_PULA
	cQryAux += "FROM SHC010 AS SHC"		+ STR_PULA
	cQryAux += "INNER JOIN SB1010 AS SB1 ON SHC.HC_PRODUTO=SB1.B1_COD"		+ STR_PULA
	cQryAux += "LEFT JOIN (SELECT SD2.D2_COD,SUM(D2_QUANT) AS VENDAS, SUM(SD2.D2_TOTAL) AS TOTAL, (SUM(SD2.D2_TOTAL)/SUM(D2_QUANT)) AS PRC_MED  FROM SD2010 AS SD2 WHERE SD2.D2_EMISSAO BETWEEN '20180531' AND '20190531' AND SD2.D_E_L_E_T_<>'*' GROUP BY SD2.D2_COD) AS SD2VEN ON SHC.HC_PRODUTO = SD2VEN.D2_COD"		+ STR_PULA
	cQryAux += "LEFT JOIN (SELECT SB2.B2_COD,SUM(SB2.B2_QATU) AS ESTQS FROM SB2010 AS SB2 WHERE (SB2.B2_LOCAL = '21' OR SB2.B2_LOCAL = '75') AND SB2.D_E_L_E_T_<>'*' GROUP BY SB2.B2_COD) AS SB2STQ ON SHC.HC_PRODUTO = SB2STQ.B2_COD"		+ STR_PULA
	cQryAux += "LEFT JOIN (SELECT SC2.C2_PRODUTO,SUM(SC2.C2_QUANT) AS PRODS FROM SC2010 AS SC2 WHERE SC2.C2_DATPRF BETWEEN '20190501' AND '20190531' AND SC2.D_E_L_E_T_<>'*' GROUP BY SC2.C2_PRODUTO) AS SC2PRO ON SHC.HC_PRODUTO = SC2PRO.C2_PRODUTO"		+ STR_PULA
	cQryAux += "LEFT JOIN (SELECT SC6.C6_PRODUTO,SUM(C6_QTDVEN) AS VENDAS FROM SC6010 AS SC6 WHERE SC6.C6_ENTREG BETWEEN '20190601' AND '20190630' AND SC6.D_E_L_E_T_<>'*' GROUP BY SC6.C6_PRODUTO) AS SC6VEN ON SHC.HC_PRODUTO = SC6VEN.C6_PRODUTO"		+ STR_PULA
	cQryAux += "LEFT JOIN (SELECT SD2.D2_COD,SUM(D2_QUANT) AS VENDAS FROM SD2010 AS SD2 WHERE SD2.D2_EMISSAO BETWEEN '20190601' AND '20190630' AND SD2.D_E_L_E_T_<>'*' GROUP BY SD2.D2_COD) AS SD2VED ON SHC.HC_PRODUTO = SD2VED.D2_COD"		+ STR_PULA
	cQryAux += "WHERE"		+ STR_PULA
	cQryAux += "SHC.HC_DOC BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"'"		+ STR_PULA
	cQryAux += "AND SHC.HC_DATA BETWEEN '20000101' AND '20191231'"		+ STR_PULA
	cQryAux += "AND SHC.HC_PRODUTO BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"'"		+ STR_PULA
	cQryAux += "AND SHC.D_E_L_E_T_ <> '*'"		+ STR_PULA
	cQryAux += "GROUP BY"			+ STR_PULA
	cQryAux += "SHC.HC_DOC,"		+ STR_PULA
	cQryAux += "SHC.HC_PRODUTO,"	+ STR_PULA
	cQryAux += "SB1.B1_DESC,"		+ STR_PULA
	cQryAux += "SB2STQ.B2_COD,"		+ STR_PULA
	cQryAux += "SB2STQ.ESTQS,"		+ STR_PULA
	cQryAux += "SHC.HC_QUANT,"		+ STR_PULA
	cQryAux += "SD2VEN.PRC_MED"		+ STR_PULA
	cQryAux += "ORDER BY"			+ STR_PULA
	cQryAux += "SHC.HC_PRODUTO,"	+ STR_PULA
	cQryAux += "SHC.HC_DOC"			+ STR_PULA
	cQryAux := ChangeQuery(cQryAux)
	
	//Executando consulta e setando o total da régua
	TCQuery cQryAux New Alias "QRY_AUX"
	Count to nTotal
	oReport:SetMeter(nTotal)
	TCSetField("QRY_AUX", "MES", "C")
	
	//Enquanto houver dados
	oSectDad:Init()
	QRY_AUX->(DbGoTop())
	While ! QRY_AUX->(Eof())
		//Incrementando a régua
		nAtual++
		oReport:SetMsgPrint("Imprimindo registro "+cValToChar(nAtual)+" de "+cValToChar(nTotal)+"...")
		oReport:IncMeter()
		
		//Imprimindo a linha atual
		oSectDad:PrintLine()
		
		QRY_AUX->(DbSkip())
	EndDo
	oSectDad:Finish()
	QRY_AUX->(DbCloseArea())
	SHC->(DbSkip())
	EndDo
	SHC->(DbCloseArea())
	RestArea(aArea)
Return

	

RestArea(aArea)
Return aRetorno
