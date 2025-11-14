
// Esta rotina foi criada junto com o chamado TUDBDE
//  Devido a formula de calculo nos vinculos das fixações/complementos
// se fez necessario essa rotina para garantir que o legado tambem
// possua os calculos corretos;


#include 'protheus.ch'
#include 'parmtype.ch'

Function fOG_AJUFIX()

//Tem q ser nessa Ordem NN8/NKC/NNC

Processa({||fAju_NN8()}, 'Aguarde Ajustando Tab. de Fixações NN8') //Liquidando titulos...
Processa({||fAju_NKC()}, 'Aguarde Ajustando Tab. de Doc. Complemento Fixacao NKC') //Liquidando titulos...
Processa({||fAju_NNC()}, 'Aguarde Ajustando Tab. de Entregas da Fixacao NNC') //Liquidando titulos...

   //fAjuNN5()	 Não tem nada há Ajustar so a rotina foi ajustada( OGA360 ) 
   //fAjuNN6() 	 Nao tem nada há Ajustar so a rotina foi ajustada( OGA360 )
return



Static Function fAju_NN8()

DbselectArea('NN8')
NN8->(DbSetOrder(1))
NN8->( DbGotop() )

procregua(0)   //Tratanto Requa de processamento
	
While  NN8->( !eof() )

  IF NN8_TIPOFX == '0'
  		NN8->( DbSkip()   )
  		Loop
  EndIF
  
   IncProc()
   
	NJR->( dbSetOrder( 1 ) )
	NJR->( dbSeek( xFilial( "NJR" ) + NN8->NN8_CODCTR ) )
	
    aVrSemImps 	:= {}  		// Conterá Campo e seu respectivo Vr. Campo  aVrSemImps{{'NN8_VALUNI', nValor}}
    nPosCpo		:= 0
    
  
	aVrSemImps := 	OG430VrSFx(;
	/*Codigo da entidade */	NJR->NJR_CODENT,;
	/*Loja   da entidade */	NJR->NJR_LOJENT,;
	/*Codigo do produto  */	NJR->NJR_CODPRO,;
	/*Un.Medida Produto  */	NJR->NJR_UM1PRO,;
	/*Un.Medida Preço  	 */	NJR->NJR_UMPRC,;			
	/*TES				 */ NJR->NJR_TESEST,;
	/*Qtd a Fiscar		 */	NN8->NN8_QTDFIX,;
	/*Valor un. na Um Prç*/ NN8->NN8_VLRUNI,;
	/*Moeda				 */ NJR->NJR_MOEDA,;
	/*Tp Ctrato (2 venda)*/ NJR->NJR_TIPO,;
	/*Dt.ConvMoeda		 */ NN8->NN8_DATFIN)
	
	
	/***  Encontrando Vr. e qtd. que está em OP/OR */
	nQTEMOPOR 	:= 0
	nVREMOPOR	:= 0

	cQuery := ''
	cQuery += " SELECT CASE WHEN SUM( NN5_QTDFIN ) IS NULL THEN 0 ELSE SUM( NN5_QTDFIN ) END  AS QT_OPOR, "
	cQuery += " CASE WHEN SUM(NN5_VLRTOT) IS NULL THEN 0 ELSE SUM(NN5_VLRTOT) END AS VR_OPOR FROM " + RETSQLNAME('NN5') + ' NN5 '
	cQuery += " WHERE NN5.NN5_FILIAL = '" + fWxfilial('NN5') + "'"
	cQuery += "   AND NN5.NN5_CODCTR = '" + NN8->NN8_CODCTR  + "'"
	cQuery += "   AND NN5.NN5_CODFIX = '" + NN8->NN8_ITEMFX  + "'"
	cQuery += "   AND NN5.D_E_L_E_T_ != '*'"

	cAliasNN5 	:= GetNextAlias()
	cQuery 		:= ChangeQuery(cQuery)

	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasNN5,.F.,.T.)

	nQTEMOPOR 	:= (cAliasNN5)->QT_OPOR
	nVREMOPOR 	:= (cAliasNN5)->VR_OPOR

	(cAliasNN5)->( DbClosearea() )
	
	/* Fim encontrando Vr. que esta em OP/OR */
	
	
	RecLock('NN8', .F. )
	
	nPosCpo 			:=	ASCAN(aVrSemImps,{|x| x[1] == 'NN8_VALUNI' })
	NN8->NN8_VALUNI 	:= aVrSemImps[ nPosCpo,2 ] 	
			
	nPosCpo 			:=	ASCAN(aVrSemImps,{|x| x[1] == 'NN8_VALTOT' })
	NN8->NN8_VALTOT 	:=  aVrSemImps[ nPosCpo,2 ]
	
	nPosCpo 			:=	ASCAN(aVrSemImps,{|x| x[1] == 'NN8_VALLQT' })
	NN8->NN8_VALLQT		:= aVrSemImps[ nPosCpo,2 ]	 				

	nPosCpo 			:=	ASCAN(aVrSemImps,{|x| x[1] == 'NN8_VALLIQ' })
	NN8->NN8_VALLIQ		:=  aVrSemImps[ nPosCpo,2 ] 
						
	nPosCpo 			:=	ASCAN(aVrSemImps,{|x| x[1] == 'NN8_VLRTOT' })
	NN8->NN8_VLRTOT 	:=  aVrSemImps[ nPosCpo,2 ]
	
	nPosCpo 			:=	ASCAN(aVrSemImps,{|x| x[1] == 'NN8_VLRLQT' })
	NN8->NN8_VLRLQT 	:=  aVrSemImps[ nPosCpo,2 ]
	
	nPosCpo 			:=	ASCAN(aVrSemImps,{|x| x[1] == 'NN8_VLRLIQ' })
	NN8->NN8_VLRLIQ 	:=  aVrSemImps[ nPosCpo,2 ]
	
	NN8->NN8_QTDFIN 	:= nQTEMOPOR
	NN8->NN8_VLRFIN		:= nVREMOPOR
	
	NN8->( MSUNLOCK() )
	
	NN8->( DbSkip()   )
 EndDO	

	 
Return (.T.)


// Função que irá abastecer os novos Cpos
// NKC_VRIMP / NKC_VRFIN da tabela de Complementos, etc.
Static function fAju_NKC()

Local lCtrVnd		:= .F.   
Local cClifor		:= ''
Local cLOja			:= ''
Local nVrImposto	:= 0
 
 
 procregua(0)   //Tratanto Requa de processamento
 	
 DbSelectArea('NKC')
 NKC->(DbsetOrder(1))
 NKC->(DbGotop())
 
 While  NKC->( !eof() )
  IncProc()
 
 	lCtrVnd	:= IIF( Posicione( "NJR", 1, xFilial( "NJR" ) + NKC->NKC_CODCTR, "NJR_TIPO" ) == '2', .t., .f. ) //1 Cpra , 2 Venda
 
 	IF .NOT. lCtrVnd   //Ctrato de Compra
 	 	cClifor			:= Posicione("NJ0",1,FwxFilial("NJ0")+NJR->NJR_CODENT+NJR->NJR_LOJENT,"NJ0->NJ0_CODFOR")	// Cod Forn. Origem
 	 	cLOja			:= Posicione("NJ0",1,FwxFilial("NJ0")+NJR->NJR_CODENT+NJR->NJR_LOJENT,"NJ0->NJ0_LOJFOR")	// Loja Forn. O
	    cDoc			:= PadR( Alltrim( NKC->NKC_DOCTO ), TamSX3( "D1_DOC" 	)[1] ) 
	    cSerie			:= PadR( Alltrim( NKC->NKC_SERIE ), TamSX3( "D1_SERIE" 	)[1] )
	    nVrImposto		:= 0
		DbSelectArea('SD1')
		SD1->(DbSetOrder(1)) //D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
		SD1->(dBSeek(fWxFilial('SD1')+cDoc+cSerie+cCliFor+cLoja))
		While SD1->(! Eof() )  .and. SD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA) == fWxFilial('SD1')+cDoc+cSerie+cCliFor+cLoja
			nVrImposto += SD1->(D1_VLSENAR + D1_VALFET + D1_VALFAC + D1_VALFUN + D1_VALFDS)

			SD1->( DbSkip() )
		EndDo
	Else
		cClifor		:= Posicione("NJ0",1,FwxFilial("NJ0")+NJR->NJR_CODENT+NJR->NJR_LOJENT,"NJ0->NJ0_CODCLI")	// Cod Forn. Origem
	 	cLOja		:= Posicione("NJ0",1,FwxFilial("NJ0")+NJR->NJR_CODENT+NJR->NJR_LOJENT,"NJ0->NJ0_LOJCLI")	// Loja Forn. Orige
	    cDoc		:= PadR( Alltrim( NKC->NKC_DOCTO ), TamSX3( "D2_DOC" 	)[1] ) 
	    cSerie		:= PadR( Alltrim( NKC->NKC_SERIE ), TamSX3( "D2_SERIE" 	)[1] )
	    nVrImposto	:= 0
	    	    
	    DbSelectArea('SD2')
		SD2->(DbSetOrder(3)) //D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
		SD2->(dBSeek(fWxFilial('SD1')+cDoc+cSerie+cCliFor+cLoja))
		While SD2->(! Eof() )  .and. SD2->(D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA) == fWxFilial('SD2')+cDoc+cSerie+cCliFor+cLoja
			nVrImposto += SD2->(D2_VLSENAR + D2_VALFET + D2_VALFAC + D2_VALFUN + D2_VALFDS)

			SD2->( DbSkip() )
		EndDo
	EndIF
	
	RecLock('NKC', .F.)
	NKC->NKC_VRIMP	:= nVrImposto
	//NKC->NKC_VRFIN			// n. Tenho como descubrir este vr. para o Legado...
	
	NKC->( MsUnlock() )
	
	NKC->( dbSkip() )
	
 EndDO
 
Return(.t.)

//Função responsavel por guardar Abastecer os novos Cpos da NNC:
//Esta Tabela Sofreu Bastante Alterações
/*
	NNC->NNC_VLENT   	// Vr. da Entrega Vr. Gerado no romaneio (isso se n. tiver devolução)
	NNC->NNC_VRENPF		// Vr.EntregaParcial ( Vr. ref. a qtd. que Foi vinculada a fixação)
	NNC->NNC_VLIMPE		// Vr. do Imposto ref. a Entrega
	NNC->NNC_VLIMPF		// Vr.Imposto Parcial( vr. ref. a qtd. que foi vinculada a Fixação)
	NNC->NNC_VLFIXB		// Vr. Fixação Bruto (contem os impostos) Para essa Entrega q foi vinculada
*/

Static function fAju_NNC()

Local lCtrVnd		:= .F.   
Local cClifor		:= ''
Local cLOja			:= ''
Local nVrImposto	:= 0

procregua(0)   //Tratanto Requa de processamento
	
 
 DbSelectArea('NNC')
 NNC->(DbsetOrder(1))
 NNC->(DbGotop())
 
 While  NNC->( !eof() )
 
  IncProc()
 
 	NJR->( dbSetOrder( 1 ) )
	NJR->( dbSeek( xFilial( "NJR" ) + NNC->NNC_CODCTR ) )
	
	NN8->( dbSetOrder( 1 ) )
	NN8->( dbSeek( xFilial( "NN8" ) + NNC->( NNC_CODCTR + NNC_ITEMFX ) ) )
 
 nVrImposto		:= 0
 nQtdFiscal		:= 0
 nVlrEnt		:= 0
 lCtrVnd		:= IIF( Posicione( "NJR", 1, xFilial( "NJR" ) + NNC->NNC_CODCTR, "NJR_TIPO" ) == '2', .t., .f. ) //1 Cpra , 2 Venda
 cProduto		:= ''
 cProduto		:= Posicione( "NJM", 1, xFilial( "NJM" ) + NNC->(NNC_CODROM + NNC_ITEROM ), "NJM_CODPRO")
 cDoc		:= PadR( Alltrim( NNC->NNC_NUMDOC ), TamSX3( "D1_DOC" 	)[1] ) 
 cSerie		:= PadR( Alltrim( NNC->NNC_SERDOC ), TamSX3( "D1_SERIE" 	)[1] )
 
 	IF .NOT. lCtrVnd   //Ctrato de Compra
 	 	cClifor			:= Posicione("NJ0",1,FwxFilial("NJ0")+NJR->NJR_CODENT+NJR->NJR_LOJENT,"NJ0->NJ0_CODFOR")	// Cod Forn. Origem
 	 	cLOja			:= Posicione("NJ0",1,FwxFilial("NJ0")+NJR->NJR_CODENT+NJR->NJR_LOJENT,"NJ0->NJ0_LOJFOR")	// Loja Forn. O
 	 	
		DbSelectArea('SD1')
		SD1->(DbSetOrder(1)) //D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
		SD1->(dBSeek(fWxFilial('SD1')+cDoc+cSerie+cCliFor+cLoja+cProduto))
		While SD1->(! Eof() )  .and. SD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD) == fWxFilial('SD1')+cDoc+cSerie+cCliFor+cLoja+cProduto
			nVrImposto	+= SD1->(D1_VLSENAR + D1_VALFET + D1_VALFAC + D1_VALFUN + D1_VALFDS)
			nQtdFiscal 	+= SD1->( D1_QUANT - D1_QTDEDEV )
			nVlrEnt		+= A410Arred( ( SD1->D1_TOTAL * nQtdFiscal / SD1->D1_QUANT ),		'D1_TOTAL')
			SD1->( DbSkip() )
		EndDo
	Else
		cClifor		:= Posicione("NJ0",1,FwxFilial("NJ0")+NJR->NJR_CODENT+NJR->NJR_LOJENT,"NJ0->NJ0_CODCLI")	// Cod Forn. Origem
	 	cLOja		:= Posicione("NJ0",1,FwxFilial("NJ0")+NJR->NJR_CODENT+NJR->NJR_LOJENT,"NJ0->NJ0_LOJCLI")	// Loja Forn. Orige
	    
	    DbSelectArea('SD2')
		SD2->(DbSetOrder(3)) //D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
		SD2->(dBSeek(fWxFilial('SD2')+cDoc+cSerie+cCliFor+cLoja+cProduto))
		While SD2->(! Eof() )  .and. SD2->(D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD) == fWxFilial('SD2')+cDoc+cSerie+cCliFor+cLoja+cProduto
			nVrImposto 	+= SD2->(D2_VLSENAR + D2_VALFET + D2_VALFAC + D2_VALFUN + D2_VALFDS)
			nQtdFiscal 	+= SD2->( D2_QUANT - D2_QTDEDEV )
			nVlrEnt		+= A410Arred( ( SD2->D2_TOTAL * nQtdFiscal / SD2->D2_QUANT ),		'D2_TOTAL')
			SD2->( DbSkip() )
		EndDo
	EndIF
	
//vERIFICANDO VR. DE fRETE, SEGURO, E OUTRAS DESPESAS
    caliasQry := Getnextalias()
    
    nFreteNF	:= 0  
	nSeguroNF	:= 0
	nDespesaNF	:= 0
	nQtNF		:= 0
	nQtdEnt		:= 0
    
    
    IF .NOT. lCtrVnd   //Ctrato de Compra
    
	BeginSql Alias cAliasQry
		Select SD1.D1_VALFRE,  SD1.D1_SEGURO,  SD1.D1_DESPESA,  SD1.D1_QUANT,  SD1.D1_QTDEDEV
		FROM  %Table:SD1C% SD1
		LEFT JOIN %Table:NJ0% NJ0 	ON 	NJ0.NJ0_CODFOR = SD1.D1_FORNECE
		AND	NJ0_LOJFOR = SD1.D1_LOJA
		AND NJ0.NJ0_FILIAL = %xFilial:NJ0%
		AND NJ0.%NotDel%
		LEFT JOIN %Table:NJM% NJM	ON 	NJM.NJM_DOCSER		= SD1.D1_SERIE
		AND	NJM.NJM_DOCNUM 	= SD1.D1_DOC
		AND NJM.NJM_CODENT 	= NJ0_CODENT
		AND  NJM.NJM_LOJENT 	=  NJ0.NJ0_LOJENT
		AND NJM.NJM_FILIAL 	= %xFilial:NJM%
		AND	NJM.%NotDel%
		WHERE	SD1.D1_FILIAL 	= %xFilial:NNC%
		AND	SD1.D1_CTROG 		=  %exp:NNC->NNC_CODCTR%
		AND	SD1.D1_TES   		= NJM.NJM_TES		// -- Garanto q o D1_tes Seja Igual a Tes do Romaneio, Para evitar retorno no d1 de nfs. de transito --//
		AND	((SD1.D1_QUANT - SD1.D1_QTDEDEV > 0) OR SD1.D1_QUANT = 0)
		AND	SD1.%NotDel%
		AND	SD1.D1_TIPO 		= 'N'
		AND SD1.D1_CODROM =  %exp:NNC->NNC_CODROM% 
		AND SD1.D1_ITEROM =  %exp:NNC->NNC_ITEROM% 
		ORDER BY NJM.NJM_CODROM
		EndSql
		
		
		( cAliasQry)->( DBGOTOP() )
			nFreteNF	:= ( cAliasQry)->D1_VALFRE  
			nSeguroNF	:= ( cAliasQry)->D1_SEGURO
			nDespesaNF	:= ( cAliasQry)->D1_DESPESA
			nQtNF		:= ( cAliasQry)->D1_QUANT
			
			nQtdEnt		:=  ( cAliasQry )->( D1_QUANT - D1_QTDEDEV )
			
		( cAliasQry)->(dBCLOSEAREA())
 Else
 	BeginSql Alias cAliasQry	
 		Select SD2.D2_VALFRE,  SD2.D2_SEGURO,  SD2.D2_DESPESA,  SD2.D2_QUANT,  SD2.D2_QTDEDEV
		FROM  %Table:SD2C% SD2
		LEFT JOIN %Table:NJ0% NJ0 	
		ON 	NJ0.NJ0_CODCLI 		= SD2.D2_CLIENTE
		AND	NJ0_LOJCLI 		= SD2.D2_LOJA
		AND NJ0.NJ0_FILIAL = %xFilial:NJ0%
		AND NJ0.%NotDel%
		LEFT JOIN %Table:NJM% NJM	
		ON 	NJM.NJM_DOCSER		= SD2.D2_SERIE
		AND	NJM.NJM_DOCNUM 	= SD2.D2_DOC
		AND NJM.NJM_CODENT 	= NJ0_CODENT
		AND  NJM.NJM_LOJENT 	=  NJ0.NJ0_LOJENT
		AND NJM.NJM_FILIAL 	= %xFilial:NJM%
		AND	NJM.%NotDel%
		WHERE	SD2.D2_FILIAL 	= %xFilial:NNC%
		AND	SD2.D2_CTROG 		=  %exp:NNC->NNC_CODCTR%
		AND	SD2.D2_TES   		= NJM.NJM_TES		// -- Garanto q o D2_tes Seja Igual a Tes do Romaneio, Para evitar retorno no D2 de nfs. de transito --//
		AND	((SD2.D2_QUANT - SD2.D2_QTDEDEV > 0) OR SD2.D2_QUANT = 0)
		AND	SD2.%NotDel%
		AND	SD2.D2_TIPO 		= 'N'
		AND SD2.D2_CODROM =  %exp:NNC->NNC_CODROM% 
		AND SD2.D2_ITEROM =  %exp:NNC->NNC_ITEROM% 
		ORDER BY NJM.NJM_CODROM
		EndSql
 
 		( cAliasQry)->( DBGOTOP() )
 		
 			nFreteNF	:= ( cAliasQry)->D2_VALFRE  
 			nSeguroNF	:= ( cAliasQry)->D2_SEGURO
 			nDespesaNF	:= ( cAliasQry)->D2_DESPESA
 			nQtNF		:= ( cAliasQry)->D2_QUANT
 			nQtdEnt		:=  ( cAliasQry )->( D2_QUANT - D2_QTDEDEV )
 
		( cAliasQry)->(dBCLOSEAREA())
		
EndIF		

	 // Fim Getting Status
	 // Ratiando Despesas
	 
	nVrFretFix	:= 0
	nVrSegufix	:= 0
	nVrDespFix	:= 0
	fRateiaDsp(NNC->NNC_CODCTR,NNC->NNC_CODROM,NNC->NNC_ITEROM ,nQtNF,nQtdEnt,NNC->NNC_QTDFIX,nFreteNF,nSeguroNF,nDespesaNF,@nVrFretFix,@nVrSegufix,@nVrDespFix)
	
// Fim Encontra despesas ddo romaneio	

	
	// Encontra Vr. da nf de complemento e vr do imposto
	N_VLCMPL 	:= 0
	N_VLIMPC	:= 0

	cQuery := ''
	cQuery += " SELECT CASE WHEN SUM( NKC_VRTOT ) IS NULL THEN 0 ELSE SUM( NKC_VRTOT ) END  AS VLCMPL, "
	cQuery += " CASE WHEN SUM(NKC_VRIMP) IS NULL THEN 0 ELSE SUM(NKC_VRIMP) END AS VLIMPC FROM " + RETSQLNAME('NKC') + ' NKC '
	cQuery += " WHERE NKC.NKC_FILIAL = '" + fWxfilial('NKC') + "'"
	cQuery += "   AND NKC.NKC_CODCTR = '" + NNC->NNC_CODCTR   + "'"
	cQuery += "   AND NKC.NKC_ITEMFX = '" + NNC->NNC_ITEMFX   + "'"
	cQuery += "   AND NKC.NKC_CODROM = '" + NNC->NNC_CODROM   + "'"
	cQuery += "   AND NKC.NKC_ITEROM = '" + NNC->NNC_ITEROM  + "'"
	cQuery += "   AND NKC.D_E_L_E_T_ != '*'"

	cAliasNKC 	:= GetNextAlias()
	cQuery 		:= ChangeQuery(cQuery)

	DbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasNKC,.F.,.T.)

	N_VLCMPL 	:= (cAliasNKC)->VLCMPL
	N_VLIMPC 	:= (cAliasNKC)->VLIMPC

	(cAliasNKC)->( DbClosearea() )
	
		// Ajustando o Status  rETIRADO DO antigo oga430
   		// -- Encontrado se há Algum Vr. ja Complementado Para Este Item --//
		DbSelectArea('NKC')
		NKC->( DbSetOrder( 1 ) ) 	 //-- NKC_FILIAL + NKC_CODCTR + NKC_ITEMFX + NKC_CODROM + NKC_ITEROM  --//

		cChvBusca := FWxFilial( "NKC" ) + NNC->( NNC_CODCTR + NNC_ITEMFX + NNC_CODROM + NNC_ITEROM )
		nVRUNCP	:=0
		nVRTCPL	:=0

		NKC->( DbSeek( cChvBusca ) )
		While ! NKC->( Eof() ) .and. FWxFilial( "NKC" ) + NKC->( NKC_CODCTR + NKC_ITEMFX + NKC_CODROM + NKC_ITEROM ) == cChvBusca
			IF NKC->NKC_TPDOC $ "1|2"			// NF. de Entrada / Saida
				nVRUNCP	+=	NKC->NKC_VRUN
				nVRTCPL	+=	NKC->NKC_VRTOT
			EndIF
			NKC->( DbSkip() )
		EndDO
						//-- Equiparando o Vr. na Un. medida de Qtidade --//
		nFixVlrUni := Round(  NN8->NN8_VLRUNI  / AGRX001( NJR->NJR_UMPRC , NJR->NJR_UM1PRO, 1 ) , TamSX3("NKC_VRUN")[2] )
		cSTatusNfc := ''
		Do Case
					Case ( NNC->NNC_DOCVUN + nVRUNCP ) < nFixVlrUni .and. ! NNC->NNC_FORMUL='N' 
					cSTatusNfc := '1'
					Case( NNC->NNC_DOCVUN + nVRUNCP ) <  nFixVlrUni .and. !NNC->NNC_FORMUL='S'
					cSTatusNfc := '2'
					Case NNC->NNC_DOCVUN ==  nFixVlrUni
					cSTatusNfc := '3'
					Case NNC->NNC_DOCVUN < nFixVlrUni .and. ( NNC->NNC_DOCVUN + nVRUNCP )== nFixVlrUni
					cSTatusNfc := '4'
					Case NNC->NNC_DOCVUN > nFixVlrUni
					cSTatusNfc := '5'
					Otherwise
					 cStatusNFC := ''
				EndCase
				 
	RecLock('NNC', .F.)
	NNC->NNC_VLENT  	:= nVlrEnt 		// Vr. da Entrega
	NNC->NNC_VRENPF		:= a410Arred(nVlrEnt * (NNC->NNC_QTDFIX / NNC->NNC_QTDENT),'D1_TOTAL') // Vr.EntregaParcial ( Vr. ref. a qtd. que Foi vinculada a fixação)
	NNC->NNC_VLIMPE		:= nVrImposto	//Vr. do Imposto ref. a Entrega
	NNC->NNC_VLIMPF		:= a410Arred( nVrImposto * (NNC->NNC_VRENPF / NNC->NNC_VLENT), 'D1_TOTAL' ) //Vr.Imposto Parcial( vr. ref. a qtd. que foi vinculada a Fixação)
	
	NNC->NNC_VLFIXB		:= a410Arred( NN8->NN8_VLRTOT  * ( NNC->NNC_QTDFIX  / NN8-> NN8_QTDFIX ), 'D1_TOTAL' ) //Vr.Bruto Calc. Pela Fixação
						
	NNC->NNC_VLCMPL := N_VLCMPL
	NNC->NNC_VLIMPC	:= N_VLIMPC
	NNC->NNC_STATUS := cSTatusNfc
	
	// -  Frete/Seguro/Despesas acessorias do Docto- //
	NNC->NNC_VLNFFR  	:= nFreteNF
	NNC->NNC_VLNFSE  	:= nSeguroNF 
	NNC->NNC_VLNFDA  	:= nDespesaNF
	
	// -  Frete/Seguro/Despesas acessorias ref a qtd fixada //
	
	NNC->NNC_VLFRET  	:= nVrFretFix
	NNC->NNC_VLSEGU  	:= nVrSegufix 
	NNC->NNC_VLDESP  	:= nVrDespFix	
	
	    
	
	/* Fim encontrando Vr. que esta em OP/OR */
	
	
   //Já eram Abastecidos 	NNC->NNC_QTDENT / NNC->NNC_QTDFIX  / NNC->NNC_SERDOC / NNC->NNC_NUMDOC / NNC->NNC_FORMUL / NNC->NNC_DOCVUN
   //NNC->NNC_VRFIN			// n. Tenho como descubrir este vr. para o Legado...
   
   
   	

	
	
	NNC->( MsUnlock() )
	NNC->( dbSkip() )
	
 EndDO 

Return( .t. )



/** {Protheus.doc} fRateiaDsp()
 Copiada da OGA430F
*/

Static Function fRateiaDsp(cCodCtr,cCodRom,cIteRom ,nQtdNF,nQtdFis,nQtdFix,nFreteNF,nSeguroNF,nDespesaNF,nVrFretFix,nVrSegufix,nVrDespFix)
	Local aAreaAtu		:= GetArea()
	Local aAreaNNC		:= NNC->( GetArea() )
	Local nAuxFrete 	:= A410Arred( nFreteNF   * (  nQtdFix / nQtdNF),'D1_TOTAL' )
	Local nAuxSeguro	:= A410Arred( nSeguroNF  * (  nQtdFix / nQtdNF),'D1_TOTAL' )
	Local nAuxDespes	:= A410Arred( nDespesaNF * (  nQtdFix / nQtdNF),'D1_TOTAL' )
	Local lMultFixs		:= .f.
	Local cNNCIdx2		:= ''

	// -- Vars. Auxilo para Encontrar Qtds/Vrs.Despesas do Romaneio em outras Fixações 	--//
	Local nQtdFixRom	:= 0	
	Local nFreFixRom	:= 0
	Local nSegFixRom	:= 0
	Local nDspFixRom	:= 0 
	//-- 																				--//														

	IF ! nQtdfix = nQtdFis   // Qtidade fixada Diferente da Quantidade a Considerar do Docto, Indica que o Romaneio Participa de Multiplas Fixações)
		lMultFixs := .t.
	EndIF 

	IF lMultfixs    // Verifico se Este vinculo É Totaliza o Qtd. Fiscal toda ou Somente um pedaço
		dbSelectArea( "NNC" )
		NNC->(dbSetOrder( 2 ))	//NNC_FILIAL+NNC_CODCTR+NNC_CODROM+NNC_ITEROM
		cNNCIdx2 :=  fWXFilial("NNC") + cCodCtr + cCodRom + cIteRom

		nQtdFixRom	:= 0	
		nFreFixRom	:= 0
		nSegFixRom	:= 0
		nDspFixRom	:= 0

		If NNC->(dbSeek( cNNCIdx2 ))
			While NNC->( !eof() ) .and. NNC->(NNC_FILIAL+NNC_CODCTR+NNC_CODROM+NNC_ITEROM) == cNNCIdx2
				nQtdFixRom	+= NNC->NNC_QTDFIX	
				nFreFixRom	+= NNC->NNC_VLFRET
				nSegFixRom	+= NNC->NNC_VLSEGU
				nDspFixRom	+= NNC->NNC_VLDESP
				NNC->( dbSkip() ) 
			EnddO
		EndIF

		IF nQtdFis == (nQtdFixRom + nQtdfix)  	// Se a Qtidade Ja Fixada desse romaneio + q Qtidade q Está Sendo Fixada for Igual a Qtd. Fiscal
			// Indica que Toda Qt. do romaneio está sendo Utilizada, Então Garanto q o Vr. das Depsesas
			// Frete/Seguro/Despesas Sejam Iguais as do Docto fiscal efetuando possiveis ajuste de arred. do calc.
			nAuxFrete 	:= nFreteNF		- nFreFixRom
			nAuxSeguro	:= nSeguroNF	- nSegFixRom
			nAuxDespes	:= nDespesaNF	- nDspFixRom
		EndIF 
	EndIF

	// -- Alimentando Variaveis Passadas como Ponteiro -- //
	nVrFretFix 	:= nAuxFrete
	nVrSegufix	:= nAuxSeguro
	nVrDespFix	:= nAuxDespes

	RestArea( aAreaAtu )
	RestArea( aAreaNNC )

Return()
