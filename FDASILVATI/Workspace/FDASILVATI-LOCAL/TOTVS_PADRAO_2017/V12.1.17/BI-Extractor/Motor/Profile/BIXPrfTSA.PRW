#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"  
#INCLUDE "BIXPROFILE.CH"  
#include "BIXDefs.ch"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrfTSAForm 
Montar formulário principal para incluir perfil padrão para TSA.

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXPrfTSAForm()
	Local aArea			:= BIXPrfAreaList()
	Local oDialog		:= Nil
	Local oBrowse		:= Nil
	Local bDblClick		:= { || aArea[oBrowse:nAt][1] := ! aArea[oBrowse:nAt][1] } // Marca/Desmarca área.
	Local bData			:= { || If( aArea[oBrowse:nAt][1],'LBOK','LBNO') } // Seta áreas Marcada/Desmarcada.
	Local bHeaderClic	:= {|| BIXMarkAll( aArea, 2 ), oBrowse:Refresh() } // Marca todas as áreas.
	Local nArea			:= 0

	If ( HRC->( DBSeek( "BIXTSA" ) ) )
		aMarkedArea := aBIToken( HRC->HRC_AREA, "|" )
	
		//------------------------------------------------------------------- 
		// Marca as áreas selecionadas no FWBrowse. 
		//------------------------------------------------------------------- 
		For nArea := 1 To Len( aMarkedArea )
			nPosition := aScan( aArea, {|x| cBIStr( x[2] ) == cBIStr( aMarkedArea[nArea] ) } )
			If ! ( nPosition == 0 )
				aArea[nPosition][1] := .T. 
			EndIf
		Next nArea
	EndIf 

	//------------------------------------------------------------------- 
	// Monta a lista de fatos. 
	//-------------------------------------------------------------------                     
	DEFINE DIALOG oDialog TITLE STR0052 FROM 050, 150 TO 500,600 PIXEL // "Perfil Padrão Totvs Smart Analytics"   
		DEFINE FWBROWSE oBrowse DATA ARRAY ARRAY aArea NO REPORT NO LOCATE NO CONFIG OF oDialog 
				
    	//------------------------------------------------------------------- 
       	// Adiciona as colunas do Browse 
		//------------------------------------------------------------------- 
      	ADD MARKCOLUMN oColumn DATA bData DOUBLECLICK bDblClick HEADERCLICK bHeaderClic OF oBrowse

       	ADD COLUMN oColumn DATA {|| aArea[oBrowse:nAt, 3] } TITLE STR0040 SIZE 10 OF oBrowse // "Área" 

       	//------------------------------------------------------------------- 
       	// Ativação do Browse 
       	//------------------------------------------------------------------- 
       	ACTIVATE FWBROWSE oBrowse
	ACTIVATE DIALOG oDialog CENTERED ON INIT EnchoiceBar( oDialog, {|| BIXPrfTSASave( aArea ), oDialog:End() }, {|| oDialog:End() }, .F.,{},,,.F.,.F.,.F.,.T., .F. )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrfTSASave
Grava no Perfil as áreas, fatos e dimensões.

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXPrfTSASave( aArea )   
	Local lInsert := !( HRC->( DBSeek( "BIXTSA" ) ) )
	Local aEntities	:= BIXPrfTSAEntities( aArea )
	
	Begin Transaction
		//-------------------------------------------------------------------
		// Grava a tabela principal do modelo. 
		//------------------------------------------------------------------- 			
		RecLock( "HRC", lInsert  ) 	 
			HRC->HRC_ID  	:= "BIXTSA"
			HRC->HRC_TITLE 	:= STR0053 // "PERFIL PADRAO TOTVS SA" 
			HRC->HRC_TYPE 	:= 1
			HRC->HRC_AREA 	:= cBIConcatWSep( "|", aEntities[1] )
			HRC->HRC_FACT 	:= cBIConcatWSep( "|", aEntities[2] )			
			HRC->HRC_DIMEN 	:= cBIConcatWSep( "|", aEntities[3] )	
		MsUnlock()
	End Transaction
	
	MsgInfo(STR0057, STR0045) 
	
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrfTSAEntities
Retorna um array para as áreas selecionadas com todas as entidades(áreas, fatos, dimensões).

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Static Function BIXPrfTSAEntities( aAreas )   
	Local cAreas 	:= ""
	Local cFact	:= ""
	Local cDim		:= ""
	Local nCnt		:= 0
	
	For nCnt := 1 To Len( aAreas )
		//------------------------------------------------------
		//	Verifica se a área está selecionada.
		//------------------------------------------------------
		If aAreas[nCnt][1] == .T.
			//------------------------------------------------------
			//	Adiciona as áreas.
			//------------------------------------------------------
			cAreas += 	aAreas[nCnt][2] + "|" 

			//------------------------------------------------------
			//	Adiciona as fatos + dimensões.
			//------------------------------------------------------
			Do Case
				Case aAreas[nCnt][2] == "1" // Comercial.
					cFact	+= "HL7|HL6|HL4|HL2|"
					cDim	+= "HJC|HJ8|HJB|HJ7|HJ4|HKK|HJ1|HJ6"
				Case aAreas[nCnt][2] == "2" // Controladoria.
					cFact	+= "HLA|HL9|HLC|"
					cDim	+= "HJ6|HKK|HJE|HJ4|HJ1"
				Case aAreas[nCnt][2] == "3" // Financeiro. 
					cFact	+= "HLI|HLE|HLJ|HLD|"
					cDim	+= "HJC|HKJ|HJF|HJG|HJB|HJ7|HJ4|HKK|HJ1|HJ6"
				Case aAreas[nCnt][2] == "4" // Materiais.
					cFact	+= "HKO|HKL|HKM|HKR|"
					cDim	+= "HG2|HJ8|HJB|HJZ|HKJ|HG3|HG4|HJ4|HKK|HJ1|HJ6"
				Case aAreas[nCnt][2] == "5" // Produção.
					cFact	+= "HLV|HKW|HLU|HLS|HLR|"
					cDim	+= "HG2|HKK|HJ8|HJB|HJ5|HJ7|HJ4|HJ1|HJ6"				
				Case aAreas[nCnt][2] == "6" // Recursos Humanos.
					cFact	+= "HLO|HLP|"
					cDim	+= "HJU|HJM|HJ5|HJP|HJ4|HKK|HJ1|HJ6"
				Case aAreas[nCnt][2] == "7" // Planejamento e Controle Orçamentário.
					cFact 	+= ""
					cDim	+= ""
				Case aAreas[nCnt][2] == "8" // Distribuição e Logística.
					cFact 	+= "HOF|HL2|HOC|HOE|HOB|HOD|HOG|"
					cDim	+= "HGI|HO1|HO5|HO4|HO9|HO0|HJ7"
				Case aAreas[nCnt][2] == "9" // Serviços.
					cFact 	+= "HOQ|HOR|"
					cDim	+= "HJU|HOI|HJ5|HON|HJP|HOJ|HJ7"
				Case aAreas[nCnt][2] == "10" // Varejo.
					cFact 	+= "HLE|HL2|HL4|"
					cDim	+= "HS9|HJC|HG1|HS8|HKK|HJ8|HJB|HJ7"
				Case aAreas[nCnt][2] == "11" // CRM.
					cFact 	+= "HSS|HST|HSF|HSE|HL5|"
					cDim	+= "HJC|HSN|HSM|HJ8|HJB|HSL|HSR|HSH|HJ7"
			EndCase
		EndIf
	Next nCnt
		
Return {cAreas, cFact, cDim}
