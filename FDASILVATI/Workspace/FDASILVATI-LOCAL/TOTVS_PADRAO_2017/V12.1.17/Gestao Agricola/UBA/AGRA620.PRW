#INCLUDE "AGRA620.ch"
#include "protheus.ch"
#include "fwmvcdef.ch"

//Removidos de Private por nao se usar fora da tela 
Static oMkBrw01


/*/{Protheus.doc} AGRA620
Rotina para geração da movimentação de estoque baseado na seleção
de fardões em beneficiamento que serao finalizados.
@author joaquim.burjack
@since 02/05/2016
@type function
/*/
Function AGRA620()
	Local cFiltro	:= ''
	Local cUserBenf := A655GETUNB()// Busca a unidade de beneficiamento
	
	If .NOT.(IsV12("12")) //-- Somente para versão 11 --//
	 
	    AjustaSX1()
	
	EndIf
	
	If Pergunte( 'AGRA620001', .T. )
		cFiltro += "DXL_STATUS='" + IIf( mv_par03=1, "6", "5" ) + "' "
		
		If !Empty(mv_par01)
			cFiltro += " And DXL_CODCNJ='" + mv_par01 + "' "
		Else
			cFiltro += " And DXL_CODCNJ <> ' '"
		Endif	 
		
		If !Empty(mv_par02)
			cFiltro += " And DXL_LOCAL='" + mv_par02 + "' "
		Endif
		
		If mv_par03!= 1
			cFiltro += " and DXL_PSLIQU > 0 and DXL_CODROM <> ' ' "
		Endif
		
		//Trata Unidade de Beneficiamento
		If !Empty(cUserBenf)
			cFiltro += " AND DXL_CODUNB = '" + cUserBenf + "' " 
		Endif		
	
		oMkBrw01 := FwMarkBrowse():New()
		oMkBrw01:SetAlias( 'DXL' )
		oMkBrw01:SetDescription( STR0001 ) //"Selecione os Fardões"
		// Acidiona Legenda no browser
		oMkBrw01:AddLegend( "DXL_STATUS == '5'", 'RED'   , AGRTxtBox('5','DXL_STATUS') ) //"Beneficiado"
		oMkBrw01:AddLegend( "DXL_STATUS == '6'", 'BLACK' , AGRTxtBox('6','DXL_STATUS') ) //"Finalizado"
		oMkBrw01:SetFieldMark( 'DXL_OK' )
		// Seta o filtro padrao do browser
		oMkBrw01:SetFilterDefault( '@' + cfiltro)
		oMkBrw01:DisableFilter()
		oMkBrw01:SetAmbiente(.F.)
		oMkBrw01:SetSemaphore(.F.)
		oMkBrw01:DisableConfig()
		oMkBrw01:DisableLocate()
		oMkBrw01:DisableDetails()
		// Ativa o browser
		oMkBrw01:Activate()
	EndIf
Return()

/*/{Protheus.doc} MenuDef
Função que retorna os itens para construção do menu da rotina
@author joaquim.burjack
@since 02/05/2016
@type function
/*/
Static Function MenuDef()
	Local aRotina := {}
	aAdd( aRotina, { STR0004	, 'AGRA620PRC'	, 0, 1, 0, NIL } ) //"Processar"]
	
	If ExistBlock('AGR620MEN')
		aRet := ExecBlock('AGR620MEN',.F.,.F.,{aRotina})
		If ValType(aRet) == 'A'
			aRotina	:= aClone(aRet)
		EndIf
	EndIf

Return( aRotina )

/*/{Protheus.doc} AGRA620PRC
Determina se o processo e de Inclusao ou estorno 
@author joaquim.burjack
@since 02/05/2016
@type function
/*/
Function AGRA620PRC()

	Pergunte( 'AGRA620001', .F.)

	If (mv_par03 = 1)
		MsgRun( STR0005 , STR0006 , {|| A620Estorn(oMkBrw01) }) //"Estornando movimento de estoque"###"Estornando"
	Else
		A620Inclui(oMkBrw01)		
	EndIf

Return()

/*/{Protheus.doc} A620Inclui
Gera grid com as informações de fardões a serem desmontados, desmontagem e produção
@author bruna.rocio
@since 02/05/2016
@param oBrw, object, Browse de seleção
@type function
/*/
Static Function A620Inclui(oBrw)
	Local aAreaAtu		:= GetArea( )
	Local cOK			:= oBrw:Mark()
	Local nOpcX 		:= 0
	Local nX			:= 0
	Local nPsTotal	    := 0
	Local lRet			:= .T.
	Local oBrwProd	    := nil
	Local oBrwDsmnt	    := nil
	Local oPnCab 		:= nil
	Local oPnSup 		:= nil
	Local oPnEsq 		:= nil
	Local oPnDir 		:= nil
	Local oPnRod 		:= nil	
	Local lFwLayer      := nil
	Local aFardoes	    := {}
	Local aDetItens     := {}
	Local aDetProd      := {}
	Local aProd         := {}
	Local cFiltro	    := ''
	Local cUserBenf     := A655GETUNB()// Busca a unidade de beneficiamento				
					
					
	cFiltro += "@DXL_STATUS='" + IIf( mv_par03=1, "6", "5" ) + "' "
	
	If !Empty(mv_par01)
		cFiltro += " And DXL_CODCNJ='" + mv_par01 + "' "
	Else
		cFiltro += " And DXL_CODCNJ <> ' '"
	Endif	 
	
	If !Empty(mv_par02)
		cFiltro += " And DXL_LOCAL='" + mv_par02 + "' "
	Endif
	
	If mv_par03!= 1
		cFiltro += " and DXL_PSLIQU > 0 and DXL_CODROM <> ' ' "
	Endif
	
	//Trata Unidade de Beneficiamento
	If !Empty(cUserBenf)
		cFiltro += " AND DXL_CODUNB = '" + cUserBenf + "' " 
	Endif							
					
	//-------------------
	// Fardões
	//-------------------
	dbSelectArea('DXL')
	DXL->( dbSetOrder(0) )
	DXL->(dbSetFilter({||&cFiltro},cFiltro))
	DXL->( dbGotop() )
	While !DXL->( Eof() )
		If oBrw:IsMark(oBrw:Mark())
			nPsTotal += DXL->DXL_PSLIQU
			aAdd( aFardoes, {DXL->DXL_CODIGO, DXL->DXL_CODPRO, DXL->DXL_LOCAL, DXL->DXL_PSLIQU, '', DXL->(Recno()), DXL->DXL_CODCNJ} )
		EndIf
		DXL->( dbSkip() )
	EndDo
	
	//----------------------------------------
	// Se não há fardões selecionados, volta
	//----------------------------------------
	If Len( aFardoes ) = 0
		lRet := .F.
		Help(' ',1,'AGR720PROC')
	EndIf
	
	//-------------------------------------------------------------
	// Busca os itens para desmontagem e produção 
	//-------------------------------------------------------------
	CarrItens(nPsTotal,aFardoes,@aDetItens,@aProd,@aDetProd)

	If lRet
		If !Empty(aDetItens)
			//---------------------------
			// Define tamanho da Dialog
			//---------------------------
			oSize := FwDefSize():New()
			oSize:AddObject( 'DLG', 100, 100, .t., .t. )
			oSize:lProp 	:= .t.
			oSize:aMargins 	:= { 3, 3, 3, 3 }
			oSize:Process()
						
			//-----------------------------------------------------------------			
			// Cria Dialog -> "Quantidades/Percentuais de Separação/Produção"
			//-----------------------------------------------------------------
			oDlg := TDialog():New( oSize:aWindSize[ 1 ], oSize:aWindSize[ 2 ], oSize:aWindSize[ 3 ], oSize:aWindSize[ 4 ], STR0007,,,,,CLR_BLACK,CLR_WHITE,,,.T.)
			
			//----------------------------------------------
			// Cria Panel 
			//----------------------------------------------
			oPnl:= tPanel():New( oSize:GetDimension('DLG','LININI'),oSize:GetDimension('DLG','COLINI'),,oDlg,,,,,,oSize:GetDimension('DLG','XSIZE'),oSize:GetDimension('DLG','YSIZE'))

			//----------------------------------------------	
			//Instancia layer para criação de windows
			//----------------------------------------------
			oFwLayer := FwLayer():New()
			oFwLayer:Init( oPnl, .F., .T. )
			
			//----------------------------------------------
			//Adiciona linhas para divisão dos painéis
			//----------------------------------------------
			oFWLayer:AddLine( "CAB", 15 , .T. )
			oFWLayer:AddLine( "SUP", 40, .T. )
			oFWLayer:AddLine( "INF", 45, .T. )
						
			//----------------------------------------------			
			//Adiciona coluna para organização dos painéis	
			//----------------------------------------------		
			oFWLayer:AddCollumn( "CBC" , 100, .F., "CAB" )
			oFWLayer:AddCollumn( "FAR" , 100, .F., "SUP" )
			oFWLayer:AddCollumn( "ESQ" ,  50, .F., "INF" )
			oFWLayer:AddCollumn( "DIR" ,  50, .F., "INF" )
						
			//----------------------------------------------
			//Adiciona windows que receberão os painés
			//----------------------------------------------
			oFWLayer:AddWindow( "CBC" , "PCB", '' 		     , 100, .f., .t., {||}, "CAB" ) //"Cabeçalho"
			oFWLayer:AddWindow( "FAR" , "PSP", 'Fardões'     , 100, .f., .t., {||}, "SUP" ) //"Fardões"
			oFWLayer:AddWindow( "ESQ" , "PNE", 'Desmontagem' , 100, .f., .t., {||}, "INF" ) //"Desmontagem"
			oFWLayer:AddWindow( "DIR" , "PND", 'Produção'	 , 100, .f., .t., {||}, "INF" ) //"Produção"
						
			//Cria os painéis
			oPnCab := oFwLayer:GetWinPanel( "CBC", "PCB", "CAB" )
			oPnSup := oFWLayer:GetWinPanel( "FAR", "PSP", "SUP" )
			oPnEsq := oFWLayer:GetWinPanel( "ESQ", "PNE", "INF" )
			oPnDir := oFWLayer:GetWinPanel( "DIR", "PND", "INF" )
						
			//---------------------------------------------
			//Define tamanho do painel do cabeçalho			
			//--------------------------------------------- 
			oSizeCB := FwDefSize():New()
			oSizeCB:AddObject( "CB0", 100, 100, .t., .t. )    
			oSizeCB:SetWindowSize( { 0, 0, oPnCab:nHeight, oPnCab:nWidth } )
			oSizeCB:lProp 	:= .t.
			oSizeCB:aMargins := { 0, 0, 0, 0 }      
			oSizeCB:Process()		
									 
			//"Quantidade de Fardões : [ "###" ]"
			oSay1 	:= TSay():New( oSizeCB:aPosObj[1,1]+5, oSizeCB:aPosObj[1,2]+5,{ || STR0008 + AllTrim( Transform( Len( aFardoes ),;
			'9,999' ) ) + STR0009 }, oPnCab,, /*oFnt12B*/, , , , .t., CLR_BLACK, CLR_WHITE, 100, 009 )
			//"Peso Liquido Total : [ "###" ]"
			oSay2 	:= TSay():New( oSizeCB:aPosObj[1,1]+5, oSizeCB:aPosObj[1,2]+105,{ || STR0010 + AllTrim( Transform( nPsTotal,;
			PesqPict( 'DXL', 'DXL_PSLIQU' ) ) ) + STR0009 }, oPnCab,, /*oFnt12B*/, , , , .t., CLR_BLACK, CLR_WHITE, 100, 009 ) 

			//Define tamanho do painel superior			 
			oSizeSU := FwDefSize():New()
			oSizeSU:AddObject( "SU0", 100, 100, .t., .t. )    
			oSizeSU:SetWindowSize( { 0, 0, oPnSup:nHeight, oPnSup:nWidth } )
			oSizeSU:lProp 	:= .t.
			oSizeSU:aMargins := { 0, 0, 0, 0 }      
			oSizeSU:Process()
						
			//----------------------------------------------------------------------------
			//Monta Browser Superior
			//----------------------------------------------------------------------------
			oBrwSuper := TCBrowse():New( oSizeSU:GetDimension('SU0','LININI'), oSizeSU:GetDimension('SU0','COLINI'), oSizeSU:GetDimension('SU0','XSIZE'), oSizeSU:GetDimension('SU0','YSIZE'), , {}, {}, oPnSup,,,,,,,,,,,,.F.,,.T.,,.F.,,, )
			oBrwSuper:AddColumn( TCColumn():New( STR0011 , { || aFardoes[oBrwSuper:nAt,1] }	,,,,'LEFT' ,,.F.,.T.,,,,.F.,) ) //"Fardão"
			oBrwSuper:AddColumn( TCColumn():New( STR0012 , { || aFardoes[oBrwSuper:nAt,2] }	,,,,'LEFT' ,,.F.,.T.,,,,.F.,) ) //"Produto"
			oBrwSuper:AddColumn( TCColumn():New( STR0013 , { || aFardoes[oBrwSuper:nAt,3] }	,,,,'LEFT',,.F.,.T.,,,,.F.,) ) //"Local"
			oBrwSuper:AddColumn( TCColumn():New( STR0014 , { || aFardoes[oBrwSuper:nAt,4] }	,,,,'RIGHT' ,,.F.,.T.,,,,.F.,) ) //"Peso Líquido"
			oBrwSuper:AddColumn( TCColumn():New( ""		 , { || aFardoes[oBrwSuper:nAt,5] }	,,,,'RIGHT',,.F.,.T.,,,,.F.,) )
			oBrwSuper:SetArray( aFardoes )
			
			//----------------------------------------------------------------------------
			//Monta Browsers Inferiores
			//----------------------------------------------------------------------------
			
			//-------------------------------------------------------
			//Define tamanho do painel inferior	esquerdo		 
			//-------------------------------------------------------
			oSizeLF := FwDefSize():New()
			oSizeLF:AddObject( "IF0", 100, 100, .t., .t. )    
			oSizeLF:SetWindowSize( { 0, 0, oPnEsq:nHeight, oPnEsq:nWidth } )
			oSizeLF:lProp 	:= .t.
			oSizeLF:aMargins := { 0, 0, 0, 0 }      
			oSizeLF:Process()
			
			//------------------------------------------------------
			//Monta Browse Inferior Esquerdo
			//------------------------------------------------------
			oBrwEsq := TCBrowse():New( oSizeLF:GetDimension('IF0','LININI'), oSizeLF:GetDimension('IF0','COLINI'), oSizeLF:GetDimension('IF0','XSIZE'), oSizeLF:GetDimension('IF0','YSIZE'), , {}, {}, oPnEsq,,,,,,,,,,,,.F.,,.T.,,.F.,,, )
			oBrwEsq:AddColumn( TCColumn():New( STR0012 	, { || aDetItens[oBrwSuper:nAt,oBrwEsq:nAt,1] }	,,,,'LEFT' ,,.F.,.T.,,,,.F.,) ) //"Produto"
			oBrwEsq:AddColumn( TCColumn():New( STR0015 	, { || aDetItens[oBrwSuper:nAt,oBrwEsq:nAt,2] }	,,,,'LEFT' ,,.F.,.T.,,,,.F.,) ) //"Descrição"
			oBrwEsq:AddColumn( TCColumn():New( STR0016	, { || aDetItens[oBrwSuper:nAt,oBrwEsq:nAt,3] }	,,,,'LEFT' ,,.F.,.T.,,,,.F.,) ) //"Unidade Medida"
			oBrwEsq:AddColumn( TCColumn():New( STR0017	, { || aDetItens[oBrwSuper:nAt,oBrwEsq:nAt,5] }	,,,,'RIGHT',,.F.,.T.,,,,.F.,) ) //"Percentual"
			oBrwEsq:AddColumn( TCColumn():New( STR0018	, { || aDetItens[oBrwSuper:nAt,oBrwEsq:nAt,4] }	,,,,'RIGHT',,.F.,.T.,,,,.F.,) ) //"Quantidade"
			oBrwEsq:AddColumn( TCColumn():New( STR0013  , { || aDetItens[oBrwSuper:nAt,oBrwEsq:nAt,6] }	,,,,'LEFT' ,,.F.,.T.,,,,.F.,) ) //"Local"
			oBrwEsq:AddColumn( TCColumn():New( STR0029 	, { || Iif(aDetItens[oBrwSuper:nAt,oBrwEsq:nAt,7]  = '1', STR0026  , STR0027  ) }	,,,,'LEFT' ,,.F.,.T.,,,,.F.,) )
			oBrwEsq:SetArray( aDetItens[oBrwSuper:nAt] )
			
			//-------------------------------------------------------
			//Define tamanho do painel inferior	direito		 
			//-------------------------------------------------------
			oSizeRT := FwDefSize():New()
			oSizeRT:AddObject( "IF1", 100, 100, .t., .t. )    
			oSizeRT:SetWindowSize( { 0, 0, oPnDir:nHeight, oPnDir:nWidth } )
			oSizeRT:lProp 	:= .t.
			oSizeRT:aMargins := { 0, 0, 0, 0 }      
			oSizeRT:Process()
			
			//------------------------------------------------------
			//Monta Browse Inferior Direito
			//------------------------------------------------------
			oBrwDir := TCBrowse():New( oSizeRT:GetDimension('IF1','LININI'), oSizeRT:GetDimension('IF1','COLINI'), oSizeRT:GetDimension('IF1','XSIZE'), oSizeRT:GetDimension('IF1','YSIZE'), , {}, {}, oPnDir,,,,,,,,,,,,.F.,,.T.,,.F.,,, )
			If Len(aDetProd) > 0
				
				oBrwDir:AddColumn( TCColumn():New( STR0012 	, { || aDetProd[oBrwSuper:nAt,oBrwDir:nAt,1] }	,,,,'LEFT' ,,.F.,.T.,,,,.F.,) ) //"Produto"
				oBrwDir:AddColumn( TCColumn():New( STR0015 	, { || aDetProd[oBrwSuper:nAt,oBrwDir:nAt,2] }	,,,,'LEFT' ,,.F.,.T.,,,,.F.,) ) //"Descrição"
				oBrwDir:AddColumn( TCColumn():New( STR0016	, { || aDetProd[oBrwSuper:nAt,oBrwDir:nAt,3] }	,,,,'LEFT' ,,.F.,.T.,,,,.F.,) ) //"Unidade Medida"
				oBrwDir:AddColumn( TCColumn():New( STR0013	, { || aDetProd[oBrwSuper:nAt,oBrwDir:nAt,5] }	,,,,'RIGHT',,.F.,.T.,,,,.F.,) ) //"Local"
				oBrwDir:AddColumn( TCColumn():New( STR0018	, { || aDetProd[oBrwSuper:nAt,oBrwDir:nAt,4] }	,,,,'RIGHT',,.F.,.T.,,,,.F.,) ) //"Quantidade"
				oBrwDir:AddColumn( TCColumn():New( STR0032  , { || aDetProd[oBrwSuper:nAt,oBrwDir:nAt,6] }	,,,,'LEFT' ,,.F.,.T.,,,,.F.,) ) //"Local"
				oBrwDir:SetArray( aDetProd[oBrwSuper:nAt] )
			Else
				oBrwDir:AddColumn( TCColumn():New( STR0012 	, { || }	,,,,'LEFT' ,,.F.,.T.,,,,.F.,) ) //"Produto"
				oBrwDir:AddColumn( TCColumn():New( STR0015 	, { || }	,,,,'LEFT' ,,.F.,.T.,,,,.F.,) ) //"Descrição"
				oBrwDir:AddColumn( TCColumn():New( STR0016	, { || }	,,,,'LEFT' ,,.F.,.T.,,,,.F.,) ) //"Unidade Medida"
				oBrwDir:AddColumn( TCColumn():New( STR0013	, { || }	,,,,'RIGHT',,.F.,.T.,,,,.F.,) ) //"Local"
				oBrwDir:AddColumn( TCColumn():New( STR0018	, { || }	,,,,'RIGHT',,.F.,.T.,,,,.F.,) ) //"Quantidade"
				oBrwDir:AddColumn( TCColumn():New( STR0032  , { || }	,,,,'LEFT' ,,.F.,.T.,,,,.F.,) ) //"Local"
			Endif
							
			//----------------------------------------------------------------------------
			//Faz relacionamento Browser Superior x Browsers Inferiores
			//----------------------------------------------------------------------------
			oBrwSuper:bChange := {|| AtuBrwInf(oBrwSuper, @oBrwEsq, @oBrwDir, @aDetItens, @aDetProd)}
			
			oDlg:Activate( , , , .t., , , EnchoiceBar(oDlg, {|| nOpcX := 1, oDlg:End() } , {|| nOpcX := 0, oDlg:End() } ) )

			If nOpcX = 1
				MsgRun( STR0021 , STR0022 , {|| A620GRAVA(oBrw, aFardoes, aDetItens, aDetProd, aProd) }) //"Gerando movimentações de estoque..."###"Aguarde"
			Endif

		EndIf

	EndIf
	RestArea( aAreaAtu )
Return()


/**----------------------------------------------------------------------------
{Protheus.doc} AtuBrwInf
Atualiza o Browser inferior na mudança da linha do Browser Superior

@param: 	oBrwSuper - Objeto Browser/Grid Superior da tela
@param: 	oBrw - Objeto Browser/Grid Inferior da tela
@author: 	Aecio Ferreira Gomes
@since: 	14/03/2013
@uso: 		Generico
----------------------------------------------------------------------------**/
Static Function AtuBrwInf(oBrwSuper, oBrwEsq, oBrwDir, aDetItens, aDetProd)

	oBrwEsq:SetArray(aDetItens[oBrwSuper:nAt])
	oBrwEsq:Refresh()
	
	If Len(aDetProd) > 0
		oBrwDir:SetArray(aDetProd[oBrwSuper:nAt])
		oBrwDir:Refresh()
	Endif

Return()

/*/{Protheus.doc} CarrItens
Gera gride com as informações de desmontagem dos fardões.
@author joaquim.burjack
@since 02/05/2016
@type function
/*/
Static Function CarrItens(nPsTotal,aDXL,aDetItens,aProd,aDetProd)
	Local aAreaAtu	:= GetArea()
	Local aTempo	:= {}
	Local nX		:= 1
	Local nQuant    := 0
	Local nPerc     := 0
	Local nTotPLU   := 0
	Local nTotRest  := 0
	Local nY   		:= 0
	Local nZ  		:= 0
	Local lProd     := .f.
			
	aDetItens := {}
	aProd     := {}
	aDetProd  := {}
				
	For nX := 1 to Len(aDXL)	
		
		lProd := .f.		
		nZ++
		aAdd( aDetItens, {} )
		
		nY++
		aAdd(aDetProd, {})
							
		nTotVar := 	aDXL[nX,4] - (A620RETPS(aDXL[nX,6])[2] + A620Fixo(aDXL[nX,7],aDXL[nX,4]) )
		DXC->( dbSetOrder( 2 ) )
		DXC->( dbSeek( xFilial( 'DXC' ) + aDXL[nX,7] ) ) //Conjunto do Fardão
		While .Not. DXC->( Eof() ) .And. DXC->( DXC_FILIAL ) = xFilial( 'DXC' ) .And. DXC->( DXC_CODIGO ) = aDXL[nX,7] //Conjunto
		    
			nPerc 	:= 0
			nQuant 	:= 0
			SB1->( dbSetOrder( 1 ) )
			SB1->( dbSeek( xFilial( 'SB1' ) + DXC->( DXC_CODPRO ) ) )
									
						
			If DXC->( DXC_PLUMA ) = '1' // Se for produtor pluma
				nQuant	:= A620RETPS(aDXL[nX,6])[2] // Busca o peso líquido de algodão em pluma originado do fardão
				nPerc   := Round( ( ( nQuant * 100 ) / aDXL[nX,4] ), TamSX3( 'DXC_PERC' )[2] )
				nTotPLU += nQuant
			Else
				If DXC->( DXC_TIPO ) = '1'
					nPerc 	 := DXC->( DXC_PERC )
					nQuant  := Round( ( ( aDXL[nX,4] * nPerc ) / 100 ), TamSX3( 'DXL_PSLIQU' )[2] )					
				ElseIf DXC->( DXC_TIPO ) = '2'
					nPerc 	:= DXC->( DXC_PERC )
					nQuant 	:= Round( ( ( nTotVar * nPerc ) / 100 ), TamSX3( 'DXL_PSLIQU' )[2] )
					nPerc 	:= Round( ( ( nQuant * 100 ) / aDXL[nX,4] ), TamSX3( 'DXC_PERC' )[2] )
				EndIf
			EndIf
			
			//---------------------------------------------------------
			//   DADOS DESMONTAGEM
			//---------------------------------------------------------
			aAdd( aDetItens[nZ], { DXC->DXC_CODPRO  ,; // [1] Codigo do Produto
							       SB1->B1_DESC         ,; // [2] Descricao do Produto
							       SB1->B1_UM           ,; // [3] Unidade de Medida
							       nQuant				,; // [4] Quantidade de Separação
							       cValTochar( nPerc )  ,; // [5] Percentual de Separação
							       DXC->DXC_LOCAL       ,; // [6] Local de Estoque						   
							       DXC->DXC_PLUMA       ,; // [7] Define o produto pluma
							       DXC->DXC_RATEIO      ,; // [8] Rateio de custo
							       aDXL[nX,6]         } ) // [9] Recno Romaneio
			//---------------------------------------------------------
			
			//---------------------------------------------------------
			// DADOS PRODUCAO
			//---------------------------------------------------------
								
			SB1->( dbSeek( xFilial( 'SB1' ) + DXC->DXC_PRDPRO ) )
			
			If DXC->DXC_GRPROD = '1'
						
			 	lProd := .t.
			 	aAdd(aDetProd[nY], { DXC->DXC_PRDPRO     ,; //Produto 
			 						 SB1->B1_DESC        ,; //Descricao
			 						 SB1->B1_UM          ,; //UM
			 						 nQuant				 ,; //Quantidade
			 						 DXC->DXC_LOCPRD     ,; //Local
			 						 DXC->DXC_TM         ,; //TM
			 						 DXC->DXC_GRPROD     ,; //Gera Produção 
			 						 aDXL[nX,6]          ,; //Recno Romaneio  
			 						 DXC->DXC_CODPRO     ,; //Produto Desmontagem
			 						 DXC->DXC_LOCAL		 ,; //Local Desmontagem
			 						 DXC->DXC_PLUMA      ,; //Indica se o produto é PLUMA
			 						 cValTochar( nPerc ) ,;  //Percentual de quanto representa do fardão
			 						 aDXL[nX,7] }) //Conjunto 
			 						
			 	If ( nPos := Ascan(aProd,{|x| x[1] = DXC->DXC_PRDPRO})) = 0
			
					aAdd(aProd, { DXC->DXC_PRDPRO     ,; //Produto 
					              SB1->B1_DESC        ,; //Descricao
					              ''                  ,;
					              nQuant			  ,; //Quantidade
					              DXC->DXC_LOCPRD})    //Local
					              					                  	
				Else
					aProd[nPos,4] += nQuant          
				Endif					 
			Endif	                  
			
			//---------------------------------------------------------
								   
			DXC->( dbSkip() )
		EndDo
		
		If !lProd
			aAdd(aDetProd[nY], { , , , , , , , , , , , , })  		
		Endif
	Next nX
	
	nTotRest := nPsTotal - nTotPLU
		
	RestArea( aAreaAtu )
Return

/*/{Protheus.doc} NextNumDoc
Retorna o proximo numero de documento disponivel
@author joaquim.burjack
@since 02/05/2016
@type function
/*/
Static Function NextNumDoc()
	Local aAreaAtu 	:= GetArea()
	Local cNumAux 	:= ''
	Local cMay		:= ''

	//----------------------------------------------------------------------------
	// Inicializa o numero do Documento com o ultimo + 1
	//----------------------------------------------------------------------------
	dbSelectArea('SD3')
	cNumAux := NextNumero('SD3',2,'D3_DOC',.T.)
	cNumAux := A261RetINV(cNumAux)
	dbSetOrder(2)
	dbSeek(cFilAnt+cNumAux)
	cMay := 'SD3'+Alltrim(cFilAnt)+cNumAux
	While SD3->(D3_FILIAL+D3_DOC) == cFilAnt + cNumAux .Or. !MayIUseCode(cMay)
		If SD3->D3_ESTORNO # 'S'
			cNumAux := Soma1(cNumAux)
			cMay := 'SD3'+Alltrim(cFilAnt)+cNumAux
		EndIf
		dbSkip()
	EndDo

	RestArea( aAreaAtu )
Return( cNumAux )

/*/{Protheus.doc} A620Estorn
//Gera gride com as informações de estorno da desmontagem dos fardões.
@author joaquim.burjack
@since 02/05/2016
@param oBrw, object, Gride de seleção de fardoes
@type function
/*/
Static Function A620Estorn(oBrw)
	Local aArea		:= GetArea()
	Local aFardoes 	:= {}
	Local a242Cab	:= {}
	Local a242Itens	:= {}
	Local nModBkp	:= nModulo
	Local nX		:= 0
	Local nY        := 0
	Local lRet		:= .T.
	Local oMdDXL    := FwLoadModel('AGRA601')
	Local cNumOP    := ""
	Local aMata240  := {}
	Local aProd     := {}
	Local aDesmont  := {}
	Local nFardao 	:= 0
	Local cAliasSD3 := GetNextAlias()
	Local nRecno    := 0
	Local dDataFe
	Local lIniciada := .f.
	
	//Variaveis utilizadas na Query da SD3
	Local cCF       := "DE7" 
	Local cEst      := "S"
		
	//Variaveis de uso do MsExecAuto
	Private lMsErroAuto := .F.
	Private lMsHelpAuto := .F.
	
	Pergunte( 'AGRA620001', .F.)
	
	lIniciada := Iif( MV_PAR05 = 1, .t., .f. )

	DXL->(dbGoTop())
	While DXL->(!Eof())
		If oBrw:IsMark()
			aAdd( aFardoes, { DXL->DXL_CODIGO, DXL->(Recno()) } )
		EndIf
		DXL->(dbSkip())
	EndDo

	If Len( aFardoes ) = 0
		lRet := .F.
		Help(' ',1,'AGR720PROC')
	EndIf

	If lRet
		lMsHelpAuto := .T.
		//----------------------------------------------------------------------------
		// Atualiza status do fardoes processados
		//----------------------------------------------------------------------------
		For nFardao := 1 to Len(aFardoes)
			Begin Transaction		
					
				dbSelectArea('DXL')
				DXL->(dbGotop())
				dbGoto(aFardoes[nFardao,2]) 
				
				//Busca os apontamentos e ordens a serem estornados
				aProd := AGR605DESPRO(DXL->DXL_CODIGO, DXL->DXL_SAFRA, DXL->DXL_PRDTOR, DXL->DXL_LJPRO, DXL->DXL_FAZ)
				
				// Verifica se há ordens a serem estornadas
				// Em alguns casos, existirá apenas a desmontagem
				If Len(aProd) > 0
					
					For nX := 1 to Len(aProd) 			
						If lRet
							DbselectArea("SC2")
							DBClearFilter()
							If AGRIFDBSEEK("SC2",PADR(aProd[nX,2],TamSX3('C2_NUM')[1],' ')+'01'+;
											     PADR(aProd[nX,3],TamSX3('C2_PRODUTO')[1],' '),9,.f.)
								AGRTRAVAREG("SC2")
								dDataFe       := SC2->C2_DATRF
								SC2->C2_DATRF := AGRINICIAVAR("C2_DATRF")
								AGRDESTRAREG("SC2")
													
							EndIf
						
							aMata240 := ItensAdic( aProd[nX,1] )
							// Estorna a requisição dos itens adicionais
							If Len(aMata240) > 0 
								nModulo := 10 
								For nY := 1 to Len(aMata240)
									Mata240(aMata240[nY],5)
									If lMsErroAuto
										MostraErro()
										lRet := .F.
										Exit
									Endif
								Next nY		
								// Retorna para o módulo 67
								nModulo := nModBkp	
							Endif
							
							// Refaz o tratamento da OP
							DbselectArea("SC2")
							DBClearFilter()
							If AGRIFDBSEEK("SC2",PADR(aProd[nX,2],TamSX3('C2_NUM')[1],' ')+'01'+;
											     PADR(aProd[nX,3],TamSX3('C2_PRODUTO')[1],' '),9,.f.)
								AGRTRAVAREG("SC2")
								SC2->C2_DATRF := If(SC2->C2_QUJE > 0,dDataFe,Ctod(''))	
								AGRDESTRAREG("SC2")							
							EndIf
										
							lRet := AGR601REOP( aProd[nX,2], aProd[nX,3], aProd[nX,1], lIniciada )																																										
						Endif	
					Next nX
				Endif
								
				If lRet
					//Posiciona no Registro do fardão
					aDesmont := AGR605RETDES(DXL->DXL_CODIGO, DXL->DXL_SAFRA, DXL->DXL_PRDTOR, DXL->DXL_LJPRO, DXL->DXL_FAZ)
					
					//Inicio bloco desmontagem
					If Len(aDesmont) > 0
														
						BeginSql Alias cAliasSD3
							Select R_E_C_N_O_ As D3_RECNO From  %table:SD3% SD3 
								Where SD3.D3_FILIAL   = %xFilial:SD3%
							     And SD3.D3_DOC       = %exp:aDesmont[1]% 
							     And SD3.D3_NUMSEQ    = %exp:aDesmont[2]% 
							     And SD3.D3_CF        = %exp:cCF%
							     And SD3.D3_ESTORNO  <> %exp:cEst% 
							     And SD3.%notDel%
						EndSQL
						
						dbSelectArea(cAliasSD3)
						(cAliasSD3)->( dbGoTop() )
			
						If (cAliasSD3)->(!Eof())
							nRecno := (cAliasSD3)->D3_RECNO
						End	
			
						(cAliasSD3)->( DbCloseArea() )
					
						dbSelectArea('SD3')
						SD3->(dbGotop())
						SD3->(dbGoto(nRecno))
												
						nModulo		:= 04
						MsExecAuto( { |v,x,y,z| Mata242(v,x,y,z) },a242Cab,a242Itens, 5, .T. )
						If lMsErroAuto
							MostraErro()
							lRet := .F.
						EndIf
						
						// Retorna o módulo ao 67 
						nModulo := nModBkp 
						 					
					Endif // Fim Bloco Estorno Desmontagem		
				Endif	
				
				If lRet
					//Seta a operação da DXL como alteração
					oMdDXL:SetOperation(4)
					If oMdDXL:Activate()
						oMdDXL:GetModel("DXLMASTER"):LoadValue('DXL_STATUS','5')
						If (lRet := oMdDXL:VldData())
							oMdDXL:CommitData()		
							lRet := AGR605DEL(DXL->DXL_CODIGO, DXL->DXL_SAFRA, DXL->DXL_PRDTOR, DXL->DXL_LJPRO, DXL->DXL_FAZ, "AGRA620")					
						Else
							oMdDXL:SetErrorMessage( , , , , , oMdDXL:GetErrorMessage()[6]) 							
						Endif     
					Endif
					//Desativa o módulo
			    	oMdDXL:DeActivate()
			    endif	
		
				If !lRet
					DisarmTransaction()
				EndIf
						    			
			End Transaction()
			oBrw:Refresh()
		Next nFardao
	EndIf

	nModulo := nModBkp
	oBrw:Refresh()
	RestArea(aArea)
Return()


/*/{Protheus.doc} ItensAdic
// Retorna array de itens adicionais
@author bruna.rocio
@since 26/05/2016
@version undefined

@type function
/*/
Static Function ItensAdic(cDoc)
	Local aArea     := GetArea()
	Local aItensAd  := {}
	Local cItem     := Space(TamSX3("D3_ITEM")[01])
	Local nX        := 0
	Local cCF       := "RE0"
	
	dbSelectArea('SD3')
	dbSetOrder(9)
	If dbSeek(FwXFilial('SD3')+cDoc+cItem+cCF)	
				
		nX := 0
		While !SD3->(Eof())                   .And. ;
			SD3->D3_FILIAL = FwXFilial('SD3') .And. ;
			SD3->D3_DOC    = cDoc             .And. ;
			SD3->D3_ITEM   = cItem            .And. ;
			SD3->D3_CF     = cCF
					
			nX++
						
			aAdd(aItensAd,{})
			aAdd(aItensAd[nX],{"D3_TM",SD3->D3_TM,Nil})
			aAdd(aItensAd[nX],{"D3_COD",SD3->D3_COD,Nil})
			aAdd(aItensAd[nX],{"D3_QUANT",SD3->D3_QUANT,Nil})
			aAdd(aItensAd[nX],{"D3_LOCAL",SD3->D3_LOCAL,Nil})
			aAdd(aItensAd[nX],{"D3_CHAVE",SD3->D3_CHAVE,Nil})
			aAdd(aItensAd[nX],{"D3_EMISSAO",SD3->D3_EMISSAO,Nil})
			aAdd(aItensAd[nX],{"D3_NUMSEQ",SD3->D3_NUMSEQ,Nil})
			aAdd(aItensAd[nX],{"D3_PROJPMS",SD3->D3_PROJPMS,Nil})
			aAdd(aItensAd[nX],{"D3_TASKPMS",SD3->D3_TASKPMS,Nil})
			aAdd(aItensAd[nX],{"INDEX",4,Nil})
			
			SD3->(dbSkip())
		EndDo
	Endif
	
	RestArea(aArea)
Return aItensAd

/*/{Protheus.doc} ArrayReq
//Monta array para o estorno da requisição dos itens adicionais da Pluma de Algodão
@author bruna.rocio
@since 20/05/2016
@version undefined
@param cDoc, characters, descricao
@param cProduto, characters, descricao
@type function
/*/
Static Function ArrayReq(cDoc, cProduto, aArray, n)
	Local aArea := GetArea()
	
	dbSelectArea('SD3')
	dbSetOrder(2)
	If dbSeek(FwXFilial('SD3')+cDoc+cProduto)
		aAdd(aArray,{})
		aAdd(aArray[n],{"D3_TM",SD3->D3_TM,Nil})
		aAdd(aArray[n],{"D3_COD",SD3->D3_COD,Nil})
		aAdd(aArray[n],{"D3_QUANT",SD3->D3_QUANT,Nil})
		aAdd(aArray[n],{"D3_LOCAL",SD3->D3_LOCAL,Nil})
		aAdd(aArray[n],{"D3_CHAVE",SD3->D3_CHAVE,Nil})
		aAdd(aArray[n],{"D3_EMISSAO",SD3->D3_EMISSAO,Nil})
		aAdd(aArray[n],{"D3_NUMSEQ",SD3->D3_NUMSEQ,Nil})
		aAdd(aArray[n],{"D3_PROJPMS",SD3->D3_PROJPMS,Nil})
		aAdd(aArray[n],{"D3_TASKPMS",SD3->D3_TASKPMS,Nil})
		aAdd(aArray[n],{"INDEX",4,Nil})
	EndIf
	
	RestArea(aArea)
Return 

/*/{Protheus.doc} A620GRAVA
Faz a movimentação de estoque para baixar o saldo do produto fardão e gerar 
os saldos para os subprodutos originados.
@author joaquim.burjack
@since 02/05/2016
@param aFardoes, array, descricao
@param aItensGrid, array, descricao
@type function
/*/
Static Function A620GRAVA(oBrw, aFardoes, aItensDet, aProdDet, aProd)
	Local a242Cab	:= {}
	Local a242Itens	:= {}
	Local a242Item	:= {}
	Local aPluma	:= {}
	Local aOrdem    := {}
	Local cNumDoc	:= ''
	Local cNumOP	:= ''
	Local nX, nY	:= 0
	Local nModBkp	:= nModulo
	Local nQuant	:= 0
	Local lRet		:= .T.
	Local oMdDXL    := FwLoadModel('AGRA601')
	Local oDXL      := oMdDXL:GetModel('DXLMASTER')
	Local oStruDXL  := oDXL:GetStruct()
	Local cItem     := Space(TamSX3("D3_ITEM")[01])
	Local nApontOP  := 0
	Local lDesmont  := .f.
			
	Private lMSErroAuto := .F.
	Private lMSHelpAuto := .T.
	
	Pergunte( 'AGRA620001', .F. )
	nApontOP := MV_PAR04
	
	oStruDXL:DeActivate()
				
	oStruDXL:AddField(/*cTitulo*/'',;
		/*cTooltip*/'' ,;
		/*cIdField*/'DXL_OK',;
		/*cTipo*/'C',;
		/*nTamanho*/2,;
		/*nDecimal*/0,;
		/*bValid*/ ,;
		/*bWhen*/,;
		/*aValues*/,;
		/*lObrigat*/ .F.,;
		/*bInit*/ ,;
		/*lKey*/,;
		/*lNoUpd */,;
		/*lVirtual */ .F.)
		
	Begin Transaction		
		
		If nApontOP = 2 //Agrupado
			If Len(aFardoes) > 0 
				For nX := 1 to Len(aProd)
					cNumOP := ""
					If lRet
						lRet := A620GERAOP(aProd[nX], @cNumOP)
						
						If lRet
							Aadd(aOrdem,{aProd[nX,1],cNumOP})						
						Endif
					Else
					   DisarmTransaction()	
					Endif
				Next nX			
			Endif	
		Endif
						
		For nX := 1 to Len(aFardoes)
			cNumDoc := NextNumDoc()
			
			dbSelectArea('DXL')
			dbSetOrder(1)
			dbGoTop()
			//Posiciona no fardão a ser atualizado
			dbGoTo(aFardoes[nX,6])
		
			aAdd( a242Cab, { 'cProduto'   , aFardoes[nX,2]					, Nil } )
			aAdd( a242Cab, { 'cLocOrig'   , aFardoes[nX,3]				 	, Nil } )
			aAdd( a242Cab, { 'nQtdOrig'   , aFardoes[nX,4]			 		, Nil } )
			aAdd( a242Cab, { 'nQtdOrigSe' , CriaVar( 'D3_QTSEGUM' )			, Nil } )
			aAdd( a242Cab, { 'cDocumento' , cNumDoc							, Nil } )
			aAdd( a242Cab, { 'cNumLote'   , CriaVar('D3_NUMLOTE')		 	, Nil } )
			aAdd( a242Cab, { 'cLoteDigi'  , CriaVar('D3_LOTECTL')		 	, Nil } )
			aAdd( a242Cab, { 'dDtValid'   , CriaVar('D3_DTVALID')		 	, Nil } )
			aAdd( a242Cab, { 'nPotencia'  , CriaVar('D3_POTENCI')		 	, Nil } )
			aAdd( a242Cab, { 'cLocaliza'  , CriaVar('D3_LOCALIZ')		 	, Nil } )
			aAdd( a242Cab, { 'cNumSerie'  , CriaVar('D3_NUMSERI')		 	, Nil } )
			
			For nY := 1 to Len(aItensDet[nX])
				
				If aItensDet[nX,nY,4] > 0 // Adiciona se a quantidade for maior que zero
					a242Item	:= {}
					aAdd( a242Item, { 'D3_COD'    , aItensDet[nX,nY,1]		, Nil } )
					aAdd( a242Item, { 'D3_LOCAL'  , aItensDet[nX,nY,6]		, Nil } )
					aAdd( a242Item, { 'D3_QUANT'  , aItensDet[nX,nY,4]		, Nil } )
					aAdd( a242Item, { 'D3_RATEIO' , aItensDet[nX,nY,8]		, Nil } )
					aAdd( a242Itens, a242Item )				
				EndIf						
			Next nY
			
			/* Permite manipular os dados antes de executar a rotina 
			   automatica de desmontagem de produtos */
			If ExistBlock('AGR620DP')
				aRet := ExecBlock('AGR620DP',.F.,.F.,{a242Cab, a242Itens,aFardoes[nx,7] /* Conjunto */})
				If ValType(aRet) == 'A'
					a242Cab	  := aRet[1] // Cabeçalho da desmontagem de produtos
					a242Itens := aRet[2] // Itens da demontagem de produtos
				EndIf
			EndIf
	
			nModulo := 04
			MsExecAuto( { |v,x,y,z| Mata242(v,x,y,z) }, a242Cab, a242Itens, 3, .t. )
			nModulo := nModBkp
			
			If lMsErroAuto
				lRet := .F.
				Mostraerro()				
			Else
				a242Cab	  := {}
				a242Itens := {}
				a242Item  := {}
								
				dbSelectArea('SD3')
				dbSetOrder(9)
				dbSeek(FwXFilial('SD3')+cNumDoc+cItem+"RE7")
				
				RegToMemory('DXL',.f.,.f.)
				
				lRet := AGR605GRAVA( )			
			EndIf
					
			If lRet 	
				lDesmont := .t.	
				If Len(aProdDet) > 0	
					For nY := 1 to Len(aProdDet[nX])
						
						If aProdDet[nX,nY,7] = '1' //Gera Producao
							
							lDesmont := .f.
							If nApontOP = 2 //Agrupado
								cNumOP := ""
								//Atribui OP que deve ser usada	
								If ( nPos := Ascan(aOrdem,{|x| x[1] = aProdDet[nX,nY,1] /** Produto **/ })) > 0
									cNumOP := aOrdem[nPos,2]
								Endif							
							Endif
						
							lRet := GeraProducao(aProdDet[nX,nY], oMdDXL, oDXL, cNumOP)
							If !lRet
								Exit
							Endif
																			
						Endif
					Next nY
				Endif
				
				If lDesmont
					// Conjunto configurado para apenas gerar desmontagem
																		
					//Seta operação do Fardão como alteração para encerrar o processo
					oMdDXL:SetOperation(4) //Alteração
					//Se for possível ativar o modelo, continua
					If oMdDXL:Activate()
						
						//Atualiza os campos
						oMdDXL:GetModel("DXLMASTER"):LoadValue('DXL_OK','')
						oMdDXL:GetModel("DXLMASTER"):LoadValue('DXL_STATUS','6')
													
						If (lRet := oMdDXL:VldData())
							oMdDXL:CommitData()								
						Else
							// Se foi retornado erro da validação do modelo
							// seta o retorno como false, mostra mensagem de erro
							// e interrompe o looping
							lRet := .F.
							oMdDXL:SetErrorMessage( , , , , , oMdDXL:GetErrorMessage()[6])							
						Endif
					Endif	
					//Desativa o modelo
					oMdDXL:DeActivate()	
				Endif
			Endif
		
			If !lRet
				DisarmTransaction()
			EndIf
				
			oBrw:Refresh()
		Next nX
	End Transaction()			
Return()


/*/{Protheus.doc} GeraProducao
//Geração de Ordem e Apontamento de Produção para os produtos oriundos do beneficiamento
@author bruna.rocio
@since 12/05/2016
@type function
/*/
Static Function GeraProducao(aProducao, oMdDXL, oDXL, cNumOP)
	Local aArea           		:= GetArea()
	Local lRet            		:= .T. 
	Local cNumDoc, cRet := ""

	If ExistBlock('AGR620OP')
		cNumOP := ExecBlock('AGR620OP',.F.,.F.,{aProducao[1],aProducao[13]})
	EndIf

	If Empty(cNumOP)
		lRet := A620GERAOP(aProducao, @cNumOP)
	Endif

	If lRet .And. aProducao[11] = '1' //PLUMA
		//-------------------------------------------------------------------------------
		// Faz requisição dos itens originados na desmontagem para gerarem os itens 
		// produzidos, no caso de PLUMA, podem ser requisitados os itens adicionais
		// de acordo com a parametrização disposta na tabela DXF
		//-------------------------------------------------------------------------------
		lRet :=	A620REQOP(aProducao, cNumOP, @cNumDoc)
	EndIf

	If lRet
		//------------------------------------------------------
		// Aponta produção do produto gerado pelo beneficiamento
		//------------------------------------------------------
		If lRet := A620APROD(aProducao, cNumOP, @cNumDoc)
						
			dbSelectArea('DXL')
			dbSetOrder(1)
			dbGoTop()
			//Posiciona no fardão a ser atualizado
			dbGoTo(aProducao[8])
			
			//Seta operação do Fardão como alteração para encerrar o processo
			oMdDXL:SetOperation(4) //Alteração
			//Se for possível ativar o modelo, continua
			If oMdDXL:Activate()
				
				//Atualiza os campos
				oDXL:LoadValue('DXL_OK','')
				oDXL:LoadValue('DXL_STATUS','6')
								
				If (lRet := oMdDXL:VldData())
					lRet := oMdDXL:CommitData()
					
					dbSelectArea('SD3')
					dbSetOrder(2)
					dbSeek(FwXFilial('SD3')+PADR(cNumDoc,TamSX3('D3_DOC')[1],' ')+;
											PADR(aProducao[1],TamSX3('D3_COD')[1],' '))
					
					//Grava DXB
					lRet := AGR605GRAVA( )
				Else
					// Se foi retornado erro da validação do modelo
					// seta o retorno como false e adminmostra mensagem de erro
					lRet := .F.
					oMdDXL:SetErrorMessage( , , , , , oMdDXL:GetErrorMessage()[6])					
				Endif
			Endif	
			//Desativa o modelo
			oMdDXL:DeActivate()										
		EndIf
	EndIf

	RestArea(aArea)
Return lRet

/*/{Protheus.doc} A620GERAOP
//Gera ordem de produção
@author joaquim.burjack
@since 02/05/2016
@version undefined
@param:  nQuant - Quantidade a ser produzida do produto beneficiado
@param:  cNumOP - Numero da Ordem de Produção
@type function
/*/
Static Function A620GERAOP(aProducao, cNumOP)
	Local aArea 		:= GetArea()
	Local aVetor		:= {}
	Local nModuloOld  	:= nModulo

	Pergunte( 'AGRA620001', .F.)

	//-----------------------------
	// Salva as Variaveis publicas
	//-----------------------------
	SaveInter()
	//-----------------------
	// Seta modulo para PCP
	//-----------------------
	nModulo := 10

	cNumOP := GetSXENum('SC2','C2_NUM')
	SC2->(dbSetOrder(1))
	While SC2->(dbSeek(xFilial("SC2")+cNumOP))
		If ( __lSx8 )
			ConfirmSX8()
		EndIf
		cNumOP := GetSxENum("SC2","C2_NUM")
	EndDo
	If ( __lSx8 )
		ConfirmSX8()
	EndIf

	//-------------------------------
	// Adiciona os dados em um vetor
	//-------------------------------
	AADD(aVetor, {'C2_NUM'		, cNumOP 			,Nil})
	AADD(aVetor, {'C2_ITEM'		, '01'		   		,Nil})
	AADD(aVetor, {'C2_SEQUEN' 	, '001'				,Nil})
	AADD(aVetor, {'C2_PRODUTO'	, aProducao[1]		,Nil})
	AADD(aVetor, {'C2_QUANT'  	, aProducao[4]		,Nil})
	AADD(aVetor, {'C2_LOCAL'  	, aProducao[5]		,Nil})
	AADD(aVetor, {'C2_DATPRI' 	, ddatabase			,Nil})
	AADD(aVetor, {'C2_DATPRF' 	, ddatabase			,Nil})
	AADD(aVetor, {'C2_EMISSAO'	, ddatabase     	,Nil})
	AADD(aVetor, {'C2_TPOP'  	, 'F'           	,Nil})
	AADD(aVetor, {'AUTEXPLODE'	, 'S'				,Nil})
	
	If ExistBlock('AGR620VOP')
		aRet := ExecBlock('AGR620VOP',.F.,.F.,{aVetor, aProducao[13]})
		If ValType(aRet) == 'A'
			aVetor	:= aClone(aRet)
		EndIf
	EndIf
	
	//-----------------------------
	// Executa a rotina automatica
	//-----------------------------
	MSExecAuto({|x,y| mata650(x,y)},aVetor, 3) // 3=Inclusao, 5=Exclusão

	If !lMsErroAuto
		cNumOP := SC2->(C2_NUM+C2_ITEM+C2_SEQUEN)
		ConfirmSx8()
	Else
		MostraErro()
		RollBackSx8()
	EndIf

	nModulo := nModuloOld

	RestInter() // Restaura as variaveis publicas
	RestArea(aArea)
Return(!lMsErroAuto)

/*/{Protheus.doc} A620REQOP
Faz requisição dos produtos para OP da PLUMA beneficiada.
@author joaquim.burjack
@since 02/05/2016
@version undefined
@param aPluma, array, descricao
@param cNumOP, characters, descricao
@param cNumDoc, characters, descricao
@param nOperac, numeric, descricao
@type function
/*/
Static Function A620REQOP(aProducao, cNumOP, cNumDoc)
	Local aArea		:= GetArea()
	Local aItensRQ  := {}
	Local nModuloOld:= nModulo
	Local nFardos	:= 0
	Local nX 		:= 0
	Local cNumSeq	:= ''
	Local aMata240  := Array(0,0)
	
	Private lMsErroAuto := .F.

	Pergunte( 'AGRA620001', .F.)
	
	nFardos := A620QTDFDI(aProducao[8]) //Retorna a quantidade de fardinhos originados do fardão			
	cNumDoc := NextNumDoc()

	//--------------------------------------------------------------------------------------------------------
	// Adiciona nos itens da movimentação o produto definido como pluma na tabela de percentuais de separação
	//--------------------------------------------------------------------------------------------------------
	If !Empty(aProducao) .And. aProducao[11] = '1' //É PLUMA
		DXF->(dbSetOrder(1)) //Conjunto
		DXF->(dbSeek(xFilial('DXF')+aProducao[13])) //Conjunto
		While DXF->(!Eof() .And. DXF->DXF_CODIGO == aProducao[13])	
			//*** DXF_MOVEST = Movimenta Estoque (1=Não/2=Sim) ***//
			If DXF->DXF_CPBAL == '1' .And. DXF->DXF_MOVEST = '2'// Somente se compor o peso da balança
				AADD(aItensRQ, {DXF->DXF_CODPRO,(DXF->DXF_QTDPRO*nFardos), DXF->DXF_LOCAL, DXF->DXF_TM, cNumSeq} )
			EndIf
			DXF->(dbSkip())
		End				
	EndIf
	
	//------------------------------
	// Seta o modulo para estoque 
	//------------------------------
	If Len(aItensRQ) > 0
	
		nModulo := 4
							
		For nX := 1 to Len(aItensRQ)
	
			dbSelectArea('SB1')
			dbSeek(FwXFilial('SB1')+aItensRQ[nX,1])
			
			aAdd(aMata240, {})
		
			aAdd(aMata240[nX], {'D3_TM'     ,aItensRQ[nX][4] ,Nil})
			aAdd(aMata240[nX], {'D3_COD'    ,aItensRQ[nX,1]	 ,Nil})
			aAdd(aMata240[nX], {'D3_UM'     ,SB1->B1_UM      ,Nil})
			aAdd(aMata240[nX], {'D3_QUANT'  ,aItensRQ[nX][2] ,Nil})
			aAdd(aMata240[nX], {'D3_LOCAL'  ,aItensRQ[nX][3] ,Nil})
			aAdd(aMata240[nX], {'D3_EMISSAO',dDatabase       ,Nil})
			aAdd(aMata240[nX], {'D3_DOC'    ,cNumDoc         ,Nil})
			aAdd(aMata240[nX] ,{'D3_NUMSEQ'	,aItensRQ[nX,5]	 ,Nil})
			aAdd(aMata240[nX] ,{'D3_OP  '	,cNumOP          ,Nil})
		
		Next nX
		
		If ExistBlock('AGR620RQ')
			aRet := ExecBlock('AGR620RQ',.F.,.F.,{aMata240, aProducao[13] /* Conjunto */ })
			If ValType(aRet) == 'A'
				aMata240  := aRet						
			EndIf
		EndIf
		
		For nX := 1 to Len(aMata240)
			MSExecAuto({|x,y| mata240(x,y)},aMata240[nX],3)
		Next nX
	Endif	
	
	If lMsErroAuto
		Mostraerro()		
	Endif

	nModulo := nModuloOld

	RestInter() // Restaura as variaveis publicas
	RestArea(aArea)
Return( !lMsErroAuto )

/*/{Protheus.doc} A620QTDFDI
Retorna a quantidade de fardinhos originados do fardão
@author joaquim.burjack
@since 02/05/2016
@type function
/*/
Static Function A620QTDFDI(nRecno)
	Local nTotFdi 	:= 0
	Local cQry		:= ''
	Local cAliasQry := GetNextAlias()
	
	dbSelectArea('DXL')
	dbGoTo(nRecno)

	cAliasQry := GetNextAlias()
	cQry := "SELECT COUNT(DXI_ETIQ) AS QTDFDI"
	cQry += " FROM "+ RetSqlName("DXI") + " DXI"
	cQry += " WHERE	DXI.DXI_FILIAL = '"+xFilial("DXI")+"'"
	cQry += " AND DXI.DXI_FARDAO	= '"+DXL->DXL_CODIGO+"'"
	cQry += " AND DXI.DXI_SAFRA 	= '"+DXL->DXL_SAFRA+"'"
	cQry += " AND DXI.DXI_PRDTOR 	= '"+DXL->DXL_PRDTOR+"'"
	cQry += " AND DXI.DXI_LJPRO		= '"+DXL->DXL_LJPRO+"'"
	cQry += " AND DXI.DXI_FAZ 		= '"+DXL->DXL_FAZ+"'"
	cQry += " AND DXI.D_E_L_E_T_	= '' "

	cQry := ChangeQuery( cQry )
	dbUseArea( .T., 'TOPCONN', TcGenQry( , , cQry ), cAliasQry, .F., .T. )
	nTotFdi 	:= QTDFDI
	//Fecha arquivo temporario
	(cAliasQry)->(dbCloseArea())

Return(nTotFdi)


/*/{Protheus.doc} A620APROD
Aponta OP do produto beneficiado.
@author joaquim.burjack
@since 02/05/2016
@param: cNumOP 	- Numero da Ordem de Produção
@param: nQuant	- Quantidade do produto
@param: cNumDoc - Documento da movimentação
@type function
/*/
Function A620APROD(aProducao, cNumOP, cNumDoc)
	Local aArea			:= GetArea()
	Local aMata      	:= {}
	Local nModuloOld 	:= nModulo

	Default cNumOP	:= CriaVar('C2_NUM')

	Pergunte( 'AGRA620001', .F.)

	//---------------------------------------------------------
	// Busca o numero do documento de movimentação de estoque
	//---------------------------------------------------------
	
	If Empty(cNumDoc)
		cNumDoc   := NextNumDoc()
	Endif

	//-------------------------------
	// Adiciona os dados em um vetor
	//-------------------------------
	AADD(aMata, {'D3_TM'     , aProducao[6]    						,Nil})
	AADD(aMata, {'D3_COD'    , aProducao[1]							,Nil})
	AADD(aMata, {'D3_UM'     , aProducao[3]							,Nil})
	AADD(aMata, {'D3_LOCAL'  , aProducao[5]							,Nil})
	AADD(aMata, {'D3_QUANT'  , aProducao[4]							,Nil})
	AADD(aMata, {'D3_DOC'    , cNumDoc       						,Nil})
	AADD(aMata, {'D3_OP'     , cNumOP        						,Nil})
	AADD(aMata, {'AUTPRTOTAL', 'S'           						,Nil})
	AADD(aMata, {'D3_EMISSAO', dDataBase     						,Nil})

	If ExistBlock('AGR620PRD')
		aRet := ExecBlock('AGR620PRD',.F.,.F.,{aMata})
		If ValType(aRet) == 'A'
			aMata	:= aClone(aRet)
		EndIf
	EndIf

	//-----------------------
	// Seta modulo para PCP
	//-----------------------
	nModulo := 10

	//-----------------------------
	// Executa rotina a automatica
	//-----------------------------
	MsExecAuto( { |x,y| MATA250(x,y)},aMata, 3 ) // 3=Inclusao

	If lMsErroAuto
		MostraErro()
	EndIf

	nModulo := nModuloOld
	RestArea(aArea)
Return(!lMsErroAuto)


/*/{Protheus.doc} A620RETPS
Retorna o peso Bruto e Liquido total de separação de pluma do fardão
@author joaquim.burjack
@since 05/05/2016
@param nRecDXL, numeric, descricao
@type function
/*/
Static Function A620RETPS(nRecDXL)
	Local aArea	:= GetArea()
	Local aRet 	:= {0,0}

	Default nRecDXL := 0

	If nRecDXL > 0
		DXL->(dbGoto(nRecDXL))

		//------------------------------------------------------------------------------
		// Busca peso do algodao em pluma nos fardinhos de todos os fardoes selecionados
		//------------------------------------------------------------------------------
		BeginSql Alias "QryFrd"
		Select Sum( DXI_PSBRUT ) as PSBRUT, Sum( DXI_PSLIQU ) as PSLIQU
		From %Table:DXI% DXI
		Where DXI.DXI_FILIAL = %exp:xFilial("DXI")% And
		DXI.DXI_FARDAO = %exp:DXL->DXL_CODIGO% And
		DXI.DXI_SAFRA = %exp:DXL->DXL_SAFRA% and
		DXI.DXI_PRDTOR = %exp:DXL->DXL_PRDTOR% And
		DXI.DXI_LJPRO = %exp:DXL->DXL_LJPRO% And
		DXI.DXI_FAZ = %exp:DXL->DXL_FAZ% And
		DXI.%NotDel%
		EndSql

		If .Not. QryFrd->( Eof() )
			aRet[1] :=  QryFrd->( PSBRUT )
			aRet[2] :=  QryFrd->( PSLIQU )
		EndIf

		QryFrd->( dbCloseArea() )

	EndIf

	RestArea(aArea)
Return(aRet)



/*/{Protheus.doc} A620Fixo
//TODO Descrição auto-gerada.
@author bruna.rocio
@since 15/06/2016
@version undefined
@param Conjunto, , descricao
@type function
/*/
Static Function A620Fixo( cConjunto, nTotal )
	Local aArea := GetArea()
	Local nQtd  := 0
	
	DXC->( dbSetOrder( 2 ) )
	DXC->( dbSeek( xFilial( 'DXC' ) + cConjunto ) ) //Conjunto do Fardão
	While .Not. DXC->( Eof() ) .And. DXC->( DXC_FILIAL ) = xFilial( 'DXC' ) .And. DXC->( DXC_CODIGO ) = cConjunto
		
		If DXC->DXC_TIPO = '1' .And. DXC->DXC_PLUMA = '2' //Fixo e Diferente de Pluma
			nQtd += ROUND((nTotal * DXC->DXC_PERC) / 100, 2)			
		Endif
		
		DXC->(dbSkip())
	EndDo
	
	RestArea(aArea)
Return nQtd


/*/{Protheus.doc} AjustaSX1
//Cria perguntas exibidas na inicialização do programa
@author bruna.rocio
@since 16/05/2016
@version undefined

@type function
/*/
Static Function AjustaSX1()
	Local aPerg01 := {	;
	{STR0023	,TamSX3("DXE_CODIGO")[3]	,TamSX3("DXE_CODIGO")[1]	,TamSX3("DXE_CODIGO")[2]   	,'VAZIO() .OR. EXISTCPO("DXE")','DXE'	,'G',,'.AGRA6200101.',,			,			,,,,'@!'},;
	{STR0024	,TamSX3("NNR_CODIGO")[3]	,TamSX3("NNR_CODIGO")[1]	,TamSX3("NNR_CODIGO")[2]	,'VAZIO() .OR. EXISTCPO("NNR")','NNR'	,'G',,'.AGRA6200102.',,			,			,,,,'@!'},;
	{STR0025	,"N"						,1							,0							,,										,'C',,'.AGRA6200103.',,STR0026	,STR0027	,,,,'@!'},;
	{STR0028	,"N"						,1							,0							,,										,'C',,'.AGRA6200104.',,STR0026	,STR0027	,,,,'@!'},;
	{STR0036	,"N"						,1							,0							,,										,'C',,'.AGRA6200105.',,STR0037	,STR0038	,,,,'@!'}}
	
	AGRCRIASX1('AGRA620001',aPerg01)
Return .T.