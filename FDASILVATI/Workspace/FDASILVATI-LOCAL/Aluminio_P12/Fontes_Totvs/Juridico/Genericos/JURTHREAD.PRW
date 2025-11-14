#INCLUDE "PROTHEUS.CH"
#INCLUDE "FILEIO.CH"

#DEFINE TIPO_EXECUCAO	"1"
#DEFINE TIPO_EXIT				"2"

#DEFINE STATUS_LIVRE				"1"
#DEFINE STATUS_PROCESSANDO	"2"

Function __JURTHREAD() // Function Dummy
	ApMsgInfo( 'JURTHREAD -> Utilizar Classe ao inves da funcao' )
Return NIL 

Class JURTHREAD From FWSerialize

	Data aStruct
	Data cCodUser
	Data cFileTMP
	Data cFunction
	Data nTimeOut
	Data nThreads
	Data nTotalThreads
	Data bLog
	Data nQtdStruct
	Data lError

	Method New() Constructor
	Method SetParams(aStruct)
	Method GetParams()
	Method SetFunction(cFunction)
	Method GetFunction()
	Method SetTimeOut(nTimeOut)
	Method GetTimeOut()
	Method SetTotalThread(nTotalThreads)
	Method GetTotalThread()
	Method SetLog()
	Method CreateTMP()
	Method StartThread()
	Method Go()
	Method Destroy()
	Method GetXMLSequence()
	
End Class

//-------------------------------------------------------------------
/*/{Protheus.doc} New()

Construtor da Classe JURTHREAD

@author Felipe Bonvicini Conti
@since 10/11/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method New(aStruct) Class JURTHREAD

Default aStruct := {}

	JKILL_TMP(__cUserID) // Isto serve para limpar arquivos sujos.

	::lError         := .F.
	::aStruct				:= {}
	::cCodUser      := __cUserID
	::nTimeOut      := 5000
	::nThreads      := 0
	::nTotalThreads := 5
	::cFileTMP      := GetFileTMP(::cCodUser)
	::bLog						:= {|| .F. }
	Self:nQtdStruct := 0

	If ::cFileTMP == "ERROR"
		::lError := .T.
	EndIf

	Self:SetParams(aStruct)
	
Return Self

//-------------------------------------------------------------------
/*/{Protheus.doc} SetStruct()
Método para setar a estrutura do alias

@author Felipe Bonvicini Conti
@since 05/03/13
/*/
//-------------------------------------------------------------------
Method SetParams(aStruct) Class JURTHREAD
Local lRet := .F.
Local nI

Default aStruct := {}

	If !::lError .And. ValType(aStruct) == "A" .And. !Empty(aStruct) 

		Self:aStruct    := {}
		Self:nQtdStruct := Len(aStruct)

		For nI := 1 To Self:nQtdStruct
			Aadd( Self:aStruct, aStruct[nI] )
		Next

		lRet := Self:CreateTMP()

	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GetStruct()
Método para retornar a estrutura

@author Felipe Bonvicini Conti
@since 05/03/13
/*/
//-------------------------------------------------------------------
Method GetParams() Class JURTHREAD
Return Self:aStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} CreateTMP()
Método para criar o DBF temporário

@author Felipe Bonvicini Conti
@since 05/03/13
/*/
//-------------------------------------------------------------------
Method CreateTMP() Class JURTHREAD
Local lRet   := .F.
Local aAux   := {}
Local nI

	If !::lError .And. !FILE(::cFileTMP+GetDbExtension())

		Aadd( aAux, {"TIPO"    , "C", 1 ,0}) // 1 = EXECUCAO / 2 = EXIT
		Aadd( aAux, {"STATUS"  , "C", 1 ,0}) // 1 = Livre / 2 = Processando

		For nI := 1 To Self:nQtdStruct
			Aadd( aAux, Self:aStruct[nI] )
		Next

		// Campo por ser MEMO, deve ser o ultimo campo!!!! (Por causa do CTREE) - Felipe Conti
		Aadd( aAux, {"SEQUENCE", "M", 10,0}) // Sequencia de parametros - Fica por ultimo por ser campo MEMO - Felipe Conti

		dbCreate( ::cFileTMP+GetDbExtension(), aAux, "DBFCDX")

		lRet := .T.

	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SetFunction()
Método para setar o nome da function de emissão de pré

@author Felipe Bonvicini Conti
@since 09/11/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetFunction(cFunction) Class JURTHREAD
Default cFunction := ""

	If !::lError .And. ValType(cFunction) == "C"
		::cFunction := cFunction
	EndIf

Return ::cFunction == cFunction

//-------------------------------------------------------------------
/*/{Protheus.doc} GetFunction()
Método para retornar o nome da function de emissão de pré

@author Felipe Bonvicini Conti
@since 09/11/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetFunction() Class JURTHREAD
Return ::cFunction

//-------------------------------------------------------------------
/*/{Protheus.doc} SetTimeOut()
Método para setar o Time Out da function de emissão de pré

@author Felipe Bonvicini Conti
@since 10/11/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetTimeOut(nTimeOut) Class JURTHREAD
Default nTimeOut := 5000

	If !::lError 
		::nTimeOut := nTimeOut
	EndIf

Return ::nTimeOut == nTimeOut

//-------------------------------------------------------------------
/*/{Protheus.doc} GetTimeOut()
Método para retornar o Time Out da function de emissão de pré

@author Felipe Bonvicini Conti
@since 10/11/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetTimeOut() Class JURTHREAD
Return ::nTimeOut

//-------------------------------------------------------------------
/*/{Protheus.doc} SetTotalThread()
Método para setar o total de threads de emissão de pré

@author Felipe Bonvicini Conti
@since 11/11/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetTotalThread(nTotalThreads) Class JURTHREAD
Default nTotalThreads := 5

	If !::lError .And. ValType(nTotalThreads)
		::nTotalThreads := nTotalThreads
	EndIf

Return ::nTotalThreads == nTotalThreads

//-------------------------------------------------------------------
/*/{Protheus.doc} GetTotalThread()
Método para retornar o total de threads de emissão de pré

@author Felipe Bonvicini Conti
@since 11/11/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetTotalThread() Class JURTHREAD
Return ::nTotalThreads

//-------------------------------------------------------------------
/*/{Protheus.doc} SetLog()
Método para setar o bloco a ser rodado para verificar se irá utilizar o 

@author Felipe Bonvicini Conti
@since 18/11/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method SetLog(bValor) Class JURTHREAD
Local lRet := .T.

	Do Case
	Case ValType(bValor) == "B"
		::bLog := bValor
	Otherwise
		::bLog := {|| .F. }
		lRet := .F.
	End Case

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Go()
Método para enviar a pré para thread.

@Return lRet	 	 Validação OK? .T. / .F.
@author Felipe Bonvicini Conti
@since 06/11/11
@version 1.0
/*/
//-------------------------------------------------------------------	
Method Go(aParams) Class JURTHREAD
Local lRet   := .T.
Local nRecno := 0
Local aArea  := GetArea()
Local nI

Default aParams := {}

	If !::lError .And. FILE(::cFileTMP+GetDbExtension()) 

		If (Self:nQtdStruct > 0)

			If Self:nQtdStruct == Len(aParams)

				If Select(::cFileTMP)==0
					DbUseArea(.T.,"DBFCDX",::cFileTMP,::cFileTMP,.T.,.F.)
					If NetErr()
						ConOut("Problema ao abrir tabela temporaria")
					EndIf
				EndIF
		
				// Grava o registro
				RecLock(::cFileTMP,.T.)
				(::cFileTMP)->TIPO     := TIPO_EXECUCAO
				(::cFileTMP)->STATUS   := STATUS_LIVRE // Livre
				(::cFileTMP)->SEQUENCE := Self:GetXMLSequence()
				For nI := 1 to Self:nQtdStruct
					(Self:cFileTMP)->(FieldPut(FieldPos(Self:aStruct[nI][1]), aParams[nI]) )
				Next
				(::cFileTMP)->(MsUnlock())
				
				(::cFileTMP)->(dbCommitAll())
		
				nRecno := (::cFileTMP)->(Recno())
		
				If ::nThreads < ::GetTotalThread()
					::StartThread()
					lRet := IpcGo( ::cFileTMP, nRecno)
					::nThreads++
				EndIf

			Else
				lRet := .F.
				MsgStop("Quantidade de parametros difere da quantidade informada à classe JurThread! Verifique.")
			EndIF

		Else
			lRet := .F.
			MsgStop("Favor informar os parametros para a execução! (Método Self:SetParams())")
		EndIF

	Else
		lRet := .F.
	EndIF

	RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} StartThread()
Método para Iniciar a thread e o arquivo temporário de emissão de pré-fatura

@author Felipe Bonvicini Conti
@since 10/11/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method StartThread() Class JURTHREAD
Local lRet := .T.

	If !::lError .And. FILE(::cFileTMP+GetDbExtension()) .and. IpcCount(::cFileTMP) == 0
		StartJob( "JURIPC", GetEnvServer(), .F., ::GetFunction(), ::cFileTMP, cEmpAnt, cFilAnt, ::cCodUser, Eval(::bLog) )
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Destroy()
Método para Destruir o arquivo.

@author Felipe Bonvicini Conti
@since 10/11/11
@version 1.0
/*/
//-------------------------------------------------------------------
Method Destroy() Class JURTHREAD
Local lRet   := .F.
Local nRecno := 0
Local aArea  := GetArea()

	If !::lError .And. FILE(::cFileTMP+GetDbExtension())

		If Select(::cFileTMP)==0
			DbUseArea(.T.,"DBFCDX",::cFileTMP,::cFileTMP,.T.,.F.)
			If NetErr()
				ConOut("Problema ao abrir tabela temporaria")
			EndIf
		EndIF

		// Grava o registro de exit

		RecLock(::cFileTMP,.T.)

		(::cFileTMP)->TIPO  := TIPO_EXIT

		(::cFileTMP)->(MsUnlock())

		(::cFileTMP)->(dbCommitAll())

		nRecno := (::cFileTMP)->(Recno())

		(::cFileTMP)->(dbCloseArea())

		StartJob( "JURIPCKILL", GetEnvServer(), .F., ::cFileTMP, ::cCodUser, Eval(::bLog))

	Else
		lRet := .F.
	EndIF
	
	RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GetXMLSequence()
Método para montar o XMl da sequencia de parametros.

@author Felipe Bonvicini Conti
@since 06/03/13
@version 1.0
/*/
//-------------------------------------------------------------------
Method GetXMLSequence() Class JURTHREAD
Local cXML := ""
Local nI

	If !::lError 
		cXML += '<?xml version="1.0" encoding="utf-8"?>'
		cXML += "<PARAMETROS>"
		For nI := 1 To Self:nQtdStruct
			cXML += "<CAMPO>"+Self:aStruct[nI][1]+"</CAMPO>"
		Next
		cXML += "</PARAMETROS>"
	EndIf

Return cXML

//-------------------------------------------------------------------
/*/{Protheus.doc} GetSequence()
Método para retornar um array com os campos do paramentro na ordem correta de execução

@author Felipe Bonvicini Conti
@since 06/03/13
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetSequence(cXML)
Local aRet := {}
Local oXml := tXmlManager():NEW()
Local nQtd := 0

	If oXml:Parse(cXML)
		if oXml:XPathHasNode("//PARAMETROS")
			If oXml:DOMSiblingCount() == 1
				nQtd := oXml:DOMChildCount()
				if oXml:DOMChildNode()
					While nQtd > 0
						aAdd(aRet, UPPER(AllTrim(oXml:cText)))
						oXml:DOMNextNode()
						nQtd--
					End
				EndIf
			EndIf
		Endif
	EndIf

Return aRet

Static Function GetFileTMP(cCodUser)
Local nMax := 1000
Local cRet := AllTrim(UPPER("JURIPC_THREAD" + cCodUser + StrZero(Randomize( Randomize(1,450),Randomize(451,998) ), 3)))

	While FILE(cRet+GetDbExtension()) .And. nMax > 0
		cRet := AllTrim(UPPER("JURIPC_THREAD" + cCodUser + StrZero(Randomize( Randomize(1,450),Randomize(451,998) ), 3)))
		nMax--
		Sleep(100)
	End
	
	If nMax <= 0
		cRet := "ERROR"
	EndIf

Return cRet

Function JURIPC(cFunction, cFileTMP, cEmpAux, cFilAux, cCodUser, lLog )
Local lRet   := .T.
Local lExit  := .F.
Local nNext  := 0
Local nVezes := 0
Local aArea  := GetArea()
Local nI
Local aParams, cParams
Local cText := cFunction + ": " + JurUsrName(cCodUser) + "		"

Default lLog := .F.

	PtInternal(1, cText + ' Open environment' )
	If ( !Empty(cEmpAux) .And. !Empty(cFilAux) )
		RPCSetType(3)	// Prepara o ambiente e não consome licença
		RPCSetEnv(cEmpAux,cFilAux, , , , cFunction)
	EndIf
	
	RpcSetType(3)
	RPCSetEnv(cEmpAux,cFilAux, , , , cFunction)

	__cUserID := cCodUser

	PtInternal(1, cText + ' Idle' )
	If FILE(cFileTMP+GetDbExtension())

		If Select(cFileTMP)==0
			DbUseArea(.T.,"DBFCDX",cFileTMP,cFileTMP,.T.,.F.)
			If NetErr()
				ConOut("JURIPC: Problema ao abrir tabela temporaria")
			EndIf
		EndIF

		PtInternal(1, cText + ' Starting' )
		While !KillApp() .And. lRet

			If IpcWaitEx(cFileTMP, 5000, @nNext) .Or. (nNext := GetNext(cFileTMP, "JURIPC()", lLog)) > 0

				PtInternal(1, cText + ' Idle ' )
				If GetNext(cFileTMP, "JURIPC()") > 0 // Verifico novamente para saber se o nNext eh um registro válido(o GetNext apenas retorna
																									 //	o exit se não houver outro registro a ser gerado!)
					(cFileTMP)->(dbGoto(nNext))

					IIF(lLog, ConOut("JURIPC: cFileTMP == "+cFileTMP +" / cNext == "+AllTrim(Str(nNext))+" / ID: " + GetThredId()), )
					IIF(lLog, ConOut("JURIPC: (cFileTMP)->TIPO == "+(cFileTMP)->TIPO + " / ID: " + GetThredId()), )
					If AllTrim((cFileTMP)->TIPO) == TIPO_EXIT // EXIT
						lExit := .T.
					Else

						(cFileTMP)->(dbRLock())
						(cFileTMP)->STATUS := STATUS_PROCESSANDO // Processando
						(cFileTMP)->(dbRUnLock())
		
						If !Empty(cFunction) .And. !(cFileTMP)->(Deleted())
							// Enviar isso para a thread e rodar dessa maneira!
							PtInternal(1, cText + ' Working ' )
							//&cFunction.( (cFileTMP)->PARM1, (cFileTMP)->PARM2, (cFileTMP)->PARM3, (cFileTMP)->PARM4 )

							aParams := GetSequence((cFileTMP)->SEQUENCE)
							cParams := ""
							nQtd := Len(aParams)
							For nI := 1 to nQtd
								&("x"+cValToChar(nI)) := (cFileTMP)->(FieldGet(FieldPos(aParams[nI])))
								cParams += "x"+cValToChar(nI)
								If nI < nQtd
									cParams += ", "
								EndIf
							Next
							
							&(cFunction+"( "+cParams+" )")

							PtInternal(1, cText + ' Idle ' )
						Else
							lRet := .F.
						EndIf

						(cFileTMP)->(dbRLock())
						(cFileTMP)->(dbDelete())
						(cFileTMP)->(dbRUnLock())

					EndIf

				EndIF

			Else
				If FILE(cFileTMP+GetDbExtension())
					nNext := GetNext(cFileTMP, "JURIPC()")
					If nNext > 0
						(cFileTMP)->(dbGoto(nNext))
						If AllTrim((cFileTMP)->TIPO) == TIPO_EXIT // EXIT
							lExit := .T.
						EndIf
					EndIf
				Else
					lExit := .T.
				EndIF
			EndIF

			If lExit .Or. !lRet
				Exit
			EndIf
	
			nVezes += 1
			IIF(lLog, ConOut("JURIPC: nVezes == "+AllTrim(Str(nVezes)) + " do JURIPC() / ID: " + GetThredId()), )
			PtInternal(1, cText + ' Idle ' + AllTrim(Str(nVezes)) )
		End

		PtInternal(1, cText + ' Finish ' )

		(cFileTMP)->(dbCloseArea())

	Else
		ConOut("JURIPC: Arquivo ainda não foi criado! / ID: " + GetThredId())
		ConOut("JURIPC: cFileTMP+GetDbExtension() == " + cFileTMP+GetDbExtension())
		ConOut("JURIPC: FILE(cFileTMP+GetDbExtension()) == " + LtoC(FILE(cFileTMP+GetDbExtension())))
	EndIF

	If ( !Empty(cEmpAux) .And. !Empty(cFilAux) )
		RpcClearEnv() // Reseta o ambiente
	EndIf

	RestArea(aArea)

Return lRet

Static Function GetNext(cFileTMP, cChamada, lLog)
Local nRecno     := 0
Local nRecnoEXIT := 0
Local lPendente  := .F.
Local aArea      := GetArea()

Default lLog := .F.

	If Select(cFileTMP)==0
		DbUseArea(.T.,"DBFCDX",cFileTMP,cFileTMP,.T.,.F.)
		If NetErr()
			ConOut(cChamada+": Problema ao abrir tabela temporaria")
		EndIf
	EndIF

	(cFileTMP)->(dbSkip())
	(cFileTMP)->(dbGotop())

	IIF(lLog, ConOut(cChamada+": On GetNext() / RecCount()="+cValToChar((cFileTMP)->(RecCount()))+;
	                 " / cFileTMP="+cFileTMP+" / ID: " + GetThredId()), )
	While (cFileTMP)->(!Eof())
		
		If !(cFileTMP)->(Deleted())

			If (cFileTMP)->TIPO == TIPO_EXIT // EXIT
				nRecnoEXIT := (cFileTMP)->(Recno())
			Else
	
				If (cFileTMP)->STATUS == STATUS_LIVRE // Livre
					nRecno := (cFileTMP)->(Recno())
					Exit
				Else
					lPendente := .T.
				EndIF
			EndIF

		EndIF
		(cFileTMP)->(dbSkip())

	End

	If !lPendente .And. nRecnoEXIT > 0 .And. nRecno == 0
		nRecno := nRecnoEXIT
	EndIF

	RestArea(aArea)

Return nRecno

Static Function JKILL_TMP(cCodUser)
Local lRet    := .T.
Local aArea   := GetArea()
Local aDir    := Directory( "JURIPC_THREAD" + cCodUser + "*"+GetDbExtension(), Nil, Nil, .T. )
Local aDirFPT := Directory( "JURIPC_THREAD" + cCodUser + "*.fpt", Nil, Nil, .T. )
Local nQtd    := Len(aDir)
Local nQtdFPT := Len(aDirFPT)
Local nI

	If nQtd > 0
		For nI := 1 to nQtd
			FErase(aDir[nI][1])
			If FILE(aDir[nI][1])
				If FCLOSE( FOpen(aDir[nI][1], 264 ))
					If FErase(aDir[nI][1]) == -1
						ConOut('JKILL_TMP: Falha na deleção do Arquivo '+aDir[nI][1]+'( FError'+str(ferror(),4)+') - / ID: '+GetThredId())
					EndIf
				EndIF
			EndIf
		Next
	EndIf

	If nQtdFPT > 0
		For nI := 1 to nQtdFPT
			FErase(aDirFPT[nI][1])
			If FILE(aDirFPT[nI][1])
				If FCLOSE( FOpen(aDirFPT[nI][1], 264 ))
					If FErase(aDirFPT[nI][1]) == -1
						ConOut('JKILL_TMP: Falha na deleção do Arquivo '+aDirFPT[nI][1]+'( FError'+str(ferror(),4)+') - / ID: '+GetThredId())
					EndIf
				EndIF
			EndIf
		Next
	EndIf

	RestArea(aArea)

Return lRet

Function JURIPCKILL(cFileTMP, cCodUser, lLog)
Local lExit := .F.
Local nNext := 0
Local nI    := 0
Local aArea := GetArea()

Default lLog := .F.

	PtInternal(1, "JURIPCKILL: "+JurUsrName(cCodUser)+"			Start" )
	If FILE(cFileTMP+GetDbExtension())
	
		If Select(cFileTMP)==0
			DbUseArea(.T.,"DBFCDX",cFileTMP,cFileTMP,.T.,.F.)
			If NetErr()
				ConOut("JURIPCKILL: "+JurUsrName(cCodUser)+"			Problema ao abrir tabela temporaria")
			EndIf
		EndIF

		While !KillApp() .And. !lExit

			PtInternal(1, "JURIPCKILL: "+JurUsrName(cCodUser)+"			Idle" )
			nNext := GetNext(cFileTMP, "JURIPCKILL()", lLog)
			If nNext > 0
	
				(cFileTMP)->(dbGoto(nNext))
				
				IIF(lLog, ConOut("JURIPCKILL: "+JurUsrName(cCodUser)+"			(cFileTMP)->TIPO == "+(cFileTMP)->TIPO + " / ID: " + GetThredId()), )
				If AllTrim((cFileTMP)->TIPO) == TIPO_EXIT // EXIT
					lExit := .T.
					Exit
				EndIF

			Else
				Sleep(10000)
			EndIF

		End

		If lExit
			PtInternal(1, "JURIPCKILL: "+JurUsrName(cCodUser)+"			Try Erase " )

			(cFileTMP)->(dbCloseArea())
			For nI := 1 to 10000
				FErase(cFileTMP+".fpt")
				If FILE(cFileTMP+GetDbExtension())

					If FCLOSE( FOpen(cFileTMP+GetDbExtension() , 264 ))
						If FErase(cFileTMP+GetDbExtension()) == -1
							ConOut('JURIPCKILL: Failed to delete file ( FError'+str(ferror(),4)+') - ' + allTrim(Str(nI)) + " / ID: " + GetThredId())
						Else
							IIF(lLog, ConOut("JURIPCKILL: Killed! / cFileTMP == "+cFileTMP+" / ID: " + GetThredId() + "( FError"+str(ferror(),4)+")"), )
							lExit := .T.
							Exit
						EndIf
					EndIF

				Else
					lExit := .T.
					Exit
				EndIf
				PtInternal(1, "JURIPCKILL: "+JurUsrName(cCodUser)+"			Waiting! / nI == " + AllTrim(Str(nI)) + " (FError"+str(ferror(),4)+")" )
				Sleep(10000)
			Next
			PtInternal(1, "JURIPCKILL: "+JurUsrName(cCodUser)+"			Finish " )

	  EndIF
  EndIF

	RestArea(aArea)

Return lExit

Static Function GetThredId()
Return AllTrim(Str(ThreadID()))