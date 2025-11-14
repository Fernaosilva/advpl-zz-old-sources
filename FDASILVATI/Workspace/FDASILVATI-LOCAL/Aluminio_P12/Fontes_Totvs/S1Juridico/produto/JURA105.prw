#INCLUDE "JURA105.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"  

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA105
Envolvidos

@author Juliana Iwayama Velho
@since 27/05/09
@version 1.0
/*/
//-------------------------------------------------------------------

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA105TE
Filtra a consulta padrão de tipo de envolvimento conforme o tipo de envolvido
Uso no cadastro de Envolvidos.                                                   

@Return lRet	 	.T./.F. As informações são válidas ou não
@sample

@author Juliana Iwayama Velho
@since 02/06/09
@version 1.0
/*/
//-------------------------------------------------------------------  
Function JURA105TE()
Local lRet   := .T.     
	
	If IsPesquisa()

	  If !Empty(M->NT9_TIPOEN)
			lRet := IIF( M->NT9_TIPOEN == '1', NQA->NQA_POLOAT == '1', ;
					IIF( M->NT9_TIPOEN == '2', NQA->NQA_POLOPA == '1', ;
					IIF( M->NT9_TIPOEN == '3', NQA->NQA_TERCIN == '1', ;										
					IIF( M->NT9_TIPOEN == '4', NQA->NQA_SOCIED == '1', ;					
					IIF( M->NT9_TIPOEN == '5', NQA->NQA_PARTIC == '1', ;					
					IIF( M->NT9_TIPOEN == '6', NQA->NQA_ADMINI == '1', .F.))))))
	  EndIf
	  
	Else
		lRet := .F.
    	If !Empty(FwFldGet('NT9_TIPOEN'))
			lRet  := IIF( FwFldGet( 'NT9_TIPOEN' ) == '1' , NQA->NQA_POLOAT == '1',;
           			 IIF( FwFldGet( 'NT9_TIPOEN' ) == '2' , NQA->NQA_POLOPA == '1',;           			 
           			 IIF( FwFldGet( 'NT9_TIPOEN' ) == '3' , NQA->NQA_TERCIN == '1',;
           			 IIF( FwFldGet( 'NT9_TIPOEN' ) == '4' , NQA->NQA_SOCIED == '1',;
           			 IIF( FwFldGet( 'NT9_TIPOEN' ) == '5' , NQA->NQA_PARTIC == '1',;           			            			            			            			 
					 IIF( FwFldGet( 'NT9_TIPOEN' ) == '6' , NQA->NQA_ADMINI == '1', .F.))))))
		EndIf
	EndIf
		
Return lRet
                           
//-------------------------------------------------------------------
/*/{Protheus.doc} JURA105TE2
Valida se o campo de tipo de envolvimento está correto conforme o tipo de envolvido
Uso no cadastro de Envolvidos a partir de Processos.

@Return lRet	 	.T./.F. As informações são válidas ou não
@sample

@author Juliana Iwayama Velho
@since 01/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA105TE2()
Local lRet     := .T.
Local aArea    
Local aAreaNQA 
Local oModel   
Local oM       
Local nCt      

If IsInCallStack("IMPNUQ") .Or. IsInCallStack( "IMPNSZ" )  .Or. IsInCallStack( "IMPNT9" ) // flavio

Else
		aArea    := GetArea()
		aAreaNQA := NQA->( GetArea() )
		oModel   := FWModelActive()   
		oM       := oModel:GetModel( 'NT9DETAIL')
		nCt      := 0

		NQA->( dbSetOrder( 1 ) )
		
		For nCt := 1 To oM:GetQtdLine()
			
			oM:GoLine( nCt )
			
			If !oM:IsDeleted() .and. oM:IsUpdated()
				If NQA->( dbSeek( xFilial( 'NQA' ) + oM:GetValue( 'NT9_CTPENV' ) ) )
					If ! ( ( oM:GetValue( 'NT9_TIPOEN' ) == '1' .AND. NQA->NQA_POLOAT == '1' ) .OR.;
						   ( oM:GetValue( 'NT9_TIPOEN' ) == '2' .AND. NQA->NQA_POLOPA == '1' ) .OR.;				   
						   ( oM:GetValue( 'NT9_TIPOEN' ) == '3' .AND. NQA->NQA_TERCIN == '1' ) .OR.;
						   ( oM:GetValue( 'NT9_TIPOEN' ) == '4' .AND. NQA->NQA_SOCIED == '1' ) .OR.;
						   ( oM:GetValue( 'NT9_TIPOEN' ) == '5' .AND. NQA->NQA_PARTIC == '1' ) .OR.;				   				   				   				   
						   ( oM:GetValue( 'NT9_TIPOEN' ) == '6' .AND. NQA->NQA_ADMINI == '1' ) )
						lRet := .F.
						JurMsgErro( 'Campo ' +  RetTitle( 'NT9_TIPOEN' ) + ' na linha ' + AllTrim( Str( nCt ) ) )
						Exit
					EndIf
				Else
					JurMsgErro( 'Campo ' +  RetTitle( 'NT9_TIPOEN' ) + ' não encontrado na tabela de Tipo de Envolvimento (NQA)' )
					lRet := .F.
					Exit
				EndIf
				
			EndIf
			
		Next
		
		RestArea( aAreaNQA )
		RestArea( aArea )
		
Endif		


Return lRet  

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA105EMP
Valida os campos de empresa
Uso no cadastro de Envolvidos.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 24/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA105EMP()
Local aArea      := GetArea()
Local aAreaNT9   := NT9->( GetArea() )
Local lRet       := .T.
Local oModel     := FWModelActive()
Local oM         := oModel:GetModel( 'NT9DETAIL' )
Local nCt        := 0
Local nPoloAt    := 0
Local nPoloPa    := 0
Local nEmpPoloAt := 0
Local nEmpPoloPa := 0  

For nCt := 1 To oM:GetQtdLine()
	
	oM:GoLine( nCt )
	
	If !oM:IsDeleted()
		
		If oM:GetValue('NT9_TIPOCL') == '1'  
			
			//Verifica se a opção Cliente está marcada e os campos de empresa
			If Empty(oM:GetValue('NT9_CEMPCL')) .Or. Empty(oM:GetValue('NT9_LOJACL')) .And. SuperGetMV('MV_JOBRENV',, '1') == '1'				
				JurMsgErro(STR0015)
				lRet := .F.
				Exit				
			Else
			
				//Conta a qtde de envolvidos por tipo, que possuem o campo de empresa preenchidos
				If !Empty ( oM:GetValue('NT9_TIPOEN') ) .And. !Empty( oM:GetValue('NT9_CEMPCL') )					
					If oM:GetValue('NT9_TIPOEN') == '1'
						nEmpPoloAt++
					ElseIf oM:GetValue('NT9_TIPOEN') == '2'
						nEmpPoloPa++
					EndIf					
				EndIf
				
				//Verifica o CGC    				
				If !Empty ( oM:GetValue('NT9_CGC') ) .And. SuperGetMV('MV_JOBRENV',, '1') == '1'				
					cCNPJ := Posicione('SA1', 1 , xFilial('SA1') + oM:GetValue('NT9_CEMPCL') + oM:GetValue('NT9_LOJACL'), 'A1_CGC')					
					If oM:GetValue('NT9_CGC') <> cCNPJ .Or. Empty(cCNPJ)
						JurMsgErro(STR0012 )
						lRet := .F.
					EndIf										
				EndIf				
				
			EndIf			
			
		EndIf
		
		//Verifica a qtde de envolvidos que são Principal
		If lRet .And. oM:GetValue('NT9_PRINCI') == '1'
			If oM:GetValue('NT9_TIPOEN') == '1'
				nPoloAt++
			ElseIf oM:GetValue('NT9_TIPOEN') == '2'
				nPoloPa++
			EndIf
		EndIf
		
	EndIf
	
Next

If lRet .And. nEmpPoloAt > 0 .And. nEmpPoloPa > 0
	JurMsgErro(STR0011)
	lRet:= .F.
EndIf

If lRet .And. (nPoloAt > 1 .Or. nPoloPa > 1)
	JurMsgErro(STR0013)
	lRet:= .F.
EndIf

RestArea(aAreaNT9)
RestArea(aArea)

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JURA105CLI
Valida se o cliente como empresa é igual ao do assunto jurídico, conforme
o litisconsórcio
Uso no cadastro de Envolvidos.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 11/08/09
@version 1.0
/*/
//-------------------------------------------------------------------  
Function JURA105CLI()

Local lRet     := .T.       
Local aArea    
Local aAreaNT9 
Local oModel   
Local oM       
Local nCt      

If IsInCallStack("IMPNUQ") .Or. IsInCallStack( "IMPNSZ" )  .Or. IsInCallStack( "IMPNT9" ) // flavio

Else

		aArea    := GetArea()
		aAreaNT9 := NT9->( GetArea() )
		oModel   := FWModelActive()
		oM       := oModel:GetModel( 'NT9DETAIL')      
		nCt      := 0
		
		If oModel:GetValue('NSZMASTER','NSZ_LITISC') == '2'
			
			For nCt := 1 To oM:GetQtdLine()
				
				If !oM:IsDeleted() .And. oM:GetValue('NT9_TIPOCL', nCt) == '1'
					
					If oM:GetValue('NT9_CEMPCL', nCt) <> oModel:GetValue( 'NSZMASTER','NSZ_CCLIEN', nCt) 
					
						lRet := .F.
						JurMsgErro(STR0010 + RetTitle('NT9_CEMPCL' ))
						Exit
						
					EndIf
					
					
				EndIf
				
			Next
			
		EndIf
		
		RestArea(aAreaNT9)
		RestArea(aArea)

Endif
		
Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JURA105ECL
Filtra a consulta padrão de empresa (cliente e loja) conforme cliente do
assunto jurídico
Uso no cadastro de Envolvidos.

@Return lRet	 	.T./.F. As informações são válidas ou não
@sample

@author Juliana Iwayama Velho
@since 09/07/09
@version 1.0
/*/
//-------------------------------------------------------------------  
Function JURA105ECL()
Local cRet := "@#@#"

	If IsPesquisa()
		If !Empty(M->NSZ_CCLIEN)
		  	cRet := "@#SA1->A1_COD == '"+M->NSZ_CCLIEN+"' .AND. SA1->A1_ATIVO == '1'@#"
	 	EndIf
	ElseIf FwFldGet('NSZ_LITISC') == '2'                    
		cRet := "@#SA1->A1_COD == '"+FwFldGet('NSZ_CCLIEN')+"' .AND. SA1->A1_ATIVO == '1'@#"
	EndIf
	
Return cRet                             

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA105NTB
Valida se o campo de local de trabalho está correto conforme cliente e loja
do processo
Uso no cadastro de Envolvidos.

@Return lRet	 	.T./.F. As informações são válidas ou não
@sample

@author Juliana Iwayama Velho
@since 11/08/09
@version 1.0
/*/
//-------------------------------------------------------------------  
Function JURA105NTB()
Local lRet     := .F.
Local aArea    := GetArea()
Local aAreaNTB := NTB->( GetArea() )
Local oModel   := FWModelActive()
Local oM       := oModel:GetModel( 'NT9DETAIL')
Local cCliente := oModel:GetValue( 'NT9DETAIL','NT9_CEMPCL')
Local cLoja    := oModel:GetValue( 'NT9DETAIL','NT9_LOJACL')    

If !Empty (oM:GetValue('NT9_CLOCTR')) 
	
	NTB->( dbSetOrder( 2 ) )
	NTB->( dbSeek( xFilial( 'NTB' ) + cCliente + cLoja ) )
	
	While !NTB->( EOF() ) .AND. xFilial( 'NTB' ) + cCliente + cLoja == NTB->NTB_FILIAL + NTB->NTB_CCLIEN + NTB->NTB_LOJACL
		If (oM:GetValue('NT9_CLOCTR') == NTB->NTB_COD)
			lRet := .T.
			Exit
		Endif
		NTB->( dbSkip() )
	End
	
	If !lRet
		JurMsgErro( STR0010 + RetTitle('NT9_CLOCTR') ) 
		lRet := .F.
	EndIf
	
Else
	lRet := .T.
EndIf

RestArea( aAreaNTB )
RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA105CLT
Filtra a consulta padrão de local de trabalho pelo cliente e loja do 
assunto jurídico
Uso no cadastro de Envolvidos.

@Return lRet	 	.T./.F. As informações são válidas ou não
@sample

@author Juliana Iwayama Velho
@since 11/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA105CLT()
Local lRet    := .T.

If IsPesquisa()
	
	If !(Empty(M->NT9_CEMPCL) .And. Empty(M->NT9_LOJACL))
		lRet := NTB->NTB_CCLIEN == M->NT9_CEMPCL .And. NTB->NTB_LOJACL  == M->NT9_LOJACL
	EndIf
Else
	lRet := NTB->NTB_CCLIEN == FwFldGet('NT9_CEMPCL') .And. NTB->NTB_LOJACL  == FwFldGet('NT9_LOJACL')
EndIf

Return lRet 
                  

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA105TOK
Valida informações ao salvar.
Uso no cadastro de Envolvidos

@param 	oModel  		oModel a ser verificado
@Return lRet	 		.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 11/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA105TOK(oModel)
Local lRet  := .T.      
Local nOpc  := oModel:GetOperation()
                                           
conout( 'Operacao ' + Str( nOpc ) )
            
If nOpc == 3 .Or. nOpc == 4                            
	
	lRet := JURA105EMP() 
	conout( 'Operacao JURA105EMP ' + IIf( lRet, '.T.', '.F.' ) ) 
	
	If lRet .And. SuperGetMV('MV_JOBRENV',, '1') == '1'
		lRet := JURA105CLI()
	EndIf
	
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR105CGC2
Verifica se o envolvido é pessoa física ou jurídica para inclusão de máscara
no campo de CNPJ/CPF
Uso no cadastro de Envolvidos
             
@Return cRet	 		Máscara para o campo de CNPJ/CPF

@author Juliana Iwayama Velho
@since 13/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR105CGC2()
Local cRet := ''

cRet:= JURM1(FWFldGet('NT9_TIPOP'))

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA105QYNRP            
Monta a query de cargos a partir de cliente e loja ou pesquisa
Uso no cadastro de Envolvidos.

@Param cCliente    Campo de cliente do processo
@Param cLoja       Campo de loja do processo
@Return cQuery	 	Query montada

@author Juliana Iwayama Velho
@since 25/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA105QYNRP(cCliente,cLoja)
Local cQuery := ''

If Empty(cCliente) .And. Empty(cLoja)
	cQuery := "SELECT NRP.NRP_COD, NRP.NRP_DESC, NRP.R_E_C_N_O_ NRPRECNO  "
	cQuery += "  FROM "+RetSqlName("NRP")+" NRP"
	cQuery += " WHERE NRP.NRP_FILIAL = '" + xFilial( "NRP" ) + "' "
	cQuery += "   AND NRP.D_E_L_E_T_ = ' ' "
Else
	cQuery := "SELECT NRP.NRP_COD, NRP.NRP_DESC, NRP.R_E_C_N_O_ NRPRECNO  "
	cQuery += "  FROM "+RetSqlName("NRP")+" NRP,"+RetSqlName("NU0")+" NU0"
	cQuery += " WHERE NRP.NRP_FILIAL = '" + xFilial( "NRP" ) + "' "
	cQuery += "   AND NU0.NU0_FILIAL = '" + xFilial( "NU0" ) + "' "
	cQuery += "   AND NRP.NRP_COD = NU0.NU0_CCARGO"
	cQuery += "   AND NU0.NU0_CCLIEN = '" + cCliente + "'"
	cQuery += "   AND NU0.NU0_CLOJA  = '" + cLoja + "'"
	cQuery += "   AND NRP.D_E_L_E_T_ = ' ' "
	cQuery += "   AND NU0.D_E_L_E_T_ = ' ' "
EndIf

Return cQuery               

//-------------------------------------------------------------------
/*/{Protheus.doc} JA105F3NRP             
Customiza a consulta padrão de cargo pelo cliente e loja, se for da tela
de pesquisa lista todos
Uso no cadastro de Envolvidos

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 25/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA105F3NRP()
Local lRet      := .F.
Local aArea     := GetArea()
Local cQuery

	If IsPesquisa()
		cQuery := JA105QYNRP(M->NSZ_CCLIEN,M->NSZ_LCLIEN)
	Else
		cQuery := JA105QYNRP( FwFldGet('NT9_CEMPCL'), FwFldGet('NT9_LOJACL'))		
	EndIf
	
	cQuery := ChangeQuery(cQuery, .F.)
	uRetorno := ''
	RestArea( aArea )
	
	If JurF3Qry( cQuery, 'JA105F3NRP', 'NRPRECNO', @uRetorno )
		NRP->( dbGoto( uRetorno ) )
		lRet := .T.
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA105VNRP            
Verifica se o valor do campo de cargo é válido
Uso no cadastro de Envolvidos

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 25/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA105VNRP()
Local lRet      := .F.
Local aArea     := GetArea()
Local cQuery    := JA105QYNRP( FwFldGet('NT9_CEMPCL'), FwFldGet('NT9_LOJACL') )
Local cAlias    := GetNextAlias()

cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

(cAlias)->( dbSelectArea( cAlias ) )
(cAlias)->( dbGoTop() )

While !(cAlias)->( EOF() )
	If (cAlias)->NRP_COD == FwFldGet('NT9_CCGECL')
		lRet := .T.
		Exit
	EndIf
	(cAlias)->( dbSkip() )
End

If !lRet
	JurMsgErro(STR0010)
EndIf

(cAlias)->( dbcloseArea() )
RestArea(aArea)

Return lRet  
                   
//-------------------------------------------------------------------
/*/{Protheus.doc} JA105QYNS6            
Monta a query de funções a partir de cliente e loja ou pesquisa
Uso no cadastro de Envolvidos.

@Param cCliente    Campo de cliente do processo
@Param cLoja       Campo de loja do processo
@Return cQuery	   Query montada

@author Juliana Iwayama Velho
@since 26/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA105QYNS6(cCliente,cLoja)
Local cQuery := ''

If Empty(cCliente) .And. Empty(cLoja)
	cQuery := "SELECT NS6.NS6_COD, NS6.NS6_DESC, NS6.R_E_C_N_O_ NS6RECNO  "
	cQuery += "  FROM "+RetSqlName("NS6")+" NS6"
	cQuery += " WHERE NS6.NS6_FILIAL = '" + xFilial( "NS6" ) + "' "
	cQuery += "   AND NS6.D_E_L_E_T_ = ' ' "
Else
	cQuery := "SELECT NS6.NS6_COD, NS6.NS6_DESC, NS6.R_E_C_N_O_ NS6RECNO  "
	cQuery += "  FROM "+RetSqlName("NS6")+" NS6,"+RetSqlName("NU8")+" NU8"
	cQuery += " WHERE NS6.NS6_FILIAL = '" + xFilial( "NS6" ) + "' "
	cQuery += "   AND NU8.NU8_FILIAL = '" + xFilial( "NU8" ) + "' "
	cQuery += "   AND NS6.NS6_COD = NU8.NU8_CFUNC "
	cQuery += "   AND NU8.NU8_CCLIEN = '" + cCliente + "'"
	cQuery += "   AND NU8.NU8_CLOJA  = '" + cLoja + "'"
	cQuery += "   AND NS6.D_E_L_E_T_ = ' ' "
	cQuery += "   AND NU8.D_E_L_E_T_ = ' ' "
EndIf

Return cQuery   
              
//-------------------------------------------------------------------
/*/{Protheus.doc} JA105F3NS6             
Customiza a consulta padrão de função pelo cliente e loja, se for da tela
de pesquisa lista todos
Uso no cadastro de Envolvidos

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 26/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA105F3NS6()
Local lRet      := .F.
Local aArea     := GetArea()
Local cQuery

	If IsPesquisa()
		cQuery   := JA105QYNS6(M->NT9_CEMPCL,M->NT9_LOJACL)
	Else
		cQuery   := JA105QYNS6( FwFldGet('NT9_CEMPCL'), FwFldGet('NT9_LOJACL') )		
	EndIf
	
	cQuery := ChangeQuery(cQuery, .F.)
	uRetorno := ''
	RestArea( aArea )
	
	If JurF3Qry( cQuery, 'JA105F3NS6', 'NS6RECNO', @uRetorno )
		NS6->( dbGoto( uRetorno ) )
		lRet := .T.
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA105VNS6            
Verifica se o valor do campo de função é válido
Uso no cadastro de Envolvidos

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 26/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA105VNS6()
Local lRet      := .F.
Local aArea     := GetArea()
Local cQuery    := JA105QYNS6( FwFldGet('NT9_CEMPCL'), FwFldGet('NT9_LOJACL') )
Local cAlias    := GetNextAlias()

cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

(cAlias)->( dbSelectArea( cAlias ) )
(cAlias)->( dbGoTop() )

While !(cAlias)->( EOF() )
	If (cAlias)->NS6_COD == FwFldGet('NT9_CFUNCL')
		lRet := .T.
		Exit
	EndIf
	(cAlias)->( dbSkip() )
End

If !lRet
	JurMsgErro(STR0010)
EndIf

(cAlias)->( dbcloseArea() )
RestArea(aArea)

Return lRet
