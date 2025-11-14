#INCLUDE "TURA039D.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"

/*/{Protheus.doc} TA039VerAc
Função para verificar e gerar o acerto de um item caso necessário
@type function
@author Anderson Toledo
@since 10/08/2016
@version 1.0
/*/
Function TA039VerAc( oModel )
	Local cTipoIt		:= ""                                                                                                
	Local cBkpFilAnt	:= cFilAnt
	Local lRet			:= .T.
	Local lPreAcerto	:= .F.
	Local nX			:= 0
	Local nY			:= 0
	Local oModelG3R 	:= nil
	Local oModelG48B	:= nil
	Local cMsgErro		:= ''
	Local nCont			:= 1 
	
	DEFAULT oModel := FwModelActive()
	
	oModelG3R 	:= oModel:GetModel( 'G3R_ITENS' )
	oModelG48B 	:= oModel:GetModel( 'G48B_ITENS' )
	
	If !Empty(oModelG3R:GetValue( 'G3R_MSFIL' ) )
		cFilAnt := oModelG3R:GetValue( 'G3R_MSFIL' ) 
		
			cTipoIt := oModel:GetValue( 'G6I_ITENS', 'G6I_TIPOIT' )
		
			Do Case
				Case cTipoIt == '0'
					lRet := TA039AcTp0( oModel ) //Cancelamento
				Case cTipoIt == '1'
					lRet := TA039AcTp1( oModel ) //Venda Mista
				Case cTipoIt == '2'
					lRet := TA039AcTp2( oModel ) //Venda de bilhete ( e-Ticket )
				Case cTipoIt == '3'
					lRet := TA039AcTp3( oModel ) //Reembolso
				Case cTipoIt == '4'
					lRet := TA039AcTp4( oModel ) //ADM
				Case cTipoIt == '5'
					lRet := TA039AcTp5( oModel ) //ACM
				Case cTipoIt == '7'
					lRet := TA039AcTp7( oModel ) //EMD
				Case cTipoIt == '9'
					lRet := TA039AcTp9( oModel ) //BSP
			End Case		
		
		cFilAnt := cBkpFilAnt
	Else
		cMsgErro := STR0013+CRLF	//'Bilhete/Loc com divergência ao gerar acerto.'
		cMsgErro += STR0014 + oModel:GetValue( 'G6J_MASTER', 'G6J_FILIAL' ) +' - '+ oModel:GetValue( 'G6J_MASTER', 'G6J_CONCIL' )+CRLF		//'Conciliação : '
		cMsgErro += STR0015 + oModel:GetValue( 'G6I_ITENS',  'G6I_FILIAL' ) +' - '+ oModel:GetValue( 'G6I_ITENS',  'G6I_FATURA' ) +' - '+ oModel:GetValue( 'G6I_ITENS', 'G6I_BILHET' ) + '/' + oModel:GetValue( 'G6I_ITENS', 'G6I_LOCALI' )+CRLF				//'Item Fatura : '
		cMsgErro += STR0016 + oModel:GetValue( 'G3R_ITENS',  'G3R_FILIAL' ) +' - '+ oModel:GetValue( 'G3R_ITENS',  'G3R_NUMID' )+'-'+ oModel:GetValue( 'G3R_ITENS', 'G3R_IDITEM' )+'-'+ oModel:GetValue( 'G3R_ITENS', 'G3R_NUMSEQ' )+' | '+ oModel:GetValue( 'G3R_ITENS', 'G3R_DOC' )+CRLF		//'Item Reserva: '
		cMsgErro += CRLF
		While !Empty(ProcName(nCont))			
			cMsgErro += ' > '+StrZero(nCont, 6)+' - '+ProcName(nCont)+' L: '+STR(ProcLine(nCont))+CRLF
			nCont++
		EndDo		
		lRet := .F.		
		AutoGRLog("")
		MostraErro("x")
		AutoGRLog(cMsgErro)
		MostraErro()
	EndIf
	

		
Return lRet


/*/{Protheus.doc} TA039AcTp1
Função para geração do acerto do tipo 1 - Venda Mista
@type function
@author Anderson Toledo
@since 10/08/2016
@version 1.0
/*/
Static Function TA039AcTp1( oModel ) //Venda Mista
Return TA039AcTp2( oModel )

/*/{Protheus.doc} TA039AcTp2
Função para geração do acerto do tipo 2 - Venda de bilhete ( e-Ticket) 
@type function
@author Anderson Toledo
@since 10/08/2016
@version 1.0
/*/
Static Function TA039AcTp2( oModel ) //Venda de bilhete ( e-Ticket )
	Local aCopyValues		:= {}
	Local cSeqG3R			:= {}
	Local cSeqOrig		:= oModel:GetValue( 'G3R_ITENS', 'G3R_NUMSEQ' )
	Local cMoeda		:= ''
	Local cTpFopG3R		:= ''
	Local lRet 			:= .T.
	Local nX				:= 0
	
	Local oModelG44 		:= oModel:GetModel( 'G44_ITENS' )	//Tarifas
	Local oModelG46 		:= oModel:GetModel( 'G46_ITENS' )	//Taxas
	Local oModelG47		:= oModel:GetModel( 'G47_ITENS' )	//Extras
	Local oModelG48A		:= oModel:GetModel( 'G48A_ITENS' ) //Acordos clientes
	Local oModelG48B		:= oModel:GetModel( 'G48B_ITENS' ) //Acordos Fornecedor

	cTpFopG3R := T39TpFop( oModel )
	cMoeda	  := T39TpMoeda( oModel )
			
		//Item da Fatura Tipo FOP: Intermediação e Documento de Reserva Tipo FOP: Cartão Cliente	
		If oModel:GetValue( 'G6I_ITENS', 'G6I_TPFOP' ) == '1' .And. cTpFopG3R == '2'
			//Neste caso é necessário gerar um item Faturado para pagamento ao fornecedor e cobrança ao cliente. 
			//Porém, como não é possível saber o FOP de Intermediação que será utilizada o sistema apenas apontará a divergência 
			//da FOP e não gerará acerto automaticamente.
			oModel:SetValue( 'G6I_ITENS', 'G6I_DIVFOP', '1' )
			
		//Item da Fatura Tipo FOP: Intermediação e Documento de Reserva Tipo FOP: Cartão Agência
		ElseIf oModel:GetValue( 'G6I_ITENS', 'G6I_TPFOP' ) == '1' .And. cTpFopG3R == '3'
			//Neste caso é necessário gerar um item Faturado para pagamento ao fornecedor da fatura apenas, pois possivelmente 
			//o cliente já tenha sido cobrado. Porém, no item original o sistema gerou uma pendência de pagamento à administradora 
			//do cartão e esta pendência deve ser estornada. Portanto, o sistema apontará a divergência da FOP mas não irá gerar 
			//acerto automaticamente.
			oModel:SetValue( 'G6I_ITENS', 'G6I_DIVFOP', '1' )
		
		//Item da Fatura Tipo FOP: Cartão e Documento de Reserva Tipo FOP: Intermediação
		ElseIf oModel:GetValue( 'G6I_ITENS', 'G6I_TPFOP' ) == '2' .And. cTpFopG3R == '1'
			//Neste caso é necessário gerar um item Faturado de valor inverso de Tarifa, Taxas e Extras para compensar com o original 
			//e igualar o valor liquido da Fatura do fornecedor. No entanto, o sistema não consegue identificar se foi uma compra no cartão 
			//da agência e faturado ao cliente ou se foi cobrado diretamente no cartão do cliente, por isso não é possível gerar 
			//acerto ao cliente. Assim, o sistema apontará a divergência da FOP mas não irá gerar acerto automaticamente
			oModel:SetValue( 'G6I_ITENS', 'G6I_DIVFOP', '1' )

		//Item da Fatura com MOEDA diferente do Documento de Reserva
		ElseIf oModel:GetValue( 'G6I_ITENS', 'G6I_MOEDA' ) <> cMoeda 
			// O sistema apontará a divergência de MOEDA mas não irá gerar acerto automaticamente
			oModel:SetValue( 'G6I_ITENS', 'G6I_DIVFOP', '2' )
			
		//FOP Desconhecida
		ElseIf oModel:GetValue( 'G6I_ITENS', 'G6I_TPFOP' ) == '0'
			oModel:SetValue( 'G6I_ITENS', 'G6I_DIVFOP', '1' )
			
		Else
				lRet := T39GerAcer( oModel )
			
		EndIf
		
Return lRet

/*/{Protheus.doc} TA039AcTp3
Função para geração do acerto do tipo 3 - Reembolso
@type function
@author Anderson Toledo
@since 10/08/2016
@version 1.0
/*/
Static Function TA039AcTp3( oModel ) //Reembolso
Return TA039AcTp2( oModel ) 

/*/{Protheus.doc} TA039AcTp4
Função para geração do acerto do tipo 4 - ADM
@type function
@author Anderson Toledo
@since 10/08/2016
@version 1.0
/*/
Static Function TA039AcTp4( oModel ) //ADM
Return TA039AcTp2( oModel ) 

/*/{Protheus.doc} TA039AcTp5
Função para geração do acerto do tipo  - ACM
@type function
@author Anderson Toledo
@since 10/08/2016
@version 1.0
/*/
Static Function TA039AcTp5( oModel ) //ACM
Return TA039AcTp2( oModel ) 

/*/{Protheus.doc} TA039AcTp7
Função para geração do acerto do tipo 7 - EMD 
@type function
@author Anderson Toledo
@since 10/08/2016
@version 1.0
/*/
Static Function TA039AcTp7( oModel ) //EMD
Return TA039AcTp2( oModel ) 


/*/{Protheus.doc} TA039AcTp9 
Função para geração do acerto do tipo 9 BSP 
@type function
@author Anderson Toledo
@since 10/08/2016
@version 1.0
/*/
Static Function TA039AcTp9( oModel ) //BSP
Return TA039AcTp2( oModel ) 

/*/{Protheus.doc} TA039AcTp0
Função para geração do acerto do tipo 0 - Cancelamento 
@type function
@author Anderson Toledo
@since 10/08/2016
@version 1.0
/*/
Static Function TA039AcTp0( oModel )
	Local aCopyValues		:= {}
	Local cSeqG3R			:= {}
	Local cSeqOrig		:= oModel:GetValue( 'G3R_ITENS', 'G3R_NUMSEQ' )
	Local lRet 			:= .T.
	Local nX				:= 0
	
	Local oModelG44 		:= oModel:GetModel( 'G44_ITENS' )	//Tarifas
	Local oModelG46 		:= oModel:GetModel( 'G46_ITENS' )	//Taxas
	Local oModelG47		:= oModel:GetModel( 'G47_ITENS' )	//Extras
	Local oModelG48A		:= oModel:GetModel( 'G48A_ITENS' ) //Acordos clientes
	Local oModelG48B		:= oModel:GetModel( 'G48B_ITENS' ) //Acordos Fornecedor

	
	If oModel:GetValue( 'G3R_ITENS', 'G3R_STATUS' ) == '1' //DR Pendente
		T39OpenMdl( oModel, 'G3R_ITENS', .T. )
		
		aCopyValues	:=	TURxGetVls( 'G3R_ITENS', .T., {'G4CA_ITENS', 'G4CB_ITENS'}, {}, oModel )
							
		If TURxSetVs( aCopyValues, {}, oModel )

			cSeqG3R := TA042MaxSq( oModel )
			TA042SetRec( 'G3R_ITENS', {{'_NUMSEQ',cSeqG3R}}, , .F.  )
			
			oModel:LoadValue( 'G6I_ITENS', 'G6I_DIVERG','1')	//Sim
			oModel:LoadValue( 'G6I_ITENS', 'G6I_ACERTO','1') 	//Sim
			oModel:LoadValue( 'G6I_ITENS', 'G6I_CODDIV',STR0001) //"Status"		
			
			
			oModel:SetValue( 'G3R_ITENS', 'G3R_SEQACR', cSeqOrig )
			oModel:SetValue( 'G3Q_ITENS', 'G3Q_ATUIF' , '2' ) 		//Atualiza IF (1=Apenas Cliente;2=Cliente e Fornecedor)			
			oModel:SetValue( 'G3Q_ITENS', 'G3Q_ACERTO', '1' ) 		//Sim	
			oModel:SetValue( 'G3R_ITENS', 'G3R_ACERTO', '1' ) 		//Sim
			oModel:SetValue( 'G3R_ITENS', 'G3R_ACRAUT', '1' )  		//Sim
			oModel:SetValue( 'G3R_ITENS', 'G3R_STATUS', '1' )		//Em Aberto	
			
			//Todos os valores serão recalculados
			oModel:SetValue( "G3R_ITENS", "G3R_VLFIM",	0 ) 
			oModel:SetValue( "G3R_ITENS", "G3R_TOTREC",	0 )
			oModel:SetValue( "G3R_ITENS", "G3R_TARIFA",	0 )
			oModel:SetValue( "G3R_ITENS", "G3R_TAXA",		0 )  
			oModel:SetValue( "G3R_ITENS", "G3R_EXTRAS",	0 )
			oModel:SetValue( "G3R_ITENS", "G3R_VLRIMP",	0 )
			oModel:SetValue( "G3R_ITENS", "G3R_TXREE",	0 ) 
			oModel:SetValue( "G3R_ITENS", "G3R_VLRSER",	0 )
			oModel:SetValue( "G3R_ITENS", "G3R_TAXADU",	0 )
			oModel:SetValue( "G3R_ITENS", "G3R_TXFORN",	0 )
			oModel:SetValue( "G3R_ITENS", "G3R_VLCOMI",	0 )
			oModel:SetValue( "G3R_ITENS", "G3R_VLINCE",	0 )	
			
			
			//
			//Tarifa, Taxa, Extras e impostos terão o valor invertido. 
			//
			
			For nX := 1 to oModelG44:Length()
	
				oModelG44:GoLine( nX )	
	
				If oModelG44:GetValue( 'G44_TARBAS' ) <> 0                        	
				 	oModelG44:SetValue( 'G44_TARBAS', oModelG44:GetValue( 'G44_TARBAS' ) * -1 )
				EndIf
						
			Next
			
			For nX := 1 to oModelG46:Length()
	
				oModelG46:GoLine( nX )	
	
				If oModelG46:GetValue( 'G46_VLBASE' ) <> 0                        	
				 	oModelG46:SetValue( 'G46_VLBASE', oModelG46:GetValue( 'G46_VLBASE' ) * -1 )
				EndIf
						
			Next
			

			For nX := 1 to oModelG47:Length()
	
				oModelG47:GoLine( nX )	
	
				If oModelG47:GetValue( 'G47_VLUNIT' ) <> 0                        	
				 	oModelG47:SetValue( 'G47_VLUNIT', oModelG47:GetValue( 'G47_VLUNIT' ) * -1 )
				EndIf
						
			Next

			For nX := 1 to oModelG48A:Length()
				oModelG48A:GoLine( nX )	

					If oModelG48A:GetValue( 'G48_TPVLR' ) == '2' //Valor Fixo
						oModelG48A:LoadValue( 'G48_VLACD', oModelG48A:GetValue( 'G48_VLACD' ) * -1  )
					EndIf
						
			Next

			For nX := 1 to oModelG48B:Length()
				oModelG48B:GoLine( nX )

					If oModelG48B:GetValue( 'G48_TPVLR' ) == '2' //Valor Fixo
						oModelG48B:LoadValue( 'G48_VLACD', oModelG48B:GetValue( 'G48_VLACD' ) * -1  )
					EndIf
						
			Next
			
			T34CalcAco( , , "2", "0", .T.)
			T34CalcAco( , , "1", "0", .T.)

			//Refaz os itens financeiros
			oModel:GetModel("G48A_ITENS"):GoLine(1)
			oModel:GetModel("G48B_ITENS"):GoLine(1)

			Tur34ItFin(oModel,;
						'3',;
						.T.,;
						'3')

					
			TA039StG48()

			//Atualiza Demonstrativo Financeiro
			T34AtuDmFi( oModel, .F. )
			
		Else
			lRet := .F.
			
		EndIf
		
	EndIf
	
Return lRet

/*/{Protheus.doc} TA039AcCan
Função para geração do acerto de cancelamento 
@type function
@author Anderson Toledo
@since 10/08/2016
@version 1.0
/*/
Static Function TA039AcCan( oModel )
	Local aCopyValues		:= {}
	Local cSeqG3R			:= {}
	Local cSeqOrig			:= oModel:GetValue( 'G3R_ITENS', 'G3R_NUMSEQ' )
	Local lRet 				:= .T.
	Local nX				:= 0
	
	Local nTaxa				:= 0
	Local nTaxaDU			:= 0
	Local nComissao			:= 0
	Local nIncentivo		:= 0
	
	Local oModelG46 		:= oModel:GetModel( 'G46_ITENS' )	//Taxas
	Local oModelG48B		:= oModel:GetModel( 'G48B_ITENS' ) //Acordos Fornecedor
	
	
	T39CalVlDR( oModel, , @nTaxa, @nTaxaDU, @nComissao, @nIncentivo )
	
	T39OpenMdl( oModel, 'G3R_ITENS', .T. )
		
	aCopyValues	:=	TURxGetVls( 'G3R_ITENS', .T., {}, {}, oModel )
							
	If TURxSetVs( aCopyValues, {}, oModel )
		oModel:LoadValue( 'G6I_ITENS', 'G6I_ACERTO','1')

		cSeqG3R := TA042MaxSq( oModel )
		TA042SetRec( 'G3R_ITENS', {{'_NUMSEQ',cSeqG3R}}, , .F.  )
			
		oModel:LoadValue( 'G3R_ITENS', 'G3R_SEQACR', cSeqOrig )
		oModel:LoadValue( 'G3Q_ITENS', 'G3Q_ATUIF' , '2' ) 		//Atualiza IF (1=Apenas Cliente;2=Cliente e Fornecedor)			
		oModel:LoadValue( 'G3Q_ITENS', 'G3Q_ACERTO', '1' ) 		//Sim	
		oModel:LoadValue( 'G3Q_ITENS', 'G3Q_EMISS' , dDataBase )
		oModel:LoadValue( 'G3R_ITENS', 'G3R_ACERTO', '1' ) 		//Sim
		oModel:LoadValue( 'G3R_ITENS', 'G3R_ACRAUT', '1' )  		//Sim
		oModel:LoadValue( 'G3R_ITENS', 'G3R_STATUS', '1' )		//Em Aberto	
		oModel:LoadValue( 'G3R_ITENS', 'G3R_EMISS' , dDataBase )
					
		//Todos os valores serão recalculados
		oModel:SetValue( "G3R_ITENS", "G3R_VLFIM",	0 ) 
		oModel:SetValue( "G3R_ITENS", "G3R_TOTREC",	0 )
		oModel:SetValue( "G3R_ITENS", "G3R_TARIFA",	0 )
		oModel:SetValue( "G3R_ITENS", "G3R_TAXA",		0 )  
		oModel:SetValue( "G3R_ITENS", "G3R_EXTRAS",	0 )
		oModel:SetValue( "G3R_ITENS", "G3R_VLRIMP",	0 )
		oModel:SetValue( "G3R_ITENS", "G3R_TXREE",	0 ) 
		oModel:SetValue( "G3R_ITENS", "G3R_VLRSER",	0 )
		oModel:SetValue( "G3R_ITENS", "G3R_TAXADU",	0 )
		oModel:SetValue( "G3R_ITENS", "G3R_TXFORN",	0 )
		oModel:SetValue( "G3R_ITENS", "G3R_VLCOMI",	0 )
		oModel:SetValue( "G3R_ITENS", "G3R_VLINCE",	0 )	
					
					
		oModelG46:DelAllLine()	
	
		If nTaxa > 0
			If oModelG46:Length() < oModelG46:AddLine()				
				oModelG46:LoadValue( 'G46_SEQTAX', StrZero( 1, TamSX3('G46_SEQTAX')[1] ) )
				oModelG46:SetValue( 'G46_EMISS', dDataBase )
				oModelG46:SetValue( 'G46_CODTX', SuperGetMV('MV_TURACTX') )
				oModelG46:SetValue( 'G46_VLBASE', nTaxa )
			Else
				FwAlertWarning(STR0002,STR0003) 	//Atenção###Erro ao gerar acerto - TAXA 
				lRet := .F.	
			EndIf 
		EndIf	
		
		oModelG48B:DelAllLine()
		
		If lRet .And. nTaxaDU > 0 		
			
			If oModelG48B:Length() < oModelG48B:AddLine()	
				oModelG48B:LoadValue( 'G48_APLICA', StrZero( oModelG48B:Length(.T.), TamSX3('G48_APLICA')[1] ) )
				oModelG48B:SetValue( 'G48_CODACD', SuperGetMV('MV_TURACDU') )
				oModelG48B:SetValue( 'G48_VLACD'	, nTaxaDU )
			Else
				FwAlertWarning(STR0002,STR0004) 	//Atenção###Erro ao gerar acerto - TAXA DU
				lRet := .F.		
			EndIf	
			
		EndIf
		
		If lRet .And. nComissao > 0

			If oModelG48B:Length() < oModelG48B:AddLine()	
				oModelG48B:LoadValue( 'G48_APLICA', StrZero( oModelG48B:Length(.T.), TamSX3('G48_APLICA')[1] ) )
				oModelG48B:SetValue( 'G48_CODACD', SuperGetMV('MV_TURACCM') )
				oModelG48B:SetValue( 'G48_VLACD', nComissao )
			Else
					FwAlertWarning(STR0002,STR0005) 	//Atenção###Erro ao gerar acerto - COMISSÃO
				lRet := .F.		
			EndIf	
		
		EndIf
		
		If lRet .And. nIncentivo > 0
		
			If oModelG48B:Length() < oModelG48B:AddLine()	
				oModelG48B:LoadValue( 'G48_APLICA', StrZero( oModelG48B:Length(.T.), TamSX3('G48_APLICA')[1] ) )
				oModelG48B:SetValue( 'G48_CODACD', SuperGetMV('MV_TURACIN') )
				oModelG48B:SetValue( 'G48_VLACD', nIncentivo )
			Else
				FwAlertWarning(STR0002,STR0006) 	//Atenção###Erro ao gerar acerto - INCENTIVO
				lRet := .F.		
			EndIf	
			
		EndIf
		
		If lRet
			oModel:GetModel("G48B_ITENS"):GoLine(1)
			Tur34ItFin(oModel,'3',.T.,'3')
						
			TA039StG48()

			//Atualiza Demonstrativo Financeiro
			T34AtuDmFi( oModel, .F. )
		EndIf
			
	Else
		lRet := .F.
			
	EndIf
	
Return lRet


/*/{Protheus.doc} T39OpenMdl
Função para retirar restrições do modelo quanto a inclusão, alteração e exclusão de linhas
@type function
@author Anderson Toledo
@since 10/08/2016
@version 1.0
/*/
Function T39OpenMdl( oModel, cIdModel, lSubModels )
	Local aDependency 	:= oModel:GetDependency( cIdModel )
	Local nX	:= 0
	Local oModelAux		:= oModel:GetModel( cIdModel )
	
	If oModelAux:ClassName() == "FWFORMGRID"
		oModelAux:SetNoInsertLine( .F. )
		oModelAux:SetNoUpdateLine( .F. )
		oModelAux:SetNoDeleteLine( .F. )
	EndIf
	
	If lSubModels
		For nX := 1 to len( aDependency )
			T39OpenMdl( oModel, aDependency[nX][2], lSubModels )
		Next
	EndIf
	
Return


/*/{Protheus.doc} T39CalVlDR
Função para calculo do valor do documentos de reservas associados
@type function
@author Anderson Toledo
@since 10/08/2016
@version 1.0
/*/
Static Function T39CalVlDR( oModel, nTarifa, nTaxa, nTaxaDU, nComissao, nIncentivo, nMultaRee, nTaxForn )
	Local aLines		:= {}
	Local nX 			:= 0
	Local nY			:= 0
	Local oModelG3R		:= nil
	Local oModelG3Q		:= nil
	Local oModelG48B		:= nil
	Local oModelG48A		:= nil

	DEFAULT oModel 	:= FwModelActive()
	DEFAULT nTarifa	:= 0
	DEFAULT nTaxa		:= 0
	DEFAULT nTaxaDU	:= 0
	DEFAULT nComissao	:= 0
	DEFAULT nIncentivo 	:= 0
	DEFAULT nMultaRee := 0
	DEFAULT nTaxForn		:= 0

	aLines := FwSaveRows( oModel )

	oModelG3R 		:= oModel:GetModel( 'G3R_ITENS' )
	oModelG3Q 		:= oModel:GetModel( 'G3Q_ITENS' )
	oModelG48B 	:= oModel:GetModel( 'G48B_ITENS' )
	oModelG48A 	:= oModel:GetModel( 'G48A_ITENS' )

	For nX := 1 to oModelG3R:Length()
		oModelG3R:GoLine( nX )

		If oModelG3Q:GetValue( 'G3Q_CANFOP' ) == '1' //IV Cancelado Alteração FOP
			Loop
		ElseIf oModelG3R:GetValue( 'G3R_STATUS' ) = '4' //DR Cancelado	
			Loop
		EndIf

		If !( oModelG3R:IsDeleted() )
			nTarifa	+= oModelG3R:GetValue( 'G3R_TARIFA' )
			nTaxa		+= oModelG3R:GetValue( 'G3R_TAXA' ) + oModelG3R:GetValue( 'G3R_EXTRAS' )
			nMultaRee 	+= oModelG3R:GetValue( 'G3R_TXREE' )
			
			For nY := 1 to oModelG48B:Length()
				oModelG48B:GoLine( nY )
				If !( oModelG48B:IsDeleted() ) .And. oModelG48B:GetValue("G48_STATUS") == '1' .And. oModelG48B:GetValue("G48_COMSER") == '1'
					Do Case 
						Case oModelG48B:GetValue("G48_CLASS") == 'F01'
							nComissao += IIf(oModelG48B:GetValue("G48_TPACD") = '1',oModelG48B:GetValue("G48_VLACD"),oModelG48B:GetValue("G48_VLACD")*-1)
						Case oModelG48B:GetValue("G48_CLASS") == 'F02'
							nIncentivo += IIf(oModelG48B:GetValue("G48_TPACD") = '1',oModelG48B:GetValue("G48_VLACD"),oModelG48B:GetValue("G48_VLACD")*-1)
						Case oModelG48B:GetValue("G48_CLASS") == 'F03'
							nTaxForn += IIf(oModelG48B:GetValue("G48_TPACD") = '1',oModelG48B:GetValue("G48_VLACD")*-1,oModelG48B:GetValue("G48_VLACD"))
					EndCase
				EndIf
			Next
			
			For nY := 1 to oModelG48A:Length()
				oModelG48A:GoLine( nY )
				If !( oModelG48A:IsDeleted() ) .And. oModelG48A:GetValue("G48_STATUS") == '1' .And. oModelG48A:GetValue("G48_COMSER") == '1'
					If oModelG48A:GetValue("G48_CLASS") == 'C11'
						nTaxaDU += IIf(oModelG48A:GetValue("G48_TPACD") = '1',oModelG48A:GetValue("G48_VLACD"),oModelG48A:GetValue("G48_VLACD")*-1)
					EndIf
				EndIf
			Next

		EndIf

	Next

	FwRestRows( aLines )

Return


/*/{Protheus.doc} T39TpFop
Função para verificar o tipo de FOP do documento de reserva
@type function
@author Anderson Toledo
@since 10/08/2016
/*/
Static Function T39TpFop( oModel )
	Local cTpFOP		:= '0'
	Local nX			:= 0
	Local nY			:= 0
	Local oModelG3R		:= oModel:GetModel( 'G3R_ITENS' )
	Local oModelG3Q		:= oModel:GetModel( 'G3Q_ITENS' )
	Local oModelG9KB	:= oModel:GetModel( 'G9KB_ITENS' )
	

	//"0" - Indefinido
	//"1" - Intermediação
	//"2" - Cartão Cliente
	//"3" - Cartão Agência 

	//Como gera G9K para acordos e outro para o item da venda, precisa varrer a G9K e ver quem tem Percentual diferente de Zero, pois é assim é parcela da FOP
	//se achar um como cartão agência é Cartão Agencia. Se achar como Faturado é Faturado, 
	//Cartão Cliente = G9K_CLIFOR = 2- Fornecedor, G9K_TIPOFOP = 3 - Pag. Direto, G9K_MODO = 5 Cartão Cliente
	//Cartão Agencia =  G9K_CLIFOR = 2- Fornecedor, G9K_TIPOFOP = 1 - Intermediação, G9K_MODO = 4 Cartão Agencia
	//Faturado =  G9K_CLIFOR = 2- Fornecedor, G9K_TIPOFOP = 1 - Intermediação, G9K_MODO = 1 Fatura
	
	For nY := 1 to oModelG3R:Length()
		oModelG3R:GoLine( nY ) 
	
		If oModelG3Q:GetValue( 'G3Q_CANFOP' ) <> '1'
			For nX := 1 to oModelG9KB:Length()
				oModelG9KB:GoLine( nX )
			
				If !( oModelG9KB:IsDeleted() ) .And. oModelG9KB:GetValue('G9K_VLPERC') <> 0 
					If 	oModelG9KB:GetValue('G9K_TPFOP') == '1' .And. oModelG9KB:GetValue('G9K_MODO') == '1'
						cTpFOP := '1' //Intermediação
						Exit
					ElseIf oModelG9KB:GetValue('G9K_TPFOP') == '3' .And. oModelG9KB:GetValue('G9K_MODO') == '5'
						cTpFOP := '2' //Cartão Cliente
						Exit
					ElseIf 	oModelG9KB:GetValue('G9K_TPFOP') == '1' .And. oModelG9KB:GetValue('G9K_MODO') == '4'
						cTpFOP := '3' //Cartão Agência
						Exit
					EndIf	
				EndIf
				
			Next

			Exit
		EndIf		

	Next
	
Return cTpFOP

Static Function T39TpMoeda( oModel )
	Local aLines	:= FwSaveRows( oModel )
	Local cMoeda 	:= ''
	Local nX		:= 0
	Local oMdlG3Q := oModel:GetModel( 'G3Q_ITENS' )
	Local oMdlG3R := oModel:GetModel( 'G3R_ITENS' )
	
	For nX := 1 To oMdlG3R:Length() 
		
		oMdlG3R:GoLine( nX )
		If oMdlG3Q:GetValue( 'G3Q_CANFOP' ) == '0' .Or. oMdlG3Q:GetValue( 'G3Q_CANFOP' ) == '1'
 			cMoeda := oMdlG3R:GetValue( 'G3R_MOEDA' )
		EndIf
		
	Next
	
	FwRestRows( aLines )
	
Return cMoeda

/*/{Protheus.doc} T39Diverg
Função para verificar a divergência entre o item da fatura e os documentos de reservas associados
@type function
@author anderson.toledo
@since 10/08/2016
@version 1.0
/*/
Static Function T39Diverg( oModel, lDivergente, nTarifa, nTaxa, nTaxaDU, nComissao, nIncentivo, nMultaRee, nTaxForn )
	Local cCampos	:= ''
	
	Local oModelG6I		:= oModel:GetModel( 'G6I_ITENS' )	//Itens da fatura
	Local lReembolso	:= oModelG6I:GetValue( 'G6I_TIPOIT' ) == '3'
	Local nDuFatura		:= 0
	
	DEFAULT lDivergente 	:= .F.		
	DEFAULT nTarifa		:= 0
	DEFAULT nTaxa			:= 0
	DEFAULT nTaxaDU		:= 0
	DEFAULT nComissao		:= 0
	DEFAULT nIncentivo	:= 0
	DEFAULT nMultaRee		:= 0
	DEFAULT nTaxForn		:= 0
	
	cCampos := AllTrim( oModelG6I:GetValue('G6I_CODDIV') ) 
	
	T39CalVlDR( oModel, @nTarifa, @nTaxa, @nTaxaDU, @nComissao, @nIncentivo, @nMultaRee, @nTaxForn )

	If oModelG6I:GetValue( 'G6I_TARIFA' ) <> nTarifa
		cCampos += IIf(!Empty(cCampos),'; G6I_TARIFA','G6I_TARIFA')
		
		If nTarifa >= 0 .Or. lReembolso
			nTarifa := oModelG6I:GetValue( 'G6I_TARIFA' ) - nTarifa 
		Else
			nTarifa := nTarifa - oModelG6I:GetValue( 'G6I_TARIFA' )
		EndIf

	Else
		nTarifa := 0	
	EndIf

	If oModelG6I:GetValue( 'G6I_TAXAS' ) <> nTaxa
		cCampos += IIf(!Empty(cCampos),'; G6I_TAXAS','G6I_TAXAS') 

		If nTaxa >= 0 .Or. lReembolso
			nTaxa := oModelG6I:GetValue( 'G6I_TAXAS' ) - nTaxa  
		Else
			nTaxa := nTaxa - oModelG6I:GetValue( 'G6I_TAXAS' )		 
		EndIf

	Else
		nTaxa := 0	
	EndIf

	If oModelG6I:GetValue( 'G6I_TXREE' ) <> nMultaRee
		cCampos += IIf(!Empty(cCampos),'; G6I_TXREE','G6I_TXREE')

		If nMultaRee >= 0 .Or. lReembolso
			nMultaRee := oModelG6I:GetValue( 'G6I_TXREE' ) - nMultaRee
		Else
			nMultaRee := nMultaRee - oModelG6I:GetValue( 'G6I_TXREE' )
		EndIf

	Else
		nMultaRee := 0	
	EndIf
	
	//------------------------------------------------------------------------------------------------------
	//Na G3R, quando é reembolso os campos G3R_TAXADU, G3R_TXFORN, G3R_VLCOMI, G3R_VLINCE são negativos
	//então é necessário converter a G6I antes da comparação de divergência de valores
	//------------------------------------------------------------------------------------------------------
	nDuFatura := TUR34ROUND(oModelG6I:GetValue( 'G6I_TAXADU' ) * oModel:GetValue("G3R_ITENS","G3R_TXCAMB") / oModel:GetValue("G3Q_ITENS","G3Q_TXCAMB"),'G48_VLACD')

	If (nDuFatura <> nTaxaDU)
	
		If nTaxaDU >= 0 .Or. lReembolso
			If lReembolso
				nTaxaDU := (nDuFatura * -1) - nTaxaDU
			Else
				nTaxaDU := nDuFatura - nTaxaDU
			EndIf	
		Else
			nTaxaDU := nTaxaDU - nDuFatura
		EndIf
		
		If nTaxaDU <> 0
			cCampos += IIf(!Empty(cCampos),'; G6I_TAXADU','G6I_TAXADU')
		EndIf	
		
	Else
		nTaxaDU := 0	
	EndIf

	If oModelG6I:GetValue( 'G6I_VLRCOM' ) <> nComissao
		
		If nComissao >= 0 .Or. lReembolso
			If lReembolso
				nComissao := (oModelG6I:GetValue( 'G6I_VLRCOM' ) * -1) - nComissao
			Else
				nComissao := oModelG6I:GetValue( 'G6I_VLRCOM' ) - nComissao
			EndIf	
		Else
			nComissao := nComissao - oModelG6I:GetValue( 'G6I_VLRCOM' )
		EndIf
		 
		If nComissao <> 0
			cCampos += IIf(!Empty(cCampos),'; G6I_VLRCOM','G6I_VLRCOM')
		EndIf
	
	Else
		nComissao := 0	
	EndIf

	If oModelG6I:GetValue( 'G6I_VLRINC' ) <> nIncentivo
		
		If nIncentivo >= 0 .Or. lReembolso 
			If lReembolso
				nIncentivo := (oModelG6I:GetValue( 'G6I_VLRINC' ) * -1) - nIncentivo
			Else
				nIncentivo := oModelG6I:GetValue( 'G6I_VLRINC' ) - nIncentivo
			EndIf	
		Else
			nIncentivo := nIncentivo - oModelG6I:GetValue( 'G6I_VLRINC' )
		EndIf
		
		If nIncentivo <> 0
			cCampos += IIf(!Empty(cCampos),'; G6I_VLRINC','G6I_VLRINC')
		EndIf
		
	Else
		nIncentivo := 0	
	EndIf
	
	If oModelG6I:GetValue( 'G6I_TXCCDU' ) <> nTaxForn
		If nTaxForn >= 0 .Or. lReembolso
			If lReembolso
				nTaxForn := (oModelG6I:GetValue( 'G6I_TXCCDU' ) * -1) - nTaxForn
			Else
				nTaxForn := oModelG6I:GetValue( 'G6I_TXCCDU' ) - nTaxForn
			EndIf	
		Else
			nTaxForn := nTaxForn - oModelG6I:GetValue( 'G6I_TXCCDU' )
		EndIf

		If nTaxForn <> 0
			cCampos += IIf(!Empty(cCampos),'; G6I_TXCCDU','G6I_TXCCDU')
		EndIf

	Else
		nTaxForn := 0

	EndIf

	If ( !Empty(cCampos) )
	
		oModelG6I:LoadValue('G6I_DIVERG','1')	//Sim
		oModelG6I:LoadValue('G6I_CODDIV', SubStr(cCampos, 1, TamSX3('G6I_CODDIV')[1]) )		
		oModel:LoadValue('G3R_ITENS' ,'G3R_DIVERG','1')	
		oModel:LoadValue('G6J_MASTER','G6J_DIVERG','1')		

		lDivergente := .T.		

	Else
		oModelG6I:LoadValue('G6I_DIVERG','2')	//Não
		oModelG6I:LoadValue('G6I_CODDIV','')
		oModel:LoadValue('G3R_ITENS' ,'G3R_DIVERG','2')
		oModel:LoadValue('G6J_MASTER','G6J_DIVERG','2')	

		lDivergente := .F.

	Endif

Return .T.


/*/{Protheus.doc} T39GerAcer
Função para geração do item de acerto
@type function
@author Anderson Toledo
@since 10/08/2016
@version 1.0
/*/
Static Function T39GerAcer( oModel  )
	Local aCopyValues		:= {}
	Local aValuesG44		:= {}
	Local aValuesG4E		:= {}
	Local cSeqG3R			:= {}
	Local cSeqOrig			:= oModel:GetValue( 'G3R_ITENS', 'G3R_NUMSEQ' )
	Local lRet 				:= .T.
	Local lDivergente		:= .F.
	Local lReembolso		:= oModel:GetValue( 'G3R_ITENS', 'G3R_OPERAC' ) == '2'
	Local lExistFunc		:= Findfunction('U_TURNAT')
	Local nX				:= 0
	
	Local nTarifa			:= 0
	Local nTaxa			:= 0
	Local nTaxaDU			:= 0
	Local nComissao		:= 0
	Local nIncentivo		:= 0
	Local nTaxReemb		:= 0
	Local nTaxForn		:= 0
	
	Local cNatureza		:= ""
	Local cG44BasTar		:= ""
	Local cG44TPTAR		:= ""
	Local cG4EDTSOLI		:= ""
	Local cG4EBasTar		:= ""

	Local oModelG3R		:= oModel:GetModel( 'G3R_ITENS' )	//Documento de reserva
	Local oModelG3Q		:= oModel:GetModel( 'G3Q_ITENS' )	//Item de venda
	Local oModelG44 	:= oModel:GetModel( 'G44_ITENS' )	//Tarifas
	Local oModelG46 	:= oModel:GetModel( 'G46_ITENS' )	//Taxas
	Local oModelG47		:= oModel:GetModel( 'G47_ITENS' )	//Extras
	Local oModelG4E 	:= oModel:GetModel( 'G4E_ITENS' )	//Reembolso
	
	Local oModelG48A	:= oModel:GetModel( 'G48A_ITENS' ) //Acordos Fornecedor
	Local oModelG48B	:= oModel:GetModel( 'G48B_ITENS' ) //Acordos Fornecedor
		
	T34Segmento( Val(oModel:GetValue("G3P_FIELDS","G3P_SEGNEG")))
	
	cG44BasTar		:= oModelG44:GetValue( 'G44_BASTAR' )
	cG44TPTAR		:= oModelG44:GetValue( 'G44_TPTAR' )
	cG4EDTSOLI		:= oModelG4E:GetValue( 'G4E_DTSOLI' )
	cG4EBasTar		:= oModelG4E:GetValue( 'G4E_BASTAR' )

	T39Diverg( oModel, @lDivergente, @nTarifa, @nTaxa, , , , @nTaxReemb,  )
	
	If lDivergente
		
		T39OpenMdl( oModel, 'G3R_ITENS', .T. )
		
		//Posiciona na primeira G3R válida
		For nX := 1 to oModelG3R:Length()
			oModelG3R:GoLine( nX )
			If oModelG3Q:GetValue( 'G3Q_CANFOP' ) == '0'
				Exit
			EndIf
		Next
		
		aCopyValues	:=	TURxGetVls( 	'G3R_ITENS', ;
										.T.			,;
										{ 'G44_ITENS', 'G46_ITENS','G47_ITENS', 'G4CA_ITENS', 'G4CB_ITENS', 'G4E_ITENS' },;
										{},;
										oModel )

		If nTarifa <> 0 .Or. lReembolso	
			If lReembolso
				aValuesG4E	:= TURxGetVls( 'G4E_ITENS',,,,oModel,{'G4E_ITENS'} )
			Else
				aValuesG44	:= TURxGetVls( 'G44_ITENS',,,,oModel,{'G44_ITENS'} )			
			EndIf
		EndIf	
		
		If TURxSetVs( aCopyValues, {}, oModel )
			oModel:LoadValue( 'G6I_ITENS', 'G6I_ACERTO', '1' )

			cSeqG3R := TA042MaxSq( oModel )
			TA042SetRec( 'G3R_ITENS', {{'_NUMSEQ',cSeqG3R}}, , .F.  )
			
			oModel:LoadValue( 'G3R_ITENS', 'G3R_SEQACR', cSeqOrig )
			oModel:LoadValue( 'G3Q_ITENS', 'G3Q_ATUIF' , '2' ) 		//Atualiza IF (1=Apenas Cliente;2=Cliente e Fornecedor)			
			oModel:LoadValue( 'G3Q_ITENS', 'G3Q_STATUS', '1' )  	//Sim
			oModel:LoadValue( 'G3Q_ITENS', 'G3Q_ACERTO', '1' ) 		//Sim	
			oModel:LoadValue( 'G3Q_ITENS', 'G3Q_DTINC' , dDataBase )
			oModel:LoadValue( 'G3Q_ITENS', 'G3Q_VLAFOP', 0 )
			oModel:LoadValue( 'G3Q_ITENS', 'G3Q_ACRFOP', '2' )		//Não
			oModel:LoadValue( 'G3R_ITENS', 'G3R_ACERTO', '1' ) 		//Sim
			oModel:LoadValue( 'G3R_ITENS', 'G3R_ACRAUT', '1' )  		//Sim
			oModel:LoadValue( 'G3R_ITENS', 'G3R_STATUS', '1' )		//Em Aberto	
			oModel:LoadValue( 'G3R_ITENS', 'G3R_DTINC' , dDataBase 	)
			oModel:LoadValue('G3R_ITENS' , 'G3R_DIVERG','1')

			//Todos os valores serão recalculados
			oModel:SetValue( "G3Q_ITENS", "G3Q_TAXADU"	,	0 )	
			oModel:SetValue( "G3R_ITENS", "G3R_VLFIM"	,	0 ) 
			oModel:SetValue( "G3R_ITENS", "G3R_TOTREC"	,	0 )
			oModel:SetValue( "G3R_ITENS", "G3R_TARIFA"	,	0 )
			oModel:SetValue( "G3R_ITENS", "G3R_TAXA"	,	0 )  
			oModel:SetValue( "G3R_ITENS", "G3R_EXTRAS"	,	0 )
			oModel:SetValue( "G3R_ITENS", "G3R_VLRIMP"	,	0 )
			oModel:SetValue( "G3R_ITENS", "G3R_TXREE"	,	0 ) 
			oModel:SetValue( "G3R_ITENS", "G3R_VLRSER"	,	0 )
			//oModel:SetValue( "G3R_ITENS", "G3R_TAXADU"	,	0 )
			oModel:SetValue( "G3R_ITENS", "G3R_TXFORN"	,	0 )
			oModel:SetValue( "G3R_ITENS", "G3R_VLCOMI"	,	0 )
			oModel:SetValue( "G3R_ITENS", "G3R_VLINCE"	,	0 )	


			oModelG44:SetNoInsertLine( .F. )	
			oModelG46:SetNoInsertLine( .F. )	
			oModelG47:SetNoInsertLine( .F. )
			oModelG48A:SetNoInsertLine( .F. )
			oModelG48B:SetNoInsertLine( .F. )
			oModelG4E:SetNoInsertLine( .F. )
				
			oModelG44:SetNoDeleteLine( .F. )	
			oModelG46:SetNoDeleteLine( .F. )	
			oModelG47:SetNoDeleteLine( .F. )
			oModelG48A:SetNoDeleteLine( .F. )
			oModelG48B:SetNoDeleteLine( .F. )
			oModelG4E:SetNoDeleteLine( .F. )
			
			//Também é verificado a taxa de reembolso aqui, pois esta é preenchida na G4E também
			If nTarifa <> 0 .Or. lReembolso
				If lReembolso
					If oModelG4E:IsEmpty() .Or. oModelG4E:Length() < oModelG4E:AddLine()
						lRet := TURxSetVs( 	aValuesG4E	,;
						 					{'G4E_TARPAG','G4E_TPGINT','G4E_TARUTI','G4E_TREEMB','G4E_TXPG','G4E_TXREEM','G4E_EXREEM'},;
						 					oModel )
						 					
						TA042SetRec( 'G4E_ITENS', {{'_NUMSEQ',cSeqG3R}}, , .F.  )
					
						lRet := oModelG4E:LoadValue( 'G4E_TARPAG'	, nTarifa	) 	.And. lRet
						lRet := oModelG4E:LoadValue( 'G4E_TPGINT'	, nTarifa	) 	.And. lRet
						lRet := oModelG4E:SetValue( 'G4E_TARUTI'	, 0			) 	.And. lRet
						lRet := oModelG4E:SetValue( 'G4E_TREEMB'	, nTarifa	) 	.And. lRet
						
						If nTaxa <> 0
							lRet := oModelG4E:LoadValue( 'G4E_TXPG'	, nTaxa		) .And. lRet
							lRet := oModelG4E:SetValue( 'G4E_TXREEM', nTaxa		) .And. lRet
						Else
							lRet := oModelG4E:LoadValue( 'G4E_TXPG'	, 0		) .And. lRet
							lRet := oModelG4E:SetValue( 'G4E_TXREEM', 0		) .And. lRet					
						EndIf
					
					EndIf
									
					If !lRet
						IF IsInCallStack("Tu038Asso")
							AtuT38Msg( 	STR0010 + oModel:GetValue( 'G3R_ITENS', 'G3R_NUMID' ) + ; //'RV: '
										STR0011 + oModel:GetValue( 'G3R_ITENS', 'G3R_IDITEM' ) + ; //' ITEM: '
										STR0012 + oModel:GetValue( 'G3R_ITENS', 'G3R_NUMSEQ' ) + CRLF +; //' SEQ: '
										oModel:GetErrorMessage()[6]	)	
						Else
							JurShowErro( oModel:GetModel():GetErrorMessage())
						Endif
					EndIf	
					
				Else
					If oModelG44:IsEmpty() .Or. oModelG44:Length() < oModelG44:AddLine()
						lRet := TURxSetVs( 	aValuesG44	,;
						 					{'G44_MENOR','G44_CHEIA','G44_MAIOR','G44_PUBLIC','G44_SAVING','G44_OPORTU','G44_EARLY','G44_LATE','G44_PLALIM'},;
						 					oModel );
						 			.And. oModelG44:SetValue( 'G44_TARBAS', nTarifa / oModelG44:GetValue( 'G44_TXCAMB' ) )
						 			
						TA042SetRec( 'G44_ITENS', {{'_NUMSEQ',cSeqG3R}}, , .F.  )
						
		
						If !lRet
							IF IsInCallStack("Tu038Asso")
								AtuT38Msg( 	STR0010 + oModel:GetValue( 'G3R_ITENS', 'G3R_NUMID' ) + ; //'RV: '
											STR0011 + oModel:GetValue( 'G3R_ITENS', 'G3R_IDITEM' ) + ; //' ITEM: '
											STR0012 + oModel:GetValue( 'G3R_ITENS', 'G3R_NUMSEQ' ) + CRLF +; //' SEQ: '
											oModel:GetErrorMessage()[6]	)	
							Else
								JurShowErro( oModel:GetModel():GetErrorMessage())
							Endif 
						EndIf

					Else
						IF IsInCallStack("Tu038Asso")
							AtuT38Msg( 	STR0010 + oModel:GetValue( 'G3R_ITENS', 'G3R_NUMID' ) + ; //'RV: '
										STR0011 + oModel:GetValue( 'G3R_ITENS', 'G3R_IDITEM' ) + ; //' ITEM: '
										STR0012 + oModel:GetValue( 'G3R_ITENS', 'G3R_NUMSEQ' ) + CRLF +; //' SEQ: '
										STR0008 + "-" + STR0002	)	
	
						Else
							FwAlertWarning(STR0008,STR0002) 	//Atenção###Erro ao gerar acerto - TARIFA
						Endif 
						lRet := .F.	
					EndIf 
				EndIf
			EndIf	

			If nTaxa <> 0 .And. !lReembolso
				If oModelG46:IsEmpty() .Or. oModelG46:Length() < oModelG46:AddLine()
					lRet := oModelG46:LoadValue( 'G46_SEQTAX'	, StrZero( oModelG46:Length(.T.) + 1, TamSX3('G46_SEQTAX')[1] ) )
					lRet := oModelG46:SetValue( 'G46_EMISS'		, dDataBase ) .And. lRet
					lRet := oModelG46:SetValue( 'G46_CODTX'		, SuperGetMV('MV_TURACTX') ) .And. lRet
					lRet := oModelG46:SetValue( 'G46_VLBASE'	, nTaxa ) .And. lRet

					If !lRet
						IF IsInCallStack("Tu038Asso")
							AtuT38Msg( 	STR0010 + oModel:GetValue( 'G3R_ITENS', 'G3R_NUMID' ) + ; //'RV: '
										STR0011 + oModel:GetValue( 'G3R_ITENS', 'G3R_IDITEM' ) + ; //' ITEM: '
										STR0012 + oModel:GetValue( 'G3R_ITENS', 'G3R_NUMSEQ' ) + CRLF +; //' SEQ: '
										oModel:GetErrorMessage()[6]	)	
						Else
							JurShowErro( oModel:GetModel():GetErrorMessage())
						Endif
					EndIf
						
				Else	
					IF IsInCallStack("Tu038Asso")
							AtuT38Msg( 	STR0010 + oModel:GetValue( 'G3R_ITENS', 'G3R_NUMID' ) + ; //'RV: '
										STR0011 + oModel:GetValue( 'G3R_ITENS', 'G3R_IDITEM' ) + ; //' ITEM: '
										STR0012 + oModel:GetValue( 'G3R_ITENS', 'G3R_NUMSEQ' ) + CRLF +; //' SEQ: '
										STR0003 + "-" + STR0002	)	
							
					Else
							FwAlertWarning(STR0003,STR0002) 	//Atenção###Erro ao gerar acerto - TAXA
					Endif
					lRet := .F.	
				EndIf 
			EndIf	

			If nTaxReemb <> 0
				If oModelG46:IsEmpty() .Or. oModelG46:Length() < oModelG46:AddLine()
					lRet := oModelG46:LoadValue( 'G46_SEQTAX'	, StrZero( oModelG46:Length(.T.) + 1, TamSX3('G46_SEQTAX')[1] ) )
					lRet := oModelG46:SetValue( 'G46_EMISS'	, dDataBase ) .And. lRet
					lRet := oModelG46:SetValue( 'G46_CODTX'	, SuperGetMV('MV_TURACTX') ) .And. lRet
					lRet := oModelG46:SetValue( 'G46_VLBASE'	, nTaxReemb ) .And. lRet

					If !lRet
						IF IsInCallStack("Tu038Asso")
							AtuT38Msg( 	STR0010 + oModel:GetValue( 'G3R_ITENS', 'G3R_NUMID' ) + ; //'RV: '
										STR0011 + oModel:GetValue( 'G3R_ITENS', 'G3R_IDITEM' ) + ; //' ITEM: '
										STR0012 + oModel:GetValue( 'G3R_ITENS', 'G3R_NUMSEQ' ) + CRLF +; //' SEQ: '
										oModel:GetErrorMessage()[6]	)	
						Else
							JurShowErro( oModel:GetModel():GetErrorMessage())
						Endif
					EndIf

				Else
					IF IsInCallStack("Tu038Asso")
							AtuT38Msg( 	STR0010 + oModel:GetValue( 'G3R_ITENS', 'G3R_NUMID' ) + ; //'RV: '
										STR0011 + oModel:GetValue( 'G3R_ITENS', 'G3R_IDITEM' ) + ; //' ITEM: '
										STR0012 + oModel:GetValue( 'G3R_ITENS', 'G3R_NUMSEQ' ) + CRLF +; //' SEQ: '
										STR0003 + "-" + STR0002	)	
					
						Else
							FwAlertWarning(STR0003,STR0002) 	//Atenção###Erro ao gerar acerto - TAXA
					Endif 
					lRet := .F.	
				EndIf 
			EndIf	
		
			//Recalcula os valores do DR
			TA042AtuAc( oModel )

			//Mantem apenas acordos de % abertos sem apuração
			TA042DlAcF( oModel, .T., ,.T.)

			//Recalcula acordos de fornecedor e cliente
			If !oModel:GetModel("G48B_ITENS"):IsEmpty()
				T34CalcAco( , , "2", "0", .T.)
			EndIf

			If !oModel:GetModel("G48A_ITENS"):IsEmpty()
				T34CalcAco( , , "1", "0", .T.)
			EndIf

			//Após acerto de taxa ADe tarifa, verifica se os valores proveniente de acordos continuam com divergência
			T39Diverg(oModel,@lDivergente, , , @nTaxaDU, @nComissao, @nIncentivo, , @nTaxForn )
		
			If lDivergente
				If lRet .And. nTaxaDU <> 0 		
			
					If oModelG48A:IsEmpty() .Or. oModelG48A:Length() < oModelG48A:AddLine()
										
						lRet := oModelG48A:LoadValue( 'G48_APLICA', StrZero( oModelG48A:Length(.T.), TamSX3('G48_APLICA')[1] ) )
						lRet := oModelG48A:SetValue( 'G48_CODACD', SuperGetMV('MV_TURACDU') ) .And. lRet
						lRet := oModelG48A:SetValue( 'G48_VLACD', nTaxaDU ) .And. lRet	
						
						If lExistFunc
							cNatureza := T39DGetNat( oModel, 1 ) 
							
							If !Empty( cNatureza )
								lRet := oModelG48A:LoadValue( 'G48_NATURE', cNatureza )
							EndIf
							
						EndIf
						
						If !lRet
							IF IsInCallStack("Tu038Asso")
								AtuT38Msg( 	STR0010 + oModel:GetValue( 'G3R_ITENS', 'G3R_NUMID' ) + ; //'RV: '
											STR0011 + oModel:GetValue( 'G3R_ITENS', 'G3R_IDITEM' ) + ; //' ITEM: '
											STR0012 + oModel:GetValue( 'G3R_ITENS', 'G3R_NUMSEQ' ) + CRLF +; //' SEQ: '
											oModel:GetErrorMessage()[6]	)	

							Else
								   JurShowErro( oModel:GetModel():GetErrorMessage())
							Endif
						Else
							//Se houve acerto de DU, pode ser que os valores de comissão, incentivo ou taxa fornecedor
							//tenham sido alterados por um acordo de fornecedor com base na DU
							T39ReScan(oModel, @nComissao, @nIncentivo, @nTaxForn)
						EndIf	
					Else
						IF IsInCallStack("Tu038Asso")
							AtuT38Msg( 	STR0010 + oModel:GetValue( 'G3R_ITENS', 'G3R_NUMID' ) + ; //'RV: '
										STR0011 + oModel:GetValue( 'G3R_ITENS', 'G3R_IDITEM' ) + ; //' ITEM: '
										STR0012 + oModel:GetValue( 'G3R_ITENS', 'G3R_NUMSEQ' ) + CRLF +; //' SEQ: '
										STR0004 + "-" + STR0002	)	
							
						Else
								FwAlertWarning(STR0004,STR0002) 	//Atenção###Erro ao gerar acerto - TAXA DU
						Endif
						lRet := .F.		
					EndIf	
				
				EndIf
		
				If lRet .And. nComissao <> 0

					If oModelG48B:IsEmpty() .Or. oModelG48B:Length() < oModelG48B:AddLine()
						lRet := oModelG48B:LoadValue( 'G48_APLICA', StrZero( oModelG48B:Length(.T.), TamSX3('G48_APLICA')[1] ) )
						lRet := oModelG48B:SetValue( 'G48_CODACD', SuperGetMV('MV_TURACCM') ) .And. lRet
						lRet := oModelG48B:SetValue( 'G48_VLACD', nComissao ) .And. lRet
				
						If lExistFunc
							cNatureza := T39DGetNat( oModel ) 
							
							If !Empty( cNatureza )
								lRet := oModelG48B:LoadValue( 'G48_NATURE', cNatureza )
							EndIf
							
						EndIf
				
				
						If !lRet
							IF IsInCallStack("Tu038Asso")
								AtuT38Msg( 	STR0010 + oModel:GetValue( 'G3R_ITENS', 'G3R_NUMID' ) + ; //'RV: '
											STR0011 + oModel:GetValue( 'G3R_ITENS', 'G3R_IDITEM' ) + ; //' ITEM: '
											STR0012 + oModel:GetValue( 'G3R_ITENS', 'G3R_NUMSEQ' ) + CRLF +; //' SEQ: '
											oModel:GetErrorMessage()[6]	)		
							Else
								JurShowErro( oModel:GetModel():GetErrorMessage())
							Endif 
						EndIf

					Else
						IF IsInCallStack("Tu038Asso")
							AtuT38Msg( 	STR0010 + oModel:GetValue( 'G3R_ITENS', 'G3R_NUMID' ) + ; //'RV: '
										STR0011 + oModel:GetValue( 'G3R_ITENS', 'G3R_IDITEM' ) + ; //' ITEM: '
										STR0012 + oModel:GetValue( 'G3R_ITENS', 'G3R_NUMSEQ' ) + CRLF +; //' SEQ: '
										STR0005 + "-" + STR0002	)	
							
						Else
							FwAlertWarning(STR0005,STR0002) 	//Atenção###Erro ao gerar acerto - COMISSAO
							
						Endif 
						lRet := .F.		
					EndIf	
			
				EndIf
		
				If lRet .And. nIncentivo <> 0
		
					If oModelG48B:IsEmpty() .Or. oModelG48B:Length() < oModelG48B:AddLine()
						lRet := oModelG48B:LoadValue( 'G48_APLICA', StrZero( oModelG48B:Length(.T.), TamSX3('G48_APLICA')[1] ) )
						lRet := oModelG48B:SetValue( 'G48_CODACD', SuperGetMV('MV_TURACIN') ) .And. lRet
						lRet := oModelG48B:SetValue( 'G48_VLACD', nIncentivo ) .And. lRet

						If lExistFunc
							cNatureza := T39DGetNat( oModel ) 
							
							If !Empty( cNatureza )
								lRet := oModelG48B:LoadValue( 'G48_NATURE', cNatureza )
							EndIf
							
						EndIf
				
						If !lRet
							IF IsInCallStack("Tu038Asso")
								AtuT38Msg( 	STR0010 + oModel:GetValue( 'G3R_ITENS', 'G3R_NUMID' ) + ; //'RV: '
											STR0011 + oModel:GetValue( 'G3R_ITENS', 'G3R_IDITEM' ) + ; //' ITEM: '
											STR0012 + oModel:GetValue( 'G3R_ITENS', 'G3R_NUMSEQ' ) + CRLF +; //' SEQ: '
											oModel:GetErrorMessage()[6]	)	
							Else
								JurShowErro( oModel:GetModel():GetErrorMessage())
							Endif 
						EndIf
						
					Else
						IF IsInCallStack("Tu038Asso")
							AtuT38Msg( 	STR0010 + oModel:GetValue( 'G3R_ITENS', 'G3R_NUMID' ) + ; //'RV: '
											STR0011 + oModel:GetValue( 'G3R_ITENS', 'G3R_IDITEM' ) + ; //' ITEM: '
											STR0012 + oModel:GetValue( 'G3R_ITENS', 'G3R_NUMSEQ' ) + CRLF +; //' SEQ: '
											STR0006 + "-" + STR0002	)	
							
						Else
							FwAlertWarning(STR0006,STR0002) 	//Atenção###Erro ao gerar acerto - INCENTIVO
						Endif 
						lRet := .F.		
					EndIf	
			
				EndIf
			
				If lRet .And. nTaxForn <> 0

					If oModelG48B:IsEmpty() .Or. oModelG48B:Length() < oModelG48B:AddLine()
						lRet := oModelG48B:LoadValue( 'G48_APLICA', StrZero( oModelG48B:Length(.T.), TamSX3('G48_APLICA')[1] ) )
						lRet := oModelG48B:SetValue( 'G48_CODACD', SuperGetMV('MV_TURACTF') ) .And. lRet
						lRet := oModelG48B:SetValue( 'G48_VLACD', nTaxForn ) .And. lRet

						If lExistFunc
							cNatureza := T39DGetNat( oModel ) 
							
							If !Empty( cNatureza )
								lRet := oModelG48B:LoadValue( 'G48_NATURE', cNatureza )
							EndIf
							
						EndIf

						If !lRet
							IF IsInCallStack("Tu038Asso")
								AtuT38Msg( 	STR0010 + oModel:GetValue( 'G3R_ITENS', 'G3R_NUMID' ) + ; //'RV: '
											STR0011 + oModel:GetValue( 'G3R_ITENS', 'G3R_IDITEM' ) + ; //' ITEM: '
											STR0012 + oModel:GetValue( 'G3R_ITENS', 'G3R_NUMSEQ' ) + CRLF +; //' SEQ: '
											oModel:GetErrorMessage()[6]	)	

							Else
								JurShowErro( oModel:GetModel():GetErrorMessage())
							Endif 
						EndIf

					Else
						IF IsInCallStack("Tu038Asso")
							AtuT38Msg( 	STR0010 + oModel:GetValue( 'G3R_ITENS', 'G3R_NUMID' ) + ; //'RV: '
										STR0011 + oModel:GetValue( 'G3R_ITENS', 'G3R_IDITEM' ) + ; //' ITEM: '
										STR0012 + oModel:GetValue( 'G3R_ITENS', 'G3R_NUMSEQ' ) + CRLF +; //' SEQ: '
										STR0002 + "-" + STR0009	)	
								
						Else
								FwAlertWarning(STR0002,STR0009) 	//Atenção###"Erro ao gerar acerto - TAXA FORNECEDOR"
						ENdif 
						lRet := .F.
					EndIf

				EndIf

				If lRet
					//Recalcula novamente os  acordos de fornecedor e cliente para atualizar os acordos de repasse corretamente
					If !oModel:GetModel("G48B_ITENS"):IsEmpty()
						T34CalcAco( , , "2", "0", .T.)
					EndIf

					If !oModel:GetModel("G48A_ITENS"):IsEmpty()
						T34CalcAco( , , "1", "0", .T.)
					EndIf
				EndIf

			EndIf


			If lRet
				T39OpenMdl( oModel, 'G3R_ITENS', .T. ) //Reabre para edição o modelo, o TURA034 pode ter bloqueado

				oModel:GetModel("G48B_ITENS"):GoLine(1)

				//Por se tratar do registro do acerto, sempre são refeitos os itens financeiros do cliente e fornecedor
				Tur34ItFin(oModel,'3',.T.,'3')

				If !oModelG48B:IsEmpty()
					For nX := 1 to oModelG48B:Length()
						oModelG48B:GoLine( nX )
						TA039TrRec( .T. )
					Next	
				EndIf

				//Atualiza Demonstrativo Financeiro
				T34AtuDmFi( oModel, .F. )
			EndIf
		
		Else	
			lRet := .F.
			
		EndIf
	
	EndIf
	
	oModelG44:SetNoInsertLine( .T. )	
	oModelG46:SetNoInsertLine( .T. )	
	oModelG47:SetNoInsertLine( .T. )
	oModelG48B:SetNoInsertLine( .T. )
				
	oModelG44:SetNoDeleteLine( .T. )	
	oModelG46:SetNoDeleteLine( .T. )	
	oModelG47:SetNoDeleteLine( .T. )
	oModelG48B:SetNoDeleteLine( .T. )
	
	T34Segmento(0)
	
Return lRet


Function T39DGetNat( oModel, nTipo )
	Local cNatureza 	:= ''
	Local cTipo 		:= ''
	Local cProduto		:= ''	
	Local cCliFor		:= ''
	Local cCodigo		:= ''
	Local cLoja			:= ''
	Local oModelG3P 	:= oModel:GetModel( 'G3P_FIELDS' )
	Local oModelG3Q 	:= nil
	Local oModelG3R 	:= nil
	Local oModelAcd		:= nil
	Local cFilialAux	:= nil

	DEFAULT nTipo		:= 2
	
	If nTipo == 1
		oModelAcd		:= oModel:GetModel( 'G48A_ITENS' )
		oModelG3Q 	:= oModel:GetModel( 'G3Q_ITENS' )
		
		cProduto	:= oModelG3Q:GetValue('G3Q_PROD')	
		cCliFor		:= '1'
		cCodigo		:= oModelG3Q:GetValue('G3Q_CLIENT')
		cLoja		:= oModelG3Q:GetValue('G3Q_LOJA')
		cFilialAux	:= cFilAnt
		
	Else
		oModelAcd		:= oModel:GetModel( 'G48B_ITENS' )
		oModelG3R 	:= oModel:GetModel( 'G3R_ITENS' )
		
		cProduto	:= oModelG3R:GetValue('G3R_PROD')
		cCliFor		:= '2'
		cCodigo		:= oModelG3R:GetValue('G3R_FORREP')
		cLoja		:= oModelG3R:GetValue('G3R_LOJREP')
		cFilialAux	:= oModelG3R:GetValue('G3R_MSFIL')
		
	EndIf

	If Empty( oModelAcd:GetValue( 'G48_NATURE' ) )
		If oModelAcd:GetValue( 'G48_TPACD' )  == '1'
			cTipo := '3'
		ElseIf oModelAcd:GetValue( 'G48_TPACD' ) == '2'
			cTipo := '4'
		EndIf


		cNatureza := U_TURNAT( 	cFilialAux		,;
									cTipo									,;
									oModelAcd:GetValue('G48_CLASS')	,;
									oModelG3P:GetValue('G3P_SEGNEG')	,;
									cProduto						,;
									cCliFor							,;
									cCodigo							,;
									cLoja 							)


		SED->( dbSetOrder(1) )
		If !SED->( dbSeek( xFilial('SED') + cNatureza ) )
			cNatureza := ''
		EndIf
		
	EndIf
	
Return cNatureza


Function TA039StG48( lForce )
	Local aLines	:= FwSaveRows()
	Local nX		:= 0
	Local oModel 	:= FwModelActive()
	Local oModelG48B	:= oModel:GetModel( "G48B_ITENS" )
	Local nOperation	:= oModel:GetOperation()

	DEFAULT lForce := .F.

	If nOperation <> MODEL_OPERATION_VIEW .And. nOperation <> MODEL_OPERATION_DELETE
		If !oModelG48B:IsEmpty()
			For nX := 1 To oModelG48B:Length()
				oModelG48B:GoLine( nX )

				If !oModelG48B:IsDeleted()
					TA039TrRec( lForce )
				EndIf
			Next
		EndIf
	EndIf

	FwRestRows( aLines )
Return

/*/{Protheus.doc} T39ReScan
Verifica novamente se existem divergencias após aplicar DU para verificar se mudou algum valor de acerto.

@author paulo.barbosa
@since 15/05/2018
@version 1.0
@type function
/*/                      
Static Function T39ReScan(oModel, nComissao, nIncentivo, nTaxForn)
Local cCampos	:= ''
Local oModelG6I		:= oModel:GetModel( 'G6I_ITENS' )
Local lReembolso	:= oModelG6I:GetValue( 'G6I_TIPOIT' ) == '3'

cCampos := AllTrim( oModelG6I:GetValue('G6I_CODDIV') )

nComissao := 0
nIncentivo := 0
nTaxForn := 0

T39CalVlDR( oModel, , , , @nComissao, @nIncentivo, , @nTaxForn )

//------------------------------------------------------------------------------------------------------
//Na G3R, quando é reembolso os campos G3R_TAXADU, G3R_TXFORN, G3R_VLCOMI, G3R_VLINCE são negativos
//então é necessário converter a G6I antes da comparação de divergência de valores
//------------------------------------------------------------------------------------------------------
If oModelG6I:GetValue( 'G6I_VLRCOM' ) <> nComissao
	
	If nComissao >= 0 .Or. lReembolso
		If lReembolso
			nComissao := (oModelG6I:GetValue( 'G6I_VLRCOM' ) * -1) - nComissao
		Else
			nComissao := oModelG6I:GetValue( 'G6I_VLRCOM' ) - nComissao
		EndIf	
	Else
		nComissao := nComissao - oModelG6I:GetValue( 'G6I_VLRCOM' )
	EndIf
	 
	If nComissao <> 0 .And. !("G6I_VLRCOM" $ cCampos)
		cCampos += IIf(!Empty(cCampos),'; G6I_VLRCOM','G6I_VLRCOM')
	EndIf

Else
	nComissao := 0
EndIf

If oModelG6I:GetValue( 'G6I_VLRINC' ) <> nIncentivo
	
	If nIncentivo >= 0 .Or. lReembolso 
		If lReembolso
			nIncentivo := (oModelG6I:GetValue( 'G6I_VLRINC' ) * -1) - nIncentivo
		Else
			nIncentivo := oModelG6I:GetValue( 'G6I_VLRINC' ) - nIncentivo
		EndIf	
	Else
		nIncentivo := nIncentivo - oModelG6I:GetValue( 'G6I_VLRINC' )
	EndIf
	
	If nIncentivo <> 0 .And. !("G6I_VLRINC" $ cCampos)
		cCampos += IIf(!Empty(cCampos),'; G6I_VLRINC','G6I_VLRINC')
	EndIf
	
Else
	nIncentivo := 0
EndIf

If oModelG6I:GetValue( 'G6I_TXCCDU' ) <> nTaxForn
	If nTaxForn >= 0 .Or. lReembolso
		If lReembolso
			nTaxForn := (oModelG6I:GetValue( 'G6I_TXCCDU' ) * -1) - nTaxForn
		Else
			nTaxForn := oModelG6I:GetValue( 'G6I_TXCCDU' ) - nTaxForn
		EndIf	
	Else
		nTaxForn := nTaxForn - oModelG6I:GetValue( 'G6I_TXCCDU' )
	EndIf

	If nTaxForn <> 0 .And. !("G6I_TXCCDU" $ cCampos)
		cCampos += IIf(!Empty(cCampos),'; G6I_TXCCDU','G6I_TXCCDU')
	EndIf

Else
	nTaxForn := 0
EndIf

If AllTrim( oModelG6I:GetValue('G6I_CODDIV') ) != AllTrim(cCampos)
	oModelG6I:LoadValue('G6I_CODDIV', SubStr(cCampos, 1, TamSX3('G6I_CODDIV')[1]) )
EndIf

Return .T.