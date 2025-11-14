#INCLUDE "RWMAKE.CH" 
#INCLUDE "WMSR420.CH"


//-----------------------------------------------------------
/*/{Protheus.doc} WMSR420
Relatório Sintético e Analítico das Embalagens

@author  Alex Egydio
@since   29/06/06
/*/
//-----------------------------------------------------------
Function WMSR420()
Local oReport
	If !Pergunte('WMR420',.T.)
	   Return
	EndIf	
	//Interface de impressão
	oReport := ReportDef()
	oReport:PrintDialog()
Return
//------------------------------------------------------------
//  Definições do relatório
//------------------------------------------------------------
Static Function ReportDef()
Local oReport, oSection1, oSection2, oSection3, oBreak
	oReport := TReport():New('WMSR420', STR0001,'',{|oReport| ReportPrint(oReport)},STR0002 + ' ' + STR0003) // CHECK-OUT DO PROCESSO DE EMBALAGEM // Este programa tem como objetivo imprimir relatorio //de acordo com os parametros informados pelo usuario.
	// oSection 1 (Documentos na Montagem de Volume e as outras duas seções)
	oSection1 := TRSection():New(oReport,STR0032,,,,,,,/*.T.*/,/*.T.*/,,,,,3,,,2) //Carga/Pedido
	TRCell():New(oSection1,'DCS_CARGA'    ,'DCS',/*Titulo*/,/*Picture*/     ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,/*Alinhamento*/)
	TRCell():New(oSection1,'DCS_PEDIDO'   ,'DCS',/*Titulo*/,/*Picture*/     ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,/*Alinhamento*/)
	TRCell():New(oSection1,'DCS_STATUS'   ,'DCS',/*Titulo*/,/*Picture*/     ,15         ,/*lPixel*/,/*{|| code-block de impressao }*/,/*Alinhamento*/)
	TRCell():New(oSection1,'Qtde. Itens'  ,     ,/*Titulo*/,                ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,'LEFT')
	TRCell():New(oSection1,'Qtde. Volumes',     ,/*Titulo*/,                ,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/,'LEFT',,,,,.T.)
	// oSection 2 (Volumes e a seção de itens do volume)
	oSection2 := TRSection():New(oSection1,'',,,,,'Total',,,,,,,.T.,10) //Total
	TRCell():New(oSection2,'DCU_CODVOL'   ,'DCU',STR0033  ,/*Picture*/     ,  ,/*lPixel*/,/*{|| code-block de impressao }*/) //Volume
	TRCell():New(oSection2,'Qtde de Itens',     ,/*Titulo*/,'@e 999,999,999',10,/*lPixel*/,/*{|| code-block de impressao }*/,'LEFT')
	TRCell():New(oSection2,'DCU_NOMOPE'   ,'DCU',STR0034,/*Picture*/     ,  ,/*lPixel*/,/*{|| code-block de impressao }*/) //Operador
	// oSection 3 (Itens do Volume)
	oSection3 := TRSection():New(oSection2, STR0035,,,,,,,,,,,,,3,,,0) //Itens do Volume
	TRCell():New(oSection3,'DCV_CODPRO','DCV',STR0036   ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) //Produto
	TRCell():New(oSection3,'Descrição' ,     ,/*Titulo*/  ,/*Picture*/,Len(SB1->B1_DESC),/*lPixel*/,{|| Posicione('SB1',1,xFilial('SB1')+DCV->DCV_CODPRO,'B1_DESC')})
	TRCell():New(oSection3,'DCV_QUANT' ,'DCV',STR0037,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/) //Quantidade
	TRCell():New(oSection3,'DCV_LOTE'  ,'DCV',/*Titulo*/  ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection3,'DCV_SUBLOT','DCV',/*Titulo*/  ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	TRCell():New(oSection3,'DCV_PRDORI','DCV',/*Titulo*/  ,/*Picture*/,/*Tamanho*/,/*lPixel*/,/*{|| code-block de impressao }*/)
	// Totalizador: total de volumes e total geral de volumes
	TRFunction():New(oSection2:Cell('DCU_CODVOL'),STR0038,'COUNT',,'Volumes','@E 999,999,999',/*uFormula*/,.T.,.T.,.F.,/*oParent*/,/*bCondition*/,/*lDisable*/,{|| Iif(mv_par06 == 1,.T.,.F.)}) //Totalizador Volumes
Return(oReport)
//-----------------------------------------------------------
// Impressão do relatório
//-----------------------------------------------------------
Static Function ReportPrint(oReport)
Local oSection1 := oReport:Section(1)
Local oSection2 := oReport:Section(1):Section(1)
Local oSection3 := oReport:Section(1):Section(1):Section(1)
Local cQuery    := GetNextAlias()
Local cWhere    := ''
Local nQtdItens := 0
Local nQtdVols  := 0
Local nItens    := 0
Local nSumItens := 0
Local nColPos   := 0

	DCT->(DbSetOrder(1))
	DCU->(DbSetOrder(2))
	DCV->(DbSetOrder(1))
	
	DbSelectArea('DCS')
	
	// Inicio do filtro do relatório - Transforma parâmetros Range em expressão SQL    
	MakeSqlExpr(oReport:GetParam())
	
	// Query do relatório 
	oSection1:BeginQuery()
	  
	   cWhere := '%'
	   If mv_par05 <> 4
	      cWhere += " DCS_STATUS IN ('"+Str(mv_par05,1)+"')"
	   Else
	      cWhere += " DCS_STATUS IN ('1','2','3')"
	   EndIf
	   cWhere += '%'
	                            
	   BeginSql Alias cQuery
	
	      SELECT DCS_CODMNT, DCS_CARGA, DCS_PEDIDO, DCS_STATUS
	      
	      FROM %table:DCS% DCS
	      
	      WHERE DCS_FILIAL = %xFilial:SDB% 
	         And DCS_CARGA  Between %Exp:mv_par01% AND %Exp:mv_par02% 
	         And DCS_PEDIDO Between %Exp:mv_par03% AND %Exp:mv_par04% 
	         And %Exp:cWhere%
	         And DCS.%NotDel%
	      
	      ORDER BY DCS_CODMNT,DCS_CARGA,DCS_PEDIDO
	   		
	   EndSql 
	oSection1:EndQuery()
	
	// Régua de progressão
	oReport:SetMeter((cQuery)->(LastRec()))
	If (cQuery)->(!Eof())
	   While !oReport:Cancel() .And. (cQuery)->(!Eof())
	      // Início da Seção 1
	      oSection1:Init()
	      // Soma dos Itens dos Documentos na Montagem de Volumes que será atribuida à celula Qtde. Itens
	      nQtdItens := 0
	      DCT->(DbSeek(xFilial('DCT')+(cQuery)->DCS_CODMNT+(cQuery)->DCS_CARGA+(cQuery)->DCS_PEDIDO))
	      While DCT->(!Eof()) .And. (DCT->DCT_FILIAL+DCT->DCT_CODMNT+DCT->DCT_CARGA+DCT->DCT_PEDIDO == xFilial('DCT')+(cQuery)->DCS_CODMNT+(cQuery)->DCS_CARGA+(cQuery)->DCS_PEDIDO)
	         nQtdItens ++
	         DCT->(DbSkip())
	      EndDo
	      // Soma dos Volumes que será atribuida à celula Qtde. Volumes
	      nQtdVols := 0
	      DCU->(DbSeek(xFilial('DCU')+(cQuery)->DCS_CARGA+(cQuery)->DCS_PEDIDO+(cQuery)->DCS_CODMNT))
	      While DCU->(!Eof()) .And. (DCU->DCU_FILIAL+DCU->DCU_CARGA+DCU->DCU_PEDIDO+DCU->DCU_CODMNT == xFilial('DCU')+(cQuery)->DCS_CARGA+(cQuery)->DCS_PEDIDO+(cQuery)->DCS_CODMNT)
	         nQtdVols++
	         DCU->(DbSkip())
	      EndDo
	      // Atribuindo manualmente os valores para as células
	      oSection1:Cell('DCS_STATUS'):SetValue({STR0018,STR0019,STR0020}[Val((cQuery)->DCS_STATUS)]) // Não Iniciado // Em Andamento // Finalizado
	      oSection1:Cell('Qtde. Itens'):SetValue(PadL(nQtdItens,5,'0'))
	      oSection1:Cell('Qtde. Volumes'):SetValue(PadL(nQtdVols,5,'0'))
	      oSection1:PrintLine()
	      // Se é relatório Analítico
	      If mv_par06 == 1
	         oSection2:Init()
	         If DCU->(DbSeek(xFilial('DCU')+(cQuery)->DCS_CARGA+(cQuery)->DCS_PEDIDO+(cQuery)->DCS_CODMNT))
	            While DCU->(!Eof()) .And. (DCU->DCU_FILIAL+DCU->DCU_CARGA+DCU->DCU_PEDIDO+DCU->DCU_CODMNT == xFilial('DCU')+(cQuery)->DCS_CARGA+(cQuery)->DCS_PEDIDO+(cQuery)->DCS_CODMNT)
	               // Soma dos Itens do Volume que atribuida à celula Qtde de Itens
	               nItens := 0
	               DCV->(DbSeek(xFilial('DCV')+DCU->DCU_CODMNT+DCU->DCU_CODVOL))
	               While DCV->(!Eof()) .And. (DCV->DCV_FILIAL+DCV->DCV_CODMNT+DCV->DCV_CODVOL == xFilial('DCV')+DCU->DCU_CODMNT+DCU->DCU_CODVOL)
	                  nItens++
	                  DCV->(DbSkip())
	               EndDo 
	               oSection2:Cell('Qtde de Itens'):SetValue(nItens)
	               oSection2:PrintLine()
	               // Início da seção 3
	               oSection3:Init()
	               nSumItens := 0
	               DCV->(DbSeek(xFilial('DCV')+DCU->DCU_CODMNT+DCU->DCU_CODVOL))
	               While DCV->(!Eof()) .And. (DCV->DCV_FILIAL+DCV->DCV_CODMNT+DCV->DCV_CODVOL == xFilial('DCV')+DCU->DCU_CODMNT+DCU->DCU_CODVOL)
	                  nSumItens += DCV->DCV_QUANT // Quantidade total de itens de cada volume
	                  oSection3:PrintLine()
	                  DCV->(DbSkip())
	               EndDo
	               // Impressão do total das quantidades dos itens
	               nColPos := oSection3:Cell('DCV_QUANT'):ColPos()
	               oReport:PrintText(Replicate('-',11),,nColPos+55)
	               oReport:PrintText(Transform(nSumItens,'@E 999,999,999.99'),,nColPos)
	               // Final da seção 3
	               oSection3:Finish()
	               // Pular uma linha
	               oReport:SkipLine()
	               DCU->(DbSkip())
	            EndDo
	         Else
	            oReport:SkipLine()
	         EndIf  
	         oSection2:Finish()
	      EndIf
	      // Incrementa a régua de progressão
	      oReport:IncMeter()
	      oSection1:Finish()
	      (cQuery)->(DbSkip())
	   EndDo 
	Else
	   oReport:PrintText(STR0014) // NAO EXISTEM DADOS PARA ESTA SELECAO
	EndIf
	oSection1:CloseQuery()
Return