#INCLUDE "WMSC015A.CH"  
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "DBINFO.CH"
#INCLUDE "TOTVS.CH"   

#DEFINE WMSC015A01 "WMSC015A01"

//-----------------------------------------------------------
/*/{Protheus.doc} WMSC015A
Rastreabilidade
@author  Alexsander Burigo Corrêa
@version P11
@Since	  16/05/12                                               
/*/ 
//----------------------------------------------------------- 
Function WMSC015A(cLocal, cProduto)   
Local aCoors := FWGetDialogSize (oMainWnd )
Local oLayerKard, oLayerKar
Local oPnlKard
Local aColsSX3   := {}
Local cPict  := PesqPict('SB2','B2_QATU')
	
Private aFieldKAD:= {}
Private dUltFech := GetUltFech(cLocal, cProduto)
Private dDataIni := dUltFech + 1
Private dDataFim := dDataBase

Private oBrwKar
Private nSldKar, cProd, cDescProd  
Private oSldKar, oProduto, oDescProd
	// Cria tabela temporária
	CriaTemp()
	// Atualiza dados Kardex
	nSldKar := SetKardex(cLocal, cProduto)		
	// Trata a altura da janela de acordo com a resolução	
	Define MsDialog oDlgPrinc Title STR0001 From aCoors[1], aCoors [2] To aCoors[3], aCoors[4] Pixel // Kardex
	
	// Cria conteiner para os browses

	oLayerKard := FWLayer():New()
	oLayerKard:Init(oDlgPrinc, .F., .T.)
	
	oLayerKard:AddLine( 'SALDOS', 6, .F.)
	oPnlSaldos := oLayerKard:GetLinePanel ('SALDOS')
		
	TSay():New( 5,5,{|| buscarSX3('B1_COD',,aColsSX3)},oPnlSaldos,,,,,,.T.,CLR_BLUE,CLR_WHITE,200,20) // Produto
	oProduto  := TGet():New( 3,30,{|| cProduto}, oPnlSaldos, 50, 9,"@!",,,,,,,.T.,,,{|| .F.},,,,,,,'cProd',,,,.T.)
	
	TSay():New( 5,90,{||buscarSX3('B1_DESC',,aColsSX3)},oPnlSaldos,,,,,,.T.,CLR_BLUE,CLR_WHITE,200,20) // Saldo		
	oDescProd := TGet():New( 3,125,{|| Posicione('SB1',1,xFilial('SB1')+cProduto,'SB1->B1_DESC')}, oPnlSaldos, 200, 9,"@!",,,,,,,.T.,,,{|| .F.},,,,,,,'cDescProd',,,,.T.)

	// Campo Saldo Kardex		
	TSay():New( 5,350,{|| STR0004},oPnlSaldos,,,,,,.T.,CLR_BLUE,CLR_WHITE,200,20) // Saldo
	oSldKar := TGet():New( 3,375,{|| nSldKar}, oPnlSaldos, 90, 9,cPict,,,,,,,.T.,,,{|| .F.},,,,,,,'nSldKar',,,,.T.)
	
	// Define painel Detail
	oLayerKard:AddLine( 'KARD', 94, .F.)
	oPnlKard := oLayerKard:GetLinePanel ('KARD')
	
	// Campos adicionais
	aColsKar:= {;
		{ buscarSX3('D2_EMISSAO',,aColsSX3)     ,{|| ('WMSKAD')->KA_DATA}  ,'D',aColsSX3[2],0,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},;
		{ buscarSX3('D2_TES',,aColsSX3)         ,{|| ('WMSKAD')->KA_TESTM} ,'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},;
		{ buscarSX3('D2_CF',,aColsSX3)          ,{|| ('WMSKAD')->KA_CFO}   ,'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},;
		{ buscarSX3('D2_DOC',,aColsSX3)		     ,{|| ('WMSKAD')->KA_DOCTO} ,'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},;
		{ buscarSX3('D2_QUANT',,aColsSX3)       ,{|| ('WMSKAD')->KA_QTDE}  ,'N',aColsSX3[2],2,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},;
		{ buscarSX3('D2_QUANT',STR0004,aColsSX3),{|| ('WMSKAD')->KA_SALDO} ,'N',aColsSX3[2],2,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},;
		{ buscarSX3('D2_NUMSEQ',,aColsSX3)      ,{|| ('WMSKAD')->KA_NUMSEQ},'C',aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1};
				}
				
	oBrwKar := FWMBrowse():New()	
	oBrwKar:SetAlias('WMSKAD')
	oBrwKar:SetOwner(oPnlKard)
	oBrwKar:SetFields(aColsKar)
	oBrwKar:SetMenuDef('')
	oBrwKar:SetGroup({ || IIf(('WMSKAD')->KA_ORDEM == '0',.T.,.F.)},.F.)
	oBrwKar:AddLegend("AllTrim(('WMSKAD')->KA_ORIGEM) == 'SALDO INICIAL'",'RED'   ,STR0005) // Saldo inicial
	oBrwKar:AddLegend("AllTrim(('WMSKAD')->KA_ORIGEM) == 'NF ENTRADA'"   ,'YELLOW',STR0006) // NF. Entrada
	oBrwKar:AddLegend("AllTrim(('WMSKAD')->KA_ORIGEM) == 'NF SAIDA'"     ,'BLUE'  ,STR0007) // NF. Saída
	oBrwKar:AddLegend("AllTrim(('WMSKAD')->KA_ORIGEM) == 'ENTRADA'"      ,'ORANGE',STR0008) // Entrada
	oBrwKar:AddLegend("AllTrim(('WMSKAD')->KA_ORIGEM) == 'SAIDA'"        ,'BLACK' ,STR0009) // Saída
	oBrwKar:AddLegend("AllTrim(('WMSKAD')->KA_ORIGEM) == 'TRANSFERENCIA'",'BROWN' ,STR0010) // Transferência
	oBrwKar:AddLegend("AllTrim(('WMSKAD')->KA_ORIGEM) == 'SALDO FINAL'"  ,'GREEN' ,STR0011) // Saldo final
	oBrwKar:SetDoubleClick({|| StaticCall(WMSC015A,Rastrear,cLocal, cProduto)})
	oBrwKar:AddButton(STR0012,{|| StaticCall(WMSC015A,Rastrear,cLocal, cProduto)},, 2, 0) // Rastrear	
	oBrwKar:SetAmbiente(.F.)	
	oBrwKar:SetWalkThru(.F.)		
	oBrwKar:DisableDetails()
	oBrwKar:SetFixedBrowse(.T.)		
	oBrwKar:SetDescription(STR0001) // Kardex
	oBrwKar:SetProfileID('1')

	oBrwKar:Activate()
	
	// Ativa a janela e efetua a carga das consultas e criação dos browsers
	Activate MsDialog oDlgPrinc Center		
	
	delTabTmp('WMSKAD')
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
Static Function GetUltFech(cLocal, cProduto)
Local cAliSB9  := GetNextAlias()
Local dUltFech
	cQuery := "SELECT MAX(B9_DATA) AS B9_DATA FROM "+RETSQLNAME('SB9')+" WHERE B9_FILIAL='"+xFilial("SB9")+"' AND B9_LOCAL = '"+ cLocal + "' AND D_E_L_E_T_ <> '*' AND B9_COD = '" + cProduto + "' AND B9_DATA < '"+DTOS(dDatabase)+"'"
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

	//-------------------------------
	// Cria tabela temporária KARDEX
	//-------------------------------
	aFiledKAD := {}
	AAdd(aFieldKAD,{'KA_ORIGEM' ,'C',13,0})

	buscarSX3('D2_EMISSAO',,aColsSX3) 
	AAdd(aFieldKAD,{'KA_DATA'   ,'D',aColsSX3[3],aColsSX3[4]})
	
	buscarSX3('D2_TES',,aColsSX3)
	AAdd(aFieldKAD,{'KA_TESTM'  ,'C',aColsSX3[3],aColsSX3[4]}) 
	
	buscarSX3('D2_CF',,aColsSX3)
	AAdd(aFieldKAD,{'KA_CFO'    ,'C',aColsSX3[3],aColsSX3[4]}) 
	
	buscarSX3('D2_DOC',,aColsSX3)
	AAdd(aFieldKAD,{'KA_DOCTO'  ,'C',aColsSX3[3],aColsSX3[4]})    
	
	buscarSX3('D2_QUANT',,aColsSX3)
	AAdd(aFieldKAD,{'KA_QTDE'   ,'N',aColsSX3[3],aColsSX3[4]}) 
	
	buscarSX3('D2_QUANT',,aColsSX3)
	AAdd(aFieldKAD,{'KA_SALDO'  ,'N',aColsSX3[3],aColsSX3[4]})     
	
	buscarSX3('D2_NUMSEQ',,aColsSX3)
	AAdd(aFieldKAD,{'KA_NUMSEQ' ,'C',aColsSX3[3],aColsSX3[4]})

	AAdd(aFieldKAD,{'KA_ORDEM'  ,'C',1,0})	

   	// Cria tabelas temporárias
	criaTabTmp(aFieldKAD,{'KA_ORDEM+KA_NUMSEQ'},'WMSKAD')	
Return .T.

//-----------------------------------------------------------
/*/{Protheus.doc} Rastrear
Rastreabilidade

@author  Alexsander Burigo Corrêa
@version P11
@Since	  16/05/12
@obs	  Rastreabilidade     
            
/*/ 
//-----------------------------------------------------------
Static Function Rastrear(cLocal, cProduto)
Local aAreaKAD := ('WMSKAD') -> (GetArea())	
	If !Empty(('WMSKAD')->KA_NUMSEQ)
		Processa({|| ProcRegua(0), IncProc(STR0013 + '...'), WMSC015D(('WMSKAD')->KA_NUMSEQ,cLocal,cProduto,cProduto), IncProc(STR0014 + '...') } , STR0015, STR0016 + '...', .F.) // Aguarde , Encerrando, Rastreabilidade, Buscando informações 
	Else
		WMSMessage(STR0017,WMSC015A01,5/*MSG_HELP*/) // Número da sequência inválida!
	EndIf
	RestArea(aAreaKAD)
Return .T.
 
//-----------------------------------------------------------
/*/{Protheus.doc} SetKardex
Montar Array Kardex

@author  Alexsander Burigo Corrêa
@version P11
@Since	  16/05/12
@obs	  Busca Dados para gerar o Kardex do Produto     
            
/*/ 
//-----------------------------------------------------------
Static Function SetKardex(cLocal, cProduto)            
Local cAliasQry  := ""
Local dUltFech   := GetUltFech(cLocal, cProduto)
Local dDataIni   := dUltFech + 1
Local dDataFim   := dDataBase
Local aKarLocal  := {}  
Local nSldKar    := 0
Local nPos       := 0
Local lInicio    := .T.
	
	cQuery := " SELECT '1' AS TIPO,"
	cQuery +=        " ' ' AS OPERACAO,"
	cQuery +=        " '"+Space(tamSx3("D1_DOC")[1])+"' AS DOC,"
	cQuery +=        " '"+Space(tamSx3("D1_SERIE")[1])+"' AS SERIE,"
	cQuery +=        " '"+Space(tamSx3("D1_FORNECE")[1])+"' AS CLIFOR,"
	cQuery +=        " '"+Space(tamSx3("D1_LOJA")[1])+"' AS LOJA,"
	cQuery +=        " '"+Space(tamSx3("D1_TIPO")[1])+"' AS TPDOC,"
	cQuery +=        " '"+Space(tamSx3("D1_ORIGLAN")[1])+"' AS ORIGEM,"
	cQuery +=        " SB9.B9_DATA AS DATA,"
	cQuery +=        " '"+Space(tamSx3("D1_TES")[1])+"' AS TES,"
	cQuery +=        " '"+Space(tamSx3("D1_CF")[1])+"' AS CF,"
	cQuery +=        " SB9.B9_QINI AS QUANT,"
	cQuery +=        " '"+Space(tamSx3("D1_NUMSEQ")[1])+"' AS NUMSEQ"
	cQuery +=   " FROM "+RetSqlName('SB9')+" SB9"
	cQuery +=  " WHERE SB9.B9_FILIAL  = '"+xFilial('SB9')+"'"
	cQuery +=    " AND SB9.B9_COD     = '"+cProduto+"'"
	cQuery +=    " AND SB9.B9_LOCAL   = '"+cLocal+"'"
	cQuery +=    " AND SB9.B9_DATA    = '"+DTOS(dUltFech)+"'"
	cQuery +=    " AND SB9.D_E_L_E_T_ = ' '"
	cQuery +=  " UNION ALL"
	cQuery += " SELECT '2' AS TIPO,"
	cQuery +=        "'NF ENTRADA' AS OPERACAO,"
	cQuery +=        " SD1.D1_DOC AS DOC,"
	cQuery +=        " SD1.D1_SERIE AS SERIE,"
	cQuery +=        " SD1.D1_FORNECE AS CLIFOR,"
	cQuery +=        " SD1.D1_LOJA AS LOJA,"
	cQuery +=        " SD1.D1_TIPO AS TPDOC,"
	cQuery +=        " SD1.D1_ORIGLAN AS ORIGEM,"
	cQuery +=        " SD1.D1_DTDIGIT AS DATA,"
	cQuery +=        " SD1.D1_TES AS TES,"
	cQuery +=        " SD1.D1_CF AS CF,"
	cQuery +=        " SD1.D1_QUANT AS QUANT,"
	cQuery +=        " SD1.D1_NUMSEQ AS NUMSEQ" 
	cQuery +=   " FROM "+RetSqlName("SD1")+" SD1, "+RetSqlName("SF4")+" SF4" 
	cQuery +=  " WHERE SD1.D1_FILIAL  = '"+xFilial("SD1")+"'"
	cQuery +=    " AND SD1.D1_LOCAL   = '"+cLocal+"'"
	cQuery +=    " AND SD1.D1_COD     = '"+cProduto+"'"
	cQuery +=    " AND SD1.D1_ORIGLAN <> 'LF'"
	cQuery +=    " AND SD1.D1_DTDIGIT >= '"+DTOS(dDataIni)+"'"
	cQuery +=    " AND SD1.D1_DTDIGIT <= '"+DTOS(dDataFim)+"'"
	cQuery +=    " AND SF4.F4_FILIAL  = '"+xFilial('SF4')+"'"
	cQuery +=    " AND SF4.F4_CODIGO  = SD1.D1_TES"
	cQuery +=    " AND SF4.F4_ESTOQUE = 'S'" 
	cQuery +=    " AND SF4.D_E_L_E_T_ = ' '"
	cQuery +=    " AND SD1.D_E_L_E_T_ = ' '" 
	cQuery +=  " UNION ALL"
	cQuery += " SELECT '2' AS TIPO,"
	cQuery +=        "'NF SAIDA' AS OPERACAO,"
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
	cQuery +=        " SD2.D2_NUMSEQ AS NUMSEQ"
	cQuery +=   " FROM "+RetSqlName("SD2")+" SD2, "+RetSqlName("SF4")+" SF4"
	cQuery +=  " WHERE SD2.D2_FILIAL  = '"+xFilial("SD2")+"' 
	cQuery +=    " AND SD2.D2_LOCAL   = '"+cLocal+"'  
	cQuery +=    " AND SD2.D2_COD     = '"+cProduto+"'"
	cQuery +=    " AND SD2.D2_ORIGLAN <> 'LF'"
	cQuery +=    " AND SD2.D2_EMISSAO >= '"+DTOS(dDataIni)+"'" 
	cQuery +=    " AND SD2.D2_EMISSAO <= '"+DTOS(dDataFim)+"'" 
	cQuery +=    " AND SF4.F4_FILIAL  = '"+xFilial('SF4')+"'"
	cQuery +=    " AND SF4.F4_CODIGO  = SD2.D2_TES" 
	cQuery +=    " AND SF4.F4_ESTOQUE = 'S' 
	cQuery +=    " AND SF4.D_E_L_E_T_ = ' '"
	cQuery +=    " AND SD2.D_E_L_E_T_ = ' '"
	cQuery +=  " UNION ALL" 
	cQuery += " SELECT '2' AS TIPO,"
	cQuery +=        " CASE WHEN SD3.D3_TM IN ('499','999') THEN 'TRANSFERENCIA'"
	cQuery +=             " WHEN SD3.D3_TM NOT IN ('499','999') AND SD3.D3_TM <= '500' THEN 'ENTRADA'"
	cQuery +=             " WHEN SD3.D3_TM NOT IN ('499','999') AND SD3.D3_TM > '500' THEN 'SAIDA'"
	cQuery +=        " END OPERACAO,"
	cQuery +=        " SD3.D3_DOC,"
	cQuery +=        " '"+Space(tamSx3("D2_SERIE")[1])+"' AS SERIE,"
	cQuery +=        " '"+Space(tamSx3("D2_CLIENTE")[1])+"' AS CLIFOR,"
	cQuery +=        " '"+Space(tamSx3("D2_LOJA")[1])+"' AS LOJA,"
	cQuery +=        " '"+Space(tamSx3("D1_TIPO")[1])+"' AS TPDOC,"
	cQuery +=        " '"+Space(tamSx3("D2_ORIGLAN")[1])+"' AS ORIGEM,"
	cQuery +=        " SD3.D3_EMISSAO AS DATA," 
	cQuery +=        " SD3.D3_TM AS TES," 
	cQuery +=        " SD3.D3_CF AS CF,"  
	cQuery +=        " SD3.D3_QUANT AS QUANT, "
	cQuery +=        " SD3.D3_NUMSEQ AS NUMSEQ" 
	cQuery +=   " FROM "+RetSqlName("SD3")+" SD3"
	cQuery +=  " WHERE SD3.D3_FILIAL   = '"+xFilial("SD3")+"'"
	cQuery +=    " AND SD3.D3_LOCAL    = '"+cLocal+"'"  
	cQuery +=    " AND SD3.D3_COD      = '"+cProduto+"'"
	cQuery +=    " AND SD3.D3_ESTORNO  = ' '" 
	cQuery +=    " AND SD3.D3_EMISSAO >= '"+DTOS(dDataIni)+"'" 
	cQuery +=    " AND SD3.D3_EMISSAO <= '"+DTOS(dDataFim)+"'"
	cQuery +=    " AND SD3.D_E_L_E_T_  = ' '"
	cQuery +=  " ORDER BY TIPO," 
	cQuery +=           " DATA,"
	cQuery +=           " NUMSEQ ASC"	
	cQuery := ChangeQuery(cQuery)
	cAliasQry := GetNextAlias()
	DBUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
	TCSETFIELD( cAliasQry,'DATA','D')
	
	While (cAliasQry)->(!EoF())
		// Saldo Inicial
		If lInicio 
			lInicio := .F.
			nSldKar := IIf((cAliasQry)->TIPO == '1',(cAliasQry)->QUANT,0)
			AAdd(aKarLocal,{'SALDO FINAL',dDataFim,Nil,Nil,Nil,0,0,Space(6),'0'})
			AAdd(aKarLocal,{'SALDO INICIAL',(cAliasQry)->DATA,Nil,Nil,Nil,0,nSldKar,Nil,'1'})
		EndIf
		nSldKar += If((cAliasQry)->TES <= "500",(cAliasQry)->QUANT,(cAliasQry)->QUANT*-1)
		// Movimento do SD1
		If (cAliasQry)->TIPO == '2'
			AAdd(aKarLocal,{(cAliasQry)->OPERACAO,(cAliasQry)->DATA,(cAliasQry)->TES,(cAliasQry)->CF,(cAliasQry)->DOC,(cAliasQry)->QUANT,nSldKar,(cAliasQry)->NUMSEQ,'2'})
		EndIf
	    (cAliasQry)->(dbSkip())
	EndDo	
	(cAliasQry)->(dbCloseArea())
	
	//Grava saldo Final
	If Len(aKarLocal) > 0
		nPos := aScan( aKarLocal, { |x| x[1] == 'SALDO FINAL'} )
		If nPos > 0
			aKarLocal[nPos][6] := nSldKar
		EndIf
	EndIf  		  
	
	// Atualiza Dados da Tabela Temporária
	MntCargDad('WMSKAD',aKarLocal, aFieldKAD)	 
Return nSldKar