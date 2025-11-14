#INCLUDE "TURA039G.ch"
#Include "Totvs.ch"
#Include "FWPrintSetup.ch"
#Include "FWMVCDef.ch"

#DEFINE IMP_SPOOL		2
#DEFINE IMP_PDF		6 

/*/{Protheus.doc} TA039DemFi
Programa para geração do relatório demonstrativo financeiro da conciliação terrestre
@type function
@author Osmar Cioni
@since 19/09/2016
@version 12.1.7
/*/

Function TA039DemFi(nTipo,lImpAuto)	
	Local cCliente	:= ""
	Local cLoja		:= ""	
	Local nLin		:= 40
	Local nX		:= 0
	
	Local lFirstPage	:= .T.
	Local lNewPage	:= .F.
	Local oPrint 		:= nil
	Local oFont10 	:= TFont():New("Courier New",9,10,.T.,.F.,5,.T.,5,.T.,.F.)
	Local oFont10n	:= TFont():New("Courier New",9,10,.T.,.T.,5,.T.,5,.T.,.F.)
	Local oFont14n	:= TFont():New("Courier New",9,14,.T.,.T.,5,.T.,5,.T.,.F.)
	Local oModel		:= nil
	Local cNome := ''
	Local nTarifaB	:= 0
	Local nTafifaN	:= 0
	Local nMarkup		:= 0
	Local nTaxas		:= 0
	Local nExtras		:= 0
	Local nTaxasAg	:= 0
	Local nFEE			:= 0
	Local nTotRecCli	:= 0 
	Local nTotRecFor	:= 0 
	Local nVlrLiqCli	:= 0
	Local nVlrLiqFor	:= 0
	Local nVlrDU		:= 0
	Local nAux			:= 0
	Local nVlrDesc	:= 0
	Local nVlrRepas	:= 0
	Local nVlrInc		:= 0
	Local cCaminho   := GetTempPath()
	Default nTipo := 1
	Default lImpAuto := .F.
	
	cNome := IIF(nTipo==1,"DemFinAgen-AE.rel", "DemFinCli-AE.rel")
	
		
	// Apaga arquivo ja existente
	If File(cCaminho+cNome)
		fErase(cCaminho+cNome)
	EndIf
	 		
	oPrint := FWMSPrinter():New( cNome, IMP_SPOOL, .F., , .T., , , , , , , .T.)
	oPrint:SetResolution(72)
	oPrint:SetPortrait()
	oPrint:SetPaperSize(DMPAPER_A4) 
	oPrint:SetMargin(60,60,60,60) // nEsquerda, nSuperior, nDireita, nInferior 
	oPrint:cPathPDF := GetTempPath()
	lRet := oPrint:Setup()

	oModel := FwLoadModel( "TURA039G" )			
	oModel:SetOperation( MODEL_OPERATION_VIEW )
	oModel:Activate()
			
	For nX := 1 to oModel:GetModel( "G3Q_ITENS" ):Length()
		oModel:GetModel( "G3Q_ITENS" ):GoLine( nX )
	
		If cCliente <> oModel:GetValue("G3Q_ITENS", "G3Q_CLIENT") .Or. cLoja <> oModel:GetValue("G3Q_ITENS", "G3Q_LOJA") .Or. lNewPage
			
			If !Empty( cCliente ) .And. !Empty( cLoja ) .And. ( cCliente <> oModel:GetValue("G3Q_ITENS", "G3Q_CLIENT") .Or. cLoja <> oModel:GetValue("G3Q_ITENS", "G3Q_LOJA") )
				nLin += 35
				oPrint:Say(nLin, 50  ,STR0001, oFont10) //"Recebemos e aceitamos os itens nas condições expostas"
				
				nLin += 20
				oPrint:Say(nLin, 50  ,STR0002, oFont10) //"Aceite em ____/____/________"
				oPrint:Say(nLin, 250  ,"___________________________________", oFont10)
			  	nLin += 10
			  	oPrint:Say(nLin, 300  ,STR0003 , oFont10) //"Assinatura"
			EndIf		
	
			cCliente 	:= oModel:GetValue("G3Q_ITENS", "G3Q_CLIENT")
			cLoja 		:= oModel:GetValue("G3Q_ITENS", "G3Q_LOJA") 
			lNewPage 	:= .F.
			
			
			If !lFirstPage
				oPrint:EndPage()
			EndIf
			oPrint:StartPage()
	
			TA39GImpC( oPrint, @nLin, oModel, oFont10, oFont10n, oFont14n, nTipo )
		EndIf
		
		PrintSegm(oModel,oPrint,nTipo,@nLin) 
		
		nTarifaB	:= oModel:GetValue( "G44_ITENS","G44_TARBAS")
	 	nTafifaN	:= oModel:GetValue( "G44_ITENS","G44_APLICA")
	 	nMarkup	:= oModel:GetValue( "G3Q_ITENS","G3Q_MARKUP")
	 	nTaxas		:= oModel:GetValue( "G3Q_ITENS","G3Q_TAXA")
	 	nExtras	:= oModel:GetValue( "G3Q_ITENS","G3Q_EXTRA")
	 	nTaxasAg	:= oModel:GetValue( "G3Q_ITENS","G3Q_TAXAAG")
	 	nFEE		:= oModel:GetValue( "G3Q_ITENS","G3Q_FEE")
	 	nTotRecCli	:= oModel:GetValue( "G3Q_ITENS","G3Q_TOTREC")
	 	nTotRecFor	:= oModel:GetValue( "G3R_ITENS","G3R_TOTREC")
	 	nVlrLiqCli	:= oModel:GetValue( "G3Q_ITENS","G3Q_VLFIM")
	 	nVlrLiqFor	:= oModel:GetValue( "G3R_ITENS","G3R_VLFIM")
	 	nVlrDU		:= oModel:GetValue( "G3Q_ITENS","G3Q_TAXADU")
	 	nVlrCom	:= oModel:GetValue( "G3R_ITENS","G3R_VLCOMI")
	 	nVlrDesc	:= oModel:GetValue( "G3Q_ITENS","G3Q_DESC")
	 	nVlrRepas	:= oModel:GetValue( "G3Q_ITENS","G3Q_REPASS")
	 	nVlrInc	:= oModel:GetValue( "G3R_ITENS","G3R_VLINCE")
	 	
	 	If nTipo == 1 	//Agencia
				
		 	nLin += 20 
			oPrint:Say(nLin, 50  ,STR0004, oFont10n) //"Emissão:"
			oPrint:Say(nLin, 105  , DtoC( oModel:GetValue( "G3R_ITENS", "G3R_EMISS" ) )   , oFont10)
			
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0005+'(+)', oFont10n)   //"Tarifa Base:"
			oPrint:Say(nLin, 105  ,TRANSFORM( nTarifaB , "@E 999,999,999.99") , oFont10)   

			nLin += 10
			oPrint:Say(nLin, 50  ,STR0006, oFont10n)    //"Cambio:"
			oPrint:Say(nLin, 105  ,TRANSFORM( oModel:GetValue( "G44_ITENS","G44_TXCAMB"), "@E 999,999,999.99"), oFont10)
			
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0007+'(+)', oFont10n)     //"Tarifa Nac.:"
			oPrint:Say(nLin, 105  ,TRANSFORM( nTafifaN, "@E 999,999,999.99"), oFont10)

			nLin += 10
			oPrint:Say(nLin, 50  ,STR0008+'(+)', oFont10n)    //"Taxas:"
			oPrint:Say(nLin, 105  ,TRANSFORM( nTaxas, "@E 999,999,999.99"), oFont10)
			
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0054+'(+)', oFont10n)    //"Extras: "
			oPrint:Say(nLin, 105  ,TRANSFORM( nExtras, "@E 999,999,999.99"), oFont10)
					
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0059+'(-)', oFont10n)    //"Comissão: "
			oPrint:Say(nLin, 105  ,TRANSFORM( nVlrCom , "@E 999,999,999.99"), oFont10)
			
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0067+'(+)', oFont10n)    //"Incentivo: "
			oPrint:Say(nLin, 105  ,TRANSFORM( nVlrInc , "@E 999,999,999.99"), oFont10)
			
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0009, oFont10n)    //"Total:"
			oPrint:Say(nLin, 105  ,TRANSFORM( nVlrLiqFor, "@E 999,999,999.99"), oFont10)
			
			PrintClien(oPrint,@nLin)
				
			nLin += 20
			oPrint:Say(nLin, 50  ,STR0055+'(+)', oFont10n)    //"Taxa ADM: "
			oPrint:Say(nLin, 105  ,TRANSFORM( nTaxasAg, "@E 999,999,999.99"), oFont10)
				
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0056+'(+)', oFont10n)    //"FEE: "
			oPrint:Say(nLin, 105  ,TRANSFORM( nFEE , "@E 999,999,999.99"), oFont10)
			
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0064+'(-)', oFont10n)    //"Desconto: "
			oPrint:Say(nLin, 105  ,TRANSFORM( nVlrDesc , "@E 999,999,999.99"), oFont10)
			
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0057+'(+)', oFont10n)    //"MARKUP: "
			oPrint:Say(nLin, 105  ,TRANSFORM( nMarkup , "@E 999,999,999.99"), oFont10)
				
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0065+'(-)', oFont10n)    //"Repasse: "
			oPrint:Say(nLin, 105  ,TRANSFORM( nVlrRepas , "@E 999,999,999.99"), oFont10)
				
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0058+'(+)', oFont10n)    //"DU: "
			oPrint:Say(nLin, 105  ,TRANSFORM( nVlrDU , "@E 999,999,999.99"), oFont10)
				
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0010 , oFont10n)    //"Tot. Receita :"
			oPrint:Say(nLin, 105  ,TRANSFORM( nTotRecCli + nTotRecFor , "@E 999,999,999.99"), oFont10)
				
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0011 , oFont10n)    //"Valor Líquido :"
			oPrint:Say(nLin, 105  ,TRANSFORM( nVlrLiqCli , "@E 999,999,999.99"), oFont10)
				
		
			PrinTitCli(oModel,oPrint,nTipo,@nLin)
			
		Else //cliente
			
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0061	 , oFont10n) //"Status: "
			oPrint:Say(nLin, 105 ,IIF(oModel:GetValue("G3Q_ITENS","G3Q_STATUS")=='1',STR0062,STR0063) , oFont10)	
				
		 	nLin += 20 
			oPrint:Say(nLin, 50  ,STR0004, oFont10n) //"Emissão:"
			oPrint:Say(nLin, 105  , DtoC( oModel:GetValue( "G3R_ITENS", "G3R_EMISS" ) )   , oFont10)
			
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0005, oFont10n)   //"Tarifa Base:"
			oPrint:Say(nLin, 105  ,TRANSFORM( nTarifaB + nMarkup , "@E 999,999,999.99") , oFont10)  		
			
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0006, oFont10n)    //"Cambio:"
			oPrint:Say(nLin, 105  ,TRANSFORM( oModel:GetValue( "G44_ITENS","G44_TXCAMB"), "@E 999,999,999.99"), oFont10)
			
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0007, oFont10n)     //"Tarifa Nac.:"
			oPrint:Say(nLin, 105  ,TRANSFORM( nTafifaN + nMarkup , "@E 999,999,999.99"), oFont10)  		
						
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0008, oFont10n)    //"Taxas:"
			oPrint:Say(nLin, 105  ,TRANSFORM( nTaxas + nVlrDU, "@E 999,999,999.99"), oFont10)
			
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0054, oFont10n)    //"Extras: "
			oPrint:Say(nLin, 105  ,TRANSFORM( nExtras, "@E 999,999,999.99"), oFont10)
					
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0055, oFont10n)    //"Taxa ADM: "
			oPrint:Say(nLin, 105  ,TRANSFORM( nTaxasAg, "@E 999,999,999.99"), oFont10)
				
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0056, oFont10n)    //"FEE: "
			oPrint:Say(nLin, 105  ,TRANSFORM( nFEE , "@E 999,999,999.99"), oFont10)
			
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0064, oFont10n)    //"Desconto: "
			oPrint:Say(nLin, 105  ,TRANSFORM( nVlrDesc , "@E 999,999,999.99"), oFont10)
				
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0009, oFont10n)    //"Total:"
			oPrint:Say(nLin, 105  ,TRANSFORM( nVlrLiqCli, "@E 999,999,999.99"), oFont10) 		
			
		EndIf	
		
							
		If nLin > ( oPrint:nVertRes() / oPrint:nFactorVert ) - 160
			//Força a inclusão de uma nova página com cabeçalho
			lNewPage := .T.  
		EndIf	 
		
		nLin += 10
		oPrint:Say(nLin, 50  ,STR0001, oFont10) //"Recebemos e aceitamos os itens nas condições expostas"
		
		nLin += 15
		oPrint:Say(nLin, 50  ,STR0002, oFont10) //"Aceite em ____/____/________"
		oPrint:Say(nLin, 250  ,"___________________________________", oFont10)
	  	nLin += 10
	  	oPrint:Say(nLin, 300  ,STR0003 , oFont10) //"Assinatura"
	  	
	  	nLin += 20
	  	oPrint:Say(nLin, 50  ,REPLICATE("_",100), oFont10)
	  	nLin += 10
		oPrint:Say(nLin, 50		,STR0025 + DTOC(DATE()), oFont10) //"Data de Emissão :"
	  	oPrint:Say(nLin, 230		,STR0026 + UsrFullName( RetCodUsr() ), oFont10) //"Emissor :"
	  	
	  	If oModel:GetModel('G6J_MASTER'):HasField('G6J_USERGI')
	  		nLin += QuebPag(10,@nLin,oPrint)
	  		oPrint:Say(nLin, 50  ,STR0096+ FWLeUserlg("G6J_USERGI",2), oFont10) //"Data de Inclusão :"
	  		oPrint:Say(nLin, 230 ,STR0098 + FWLeUserlg("G6J_USERGI"), oFont10) //'Usr :'	  		
	 	EndIf
	  	If oModel:GetModel('G6J_MASTER'):HasField('G6J_USERGA')
	  		nLin += QuebPag(10,@nLin,oPrint)
	  		oPrint:Say(nLin, 50  ,STR0097 + FWLeUserlg("G6J_USERGA",2), oFont10) //"Data de Alteração :"
	  		oPrint:Say(nLin, 230 ,STR0098 + FWLeUserlg("G6J_USERGA"), oFont10) //'Usr :'		  		
	  	EndIf 
		  	
	  	lNewPage := .T.
  	
	Next
		
	oPrint:Preview()
	
	If !lImpAuto 
		If !IsBlind() .AND. ApMsgYesNo(I18N(STR0099, {IIF(nTipo == 1, STR0027, STR0066)})) 	// "Deseja imprimir o #1?"	"Demonstrativo Agência"	"Demonstrativo Cliente"
			FwMsgRun( , {|| TA039DemFi(IIF(nTipo == 1, 2, 1), .T.)}, , I18N(STR0100, {IIF(nTipo == 1, STR0027, STR0066)})) 	// "Imprimindo o #1, aguarde..."  "Demonstrativo Agência"	"Demonstrativo Cliente"  nTipo : (1=Agencia | 2=Cliente) 
		EndIf
	EndIf
Return


/*/{Protheus.doc} TA39GImpC
Função com impressão do cabeçalho do relatório de demonstrativo financeiro
@type function
@author Osmar Cioni
@since 19/09/2016
@version 12.1.7
/*/
Static Function TA39GImpC( oPrint, nLin, oModel, oFont10, oFont10n, oFont14n, nTipo )
	Local nAux1	:= 0
	Local nAux2	:= 0	
	Local nAux3	:= 0
	Local cDemonstr := IIF( nTipo==1,STR0027 , STR0066)	
	Local cPosto	:= oModel:GetValue( "G3Q_ITENS","G3Q_POSTO" ) + " - " +Alltrim(POSICIONE('G3M',1,xFilial("G3M")+oModel:GetValue("G3Q_ITENS","G3Q_POSTO"),'G3M_DESCR' ))
	
	nLin := 40
	
	oPrint:Say(nLin, ( ( oPrint:nHorzRes() - oPrint:GetTextWidth( cDemonstr , oFont14n ) ) / 2 ) / oPrint:nFactorHor  ,cDemonstr,oFont14n) //"Demonstrativo"###"Demonstrativo"
	
	nAux1 := ( oPrint:GetTextWidth( STR0028 , oFont10n ) + 10 ) / oPrint:nFactorHor //"Nome da Empresa: "
	nLin += 20
	oPrint:Say(nLin, 0  ,STR0028	, oFont10n) //"Nome da Empresa: "
	oPrint:Say(nLin, nAux1, SM0->M0_NOMECOM   , oFont10)
		
	
	nLin += 10
	oPrint:Say(nLin, 0  			,STR0029 	                       ,oFont10n) //"Endereço: "
	oPrint:Say(nLin, nAux1  	, AllTrim( SM0->M0_ENDCOB ) + IIF( Empty( SM0->M0_COMPCOB ), "", " - " ) + AllTrim( SM0->M0_COMPCOB )   ,oFont10)
	
	nLin += 10
	oPrint:Say(nLin, 0  ,STR0030 	                       ,oFont10n) //"Cidade: "
	oPrint:Say(nLin, nAux1  , AllTrim( SM0->M0_CIDCOB)	      ,oFont10)
	
	nAux2 := ( oPrint:GetTextWidth( AllTrim( SM0->M0_CIDCOB ), oFont10 ) + 10 ) / oPrint:nFactorHor 
	oPrint:Say(nLin, nAux1 + nAux2, STR0031	      ,   oFont10n) //"Estado: "
	
	nAux2 += ( oPrint:GetTextWidth( STR0031, oFont10n ) + 10 ) / oPrint:nFactorHor  //"Estado: "
	oPrint:Say(nLin, nAux1 + nAux2, AllTrim( SM0->M0_ESTCOB )	      ,   oFont10)
	
	nAux2 += ( oPrint:GetTextWidth( AllTrim( SM0->M0_ESTCOB ), oFont10 ) + 10 ) / oPrint:nFactorHor
	oPrint:Say(nLin, nAux1 + nAux2, STR0032	      ,   oFont10n)  //"CEP: "
	
	nAux2 += ( oPrint:GetTextWidth( STR0032, oFont10n ) + 10 ) / oPrint:nFactorHor //"CEP: "
	oPrint:Say(nLin, nAux1 + nAux2, SM0->M0_CEPCOB	      ,   oFont10) 
	
	nLin += 10
	oPrint:Say(nLin, 0  ,STR0033 	               , oFont10n) //"Fone: "
	oPrint:Say(nLin, nAux1, TransForm(SM0->M0_TEL, "@R (99)9999-9999" )  		 , oFont10) 
	
	nAux2 := ( oPrint:GetTextWidth( TransForm(SM0->M0_TEL, "@R (99)9999-9999" ), oFont10 ) + 10 ) / oPrint:nFactorHor 
	oPrint:Say(nLin, nAux1 + nAux2  ,STR0034 	               ,oFont10n) //"Fax: "
	
	nAux2 += ( oPrint:GetTextWidth( STR0034 , oFont10 ) + 10 ) / oPrint:nFactorHor //"Fax: "
	oPrint:Say(nLin, nAux1 + nAux2 , TransForm(SM0->M0_FAX, "@R (99)9999-9999" )     		 ,   oFont10) 

	nLin += 10
	oPrint:Say(nLin, 0  ,STR0035 	           	, oFont10n) //"CNPJ: "
	oPrint:Say(nLin, nAux1  , SM0->M0_CGC    		, oFont10) 
	
	nLin += 20
	oPrint:Say(nLin, 0  ,STR0036	               , oFont10n) //"Demonstrativo:"
	
	
	
	SA1->( dbSetOrder(1) )
	SA1->( dbSeek( xFilial("SA1") +  oModel:GetValue( "G3Q_ITENS", "G3Q_CLIENT"  ) +  oModel:GetValue( "G3Q_ITENS", "G3Q_LOJA"  ) ) )
	
	nLin += 20
	oPrint:Say(nLin, 0  		, STR0039	        	, oFont10n) //"Sacado:"
	
	nLin += 10
	oPrint:Say(nLin, 0  		,STR0040   	, oFont10n) //"Nome do Sacado:"
 	oPrint:Say(nLin, nAux1   ,SA1->A1_NOME  		 	, oFont10)
 	
 	nAux2 := ( oPrint:GetTextWidth( SA1->A1_NOME , oFont10 ) + 10 ) / oPrint:nFactorHor 
 	oPrint:Say(nLin, nAux1 + nAux2  		,STR0041   	, oFont10n) //"Código do Cliente:"
 	
 	nAux2 += ( oPrint:GetTextWidth( STR0041 , oFont10n ) + 10 ) / oPrint:nFactorHor  //"Código do Cliente:"
 	oPrint:Say(nLin, nAux1 + nAux2  ,SA1->A1_COD  , oFont10)
 	
 	nAux2 += ( oPrint:GetTextWidth( SA1->A1_COD , oFont10 ) + 10 ) / oPrint:nFactorHor  //"Loja do Cliente:"
 	oPrint:Say(nLin, nAux1 + nAux2 	,STR0087   	, oFont10n) //"Loja do Cliente:"
 	
 	nAux2 += ( oPrint:GetTextWidth( STR0087 , oFont10 ) + 10 ) / oPrint:nFactorHor
 	oPrint:Say(nLin, nAux1 + nAux2  ,SA1->A1_LOJA	 , oFont10)		
 	

 	nLin += 10
	oPrint:Say(nLin, 0  ,STR0042   	, oFont10n) //"Endereço:"
	oPrint:Say(nLin, nAux1  ,SA1->A1_END   	, oFont10)
	
	nLin += 10
	oPrint:Say(nLin, 0  ,STR0043   	, oFont10n) //"Complemento:"
	oPrint:Say(nLin, nAux1  ,SA1->A1_COMPLEM   	, oFont10)
	
	nLin += 10
	oPrint:Say(nLin, 0  ,STR0044   	, oFont10n) //"CEP:"
	oPrint:Say(nLin, nAux1  ,SA1->A1_CEP   	, oFont10)
	
	nLin += 10
	oPrint:Say(nLin, 0  ,STR0045   	, oFont10n) //"Cidade:"
	oPrint:Say(nLin, nAux1  ,AllTrim(SA1->A1_MUN) + "/" + SA1->A1_EST  , oFont10)
	
	nAux2 := ( oPrint:GetTextWidth( AllTrim(SA1->A1_MUN) + "/" + SA1->A1_EST  , oFont10 ) + 10 ) / oPrint:nFactorHor 
 	oPrint:Say(nLin, nAux1 + nAux2  		,STR0046   	, oFont10n) //"Bairro:"
 	
 	nAux2 += ( oPrint:GetTextWidth( STR0046 , oFont10n ) + 10 ) / oPrint:nFactorHor  //"Bairro:"
 	oPrint:Say(nLin, nAux1 + nAux2  ,SA1->A1_BAIRROC , oFont10)	
 
	nLin += 10
	oPrint:Say(nLin, 0  ,STR0047   	, oFont10n) //"Conta contábil:"
	oPrint:Say(nLin, nAux1  ,SA1->A1_CONTA  , oFont10)

	nAux2 := ( oPrint:GetTextWidth( SA1->A1_CONTA   , oFont10 ) + 10 ) / oPrint:nFactorHor 
	oPrint:Say(nLin, nAux1 + nAux2  ,STR0033   	, oFont10n) //"Fone:"
	
	nAux2 += ( oPrint:GetTextWidth( STR0033   , oFont10n ) + 10 ) / oPrint:nFactorHor  //"Fone:"
	oPrint:Say(nLin, nAux1 + nAux2  ,ALLTRIM(TRANSFORM(SA2->A2_TEL,PesqPict('SA2','A2_TEL')))   	, oFont10)
	
	nAux2 += ( oPrint:GetTextWidth( ALLTRIM(TRANSFORM(SA2->A2_TEL,PesqPict('SA2','A2_TEL')))     , oFont10 ) + 10 ) / oPrint:nFactorHor 
	oPrint:Say(nLin, nAux1 + nAux2  ,STR0034   	, oFont10n) //"Fax:"
	
	nAux2 += ( oPrint:GetTextWidth( STR0034    , oFont10n ) + 10 ) / oPrint:nFactorHor  //"Fax:"
	oPrint:Say(nLin, nAux1 + nAux2  ,ALLTRIM(TRANSFORM(SA2->A2_FAX,PesqPict('SA2','A2_FAX')))   	, oFont10)
	
	nLin += 10
	oPrint:Say(nLin, 0  ,STR0048   	, oFont10n) //"CGC/CPF:"
	oPrint:Say(nLin, nAux1  ,SA1->A1_CGC   	, oFont10)
	
	nAux2 := ( oPrint:GetTextWidth( SA1->A1_CGC     , oFont10 ) + 10 ) / oPrint:nFactorHor 
	oPrint:Say(nLin, nAux1 + nAux2  ,STR0049  	, oFont10n) //"Inscr. Estadual:"
	
	nAux2 += ( oPrint:GetTextWidth( STR0049     , oFont10n ) + 10 ) / oPrint:nFactorHor  //"Inscr. Estadual:"
	oPrint:Say(nLin, nAux1 + nAux2  ,SA1->A1_INSCR  	, oFont10)		
	
	nLin += 10
	oPrint:Say(nLin, 0  ,STR0050   	, oFont10n) //"End. de Cobrança:"
	oPrint:Say(nLin, nAux1,SA1->A1_ENDCOB  	, oFont10n)	
	
	nLin += 10
	oPrint:Say(nLin, 0  ,STR0044   	, oFont10n) //"Cep: "
	oPrint:Say(nLin, nAux1,SA1->A1_CEPC  	, oFont10)
	
	nAux2 := ( oPrint:GetTextWidth( SA1->A1_CEPC      , oFont10 ) + 10 ) / oPrint:nFactorHor 
	oPrint:Say(nLin, nAux1 + nAux2  ,STR0051  	, oFont10n) //"Cidade/Estado:"
		
	nAux2 += ( oPrint:GetTextWidth( STR0051     , oFont10 ) + 10 ) / oPrint:nFactorHor 		 //"Cidade/Estado:"
	oPrint:Say(nLin, nAux1 + nAux2  ,AllTrim( SA1->A1_MUNC) + "/" + SA1->A1_ESTC  	, oFont10n)

	nLin += 15
	oPrint:Say(nLin, 0  ,STR0052, oFont10) //"Nesta data, por vossa solicitação, prestamos os serviços relativos aos itens abaixo:"

	nLin += 15
Return

/*/{Protheus.doc} ModelDef
Modelo de dados já com a ordenação para geração do relatório de demonstrativo financeiro
@type function
@author Osmar Cioni
@since 19/09/2016
@version 12.1.7
/*/
Static Function ModelDef()
	Local oModel		:= {}
	
	Local oStruG6J 	:= FWFormStruct( 1, "G6J", /*bAvalCampo*/, /*lViewUsado*/ )	//Cabeçalho Conc. Fatura Aerea 
	Local oStruG3P	:= FwFormStruct( 1, "G3P",,.F. ) //Registro de venda
	Local oStruG3R	:= FwFormStruct( 1, "G3R",,.F. ) //Documento de reserva
	Local oStruG3Q	:= FwFormStruct( 1, "G3Q",,.F. ) //Item de Venda
	Local oStruG3T	:= FwFormStruct( 1, "G3T",,.F. ) //1 - Aéreo(G3T)
	Local oStruG3S	:= FwFormStruct( 1, "G3S",,.F. ) //Passageiros
	Local oStruG44	:= FwFormStruct( 1, "G44",,.F. ) //Tarifas
	Local oStruG46	:= FwFormStruct( 1, "G46",,.F. ) //Taxas
	Local oStruG47	:= FwFormStruct( 1, "G47",,.F. ) //Extras
	Local oStruG4CA	:= FwFormStruct( 1, "G4C",,.F. ) //Itens Financeiros (Pastas Abaixo)
	Local oStruG4B	:= FWFormStruct( 1, 'G4B',,.F. ) //Entidades Adiicionais
	Local oStruG4E	:= FWFormStruct( 1, 'G4E',,.F. ) //Reembolso	
	
	Local oStruG85	:= FwFormStruct( 1, "G85",,.F. )
	Local oStruG8E	:= FwFormStruct( 1, "G8E",,.F. )

	oModel := MPFormModel():New( "TURA039G", /*bPreValidacao*/, /*bPosValidacao*/,{|| .T.}, {|| .T.} )

	oModel:AddFields( "G6J_MASTER", /*cOwner*/, oStruG6J )
	oModel:GetModel( "G6J_MASTER" ):SetOnlyQuery(.T.)
			
		
	//Documentos de reserva
	oModel:AddGrid( "G3R_ITENS", "G6J_MASTER", oStruG3R )
	oModel:SetRelation( "G3R_ITENS", { { "G3R_FILIAL", "xFilial( 'G3R' )" },{"G3R_TPSEG","1"},{"G3R_CONCIL","G6J_CONCIL"}}, 'G3R_FILIAL+G3R_TPSEG+G3R_CONCIL' )
	oModel:GetModel( "G3R_ITENS" ):SetOnlyQuery(.T.)
	
	//Item de Venda
	oModel:AddGrid( "G3Q_ITENS", "G3R_ITENS", oStruG3Q )
	oModel:SetRelation( "G3Q_ITENS", { { "G3Q_FILIAL", "xFilial( 'G3Q' )" },{"G3Q_NUMID" ,"G3R_NUMID"},{"G3Q_IDITEM","G3R_IDITEM"},{"G3Q_NUMSEQ","G3R_NUMSEQ"} }, G3Q->( IndexKey( 1 ) ) )
	oModel:GetModel( "G3Q_ITENS" ):SetOnlyQuery(.T.)
	
	//Registro de Venda
	oModel:AddFields( "G3P_FIELDS", "G3Q_ITENS", oStruG3P )
	oModel:SetRelation( "G3P_FIELDS", { { "G3Q_FILIAL", "xFilial( 'G6P' )" }, { "G3P_NUMID", "G3Q_NUMID" } }, G3P->( IndexKey( 1 ) ) )
	oModel:GetModel( "G3P_FIELDS" ):SetOnlyQuery(.T.)
	
	//Passageiros da reserva
	oModel:AddGrid( "G3S_ITENS", "G3R_ITENS", oStruG3S )
	oModel:SetRelation( "G3S_ITENS", { { "G3S_FILIAL", "xFilial('G3S')" }, { "G3S_NUMID", "G3R_NUMID" }, { "G3S_IDITEM", "G3R_IDITEM" }, { "G3S_NUMSEQ", "G3R_NUMSEQ" } }, G3S->( IndexKey( 1 ) ) )
	oModel:GetModel( "G3S_ITENS" ):SetOnlyQuery( .T. )


	//Entidades Adicionais
	oModel:AddGrid( "G4B_ITENS", "G3S_ITENS", oStruG4B )
	oModel:SetRelation("G4B_ITENS",{{"G4B_FILIAL","xFilial('G4B')"},{"G4B_NUMID" ,"G3S_NUMID"},{"G4B_IDITEM","G3S_IDITEM"},{"G4B_NUMSEQ","G3S_NUMSEQ"},{"G4B_CLIENT","G3Q_CLIENT"},{"G4B_CODPAX","G3S_CODPAX"}},G4B->(IndexKey(1)))
	oModel:GetModel("G4B_ITENS"):SetOnlyQuery(.T.)	
	
	
	//1 - Aéreo(G3T)
	oModel:AddGrid( "G3T_ITENS", "G3R_ITENS", oStruG3T )
	oModel:SetRelation( "G3T_ITENS", { { "G3T_FILIAL", "xFilial('G3T')" }, { "G3T_NUMID", "G3R_NUMID" }, { "G3T_IDITEM", "G3R_IDITEM" }, { "G3T_NUMSEQ", "G3R_NUMSEQ" } }, G3T->( IndexKey( 1 ) ) )
	oModel:GetModel( "G3T_ITENS" ):SetOnlyQuery( .T. )
	
	//Tarifas
	oModel:AddGrid( "G44_ITENS", "G3Q_ITENS", oStruG44 )
	oModel:SetRelation( "G44_ITENS", { { "G44_FILIAL", "xFilial( 'G44' )" }, { "G44_NUMID", "G3Q_NUMID" }, { "G44_IDITEM", "G3Q_IDITEM" }, { "G44_NUMSEQ", "G3Q_NUMSEQ" } }, G44->( IndexKey( 1 ) ) )
	oModel:GetModel( "G44_ITENS" ):SetOnlyQuery( .T. )

	//Taxas
	oModel:AddGrid("G46_ITENS","G3Q_ITENS",oStruG46)
	oModel:SetRelation("G46_ITENS",{{"G46_FILIAL","xFilial('G46')"},{"G46_NUMID" ,"G3P_NUMID"},{"G46_IDITEM","G3Q_IDITEM"},{"G46_NUMSEQ","G3Q_NUMSEQ"},{"G46_CONINU","''"}},G46->(IndexKey(1)))
	oModel:GetModel( "G3T_ITENS" ):SetOnlyQuery( .T. )
	
	//Extras
	oModel:AddGrid("G47_ITENS","G3Q_ITENS",oStruG47)
	oModel:SetRelation("G47_ITENS",{{"G47_FILIAL","xFilial('G47')"},{"G47_NUMID" ,"G3P_NUMID"},{"G47_IDITEM","G3Q_IDITEM"},{"G47_NUMSEQ","G3Q_NUMSEQ"},{"G47_CONINU","''"}},G47->(IndexKey(1)))
	oModel:GetModel( "G3T_ITENS" ):SetOnlyQuery( .T. )

	//Itens Financeiros (Pastas Abaixo)
	oModel:AddGrid( "G4CA_ITENS", "G3Q_ITENS", oStruG4CA )
	oModel:SetRelation( "G4CA_ITENS", { { "G4C_FILIAL", "xFilial('G4C')" }, { "G4C_NUMID", "G3Q_NUMID" }, { "G4C_IDITEM", "G3Q_IDITEM" }, { "G4C_NUMSEQ", "G3Q_NUMSEQ" }, { "G4C_CLIFOR", "'1'" }, { "G4C_TIPO", "'1'" }}, G4C->( IndexKey( 1 ) ) )
	oModel:GetModel( "G4CA_ITENS" ):SetOnlyQuery(.T.)	
	
	//G85
	oModel:AddGrid( "G85_ITENS", "G4CA_ITENS", oStruG85 )
	oModel:SetRelation( "G85_ITENS", { { "G85_FILIAL", "xFilial('G85')" }, { "G85_IDIF", "G4C_IDIF" }, { "G85_PREFIX", "G4C_PREFIX" },{ "G85_NUMFAT", "G4C_NUMFAT" }} , G85->( IndexKey( 1 ) ) )
	oModel:GetModel( "G85_ITENS" ):SetOnlyQuery(.T.)
	
	//G8E
	oModel:AddGrid( "G8E_ITENS", "G85_ITENS", oStruG8E )
	oModel:SetRelation( "G8E_ITENS", { { "G8E_FILIAL", "xFilial('G8E')" }, { "G8E_PREFIX", "G85_PREFIX" },{ "G8E_NUMFAT", "G85_NUMFAT" },{"G8E_TIPO", "'3'"}} , G8E->( IndexKey( 1 ) ) )
	oModel:GetModel( "G8E_ITENS" ):SetOnlyQuery(.T.)
	
	//Reembolso
	oModel:AddGrid( "G4E_ITENS", "G3R_ITENS", oStruG4E )
	oModel:SetRelation( "G4E_ITENS", { { "G4E_FILIAL", "xFilial('G4E')" }, { "G4E_NUMID", "G3R_NUMID" }, { "G4E_IDITEM", "G3R_IDITEM" }, { "G4E_NUMSEQ", "G3R_NUMSEQ" } }, G4E->( IndexKey( 1 ) ) )
	oModel:GetModel( "G4E_ITENS" ):SetOnlyQuery( .T. )

	
Return oModel


Static Function TipoDocumento(cTpDoc)
Local cDoc := ''

Do Case
	Case AllTrim( cTpDoc ) == '2'       				
		cDoc := STR0015 // Bilhete 
	Case AllTrim(cTpDoc ) == '3'				    
	    cDoc := STR0016 //Localizador
	Case AllTrim(cTpDoc ) == '5'				    
	    cDoc := 'ADM: ' 
	Case AllTrim(cTpDoc ) == '6'				    
	    cDoc := 'ACM: '    
	Case AllTrim(cTpDoc ) == '7'				    
	    cDoc := 'EMD: ' 
	Case AllTrim(cTpDoc ) == '8'				    
	    cDoc := 'MCO: ' 

EndCase

Return cDoc

Static Function PrintSegm(oModel,oPrint,nTipo,nLin)
Local oFont10 	:= TFont():New("Courier New",9,10,.T.,.F.,5,.T.,5,.T.,.F.)
Local oFont10n	:= TFont():New("Courier New",9,10,.T.,.T.,5,.T.,5,.T.,.F.)
Local cTpSeg		:= oModel:GetValue( "G3R_ITENS", "G3R_TPSEG" )
Local nAux1		:= 0
Local cPosto	:= oModel:GetValue( "G3Q_ITENS","G3Q_POSTO" ) + " - " +Alltrim(POSICIONE('G3M',1,xFilial("G3M")+oModel:GetValue("G3Q_ITENS","G3Q_POSTO"),'G3M_DESCR' ))
Local cTpDoc		:= ""
Local nX			:= 0	
Local cFilG3Q := oModel:GetValue( "G3Q_ITENS","G3Q_FILIAL" )
Local cNumID := oModel:GetValue( "G3Q_ITENS","G3Q_NUMID" )
Local cIDItem := oModel:GetValue( "G3Q_ITENS","G3Q_IDITEM" )
Local cNumSeq := oModel:GetValue( "G3Q_ITENS","G3Q_NUMSEQ" )
	
	//EMPRESA - FILIAL - POSTO DE ATENDIMENTO	
	nLin += 10
	oPrint:Say(nLin, 50  ,STR0068+Alltrim(SA1->A1_NOME) +  STR0070+Alltrim(cPosto) , oFont10n)
		
	nLin += 10
	oPrint:Say(nLin, 50  ,STR0069+Alltrim(cFilG3Q) +" "+ STR0088+cNumID +" "+ STR0089+cIDItem +" "+ STR0090+cNumSeq, oFont10n)
		
	If oModel:GetValue( "G3Q_ITENS","G3Q_OPERAC" ) <> '2'  
	 
		cTpDoc := oModel:GetValue( "G3Q_ITENS", "G3Q_TPDOC" )
		
		nLin += 10
		oPrint:Say(nLin, 50  ,STR0012	 , oFont10n) //"Descrição:"
		oPrint:Say(nLin, 105 ,STR0013	 , oFont10) //"Aereo"
	
		For nX := 1 to oModel:GetModel( "G3T_ITENS" ):Length()
			oModel:GetModel( "G3T_ITENS" ):GoLine( nX )	
			
			nLin += 20
			oPrint:Say(nLin, 50  ,STR0014	 , oFont10n) //"Passageiro: "
			oPrint:Say(nLin, 105 ,oModel:GetValue("G3T_ITENS","G3T_CODPAX") + "-" + oModel:GetValue("G3T_ITENS","G3T_NOMPAX")	 , oFont10)
			
			nLin += 10
			oPrint:Say(nLin, 50  ,TipoDocumento(cTpDoc) , oFont10n) 
			oPrint:Say(nLin, 105 ,oModel:GetValue("G3R_ITENS","G3R_DOC")	 , oFont10)
		
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0017	 , oFont10n) //"Fornecedor: "
			oPrint:Say(nLin, 105 , AllTrim( oModel:GetValue("G3T_ITENS","G3T_NOMFOR") ) , oFont10)
			
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0018	 , oFont10n) //"CNPJ: "
			oPrint:Say(nLin, 105 , TRANSFORM(POSICIONE("SA2",1, xFilial("SA2")+oModel:GetValue("G3R_ITENS","G3R_FORNEC")+oModel:GetValue("G3R_ITENS","G3R_LOJA"),'A2_CGC'), PesqPict('SA2','A2_CGC') ) , oFont10)
			
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0024	 , oFont10n) //"Produto:"
			oPrint:Say(nLin, 105 ,	AllTrim( oModel:GetValue("G3R_ITENS","G3R_PROD") ) + " / " + ;
										AllTrim( oModel:GetValue("G3R_ITENS","G3R_DESPRD") ) , oFont10)
													
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0019	 , oFont10n) //Data Saida    
			oPrint:Say(nLin, 105 , DToC( oModel:GetValue("G3T_ITENS","G3T_DTSAID") )	 , oFont10)
			oPrint:Say(nLin, 155  ,STR0020	 , oFont10n) //Data chegada 
			oPrint:Say(nLin, 215 , DToC( oModel:GetValue("G3T_ITENS","G3T_DTCHEG") )	 , oFont10)
		
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0021	 , oFont10n) //Aerop. Orig.    
			oPrint:Say(nLin, 115 , AllTrim( oModel:GetValue("G3T_ITENS","G3T_TERORI") )	 , oFont10)
			oPrint:Say(nLin, 155  ,STR0022	 , oFont10n) //Aerop. Dest.
			oPrint:Say(nLin, 215 , AllTrim( oModel:GetValue("G3T_ITENS","G3T_TERDST") )	 , oFont10)
					
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0023	 , oFont10n) //Classe da Reserva
			oPrint:Say(nLin, 145 , AllTrim( oModel:GetValue("G3T_ITENS","G3T_CLASRV") )	 , oFont10)
			
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0053	 , oFont10n) //"Solicitante:"
			oPrint:Say(nLin, 105 ,oModel:GetValue("G3Q_ITENS","G3Q_NOMESO")	 , oFont10)	
			
			ImprimEnt(@nLin,oModel,oPrint,oModel:GetValue("G3T_ITENS","G3T_CODPAX"))
			
		Next nX
				
	Else //reembolso
	
		cTpDoc := oModel:GetValue( "G3Q_ITENS", "G3Q_TPDOC" )
		
		nLin += 10
		oPrint:Say(nLin, 50  ,STR0012	 , oFont10n) //"Descrição:"
		oPrint:Say(nLin, 105 ,STR0013	 , oFont10) //"Aereo"
	
		For nX := 1 to oModel:GetModel( "G3T_ITENS" ):Length()
			oModel:GetModel( "G3T_ITENS" ):GoLine( nX )	
			
			nLin += 20
			oPrint:Say(nLin, 50  ,TipoDocumento(cTpDoc) , oFont10n) 
			oPrint:Say(nLin, 105 ,oModel:GetValue("G3R_ITENS","G3R_DOC")	 , oFont10)
		
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0017	 , oFont10n) //"Fornecedor: "
			oPrint:Say(nLin, 105 , AllTrim( POSICIONE("SA2",1, xFilial("SA2")+oModel:GetValue("G3R_ITENS","G3R_FORNEC")+oModel:GetValue("G3R_ITENS","G3R_LOJA"),'A2_NOME') ) , oFont10)
			
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0018	 , oFont10n) //"CNPJ: "
			oPrint:Say(nLin, 105 , TRANSFORM(POSICIONE("SA2",1, xFilial("SA2")+oModel:GetValue("G3R_ITENS","G3R_FORNEC")+oModel:GetValue("G3R_ITENS","G3R_LOJA"),'A2_CGC'), PesqPict('SA2','A2_CGC') ) , oFont10)
			
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0024	 , oFont10n) //"Produto:"
			oPrint:Say(nLin, 105 ,	AllTrim( oModel:GetValue("G3R_ITENS","G3R_PROD") ) + " / " + ;
										AllTrim( oModel:GetValue("G3R_ITENS","G3R_DESPRD") ) , oFont10)
		
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0053	 , oFont10n) //"Solicitante:"
			oPrint:Say(nLin, 105 ,oModel:GetValue("G3Q_ITENS","G3Q_NOMESO")	 , oFont10)	
			
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0071 , oFont10n) //"Doc. Solic.: "
			oPrint:Say(nLin, 105 ,oModel:GetValue("G4E_ITENS","G4E_DTSOLI")	 , oFont10)
			
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0072	 , oFont10n) //"Mot. Reembolso: "
			oPrint:Say(nLin, 120 ,POSICIONE("G8P",1, xFilial("G8P")+oModel:GetValue("G4E_ITENS","G4E_MOTREE"),'G8P_DESCR')	 , oFont10)
			
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0073	 , oFont10n) //"Tipo Ree. :"
			oPrint:Say(nLin, 105 ,IIF(oModel:GetValue("G4E_ITENS","G4E_TPREE")=='1',	STR0083,	STR0084)	 , oFont10)
			
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0074	 , oFont10n) //"Dest. Fin.: "
			oPrint:Say(nLin, 105 ,IIF(oModel:GetValue("G4E_ITENS","G4E_DESTFN")=='1',	STR0085,	STR0086)	 , oFont10)
			
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0075	 , oFont10n) //"Data Prev.: "
			oPrint:Say(nLin, 105 ,DToC(oModel:GetValue("G4E_ITENS","G4E_DTPREV"))	 , oFont10)
			
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0076	 , oFont10n) //"Data Cred.: "
			oPrint:Say(nLin, 105 ,DToC(oModel:GetValue("G4E_ITENS","G4E_DTCRED"))	 , oFont10)
				
			nLin += 10 
			oPrint:Say(nLin, 50  ,STR0077 	,oFont10n)    //'Tarifa Paga: '
			oPrint:Say(nLin, 105  ,TRANSFORM( oModel:GetValue("G4E_ITENS","G4E_TARPAG") , "@E 999,999,999.99"), oFont10)
					
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0078	, oFont10n)    //'Tar. Reemb.: '
			oPrint:Say(nLin, 105  ,TRANSFORM( oModel:GetValue("G4E_ITENS","G4E_TREEMB") , "@E 999,999,999.99"), oFont10)
						
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0079	, oFont10n)    //'Taxas Pagas.: '
			oPrint:Say(nLin, 105  ,TRANSFORM( oModel:GetValue("G4E_ITENS","G4E_TXPG") , "@E 999,999,999.99"), oFont10)
							
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0080	 , oFont10n)    //'Taxas Reemb.:'
			oPrint:Say(nLin, 105  ,TRANSFORM( oModel:GetValue("G4E_ITENS","G4E_TXREEM") , "@E 999,999,999.99"), oFont10)
								
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0081	, oFont10n)    //'Extras Pagos: '
			oPrint:Say(nLin, 105  ,TRANSFORM( oModel:GetValue("G4E_ITENS","G4E_EXTPG") , "@E 999,999,999.99"), oFont10)
					
			nLin += 10
			oPrint:Say(nLin, 50  ,STR0082	, oFont10n)    //'Extras reemb.: '
			oPrint:Say(nLin, 105  ,TRANSFORM( oModel:GetValue("G4E_ITENS","G4E_EXREEM") , "@E 999,999,999.99"), oFont10)
			
			ImprimEnt(@nLin,oModel,oPrint,oModel:GetValue("G3T_ITENS","G3T_CODPAX"))
			
		Next nX	
	
	EndIf	

Return
	
Static Function ImprimEnt(nLin,oModel,oPrint,cPax)
Local nAux := 0
Local oFont10 	:= TFont():New("Courier New",9,10,.T.,.F.,5,.T.,5,.T.,.F.)
Local oFont10n	:= TFont():New("Courier New",9,10,.T.,.T.,5,.T.,5,.T.,.F.)
Local cAliasEntA 	:= GetNextAlias()

	
BeginSQL Alias cAliasEntA

	SELECT		G4B.G4B_TITUL
				,G4B.G4B_ITEM
				,G4B.G4B_DESENT
	FROM		%Table:G4B% G4B
	WHERE		G4B.G4B_NUMID 	= %Exp:oModel:GetValue('G3R_ITENS','G3R_NUMID')%
	AND			G4B.G4B_IDITEM 	= %Exp:oModel:GetValue('G3R_ITENS','G3R_IDITEM')%
	AND			G4B.G4B_NUMSEQ 	= %Exp:oModel:GetValue('G3R_ITENS','G3R_NUMSEQ')%
	AND			G4B.G4B_CODPAX 	= %Exp:cPax%
	AND			G4B.G4B_FILIAL 	= %xFilial:G4B%
	AND			G4B.G4B_CONINU 	= ''
	AND			G4B.%NotDel%

EndSQL

(cAliasEntA)->(dbGoTop())

If (cAliasEntA)->(!Eof())
	While (cAliasEntA)->(!Eof())

		nLin += 10
		oPrint:Say(nLin, 50  ,STR0060	 , oFont10n) //"Entidade: "
		oPrint:Say(nLin, 105 ,(cAliasEntA)->G4B_TITUL + " | " + (cAliasEntA)->G4B_DESENT 	 , oFont10)	

		(cAliasEntA)->(DbSkip())
	EndDo
EndIf		


Return 	



/*/{Protheus.doc} PrinTitCli
(long_description)
@type function
@author osmar.junior
@since 17/10/2016
@version 1.0
@param oModel, objeto, (Descrição do parâmetro)
@param oPrint, objeto, (Descrição do parâmetro)
@param nTipo, numérico, (Descrição do parâmetro)
@param nLin, numérico, (Descrição do parâmetro)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/Static Function PrinTitCli(oModel,oPrint,nTipo,nLin)
Local oFont10 	:= TFont():New("Courier New",9,10,.T.,.F.,5,.T.,5,.T.,.F.)
Local oFont10n	:= TFont():New("Courier New",9,10,.T.,.T.,5,.T.,5,.T.,.F.)
Local nX := 0
Local aAreaSE1 := SE1->(GetArea())

	If oModel:GetValue( "G4CA_ITENS", "G4C_TPFOP" ) == '1' //Intermedição
	
		DbSelectArea("SE1")
		SE1->(DbsetOrder(1))
	
		nLin += 20
		oPrint:Say(nLin, 50  ,STR0094	 , oFont10n) //Títulos cliente:  Número      Prefixo Parcela Vencimento     Valor    Status
		
		For nX := 1 to oModel:GetModel( "G8E_ITENS" ):Length()
			oModel:GetModel( "G8E_ITENS" ):GoLine( nX )
			
			If SE1->(DbSeek(xFilial("SE1")+oModel:GetValue( "G8E_ITENS","G8E_PREFIX" )+oModel:GetValue( "G8E_ITENS","G8E_NUMFAT" )+oModel:GetValue( "G8E_ITENS","G8E_PARCEL" )+oModel:GetValue( "G8E_ITENS","G8E_TIPOTI" )))
				nLin += 10
				oPrint:Say(nLin, 135 , SE1->E1_NUM +'    '+ SE1->E1_PREFIXO+'       '+SE1->E1_PARCELA+'    '+ Alltrim(DTOC(SE1->E1_VENCREA))+'     '+ Alltrim(STR(SE1->E1_VALOR))+'      '+ StsTitulo(  SE1->E1_SALDO,SE1->E1_VALOR ) , oFont10)	
			
			Endif	
			
		Next nX
		
	EndIf
	
RestArea(aAreaSE1)

Return	

/*/{Protheus.doc} StsTitulo
(long_description)
@type function
@author osmar.junior
@since 17/10/2016
@version 1.0
@param nSaldo, numérico, (Descrição do parâmetro)
@param nValor, numérico, (Descrição do parâmetro)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/Static Function StsTitulo( nSaldo,nValor )
Local cRet:= ''

If nSaldo == 0
	cret := STR0091	//'Baixado'
ElseIf nSaldo == 	nValor
	cret := STR0092	//'Aberto'
ElseIf nSaldo >= 0.01
	cRet := STR0093	//'Baixado parcialmente'
EndIf	
 
Return cRet


/*/{Protheus.doc} PrintClien
(long_description)
@type function
@author osmar.junior
@since 17/10/2016
@version 1.0
@param oPrint, objeto, (Descrição do parâmetro)
@param nLin, numérico, (Descrição do parâmetro)
@return ${return}, ${return_description}
@example
(examples)
@see (links_or_references)
/*/Static Function PrintClien(oPrint,nLin)
Local oFont10 	:= TFont():New("Courier New",9,10,.T.,.F.,5,.T.,5,.T.,.F.)
Local oFont10n	:= TFont():New("Courier New",9,10,.T.,.T.,5,.T.,5,.T.,.F.)
Local nAux1		:= 50
Local nAux2		:= 0
Local cNome		:= AllTrim(SA1->A1_NOME) 
Local cCodCli		:= SA1->A1_COD
Local cLojaCli	:= SA1->A1_LOJA	

	If nLin > ( oPrint:nVertRes() / oPrint:nFactorVert ) - 160
		oPrint:StartPage()
		nLin := 20			 
	EndIf
	
	nLin += 20
	oPrint:Say(nLin, nAux1   ,cNome  		 	, oFont10)
 	
 	nAux1 += ( oPrint:GetTextWidth(cNome, oFont10 ) + 10 ) / oPrint:nFactorHor	
 	nAux2 += ( oPrint:GetTextWidth(cNome, oFont10 ) + 10 ) / oPrint:nFactorHor  	
 	oPrint:Say(nLin, nAux1 + nAux2  ,cCodCli , oFont10)	
 	 	
 	nAux2 += ( oPrint:GetTextWidth( cCodCli , oFont10 ) + 10 ) / oPrint:nFactorHor
 	oPrint:Say(nLin, nAux1 + nAux2 	,STR0087   	, oFont10n) //"Loja do Cliente:"
 	
 	nAux2 += ( oPrint:GetTextWidth( STR0087 , oFont10 ) + 10 ) / oPrint:nFactorHor
 	oPrint:Say(nLin, nAux1 + nAux2 ,cLojaCli	 , oFont10)	


Return


Static Function QuebPag(nLi,nLin,oPrint)
Local nVLi	:= nLi + 20

If nLin > ( oPrint:nVertRes() / oPrint:nFactorVert ) - nVLi 
	oPrint:EndPage()
	oPrint:StartPage()
	nLin := 40
Endif


Return nLi
