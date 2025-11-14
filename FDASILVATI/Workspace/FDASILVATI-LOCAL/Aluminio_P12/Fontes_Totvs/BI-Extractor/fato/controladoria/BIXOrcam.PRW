#INCLUDE "BIXDEFS.CH"
#INCLUDE "BIXFATOS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOrcam
Função de acesso direto ao método de processamento do extrator.

@author  BI TEAM
@version P11 
@since   18/11/2010
/*/
//-------------------------------------------------------------------             
Function BIXOrcam(aParam)
	BIXOrcam():BIXOrcam(aParam)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOrcam
Representação do extrator.

@author  BI TEAM
@version P11 
@since   18/11/2010
/*/
//-------------------------------------------------------------------
Class BIXOrcam from BIXProcess
	method BIXOrcam() constructor
	method BIXAdvPL()
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXOrcam
A tabela fato orçamento apresenta informações relativas aos lançamentos 
nas contas contábeis relacionada a contabilidade orçada.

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
Method BIXOrcam(aParam) class BIXOrcam
	Local aFKs := {}
	Local aParms := {}
   
	aAdd( aFKs, {"HLC_CNTCTB"	, "CT1"} )
	aAdd( aFKs, {"HLC_CCUSTO"	, "CTT"} )
	aAdd( aFKs, {"HLC_CLVL"		, "CTH"} )
	aAdd( aFKs, {"HLC_ITMCTB"	, "CTD"} )
	aAdd( aFKs, {"HLC_PLCCST"	, LK_EMPTY} )
	aAdd( aFKs, {"HLC_CNORCA"	, LK_EMPTY} )
	aAdd( aFKs, {"HLC_UNORCA"	, LK_EMPTY} )
	aAdd( aFKs, {"HLC_SQORCA"	, LK_EMPTY} )
	aAdd( aFKs, {"HLC_VSORCA"	, LK_EMPTY} )
	aAdd( aFKs, {"HLC_PROJET"	, LK_EMPTY} )
	aAdd( aFKs, {"HLC_CNARIO"	, LK_EMPTY} )
	aAdd( aFKs, {"HLC_PLCONT"	, LK_EMPTY} )	
	
	aParms := ::BIXVldMonth(aParam, "Orcamento (HLC)")

	::BIXProcess( aParms, aFKs, "HLC" )
Return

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
Method BIXAdvPL( cAlias, cDataDe, cDataAte, aStruct ) class BIXOrcam
	Local aArea     	:= GetArea()
	Local aInterval	:= BIXInterval( cDataDe, cDataAte ) 	
	Local aMoeda  	:= BIXGetMoeFato( ::cTabStage )
	Local aAlias   	:= {}
	Local nInterval 	:= 0
	Local nMoeda  	:= 0
	Local cMoeda   	:= ""
	Local lSalPrev	:= BIXFindSX3("HLC_VPREVI")	
		
	Private cTemp 	:= ""

	//-------------------------------------------------------------------
	// Define a regra de validação de integridade referencial. 
	//-------------------------------------------------------------------	
	aAdd(aAlias, { "CT1" , 1 , {"(cTemp)->CONTA"} , ID_MSGCTCTB , {"CT1_CONTA"} , .T. , ""} ) // Dimensão Conta Contábil
	aAdd(aAlias, { "CTT" , 1 , {"(cTemp)->CUSTO"} , ID_MSGCEDCU , {"CTT_CUSTO"} , .T. , ""} ) // Dimensão Centro de Custo
	aAdd(aAlias, { "CTH" , 1 , {"(cTemp)->CLVL" } , ID_MSGCLSVL , {"CTH_CLVL"}  , .T. , ""} ) // Dimensão Classe de Valor
	aAdd(aAlias, { "CTD" , 1 , {"(cTemp)->ITEM" } , ID_MSGITMCT , {"CTD_ITEM"}  , .T. , ""} ) // Dimensão Item Contábil
	
	For nInterval := 1 To Len( aInterval ) 	
		//-------------------------------------------------------------------
		// Recupera os movimentos real, orçado, empenhado e previsto das entidades contábeis.
		//-------------------------------------------------------------------  	
		cTemp := BIXCtCntO( aInterval[nInterval][1], aInterval[nInterval][2] )
		
		//-------------------------------------------------------------------
		// Itera por todos os registros do fluxo principal. 
		//-------------------------------------------------------------------		     
		While ! (cTemp)->( Eof() )
			//-------------------------------------------------------------------
			// Valida integridade dos lookups... 
			//------------------------------------------------------------------- 
			BIXVldIntegridade(cAlias, @aAlias) 
	
			If ( CT1->( MsSeek( xFilial("CT1") + (cTemp)->CONTA ) ) )
				If ! ( CT1->CT1_CLASSE == '2' ) 
					aAlias[1][7] := ID_MSGSINTE
				EndIf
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
		
	 		//-------------------------------------------------------------------
			// ...e grava o log. 
			//------------------------------------------------------------------- 	
			BIXCriaLog( {aAlias}, GetMsg(ID_MSGAFECO) + " - " + GetMsg(ID_MSGCTCTB) + (cTemp)->CONTA + "]" )
	
			For nMoeda := 1 to Len(aMoeda)
				cMoeda := aMoeda[nMoeda]
				
				(cAlias)->( dbAppend() )
						
			 	//-------------------------------------------------------------------
				// Grava os lookups validados... 
				//------------------------------------------------------------------- 						
				BIXGravaLookUp(cAlias, aAlias) 
				        
		  		//-------------------------------------------------------------------
				// ...e os lookups sem validação. 
				//------------------------------------------------------------------- 						
				(cAlias)->HLC_MOEDA  := cMoeda          
				(cAlias)->HLC_DATA   := aInterval[nInterval][2]		
				(cAlias)->HLC_UNIORG := FWGrpCompany()
							
				//-------------------------------------------------------------------
				// Grava o Vl Orçado. 
				//-------------------------------------------------------------------
				(cAlias)->HLC_VORCAD := BIXConvMoeda( (cTemp)->MOVORC, "01", cMoeda, aInterval[nInterval][2] )
				
				//-------------------------------------------------------------------
				// Grava o Vl Empenhado. 
				//-------------------------------------------------------------------
				(cAlias)->HLC_VEMPEN := BIXConvMoeda( (cTemp)->MOVEMP, "01", cMoeda, aInterval[nInterval][2] )
			
				//-------------------------------------------------------------------
				// Grava o Vl Contábil Real. 
				//-------------------------------------------------------------------
				(cAlias)->HLC_VCTBRL := BIXConvMoeda( (cTemp)->MOVREAL, "01", cMoeda, aInterval[nInterval][2] )		
				
				//-------------------------------------------------------------------
				// Grava o Vl Saldo Previsto.
				//-------------------------------------------------------------------
				If lSalPrev
					(cAlias)->HLC_VPREVI := BIXConvMoeda( (cTemp)->MOVPREV, "01", cMoeda, aInterval[nInterval][2] )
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