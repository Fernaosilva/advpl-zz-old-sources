#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWADAPTEREAI.CH"
#INCLUDE "GPEI050.CH"

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÀÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕª±±
±±∫Programa  ≥MATI240   ∫Autor  ≥Microsiga           ∫ Data ≥  09/11/12   ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ ÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥ Funcao de integracao com o adapter EAI para recebimento e  ∫±±
±±∫          ≥ envio de informaÁıes do cadastro de Provisıes			  ∫±±
±±∫          ≥ (SRF) utilizando o conceito de mensagem unica. 		      ∫±±
±±∫          ≥                                                            ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ GPEA050                                                    ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/

Function GPEI050( cXML, nTypeTrans, cTypeMessage, cVersao )

Local lRet			:= .T.
Local cXMLRet	  	:= ""
Local cEvento		:= "upsert"
Local cXmlErro		:= ""
Local cXmlWarn		:= ""
Local cValExt		:= ""
Local cValInt		:= ""
 			
Local cCodFunEx		:= "" 
Local cCodFun	  	:= "" 
Local cDtBaFe	  	:= "" 
Local cDaComFe1	  	:= "" 
Local cDiaFer1	  	:= ""  
Local cBonFer1	  	:= ""  
Local cDaComFe2	  	:= "" 
Local cDiaFer2	  	:= ""  
Local cBonFer2	  	:= ""  
Local cDaComFe3	  	:= "" 
Local cDiaFer3	  	:= ""  
Local cBonFer3	  	:= ""  
Local cLogErro  	:= ""

Local aErroAuto		:= {}
Local aFerias		:= {}
Local aArea			:= GetArea()
Local aAux  		:= {}

Local nCount		:= 0
Local nOpcx			:= 0

Local oXmlTMess		:= Nil
Local oXmlBusin		:= Nil

Private lMsErroAuto 	:= .F.
Private lMsHelpAuto    := .T.
Private lAutoErrNoFile := .T.

If nTypeTrans == TRANS_RECEIVE
	
	If cTypeMessage == EAI_MESSAGE_BUSINESS
		
		Altera	:= .F.
		Inclui	:= .F.
		
		oXmlTMess	:= XmlParser( cXML, '_', @cXmlErro, @cXmlWarn)
		
		If oXmlTMess <> Nil .And. Empty(cXmlErro) .And. Empty(cXmlWarn)
					
			cMarca := oXmlTMess:_TotvsMessage:_MessageInformation:_Product:_Name:Text
			
			oXmlBusin := oXmlTMess:_TotvsMessage:_BusinessMessage
			
			If XmlChildEx(oXmlBusin, '_BUSINESSEVENT') <> Nil .And. XmlChildEx(oXmlBusin:_BusinessEvent, '_EVENT' ) <> Nil   
			
				cEvento := oXmlBusin:_BusinessEvent:_Event:Text
				
				If XmlChildEx(oXmlBusin:_BusinessEvent, '_IDENTIFICATION') <> Nil .And. ;
					 XmlChildEx(oXmlBusin:_BusinessEvent:_Identification, '_KEY') <> Nil
					
					cValExt := oXmlBusin:_BusinessEvent:_Identification:_Key:Text
					
				ElseIf XmlChildEx(oXmlBusin:_BusinessContent, '_INTERNALID') <> Nil
					
					cValExt := oXmlBusin:_BusinessContent:_InternalId:Text
					
				Else
					lRet := .F.
					cXmlRet := STR0001 // "Chave do registro n„o enviada"
				EndIf
				
				If lRet .And. !Empty( cValExt )
					
					cValInt := GPEI050Rcv( CFGA070INT( cMarca, "SRF", "RF_MAT", cValExt ), { "RF_FILIAL", "RF_MAT", "RF_DATABAS" } )
					
					If ( Upper( cEvento ) == "UPSERT" )
				
						If ( !Empty(cValInt) .And. SRF->( DbSeek( cValInt  ) ) ) 
							nOpcx	:= 4 
							Altera	:= .T.
						Else
							nOpcx	:= 3
							Inclui	:= .T.							
						EndIf    
					ElseIf  !Empty(cValInt) .And. SRF->( DbSeek( cValInt  ) )  
						nOpcx := 5
					Else
						lRet := .F.
						cXmlRet := STR0002 // "CombinaÁ„o de chave e evento n„o corresponde"
					EndIf
				
				EndIf
				
				If lRet
					If XmlChildEx(oXmlBusin:_BusinessContent, '_INTERNALID') <> NIL
						cCodFunEx	:= oXmlBusin:_BusinessContent:_InternalId:Text
						aAux 	:= IntFunInt( cCodFunEx, cMarca, "2.003")
						
						If aAux[1]
							cCodFun := aAux[2][2]+aAux[2][3]
							
							DbSelectArea('SRA')
							SRA->( DbSetOrder( 1 ) )
							
							If !Empty( cCodFun ) .AND. SRA->(DbSeek( cCodFun ) )
								cCodFun := SRA->RA_MAT 
								AAdd( aFerias, { "RF_FILIAL", xFilial('SRF'), Nil } )
								AAdd( aFerias, { "RF_MAT", cCodFun, Nil } )
								AAdd( aFerias, { "RF_PD", Space(TamSX3('RF_PD')[1]), Nil } )
							Else
								lRet := .F.
								cXmlRet := STR0003 + cCodFun // "Codigo do funcionario n„o cadastrado " 
							EndIf
						Else
							lRet := .F.
							cXmlRet := aAux[2]
						EndIf
						
					Else
						lRet := .F.
						cXMLRet := STR0004 + "InternalId" // "N„o existe a Tag "
					EndIf
				EndIf
									                                				
				If lRet
					If XmlChildEx(oXmlBusin:_BusinessContent, '_VACATIONBASEDATE') <> NIL
						cDtBaFe := STOD( StrTran( SubStr( oXmlBusin:_BusinessContent:_VacationBaseDate:Text, 1, 10), "-", "" ) )
						AAdd( aFerias, { "RF_DATABAS", cDtBaFe, Nil })
					Else
						lRet := .F.
						cXMLRet := STR0004 + "VacationBaseDate" // "N„o existe a Tag "
					EndIf
				EndIf
				
				//---------------------------------------------------------------------------
				//  Adiciona estes valores zerados para que n„o ocorra problemas com validaÁ„o
				// como ela ocorre por ordem dos campos, pode acontecer de ter problema com as 
				// datas ou dias j· existentes no cadastros e novos valores passados
				// Ex.: 
				//  DT INI 1 = 01/01/14.... DT INI 2 = 01/02/14, fazendo uma alteraÁ„o para
				//  DT INI 1 = 01/03/14.... DT INI 2 = 01/04/14, teria erro na validaÁ„o, 
				// pois o primeiro campo a ser validado seria a data inicial quando ainda n„o
				// tinha um conte˙do v·lido para a segunda programaÁ„o 
					AAdd( aFerias, { "RF_DATINI3", CTOD(''), Nil })
					AAdd( aFerias, { "RF_DFEPRO3", 0.00, Nil })
					AAdd( aFerias, { "RF_DABPRO3", 0.00, Nil })

					AAdd( aFerias, { "RF_DATINI2", CTOD(''), Nil })
					AAdd( aFerias, { "RF_DFEPRO2", 0.00, Nil })
					AAdd( aFerias, { "RF_DABPRO2", 0.00, Nil })
					
					AAdd( aFerias, { "RF_DATAINI", CTOD(''), Nil })
					AAdd( aFerias, { "RF_DFEPRO1", 0.00, Nil })
					AAdd( aFerias, { "RF_DABPRO1", 0.00, Nil })
				//-------------------------------------------------------------------------------
				//  Os dados v·lidos para a rotina sÛ s„o adicionados a seguir
				//-------------------------------------------------------------------------------
				If lRet
					If XmlChildEx(oXmlBusin:_BusinessContent, '_STARTDATEOFVACATION1') <> NIL
						cDaComFe1 := STOD( StrTran( SubStr( oXmlBusin:_BusinessContent:_StartDateofVacation1:Text, 1, 10), "-", "" ) )
						AAdd( aFerias, { "RF_DATAINI", cDaComFe1, Nil })
					Else
						lRet := .F.
						cXMLRet := STR0004 + "StartDateofVacation1" // "N„o existe a Tag "
					EndIf								
				EndIf										 
				
				If lRet
					If XmlChildEx(oXmlBusin:_BusinessContent, '_VACTIONDAY1') <> NIL
						cDiaFer1 := oXmlBusin:_BusinessContent:_VactionDay1:Text
						  // Atribui para n„o ter problema quando for ocorrer validaÁ„o de conte˙do
						AAdd( aFerias, { "RF_DFEPRO1", Val( cDiaFer1 ), Nil })
					Else
						lRet := .F.
						cXMLRet := STR0004 + "VactionDay1" // "N„o existe a Tag "
					EndIf
				EndIf
				
				If lRet
					If XmlChildEx(oXmlBusin:_BusinessContent, '_VACATIONBONUSDAYS1') <> NIL
						cBonFer1	:= oXmlBusin:_BusinessContent:_VacationBonusDays1:Text
						AAdd( aFerias, { "RF_DABPRO1", Val( cBonFer1 ), Nil })
					Else
						lRet := .F.
						cXMLRet := STR0004 + "VacationBonusDays1" // "N„o existe a Tag "
					EndIf
				EndIf
				
				//----------- SEGUNDA PROGRAMA«√O -----------------------
				If lRet .And. XmlChildEx(oXmlBusin:_BusinessContent, '_STARTDATEOFVACATION2') <> NIL
					cDaComFe2	:= STOD( StrTran( SubStr( oXmlBusin:_BusinessContent:_StartDateofVacation2:Text, 1, 10), "-", "" ) ) 
				EndIf

				If lRet .And. XmlChildEx(oXmlBusin:_BusinessContent, '_VACTIONDAY2') <> NIL
					cDiaFer2	:= oXmlBusin:_BusinessContent:_VactionDay2:Text 
				EndIf

				If lRet .And. XmlChildEx(oXmlBusin:_BusinessContent, '_VACATIONBONUSDAYS2') <> NIL
					cBonFer2	:= oXmlBusin:_BusinessContent:_VacationBonusDays2:Text 
				EndIf
				
				If !( Empty( cDaComFe2 ) .And. Empty( cDiaFer2 ) .And. Empty( cBonFer2 ) )
					AAdd( aFerias, { "RF_DATINI2", cDaComFe2, Nil })
					AAdd( aFerias, { "RF_DFEPRO2", Val(cDiaFer2), Nil })
					AAdd( aFerias, { "RF_DABPRO2", Val(cBonFer2), Nil })
				EndIf
				
				//----------- TERCEIRA PROGRAMA«√O -----------------------
				If lRet .And. XmlChildEx(oXmlBusin:_BusinessContent, '_STARTDATEOFVACATION3') <> NIL
					cDaComFe3	:= STOD( StrTran( SubStr( oXmlBusin:_BusinessContent:_StartDateofVacation3:Text, 1, 10), "-", "" ) ) 
				EndIf

				If lRet .And. XmlChildEx(oXmlBusin:_BusinessContent, '_VACTIONDAY3') <> NIL
					cDiaFer3	:= oXmlBusin:_BusinessContent:_VactionDay3:Text 
				EndIf
                         
				If lRet .And. XmlChildEx(oXmlBusin:_BusinessContent, '_VACATIONBONUSDAYS3') <> NIL
					cBonFer3	:= oXmlBusin:_BusinessContent:_VacationBonusDays3:Text 
				EndIf
				
				If !( Empty( cDaComFe3 ) .And. Empty( cDiaFer3 ) .And. Empty( cBonFer3 ) )
					AAdd( aFerias, { "RF_DATINI3", cDaComFe3, Nil })
					AAdd( aFerias, { "RF_DFEPRO3", Val(cDiaFer3), Nil })
					AAdd( aFerias, { "RF_DABPRO3", Val(cBonFer3), Nil })
				EndIf
			EndIf
			
			If lRet
				BeginTran()
				
				MsExecAuto({|x,y,z| GPEA050(x,y,z)},,aFerias,nOpcx)

				If lMsErroAuto
					DisarmTransaction()
					aErroAuto := GetAutoGRLog()
					
					For nCount := 1 To Len(aErroAuto)
						cLogErro += StrTran( StrTran( StrTran( aErroAuto[nCount], "/", "" ), "<", "" ), ">", "" ) + ("|")
					Next nCount
					
					lRet	 := .F.
					cXMLRet := EncodeUTF8( cLogErro )
	
				Else
					
     				cValInt := GPEI050Snd( { cEmpAnt, xFilial("SRF"), cCodFun, cDtBaFe } )
				
					If nOpcx <> 5 
						
						CFGA070Mnt( cMarca, "SRF", "RF_MAT", cValExt, cValInt )
						
						//----------------------------------------------------------------
						//  Dados ok para gravaÁ„o
						//----------------------------------------------------------------
						cXMLRet := '<ListOfInternalId>'
						cXMLRet += 	'<InternalId>'
						cXMLRet += 		'<Name>'+ "VACATIONSCHEDULE" +'</Name>'
						cXMLRet += 		'<Origin>'+ cValExt +'</Origin>'
						cXMLRet += 		'<Destination>'+ cValInt +'</Destination>'
						cXMLRet += 	'</InternalId>'
						cXMLRet += '</ListOfInternalId>'
						
					Else
						CFGA070Mnt( , "SRF", "RF_MAT", , cValInt, .T. )
					EndIf                     
					
					EndTran()
				EndIf
			EndIf
		Else
			lRet := .F.
			cXMLRet := STR0010 + cXmlErro + '| ' + cXmlWarn  // 'Xml mal formatado '
		EndIf
		
	ElseIf   cTypeMessage == EAI_MESSAGE_RESPONSE
		
		If FindFunction("CFGA070Mnt")
			
			//-------------------------------------------------------------
			//   Trata o retorno da response para gravaÁ„o do de/para
			TrataResp( @lRet, @cXmlRet, cXml )
			
		EndIf
		
	ElseIf   cTypeMessage == EAI_MESSAGE_WHOIS
		cXMLRet := '1.000'
	EndIf
	
ElseIf nTypeTrans == TRANS_SEND
	
	cValInt := GPEI050Snd( { cEmpAnt, xFilial("SRF"), SRF->RF_MAT, DTOS(SRF->RF_DATABAS) } )
	
	If !Inclui .AND. !Altera
		cEvento	:=	"Delete"
		
		//-----------------------------------------
		// Remove o De/Para quando È exclus„o
		CFGA070Mnt( , "SRF", "RF_MAT", , cValInt, .T. )
		
	EndIf
	
	//Monta XML de envio de mensagem unica
	cXMLRet := '<BusinessEvent>'
	cXMLRet +=     '<Entity>VacationSchedule</Entity>'
	cXMLRet +=     '<Event>' + cEvento + '</Event>'
	cXMLRet +=     '<Identification>'
	cXMLRet +=         '<key name="Code">' + cValInt + '</key>'
	cXMLRet +=     '</Identification>'
	cXMLRet += '</BusinessEvent>'
	
	cXMLRet += '<BusinessContent>'
	cXMLRet += 		'<CompanyId>'+ cEmpAnt +'</CompanyId>'
	cXMLRet += 		'<BranchId>'+ xFilial("SRF") +'</BranchId>'
	cXMLRet += 		'<CompanyInternalId></CompanyInternalId>' 

	cXMLRet += 		'<EmployeeCode>'+ SRF->RF_MAT +'</EmployeeCode>'
	cXMLRet += 		'<InternalId>'+ IntFunExt( , , SRF->RF_MAT, "2.000")[2] +'</InternalId>'
	
	If !Empty( SRF->RF_DATABAS )
		cXMLRet += 	'<VacationBaseDate>'+ Transform( DtoS(SRF->RF_DATABAS), "@R 9999-99-99") +'</VacationBaseDate>'
	Else
		cXMLRet += '<VacationBaseDate></VacationBaseDate>'
	EndIf

	If !Empty( SRF->RF_DATAINI )
		cXMLRet += '<StartDateofVacation1>'+ Transform( DtoS(SRF->RF_DATAINI), "@R 9999-99-99") +'</StartDateofVacation1>'  
		cXMLRet += '<VactionDay1>'+ CValToChar(SRF->RF_DFEPRO1) +'</VactionDay1>'         
		cXMLRet += '<VacationBonusDays1>'+ CValToChar(SRF->RF_DABPRO1) +'</VacationBonusDays1>'
	EndIf        
	
	If !Empty( SRF->RF_DATINI2 )
		cXMLRet += '<StartDateofVacation2>'+ Transform( DtoS(SRF->RF_DATINI2), "@R 9999-99-99") +'</StartDateofVacation2>'
		cXMLRet += '<VactionDay2>'+ CValToChar(SRF->RF_DFEPRO2) +'</VactionDay2>'	
		cXMLRet += '<VacationBonusDays2>'+ CValToChar(SRF->RF_DABPRO2) +'</VacationBonusDays2>'
	EndIf		
	
	If !Empty( SRF->RF_DATINI3 )
		cXMLRet += '<StartDateofVacation3>'+ Transform( DtoS(SRF->RF_DATINI3), "@R 9999-99-99") +'</StartDateofVacation3>'
		cXMLRet += '<VactionDay3>'+ CValToChar(SRF->RF_DFEPRO3) +'</VactionDay3>'
		cXMLRet += '<VacationBonusDays3>'+ CValToChar(SRF->RF_DABPRO3) +'</VacationBonusDays3>'
	EndIf
	    
	cXMLRet += '</BusinessContent>'
	
EndIf

RestArea(aArea)

cXMLRet := Encodeutf8(cXMLRet)

Return { lRet, cXMLRet }

//-------------------------------------------------------------------
/*/{Protheus.doc} GPEI050Snd
Rotina para integraÁ„o por EAI 

@since 26/06/2013
@version P11
@params	aTempDados - valor para realizar o tratamento, inserindo pipes 
	na string de retorno
@return	cTempKey   - chave interna do de/para dividida em pipes

/*/
//-------------------------------------------------------------------
Function GPEI050Snd( aTempDados )

Local nZ       := 1
Local cTempKey := ""

Default aTempDados := { cEmpAnt, RF_FILIAL, RF_MAT, RF_DATABAS }

For nZ := 1 To Len( aTempDados )

	If ValType(aTempDados[nZ])=="D"
		cTempKey += DtoS( aTempDados[nZ] ) + "|"
	Else
		cTempKey += RTrim( aTempDados[nZ] ) + "|"
	EndIf

Next nZ

cTempKey := SubStr( cTempKey, 1, Len( cTempKey )-1 )
	
Return cTempKey

//-------------------------------------------------------------------
/*/{Protheus.doc} GPEI050Rcv
Rotina para realizar a separaÁ„o da chave da tabela do conte˙do gravado 
no de/para, removendo os pipes e identificando o tamanho dos campos 

@since 26/06/2013
@version P11
@params	cTmpKeyInt - valor para realizar o tratamento, array para inserir pipes e string
	para remover pipes
@params aCposChave - array contendo os campos para ajuste de tamanho
@return	cTempKey   - chave interna do de/para dividida em pipes

/*/
//-------------------------------------------------------------------
Function GPEI050Rcv( cTmpKeyInt, aCposChave )

Local cTempKey  := ""
Local xAuxKey   := {}
Local nZ        := 0

Default cTmpKeyInt := ""
Default aCposChave := { "RF_FILIAL", "RF_MAT", "RF_DATABAS" }

xAuxKey := StrToKarr( cTmpKeyInt, "|" )

If ( Len( xAuxKey ) - 1) == Len( aCposChave )
	
	For nZ := 2 To Len( xAuxKey )
	
		cTempKey += PadR( xAuxKey[nZ], TamSX3( aCposChave[nZ-1] )[1] )
	
	Next nZ
EndIf

xAuxKey := aSize( xAuxKey, 0 )

Return cTempKey 

//-------------------------------------------------------------------
/*/{Protheus.doc} TrataResp
	Trata a resposta da aplicaÁ„o destino para gravaÁ„o do De/Para 

@since 26/06/2013
@version P11
@params 	lProcOk 	Status do processamento (referÍncia)
@params 	cMsgRet 	Mensagem de retorno do processamento (referÍncia)
@params 	cXml    	Mensagem da response para tratamento

/*/
//-------------------------------------------------------------------
Static Function TrataResp( lProcOk, cMsgRet, cXml )

Local oObjXml 	:= Nil
Local cXmlErro 	:= ""
Local cXmlWarn 	:= ""
Local nZ 		:= 0
Local cMarca 	:= ""

oObjXml := XmlParser( cXml, "_", @cXmlErro, @cXmlWarn )

If oObjXml <> Nil .And. Empty( cXmlErro ) .And. Empty( cXmlWarn )

	cMarca := oObjXml:_TotvsMessage:_MessageInformation:_Product:_Name:Text

	If XmlChildEx( oObjXml:_TotvsMessage:_ResponseMessage:_ProcessingInformation, "_STATUS" ) <> Nil .And. ;
		Upper( oObjXml:_TotvsMessage:_ResponseMessage:_ProcessingInformation:_Status:Text ) == "OK"
	
		oObjXml := XmlChildEx( oObjXml:_TotvsMessage:_ResponseMessage:_ReturnContent, "_LISTOFINTERNALID" )  
		
		If oObjXml <> Nil
			
			If XmlChildEx( oObjXml, "_INTERNALID" ) <> Nil
				
				If Valtype( oObjXml:_InternalId ) <> "A"
					XmlNode2Arr( oObjXml:_InternalId, "_InternalId" )
				EndIf
				
				For nZ := 1 To Len( oObjXml:_InternalId )
				
					If XmlChildEx( oObjXml:_InternalId[nZ], "_NAME" ) <> Nil .And. ;
						Upper( oObjXml:_InternalId[nZ]:_Name:Text ) == "VACATIONSCHEDULE" .And. ;
						XmlChildEx( oObjXml:_InternalId[nZ], "_ORIGIN" ) <> Nil .And. ;
						XmlChildEx( oObjXml:_InternalId[nZ], "_DESTINATION" ) <> Nil
					
						CFGA070Mnt( cMarca, 'SRF', 'RF_MAT', ;
							oObjXml:_InternalId[nZ]:_Destination:Text, ;
							oObjXml:_InternalId[nZ]:_Origin:Text )
						
						Exit
					EndIf
				Next nZ
			
			Else
			
				lProcOk := .F.
				cMsgRet := STR0005 // "N„o enviado conte˙do de retorno para cadastro de de-para"
			
			EndIf
			
		Else
			
			lProcOk := .F.
			cMsgRet := STR0006 // "N„o È possÌvel gravar de-para por causa de erro na leitura do retorno"
		
		EndIf
		
	Else
	
		lProcOk 	:= .F.
		cMsgRet 	:= STR0007 + "|" // "Erro no processamento pela outra aplicaÁ„o"
		
		If XmlChildEx( oObjXml:_TotvsMessage:_ResponseMessage:_ProcessingInformation, "_LISTOFMESSAGES" ) <> Nil
			oObjXml := oObjXml:_TotvsMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages
			
			If XmlChildEx( oObjXml, "_MESSAGE" ) <> Nil 
				
				If Valtype( oObjXml:_Message ) <> "A"
					XmlNode2Arr( oObjXml:_Message, "_Message" )
				EndIf
				
				For nZ := 1 To Len( oObjXml:_Message )
				
					cMsgRet += Alltrim( oObjXml:_Message[nZ]:Text ) + "|"
				
				Next nZ
			Else
				
				lProcOk := .F.
				cMsgRet := STR0008 // "Erro no processamento, mas sem detalhes do erro pela outra aplicaÁ„o"
				
			EndIf
			
		EndIf
		
	EndIf

Else
	lProcOk 	:= .F.
	cMsgRet 	:= STR0009 + "|" + cXmlErro + "|" + cXmlWarn // "Falha na leitura da resposta, de-para n„o ser· gravado"
EndIf

oObjXml := Nil
DelClassIntF()

Return