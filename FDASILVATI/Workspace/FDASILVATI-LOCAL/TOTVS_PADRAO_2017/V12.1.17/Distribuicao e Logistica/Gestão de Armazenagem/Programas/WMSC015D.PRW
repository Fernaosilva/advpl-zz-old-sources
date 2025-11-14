#INCLUDE "WMSC015D.CH"  
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "DBINFO.CH"
#INCLUDE "TOTVS.CH"   


//-----------------------------------------------------------
/*/{Protheus.doc} WMSC015D
Rastreabilidade
@author  Alexsander Burigo Corrêa
@version P11
@Since	  16/05/12  
                                                   
/*/ 
//----------------------------------------------------------- 
Function WMSC015D(nNumSeq,cLocal,cProduto,cPrdOri)   	
Local aCoors   := FWGetDialogSize (oMainWnd )
Local oLayerRas
Local oPnlRas
Local aColsSX3 := {}
Local cPict    := PesqPict('SB2','B2_QATU')
	
Private aFieldRAS:= {}
Private dUltFech := GetUltFech(cLocal,cProduto)
Private dDataIni := dUltFech + 1
Private dDataFim := dDataBase

Private oBrwRas

	// Cria tabela temporária
	CriaTemp()

	// Atualiza dados Kardex
	SetRastro(nNumSeq,cLocal,cProduto,cPrdOri)

	// Trata a altura da janela de acordo com a resolução	
	Define MsDialog oDlgPrinc Title STR0001 From aCoors[1], aCoors [2] To aCoors[3], aCoors[4] Pixel // Rastreabilidade

	// Cria conteiner para os browses

	oLayerRas := FWLayer():New()
	oLayerRas:Init(oDlgPrinc, .F., .T.)
	
	oLayerRas:AddLine( 'RASTRO', 6, .F.)
	oPnlCapa := oLayerRas:GetLinePanel ('RASTRO')
		
	TSay():New( 5,5,{|| buscarSX3('B1_COD',,aColsSX3)},oPnlCapa,,,,,,.T.,CLR_BLUE,CLR_WHITE,200,20) // Produto
	oProduto  := TGet():New( 3,30,{|| cProduto}, oPnlCapa, 50, 9,"@!",,,,,,,.T.,,,{|| .F.},,,,,,,'cProduto',,,,.T.)
	
	TSay():New( 5,90,{||buscarSX3('B1_DESC',,aColsSX3)},oPnlCapa,,,,,,.T.,CLR_BLUE,CLR_WHITE,200,20) // Saldo		
	oDescProd := TGet():New( 3,125,{|| Posicione('SB1',1,xFilial('SB1')+cProduto,'SB1->B1_DESC')}, oPnlCapa, 200, 9,"@!",,,,,,,.T.,,,{|| .F.},,,,,,,'cDescProd',,,,.T.)
	
	// Define painel Detail
	oLayerRas:AddLine( 'RAS', 94, .F.)
	oPnlRas := oLayerRas:GetLinePanel ('RAS')		
	
	// Monta browse
	aColsRas:= {;
    	 { buscarSX3('D2_EMISSAO',,aColsSX3)       ,{|| ('WMSRAS')->KR_DATA}   ,'D',aColsSX3[2],0,aColsSX3[3],aColsSX3[4],.F.,,.F.,},;
    	 { buscarSX3('D2_DOC',,aColsSX3)           ,{|| ('WMSRAS')->KR_DOCTO}  ,'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,.F.,},;
    	 { buscarSX3('D2_SERIE',,aColsSX3)         ,{|| ('WMSRAS')->KR_SERIE}  ,'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,.F.,},;
    	 { buscarSX3('D2_CLIENTE',,aColsSX3)       ,{|| ('WMSRAS')->KR_CLIENTE},'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,.F.,},;
    	 { buscarSX3('D2_LOJA',,aColsSX3)          ,{|| ('WMSRAS')->KR_LOJA}   ,'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,.F.,},;
    	 { buscarSX3('D2_TES',,aColsSX3)           ,{|| ('WMSRAS')->KR_TES}    ,'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,.F.,},;
    	 { buscarSX3('D2_CF',,aColsSX3)            ,{|| ('WMSRAS')->KR_CF}     ,'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,.F.,},;
    	 { buscarSX3('D2_LOTECTL',,aColsSX3)       ,{|| ('WMSRAS')->KR_LOTE}   ,'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,.F.,},;
    	 { buscarSX3('D2_NUMLOTE',,aColsSX3)       ,{|| ('WMSRAS')->KR_NUMLOTE},'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,.F.,},;
    	 { buscarSX3('D2_LOCALIZ',,aColsSX3)       ,{|| ('WMSRAS')->KR_LOCALIZ},'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,.F.,},;
    	 { buscarSX3('D2_NUMSERI',,aColsSX3)       ,{|| ('WMSRAS')->KR_NUMSERI},'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,.F.,},;
    	 { buscarSX3('D2_QUANT',,aColsSX3)         ,{|| ('WMSRAS')->KR_QUANT}  ,'N',aColsSX3[2],2,aColsSX3[3],aColsSX3[4],.F.,,.F.,},;
    	 { buscarSX3('D2_QTSEGUM',,aColsSX3)       ,{|| ('WMSRAS')->KR_QTSEGUM},'N',aColsSX3[2],2,aColsSX3[3],aColsSX3[4],.F.,,.F.,},;
    	 { buscarSX3('D2_NUMSEQ',,aColsSX3)        ,{|| ('WMSRAS')->KR_NUMSEQ} ,'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,.F.,};
	     		}
		
	oBrwRas := FWMBrowse():New()
	oBrwRas:SetAlias('WMSRAS')
	oBrwRas:SetOwner(oPnlRas)	
	oBrwRas:SetFields(aColsRas)	
	oBrwRas:SetMenuDef('')
	oBrwRas:AddLegend("AllTrim(('WMSRAS')->KR_ORIGEM) == 'NF ENTRADA'"   ,'YELLOW',STR0002) // NF. Entrada
	oBrwRas:AddLegend("AllTrim(('WMSRAS')->KR_ORIGEM) == 'NF SAIDA'"     ,'BLUE'  ,STR0003) // NF. Saída
	oBrwRas:AddLegend("AllTrim(('WMSRAS')->KR_ORIGEM) == 'ENTRADA'"      ,'ORANGE',STR0004) // Entrada
	oBrwRas:AddLegend("AllTrim(('WMSRAS')->KR_ORIGEM) == 'SAIDA'"        ,'BLACK' ,STR0005) // Saída
	oBrwRas:AddLegend("AllTrim(('WMSRAS')->KR_ORIGEM) == 'TRANSFERENCIA'",'BROWN' ,STR0006) // Transferência
	oBrwRas:AddLegend("AllTrim(('WMSRAS')->KR_ORIGEM) == 'À ENDEREÇAR'"  ,'WHITE' ,STR0007) // À Endereçar
	oBrwRas:SetFixedBrowse(.T.)	
	oBrwRas:SetAmbiente(.F.)	
	oBrwRas:SetWalkThru(.F.)	
	oBrwRas:SetDescription(STR0001)// Rastreabilidade
	oBrwRas:DisableDetails()
	oBrwRas:SetProfileID('1')
	oBrwRas:Activate()

	
	// Ativa a janela e efetua a carga das consultas e criação dos browsers
	Activate MsDialog oDlgPrinc Center		
	
	delTabTmp('WMSRAS')
Return Nil
//-----------------------------------------------------------
/*/{Protheus.doc} GetUltFech
Busca Data Ultimo Fechamento

@author  Alexsander Burigo Corrêa
@version P12
@Since	16/05/12
@version 1.0
@obs		Busca Data Ultimo Fechamento     
            
/*/ 
//-----------------------------------------------------------
Static Function GetUltFech()
Local cAliSB9  := GetNextAlias()
Local dUltFech
	cQuery := "SELECT MAX(B9_DATA) AS B9_DATA FROM "+RETSQLNAME('SB9')+" WHERE B9_FILIAL='"+xFilial("SB9")+"' AND B9_LOCAL = '"+ SB2->B2_LOCAL + "' AND D_E_L_E_T_ <> '*' AND B9_COD = '" + SB2->B2_COD + "' AND B9_DATA < '"+DTOS(dDatabase)+"'"
	cQuery := ChangeQuery(cQuery)
	DBUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliSB9,.F.,.T.)
	TCSETFIELD(cAliSB9,'B9_DATA','D')
	dUltFech := (cAliSB9)->B9_DATA
	(cAliSB9)->( DBCloseArea())
Return dUltFech
//-----------------------------------------------------------
/*/{Protheus.doc} CriaTemp
Cria tabelas temporárias

@author  Alexsander Burigo Corrêa
@version P12
@Since	16/05/12
@version 1.0
@obs		Cria tabelas temporárias     
            
/*/ 
//-----------------------------------------------------------
Static Function CriaTemp()
	//----------------------------------------
	// Cria tabela temporária Rastreabilidade
	//---------------------------------------- 	
	AAdd(aFieldRAS,{'KR_ORDEM' ,'C',13,0})
	AAdd(aFieldRAS,{'KR_TABELA','C',30,0})
	AAdd(aFieldRAS,{'KR_ORIGEM','C',13,0})
	
	buscarSX3('D2_EMISSAO',,aColsSX3)
    AAdd(aFieldRAS,{'KR_DATA','D',aColsSX3[3],aColsSX3[4]})
    
    buscarSX3('D2_DOC',,aColsSX3)
  	AAdd(aFieldRAS,{'KR_DOCTO','C',aColsSX3[3],aColsSX3[4]})
  	
  	buscarSX3('D2_SERIE',,aColsSX3)
 	AAdd(aFieldRAS,{'KR_SERIE','C',aColsSX3[3],aColsSX3[4]}) 
 	
 	buscarSX3('D2_CLIENTE',,aColsSX3)
    AAdd(aFieldRAS,{'KR_CLIENTE','C',aColsSX3[3],aColsSX3[4]})
    
    buscarSX3('D2_LOJA',,aColsSX3)
    AAdd(aFieldRAS,{'KR_LOJA','C',aColsSX3[3],aColsSX3[4]})
    
    buscarSX3('D2_TES',,aColsSX3)
    AAdd(aFieldRAS,{'KR_TES','C',aColsSX3[3],aColsSX3[4]})
    
    buscarSX3('D2_CF',,aColsSX3)
    AAdd(aFieldRAS,{'KR_CF','C',aColsSX3[3],aColsSX3[4]})
    
    buscarSX3('D2_LOTECTL',,aColsSX3)
 	AAdd(aFieldRAS,{'KR_LOTE','C',aColsSX3[3],aColsSX3[4]})
 	
 	buscarSX3('D2_NUMLOTE',,aColsSX3)
 	AAdd(aFieldRAS,{'KR_NUMLOTE','C',aColsSX3[3],aColsSX3[4]})
 	
 	buscarSX3('D2_LOCALIZ',,aColsSX3)
 	AAdd(aFieldRAS,{'KR_LOCALIZ','C',aColsSX3[3],aColsSX3[4]})
 	
 	buscarSX3('D2_NUMSERI',,aColsSX3)
    AAdd(aFieldRAS,{'KR_NUMSERI','C',aColsSX3[3],aColsSX3[4]})
    
    buscarSX3('D2_QUANT',,aColsSX3)
    AAdd(aFieldRAS,{'KR_QUANT','N',aColsSX3[3],aColsSX3[4]}) 
    
    buscarSX3('D2_QTSEGUM',,aColsSX3)
    AAdd(aFieldRAS,{'KR_QTSEGUM','N',aColsSX3[3],aColsSX3[4]})
    
    buscarSX3('D2_NUMSEQ',,aColsSX3)
    AAdd(aFieldRAS,{'KR_NUMSEQ','C',aColsSX3[3],aColsSX3[4]}) 	      

   	// Cria tabelas temporárias
	criaTabTmp(aFieldRAS,{'KR_NUMSEQ+KR_ORDEM+KR_TES'},'WMSRAS')
Return .T.
//-----------------------------------------------------------
/*/{Protheus.doc} SetRastro
Rastreabilidade

@author  Alexsander Burigo Corrêa
@version P12
@Since	16/05/12
@version 1.0
@obs		Rastreabilidade     
            
/*/ 
//-----------------------------------------------------------
Static Function SetRastro(nNumSeq,cLocal,cProduto,cPrdOri)
Local cQuery    := ""
Local cAliasQry := ""
Local aRastrear := {}

	cQuery := " SELECT 'A' AS TIPO," 
	cQuery +=         " 'NF ENTRADA' AS OPERACAO," 
	cQuery +=         " SD1.D1_DOC AS DOC,"
	cQuery +=         " SD1.D1_SERIE AS SERIE," 
	cQuery +=         " SD1.D1_FORNECE AS CLIFOR,"
	cQuery +=         " SD1.D1_LOJA AS LOJA,"
	cQuery +=         " SD1.D1_TIPO AS TPDOC,"
	cQuery +=         " SD1.D1_ORIGLAN AS ORIGEM,"
	cQuery +=         " SD1.D1_DTDIGIT AS DATA,"
	cQuery +=         " SD1.D1_TES AS TES,"
	cQuery +=         " SD1.D1_CF AS CF,"
	cQuery +=         " SD1.D1_QUANT AS QUANT,"
	cQuery +=         " SD1.D1_QTSEGUM AS QTSEGUM," 
	cQuery +=         " SD1.D1_NUMSEQ AS NUMSEQ,"
	cQuery +=         " SD1.D1_LOTECTL AS LOTECTL,"
	cQuery +=         " SD1.D1_NUMLOTE AS NUMLOTE,"
	cQuery +=         " '"+Space(tamSx3("D2_LOCALIZ")[1])+"' AS LOCALIZ,"
	cQuery +=         " '"+Space(tamSx3("D2_NUMSERI")[1])+"' AS NUMSERI,"
	cQuery +=         " '"+Space(tamSx3("D5_DTVALID")[1])+"' AS DTVALID"
	cQuery +=   " FROM "+RetSqlName('SD1')+" SD1"
	cQuery +=       " ,"+RetSqlName('SF4')+" SF4"
	cQuery +=  " WHERE SD1.D1_FILIAL  = '"+xFilial('SD1')+"'"
	cQuery +=    " AND SD1.D1_LOCAL   = '"+cLocal+"'"
	cQuery +=    " AND SD1.D1_COD     = '"+cProduto+"'"
	cQuery +=    " AND SF4.F4_FILIAL  = '"+xFilial('SF4')+"'"
	cQuery +=    " AND SF4.F4_CODIGO  = SD1.D1_TES "
	cQuery +=    " AND SD1.D1_NUMSEQ  = '"+nNumSeq+"'"
	cQuery +=    " AND SF4.F4_ESTOQUE = 'S'"
	cQuery +=    " AND SF4.D_E_L_E_T_ = ' '"
	cQuery +=    " AND SD1.D_E_L_E_T_ = ' '"
	cQuery +=  " UNION ALL"
	cQuery += " SELECT 'B' AS TIPO,"
	cQuery +=        " 'NF SAIDA' AS OPERACAO,"
	cQuery +=        " SD2.D2_DOC AS DOC,"
	cQuery +=        " SD2.D2_SERIE AS SERIE,"
	cQuery +=        " SD2.D2_CLIENTE AS CLIFOR,"
	cQuery +=        " SD2.D2_LOJA AS LOJA,"
	cQuery +=        " '"+Space(tamSx3("D1_TIPO")[1])+"' AS TPDOC,"
	cQuery +=        " SD2.D2_ORIGLAN AS ORIGEM,"
	cQuery +=        " SD2.D2_EMISSAO AS DATA,"
	cQuery +=        " SD2.D2_TES AS TES,"
	cQuery +=        " SD2.D2_CF AS CF,"
	cQuery +=        " SD2.D2_QUANT AS QUANT,"
	cQuery +=        " SD2.D2_QTSEGUM AS QTSEGUM,"
	cQuery +=        " SD2.D2_NUMSEQ AS NUMSEQ,"
	cQuery +=        " SD2.D2_LOTECTL AS LOTECTL,"
	cQuery +=        " SD2.D2_NUMLOTE AS NUMLOTE,"
	cQuery +=        " SD2.D2_LOCALIZ AS LOCALIZ,"
	cQuery +=        " SD2.D2_NUMSERI AS NUMSERI,"
	cQuery +=        " '"+Space(tamSx3("D5_DTVALID")[1])+"' AS DTVALID"
	cQuery +=   " FROM "+RetSqlName('SD2')+" SD2"
	cQuery +=       " ,"+RetSqlName('SF4')+" SF4"
	cQuery +=  " WHERE SD2.D2_FILIAL  = '"+xFilial('SD2')+"'"
	cQuery +=    " AND SD2.D2_LOCAL   = '"+cLocal+"'"
	cQuery +=    " AND SD2.D2_COD     = '"+cProduto+"'"
	cQuery +=    " AND SD2.D2_NUMSEQ  = '"+nNumSeq+"'"
	cQuery +=    " AND SF4.F4_FILIAL  = '"+xFilial('SF4')+"'"
	cQuery +=    " AND SF4.F4_CODIGO  = SD2.D2_TES"
	cQuery +=    " AND SF4.F4_ESTOQUE = 'S'"
	cQuery +=    " AND SF4.D_E_L_E_T_ = ' '"
	cQuery +=    " AND SD2.D_E_L_E_T_ = ' '"
	cQuery +=  " UNION ALL"
	cQuery += " SELECT 'C' AS TIPO,"
	cQuery +=        " CASE WHEN SD3.D3_TM IN ('499','999') THEN 'TRANSFERENCIA'"
	cQuery +=             " WHEN SD3.D3_TM NOT IN ('499','999') AND SD3.D3_TM <= '500' THEN 'ENTRADA'"
	cQuery +=             " WHEN SD3.D3_TM NOT IN ('499','999') AND SD3.D3_TM > '500' THEN 'SAIDA'"
	cQuery +=        " END OPERACAO,"
	cQuery +=         " SD3.D3_DOC AS DOC,"
	cQuery +=         " '"+Space(tamSx3("D2_SERIE")[1])+"' AS SERIE,"
	cQuery +=         " '"+Space(tamSx3("D2_CLIENTE")[1])+"' AS CLIFOR,"
	cQuery +=         " '"+Space(tamSx3("D2_LOJA")[1])+"' AS LOJA,"
	cQuery +=         " '"+Space(tamSx3("D1_TIPO")[1])+"' AS TPDOC,"
	cQuery +=         " '"+Space(tamSx3("D2_ORIGLAN")[1])+"' AS ORIGEM,"
	cQuery +=         " SD3.D3_EMISSAO AS DATA,"
	cQuery +=         " SD3.D3_TM AS TES,"
	cQuery +=         " SD3.D3_CF AS CF,"
	cQuery +=         " SD3.D3_QUANT AS QUANT,"
	cQuery +=         " SD3.D3_QTSEGUM AS QTSEGUM,"
	cQuery +=         " SD3.D3_NUMSEQ AS NUMSEQ,"
	cQuery +=         " SD3.D3_LOTECTL AS LOTECTL,"
	cQuery +=         " SD3.D3_NUMLOTE AS NUMLOTE,"
	cQuery +=         " SD3.D3_LOCALIZ AS LOCALIZ,"
	cQuery +=         " SD3.D3_NUMSERI AS NUMSERI,"
	cQuery +=         " '"+Space(tamSx3("D5_DTVALID")[1])+"' AS DTVALID"
	cQuery +=   " FROM "+RetSqlName('SD3')+" SD3"
	cQuery +=  " WHERE SD3.D3_FILIAL  = '"+xFilial('SD3')+"'"
	cQuery +=    " AND SD3.D3_LOCAL   = '"+cLocal+"'"
	cQuery +=    " AND SD3.D3_COD     = '"+cProduto+"'"
	cQuery +=    " AND SD3.D3_NUMSEQ  = '"+nNumSeq+"'"
	cQuery +=    " AND SD3.D3_EMISSAO >= '"+DTOS(dDataIni)+"'"
	cQuery +=    " AND SD3.D3_EMISSAO <= '"+DTOS(dDataFim)+"'"
	cQuery +=    " AND SD3.D3_ESTORNO = ' '"
	cQuery +=    " AND SD3.D_E_L_E_T_ = ' '"
	cQuery +=  " UNION ALL"	
	cQuery += " SELECT 'D' AS TIPO,"
	cQuery +=        " CASE WHEN SD5.D5_ORIGLAN IN ('499','999') THEN 'TRANSFERENCIA'"
	cQuery +=             " WHEN SD5.D5_ORIGLAN NOT IN ('499','999') AND SD5.D5_ORIGLAN <= '500' THEN 'ENTRADA'"
	cQuery +=             " WHEN SD5.D5_ORIGLAN NOT IN ('499','999') AND SD5.D5_ORIGLAN > '500' THEN 'SAIDA'"
	cQuery +=        " END OPERACAO,"
	cQuery +=        " SD5.D5_DOC AS DOC,"
	cQuery +=        " SD5.D5_SERIE AS SERIE,"
	cQuery +=        " SD5.D5_CLIFOR AS CLIFOR,"
	cQuery +=        " SD5.D5_LOJA AS LOJA,"
	cQuery +=        " '"+Space(tamSx3("D1_TIPO")[1])+"' AS TPDOC,"
	cQuery +=        " SD5.D5_ORIGLAN AS ORIGEM,"
	cQuery +=        " SD5.D5_DATA AS DATA,"
	cQuery +=        " '"+Space(tamSx3("D3_TM")[1])+"' AS TES,"
	cQuery +=        " '"+Space(tamSx3("D2_CF")[1])+"' AS CF,"
	cQuery +=        " SD5.D5_QUANT AS QUANT,"
	cQuery +=        " SD5.D5_QTSEGUM AS QTSEGUM,"
	cQuery +=        " SD5.D5_NUMSEQ AS D5_NUMSEQ,"
	cQuery +=        " SD5.D5_LOTECTL AS LOTECTL,"
	cQuery +=        " SD5.D5_NUMLOTE AS NUMLOTE,"
	cQuery +=        " '"+Space(tamSx3("D2_LOCALIZ")[1])+"' AS LOCALIZ,"
	cQuery +=        " '"+Space(tamSx3("D2_NUMSERI")[1])+"' AS NUMSERI,"
	cQuery +=        " SD5.D5_DTVALID AS DTVALID"
	cQuery +=   " FROM "+RetSqlName('SD5')+" SD5"
	cQuery +=  " WHERE SD5.D5_FILIAL  = '"+xFilial('SD5')+"'"
	cQuery +=    " AND SD5.D5_LOCAL   = '"+cLocal+"'"
	cQuery +=    " AND SD5.D5_PRODUTO = '"+cProduto+"'"
	cQuery +=    " AND SD5.D5_NUMSEQ  = '"+nNumSeq+"'"
	cQuery +=    " AND SD5.D5_ESTORNO = ' '"
	cQuery +=    " AND SD5.D_E_L_E_T_ = ' '"
	cQuery +=  " UNION ALL"
	cQuery += " SELECT 'E' AS TIPO,"
	cQuery +=        " CASE WHEN D13.D13_TM IN ('499','999') THEN 'TRANSFERENCIA'"
	cQuery +=             " WHEN D13.D13_TM NOT IN ('499','999') AND D13.D13_TM <= '500' THEN 'ENTRADA'"
	cQuery +=             " WHEN D13.D13_TM NOT IN ('499','999') AND D13.D13_TM > '500' THEN 'SAIDA'"
	cQuery +=        " END OPERACAO,"
	cQuery +=        " D13.D13_DOC AS DOC,"
	cQuery +=        " D13.D13_SERIE AS SERIE,"
	cQuery +=        " D13.D13_CLIFOR AS CLIFOR,"
	cQuery +=        " D13.D13_LOJA AS LOJA,"
	cQuery +=        " '"+Space(tamSx3("D1_TIPO")[1])+"' AS TPDOC,"
	cQuery +=        " '"+Space(tamSx3("D2_ORIGLAN")[1])+"' AS ORIGEM,"
	cQuery +=        " D13.D13_DTESTO AS DATA,"
	cQuery +=        " D13.D13_TM AS TES,"
	cQuery +=        " '"+Space(tamSx3("D2_CF")[1])+"' AS CF,"
	cQuery +=        " D13.D13_QTDEST AS QUANT,"
	cQuery +=        " D13.D13_QTDES2 AS QTSEGUM,"
	cQuery +=        " D13.D13_NUMSEQ AS NUMSEQ,"
	cQuery +=        " D13.D13_LOTECT AS LOTECT,"
	cQuery +=        " D13.D13_NUMLOT AS NUMLOTE,"
	cQuery +=        " D13.D13_ENDER AS LOCALIZ,"
	cQuery +=        " D13.D13_NUMSER AS NUMSERI,"
	cQuery +=        " '"+Space(tamSx3("D5_DTVALID")[1])+"' AS DTVALID"
	cQuery +=   " FROM "+RetSqlName('D13')+" D13"
	cQuery +=  " WHERE D13.D13_FILIAL = '"+xFilial('D13')+"'"
	cQuery +=    " AND D13.D13_LOCAL  = '"+cLocal+"'"
	cQuery +=    " AND D13.D13_PRODUT = '"+cProduto+"'"
	cQuery +=    " AND D13.D13_PRDORI = '"+cPrdOri+"'"
	cQuery +=    " AND D13.D13_NUMSEQ = '"+nNumSeq+"'"
	cQuery +=    " AND D13.D_E_L_E_T_ = ' '"
	cQuery +=  " ORDER BY TIPO,
	cQuery +=           " DATA,"
	cQuery +=           " NUMSEQ"
	cQuery := ChangeQuery(cQuery)
	cAliasQry := GetNextAlias()
	DBUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
	TCSETFIELD( cAliasQry,'DATA','D')
	TCSETFIELD( cAliasQry,'DTVALID','D')
	
	While (cAliasQry)->(!Eof())
		// Movimentos SD1/SD2/SD3/SD5/D13	
		AAdd(aRastrear,{(cAliasQry)->TIPO,X2NOME(),(cAliasQry)->OPERACAO,(cAliasQry)->DATA,(cAliasQry)->DOC,(cAliasQry)->SERIE,(cAliasQry)->CLIFOR,(cAliasQry)->LOJA,(cAliasQry)->TES,(cAliasQry)->CF,(cAliasQry)->LOTECTL,(cAliasQry)->NUMLOTE,(cAliasQry)->LOCALIZ,(cAliasQry)->NUMSERI,(cAliasQry)->QUANT,(cAliasQry)->QTSEGUM,(cAliasQry)->NUMSEQ})
		(cAliasQry)->(dbSkip())
	EndDo
	(cAliasQry)->(dbCloseArea())
	
   	MntCargDad('WMSRAS',aRastrear, aFieldRAS)
Return .T.