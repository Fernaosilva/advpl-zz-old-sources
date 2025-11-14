#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXContab
Função de acesso direto ao método de processamento do extrator.

@author  BI TEAM
@version P11 
@since   18/11/2010
/*/
//-------------------------------------------------------------------             
function BIXContab(aParam)
	BIXContab():BIXContab(aParam)
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXContab
Representação do extrator.

@author  BI TEAM
@version P11 
@since   18/11/2010
/*/
//-------------------------------------------------------------------
Class BIXContab from BIXProcess
	method BIXContab() constructor
	method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXContab
A tabela fato Contabilidade apresenta informações informações das contas 
contáveis relacionadas à contabilidade realizada.

@param aParam	Parâmetros para execução do extrator, onde: 
				aParam[1] -> Empresa
				aParam[2] -> Filial
				aParam[3] -> Período Inicial
				aParam[4] -> Período Final 

@author  BI TEAM
@version P11 
@since   18/11/2010
/*/
//-------------------------------------------------------------------
method BIXContab(aParam) class BIXContab
	Local aFKs 	:= {}
	Local aParms	:= {}
   
	aAdd( aFKs, {"HL9_CNTCTB", "CT1"} )
	aAdd( aFKs, {"HL9_CCUSTO", "CTT"} )
	aAdd( aFKs, {"HL9_CLVL"	, "CTH"} )
	aAdd( aFKs, {"HL9_ITMCTB", "CTD"} )	
	aAdd( aFKs, {"HL9_PLCCST", LK_EMPTY} )
	aAdd( aFKs, {"HL9_PROJET", LK_EMPTY} )
	aAdd( aFKs, {"HL9_CNARIO", LK_EMPTY} )
	aAdd( aFKs, {"HL9_PLCONT", LK_EMPTY} )	
	
	aParms := BIXBEVMonth(aParam, "Contabilidade (HL9)", 2)

	::BIXProcess( aParms, aFKs, "HL9" )
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias	 	Alias temporário. 
@param cDataDe	 	Data inicial de extração. 
@param cDataAte	Data final de extração. 
@param aStruct	 	Estrutura da tabela origem.  

@author  BI TEAM
@version P11 
@since   18/11/2010
/*/
//-------------------------------------------------------------------
method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXContab
	Local aArea  		:= GetArea()
	Local aMoeda  	:= BIXGetMxF( ::cTabStage )
	Local aInterval	:= BIXInterval( cDataDe, cDataAte )
	Local aAlias		:= {}
	Local aAccount	:= {}
	Local nMoeda  	:= 0 
	Local nInterval 	:= 0
	Local cMoeda   	:= ""
	Local cAccount	:= BIXParInfo( PARM_CNTRESULT, "C", "", ::cTabStage )
	Local lBloqued 	:= BIXParInfo( PARM_CONTBL, "L", .F. )
	Local cNormal 	:= ""

	Private cTemp  	:= ""

	//-------------------------------------------------------------------
	// Define a regra de validação de integridade referencial. 
	//-------------------------------------------------------------------
	aAdd(aAlias, { "CT1" , 1 , {"(cTemp)->CONTA"} , "HJE" , {"CT1_CONTA"} , .T. , ""} ) // Dimensão Conta Contábil
	aAdd(aAlias, { "CTT" , 1 , {"(cTemp)->CUSTO"} , "HJ5" , {"CTT_CUSTO"} , .T. , ""} ) // Dimensão Centro de Custo
	aAdd(aAlias, { "CTH" , 1 , {"(cTemp)->CLVL" } , "HG8" , {"CTH_CLVL"}  , .T. , ""} ) // Dimensão Classe de Valor
	aAdd(aAlias, { "CTD" , 1 , {"(cTemp)->ITEM" } , "HG9" , {"CTD_ITEM"}  , .T. , ""} ) // Dimensão Item Contábil
	
	//-------------------------------------------------------------------
	// Recupera as contas de apuração de resultado do wizard.  
	//-------------------------------------------------------------------
	aAccount 	:= aBIToken( cAccount, ";", .F.)
	
	For nInterval := 1 To Len( aInterval ) 	
		//-------------------------------------------------------------------
		// Recupera os saldos e movimentos das entidades contábeis.
		//-------------------------------------------------------------------  
		cTemp := BIXCtCnt( aInterval[nInterval][1], aInterval[nInterval][2] )	
		
		//-------------------------------------------------------------------
		// Itera por todos os registros do fluxo principal. 
		//------------------------------------------------------------------- 
		While ! (cTemp)->( EoF() )
			cNormal	  := ""
			//-------------------------------------------------------------------
			// Valida integridade dos lookups... 
			//------------------------------------------------------------------- 
			BIXVldIntegridade(cAlias, @aAlias) 
	
			If ( CT1->( MsSeek( xFilial("CT1") + (cTemp)->CONTA ) ) )
				If ! ( CT1->CT1_CLASSE == '2' ) 
					aAlias[1][7] := ID_MSGSINTE
				EndIf
				
				//----------------------------------------------------------
				// Verifica se não é para considerar contas bloqueadas.
				//----------------------------------------------------------			
				If !( lBloqued )
					//----------------------------------------------------------
					// Verifica se a conta está bloqueada. 
					//----------------------------------------------------------
					If ( CT1->CT1_BLOQ == "1" )
						(cTemp)->( DBSkip() )
						Loop
					EndIf
				EndIf
				cNormal := CT1->CT1_NORMAL
			EndIf
	
			If ( CTT->( MsSeek( xFilial("CTT") + (cTemp)->CUSTO) ) )
				If ! ( CTT->CTT_CLASSE == '2' ) 
					aAlias[2][7] := ID_MSGSINTE
				EndIf
			EndIf
	
			If ( CTH->( MsSeek( xFilial("CTH") + (cTemp)->CLVL ) ) )
				If ! ( CTH->CTH_CLASSE == '2' ) 
					aAlias[3][7] := ID_MSGSINTE
				EndIf
			EndIf
			
			If ( CTD->( MsSeek( xFilial("CTD") + (cTemp)->ITEM ) ) )
				If ! ( CTD->CTD_CLASSE == '2' ) 
					aAlias[4][7] := ID_MSGSINTE
				EndIf
			EndIf
	
			For nMoeda := 1 To Len(aMoeda)
				cMoeda := aMoeda[nMoeda][1]
				
				(cAlias)->( dbAppend() )
										
			 	//-------------------------------------------------------------------
				// Grava os lookups validados... 
				//------------------------------------------------------------------- 
				BIXGravaLookUp(cAlias, aAlias) 
				
		  		//-------------------------------------------------------------------
				// ...e os lookups sem validação. 
				//------------------------------------------------------------------- 
				(cAlias)->HL9_MOEDA	:= aMoeda[nMoeda][2]          
				(cAlias)->HL9_DATA	:= aInterval[nInterval][2] 
				(cAlias)->HL9_UNIORG := FWGrpCompany() 
	
			if(cPaisLoc == "BRA")
			
                //-------------------------------------------------------------------
                // Grava o Vl Movimento Contábil Real. 
                //-------------------------------------------------------------------    
                (cAlias)->HL9_VCTBRL := BIXConvValor( (cTemp)->MOV, "01" , cMoeda , aInterval[nInterval][2])

                //-------------------------------------------------------------------
                // Grava o Vl Saldo Inicial Real.
                //-------------------------------------------------------------------
                (cAlias)->HL9_VSDINI := BIXConvValor( (cTemp)->ANTSLD , "01" , cMoeda , aInterval[nInterval][2] )

                //-------------------------------------------------------------------
                // Grava o Vl Saldo Final Real.
                //-------------------------------------------------------------------
                (cAlias)->HL9_VSDFIN :=  BIXConvValor( (cTemp)->ATUSLD , "01" , cMoeda , aInterval[nInterval][2] )               

            else

                //-------------------------------------------------------------------
                // Grava o Vl Movimento Contábil Real. 
                //-------------------------------------------------------------------    
                (cAlias)->HL9_VCTBRL := BIXGetCTBValue( ValorCTB( BIXConvValor( (cTemp)->MOV, "01" , cMoeda , aInterval[nInterval][2] ), 0, 0, 20, , .T., "", cNormal,,, , "N",,.T., .F.))

                //-------------------------------------------------------------------
                // Grava o Vl Saldo Inicial Real.
                //-------------------------------------------------------------------
                (cAlias)->HL9_VSDINI := BIXGetCTBValue( ValorCTB( BIXConvValor( (cTemp)->ANTSLD , "01" , cMoeda , aInterval[nInterval][2] ), 0, 0, 20, , .T., "", cNormal,,, , "N",,.T., .F.) )

                //-------------------------------------------------------------------
                // Grava o Vl Saldo Final Real.
                //-------------------------------------------------------------------
                (cAlias)->HL9_VSDFIN :=  BIXGetCTBValue( ValorCTB( BIXConvValor( (cTemp)->ATUSLD , "01" , cMoeda , aInterval[nInterval][2] ), 0, 0, 20, , .T., "", cNormal,,, ,"N" ,,.T., .F.) ) 
                
            endif

                //-------------------------------------------------------------------
                // Grava o Vl Débito Real.
                //-------------------------------------------------------------------
                (cAlias)->HL9_VDREAL := BIXConvValor( (cTemp)->DEB    , "01" , cMoeda , aInterval[nInterval][2] )

                //-------------------------------------------------------------------
                // Grava o Vl Crédito Real.
                //-------------------------------------------------------------------
                (cAlias)->HL9_VCREAL := BIXConvValor( (cTemp)->CRD    , "01" , cMoeda , aInterval[nInterval][2] )
				
				//-------------------------------------------------------------------
				// Grava o Vl Apuração Resultado. 
				//-------------------------------------------------------------------  
				If ! ( Ascan( aAccount, AllTrim( (cTemp)->CONTA ) ) == 0 )
					(cAlias)->HL9_VAPURA := (cTemp)->MOV
				Else
					(cAlias)->HL9_VAPURA := 0
				EndIf
			Next nMoeda        
	
			(cTemp)->( DBSkip() )    
		EndDo
		
		(cTemp)->( DBCloseArea() )
		
		//-------------------------------------------------------------------
		// Elimina os arquivos temporários. 
		//-------------------------------------------------------------------   
	   	BIXRunGC() 
	Next nInterval
	
	RestArea(aArea) 
Return