#INCLUDE 'PROTHEUS.CH'
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} GCPU200
Integração Edital X uMov

@author Raphael Augusto Ferreira
@since 23/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function GCPU200( cXml )
Local cWarning  := ""
Local cError    := ""
Local cArquivo  := ""
Local aRet      := {.T.,"OK"}  
Local oXML


PARAMTYPE 0 VAR cXml			AS CHARACTER OPTIONAL DEFAULT ""

If !Empty(cXml)
	oXML := XmlParser(cXml,"_",@cError,@cWarning)
	If oXML <> Nil .And. Empty(cError) .And. Empty(cError)
				
		//---------------------------------------------------
		// TRATATIVA DE EXPORTAÇÃO (PROTHEUS > UMOV)
		//---------------------------------------------------		
		If XmlChildEx( oXML, "_UMOVEXPORT" ) <> Nil
			
			//-------------------------------------------------------------------------------
			// Tranforma em array o nó de códigos internos que serão exportados para o uMov
			//-------------------------------------------------------------------------------
			If ValType(oXML:_UMovExport:_ListOfKeys:_Key) <> "A"  
	   			XmlNode2Arr(oXML:_UMOVEXPORT:_LISTOFKEYS:_KEY,"_KEY")
	   		EndIf 

			//-------------------------------------------------------------------------
			// Captura o layout do arquivo para saber com qual tabela trabalharemos
			//-------------------------------------------------------------------------
			If ValType(oXML:_UMOVEXPORT:_FILENAME) == "O" .And. ValType(oXML:_UMOVEXPORT:_FILENAME:TEXT) == "C" .And. !Empty(oXML:_UMOVEXPORT:_FILENAME:TEXT)
				cArquivo := SubStr(oXML:_UMOVEXPORT:_FILENAME:TEXT,1,3)
			EndIf
			
			
			If !Empty(cArquivo) .And. Len(oXML:_UMOVEXPORT:_LISTOFKEYS:_KEY) > 0
				U200ExpLay( cArquivo , oXML:_UMOVEXPORT:_LISTOFKEYS:_KEY , oXML)
			Else
				//HOTFIX
			EndIf 
			
		EndIf	

			
	EndIf
EndIf
*/
Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} U200ExpLay
Funçao chamada no envio do arquivo FTP para uMov

@author Raphael Augusto Ferreira
@since 23/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function U200ExpLay( cLayout , aIDInterno , oXML)
Local aCampos   := {}
Local cSeek     := {}
Local cCodUSR   := ""
Local cAliasCO9    := ""

Local nX 

DEFAULT cLayout    := ""
DEFAULT aIDInterno := {}

cLayout := UPPER( cLayout )

//---------
// EDITAL
//---------
If cLayout == "LOC"

	DbSelectArea("CO1")
	CO1->( DbSetOrder(1) ) //CO1_FILIAL+CO1_CODEDT+CO1_NUMPRO+CO1_REVISA                                                                                                                     
	
	For nX := 1 To Len (aIDInterno)				

		aCampos := Separa( aIDInterno[nX]:TEXT, "|" )		

		If Len(aCampos ) >= 4		

			cSeek := PadR( aCampos[2] ,TamSX3( "CO1_FILIAL" )[1])  + PadR( aCampos[3] ,TamSX3( "CO1_CODEDT" )[1]) + PadR( aCampos[4] ,TamSX3( "CO1_NUMPRO" )[1]) 

	 		If CO1->( DbSeek( cSeek ) )
				RecLock("CO1",.F.)
					CO1->CO1_UMOV := "1"
				CO1->( MsUnlock() )

			EndIf
		EndIf		

	Next nX
		
EndIf

//--------------
// TAREFA - CO9
//--------------
If cLayout == "AGD"

	DbSelectArea("CO9")
	CO9->( DbSetOrder(1) ) //CO9_FILIAL+CO9_CODEDT+CO9_NUMPRO+CO9_ITEM                                                                                                                                                                                                                                            
	
	For nX := 1 To Len (aIDInterno)				

		aCampos := Separa( aIDInterno[nX]:TEXT, "|" )		

		If Len(aCampos ) >= 4		
			
			cSeek := PadR( aCampos[1] ,TamSX3( "CO9_FILIAL" )[1])  + PadR( aCampos[2] ,TamSX3( "CO9_CODEDT" )[1]) + PadR( aCampos[3] ,TamSX3( "CO9_NUMPRO" )[1]) + PadR( aCampos[4] ,TamSX3( "CO9_ITEM" )[1])

	 		If CO9->( DbSeek( cSeek ) )

				RecLock("CO9",.F.)
					CO9->CO9_UTAREF := "1"
				CO9->( MsUnlock() )

			EndIf
		EndIf		

	Next nX

EndIf

//--------------
// PARTICIPANTE
//--------------
If cLayout == "PSA"
	DbSelectArea( "CO9" )	
	For nX := 1 To Len(aIDInterno)
		cCodUSR := aIDInterno[nX]:TEXT
		If !Empty(cCodUSR)
			#IFDEF TOP
			   	If (TcSrvType ()<>"AS/400")
			   		cAliasCO9	:=	GetNextAlias()   		   	
				    
				    BeginSQL Alias cAliasCO9   	    
				     	SELECT 
								CO9.R_E_C_N_O_ RECNO 
						FROM 
					    	  CO9AA0 CO9 
						WHERE 
							CO9_CODUSR = %Exp:cCODUSR% AND
							CO9_UUSER = '2'													
					EndSql
					
					DbSelectArea(cAliasCO9)
					While (cAliasCO9)->(!EOF())
						CO9->(DbGoTo(  (cAliasCO9)->RECNO ))
						RecLock("CO9",.F.)
							CO9->CO9_UUSER := "1"
						CO9->(MsUnlock())		
						(cAliasCO9)->( DbSkip() )
					End
				EndIf
			#ENDIF
		EndIf
	Next nX
EndIf


Return