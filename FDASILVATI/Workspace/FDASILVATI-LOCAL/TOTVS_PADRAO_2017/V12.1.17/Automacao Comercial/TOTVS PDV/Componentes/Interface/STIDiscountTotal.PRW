#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"    
#INCLUDE "STIDISCOUNTTOTAL.CH"
#INCLUDE "POSCSS.CH"
#INCLUDE "STPOS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} STIDiscountTotal
Abertura da Interface de Desconto na Venda

@param   	
@author  Vendas & CRM
@version P12
@since   29/03/2012
@return  
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STIDiscountTotal()

/* Abre o Panel */
If STBValScreenDisc()
	If STBTaxRet( Nil ,"NF_DESCTOT") == 0
		STIExchangePanel( { || STIPanDiscTotal() } )
		STIChangeCssBtn('oBtnDesc')
	Else
		//STR0011#"O desconto aplicado anteriormente será cancelado, deseja continuar?"
		//STR0012#"OK"
		//STR0013#"Cancelar"
		STFYesNo(STR0011,STR0012,STR0013,{||STIClearDisc(.T.),STIChangeCssBtn('oBtnDesc'),STIExchangePanel( { || STIPanDiscTotal() } )},{||STIRegItemInterface()},.T.)
	EndIf	
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} STIPanDiscTotal
Contexto desconto no Total da Venda

@param   	
@author  Vendas & CRM
@version P12
@since   29/03/2012
@return  
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STIPanDiscTotal()
                                 
Local oPanDiscTotal		:= Nil
Local oPanBtnSale  		:= Nil
Local oPanGetDiscount	:= Nil
Local oGetValue			:= Nil
Local nGetValue			:= STBTaxRet( Nil ,"NF_DESCTOT") 
Local oGetPerc			:= Nil
Local oTotal	   		:= STFGetTot() 					// Totalizador 
Local nGetPerc			:= STBDiscConvert( STBTaxRet( Nil ,"NF_DESCTOT") , 'V' , oTotal:GetValue( "L1_VALBRUT"	) )[2] 
Local oReasons			:= Nil				// ListBox de Motivo de Desconto
Local oButton			:= Nil				// Botao Confirmar Desconto na Venda
Local oPanelMVC	   		:= STIGetPanel() 		//Painel padrao para abertura de PDV 

Local aReasons			:= {}				// Armazena Motivos de Desconto cadastrados

Local nTab1				:= 0				// Largura de Tabulação
Local nTabPerc			:= 0.015			// Percentual de tabulação
Local nGetnWidth		:= 0				// Largura dos Gets
Local nGetnHeight		:= 0				// Altura dos Gets
Local nOuWidth			:= 0				// Largura do Say "OU"
Local nOuPerc			:= 0.08				// Percentual da largura do Say "OU"
Local aOuPosition		:= Array(2)			// Posição exata largura e altura do Say "OU" em relação ao espaço disponível para ele
Local nOuPercTop		:= 0.3				// Percentual do começo Top da palavra do Say "OU" em relação à altura disponível do espaço dele
Local nOuPercBotton		:= 0.3				// Percentual do começo da palavra do Say "OU" em relação à Largura disponível do espaço dele
Local nRsnPercHeigth	:= 0.15				// Percentual da Altura do ListBox Motivo de Desconto
Local nRsnHeigth		:= 0				// Altura do ListBox Motivo de Desconto
Local nBtnWidPerc		:= 0.13
Local nBtnHeiPerc		:= 0.08
Local nBtnPosHeiPerc	:= 0.8
Local nBtnPosWidPerc	:= 0.3
Local nPerc1			:= 0.1
Local nPerc2			:= 0.15
Local nPerc3			:= 0.3
Local nPerc4			:= 0.34

/* 	Panel */
Local nPosPnlHoz := ((oPanelMVC:nHeight/2)/2 * 0.2) + 135 //Posicao: horizontal do painel

/* oSay1 */
Local nPosLb1Alt		:= oPanelMVC:nHeight/2 * 0.02 //Posicao: Altura
Local nPosLb1Hoz		:= oPanelMVC:nWidth/2 * 0.039 //Posicao: Horizontal

/* oSay2 */
Local nPosLb2Alt		:= (oPanelMVC:nHeight/2 * 0.02) * 3.7 //Posicao: Altura
Local nPosLb2Hoz		:= oPanelMVC:nWidth/2 * 0.039 //Posicao: Horizontal

/* oSay3 */
Local nPosLb3Hoz		:= oPanelMVC:nWidth/2 * 0.406 //Posicao: Horizontal

/* oSay4 */
Local nPosLb4Alt		:= (oPanelMVC:nHeight/2 * 0.02) * 8.85 //Posicao: Altura
Local nPosLb4Hoz		:= oPanelMVC:nWidth/2 * 0.320 //Posicao: Horizontal

/* oSay5 */
Local nPosLb5Alt		:= (oPanelMVC:nHeight/2 * 0.02) * 9 //Posicao: Altura

/* oGetValue */
Local nPosGetAlt		:= (oPanelMVC:nHeight/2 * 0.02) * 6
Local nPosGetHoz		:= oPanelMVC:nWidth/2 * 0.039
Local nTamGetHoz		:= (oPanelMVC:nWidth/2)/2 * 0.49 

/* oGetPerc */
Local nPosPerHoz		:= oPanelMVC:nWidth/2 * 0.40

/* ListBox */
Local nLisVerPerc		:= 11.3	// Pencentual de Posição Vertical do ListBox
Local nLisHorPerc		:= 0.039	// Pencentual de Posição Horizontal do ListBox
Local nLisHeiPerc		:= 0.19	// Percentual de Altura do ListBox

/* TButton */
Local nPosBtnAlt		:= (oPanelMVC:nHeight/2 * 0.02) * 18.7
Local nPosBtnHoz		:= oPanelMVC:nWidth/2 * 0.71
Local nTamBtnAlt		:= oPanelMVC:nHeight/2 * 0.07
Local nTamBtnHoz		:= oPanelMVC:nWidth/2 * 0.25

/* Panel Desconto na Venda */
oPanGetDiscount := TPanel():New(00,00,"",oPanelMVC,,,,,,(oPanelMVC:nWidth/2),(oPanelMVC:nHeight/2))
oPanGetDiscount:SetCSS( POSCSS (GetClassName(oPanGetDiscount), CSS_PANEL_CONTEXT )) 

nTab1 		:= oPanGetDiscount:nWidth/2 * nTabPerc
nOuWidth	:= oPanGetDiscount:nWidth/2 * nOuPerc
nGetnWidth	:= ( ( oPanGetDiscount:nWidth/2  - (2*( nTab1 * 2)) - nOuWidth ) / 2)
nGetnHeight	:= 10

/* Calcula Posição exata do Say "OU" em relação ao espaço disponível para ele */                  
// Altura
aOuPosition[1] := ( (oPanGetDiscount:nHeight/2 * nPerc2) + ( nGetnHeight * nOuPercTop ) )
// Largura
aOuPosition[2] := ( (nTab1 * 2 + nGetnWidth) + nOuWidth * nOuPercBotton )

/* Objetos */
oSay1 := TSay():New(POSVERT_CAB,POSHOR_1,{||STR0001},oPanGetDiscount,,,,,,.T.,,,,) //"Vendas > Desconto na Venda"
oSay1:SetCSS( POSCSS (GetClassName(oSay1), CSS_BREADCUMB )) 

oSay2 := TSay():New(POSVERT_LABEL1,nPosLb2Hoz,{||STR0002},oPanGetDiscount,,,,,,.T.,,,,) //"Valor(R$)"
oSay2:SetCSS( POSCSS (GetClassName(oSay2), CSS_LABEL_FOCAL )) 

oSay3 := TSay():New(POSVERT_LABEL1,nPosLb3Hoz,{||STR0003},oPanGetDiscount,,,,,,.T.,,,,) //"Porcentagem(%)"
oSay3:SetCSS( POSCSS (GetClassName(oSay3), CSS_LABEL_FOCAL )) 

oSay4 := TSay():New(nPosLb4Alt,nPosLb4Hoz,{||STR0004},oPanGetDiscount,,,,,,.T.,,,,) //"ou"
oSay4:SetCSS( POSCSS (GetClassName(oSay4), CSS_LABEL_FOCAL )) 

oGetValue := TGet():New(POSVERT_GET1,nPosGetHoz,{|u| If(PCount()>0,nGetValue:=u,nGetValue)}, oPanGetDiscount,nTamGetHoz,,"@E 999,999.99",,,,,,,.T.,,,,,,,,,,"nGetValue",,,,,.T.)
oGetValue:SetCSS( POSCSS (GetClassName(oGetValue), CSS_GET_FOCAL ))                           
oGetValue:bLostFocus := {|| oGetPerc:SetFocus(),Iif(GetFocus() <> oGetPerc:HWND,oGetPerc:SetFocus(),Nil)  }

oGetPerc := TGet():New(POSVERT_GET1,nPosPerHoz,{|u| If(PCount()>0,nGetPerc:=u,nGetPerc)}, oPanGetDiscount,nTamGetHoz,,"@E 999,999.99",,,,,,,.T.,,,,,,,,,,"nGetPerc",,,,,.T.)   	                                
oGetPerc:SetCSS( POSCSS (GetClassName(oGetPerc), CSS_GET_FOCAL )) 
                
/* Se Utiliza Motivo de desconto */
If STDRsnDesc()

	aReasons	:= STIReasons()                                                  	
	
	oSay5 := TSay():New(POSVERT_GET2, POSHOR_1,{||STR0005},oPanGetDiscount,,,,,,.T.,,,,) //"Motivo de Desconto"
	oSay5:SetCSS( POSCSS (GetClassName(oSay5), CSS_LABEL_FOCAL )) 
	
	nRsnHeigth := oPanGetDiscount:nHeight/2 * nRsnPercHeigth
	
	oReasons := TListBox():Create(oPanGetDiscount, oPanelMVC:nHeight/4.673, oPanelMVC:nWidth/2 * nLisHorPerc, Nil, aReasons, ( oPanGetDiscount:nWidth/2  - (2*nLisHorPerc*oPanGetDiscount:nWidth/2) ),oPanGetDiscount:nHeight/2 * nLisHeiPerc,,,,,.T.,,{ || STISetReason(oReasons), oButton:SetFocus() })
	oReasons:SetCSS( POSCSS (GetClassName(oReasons), CSS_LISTBOX )) 
	
EndIf 

oButton := TButton():New(	POSVERT_BTNFOCAL,POSHOR_BTNFOCAL,STR0006,oPanGetDiscount, ;   //"Confirmar Desconto"
							{ || IIF(STITotDiscVal(nGetValue,nGetPerc,oReasons), STIRegItemInterface(),)},LARGBTN,ALTURABTN,,,,.T.)	  
				
oButton:SetCSS( POSCSS (GetClassName(oButton), CSS_BTN_FOCAL )) 

oBtnCa := TButton():New(POSVERT_BTNFOCAL,POSHOR_1,STR0009,oPanGetDiscount,{||STIRegItemInterface()}, ; //"Cancelar"
							LARGBTN,ALTURABTN,,,,.T.)
oBtnCa:SetCSS( POSCSS (GetClassName(oBtnCa), CSS_BTN_NORMAL ))

oGetValue:bChange   := { || IIf( nGetValue > 0  , nGetPerc   := STBDiscConvert( nGetValue       , "V"  )[2] , )} // Se valor maior que zero seta o foco no percentual e atualiza objeto
oGetPerc:bChange    := { || IIf( nGetPerc > 0 , nGetValue    := STBDiscConvert( nGetPerc       , "P"  )[1] , )} // Se percentual de desconto for maior que zero seta o foco no valor e atuliza objeto

oButton:bLostFocus := {||  oGetValue:SetFocus() }
					
oGetValue:SetFocus()
If GetFocus() <> oGetValue:HWND
    oGetValue:SetFocus()    
Endif 

Return oPanGetDiscount

//-------------------------------------------------------------------
/*/{Protheus.doc} STIFocusReason
Confimação desconto no total

@param   oReasons		Objeto ListBox de Get de Motivo de Desconto 
@author  Vendas & CRM
@version P12
@since   29/03/2012
@return  
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STIFocusReason(oReasons)

Default oReasons	:= Nil

If oReasons <> Nil
	oReasons:GoTop()
	oReasons:SetFocus()
EndIf
	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} STITotDiscVal
Confimação desconto no total

@param
 
TODO: Parametros  
	
@author  Vendas & CRM
@version P12
@since   29/03/2012
@return  
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STITotDiscVal( nGetValue , nGetPerc , oReasons)

Local lRet 	 := .T.		//Retorna se efetuou o desconto
Local lFinServ := AliasIndic("MG8") .AND. SuperGetMV("MV_LJCSF",,.F.)	// Define se habilita o controle de servicos financeiros

Default nGetValue	:= 0		//Valor do Desconto
Default nGetPerc	:= 0		//Percentual do Desconto
Default oReasons	:= Nil		//Objeto do motivo de desconto

If nGetValue <= 0 .AND. nGetPerc <= 0
	
	If nGetValue < 0 .OR. nGetPerc < 0
		
		STFMessage(ProcName(),"STOP",STR0010) //"Desconto Inválido."
		STFShowMessage(ProcName())
		lRet := .F.		
	Else
		STIClearDisc()
	EndIf	

Else
	
	//Validacao Servicos Financeiros
	If lFinServ
		lRet := STWDescServ()
	EndIf

	If lRet
	
		/* Se Utiliza Motivo de desconto */
		If STDRsnDesc()
		
			If Empty( STIGetReason() )
				
				lRet := .F.
				STFMessage("STITotalDiscount","STOP",STR0008) //"obrigatório selecionar o Motivo de Desconto"
				STFShowMessage("STITotalDiscount")
	
			EndIf
		
		EndIf
		
	EndIf 	
	
	
	If lRet
	
		Do Case
			
			Case nGetPerc > 0 .AND. nGetValue <= 0
			
				lRet := STWTotDisc( nGetPerc , "P" , "US" )
				
			Case nGetValue > 0
	
				lRet := STWTotDisc( nGetValue , "V" , "US" )
				
			Otherwise
			    
				lRet := STWTotDisc( 0 , "V" , "US" )
				
		EndCase
				
		/* Atualiza Interface */
		If lRet
		
			STIGridCupRefresh()		
			
		EndIf
		
	EndIf

EndIf
		
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} STIClearDisc
Zera o desconto aplicado  
	
@author  Vendas & CRM
@version P12
@since   29/03/2012
/*/
//-------------------------------------------------------------------
Function STIClearDisc(lLimpaDesc)
Local lDesTot	:= ExistFunc("STBCDPGDes") .And. STBCDPGDes()
Local nDescTot	:= IIf( lDesTot , STDGPBasket("SL1","L1_DESCTOT") , 0 )//Valida se concedeu desconto no total da venda

Default lLimpaDesc := .F.

LjGrvLog( Nil, " Inicio - Limpeza de desconto - STIClearDisc")

LjGrvLog( Nil, " Zerando as referências de desconto")

If lDesTot
	STDSPBasket("SL1","L1_DESCTOT", 0)
EndIf

STBTaxAlt( "NF_DESCTOT"	, 0	)

LjGrvLog( Nil, " Limpeza dos Totais ")
STFRefTot( 0 )

If lLimpaDesc //Optei por limpar todos os descontos pela tela de desconto 
	nDescTot := 0
EndIf

/* Só permito recalcular o desconto caso tenha sido 
dado no total da venda, para que o mesmo seja mantido*/
If lDesTot .And. nDescTot > 0
	LjGrvLog( Nil, " Valor de desconto no total preenchido, portanto o desconto será somado ", nDescTot)
	LjGrvLog( Nil, " Para zerar o desconto no total da venda: faça o lançamento de desconto no valor de zero ")
	STBTaxAlt( "NF_DESCTOT"	, nDescTot)	
	LjGrvLog( Nil, " Limpeza dos Totais ")
	STFRefTot(nDescTot)	
EndIf

LjGrvLog( Nil, " Fim - Limpeza de desconto - STIClearDisc")

Return .T.