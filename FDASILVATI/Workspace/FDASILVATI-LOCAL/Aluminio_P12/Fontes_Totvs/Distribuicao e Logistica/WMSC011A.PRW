#INCLUDE "WMSC011A.CH"  
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "DBINFO.CH"
#INCLUDE "TOTVS.CH"   

//-----------------------------------------------------------
/*/{Protheus.doc}
Rastreabilidade
@author  Alexsander Burigo Corrêa
@version P11
@Since	  16/05/12
@obs     
                                                   
/*/ 
//----------------------------------------------------------- 
Function WMSC011A(nNUMSEQ)   	
Local aCoors   := FWGetDialogSize (oMainWnd )
Local oLayerRas
Local oPnlRas
Local aColsSX3 := {}
Local cPict    := PesqPict('SB2','B2_QATU')
	
Private aFieldRAS:= {}
Private dUltFech := GetUltFech()
Private dDataIni := dUltFech + 1
Private dDataFim := dDataBase

Private oBrwRas
	// Cria tabela temporária
	CriaTemp()
	// Atualiza dados Kardex
	SetRastro(nNUMSEQ)
	// Trata a altura da janela de acordo com a resolução	
	Define MsDialog oDlgPrinc Title STR0001 From aCoors[1], aCoors [2] To aCoors[3], aCoors[4] Pixel // Rastreabilidade
	// Cria conteiner para os browses
	oLayerRas := FWLayer():New()
	oLayerRas:Init(oDlgPrinc, .F., .T.)
	
	oLayerRas:AddLine( 'RASTRO', 6, .F.)
	oPnlCapa := oLayerRas:GetLinePanel ('RASTRO')
		
	TSay():New( 5,5,{|| buscarSX3('B1_COD',,aColsSX3)},oPnlCapa,,,,,,.T.,CLR_BLUE,CLR_WHITE,200,20) // Produto
	oProduto  := TGet():New( 3,30,{|| SB2->B2_COD}, oPnlCapa, 50, 9,"@!",,,,,,,.T.,,,{|| .F.},,,,,,,'cProduto',,,,.T.)
	
	TSay():New( 5,90,{||buscarSX3('B1_DESC',,aColsSX3)},oPnlCapa,,,,,,.T.,CLR_BLUE,CLR_WHITE,200,20) // Saldo		
	oDescProd := TGet():New( 3,125,{|| Posicione('SB1',1,xFilial('SB1')+SB2->B2_COD,'SB1->B1_DESC')}, oPnlCapa, 200, 9,"@!",,,,,,,.T.,,,{|| .F.},,,,,,,'cDescProd',,,,.T.)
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
/*/{Protheus.doc}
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
/*/{Protheus.doc}
Cria tabelas temporárias

@author  Alexsander Burigo Corrêa
@version P12
@Since	16/05/12
@version 1.0
@obs		Cria tabelas temporárias     
            
/*/ 
//-----------------------------------------------------------
Static Function CriaTemp(nNUMSEQ)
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
/*/{Protheus.doc}
Rastreabilidade

@author  Alexsander Burigo Corrêa
@version P12
@Since	16/05/12
@version 1.0
@obs		Rastreabilidade     
            
/*/ 
//-----------------------------------------------------------

Static Function SetRastro(nNUMSEQ)
Local cAliasSD1  := GetNextAlias()
Local cAliasSD2  := GetNextAlias()
Local cAliasSD3  := GetNextAlias()	 
Local cAliasSD5  := GetNextAlias()		
Local cAliasSDB  := GetNextAlias()
Local aRastrear  := {}

	// Movimento do SD1
	cQuery := " SELECT D1_DOC, D1_SERIE, D1_FORNECE, D1_LOJA, D1_TIPO, D1_ORIGLAN, D1_DTDIGIT, D1_TES, D1_CF, D1_QUANT,D1_QTSEGUM, D1_NUMSEQ, D1_LOTECTL, D1_NUMLOTE FROM "+RETSQLNAME("SD1")+", "+RETSQLNAME("SF4")
	cQuery += " WHERE D1_FILIAL='"+xFilial("SD1")+"' AND D1_LOCAL='"+SB2->B2_LOCAL+"' AND "+RETSQLNAME("SD1")+".D_E_L_E_T_ <> '*' AND D1_COD = '"+SB2->B2_COD+"'"
	cQuery += " AND "+IF(Empty(xFilial("SF4")),"D1_TES=F4_CODIGO","D1_FILIAL=F4_FILIAL AND D1_TES=F4_CODIGO")+" AND F4_ESTOQUE = 'S' AND "+RETSQLNAME("SF4")+".D_E_L_E_T_ <> '*' "
	cQuery += " AND D1_NUMSEQ = '" + nNUMSEQ + "'" 
	cQuery += " ORDER BY D1_DTDIGIT,D1_NUMSEQ"  
	cQuery := ChangeQuery(cQuery)
	DBUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasSD1,.F.,.T.)
	TCSETFIELD( cAliasSD1,'D1_DTDIGIT','D')

	dbSelectArea(cAliasSD1)
	(cAliasSD1)->( dbGoTop() )
	While !(cAliasSD1)->( Eof() )		
		AAdd(aRastrear,{'A',X2NOME(),'NF ENTRADA',(cAliasSD1)->D1_DTDIGIT,(cAliasSD1)->D1_DOC,(cAliasSD1)->D1_SERIE,(cAliasSD1)->D1_FORNECE,(cAliasSD1)->D1_LOJA,(cAliasSD1)->D1_TES,(cAliasSD1)->D1_CF,(cAliasSD1)->D1_LOTECTL,(cAliasSD1)->D1_NUMLOTE,Nil,Nil,(cAliasSD1)->D1_QUANT,(cAliasSD1)->D1_QTSEGUM,(cAliasSD1)->D1_NUMSEQ})
		  
		(cAliasSD1)->( dbSkip() )
	Enddo                         
	(cAliasSD1)->( DBCloseArea())
	
	
	// Movimento do SD2
	DBSelectArea('SF2')
	DBSetOrder(1) // F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL+F2_TIPO
		
	cQuery := " SELECT D2_DOC, D2_SERIE, D2_CLIENTE, D2_LOJA, D2_ORIGLAN, D2_EMISSAO, D2_TES, D2_CF, D2_QUANT, D2_QTSEGUM, D2_NUMSEQ, D2_LOTECTL, D2_NUMLOTE, D2_LOCALIZ, D2_NUMSERI FROM "+RETSQLNAME("SD2")+", "+RETSQLNAME("SF4")
	cQuery += " WHERE D2_FILIAL='"+xFilial("SD2")+"' AND D2_LOCAL='"+SB2->B2_LOCAL+"' AND "+RETSQLNAME("SD2")+".D_E_L_E_T_ <> '*' AND D2_COD = '"+SB2->B2_COD+"'"
	cQuery += " AND "+IF(Empty(xFilial("SF4")),"D2_TES=F4_CODIGO","D2_FILIAL=F4_FILIAL AND D2_TES=F4_CODIGO")+" AND F4_ESTOQUE = 'S' AND "+RETSQLNAME("SF4")+".D_E_L_E_T_ <> '*' "
	cQuery += " AND D2_NUMSEQ = '" + nNUMSEQ + "'" 
	cQuery += " ORDER BY D2_EMISSAO,D2_NUMSEQ"
	cQuery := ChangeQuery(cQuery)
	DBUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasSD2,.F.,.T.)
	TCSETFIELD( cAliasSD2,'D2_EMISSAO','D')

	DBSelectArea(cAliasSD2)
	(cAliasSD2)->( dbGoTop() )
	While !(cAliasSD2)->( Eof() )	
	
		AAdd(aRastrear,{'B',X2NOME(),'NF SAIDA',(cAliasSD2)->D2_EMISSAO,(cAliasSD2)->D2_DOC,(cAliasSD2)->D2_SERIE,(cAliasSD2)->D2_CLIENTE,(cAliasSD2)->D2_LOJA,(cAliasSD2)->D2_TES,(cAliasSD2)->D2_CF,(cAliasSD2)->D2_LOTECTL,(cAliasSD2)->D2_NUMLOTE,(cAliasSD2)->D2_LOCALIZ,(cAliasSD2)->D2_NUMSERI,(cAliasSD2)->D2_QUANT,(cAliasSD2)->D2_QTSEGUM,(cAliasSD2)->D2_NUMSEQ})
	  	
		(cAliasSD2)->( dbSkip() )
	Enddo   
	(cAliasSD2)->( DBCloseArea())
	
	// Movimento do SD3
	cQuery := " SELECT D3_EMISSAO, D3_TM, D3_CF, D3_DOC, D3_QUANT, D3_QTSEGUM, D3_NUMSEQ, D3_LOTECTL, D3_NUMLOTE, D3_LOCALIZ, D3_NUMSERI FROM "+RETSQLNAME("SD3")
	cQuery += " WHERE D3_FILIAL='"+xFilial("SD3")+"' AND D3_LOCAL='"+SB2->B2_LOCAL+"' AND "+RETSQLNAME("SD3")+".D_E_L_E_T_ <> '*' AND D3_COD = '"+SB2->B2_COD+"'"
	cQuery += " AND D3_ESTORNO=' ' AND D3_EMISSAO >= '"+DTOS(dDataIni)+"' AND D3_EMISSAO <= '"+DTOS(dDataFim)+"'"
	cQuery += " AND D3_NUMSEQ = '" + nNUMSEQ + "'" 
	cQuery += " ORDER BY D3_EMISSAO,D3_NUMSEQ"
	cQuery := ChangeQuery(cQuery)
	DBUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasSD3,.F.,.T.)
	TCSETFIELD( cAliasSD3,'D3_EMISSAO','D')

	DBSelectArea(cAliasSD3)
	(cAliasSD3)->( dbGoTop() )
	While !(cAliasSD3)->( Eof() )	
		AAdd(aRastrear,{'C',X2NOME(),IIF((cAliasSD3)->D3_TM$'499/999','TRANSFERENCIA',IIF((cAliasSD3)->D3_TM<='500','ENTRADA','SAIDA')),(cAliasSD3)->D3_EMISSAO,(cAliasSD3)->D3_DOC,Nil,Nil,Nil,(cAliasSD3)->D3_TM,(cAliasSD3)->D3_CF,(cAliasSD3)->D3_LOTECTL,(cAliasSD3)->D3_NUMLOTE,(cAliasSD3)->D3_LOCALIZ,(cAliasSD3)->D3_NUMSERI,(cAliasSD3)->D3_QUANT,(cAliasSD3)->D3_QTSEGUM,(cAliasSD3)->D3_NUMSEQ})
	  	(cAliasSD3)->( dbSkip() )
	Enddo      	
	(cAliasSD3)->( DBCloseArea())

	// Movimento do SD5
	cQuery := " SELECT D5_DATA,D5_ORIGLAN,D5_DOC,D5_SERIE, D5_CLIFOR, D5_LOJA, D5_LOTECTL,D5_NUMLOTE,D5_DTVALID,D5_QUANT, D5_QTSEGUM, D5_NUMSEQ FROM "+RETSQLNAME("SD5")
	cQuery += " WHERE D5_FILIAL='"+xFilial("SD5")+"' AND D5_LOCAL='"+SB2->B2_LOCAL+"' AND "+RETSQLNAME("SD5")+".D_E_L_E_T_ <> '*' AND D5_PRODUTO = '"+SB2->B2_COD+"'"
	cQuery += " AND D5_ESTORNO = ' ' "
	cQuery += " AND D5_NUMSEQ = '" + nNUMSEQ + "'" 
	cQuery += " ORDER BY D5_DATA,D5_NUMSEQ"
	cQuery := ChangeQuery(cQuery)
	DBUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasSD5,.F.,.T.)
	TCSETFIELD( cAliasSD5,'D5_DATA','D')
	TCSETFIELD( cAliasSD5,'D5_DTVALID','D')

	dbSelectArea(cAliasSD5)
	(cAliasSD5)->( dbGoTop() )

	While !(cAliasSD5)->( Eof() )                                                                             
		AAdd(aRastrear,{'D',X2NOME(),IIF((cAliasSD5)->D5_ORIGLAN$'499/999','TRANSFERENCIA',IIF((cAliasSD5)->D5_ORIGLAN<='500','ENTRADA','SAIDA')),(cAliasSD5)->D5_DATA,(cAliasSD5)->D5_DOC,(cAliasSD5)->D5_SERIE,(cAliasSD5)->D5_CLIFOR,(cAliasSD5)->D5_LOJA,(cAliasSD5)->D5_ORIGLAN,Nil,(cAliasSD5)->D5_LOTECTL,(cAliasSD5)->D5_NUMLOTE,Nil,Nil,(cAliasSD5)->D5_QUANT,(cAliasSD5)->D5_QTSEGUM,(cAliasSD5)->D5_NUMSEQ})	  	
		
	  	(cAliasSD5)->( dbSkip() )
	Enddo      	
	(cAliasSD5)-> ( dbCloseArea() )

	// Movimento do SDB
	cQuery := " SELECT DB_DATA,DB_TM,DB_DOC,DB_SERIE,DB_CLIFOR,DB_LOJA,DB_LOCALIZ,DB_NUMSERI,DB_LOTECTL,DB_NUMLOTE,DB_QUANT, DB_QTSEGUM, DB_NUMSEQ FROM "+RETSQLNAME("SDB")
	cQuery += " WHERE DB_FILIAL='"+xFilial("SDB")+"' AND DB_LOCAL='"+SB2->B2_LOCAL+"' AND "+RETSQLNAME("SDB")+".D_E_L_E_T_ <> '*' AND DB_PRODUTO = '"+SB2->B2_COD+"'"
	cQuery += " AND DB_ESTORNO = ' ' AND DB_ATUEST <> 'N'"
	cQuery += " AND DB_NUMSEQ = '" + nNUMSEQ + "'" 
	cQuery += " ORDER BY DB_DATA,DB_NUMSEQ"
	cQuery := ChangeQuery(cQuery)
	DBUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasSDB,.F.,.T.)
	TCSETFIELD( cAliasSDB,'DB_DATA','D')

	dbSelectArea(cAliasSDB)
	(cAliasSDB)->( dbGoTop() )
                                                                                                                             
	While !(cAliasSDB)->( Eof() )                                                                                            
		AAdd(aRastrear,{'E',X2NOME(),IIF((cAliasSDB)->DB_TM $ '499/999','TRANSFERENCIA',IIF((cAliasSDB)->DB_TM <= '500','ENTRADA','SAIDA')),(cAliasSDB)->DB_DATA,(cAliasSDB)->DB_DOC,(cAliasSDB)->DB_SERIE,(cAliasSDB)->DB_CLIFOR,(cAliasSDB)->DB_LOJA,(cAliasSDB)->DB_TM,Nil,(cAliasSDB)->DB_LOTECTL,(cAliasSDB)->DB_NUMLOTE,(cAliasSDB)->DB_LOCALIZ,(cAliasSDB)->DB_NUMSERI,(cAliasSDB)->DB_QUANT,(cAliasSDB)->DB_QTSEGUM,(cAliasSDB)->DB_NUMSEQ})
	  	(cAliasSDB)->( dbSkip() )
	Enddo
	(cAliasSDB)->( DBCloseArea() )
    
    // Grava SDA
	DBSelectArea('SDA')
	DBSetOrder(1)                             
	While !SDA->( Eof() )    
		If SDA->DA_SALDO <> 0 
		   	If SDA->DA_NUMSEQ == nNUMSEQ
				AAdd(aRastrear,{'F',X2NOME(),'À ENDEREÇAR',SDA->DA_DATA,SDA->DA_DOC,SDA->DA_SERIE,SDA->DA_CLIFOR,SDA->DA_LOJA,SDA->DA_ORIGEM,Nil,SDA->DA_LOTECTL,SDA->DA_NUMLOTE,Nil,Nil,SDA->DA_SALDO,SDA->DA_QTSEGUM,SDA->DA_NUMSEQ})
			EndIf
		EndIf
	  	SDA->( dbSkip() )
	Enddo	 	
   	MntCargDad('WMSRAS',aRastrear, aFieldRAS)
Return .T.