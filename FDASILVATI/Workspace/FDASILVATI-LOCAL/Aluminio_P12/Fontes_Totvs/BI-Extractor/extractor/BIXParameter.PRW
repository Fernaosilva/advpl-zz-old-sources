#INCLUDE "BIXDEFS.CH"          
#INCLUDE "BIXPARAMETER.CH" 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDelGrpParam
Remove um parâmetro da HJK.

@param lOpenLink
@param nRecNo	

@author  BI TEAM
@version P11
@since   31/01/2011
/*/
//-------------------------------------------------------------------
function BIXDelGrpParam( lOpenLink , nRecNo )   
	Local aArea 		:= getArea() 
	Local cQuery		:= ""
	Local lContinue 	:= .T.     
	
	Default lOpenLink		:= .F. 
	Default nRecNo		:= 0

	//-------------------------------------------------------------------
	// Verifica se deve conectar na Fluig Smart Data. 
	//-------------------------------------------------------------------
	If ( lOpenLink ) 
		lContinue := ! ( BIXLinkStage() < 0 )	
		
		If ( lContinue )
			BIXCheckStage("HJK")
		EndIf 
	EndIf 

	If ( lContinue )	
		//-------------------------------------------------------------------
		// Monta a query para remoção do parâmetro. 
		//-------------------------------------------------------------------	
		cQuery += " DELETE"
		cQuery += " FROM" 
		cQuery += " 		HJK"
		cQuery += " WHERE" 
		cQuery += " 		R_E_C_N_O_ = '" + cBIStr( nRecNo ) + "'
		
		//-------------------------------------------------------------------
		// Remove o parâmetro. 
		//-------------------------------------------------------------------	
		If ( TCSQLExec(cQuery) < 0 )
			SysOut("BIXDelGrpParam", TCSQLError(), ERROR)
		EndIf 
		
		If ( lOpenLink )
			BIXUnLinkStage()
		EndIf 
	EndIf

	RestArea( aArea )
Return 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLoadParam
Retorna os valores de um parâmetro da HJK.  

@param cParameter		Parâmetro que será consultado. 
@param cEntity			Fato relacionado ao parâmetro que será consultado. 
@param lColletion		Identifica se o conteúdo parâmetro é uma lista. 
@param lLike			Identifica se o conteúdo parâmetro é igual a CNTRES

@return aParameter	Conteúdo do parâmetro solicitado. 

@author  BI Team
@version P11
/*/
//-------------------------------------------------------------------
function BIXLoadParam( cParameter, cEntity, lColletion, lLike )
	Local aArea   	:= getArea()
	Local aParameter 	:= Nil 
	Local cTemp		:= getNextAlias()
	Local cQuery  	:= ""  
	
	Default cParameter 	:= "" 	          
	Default cEntity 		:= "___"         
	Default lColletion 	:= .F.
	Default lLike			:= .F.

	If ! ( BIXLinkStage() < 0 )
		BIXCheckStage( "HJK" )

		//-------------------------------------------------------------------
		// Monta a query para recuperação do conteúdo do parâmetro. 
		//-------------------------------------------------------------------		
		If !lColletion  .AND. !lLike  
			cQuery += " SELECT"
			cQuery += " 		*"
			cQuery += " FROM" 
			cQuery += " 		HJK"
			cQuery += " WHERE" 
			cQuery += " 		HJK_CPARAM = '" + Padr( cParameter, 10 ) + "'
			cQuery += " AND 
			cQuery += " 		HJK_CDFATO = '" + Padr( cEntity, 3 ) + "'
			cQuery += " AND 
			cQuery += " 		D_E_L_E_T_ = ' ' "		
		Else
			cQuery += " SELECT"
			cQuery += " 		*"
			cQuery += " FROM" 
			cQuery += " 		HJK"
			cQuery += " WHERE"
		//-------------------------------------------------------------------
		// Valida se é utilizado o Like, caso não for continua com o parâmetro
		// que foi recebido e se for utilizado o Like será utilizado na 
		// condição o parâmetro CNTRES.
		//-------------------------------------------------------------------		
			If !( lLike ) 
				cQuery += " 		HJK_CPARAM = '" + Padr( cParameter, 10 ) + "'
			Else
				cQuery += " 		HJK_CPARAM LIKE '" + cParameter+"%" +"'
			EndIf
			cQuery += " AND 
			cQuery += " 		D_E_L_E_T_ = ' ' "	
		EndIf 		
		
		//-------------------------------------------------------------------
		// Monta a área de trabalho temporária. 
		//-------------------------------------------------------------------			
		DBUseArea( .T., "TOPCONN", TcGenQry( ,,ChangeQuery( cQuery ) ), cTemp, .T., .F. ) 
			
		//-------------------------------------------------------------------
		// Recupera o parâmetro.  
		//-------------------------------------------------------------------				
		If !lColletion  .AND. !lLike  
			If ! (cTemp)->( EoF() ) 
				aParameter := { (cTemp)->HJK_CPARAM, (cTemp)->HJK_DPARAM, (cTemp)->HJK_VPARAM, (cTemp)->HJK_APARAM, (cTemp)->HJK_CDFATO, (cTemp)->R_E_C_N_O_ }
			EndIf  
		Else 
			aParameter := {}
				While ! (cTemp)->( EoF() ) 
					aAdd( aParameter , { (cTemp)->HJK_CPARAM, (cTemp)->HJK_DPARAM, (cTemp)->HJK_VPARAM, (cTemp)->HJK_APARAM, (cTemp)->HJK_CDFATO, (cTemp)->R_E_C_N_O_ } )
					(cTemp)->( DBSkip() )		
				EndDo
		EndIf
		
		//-------------------------------------------------------------------
		// Fecha a área de trabalho temporário. 
		//-------------------------------------------------------------------				
		(cTemp)->( DBCloseArea() )
		BIXUnLinkStage()
	EndIf
	
	RestArea( aArea )
Return aParameter

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSaveParam
Salva um parâmetro na HJK.  

@param cName
@param cValue		
@param cFato		
@param lOpenLink		
@param lForGrp		
@param lUpdGrp				
@param aInfos			

@author  BI Team
@version P11
/*/
//-------------------------------------------------------------------
function BIXSaveParam(cName, cValue, cFato, lOpenLink, lForGrp, lUpdGrp , aInfos )                        
	Local aArea 		:= getArea()	
	Local nPos			:= 0
	Local aFxsDesc 		:= BIXGetFaixas() 
	Local lContinue 	:= .T.   
	                       	
	Default cFato 		:= '___'
	Default lOpenLink	:= .T.        
	Default lForGrp     := .F.
	Default lUpdGrp     := .F.   
	Default aInfos      := {}
	
	//-------------------------------------------------------------------
	// Padroniza o tamanho das chaves. 
	//-------------------------------------------------------------------
	cName 	:= PadR( cName, 10 )
	cFato 	:= PadR( cFato, 3 )

	//-------------------------------------------------------------------
	// Loga o status de extração de processos e entidades.
	//-------------------------------------------------------------------
	If ( AllTrim( cName ) == PARM_STATUS )	   	
   		If ( AllTrim( cValue ) == PARM_STATUS_RUNNING )
			BIXSetLog( EVENT_RUNNING, cFato )
			
   		ElseIf  ( AllTrim( cValue ) == PARM_STATUS_ERROR )
			BIXSetLog( EVENT_ERROR, cFato,,,,, __bixerror:getErrorMsg( ) )
			
   		ElseIf ( AllTrim( cValue ) == PARM_STATUS_OK )
			BIXSetLog( EVENT_FINISH, cFato )

			//-------------------------------------------------------------------
			// Identifica se o status da HJK pode ser alterado. 
			//-------------------------------------------------------------------
			If ( BIXLogStatus( cFato ) == EVENT_RUNNING )
				cValue := PARM_STATUS_RUNNING
			ElseIf ( BIXLogStatus( cFato ) == EVENT_ERROR )
				cValue := PARM_STATUS_ERROR
			EndIf 
		EndIf 
	EndIf 

	//-------------------------------------------------------------------
	// Verifica se deve conectar na Fluig Smart Data. 
	//-------------------------------------------------------------------
	If ( lOpenLink ) 
		lContinue := ! ( BIXLinkStage() < 0 )	
		
		If ( lContinue )
			BIXCheckStage("HJK")
		EndIf 
	EndIf 

	If ( lContinue )
		DBUseArea( .T., "TOPCONN", "HJK", "HJK", .T., .F. )
		HJK->( dbSetIndex("HJK1") )
		HJK->( dbSetOrder(1) )
		
		//-------------------------------------------------------------------
		// Identifica se atualiza ou insere um parâmetro. 
		//-------------------------------------------------------------------
		If !( lForGrp )
			If ( HJK->( dbSeek(xFilial("HJK") + cName + cFato) ) )
				RecLock( "HJK", .F. )
			Else
				RecLock( "HJK", .T. )
			EndIf
		Else 
			If ( lUpdGrp ) 
				HJK->( DbGoTo(aInfos[6]) ) 
				RecLock( "HJK", .F. )  
			Else
			  	RecLock( "HJK", .T. )     
			EndIf
		EndIf
		
		//-------------------------------------------------------------------
		// Atualiza os parâmetros. 
		//-------------------------------------------------------------------	
		If Left(cName,6) == "CNTRES"
			nPos := aScan( aFxsDesc, {|x| x[1] == alltrim(Left(cName,6))} )
		Else
			nPos := aScan( aFxsDesc, {|x| x[1] == alltrim(cName)} )
		Endif
		
		
		If ! ( nPos == 0 )			
				HJK->HJK_FILIAL := xFilial("HJK")
				HJK->HJK_CDFATO := cFato 
				HJK->HJK_CPARAM := cName
				HJK->HJK_DPARAM := aFxsDesc[nPos, 2]
				HJK->HJK_APARAM := aFxsDesc[nPos, 3]
				HJK->HJK_VPARAM := cValue			
		EndIf 
		
		HJK->( MsUnlock() )
		HJK->( DBCloseArea() )
		
		If ( lOpenLink )
			BIXUnLinkStage()
		EndIf 
	EndIf 

	RestArea( aArea )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPeriodSave
Grava o periodo de extração na tabela HJJ (utilizado posteriormente no DM)

@param cEntity		Entidade que terá o período salvo. 
@param aParam		Parâmetros para extração.   

@author  BI Team
@version P11
@since   10/05/2011
/*/
//-------------------------------------------------------------------
function BIXPeriodSave( cEntity, aPeriod )
	Local aArea   	:= getArea()
	Local aFact 		:= BIXGetFato() 	
	Local aSnapshot 	:= {}
	Local nFact		:= 0
	Local nSnapshot	:= 0
	Local lInsert		:= .F. 

	Default cEntity	:= ""

	//-------------------------------------------------------------------
	// Loga o período de extração de entidades. 
	//-------------------------------------------------------------------	
	BIXSetLog( EVENT_RUNNING, cEntity, SToD( aPeriod[1] ), SToD( aPeriod[2] ) )	

	//-------------------------------------------------------------------
	// Identifica quais fatos são snapshots (TODO - Retirar daqui!!!!!). 
	//-------------------------------------------------------------------	
	aAdd( aSnapshot, "HL0") 
	aAdd( aSnapshot, "HL3") 
	aAdd( aSnapshot, "HLL") 
	aAdd( aSnapshot, "HLK") 
	aAdd( aSnapshot, "HKP") 
	aAdd( aSnapshot, "HKQ") 
	aAdd( aSnapshot, "HLY") 
	aAdd( aSnapshot, "HLW") 
	aAdd( aSnapshot, "HKZ") 
	aAdd( aSnapshot, "HLZ") 
	aAdd( aSnapshot, "HYF") 

	//-------------------------------------------------------------------
	// Identifica se a entidade é uma fato. 
	//-------------------------------------------------------------------	
	nFact := aScan( aFact, {|x| x[1] == AllTrim( cEntity ) } ) 

	If ! ( nFact == 0 )
		//-------------------------------------------------------------------
		// Conecta na Fluig Smart Data. 
		//-------------------------------------------------------------------	
		If ! ( BIXLinkStage() < 0 )
			BIXCheckStage("HJJ")
			
			DBUseArea(.T., "TOPCONN", "HJJ", "HJJ", .T., .F.)
			HJJ->( dbSetIndex("HJJ1") )
			HJJ->( dbSetOrder(1) )
		
			//-------------------------------------------------------------------
			// Identifica se insere ou atualiza um período. 
			//------------------------------------------------------------------- 	
			lInsert := !( HJJ->( dbSeek(xFilial("HJJ") + cEntity) ) )
			
			//-------------------------------------------------------------------
			// Grava os intervalos das fatos. 
			//------------------------------------------------------------------- 			
			RecLock( "HJJ", lInsert )
				//-------------------------------------------------------------------
				// Identifica se a fato é snapshot. 
				//------------------------------------------------------------------- 
	 			nSnapshot := Ascan( aSnapshot, {|x| x == AllTrim( cEntity ) } )

		       If ! ( nSnapshot == 0 )
		       	HJJ->HJJ_INFPER := 'F' 		//F = Não informa período. 				
				Else
					HJJ->HJJ_INFPER := 'T'  		//T = Informa período.
		       	HJJ->HJJ_PERINI := aPeriod[1]  
					HJJ->HJJ_PERFIN := aPeriod[2] 	 
		       EndIf  
		       
				HJJ->HJJ_CDFATO := cEntity      
				HJJ->HJJ_TIPFXA := 'I' 		   //I = Faixa de período informada.        
		 	MsUnlock()

			HJJ->( DBCloseArea() )
			BIXUnLinkStage()
		EndIf
	EndIf 	
	
	RestArea( aArea )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLoadFaixa
Retorna o indentificador de uma faixa de dados na qual um valor se enquadra. 

@param cParameter		Faixa a ser verificada. 
@param nValue			Valor a ser procurado.   
@param aRange			Conteúdo armazenado no parâmetro
@return cKey			Indentificador da faixa.

@author  BI Team
@version P11
@since   13/04/2011
/*/
//-------------------------------------------------------------------
function BIXLoadFaixa( cParameter, nValue, aRange )
	Local cRange	:= ""
	Local nRange	:= 0
	Local cKey		:= LK_EMPTY

	Default cParameter	:= ""
	Default nValue		:= 0
	Default aRange		:= {}
	
	If Empty( aRange )
		//-------------------------------------------------------------------
		// Recupera as faixas dos parâmetros.  
		//-------------------------------------------------------------------
		cRange	:= BIXGetParam( cParameter, "C", "" ) 	
		aRange 	:= aBIToken( cRange, ";", .F. )
	EndIf
	
	//-------------------------------------------------------------------
	// Percorre as faixa de dados.
	//-------------------------------------------------------------------
	For nRange := 1 To Len( aRange ) 
		//-------------------------------------------------------------------
		// Recupera o identificador do range do qual o valor pertence.
		//-------------------------------------------------------------------		
		If ! ( nRange == Len( aRange ) ) 
			If ( nRange == 1 .And. nValue == nBIVal( aRange[nRange] ) )
				cKey := cBIStr( nRange )
				Exit
			ElseIf( nValue > nBIVal( aRange[nRange] ) .And. nValue <= nBIVal( aRange[nRange + 1] ) )
				cKey := cBIStr( nRange )
				Exit
			EndIf 
		Else
			If ( nValue > nBIVal( aRange[nRange] ) )
				cKey := cBIStr( nRange )
				Exit
			EndIf 
		EndIf 
	Next nRange
Return cKey	

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGetAParam
Lista de moedas configuradas para uma fato. 

@param cParameter		Parâmetro solicitado.  
@return aMoeda			Lista com os valores do parâmetro solicitado. 

@author  BI Team
@version P11
@since   13/04/2011
/*/
//-------------------------------------------------------------------
function BIXGetAParam( cParameter )
	Local aParameter		:= BIXGetParam( cParameter,,,, .T. )  
return aParameter              

//-------------------------------------------------------------------
/*/{Protheus.doc} TrimParam
Retorna String com um, ou mais, elemento(s) com seu tamanho modificado e entre aspas simples para ser 
utilizado dentro de uma clausula IN (WHERE) em um SELECT no banco de dados.

@protected
@author  BI TEAM ~ Felipe Lopes
@version P11 
@since   01/04/2013
@param @cInfo, Informação(oes) que estarão dentro do IN do SELECT, entre aspas e com o tamanho adaptado.
	   @cPipe, Caracter que será avaliada pela função StrTokArr()
@return String com um, ou mais, elemento(s) com seu tamanho modificado e entre aspas simples para ser 
		utilizado dentro de uma clausula IN (WHERE) em um SELECT no banco de dados.
/*/                
//-------------------------------------------------------------------
Function TrimParam(cInfo,cPipe)
Local aAux := {}
Local cRet := ""  
Local nInd := 0     

	aAux := StrTokArr(cInfo, cPipe)
	
	For nInd := 1 To Len(aAux)
		If nInd == Len(aAux)
			cRet += "'"+AllTrim(aAux[nInd])+"'"
		Else
			cRet += "'"+AllTrim(aAux[nInd])+"',"
		EndIf
	Next nInd
Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGetMoeFato
Lista de moedas configuradas para uma fato. 

@param cFact		Fato que será analisada.  
@return aMoeda		Lista de moedas configuradas a fato. 

@author  BI Team
@version P11
@since   17/09/2010
/*/
//-------------------------------------------------------------------
function BIXGetMoeFato( cFact )
	Local aMoeda	:= {}
	Local cMoeda 	:= ""
	
	Default cFact	:= ""
	
	cMoeda := BIXGetParam( PARM_MOEDA, "C", "", cFact ) 
	
	//-------------------------------------------------------------------
	// Recupera as moedas configuradas para a fato.  
	//-------------------------------------------------------------------
	aMoeda := aBIToken( cMoeda, ";", .F. )

	If ( Len( aMoeda ) == 0 )
		//-------------------------------------------------------------------
		// Define a moeda padrão.  
		//-------------------------------------------------------------------
		aAdd( aMoeda, "1" ) 
	EndIf 	
Return aMoeda

//-------------------------------------------------------------------
/*/{Protheus.doc} loadBook
Carrega o livro digitado anteriormente pelo usuario. Se não existir retorna vazio.

@protected
@author  BI TEAM
@version P11
@since   17/09/2010
@return (String) Livro
/*/
//-------------------------------------------------------------------  
function BIXGetBook()
	Local cRet := "BIX"

	If ( HNA->( DBseek( xFilial("HNA") + "BIX_LIV_") ) )
		cRet := HNA->HNA_CODVGE
	EndIf
return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXUpdParam
Atualiza os parâmetros da tabela HJK já cadastrados para manter a 
compatibilidade com as alterações do campo HJK_CDFATO = '___'

@author  Tamara Clemente
@version P11
@since   11/07/2014
/*/
//-------------------------------------------------------------------
function BIXUpdParam()
	Local aArea 		:= getArea()	
 	Local cFactFrom	:= Space(3)
 	Local cFactTo		:= "___"   
 	Local cQuery 		:= ""            

	If ! ( BIXLinkStage() < 0 )
		BIXCheckStage("HJK")

		//-------------------------------------------------------------------
		// Monta a query para atualização dos parâmetros. 
		//-------------------------------------------------------------------	
		cQuery += " UPDATE HJK"
		cQuery += " SET" 
		cQuery += " 		HJK_CDFATO = '" + cFactTo   + "'"
		cQuery += " WHERE" 
		cQuery += " 		HJK_CDFATO = '" + cFactFrom + "'"
		
		//-------------------------------------------------------------------
		// Atualiza os parâmetros. 
		//-------------------------------------------------------------------
		If ( TcSQLExec( cQuery ) < 0 )
			SysOut("BIXUpdParam", TCSQLError(), ERROR)
		EndIf 

		BIXUnLinkStage()
	Endif
	
	RestArea( aArea )	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGetParam
Retorna o conteúdo de um parâmetro da HJK, previnindo erro de execução. 

@param cParameter		Parametro cujo valor deverá ser retornado. 
@param cType			Tipo do parâmetro. 
@param xDefault		Valor default do parâmetro. 
@param cFact			Fato a qual o parâmetro foi vinculado. 

@return xReturn		Valor do parâmetro convertido para o tipo informado. 

@author  Valdiney V GOMES
@version P11
@since   05/12/2014
/*/
//-------------------------------------------------------------------
Function BIXGetParam( cParameter, cType, xDefault, cFact, lCollection )  
 	Local aParameter 		:= {}
  	Local xReturn			:= Nil 
  	Local xValue			:= Nil 
   
	Default cParameter 	:= ""
   	Default cType 		:= ""
   	Default xDefault 		:= ""
   	Default cFact   		:= '___' 
   	Default lCollection	:= .F. 
 	
 	//-------------------------------------------------------------------
	// Recupera o conteúdo do parâmetro. 
	//-------------------------------------------------------------------    
   aParameter := BIXLoadParam( cParameter, cFact, lCollection ) 
   
   	If ! ( lCollection ) 
		If ( ! ( aParameter == Nil ) .And. Len( aParameter ) >= 3 )
			//-------------------------------------------------------------------
			// Retorna o conteúdo do parâmetro. 
			//-------------------------------------------------------------------  
	   		xValue	 := AllTrim( aParameter[3] )	
	   		xReturn := xBIConvTo( cType, xValue ) 
			
			//-------------------------------------------------------------------
			// Retorna no mínimo o valor default de parâmetros numéricos. 
			//-------------------------------------------------------------------
	   		If ( cType == "N" )
	   			If ! ( Empty( xDefault ) )
	   				xDefault := xBIConvTo( cType, xDefault )
	   			
	   				If ( xReturn < xDefault )
	   					xReturn := xDefault
	   				EndIf    			
	   			EndIf 
	   		EndIf	   		 		
	   	Else
	   		//-------------------------------------------------------------------
			// Retorna o conteúdo default do parâmetro. 
			//-------------------------------------------------------------------  
	   		xReturn := xBIConvTo( cType, xDefault )
	   	EndIf 
	Else
		//-------------------------------------------------------------------
		// Retorna uma lista de valores. 
		//------------------------------------------------------------------- 
		If ! ( aParameter == Nil ) 
			xReturn := aParameter
		Else
			xReturn := {}		
		EndIf 
   	EndIf 
Return xReturn